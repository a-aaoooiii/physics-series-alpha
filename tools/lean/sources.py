"""Flag drift between reviewed Lean statements and their typeset source passages.

Run after building all volumes or pass the volume numbers to check. --show only
prints candidate fingerprints. It never accepts a change on the editor's behalf.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
VOLUMES = HERE.parents[1] / 'ja/volumes'
if (HERE/'excerpts').is_dir() and not (HERE.parent/'build.py').exists():
    VOLUMES = HERE/'excerpts'


def pair(key, question='review', answer='review-ans'):
    return [(question, f'#exercise("{key}",'), (answer, f'#answer("{key}",')]


LINKS = {
    'v04_gram': pair('TA'),
    'v04_path': pair('TH'),
    'v04_energy': pair('TK'),
    'v05_collision': [('sec10', '#theorem(title: [重心運動と相対運動の分離])'),
                      ('sec10', '#step(5, [2つの物体の相対運動])')],
    'v05_sector': pair('out5', 'back', 'ans-back'),
    'v05_origin': pair('TH'),
    'v05_frame': pair('TL'),
    'v06_apsides': pair('TD'),
    'v06_binary': pair('TH'),
    'v06_orbit': pair('E6-0', 'sec06', 'examples-ans'),
    'v07_factor': pair('TB'),
    'v07_pendulum': pair('TB'),
    'v07_fall': pair('s8.3', 'sec08', 'sec08-ans'),
    'v08_det': [('sec05', '#theorem(title: [行列式と1次独立、積の行列式])')],
    'v08_basis': pair('TD'),
    'v08_sensor': pair('TA'),
    'v08_unique': pair('TG')
}


def statement_text():
    statements = re.findall(r'^theorem (v\d\d_\w+) (.*?)(?= := by)', (HERE/'Physics.lean').read_text(), re.M|re.S)
    if len(statements) != len(LINKS) or set(dict(statements)) != set(LINKS):
        raise ValueError('Lean の定理名と原稿の対応表が一致しません')
    return dict(statements)


def block(path, marker):
    src = path.read_text()
    if src.count(marker) != 1:
        raise ValueError((path,marker,'対応する箇所を一つに絞れません'))
    tail = src[src.index(marker):]
    return tail[:tail.index('\n]')+2]


def fingerprints(volumes, root=VOLUMES):
    definitions = statement_text()
    result = {}
    for name, links in LINKS.items():
        if int(name[1:3]) not in volumes:
            continue
        pieces = [name,definitions[name]]
        for stem,marker in links:
            pieces.append(block(root/name[:3]/(stem+'.typ'), marker))
        result[name] = hashlib.sha256('\0'.join(pieces).encode()).hexdigest()
    return result


def check(volumes, root=VOLUMES):
    approved = json.loads((HERE/'reviewed.json').read_text())
    if approved.keys() != LINKS.keys():
        raise ValueError('原稿の照合記録と定理の数または名前が一致しません')
    current = fingerprints(volumes, root)
    changed = [k for k,v in current.items() if approved[k] != v]
    if changed:
        raise ValueError('原稿または命題が変わりました。対応を再確認してください。' + ', '.join(changed))
    print(f'組版後の原稿と Lean の命題を照合。レビュー時から変更なし {len(current)} 件。')


if __name__ == '__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('volumes', nargs='*', type=int)
    ap.add_argument('--show', action='store_true')
    args = ap.parse_args()
    vols = set(args.volumes or range(4,9))
    if not vols <= set(range(4,9)):
        ap.error('対象は第4〜8巻です')
    if args.show:
        print(json.dumps(fingerprints(vols),indent=2,sort_keys=True))
    else:
        check(vols)
