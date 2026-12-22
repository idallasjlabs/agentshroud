#!/usr/bin/env python3
"""map.py — inventory.json + view.json -> project-map.html.

Every fact comes from inventory.json; this file only decides placement, wording on
tiles and the hand-routed main flows. Components without a tile of their own live
in a folder tile, so nothing is left out. Layout ideas follow the reference map
builder (~/Development/ai-environment-map/build/map.py); the code is new."""
import json, os, sys, collections
HERE = os.path.dirname(os.path.abspath(__file__)); PM = os.path.dirname(HERE); J = lambda *p: os.path.join(PM, *p)
CW, CH, GAP, P, HEAD = 244, 78, 14, 18, 62     # card size, gap, area padding, area header
LANE = 150                                     # gap between areas, where lines run
TOP = 90                                       # room above row 1 for the top lane
W = lambda cols: cols * CW + (cols - 1) * GAP + 2 * P
Hh = lambda rows: HEAD + rows * CH + (rows - 1) * GAP + P

# connection type -> top-bar kind (the CSS variable that colours it)
LAYER = {'calls': 'calls', 'calls-model': 'calls', 'proxies-to': 'calls', 'delivers-to': 'calls', 'sends-to': 'calls', 'uses': 'calls', 'served-by': 'calls',
         'loads': 'calls', 'watches': 'calls',
         'reads': 'data', 'writes': 'data', 'stores-data-in': 'data',
         'authenticates-with': 'signin',
         'connects-over': 'network', 'exposes': 'network', 'runs-on': 'network',
         'builds': 'build', 'deploys': 'build', 'tests': 'build', 'scans': 'build', 'starts': 'build', 'configured-by': 'build', 'depends-on': 'build',
         'instructs': 'build', 'syncs-to': 'build'}

def build():
    inv = json.load(open(J('inventory.json'))); view = json.load(open(J('view.json')))
    hide = set(view.get('hide', []))
    C = {c['id']: c for c in inv['components'] if c['id'] not in hide}
    Ein = [e for e in inv['connections'] if e['from'] in C and e['to'] in C]
    ren, ICON, TI, LINE, TN = view.get('rename', {}), view.get('icons', {}), view.get('type_icons', {}), view.get('tile_line', {}), view.get('tile_name', {})
    icon_of = lambda c: ICON.get(c['id']) or c['attributes'].get('icon') or TI.get(c['type'], 'box')
    tiles, groups, home, area = {}, [], {}, {}
    G = {g['id']: g for g in view['groups']}

    def rows(g): return -(-len(g['items']) // g['cols'])
    # ---- area positions: row 1 is five columns (two of them stacked), row 2 three areas
    col1 = [g for g in view['groups'] if g['row'] == 1 and 'below' not in g]
    x = 0; pos = {}
    for g in col1:
        pos[g['id']] = [x, TOP, W(g['cols']), Hh(rows(g))]; x += W(g['cols']) + LANE
    total = x - LANE
    for g in view['groups']:
        if 'below' in g:
            a = pos[g['below']]; pos[g['id']] = [a[0], a[1] + a[3] + 140, W(g['cols']), Hh(rows(g))]
    top_bottom = max(p[1] + p[3] for p in pos.values())
    r2 = [g for g in view['groups'] if g['row'] == 2]; y2 = top_bottom + 170
    ws = [W(g['cols']) for g in r2]; free = (total - sum(ws)) / (len(r2) - 1); x = 0
    for g, w in zip(r2, ws):
        pos[g['id']] = [x, y2, w, Hh(rows(g))]; x += w + free
    size = [total, max(p[1] + p[3] for p in pos.values())]

    def tag_match(spec, c):
        return c['id'] in spec.get('ids', []) or c.get('tag') in spec.get('tags', []) or c['type'] in spec.get('types', [])
    for gv in view['groups']:
        gx, gy, gw, gh = pos[gv['id']]
        g = dict(id=gv['id'], title=gv['title'], sub=gv['sub'], x=gx, y=gy, w=gw, h=gh, kind='group', zone='personal', icon=gv.get('icon'), sid=None, tiles=[]); groups.append(g)
        for n, it in enumerate(gv['items']):
            x = gx + P + (n % gv['cols']) * (CW + GAP); y = gy + HEAD + (n // gv['cols']) * (CH + GAP)
            if isinstance(it, str):
                c = C[it]; home[it] = it; area[it] = gv['title']
                line = LINE.get(it) or ('' if c['version'].startswith(('version unknown', 'not versioned')) else c['version'])
                tiles[it] = dict(k=it, g=gv['id'], x=x, y=y, w=CW, h=CH, s=False, t=TN.get(it, ren.get(it, c['name'])), i=icon_of(c), v=line, st=c['status'], m=[it])
            else:
                m = sorted((c for c in C.values() if c['id'] not in home and tag_match(it, c)), key=lambda c: (c['type'], c['name'].lower()))
                k = 'f-' + it['folder']
                for c in m: home[c['id']] = k; area[c['id']] = gv['title']
                tiles[k] = dict(k=k, g=gv['id'], x=x, y=y, w=CW, h=CH, s=False, t=it['title'], i=it['icon'], n=len(m), st='', m=[c['id'] for c in m], folder=1)
            g['tiles'].append(tiles[k] ['k'] if not isinstance(it, str) else it)
    left = [i for i in C if i not in home]
    if left: raise SystemExit('components without a place on the map: %s' % left[:20])
    comps = {i: dict(n=ren.get(i, c['name']), ty=c['type'], v=c['version'], z=c['zone'], h=c['host'] or '', st=c['status'], d=c['plain_description'], td=c['technical_description'],
                     a={k: (v if isinstance(v, str) else json.dumps(v)) for k, v in c['attributes'].items() if k != 'icon' and v not in (None, '', [], {})},
                     s=c['sources'][:6], c=c['confidence'], lv='', i=icon_of(c), p=home[i], ar=area[i]) for i, c in C.items()}
    edges = [[e['from'], e['to'], e['type'], e['label'], LAYER.get(e['type'], 'calls'), e['confidence']] for e in Ein]
    wfs = [dict(id=w['id'], t=w['t'], d=w['d'], steps=[dict(s=s['component'], w=s['what'], pw=s['plain']) for s in w['steps'] if s['component'] in C]) for w in inv['workflows']]

    # ---- main flows: hand-routed lines through the gaps between areas
    gof = {k: t['g'] for k, t in tiles.items()}
    Gp = {g['id']: g for g in groups}
    L = lambda g: Gp[g]['x']; R = lambda g: Gp[g]['x'] + Gp[g]['w']; T = lambda g: Gp[g]['y']; B = lambda g: Gp[g]['y'] + Gp[g]['h']
    XM = lambda g, f=.5: Gp[g]['x'] + Gp[g]['w'] * f; YM = lambda g, f=.5: Gp[g]['y'] + Gp[g]['h'] * f
    flows = []
    def members(A, Bs, layers):
        out = []
        for i, e in enumerate(edges):
            a, b = gof[comps[e[0]]['p']], gof[comps[e[1]]['p']]
            if e[4] in layers and ((a in A and b in Bs) or (b in A and a in Bs)): out.append(i)
        return out
    def flow(text, layer, A, Bs, layers, paths, at):
        m = members(A, Bs, layers)
        if m: flows.append(dict(t=text, l=layer, m=m, p=paths, at=[round(at[0]), round(at[1])]))
        else: print('  (no connections for flow %r)' % text)
    lane = (top_bottom + y2) / 2          # horizontal lane between the two rows
    gapx = lambda a, b: (R(a) + L(b)) / 2
    # entry points -> front door (Tailscale and Funnel)
    y = YM('edge', .30); flow('Over Tailscale', 'network', ['ways'], ['edge'], ['network', 'calls'], [[[R('ways'), y], [L('edge'), y]]], [gapx('ways', 'edge'), y])
    # entry points -> gateway, under the front-door area
    y = B('edge') + 60; flow('Straight to the gateway', 'calls', ['ways'], ['core'], ['calls'], [[[R('ways'), y], [L('core'), y]]], [XM('edge'), y])
    # front door -> gateway
    y = YM('edge', .65); flow('To the gateway', 'calls', ['edge'], ['core'], ['calls', 'network'], [[[R('edge'), y], [L('core'), y]]], [gapx('edge', 'core'), y])
    # gateway <-> agents
    y = YM('agents', .35); flow('Agent traffic', 'calls', ['core'], ['agents'], ['calls'], [[[R('core'), y], [L('agents'), y]]], [gapx('core', 'agents'), y])
    # chat apps -> Telegram and Slack servers, along the top lane
    yt = TOP / 2
    flow('Chat apps reach Telegram and Slack servers', 'calls', ['ways'], ['cloud'], ['calls'], [[[XM('ways', .5), T('ways')], [XM('ways', .5), yt], [XM('cloud', .25), yt], [XM('cloud', .25), T('cloud')]]], [XM('core', .5), yt])
    # gateway -> outside services, through the gap between Agents and Data
    y = (B('agents') + T('data')) / 2
    flow('AI, chat and web requests leave through the gateway', 'calls', ['core'], ['cloud'], ['calls', 'data'], [[[R('core'), y], [L('cloud'), y]]], [XM('agents'), y])
    # gateway -> data
    yd = YM('data', .5); xd = XM('core', .80)
    flow('Stored data', 'data', ['core', 'edge', 'agents'], ['data'], ['data'], [[[xd, B('core')], [xd, yd], [L('data'), yd]]], [gapx('core', 'data'), yd])
    # agents -> outside services directly
    y = YM('agents', .55); flow('Direct calls', 'calls', ['agents'], ['cloud'], ['calls', 'signin'], [[[R('agents'), y], [L('cloud'), y]]], [gapx('agents', 'cloud'), y])
    # gateway -> local models, down and along the lane between rows
    xm = XM('core', .95)
    flow('Local AI fallback', 'calls', ['core', 'models'], ['models'], ['calls', 'network'], [[[xm, B('core')], [xm, lane + 22], [XM('models', .5), lane + 22], [XM('models', .5), B('models')]]],
         [XM('data', .5), lane + 22])
    # everything runs on marvin (row 2 'runs') — up the front-door column and along the lane
    xr = XM('edge', .5); xc = XM('core', .25)
    flow('Runs on marvin', 'network', ['runs'], ['edge', 'core', 'agents', 'data', 'models', 'ways', 'cloud'], ['network'],
         [[[xr, T('runs')], [xr, B('edge')]], [[xr, lane - 22], [xc, lane - 22], [xc, B('core')]]], [xr, lane - 22])
    # secrets and settings
    xs = (R('runs') + L('build')) / 2
    flow('Signs in with secrets', 'signin', ['runs'], ['core', 'agents', 'edge', 'build', 'data'], ['signin'],
         [[[R('runs'), YM('runs', .3)], [xs, YM('runs', .3)], [xs, B('core')]]], [xs, lane + 22])
    # build -> where it runs
    y = YM('runs', .7); flow('Builds and deploys', 'build', ['build'], ['runs', 'core', 'agents', 'edge'], ['build'], [[[L('build'), y], [R('runs'), y]]], [gapx('runs', 'build'), y])
    # build <-> outside services (GitHub runs the checks)
    xb = XM('build', .92); xo = R('cloud') + 50; yl = lane - 22
    flow('GitHub runs the checks', 'build', ['build', 'docs'], ['cloud'], ['build', 'calls'], [[[xb, T('build')], [xb, yl], [xo, yl], [xo, YM('cloud', .5)], [R('cloud'), YM('cloud', .5)]]],
         [XM('cloud', .5), yl])
    # docs -> build (rules for the agents)
    y = YM('docs', .4); flow('Rules for agents', 'build', ['docs'], ['build', 'core', 'runs', 'agents'], ['build'], [[[L('docs'), y], [R('build'), y]]], [gapx('build', 'docs'), y])
    data = dict(title=view['title'], snapshot=inv['snapshot'], version=view['version'], size=size, comps=comps, edges=edges, tiles=tiles, groups=groups, flows=flows, workflows=wfs,
                purpose=inv['purpose'], icons={**json.load(open(J('assets', 'icons.json'))), **json.load(open(J('assets', 'icons-extra.json')))})
    return data

if __name__ == '__main__':
    d = build()
    html = open(J('src', 'map_template.html')).read().replace('/*DATA*/null', json.dumps(d, ensure_ascii=False, separators=(',', ':')).replace('</', '<\\/')).replace('{{TITLE}}', d['title'].replace('&', '&amp;').replace('<', '&lt;'))
    open(J('project-map.html'), 'w').write(html)
    print('map: %d components, %d connections, %d tiles, %d flows, %d workflows, size %s, %.2f MB' % (len(d['comps']), len(d['edges']), len(d['tiles']), len(d['flows']), len(d['workflows']), [round(v) for v in d['size']], len(html) / 1e6))
    if '--matrix' in sys.argv:
        gr = {k: t['g'] for k, t in d['tiles'].items()}; m = collections.Counter()
        for a, b, ty, l, ly, c in d['edges']:
            A, B = gr[d['comps'][a]['p']], gr[d['comps'][b]['p']]
            if A != B: m[(ly, *sorted([A, B]))] += 1
        for k, v in sorted(m.items()): print(v, *k)
        cov = set(i for f in d['flows'] for i in f['m'])
        miss = collections.Counter((d['edges'][i][4], *sorted([gr[d['comps'][d['edges'][i][0]]['p']], gr[d['comps'][d['edges'][i][1]]['p']]])) for i in range(len(d['edges'])) if i not in cov and gr[d['comps'][d['edges'][i][0]]['p']] != gr[d['comps'][d['edges'][i][1]]['p']])
        print('cross-area connections not in any main flow:', sum(miss.values())); [print('  ', v, *k) for k, v in miss.most_common()]
