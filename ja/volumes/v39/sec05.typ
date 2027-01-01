#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：幅 σ のガウス型の波動関数での、運動エネルギーの平均 ℏ²/(8mσ²)（橙）、ポテンシャルエネルギーの平均mω²σ²/2（緑）、
// その和（青）。横はs = σ/ℓ（ℓ = √(ℏ/(mω))、0.15〜2）、縦は ℏω を単位にとる（0〜2）。和はs = 1/√2で最小値1/2。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.0
  let sy = 2.2
  line((0, 0), (2.15 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.2 * sx, 0), anchor: "west", lab(size: 8pt)[$sigma slash ell$])
  line((0, 0), (0, 2.15 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 2.2 * sy), anchor: "south", lab(size: 8pt)[エネルギー（$ℏ omega$が単位）])
  for v in (1, 2) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  for (v, t) in ((0.5, [$1 slash 2$]), (1, [$1$]), (2, [$2$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(s => 1 / (8 * s * s), 0.25, 2.0, sx: sx, sy: sy, n: 200, stroke: 1.1pt + c.orange)
  fplot(s => s * s / 2, 0.0, 2.0, sx: sx, sy: sy, n: 200, stroke: 1.1pt + c.green)
  fplot(s => 1 / (8 * s * s) + s * s / 2, 0.26, 1.95, sx: sx, sy: sy, n: 200, stroke: 1.4pt + c.blue)
  let m = 1 / calc.sqrt(2)
  line((m * sx, 0), (m * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0.5 * sy), (m * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((m * sx, 0.5 * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((m * sx, -0.12), anchor: "north", lab(size: 8pt)[$1 slash sqrt(2)$])
  content((0.33 * sx, 1.75 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[運動エネルギー])
  content((1.55 * sx, 1.0 * sy), anchor: "north-west", lab(size: 8pt, fill: c.green)[ポテンシャル])
  content((1.25 * sx, 1.55 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[和])
})

// 図5.2：n = 10の確率密度 |φ_10|²（青）と、同じエネルギーで往復する古典的な粒子の確率密度1/(π√(y_t² − y²))（橙の破線）。
// 横はy = x/ℓ（−6〜6）、y_t = √21 ≈ 4.58（灰色の破線）。H_10は漸化式H_(k+1) = 2y H_k − 2k H_(k−1)で計算し、
// |φ_10|² = H_10² e^(−y²)/(2^10 · 10! · √π)（yの単位あたり）。古典的な密度は0.33で打ち切って描く。
#let herm(n, y) = {
  let a = 1.0
  let b = 2.0 * y
  if n == 0 { return a }
  for k in range(1, n) {
    let c2 = 2.0 * y * b - 2.0 * k * a
    a = b
    b = c2
  }
  b
}
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let sy = 7.2
  let yt = calc.sqrt(21)
  line((-6.2 * sx, 0), (6.4 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((6.45 * sx, 0), anchor: "west", lab(size: 8pt)[$x slash ell$])
  for v in (-4, -2, 0, 2, 4) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  for v in (-yt, yt) { line((v * sx, 0), (v * sx, 0.34 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  let norm = calc.pow(2, 10) * 3628800 * calc.sqrt(calc.pi)
  fplot(y => calc.pow(herm(10, y), 2) * calc.exp(-y * y) / norm, -6, 6, sx: sx, sy: sy, n: 600, stroke: 1.1pt + c.blue)
  fplot(y => calc.min(0.33, 1 / (calc.pi * calc.sqrt(yt * yt - y * y))), -yt + 0.004, yt - 0.004, sx: sx, sy: sy, n: 400, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
})

#opener(no: 5, title: [調和振動子], subtitle: [エネルギーは$ℏ omega$の間隔で並び、いちばん下にも$ℏ omega slash 2$が残る])

#goals(time: [80〜100分],
  [ばねのポテンシャルの方程式を、長さの単位$ell = sqrt(ℏ slash (m omega))$で書きかえ、エルミートの方程式に結びつけられる],
  [#strong[量子調和振動子]のエネルギー$E_n = (n + 1 slash 2) ℏ omega$と固有関数を導き、#strong[零点エネルギー]を説明できる],
  [古典的なばねとくらべて、確率密度・エネルギーの平均・間隔を見積もれる],
)

#prereq[第27巻第4節（エルミート多項式）、第38巻第6節（定常状態）、第4節（節定理とパリティ）、第36巻第1・#box[6節]（ボルツマン因子、等分配則の破れ）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ばねにつながれた粒子は、力学でいちばん基本の振動です。原子が少しずれると元に戻される力は、ずれが小さければ、どんな物でもばねの力で近似できます。

分子の振動、結晶の原子の振動、そして電磁場の振動まで、量子力学で振動を扱うときの出発点が、ばねのポテンシャルです。

第38巻第6節では、ばねのポテンシャルでいちばん低いエネルギーが$ℏ omega slash 2$になることを、数値で探して確かめました。

この節では、第27巻で作ったエルミート多項式を使い、すべての束縛状態を正確に求めます。エネルギーは$ℏ omega$の等しい間隔で並びます。

第36巻第6節で、等分配則の破れを説明するために仮定した「間隔の等しい、とびとびのエネルギー」が、ここで量子力学から導かれます。

#recall(src: [第27巻第4節、第38巻第6節、第4節、第36巻第1・#box[6節]])[
  - エルミート多項式（第27巻第4節）：$H_0 = 1$、$H_1 = 2 y$、$H_2 = 4 y^2 - 2$、…です。方程式$-psi'' + y^2 psi = epsilon psi$は、$psi = H ee^(-y^2 slash 2)$とおくとエルミートの方程式$H'' - 2 y H' + (epsilon - 1) H = 0$になります。遠くで0に近づく解は、$epsilon = 2 n + 1$のときの$psi_n = H_n (y) ee^(-y^2 slash 2)$だけで、$integral H_n^2 ee^(-y^2) dif y = 2^n n! sqrt(pi)$です。
  - 定常状態（第38巻第6節）：$phi$は$-(ℏ^2 slash (2 m)) phi'' + V phi = E phi$を満たし、遠くで0に近づく解は、とびとびの$E$でしか見つかりませんでした（第38巻の図6.2）。
  - 節定理とパリティ（第4節）：下から$k$番目の束縛状態は$k - 1$~個の節をもち、左右対称なポテンシャルではパリティが下から$+1$、$-1$と交互に並びます。
  - ボルツマン因子（第36巻第1・#box[6節]）：エネルギーが$Delta E$高い状態にいる確率は、低い状態の$ee^(-Delta E slash (k_"B" T))$~倍です。$Delta E >> k_"B" T$の振動は熱容量をほとんど増やしません。
]

#part[方程式を整える]

#step(1, [長さとエネルギーの単位])[
  ばねのポテンシャル$V = m omega^2 x^2 slash 2$で、時間に依存しない方程式は
  $ -ℏ^2 / (2 m) (dif^2 phi) / (dif x^2) + (m omega^2 x^2) / 2 phi = E phi $
  です。$x = ell y$、$E = (ℏ omega slash 2) epsilon$とおきます。$upright(d)^2 slash upright(d) x^2 = (1 slash ell^2) upright(d)^2 slash upright(d) y^2$なので
  $ -ℏ^2 / (2 m ell^2) (dif^2 phi) / (dif y^2) + (m omega^2 ell^2) / 2 y^2 phi = (ℏ omega) / 2 epsilon phi $
  です。$ell = sqrt(ℏ slash (m omega))$に選ぶと、$ℏ^2 slash (m ell^2) = ℏ omega$、$m omega^2 ell^2 = ℏ omega$なので、3~つの係数がすべて$ℏ omega slash 2$になり
  $ -(dif^2 phi) / (dif y^2) + y^2 phi = epsilon phi $
  です。第27巻第4節の方程式そのものです。
]

#step(2, [とびとびのエネルギー])[
  第27巻第4節から、遠くで0に近づく解は$epsilon = 2 n + 1$のときだけで、そのとき$phi prop H_n (y) ee^(-y^2 slash 2)$です。$E = (ℏ omega slash 2) epsilon$なので
  $ E_n = (n + 1 / 2) ℏ omega quad (n = 0, 1, 2, dots) $
  です。$phi = C H_n ee^(-y^2 slash 2)$とおくと、$dif x = ell dif y$なので$integral |phi|^2 dif x = C^2 ell 2^n n! sqrt(pi)$で、規格化の定数は$C = 1 slash sqrt(2^n n! sqrt(pi) ell)$です。
]

#definition(title: [定義　量子調和振動子])[
  ばねのポテンシャル$V = m omega^2 x^2 slash 2$の中の量子力学の粒子を、#strong[量子調和振動子]（quantum harmonic oscillator）と呼びます。エネルギー固有値と、規格化したエネルギー固有関数は
  $ E_n = (n + 1 / 2) ℏ omega, quad phi_n (x) = 1 / sqrt(2^n n! sqrt(pi) ell) H_n (x / ell) ee^(-x^2 slash (2 ell^2)), quad ell = sqrt(ℏ / (m omega)) $
  です（$n = 0, 1, 2, dots$）。
]

#readeq[
  - #strong[間隔]：となりどうしのエネルギーの差は、どこでも$ℏ omega$です。$n$から$n - 1$へ移るときに出る光の角振動数は、古典的なばねの角振動数$omega$と同じです。
  - #strong[節とパリティ]：$H_n$は$n$~個の実数の零点をもつので、$phi_n$の節は$n$~個です。番号を0から数えているので、第4節の節定理と合っています。パリティは$(-1)^n$です。
  - #strong[大きさ]：$ell$は、いちばん低い状態の広がりの目安です。質量が大きく、ばねが強い（$omega$が大きい）ほど、小さくなります。
]

#part[零点エネルギー]

#step(3, [いちばん下も0ではない])[
  いちばん低いエネルギーは$E_0 = ℏ omega slash 2$で、0ではありません。古典的なばねなら、中心に止まった粒子のエネルギーは0です。

  量子力学でそうならない理由を、幅$sigma$のガウス型の波動関数$ee^(-x^2 slash (4 sigma^2))$で見積もります。位置と運動量の2乗の平均は$chevron.l x^2 chevron.r = sigma^2$、$chevron.l p^2 chevron.r = ℏ^2 slash (4 sigma^2)$です（第38巻第9節の確認問題9.1）。エネルギーの期待値は
  $ chevron.l E chevron.r = ℏ^2 / (8 m sigma^2) + (m omega^2 sigma^2) / 2 $
  で、狭く閉じこめると運動エネルギーが、広げるとポテンシャルエネルギーが大きくなります（図5.1）。

  $sigma$で微分して0とおくと、$sigma^2 = ℏ slash (2 m omega) = ell^2 slash 2$で最小になり、その値は$ℏ omega slash 4 + ℏ omega slash 4 = ℏ omega slash 2$です。ちょうど$E_0$で、そのときの波動関数$ee^(-x^2 slash (4 sigma^2)) = ee^(-x^2 slash (2 ell^2))$は、$phi_0$そのものです。
]

#zu("5.1", fig51, [幅$sigma$のガウス型の波動関数での、運動エネルギーの平均（橙）とポテンシャルエネルギーの平均（緑）と、その和（青）。和は$sigma = ell slash sqrt(2)$で最小値$ℏ omega slash 2$になる。])

#definition(title: [定義　零点エネルギー])[
  閉じこめられた粒子のいちばん低いエネルギーが、ポテンシャルエネルギーの最小値より高いとき、その差を#strong[零点エネルギー]（zero-point energy）と呼びます。

  量子調和振動子の零点エネルギーは$ℏ omega slash 2$です。
]

#step(4, [平均と確率密度])[
  第27巻第4節のエルミート多項式の積分から、$phi_n$での$y^2$の平均は$n + 1 slash 2$なので、$chevron.l x^2 chevron.r = (n + 1 slash 2) ell^2$です。ポテンシャルエネルギーの平均は
  $ chevron.l V chevron.r = (m omega^2) / 2 (n + 1 / 2) ell^2 = 1 / 2 (n + 1 / 2) ℏ omega = E_n / 2 $
  で、運動エネルギーの平均も、全体の残りの$E_n slash 2$です。古典的なばねでも、時間の平均では、2~つは等しく分かれます。

  確率密度$|phi_n|^2$は、$n$が大きいと、山と谷を細かく繰り返しながら、往復する古典的な粒子の確率密度（第34巻第2節）に近づきます（図5.2）。

  古典的な粒子は、遅くなる折り返し点の近くに長くいます。
]

#zu("5.2", fig52, [$n = 10$の確率密度（青）と、同じエネルギーで往復する古典的な粒子の確率密度（橙の破線）。灰色の破線は折り返し点$x = plus.minus sqrt(21) ell$。ならすと古典に近く、外にも少ししみ出す。])

#example("read-6",split:false,title: [窒素の分子の振動])[
  第36巻第6節では、窒素の分子の振動のエネルギーの間隔を$k_"B" times 3390$~Kとして、等分配則の破れを説明しました。
  $ ℏ omega = 1.381 times 10^(-23) times 3.39 times 10^3 "J" approx 4.68 times 10^(-20) "J" $
  で、約0.29~eVです。零点エネルギーは約0.15~eVです。2~つの原子の相対運動の質量（換算質量）は、原子1~個（14.0 u）の半分の$mu = 7.0$~u、つまり$1.16 times 10^(-26)$~kgです。

  $omega = 4.68 times 10^(-20) slash (1.055 times 10^(-34)) space "s"^(-1) approx 4.44 times 10^14 space "s"^(-1)$なので
  $ ell = sqrt(ℏ / (mu omega)) = sqrt((1.055 times 10^(-34)) / (1.16 times 10^(-26) times 4.44 times 10^14)) "m" approx 4.5 times 10^(-12) "m" $
  です。いちばん低い状態の広がり$ell slash sqrt(2) approx 0.003$~nmは、原子の間の距離（約0.11~nm）の3%ほどです。

  室温（300~K）では、$n = 1$の状態にいる割合はボルツマン因子$ee^(-3390 slash 300) approx 1 times 10^(-5)$ほどです。ほとんどの分子は$n = 0$にいて、振動は熱容量をほとんど増やしません。
]

#stuck[
  #qa(
    [古典的なばねでは、中心に止まればエネルギーは0です。量子力学では、なぜ止まれないのですか。],
    [「中心に止まる」には、位置も運動量も0に決まっている必要があります。図5.1のように、位置を狭く閉じこめるほど運動量が広がり、運動エネルギーが増えます。その釣り合いで、いちばん低いエネルギーが$ℏ omega slash 2$に決まります。この位置と運動量の広がりの関係は、第8節の不確定性関係で一般の形にします。],
  )
]

#misread[
  「$n$番目の状態では、粒子が決まった振幅で行ったり来たりしている」は誤りです。$phi_n$は定常状態なので、確率密度は時刻によらず、どこにも動きません。

  往復する運動は、第38巻の到達テスト6のように、エネルギーの違う状態の重ね合わせで現れます。
]

#summary[量子調和振動子のエネルギーは$E_n = (n + 1 slash 2) ℏ omega$で、$ℏ omega$の等しい間隔で並びます。\ いちばん下にも、閉じこめによる零点エネルギー$ℏ omega slash 2$が残ります。]

#exercise("E5-0", [節の間隔から振動子の長さを測る],kind:[例題])[
原点を中心とする調和振動子の固有状態で、確率密度が有限の位置で0になるのは$x=plus.minus 0.20$~nmの2点だけです。

量子数$n$を0から数え、長さ$ell=sqrt(ℏ slash (m omega))$と位置の標準偏差を求めてください。$H_2 (y)=4 y^2-2$を使えます。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  $V=m omega^2 x^2 slash 2$とし、$y=x slash ell$、$epsilon=2 E slash (ℏ omega)$とおきます。基底状態は$n=0$で、$H_0=1$、$H_1=2 y$です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　シュレディンガー方程式を$y$と$epsilon$で書き、$ell = sqrt(ℏ slash (m omega))$のとき3~つの係数がすべて$ℏ omega slash 2$になることを確かめなさい。],
    [(2)　$phi_1$を規格化した形で$x$を使って書き、$x = 0$が節になることと、パリティを確かめなさい。],
    [(3)　$phi_0$での$chevron.l x^2 chevron.r$を、ガウス積分から直接求めなさい（$integral x^2 ee^(-a x^2) dif x = sqrt(pi slash a) slash (2 a)$を使ってよい）。],
  )
]

#exercise("s5.2", [5.2])[
  質量$m$、角振動数$omega$の調和振動子で、$ell=sqrt(ℏ slash (m omega))$、$E_n=(n+1 slash 2) ℏ omega$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　エネルギー$E_n$の古典的な粒子の折り返し点が$x = plus.minus sqrt(2 n + 1) ell$になることを示しなさい。],
    [(2)　$n = 0$の状態で、粒子が古典的な折り返し点の外に見つかる確率を求めなさい（$integral_1^infinity ee^(-y^2) dif y = 0.1394$を使ってよい）。],
    [(3)　$chevron.l x^2 chevron.r = (n + 1 slash 2) ell^2$が、同じエネルギーで往復する古典的な粒子の$x^2$の時間平均$A^2 slash 2$（$A$は振幅）と等しいことを、(1)を使って確かめなさい。],
  )
]

#exercise("s5.3", [5.3])[
  ある2原子分子が、波長3.5~µmの赤外線を吸収して、振動が$n = 0$から$n = 1$の状態に移ります（$h c = 1240$~eV·nm、$k_"B" = 8.62 times 10^(-5)$~eV/K）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　振動のエネルギーの間隔$ℏ omega$をeVで求めなさい。],
    [(2)　零点エネルギーを求め、振動のエネルギーがこれより低くなれない理由を、位置と運動量の広がりを使って説明しなさい。],
    [(3)　300~Kで$n = 1$の状態にいる割合を、ボルツマン因子で見積もりなさい。この分子の振動は、室温の熱容量をどれくらい増やしますか。],
  )
]

#deepdive[
  基底状態でも位置はばらつきます。確率密度の山が時刻とともに左右へ動くわけではありません。図5.2では、各位置での確率密度と、古典的な粒子がその付近に滞在する時間の割合を比べています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ばねのポテンシャルの方程式を、長さの単位$ell$で書きかえ、エルミートの方程式に結びつけられる], [ステップ1、確認問題5.1]),
  ([量子調和振動子のエネルギーと固有関数を導き、#box[零点エネルギー]を説明できる], [ステップ2・3、定義（量子調和振動子）・定義（零点エネルギー）、式を読む、図5.1、手が止まりやすいところ、確認問題5.1・5.3]),
  ([古典的なばねとくらべて、確率密度・平均・間隔を見積もれる], [ステップ4、図5.2、#study-ref("read-6")[解説例「窒素の分子の振動」]、よくある誤解、確認問題5.2・5.3]),
)

#nextsec([第6節　デルタ関数ポテンシャル])[
  幅が限りなく狭く、深さが限りなく深い井戸を、デルタ関数で表して解きます。
]
]
