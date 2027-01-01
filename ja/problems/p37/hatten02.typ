#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節（ステップ1〜6、確認問題5.1〜5.3）と到達5 は、隣をすべて平均で置きかえる近似を立てて解く。ここは、中心と隣の相互作用をそのまま残す近似を自分で組み、T_c を出し、輪のない枝分かれの格子では相関関数の和が同じ T_c で発散することを示す。確認問題10.1（1次元の相関の和）は z = 2 の場合にあたる。

// 図1 (a)：中心 σ0 と隣の z 個（z = 4）。隣には外側からの磁場 h'。(b)：輪のない枝分かれ（z = 3）
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.15
  for (k, a) in (0deg, 90deg, 180deg, 270deg).enumerate() {
    let p = (r * calc.cos(a), r * calc.sin(a))
    line((0, 0), p, stroke: 1.3pt + c.ink)
    for d in (-32deg, 0deg, 32deg) {
      let q0 = (p.at(0) + 0.78 * calc.cos(a + d), p.at(1) + 0.78 * calc.sin(a + d))
      let q1 = (p.at(0) + 0.2 * calc.cos(a + d), p.at(1) + 0.2 * calc.sin(a + d))
      line(q0, q1, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"), mark: (end: ">", fill: c.orange, scale: 0.4))
    }
    circle(p, radius: 0.13, fill: c.blue, stroke: none)
  }
  circle((0, 0), radius: 0.13, fill: c.red, stroke: none)
  content((0.12, 0.14), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$sigma_0$])
  content((0.52, -0.1), anchor: "north", lab(size: 8.5pt)[$J$])
  content((1.1, 0.2), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$sigma_1$])
  content((2.0, 0), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$h'$])
  content((0, -2.15), anchor: "north", lab(size: 8pt)[(a)　取り出した部分（$z = 4$）])
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = (0.75, 1.35, 1.85)
  let P(r, a) = (r * calc.cos(a), r * calc.sin(a))
  for k in range(3) {
    let a = 90deg + 120deg * k
    line((0, 0), P(R.at(0), a), stroke: 1.1pt + c.ink)
    for d in (-32deg, 32deg) {
      line(P(R.at(0), a), P(R.at(1), a + d), stroke: 1.1pt + c.ink)
      for e in (-15deg, 15deg) {
        line(P(R.at(1), a + d), P(R.at(2), a + d + e), stroke: 1.1pt + c.ink)
        line(P(R.at(2), a + d + e), P(R.at(2) + 0.22, a + d + e - 5deg), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
        line(P(R.at(2), a + d + e), P(R.at(2) + 0.22, a + d + e + 5deg), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
        circle(P(R.at(2), a + d + e), radius: 0.08, fill: c.blue, stroke: none)
      }
      circle(P(R.at(1), a + d), radius: 0.09, fill: c.blue, stroke: none)
    }
    circle(P(R.at(0), a), radius: 0.1, fill: c.blue, stroke: none)
  }
  circle((0, 0), radius: 0.12, fill: c.red, stroke: none)
  content((0.14, 0.02), anchor: "west", lab(size: 8.5pt, fill: c.red)[$sigma_0$])
  content((0, -2.15), anchor: "north", lab(size: 8pt)[(b)　輪のない枝分かれ（$z = 3$）])
})
#let fig1 = grid(columns: (auto, auto), column-gutter: 36pt, align: bottom, fig1a, fig1b)

#problem([2], level: "hatten", title: [隣を1段だけ正確に扱う], fuda: "37-3, 37-5, 37-10", time: [75分], types: ([長い計算], [説明]))[
  どの格子点も隣が $z$ 個ある格子で、磁場のないイジング模型（$sigma_i = plus.minus 1$、隣どうしの組のエネルギーが $-J sigma_i sigma_j$、$J > 0$）を考えます。隣をすべて平均で置きかえる平均場近似を、1段だけよくします。$K = J \/ (k_upright(B) T)$ とします。

  1つの向き $sigma_0$ と、その隣の $z$ 個 $sigma_1, dots, sigma_z$ だけを取り出します（図1(a)）。$sigma_0$ と隣との相互作用は、そのまま扱います。隣の1つ1つが、さらに外側から受ける影響は、どれも同じ強さの磁場とみなし、エネルギー $-h' sigma_k$（$k = 1, dots, z$）で表します。$sigma_0$ には、この磁場はかかりません。隣の $z$ 個どうしは、直接には相互作用しないとします。$h'$ の値は、まだ決まっていません。

  #zu([1], fig1, [(a) 太い線の相互作用はそのまま扱い、外側からの影響（破線）を磁場 $h'$ で表す。(b) どの点も隣が3個で、どこにも輪がないつながり方。点線の先も、同じように続く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　取り出した部分も、もとの格子の一部です。このことから $h'$ を決める条件を立て、そろい始める温度 $T_upright(c)$ を、$z$ と $J$ で表しなさい。],
    [(2)　(1) の $T_upright(c)$ が、$z = 2$ と、$z -> infinity$ で、それぞれ知っている結果にもどるかを調べなさい。また、正方格子（$z = 4$）と立方格子（$z = 6$）の値を求め、平均場近似の値、本当の値（正方格子 $2.27 J \/ k_upright(B)$、立方格子 $4.51 J \/ k_upright(B)$）と比べなさい（$ln 2 = 0.6931$、$ln 1.5 = 0.4055$）。],
    [(3)　図1(b) のように、どの点も隣が $z$ 個で、どこにも輪がないつながり方を考えます。端は、とても遠くにあるとします。十分に高い温度から冷やしていくとき、端から遠い1点 $sigma_0$ の磁化率 $chi = partial chevron.l sigma_0 chevron.r \/ partial h$（$h$ は、すべての点に同じようにかけた弱い磁場の項）が発散する温度を、相関関数の和から求め、(1) と比べなさい。その結果をもとに、(2) の正方格子の値が、本当の値とずれる理由を説明しなさい。],
  )
]
