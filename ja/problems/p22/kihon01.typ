#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.1・1.3・到達テスト1 は、どの原子にも同じ外の電場がかかるとして、1個ずつ分極を求める。ここは2つの原子が互いに分極させ合うので、となりの双極子の電場も入れて p の1次方程式を解き、気体ではとなりを無視してよいわけを数で示す。

// 図1：2つの原子と外の電場。(a) 2つを結ぶ直線にそった電場、(b) 直線に垂直な電場
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let atom(x) = {
    circle((x, 0), radius: 0.42, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
    circle((x, 0), radius: 0.045, fill: c.ink, stroke: none)
  }
  for (ox, tt) in ((0, [(a) 結ぶ直線にそった電場]), (6.6, [(b) 結ぶ直線に垂直な電場])) {
    line((ox - 0.75, 0), (ox + 2.95, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    atom(ox); atom(ox + 2.2)
    line((ox, -0.5), (ox, -0.85), stroke: (paint: c.sub, thickness: 0.4pt))
    line((ox + 2.2, -0.5), (ox + 2.2, -0.85), stroke: (paint: c.sub, thickness: 0.4pt))
    line((ox + 0.04, -0.75), (ox + 2.16, -0.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
    content((ox + 1.1, -0.82), anchor: "north", lab[$r$])
    content((ox + 1.1, -1.35), anchor: "north", lab(tt))
  }
  arr((0.3, 0.8), (1.9, 0.8), color: c.blue, w: 1.1pt)
  content((2.0, 0.8), anchor: "west", lab(fill: c.blue)[$bold(E)_0$])
  arr((5.35, -0.6), (5.35, 0.75), color: c.blue, w: 1.1pt)
  content((5.25, 0.55), anchor: "east", lab(fill: c.blue)[$bold(E)_0$])
})

#problem([1], level: "kihon", title: [となりの原子がいると、分極はどう変わるか], fuda: "22-1, 17-10", time: [20分], types: ([見積もり], [説明]))[
  分極率 $alpha = 4 pi epsilon_0 a^3$（$a$ は原子の大きさほどの長さ）の同じ原子が2つ、中心のあいだの距離 $r$ で並んでいます。そこへ、外から一様な電場 $bold(E)_0$ をかけます（図1）。どちらの原子も、外の電場と、となりの原子の双極子がつくる電場の両方を受けて分極します。原子の双極子モーメント $bold(p)$ は、その原子の中心での2つの電場の和の $alpha$ 倍とします。2つの原子は同じ条件にあるので、$bold(p)$ は等しくなります。

  #zu([1], fig-k01, [2つの原子と、外からかけた電場 $bold(E)_0$。])

  双極子モーメント $bold(p)$ の双極子が、距離 $r$ の点につくる電場は、次のとおりです。使ってかまいません。
  - 双極子から見て、$bold(p)$ にそった直線の上の点では $2 bold(p) \/ (4 pi epsilon_0 r^3)$
  - 双極子から見て、$bold(p)$ に垂直な向きの点では $-bold(p) \/ (4 pi epsilon_0 r^3)$
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　図1の (a) と (b) で、左の原子の双極子が右の原子の中心につくる電場の向きを、それぞれ図に描きなさい。それをもとに、$p$ が、原子1個だけのときの $alpha E_0$ より大きくなるか小さくなるかを、計算の前に予想しなさい。],
    [(2)　(a) と (b) の $p$ を、$alpha$、$E_0$、$a$、$r$ で表しなさい。],
    [(3)　$r = 2 a$ のとき、(a) と (b) の $p$ は、それぞれ $alpha E_0$ の何倍ですか。その結果をもとに、細長い分子が、長い向きの電場でとくに分極しやすい理由を説明しなさい。],
    [(4)　アルゴンの原子で $a^3 = 1.64 times 10^(-30)$~m³ とし、となりの原子までの距離を、気体（0 ℃、1気圧）では 3.3 nm、固体では 0.38 nm とします。となりの原子1個のために $p$ が $alpha E_0$ から何%変わるかを、気体と固体のそれぞれについて、(a) と (b) で見積もりなさい（$3.3^3 approx 35.9$、$0.38^3 approx 0.0549$）。また、1 m³ あたりの原子の数を $N$ として、気体では分極を $P = N alpha E$ としてよいのに、固体では $N$ と $alpha$ だけから $P$ が決まらない理由を説明しなさい。],
  )
]
