#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図の部品：空間の点 (x, y, z) を、斜めから見た平面の点に写す（x 軸は手前の左下へ）
#let P3(v, s: 1.0) = (s * (v.at(1) - 0.5 * v.at(0)), s * (v.at(2) - 0.3 * v.at(0)))
#let add3(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1), a.at(2) + b.at(2))
#let mul3(k, a) = (k * a.at(0), k * a.at(1), k * a.at(2))

// 図6.1：上向きの矢印（赤）を、(上の段) x 軸のまわりに 90°、次に z 軸のまわりに 90° 回す。
// (下の段) 同じ2つの回転を逆の順に行う。最後の向きが違う（上の段は x の向き、下の段は −y の向き）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let frame(o, v) = {
    let ax = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
    let nm = ([$x$], [$y$], [$z$])
    for (i, a) in ax.enumerate() {
      let p = P3(mul3(0.75, a))
      line(o, (o.at(0) + p.at(0), o.at(1) + p.at(1)), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.3))
      let f = if i == 0 { 1.42 } else { 1.18 }
      content((o.at(0) + f * p.at(0), o.at(1) + f * p.at(1)), lab(size: 8pt, fill: c.sub, nm.at(i)))
    }
    let q = P3(mul3(0.65, v))
    arr(o, (o.at(0) + q.at(0), o.at(1) + q.at(1)), color: c.red, w: 1.3pt)
  }
  let step-arrow(x, y, body) = {
    arr((x, y), (x + 0.85, y), color: c.ink, w: 0.6pt)
    content((x + 0.425, y + 0.1), anchor: "south", lab(size: 8pt, body))
  }
  // 上の段
  frame((0, 1.8), (0, 0, 1))
  step-arrow(1.05, 2.3, [$x$ で $90 degree$])
  frame((2.6, 1.8), (0, -1, 0))
  step-arrow(3.65, 2.3, [$z$ で $90 degree$])
  frame((5.2, 1.8), (1, 0, 0))
  // 下の段
  frame((0, 0), (0, 0, 1))
  step-arrow(1.05, 0.5, [$z$ で $90 degree$])
  frame((2.6, 0), (0, 0, 1))
  step-arrow(3.65, 0.5, [$x$ で $90 degree$])
  frame((5.2, 0), (0, -1, 0))
})

// 図6.2：オイラー角。空間の軸 x、y、z（灰）。節線の向き e_N（緑）は水平な面の中で x 軸から角 φ、
// 物体の軸 e3（青）は z 軸から角 θ、物体の軸 e1（橙）は、e3 に垂直な面の中で e_N から角 ψ。φ = 60°、θ = 40°、ψ = 55°
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.5
  let ph = 60deg
  let th = 40deg
  let ps = 55deg
  let eN = (calc.cos(ph), calc.sin(ph), 0)
  let e3 = (calc.sin(ph) * calc.sin(th), -calc.cos(ph) * calc.sin(th), calc.cos(th))
  // e3 に垂直で、e_N と直交する単位ベクトル u = e3 × e_N
  let u = (e3.at(1) * eN.at(2) - e3.at(2) * eN.at(1), e3.at(2) * eN.at(0) - e3.at(0) * eN.at(2), e3.at(0) * eN.at(1) - e3.at(1) * eN.at(0))
  let e1 = add3(mul3(calc.cos(ps), eN), mul3(calc.sin(ps), u))
  let Q(v) = P3(v, s: s)
  // 空間の軸
  for (a, nm) in (((1.45, 0, 0), [$x$]), ((0, 1.45, 0), [$y$]), ((0, 0, 1.45), [$z$])) {
    line(Q((0, 0, 0)), Q(a), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content(Q(mul3(1.1, a)), lab(size: 8pt, fill: c.sub, nm))
  }
  // 水平な面の円と、物体の赤道の円（e3 に垂直な面）
  line(..range(0, 73).map(i => Q((calc.cos(5deg * i), calc.sin(5deg * i), 0))), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  line(..range(0, 73).map(i => Q(add3(mul3(calc.cos(5deg * i), eN), mul3(calc.sin(5deg * i), u)))), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  // ベクトル
  arr(Q((0, 0, 0)), Q(mul3(1.4, eN)), color: c.green, w: 1.1pt)
  content(Q(mul3(1.6, eN)), lab(size: 8pt, fill: c.green)[$bold(e)_upright(N)$])
  arr(Q((0, 0, 0)), Q(mul3(1.35, e3)), color: c.blue, w: 1.1pt)
  content(Q(mul3(1.52, e3)), lab(size: 8pt, fill: c.blue)[$bold(e)_3$])
  arr(Q((0, 0, 0)), Q(mul3(1.2, e1)), color: c.orange, w: 1.1pt)
  content(Q(mul3(1.36, e1)), lab(size: 8pt, fill: c.orange)[$bold(e)_1$])
  // 角の弧
  let slerp(a, b, r, ang, n: 24) = range(0, n + 1).map(i => {
    let tt = ang * i / n
    // a と、a に垂直で b の側の単位ベクトル w で回す
    let d = a.at(0) * b.at(0) + a.at(1) * b.at(1) + a.at(2) * b.at(2)
    let w = add3(b, mul3(-d, a))
    let wn = calc.sqrt(w.at(0) * w.at(0) + w.at(1) * w.at(1) + w.at(2) * w.at(2))
    let w1 = mul3(1 / wn, w)
    Q(mul3(r, add3(mul3(calc.cos(tt), a), mul3(calc.sin(tt), w1))))
  })
  line(..slerp((1, 0, 0), eN, 0.5, ph), stroke: (paint: c.green, thickness: 0.7pt))
  content(Q(mul3(1.5, (calc.cos(ph / 2), calc.sin(ph / 2), 0))), lab(size: 8pt, fill: c.green)[$phi$])
  line(..slerp((0, 0, 1), e3, 0.55, th), stroke: (paint: c.blue, thickness: 0.7pt))
  let mid3 = add3((0, 0, 1), e3)
  content(Q(mul3(0.42, mid3)), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$theta$])
  line(..slerp(eN, e1, 0.72, ps), stroke: (paint: c.orange, thickness: 0.7pt))
  let mid1 = add3(mul3(calc.cos(ps / 2), eN), mul3(calc.sin(ps / 2), u))
  content(Q(mul3(0.5, mid1)), lab(size: 8pt, fill: c.orange)[$psi$])
})

#opener(no: 6, title: [オイラー角], subtitle: [剛体の向きを3つの角で表し、角速度をその時間微分で書く])

#goals(time: [80〜100分],
  [剛体の向きが3つの量で決まることを、回転行列の条件から数えられる],
  [#strong[オイラー角] $(phi, theta, psi)$ で回転行列を作り、物体に固定した軸の向きを計算できる],
  [角速度ベクトルを、オイラー角の時間微分で書き、物体に固定した軸での成分を求められる],
)

#prereq[第8巻第2・8節（回転行列、直交行列）、第12巻第1節（自由度）、第7巻第3節（角速度ベクトル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

こまや人工衛星のように、形の変わらない物体（剛体）が自由に回るとき、その運動をラグランジアンで調べるには、物体の向きを表す一般化座標が必要です。

物体の中の1点の位置は3つの座標で決まりますが、向きはどう表せばよいでしょうか。

向きを表すのに、角を3つ使う方法がいちばんよく使われます。ただし、第7巻第3節の深追い注意で予告したように、回転の角は、ベクトルのようには足し合わせられません。

回す順序を入れかえると、結果が変わるからです。この節では、まず回転の順序の大切さを確かめ、そのうえで、物体の向きを3つの角（オイラー角）で表し、回る物体の角速度をその時間微分で書きます。

第12巻第1節で予告した、剛体の向きの一般化座標です。

#recall(src: [第8巻第2・8節、第12巻第1節、第7巻第3節])[
  - 回転行列と直交行列（第8巻第2・8節）：平面のベクトルを角 $alpha$ だけ反時計回りに回す行列は、1行目が $(cos alpha, -sin alpha)$、2行目が $(sin alpha, cos alpha)$ です。$Q^upright(T) Q = I$（単位行列）を満たす行列を直交行列と呼び、その列は大きさ1でたがいに垂直です。直交行列は長さと角を変えず、$det Q = plus.minus 1$ です。行列の積の転置は $(A B)^upright(T) = B^upright(T) A^upright(T)$ です。
  - 自由度（第12巻第1節）：系の配置を決めるのに必要な、たがいに独立な量の数を自由度と呼びます。座標の数から、拘束の条件の数を引いて数えます。
  - 角速度ベクトル（第7巻第3節）：軸の向きをもち、大きさが角速度に等しいベクトル $bold(omega)$ です。軸の上の点 O から測った位置 $bold(r)$ の点は、速度 $bold(v) = bold(omega) times bold(r)$ で動きます。
]

#part[向きを決める量の数]

#step(1, [物体に固定した3本の軸])[
  剛体の1点 O を止めて、O のまわりの向きだけを考えます。物体に固定した、たがいに垂直な3つの単位ベクトル $bold(e)_1$、$bold(e)_2$、$bold(e)_3$ を選びます（右手系で、$bold(e)_3 = bold(e)_1 times bold(e)_2$）。

  物体の点は、物体といっしょに動く軸で測った、時刻によらない座標 $(a_1, a_2, a_3)$ をもち、空間での位置は
  $ bold(r) = a_1 bold(e)_1 + a_2 bold(e)_2 + a_3 bold(e)_3 = R bold(a) $
  です。ここで $R$ は、$bold(e)_1$、$bold(e)_2$、$bold(e)_3$ を空間の軸 $x$、$y$、$z$ での成分で書いて、列に並べた3行3列の行列です。

  物体の向きを決めることは、この行列 $R$ を決めることです。
]

#step(2, [9つの数に、6つの条件])[
  $R$ の成分は9つです。ところが、列が大きさ1でたがいに垂直なので、$R^upright(T) R = I$ で、次の6つの条件がつきます。
  - 大きさが1：$bold(e)_1 dot bold(e)_1 = bold(e)_2 dot bold(e)_2 = bold(e)_3 dot bold(e)_3 = 1$ の3つ
  - たがいに垂直：$bold(e)_1 dot bold(e)_2 = bold(e)_2 dot bold(e)_3 = bold(e)_3 dot bold(e)_1 = 0$ の3つ
  自由に選べるのは $9 - 6 = 3$ つで、#strong[剛体の向きの自由度は3]です。O の位置の3つと合わせると、空間を動く剛体の自由度は6です。

  また、右手系なので、$det R = bold(e)_1 dot (bold(e)_2 times bold(e)_3) = 1$ です（列を並べた行列の行列式はスカラー三重積で、$bold(e)_2 times bold(e)_3 = bold(e)_1$ だからです）。$R^upright(T) R = I$ から $det R = plus.minus 1$ はすでに出るので、この条件は符号を選ぶだけで、自由に選べる量の数は減りません。
]

#definition(title: [定義　3次元の回転行列])[
  $R^upright(T) R = I$ と $det R = 1$ を満たす3行3列の実数の行列を、3次元の#strong[回転行列]と呼びます。$z$ 軸のまわりに角 $alpha$ だけ回す行列と、$x$ 軸のまわりに角 $alpha$ だけ回す行列は、次の形です（軸の向きの成分は変わりません）。
  $ R_z (alpha) = mat(cos alpha, -sin alpha, 0; sin alpha, cos alpha, 0; 0, 0, 1), quad R_x (alpha) = mat(1, 0, 0; 0, cos alpha, -sin alpha; 0, sin alpha, cos alpha) $
]

#step(3, [回す順序で、結果が変わる])[
  上向きの矢印 $bold(e)_z = (0, 0, 1)$ を、2通りの順序で回します（図6.1）。$R_x (90 degree)$ は $(0, 0, 1)$ を $(0, -1, 0)$ に、$R_z (90 degree)$ は $(x, y, z)$ を $(-y, x, z)$ に移します。

  先に $x$ 軸のまわりに、次に $z$ 軸のまわりに回す場合（上の段）と、逆の順に回す場合（下の段）で、矢印は次のように移ります。
  $ "上の段:" & (0, 0, 1) -> (0, -1, 0) -> (1, 0, 0) \
  "下の段:" & (0, 0, 1) -> (0, 0, 1) -> (0, -1, 0) $
  最後の向きが違います。行列で書くと $R_z (90 degree) R_x (90 degree) != R_x (90 degree) R_z (90 degree)$ で、回転の積は順序を入れかえられません。#strong[回転の角は、ベクトルのように足せません]。

  ところが、小さな角 $epsilon_1$、$epsilon_2$ の回転では事情が違います。$cos epsilon approx 1$、$sin epsilon approx epsilon$ とすると、$R_z (epsilon_1) bold(r) approx bold(r) + epsilon_1 bold(e)_z times bold(r)$、$R_x (epsilon_2) bold(r) approx bold(r) + epsilon_2 bold(e)_x times bold(r)$ です（第2節ステップ5）。2つを続けて行うと、どちらの順序でも
  $ bold(r) -> bold(r) + (epsilon_1 bold(e)_z + epsilon_2 bold(e)_x) times bold(r) $
  で、違いは $epsilon_1 epsilon_2$ の2次の項だけです。#strong[小さな回転は、軸の向きに大きさ（角）をもつベクトルとして足せます]。

  角速度ベクトルを足し合わせてよいのは、このためです。
]

#zu("6.1", fig61, [上向きの矢印（赤）を、上の段では $x$ 軸、$z$ 軸の順に、下の段では $z$ 軸、$x$ 軸の順に、それぞれ $90 degree$ ずつ回す。最後の向きは、上の段では $x$ の向き、下の段では $-y$ の向きで、違う。])

#part[オイラー角]

#step(4, [3つの回転を組み合わせる])[
  物体の軸 $bold(e)_1$、$bold(e)_2$、$bold(e)_3$ を、はじめ空間の軸 $x$、$y$、$z$ にそろえておきます。そこから、空間に固定した軸のまわりに、次の順で回します。
  + $z$ 軸のまわりに角 $psi$（プサイ）：$bold(e)_3$ は $z$ 軸と重なっているので、物体が自分の軸のまわりに回ります。
  + $x$ 軸のまわりに角 $theta$：物体の軸 $bold(e)_3$ が、$z$ 軸から角 $theta$ だけ傾きます。
  + $z$ 軸のまわりに角 $phi$：傾いた物体を、鉛直な $z$ 軸のまわりに回します。
  あとで行う回転ほど左にかけるので、全体の回転行列は
  $ R = R_z (phi) R_x (theta) R_z (psi) $
  です。物体の軸 $bold(e)_3$ は、$R$ の3列目（$R bold(e)_z$）で、$R_z (psi)$ は $bold(e)_z$ を変えないので
  $ bold(e)_3 = R_z (phi) R_x (theta) bold(e)_z = R_z (phi) vec(0, -sin theta, cos theta) = vec(sin phi sin theta, -cos phi sin theta, cos theta) $
  です。$bold(e)_3$ と $z$ 軸のなす角は $theta$ です。
]

#step(5, [3つの角の意味])[
  2番めの回転の軸（$x$ 軸）を、3番めの回転で回すと、水平な面の中の次の向きになります。
  $ bold(e)_upright(N) = R_z (phi) bold(e)_x = (cos phi, sin phi, 0) $
  この向きを、#strong[節線]（line of nodes）の向きと呼びます。$bold(e)_3$ との内積をとると
  $ bold(e)_upright(N) dot bold(e)_3 = cos phi sin phi sin theta - sin phi cos phi sin theta = 0 $
  なので、$bold(e)_upright(N)$ は $z$ 軸にも $bold(e)_3$ にも垂直で、水平な面と、$bold(e)_3$ に垂直な面が交わる直線の向きです。3つの角の意味は、次のとおりです（図6.2）。
  - $phi$：水平な面の中で、$x$ 軸から節線 $bold(e)_upright(N)$ まで測った角。物体の軸が、鉛直な軸のまわりのどの向きに傾いているかを表します。
  - $theta$：$z$ 軸から物体の軸 $bold(e)_3$ まで測った傾きの角。
  - $psi$：$bold(e)_3$ に垂直な面の中で、節線 $bold(e)_upright(N)$ から物体の軸 $bold(e)_1$ まで測った角。物体が自分の軸のまわりにどれだけ回っているかを表します。
  実際、$bold(e)_1 = R bold(e)_x$ と $bold(e)_upright(N) = R_z (phi) bold(e)_x$ の内積は、$R_z (phi)$ が内積を変えないことから
  $ bold(e)_upright(N) dot bold(e)_1 = bold(e)_x dot R_x (theta) R_z (psi) bold(e)_x = bold(e)_x dot vec(cos psi, sin psi cos theta, sin psi sin theta) = cos psi $
  です。
]

#zu("6.2", fig62, [オイラー角。空間の軸（灰）と、水平な面の円（灰の破線）。節線 $bold(e)_upright(N)$（緑）は水平な面の中で $x$ 軸から角 $phi$、物体の軸 $bold(e)_3$（青）は $z$ 軸から角 $theta$ 傾き、物体の軸 $bold(e)_1$（橙）は、$bold(e)_3$ に垂直な面（青の点線の円）の中で、節線から角 $psi$ の向き。])

#definition(title: [定義　オイラー角])[
  剛体の向きを、回転行列 $R = R_z (phi) R_x (theta) R_z (psi)$ で表すときの3つの角 $(phi, theta, psi)$ を、#strong[オイラー角]（Euler angles）と呼びます（$0 <= theta <= pi$、$phi$ と $psi$ は $0$ から $2 pi$ まで）。

  $theta$ は物体の軸の傾き、$phi$ は節線の向き、$psi$ は物体の自分の軸のまわりの回転を表します。
]

#misread[
  「どんな向きでも、オイラー角はただ1通りに決まる」は誤りです。$theta = 0$ のときは、$R = R_z (phi) R_z (psi) = R_z (phi + psi)$ で、和 $phi + psi$ しか決まりません。

  地球の北極では、経度が決まらないのと同じです。$theta$ が0や $pi$ に近い運動をオイラー角で書くと、$phi$ と $psi$ が急に大きく変わり、計算がうまくいかなくなります。
]

#part[角速度をオイラー角で書く]

#step(6, [3つの角の変化は、3つの小さな回転])[
  短い時間 $dif t$ のあいだに、角が $dif phi = dot(phi) dif t$、$dif theta = dot(theta) dif t$、$dif psi = dot(psi) dif t$ だけ変わるとします。1つずつ変えた場合を調べます。
  - $phi$ だけ：$R_z (phi + dif phi) R_x (theta) R_z (psi) = R_z (dif phi) R$ なので、物体全体が $z$ 軸のまわりに $dif phi$ 回ります。
  - $theta$ だけ：$R_z (phi) R_x (theta + dif theta) R_z (psi) = [R_z (phi) R_x (dif theta) R_z (-phi)] R$ です。かっこの中は、節線 $bold(e)_upright(N)$ を $R_z (-phi)$ で $x$ 軸に戻し、$x$ 軸のまわりに $dif theta$ 回し、$R_z (phi)$ で戻す操作なので、節線のまわりの $dif theta$ の回転です。
  - $psi$ だけ：$R R_z (dif psi) = [R R_z (dif psi) R^upright(T)] R$ で、同じ考え方で、かっこの中は、$R bold(e)_z = bold(e)_3$ のまわりの $dif psi$ の回転です。
  3つを同時に変えると、3つの式をつなげて
  $ R_z (phi + dif phi) R_x (theta + dif theta) R_z (psi + dif psi) = R_z (dif phi) [R_z (phi) R_x (dif theta) R_z (-phi)] [R R_z (dif psi) R^upright(T)] R $
  で、3つの小さな回転を続けたものです。$dif t$ の1次では、これは3つの回転のベクトルの和の回転です（ステップ3）。$dif t$ で割ると、物体の角速度ベクトルは
  $ bold(omega) = dot(phi) bold(e)_z + dot(theta) bold(e)_upright(N) + dot(psi) bold(e)_3 $
  です。3つの向き $bold(e)_z$、$bold(e)_upright(N)$、$bold(e)_3$ は、たがいに垂直とは限りません（$bold(e)_z$ と $bold(e)_3$ のなす角は $theta$）。
]

#step(7, [物体に固定した軸での成分])[
  回る物体の運動を調べるときは、$bold(omega)$ を物体に固定した軸 $bold(e)_1$、$bold(e)_2$、$bold(e)_3$ の成分 $omega_i = bold(omega) dot bold(e)_i$ で書くと便利です。

  $bold(e)_i$ は $R$ の $i$ 列目なので、ベクトル $bold(b)$ と $bold(e)_i$ の内積は $R^upright(T) bold(b)$ の $i$ 番めの成分です。

  $R^upright(T) = R_z (-psi) R_x (-theta) R_z (-phi)$（積の転置は順序が逆になり、回転の転置は逆向きの回転）なので
  $ R^upright(T) bold(e)_z = R_z (-psi) vec(0, sin theta, cos theta) = vec(sin theta sin psi, sin theta cos psi, cos theta), quad R^upright(T) bold(e)_upright(N) = R_z (-psi) bold(e)_x = vec(cos psi, -sin psi, 0) $
  です。ここで、$R_z (-phi)$ は $bold(e)_z$ を変えず、$bold(e)_upright(N)$ を $bold(e)_x$ に戻すこと、$R_x (-theta)$ は $bold(e)_x$ を変えないことを使いました。

  $R^upright(T) bold(e)_3 = (0, 0, 1)$ と合わせて、ステップ6の $bold(omega)$ の成分は次のとおりです。
]

#theorem(title: [オイラー角による角速度])[
  オイラー角 $(phi, theta, psi)$ で向きを表した物体の角速度ベクトルの、物体に固定した軸での成分は
  $ omega_1 = dot(phi) sin theta sin psi + dot(theta) cos psi, quad omega_2 = dot(phi) sin theta cos psi - dot(theta) sin psi, quad omega_3 = dot(phi) cos theta + dot(psi) $
  です。とくに、$omega_1^2 + omega_2^2 = dot(phi)^2 sin^2 theta + dot(theta)^2$ です。
]

#readeq[
  - #strong[意味]：$omega_3$ は、自分の軸のまわりの回転 $dot(psi)$ に、鉛直な軸のまわりの回転 $dot(phi)$ の $bold(e)_3$ の向きの成分 $dot(phi) cos theta$ を足したものです。
  - #strong[符号]：どの角も、その軸の向きに右ねじを回す向きを正にとっています。
  - #strong[単位]：角の時間微分なので、どれも rad/s です。
  - #strong[確かめ]：$dot(phi) = dot(theta) = 0$ なら、$bold(omega) = dot(psi) bold(e)_3$ で、物体は自分の軸のまわりに回るだけです。$omega_1^2 + omega_2^2$ の式は、$omega_1$ と $omega_2$ を2乗して足すと、$dot(phi) dot(theta)$ を含む項が打ち消し合い、$sin^2 psi + cos^2 psi = 1$ を使うと出てきます。
]

#stuck[
  #qa(
    [ステップ4の3つの回転は、空間に固定した軸のまわりでした。物体といっしょに動く軸のまわりではないのですか。],
    [同じ回転行列を、物体といっしょに動く軸で説明することもできます。$z$ 軸のまわりに $phi$ 回して節線を作り、次に節線のまわりに $theta$ 回し、最後に物体の軸 $bold(e)_3$ のまわりに $psi$ 回す、という順です。ステップ6の3つの小さな回転の軸 $bold(e)_z$、$bold(e)_upright(N)$、$bold(e)_3$ は、ちょうどこの3つの軸です。この節では、計算の確かめやすい、空間に固定した軸の説明を使いました。],
  )
]

#summary[剛体の向きは、回転行列 $R = R_z (phi) R_x (theta) R_z (psi)$ の3つのオイラー角で決まります。\ 角速度は $bold(omega) = dot(phi) bold(e)_z + dot(theta) bold(e)_upright(N) + dot(psi) bold(e)_3$ で、物体の軸の成分で書けます。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　平面の中で1点を止めて回る剛体の向きを、物体に固定した、たがいに垂直な2つの単位ベクトルを列に並べた2行2列の行列 $R$ で表します。$R$ の成分の数と、$R^upright(T) R = I$ が与える条件の数から、向きの自由度を求めなさい。],
    [(2)　オイラー角は $R=R_z (phi) R_x (theta) R_z (psi)$ の約束とします。$(phi,theta,psi)=(90 degree,90 degree,0)$ のとき、回転行列 $R$ を計算し、物体の軸 $bold(e)_1$、$bold(e)_2$、$bold(e)_3$ がそれぞれ空間のどの向きを向くかを答えなさい。],
    [(3)　角を指定せず $R$ の3列目を計算し、その式からも (2) の $bold(e)_3$ を確かめなさい。],
  )
]

#exercise("s6.2", [6.2])[
  オイラー角は $R=R_z (phi) R_x (theta) R_z (psi)$ とします。こまの軸が、傾き $theta = theta_0$ を保ったまま、鉛直な軸のまわりを一定の角速度 $dot(phi) = Omega$ で回り、こまは自分の軸のまわりに、角 $psi$ が一定の割合 $dot(psi) = s$ で増えるように回っています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　角速度の、物体に固定した軸での成分 $omega_1$、$omega_2$、$omega_3$ を求めなさい。],
    [(2)　$|bold(omega)|^2$ を求め、時刻によらないことを示しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  オイラー角を $R=R_z (phi) R_x (theta) R_z (psi)$ で定めます。$theta$ が0になる瞬間を考え、$dot(theta)$ は0と決めずに扱います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　三角関数の加法定理を使って、$R_z (phi) R_z (psi) = R_z (phi + psi)$ を示しなさい。],
    [(2)　$theta = 0$ のとき、定理の $omega_1$、$omega_2$、$omega_3$ を書き、$dot(phi)$ と $dot(psi)$ が和 $dot(phi) + dot(psi)$ としてしか現れないことを確かめなさい。],
  )
]

#deepdive[
  オイラー角の決め方には、ここで使った $z$-$x$-$z$ の順のほかに、$z$-$y$-$z$ の順や、飛行機の向きを表す「ヨー・ピッチ・ロール」（3つの違う軸のまわりの回転）など、いろいろな流儀があります。

  どれも、ある向きで角がただ1通りに決まらなくなります。宇宙機の姿勢の計算などでは、これを避けるため、4つの数で回転を表す四元数（quaternion）がよく使われます。

  量子力学では、回転を表す行列の性質が、角運動量の理論の土台になります（第41巻第10節「回転と角運動量」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([剛体の向きが3つの量で決まることを、回転行列の条件から数えられる], [ステップ1・2、3次元の回転行列の定義、確認問題6.1]),
  ([オイラー角で回転行列を作り、物体の軸の向きを計算できる], [ステップ3〜5、図6.1・6.2、オイラー角の定義、よくある誤解、確認問題6.1・6.3]),
  ([角速度を、オイラー角の時間微分で書き、物体の軸での成分を求められる], [ステップ6・7、定理「オイラー角による角速度」、式を読む、手が止まりやすいところ、確認問題6.2・6.3]),
)

#nextsec([第7節　慣性テンソル])[
  角速度を物体の軸の成分で書けるようになりました。次は、回る物体の角運動量と運動エネルギーを、角速度で書きます。

  第7巻では、止まった軸のまわりの回転で、慣性モーメントという1つの数を使いました。一般の回転では、角運動量が角速度と同じ向きを向くとは限らず、慣性モーメントを、3行3列の量（慣性テンソル）に広げる必要があります。
]
]
