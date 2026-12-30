#!/usr/bin/env node

const fs = require("fs");
const path = require("path");
const dns = require("dns").promises;
const net = require("net");

// ── URL rules (LLMS-65, HK-004): the same rules as scripts/browse.py ─────────
// http and https only; the host must be on config.yaml's url_allowlist and off
// its url_blocklist; every address the host resolves to must be public (no
// loopback, private, link-local, CGNAT, multicast or unspecified address).
// Every request the page makes is checked too: file: and other schemes, and
// private addresses, are aborted; navigations (redirects) must be allowlisted.
const DEFAULT_ALLOWLIST = ["apple.com", "icloud.com", "account.apple.com", "appleid.apple.com"];
const DEFAULT_BLOCKLIST = ["*.onion", "*.torproject.org"];

function loadUrlLists(configPath = path.join(__dirname, "config.yaml")) {
  const lists = { url_allowlist: [], url_blocklist: [] };
  let text;
  try {
    text = fs.readFileSync(configPath, "utf8");
  } catch (_) {
    return { allow: DEFAULT_ALLOWLIST, block: DEFAULT_BLOCKLIST };
  }
  let current = null;
  for (const raw of text.split(/\r?\n/)) {
    const line = raw.replace(/#.*$/, "");
    const key = line.match(/^\s*(url_allowlist|url_blocklist)\s*:\s*$/);
    if (key) { current = key[1]; continue; }
    const item = line.match(/^\s*-\s*["']?([^"'\s]+)["']?\s*$/);
    if (current && item) { lists[current].push(item[1].toLowerCase()); continue; }
    if (line.trim() !== "") current = null;
  }
  return { allow: lists.url_allowlist, block: lists.url_blocklist };
}

function domainMatches(host, pattern) {
  if (pattern.startsWith("*.")) {
    const suffix = pattern.slice(2);
    return host === suffix || host.endsWith("." + suffix);
  }
  return host === pattern;
}

function isPrivateAddress(addr) {
  let a = addr.toLowerCase();
  if (a.startsWith("[") && a.endsWith("]")) a = a.slice(1, -1);
  const mapped = a.match(/^::ffff:(\d+\.\d+\.\d+\.\d+)$/);
  if (mapped) a = mapped[1];
  if (net.isIPv4(a)) {
    const [p, q] = a.split(".").map(Number);
    return p === 0 || p === 10 || p === 127 || p >= 224 ||
      (p === 100 && q >= 64 && q <= 127) || (p === 169 && q === 254) ||
      (p === 172 && q >= 16 && q <= 31) || (p === 192 && q === 168) ||
      (p === 198 && (q === 18 || q === 19));
  }
  if (net.isIPv6(a)) {
    return a === "::" || a === "::1" || /^f[cd]/.test(a) || /^fe[89ab]/.test(a) ||
      a.startsWith("ff") || a.startsWith("::ffff:") || a.startsWith("64:ff9b:");
  }
  return true; // not an address at all: treat as unsafe
}

async function checkHostPublic(host, lookup = dns.lookup) {
  const h = host.replace(/^\[|\]$/g, "");
  if (net.isIP(h)) {
    if (isPrivateAddress(h)) throw new Error(`URL not allowed: ${host} is a private or local address`);
    return;
  }
  const addrs = await lookup(h, { all: true });
  if (!addrs.length) throw new Error(`URL not allowed: ${host} does not resolve`);
  for (const { address } of addrs) {
    if (isPrivateAddress(address)) throw new Error(`URL not allowed: ${host} resolves to a private or local address`);
  }
}

async function validateUrl(url, { lists = loadUrlLists(), lookup = dns.lookup, requireAllowlist = true } = {}) {
  let u;
  try { u = new URL(url); } catch (_) { throw new Error(`URL not allowed: cannot parse ${url}`); }
  if (u.protocol !== "http:" && u.protocol !== "https:") {
    throw new Error(`URL not allowed: scheme ${u.protocol} (http and https only)`);
  }
  if (u.username || u.password) throw new Error("URL not allowed: credentials in the URL");
  const host = u.hostname.toLowerCase();
  if (lists.block.some(p => domainMatches(host, p))) throw new Error(`URL not allowed: ${host} is blocklisted`);
  if (requireAllowlist && !lists.allow.some(p => domainMatches(host, p))) {
    throw new Error(`URL not allowed: ${host} is not in url_allowlist (config.yaml)`);
  }
  await checkHostPublic(host, lookup);
  return u;
}

async function browserFetch(url, options = {}) {
  const {
    waitForSelector = "body",
    timeout = 30000,
    screenshot = false,
    logPath = "/home/node/.openclaw/logs/browser-fetch.log"
  } = options;

  // Audit log entry
  const logEntry = {
    timestamp: new Date().toISOString(),
    url,
    action: "browser_fetch",
    user: process.env.USER || "unknown"
  };

  console.log(`[browser-fetch] Starting fetch: ${url}`);

  let browser;
  try {
    const lists = loadUrlLists();
    await validateUrl(url, { lists });

    // Use browsers from /home/node/.cache (copied from root)
    process.env.PLAYWRIGHT_BROWSERS_PATH = process.env.PLAYWRIGHT_BROWSERS_PATH || "/home/node/.cache/ms-playwright";
    const { chromium } = require(process.env.PLAYWRIGHT_MODULE || "/usr/local/lib/node_modules/playwright");

    // The Chromium sandbox stays on unless the process runs as root (where it cannot start).
    const args = ["--disable-dev-shm-usage", "--disable-gpu"];
    if (typeof process.getuid === "function" && process.getuid() === 0) {
      args.push("--no-sandbox", "--disable-setuid-sandbox");
    }
    browser = await chromium.launch({ headless: true, args });

    const context = await browser.newContext({
      userAgent: "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36"
    });
    // Every request: http(s), data: and blob: only, public addresses only; navigations
    // (including redirects) must also be on the allowlist.
    await context.route("**/*", async (route) => {
      const req = route.request();
      const target = req.url();
      if (/^(data|blob):/i.test(target)) return route.continue();
      try {
        await validateUrl(target, { lists, requireAllowlist: req.isNavigationRequest() });
        return route.continue();
      } catch (err) {
        console.error(`[browser-fetch] Blocked request: ${err.message}`);
        return route.abort("blockedbyclient");
      }
    });

    const page = await context.newPage();

    // Navigate to URL
    console.log(`[browser-fetch] Navigating to ${url}`);
    await page.goto(url, { waitUntil: "networkidle", timeout });

    // Wait for specific selector if provided
    if (waitForSelector) {
      console.log(`[browser-fetch] Waiting for selector: ${waitForSelector}`);
      await page.waitForSelector(waitForSelector, { timeout });
    }

    // Give extra time for JavaScript decryption
    await page.waitForTimeout(2000);

    // Extract page content
    const content = await page.evaluate(() => {
      // Try to find 1Password share content
      const shareContent = document.querySelector("[data-testid=\"share-content\"]");
      if (shareContent) {
        return shareContent.innerText;
      }

      // Fallback to body text
      return document.body.innerText;
    });

    await browser.close();

    // Log success
    logEntry.status = "success";
    logEntry.contentLength = content.length;
    appendLog(logPath, logEntry);

    return {
      success: true,
      content,
      url,
      timestamp: logEntry.timestamp
    };

  } catch (error) {
    if (browser) {
      await browser.close();
    }

    // Log failure
    logEntry.status = "error";
    logEntry.error = error.message;
    appendLog(logPath, logEntry);

    return {
      success: false,
      error: error.message,
      url,
      timestamp: logEntry.timestamp
    };
  }
}

function appendLog(logPath, entry) {
  try {
    const logDir = path.dirname(logPath);
    if (!fs.existsSync(logDir)) {
      fs.mkdirSync(logDir, { recursive: true });
    }
    fs.appendFileSync(logPath, JSON.stringify(entry) + "\\n");
  } catch (err) {
    console.error(`[browser-fetch] Failed to write log: ${err.message}`);
  }
}

// CLI mode
if (require.main === module) {
  const url = process.argv[2];
  if (!url) {
    console.error("Usage: browser-fetch.js <url>");
    process.exit(1);
  }

  browserFetch(url)
    .then(result => {
      if (result.success) {
        console.log("\\n=== CONTENT ===");
        console.log(result.content);
        console.log("\\n=== END ===");
        process.exit(0);
      } else {
        console.error(`Error: ${result.error}`);
        process.exit(1);
      }
    });
}

module.exports = { browserFetch, validateUrl, isPrivateAddress, loadUrlLists, domainMatches };
