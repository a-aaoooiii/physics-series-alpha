#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.3・5.3・9.1 は、面電荷や一様な板の電場とポテンシャルを、式で1つずつ求める。ここは電場のグラフ1枚から、面電荷・広がった電荷・合計・ポテンシャルの形・陽子が越えるのに要るエネルギーまでを、跳びと傾きと面積で読みとる。

// 図1：電場の x 成分（E0 を単位）。x < 0：−1、0 < x < d：2(1 − x/d)、d < x < 2d：0、x > 2d：+1
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 0.85)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.25 * sx, 0), (3.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.35 * sy), (0, 2.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.4 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.55 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$E_x$])
  for (x, t) in ((-1, [$-d$]), (1, [$d$]), (3, [$3 d$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: st)
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((2 * sx + 0.1, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 d$])
  content((-0.1, -0.05), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  let g = (paint: c.orange, thickness: 1.5pt)
  line((-1.2 * sx, -sy), (0, -sy), stroke: g)
  line((0, 2 * sy), (sx, 0), (2 * sx, 0), stroke: g)
  line((2 * sx, sy), (3.2 * sx, sy), stroke: g)
  line((2 * sx, 0), (2 * sx, sy), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  content((-0.12, 2 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$2 E_0$])
  content((0.12, -sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$-E_0$])
  content((2 * sx - 0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$E_0$])
})

#problem([6], level: "kihon", title: [電場のグラフから、電荷を読みとる], fuda: "17-5, 17-6, 17-7", time: [20分], types: ([作図], [説明]))[
  電荷の並びが位置 $x$ だけで決まり、$y$、$z$ の向きにはどこまでも同じように広がっています。この電荷だけがつくる電場は $x$ 軸に平行で、その $x$ 成分 $E_x$ は、図1のとおりです。$x < 0$ では $-E_0$ で、$x = 0$ で $2 E_0$ へ跳びます。$0 < x < d$ ではまっすぐ0まで減り、$d < x < 2 d$ では0です。$x = 2 d$ で $E_0$ へ跳び、そのあとは変わりません。

  #zu([1], fig-k06, [電場の $x$ 成分のグラフ。$x = 0$ と $x = 2 d$ で跳んでいる。])

  $E_0 = 1.0 times 10^5$~V/m、$d = 1.0$~cm、$epsilon_0 = 8.85 times 10^(-12) space "C"^2"/(N" dot "m"^2")"$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　どこに、どんな電荷（面電荷か、広がった電荷か）が、どれだけの密度であるかを、すべて答えなさい。まず $epsilon_0$、$E_0$、$d$ の式で書き、次に数値を求めなさい。],
    [(2)　$y z$ 平面に平行な面 1 m² あたりで、電荷をすべて足すと、合計は $2 epsilon_0 E_0$ になることを確かめなさい。中の電荷の並びを知らなくても、左右の端の電場だけからこの合計がわかる理由を説明しなさい。],
    [(3)　$x = 0$ を基準（$phi = 0$）として、静電ポテンシャル $phi(x)$ のグラフを、$-d <= x <= 3 d$ の範囲で描きなさい。$x = -d$、$d$、$2 d$、$3 d$ での値を V の単位で書き、折れるところ、曲がるところ、平らなところがどこかを示しなさい。],
    [(4)　陽子を、$x = 3 d$ から $x$ 軸にそって左へ打ちこみます。陽子が $x = 0$ をこえて左側へ抜けるには、はじめにどれだけの運動エネルギーが要りますか。keV（$1 "keV" = 10^3 "eV"$）で答えなさい。陽子は電荷のある場所を、電場の力だけを受けて通り抜けられるとします。],
  )
]
