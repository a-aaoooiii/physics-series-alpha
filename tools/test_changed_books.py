"""Regression cases for the CI matrix and real cross-book references."""
import unittest

from changed_books import classify


class ChangedBooksTest(unittest.TestCase):
    def expect(self, paths, targets, lean=False):
        result = classify(paths)
        self.assertEqual(result["has_books"], bool(targets))
        self.assertEqual(result["run_lean"], lean)
        self.assertEqual(result["matrix"]["include"], [
            dict(name=name, lang=name[:2], series=name[3:], targets=books)
            for name, books in targets.items()
        ])

    def test_docs(self):
        self.expect(["README.md", "ja/README.md", "SPEC/catalog/delivery.json",
                     ".github/workflows/release.yml", "tools/changed_books.py",
                     "tools/readme.py", "tools/release_manifest.py", ".gitignore"], {})

    def test_reader(self):
        self.expect(["ja/readers/r29/main.typ"], {"ja-readers": "ja/readers/r29"})

    def test_translation(self):
        self.expect(["ja/volumes/v01/sec01.typ"],
                    {"ja-volumes": "ja/volumes/v01", "en-volumes": "en/volumes/v01"})

    def test_global(self):
        for paths in (None, ["template/physics.typ"], ["tools/checks.py"], ["SPEC/spine/v01.md"]):
            self.expect(paths, {"ja-volumes": "", "ja-readers": "", "ja-problems": "",
                                "en-volumes": ""}, True)

    def test_imports_and_comments(self):
        self.expect(["ja/volumes/v20/circuit.typ", "ja/volumes/v17/fieldlines.typ"],
                    {"ja-volumes": "ja/volumes/v17 ja/volumes/v20", "ja-problems": "ja/problems/p20"})

    def test_lean(self):
        self.expect(["tools/lean/Physics.lean"], {}, True)
        self.expect(["ja/volumes/v05/sec01.typ"], {"ja-volumes": "ja/volumes/v05"}, True)

    def test_untranslated(self):
        self.expect(["en/volumes/v34/sec01.typ"], {})


if __name__ == "__main__":
    unittest.main()
