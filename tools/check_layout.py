"""Measure one released PDF using its matching Typst source and PDF structure tree."""
import argparse
from collections import Counter, defaultdict
import hashlib
import json
from pathlib import Path as P
import re
import subprocess

import pypdf
import pdfplumber
from pdfplumber.page import PDFPageAggregatorWithMarkedContent as Agg

ROOT = P(__file__).resolve().parent.parent
MEASURE = '''
#context {
 let pos(it) = {
   let p = it.location().position()
   (p.page,p.x.pt(),p.y.pt())
 }
 let eq = query(math.equation.where(block: true)).map(pos)
 let marks = query(metadata).filter(it=>type(it.value)==str).map(it=>(it.value, ..pos(it)))
 [#metadata((eq:eq,marks:marks)) <rc-measure>]
}
'''


def positions(v, packages):
    source = f'#include "/ja/volumes/{v}/main.typ"\n' + MEASURE
    args = ['typst', 'eval', '--root', '.', '--font-path', 'template/fonts', '--ignore-system-fonts']
    if packages:
        args.extend(['--package-path', str(packages.resolve())])
    args.extend(['--in', '-', 'query(<rc-measure>).first().value'])
    output = subprocess.check_output(args, input=source.encode(), cwd=ROOT)
    return json.loads(output)


# Nested ActualText spans share their enclosing marked-content ID.
oldbegin = Agg.begin_tag

def nested(self, tag, props=None):
    if not hasattr(self, 'mc_stack'):
        self.mc_stack = []
    self.mc_stack.append((self.cur_tag, self.cur_mcid))
    oldbegin(self, tag, props)
    if self.cur_mcid is None:
        self.cur_mcid = self.mc_stack[-1][1]

def unnest(self):
    self.cur_tag, self.cur_mcid = self.mc_stack.pop()
Agg.begin_tag = nested
Agg.end_tag = unnest


def measure(p, packages):
    v = re.fullmatch(r'ja-textbook-(v[0-9]{2})-v[0-9.]+\.pdf', p.name)[1]
    source = ROOT / 'ja/volumes' / v
    q = positions(v, packages)
    raw = p.read_bytes()
    r = pypdf.PdfReader(p)
    root = r.trailer['/Root']
    nums = root['/StructTreeRoot']['/ParentTree']['/Nums']
    parents = dict(zip(nums[::2], nums[1::2]))
    target = {p.indirect_reference.idnum: n for n, p in enumerate(r.pages, 1)}
    # Typst positions link destinations 10 pt above their labels.
    locations = defaultdict(list)
    links = Counter()
    issues = defaultdict(list)

    def issue(label, *value):
        issues[label].append(value)
    attachments = []

    # Walk object dictionaries so compressed image bytes cannot trigger attachment flags.
    def inspect(obj):
        if isinstance(obj, dict):
            for key, val in obj.items():
                if key in ('/EmbeddedFiles', '/FileAttachment', '/EF', '/AF') or (key in ('/Type', '/Subtype') and val in ('/FileAttachment', '/EmbeddedFile', '/Filespec')):
                    attachments.append(key)
                if isinstance(val, (dict, list)):
                    inspect(val)
        elif isinstance(obj, list):
            for val in obj:
                if isinstance(val, (dict, list)):
                    inspect(val)
    for gen, refs in r.xref.items():
        if gen == 65535:
            continue
        for num in refs:
            if num:
                inspect(r.get_object(pypdf.generic.IndirectObject(num, gen, r)))
    for num in r.xref_objStm:
        inspect(r.get_object(num))
    if attachments or r.attachments:
        issue('attachments', list(map(str, attachments)), len(r.attachments))
    for n, page in enumerate(r.pages, 1):
        for a in page.get('/Annots', []):
            a = a.get_object()
            if a.get('/Subtype') != '/Link':
                issue('annotation', n, a.get('/Subtype'))
                continue
            dest = a.get('/Dest')
            if not dest or dest[0].idnum not in target:
                issue('broken', n)
                continue
            to = target[dest[0].idnum]
            links[n, to] += 1
            if dest[1] == '/XYZ' and (not (0 <= dest[2] <= 516 and 0 <= dest[3] <= 729)):
                issue('bounds', n, str(dest))
            x, y, x1, y1 = map(float, a['/Rect'])
            height = float(page.mediabox.height)
            locations[n, to].append((height - y1, float(dest[2]), height - float(dest[3]) + 10))
            if not (x <= x1 and y <= y1 and (0 <= x) and (0 <= y) and (x1 <= 516) and (y1 <= 729)):
                issue('rect', n, str(a['/Rect']))
    markers = defaultdict(list)
    for k, n, x, y in q['marks']:
        markers[k].append((n, x, y))
    questions = re.findall('(?m)^#exercise\\("([^"]+)"', '\n'.join((f.read_text() for f in source.glob('*.typ'))))
    answers = re.findall('(?m)^#answer\\("([^"]+)"', '\n'.join((f.read_text() for f in source.glob('*.typ'))))
    assert sorted(questions) == sorted(answers) == sorted(set(questions))
    expected = Counter()
    answerlocations = []
    for k in questions:
        qp, ap = markers[k]
        expected[qp[0], ap[0]] += 1
        answerlocations.append(ap)
        for u, c in ((qp, ap), (ap, qp)):
            if not any((abs(z - c[2]) < 0.01 and abs(x - c[1]) < 0.01 and (abs(y - u[2]) <= 25) for y, x, z in locations[u[0], c[0]])):
                issue('anchor', k, u, c)
    for (n, m), count in expected.items():
        if links[n, m] < count or links[m, n] < count:
            issue('reciprocity', n, m, count, links[n, m], links[m, n])
    start = min(((n, y) for n, x, y in answerlocations))
    eq = defaultdict(list)
    for n, x, y in q['eq']:
        if (n, y) >= start:
            eq[n].append((x, y))
    denoise = re.compile('[\\s\\u2060\\u200b\\ufeff]')
    ban = re.compile('寄与|ることができ|働|位置エネルギー|効[くかきけこい]|役割を果た|担[うっいえばお]|支配|畳まれ|立ち戻|[るたい]なので|（[^（）|]*（[^（）|]*）[^（）|]*）|自習|である。|(?<![a-zA-Z])p(?:4[1-9]|[5-9][0-9])\\b|別冊|\\?\\?|(?:一|二|三|四|五|六|七|八|九)(?:つ|乗|階|次)')
    rawtext = subprocess.check_output(['pdftotext', '-raw', str(p), '-']).decode()
    for n, t in enumerate(rawtext.split('\x0c'), 1):
        s = denoise.sub('', t.replace('\n', '|'))
        for m in ban.finditer(s):
            issue('text', n, s[max(0, m.start() - 9):m.end() + 8][:100])
    head = set('、。，．」』）〕］】〉》：；？！・ぁぃぅぇぉっゃゅょゎァィゥェォッャュョヮヵヶー々ヽヾゝゞ％%')
    tail = set('「『（〔［【〈《')
    cjk = re.compile('[ぁ-んァ-ン一-龥々]')
    counter = re.compile('つ|個|回(?![すしる路りら])|本|枚|人|点(?!電荷|目の軸)|倍|秒|年|日|時間|分(?![子母解布配割極散類岐離割光])|周(?!期|囲|波)|段|種類|通り|けた|桁|辺|冊|組|台|層|列|行|乗|次|階|項|番|度|粒|巻|節|部|例|面|方向|軸|重|成分|次元|等分|個所|か所|歩|字|問|量子|周期|自由度|状態|モード|変数|原子|電子|準位|粒子|光年|光子|世代|平面|室|系|正方|か月|月|週間')
    gaps = []
    pct = []
    mins = []
    deviations = []
    distances = []
    glyphs = 0
    with pdfplumber.open(p) as pdf:
        for n, page in enumerate(pdf.pages, 1):
            ch = page.chars
            glyphs += len(ch)
            width = page.width
            groups = defaultdict(list)
            # Match display formulas to their own marked glyphs and fraction bars.
            if n in eq:
                ids = parents[r.pages[n - 1]['/StructParents']].get_object()
                for c in ch + page.lines + page.rects + page.curves:
                    mid = c.get('mcid')
                    if mid is None:
                        continue
                    tag = ids[mid].get_object()
                    if tag.get('/S') == '/Formula':
                        groups[ids[mid].idnum].append(c)
                spans = []
                for k, g in groups.items():
                    x0 = min((c['x0'] for c in g))
                    x1 = max((c['x1'] for c in g))
                    y0 = min((c['top'] for c in g))
                    y1 = max((c['bottom'] for c in g))
                    spans.append((y0, y1, x0, x1, ''.join((c.get('text', '_') for c in g))))
                for x, y in eq[n]:
                    if not spans:
                        issue('missing', n, y)
                        continue
                    z = min(spans, key=lambda z: abs(z[0] - y))
                    spans.remove(z)
                    a, b, l, h, body = z
                    bars = [c for c in page.lines if c['height'] < 0.1 and a - 6 < c['top'] < b + 4 and (c['x0'] < h + 3) and (c['x1'] > l - 3) and (c['width'] < width - 105)]
                    if bars:
                        l = min(l, min((c['x0'] for c in bars)))
                        h = max(h, max((c['x1'] for c in bars)))
                    delta = (h + l - width) / 2
                    deviations.append(abs(delta))
                    distances.append(abs(a - y))
                    if abs(delta) > 1.0 or abs(a - y) > 10:
                        issue('eq', n, round(y, 2), round(a - y, 2), round(delta, 3), body[:34], [[round(m[0] - y, 1), round((m[2] + m[3] - width) / 2, 1), m[4][:14]] for m in spans if abs(m[0] - y) < 11][:4])
            rows = defaultdict(list)
            for c in ch:
                s = c['text'].replace('\u2060', '').replace('\u200b', '').replace('\ufeff', '')
                if not s:
                    continue
                x0 = c['x0']
                x1 = c['x1']
                y = c['matrix'][5]
                sz = c['size']
                rows[round(y, 1)].append((x0, x1, s, y, sz))
                if not s.isspace():
                    mins.append(width - x1)
            for a, b in zip(ch, ch[1:]):
                dy = a['matrix'][5] - b['matrix'][5]
                if 0.1 < dy < 0.68 * b['size'] and a['text'].isdigit() and (b['text'] in ('個', '階', '回', '倍', 'つ', '本', '枚', '乗', '年', '日', '秒', '次', '項', '組', '桁', '点', '行', '段', '周', '人', '層', '列', '粒', '度', '問', '部', '歩')):
                    gap = b['x0'] - a['x1']
                    if -0.02 <= gap <= 6:
                        gaps.append(gap)
                        if gap < 1.5:
                            issue('dygap', n, round(gap, 3), a['text'] + b['text'], round(a['x1'], 1), round(b['top'], 1))
            for y, rr in rows.items():
                rr.sort()
                vis = [a for a in rr if not a[2].isspace()]
                if not vis:
                    continue
                line = ''.join((a[2] for a in vis))
                if width - vis[-1][1] < 46:
                    issue('margin', n, round(width - vis[-1][1], 3), line[-26:])

                def nearby(a, left):
                    for yy, row in rows.items():
                        if abs(yy - y) > 0.68 * a[4] or yy == y:
                            continue
                        if any((s.strip() and (u < a[0] - 0.5 and v <= a[0] + 1 if left else v > a[1] + 0.5 and u >= a[1] - 1) for u, v, s, _, _ in row)):
                            return True
                    return False
                if line[0] in head and (not nearby(vis[0], True)):
                    issue('head', n, round(vis[0][0], 1), line[:30])
                if line[-1] in tail and (not nearby(vis[-1], False)):
                    issue('tail', n, round(vis[-1][1], 1), line[-30:])
                if ' ' in [a[2] for a in rr]:
                    for j, b in enumerate(rr[1:-1], 1):
                        if b[2] == ' ' and cjk.search(rr[j - 1][2][-1]) and cjk.match(rr[j + 1][2][0]) and (1 < rr[j + 1][0] - rr[j - 1][1] < 0.75 * b[4]) and (not any((c['text'].strip() and rr[j - 1][1] - 0.1 < c['x0'] < rr[j + 1][0] and (abs(c['matrix'][5] - y) < b[4] * 0.65) for c in ch))):
                            issue('space', n, round(rr[j + 1][0] - rr[j - 1][1], 2), ''.join((a[2] for a in rr[max(j - 7, 0):j + 8])))
                for j, (a, b) in enumerate(zip(vis, vis[1:])):
                    if not a[2][-1].isdigit() and a[2][-1] not in '何数':
                        continue
                    gap = b[0] - a[1]
                    if gap < -0.05 or gap > 9:
                        continue
                    if b[2] == '%':
                        # Check for superscript digits between a baseline digit and the percent sign.
                        if gap >= 1.2:
                            gap = min([gap] + [b[0] - v for yy, row in rows.items() if 0 < yy - y <= 0.66 * b[4] for u, v, s, _, _ in row if a[1] - 0.03 <= u and v <= b[0] + 0.01 and s.isdigit()])
                        pct.append(gap)
                        if gap >= 1.2:
                            issue('pct', n, round(gap, 3), line[:65])
                    elif a[2][-1].isdigit() and counter.match(''.join((c[2] for c in vis[j + 1:j + 4]))):
                        gaps.append(gap)
                        if gap < 1.5:
                            issue('gap', n, round(gap, 3), ''.join((c[2] for c in vis[max(0, j - 9):j + 12])), round(a[1], 1), round(page.height - y, 1))
            page.close()
    d = dict(scan_version=3, volume=v, asset=p.name, title=r.metadata.title, bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest(), pages=len(r.pages), links=sum(links.values()), qa_pairs=len(questions), display_equations=len(deviations), max_center_error_pt=round(max(deviations), 5), max_vertical_match_distance_pt=round(max(distances), 5), min_right_margin_pt=round(min(mins), 5), counter_pairs=len(gaps), min_counter_gap_pt=round(min(gaps), 5), percent_pairs=len(pct), max_percent_gap_pt=round(max(pct, default=0), 5), glyphs=glyphs, issues=issues)
    return d

if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('pdf', type=P)
    parser.add_argument('--packages', type=P)
    args = parser.parse_args()
    report = measure(args.pdf, args.packages)
    print(json.dumps(report, ensure_ascii=False, indent=2))
    raise SystemExit(bool(report['issues']))
