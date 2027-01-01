#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.1・4.3・例題「端で支えた棒の振り子」は、1つの物体を支える点を変えて周期を比べる。ここは、軸の上側におもりを置いて引き戻すトルクを弱め、小さな装置の周期を長くするしくみを、「回りにくさ」と「引き戻すトルク」の2つに分けて説明し、周期のグラフを描く。

// 図1：水平な軸 O で支えた軽い棒。O の下 d に質量 4m、上 x に質量 m。棒は鉛直から角 θ 傾いている（1 cm = 0.05 m、x = 0.11 m）
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 20deg
  let u = (calc.sin(th), calc.cos(th))      // 棒の上向き
  let at(s) = (s * u.at(0), s * u.at(1))
  let (dd, xx) = (1.15, 2.4)
  // 鉛直線
  line((0, -1.8), (0, 2.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 支え（O の後ろの柱）
  line((-0.55, -2.1), (0, 0), (0.55, -2.1), stroke: (paint: c.line, thickness: 2pt))
  line((-1.1, -2.1), (1.1, -2.1), stroke: (paint: c.ink, thickness: 1pt))
  // 棒とおもり
  line(at(-dd), at(2.9), stroke: (paint: c.ink, thickness: 1.3pt))
  circle(at(-dd), radius: 0.32, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  content(at(-dd), lab(size: 8.5pt)[$4 m$])
  circle(at(xx), radius: 0.2, fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((at(xx).at(0) + 0.28, at(xx).at(1) - 0.02), anchor: "west", lab(size: 8.5pt)[$m$])
  circle((0, 0), radius: 0.08, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  content((0.18, -0.06), anchor: "west", lab(size: 8pt)[O])
  // 寸法（棒の左に平行に）
  let off = (-0.42 * u.at(1), 0.42 * u.at(0))
  let dim(s0, s1, t) = {
    let a = (at(s0).at(0) + off.at(0), at(s0).at(1) + off.at(1))
    let b = (at(s1).at(0) + off.at(0), at(s1).at(1) + off.at(1))
    line(a, b, stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
    content(((a.at(0) + b.at(0)) / 2 - 0.08, (a.at(1) + b.at(1)) / 2 + 0.03), anchor: "east", lab(fill: c.sub, t))
  }
  dim(0, xx, [$x$])
  dim(-dd, 0, [$d$])
  arc((0, 0), start: 90deg, stop: 90deg - th, radius: 1.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.3, 1.78), lab(size: 8.5pt)[$theta$])
  content((1.45, 0.7), anchor: "west", lab[動かせるおもり $m$])
  line((1.4, 0.75), (at(xx).at(0) + 0.05, at(xx).at(1) - 0.24), stroke: (paint: c.sub, thickness: 0.5pt))
  content((1.45, -1.0), anchor: "west", lab[固定したおもり $4 m$])
  line((1.4, -1.0), (at(-dd).at(0) + 0.36, at(-dd).at(1)), stroke: (paint: c.sub, thickness: 0.5pt))
})

#problem([5], level: "kihon", title: [小さな装置が、ゆっくり時を刻むしくみ], fuda: "7-1, 7-4", time: [20分], types: ([作図],))[
  ゆっくりした拍子を刻むメトロノームは、両手で持てるほど小さいのに、1往復に1秒以上かかります。そのしくみを、簡単にした装置で調べます。

  軽い（質量を無視できる）棒を、水平な軸 O で支え、鉛直な面の中で揺らします（図1）。O から下へ $d = 0.050$~m のところに質量 $4 m$ のおもりを固定し、O から上へ $x$ のところに質量 $m$ のおもりをつけます。上のおもりは棒に沿って位置を変えられ、$0 <= x < 0.20$~m の範囲で使います。おもりは小さく、どちらも質点とみなします。軸はなめらかで、空気の抵抗は無視し、$g = 9.8 space "m/s"^2$ とします。

  #zu([1], fig-k05, [軸 O で支えた軽い棒。下に質量 $4 m$、上に質量 $m$ のおもりがある。棒が鉛直から傾いた角を $theta$ とする。])

  長さ $ell$ の糸の振り子は $theta'' = -(g \/ ell) sin theta$（$''$ は時刻での2階微分）にしたがい、小さく揺れるときの周期は $2 pi sqrt(ell \/ g)$ です。このことは使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　棒が鉛直から角 $theta$ だけ傾いたときの、O のまわりの回転の運動方程式を書きなさい。この装置と同じ周期で小さく揺れる糸の振り子の長さが
      $ ell = (4 d^2 + x^2) / (4 d - x) $
      であることを示しなさい。],
    [(2)　$x = 0$、0.10 m、0.15 m のそれぞれについて、$ell$ と周期を求めなさい（$sqrt(13) approx 3.61$ を使ってかまいません）。その値を使って、横軸を $x$、縦軸を周期とするグラフを描きなさい。],
    [(3)　上のおもりを $x = 0$ から 0.10 m へ上げると、O のまわりの慣性モーメント（回りにくさ）と、同じ角 $theta$ だけ傾いたときの引き戻すトルクは、それぞれ何倍になりますか。周期が2倍になることを、この2つから説明しなさい。また、$x$ を 0.20 m に近づけると、周期はどうなりますか。理由も答えなさい。],
  )
]
