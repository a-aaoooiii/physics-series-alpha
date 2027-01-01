#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.2(2) は、平面の前の電荷を無限遠まで引き離す仕事（0.36 eV）を求める。ここは、外からの一様な電場を重ねて、エネルギー図の山の位置と高さの下がりを求め、像の式を信じてよい範囲も考える。

// 図1：金属の表面の前の電子と、外からかけた電場
#let fig-metal = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((-1.9, -1.1), (0, 1.1), fill: luma(225), stroke: none)
  line((0, -1.1), (0, 1.1), stroke: (paint: c.ink, thickness: 1.0pt))
  content((-0.95, 0.75), anchor: "center", lab(size: 8pt)[金属（接地）])
  arr((-0.2, 0), (4.1, 0), color: c.sub, w: 0.6pt, s: 0.4)
  content((4.17, 0), anchor: "west", lab(fill: c.sub)[$z$])
  content((-0.12, -0.05), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  for y in (0.75, -0.75) {
    arr((3.4, y), (1.9, y), color: c.orange, w: 1.0pt)
  }
  content((3.5, 0.75), anchor: "west", lab(size: 8pt, fill: c.orange)[外からの電場 $E_0$])
  circle((1.2, 0), radius: 0.12, fill: white, stroke: (paint: c.blue, thickness: 0.9pt))
  line((1.14, 0), (1.26, 0), stroke: (paint: c.blue, thickness: 0.9pt))
  content((1.2, 0.2), anchor: "south", lab(size: 8pt, fill: c.blue)[電子 $-e$])
})

#problem([6], level: "hyojun", title: [強い電場は、金属の壁を下げる], fuda: "18-5, 1-10", time: [35分], types: ([作図], [見積もり]))[
  広くて平らな金属の表面（接地した導体の平面とみなします）から、距離 $z$ のところに電子（電荷 $-e$）が1つあります。この金属の表面の外に、金属へ向かう向きの一様な電場（大きさ $E_0$）をかけます（図1）。電子は、この電場から、金属から遠ざかる向きの力を受けます。

  #zu([1], fig-metal, [金属の表面から距離 $z$ の電子。外からの電場は $-z$ の向きなので、負の電荷をもつ電子は $+z$ の向きに力を受ける。])

  電子のポテンシャルエネルギー $U(z)$ は、外からの電場がないときに、金属から無限に遠いところで0になるように測ります。外からの電場の分は、金属の表面（$z = 0$）で0とします。計算には、$e^2 \/ (4 pi epsilon_0) = 1.44 "eV" dot "nm"$ を使ってかまいません。電場 $1.0 times 10^9$~V/m は、電子のエネルギーを 1 nm あたり 1.0 eV 変える電場です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電子が金属の表面の電荷から受ける力と、外からの電場の力から、$z > 0$ での $U(z)$ が次の式になることを示しなさい。
      $ U(z) = -e^2 / (16 pi epsilon_0 z) - e E_0 z $
      1つ目の項は、「電子の電荷 × 像が電子の場所につくるポテンシャル」の半分です。半分になる理由を説明しなさい。],
    [(2)　$E_0 = 0$ のときと $E_0 > 0$ のときの $U(z)$ のグラフを、重ねて描きなさい。$E_0 > 0$ のときにできる山の位置 $z_1$ と、山の高さが $E_0 = 0$ のときの遠くの値0より下がる分 $Delta W$ を求めなさい。],
    [(3)　$E_0 = 1.0 times 10^9$~V/m のとき、$z_1$ と $Delta W$ を求めなさい。また、この電場を、先の半径が 100 nm の金属の針の先につくるには、針のポテンシャルの大きさをおよそ何 V にすればよいですか。針の先を、同じ半径の孤立した導体球とみなして見積もりなさい。],
    [(4)　電場がないとき、電子を金属から取り出すのに 4.5 eV 要る金属があります。山の高さが、金属の中の電子のエネルギー（$-4.5$~eV）まで下がる電場 $E_0$ と、そのときの $z_1$ を求めなさい。原子の大きさが 0.1〜0.3 nm であることから、この答えをどこまで信じてよいかを述べなさい。],
  )
]
