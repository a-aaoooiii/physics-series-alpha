#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.3 は、コイルを巻いた鉄心の輪で、H が自由な電流で決まる。ここはコイルのない磁石の輪で、磁化の大きさが一定なので内部にも磁化電流が流れ、電流が閉じることを確かめる。H = 0 になるために「自由な電流がない」のほかに何が要るかを問う。

// 図1：軸を含む断面。右の切り口では M が紙面の表から裏へ（⊗）、左では裏から表へ（⊙）。e_φ は上から見て反時計回り
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b, h) = (0.95, 2.35, 1.3)
  for s in (-1, 1) {
    rect((s * a, 0), (s * b, h), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
    for (i, x) in (a + 0.35, a + 1.05).enumerate() { for y in (0.35, 0.95) {
      circle((s * x, y), radius: 0.12, fill: white, stroke: (paint: c.purple, thickness: 0.8pt))
      if s > 0 {
        line((x - 0.085, y - 0.085), (x + 0.085, y + 0.085), stroke: (paint: c.purple, thickness: 0.8pt))
        line((x - 0.085, y + 0.085), (x + 0.085, y - 0.085), stroke: (paint: c.purple, thickness: 0.8pt))
      } else { circle((-x, y), radius: 0.035, fill: c.purple, stroke: none) }
    } }
  }
  line((0, -0.55), (0, h + 0.7), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.08, h + 0.66), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0.02, -0.25), (a, -0.25), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((a / 2, -0.3), anchor: "north", lab(size: 8pt)[$a$])
  line((a, -0.05), (a, -0.35), stroke: st)
  line((b, -0.05), (b, -0.8), stroke: st)
  line((0.02, -0.7), (b, -0.7), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((1.5, -0.74), anchor: "north", lab(size: 8pt)[$b$])
  line((b + 0.3, 0), (b + 0.3, h), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((b + 0.38, h / 2), anchor: "west", lab(size: 8pt)[$h$])
  content((-b - 0.15, h / 2), anchor: "east", lab(fill: c.purple)[磁化 $bold(M)$])
})

#problem([7], level: "kihon", title: [輪の形の磁石：磁場はどこにあるか], fuda: "22-6, 22-7, 19-8", time: [20分], types: ([作図], [説明]))[
  $z$ 軸を軸とする輪の形の磁石があります。内側の半径は $a$、外側の半径は $b$、高さは $h$ で、下の面は $z = 0$、上の面は $z = h$ です。磁化は輪にそった向きで、大きさはどこでも同じ $M_0$ です。
  $ bold(M) = M_0 bold(e)_phi quad (a < s < b, quad 0 < z < h) $
  $s$ は $z$ 軸からの距離で、$bold(e)_phi$ は、$z$ 軸のまわりを、$z$ 軸の正の向きと右手の関係で回る向きです。図1は、$z$ 軸を含む平面で切った断面です。磁化は固定されていて、コイルのような自由な電流はなく、まわりは真空です。

  #zu([1], fig-k07, [輪の形の磁石の断面。$bold(M)$ は、右の切り口では紙面の表から裏へ、左の切り口では裏から表へ向かう。])

  成分が $s$ だけの関数 $F(s)$ で決まるベクトル場 $F(s) bold(e)_phi$ の回転は、$(1 \/ s) (upright(d) \/ upright(d) s)(s F) bold(e)_z$ です。また、$bold(e)_s times bold(e)_phi = bold(e)_z$、$bold(e)_phi times bold(e)_z = bold(e)_s$ です。どちらも使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　磁石の内部の磁化電流の密度と、内側の面・外側の面・上の面・下の面の磁化電流の面密度を、向きも含めて求めなさい。断面の図に、電流の流れを矢印で描き入れなさい。],
    [(2)　内側の面と内部を上向きに流れる電流の合計が、外側の面を下向きに流れる電流の合計に等しいことを確かめなさい。],
    [(3)　アンペールの法則を使って、磁石の中と外の磁場を求めなさい。],
    [(4)　磁石の中でも外でも、磁場の強さ $bold(H)$ は $bold(0)$ であることを確かめなさい。同じように自由な電流のない棒磁石では、$bold(H)$ は $bold(0)$ ではありません。輪の形の磁石で $bold(H) = bold(0)$ になるのは、「自由な電流がない」ことのほかに、何が成り立っているからですか。],
  )
]
