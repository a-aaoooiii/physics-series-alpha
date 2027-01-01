# 日英の原稿の組版と検査

全系列の原稿を`tools/lint.py`で検査し、`tools/build.py`で組版する。巻名と配布ファイル名は[配布目録](catalog/delivery.json)で管理する。

## 実行環境

- Typst 0.15.1、cetz 0.5.3、oxifmt 1.0.0、cjk-spacer 0.2.1
- Python 3.12と[検査に使うパッケージ](../tools/requirements-ci.txt)
- Popplerのpdftotext
- Lean 4.25.0

日本語の本編と問題集は`template/fonts`、英語の本編はこれに加えて`template/fonts-en`の書体を使う。読み物で配布版と同じバイト列を再現するには、macOSの`BIZ_UDGothic.ttc`が必要になる。`build.py`はこの書体のSHA-256を照合する。自動で見つからないときは、書体があるディレクトリを`--reader-fonts`で指定する。UbuntuのCIでは同梱の書体で組版と検査を行う。

## 検査手順

リポジトリの最上位で実行する。`PY`にPython実行ファイルを指定する。検査に使うassertが無効になるので、Pythonの最適化オプションは付けない。Leanにパスが通っていないときは環境変数`LEAN`に実行ファイルを指定する。

```sh
set -eu
export PYTHONDONTWRITEBYTECODE=1
"$PY" -B -m pip install -r tools/requirements-ci.txt
"$PY" -B tools/readme.py --check
"$PY" -B tools/spine.py
"$PY" -B tools/lint.py
"$PY" -B tools/verify.py
"$PY" -B tools/vocab.py
"$PY" -B tools/lean/check.py
"$PY" -B tools/test_changed_books.py
for group in ja/volumes ja/readers ja/problems en/volumes
do
  "$PY" -B tools/build.py --lang "${group%/*}" --series "${group#*/}" --workers 4
  "$PY" -B tools/pdfcheck.py --lang "${group%/*}" --workers 4 ".work/pdf/$group/"*.pdf
  "$PY" -B tools/checks.py --lang "${group%/*}" --series "${group#*/}" --workers 4
done
```

特定の巻だけを扱うときは、`lint.py`、`build.py`、`checks.py`に`ja/readers/r29`のような巻のパスを渡す。`pdfcheck.py`には組版後のPDFのパスを渡す。日本語の本編は`check_pdf.py`と`check_layout.py`でページ番号、リンクの往復、式や文字の位置を検査する。組版と検査には同じ原稿を使う。

## 配布版の照合

空の出力先を`OUT`に指定し、全系列を同じ場所に組む。Typstのパッケージを手元に用意した場合は、`build.py`に`--packages "$PACKAGES"`を追加する。

```sh
for group in ja/volumes ja/readers ja/problems en/volumes
do
  "$PY" -B tools/build.py --lang "${group%/*}" --series "${group#*/}" --output "$OUT"
done
(cd "$OUT" && shasum -a 256 -c -) < SPEC/catalog/v1.0.0.sha256
"$PY" -B tools/release.py --tag v1.0.0
```

[配布処理](../.github/workflows/release.yml)は目録と同じタグのGitHub Releaseを検査する。`v1.0.0`の169冊は[保存済みのSHA-256](catalog/v1.0.0.sha256)と照合し、変更しない。新しい版で照合用の一覧がない場合は、ダウンロードしたPDFとGitHub APIのSHA-256を照合する。

手動実行で`build_missing`を選ぶと、新しい版に不足するPDFだけを組版して追加する。`sync_springs_blue`を選ぶと、全冊の照合後に目録のキーでR2へ転送する。配布先のURLは自動では変わらない。
