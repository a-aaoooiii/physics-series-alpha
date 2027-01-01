#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": otimes
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 確認問題2.2 は止まった長方形で電流だけが増える。確認問題3.1(4)・到達テスト3(4) は広がる円の輪。ここは輪が遠ざかりながら電流も増え、2つの分を辺にそった線積分でも直接求め、起電力を0に保つ電流を逆に求める。

// 図1：直線の導線と、遠ざかる長方形の輪（x : b = 1.5 : 1.6）
#let fig-loop = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let (x, b, a, y0) = (1.5, 1.7, 1.5, 0.35)
  line((0, -0.35), (0, 2.25), stroke: (paint: c.ink, thickness: 1.4pt))
  arr((0, 0.9), (0, 1.5), color: c.orange, w: 1.4pt)
  content((-0.12, 1.2), anchor: "east", lab(fill: c.orange)[$I(t)$])
  for p in ((0.55, 0.65), (0.55, 1.45), (1.05, 1.05), (2.0, 0.8), (2.0, 1.4), (2.7, 0.8), (2.7, 1.4)) { otimes(p, r: 0.07) }
  rect((x, y0), (x + b, y0 + a), stroke: (paint: c.blue, thickness: 1.2pt))
  // たどる向き（時計回り）
  arr((x + 0.55, y0 + a), (x + 1.0, y0 + a), color: c.blue, w: 1.2pt, s: 0.5)
  arr((x + 1.1, y0), (x + 0.65, y0), color: c.blue, w: 1.2pt, s: 0.5)
  arr((x + b + 0.12, y0 + a / 2), (x + b + 0.82, y0 + a / 2), color: c.red, w: 1.1pt)
  content((x + b + 0.88, y0 + a / 2), anchor: "west", lab(fill: c.red)[$v$])
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  let sd = (paint: c.sub, thickness: 0.5pt)
  line((0, -0.15), (x, -0.15), stroke: sd, mark: dm)
  content((x / 2, -0.21), anchor: "north", lab[$x$])
  line((x, -0.15), (x + b, -0.15), stroke: sd, mark: dm)
  content((x + b / 2, -0.21), anchor: "north", lab[$b$])
  line((x, y0 - 0.05), (x, -0.25), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((x + b, y0 - 0.05), (x + b, -0.25), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((x - 0.1, y0 + a / 2 + 0.28), anchor: "east", lab[$a$])
  line((x - 0.08, y0), (x - 0.08, y0 + a), stroke: sd, mark: dm)
  // 座標軸
  arr((5.0, 0.35), (5.55, 0.35), color: c.sub, w: 0.7pt, s: 0.4)
  arr((5.0, 0.35), (5.0, 0.9), color: c.sub, w: 0.7pt, s: 0.4)
  content((5.6, 0.35), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((5.0, 0.95), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
})

#problem([4], level: "hyojun", title: [遠ざかる輪と増える電流：起電力を0にする], fuda: "20-1, 20-2, 20-3, 19-9", time: [35分], types: ([長い計算], [説明]))[
  長い直線の導線と同じ平面の中に、長方形の導線の輪があります（図1）。輪の辺の長さは、導線に平行なほうが $a$、垂直なほうが $b$ で、近いほうの辺は導線から距離 $x$ のところにあります。輪は形と向きを保ったまま、速さ $v$ で導線から遠ざかります。同時に、導線の電流 $I(t)$ も時間とともに増えます。電流は準定常電流とし、輪の自己インダクタンスは無視します。輪の起電力は、図の時計回りを正とします。

  長い直線電流 $I$ から距離 $s$ の点の磁場の大きさは $mu_0 I \/ (2 pi s)$ です。また、電流の向きを $y$ 軸の向きとすると、ベクトルポテンシャルは $y$ 成分だけをもち、$A_y = -(mu_0 I \/ (2 pi)) ln (s \/ s_0)$ です（$s_0$ は時間によらない定数。電流が遠くを回って戻る道で決まる）。これらは使ってかまいません。

  #zu([1], fig-loop, [長い直線の導線と、そこから遠ざかる長方形の輪（青）。輪のところの磁場（緑）は、紙面の表から裏へ向く。青の矢印は、起電力を正とする向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　輪を通る磁束の変わり方から、起電力を求めなさい。結果を、輪が動くことによる分と、電流が変わることによる分の和の形に書き、2つの符号が逆になる理由を、レンツの法則で説明しなさい。],
    [(2)　(1) の2つの分を、輪の辺にそった $bold(v) times bold(B)$ の線積分と、誘導電場 $-partial bold(A) \/ partial t$ の線積分から直接求め、(1) と一致することを確かめなさい。],
    [(3)　輪の起電力がいつも0になるように、電流を増やしていきます。$x$ が $b$ から $3 b$ になるあいだに、電流を何倍にすればよいですか（$ln 2 = 0.693$、$ln (4 \/ 3) = 0.288$ とします）。また、輪が導線から十分遠い（$b$ が $x$ よりずっと小さい）ときには、電流を $x$ のどのような関数にすればよいですか。],
    [(4)　(3) のように起電力がいつも0のとき、導線に近い辺の中の電荷が受ける、$bold(v) times bold(B)$ の力と誘導電場の力は、その場でつり合っていますか。輪に電流が流れない理由とあわせて説明しなさい。],
  )
]
