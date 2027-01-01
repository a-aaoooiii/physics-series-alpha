#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：α = 45° の力（橙）と加速度（青）。(a) u = 0.60c：(0.362, 0.566)、(b) u = 0.80c：(0.153, 0.424)。F/m = 2.6 cm
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.6
  let st = (paint: c.sub, thickness: 0.6pt)
  for (ox, b, th, tx, name) in ((0, 0.6, 57.4deg, [57°], [(a) $u = 0.60 c$]), (6.2, 0.8, 70.2deg, [70°], [(b) $u = 0.80 c$])) {
    let g = 1 / calc.sqrt(1 - b * b)
    let ax = calc.cos(45deg) / (g * g * g)
    let ay = calc.sin(45deg) / g
    line((ox - 0.3, 0), (ox + 3.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.3), (ox, 2.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 3.27, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 2.36), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    line((ox + ax * L, 0), (ox + ax * L, ay * L), (ox, ay * L), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
    arr((ox, 0), (ox + L * calc.cos(45deg), L * calc.sin(45deg)), color: c.orange, w: 1.3pt)
    arr((ox, 0), (ox + ax * L, ay * L), color: c.blue, w: 1.8pt)
    content((ox + L * calc.cos(45deg) + 0.06, L * calc.sin(45deg)), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$bold(F)$])
    content((ox + ax * L + 0.05, ay * L + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$bold(a)$])
    arc((ox + 1.05, 0), start: 0deg, stop: 45deg, radius: 1.05, stroke: (paint: c.orange, thickness: 0.7pt))
    content((ox + 1.38 * calc.cos(20deg), 1.38 * calc.sin(20deg)), lab(size: 8pt, fill: c.orange)[45°])
    arc((ox + 0.42, 0), start: 0deg, stop: th, radius: 0.42, stroke: (paint: c.blue, thickness: 0.7pt))
    content((ox + 0.70 * calc.cos(20deg), 0.70 * calc.sin(20deg)), lab(size: 8pt, fill: c.blue, tx))
    arr((ox + 1.7, -0.32), (ox + 1.7 + b * 1.4, -0.32), color: c.green, w: 1.2pt)
    content((ox + 1.6, -0.32), anchor: "east", lab(size: 8pt, fill: c.green)[速度])
    content((ox + 1.5, -0.65), anchor: "north", lab(size: 8.5pt, name))
  }
})

#solution([8], level: "kihon", title: [押した向きには、加速しない], aim: [力が決めるのは運動量の増え方で、速度の増え方は、そこから $gamma_u$ の変化を引いて決まることを、斜めの力で確かめること。], fuda: "30-5", back: [第5節の運動方程式 $dif bold(p) \/ upright(d) t = bold(F)$ と、力と加速度の関係])[
  #plan[$bold(u) = (u, 0)$、$bold(F) = (F cos alpha, F sin alpha)$ を式に入れて、成分に分けます。引き算される項は $bold(u)$ の向き、つまり $x$ 成分だけにあります。(3) では、$bold(p) = gamma_u m bold(u)$ の $x$ 成分の増え方を、「$u$ が増える分」と「$gamma_u$ が増える分」に分けます。]
  #solve[
    #strong[(1)]　$bold(F) dot bold(u) = F u cos alpha$ なので、$x$ 成分は
    $ a_x = 1 / (gamma_u m) (F cos alpha - (F u^2 cos alpha) / c^2) = (F cos alpha) / (gamma_u m) (1 - u^2 / c^2) = (F cos alpha) / (gamma_u^3 m) $
    です。最後に $1 - u^2 \/ c^2 = 1 \/ gamma_u^2$ を使いました。$bold(u)$ の $y$ 成分は0なので、$y$ 成分では引き算の項がなく
    $ a_y = (F sin alpha) / (gamma_u m) $
    です。2つの比をとると、次のようになります。
    $ tan theta = a_y / a_x = gamma_u^2 (sin alpha) / (cos alpha) = gamma_u^2 tan alpha $
    #kotae[$a_x = F cos alpha \/ (gamma_u^3 m)$、$a_y = F sin alpha \/ (gamma_u m)$。比をとると $tan theta = gamma_u^2 tan alpha$。]

    #strong[(2)]　$tan 45 degree = 1$ なので $tan theta = gamma_u^2$ です。$u = 0.60 c$ では $gamma_u = 5 / 4$ で $tan theta = 25 / 16 approx 1.56$、$u = 0.80 c$ では $gamma_u = 5 / 3$ で $tan theta = 25 / 9 approx 2.78$ で、$theta$ は約 $57 degree$ と約 $70 degree$ です。

    成分は、$F \/ m$ を単位にして、$u = 0.60 c$ では
    $ a_x = 0.707 times (4 / 5)^3 approx 0.36, quad a_y = 0.707 times 4 / 5 approx 0.57 $
    です。$u = 0.80 c$ では、次の値です。
    $ a_x = 0.707 times (3 / 5)^3 approx 0.15, quad a_y = 0.707 times 3 / 5 approx 0.42 $
    図1のように、速いほど、加速度は小さくなり、横（$y$ の向き）へ傾きます。
    #zu([1], fig-k08, [力（橙）と加速度（青）。加速度は、大きさ $F \/ m$ を力の矢印と同じ長さにして描いた。])

    力と加速度が同じ向きになる場合を探します。$alpha != 90 degree$ では $tan theta = tan alpha$ が必要で、(1) から $(gamma_u^2 - 1) tan alpha = 0$ です。$u > 0$ なので $gamma_u > 1$ で、$tan alpha = 0$、つまり $alpha = 0 degree$ か $180 degree$ です。このとき $a_y = 0$ で、$a_x$ の符号は $cos alpha$ と同じなので、たしかに同じ向きです。$alpha = 90 degree$ では $a_x = 0$ となり、加速度も $y$ の向きです。
    #kotae[$u = 0.60 c$ で $57 degree$、$(0.36, 0.57)$。$u = 0.80 c$ で $70 degree$、$(0.15, 0.42)$（図1）。\ 同じ向きになるのは $alpha = 0 degree$、$90 degree$、$180 degree$（真ん前、真横、真後ろ）のときだけ。]

    #strong[(3)]　運動量の $x$ 成分は $p_x = gamma_u m u_x$ です。積の微分で、短い時間の増え方を2つに分けます。
    $ dif p_x = gamma_u m dif u_x + m u dif gamma_u $
    1つ目が速度を増やす分、2つ目が $gamma_u$ を増やす分です。前へ押すと、力が仕事をしてエネルギー $gamma_u m c^2$ が増えるので、$gamma_u$ も増えます。押した分の一部が2つ目に使われ、速度の増え方が減ります。

    $y$ 成分では $dif p_y = gamma_u m dif u_y + m u_y dif gamma_u$ です。押しはじめた瞬間は $u_y = 0$ なので、2つ目の項はなく、増えた運動量がすべて $u_y$ を増やすのに使われます。$x$ の向きだけ割り引かれるので、速度の増える向きは、押した向きより横へそれます。

    $x$ の向きの割合は、(1) の $a_x$ を使って
    $ (gamma_u m dif u_x) / (dif p_x) = (gamma_u m a_x) / (F cos alpha) = 1 / gamma_u^2 = 1 - u^2 / c^2 $
    です。$u = 0.80 c$ では 0.36 です。残りの0.64は、$gamma_u$ を増やすのに使われました。真横に押したときは、力が仕事をせず、$gamma_u$ が変わらないので、それません。
    #kotae[$x$ の向きでだけ、増えた運動量の一部が $gamma_u$ を増やすのに使われるから。\ $u = 0.80 c$ では、速度を増やすのに使われるのは36%。]
  ]
  #verify(
    limit: [$u -> 0$ では $gamma_u -> 1$ で $theta = alpha$ となり、ニュートン力学の $m bold(a) = bold(F)$ に戻ります。$u -> c$ では $tan theta$ が限りなく大きくなって、$theta -> 90 degree$ です。前への加速はほとんどなくなり、光の速さをこえません。],
    other: [加速度は、力から $bold(u)$ の向きの分を引いたものなので、力より $bold(u)$ と垂直な向きに寄るはずです。$alpha = 135 degree$（うしろ斜め）でも $tan theta = -gamma_u^2$ で、$u = 0.80 c$ なら $theta = 110 degree$ と、やはり $90 degree$ に寄ります。],
  )
  #pitfall[
    #slip([$bold(a) = bold(F) \/ (gamma_u m)$ として、$theta = 45 degree$ のままとする], [この形が正しいのは、$gamma_u$ が変わらないとき、つまり真横に押すときだけです。], [真ん前に押すときの加速度が $F \/ (gamma_u m)$ となり、正しい $F \/ (gamma_u^3 m)$ の $gamma_u^2$ 倍になります。$0.80 c$ では 2.8 倍です。])
    #slip([$tan theta = tan alpha \/ gamma_u^2$ と、逆にする], [割り引かれるのは $x$ 成分で、$x$ 成分は $tan theta = a_y \/ a_x$ の分母にあります。], [$0.60 c$ で $33 degree$、$0.80 c$ で $20 degree$ と、速いほど前へ加速することになります。これでは、光の速さをこえないことと合いません。])
  ]
  #further[向きのずれ $theta - alpha$ がいちばん大きくなるのは、$tan alpha = 1 \/ gamma_u$ のときです。$0.80 c$ では $alpha approx 31 degree$ で、$theta approx 59 degree$、ずれは約 $28 degree$ です。このとき $tan theta = gamma_u$ で、$alpha$ と $theta$ は $45 degree$ をはさんで対称に並びます。]
]
