"""Compile selected books from the repository root with reproducible timestamps."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import os
from pathlib import Path
import subprocess
import sys

import edition
from release_manifest import ROOT, asset, catalog


def reader_fonts(directory):
    # Preview builds used the macOS BIZ UD collection. Select only that
    # verified file's directory ahead of the bundled fonts, never copy it.
    filename = "BIZ_UDGothic.ttc"
    digest = "d2f2db81fdec9783be68610b62b0d28320cdb4c5bc77cd3fd68881f57481e9c1"
    candidates = ([directory.resolve() / filename] if directory else
                  Path("/System/Library/AssetsV2").glob("com_apple_MobileAsset_Font*/*.asset/AssetData/" + filename))
    for font in candidates:
        if hashlib.sha256(font.read_bytes()).hexdigest() == digest:
            return ["--font-path", str(font.parent)]
    if directory:
        raise SystemExit("unexpected reader font SHA256")
    print("Preview BIZ UDGothic unavailable. Bundled fonts will change primer bytes.", file=sys.stderr)
    return []


def epoch(code):
    if code.startswith("r"):
        n = int(code[1:])
        if 46 <= n <= 54:
            return "1767225600"
        if 12 <= n <= 24 or 32 <= n <= 45:
            return "0"
    return "1700000000"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--workers", type=int)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--packages", type=Path)
    parser.add_argument("--reader-fonts", type=Path, help="directory containing the preview BIZ_UDGothic.ttc")
    parser.add_argument("--check", action="store_true")
    args, books = edition.select_books(parser)
    workers = edition.worker_count(parser, args.workers, books)
    _, keys = catalog()
    fonts = reader_fonts(args.reader_fonts) if any(b.parent.name == "readers" for b in books) else []
    for folder in books:
        lang, group, code = folder.relative_to(ROOT).parts
        if (lang, code) not in keys:
            parser.error(f"draft only: {folder}")

    def compile_book(folder):
        lang, group, code = folder.relative_to(ROOT).parts
        out = (args.output or edition.pdf_dir(lang, group)).resolve()
        out.mkdir(parents=True, exist_ok=True)
        pdf = out / asset(keys[lang, code])
        combined = lang == "en" or group == "problems"
        entry = folder / ("combined.typ" if combined else "main.typ")
        if group == "volumes" and lang == "ja" and (folder / "answers.typ").exists():
            # Upstream placeholders still have separate solutions.
            pdf = out / f"{code}-main.pdf"
        extra = fonts if group == "readers" else []
        cmd = ["typst", "compile", *extra, *edition.cli_args(lang), "--jobs", "2"]
        if args.packages:
            cmd.extend(["--package-path", str(args.packages.resolve())])
        env = dict(os.environ, SOURCE_DATE_EPOCH="0" if combined else epoch(code))
        targets = [(entry, pdf)]
        if not combined and (folder / "answers.typ").exists():
            targets.append((folder / "answers.typ", out / f"{code}-answers.pdf"))
        steps = [([*cmd, src, dst], dst) for src, dst in targets]
        if args.check:
            py = [sys.executable, "-B"]
            steps.append(([*py, "tools/lint.py", folder], None))
            steps.append(([*py, "tools/pdfcheck.py", "--lang", lang,
                           *(dst for _, dst in targets)], None))

        log = []
        for command, output in steps:
            result = subprocess.run(command, cwd=ROOT, env=env, text=True,
                                    stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            if result.stdout:
                log.append(result.stdout.rstrip())
            if result.returncode:
                log.append(f"{folder.relative_to(ROOT)}: {command[0]} exited {result.returncode}")
                return False, log
            if output:
                log.append(str(output))
        return True, log

    failed = False
    with ThreadPoolExecutor(workers) as pool:
        for ok, log in pool.map(compile_book, books):
            print(*log, sep="\n", flush=True)
            failed |= not ok
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())
