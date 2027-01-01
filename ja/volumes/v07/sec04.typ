#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：水平な軸 O のまわりに揺れる物体（O は物体の中の点）。重心 G は O から距離 d、O と G を結ぶ線分は鉛直から角 θ
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 22deg
  let d = 1.15
  let G = (d * calc.sin(th), -d * calc.cos(th))
  // 物体（G を中心とする一様な楕円板。長い軸は OG の向き）
  let pts = range(0, 73).map(i => {
    let a = 360deg * i / 72
    let u = 0.8 * calc.cos(a)
    let v = 1.6 * calc.sin(a)
    (G.at(0) + u * calc.cos(th) + v * calc.sin(th), G.at(1) + u * calc.sin(th) - v * calc.cos(th))
  })
  line(..pts, close: true, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  // 鉛直線
  line((0, 0.2), (0, -2.6), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 軸を支える金具（天井から O へ）
  line((-0.9, 1.0), (0.9, 1.0), stroke: (paint: c.ink, thickness: 1pt))
  for i in range(0, 8) { line((-0.8 + 0.22 * i, 1.0), (-0.65 + 0.22 * i, 1.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  line((-0.35, 1.0), (0, 0), (0.35, 1.0), stroke: (paint: c.sub, thickness: 1.2pt))
  // O と G
  line((0, 0), G, stroke: (paint: c.ink, thickness: 0.8pt))
  content((0.5 * G.at(0) + 0.1, 0.5 * G.at(1) + 0.05), anchor: "west", lab(size: 8.5pt)[$d$])
  circle((0, 0), radius: 0.08, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  content((-0.15, 0), anchor: "east", lab(size: 8pt)[O])
  circle(G, radius: 0.06, fill: c.ink, stroke: none)
  content((G.at(0) + 0.12, G.at(1) + 0.08), anchor: "south-west", lab(size: 8pt)[G])
  arc((0, 0), start: -90deg, stop: -90deg + th, radius: 0.7, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.12, -0.9), anchor: "north", lab(size: 8.5pt)[$theta$])
  arr(G, (G.at(0), G.at(1) - 1.1), color: c.red, w: 1pt)
  content((G.at(0) + 0.1, G.at(1) - 0.95), anchor: "west", lab(size: 8pt, fill: c.red)[$M g$])
})

// 図4.2：床の点 O を支点に、軸を鉛直から傾けて速く回るこま。L は軸の向き、重力のトルク N は水平で L に垂直。
// L の先は水平な円（斜めから見た楕円）の上を、上から見て反時計回りに回る（Ω は鉛直上向き）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 32deg
  let Lm = 2.6
  let k = 0.33
  let ph = -25deg
  // L の先は、高さ Lm cosθ、半径 Lm sinθ の円の上
  let h = Lm * calc.cos(th)
  let rr = Lm * calc.sin(th)
  let tip = (rr * calc.cos(ph), h + k * rr * calc.sin(ph))
  // 床
  line((-2.0, 0), (2.4, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  // 鉛直の軸と Ω
  line((0, 0), (0, h + 0.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arr((0, h + 0.75), (0, h + 1.35), color: c.green, w: 1.1pt)
  content((0.1, h + 1.2), anchor: "west", lab(size: 8.5pt, fill: c.green)[$bold(Omega)$])
  // L の先が描く円
  line(..range(0, 73).map(i => { let a = 360deg * i / 72; (rr * calc.cos(a), h + k * rr * calc.sin(a)) }), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  // こまの本体（軸の上の円板を、軸に垂直な楕円で描く）
  let ex = tip.at(0) / Lm
  let ey = (tip.at(1)) / Lm
  let gc = (0.55 * tip.at(0), 0.55 * tip.at(1))
  let nx = ey
  let ny = -ex
  line(..range(0, 73).map(i => { let a = 360deg * i / 72; let u = 0.75 * calc.cos(a); let v = 0.2 * calc.sin(a); (gc.at(0) + u * nx + v * ex, gc.at(1) + u * ny + v * ey) }), close: true, fill: c.orange-l, stroke: (paint: c.ink, thickness: 0.7pt))
  // 軸と L
  line((0, 0), (0.8 * tip.at(0), 0.8 * tip.at(1)), stroke: (paint: c.ink, thickness: 1pt))
  arr((0.8 * tip.at(0), 0.8 * tip.at(1)), tip, color: c.blue, w: 1.3pt)
  content((tip.at(0) + 0.07, tip.at(1) - 0.03), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$bold(L)$])
  // トルク N（L の先から、円の接線の向き：上から見て反時計回り）
  let tx = -rr * calc.sin(ph)
  let ty = k * rr * calc.cos(ph)
  let tn = calc.sqrt(tx * tx + ty * ty)
  arr(tip, (tip.at(0) + 0.8 * tx / tn, tip.at(1) + 0.8 * ty / tn), color: c.red, w: 1.1pt)
  content((tip.at(0) + 0.85 * tx / tn + 0.05, tip.at(1) + 0.85 * ty / tn), anchor: "west", lab(size: 8pt, fill: c.red)[$bold(N) "（水平）"$])
  // 重心と重力
  circle(gc, radius: 0.05, fill: c.ink, stroke: none)
  arr(gc, (gc.at(0), gc.at(1) - 0.9), color: c.red, w: 0.9pt)
  content((gc.at(0) + 0.08, gc.at(1) - 0.75), anchor: "west", lab(size: 8pt, fill: c.red)[$M g$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.1, -0.08), anchor: "north-east", lab(size: 8pt)[O])
  arc((0, 0), start: 90deg, stop: 90deg - th, radius: 0.7, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.18, 0.8), anchor: "south", lab(size: 8pt)[$theta$])
})

#opener(no: 4, title: [実体振り子とこま], subtitle: [大きさのある振り子と、回るこまの首振り])

#goals(time: [70〜90分],
  [#strong[実体振り子]の運動方程式を、固定軸の回転の運動方程式から書き、小さな振れの周期を求められる],
  [速く回るこまの角運動量の変わり方から、#strong[歳差運動]の角速度を導ける],
  [こまが倒れずに首を振る理由を、トルクと角運動量の向きで説明できる],
)

#prereq[第1節（固定軸の回転の運動方程式）、第3節（角速度ベクトル、固定されたベクトルの変わり方）、第4巻第3節（外積）、第5巻第4節（角運動量とトルク）、第5巻第9節（慣性モーメント、平行軸の定理）、第2巻第8節（振り子の運動方程式、小角近似）、第3巻第5・11節（振り子の周期、微小振動の近似）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3巻では、糸の先の小さなおもりの振り子を、質点として扱いました。けれども、時計の振り子やぶらんこのように、揺れる物体そのものに大きさがあると、その質量がどう分布しているかで、揺れる周期が変わります。

また、回っているこまは、傾いていても倒れず、軸がゆっくりと首を振るように回ります。止まっているこまはすぐに倒れるのに、回っているとなぜ倒れないのでしょうか。

この節では、第1節の固定軸の回転の運動方程式と、第3節の角速度ベクトルを使って、この2つの運動を調べます。

#recall(src: [第1・3節、第4巻第3節、第5巻第4・9節、第2巻第8節、第3巻第5・11節])[
  - 固定軸の回転の運動方程式（第1節）：止まった軸のまわりに回る物体の角速度 $omega$ は、軸のまわりの慣性モーメント $I$ と外力のトルクの和 $N_z$ で、$I (upright(d) omega \/ upright(d) t) = N_z$ と変わります。一様な重力のトルクは、全体の重力が重心にはたらくとしたものに等しくなります。
  - 固定されたベクトルの変わり方（第3節）：角速度ベクトル $bold(omega)$ で回る物体に固定されたベクトル $bold(A)$ は、$upright(d) bold(A) \/ upright(d) t = bold(omega) times bold(A)$ と変わります。
  - 外積（第4巻第3節）：順序を入れかえると符号が変わり、$bold(B) times bold(A) = -bold(A) times bold(B)$ です。基本ベクトルでは $bold(e)_x times bold(e)_y = bold(e)_z$、$bold(e)_y times bold(e)_z = bold(e)_x$、$bold(e)_z times bold(e)_x = bold(e)_y$ です。
  - 角運動量とトルク（第5巻第4節）：止まっている点のまわりの角運動量は、その点のまわりの外力のトルクの和で $upright(d) bold(L) \/ upright(d) t = bold(N)$ と変わります。
  - 平行軸の定理（第5巻第9節）：重心から距離 $d$ の平行な軸のまわりの慣性モーメントは $I = I_upright(G) + M d^2$ です。
  - 振り子（第2巻第8節、第3巻第5節）：長さ $ell$ の振り子は $theta'' = -(g \/ ell) sin theta$ にしたがいます。小角近似 $sin theta approx theta$ で $theta'' = -(g \/ ell) theta$ になり、周期は $2 pi sqrt(ell \/ g)$ です。
  - 微小振動の近似（第3巻第11節）：平衡点の近くで $x'' = -omega^2 x$ の形に近似できれば、$x$ は角振動数 $omega$、周期 $2 pi \/ omega$ で単振動します。
]

#part[実体振り子]

#step(1, [揺れる物体の運動方程式])[
  大きさのある物体を、重心 G からずれた点 O を通る水平な軸で支え、軸のまわりに揺らします（図4.1）。

  O から G までの距離を $d$、O と G を結ぶ線分が鉛直と作る角を $theta$ とします。重力のトルクは、重力 $M g$ が G にはたらくとしたものに等しく、作用線と軸の距離は $d sin theta$ です。

  トルクは $theta$ を小さくする向きにはたらくので、軸のまわりの慣性モーメントを $I_upright(O)$ とすると、固定軸の回転の運動方程式は
  $ I_upright(O) (dif^2 theta) / (dif t^2) = -M g d sin theta $
  です。軸が物体を支える力は、軸の上にはたらくので、軸のまわりのトルクをもちません。
]

#zu("4.1", fig41, [点 O を通る水平な軸のまわりに揺れる物体。重心 G は O から距離 $d$ にあり、重力 $M g$（赤）が、角 $theta$ を小さくする向きのトルク $M g d sin theta$ をおよぼす。])

#step(2, [小さな振れの周期])[
  振れが小さいときは $sin theta approx theta$ なので
  $ (dif^2 theta) / (dif t^2) = -(M g d) / I_upright(O) theta $
  で、角振動数 $omega = sqrt(M g d \/ I_upright(O))$ の単振動です（この $omega$ は振動の速さを決める定数で、物体の角速度 $upright(d) theta \/ upright(d) t$ とは別のものです）。

  周期は、平行軸の定理 $I_upright(O) = I_upright(G) + M d^2$ を使って
  $ T = 2 pi sqrt(I_upright(O) / (M g d)) = 2 pi sqrt((I_upright(G) + M d^2) / (M g d)) $
  です。
]

#definition(title: [定義　実体振り子])[
  大きさのある物体を、重心からずれた点を通る水平な軸で支え、重力で揺らすものを、#strong[実体振り子]（physical pendulum）と呼びます。

  小さな振れの周期は $T = 2 pi sqrt(I_upright(O) \/ (M g d))$ です。
]

#readeq[
  - #strong[意味]：実体振り子は、長さが $I_upright(O) \/ (M d)$ の振り子と同じ周期で揺れます。軸のまわりの慣性モーメントが大きいほど、長い振り子のようにゆっくり揺れます。
  - #strong[符号]：運動方程式の右辺の負の符号は、重力のトルクが、いつも鉛直の位置へ引き戻す向きにはたらくことを表します。
  - #strong[単位]：$I_upright(O) \/ (M g d)$ は $"kg" dot "m"^2 \/ ("kg" dot "m/s"^2 dot "m") = "s"^2$ で、$T$ は s です。
  - #strong[確かめ]：質量がすべて G に集まっている（$I_upright(G) = 0$）とすると、$T = 2 pi sqrt(d \/ g)$ で、長さ $d$ の振り子の周期に戻ります。
]

#example("read-11",title: [端で支えた棒の振り子])[
  長さ $L$、質量 $M$ の一様な細い棒の一端を、水平な軸で支えて揺らします。$d = L \/ 2$、$I_upright(O) = (1 \/ 3) M L^2$ なので
  $ T = 2 pi sqrt((M L^2 \/ 3) / (M g L \/ 2)) = 2 pi sqrt((2 L) / (3 g)) $
  で、長さ $2 L \/ 3$ の振り子と同じ周期です。$L = 1.0$~m なら $T approx 1.64$~s で、長さ 1.0 m の振り子（2.01 s）より短い周期で揺れます。

  棒の軸に近い部分は、短い振り子として速く揺れようとし、棒はひとかたまりで揺れるので、全体として、先に全部の質量を集めた振り子より速く揺れます。
]

#part[こまの歳差運動]

#step(3, [速く回るこまの角運動量])[
  軸について対称なこまが、床の上の点 O を支点にして（先はすべらないとします）、軸が鉛直から角 $theta$ だけ傾いたまま、軸のまわりに速く回っています（図4.2）。

  軸の向きの単位ベクトルを $bold(e)$（O から重心へ向かう向き）、軸のまわりの慣性モーメントを $I_3$、軸のまわりに回る角速度を $omega_s$ とします。

  軸のまわりの回転だけなら、軸をはさんで向かい合う2つの小さな部分は、O からの位置が $z bold(e) + s bold(n)$ と $z bold(e) - s bold(n)$（$bold(n)$ は軸に垂直な単位ベクトル）で、速度が逆向きです。

  そのため、2つの部分の角運動量の和では、$z bold(e)$ と速度の外積（軸に垂直な成分）が打ち消し合い、軸の向きの成分だけが残ります。

  O のまわりの角運動量は軸の向きで、$bold(L) = I_3 omega_s bold(e)$ です。実際には、軸そのものもゆっくり動くので、そのぶんの角運動量も加わります。

  けれども、こまが十分に速く回っていて、軸の動きがゆっくりなら、その分は $I_3 omega_s$ に比べてずっと小さく、$bold(L) approx I_3 omega_s bold(e)$ とみなせます（軸の動きで加わる角運動量は、軸の動く角速度に、O を通り軸に垂直な軸のまわりの慣性モーメントや $I_3$ をかけたくらいの大きさです）。この節では、この近似で考えます。
]

#step(4, [重力のトルクが軸の向きを回す])[
  床が支点 O でこまを押す力は O にはたらくので、O のまわりのトルクをもちません。重力は重心 $d bold(e)$ にはたらくので、鉛直上向きの単位ベクトルを $bold(e)_z$ とすると、トルクは
  $ bold(N) = d bold(e) times (-M g bold(e)_z) = M g d space bold(e)_z times bold(e) $
  です。$bold(N)$ は $bold(e)_z$ にも $bold(e)$ にも垂直なので、水平で、角運動量に垂直です。$upright(d) bold(L) \/ upright(d) t = bold(N)$ に $bold(L) = I_3 omega_s bold(e)$ を入れると
  $ I_3 (dif omega_s) / (dif t) bold(e) + I_3 omega_s (dif bold(e)) / (dif t) = M g d space bold(e)_z times bold(e) $
  です。$bold(e) dot bold(e) = 1$ を微分すると $2 bold(e) dot (upright(d) bold(e) \/ upright(d) t) = 0$ なので、$upright(d) bold(e) \/ upright(d) t$ は $bold(e)$ に垂直です。右辺も $bold(e)$ に垂直なので、両辺の $bold(e)$ の向きの成分を比べると $upright(d) omega_s \/ upright(d) t = 0$ で、回る速さ $omega_s$ は変わりません。残りを比べると
  $ (dif bold(e)) / (dif t) = bold(Omega) times bold(e), quad bold(Omega) = (M g d) / (I_3 omega_s) bold(e)_z $
  です。右辺は $bold(e)_z$ に垂直なので、$bold(e)$ の鉛直な成分 $cos theta$ は変わらず、傾き $theta$ は一定です。水平な成分の向きを角 $phi$ で表し、$bold(e) = (sin theta cos phi, sin theta sin phi, cos theta)$ と書きます。

  $theta$ は一定なので、左辺は $sin theta (upright(d) phi \/ upright(d) t) (-sin phi, cos phi, 0)$ です。右辺は
  $ Omega bold(e)_z times bold(e) = Omega sin theta (-sin phi, cos phi, 0) $
  なので、比べると $upright(d) phi \/ upright(d) t = Omega$ です。こまの軸は、傾き $theta$ を保ったまま、鉛直な軸のまわりを角速度 $Omega$ で回ります。

  第3節の言葉では、$bold(e)$ は、角速度ベクトル $bold(Omega)$ で回る物体に固定されたベクトルと同じように変わります。
]

#definition(title: [定義　歳差運動])[
  回る物体の軸が、トルクを受けて、別の軸のまわりにゆっくり回る運動を、#strong[歳差運動]（precession）と呼びます。

  速く回るこまの歳差運動の角速度の大きさは、$Omega = M g d \/ (I_3 omega_s)$ です。
]

#zu("4.2", fig42, [床の点 O を支点に、傾いて速く回るこま。角運動量 $bold(L)$（青）は軸の向き、重力のトルク $bold(N)$（赤）は水平で $bold(L)$ に垂直なので、$bold(L)$ の先は水平な円（破線）の上を回る。軸は、鉛直な $bold(Omega)$（緑）のまわりに歳差運動をする。])

#readeq[
  - #strong[意味]：こまが速く回るほど（$omega_s$ が大きいほど）、歳差運動はゆっくりになります。トルクで変わる角運動量の量は同じでも、もとの角運動量が大きいほど、向きの変わる角は小さいからです。
  - #strong[符号]：$bold(Omega)$ は $bold(e)_z$ の向きなので、上から見て、$bold(L)$ の先は反時計回りに回ります。こまを逆向きに回すと、$bold(L)$ も逆向きになり、歳差運動も逆向きになります。
  - #strong[単位]：$M g d$ は $"N" dot "m" = "kg" dot "m"^2"/s"^2$、$I_3 omega_s$ は $"kg" dot "m"^2"/s"$ なので、$Omega$ の単位は 1/s で、角速度の単位 rad/s と同じです（rad は単位のない数です）。
  - #strong[確かめ]：重心で支える（$d = 0$）と $Omega = 0$ で、トルクがないので角運動量は変わらず、軸は向きを変えません。また、$Omega$ には傾き $theta$ が入っていません。トルクの大きさ $M g d sin theta$ も、$bold(L)$ の水平な成分の大きさ $I_3 omega_s sin theta$ も、同じように $sin theta$ に比例するからです。
]

#example("read-12",title: [おもちゃのこま])[
  質量 $M = 0.10$~kg、支点から重心までの距離 $d = 0.040$~m、軸のまわりの慣性モーメント $I_3 = 5.0 times 10^(-5) "kg" dot "m"^2$ のこまを、1秒に 30 回転（$omega_s = 2 pi times 30 approx 188$~rad/s）で回します。歳差運動の角速度は
  $ Omega = (0.10 times 9.8 times 0.040) / (5.0 times 10^(-5) times 188) approx 4.2 "rad/s" $
  で、軸は約 1.5 s で1周します。$Omega$ は $omega_s$ の約 $1 \/ 45$ で、こまが十分に速く回っているという近似が成り立っています。

  摩擦で回転が遅くなると、$Omega$ は大きくなっていき、近似が成り立たなくなると、こまは倒れます。
]

#misread[
  「回っているこまが倒れないのは、回転によって重力が打ち消されるから」は誤りです。重力は回っているこまにもはたらき、そのトルクも変わりません。

  トルクは、角運動量を、トルクの向き（水平で、角運動量に垂直な向き）に変えます。そのため、軸は下に倒れるのではなく、横に回ります。

  回っていないこまは角運動量が0なので、トルクがそのまま倒れる向きの回転を生みます。
]

#stuck[
  #qa(
    [トルクは重力から生まれるのに、なぜ軸は下ではなく横へ動くのですか。],
    [$upright(d) bold(L) = bold(N) upright(d) t$ なので、短い時間に角運動量に加わる量は、トルクと同じ向きです。こまのトルクは水平で、$bold(L)$ に垂直なので、$bold(L)$ の先は水平に、$bold(L)$ に垂直な向きへ少しずつ動きます。$bold(L)$ は軸の向きなので、軸も水平に回ります。等速円運動で、速度に垂直な力が、速さを変えずに速度の向きだけを変えるのと同じで、角運動量に垂直なトルクは、角運動量の大きさを変えずに向きだけを変えます。],
  )
]

#summary[実体振り子の小さな振れの周期は $T = 2 pi sqrt(I_upright(O) \/ (M g d))$ です。\ 速く回るこまの軸は、角速度 $Omega = M g d \/ (I_3 omega_s)$ で歳差運動をします。]

#exercise("E4-0", [支点を遠ざけたら],kind:[例題])[
質量 $M$ の板の重心を通る水平軸のまわりで、慣性モーメントは $M a^2$ です。これと平行な支点の軸から重心までの距離を $a$ から $2a$ に変えると、小さな振れの周期は何倍ですか。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  長さ 0.90 m の一様な細い棒を水平な軸で支え、棒が軸に垂直な鉛直面の中で小さく揺れるようにします（$g = 9.8 space "m/s"^2$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　棒の一端で支えたときの周期を求めなさい。],
    [(2)　棒の端から 0.15 m の点で支えたときの周期を求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  質量 $M$、半径 $R$ の細い輪を、壁に打った細いくぎにかけ、輪の面の中で小さく揺らします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　くぎのまわりの慣性モーメントを、平行軸の定理で求めなさい。],
    [(2)　周期を求めなさい。$R = 0.20$~m のとき、何秒ですか（$g = 9.8 space "m/s"^2$）。],
  )
]

#exercise("s4.3", [4.3])[
  重心を通る軸のまわりの慣性モーメントが $I_upright(G) = M k^2$（$k$ は長さの単位をもつ定数）の物体を、重心から距離 $d$ の点で支える実体振り子にします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　重力加速度を $g$ として、小さな振れの周期を $k$、$d$、$g$ で表し、$d -> 0$ と $d -> infinity$ でそれぞれどうなるかを答えなさい。],
    [(2)　周期が最も短くなる $d$ を求めなさい。長さ $L$ の一様な細い棒（$k^2 = L^2 \/ 12$）では、それは棒のまん中からどれだけの点ですか。],
  )
]

#exercise("s4.4", [4.4])[
  自転車の車輪（質量 2.0 kg、車軸のまわりの慣性モーメント $0.10 "kg" dot "m"^2$）を 40 rad/s で回し、車軸の一端を台の上の支点にのせて、車軸を水平にします。

  支点から車輪の重心までは 0.20 m です（$g = 9.8 space "m/s"^2$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　角運動量を、車軸の向きの $I_3 omega_s$（$I_3$ は車軸のまわりの慣性モーメント、$omega_s$ は回る速さ）とします。$upright(d) bold(L) \/ upright(d) t = bold(N)$ から歳差運動の角速度を導き、その値と、車軸が1周するのにかかる時間を求めなさい。],
    [(2)　東を $x$、北を $y$、鉛直上向きを $z$ とします。支点から重心への向きが東で、車輪の角運動量も東向きのとき、支点のまわりの重力のトルクの向きを求め、歳差運動で車軸の先が動く向きを答えなさい。],
  )
]

#deepdive[
  この節では、こまが十分に速く回るという近似を使い、角運動量を軸の向きとしました。近似を使わずに解くと、軸は、歳差運動をしながら、傾き $theta$ が少し上下に揺れる運動（章動）もします（第13巻第9節「対称こま」）。

  地球の自転軸も、月と太陽の引力のトルクで、約26000年かけて歳差運動をしています。そのため、天の北極の位置が少しずつ動き、北極星も長い年月のうちに入れかわっていきます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([実体振り子の運動方程式を書き、小さな振れの周期を求められる], [ステップ1・2、図4.1、実体振り子の定義、式を読む、#study-ref("read-11")[解説例「端で支えた棒の振り子」]、確認問題4.1〜4.3]),
  ([速く回るこまの歳差運動の角速度を導ける], [ステップ3・4、歳差運動の定義、式を読む、#study-ref("read-12")[解説例「おもちゃのこま」]、確認問題4.4(1)]),
  ([こまが倒れずに首を振る理由を、トルクと角運動量の向きで説明できる], [ステップ4、図4.2、よくある誤解、手が止まりやすいところ、確認問題4.4(2)]),
)

#nextsec([第5節　ガリレイ変換と相対性])[
  ここまでは、止まった地面の立場から、回る物体の運動を調べてきました。次の節からは、立場そのものを取りかえます。

  まず、一定の速度で動く立場から見ても、運動の法則が同じ形で成り立つことを確かめます。
]
]
