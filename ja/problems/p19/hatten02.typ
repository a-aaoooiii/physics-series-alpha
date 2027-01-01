#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.3 は放射状の電流の抵抗だけ、確認問題4.2 は半分だけ無限に長い導線の磁場だけ、確認問題7.3 は電流が途切れる例。ここは、半直線の導線と、地面に広がる放射状の電流をつないで閉じた定常電流にし、全体の磁場をアンペールの法則で求め、地面の電流の寄与だけを取り出して対称性で読む。

// 図1：z 軸にそって下りてくる導線と、地面（z < 0）に広がる電流。点 P は軸から s、高さ z
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((-3.4, -1.75), (3.4, 0), fill: c.gray-l, stroke: none)
  line((-3.4, 0), (3.4, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  // 導線
  line((0, 0), (0, 1.95), stroke: (paint: c.orange, thickness: 1.6pt))
  arr((0, 1.5), (0, 0.85), color: c.orange, w: 1.6pt, s: 0.7)
  content((-0.14, 1.2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$I$])
  // 地面の電流
  for a in (188, 210, 235, 270, 305, 330, 352) {
    let d = a * 1deg
    arr((0.25 * calc.cos(d), 0.25 * calc.sin(d)), (1.35 * calc.cos(d), 1.35 * calc.sin(d)), color: c.orange, w: 0.8pt, s: 0.5)
  }
  circle((0, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((-0.14, 0.12), anchor: "south-east", lab(size: 8pt)[電極（原点）])
  // 座標
  line((0, 1.95), (0, 2.3), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.36), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // 点 P
  let p = (2.3, 1.05)
  circle(p, radius: 0.05, fill: c.ink, stroke: none)
  content((p.at(0) + 0.1, p.at(1)), anchor: "west", lab(size: 8.5pt)[P])
  line((0.08, p.at(1)), (p.at(0) - 0.08, p.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((1.2, p.at(1) + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$s$])
  line((p.at(0), 0), (p.at(0), p.at(1) - 0.07), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((p.at(0) + 0.08, 0.5), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$z$])
  content((-3.25, 0.32), anchor: "west", lab(size: 8pt)[空気])
  content((-3.25, -1.45), anchor: "west", lab(size: 8pt)[地面（電気伝導度 $sigma$）])
})

#problem([2], level: "hatten", title: [地面に広がる電流の磁場], fuda: "19-1, 19-4, 19-7, 19-8", time: [65分], types: ([見積もり], [説明]))[
  直流の送電線には、地面を帰り道に使うものがあります。その端を、簡単にした形で考えます。$z$ 軸にそった、上へ限りなく長い導線を、一定の電流 $I$ が下りてきます。電流は原点の小さな電極から地面に入り、どの向きにも同じように広がって、限りなく遠くへ流れていきます（図1）。地面は $z < 0$ の全体を占め、電気伝導度 $sigma$ の一様な導体とします。空気（$z > 0$）には電流が流れません。地面は、磁場に影響しないとします。

  #zu([1], fig1, [$z$ 軸にそって下りてきた電流が、原点から地面に入って広がる。点 P は、$z$ 軸から距離 $s$、高さ $z$ のところにある（$z < 0$ なら地面の中）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　地面の中の、原点から距離 $r$ の点の電流密度と電場を求めなさい。電極を半径 $a$ の半球の金属とみて、電極と限りなく遠い地面とのあいだの抵抗を求めなさい。また、$I = 1.0 times 10^3$~A、$sigma = 1.0 times 10^(-2)$~S/m のとき、原点から 10.0 m の地点と 10.5 m の地点に両足を置くと、両足のあいだのポテンシャルの差は何 V ですか。],
    [(2)　空気の中と地面の中の磁場の大きさと向きを、$s$ と $z$ で表しなさい。空気の中の磁場を、まっすぐな導線が上にも下にも無限に続くときの磁場と比べなさい。(1) の電流で、原点から 10 m の地表の磁場は何 T ですか（$mu_0 \/ (4 pi) = 1.0 times 10^(-7) space "N/A"^2$）。],
    [(3)　ビオ-サバールの法則の積分を、導線の部分と、地面の部分に分けます。地面の部分だけを積分して得る磁場を、空気の中の点と、地面の中の点で求めなさい。地表をはさんで上下に同じだけ離れた2点では、この磁場はどんな関係にありますか。その関係を、積分をせずに、地面の電流の広がり方の対称性から説明しなさい。],
  )
]
