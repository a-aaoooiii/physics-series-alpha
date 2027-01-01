#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) 壁のない井戸の φ₁（青）と、壁のある井戸の S = |φ₂|（橙）。縦は √(2/L) を単位にした値。(b) エネルギーを低い順に4つ
#let fig-k07a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.4, 1.7)
  line((0, 0), (sx, 0), stroke: 0.6pt + c.sub)
  for x in (0, 1) { line((x * sx, 0), (x * sx, 2.5), stroke: 1.8pt + c.sub) }
  line((0.5 * sx, 0), (0.5 * sx, 2.5), stroke: (paint: c.orange, thickness: 1.6pt))
  content((0.5 * sx, 2.55), anchor: "south", lab(size: 8pt, fill: c.orange)[壁])
  curve(x => (x * sx, calc.sin(calc.pi * x) * sy), 0, 1, n: 80, stroke: (paint: c.blue, thickness: 1.4pt, dash: "dashed"))
  curve(x => (x * sx, calc.abs(calc.sin(2 * calc.pi * x)) * sy), 0, 1, n: 160, stroke: 1.4pt + c.orange)
  content((0.36 * sx, 1.93), anchor: "south", lab(size: 8pt, fill: c.blue)[$phi_1$])
  content((0.82 * sx, 1.78), anchor: "south", lab(size: 8pt, fill: c.orange)[$S$])
  for (x, t) in ((0, [0]), (0.5, [$L \/ 2$]), (1, [$L$])) { content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
})
#let fig-k07b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.165
  let lev(x, e, t) = {
    line((x, e * sy), (x + 1.3, e * sy), stroke: 1.4pt + (if x < 1 { c.blue } else { c.orange }))
    t
  }
  for e in (1, 4, 9, 16) {
    lev(0, e, content((-0.12, e * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[#if e == 1 [$E_1$] else [$#e E_1$]]))
  }
  for e in (4, 16) {
    line((2.9, e * sy + 0.035), (4.2, e * sy + 0.035), stroke: 1.4pt + c.orange)
    line((2.9, e * sy - 0.055), (4.2, e * sy - 0.055), stroke: 1.4pt + c.orange)
    content((4.32, e * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$#e E_1$（2つ）])
  }
  for (e0, e1) in ((1, 4), (4, 4), (9, 16), (16, 16)) {
    line((1.4, e0 * sy), (2.8, e1 * sy - (if e0 == e1 { -0.035 } else { 0.055 })), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"), mark: (end: "stealth", fill: c.sub, scale: 0.35))
  }
  content((0.65, 17.6 * sy), anchor: "south", lab(size: 8pt)[壁なし])
  content((3.55, 17.6 * sy), anchor: "south", lab(size: 8pt)[壁あり])
})
#let fig-k07 = grid(columns: (auto, auto), column-gutter: 20pt, row-gutter: 6pt, align: center + bottom,
  fig-k07a, fig-k07b,
  lab(size: 8pt)[(a) いちばん低い状態の形], lab(size: 8pt)[(b) 低いほうから4つのエネルギー],
)

#solution([7], level: "kihon", title: [真ん中に薄い壁を立てる], aim: [境界条件が1つ増えたとき、どの定常状態が残るかを形から見分け、確率密度が動くかどうかを、エネルギーの差で判断すること。], fuda: "38-7, 38-8", back: [第7節の無限井戸、第8節の2つの定常状態の重ね合わせ])[
  #plan[壁が足す条件は $phi(L \/ 2) = 0$ の1つだけです。もとの固有関数のうち、中央が節になっているものは、この条件をはじめから満たしています。満たさないものは、形を変えるしかありません。(3) は、定常状態の重ね合わせに直して、それぞれに時間の因子をかけます。]
  #solve[
    #strong[(1)]　偶数の番号を $n = 2 j$（$j = 1, 2, 3, dots$）と書くと、中央での値は
    $ phi_(2 j) (L / 2) = sqrt(2 / L) sin j pi = 0 $
    です。中央がもともと節なので、壁の条件を満たしています。井戸の中の方程式は、壁があってもなくても同じです。だから $phi_(2 j)$ は、そのまま、同じエネルギーの定常状態です。

    幅 $L \/ 2$ の無限井戸のエネルギー固有値は、$h^2 \/ (8 m L^2)$ の $L$ を $L \/ 2$ にかえて
    $ j^2 h^2 / (8 m (L \/ 2)^2) = 4 j^2 E_1 = (2 j)^2 E_1 = E_(2 j) $
    です。$E_2, E_4, E_6, dots$ と一致します。
    #kotae[中央が節なので、壁の条件 $phi(L \/ 2) = 0$ をはじめから満たす。幅 $L \/ 2$ の井戸のエネルギーは $4 j^2 E_1 = E_(2 j)$ で、一致する。]

    #strong[(2)]　壁のない井戸では、低いほうから $E_1$、$4 E_1$、$9 E_1$、$16 E_1$ です。壁のある井戸では、左の井戸と右の井戸に、同じエネルギーの状態が1つずつあります。したがって $4 E_1$、$4 E_1$、$16 E_1$、$16 E_1$ です。くらべると、1番目と3番目だけが上がっています。

    #zu([1], fig-k07, [(a) 壁のない井戸の $phi_1$（青の破線）と、壁のある井戸で左右が同じ符号の状態 $S = abs(phi_2)$（橙）。(b) 2つの井戸のエネルギー。1番目と3番目の状態だけが上がる。])

    $phi_1$ は中央でいちばん大きいので、壁の条件を満たしません。壁のある井戸では、$phi$ は $x = 0$、$L \/ 2$、$L$ の3か所で0です。半分の幅のあいだに0から上がって0へ戻るので、$phi_1$ よりきつく曲がらなければなりません。

    井戸の中では $phi'' = -(2 m E \/ ℏ^2) phi$ なので、同じ高さでくらべると、曲がり方の大きさは $E$ に比例します。きつく曲がる波は、エネルギーが高いのです。波長は $2 L$ から $L$ へ半分になり、運動量は2倍、エネルギーは4倍です。壁の厚さは関係ありません。中央で $phi$ を0にすることが、井戸の中の全体の形を変えています。
    #kotae[壁なし：$E_1$、$4 E_1$、$9 E_1$、$16 E_1$。壁あり：$4 E_1$、$4 E_1$、$16 E_1$、$16 E_1$。\ 形は図1 (a)。上がるのは、中央でも0になるために、$phi$ がきつく曲がるから。]

    #strong[(3)]　$phi_2 = sqrt(2 \/ L) sin(2 pi x \/ L)$ は、左半分で正、右半分で負です。左では $S = T = phi_2$ なので $(S + T) \/ sqrt(2) = sqrt(2) phi_2$、右では $S = -T$ なので和は0です。これは $chi$ と同じです。

    $T$ は (1) の $phi_2$ そのもので、エネルギーは $4 E_1$ です。$S$ は、右半分の符号を変えただけです。それぞれの半分で同じ方程式を満たし、壁で0なので、やはり $4 E_1$ の定常状態です。中央で折れていますが、通り抜けられない壁のところなので、かまいません。

    それぞれに時間の因子をかけると、因子が共通なので、外へくくり出せます。
    $ psi = 1 / sqrt(2) (S ee^(-4 ii E_1 t \/ ℏ) + T ee^(-4 ii E_1 t \/ ℏ)) = ee^(-4 ii E_1 t \/ ℏ) chi $
    全体にかかる位相が回るだけなので、$abs(psi)^2 = abs(chi)^2$ で、粒子はずっと左にいます。

    壁のない井戸の $phi_1$ と $phi_2$ では、エネルギーに差 $3 E_1$ があります。位相の差が時間とともに開くので、半周期後には $phi_1 + phi_2$ が $phi_1 - phi_2$ の形になり、右へ移りました。壁のある井戸では、$S$ と $T$ のエネルギーの差が0です。位相の差が開かないので、$S + T$ が $S - T$（右だけの状態）に変わることはありません。
    #kotae[$psi = ee^(-4 ii E_1 t \/ ℏ) chi$ で、$abs(psi)^2$ は変わらない。\ $S$ と $T$ のエネルギーがどちらも $4 E_1$ で、位相の差が開かないから。]
  ]
  #verify(
    limit: [エネルギーの差が $D$ の2つの状態は、周期 $h \/ D$ で往復します。壁のない井戸の $D = 3 E_1$ では $h \/ (3 E_1)$ です。$D$ を0に近づけると、周期は限りなく長くなり、「動かない」につながります。],
    other: [$chi$ は、幅 $L \/ 2$ の無限井戸の、いちばん低い状態そのものです。$phi_1$ の式の $L$ を $L \/ 2$ にかえると
      $ sqrt(2 / (L \/ 2)) sin (pi x) / (L \/ 2) = sqrt(2) dot sqrt(2 / L) sin (2 pi x) / L = sqrt(2) phi_2 $
      となり、左半分の $chi$ と一致します。],
  )
  #pitfall[
    #slip([壁が薄いので、$phi_1$ のエネルギーは少ししか上がらないとする], [通り抜けられない壁では、薄くても $phi(L \/ 2) = 0$ が必ず要ります。この条件に、厚さは出てきません。], [壁のある井戸は、幅 $L \/ 2$ の井戸が2つ並んだものです。いちばん低いエネルギーは $4 E_1$ で、$E_1$ に近い値はありません。])
    #slip([壁のある井戸の、いちばん低い状態は $phi_2$ だけとする], [左右の符号をそろえた $S$ も、同じエネルギーの別の状態です。], [$phi_2$ の確率密度は左右で同じです。$phi_2$ しかなければ、左だけにいる状態を作れません。])
  ]
  #further[壁がほんの少しだけ粒子を通すと、$S$ のエネルギーは $T$ よりわずかに低くなり、小さな差 $D$ が生まれます。すると、左だけにいた粒子は、周期 $h \/ D$ で、ゆっくり左右を往復します。壁を通り抜ける割合は、第39巻第2節「トンネル効果」で計算します。]
]
