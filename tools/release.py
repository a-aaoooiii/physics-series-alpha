"""Compare a GitHub release with the delivery catalog before distribution."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

from edition import ROOT, SERIES
from release_manifest import asset, catalog, require


def github_assets(tag):
    endpoint = "repos/{owner}/{repo}/releases"
    release_id = subprocess.check_output(
        ["gh", "api", f"{endpoint}/tags/{tag}", "--jq", ".id"], text=True).strip()
    data = subprocess.check_output(
        ["gh", "api", "--paginate", "--slurp", f"{endpoint}/{release_id}/assets?per_page=100"])
    assets = {}
    for page in json.loads(data):
        for entry in page:
            name = entry["name"]
            require(name not in assets, f"duplicate asset: {name}")
            assets[name] = entry
    return assets


def sha256(path):
    with path.open("rb") as stream:
        require(stream.read(5) == b"%PDF-", f"invalid PDF: {path.name}")
        stream.seek(0)
        return "sha256:" + hashlib.file_digest(stream, "sha256").hexdigest()


def build_missing(tag, missing, books, directory):
    require(tag != "v1.0.0", "v1.0.0 is read-only")
    subprocess.run([sys.executable, "-B", "tools/build.py", "--workers", "4", "--check",
                    "--output", directory, *(books[name] for name in missing)], cwd=ROOT, check=True)
    files = [directory / name for name in missing]
    built = {path.name: sha256(path) for path in files}
    # Never pass --clobber. A concurrent upload must fail without replacing a PDF.
    subprocess.run(["gh", "release", "upload", tag, *files], check=True)
    return built


def verify(tag, expected, assets, directory=None):
    missing = sorted(expected.keys() - assets.keys())
    require(not missing, f"missing {len(missing)} release assets: {', '.join(missing)}")
    digests = {}
    for name in sorted(expected):
        entry = assets[name]
        digest = entry.get("digest") or ""
        require(entry["state"] == "uploaded" and re.fullmatch(r"sha256:[0-9a-f]{64}", digest),
                f"{name}: incomplete upload or missing SHA-256")
        if directory is not None:
            path = directory / name
            require(path.is_file() and not path.is_symlink() and path.stat().st_size == entry["size"]
                    and sha256(path) == digest, f"{name}: download does not match GitHub")
        digests[name] = digest

    listing = "".join(f"{digest[7:]}  {name}\n" for name, digest in digests.items()).encode()
    pinned = ROOT / "SPEC/catalog" / f"{tag}.sha256"
    if tag == "v1.0.0" or pinned.exists():
        require(pinned.read_bytes() == listing, f"{tag}: GitHub digests differ from {pinned.name}")
    else:
        require(directory is not None, "download required for an unpinned release")
    return hashlib.sha256(listing).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--tag", required=True)
    parser.add_argument("--build-missing", action="store_true")
    parser.add_argument("--sync-dir", type=Path)
    args = parser.parse_args()
    config, keys = catalog()
    tag = args.tag
    require(tag == config["release"], "tag does not match SPEC/catalog/delivery.json")
    expected = {asset(key): key for key in keys.values()}
    if tag == "v1.0.0":
        require(len(expected) == 169, "v1.0.0 requires exactly 169 catalog PDFs")
    assets = github_assets(tag)
    missing = sorted(expected.keys() - assets.keys())
    if missing and args.build_missing:
        books = {asset(k): f"{lang}/{SERIES[code[0]]}/{code}" for (lang, code), k in keys.items()}
        with TemporaryDirectory() as tmp:
            built = build_missing(tag, missing, books, Path(tmp))
        assets = github_assets(tag)
        for name, digest in built.items():
            require(assets.get(name, {}).get("digest") == digest, f"{name}: upload digest mismatch")

    with TemporaryDirectory() as tmp:
        directory = args.sync_dir
        if directory or not (ROOT / "SPEC/catalog" / f"{tag}.sha256").exists():
            directory = directory or Path(tmp)
            subprocess.run(["gh", "release", "download", tag, "--pattern", "*.pdf",
                            "--dir", directory], check=True)
        checksum = verify(tag, expected, assets, directory)
    if args.sync_dir:
        with (args.sync_dir / "upload.tsv").open("x") as output:
            for name, key in sorted(expected.items()):
                print(name, key, sep="\t", file=output)
    summary = f"{tag} · {len(expected)} PDFs verified · SHA-256 of sorted checksums `{checksum}`"
    print(summary)
    if "GITHUB_STEP_SUMMARY" in os.environ:
        with open(os.environ["GITHUB_STEP_SUMMARY"], "a") as output:
            print(summary, file=output)


if __name__ == "__main__":
    try:
        main()
    except (ValueError, OSError, KeyError, subprocess.CalledProcessError) as exc:
        sys.exit(str(exc))
