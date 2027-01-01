#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のステップ4 は一様なすき間、到達テスト5 はガウス関数のすき間。ここは導波管の場の形 cos(πx/a) のすき間で、暗い向きが残り、まん中の束が 1.5 倍に広がるかわりに、まわりへのもれが 10 分の 1 ほどに減ることを、2つのグラフを重ねて比べる。

// 図1：ラッパ形の口（縮尺は正しくない）。横が z、縦が x。口での電場の大きさ cos(πx/a) を橙で描く
#let fig-horn = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let wall = (paint: c.ink, thickness: 1.4pt)
  let h = 0.36
  let A = 1.25
  let z0 = -2.4
  line((-4.4, h), (z0, h), (0, A), stroke: wall)
  line((-4.4, -h), (z0, -h), (0, -A), stroke: wall)
  arr((-4.1, 0), (-3.0, 0), color: c.red, w: 1.0pt, s: 0.45)
  content((-3.4, -h - 0.1), anchor: "north", lab(size: 8pt)[導波管])
  // 口での電場の大きさ
  line((0, -A), (0, A), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  curve(t => (0.75 * calc.cos(calc.pi * t / (2 * A)), t), -A, A, n: 60, stroke: (paint: c.orange, thickness: 1.2pt))
  content((0.72, -0.85), anchor: "west", lab(size: 8pt, fill: c.orange)[$A(x) = cos(pi x \/ a)$])
  // 幅 a
  line((-0.22, -A + 0.03), (-0.22, A - 0.03), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.3, -0.35), anchor: "east", lab(size: 8.5pt)[$a$])
  // 軸と角 θ
  line((-0.6, 0), (4.6, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, A), (0, A + 0.55), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, A + 0.6), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  let th = 17deg
  arr((0, 0), (4.3 * calc.cos(th), 4.3 * calc.sin(th)), color: c.red, w: 1.0pt, s: 0.45)
  arc((0, 0), start: 0deg, stop: th, radius: 2.0, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((2.22, 0.33), lab(size: 8.5pt)[$theta$])
  content((4.3 * calc.cos(th) + 0.05, 4.3 * calc.sin(th)), anchor: "west", lab(size: 8pt, fill: c.red)[遠くの点へ])
})

#problem([6], level: "hyojun", title: [ラッパの口から広がる電波], fuda: "24-5, 24-8, 10-6", time: [35分], types: ([作図], [説明]))[
  導波管を進んできた $"TE"_10$ 波を、口をラッパのように広げてから外へ出します（図1）。場の形は、広がるあいだも保たれるとします。口の中央を $x = 0$ とすると、幅 $a$ の口での電場は、向きが紙面に垂直で、大きさが
  $ A(x) = cos((pi x) / a) quad (abs(x) < a / 2) $
  に比例します（口の外では0）。口の面では、どの点も同じ位相で振動しています。$x z$ 面の中の広がりだけを考えます。$a$ は波長 $lambda$ よりずっと大きく、$z$ 軸からの角 $theta$ は小さいとします。

  #zu([1], fig-horn, [ラッパ形の口（縮尺は正しくない）。橙の曲線は、口での電場の大きさ。])

  口から十分遠くでは、角 $theta$ の向きの電場の振幅は
  $ tilde(A)(k_x) = integral_(-a \/ 2)^(a \/ 2) A(x) ee^(-ii k_x x) dif x, quad k_x = (2 pi sin theta) / lambda $
  に比例します。比べる相手として、同じ幅 $a$ で $A(x) = 1$ の「一様なすき間」も考えます。一様なすき間では $tilde(A)(k_x) = 2 sin(k_x a \/ 2) \/ k_x$ です。この式は使ってかまいません。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$cos$ を2つの指数関数に分けて、$u = k_x a \/ 2 = pi a sin theta \/ lambda$ とおくと、口からの波の振幅が次の式になることを示しなさい。
    $ tilde(A) = (2 a) / pi dot (cos u) / (1 - (2 u \/ pi)^2) $],
    [(2)　$u = pi \/ 2$ では、分子も分母も0です。$u -> pi \/ 2$ の極限を求め、この向きが暗いかどうかを答えなさい。また、$theta = 0$ から見ていって、最初に暗くなる向きの $a sin theta \/ lambda$ を求め、一様なすき間と比べなさい。],
    [(3)　それぞれのまん中（$theta = 0$）の強度を1とします。$a sin theta \/ lambda = 0$、$0.5$、$1$、$1.5$、$2$、$2.5$ での強度を、口と一様なすき間について求め、2つのグラフを重ねて描きなさい。],
    [(4)　$a = 30$~cm、$lambda = 3.0$~cm のとき、最初に暗くなる向きは、それぞれ何度ですか（$sin 5.7 degree approx 0.10$、$sin 8.6 degree approx 0.15$）。口からどれくらい離れて測ればよいですか。また、ふちで電場が0になる口のほうが、まわりへのもれが小さい理由を説明しなさい。],
  )
]
