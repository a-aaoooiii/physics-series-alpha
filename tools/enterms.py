#!/usr/bin/env python3
"""英語版の用語表（SPEC/english-terms.md）を読む道具。

使い方:
  python3 tools/enterms.py 41            # 第41巻の題・節の題・新しく入る言葉の英語
  python3 tools/enterms.py 41 3          # 第41巻 第3節の原稿（本文と解答）に出てくる言葉と、その英語
  python3 tools/enterms.py 41 front      # front.typ と ans-front.typ（back も同じ）
  python3 tools/enterms.py --find 縮退   # 言葉をさがす
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
MD = ROOT / "SPEC" / "english-terms.md"
KANJI = "一-龠々"


def bare(s):
    """うしろの（…）・(...) を外す"""
    return re.sub(r"\s*[（(][^（）()]*[）)]$", "", s).strip()


class Terms:
    def __init__(self):
        self.general, self.banned, self.rows = [], [], []
        self.vol_title, self.part_title, self.vol_part = {}, {}, {}
        mode, part = None, None
        for ln in MD.read_text().splitlines():
            if m := re.match(r"## 第(\d+)部　(.+?) → (.+)$", ln):
                part = int(m[1])
                self.part_title[part] = m[3]
                mode = "vol"
            elif m := re.match(r"### 第(\d+)巻　(.+?) → (.+?): (.+)$", ln):
                self.vol_title[int(m[1])] = (m[3], m[4])
                self.vol_part[int(m[1])] = part
            elif ln.startswith("## "):
                mode = {"## 全巻で使う基本の言葉": "gen", "## 使わない英語": "ban"}.get(ln)
            elif ln.startswith("|") and not ln.startswith("|---"):
                c = [x.strip() for x in ln.strip("|").split("|")]
                if mode == "vol" and re.fullmatch(r"\d+-\d+", c[0]):
                    v, s = map(int, c[0].split("-"))
                    self.rows.append((v, s, c[1], c[2], c[3]))
                elif mode == "gen" and c[0] != "日本語":
                    self.general.append((c[0], c[1]))
                elif mode == "ban" and c[0] != "使わない":
                    self.banned.append((c[0], c[1]))
        self.sec_title = {(v, s): e for v, s, _, e, k in self.rows if k == "題"}
        # 日本語 → [(英語の候補, 出どころ)]
        self.words = {}
        for ja, en in self.general:
            self.words.setdefault(bare(ja), []).append(([bare(x) for x in en.split(" / ")], "基本"))
        for v, s, ja, en, k in self.rows:
            if k != "題":
                self.words.setdefault(bare(ja), []).append(([bare(en)], f"{v}-{s}"))
        keys = sorted(self.words, key=len, reverse=True)
        one = [k for k in keys if len(k) == 1]
        many = [re.escape(k) for k in keys if len(k) > 1]
        # 1字の言葉（場・項・節など）は、前後に漢字やカタカナがないときだけ拾う
        self.rx = re.compile("|".join(many) + rf"|(?<![{KANJI}ァ-ヶー0-9])(?:{'|'.join(one)})(?![{KANJI}ァ-ヶー])")

    def found(self, text):
        """本文に出てくる言葉 → 回数（長い言葉を先に取る）"""
        out = {}
        for m in self.rx.finditer(text):
            out[m[0]] = out.get(m[0], 0) + 1
        return out

    def options(self, ja):
        out = []
        for ens, _ in self.words.get(ja, []):
            out += [e for e in ens if e not in out]
        return out


def plain_ja(text):
    text = re.sub(r"(?m)(?<!:)//.*$", "", text)
    text = re.sub(r"\$(?:\\.|[^$\\])*\$", " ", text, flags=re.S)
    return re.sub(r"#(?:strong|emph)\[([^\[\]]*)\]", r"\1", text)


def main():
    a = sys.argv[1:]
    t = Terms()
    if a and a[0] == "--find":
        for ja, en in t.general:
            if a[1] in ja or a[1].lower() in en.lower():
                print(f"基本\t{ja}\t{en}")
        for v, s, ja, en, k in t.rows:
            if a[1] in ja or a[1].lower() in en.lower():
                print(f"{v}-{s}\t{ja}\t{en}\t{k}")
        return
    v = int(a[0])
    title, sub = t.vol_title[v]
    print(f'第{v}巻  vol: "Volume {v}", title: "{title}", subtitle: "{sub}", part: "Part {t.vol_part[v]}: {t.part_title[t.vol_part[v]]}"')
    if len(a) == 1:
        for r in t.rows:
            if r[0] == v:
                print(f"{'■' if r[4] == '題' else '  '}{v}-{r[1]}\t{r[2]}\t{r[3]}")
        return
    names = [f"sec{int(a[1]):02d}.typ", f"sec{int(a[1]):02d}-ans.typ"] if a[1].isdigit() else [f"{a[1]}.typ", f"ans-{a[1]}.typ"]
    text = "\n".join((ROOT / "ja/volumes" / f"v{v:02d}" / n).read_text() for n in names if (ROOT / "ja/volumes" / f"v{v:02d}" / n).exists())
    if a[1].isdigit():
        n = int(a[1])
        for k in (n - 1, n, n + 1):
            if (v, k) in t.sec_title:
                print(f"第{k}節\t{t.sec_title[(v, k)]}")
    else:
        for (x, s), e in t.sec_title.items():
            if x == v:
                print(f"第{s}節\t{e}")
    p = plain_ja(text)
    refs = sorted({(int(x), int(s)) for x, s in re.findall(r"第(\d+)巻\s*第(\d+)節", p)} | {(int(m[1]), int(y)) for m in re.finditer(r"第(\d+)巻\s*第([\d・]+)節", p) for y in m[2].split("・")})
    print("\n■ ほかの巻の節の題（題を添えるときは、これを使う）")
    for x, s in refs:
        if (x, s) in t.sec_title and x != v:
            print(f"第{x}巻 第{s}節\t{t.sec_title[(x, s)]}")
    print("\n■ 出てくる言葉（回数）")
    for ja, n in sorted(t.found(p).items(), key=lambda kv: -kv[1]):
        src = [f"{' / '.join(e)}〔{w}〕" for e, w in t.words[ja]]
        near = [x for x in src if f"〔{v}-" in x or "〔基本〕" in x] or src
        print(f"{ja}（{n}）\t" + "； ".join(dict.fromkeys(near)))


if __name__ == "__main__":
    main()
