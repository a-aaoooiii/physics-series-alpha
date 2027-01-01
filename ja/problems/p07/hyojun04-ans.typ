#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：角速度ベクトルの和（α = 30°、Ω を 1.5 cm で描く。自転は 2Ω、和は √3 Ω）
#let fig-omega = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 30deg
  let k = 1.5
  let l = 2.9
  let T = (l * calc.cos(2 * al), l * calc.sin(2 * al))
  line((-3.4, 0), (3.6, 0), stroke: (paint: c.ink, thickness: 0.7pt))
  line((0, 0), (l, 0), T, close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, 0), (l * 1.0, l * calc.tan(al)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((l * 1.0 + 0.05, l * calc.tan(al)), anchor: "west", lab(size: 8pt, fill: c.sub)[円錐の軸])
  arc((0, 0), start: 0deg, stop: al, radius: 0.95, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((1.2 * calc.cos(15deg), 1.2 * calc.sin(15deg)), lab(size: 8.5pt)[$alpha$])
  content((l + 0.08, 0.05), anchor: "south-west", lab(size: 8pt)[A])
  content((0.08, -0.08), anchor: "north-west", lab(size: 8pt)[O])
  // Ω e_z
  arr((0, 0), (0, k), color: c.blue, w: 1.4pt)
  content((0.1, k + 0.02), anchor: "south", lab(fill: c.blue)[$Omega bold(e)_z$])
  // 自転：Ω e_z の先から、軸に平行に (−√3, −1)·k
  let w = (-k * calc.sqrt(3), 0)
  arr((0, k), w, color: c.green, w: 1.4pt)
  content((w.at(0) / 2 - 0.12, k / 2 + 0.12), anchor: "south-east", lab(fill: c.green)[自転])
  // 和
  arr((0, 0), w, color: c.red, w: 1.6pt)
  content((w.at(0) / 2, -0.12), anchor: "north", lab(fill: c.red)[$bold(omega)$])
  // 三角形の角 α
  arc(w, start: 0deg, stop: al, radius: 0.7, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((w.at(0) + 0.93 * calc.cos(15deg), 0.93 * calc.sin(15deg)), lab(size: 8.5pt)[$alpha$])
})

#solution([4], level: "hyojun", title: [倒れた円錐は、輪を描いて転がる], aim: [止まっている点の並びから角速度ベクトルの向きを読み、角速度ベクトルの和で、わからない自転の速さを決めること。], fuda: "7-2, 7-3", back: [第2節のすべらない条件（接点の速度が0）、第3節の角速度ベクトルの和と $bold(v) = bold(omega) times bold(r)$])[
  #plan[
    車輪では、床に触れる1点がその瞬間に止まっていました。円錐では、線 OA の全体が止まっています。$bold(v) = bold(omega) times bold(r)$ で、線の上のどの点でも速度が0になるのは、$bold(omega)$ がその線に沿うときだけです。これで $bold(omega)$ の向きが決まり、鉛直な成分が0という条件から、自転の速さが決まります。速さは「回る軸からの距離×角速度」で求めます。
  ]
  #solve[
    #strong[(1)]　頂点 O は動かないので、O を原点にとると、円錐の点の速度は $bold(v) = bold(omega) times bold(r)$ です。すべらずに転がるので、台に触れている線 OA の上の点は、その瞬間に止まっています。$bold(r)$ が O から A への向きのとき $bold(omega) times bold(r) = bold(0)$ なので、$bold(omega)$ は OA に平行です。つまり、$bold(omega)$ は $x$ 成分だけをもちます。

    次に、2つの回転を足します。円錐の軸の向き（O から C へ）の単位ベクトルを $bold(e)$ とすると、軸は $x z$ 平面の中で台から角 $alpha$ だけ上を向いているので、$bold(e) = (cos alpha, 0, sin alpha)$ です。軸のまわりの自転の角速度を、この向きに右ねじが進む回り方を正として $omega_s$ とすると
    $ bold(omega) = Omega bold(e)_z + omega_s bold(e) = (omega_s cos alpha, 0, Omega + omega_s sin alpha) $
    です。$z$ 成分が0でなければならないので
    $ Omega + omega_s sin alpha = 0, quad omega_s = -Omega / (sin alpha) $
    です。負の符号は、自転の角速度ベクトルが、C から O へ向かう向きであることを表します。残った $x$ 成分は
    $ omega_x = omega_s cos alpha = -(Omega cos alpha) / (sin alpha) = -Omega / (tan alpha) $
    です。$bold(omega)$ は、A から O へ向かう向きです（図2）。
    #kotae[$bold(omega)$ は接する線 OA に沿い、A から O へ向かう向き。大きさは $Omega \/ tan alpha$。]

    #zu([2], fig-omega, [角速度ベクトルの和（$alpha = 30 degree$ の場合）。鉛直上向きの $Omega bold(e)_z$（青）に、軸に沿って O のほうへ向かう自転（緑、大きさ $Omega \/ sin alpha$）を足すと、台に沿った $bold(omega)$（赤）になる。])

    #strong[(2)]　この瞬間、円錐は、線 OA を軸として、角速度 $Omega \/ tan alpha$ で回っています。点の速さは、この軸からの距離に角速度をかけたものです。OA は台の上にあり、C と T は OA を通る鉛直な面の中にあるので、軸からの距離は、台からの高さに等しくなります。

    底面は軸に垂直なので、三角形 OCA で OC $= ell cos alpha$ です。軸は台から角 $alpha$ だけ上を向いているので、C の高さは $ell cos alpha sin alpha$ です。したがって
    $ v_upright(C) = Omega / (tan alpha) times ell cos alpha sin alpha = Omega ell cos^2 alpha $
    です。T は、C をはさんで A の反対側にある縁の点です。A の高さが0で、C は AT の中点なので、T の高さは C の2倍です。速さも2倍で
    $ v_upright(T) = 2 Omega ell cos^2 alpha $
    です。床に触れる点が0、中心が $V$、いちばん上が $2 V$ という、車輪の速さの並び方と同じ形をしています。

    $alpha = 30 degree$ では $cos^2 alpha = 3 \/ 4$ なので、値は次のとおりです。
    $ v_upright(C) = 1.0 times 0.20 times 3 / 4 = 0.15 "m/s", quad v_upright(T) = 2 times 0.15 = 0.30 "m/s" $
    #kotae[C は $Omega ell cos^2 alpha = 0.15$~m/s、T は $2 Omega ell cos^2 alpha = 0.30$~m/s。]

    #strong[(3)]　円錐の軸といっしょに鉛直な軸のまわりを回る立場から見ると、鉛直な軸のまわりの回転は見えず、残るのは軸のまわりの自転だけです。その角速度の大きさは、(1) から $abs(omega_s) = Omega \/ sin alpha$ です。軸が1周する時間は $2 pi \/ Omega$ なので、そのあいだに自転する回数は
    $ 1 / (2 pi) times Omega / (sin alpha) times (2 pi) / Omega = 1 / (sin alpha) $
    です。$alpha = 30 degree$ では、$1 \/ 0.50 = 2$ 回です。

    周の長さでも確かめます。すべらずに転がるので、底面の縁が台に触れていった長さと、台の上に描かれる円の長さは等しくなります。軸が1周するあいだに、A の位置は、台の上に O を中心とする半径 $ell$ の円を描き、その長さは $2 pi ell$ です。底面の半径は $ell sin alpha$ なので、縁の1周は $2 pi ell sin alpha$ です。縁が何周分触れたかは
    $ (2 pi ell) / (2 pi ell sin alpha) = 1 / (sin alpha) $
    で、同じ結果です。$alpha = 30 degree$ では、縁の長さは台の円の半分なので、2回です。
    #kotae[$1 \/ sin alpha$ 回。$alpha = 30 degree$ では2回。]
  ]
  #verify(
    unit: [$sin alpha$ と $tan alpha$ には単位がないので、$Omega \/ tan alpha$ は rad/s です。$Omega ell cos^2 alpha$ は（rad/s）×（m）で m/s です。],
    limit: [$alpha$ を0に近づける（円錐を細長くする）と、自転の回数 $1 \/ sin alpha$ は限りなく大きくなります。細い棒のような円錐は、台の上の円を1周するのに何回も回らなければならないことと合います。このとき $1 \/ sin alpha$ と $1 \/ tan alpha$ の差は0に近づき、$bold(omega)$ はほとんど自転だけになります。],
    number: [C は、鉛直な軸から $ell cos alpha times cos alpha = 0.15$~m のところを、角速度 1.0 rad/s で回っています。速さは $0.15 times 1.0 = 0.15$~m/s で、(2) の値と一致します。],
  )
  #pitfall[
    #slip([円錐の軸のまわりに回っているのだから、$bold(omega)$ は円錐の軸に沿うと考える], [それは、軸といっしょに回る立場から見た、自転だけの分です。$alpha = 30 degree$、$Omega = 1.0$~rad/s では大きさが 2.0 rad/s になり、正しい値の $sqrt(3) approx 1.7$~rad/s より大きく出ます。], [その $bold(omega)$ で A の速さを計算すると $Omega ell = 0.20$~m/s です。A は止まっているはずなので、鉛直な軸のまわりの回転を足し忘れたことに気づけます。])
    #slip([(3) で、自転の回数を $1 \/ tan alpha$（$alpha = 30 degree$ で約 1.7 回）と答える], [台に対する角速度の大きさ $Omega \/ tan alpha$ を、そのまま自転の速さとして使っています。軸といっしょに回る立場からは、$Omega bold(e)_z$ の分は見えません。], [周の長さで数えた結果（2回）と比べると気づけます。])
  ]
  #further[
    円錐の側面を切り開くと、半径 $ell$、中心角 $360 degree times sin alpha$ の扇形になります。$alpha = 30 degree$ では、ちょうど半円です。円錐が台の上を転がることは、この扇形を台の上に並べていくことと同じなので、半円2枚で円が1つでき、2回自転すると元の場所に戻ります。
  ]
]
