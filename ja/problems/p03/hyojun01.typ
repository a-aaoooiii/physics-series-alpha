#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「上向きに立てた振り子」は特性方程式だけ、例題「落ちるまでの時間を、エネルギー保存から」と確認問題2.4はエネルギー保存だけで解く。ここは増えていく1つの運動を両方の道で解いて一致させ、はじめの長さを変えたときの時間の延び方を読む。

// 図1：テーブルの角から垂れた鎖
#let fig-chain = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // テーブル
  rect((-4.2, -0.32), (0, 0), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  content((-2.1, -0.4), anchor: "north", lab(size: 8pt, fill: c.sub)[テーブル])
  // 角のガイド
  arc((0.02, 0.24), start: 90deg, stop: 0deg, radius: 0.24, stroke: (paint: c.sub, thickness: 1.6pt))
  content((0.34, 0.24), anchor: "west", lab(size: 8pt, fill: c.sub)[ガイド])
  // 鎖（丸い輪の並び）
  for i in range(16) {
    circle((-2.9 + i * 0.185, 0.1), radius: 0.075, stroke: (paint: c.blue, thickness: 1pt), fill: white)
  }
  circle((0.085, 0.045), radius: 0.075, stroke: (paint: c.blue, thickness: 1pt), fill: white)
  for i in range(7) {
    circle((0.11, -0.135 - i * 0.185), radius: 0.075, stroke: (paint: c.blue, thickness: 1pt), fill: white)
  }
  content((-1.45, 0.28), anchor: "south", lab(fill: c.blue)[鎖（長さ $ell$、質量 $m$）])
  // 垂れた長さ x
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((0.6, 0), (0.6, -1.32), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  line((0.05, 0), (0.75, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((0.22, -1.32), (0.75, -1.32), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.7, -0.66), anchor: "west", lab[$x(t)$])
  // 動く向き
  arr((-3.95, 0.3), (-3.2, 0.3), color: c.red, w: 0.9pt)
  arr((-0.25, -0.62), (-0.25, -1.3), color: c.red, w: 0.9pt)
  content((-3.58, 0.4), anchor: "south", lab(fill: c.red)[速さ $x'$])
  content((-0.36, -0.95), anchor: "east", lab(fill: c.red)[速さ $x'$])
})

#problem([1], level: "hyojun", title: [テーブルからすべり落ちる鎖：2つの道], fuda: "1-10, 3-2, 3-6", time: [35分], types: ([説明],))[
  長さ $ell$、質量 $m$ の一様な鎖を、なめらかな（摩擦のない）水平なテーブルの上にまっすぐ伸ばし、端から長さ $x_0$ だけを角から垂らして、静かに離します（図1）。角には、鎖の動く向きだけを変える、なめらかなガイドがついています。鎖は、たるんだり伸び縮みしたりせず、テーブルを離れるまで下の端は床に着かないとします。

  時刻 $t$ に垂れている長さを $x(t)$（$x_0 <= x <= ell$）とします。重力の加速度を $g$ とし、$kappa = sqrt(g \/ ell)$ とおきます。

  #zu([1], fig-chain, [テーブルの角から、長さ $x$ だけ垂れた鎖。鎖は1本につながっているので、テーブルの上の部分も垂れた部分も、同じ速さ $x'$ で動く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　鎖の運動方程式が $x'' = kappa^2 x$ となることを示し、$x(t)$ を求めなさい。],
    [(2)　垂れた部分を短い区間に分けて足し合わせ、テーブルの面を高さの基準にした鎖のポテンシャルエネルギーが $U = -m g x^2 \/ (2 ell)$ となることを示しなさい。次に、力学的エネルギー保存則から、垂れた長さが $x$ になる時刻 $t$ を $x$ の式で表し、(1) と同じ運動であることを確かめなさい。積分では、変数を $x_0 cosh s$ とおく置換を使ってかまいません。],
    [(3)　$x = x_0$ のまま動かない鎖も、力学的エネルギー保存則を満たします。それを (2) の答えに入れない理由を説明しなさい。],
    [(4)　$ell = 0.98$~m、$x_0 = ell \/ 10$、$g = 9.8 space "m/s"^2$ のとき、鎖全体がテーブルを離れるまでの時間と、そのときの速さを求めなさい。また、$x_0$ を $1 \/ 10$ の $ell \/ 100$ にすると、離れるまでの時間はおよそ何 s 延びますか。$sqrt(10) = 3.16$、$sqrt(99) = 9.95$、$ln 19.95 = 2.99$、$ln 10 = 2.30$ とします。],
  )
]
