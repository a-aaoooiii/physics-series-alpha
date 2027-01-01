#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：1~つの状態の2~つの表し方。幅Lの無限井戸で、係数c = (0.6, 0.6, −0.4, 0.3, √0.03 = 0.1732)（n = 1〜5、2乗の和が1）。
// 左：波動関数 ψ(x) = Σ c_n φ_n (x)（√(2/L)を単位、xはLを単位）。右：係数c_nの棒。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cs = (0.6, 0.6, -0.4, 0.3, 0.1732)
  let f(t) = range(5).map(i => cs.at(i) * calc.sin((i + 1) * calc.pi * t)).sum()
  let sx = 3.6
  let sy = 0.95
  line((0, 0), (1.1 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.12 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((0, -0.9 * sy), (0, 1.7 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 1.72 * sy), anchor: "south", lab(size: 8pt)[$psi(x)$])
  content((0, -0.1), anchor: "north-east", lab(size: 8pt)[$0$])
  content((sx + 0.06, -0.1), anchor: "north-west", lab(size: 8pt)[$L$])
  line(..range(0, 161).map(i => { let t = i / 160; (t * sx, f(t) * sy) }), stroke: 1.3pt + c.blue)
  content((0.55 * sx, -1.05 * sy), anchor: "north", lab(size: 8pt)[位置ごとの値（関数）])
  let ox = 5.6
  let bw = 0.42
  line((ox - 0.2, 0), (ox + 5 * 0.62 + 0.1, 0), stroke: 0.6pt + c.sub)
  content((ox + 5 * 0.62 + 0.15, 0), anchor: "west", lab(size: 8pt)[$n$])
  let by = 1.6
  for (i, v) in cs.enumerate() {
    let x = ox + i * 0.62
    rect((x, 0), (x + bw, v * by), fill: if v > 0 { c.orange-l } else { c.gray-l }, stroke: 0.8pt + c.orange)
    content((x + bw / 2, if v > 0 { -0.08 } else { 0.08 }), anchor: if v > 0 { "north" } else { "south" }, lab(size: 8pt)[$#(i + 1)$])
  }
  content((ox + 1.5, 1.2), anchor: "south", lab(size: 8pt)[$c_n$])
  content((ox + 1.5, -1.05 * sy), anchor: "north", lab(size: 8pt)[固有関数ごとの係数])
})

// 図3.2：係数が実数の2~つの状態の平面。基底 |1⟩（横）と |2⟩（縦）、状態 |ψ⟩ は角35°、長さ1（2~cm）。
// 成分cos35° = 0.819、sin35° = 0.574を破線で示す。灰色の破線は45° 回した基底 |+⟩、|−⟩ で、⟨+|ψ⟩ = cos10° = 0.985。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 2.2
  let th = 35deg
  line((-0.6, 0), (r + 0.5, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, -0.4), (0, r + 0.4), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  line((0, 0), (r, 0), stroke: 1.2pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.5))
  line((0, 0), (0, r), stroke: 1.2pt + c.ink, mark: (end: ">", fill: c.ink, scale: 0.5))
  content((r, 0.14), anchor: "south", lab(size: 8pt)[$|1 chevron.r$])
  content((-0.12, r), anchor: "east", lab(size: 8pt)[$|2 chevron.r$])
  let px = r * calc.cos(th)
  let py = r * calc.sin(th)
  line((0, 0), (-r * 0.62, r * 0.62), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((0, 0), (r * 0.78, r * 0.78), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((r * 0.8, r * 0.8), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$lr(|+ chevron.r)$])
  content((-r * 0.64, r * 0.64), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$lr(|- chevron.r)$])
  line((0, 0), (px, py), stroke: 1.5pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.55))
  content((px + 0.08, py + 0.02), anchor: "west", lab(size: 8pt, fill: c.blue)[$|psi chevron.r$])
  line((px, py), (px, 0), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dotted"))
  line((px, py), (0, py), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dotted"))
  content((px, -0.12), anchor: "north", lab(size: 8pt, fill: c.blue)[$chevron.l 1|psi chevron.r$])
  content((-0.12, py), anchor: "east", lab(size: 8pt, fill: c.blue)[$chevron.l 2|psi chevron.r$])
})

#opener(no: 3, title: [ディラック記法], subtitle: [波動関数も展開の係数も、1~つのベクトルの成分とみなす])

#goals(time: [70〜90分],
  [状態を#strong[ケット]$|psi chevron.r$で表し、波動関数と展開の係数が、同じベクトルを違う基底で表した成分だと説明できる],
  [#strong[ブラ]$chevron.l phi|$を使って内積$chevron.l phi|psi chevron.r$を書き、入れかえや数倍の規則を使える],
  [正規直交基底$|n chevron.r$で状態を展開し、#strong[ディラック記法]で係数・規格化・確率を計算できる],
)

#prereq[第2節（測定の公理）、第8巻第7節（正規直交基底）、第8巻第9節（エルミート内積）、第38巻第2節（波動関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1・2節では、状態を2~通りに書いてきました。1~つは位置ごとの値を決めた関数$psi(x)$、もう1~つは、観測量の固有関数で展開したときの係数の並び$(c_1, c_2, dots)$です。

どちらからも同じ確率が計算できるので、2~つは同じ状態の別々の表し方です。平面の上の矢印が、座標軸を変えると違う成分で表されても、矢印そのものは変わらないのと同じです。

この節では、状態そのものを、成分の選び方によらないベクトル$|psi chevron.r$として書きます。この書き方（ディラック記法）では、第8巻第9節のエルミート内積の計算が、そのまま量子力学の計算になります。

#recall(src: [第1・2節、第8巻第7節、第8巻第9節、第38巻第2節])[
  - 観測量と測定の公理（第1・2節）：固有関数は$chevron.l phi_m, phi_n chevron.r = delta_(m n)$を満たし、展開$psi = sum_n c_n phi_n$の係数は$c_n = chevron.l phi_n, psi chevron.r$で、値$a_n$が出る確率は$|c_n|^2$です。
  - 正規直交基底（第8巻第7節）：$chevron.l bold(e)_i, bold(e)_j chevron.r = delta_(i j)$を満たす基底です。どのベクトルも$bold(z) = sum_i c_i bold(e)_i$と書け、成分は$c_i = chevron.l bold(e)_i, bold(z) chevron.r$です。
  - エルミート内積（第8巻第9節）：$chevron.l bold(z), bold(w) chevron.r = sum_k z_k^* w_k = bold(z)^dagger bold(w)$です（$bold(z)^dagger$は共役を横に並べたもの）。入れかえると共役になり、左の数倍は共役になって出ます。
  - 波動関数（第38巻第2節）：$|psi(x)|^2$が確率の密度で、$integral |psi|^2 dif x = 1$です。
]

#part[状態はベクトル]

#step(1, [関数も係数も、同じ状態の成分])[
  第8巻第10節のように、関数$psi(x)$は、位置$x$ごとに数を決めた「成分が限りなく多いベクトル」です。

  一方、固有関数で$psi = sum_n c_n phi_n$と展開したときの係数の並び$(c_1, c_2, dots)$も、同じ状態を決めます。係数がわかれば和で関数が作れ、関数がわかれば$c_n = chevron.l phi_n, psi chevron.r$で係数が求まるからです（図3.1）。

  2~つの状態の内積も、どちらの成分で計算しても同じになります。$chi = sum_m d_m phi_m$、$psi = sum_n c_n phi_n$なら、左の係数が共役になって出て、$chevron.l phi_m, phi_n chevron.r = delta_(m n)$なので
  $ chevron.l chi, psi chevron.r = integral chi^* psi dif x = sum_m sum_n d_m^* c_n chevron.l phi_m, phi_n chevron.r = sum_n d_n^* c_n $
  です。左辺は関数の成分で、右辺は係数の成分で計算した内積で、第8巻第9節のエルミート内積の形をしています。
]

#zu("3.1", fig31, [幅$L$の無限井戸の1~つの状態を、位置ごとの値$psi(x)$（左）と、エネルギー固有関数ごとの係数$c_n$（右、$sum c_n^2 = 1$）で表したもの。どちらも同じ状態を決める。])

#definition(title: [定義　ケット])[
  状態を、成分の選び方によらない1~つのベクトルとして$|psi chevron.r$と書き、#strong[ケット]（ket）と呼びます。

  重ね合わせは、ケットの和$c_1 |phi_1 chevron.r + c_2 |phi_2 chevron.r$で表します。
]

#step(2, [内積をとる相手を、ブラで書く])[
  決まった状態$|phi chevron.r$を1~つ選び、ほかの状態$|psi chevron.r$に、内積$chevron.l phi, psi chevron.r$という数を対応させる操作を考えます。

  右のベクトルの和と数倍はそのまま外に出るので、この操作は1次の操作です。この操作を$chevron.l phi|$と書きます。

  $chevron.l phi|$を$|psi chevron.r$にかけたものが内積で、縦棒を1~本にまとめて
  $ chevron.l phi|psi chevron.r = chevron.l phi, psi chevron.r $
  と書きます。成分で書くと、$|psi chevron.r$は成分を縦に並べたもの、$chevron.l phi|$は成分の共役を横に並べたもの（第8巻第9節の$bold(z)^dagger$）で、$chevron.l phi|psi chevron.r$は行と列の積です。
]

#definition(title: [定義　ブラとディラック記法])[
  ケット$|phi chevron.r$との内積をとる操作を$chevron.l phi|$と書き、#strong[ブラ]（bra）と呼びます。内積を$chevron.l phi|psi chevron.r$と書き、状態や演算子をケットとブラで表す書き方を、#strong[ディラック記法]（Dirac notation）と呼びます。
]

#readeq[
  - #strong[意味]：「ブラ」と「ケット」は、かっこ（bracket）を2~つに分けた名前です。ブラとケットが向かい合うと、1~つの数になります。
  - #strong[入れかえ]：$chevron.l psi|phi chevron.r = chevron.l phi|psi chevron.r^*$です。$chevron.l psi|psi chevron.r$は0以上の実数で、規格化は$chevron.l psi|psi chevron.r = 1$です。
  - #strong[数倍]：$|psi chevron.r = a |psi_1 chevron.r + b |psi_2 chevron.r$なら、$chevron.l phi|psi chevron.r = a chevron.l phi|psi_1 chevron.r + b chevron.l phi|psi_2 chevron.r$です。ケット$c |phi chevron.r$に対応するブラは$c^* chevron.l phi|$で、数が共役になります（左のベクトルの数倍が共役になって出るからです）。
  - #strong[確かめ]：成分が$(1, ii)$のケットでは、ブラは共役を横に並べた$(1, -ii)$になります。内積は$1 dot 1 + (-ii) dot ii = 2$で、正の実数です。
]

#part[正規直交基底で展開する]

#step(3, [基底のケットで展開する])[
  観測量$hat(A)$の規格化された固有関数$phi_n$を表すケットを$|n chevron.r$と書きます。$chevron.l m|n chevron.r = delta_(m n)$で、$|n chevron.r$は正規直交基底です。

  状態を$|psi chevron.r = sum_n c_n |n chevron.r$と展開し、左から$chevron.l m|$をかけると
  $ chevron.l m|psi chevron.r = sum_n c_n chevron.l m|n chevron.r = c_m $
  です。係数は$c_n = chevron.l n|psi chevron.r$で、数はケットの右に書いてもよいので、展開は
  $ |psi chevron.r = sum_n |n chevron.r chevron.l n|psi chevron.r $
  とも書けます（図3.2）。測定の公理の確率は$|c_n|^2 = |chevron.l n|psi chevron.r|^2$です。
]

#step(4, [内積と規格化を、係数で計算する])[
  $|chi chevron.r = sum_n d_n |n chevron.r$のブラは$chevron.l chi| = sum_m d_m^* chevron.l m|$です（数が共役になります）。したがって
  $ chevron.l chi|psi chevron.r = sum_m sum_n d_m^* c_n chevron.l m|n chevron.r = sum_n d_n^* c_n, quad chevron.l psi|psi chevron.r = sum_n |c_n|^2 $
  で、ステップ1の結果と同じです。$d_n^* = chevron.l chi|n chevron.r$なので、$chevron.l chi|psi chevron.r = sum_n chevron.l chi|n chevron.r chevron.l n|psi chevron.r$とも書けます。ブラとケットのあいだに、$sum_n |n chevron.r chevron.l n|$をはさんだ形で、第5節で使います。
]

#zu("3.2", fig32, [係数が実数の状態を、2~つの基底の平面で描いたもの。$|psi chevron.r$の成分は、基底のケットとの内積$chevron.l 1|psi chevron.r$、$chevron.l 2|psi chevron.r$。基底を45° 回した$lr(|plus.minus chevron.r)$（灰色）に取りかえると、同じ矢印の成分が変わる。])

#step(5, [演算子をはさむ])[
  演算子$hat(A)$は、ケット$|psi chevron.r$を別のケット$hat(A) |psi chevron.r$に変えます。このケットとブラ$chevron.l phi|$の内積を$chevron.l phi|hat(A)|psi chevron.r$と書きます。

  期待値は$chevron.l A chevron.r = chevron.l psi|hat(A)|psi chevron.r$、固有値の式は$hat(A) |n chevron.r = a_n |n chevron.r$です。$hat(A)$がエルミートだということは、入れかえの規則と合わせて
  $ chevron.l phi|hat(A)|psi chevron.r = chevron.l psi|hat(A)|phi chevron.r^* $
  と書けます（$chevron.l phi, hat(A) psi chevron.r = chevron.l hat(A) phi, psi chevron.r = chevron.l psi, hat(A) phi chevron.r^*$だからです）。
]

#example("read-3",split:false,title: [無限井戸の2~つの状態の重なり])[
  幅$L$の無限井戸のエネルギー固有状態を$|1 chevron.r$、$|2 chevron.r$とし、2~つの状態
  $ |psi chevron.r = 1 / sqrt(2) (|1 chevron.r + ii |2 chevron.r), quad |chi chevron.r = 1 / sqrt(2) (|1 chevron.r + |2 chevron.r) $
  を考えます。$|psi chevron.r$のブラは、数を共役にした
  $ chevron.l psi| = 1 / sqrt(2) (chevron.l 1| - ii chevron.l 2|) $
  です。$chevron.l psi|psi chevron.r = (1 + (-ii)(ii)) slash 2 = 1$で、規格化されています。2~つの重なりは
  $ chevron.l chi|psi chevron.r = 1 / 2 (chevron.l 1| + chevron.l 2|)(|1 chevron.r + ii |2 chevron.r) = (1 + ii) / 2, quad |chevron.l chi|psi chevron.r|^2 = 1 / 2 $
  です。関数で計算しても、$phi_1$と$phi_2$が実数で直交するので
  $ integral chi^* psi dif x = 1 / 2 integral (phi_1 + phi_2)(phi_1 + ii phi_2) dif x = (1 + ii) / 2 $
  で、同じです。エネルギーの期待値は、$hat(H) |n chevron.r = E_n |n chevron.r$から
  $ chevron.l psi|hat(H)|psi chevron.r = 1 / 2 (E_1 + E_2) = 5 / 2 E_1 $
  です（$E_2 = 4 E_1$）。
]

#stuck[
  #qa(
    [$chevron.l phi|psi chevron.r$と、第1節の$chevron.l phi, psi chevron.r$は、何が違うのですか。],
    [同じ数です。書き方が違うだけです。ディラック記法では、ブラ$chevron.l phi|$とケット$|psi chevron.r$を、それぞれ1~つのものとして扱えるので、ステップ3の$|n chevron.r chevron.l n|psi chevron.r$のように、式を組み立てやすくなります。],
  )
]

#misread[
  「状態$|psi chevron.r$に$-1$や$ee^(ii alpha)$をかけると、別の状態になる」は誤りです。全体にかかる位相を変えても、どの$|chevron.l n|psi chevron.r|^2$も変わらず、測って出る確率は同じなので、同じ状態を表します。

  ただし、重ね合わせの中の位相の差（#study-ref("read-3")[解説例「無限井戸の2~つの状態の重なり」]の$|1 chevron.r + ii |2 chevron.r$と$|1 chevron.r + |2 chevron.r$の違い）は、位置の確率密度などを変えるので（確認問題3.3）、別の状態です。
]

#summary[状態はケット$|psi chevron.r$で表し、内積は$chevron.l phi|psi chevron.r$と書きます。\ 正規直交基底では$|psi chevron.r = sum_n |n chevron.r chevron.l n|psi chevron.r$で、確率は$|chevron.l n|psi chevron.r|^2$です。]

#exercise("E3-0", [位相の符号を見分ける],kind:[例題])[
正規直交基底$|1 chevron.r$、$|2 chevron.r$で、状態は$(2 |1 chevron.r plus.minus ii |2 chevron.r) slash sqrt(5)$のどちらかです。$|u chevron.r=(|1 chevron.r + ii |2 chevron.r) slash sqrt(2)$を縮退のない固有状態にもつ観測量を測ると、その固有値が出る確率は0.10でした。

どちらの符号ですか。もとの基底に沿って測っても区別できますか。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  正規直交基底$|1 chevron.r$、$|2 chevron.r$で、$|psi chevron.r = (|1 chevron.r + (1 + ii) |2 chevron.r) slash sqrt(3)$、$|chi_plus.minus chevron.r = (|1 chevron.r plus.minus |2 chevron.r) slash sqrt(2)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ブラ$chevron.l psi|$、$chevron.l chi_+|$を書き、$|psi chevron.r$が規格化されていることと、$chevron.l chi_+|chi_- chevron.r = 0$を確かめなさい。],
    [(2)　$chevron.l chi_+|psi chevron.r$と$chevron.l psi|chi_+ chevron.r$を求め、たがいに共役だと確かめなさい。],
    [(3)　縮退のない固有状態が$|chi_+ chevron.r$、$|chi_- chevron.r$の観測量を測るとき、それぞれが出る確率を求め、和が1になることを確かめなさい。],
  )
]

#exercise("s3.2", [3.2])[
  規格化されているとは限らない2~つの状態$|chi chevron.r$（$!= 0$）、$|psi chevron.r$について、コーシー-シュワルツの不等式$|chevron.l chi|psi chevron.r|^2 <= chevron.l chi|chi chevron.r chevron.l psi|psi chevron.r$を示します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$lambda = chevron.l chi|psi chevron.r slash chevron.l chi|chi chevron.r$として、$|u chevron.r = |psi chevron.r - lambda |chi chevron.r$と$|chi chevron.r$が直交することを示しなさい。],
    [(2)　$chevron.l u|u chevron.r >= 0$を展開して、不等式を導きなさい。],
    [(3)　規格化された2~つの状態では$0 <= |chevron.l chi|psi chevron.r|^2 <= 1$で、確率として読めることを、測定の公理を使って説明しなさい。],
  )
]

#exercise("s3.3", [3.3])[
  幅$L$の無限井戸で、$|psi chevron.r = (|1 chevron.r + |2 chevron.r) slash sqrt(2)$とします（$phi_n = sqrt(2 slash L) sin (n pi x slash L)$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この状態の波動関数$psi(x)$を書き、$x = L slash 4$と$x = 3 L slash 4$での$|psi|^2$をくらべなさい。],
    [(2)　$chevron.l psi|hat(H)|psi chevron.r$を$E_1$で表し、状態$(|1 chevron.r + ii |2 chevron.r) slash sqrt(2)$と同じ値になる理由を説明しなさい。],
    [(3)　$ee^(ii alpha) |psi chevron.r$と$(|1 chevron.r - |2 chevron.r) slash sqrt(2)$は、それぞれ$|psi chevron.r$と同じ状態ですか。(1)の確率密度を使って答えなさい。],
  )
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ケットを使い、関数と係数が同じ状態の成分だと説明できる], [ステップ1、定義（ケット）、図3.1、よくある誤解、確認問題3.3]),
  ([ブラを使って内積を書き、入れかえや数倍の規則を使える], [ステップ2、定義（ブラとディラック記法）、式を読む、手が止まりやすいところ、確認問題3.1・3.2]),
  ([正規直交基底で展開し、係数・規格化・確率を計算できる], [ステップ3〜5、図3.2、#study-ref("read-3")[解説例「無限井戸の2~つの状態の重なり」]、確認問題3.1・3.3]),
)

#nextsec([第4節　演算子と行列])[
  正規直交基底を選ぶと、演算子は数の並んだ行列で表されることを見ます。エルミート演算子は、エルミート行列になります。
]
]
