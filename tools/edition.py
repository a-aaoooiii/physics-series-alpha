"""Shared paths and book selection for both editions."""
import os
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent


def pop_lang(args):
    """引数の並びから `--lang en` を取り出す。(言葉, 残りの引数) を返す"""
    args = list(args)
    lang = "en"
    if "--lang" in args:
        i = args.index("--lang")
        lang = args[i + 1] if i + 1 < len(args) else ""
        del args[i:i + 2]
    if lang not in ("ja", "en"):
        raise SystemExit("--lang は ja か en です")
    return lang, args


def volumes(lang):
    return ROOT / lang / "volumes"


def vol_dir(v, lang):
    return volumes(lang) / f"v{v:02d}"


def pdf_dir(lang, group="volumes"):
    return ROOT / ".work" / "pdf" / lang / group


def names(lang):
    """(原稿, PDF の名前の後ろ)"""
    return (("main.typ", "Textbook"), ("answers.typ", "Solutions")) if lang == "en" else (("main.typ", "本冊"), ("answers.typ", "別冊解答"))


def font_dirs(lang):
    dirs = [ROOT / "template" / "fonts"]
    if lang == "en":
        dirs.append(ROOT / "template" / "fonts-en")  # 英語版だけの斜体（日本語版の組み上がりを変えないため、分けて置く）
    return dirs


def compile_args(lang):
    """typst.compile に渡す引数"""
    kw = dict(root=str(ROOT), font_paths=[str(d) for d in font_dirs(lang)])
    if lang == "en":
        kw["sys_inputs"] = {"lang": "en"}
    return kw


def cli_args(lang):
    """typst コマンドに渡す引数"""
    out = ["--root", str(ROOT), "--ignore-system-fonts"]
    for d in font_dirs(lang):
        out += ["--font-path", str(d)]
    if lang == "en":
        out += ["--input", "lang=en"]
    return out


def untranslated(v):
    from release_manifest import catalog
    cfg, _ = catalog()
    expected = {"front", "back", "ans-front", "ans-back", "main", "answers", "combined"}
    for n in range(1, cfg["topics"][v - 1][3] + 1):
        expected.update((f"sec{n:02}", f"sec{n:02}-ans"))
    return [s for s in sorted(expected) if not (vol_dir(v, "en") / (s + ".typ")).is_file()]


SERIES = {"r": "readers", "v": "volumes", "p": "problems"}


def worker_count(parser, workers, targets):
    if workers is None:
        return min(4, os.cpu_count() or 1) if len(targets) > 1 else 1
    if workers < 1:
        parser.error("--workers must be positive")
    return workers


def select_books(parser, *, all_default=False):
    import re

    parser.add_argument("--lang", choices=("ja", "en"))
    parser.add_argument("--series", choices=SERIES.values())
    parser.add_argument("books", nargs="*", help="numbers, IDs or paths such as ja/readers/r01")
    args = parser.parse_args()
    books = []
    if not args.books:
        langs = [args.lang] if args.lang else (["ja", "en"] if all_default else ["en"])
        groups = [args.series] if args.series else (SERIES.values() if all_default else ["volumes"])
        for lang in langs:
            for group in groups:
                for path in sorted((ROOT / lang / group).glob("?[0-9][0-9]")):
                    if (path / "WIP").exists() or (lang == "en" and untranslated(int(path.name[1:]))):
                        continue
                    books.append(path)
    for target in args.books:
        path = pathlib.Path(target)
        if path.is_absolute():
            path = path.resolve()
            if not path.is_relative_to(ROOT):
                parser.error(f"outside repository: {target}")
            path = path.relative_to(ROOT)
        match = re.fullmatch(r"(?:(ja|en)/(readers|volumes|problems)/)?([rvp]?)([0-9]{1,2})", str(path))
        if not match:
            parser.error(f"invalid target: {target}")
        language, group, prefix, number = match.groups()
        letter = prefix or next((k for k, v in SERIES.items() if v == args.series), "v")
        lang = language or args.lang or ("en" if letter == "v" else "ja")
        folder = ROOT / lang / SERIES[letter] / f"{letter}{int(number):02}"
        if ((args.lang and lang != args.lang) or (args.series and args.series != SERIES[letter])
                or (group and folder != ROOT / path) or not (folder / "main.typ").is_file()):
            parser.error(f"unknown or conflicting target: {target}")
        books.append(folder)
    if not books or len(books) != len(set(books)):
        parser.error("select one or more distinct books")
    return args, books
