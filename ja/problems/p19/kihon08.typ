#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.1 は、導線を囲む正方形の道と囲まない円の循環を線積分で計算する。ここは循環を「測る道具の読み」と見て、導線のずれ・外の導線・行きと帰り・何回も通すことが、読みに効くかどうかを、囲む電流だけから判断する。

#let k08-dot(p, r: 0.12) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  circle(p, radius: r * 0.28, fill: c.orange, stroke: none)
}
// 図1：輪（青、半径 2.0 cm = 1.44）と導線（橙）。(a) 中心、(b) 中心から 1.0 cm 右へずらし、輪の外の 3.0 cm のところに別の導線
#let fig-k08(shift) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.72
  circle((0, 0), radius: 2 * u, stroke: (paint: c.blue, thickness: 3pt))
  arc((0, 0), start: 118deg, stop: 142deg, radius: 2 * u + 0.17, anchor: "origin", stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  if shift {
    circle((0, 0), radius: 0.03, fill: c.sub, stroke: none)
    line((0, 0), (u, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    k08-dot((u, 0))
    content((0.3 * u, -0.16), anchor: "north", lab(size: 8pt)[1.0 cm])
    k08-dot((3 * u, 0))
    content((3 * u + 0.2, 0), anchor: "west", lab(size: 8pt)[(3) の導線])
  } else {
    k08-dot((0, 0))
    line((0.12, 0.05), (2 * u * calc.cos(25deg), 2 * u * calc.sin(25deg)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    content((0.36, -0.02), anchor: "north-west", lab(size: 8pt)[2.0 cm])
  }
})

#problem([8], level: "kihon", title: [はさむだけの電流計], fuda: "19-7", time: [15分], types: ([説明],))[
  導線を切らずに、輪ではさむだけで電流を測る道具があります。この道具は、半径 2.0 cm の輪の上の磁場のうち、輪にそう成分（図1の青い矢印の向きを正とします）を、輪の1周にわたって平均した値を示します。輪は磁場に影響しない材料でできているとします。導線はどれも、輪の面に垂直で、十分に長いとします。$mu_0 \/ (4 pi) = 1.0 times 10^(-7) space "N/A"^2$ とします。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center + bottom,
      fig-k08(false), fig-k08(true),
      [(a) 中心を通る導線], [(b) ずらした導線と、輪の外の導線],
    )
  }, [輪（青）を、輪の面に垂直な向きから見た図。$dot.o$ は、紙面の裏から表へ電流が流れる導線。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　10 A の電流が流れる導線が、輪の中心を通っています（図1(a)）。この道具が示す値を求めなさい。],
    [(2)　(1) の導線を、輪の中心から 1.0 cm ずらしました。輪の上で、導線にいちばん近い点と、いちばん遠い点の磁場の大きさを求めなさい。また、道具が示す値は (1) と比べてどうなりますか。理由も説明しなさい。],
    [(3)　(2) のまま、輪の外側の、中心から 3.0 cm のところに、10 A の電流が同じ向きに流れる別の導線を置きます（図1(b)）。輪の上の磁場は変わるのに、道具が示す値は変わりません。その理由を説明しなさい。],
    [(4)　ある電気器具につながる2本の導線を、一緒に輪に通します。行きの導線の電流は 10.00 A、帰りの導線の電流は 9.97 A で、向きは逆です。道具が示す値の大きさを求め、その値から何がわかるかを答えなさい。また、(1) の 10 A の導線を、輪に同じ向きに5回通すと、示す値は (1) の何倍になりますか。],
  )
]
