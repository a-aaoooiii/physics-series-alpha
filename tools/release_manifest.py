import argparse
import hashlib
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
GH = "https://github.com/a-aaoooiii/physics-series-alpha/releases/download/"
R2 = "https://files.springs.blue/physics"
FORMATS = {"r": "primer", "v": "textbook", "p": "problems"}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def unique(pairs):
    require(len(dict(pairs)) == len(pairs), "duplicate key")
    return dict(pairs)


def catalog():
    c = json.loads((ROOT / "SPEC/catalog/delivery.json").read_bytes(),
                   object_pairs_hook=unique)
    require(set(c) == {"pdf_base_url", "release", "slug", "key",
                       "english_textbooks", "topics"}, "config keys")
    tag = c["release"]
    require(re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag), "tag")
    require(c["pdf_base_url"] in (GH + tag, R2), "base")
    require(c["slug"] == "{id}-{release}" and
            c["key"] == "{lang}/{format}/{slug}.pdf", "path rule")
    limit = c["english_textbooks"]
    require(type(limit) is int and limit in (2, 3), "English count")
    require(len(c["topics"]) == 63, "volume count")
    keys = {}
    for i, (n, en, ja, sections, problems) in enumerate(c["topics"], 1):
        require(type(n) is int and i == n, "volume order")
        require(all(re.fullmatch(r"[\w ,.’　・-]+", s) and s.strip()
                    for s in (en, ja)), "topic")
        require(type(sections) is int and sections > 0 and
                type(problems) is int and problems >= 0 and
                (problems > 0) == (n <= 40), "coverage")
        for lang, letters in (("ja", "rvp" if problems else "rv"),
                              ("en", "v" if n <= limit else "")):
            for letter in letters:
                code = f"{letter}{n:02}"
                slug = c["slug"].format(id=code, release=tag)
                keys[lang, code] = c["key"].format(
                    lang=lang, format=FORMATS[letter], slug=slug)
        if n <= limit:
            folder = ROOT / "en/volumes" / f"v{n:02}"
            for name in ("front", "back", "ans-front", "ans-back"):
                require((folder / (name + ".typ")).is_file(), f"missing {folder}/{name}")
    require(sum(x[3] for x in c["topics"]) == 582 and
            sum(x[4] for x in c["topics"]) == 1021, "series totals")
    require(len({asset(k) for k in keys.values()}) == 166 + limit, "assets")
    return c, keys


def asset(key):
    return key.replace("/", "-")


def url(c, key):
    base = c["pdf_base_url"]
    return base + "/" + (key if base == R2 else asset(key))


def manifest(c, keys, directory):
    expected = {asset(k) for k in keys.values()}
    actual = {p.name for p in directory.iterdir()}
    require(actual == expected, f"missing or extra: {sorted(actual ^ expected)}")
    files = []
    for k in sorted(keys.values()):
        f = directory / asset(k)
        require(f.is_file() and not f.is_symlink(), f"invalid file: {f}")
        with f.open("rb") as stream:
            require(stream.read(5) == b"%PDF-", f"invalid header: {f}")
            stream.seek(0)
            digest = hashlib.file_digest(stream, "sha256").hexdigest()
        files.append(dict(key=k, asset=f.name, bytes=f.stat().st_size, sha256=digest))
    obj = dict(release=c["release"], files=files)
    return (json.dumps(obj, indent=2, sort_keys=True) + "\n").encode()


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--dir", type=Path)
    args = parser.parse_args()
    c, keys = catalog()
    work = ROOT / ".work" / c["release"]
    path = work / "manifest.json"
    data = manifest(c, keys, args.dir or work / "assets")
    if args.check or path.exists():
        require(path.read_bytes() == data, "manifest mismatch")
    else:
        work.mkdir(parents=True, exist_ok=True)
        with path.open("xb") as f:
            f.write(data)
    print(len(keys), "PDFs", hashlib.sha256(data).hexdigest())


if __name__ == "__main__":
    try:
        main()
    except (ValueError, TypeError, OSError, KeyError) as exc:
        raise SystemExit(str(exc))
