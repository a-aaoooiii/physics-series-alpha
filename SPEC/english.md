# 英語版の決まり（全巻共通）

英語版（`en/volumes/`）は、この決まりと、用語表 [english-terms.md](english-terms.md) だけで書く。訳し手の作業の手順は [TRANSLATE.md](../TRANSLATE.md)。
見本は `en/volumes/v01/` の `front.typ`・`sec02.typ`・`sec02-ans.typ`（数式の多い節の例は `en/volumes/v34/sec05.typ`）。迷ったら、まず見本でどう書いているかを見る。

ねらい：世界中の学生（英語が母語でない人をふくむ）が、ひとりで、画面で、聞き返さずに読み進められる英語の参考書にする。
日本語版の物理の中身・条件・段の数は、1つも落とさず、足さない。文は、英語の参考書として作り直す。

## 1. 置き場所とファイル

- `en/volumes/vNN/` に、日本語版（`volumes/vNN/`）と同じ名前のファイルを置く。1つのファイルは、日本語版の1つのファイルに対応する。
- 節・ステップ・図・式・問題の番号は、日本語版と同じ。部品（`#step`・`#readeq` など）の並びと数も同じ。
- `main.typ`・`answers.typ`・`ans-cover.typ`・`fit.json` は `tools/enskel.py` が作る（全63巻ぶん作ってある）。手で直さない。
- 共通の部品は `#import "../../../template/physics.typ": *`。図の部品・データ・画像は、日本語版のものをそのまま使う（`#import "../../../volumes/v62/qcirc.typ": *`、`json("../../../volumes/v19/fieldlines.json")`）。写しを作らない。
- 日本語版の誤りを見つけたら、英語版だけを直さない。`notes/` に書いて知らせ、日本語版と同時に直す。
- 原稿の中のコメントは英語で短く書くか、消す。

## 2. 語り口

- となりで一緒に式を追う、落ちついた声。本を一緒に進める人は **we**、読み手がすることは **you** と命令形（Copy the equation, and check the sign.）。
- 1文に1つのこと。目安は20語まで、長くても30語。1文が長くなったら、2つに切る。
- やさしい語を選ぶ：use（utilize ×）、about（approximately は数のときだけ）、so（hence・thus は少なく）、show、find、get、keep。慣用句・言葉遊び・スポーツのたとえは使わない（世界中の人に通じないため）。
- くだけすぎない。短縮形（don't、it's、let's）は使わない。感嘆符は使わない。
- 突き放さない：obviously、clearly、simply、easily、trivial、of course、it is easy to see は使わない。just も「ただ〜するだけ」の意味では使わない（just before のような時間の意味はよい）。
- 代名詞は指す先が1つに決まるときだけ。迷ったら名前をくり返す（this → this equation）。
- 人は they。he / she で受けない。

### 直訳しない

日本語の「〜です。」を1文ずつ写すと、短い文が同じ調子で並んで読みにくい。つなぎ（so、because、but、then、when、which means）を英語として作り直し、文を組み替えてよい。ただし、理由・条件・但し書きは消さない。

| 日本語 | 直訳（×） | 英語として書き直す（○） |
|---|---|---|
| 台車はずっと動いていたのに、通した平均の速度は0です。平均の速度は、変位と同じく、はじめと終わりの位置だけで決まるからです。 | Although the cart was always moving, the average velocity passed through is 0. It is because the average velocity is decided only by the beginning and end positions, same as displacement. | The cart was moving the whole time, and yet its average velocity over the whole time is 0. The reason is that the average velocity, like the displacement, depends only on the first and last positions. |
| 「位置を時刻で微分すると速度」です。 | It is "velocity when position is differentiated by time." | In words: differentiate the position with respect to time, and you get the velocity. |
| 割ることができるのは `$h != 0$` のあいだだけです。 | It is only while `$h != 0$` that dividing can be done. | We can divide by `$h$` only while `$h != 0$`. |

### よく出る言い回し

| 日本語 | 英語 |
|---|---|
| 〜と呼びます／〜と言います | We call this the **…**. ／ … is called the **…**. |
| 〜と読みます | We read … as “…”. |
| 〜と書きます | We write …. ／ … is written …. |
| 〜とします／〜とおきます | Let … be …. ／ Set …. |
| 〜を使います | We use …. |
| 〜に注意します | Note that …. |
| 〜を確かめます | Let us check that …. ／ We check …. |
| 〜でしたね／〜を思い出します | Recall that …. ／ In Section 3 we found that …. |
| 〜でしょうか（問いかけ） | そのまま疑問文にする：How can we calculate …? 答えは、すぐ次の文で書く |
| したがって／だから／すると／そこで | Therefore（結論に1度）／ so ／ Then ／ So we … |
| つまり | In other words, ／ that is, |
| ただし | but ／ However, ／ except that …（条件は消さない） |
| たとえば | For example, |
| どちらも／それぞれ | both ／ respectively は使わず、each か、文を分ける |
| 〜を1と読みます（約束） | we read … as 1 |
| 紙と鉛筆で | with pencil and paper |

## 3. つづり・数・単位・句読点

- **アメリカのつづり**：color、center、meter、behavior、analyze、traveled、labeled、gray、fiber、vapor、catalog。
- **数**：1つ目から9つ目までの個数と順番は語で書く（two points、the third term）。測った値・単位のつく数・式の中の数・10以上は数字（3 s、12 particles）。0 は「the value is 0」のように数字でよい。
- 5けた以上は3けたごとにコンマ（30,000）。4けたの数には入れない（1500 kg、3776 m。式の中と見た目をそろえるため）。式の中には入れない。小数点は点。
- 万・億は thousand / million / billion に直す（3万 → 30,000、1.5億 → 150 million、138億年 → 13.8 billion years）。値を変えない。
- **単位**：SI。数と単位のあいだは空ける（3 m、9.8 m/s²）。`$` で終わる数のあとは `$6$~m`、式の中の書き方は日本語版と同じ（`9.8 space "m/s"^2`）。単位の名前を文で書くときは meters per second。% は数字に続ける（5%）。温度は 20 °C、300 K。
- **範囲**は en ダッシュ：60–90 min、Sections 1–6。
- **ダッシュ**：em ダッシュ（—）は使わない。文を分けるか、コロンやかっこにする。2人の名前をつなぐときは en ダッシュ（Cauchy–Riemann equations、Biot–Savart law）。1人の名前はハイフン（Levi-Civita、Gell-Mann）。work–energy、energy–momentum、spin–orbit も en ダッシュ。
- **引用符**は “ ”。コンマとピリオドは引用符の中に入れる（called “bar.”）。ただし、記号や式の値が変わって見えるときは外に出す。
- **並び**の最後の前にもコンマを打つ（position, velocity, and acceleration）。
- 日本語の「・」の並びは、コンマと and にする。全角の文字・全角の空白は使わない（`(1)　` → `(1) `、`定義　` → `Definition: `）。
- e.g.、i.e.、etc.、cf. は使わない（for example、that is、and so on、compare）。

## 4. 式

- 式の中身は日本語版と1字も変えない（`$…$` の中をそのまま写す）。順番や、改行の位置も変えない。変えてよいのは、式の中の言葉と、終わりの句読点だけ。
- **別行の式も文の一部**として句読点を打つ：文がそこで終わるならピリオド、続くなら必要に応じてコンマ、または何もつけない。句読点は式の中の最後に書く：`$ v = (dif x) / (dif t). $`。式のあとに where や so that が続くときの小文字に注意する。
- 文を式で始めない（`$v$ is…` で始めず、The velocity `$v$` is… とする）。見出しの語のすぐあと（箇条書き）はよい。
- 日本語の「〜です。」が式のすぐあとに1行だけあるときは、文を式の前で終えるか、式で終える。`is.` のような切れはしを残さない。
- **式の中の言葉**は英語にして、同じ場所に置く。`"より速く0に近づく項"` → `"terms that approach 0 faster"`。短いつなぎ：つまり → `"that is,"` か `"so"`、よって → `"so"`、一定 → `"const."`、（複素共役） → `"(complex conjugate)"`、光年 → `"light-years"`、秒角 → `"arcsec"`、年 → `"yr"`、日 → `"d"`（文では days）。
- **和文の添字**は、次の立体の略に置きかえる。表にない語は、英語の1語か、よく使う略にして、`notes/` に書く。1つの巻の中では同じ略を使う。

| 日本語 | 英語 | 日本語 | 英語 | 日本語 | 英語 |
|---|---|---|---|---|---|
| 固・液・気 | sol・liq・gas | 全・合・合計 | tot | 前・後 | before・after |
| 浴 | bath | 内・中・内部 | in | 外 | out（外からの力・場は ext） |
| 上・下 | up・down（段や面は top・bottom） | 左・右 | L・R | 近・遠 | near・far |
| 回転・振動・並進 | rot・vib・trans | 電子・格子 | el・lat | 交換 | ex |
| 実効・有効 | eff | 壁 | wall | 真空 | vac |
| 最大・最小 | max・min | 理想 | ideal | 重心 | cm |
| 単位胞 | cell | 点・線・球 | point・line・sphere | 速・遅 | fast・slow |
| 引・斥 | att・rep | 断熱 | ad | 他 | other |

## 5. 見出しと題（大文字の使い方）

- **題の形**（主な語の最初を大文字）：巻の題・副題、部の題、節の題、章の題（Map of This Volume、Readiness Test）。前置詞・冠詞・and は小文字（文の始めと、コロンのあとは大文字）。
- **文の形**（最初の語だけ大文字）：節の中の見出し（`#part`）、`#step` の題、`#definition`・`#theorem`・`#example` の題、`#opener` の `subtitle`、図の説明。
- 節の題は、用語表の「題」の行と1字も変えない（扉、別冊、節の一覧、次へ、ほかの巻からの指し先のすべて）。設計図の題を変えたら、用語表も直す。
- 節の題の訳し方（もし足すとき）：名詞の形にする（Solving Equations of Motion も可）。新しく入る言葉をそのまま入れる。「〜とは」は What Is …?、「〜の入口」は A First Look at …、「〜で書く・解く」は Writing … with、Solving … with。ローマ数字は I、II、III。
- `#definition(title: [定義　速度])` → `title: [Definition: Velocity]`、`定理　…` → `Theorem: …`、`法則　…` → `Law: …`。名前だけの題（「重ね合わせの原理」）は、名前だけを英語にする。
- `#step` の題は、することを命令形で書く（Divide the displacement by the time）。名詞だけの題は名詞でよい。
- 見出しの終わりにピリオドを打たない。

## 6. 指し先の呼び方

略さず、大文字で始める（Sec.、Fig.、Eq. は使わない）。言葉と番号が行で離れないことは、共通部品が見ている。

| 日本語 | 文の中 | かっこ・表・`src`・戻る場所 |
|---|---|---|
| 第3節 | Section 3 | Section 3 |
| 第4巻 第8節 | Section 8 of Volume 4 | Volume 4, Section 8 |
| 第4巻 第8節「勾配」 | Section 8 of Volume 4, “The Gradient,” | Volume 4, Section 8 (The Gradient) |
| 第3巻 第9・10節 | Sections 9 and 10 of Volume 3 | Volume 3, Sections 9 and 10 |
| 第1〜6節 | Sections 1–6 | Sections 1–6 |
| 第8節、第3巻 第9・10節 | — | Section 8; Volume 3, Sections 9 and 10（巻をまたぐ切れ目はセミコロン） |
| 第2部 | Part 2 | Part 2 |
| ステップ3・4 | Steps 3 and 4 | Steps 3 and 4 |
| 図2.1 | Figure 2.1 | Figure 2.1 |
| 式(4.1) | Equation (4.1) | Equation (4.1) |
| 確認問題2.1(2)・2.3 | Problems 2.1(2) and 2.3 | Problems 2.1(2) and 2.3 |
| 入口テスト4 ／ 到達テスト7(3) | Readiness Problem 4 ／ Mastery Problem 7(3) | 同じ |
| 例題「3次式の運動」 | the example “A motion given by a cubic polynomial” | 同じ |
| 前の節・次の巻 | the previous section ／ the next volume | |
| 別冊 ／ 本冊 | the Solutions book ／ the Textbook | |

## 7. 部品の名前

共通部品（`template/physics.typ`）が自動で組む。原稿には書かない。

| 日本語版 | 英語版 | 部品 |
|---|---|---|
| 本冊 ／ 別冊解答 | Textbook ／ Solutions | `cover` |
| この巻を終えると、できるようになること | By the end of this volume, you will be able to | `cover` |
| この別冊の使い方 | How to use this book | `cover` |
| この節でできるようになること ／ 目安 | By the end of this section, you will be able to ／ Time: | `goals` |
| 前提： | Before you start: | `prereq` |
| 思い出そう | Recall | `recall` |
| 手が止まりやすいところ | Where you might get stuck | `stuck` |
| よくある誤解 | Common misconception | `misread` |
| たとえの限界 | Limits of the analogy | `analogy` |
| 式を読む | Reading the equation | `readeq` |
| 深追い注意 | Save this for later | `deepdive` |
| 1行まとめ | In short | `summary` |
| 例題 | Example: | `example` |
| 図2.1 | Figure 2.1. | `zu` |
| 確認問題2.1 ／ 解答は別冊 | Problem 2.1 ／ See Solutions | `exercise` |
| 確認問題2.1　解答 | Solution to Problem 2.1 | `answer` |
| この問題で確かめたかったこと | What this problem checks | `answer` の `aim` |
| できなかったときに戻る場所 | If you got stuck, go back to | `answer` の `back` |
| 次へ | Next → | `nextsec` |
| 記号・言葉 ／ 意味 ／ 場所 | Symbol or term ／ Meaning ／ Where | `glossary` |

原稿に書く決まった言葉（1字も変えない。`tools/encheck.py` が見る）：

| 日本語版 | 英語版 |
|---|---|
| `#part[なぜこれが必要？]` | `#part[Why do we need this?]` |
| `#part[確かめよう]` | `#part[Check your understanding]` |
| `#part[この節のクリア条件]` | `#part[Section checklist]` |
| 意味 ／ 符号 ／ 単位 ／ 確かめ（`readeq` の4項目） | `#strong[Meaning]:` ／ `#strong[Sign]:` ／ `#strong[Units]:` ／ `#strong[Check]:`（あとの文は大文字で始める） |
| この巻の地図 ／ 入口テスト ／ 到達テスト | Map of This Volume ／ Readiness Test ／ Mastery Test |
| 記号と言葉 ／ SI に戻す | Symbols and Terms ／ Converting Back to SI Units |
| 入口テストの解答 ／ 到達テストの解答 | Solutions to the Readiness Test ／ Solutions to the Mastery Test |
| `kind: [入口テスト]` ／ `kind: [到達テスト]` | `kind: [Readiness Problem]` ／ `kind: [Mastery Problem]` |
| この巻の一本の筋 ／ 節の一覧 ／ 進め方 | The thread of this volume ／ Sections ／ How to work through this volume |
| 前提にするもの ／ 前の巻から使うもの ／ この巻を使う先 | What you need before you start ／ What we use from earlier volumes ／ Where this volume is used |
| この巻の単位 ／ 記号の約束 | Units in this volume ／ Notation in this volume |

部品の中の書き方：

- `goals`・`cover` の `outcomes`・`clear-check` の項目は、動詞の原形で始める（「〜できる」→ Find …、Explain …、Derive …）。終わりにピリオドを打たない。項目の中に文が2つあるときだけ、あいだにピリオドを打つ。
- `vol-table`（この巻を使う先）は、巻を主語にした3人称（Volume 2 → Uses the chain rule to …）。
- `summary` は2文か3文、組んで3行まで。
- `aim` は名詞句か短い文を並べる。
- `glossary` の左の列は、日本語版と同じ順で「言葉 記号」（`[average velocity $macron(v)$]`）。まん中の列は大文字で始め、終わりのピリオドはつけない（文が2つあるときは、あいだだけに打つ）。右の列は `[Section 2]`。

## 8. 定型文

巻頭・巻末・クリア条件の決まった文は、いつも次の英語を使う（数だけ変える）。

| 日本語 | 英語 |
|---|---|
| 全10節　本冊 約90ページ　目安 1節 60〜100分（1週間で1巻） | 10 sections, about 90 pages. Allow 60–100 min per section (one volume per week)（2週間は one volume in two weeks。ページの数は、巻の仕上げで英語版の数に直す） |
| 前提にする巻：第2・5巻 ／ なし | Volumes to read first: Volumes 2 and 5 ／ none |
| 2026年12月　第1版 | December 2026, First edition |
| どこから来て、どこへ向かうのかを、最初に見渡しておきましょう。 | Before we start, let us look over the whole route: where it begins and where it leads. |
| この巻を始める前に、前の巻の道具を確かめます。 | Before you start this volume, check that you have the tools you need from earlier volumes. |
| 解き方のヒントは書いていません。 | There are no hints. |
| ノートを見ずに解き、できなかった問題は、別冊の解答にある「戻る場所」だけを復習してから第1節に進みましょう。 | Try the problems without looking at your notes. If you could not solve a problem, review only the places to go back to that are named in the Solutions book, and then go on to Section 1. |
| 最初に、次のページの入口テスト（20〜30分）で、前の巻の道具を確かめます。できなかった問題は、別冊の「戻る場所」だけを復習すれば十分です。 | First, take the `#strong[Readiness Test]` on the next page (20–30 min) to check your tools from earlier volumes. For any problem you could not solve, it is enough to review only the place named in the Solutions book. |
| 各節は、式を手で写しながら本文を読む→例題を、答えを隠して解く→確認問題→別冊で答え合わせ→クリア条件にチェック、と進めます。 | In each section, follow this order: read the text while copying the equations by hand → solve the examples with the solutions covered → do the problems → check your work in the Solutions book → check off the section checklist. |
| 10の節を終えたら、巻末の到達テスト（140〜170分）に進みます。 | After all 10 sections, go on to the `#strong[Mastery Test]` at the end of the volume (140–170 min). |
| 別冊解答は、本冊と画面を左右に分けて並べると使いやすくなります。 | The Solutions book is easiest to use when you put it next to the Textbook on a split screen. |
| わかりにくかったところがあれば、GitHub の Issues に「第1巻 第○節 ○ページのどこ」と書いておいてください。教材の改良に使います。 | If something was hard to follow, please post it in the GitHub Issues. Write “Volume 1,” the section number, and where on the page it is. We use these reports to improve the books. |
| どれも、使う節の「思い出そう」で言い直すか、本文で導き直します。 | We either restate each one in a Recall box in the section that uses it, or derive it again in the text. |
| シリーズの中で、この巻を前提にする巻はありません。 | No other volume in the series requires this one. |
| この巻のクリア条件を、ヒントなしで確かめます。 | Check everything in the section checklists of this volume, without hints. |
| 本冊・別冊・ノートを見ずに、紙と鉛筆だけで取り組みます。 | Work with pencil and paper only, without looking at the Textbook, the Solutions book, or your notes. |
| （値の計算には関数電卓を使ってかまいません） | (you may use a scientific calculator for numerical values) |
| 計算だけでなく、「示しなさい」「説明しなさい」という問いにも、自分の言葉で答えてください。 | Some questions ask you to show or explain something, not only to calculate. Answer those in your own words. |
| 解答は別冊の最後にあり、各問題に「確かめたかったこと」と「できなかったときに戻る場所」が書いてあります。 | The solutions are at the end of the Solutions book. For each problem, they tell you what the problem checks and where to go back to if you got stuck. |
| この巻で初めて出てきた記号と言葉の一覧です。忘れたときに引いてください。 | This is a list of the symbols and terms that appeared for the first time in this volume. Look them up here when you forget them. |
| この巻では第1・2節で使います。 | This volume uses it in Sections 1 and 2.（2つ以上なら uses them） |
| すべてにチェックがついたら、次の節へ進みましょう。つかない項目があれば、矢印の先に書いた場所だけに戻れば十分です。 | When you can check every box, go on to the next section. If a box stays empty, it is enough to go back only to the places named after the arrow. |
| すべてにチェックがついたら、この巻の到達テストへ進みましょう。… | When you can check every box, go on to the Mastery Test of this volume. … |
| （下の「思い出そう」で確認します） | (reviewed in the Recall box below) |

## 9. 問題文

日本語の「〜しなさい」は、命令形の動詞1つで始める。please はつけない。1つの小問で2つのことを聞くときは、文を2つに分ける。

| 日本語 | 英語 |
|---|---|
| 求めなさい | Find …（数値を出すだけのときは Calculate …） |
| 示しなさい | Show that … |
| 導きなさい | Derive … |
| 確かめなさい | Check that …（verify は使わない） |
| 説明しなさい ／ 言葉で説明しなさい | Explain why … ／ Explain in words … |
| 答えなさい | Answer the following questions. ／ 疑問文にする（What …? Which …?） |
| 書きなさい ／ 表しなさい | Write … ／ Write … in terms of … |
| 見積もりなさい | Estimate … |
| 述べなさい ／ 言いなさい | State … |
| かきなさい（図） | Draw …、Sketch … |
| 理由とともに答えなさい | Give a reason for your answer. |
| 〜とします（条件） | Assume that … ／ Let … |
| 〜を無視します | Ignore … |
| 小問(1)の結果から | From the result of (1), |

## 10. 用語

- 用語表の英語だけを使う。表にない言葉は、大学の物理の教科書で標準の英語を選び、`notes/` に「日本語＝英語（巻-節）」で書き残す。まとめ役が表に足す。
- 日本語版が初出で「日本語（英語）」と英語を添えているところは、英語版では**太字の用語だけ**を書く（同じ英語を2度書かない）。日本語の読みがな・漢字の説明は落とす。日本語版が別の呼び名も紹介しているときは残す（`#strong[curl] (also written rot)` のような形）。
- 日本語の日常語による言い換え（「湧き出し」「渦」など）は、英語の日常語で言い換える（source、swirl）。
- 同じ英語になる2つの日本語に注意：微分（differentiation：計算すること）と導関数（derivative：できた関数）、速度（velocity）と速さ（speed）、変位（displacement）と道のり（distance traveled）、質量（mass）とおもり（weight、bob、または mass。力の weight と紛れるときは mass）、分極（polarization）と偏光（polarization of light）、節（section／node）、分散（variance／dispersion）、流束（flux）と磁束（magnetic flux）、回転（rotation／curl）。
- 高校で習う言葉との橋渡しの文（「高校では位置エネルギーと呼びました」）は、英語では両方が同じ語になることがある。そのときは、対応する一文を「you met this as gravitational potential energy in high school physics」のように、意味のある橋に書き直す。書くことがなくなるときだけ落とし、`// encheck-ok:` に理由を書く。

## 11. 記号（conventions.md を1行ずつ見て決めたこと）

記号は日本語版と同じ。英語の本の習慣と少し違うものも、シリーズの中の一貫を優先して変えない。変えるのは次の表の「変える」だけ。

| conventions.md | 英語版 |
|---|---|
| 1 出発点 | high school math と high school physics（12節）。大学の知識は前提にしない |
| 2 単位・定数 | 同じ（SI、立体、`$c$`、`$epsilon_0$`、`$mu_0$`、`$e$`、`$h$`、`$hbar$`、`$k_"B"$`、`$G$`、`$N_"A"$`）。`$G$` は gravitational constant、`$e$` は elementary charge |
| 2 自然単位系 | 同じ巻で同じように使う（Volumes 48–51、57） |
| 3 文字の形 | 同じ：ベクトルは太字の斜体、単位ベクトルはハット、微分の d・`$ee$`・`$ii$` は立体、演算子はハット、点の名前は立体 |
| 3 巻ごとの重なる記号 | 同じ。本文で「〜とは別」と断っている文は、必ず訳す。和文の添字だけは4節の表で**変える** |
| 4 座標 | 同じ：極座標 `$(r, phi)$`、円筒座標 `$(s, phi, z)$`、球座標 `$(r, theta, phi)$`（`$theta$` は `$z$` 軸からの角）。`$hat(n) dif S$` も同じ |
| 5 微分 | `$"grad"$`・`$"div"$` は同じ。回転は **変える**：`op("rot")` → `op("curl")`、`"rot"` → `"curl"`。`$nabla times bold(A)$` はそのまま。「英語では curl と書く」にあたる説明は「some books write rot」に変えるか、落とす |
| 5 ラプラシアン | `$nabla^2$`。`$Delta$` は使わない |
| 5 点とプライム | 同じ（時間微分の点は Volume 12 から） |
| 6 近似 | `$approx$` と、桁の意味の `$tilde$` だけ。`$tilde.eq$` は使わない |
| 7 振動と波 | 同じ（`$ee^(-ii omega t)$`）。angular frequency `$omega$`（rad/s）と frequency `$f$`（Hz）を、言葉でも必ず分ける（`$omega$` を frequency と呼ばない） |
| 8 フーリエ変換 | 同じ |
| 9 相対論 | 同じ（計量の符号は `$(-, +, +, +)$`） |
| 10 熱力学 | 同じ（`$Delta U = Q + W$`、`$W$` は外から系にした仕事）。英語の本には `$Delta U = Q - W$` も多いので、「式を読む」の符号の説明を落とさない |
| 11 量子力学 | 同じ（`$psi^*$`、`$[hat(x), hat(p)] = ii hbar$`） |
| 12 和文の表記 | 使わない（3節に従う）。% の前にアキを入れないのは同じ |
| 13 用語の統一 | 用語表に従う：curl、divergence、flux、surface integral、angular frequency、normal mode、equation of motion、potential energy、electrostatic potential、electric displacement `$bold(D)$`、magnetic field strength `$bold(H)$`、magnetic field `$bold(B)$`、number of states。「磁束密度と呼ぶ本がある」は some books call `$bold(B)$` the magnetic flux density |

## 12. 日本の学校と日本の題材

- 日本の科目の名前は出さない。高校の数学Ⅰ・A・Ⅱ・B・C → high school math。数学Ⅲ → high school calculus（極限・微分・積分のときだけ）。物理基礎・物理 → high school physics。
- 「高校で習ったとおり」は、国によって習わないことがある。you may have met this in high school と、断定しない形にしてよい（その場の言い直しは日本語版にあるので、読み手は困らない）。
- 戻る場所の「高校の数学Ⅰ「2次関数（平方完成）」、数学Ⅱ「式の展開」」は、科目を落として中身を書く：High school math (completing the square; expanding expressions)。
- 日本の地名・物・行事（北緯35°の東京、新幹線、お茶、富士山）は、数値を変えずに、世界の人にわかる言い方を添える：Tokyo (latitude 35° N)、a high-speed train、a cup of tea、Mount Fuji (3776 m)。数値を変えると計算が変わるので、場所を取りかえない。
- 日本の人や装置（湯川、南部、カミオカンデ、KAGRA）はそのまま残す：Hideki Yukawa の順。知らない人のために、何の装置かが日本語版より減らないようにする。
- お金は、金額が計算に入るときだけ yen のまま残す。
- 日本語の言葉の由来・漢字の話は、英語で意味がなければ落とし、`// encheck-ok:` に理由を書く。

## 13. 図

- 図のコードは日本語版を写し、文字だけを訳す（`tools/enskel.py N 節` が写す）。線・色・数値は変えない。
- 英語は長くなるので、重なりやすい。直し方の順番：(1) 短い語にする（「接線の傾き」→ tangent slope）、(2) `lab(w: 2.2cm)[…]` で折り返す、(3) `content` の位置や `anchor` を少し動かす。文字は 8pt より小さくしない。
- 図の中の語は小文字で始める（slope 2、tangent line: slope 2）。点の名前や記号は同じ。
- 図の説明の「（赤）」「（破線）」は、文に入れる（The red line shows …）か、かっこ（red）で書く。

## 14. 体裁（共通部品が決めていること）

- 組むときに `lang=en` を渡すと切り替わる（`tools/draft.py --lang en` など）。日本語版の組み上がりは変わらない。
- 判型は日本語版と同じ B5（画面で読む大きさ）。書体は IBM Plex Sans、数式は IBM Plex Math。斜体は `template/fonts-en/`（SIL Open Font License 1.1）。
- 左そろえ、ハイフネーションなし。文中の式を割らないので、両端そろえにすると式の多い行の語間が大きくあく。左そろえなら語間がいつも同じで、語も切れない。
- 段落は字下げなし、あきで区切る。行間 0.8em、段落 1.4em。
- 強調は `#strong[…]`（新しい用語）だけ。斜体 `#emph[…]` は、本の題と、語そのものを話題にするときだけ。
- 改行してはいけないところ（Section 2、Figure 2.1、3 m、`$x$`-axis、m/s、70–90）は共通部品が見ている。原稿には普通の空白でよい。

## 15. 訳す手順

1. **書く**：訳し手が、2〜3節ずつ受け持つ（[TRANSLATE.md](../TRANSLATE.md)）。
2. **組む**：`python3 tools/draft.py N --lang en --only 節 --out /tmp/…`。
3. **確かめる**：`python3 tools/encheck.py N 節 -v` と `python3 tools/pdfcheck.py --lang en …`。どちらも0件にし、画像で全ページを見る。
4. **審査**（書いた人とは別の人）：下の4つの役。指摘は `notes/` に書き、重大・中・軽に分ける。重大と中は必ず直す。
5. **巻の仕上げ**（まとめ役）：全部のファイルがそろったら、`tools/fit.py --lang en N` → `tools/build.py --lang en N --check` → 表紙のページ数を直す → README の表に足す。

| 役 | 見ること |
|---|---|
| A 中身の抜け | 日本語版と1文ずつ並べて読む。理由・条件・但し書き・段が落ちていないか、足していないか。`encheck -v` の「抜けかも」から見る |
| B 物理 | 日本語版を見ずに、英語だけを読む。式と文が合っているか、用語が正しいか、符号・向き・単位の言い方、「ただし」の条件 |
| C 英語 | 母語でない学生のつもりで読む。直訳の跡、長い文、指す先のあいまいな it / this、冠詞・単複・時制、同じ文型の続きすぎ、難しい語 |
| D 組版と図 | 組んだページをすべて画像で見る。図の文字の重なり、式のはみ出し、題の折り返し、大きな空白、取り残し |

## 16. 巻の題（ここと用語表で同じ）

シリーズの名前：**The Complete Physics Series**（仮。`template/physics.typ` の `series-name` を直すと、全巻が変わる）

| 巻 | 日本語 | title | subtitle |
|---|---|---|---|
| **Part 1** | | **Motion and Change** | |
| 1 | 変化を数える：微分・積分と1次元の運動 | Measuring Change | Derivatives, Integrals, and Motion in One Dimension |
| 2 | 近似の技術：テイラー展開・指数関数・オイラーの公式 | The Art of Approximation | Taylor Expansion, the Exponential Function, and Euler's Formula |
| 3 | 運動方程式を解く：微分方程式と1自由度の振動 | Solving the Equation of Motion | Differential Equations and Oscillations with One Degree of Freedom |
| 4 | 空間へ：ベクトル・偏微分・勾配と、仕事とエネルギー | Into Space | Vectors, Partial Derivatives, the Gradient, and Work and Energy |
| 5 | 保存則：運動量・角運動量と質点系、重積分 | Conservation Laws | Momentum, Angular Momentum, Systems of Particles, and Multiple Integrals |
| 6 | 惑星の軌道：中心力とケプラー問題 | Planetary Orbits | Central Forces and the Kepler Problem |
| 7 | 回る世界：剛体の回転と非慣性系 | The Rotating World | Rotation of Rigid Bodies and Noninertial Frames |
| **Part 2** | | **From Oscillations to Fields** | |
| 8 | 線形代数Ⅰ：ベクトル空間と行列 | Linear Algebra I | Vector Spaces and Matrices |
| 9 | 線形代数Ⅱ：固有値・対角化と基準振動 | Linear Algebra II | Eigenvalues, Diagonalization, and Normal Modes |
| 10 | フーリエ解析：波を成分に分ける | Fourier Analysis | Splitting Waves into Components |
| 11 | 粒子から場へ：弦の波動方程式と波の性質 | From Particles to Fields | The Wave Equation of a String and the Properties of Waves |
| 12 | 解析力学Ⅰ：変分法と最小作用の原理 | Analytical Mechanics I | The Calculus of Variations and the Principle of Least Action |
| 13 | 解析力学Ⅱ：ネーターの定理、微小振動、剛体 | Analytical Mechanics II | Noether's Theorem, Small Oscillations, and Rigid Bodies |
| 14 | 解析力学Ⅲ：ハミルトン形式と相空間 | Analytical Mechanics III | Hamiltonian Mechanics and Phase Space |
| **Part 3** | | **Electric and Magnetic Fields** | |
| 15 | ベクトル解析Ⅰ：流束と発散、ガウスの定理 | Vector Calculus I | Flux, Divergence, and the Divergence Theorem |
| 16 | ベクトル解析Ⅱ：回転とストークスの定理、曲線座標 | Vector Calculus II | Curl, Stokes' Theorem, and Curvilinear Coordinates |
| 17 | 静電場Ⅰ：ガウスの法則とポテンシャル | Electrostatics I | Gauss's Law and the Potential |
| 18 | 静電場Ⅱ：導体、静電エネルギー、多重極 | Electrostatics II | Conductors, Electrostatic Energy, and Multipoles |
| 19 | 静磁場：電流がつくる磁場 | Magnetostatics | Magnetic Fields Made by Currents |
| 20 | 電磁誘導：ファラデーの法則とインダクタンス | Electromagnetic Induction | Faraday's Law and Inductance |
| 21 | マクスウェル方程式の完成：変位電流、エネルギーの流れ、ゲージ | Completing Maxwell's Equations | Displacement Current, Energy Flow, and Gauge |
| 22 | 物質中の電磁場：分極・磁化と D・H | Electromagnetic Fields in Matter | Polarization, Magnetization, D, and H |
| 23 | 電磁波Ⅰ：波動方程式、平面波、偏光 | Electromagnetic Waves I | The Wave Equation, Plane Waves, and Polarization |
| 24 | 電磁波Ⅱ：反射・屈折・干渉・回折と導体中の波 | Electromagnetic Waves II | Reflection, Refraction, Interference, Diffraction, and Waves in Conductors |
| **Part 4** | | **Complex Functions, Radiation, and Relativity** | |
| 25 | 複素関数論：正則関数と留数、平面の場と振動への応用 | Complex Analysis | Holomorphic Functions and Residues, with Applications to Plane Fields and Oscillations |
| 26 | 偏微分方程式Ⅰ：変数分離とルジャンドル多項式 | Partial Differential Equations I | Separation of Variables and Legendre Polynomials |
| 27 | 偏微分方程式Ⅱ：特殊関数とグリーン関数 | Partial Differential Equations II | Special Functions and Green's Functions |
| 28 | 放射：動く電荷が光を出すしくみ | Radiation | How Moving Charges Emit Light |
| 29 | 特殊相対論Ⅰ：ローレンツ変換と時空図 | Special Relativity I | The Lorentz Transformation and Spacetime Diagrams |
| 30 | 特殊相対論Ⅱ：4元ベクトルと相対論的な力学 | Special Relativity II | Four-Vectors and Relativistic Mechanics |
| 31 | 電磁気学の共変形式：電場と磁場はひとつのもの | Covariant Electromagnetism | Electric and Magnetic Fields as One |
| **Part 5** | | **Heat and Statistics** | |
| 32 | 熱力学Ⅰ：第一法則・第二法則・エントロピー | Thermodynamics I | The First Law, the Second Law, and Entropy |
| 33 | 熱力学Ⅱ：熱力学関数と相平衡 | Thermodynamics II | Thermodynamic Functions and Phase Equilibrium |
| 34 | 確率と統計：ばらつきの数学 | Probability and Statistics | The Mathematics of Randomness |
| 35 | 統計力学Ⅰ：等重率とエントロピーの正体 | Statistical Mechanics I | Equal Probabilities and What Entropy Really Is |
| 36 | 統計力学Ⅱ：分配関数と理想気体 | Statistical Mechanics II | The Partition Function and the Ideal Gas |
| 37 | 相転移：相互作用と秩序 | Phase Transitions | Interactions and Order |
| **Part 6** | | **The Quantum World** | |
| 38 | 量子力学Ⅰ：波動関数とシュレディンガー方程式 | Quantum Mechanics I | The Wave Function and the Schrödinger Equation |
| 39 | 量子力学Ⅱ：1次元の問題と不確定性 | Quantum Mechanics II | One-Dimensional Problems and Uncertainty |
| 40 | 量子力学Ⅲ：状態ベクトルと演算子 | Quantum Mechanics III | State Vectors and Operators |
| 41 | 量子力学Ⅳ：角運動量と水素原子 | Quantum Mechanics IV | Angular Momentum and the Hydrogen Atom |
| 42 | 量子力学Ⅴ：スピン、角運動量の合成、もつれ | Quantum Mechanics V | Spin, Addition of Angular Momenta, and Entanglement |
| 43 | 量子力学Ⅵ：摂動論と近似法 | Quantum Mechanics VI | Perturbation Theory and Approximation Methods |
| 44 | 量子力学Ⅶ：遷移、同種粒子、散乱 | Quantum Mechanics VII | Transitions, Identical Particles, and Scattering |
| 45 | 量子統計：フェルミ粒子とボース粒子 | Quantum Statistics | Fermions and Bosons |
| **Part 7** | | **Advanced Topics** | |
| 46 | 群と表現：対称性の数学 | Groups and Representations | The Mathematics of Symmetry |
| 47 | テンソルと曲がった空間：計量・共変微分・曲率 | Tensors and Curved Space | The Metric, Covariant Derivatives, and Curvature |
| 48 | 一般相対論Ⅰ：等価原理と測地線 | General Relativity I | The Equivalence Principle and Geodesics |
| 49 | 一般相対論Ⅱ：アインシュタイン方程式、ブラックホール、重力波 | General Relativity II | The Einstein Equation, Black Holes, and Gravitational Waves |
| 50 | 場の量子論入門Ⅰ：相対論的な波動方程式 | Introduction to Quantum Field Theory I | Relativistic Wave Equations |
| 51 | 場の量子論入門Ⅱ：場の量子化と粒子 | Introduction to Quantum Field Theory II | Quantizing Fields, and Particles |
| 52 | 物性物理Ⅰ：結晶と格子振動 | Condensed Matter Physics I | Crystals and Lattice Vibrations |
| 53 | 物性物理Ⅱ：電子とバンド、半導体 | Condensed Matter Physics II | Electrons, Bands, and Semiconductors |
| 54 | 物性物理Ⅲ：磁性と超伝導の入口 | Condensed Matter Physics III | A First Look at Magnetism and Superconductivity |
| 55 | 原子・分子・光の物理 | Atomic, Molecular, and Optical Physics | The Fine Details of Energy Levels, and the Absorption and Emission of Light |
| 56 | 原子核物理 | Nuclear Physics | Binding and Decay in the Quantum Mechanics of Protons and Neutrons |
| 57 | 素粒子物理 | Particle Physics | Organizing Matter and Forces with Symmetry and the Gauge Principle |
| 58 | 宇宙物理・天体物理 | Astrophysics and Cosmology | The Lives of Stars and the History of the Universe, Read with the Tools of This Series |
| 59 | 流体と連続体 | Fluids and Continuous Media | Writing Flow and Deformation in the Language of Fields |
| 60 | プラズマ物理 | Plasma Physics | Reading an Ionized Gas with Electromagnetism, Statistics, and Fluids |
| 61 | 非線形力学とカオス | Nonlinear Dynamics and Chaos | Reading Bifurcations and Chaos with the Geometry of Phase Space |
| 62 | 量子情報 | Quantum Information | Building Computation and Communication from Qubits |
| 63 | 実験と誤差、計算物理 | Experiments, Errors, and Computational Physics | Estimating the Uncertainty of Data and Solving Equations on a Computer |
