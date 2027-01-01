#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：運動量の固有関数の重なりを、有限の範囲 −X < x < Xだけで積分したもの2 sin(uX)/u（uは波数の差、ℏ で割った運動量の差）。
// X = 1（灰色の破線）、2（青）、4（橙）。山の高さは2X、最初の0はu = π/X、面積はどれも2π。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let sy = 0.42
  let g(u, X) = if calc.abs(u) < 1e-9 { 2 * X } else { 2 * calc.sin(u * X) / u }
  line((-6.2 * sx, 0), (6.6 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((6.65 * sx, 0), anchor: "west", lab(size: 8pt)[$u$])
  line((0, -2.4 * sy), (0, 8.9 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  for (v, t) in ((2, [$2$]), (4, [$4$]), (8, [$8$])) {
    line((-0.08, v * sy), (0.08, v * sy), stroke: 0.5pt + c.sub)
  }
  for (v, t) in ((-calc.pi, [$-pi$]), (calc.pi, [$pi$])) {
    line((v * sx, -0.08), (v * sx, 0.08), stroke: 0.5pt + c.sub)
    content((v * sx + (if v > 0 { 0.06 } else { -0.06 }), -0.26), anchor: if v > 0 { "north-west" } else { "north-east" }, lab(size: 8pt)[#t])
  }
  line(..range(0, 401).map(i => { let u = -6 + 12 * i / 400; (u * sx, g(u, 1) * sy) }), stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  line(..range(0, 401).map(i => { let u = -6 + 12 * i / 400; (u * sx, g(u, 2) * sy) }), stroke: 1.2pt + c.blue)
  line(..range(0, 801).map(i => { let u = -6 + 12 * i / 800; (u * sx, g(u, 4) * sy) }), stroke: 1.2pt + c.orange)
  content((0.35 * sx, 8.0 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$X = 4$（高さ$8$）])
  content((0.9 * sx, 4.0 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$X = 2$（高さ$4$）])
  content((1.9 * sx, 1.55 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$X = 1$（高さ$2$）])
})

// 図6.2：幅Lの無限井戸のn = 1（青）とn = 3（橙）の運動量の確率密度。横はu = pL/(πℏ)（−6〜6）、
// 縦はuについての密度P(u) = (4n²/π²) cos²(πu/2)/(n² − u²)²（nは奇数）。n = 1はu = 0に4/π² ≈ 0.405の山、
// n = 3はu ≈ ±3の近くに高さ約0.25の山。破線は ±nπℏ/L（u = ±1、±3）。checks/check_v40.pyで面積が1だと確かめる。
#let pwell(u, n) = { let d = n * n - u * u; if calc.abs(d) < 1e-6 { 0.25 } else { 4 * n * n / (calc.pi * calc.pi) * calc.pow(calc.cos(calc.pi * u / 2), 2) / (d * d) } }
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let sy = 6.0
  line((-6.2 * sx, 0), (6.6 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((6.65 * sx, 0), anchor: "west", lab(size: 8pt)[$p L slash (pi ℏ)$])
  line((0, 0), (0, 0.5 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  for v in (-3, -1, 1, 3) {
    line((v * sx, 0), (v * sx, 0.40 * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
    content((v * sx, -0.08), anchor: "north", lab(size: 8pt)[$#v$])
  }
  line(..range(0, 601).map(i => { let u = -6 + 12 * i / 600; (u * sx, pwell(u, 1) * sy) }), stroke: 1.3pt + c.blue)
  line(..range(0, 601).map(i => { let u = -6 + 12 * i / 600; (u * sx, pwell(u, 3) * sy) }), stroke: 1.3pt + c.orange)
  content((0.12, 0.45 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$n = 1$])
  content((3.3 * sx, 0.27 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$n = 3$])
})

#opener(no: 6, title: [位置表示と運動量表示], subtitle: [固有値が連続なときは、デルタ関数で大きさをそろえる])

#goals(time: [80〜100分],
  [運動量の固有関数$ee^(ii p x slash ℏ)$が規格化できないことを確かめ、#strong[連続固有値の規格化]$chevron.l p|p' chevron.r = delta(p - p')$で大きさをそろえられる],
  [位置の固有ケット$|x chevron.r$を使い、波動関数を$psi(x) = chevron.l x|psi chevron.r$と読む#strong[位置表示]を説明できる],
  [運動量表示$chevron.l p|psi chevron.r$を位置表示から求め、運動量の確率の分布を計算できる],
)

#prereq[第5節（完全性の関係）、第10巻第6節（フーリエ変換の性質）、第10巻第7節（ガウス関数のフーリエ変換）、第10巻第8節（デルタ関数）、第38巻第10節（運動量表示）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3〜5節では、固有値がとびとびの観測量で、固有ケットを$chevron.l m|n chevron.r = delta_(m n)$と規格化しました。ところが、直線の上の粒子の運動量は、どんな実数の値もとれます。

その固有関数$ee^(ii p x slash ℏ)$は、どこでも絶対値が1なので、2乗の積分が限りなく大きくなり、1にそろえられません。

位置の固有関数も、1点に集中していて、2乗の積分が決まりません。

この節では、固有値が連続なときの規格化を、デルタ関数で決めます。和を積分に、$delta_(m n)$をデルタ関数に置きかえると、第3〜5節の式がそのまま使え、波動関数$psi(x)$は、状態$|psi chevron.r$の「位置$x$の向きの成分」と読めます。

第38巻第10節の運動量表示は、運動量の向きの成分です。

#recall(src: [第5節、第10巻第6〜8節、第38巻第10節])[
  - 完全性の関係（第5節）：正規直交基底で$sum_n |n chevron.r chevron.l n| = hat(1)$です。
  - フーリエ変換（第10巻第6・7節）：$f(x) ee^(ii k_0 x)$の変換は$tilde(f)(k - k_0)$です。$a > 0$で、$ee^(-a x^2)$の変換は$sqrt(pi slash a) ee^(-k^2 slash (4 a))$です。
  - デルタ関数（第10巻第8節）：$integral f(x) delta(x - a) dif x = f(a)$です。$integral ee^(ii k x) dif k = 2 pi delta(x)$、$x$と$k$を入れかえて$integral ee^(-ii (k - k') x) dif x = 2 pi delta(k - k')$で、$delta(c x) = delta(x) slash abs(c)$です。
  - 運動量表示（第38巻第10節）：$tilde(psi)(k) = integral psi(x) ee^(-ii k x) dif x$で、運動量$p = ℏ k$の確率密度は$|tilde(psi)|^2 slash (2 pi ℏ)$、$hat(x)$は$ii upright(d) slash upright(d) k$をほどこすことになります。
]

#part[運動量の固有状態]

#step(1, [規格化できない固有関数])[
  全体の直線の上で、$hat(p)$の固有値の方程式$-ii ℏ phi' = p phi$の解は$phi_p (x) = A ee^(ii p x slash ℏ)$です。周期の条件のようなしばりがないので、$p$はどんな実数でもかまいません。

  $|phi_p|^2 = |A|^2$はどこでも同じ値なので、$integral |phi_p|^2 dif x$は限りなく大きくなり、$A$をどう選んでも1になりません。

  実際の粒子の状態は、いろいろな$p$の$phi_p$を重ね合わせた波束で、こちらは規格化できます。$phi_p$は、状態を組み立てるための部品だと考えます。
]

#step(2, [重なりを、デルタ関数で表す])[
  違う運動量の2~つの固有関数の重なりを計算します。$k = p slash ℏ$、$k' = p' slash ℏ$とおくと、思い出そうの式から
  $ integral phi_p (x)^* phi_(p') (x) dif x = |A|^2 integral ee^(-ii (k - k') x) dif x = |A|^2 2 pi delta(k - k') = |A|^2 2 pi ℏ delta(p - p') $
  です（最後は、$delta((p - p') slash ℏ) = ℏ delta(p - p')$を使いました）。$p != p'$なら重なりは0で、直交しています。$p = p'$では限りなく大きくなりますが、その大きくなり方はデルタ関数で決まっています（図6.1）。

  そこで、$A = 1 slash sqrt(2 pi ℏ)$と選び、重なりがちょうど$delta(p - p')$になるようにそろえます。
]

#zu("6.1", fig61, [運動量の固有関数の重なりを、範囲$-X < x < X$だけで積分したもの$2 sin (u X) slash u$（$u$は波数の差）。範囲を広げると、山は高く細くなるが、面積は$2 pi$のままで、$2 pi delta(u)$に近づく。])

#definition(title: [定義　連続固有値の規格化])[
  固有値$p$が連続な観測量では、固有ケット$|p chevron.r$を
  $ chevron.l p|p' chevron.r = delta(p - p') $
  とそろえます。これを、#strong[連続固有値の規格化]（normalization of continuous eigenstates）と呼びます。このとき、完全性の関係は、和を積分に変えた
  $ integral |p chevron.r chevron.l p| dif p = hat(1) $
  です。
]

#readeq[
  - #strong[意味]：とびとびの場合の$delta_(m n)$を、デルタ関数に置きかえたものです。$chevron.l p|p chevron.r$は1ではなく、限りなく大きくなります。
  - #strong[単位]：$delta(p - p')$の単位は、運動量の単位の逆数です。重なりの積分には$dif x$（m）がかかるので、$phi_p = ee^(ii p x slash ℏ) slash sqrt(2 pi ℏ)$の単位は、$1 slash sqrt("J·s")$です。
  - #strong[確かめ]：$integral |p chevron.r chevron.l p| dif p$をケット$|p' chevron.r$にかけると、$integral |p chevron.r delta(p - p') dif p = |p' chevron.r$で、たしかに何もしない演算子です。
]

#part[位置表示]

#step(3, [位置の固有ケット])[
  位置の演算子の固有値の方程式$x phi(x) = x_0 phi(x)$は、$x != x_0$では$phi(x) = 0$を求めます。1点$x_0$だけに集中した「関数」は、デルタ関数$delta(x - x_0)$です。

  2~つの重なりは、デルタ関数の決まり（$f = delta(x - x_2)$とおく）から
  $ integral delta(x - x_1) delta(x - x_2) dif x = delta(x_1 - x_2) $
  です。位置の固有ケットを$|x chevron.r$と書くと、$hat(x) |x chevron.r = x |x chevron.r$、$chevron.l x|x' chevron.r = delta(x - x')$で、連続固有値の規格化になっています。完全性の関係は$integral |x chevron.r chevron.l x| dif x = hat(1)$です。
]

#step(4, [波動関数は、位置の向きの成分])[
  状態$|psi chevron.r$に完全性の関係をかけると
  $ |psi chevron.r = integral |x chevron.r chevron.l x|psi chevron.r dif x $
  です。係数$chevron.l x|psi chevron.r$は、状態の「位置$x$の向きの成分」で、これが波動関数$psi(x)$です。2~つの状態の内積は、あいだに$hat(1)$をはさんで
  $ chevron.l phi|psi chevron.r = integral chevron.l phi|x chevron.r chevron.l x|psi chevron.r dif x = integral phi(x)^* psi(x) dif x $
  で、第1節の関数の内積と一致します。運動量の固有ケットの位置の成分は$chevron.l x|p chevron.r = ee^(ii p x slash ℏ) slash sqrt(2 pi ℏ)$です。
]

#definition(title: [定義　位置表示])[
  状態や演算子を、位置の固有ケット$|x chevron.r$の成分で表すことを、#strong[位置表示]（position representation）と呼びます。

  このとき、波動関数は$psi(x) = chevron.l x|psi chevron.r$で、演算子は$chevron.l x|hat(x)|psi chevron.r = x psi(x)$、$chevron.l x|hat(p)|psi chevron.r = -ii ℏ psi'(x)$と表されます。
]

#readeq[
  - #strong[意味]：$|chevron.l x|psi chevron.r|^2 dif x$は、位置を測って$x$と$x + dif x$のあいだの値が出る確率です。第2節の測定の公理で、和を積分にしたものです。
  - #strong[運動量の演算子]：$hat(p) |p chevron.r = p |p chevron.r$と、$p chevron.l x|p chevron.r = -ii ℏ (upright(d) slash upright(d) x) chevron.l x|p chevron.r$から
    $ chevron.l x|hat(p)|psi chevron.r = integral p chevron.l x|p chevron.r chevron.l p|psi chevron.r dif p = -ii ℏ (dif) / (dif x) integral chevron.l x|p chevron.r chevron.l p|psi chevron.r dif p = -ii ℏ psi'(x) $
    です（はじめと最後は完全性の関係）。定義の式と合っています。
  - #strong[完全性]：$chevron.l x|(sum_n |n chevron.r chevron.l n|)|x' chevron.r = sum_n phi_n (x) phi_n (x')^*$が$chevron.l x|x' chevron.r = delta(x - x')$に等しいことが、第27巻第8節の完全性の関係です。
]

#part[運動量表示]

#step(5, [運動量の向きの成分])[
  同じ状態の、運動量$p$の向きの成分は、あいだに$integral |x chevron.r chevron.l x| dif x$をはさんで
  $ chevron.l p|psi chevron.r = integral chevron.l p|x chevron.r chevron.l x|psi chevron.r dif x = 1 / sqrt(2 pi ℏ) integral ee^(-ii p x slash ℏ) psi(x) dif x $
  です（$chevron.l p|x chevron.r = chevron.l x|p chevron.r^*$）。第38巻第10節の$tilde(psi)(k)$を使うと、$chevron.l p|psi chevron.r = tilde(psi)(p slash ℏ) slash sqrt(2 pi ℏ)$です。運動量の確率密度$|chevron.l p|psi chevron.r|^2 = |tilde(psi)|^2 slash (2 pi ℏ)$は、第38巻第10節と一致します。

  また、$integral |chevron.l p|psi chevron.r|^2 dif p = chevron.l psi|psi chevron.r = 1$です。井戸の中の粒子の例が図6.2です。

  運動量表示での位置の演算子は、$x chevron.l p|x chevron.r = ii ℏ (upright(d) slash upright(d) p) chevron.l p|x chevron.r$を使うと
  $ chevron.l p|hat(x)|psi chevron.r = integral x chevron.l p|x chevron.r chevron.l x|psi chevron.r dif x = ii ℏ (dif) / (dif p) integral chevron.l p|x chevron.r chevron.l x|psi chevron.r dif x = ii ℏ (dif) / (dif p) chevron.l p|psi chevron.r $
  です。位置表示とは、かけ算と微分の役が入れかわっています。
]

#example("read-6",split:false,title: [ガウス型の波束の運動量表示])[
  運動量の平均が$p_0$のガウス型の波束
  $ psi(x) = (2 pi sigma^2)^(-1 slash 4) ee^(-x^2 slash (4 sigma^2)) ee^(ii p_0 x slash ℏ) $
  を考えます。$ee^(-x^2 slash (4 sigma^2))$のフーリエ変換は、$a = 1 slash (4 sigma^2)$として$2 sigma sqrt(pi) ee^(-sigma^2 k^2)$で、$ee^(ii p_0 x slash ℏ)$をかけると$k$が$k - p_0 slash ℏ$にずれます。$k = p slash ℏ$として
  $ chevron.l p|psi chevron.r = (2 pi sigma^2)^(-1 slash 4) / sqrt(2 pi ℏ) 2 sigma sqrt(pi) ee^(-sigma^2 (p - p_0)^2 slash ℏ^2) $
  です。2乗すると、係数は$sqrt(2 slash pi) thin sigma slash ℏ$になり
  $ |chevron.l p|psi chevron.r|^2 = sqrt(2 / pi) sigma / ℏ ee^(-2 sigma^2 (p - p_0)^2 slash ℏ^2) $
  です。平均$p_0$、標準偏差$sigma_p = ℏ slash (2 sigma)$のガウス分布です。位置の標準偏差は$sigma$なので$sigma_x sigma_p = ℏ slash 2$で、第39巻第8節の不確定性関係の等号の場合です。
]

#zu("6.2", fig62, [幅$L$の無限井戸の、$n = 1$（青）と$n = 3$（橙）の運動量の確率密度（横は$p L slash (pi ℏ)$）。$n = 3$では$plus.minus 3 pi ℏ slash L$の近くに山があるが、運動量は1~つの値に決まらず広がっている（確認問題6.3）。])

#stuck[
  #qa(
    [$|p chevron.r$は規格化できないのに、状態として使ってよいのですか。],
    [$|p chevron.r$そのものは、実際に用意できる状態ではありません。状態を展開するための基底として使います。実際の状態は$integral c(p) |p chevron.r dif p$の形の波束で、$integral |c(p)|^2 dif p = 1$と規格化できます。運動量を測ると、「ある範囲の値が出る確率」が$|c(p)|^2 dif p$で決まります。],
  )
]

#misread[
  「$|chevron.l x|psi chevron.r|^2$は、位置$x$に見つかる確率」は誤りです。これは確率の密度で、確率は幅$dif x$をかけた$|chevron.l x|psi chevron.r|^2 dif x$です。

  ちょうど1点$x$に見つかる確率は0です。運動量でも同じで、確率は$|chevron.l p|psi chevron.r|^2 dif p$です。
]

#summary[連続な固有値では$chevron.l p|p' chevron.r = delta(p - p')$とそろえ、完全性は積分で書きます。\ 波動関数は位置の成分$chevron.l x|psi chevron.r$、運動量表示は運動量の成分$chevron.l p|psi chevron.r$です。]

#exercise("E6-0", [波束をずらすと何が変わるか],kind:[例題])[
直線上の規格化された波束$f(x)$の運動量表示を$g(p)$とします。変換には$chevron.l p|x chevron.r=ee^(-ii p x slash ℏ) slash sqrt(2 pi ℏ)$を使います。長さ$d>0$、運動量$q>0$として、$psi(x)=ee^(ii q x slash ℏ) f(x-d)$の運動量表示を求めてください。

もとの運動量の平均が0、標準偏差が$s$なら、新しい平均と標準偏差はいくらですか。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  直線上で$chevron.l x|p chevron.r=ee^(ii p x slash ℏ) slash sqrt(2 pi ℏ)$とし、連続固有値の規格化を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$chevron.l x|(integral |p chevron.r chevron.l p| dif p)|x' chevron.r = delta(x - x')$を、$chevron.l x|p chevron.r = ee^(ii p x slash ℏ) slash sqrt(2 pi ℏ)$から示しなさい。],
    [(2)　$|x| < a slash 2$で$1 slash sqrt(a)$、ほかで0の状態の$chevron.l p|psi chevron.r$を求めなさい。],
    [(3)　(2)で$integral |chevron.l p|psi chevron.r|^2 dif p = 1$を確かめなさい（$integral_(-infinity)^infinity sin^2 u slash u^2 dif u = pi$を使ってよい）。],
  )
]

#exercise("s6.2", [6.2])[
  運動量表示$f(p) = chevron.l p|psi chevron.r$が実数で、遠くで0に近づく状態$psi$（たとえば実数の偶関数）を考えます。これを$x_0$だけずらした状態を$psi_2 (x) = psi(x - x_0)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l p|psi_2 chevron.r = ee^(-ii p x_0 slash ℏ) f(p)$を示しなさい。],
    [(2)　ずらしても、運動量の確率密度が変わらないことを示しなさい。],
    [(3)　運動量表示の$hat(x)$を使って、$psi_2$での$chevron.l x chevron.r$が$x_0$になることを示しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  幅$L$の無限井戸（$0 < x < L$）の$phi_1 = sqrt(2 slash L) sin (pi x slash L)$の運動量表示を求めます。$k = p slash ℏ$、$a = pi slash L$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$k != plus.minus a$のとき、$integral_0^L sin (a x) ee^(-ii k x) dif x = a (1 + ee^(-ii k L)) slash (a^2 - k^2)$を示しなさい（$sin (a x) = (ee^(ii a x) - ee^(-ii a x)) slash (2 ii)$を使う）。],
    [(2)　$|chevron.l p|phi_1 chevron.r|^2$を書き、$p = 0$での値と、$p L slash ℏ = plus.minus 3 pi$で0になることを確かめなさい。],
    [(3)　$phi_1$は$ee^(plus.minus ii pi x slash L)$の重ね合わせに見えるのに、運動量が$plus.minus pi ℏ slash L$の2~つに決まらない理由を説明しなさい。],
  )
]

#deepdive[
  位置や運動量の固有ケットは、単独では規格化できません。確率を求めるときは、規格化した波束を用意し、確率密度を区間で積分します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([運動量の固有関数が規格化できないことを確かめ、デルタ関数で大きさをそろえられる], [ステップ1・2、定義（連続固有値の規格化）、図6.1、式を読む、手が止まりやすいところ、確認問題6.1]),
  ([位置の固有ケットを使い、波動関数を$chevron.l x|psi chevron.r$と読める], [ステップ3・4、定義（位置表示）、式を読む、よくある誤解、確認問題6.1]),
  ([運動量表示を位置表示から求め、運動量の確率の分布を計算できる], [ステップ5、#study-ref("read-6")[解説例「ガウス型の波束の運動量表示」]、図6.2、確認問題6.2・6.3]),
)

#nextsec([第7節　交換関係])[
  位置と運動量の交換子$[hat(x), hat(p)] = ii ℏ$を出発点に、交換子の計算の規則と、交換する量の同時固有状態、一般の不確定性関係を導きます。
]
]
