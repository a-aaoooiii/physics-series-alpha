#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題2.1（振り子）は、運動エネルギーの係数 mℓ² が一定。ここは係数 m(1 + x²/R²) が座標で変わり、p が m ẋ ではない。第2節の「手が止まりやすいところ」が中心力で1つの例として触れる符号の違いを、係数 M(x) のある運動エネルギー（1/2)Mẋ² = p²/(2M) の増え方と減り方として説明させる。

// 図1：放物線 z = x²/(2R)（R = 0.80 m）の針金とビーズ。1 m を 5 cm で描く。ビーズは x = 0.40 m（高さ 0.10 m）
#let fig-k02 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 5.0
  let z(x) = x * x / 1.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.62 * s, 0), (0.68 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.25), (0, 0.32 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.68 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 0.32 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  content((-0.1, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[O])
  fplot(z, -0.6, 0.6, sx: s, sy: s, stroke: (paint: c.ink, thickness: 1.6pt))
  content((-0.6 * s, z(0.6) * s + 0.08), anchor: "south", lab(size: 8pt)[針金 $z = x^2 \/ (2 R)$])
  line((0.4 * s, 0), (0.4 * s, z(0.4) * s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  line((0, z(0.4) * s), (0.4 * s, z(0.4) * s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  circle((0.4 * s, z(0.4) * s), radius: 0.13, fill: c.blue, stroke: none)
  content((0.4 * s + 0.2, z(0.4) * s - 0.08), anchor: "west", lab(size: 8pt, fill: c.blue)[ビーズ（質量 $m$）])
  arr((-0.3 * s, 1.35), (-0.3 * s, 0.75), color: c.red, w: 1pt)
  content((-0.3 * s + 0.08, 1.05), anchor: "west", lab(size: 8pt, fill: c.red)[重力])
})

#problem([2], level: "kihon", title: [くぼんだ針金のビーズ：運動量は $m dot(x)$ ではない], fuda: "14-2", time: [20分], types: ([説明],))[
  鉛直な面の中に、放物線 $z = x^2 \/ (2 R)$ の形のなめらかな針金を固定し、質量 $m$ のビーズを通します（図1）。$x$ は水平な座標、$z$ は最下点 O から測った高さ、$R$ は正の定数です。重力加速度を $g$ とし、空気の抵抗は無視します。

  #zu([1], fig-k02, [放物線の形の針金に通したビーズ。針金は動かない。])

  ビーズは針金の上だけを動くので、速度の鉛直成分は $dot(z) = x dot(x) \/ R$ です。ラグランジアンは次の式になります。
  $ L = 1 / 2 m (1 + x^2 / R^2) dot(x)^2 - (m g x^2) / (2 R) $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$x$ の一般化運動量 $p$ を求め、ハミルトニアン $H$ を $x$ と $p$ で書きなさい。],
    [(2)　正準方程式から $dot(p)$ を $x$ と $p$ で書き、その値が、$dot(x)$ を止めて微分した $partial L \/ partial x$ と等しいことを確かめなさい。],
    [(3)　$H$ を $x$ と $dot(x)$ で書き、$dot(x)$ を止めて $x$ で微分して符号を変えると、(2) の $dot(p)$ とどこが違いますか。違いが出る理由を、「$p$ を止めたとき」と「$dot(x)$ を止めたとき」で、$x$ が最下点から離れるほど運動エネルギーがどう変わるかを比べて、説明しなさい。],
    [(4)　$R = 0.80$~m、$m = 0.50$~kg、$g = 9.8$~m/s² とします。高さ 0.10 m のところでビーズを静かに放しました。相空間 $(x, p)$ の軌道が、$x$ 軸と交わる点と、$p$ 軸と交わる点を求めなさい。],
  )
]
