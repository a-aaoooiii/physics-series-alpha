#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：軸 O（紙面に垂直）のまわりに回れる剛体の点 P に、力 F（大きさ 1.2、x 軸から 150°）をかける。
// P = (2.0, 0.6)、s = |OP| ≈ 2.09。OP に垂直な成分 F_t ≈ 0.873。作用線までの距離 d ≈ 1.52（F d = F_t s ≈ 1.82）。
// 垂線の足 H は P から作用線に沿って 1.43 の所で、F の矢の先（1.2）より先にある。直角の印は H の向こう側に描く
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P = (2.0, 0.6)
  let fa = 150deg
  let Fm = 1.2
  let F = (P.at(0) + Fm * calc.cos(fa), P.at(1) + Fm * calc.sin(fa))
  let s = calc.sqrt(P.at(0) * P.at(0) + P.at(1) * P.at(1))
  let tv = (-P.at(1) / s, P.at(0) / s)
  let Ft = 0.873
  let H = (0.7598, 1.3160)
  circle((0.4, 0.2), radius: (2.2, 1.35), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  // 作用線と、O から作用線への垂線
  let fh = (calc.cos(fa), calc.sin(fa))
  line((P.at(0) - 0.5 * fh.at(0), P.at(1) - 0.5 * fh.at(1)), (H.at(0) + 0.7 * fh.at(0), H.at(1) + 0.7 * fh.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), H, stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  // 直角の印
  let e1 = (fh.at(0) * 0.15, fh.at(1) * 0.15)
  let hn = calc.sqrt(H.at(0) * H.at(0) + H.at(1) * H.at(1))
  let e2 = (-H.at(0) / hn * 0.15, -H.at(1) / hn * 0.15)
  line((H.at(0) + e1.at(0), H.at(1) + e1.at(1)), (H.at(0) + e1.at(0) + e2.at(0), H.at(1) + e1.at(1) + e2.at(1)), (H.at(0) + e2.at(0), H.at(1) + e2.at(1)), stroke: (paint: c.red, thickness: 0.5pt))
  content((0.5 * H.at(0) - 0.08, 0.5 * H.at(1) + 0.05), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[$d$])
  // OP
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.8pt))
  content((0.5 * P.at(0) + 0.05, 0.5 * P.at(1) - 0.05), anchor: "north-west", lab(size: 8.5pt)[$s$])
  // 力と、OP に垂直な成分
  arr(P, (P.at(0) + Ft * tv.at(0), P.at(1) + Ft * tv.at(1)), color: c.blue, w: 1pt)
  content((P.at(0) + Ft * tv.at(0) + 0.08, P.at(1) + Ft * tv.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$F_t$])
  arr(P, F, color: c.orange, w: 1.2pt)
  content((F.at(0) + 0.07, F.at(1) - 0.15), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[$bold(F)$])
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  content((P.at(0) + 0.1, P.at(1) + 0.02), anchor: "south-west", lab(size: 8pt)[P])
  // 軸 O と、正の回る向き
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((-0.1, 0.1), anchor: "south-east", lab(size: 8pt)[O（軸）])
  arc((0, 0), start: 200deg, stop: 300deg, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((0.45, -0.45), anchor: "west", lab(size: 8pt)[正の向き])
})

// 図1.2：半径 R の滑車（円板、質量 M）に糸を巻き、質量 m のおもりをつるす
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.8
  line((-0.9, 1.25), (0.9, 1.25), stroke: (paint: c.ink, thickness: 1pt))
  line((0, 1.25), (0, 0), stroke: (paint: c.sub, thickness: 0.8pt))
  circle((0, 0), radius: R, fill: c.blue-l, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0.12, -0.12), anchor: "north-west", lab(size: 8pt)[$M$])
  line((0, 0), (-R * calc.cos(30deg), -R * calc.sin(30deg)), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.42, -0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$R$])
  // 糸とおもり
  line((R, 0), (R, -2.0), stroke: (paint: c.ink, thickness: 0.8pt))
  rect((R - 0.35, -2.6), (R + 0.35, -2.0), fill: c.orange-l, stroke: (paint: c.ink, thickness: 0.7pt))
  content((R, -2.3), lab(size: 8pt)[$m$])
  // おもりにはたらく力
  arr((R + 0.55, -2.3), (R + 0.55, -1.65), color: c.blue, w: 1pt)
  content((R + 0.62, -1.75), anchor: "west", lab(size: 8pt, fill: c.blue)[$T$])
  arr((R + 0.55, -2.4), (R + 0.55, -3.25), color: c.red, w: 1pt)
  content((R + 0.62, -3.15), anchor: "west", lab(size: 8pt, fill: c.red)[$m g$])
  arr((R - 0.6, -2.15), (R - 0.6, -2.75), color: c.green, w: 0.8pt)
  content((R - 0.67, -2.45), anchor: "east", lab(size: 8pt, fill: c.green)[$a$])
  // 滑車にはたらく糸の力と、回る向き
  arr((R + 0.25, -0.05), (R + 0.25, -0.7), color: c.blue, w: 1pt)
  content((R + 0.32, -0.45), anchor: "west", lab(size: 8pt, fill: c.blue)[$T$])
  arc((0, 0), start: 235deg, stop: 145deg, radius: 1.02, anchor: "origin", stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
  content((-1.12, -0.05), anchor: "east", lab(size: 8pt, fill: c.green)[$alpha$])
})

// 図1.3：なめらかな壁に立てかけたはしご（長さ L、床との角 θ）
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = (2.2, 0)
  let B = (0, 2.9)
  let G = (1.1, 1.45)
  // 壁と床
  line((0, -0.1), (0, 3.4), stroke: (paint: c.ink, thickness: 0.9pt))
  for i in range(0, 12) { line((0, 0.25 * i + 0.1), (-0.18, 0.25 * i - 0.08), stroke: (paint: c.sub, thickness: 0.4pt)) }
  line((-0.1, 0), (3.6, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  for i in range(0, 14) { line((0.25 * i + 0.1, 0), (0.25 * i - 0.08, -0.18), stroke: (paint: c.sub, thickness: 0.4pt)) }
  // はしご
  line(A, B, stroke: (paint: c.orange, thickness: 2.2pt))
  arc(A, start: 180deg, stop: 127.2deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((A.at(0) + 0.72 * calc.cos(153deg), 0.72 * calc.sin(153deg)), anchor: "center", lab(size: 8.5pt)[$theta$])
  // 力（矢の長さは力の大きさの割合に合わせる。M g と N_床を 1.2 にとると、N_壁 = f = M g/(2 tan θ) ≈ 0.455）
  arr(B, (0.455, 2.9), color: c.blue, w: 1pt)
  content((0.52, 2.9), anchor: "west", lab(size: 8pt, fill: c.blue)[$N_"壁"$])
  arr(A, (A.at(0), 1.2), color: c.blue, w: 1pt)
  content((A.at(0) + 0.08, 1.0), anchor: "west", lab(size: 8pt, fill: c.blue)[$N_"床"$])
  arr((A.at(0), 0.06), (A.at(0) - 0.455, 0.06), color: c.green, w: 1pt)
  content((A.at(0) - 0.28, -0.24), anchor: "north", lab(size: 8pt, fill: c.green)[$f$])
  arr(G, (G.at(0), G.at(1) - 1.2), color: c.red, w: 1pt)
  content((G.at(0) - 0.12, G.at(1) - 0.75), anchor: "east", lab(size: 8pt, fill: c.red)[$M g$])
  circle(G, radius: 0.05, fill: c.ink, stroke: none)
  content((G.at(0) + 0.1, G.at(1) + 0.03), anchor: "south-west", lab(size: 8pt)[G])
  content((A.at(0) + 0.1, -0.25), anchor: "north-west", lab(size: 8pt)[A])
  content((-0.25, B.at(1)), anchor: "east", lab(size: 8pt)[B])
})

#opener(no: 1, title: [固定軸のまわりの回転とつり合い], subtitle: [トルクが回り方を変える式と、物体が動き出さない条件])

#goals(time: [80〜100分],
  [#strong[固定軸の回転の運動方程式] $I (upright(d) omega \/ upright(d) t) = N_z$ を導き、決まった軸のまわりに回る物体の回り方の変化を求められる],
  [トルクのする仕事と回転の運動エネルギーを結びつけ、エネルギーの保存から角速度を求められる],
  [#strong[剛体のつり合い]の2つの条件を述べ、トルクのつり合いを都合のよい点のまわりで書いて、はたらく力を求められる],
)

#prereq[第5巻第9節（慣性モーメント、回転の運動エネルギー、軸の向きの角運動量 $L_z = I omega$）、第5巻第4節（トルク、質点系の角運動量）、第5巻第3節（重心の運動方程式）、第4巻第4節（角速度）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5巻第9節では、決まった軸のまわりに回る物体の運動エネルギーを、慣性モーメントを使って $(1 \/ 2) I omega^2$ と書きました。

けれども、そこでは物体がすでに回っているとして、回り方がどう変わるかは調べませんでした。ドアを押したり、自転車のペダルをこいだり、滑車でおもりを下ろしたりするときには、力が回り方を変えています。

この節では、決まった軸のまわりに回る物体について、トルクと角速度の変わり方を結ぶ式を導きます。

また、橋や建物やはしごのように、動かずに止まっている物体では、力とトルクがどう打ち消し合っているかを調べます。

#recall(src: [第5巻第9・4・3節、第4巻第4節])[
  - 慣性モーメント（第5巻第9節）：軸からの距離を $s$ とすると、軸のまわりの慣性モーメントは $I = integral.triple rho s^2 dif V$ です。軸のまわりに角速度 $omega$ で回る形の変わらない物体では、回転の運動エネルギーは $(1 \/ 2) I omega^2$、軸の上の点のまわりの角運動量の軸の向きの成分は $L_z = I omega$ です。
  - 質点系の角運動量（第5巻第4節）：質点どうしの力が質点を結ぶ直線に沿っているなら、止まった点 O のまわりの角運動量の和 $bold(L)$ は、O のまわりの外力のトルクの和 $bold(N)$ で $upright(d) bold(L) \/ upright(d) t = bold(N)$ と変わります。力 $bold(F)$ のトルクは $bold(r) times bold(F)$ です。
  - 重心の運動方程式（第5巻第3節）：全質量 $M$ の物体の重心は、外力の和 $bold(F)$ で $M (upright(d)^2 bold(R) \/ upright(d) t^2) = bold(F)$ と動きます。
  - 角速度（第4巻第4節）：回った角 $phi$ の変わる速さ $omega = upright(d) phi \/ upright(d) t$ です。
]

#part[固定軸のまわりの回転]

どの2点のあいだの距離も変わらない物体を、剛体（rigid body）と呼びます。第5巻第9節の「形の変わらない物体」のことです。

この節では、剛体が、空間に止まった1本の軸のまわりだけに回れる場合を考えます。軸を $z$ 軸にとり、物体が回った角を $phi$、角速度を $omega = upright(d) phi \/ upright(d) t$ とします。

#step(1, [軸の向きの角運動量の変わり方])[
  軸の上に点 O をとります。O は止まっているので、O のまわりの角運動量の和は $upright(d) bold(L) \/ upright(d) t = bold(N)$ で変わります。

  この式の $z$ 成分は $upright(d) L_z \/ upright(d) t = N_z$ です。第5巻第9節から $L_z = I omega$ で、軸が決まっていて剛体の形が変わらないので、$I$ は一定です。したがって
  $ I (dif omega) / (dif t) = N_z $
  です。
]

#step(2, [軸受けの力による回転軸まわりのトルクは0])[
  物体には、軸を支える軸受けからも力がはたらきます。この力は、軸の上の点にはたらくので、O からその点への位置ベクトル $bold(r)$ は $z$ 軸に平行です。

  $bold(r) times bold(F)$ は $bold(r)$ に垂直なので、$z$ 成分は0です。したがって、軸受けの力は、どんなに大きくても $N_z$ には入りません。$N_z$ を決めるのは、それ以外の外力だけです。
]

#theorem(title: [固定軸の回転の運動方程式])[
  止まった $z$ 軸のまわりだけに回れる剛体の角速度 $omega$ は、軸のまわりの慣性モーメント $I$ と、外力のトルクの和の $z$ 成分 $N_z$ で
  $ I (dif omega) / (dif t) = N_z $
  と変わります。これを、#strong[固定軸の回転の運動方程式]（equation of motion for rotation about a fixed axis）と呼びます。

  軸受けが軸の上でおよぼす力は、$N_z$ に入りません。
]

#readeq[
  - #strong[意味]：直線の運動方程式 $m (upright(d) v \/ upright(d) t) = F$ で、質量 $m$ が慣性モーメント $I$ に、速度 $v$ が角速度 $omega$ に、力 $F$ がトルク $N_z$ に置きかわった形です。$I$ が大きい物体ほど、同じトルクで角速度が変わりにくくなります。
  - #strong[符号]：$z$ 軸の正の向きから見て反時計回りを、$omega$ と $N_z$ の正の向きにとります。$N_z > 0$ なら、反時計回りの角速度が増えます。
  - #strong[単位]：左辺は $"kg" dot "m"^2 times "rad/s"^2$ で、rad は単位のない数なので $"kg" dot "m"^2"/s"^2 = "N" dot "m"$ です。右辺のトルクも $"N" dot "m"$ です。
  - #strong[確かめ]：質量 $m$ の小さな玉を、軸から $R$ の距離に、質量の無視できる棒でつけたとします。$I = m R^2$ で、玉に円の接線の向きの力 $F_t$ をかけると $N_z = R F_t$ なので、$m R^2 (upright(d) omega \/ upright(d) t) = R F_t$、つまり $m (upright(d) (R omega) \/ upright(d) t) = F_t$ です。玉の速さ $R omega$ の変わり方を決める、接線の向きの運動方程式そのものです。
]

#step(3, [トルクの $z$ 成分の求め方])[
  力 $bold(F)$ が、物体の点 P にはたらくとします。P の軸からの距離を $s$、$bold(F)$ のうち、軸と P を結ぶ線分に垂直で、回す向きの成分を $F_t$ とすると、$N_z = s F_t$ です（図1.1）。

  軸と P を結ぶ線分に沿った成分と、軸に平行な成分は、回すはたらきをもちません。また、力が軸に垂直な平面の中にあるときは、力の向きに引いた直線（作用線）と軸との距離 $d$ を使って、$N_z = plus.minus F d$ とも書けます（反時計回りに回そうとするとき $+$）。

  2つは同じ値で、$d$ を「うでの長さ」と呼ぶこともあります。
]

#zu("1.1", fig11, [軸 O のまわりに回れる物体の点 P に、力 $bold(F)$（橙）をかける。トルクの $z$ 成分は、OP に垂直な成分 $F_t$（青）と距離 $s$ の積 $s F_t$ で、作用線（破線）と O の距離 $d$（赤）を使った $F d$ に等しい。])

#example("read-1",title: [滑車でおもりを下ろす])[
  半径 $R$、質量 $M$ の一様な円板の滑車が、なめらかな軸のまわりに回れます。滑車に巻いた軽い糸の先に、質量 $m$ のおもりをつるし、静かにはなします（図1.2）。

  糸は滑車の上ですべらないとします。おもりの加速度を求めます。下向きを正として、おもりの加速度を $a$、糸の張力を $T$ とすると、おもりの運動方程式は
  $ m a = m g - T $
  です。滑車には、縁で糸が下向きに $T$ を引くので、回す向き（図の時計回り）を正にとると（$z$ 軸を紙面の奥向きにとったことにあたります）、$N_z = T R$ です。

  円板の慣性モーメントは $I = (1 \/ 2) M R^2$（第5巻第9節）なので、角加速度（angular acceleration）$alpha = upright(d) omega \/ upright(d) t$ を使うと、$(1 \/ 2) M R^2 alpha = T R$ です。

  糸がすべらないので、おもりの速さは滑車の縁の速さ $R omega$ に等しく、$a = R alpha$ です。したがって $T = (1 \/ 2) M a$ で、おもりの式に入れると
  $ a = (m g) / (m + M \/ 2) $
  です。$m = 1.0$~kg、$M = 2.0$~kg なら $a = g \/ 2 = 4.9 space "m/s"^2$ です。滑車が回りにくいほど（$M$ が大きいほど）、おもりはゆっくり加速します。
]

#zu("1.2", fig12, [半径 $R$、質量 $M$ の滑車と、質量 $m$ のおもり。糸の張力 $T$（青）は、おもりを上に、滑車の縁を下に引く。おもりは下に加速し（$a$）、滑車は時計回りに角加速度 $alpha$ で回り始める。])

#part[回転のエネルギー]

#step(4, [トルクのする仕事])[
  固定軸の回転の運動方程式の両辺に $omega$ をかけると
  $ I omega (dif omega) / (dif t) = N_z omega, quad (dif) / (dif t) (1 / 2 I omega^2) = N_z (dif phi) / (dif t) $
  です（左辺は合成関数の微分、右辺は $omega = upright(d) phi \/ upright(d) t$）。時刻で積分すると、物体が角 $phi_1$ から $phi_2$ まで回るあいだの回転の運動エネルギーの変化は
  $ 1 / 2 I omega_2^2 - 1 / 2 I omega_1^2 = integral_(phi_1)^(phi_2) N_z dif phi $
  です。右辺は、トルクが回転にする仕事です。トルクが一定なら $N_z (phi_2 - phi_1)$ で、直線の運動の「力 $times$ 距離」にあたります。
]

#example("read-2",title: [端を軸にして倒れる棒])[
  長さ $L$、質量 $M$ の一様な細い棒の一端を、なめらかな水平な軸で支え、棒を水平にしてから静かにはなします。

  棒の慣性モーメントは、端の軸のまわりで $I = (1 \/ 3) M L^2$ です（第5巻第9節）。重力は棒の各部分にはたらきますが、そのトルクの和は、全体の重力 $M g$ が重心にはたらくとしたトルクに等しくなります（理由はステップ6で示します）。

  棒が水平のとき $N_z = M g (L \/ 2)$ なので、はなした直後の角加速度は
  $ alpha = N_z / I = (M g L \/ 2) / (M L^2 \/ 3) = (3 g) / (2 L) $
  です。軸から最も遠い端の加速度は $L alpha = (3 \/ 2) g$ で、自由に落ちる物体の加速度 $g$ より大きくなります。

  棒が真下を向いたときの角速度は、エネルギーの保存から求めます。重力が各部分（質量 $m_i$）にする仕事 $m_i g Delta h_i$（$Delta h_i$ はその部分の下がった高さ）を足すと、重心の定義から、全体の重力 $M g$ と重心の下がった高さの積になります。

  重心は $L \/ 2$ だけ下がるので、重力のした仕事 $M g L \/ 2$ が回転の運動エネルギーになり
  $ 1 / 2 times 1 / 3 M L^2 omega^2 = M g L / 2, quad omega = sqrt((3 g) / L) $
  です。
]

#part[剛体のつり合い]

#step(5, [止まり続ける条件])[
  はじめに止まっていた剛体が、止まり続けるとします。重心が動かないので、重心の運動方程式から外力の和は $bold(0)$ です。

  また、どの点も動かないので、止まった点 O のまわりの角運動量は $bold(0)$ のままで、$upright(d) bold(L) \/ upright(d) t = bold(N)$ から、O のまわりの外力のトルクの和も $bold(0)$ です。

  逆に、この2つが成り立てば、止まっていた剛体は、動き始めるきっかけをもちません。
]

#definition(title: [定義　剛体のつり合い])[
  剛体にはたらく外力の和が $bold(0)$ で、ある点のまわりの外力のトルクの和も $bold(0)$ であるとき、剛体はつり合っていると言います。

  この2つの条件を、#strong[剛体のつり合い]（equilibrium of a rigid body）の条件と呼びます。
]

#step(6, [どの点のまわりで書いてもよい])[
  外力 $bold(F)_i$ が点 $bold(r)_i$ にはたらくとします。点 O のまわりのトルクの和は $bold(N)_upright(O) = sum_i bold(r)_i times bold(F)_i$ です。別の点 $bold(a)$ のまわりでは
  $ bold(N)_bold(a) = sum_i (bold(r)_i - bold(a)) times bold(F)_i = bold(N)_upright(O) - bold(a) times sum_i bold(F)_i $
  です。外力の和が $bold(0)$ なら、2つ目の項は消えて $bold(N)_bold(a) = bold(N)_upright(O)$ です。つまり、力の和が $bold(0)$ のとき、トルクの和はどの点のまわりで計算しても同じです。

  そこで、わからない力がはたらく点のまわりで書くと、その力はトルクの式から消え、計算が楽になります。

  また、一様な重力 $m_i bold(g)$ のトルクの和は
  $ sum_i bold(r)_i times m_i bold(g) = (sum_i m_i bold(r)_i) times bold(g) = M bold(R) times bold(g) $
  で、全体の重力 $M bold(g)$ が重心 $bold(R)$ にはたらくとしたトルクに等しくなります。
]

#example("read-3",title: [壁に立てかけたはしご])[
  長さ $L$、質量 $M$ の一様なはしごを、なめらかな鉛直の壁に立てかけます（図1.3）。床とのあいだの静止摩擦係数を $mu$ として、はしごがすべらないための、床との角 $theta$ の条件を求めます。

  はしごには、重力 $M g$（重心 G に）、壁からの垂直抗力 $N_"壁"$（壁がなめらかなので水平）、床からの垂直抗力 $N_"床"$ と摩擦力 $f$ がはたらきます。力の和が $bold(0)$ なので
  $ N_"床" = M g, quad f = N_"壁" $
  です。床との接点 A のまわりのトルクを書くと、$N_"床"$ と $f$ は A にはたらくので消えます。

  壁との接点 B は A から高さ $L sin theta$、G は A から水平に $(L \/ 2) cos theta$ の位置にあるので
  $ N_"壁" L sin theta = M g L / 2 cos theta, quad N_"壁" = (M g) / (2 tan theta) $
  です。すべらないためには $f <= mu N_"床"$ が必要なので、$M g \/ (2 tan theta) <= mu M g$、つまり
  $ tan theta >= 1 / (2 mu) $
  です。$mu = 0.40$ なら $tan theta >= 1.25$ で、$theta$ はおよそ $51 degree$ 以上でなければなりません。はしごを寝かせるほど、すべりやすくなります。
]

#zu("1.3", fig13, [なめらかな壁に立てかけたはしご。重力 $M g$（赤）、壁と床からの垂直抗力（青）、床からの摩擦力 $f$（緑。はしごの足がすべり出す向きと逆の、壁に向かう向き）がつり合う。床との接点 A のまわりのトルクを書くと、A にはたらく2つの力が消える。])

#misread[
  「力の和が $bold(0)$ なら、物体は動き出さない」は誤りです。大きさが等しく向きが逆の2つの力でも、作用線がずれていれば、トルクの和は0になりません。

  ハンドルを両手で逆向きに押すと、力の和は $bold(0)$ でもハンドルは回ります。剛体が止まり続けるには、力の和とトルクの和の両方が $bold(0)$ でなければなりません。
]

#stuck[
  #qa(
    [トルクのつり合いは、どの点のまわりで書けばよいのですか。],
    [力の和が $bold(0)$ なら、どの点のまわりで書いても同じ式になります（ステップ6）。わからない力がたくさんはたらく点（はしごでは床との接点）のまわりで書くと、それらの力のトルクが0になり、残った式から答えが出ます。],
  )
]

#summary[固定軸のまわりの回転は $I (upright(d) omega \/ upright(d) t) = N_z$ で決まります。剛体がつり合うには、力の和とトルクの和がどちらも $bold(0)$ でなければなりません。]

#exercise("E1-0", [棒を支える2人],kind:[例題])[
重さの無視できる長さ 3~m の水平な棒を、2人が両端で下から支えます。左端から 1~m に重さ 90~N の荷物をつるすと、2人はそれぞれ何~N の力で支えますか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  半径 $R$、質量 $M$ の一様な円板の滑車に軽い糸をかけ、両端に質量 $m_1$、$m_2$（$m_1 > m_2$）のおもりをつるして、静かにはなします。糸は滑車の上ですべらず、滑車の軸はなめらかです。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　おもりの加速度の大きさを求めなさい。],
    [(2)　糸の2つの部分の張力を求め、どちらが大きいかを答えなさい。滑車の質量が無視できるとき（$M -> 0$）はどうなりますか。],
  )
]

#exercise("s1.2", [1.2])[
  長さ $L$、質量 $M$ の一様な細い棒の一端を、なめらかな水平な軸で支え、棒を水平にしてから静かにはなします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　棒が水平から角 $theta$ だけ下がったときの角加速度を求めなさい。],
    [(2)　そのときの角速度を、エネルギーの保存から求めなさい。$theta = 90 degree$ のときの値も求め、重心の落下距離から確かめなさい。],
  )
]

#exercise("s1.3", [1.3])[
  長さ 4.0 m、質量 20 kg の一様な板を、両端の台で水平に支えます。左端から 1.0 m のところに、質量 60 kg の人が立っています（$g = 9.8 space "m/s"^2$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　左右の台が板を支える力の大きさを、それぞれ求めなさい。],
    [(2)　(1) を、左端のまわりのトルクと、右端のまわりのトルクの2通りで求め、同じ答えになることを確かめなさい。],
  )
]

#exercise("s1.4", [1.4])[
  大きさ $F$ で向きが逆の2つの力が、距離 $d$ だけ離れた平行な作用線の上で、剛体にはたらきます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2つの力のトルクの和の大きさが、どの点のまわりで計算しても $F d$ になることを示しなさい。],
    [(2)　宇宙空間に浮かんで止まっている剛体に、ほかの力ははたらかず、この2つの力だけを加えます。重心は動き出しますか。重心の運動方程式を使って答え、剛体がどのように動き始めるかを説明しなさい。],
  )
]

#deepdive[
  この節では、軸が止まっている場合だけを考えました。転がる車輪のように、軸そのものが動くときは、重心の運動と重心のまわりの回転に分けて扱います（第2節「転がり運動」）。

  また、物体の形によっては、止まった軸のまわりの回転でも、角運動量が角速度と同じ向きを向かないことがあります（この節で使ったのは、軸の向きの成分 $L_z = I omega$ だけです）。

  角運動量の向きまで扱うには、慣性モーメントを、向きの組み合わせごとの値を並べた量（慣性テンソル）に広げる必要があります（第13巻第7節「慣性テンソル」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([固定軸の回転の運動方程式を導き、回り方の変化を求められる], [ステップ1〜3、定理「固定軸の回転の運動方程式」、式を読む、図1.1、#study-ref("read-1")[解説例「滑車でおもりを下ろす」]、確認問題1.1]),
  ([トルクの仕事と回転の運動エネルギーを結びつけ、角速度を求められる], [ステップ4、#study-ref("read-2")[解説例「端を軸にして倒れる棒」]、確認問題1.2]),
  ([剛体のつり合いの条件を述べ、都合のよい点のまわりのトルクで力を求められる], [ステップ5・6、剛体のつり合いの定義、#study-ref("read-3")[解説例「壁に立てかけたはしご」]、よくある誤解、手が止まりやすいところ、確認問題1.3・1.4]),
)

#nextsec([第2節　転がり運動])[
  この節では、止まった軸のまわりの回転を扱いました。次の節では、坂を転がる球や円柱のように、軸そのものが動く運動を調べます。

  重心の運動と、重心のまわりの回転に分けて考えると、すべらずに転がる物体の運動が解けます。
]
]
