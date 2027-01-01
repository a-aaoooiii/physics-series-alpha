#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「一様に分極した球」・確認問題2.1 は、穴のない球と板。確認問題4.3・到達テスト4(3) のすき間は、電場に比例してまわりの分極が決まる誘電体。ここは分極が固定された球の空洞を、逆向きの分極の球を重ねて作り、中心をずらしても中の電場が0になることと、円板の空洞では0にならないことを比べる。

// 図1：右向きに一様に分極した球（半径 b）と、中心をずらした球形の空洞（半径 a）の断面
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (hx, hy, a, b) = (0.45, 0.35, 0.65, 1.6)
  circle((0, 0), radius: b, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  circle((hx, hy), radius: a, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  arr((-1.15, -0.05), (-0.4, -0.05), color: c.purple, w: 1.2pt)
  arr((-0.6, -0.95), (0.15, -0.95), color: c.purple, w: 1.2pt)
  arr((-0.75, 0.95), (0.0, 0.95), color: c.purple, w: 1.2pt)
  content((0.22, -0.95), anchor: "west", lab(fill: c.purple)[$bold(P)$])
  circle((hx, hy), radius: 0.035, fill: c.ink, stroke: none)
  line((hx, hy), (hx + a * calc.cos(35deg), hy + a * calc.sin(35deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((hx + 0.32, hy + 0.1), anchor: "north-west", lab[$a$])
  circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  line((0, 0), (b * calc.cos(-30deg), b * calc.sin(-30deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.85, -0.55), anchor: "north-east", lab[$b$])
  content((2.0, 0.75), anchor: "west", lab[空洞（真空）])
  line((1.95, 0.73), (0.95, 0.5), stroke: (paint: c.sub, thickness: 0.5pt))
})

#problem([2], level: "kihon", title: [穴のあいた球：分極した物質の空洞に電場はあるか], fuda: "22-2", time: [20分], types: ([作図], [説明]))[
  半径 $b$ の球が、一様な分極 $bold(P)$ をもっています。この分極は物質にはじめから固定されていて、電場によって変わりません。球の中には、半径 $a$ の球形の空洞（真空）が、球の中に完全に入るようにあいています。空洞の中心は、球の中心からずれていてもかまいません（図1）。空洞をあけても、残りの部分の分極は $bold(P)$ のままです。球のまわりは真空で、自由な電荷はありません。

  #zu([1], fig-k02, [空洞のある球の断面。灰色の部分だけが、右向きの一様な分極 $bold(P)$ をもつ。])

  次の2つの結果は、使ってかまいません。
  - 一様な分極 $bold(P)$ をもつ、穴のない半径 $R$ の球の中の電場は、どこでも $-bold(P) \/ (3 epsilon_0)$ です。外の電場は、双極子モーメント $(4 pi R^3 \/ 3) bold(P)$ の双極子の電場です。
  - 面に垂直で一様な分極 $bold(P)$ をもつ、うすくて広い板の中の電場は $-bold(P) \/ epsilon_0$、外の電場は $bold(0)$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　外の表面と空洞の表面に現れる分極電荷を、断面の図に $+$ と $-$ で描き入れなさい。同じ右側の面でも、2つの表面で符号が逆になる理由を説明しなさい。],
    [(2)　この球が、「穴のない球」と「分極 $-bold(P)$ をもつ、半径 $a$ の球」を重ね合わせたものと同じ電場をつくる理由を述べ、空洞の中の電場を求めなさい。],
    [(3)　遠くから見たときの、全体の双極子モーメントを求めなさい。],
    [(4)　空洞の形だけを、$bold(P)$ に垂直な、ごくうすい円板に変えます。ふちから離れた、円板の中の電場を求めなさい。球形の空洞と答えが違う理由を、分極電荷のある場所から説明しなさい。],
  )
]
