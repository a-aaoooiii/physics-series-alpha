#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.3 は、±λ の2本の線電荷で、虚軸の静電ポテンシャルと原点の電場を求めるだけ。ここは、ほかの等ポテンシャル線も円になることを示し、太さのある2本の導線に使う。問題集 第18巻 標準5（地面の上の電線）は、導線が細く、電荷が一様に広がるとみなす。ここは太さをそのまま扱い、その見積もりのずれを調べる。

// 図1：2本の導線の断面（D = 2.5a）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.0
  let D = 2.5 * a
  line((-2.95, 0), (3.0, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.35), (0, 1.5), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.56), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((D / 2, 0), radius: a, fill: luma(228), stroke: (paint: c.ink, thickness: 1pt))
  circle((-D / 2, 0), radius: a, fill: luma(228), stroke: (paint: c.ink, thickness: 1pt))
  circle((D / 2, 0), radius: 0.035, fill: c.ink, stroke: none)
  circle((-D / 2, 0), radius: 0.035, fill: c.ink, stroke: none)
  content((D / 2 + 0.42, -0.42), lab(size: 8.5pt, fill: c.red)[$+lambda$])
  content((-D / 2 - 0.42, -0.42), lab(size: 8.5pt, fill: c.blue)[$-lambda$])
  line((D / 2, 0), (D / 2 + a * calc.cos(55deg), a * calc.sin(55deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((D / 2 + 0.2, 0.45), anchor: "east", lab(size: 8.5pt)[$a$])
  line((-D / 2, -0.08), (-D / 2, -1.5), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((D / 2, -0.08), (D / 2, -1.5), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((-D / 2, -1.42), (D / 2, -1.42), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0, -1.5), anchor: "north", lab(size: 8.5pt)[$D$])
})

#problem([3], level: "hatten", title: [平行な2本の導線の静電容量], fuda: "25-2, 25-4, 25-13, 18-2", secs: "25-2, 25-4, 25-13, 18-2, 18-5", time: [70分], types: ([見積もり], [説明]))[
  真空の中に、半径 $a$ の長くまっすぐな導線2本が、中心の間隔 $D$（$D > 2 a$）で平行に張ってあります。右の導線に、単位長さあたり $+lambda$、左の導線に $-lambda$ の電荷を与えます（$lambda > 0$）。導線は $D$ よりずっと長く、端の影響は考えません。

  断面を複素平面とみて、2本の中心を $plus.minus D \/ 2$ とします（図1）。2本の導線の静電ポテンシャルの差で $lambda$ を割ったものを、単位長さあたりの静電容量 $C$ とします。

  #zu([1], fig1, [2本の導線の断面（$D = 2.5 a$ の場合）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　導線の代わりに、実軸の上の点 $d$ と $-d$（$d > 0$）を通る、太さのない2本の線電荷（単位長さあたり $+lambda$ と $-lambda$）があるとします。この場の等ポテンシャル線は、虚軸のほかは、どれも円であることを示しなさい。円の中心と半径を、$d$ と $k = abs(z + d) \/ abs(z - d)$ で表しなさい。],
    [(2)　(1) を使って、もとの2本の導線の $C$ を、$a$ と $D$ で表しなさい。また、導線の電荷が表面に一様に広がったままだと仮定し、表面の静電ポテンシャルを、その平均の値で代表させて、静電容量を見積もりなさい。$D = 2.5 a$ のとき、この見積もりは、正しい値から何% ずれますか。どちらが大きいかと、その理由も説明しなさい（$ln 2 approx 0.693$、$ln 2.5 approx 0.916$、$epsilon_0 = 8.85 times 10^(-12)$~F/m）。],
    [(3)　$d$ を、(2) で2本の導線に合わせた値とします。関数 $w = (z + d) \/ (z - d)$ は、2本の導線の外側の領域を、$w$ 平面のどんな領域へ写しますか。写した先で静電容量を求め、(2) と一致することを確かめなさい。また、平らで広い導体の面から高さ $H$（$H > a$）のところに、面と平行に張った、半径 $a$ の1本の導線があります。導線と面のあいだの、単位長さあたりの静電容量を、(2) の結果から求めなさい。],
  )
]
