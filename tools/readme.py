import argparse
import sys
from release_manifest import ROOT, catalog, url

EN = """**English** | [日本語](ja/README.md)

# Physics Series

The series covers 63 volumes and 582 sections. Volume numbers match across languages and formats.

| Format | Contents |
| --- | --- |
| Primer | An illustrated introduction without exercises. |
| Textbook | Definitions, derivations, worked examples, exercises and solutions. |
| Problems | Exercises, hints and worked solutions. |

## English textbooks
"""

JA = """[English](../README.md) | **日本語**

# 物理学シリーズ

本編は全63巻、582節です。各巻に導入があります。第1〜40巻の問題集には合計1,021問を収録しています。

| 種類 | 内容 |
| --- | --- |
| 導入 | 各巻の主題を図と短い文章で説明します。演習問題はありません。 |
| 本編 | 用語の定義、式の導出、計算例、演習問題と解答を収録しています。 |
| 問題集 | 基本・標準・発展・総合の問題と解説を収録しています。標準・発展・総合にはヒントもあります。 |

## 巻別のPDF

同じ巻の導入・本編・問題集は共通の主題を扱います。「—」は未刊です。

| 巻 | 主題 | 導入 | 本編 | 問題集 |
| ---: | --- | --- | --- | --- |"""


def render(c, keys, lang):
    refs = []

    def link(code, label):
        refs.append(f"[{code}]: {url(c, keys[lang, code])}")
        return f"[{label}][{code}]"

    rows = c["topics"]
    if lang == "en":
        lines = [EN]
        for n, title, *_ in rows[:c["english_textbooks"]]:
            lines.append(f"- " + link(f"v{n:02}", f"Volume {n}. {title} (PDF)") + f" · [source](en/volumes/v{n:02}/)")
        lines.extend(["", "## Translations in progress", ""])
        if c["english_textbooks"] == 2:
            lines.append("- [Volume 3](en/volumes/v03/). All 11 sections and their solutions are in draft.")
        lines.extend([
            "- [Volume 34, section 5](en/volumes/v34/sec05.typ). The Poisson distribution.",
            "", "## Series overview", "",
            "The [Japanese edition](ja/README.md) includes a primer and a textbook for each volume.",
            "Problem sets for volumes 1–40 contain 1,021 problems in total. A dash indicates an unpublished set.",
            "", "| Vol. | Topic | Sections | Problems in Japanese |", "| ---: | --- | ---: | ---: |"])
        for n, title, _, sections, count in rows:
            lines.append(f"| {n} | {title} | {sections} | {count or '—'} |")
    else:
        lines = [JA]
        for n, _, title, sections, count in rows:
            r = link(f"r{n:02}", "PDF")
            v = link(f"v{n:02}", f"全{sections}節")
            p = link(f"p{n:02}", f"{count}問") if count else "—"
            lines.append(f"| {n} | {title} | {r} | {v} | {p} |")
        limit = c["english_textbooks"]
        lines.extend(["", "## 英語版", "",
                      f"[英語版の目次](../README.md)には本編第1巻から第{limit}巻までのPDFと翻訳中の原稿を掲載しています。"])
    return ("\n".join(lines + [""] + refs) + "\n").encode("utf-8")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    c, keys = catalog()
    stale = []
    for lang, name in (("en", "README.md"), ("ja", "ja/README.md")):
        path = ROOT / name
        data = render(c, keys, lang)
        if path.is_file() and path.read_bytes() == data:
            continue
        if args.check:
            stale.append(name)
        else:
            path.parent.mkdir(exist_ok=True)
            path.write_bytes(data)
    if stale:
        sys.exit("stale: " + ", ".join(stale))
    print("README.md ja/README.md", len(keys), "PDF links")


if __name__ == "__main__":
    try:
        main()
    except (ValueError, TypeError, OSError, KeyError) as exc:
        raise SystemExit(str(exc))
