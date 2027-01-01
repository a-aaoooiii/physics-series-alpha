#!/usr/bin/env python3
"""全巻の設計図（SPEC/spine/*.md）を読み、順序と依存を機械で確かめる。

審査役2「順序と依存」と役7「シリーズの一本の筋」の下調べに使う道具。
見ること：
  1. 全63巻がそろっていて、題名が SPEC/series.md と一致する
  2. 節の番号が 1 から欠けずに並ぶ
  3. 「使う既習事項」の参照先〔巻-節〕が実在し、その節より前にあり、
     参照先の「新しく入るもの」に同じ言葉で載っている
  4. 「前提の巻」と、節で実際に参照している巻が食い違わない
  5. 同じ言葉が2回「新しく入る」ことがない
  6. 「次へ」に挙げた巻が、本当にこの巻を参照している

使い方:
  python3 tools/spine.py              # 全体を検査
  python3 tools/spine.py --vol 15     # 第15巻の節一覧を表示
"""
import pathlib
import re
import sys
import unicodedata

ROOT = pathlib.Path(__file__).resolve().parent.parent
SPINE = ROOT / "SPEC" / "spine"
SERIES = ROOT / "SPEC" / "series.md"


def norm(s):
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", s))


def load_series():
    vols = {}
    for line in SERIES.read_text().splitlines():
        m = re.match(r"^\|\s*(\d+)\s*\|\s*([^|]*?)\s*\|\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|\s*(\d+)\s*\|$", line)
        if m:
            vols[int(m[1])] = dict(part=m[2], title=m[3], units=m[4], pages=int(m[5]))
    return vols


def parse_uses(s):
    out = []
    for item in [x.strip() for x in s.split("；")]:
        if not item or item == "なし":
            continue
        m = re.match(r"^(.*?)〔(\d+)-(\d+)〕$", item)
        out.append((m[1].strip(), int(m[2]), int(m[3])) if m else (item, None, None))
    return out


def load_spine():
    vols = {}
    cur = None
    for f in sorted(SPINE.glob("part*.md")):
        for ln, line in enumerate(f.read_text().splitlines(), 1):
            m = re.match(r"^## 第(\d+)巻　(.+)$", line)
            if m:
                cur = int(m[1])
                vols[cur] = dict(title=m[2].strip(), fields={}, secs={}, file=f.name, line=ln)
                continue
            if cur is None:
                continue
            m = re.match(r"^- (ユニット|前提の巻|筋|次へ)：(.*)$", line)
            if m:
                vols[cur]["fields"][m[1]] = m[2].strip()
                continue
            m = re.match(r"^\|\s*(\d+)\s*\|(.*)\|\s*$", line)
            if m:
                cells = [c.strip() for c in m[2].split("|")]
                if len(cells) != 3:
                    raise SystemExit(f"{f.name}:{ln}: 表の列の数が違う")
                title, new, uses = cells
                vols[cur]["secs"][int(m[1])] = dict(
                    title=title,
                    new=[x.strip() for x in new.split("；") if x.strip()],
                    uses=parse_uses(uses),
                    where=f"{f.name}:{ln}",
                )
    return vols


def nums(s):
    return [int(x) for x in re.findall(r"\d+", s or "")]


def check(vols, series):
    errs, warns = [], []
    for v in sorted(series):
        if v not in vols:
            errs.append(f"第{v}巻：設計図がない")
        elif norm(vols[v]["title"]) != norm(series[v]["title"]):
            errs.append(f"第{v}巻：題名が series.md と違う（{vols[v]['title']} / {series[v]['title']}）")
    introduced = {}
    for v, d in vols.items():
        secs = sorted(d["secs"])
        if secs != list(range(1, len(secs) + 1)):
            errs.append(f"第{v}巻：節の番号が欠けている {secs}")
        for s, sec in d["secs"].items():
            for t in sec["new"]:
                introduced.setdefault(norm(t), []).append((v, s, t))
    for key, locs in introduced.items():
        if len(locs) > 1:
            errs.append(f"「{locs[0][2]}」が2回以上新しく入る：" + "、".join(f"{a}-{b}" for a, b, _ in locs))
    users = {}
    for v, d in sorted(vols.items()):
        prereq = set(nums(d["fields"].get("前提の巻")))
        used = set()
        for s, sec in sorted(d["secs"].items()):
            for term, rv, rs in sec["uses"]:
                if rv is None:
                    errs.append(f"{v}-{s}：「{term}」に参照先〔巻-節〕がない")
                    continue
                if (rv, rs) >= (v, s):
                    errs.append(f"{v}-{s}：「{term}」が自分より後ろの〔{rv}-{rs}〕を参照している")
                    continue
                if rv not in vols or rs not in vols[rv]["secs"]:
                    errs.append(f"{v}-{s}：参照先〔{rv}-{rs}〕が存在しない（「{term}」）")
                    continue
                news = [norm(t) for t in vols[rv]["secs"][rs]["new"]]
                if norm(term) not in news:
                    errs.append(f"{v}-{s}：「{term}」が〔{rv}-{rs}〕の新しく入るもの（{'、'.join(vols[rv]['secs'][rs]['new'])}）にない")
                if rv != v:
                    used.add(rv)
                    users.setdefault(rv, set()).add(v)
        if any(p >= v for p in prereq):
            errs.append(f"第{v}巻：前提の巻に自分以降の巻がある {sorted(prereq)}")
        if used - prereq:
            errs.append(f"第{v}巻：節で参照しているのに前提の巻にない {sorted(used - prereq)}")
        if prereq - used:
            warns.append(f"第{v}巻：前提の巻 {sorted(prereq - used)} を節の既習事項で参照していない")
        for f in ("ユニット", "前提の巻", "筋", "次へ"):
            if f not in d["fields"]:
                errs.append(f"第{v}巻：「{f}」の行がない")
    for v, d in sorted(vols.items()):
        for n in nums(d["fields"].get("次へ")):
            if n <= v:
                errs.append(f"第{v}巻：「次へ」に前の巻 {n} がある")
            elif n not in users.get(v, set()):
                warns.append(f"第{v}巻：「次へ」の第{n}巻が、この巻を参照していない")
    return errs, warns


def main():
    series = load_series()
    vols = load_spine()
    if len(sys.argv) > 2 and sys.argv[1] == "--vol":
        v = int(sys.argv[2])
        d = vols[v]
        print(f"第{v}巻　{d['title']}")
        for k, val in d["fields"].items():
            print(f"  {k}：{val}")
        for s, sec in sorted(d["secs"].items()):
            print(f"  {s:2d} {sec['title']}　新：{'、'.join(sec['new'])}")
        return
    errs, warns = check(vols, series)
    nsec = sum(len(d["secs"]) for d in vols.values())
    print(f"設計図：{len(vols)}巻・{nsec}節")
    for e in errs:
        print("  [誤り]", e)
    for w in warns:
        print("  [注意]", w)
    print(f"誤り {len(errs)} 件、注意 {len(warns)} 件")
    sys.exit(1 if errs else 0)


if __name__ == "__main__":
    main()
