#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.2(2) は力のない平面、図7.1 は一様な重力で、W 一定の線が軌道に垂直なことを見る。ここはポテンシャルエネルギーの段差で軌道と線がどう折れるかを作図し、線がつながることだけから、曲がる向きの式を読み直す。
// 問題集 第17巻 標準6(1)（曲がった網をこえる電子）と曲がる向きの式が同じ形になるが、そこでは電場が網に垂直なことから出し、電子を集めることが主題。ここでは W 一定の線の作図が主題。

// 図1：境目 x = 0 で U が 0 から U0 に変わる。斜めに来る粒子
#let fig-step = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, -1.7), (3.4, 1.7), fill: c.gray-l, stroke: none)
  line((-3.4, 0), (3.55, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.8), (0, 1.9), stroke: (paint: c.ink, thickness: 1.0pt))
  content((3.61, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.95), anchor: "south", lab(size: 8pt)[境目 $x = 0$])
  let L = 2.7
  let S = (-L * calc.cos(30deg), -L * calc.sin(30deg))
  arr(S, (-0.04, -0.023), color: c.blue, w: 1.2pt)
  circle(S, radius: 0.07, fill: c.blue, stroke: none)
  content((S.at(0) - 0.12, S.at(1)), anchor: "east", lab(fill: c.blue)[粒子])
  arc((0, 0), start: 180deg, stop: 210deg, radius: 1.0, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((-1.2, -0.3), lab[$theta_1$])
  content((-2.3, 1.2), lab[$U = 0$])
  content((2.3, 1.2), lab[$U = U_0$])
  content((1.7, -0.85), lab(size: 8pt, fill: c.sub)[どう進む？])
})

#problem([7], level: "hyojun", title: [段差で曲がる粒子と、$W$ 一定の線], fuda: "14-7, 12-7", time: [35分], types: ([作図],))[
  平面の上を動く質量 $m$ の粒子があります。ポテンシャルエネルギー $U$ は $x$ だけで決まり、$x < 0$ では0、$x > 0$ では $U_0$ です（図1。境目では、ごくうすい層の中で、0から $U_0$ までなめらかに増えます）。エネルギー $E$ は $E > U_0 > 0$ です。$x < 0$ から来た粒子の速度と $x$ 軸のなす角を $theta_1$、境目をこえたあとの角を $theta_2$ とします。

  主関数を $S = W(x, y) - E t$ とおくと、$W$ はハミルトン-ヤコビ方程式
  $ 1 / (2 m) [((partial W) / (partial x))^2 + ((partial W) / (partial y))^2] + U(x) = E $
  を満たし、運動量は $bold(p) = nabla W$ です。

  #zu([1], fig-step, [境目の左では $U = 0$、右では $U = U_0$。粒子は左から、$x$ 軸と角 $theta_1$ をなして来る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$W = p_y y + X(x)$（$p_y$ は定数）とおいて $X'(x)$ を求めなさい。$p_y$ が境目の両側で同じことから、$sqrt(E) sin theta_1 = sqrt(E - U_0) sin theta_2$ を示し、$U_0 = 2 E \/ 3$、$theta_1 = 30 degree$ のときの $theta_2$ を求めなさい。],
    [(2)　(1) の数値の場合に、粒子の軌道と、$W$ が一定の線を、境目の両側に描きなさい。線は、$W$ の値が同じ量 $Delta W$ ずつ違うように、何本か並べること。線の間隔は、粒子の速い側と遅い側のどちらで広く、何倍ですか。],
    [(3)　$W$ は境目でもつながっているので、$W$ 一定の線も境目の上で折れるだけで、切れません。このことと、(2) で使った線の向きと間隔から（$p_y$ が両側で同じことは使わずに）、(1) の $theta_1$ と $theta_2$ の関係を導き直しなさい。],
    [(4)　$U_0 = 2 E \/ 3$ のまま、$theta_1$ を大きくしていくと、ある角から先は、粒子は $x > 0$ に入れなくなります。$E > U_0$ なのに入れない理由を説明し、その角のサインを求めなさい。],
  )
]
