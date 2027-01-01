#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.1・7.3 と到達テスト6は、質量の配置から慣性テンソルを計算する。ここは配置がわからない物体で、測った慣性モーメントから、逆に主軸と主慣性モーメントを決め、質量の広がりまで読む。(4) は、確認問題8.1(3) と到達テスト7(3) が不安定なずれの増える割合を求めるのに対し、おもりを足して主慣性モーメントの大小を入れかえ、不安定な軸がどう移るかを決める。

// 図1：上から見た箱。重心を通る、xy 面の中の軸（x 軸から角 β）
#let fig-box = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((-1.35, -1.35), (1.35, 1.35), radius: 0.12, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-1.7, 0), (2.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.7), (0, 2.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let b = 38deg
  line((-2.1 * calc.cos(b), -2.1 * calc.sin(b)), (2.3 * calc.cos(b), 2.3 * calc.sin(b)), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  content((2.36 * calc.cos(b), 2.36 * calc.sin(b)), anchor: "west", lab(size: 8.5pt, fill: c.red)[このまわりに回して $I(beta)$ を測る])
  line(..range(0, 13).map(i => (0.75 * calc.cos(b * i / 12), 0.75 * calc.sin(b * i / 12))), stroke: (paint: c.blue, thickness: 0.8pt))
  content((0.95 * calc.cos(b / 2), 0.95 * calc.sin(b / 2)), lab(size: 8.5pt, fill: c.blue)[$beta$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0.08, -0.08), anchor: "north-west", lab(size: 8pt)[重心])
})

#problem([7], level: "hyojun", title: [中の見えない箱の主軸を、4回の測定で当てる], fuda: "13-7, 13-8", time: [35分], types: ([作図], [説明]))[
  中におもりが固定されていて、外からは見えない箱があります。箱は中身も合わせて質量 $M = 0.50$~kg で、重心を通る水平な面について、上下が鏡に映したように対称です。重心を原点に、この面の中に $x$ 軸と $y$ 軸、面に垂直に $z$ 軸をとり、箱に固定します。

  重心を通り、$x y$ 面の中で $x$ 軸から角 $beta$ だけ傾いた軸のまわりの慣性モーメントを、$I(beta)$ とします（図1）。測ると、次の値だったとします（単位は $10^(-3) "kg" dot "m"^2$）。
  $ I(0 degree) = 5.00, quad I(45 degree) = 5.73, quad I(90 degree) = 3.00, quad z "軸のまわりは" I_(z z) = 7.00 $

  #zu([1], fig-box, [箱を上から見た図。重心を通る軸（赤の破線）の向き $beta$ を変えて、慣性モーメントを測る。$z$ 軸は紙面に垂直。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$I(beta)$ を、慣性テンソルの成分 $I_(x x)$、$I_(y y)$、$I_(x y)$ と、$cos 2 beta$、$sin 2 beta$ で表し、3つの成分の値を求めなさい。$x y$ 面の中の3つの向きを測るだけで、面の中のどの向きの慣性モーメントもわかるのはなぜですか。],
    [(2)　$1.73 = sqrt(3)$ とみなして、$I(beta)$ を1つの cos の式にまとめ、$0 degree <= beta <= 180 degree$ の範囲のグラフを描きなさい。3本の主軸の向きと、主慣性モーメントを求めなさい。],
    [(3)　主軸の向きの座標を $x_1$、$x_2$、$x_3$ とするとき、質量の広がりの目安 $sqrt(sum m x_i^2 \/ M)$ を、3つの向きについて求めなさい。中のおもりは、どんなふうに置かれていると考えられますか。],
    [(4)　箱の上と下の面から、$z$ 軸にそって軽い棒をのばし、重心から上下に 0.10~m のところに、質量 $mu$ の小さなおもりを1つずつつけます。この箱を、トルクを受けない状態で、主軸の1本のまわりに回します。$mu$ を0から増やしていくと、回転が不安定になる主軸は、どう入れかわりますか。入れかわるときの $mu$ の値も求めなさい。],
  )
]
