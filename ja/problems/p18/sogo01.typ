#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.2・8.4、4.2 は、平面の前の点電荷・半球のでっぱり・球の表面の力を1つずつ問う。ここは雷雲と地面という1つの場面で、像・遮蔽・静電容量・エネルギー・引っぱる力・緩和法・多重極・導体球を順に使い、地面を引っぱる力の合計が像から受ける力に等しいことを積分で確かめる。

// 図1：雷雲の模型。地面（z = 0）、高さ h の −Q、高さ 2h の +Q（どちらも半径 1.0 km の球）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.52 // 1 km
  rect((-3.6, -0.32), (4.2, 0), fill: luma(232), stroke: none)
  line((-3.6, 0), (4.2, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, 0), (0, 4.0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 4.05), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$z$])
  circle((0, 3 * k), radius: k, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  circle((0, 6 * k), radius: k, fill: c.red-l, stroke: (paint: c.red, thickness: 1pt))
  content((0, 3 * k), lab(size: 9pt, fill: c.blue)[$-Q$])
  content((0, 6 * k), lab(size: 9pt, fill: c.red)[$+Q$])
  let dim(x, y, t) = {
    line((x, 0.03), (x, y - 0.03), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
    line((x - 0.1, y), (-k - 0.06, y), stroke: (paint: c.sub, thickness: 0.35pt, dash: "dotted"))
    content((x - 0.08, y / 2), anchor: "east", lab(size: 8.5pt, fill: c.sub, t))
  }
  dim(-1.2, 3 * k, [$h$])
  dim(-2.1, 6 * k, [$2 h$])
  line((0.03, 0.42), (2.6, 0.42), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((1.3, 0.47), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$x$])
  circle((2.6, 0), radius: 0.05, fill: c.ink, stroke: none)
  line((2.6, 0.08), (2.6, 0.5), stroke: (paint: c.sub, thickness: 0.35pt, dash: "dotted"))
  content((3.5, -0.16), anchor: "center", lab(size: 8.5pt)[地面])
})

#problem([1], level: "sogo", title: [雷雲の下で], fuda: "18", secs: "18-1, 18-2, 18-3, 18-4, 18-5, 18-6, 18-7, 18-8", time: [120分], types: ([作図], [見積もり], [説明]))[
  広い地面を、接地した導体の平面 $z = 0$ とみなし、鉛直上向きを $+z$ とします。雷雲を、同じ鉛直線の上にある2つの球とみなします。中心の高さが $h$ の球に電荷 $-Q$、高さが $2 h$ の球に電荷 $+Q$ が、それぞれ一様に広がっています（図1）。空気は電場に影響しないとします。

  高さは $h = 3.0$~km、電荷は $Q = 20$~C、球の半径はどちらも 1.0 km です。計算には、$1 \/ (4 pi epsilon_0) = 9.0 times 10^9 "N" dot "m"^2"/C"^2$ と $epsilon_0 = 8.85 times 10^(-12)$~F/m を使います。電場の $z$ 成分は、上向きを正とします。

  #zu([1], fig1, [雷雲の模型。$x$ は、雲の真下の点から測った、地面の上の距離。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　雲の真下から距離 $x$ の、地面のすぐ上の電場が次の式で表されることを示し、真下（$x = 0$）の値が上向きに $E_0 = 3.0 times 10^4$~V/m であることを確かめなさい。
      $ E_z (x) = (2 Q) / (4 pi epsilon_0) (h / (h^2 + x^2)^(3 \/ 2) - (2 h) / (4 h^2 + x^2)^(3 \/ 2)) $],
    [(2)　$E_z = 0$ となる $x$ を求め、$E_z (x)$ のグラフの形を描きなさい（$2^(2 \/ 3) = 1.59$）。],
    [(3)　雲と、その像を合わせた4つの電荷について、全電荷、双極子モーメント、4重極モーメントを求めなさい（原点は、雲の真下の地面の点にとります）。それを使って、$x = 30$~km の地面の電場を見積もりなさい。],
    [(4)　真下の地面の上に、窓のない金属の箱とみなせる車が、タイヤで地面から絶縁されて止まっています。車の全電荷は0です。接地されていないのに、車の中の電場が0になる理由を説明しなさい。また、車を広くて薄い平らな箱とみなし、屋根（面積 $8 space "m"^2$）と床に現れる電荷を求めなさい。],
    [(5)　真下に、半径 $R$ の小さな金属球を高さ $ell = 20$~m に置き、細い導線で地面につなぎます（$R$ は $ell$ よりずっと小さい）。導線の電荷と、球の電荷の像の影響は無視します。球の電荷を $R$、$ell$、$E_0$ で表しなさい。また、球の表面の電場が空気の放電の目安 $3.0 times 10^6$~V/m に届く半径を求めなさい。球を小さくするほど放電が起こりやすくなるのは、なぜですか。],
    [(6)　地面に現れる電荷の影響も入れると、雲の静電エネルギーが $3.07 times 10^9$~J になることを示しなさい。一様に帯電した半径 $a$ の球だけの静電エネルギーが $(3 \/ 5) Q^2 \/ (4 pi epsilon_0 a)$ であることは使ってかまいません。],
    [(7)　下の電荷 $-Q$ だけがあるとします。地面が電場に引っぱられる力を地面全体で足し、その合計が、電荷 $-Q$ が像から受ける力の大きさに等しいことを示して、値を求めなさい。],
    [(8)　真下の地面に、高さ $d = 10$~m の、長くて薄い金属の塀が立っています（接地）。塀に垂直な平面を間隔 $d$ の格子に分け、ポテンシャルを $phi = -E_0 d u$ と書いて、$u$ を求めます。塀は、格子点 $(0, 0)$ と $(0, d)$ にあります。外側の枠（$x = plus.minus 2 d$ と $z = 3 d$）の上では、塀がないときの値 $u = z \/ d$ を使います。

      内部の5つの格子点の $u$ を求めなさい。それをもとに、塀のすぐ上と、塀から $d$ だけ離れた地面のすぐ上で、電場が $E_0$ の何倍くらいかを見積もり、塀の先の本当の電場が、この格子ではわからない理由を説明しなさい。],
  )
]
