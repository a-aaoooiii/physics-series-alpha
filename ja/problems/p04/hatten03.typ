#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第11節の例題と確認問題11.1・11.2・11.4 は、道の上を離れない（または飛んだままの）物体の速さを求め、最下点の張力を計算する。ここは、面が押す力が0になって物体が面を離れる条件を、速度の水平成分の増え方として読み、丘の形によって「離れる・離れない」が分かれることまで求める。

// 図1：丘 z = h(x) の頂上を水平に通り、面の上を下る物体
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let h(x) = 1.15 * (1 + calc.cos(x * 36deg))
  let dh(x) = -1.15 * 0.6283185 * calc.sin(x * 36deg)
  line(..range(61).map(i => { let x = -1.6 + 6.4 * i / 60; (x, h(x)) }), (4.8, -0.25), (-1.6, -0.25), close: true, fill: c.gray-l, stroke: none)
  curve(x => (x, h(x)), -1.6, 4.8, n: 90, stroke: (paint: c.ink, thickness: 1.2pt))
  // 軸（頂上を通る）
  line((0, -0.25), (0, 3.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-1.6, -0.25), (5.4, -0.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.46, -0.25), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.41), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  content((-0.08, -0.33), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  // 頂上の物体
  circle((0, h(0) + 0.09), radius: 0.09, fill: c.blue, stroke: none)
  arr((0.1, h(0) + 0.09), (1.1, h(0) + 0.09), color: c.blue, w: 1.3pt)
  content((1.15, h(0) + 0.1), anchor: "west", lab(fill: c.blue)[$v_0$])
  // 途中の物体
  let xp = 2.3
  let d = dh(xp)
  let n = calc.sqrt(1 + d * d)
  let P = (xp - 0.09 * d / n, h(xp) + 0.09 / n)
  let nx = -d / n
  let nz = 1 / n
  arr((P.at(0) + 0.09 * nx, P.at(1) + 0.09 * nz), (P.at(0) + 1.15 * nx, P.at(1) + 1.15 * nz), color: c.green, w: 1.3pt)
  content((P.at(0) + 1.15 * nx + 0.06, P.at(1) + 1.15 * nz + 0.02), anchor: "south-west", lab(fill: c.green)[面が押す力（大きさ $N$）])
  arr(P, (P.at(0) + 1.5 / n, P.at(1) + 1.5 * d / n), color: c.blue, w: 1.3pt)
  arr(P, (P.at(0) + 1.5 / n, P.at(1)), color: c.orange, w: 1.1pt)
  line((P.at(0) + 1.5 / n, P.at(1)), (P.at(0) + 1.5 / n, P.at(1) + 1.5 * d / n), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((P.at(0) + 1.5 / n + 0.06, P.at(1) + 0.02), anchor: "west", lab(fill: c.orange)[$v_x$])
  content((P.at(0) + 1.5 / n + 0.06, P.at(1) + 1.5 * d / n), anchor: "west", lab(fill: c.blue)[$bold(v)$])
  circle(P, radius: 0.09, fill: c.blue, stroke: none)
  content((1.0, 0.65), anchor: "center", lab(size: 8pt, fill: c.sub)[丘 $z = h(x)$])
})
#problem([3], level: "hatten", title: [丘を越える物体は、いつ面を離れるか], fuda: "4-4, 4-5, 4-11, 1-4", time: [75分], types: ([長い計算],))[
  鉛直な $x z$ 平面の中の運動を考えます（$x$ 軸は水平、$z$ 軸は鉛直上向き）。なめらかな丘の面の高さは、$x$ の関数 $z = h(x)$ で表されます。頂上は $x = 0$ で、$h'(0) = 0$ です。$x > 0$ は下り坂で、$h'(x) < 0$ です。

  質量 $m$ の小さな物体が、頂上を、$x$ 軸の正の向きに速さ $v_0$ で通り、丘を下ります（図1）。面は、物体を、面に垂直な向きに押すことはできますが、引くことはできません。摩擦と空気の抵抗は無視し、重力の加速度の大きさを $g$ とします。物体の速度の水平成分を $v_x$ と書きます。

  #zu([1], fig1, [丘の頂上を水平に通り、面の上を下る物体。面が押す力は、面に垂直で、丘の外向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　物体が面の上を動くあいだの $v_x^2$ を、$x$ の関数として、$v_0$、$g$、$h(x)$、$h'(x)$ などで表しなさい。また、面が押す力の大きさ $N$ を、$v_x^2$ の $x$ についての導関数を使って表しなさい（$x > 0$ とします）。この2つから、物体が面を離れるのは $v_x$ がどうなるところかを説明しなさい。],
    [(2)　丘の断面が、半径 $R$ の円の上の部分だとします。$v_0^2 < g R$ のとき、物体が面を離れる位置を、円の中心から見て鉛直上向きから測った角 $theta$ で表しなさい。$v_0$ を0に近づけると、離れる位置は、頂上からどれだけ下がったところに近づきますか。また、$R = 5.0$~m、$v_0 = 3.5$~m/s、$g = 9.8 space "m/s"^2$ のとき、離れる位置は頂上から何 m 下ですか。],
    [(3)　丘の形が、放物線 $z = -x^2 \/ (2 L)$（$L$ は正の定数）だとします。$N$ を $x$ の関数として求め、物体が面を離れるかどうかを、$v_0^2$ の大きさで場合に分けて答えなさい。$v_0^2 = g L$ のときの $N$ の値について、その理由を、同じ頂上から水平に投げ出された物体の軌道と比べて説明しなさい。],
  )
]
