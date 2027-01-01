#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「坂の上からの競走」・確認問題2.2・到達テスト2(2) は、坂を下る物体の速さを比べる。ここは同じ球が坂を上り、粗い坂と摩擦のない坂で上る高さを比べ、残った回転のエネルギーで差を説明する。上るときの静止摩擦力の向きも、回転の式から決める。

// 図1：床を速さ V で転がってきた球が、なめらかにつながった坂を上る
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 25deg
  let rho = 1.8            // つなぎ目の円の半径
  let x1 = rho * calc.sin(th)
  let y1 = rho * (1 - calc.cos(th))
  let L = 2.9
  let e = (x1 + L * calc.cos(th), y1 + L * calc.sin(th))
  let arcpts = range(0, 13).map(i => { let a = th * i / 12; (rho * calc.sin(a), rho * (1 - calc.cos(a))) })
  line((-3.6, 0), ..arcpts, e, stroke: (paint: c.ink, thickness: 1.1pt))
  // 傾きの角（坂を床まで延ばした点から測る）
  let q = x1 - y1 / calc.tan(th)
  line((q, 0), (q + 2.3, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arc((q, 0), start: 0deg, stop: th, radius: 1.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((q + 1.72 * calc.cos(th / 2), 1.72 * calc.sin(th / 2)), lab[$theta$])
  // 転がってくる球
  let R = 0.38
  circle((-2.5, R), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((-2.5, R), radius: 0.04, fill: c.ink, stroke: none)
  arr((-2.5, R), (-1.45, R), color: c.orange, w: 1.1pt)
  content((-1.38, R), anchor: "west", lab(fill: c.orange)[$V$])
  arc((-2.5, R), start: 150deg, stop: 40deg, radius: R + 0.16, anchor: "origin", stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.35))
  // 坂の上でいちばん高く上った球と、中心の高さ
  let s = 1.95
  let C = (x1 + s * calc.cos(th) - R * calc.sin(th), y1 + s * calc.sin(th) + R * calc.cos(th))
  circle(C, radius: R, fill: white, stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"))
  circle(C, radius: 0.04, fill: c.ink, stroke: none)
  line((-2.5, R), (4.1, R), stroke: (paint: c.sub, thickness: 0.45pt, dash: "dotted"))
  line(C, (4.1, C.at(1)), stroke: (paint: c.sub, thickness: 0.45pt, dash: "dotted"))
  arr((3.95, R + 0.02), (3.95, C.at(1) - 0.02), color: c.sub, w: 0.7pt, s: 0.4)
  content((4.05, (R + C.at(1)) / 2), anchor: "west", lab[上る高さ $h$])
})

#problem([2], level: "kihon", title: [転がってきた球は、どちらの坂を高く上るか], fuda: "7-2", time: [15分], types: ([説明],))[
  半径 $R$、質量 $M$ の一様な球が、水平な床の上をすべらずに、速さ $V$ で転がってきて、傾き $theta$ の坂を上ります（図1）。床と坂はなめらかな曲面でつながっていて、球は、床や坂からはなれません。重心を通る軸のまわりの球の慣性モーメントは $I_upright(G) = (2 \/ 5) M R^2$ です。空気の抵抗は無視し、重力の加速度を $g$ とします。

  #zu([1], fig-k02, [床を転がってきた球が、坂を上る。上る高さ $h$ は、球の中心の上がった高さで測る。])

  つなぎ目の曲面と坂について、次の2つの場合を比べます。
  - 粗い坂：球が、つなぎ目でも坂でもすべらずに転がり続けるだけの、十分な摩擦がある。
  - 摩擦のない坂：つなぎ目からあとは、球にまったく摩擦がはたらかない。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　それぞれの坂で、球の中心がいちばん高く上がる高さを、$V$ と $g$ で表しなさい。$V = 2.8$~m/s、$g = 9.8 space "m/s"^2$ のときの値も求めなさい。],
    [(2)　摩擦のない坂のほうが低いところまでしか上れない理由を、エネルギーの行き先で説明しなさい。いちばん高いところで球に残っている運動エネルギーは、はじめの運動エネルギーの何分のいくつですか。],
    [(3)　粗い坂を上っているあいだ、球にはたらく静止摩擦力は、坂の上向きですか、下向きですか。重心の運動方程式と、重心のまわりの回転の式を立てて決め、大きさを $M$、$g$、$theta$ で表しなさい。],
  )
]
