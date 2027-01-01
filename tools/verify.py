"""Check every final Japanese volume against the release catalog and the typeset links."""
import json
import re
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CATALOG = json.loads((ROOT / 'SPEC/catalog/delivery.json').read_text())
BANNED = (
    r'寄与', r'ことができ', r'働', r'位置エネルギー', r'効[くかきけこい]', r'役割を果た',
    r'担[うっいえばお]', r'支配', r'畳まれ', r'立ち戻', r'[るたい]なので',
    r'（[^（）\n]*（[^（）\n]*）[^（）\n]*）',
)
RULES = (
    *BANNED, r'自習|である。|別冊|\?\?', r'(?<![A-Za-z0-9])p(?:4[1-9]|5[0-9]|6[0-3])\b',
    r'[ぁ-んァ-ン一-龥々] [ぁ-んァ-ン一-龥々]', r'[一二三四五六七八九](?:つ|乗|次|階)',
    r'（(?:5\(1\) の有効ポテンシャルと合わせて、)?単元\s+[A-Z]\d+\s*の到達確認）',
    r'扉を開|手に入れ|必ず読み|声に出して|ノートに|本文を閉じて|答えを見ず|心がけましょう|頑張りましょう',
    r'あなた|ましたね。|よね。|大丈夫',
    r'一重項|[二三]重の縮退準位|二重の和', r'integral\.surf\s*\(',
)
BAD = re.compile('|'.join(RULES))


def require(value, reason):
    if not value:
        raise ValueError(reason)


def verify(row):
    number, _, _, total, _ = row
    v = f'v{number:02}'
    directory = ROOT / 'ja/volumes' / v
    pages = {p.name: p.read_text() for p in sorted(directory.glob('*.typ')) if p.name != 'measure.typ'}
    main = pages['main.typ']
    require(f'vol: "第{number}巻"' in main and f'total: {total})' in main, v)
    for i in range(1, total + 1):
        for suffix in ('', '-ans'):
            key = f'sec{i:02}{suffix}.typ'
            require(key in pages and main.count(f'#include "{key}"') == 1, (v, key))
    for name, text in pages.items():
        hit = BAD.search(text)
        if hit:
            raise ValueError((v, name, hit[0]))
    text = '\n'.join(pages.values())
    questions = re.findall(r'(?m)^#exercise\("([^"]+)"', text)
    answers = re.findall(r'(?m)^#answer\("([^"]+)"', text)
    require(sorted(questions) == sorted(answers) == sorted(set(questions)), (v, 'Q/A'))
    examples = re.findall(r'(?m)^#example\("(read-\d+)"', text)
    refs = re.findall(r'#study-ref\("(read-\d+)"\)', text)
    require(len(set(examples)) == len(examples) and set(refs) <= set(examples), (v, 'examples'))
    for m in re.finditer(r'解説例「', text):
        prefix = text[max(m.start() - 45, 0):m.start()]
        if not re.search(r'#study-ref\("read-\d+"\)\[$', prefix):
            external = re.search(r'第(\d+)巻第\d+節[の（]$', prefix)
            require(external and int(external[1]) != number, (v, prefix))
    sticky = re.findall(r'#block\(([^)]*?sticky:\s*true[^)]*)\)', text)
    require(all(re.search(r'width:\s*100%', b) for b in sticky), (v, 'sticky'))
    tables = re.findall(r'(?ms)^#glossary\(\n(.*?)^\)', text)
    rows = sum(len(re.findall(r'(?m)^ *\(\[', s)) for s in tables)
    return dict(sections=total, typ_files=len(pages), qa_pairs=len(questions), examples=len(examples),
                example_links=len(refs), sticky_blocks=len(sticky), glossary_tables=len(tables),
                glossary_entries=rows)


if __name__ == '__main__':
    results = {f'v{row[0]:02}': verify(row) for row in CATALOG['topics']}
    require(len(results) == 63, 'catalog')
    counts = sum((Counter(r) for r in results.values()), Counter())
    print(json.dumps(dict(volumes=results, totals=dict(counts)), ensure_ascii=False, indent=2))
