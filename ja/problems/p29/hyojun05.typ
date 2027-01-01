#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節の深追い注意は「速く動く物の写真は回転したように見える」と文で触れるだけで、確認問題7.3(1) は光源の系で真横に出た光を S に直し、到達テスト6(1) は S で真横へ進む光を地球の系に直す。ここは同時に届く光から写真の幅を計算し、回した箱の写真と同じになることを示す。箱の系での光の向きは写真の形から予想し、速度の合成は確かめにだけ使う。

// 図1：真上から見た箱とカメラ
#let fig-cam = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, a) = (1.44, 1.8)
  rect((0, 0), (w, a), fill: c.blue-l, stroke: 1.1pt + c.blue)
  content((w / 2, a / 2), anchor: "center", lab(size: 8pt, fill: c.blue)[箱])
  arr((w + 0.15, a / 2), (w + 1.25, a / 2), color: c.red, w: 1.1pt)
  content((w + 1.35, a / 2), anchor: "west", lab(fill: c.red)[速さ $V = 0.60 c$])
  content((w / 2, 0.08), anchor: "south", lab(size: 8pt)[手前の面])
  content((-0.12, a / 2), anchor: "east", lab(size: 8pt)[後ろの面])
  circle((0, a), radius: 0.07, fill: c.orange, stroke: none)
  circle((0, 0), radius: 0.07, fill: c.orange, stroke: none)
  content((-0.12, a + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.orange)[奥の後ろの辺 P])
  content((-0.12, -0.05), anchor: "north-east", lab(size: 8pt, fill: c.orange)[手前の後ろの辺 Q])
  // 光とカメラ
  for x in (0.35, 1.1) { arr((x, -0.2), (x, -1.15), color: c.orange, w: 0.9pt, s: 0.45) }
  content((1.3, -0.68), anchor: "west", lab(size: 8pt, fill: c.orange)[カメラへ向かう光（$-y$ の向き）])
  line((0.72, -1.3), (0.72, -1.62), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  rect((0.42, -2.1), (1.02, -1.72), fill: c.gray-l, stroke: 0.8pt + c.sub)
  content((1.15, -1.92), anchor: "west", lab(size: 8pt, fill: c.sub)[カメラ（とても遠くに止まっている）])
  // 座標軸
  let (ox, oy) = (-4.3, -1.7)
  arr((ox, oy), (ox + 0.8, oy), color: c.sub, w: 0.6pt, s: 0.4)
  arr((ox, oy), (ox, oy + 0.8), color: c.sub, w: 0.6pt, s: 0.4)
  content((ox + 0.86, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox, oy + 0.86), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
})

#problem([5], level: "hyojun", title: [真横から撮った、走る箱の写真], fuda: "29-4, 29-7", time: [30分], types: ([作図], [説明]))[
  止まって見える系での1辺の長さが $a$ の立方体の箱が、慣性系 S の中を、辺にそった $+x$ の向きに、一定の速さ $V = beta c$（$beta = 0.60$）で走っています。箱から $-y$ の向きに、$a$ よりずっと遠く離れて、S に止まったカメラがあります（図1）。カメラは箱と同じ高さにあり、箱のどこから出た光も、$-y$ の向きに平行に進んでカメラに届くとみてかまいません。

  カメラは、一瞬だけシャッターを開きます。写るのは、そのとき#strong[同時に届いた]光です。写真の中の幅は、実物の大きさに直して、$a$ の何倍かで答えなさい。

  #zu([1], fig-cam, [真上から見た箱とカメラ。箱の奥行き（$y$ の向きの辺）は $a$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　カメラに向いた手前の面は、どれだけの幅に写りますか。],
    [(2)　奥の後ろの辺 P からの光は、手前の後ろの辺 Q からの光と同時に届くためには、どれだけ早く出ていなければなりませんか。箱の後ろの面が写ることを示し、その幅を求めなさい。また、写真に写った箱の形をかきなさい。],
    [(3)　止まった同じ箱を、真上から見て角 $alpha$ だけ回して、同じカメラで撮ります。写る面も、その位置と幅も、(2) とまったく同じになるように、$alpha$ とその回す向きを決めなさい（色や明るさの違いは考えません）。],
    [(4)　箱に止まった系では、カメラに届く光は、どの向きに進むはずですか。(3) の結果から予想し、そのわけを説明しなさい。速度の合成の式でも確かめなさい。また、S で測った箱の $x$ の向きの長さと、写真に写った幅が違うわけを、「測る」と「写る」の違いから説明しなさい。],
  )
]
