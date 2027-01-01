#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の平面の前の点電荷と確認問題5.2 は、点電荷1つの像。確認問題2.2 は同軸の円筒の静電容量。ここは、線の電荷の像を置いて、静電容量・地面の面電荷・力を続けて求め、力を仮想仕事の方法で確かめる。

// 図1：地面（接地した導体）の上の、紙面に垂直な長い導線
#let fig-wire = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.6
  rect((-3.2, -0.4), (3.2, 0), fill: luma(225), stroke: none)
  line((-3.2, 0), (3.2, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  content((-1.65, -0.2), anchor: "center", lab(size: 8pt)[地面（接地した導体）])
  line((0, 0), (0, h - 0.13), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.1, h / 2), anchor: "east", lab[$h$])
  circle((0, h), radius: 0.13, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  content((0.22, h + 0.05), anchor: "west", lab(size: 8pt, fill: c.red)[導線（半径 $a$、紙面に垂直。長さあたりの電荷 $lambda$）])
  arr((0, 0.16), (1.6, 0.16), color: c.sub, w: 0.7pt, s: 0.4)
  content((1.68, 0.18), anchor: "west", lab(fill: c.sub)[$x$])
})

#problem([5], level: "hyojun", title: [地面の上の長い電線], fuda: "18-2, 18-4, 18-5, 17-3", time: [35分])[
  広くて平らな地面から高さ $h$ のところに、半径 $a$ の長くまっすぐな導線が、地面と平行に張ってあります（図1）。地面は、接地した導体の平面とみなします。$a$ は $h$ よりずっと小さく、導線の電荷は、まわりに一様に広がっているとみなしてよいとします。導線の長さあたりの電荷を $lambda$（$lambda > 0$）とします。端の影響は考えません。

  無限に長い直線の電荷（長さあたり $lambda$）が、直線から距離 $s$ の点につくる電場の大きさが $lambda \/ (2 pi epsilon_0 s)$ であることは、使ってかまいません。

  #zu([1], fig-wire, [導線に垂直な断面。$x$ は、導線の真下の線から測った、地面の上の距離。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　像を置いて、地面より上のポテンシャルを求めなさい。これを使って、導線のポテンシャル $V$（地面を0とする）と、長さあたりの静電容量 $C = lambda \/ V$ を求めなさい。],
    [(2)　地面の面電荷密度を、$x$ の関数として求めなさい。地面に現れる電荷の、導線の長さあたりの合計と、そのうち $abs(x) < h$ にある割合を求めなさい。],
    [(3)　導線が地面へ引かれる、長さあたりの力を、像から受ける力として求めなさい。また、ポテンシャルの差を $V$ に保って導線の高さを変えるとして、仮想仕事の方法でも求め、一致することを確かめなさい。],
    [(4)　$h = 10$~m、$a = 1.0$~cm、$V = 1.0 times 10^5$~V として、長さあたりの静電容量、真下の地面の電場、導線の表面の電場を求めなさい（$ln 2 = 0.693$、$ln 10 = 2.303$、$epsilon_0 = 8.85 times 10^(-12)$~F/m とします）。空気の放電が先に始まるのは、地面と導線のどちらの近くですか。],
  )
]
