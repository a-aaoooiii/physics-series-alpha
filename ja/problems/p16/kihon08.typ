#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.1(1) は s^n φ̂ の回転を式で計算し、回転が0になる n を答える。ここは羽根車の2本の腕の角速度を、流れの速度の差から組み立て、どんな v(s) でも、回転がその2本の和になることを示し、1周のあいだに羽根車が何回転するかを問う。

// 図1：円を描く流れ（内側ほど速く回る）と、距離 s のところに浮かべた羽根車
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (rr, w) in ((0.8, 1.1), (1.45, 0.82), (2.1, 0.68)) {
    circle((0, 0), radius: rr, stroke: (paint: c.line, thickness: 0.7pt))
    for a in (90deg, 180deg, 270deg) {
      let p = (rr * calc.cos(a), rr * calc.sin(a))
      arr(p, (p.at(0) - w * calc.sin(a), p.at(1) + w * calc.cos(a)), color: c.orange, w: 1pt)
    }
  }
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.08, -0.08), anchor: "north-east", lab(size: 8pt)[O])
  line((0, 0), (1.66, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((0.98, -0.06), anchor: "north", box(fill: white, inset: 0.6pt, lab(size: 8pt, fill: c.sub)[$s$]))
  // 羽根車
  circle((2.1, 0), radius: 0.46, fill: white, stroke: none)
  curve(u => (2.1 * calc.cos(u), 2.1 * calc.sin(u)), -14deg, 14deg, n: 10, stroke: (paint: c.line, thickness: 0.7pt))
  line((1.68, 0), (2.52, 0), stroke: (paint: c.blue, thickness: 2pt))
  line((2.1, -0.42), (2.1, 0.42), stroke: (paint: c.red, thickness: 2pt))
  circle((2.1, 0), radius: 0.06, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  content((2.6, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[半径の向きの腕])
  content((2.22, 0.42), anchor: "west", lab(size: 8pt, fill: c.red)[円にそった腕])
})

#problem([8], level: "kihon", title: [内側ほど速く回る流れに浮かべた羽根車], fuda: "16-2, 16-6", time: [20分], types: ([説明],))[
  点 O（$z$ 軸）のまわりを、円を描いて反時計回りに流れる水があります。円筒座標の $s$ を O からの距離として、流れの速度は
  $ bold(v) = s thin Omega(s) thin hat(bold(phi)), quad Omega(s) = Omega_0 (s / s_0)^(-q) $
  です（$Omega_0$、$s_0$ は正の定数、$q$ は0以上の定数）。$Omega$ は水が O のまわりを回る角速度で、$q > 0$ なら内側ほど大きくなります。

  この流れに、小さな羽根車を浮かべます（図1）。羽根車は、長さの等しい2本の腕を直角に組んだ十字です。その中心は流れとともに円を描いて運ばれ、十字は、中心を通り $z$ 軸に平行な軸のまわりに自由に回ります。十字の角速度は、2本の腕がそれぞれ流れに回される角速度（両端の流れの速度の差の、腕に垂直な成分を、腕の長さで割ったもの）の平均です。反時計回りを正とします。
  #zu([1], fig-k08, [円を描く流れ（橙）と、O から距離 $s$ のところに浮かべた羽根車。中心の運動（円を描いて運ばれること）と、十字の向きの変化は、別のもの。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　図1の瞬間に、円にそった腕が $v \/ s = Omega$ の角速度で、半径の向きの腕が $upright(d) v \/ upright(d) s$ の角速度で回されることを、図を描いて説明しなさい（$v = s Omega$ は流れの速さ）。十字の角速度を、$q$ と $Omega$ で表しなさい。],
    [(2)　円筒座標の式から、$op("rot") bold(v)$ の $z$ 成分が、(1) の2本の腕の角速度の和 $v \/ s + upright(d) v \/ upright(d) s$ に等しいことを示しなさい。速さ $v(s)$ がどんな関数でも成り立つように示します。また、この流れの $op("rot") bold(v)$ を、$q$ と $Omega$ で表しなさい。$bold(E) = E_phi (s) hat(bold(phi))$ の形の場の回転が $(1 \/ s) (dif (s E_phi) \/ upright(d) s) bold(e)_z$ であることは、使ってかまいません。],
    [(3)　羽根車が O のまわりを1周するあいだに、十字は、はじめの向きに対して何回転しますか。$q = 0$（円板のように、水がいっしょに回る）、$q = 3 \/ 2$、$q = 2$ の3つの場合に答えなさい。$q = 3 \/ 2$ は、公転の角速度の2乗が軌道の半径の3乗に反比例する、惑星の動きと同じ流れです。],
    [(4)　$q = 3 \/ 2$ では、内側ほど水の速さが大きいのに、十字は反時計回りに回ります。(2) の回転の式を使って、十字の回る向きが、何の増え方で決まるのかを説明しなさい。],
  )
]
