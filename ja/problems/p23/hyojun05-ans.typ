#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：鏡の球ではね返る光線。θ = 0、±30°、±45°、±60°。はね返る向きは (z, 高さ) = (−cos 2θ, sin 2θ)
#let fig-rays = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.6, 0), (3.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  let L = 1.55
  for (th, sg) in ((30, 1), (45, 1), (60, 1), (30, -1), (45, -1), (60, -1)) {
    let t = th * 1deg
    let P = (-R * calc.cos(t), sg * R * calc.sin(t))
    arr((-3.6, P.at(1)), P, color: c.red, w: 0.9pt, s: 0.45)
    line(P, (P.at(0) - L * calc.cos(2 * t), P.at(1) + sg * L * calc.sin(2 * t)), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.5))
    circle(P, radius: 0.05, fill: c.ink, stroke: none)
    if sg == 1 {
      // 角の値は、点から細い線を引いて、たてに並べて書く
      let q = (-0.32, if th == 60 { 1.22 } else if th == 45 { 0.88 } else { 0.54 })
      line(P, q, stroke: (paint: c.sub, thickness: 0.4pt))
      content((q.at(0) + 0.04, q.at(1)), anchor: "west", lab(size: 8pt)[$#th degree$])
    }
  }
  // θ = 0（来た道を戻る）
  arr((-3.6, 0.07), (-R, 0.07), color: c.red, w: 0.9pt, s: 0.45)
  line((-R, -0.09), (-R - L, -0.09), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  circle((-R, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-R + 0.1, 0.05), anchor: "south-west", lab(size: 8pt)[$0 degree$])
  content((1.6, 2.1), anchor: "west", lab(size: 8pt, fill: c.red)[実線：入ってくる光])
  content((1.6, 1.7), anchor: "west", lab(size: 8pt, fill: c.orange)[破線：はね返る光])
})

#solution([5], level: "hyojun", title: [鏡の玉と黒い玉、強く押されるのはどちらか], aim: [曲がった鏡が光から受ける力を面積分で求めること。光が持ち去る運動量の向きから、答えの理由を説明すること。], fuda: "23-4, 15-5", back: [第4節の運動量の流れと放射圧、第15巻第5節の球面の面要素])[
  #plan[
    黒い球では、当たった光の運動量が、すべて球に渡ります。鏡の球では、圧力が場所によって違い、力の向きも場所ごとに変わるので、小さな面に分けて $z$ 成分だけを足します。

    面積分の答えだけでは、なぜその値になるのかが見えません。そこで (3) では、はね返った光が運び去る運動量を数え、「受けとる運動量＝運びこまれた分−運び去られた分」で確かめます。
  ]
  #solve[
    #strong[(1)]　光の進む向きに垂直な面へ、球の影を映すと、半径 $a$ の円です。球に1秒に当たる光は、この円の面積 $pi a^2$ を通ってくる光で、$+z$ の向きの運動量 $pi a^2 times I \/ c$ を運んできます。

    黒い球は光をすべて吸収するので、この運動量を全部受けとります。1秒に受けとる運動量が力なので、力は $+z$ の向きに $pi a^2 I \/ c$ です。球面の面積（$4 pi a^2$ や、その半分）は出てきません。同じ影をもつ黒い物体なら、円板でも円すいでも、受ける力は同じです。
    #kotae[$+z$ の向きに $pi a^2 I \/ c$。物体の形のうち、力を決めるのは影の面積（光に垂直な面に映したもの）。]

    #strong[(2)]　$-z$ の向きを $theta = 0$ とする球座標をとり、$z$ 軸のまわりの角を $phi$ とします。球面の面要素は $a^2 sin theta dif theta dif phi$ です。光が当たるのは $0 <= theta <= pi \/ 2$ の半分だけです。

    小さな面が受ける力の大きさは（圧力）×（面積）で、向きは面に垂直に、球の中心へ向かいます。この向きと $+z$ のあいだの角も $theta$ なので、力の $z$ 成分には、もう1つ $cos theta$ がかかります。
    $ dif F_z = (2 I cos^2 theta) / c times cos theta times a^2 sin theta dif theta dif phi $
    $z$ に垂直な成分は、$phi$ が $180 degree$ 違う面どうしで打ち消し合うので、合計は0です。$phi$ の積分は $2 pi$ を与えるので
    $ F = (4 pi a^2 I) / c integral_0^(pi \/ 2) cos^3 theta sin theta dif theta $
    です。$u = cos theta$ とおくと、$upright(d) u = -sin theta dif theta$ で、積分は $integral_0^1 u^3 dif u = 1 \/ 4$ です。したがって
    $ F = (4 pi a^2 I) / c times 1 / 4 = (pi a^2 I) / c $
    となり、(1) と同じです。
    #kotae[$+z$ の向きに $pi a^2 I \/ c$。黒い球が受ける力と、ちょうど等しい。]

    #strong[(3)]　はね返る向きを求めます。外向きの法線は、$z$ 成分が $-cos theta$、$z$ 軸から遠ざかる向きの成分が $sin theta$ の単位ベクトルです。光の進む向き（$z$ 成分1、もう一方の成分0）と法線の内積は $-cos theta$ です。

    垂直な成分だけを逆にするには、（法線の向きの成分）×（法線）を2回引きます。はね返る光の向きは
    $ 1 - 2 cos^2 theta = -cos 2 theta med "（"z"成分）", quad 2 cos theta sin theta = sin 2 theta med "（軸から遠ざかる成分）" $
    です。来た向きから角 $2 theta$ だけ開いた向きです。$theta = 0 degree$ ではまっすぐ戻り、$30 degree$ では $60 degree$ 開いて斜め後ろへ、$45 degree$ では真横へ、$60 degree$ では斜め前へ進みます（図2）。

    #zu([2], fig-rays, [鏡の球ではね返る光。点のそばの角は $theta$。$theta < 45 degree$ に当たった光は後ろ（$-z$ の側）へ、$theta > 45 degree$ に当たった光は前へ進む。])

    次に、運び去られる運動量の $z$ 成分を足します。$theta$ と $theta + dif theta$ のあいだに当たる光は、影の上では、半径 $a sin theta$、幅 $a cos theta dif theta$ の輪を通ってきます。輪の面積は
    $ 2 pi a sin theta times a cos theta dif theta = pi a^2 sin 2 theta dif theta $
    です。運動量の大きさは $I \/ c$ にこの面積をかけたもので、はね返ったあとの $z$ 成分は、それに $-cos 2 theta$ をかけたものです。合計は
    $ -(pi a^2 I) / c integral_0^(pi \/ 2) sin 2 theta cos 2 theta dif theta = -(pi a^2 I) / (2 c) integral_0^(pi \/ 2) sin 4 theta dif theta = 0 $
    です（$sin 4 theta$ は、$0$ から $pi \/ 2$ までで、ちょうど1周期です）。

    後ろへ戻る光と、前へ進む光の運動量が、ちょうど打ち消し合っています。運びこまれた運動量 $pi a^2 I \/ c$ だけが球に残るので、すべて吸収する黒い球と同じ力になります。
    #kotae[はね返る向きは、来た向きから $2 theta$ 開いた向き（図2）。はね返った光が運び去る $z$ 成分の合計は0なので、力は黒い球と同じになる。]

    #strong[(4)]　円すいの側面では、外向きの法線と、光が来る向きのあいだの角は、どこでも $90 degree - alpha$ です。$cos(90 degree - alpha) = sin alpha$ なので、圧力は $2 I sin^2 alpha \/ c$ です。

    側面の面積を $S$ とします。側面の小さな面を、光に垂直な面へ映すと、面積は $sin alpha$ 倍になります。影の面積は $pi a^2$ なので、$S sin alpha = pi a^2$、つまり $S = pi a^2 \/ sin alpha$ です。

    力の $z$ 成分は、側面に垂直な力の $sin alpha$ 倍です。まわりを足すと、$z$ に垂直な成分は打ち消し合います。
    $ F = (2 I sin^2 alpha) / c times sin alpha times (pi a^2) / (sin alpha) = (2 pi a^2 I) / c sin^2 alpha $
    黒い円板が受ける力は、(1) と同じ $pi a^2 I \/ c$ なので、比は $2 sin^2 alpha$ です。$alpha = 30 degree$ で $1 \/ 2$ 倍、$45 degree$ で1倍、$90 degree$（平らな鏡）で2倍です。

    はね返る光の向きの $z$ 成分は、(3) で求めた $-cos 2 theta$ です。$theta = 90 degree - alpha$ を入れると、$cos 2 alpha$ になります。$alpha = 45 degree$ では0で、光は真横へ出ていきます。真横へ出る光は、$z$ の向きの運動量を運び去りません。運びこまれた分だけが残るので、黒い円板と同じになります。
    #kotae[$F = (2 pi a^2 I \/ c) sin^2 alpha$ で、黒い円板の $2 sin^2 alpha$ 倍。$30 degree$、$45 degree$、$90 degree$ で、$1 \/ 2$ 倍、1倍、2倍。$45 degree$ では光が真横へ出て、$z$ の向きの運動量を運び去らない。]
  ]
  #verify(
    unit: [$I \/ c$ は N/m² なので、$pi a^2 I \/ c$ は N です。],
    limit: [円すいで $alpha -> 90 degree$ とすると $2 pi a^2 I \/ c$ で、平らな鏡の圧力 $2 I \/ c$ に戻ります。$alpha -> 0$（針のように細い円すい）では力は0に近づきます。光がほとんど向きを変えずに、かすめて通るからです。],
    number: [太陽の光の強度は $1.36 times 10^3 space "W/m"^2$ です。$I \/ c approx 4.5 times 10^(-6) space "N/m"^2$ なので、半径 1.0 m の球が受ける力は、その $3.14$ 倍の約 $1.4 times 10^(-5)$~N です。黒くても鏡でも、この値です。],
  )
  #pitfall[
    #slip([力の $z$ 成分をとるときの $cos theta$ を落とす], [圧力は面に垂直にはたらくので、向きが場所ごとに違います。大きさだけを足しても、力の合計にはなりません。], [積分が $integral_0^1 u^2 dif u = 1 \/ 3$ となり、$F$ は $pi a^2 I \/ c$ の $4 \/ 3$ 倍になります。(3) の運動量の数え方と合いません。])
    #slip([$theta$ を $0$ から $pi$ まで積分する], [球の後ろ側には光が当たらず、圧力がありません。], [$cos^3 theta sin theta$ の積分が0になり、光を受けているのに力が0という答えになります。])
    #slip([鏡だから、黒い球の2倍だと考える], [2倍になるのは、光がまっすぐ戻る平らな鏡の場合です。球では、縁の近くに当たった光が前へ進みます。], [2倍なら、はね返った光のすべてが真後ろへ戻るはずです。図2で、$45 degree$ の光が真横へ出ることと合いません。])
  ]
  #further[
    角 $2 theta$ を $psi$ とおくと、$psi$ と $psi + dif psi$ のあいだへ向かう光の量は $sin psi dif psi$ に比例します。これは、あらゆる向きへ同じ割合で出ていくときの分布です。鏡の球は、当たった光を、まわりに一様にまき散らします。運び去る運動量の合計が0になるのは、そのためです。
  ]
]
