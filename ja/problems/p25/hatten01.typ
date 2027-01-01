#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 目次案から変えた所：(3) は、下の壁の上だけでなく、溝の中のどの点でも等しいことを示す問いにした（同じ計算で済み、Σ1/(n²+s²) の値は問題集 第10巻 発展4 でも求めるので、級数の値を答えにしない）。(2) の 1% は、溝のどの高さでも成り立つ距離を問う。
// 本編との違い：第13節の例1 は一様な流れを z² で隅へ写す。第4節の例題は広い平面の湧き出し。ここは e^z の写像で溝を解き、左の遠くの吸いこみを自分で決める。さらに、無限に並べた湧き出しの和を留数で足し、写像の答えと同じになることを確かめる。

// 図1：溝と、下の壁のすき間
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 4.3
  let h = 1.5
  rect((-L, -0.26), (-0.07, 0), fill: luma(225), stroke: none)
  rect((0.07, -0.26), (L, 0), fill: luma(225), stroke: none)
  rect((-L, h), (L, h + 0.26), fill: luma(225), stroke: none)
  line((-L, 0), (-0.07, 0), stroke: (paint: c.ink, thickness: 1pt))
  line((0.07, 0), (L, 0), stroke: (paint: c.ink, thickness: 1pt))
  line((-L, h), (L, h), stroke: (paint: c.ink, thickness: 1pt))
  arr((0, -0.62), (0, 0.42), color: c.blue, w: 1.2pt, s: 0.55)
  content((0.14, -0.5), anchor: "west", lab(size: 8pt, fill: c.blue)[1秒に $m$])
  for y in (0.35, 0.75, 1.15) {
    arr((2.55, y), (3.35, y), color: c.blue, w: 1pt, s: 0.5)
    arr((-2.55, y), (-3.35, y), color: c.blue, w: 1pt, s: 0.5)
  }
  line((-1.35, 0.03), (-1.35, h - 0.03), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-1.43, h / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  arr((0.85, 0.0), (1.45, 0.0), color: c.sub, w: 0.6pt, s: 0.4)
  content((1.5, 0.04), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$x$])
  arr((0.0, 0.62), (0.0, 1.15), color: c.sub, w: 0.6pt, s: 0.4)
  content((0.1, 1.05), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
})

#problem([1], level: "hatten", title: [溝の底から湧き出す水], fuda: "25-2, 25-4, 25-10, 25-13", secs: "25-2, 25-4, 25-10, 25-13, 18-5", time: [80分], types: ([長い計算],))[
  平行な2枚の広い壁 $y = 0$ と $y = h$ のあいだを、水が満たしています（図1）。下の壁の原点には、紙面に垂直な細いすき間があり、そこから溝の中へ、奥行き1あたり毎秒 $m$（$m > 0$）の水が湧き出して、左右へ半分ずつ流れていきます。

  流れは紙面に平行で、時間によりません。すき間の太さは無視します。溝の中には、ほかに湧き出しも渦もなく、水は壁を横切りません。左右の遠くでは、流れは一様になります。

  断面を $z = x + ii y$ の複素平面とみます。流れの速度を $(F_x, F_y)$ として、$f(z) = F_x - ii F_y$ とおきます。

  #zu([1], fig1, [溝の断面。下の壁の原点から湧き出した水が、左右へ半分ずつ流れていく。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　溝を、ある平面の上半分へ写して、$f(z)$ を求めなさい。すき間の近く、左右の遠く、2枚の壁の上で、求めた $f$ が条件に合うことを確かめなさい。],
    [(2)　上の壁にそった流れの速さは、$x$ とともにどう変わりますか。また、すき間から左右にどれだけ離れると、溝のどの高さでも、「流れの速度と、遠くの一様な流れの速度との差」の大きさが、一様な流れの速さの 1% 以下になりますか（$ln 2 approx 0.693$、$ln 10 approx 2.303$）。],
    [(3)　2枚の壁を取り去り、かわりに、広い平面に湧き出しを並べて、溝の中に同じ流れを作ります。どこに、どんな強さの湧き出しを置けばよいですか。その流れの $f$ を和で書き、溝の中のどの点でも (1) と等しいことを示しなさい。和は、下の壁について対称な2つを組にして足します。

      和を求めるときは、$c$ を0でない複素数として、$zeta$ の関数 $pi cot(pi zeta) \/ (zeta^2 + c^2)$ を使いなさい。$N$ を正の整数として、4つの頂点が $(N + 1 \/ 2)(plus.minus 1 plus.minus ii)$ の正方形の上では $abs(cot(pi zeta)) <= 2$ であることは、使ってかまいません。],
  )
]
