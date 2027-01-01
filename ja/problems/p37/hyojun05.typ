#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編は、1次元の厳密な磁化（確認問題4.2）と、全部の隣を平均で置きかえる平均場近似（第5節）を別々に使う。ここは、鎖の中を厳密な式で、鎖どうしを平均場近似で扱って1つの自己無撞着方程式につなぎ、弱いつながりがそろい始める温度をどう決めるかを調べる。

// 図1：鎖の束。鎖にそった強さ J（太い線）、隣の鎖との強さ J'（細い破線）
#let fig-bundle = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bx = ((0, 0), (1.5, 0), (3.0, 0), (0.75, 0.42), (2.25, 0.42), (3.75, 0.42))
  let dz = 0.62
  // 鎖どうしのつながり（2つの高さだけ描く）
  let st = (paint: c.orange, thickness: 0.8pt, dash: "dashed")
  for k in (1, 3) {
    let z = k * dz
    line((0, z), (3.0, z), stroke: st)
    line((0.75, 0.42 + z), (3.75, 0.42 + z), stroke: st)
    for x in (0, 1.5, 3.0) { line((x, z), (x + 0.75, z + 0.42), stroke: st) }
  }
  for p in bx {
    line((p.at(0), p.at(1) - 0.3), (p.at(0), p.at(1) + 4 * dz + 0.3), stroke: (paint: c.blue, thickness: 1.8pt))
    for k in range(5) { circle((p.at(0), p.at(1) + k * dz), radius: 0.085, fill: c.blue, stroke: none) }
  }
  content((4.05, 0.42 + 2.5 * dz), anchor: "west", lab(size: 8.5pt, fill: c.blue)[鎖の中：強さ $J$])
  content((4.05, 0.42 + 1 * dz), anchor: "west", lab(size: 8.5pt, fill: c.orange)[鎖どうし：強さ $J'$])
})

#problem([5], level: "hyojun", title: [1% のつながりで、鎖の束はそろうか], fuda: "37-4, 37-5, 37-9, 37-10", time: [35分], types: ([見積もり], [説明]))[
  磁気モーメントが、鎖の形に並んだ結晶があります。向きは $plus.minus 1$ の2つで、鎖の中の隣どうしは強さ $J$ で、隣の鎖の同じ高さの磁気モーメントどうしは、ずっと弱い強さ $J'$（$0 < J' << J$）で、同じ向きにそろおうとします（図1）。1本の鎖のまわりには、隣の鎖が $z' = 4$ 本あります。

  #zu([1], fig-bundle, [弱くつながった鎖の束。鎖の中の強さは $J$、隣の鎖との強さは $J'$。横のつながりは、2つの高さの分だけを描いた。])

  1本の鎖だけなら、磁場がそろえる強さ $h$（エネルギー）のもとでの向きの平均 $m$ は、$beta = 1 \/ (k_upright(B) T)$ として、厳密に次の式になります（使ってよい）。
  $ m = (sinh beta h) / sqrt(sinh^2 beta h + ee^(-4 beta J)) $
  そこで、鎖の中はこの式で扱い、隣の鎖からの影響だけを平均場近似で扱います。鎖はとても長いとします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　外からの磁場 $h$ があるとき、鎖の束の $m$ が満たす自己無撞着方程式を立てなさい。],
    [(2)　$h = 0$ で、0でない $m$ が現れ始める温度 $T_upright(c)$ を決める式を求めなさい。$k_upright(B) T_upright(c)$ が $0.70 J$ になる $J'$ と、$0.43 J$ になる $J'$ を、$J$ を単位として求めなさい（$ee^(-2 \/ 0.70) = 0.0574$、$ee^(-2 \/ 0.43) = 0.00955$）。鎖どうしのつながりを10分の1にすると、$T_upright(c)$ はおよそ何倍になりますか。],
    [(3)　低温では、鎖の相関の長さ $xi$（鎖の中の間隔を単位とする）は $xi approx ee^(2 J \/ (k_upright(B) T)) \/ 2$ です。(2) の式を $xi$ で書き直し、1% のつながりでも $T_upright(c)$ がこれほど高くなるわけを、言葉で説明しなさい。$J' -> 0$ で $T_upright(c)$ はどうなりますか。],
    [(4)　この近似では、$T_upright(c)$ のすぐ下の $m$ は $(T_upright(c) - T)^(1 \/ 2)$ に比例します。実際の結晶で $T_upright(c)$ のごく近くを測ると、臨界指数 $beta$（$1 \/ (k_upright(B) T)$ の $beta$ とは別のもの）は、1次元・2次元・3次元のどのイジング模型の値に近いと予想されますか（2次元は $1 \/ 8$、3次元は 0.326。1次元では、そろう温度がありません）。理由も答えなさい。],
  )
]
