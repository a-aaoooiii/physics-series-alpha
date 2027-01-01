#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：Φ が一定の線（青。A、B を通る円弧）と、E の流線（橙）。c = 1
#let fig-field = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 流線：中心 (∓coth u, 0)、半径 1/sinh u の円。A のまわりは反時計回り、B のまわりは時計回り
  for u in (0.62, 1.05, 1.75) {
    let x0 = 1 / calc.tanh(u)
    let r = 1 / calc.sinh(u)
    for g in (-1, 1) {
      circle((g * x0, 0), radius: r, stroke: (paint: c.orange, thickness: 1pt))
      // 線分 AB をはさむ側では上向き、外の側では下向き
      let far = g * (x0 + r)
      arr((far, 0.1), (far, -0.12), color: c.orange, w: 1pt, s: 0.5)
      let near = g * (x0 - r)
      arr((near, 0.02), (near, 0.26), color: c.orange, w: 1pt, s: 0.5)
    }
  }
  line((0, -2.25), (0, 2.35), stroke: (paint: c.orange, thickness: 1pt))
  arr((0, 0.02), (0, 0.26), color: c.orange, w: 1pt, s: 0.5)
  arr((0, 2.1), (0, 2.35), color: c.orange, w: 1pt, s: 0.5)
  // Φ が一定の線
  for (b, tx) in ((60deg, [$kappa pi \/ 3$]), (90deg, [$kappa pi \/ 2$]), (120deg, [$2 kappa pi \/ 3$])) {
    let yc = calc.cos(b) / calc.sin(b)
    let r = 1 / calc.sin(b)
    let u0 = b - 90deg // B(1, 0) の、中心から見た角は −(90° − b)
    for g in (1, -1) {
      curve(u => (r * calc.cos(u), g * (yc + r * calc.sin(u))), u0, 180deg - u0, n: 60, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
      let v = 90deg
      content((0, g * (yc + r)), anchor: "center", box(fill: white, inset: (x: 1.5pt, y: 1pt), lab(size: 8pt, fill: c.blue)[#if g < 0 [$-$]#tx]))
    }
  }
  line((-1, 0), (1, 0), stroke: (paint: c.ink, thickness: 2pt))
  for (g, nm) in ((-1, [A]), (1, [B])) {
    circle((g, 0), radius: 0.055, fill: c.ink, stroke: none)
    content((g * 1.07, -0.05), anchor: if g < 0 { "north-east" } else { "north-west" }, box(fill: white, inset: 0.8pt, lab[#nm]))
  }
})

#solution([4], level: "hyojun", title: [2本の渦と、線分を見込む角], aim: [「単連結」は、ポテンシャルが作れるための十分条件で、必要条件ではないと知ること。角の勾配で書いた場のポテンシャルを、図形の性質から求めて描くこと。], fuda: "16-1, 16-4, 16-5", back: [第1節の循環、第4節の単連結と渦の場のポテンシャル、第5節の円筒座標の勾配])[
  #plan[
    循環は、2本の渦の分を別々に数えて足します。A を1周するごとに $2 pi kappa$、B を1周するごとに $-2 pi kappa$ です。線分 AB を横切れない道では、A と B を回る回数がどんな関係になるかを考えます。

    $bold(E) = -nabla (kappa alpha_2 - kappa alpha_1)$ なので、ポテンシャルのもとは角の差 $alpha_2 - alpha_1$ です。三角形 ABP の角の関係から、これを見込む角 $beta$ に直します。あとは、円周角の定理と、遠くでの近似を使います。
  ]
  #solve[
    #strong[(1)]　1本の渦の循環は、その軸を囲めば $plus.minus 2 pi kappa$、囲まなければ0です。2本分を足します。
    - A だけを囲む道：$2 pi kappa$
    - B だけを囲む道：$-2 pi kappa$
    - 両方を囲む道：$2 pi kappa - 2 pi kappa = 0$

    線分 AB を除いた領域で、線分のまわりを回る道は、線分を横切らないかぎり1点に縮められません。だから、この領域は単連結ではありません。

    この領域の中の閉じた道を1つとり、A のまわりを反時計回りに $N$ 周するとします。道が回る中心の点を、A から B まで、線分の上で少しずつ動かしてみます。回る回数は整数なので、少しずつ変わることはできません。変わるとすれば、中心の点が道を通りこすときだけですが、道は線分を横切っていないので、それは起こりません。

    したがって、この道は B のまわりも、同じ向きに同じ $N$ 周します。A の渦の分 $N times 2 pi kappa$ と、B の渦の分 $-N times 2 pi kappa$ を足すと、循環はいつも0です。どの閉じた道でも循環が0なら、2点を結ぶ線積分は道によらないので、基準の点からの線積分でポテンシャルを作れます。
    #kotae[A だけ $2 pi kappa$、B だけ $-2 pi kappa$、両方 0。線分を横切らない道は A と B を同じ回数だけ回るので、2本の循環がいつも打ち消し合う。]

    #strong[(2)]　まず $y > 0$ とします。三角形 ABP の、A の内角は $alpha_1$、B の内角は $pi - alpha_2$、P の内角は $beta$ です（図1）。内角の和は $pi$ なので
    $ alpha_1 + (pi - alpha_2) + beta = pi, quad beta = alpha_2 - alpha_1 $
    です。$Phi = kappa beta$ とおくと、次のように $bold(E)$ に戻ります。
    $ -nabla (kappa beta) = -kappa nabla alpha_2 + kappa nabla alpha_1 = bold(E) $

    $y < 0$ では、$alpha_1$、$alpha_2$ を $-pi$ から0のあいだの負の角で測ります。三角形の内角は $-alpha_1$ と $pi + alpha_2$ になるので、$beta = alpha_1 - alpha_2$ と、符号が逆になります。今度は $Phi = -kappa beta$ とおくと、$-nabla Phi = kappa (nabla alpha_1 - nabla alpha_2) = bold(E)$ です。

    領域全体のポテンシャルは、定数を足すちがいを除いて1つに決まります。上半分と下半分の式は、$x$ 軸の、線分の外側の部分（ここでは $beta = 0$）で、どちらも0になってつながります。だから、この2つの式の組が、領域全体のポテンシャルです。

    線分 AB のすぐ上とすぐ下では、どちらも $beta = pi$ です。$Phi$ は、上では $kappa pi$、下では $-kappa pi$ です。上から下へ横切ると、$Phi$ は $2 pi kappa$ だけ減ります。
    #kotae[$y > 0$ では $beta = alpha_2 - alpha_1$、$y < 0$ では $beta = alpha_1 - alpha_2$ から示せる。線分を上から下へ横切ると、$Phi$ は $2 pi kappa$ 減る（(1) の A だけを囲む道の循環と同じ大きさ）。]

    #strong[(3)]　$y > 0$ で $Phi$ が一定の線は、線分 AB を見込む角 $beta$ が一定の線です。円周角の定理から、これは A と B を通る円の弧です。円の中心を $(0, y_0)$、半径を $rho_0$ とします。$beta < pi \/ 2$ なら、中心から AB を見込む角は、弧の上の点から見込む角 $beta$ の2倍です。だから、中心から AB の半分（長さ $c$）を見込む角は $beta$ で、直角三角形から次のように決まります。
    $ rho_0 = c / (sin beta), quad y_0 = c / (tan beta) $
    $beta > pi \/ 2$ のときは、中心が $x$ 軸の下側にきて、AB の半分を見込む角は $pi - beta$ です。$beta$ と比べて、$sin$ は同じ値、$tan$ は符号だけが変わるので、同じ式のまま $y_0 < 0$ になります。$beta = pi \/ 2$ なら原点を中心とする半径 $c$ の円、$beta = pi \/ 3$ と $2 pi \/ 3$ なら半径 $2 c \/ sqrt(3)$ で中心が $(0, plus.minus c \/ sqrt(3))$ の円の、それぞれ上半分の側の弧です。$y < 0$ の線は、これを $x$ 軸で折り返したものです（図2の青い破線）。

    流線は、$Phi$ が一定の線と直交し、$Phi$ が減る向きを向きます。$y > 0$ では、$Phi$ がいちばん大きい線分のすぐ上から、外へ出ていきます。線分の外側の $x$ 軸を上から下へこえ、$y < 0$ では、$Phi$ がいちばん小さい線分のすぐ下へ戻ります。こうして、A のまわりを反時計回りに、B のまわりを時計回りに回る線になります（図2の橙）。軸のすぐ近くでは、1本の渦と同じ円に近づきます。

    #zu([2], fig-field, [$Phi$ が一定の線（青の破線。数字は $Phi$ の値）と、$bold(E)$ の流線（橙）。線分 AB の上下で、$Phi$ は $kappa pi$ と $-kappa pi$ にとぶ。])

    原点は、A からも B からも距離 $c$ です。A のまわりの反時計回りの渦は、A の右側の原点で上向き、大きさ $kappa \/ c$ です。B のまわりの時計回りの渦も、B の左側の原点では上向きで、大きさは同じです。足すと $bold(E) = (0, 2 kappa \/ c, 0)$ です。
    #kotae[A、B を通る円弧（中心 $(0, plus.minus c \/ tan beta)$、半径 $c \/ sin beta$）。図は図2。原点では $bold(E) = (0, 2 kappa \/ c, 0)$。]

    #strong[(4)]　原点からの距離が $s$、$x$ 軸からの角が $phi$ の点 P から、線分 AB を見ます。P から見た線分の見かけの幅は、見る向きに垂直な方向の長さ $2 c abs(sin phi)$ です。$s$ が $c$ よりずっと大きければ、見込む角は小さく、幅を距離で割った値で近似できます。
    $ beta approx (2 c abs(sin phi)) / s $
    上半分では $sin phi > 0$ で $Phi = kappa beta$、下半分では $sin phi < 0$ で $Phi = -kappa beta$ です。符号まで合わせると、どちらも $Phi approx 2 c kappa sin phi \/ s$ と書けます。

    極座標の勾配の成分は $partial Phi \/ partial s$ と $(1 \/ s) partial Phi \/ partial phi$ です。$bold(E) = -nabla Phi$ の成分は、次のとおりです。
    $ E_s = (2 c kappa sin phi) / s^2, quad E_phi = -(2 c kappa cos phi) / s^2 $
    大きさは、$sin^2 phi + cos^2 phi = 1$ から、向きによらない値になります。
    $ abs(bold(E)) = (2 c kappa) / s^2 $
    渦が1本だけなら、場の大きさは $kappa \/ s$ です。2本の場は、その $2 c \/ s$ 倍しかなく、遠くほど速く弱まります。
    #kotae[$abs(bold(E)) = 2 c kappa \/ s^2$。1本の渦の $kappa \/ s$ とちがい、距離の2乗に反比例して弱まる。]
  ]
  #verify(
    unit: [$beta$ には単位がないので、$Phi$ の単位は $kappa$ と同じです。$kappa \/ c$ も $2 c kappa \/ s^2$ も、（$kappa$ の単位）÷ m で、$nabla Phi$ と合います。],
    limit: [#set par(justify: false);$y$ 軸の上では、2本の渦の大きさは $kappa \/ sqrt(c^2 + y^2)$、上向きの成分はその $c \/ sqrt(c^2 + y^2)$ 倍です。足すと $E_y = 2 kappa c \/ (c^2 + y^2)$ で、$y = 0$ では (3) の $2 kappa \/ c$ に、$y$ が大きいと (4) の $2 c kappa \/ y^2$ になります。],
    number: [$y$ 軸の上の $y = 10 c$ では、正確な値は $2 \/ 101 approx 0.0198$、(4) の近似は $0.0200$（どちらも $kappa \/ c$ を単位として）で、ちがいは1%です。1本だけの渦の $0.10$ と比べると、約5分の1です。],
  )
  #pitfall[
    #slip([(1) で、領域が単連結でないから、ポテンシャルは作れないと考える], [単連結なら作れる、というのは十分条件です。単連結でなくても、どの閉じた道の循環も0なら作れます。], [作れないと言うには、循環が0でない閉じた道を1つ見つける必要があります。線分を横切らない道では、それが見つかりません。])
    #slip([(2) で、$y < 0$ でも $Phi = kappa beta$ とする], [見込む角は上下で対称ですが、場は対称ではありません。原点の少し上でも少し下でも、$bold(E)$ は上向きです。], [$y$ 軸の上の $y = -c$ で確かめます。$beta$ は、下へ離れるほど小さくなるので、$-nabla (kappa beta)$ は下向きになり、2本の渦を足した上向きの場と合いません。])
    #slip([(4) で、循環が打ち消し合うから、遠くの場も0だとする], [両方を囲む道の循環は0ですが、それは、円の上で場が道と同じ向きの部分と逆向きの部分が打ち消し合うからです。場そのものは0ではありません。], [$y$ 軸の上では、2本の渦の横向きの成分は打ち消し合いますが、上向きの成分はどちらも正で、足し合わさります。])
  ]
  #further[
    線分のかわりに、A と B を結ぶほかの曲線で平面を切っても、同じようにポテンシャルを作れます。$bold(E)$ は変わらず、$Phi$ がとぶ場所だけが、その曲線に移ります。とぶ大きさは、いつも $2 pi kappa$ です。
  ]
]
