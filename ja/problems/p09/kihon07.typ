#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「2つの温度は、平均に近づく」・確認問題6.1 は2つの物体で、差の消える速さは1つだけ。ここは3つの物体で、消える速さの違う2つの形が現れ、「真ん中には遅い形が入らない」ことを式と図から読む。
// 図1：1列に接した3つの物体
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (i, col) in ((0, c.red-l), (1, c.gray-l), (2, c.blue-l)) {
    rect((i * 2.2, 0), (i * 2.2 + 2.2, 1.1), fill: col, stroke: (paint: c.ink, thickness: 0.9pt))
    content((i * 2.2 + 1.1, 0.55), lab(size: 9.5pt)[$T_#(i + 1)$])
    content((i * 2.2 + 1.1, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[物体#(i + 1)])
  }
  for x in (2.2, 4.4) {
    arr((x, 0.8), (x + 0.5, 0.8), color: c.orange, w: 1pt, s: 0.5)
    arr((x, 0.8), (x - 0.5, 0.8), color: c.orange, w: 1pt, s: 0.5)
  }
  content((3.3, 1.22), anchor: "south", lab(size: 8pt, fill: c.orange)[熱は、接した面だけを通る])
})

#problem([7], level: "kihon", title: [真ん中の温度が、いちばん早く落ち着く], fuda: "9-6", time: [20分], types: ([作図],))[
  熱容量の等しい3つの物体を、図1のように1列に接して置きます。熱は隣どうしのあいだだけを流れ、まわりには逃げません。物体1と物体3は、直接は接していません。

  #zu([1], fig-k07, [1列に接した3つの物体。両端の物体は隣が1つ、真ん中の物体は隣が2つある。])

  物体の温度は、隣の物体1つにつき、「（隣の温度 $-$ 自分の温度）$times kappa$」の速さで変わります（$kappa$ は正の定数）。隣が2つあれば、それぞれの分を足します。時刻 $t$ での温度を $bold(x) = (T_1, T_2, T_3)$ とし、$'$ は $t$ での微分を表します。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$T'_1$、$T'_2$、$T'_3$ の式を書き、$bold(x)' = -kappa K bold(x)$ となる3行3列の行列 $K$ を求めなさい。また、$(1, 1, 1)$、$(1, 0, -1)$、$(1, -2, 1)$ が $K$ の固有ベクトルであることを確かめ、固有値を答えなさい。],
    [(2)　$t = 0$ に $T_1 = 90$ ℃、$T_2 = T_3 = 0$ ℃ でした。その後の $T_1$、$T_2$、$T_3$ を求めなさい。],
    [(3)　$kappa t = 0, 1, 2$ での3つの温度を求め、横軸を $kappa t$ として、3つのグラフを1枚に描きなさい。$upright(e)^(-1) = 0.37$、$upright(e)^(-2) = 0.14$、$upright(e)^(-3) = 0.050$、$upright(e)^(-6) = 0.0025$ を使ってかまいません。また、$T_2$ にだけ $upright(e)^(-kappa t)$ の項がないわけを、(1) の固有ベクトルの形から説明しなさい。],
  )
]
