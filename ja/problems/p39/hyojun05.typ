#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第39巻 第2節の例題と確認問題2.2 は、1回壁に当たったときの透過率。第3節の確認問題3.2 は、しみ出した分だけ広い無限井戸という見方まで。ここはその2つと、壁に当たる回数をつないで、もれ出すまでの時間を求める。

// 図1：無限の壁、部屋（0〜1.00 nm）、高さ V0・厚さ d の壁、外。部屋のいちばん低い状態のエネルギー E1（橙の破線）
#let fig-room = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (L, d, h) = (2.0, 2.4, 2.1)
  rect((-0.5, 0), (0, h + 0.45), fill: c.gray-l, stroke: none)
  rect((L, 0), (L + d, h), fill: c.gray-l, stroke: none)
  line((-0.5, 0), (7.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, h + 0.45), (0, 0), (L, 0), (L, h), (L + d, h), (L + d, 0), (6.8, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  line((0, 0.42), (L, 0.42), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((L / 2, 0.5), anchor: "south", lab(size: 8pt, fill: c.orange)[$E_1$])
  arr((L + d + 0.3, 0.42), (L + d + 1.3, 0.42), color: c.orange, w: 0.9pt)
  content((L + d + 0.8, 0.5), anchor: "south", lab(size: 8pt, fill: c.orange)[もれ出す])
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  content((L, -0.12), anchor: "north", lab(size: 8pt)[$1.00$~nm])
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((L, h + 0.2), (L + d, h + 0.2), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((L + d / 2, h + 0.26), anchor: "south", lab(size: 8pt)[厚さ $d$])
  content((L + d + 0.12, h - 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[$V_0 = 4.12$~eV])
  content((L / 2, 1.5), anchor: "center", lab(size: 8pt)[部屋])
  content((-0.6, 1.2), anchor: "east", lab(size: 8pt)[無限に\ 高い壁])
})

#problem([5], level: "hyojun", title: [もれ出すのに、何秒かかるか], fuda: "39-2, 39-3", time: [30分], types: ([見積もり],))[
  $x = 0$ に限りなく高い壁があり、$0 < x < 1.00$~nm は $V = 0$ の部屋です。部屋の右には、高さ $V_0 = 4.12$~eV、厚さ $d$ の四角い壁があり、その外はまた $V = 0$ です（図1）。はじめ、電子が1個、部屋のいちばん低い状態（エネルギー $E_1$）に入っています。電子は少しずつ壁を通り抜け、外へもれ出します。壁は厚く、部屋の中の波の形は、もれ出しではほとんど変わらないとします。

  次のことは使ってかまいません。幅 $L$ の無限井戸で、いちばん低いエネルギーは $pi^2 ℏ^2 \/ (2 m L^2)$ です。両側が $V = 0$ の厚い壁に、エネルギー $E$ の粒子が1回当たるとき、通り抜ける割合は
  $ T approx (16 E (V_0 - E)) / V_0^2 ee^(-2 kappa d), quad kappa = sqrt(2 m (V_0 - E)) / ℏ $
  です。電子では $ℏ^2 \/ (2 m) = 0.0381 space "eV·nm"^2$、1.0 eV の電子の速さは $5.93 times 10^5$~m/s です。$pi^2 = 9.87$ とします。
  #zu([1], fig-room, [部屋と壁のポテンシャル。右の壁の厚さ $d$ が有限なので、電子は外へもれ出す。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　部屋の右の壁を、まず、どこまでも続く壁とみなします。電子は壁の中へ深さ $1 \/ kappa$ ほどしみ出すので、部屋を、幅が $1 \/ kappa$ だけ広い無限井戸とみなせます。$E_1$ を小数第2位まで見積もりなさい。使った $kappa$ が、求めた $E_1$ とつじつまが合うことも確かめなさい。],
    [(2)　電子は、(1) の広げた井戸の中を、エネルギー $E_1$ の速さで往復していると考えます。1秒に何回、右の壁に当たりますか。時刻 $t$ に電子がまだ中にいる確率を $P(t)$ として、$P$ が満たす微分方程式を作り、$P$ が $1 \/ ee$ になる時間 $tau$ を求める式を書きなさい。],
    [(3)　$d = 1.0$、2.0、3.0 nm のときの $tau$ を求めなさい。$ee^(-20) = 2.06 times 10^(-9)$ を使ってかまいません。],
    [(4)　$V_0 - E_1$ の値を、本当より 5% 小さく見積もっていたとします。$d = 2.0$~nm の $tau$ は、本当は (3) の約何倍ですか。$sqrt(1.05) approx 1.025$、$ee approx 2.7$ として、指数の部分だけで答えなさい。この見積もりの $tau$ は、どこまで信じてよいですか。],
  )
]
