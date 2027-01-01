#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節 ステップ3 は一般の f(z − ct) を式だけで扱い、確認問題2.1・2.3 は正弦波。ここは正弦波でない1つの山を、場所のグラフと時刻のグラフで描き分ける。さらに、はじめに磁場が0なら、同じ電場から2つに分かれて進むことを見る。

// 図1：t = 0 の E_x（z = 0 で 0、2 m で 300 V/m、3 m で 0 の折れ線）。式から描く
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 0.0075)
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 300, sx: sx, sy: sy, xt: (1, 2, 3), yt: (100, 200, 300), xl: [$z$（m）], yl: [$E_x$（V/m）])
  line((2 * sx, 0), (2 * sx, 300 * sy), (0, 300 * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), (2 * sx, 300 * sy), (3 * sx, 0), (4 * sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  arr((2.75 * sx, 250 * sy), (3.6 * sx, 250 * sy), color: c.red, w: 1pt)
  content((3.18 * sx, 262 * sy), anchor: "south", lab(fill: c.red)[進む向き])
})

#problem([3], level: "kihon", title: [三角の形のまま進む電磁波], fuda: "23-2, 11-3", time: [20分], types: ([作図], [説明]))[
  真空の中を、平面電磁波が $+z$ の向きに進んでいます。電場は $x$ 成分だけ、磁場は $y$ 成分だけをもち、どちらも $z$ と $t$ だけで決まります。時刻 $t = 0$ の $E_x$ は、図1 の折れ線です。$z = 0$ で0、$z = 2.0$~m で最大の 300 V/m、$z = 3.0$~m で0になり、その外側では0です。$c = 3.00 times 10^8$~m/s とします。

  #zu([1], fig-k03, [時刻 $t = 0$ の $E_x$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　時刻 $t = 0$ の $B_y$ を、$z$ の関数としてグラフに描きなさい。最大の値も書きなさい。],
    [(2)　$z = 6.0$~m に止まっている測定器が読む $E_x$ を、時刻 $t$ の関数としてグラフに描きなさい。グラフの形が図1 と左右逆になる理由を、言葉で説明しなさい。],
    [(3)　この波では、ファラデーの法則は $partial B_y \/ partial t = -partial E_x \/ partial z$ です。測定器の場所を、三角形の2つの坂がそれぞれ通るあいだの $partial B_y \/ partial t$ を求め、$B_y$ の変化が (1) の最大の値と合うことを確かめなさい（三角形の角では傾きが決まらないので、坂の途中だけを考えます）。],
    [(4)　今度は、$t = 0$ の $E_x$ は図1 と同じで、$B_y$ はそのときどこでも0だったとします。一般に、電場は $+z$ へ進む部分 $f$ と $-z$ へ進む部分 $g$ の和 $E_x = f(z - c t) + g(z + c t)$ で、磁場は $B_y = (f(z - c t) - g(z + c t)) \/ c$ です。$t = 10$~ns の $E_x$ と $B_y$ のグラフを描きなさい。ある時刻の電場がどこでもわかっていれば、そのあとの電場は決まりますか。],
  )
]
