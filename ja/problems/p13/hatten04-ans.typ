#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：軸の先の道筋。横 X = φ sin θ1 = u0(τ − sin τ)、縦（下向き）u = u0(1 − cos τ)、τ = ω_n t
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let xm = 4 * calc.pi
  line((0, 0), ((xm + 0.9) * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, -2.75 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(((xm + 1.0) * s, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$phi sin theta_1$])
  content((0, -2.85 * s), anchor: "north", lab(size: 8.5pt, fill: c.sub)[傾き $theta$（下ほど大きい）])
  line((0, -s), (xm * s, -s), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
  line((0, -2 * s), (xm * s, -2 * s), stroke: dot)
  content((-0.1, 0), anchor: "east", lab(size: 8.5pt)[$theta_1$])
  content((-0.1, -s), anchor: "east", lab(size: 8.5pt, fill: c.green)[$theta_1 + u_0$])
  content((-0.1, -2 * s), anchor: "east", lab(size: 8.5pt)[$theta_1 + 2 u_0$])
  // 転がる円
  let t0 = 2 * calc.pi + 2.1
  circle((t0 * s, -s), radius: s, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  let p0 = ((t0 - calc.sin(t0)) * s, -(1 - calc.cos(t0)) * s)
  line((t0 * s, -s), p0, stroke: (paint: c.red, thickness: 0.8pt))
  curve(a => ((a - calc.sin(a)) * s, -(1 - calc.cos(a)) * s), 0, xm, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  circle(p0, radius: 0.07, fill: c.blue, stroke: 0.6pt + white)
  content((t0 * s + 0.02, -s - 0.06), anchor: "north-west", lab(size: 8.5pt, fill: c.red)[$u_0$])
  for k in (0, 1, 2) { circle((2 * calc.pi * k * s, 0), radius: 0.06, fill: c.ink, stroke: none) }
  content((2 * calc.pi * s, 0.1), anchor: "south", lab(size: 8.5pt)[一瞬止まる])
})

#solution([4], level: "hatten", title: [手を放したこまは、サイクロイドを描く], aim: [保存量で傾きだけの問題に直し、小さな量の大きさを比べて近似の式を作り、傾きの揺れと首振りを合わせて1つの道筋として読むこと。], fuda: "13-3, 13-4, 13-9, 12-4", back: [第9節の2つの保存される一般化運動量と章動、第3節のエネルギーの保存、第4節の「小さなずれの1次まで残す」考え方、第12巻第4節のサイクロイド])[
  #plan[
    $phi$ と $psi$ は循環座標なので、2つの一般化運動量が一定です。はなした瞬間に軸が止まっていることから、その値が決まり、$dot(phi)$ は傾き $theta$ だけで書けます。いちばん沈んだところは $dot(theta) = 0$ なので、エネルギーの保存だけで求まります。

    速いこまでは、傾きの変化 $u = theta - theta_1$ が小さいので、$theta$ のラグランジュ方程式を $u$ の1次まで近似します。すると、中心のずれた単振動になります。$dot(phi)$ は $u$ に比例するので、積分すれば $phi (t)$ も出ます。
  ]
  #solve[
    問題文の角速度の成分から、運動エネルギーは $(1 \/ 2) I_1 (dot(theta)^2 + dot(phi)^2 sin^2 theta) + (1 \/ 2) I_3 omega_3^2$ です。重心の高さは $d cos theta$ なので、ラグランジアンは次の式です。
    $ L = 1 / 2 I_1 (dot(theta)^2 + dot(phi)^2 sin^2 theta) + 1 / 2 I_3 (dot(psi) + dot(phi) cos theta)^2 - M g d cos theta $
    $L$ は $phi$ も $psi$ も含まないので、対応する一般化運動量は一定です。
    $ p_psi = I_3 omega_3 = p, quad p_phi = I_1 dot(phi) sin^2 theta + p cos theta $
    はなした瞬間は $dot(phi) = 0$、$theta = theta_1$ なので、$p_phi = p cos theta_1$ です。これを使って $dot(phi)$ について解きます。
    $ dot(phi) = (p (cos theta_1 - cos theta)) / (I_1 sin^2 theta) $

    #strong[(1)]　O は動かず、$L$ は時刻を含まないので、力学的エネルギーは一定です。$omega_3$ も一定なので、$(1 \/ 2) I_3 omega_3^2$ は変わりません。残りの部分は、はなした瞬間の値 $M g d cos theta_1$ と等しいままです。
    $ 1 / 2 I_1 dot(theta)^2 + 1 / 2 I_1 dot(phi)^2 sin^2 theta + M g d cos theta = M g d cos theta_1 $
    2つめの項に $dot(phi)$ の式を入れ、$M g d cos theta$ を右辺に移します。
    $ 1 / 2 I_1 dot(theta)^2 + (p^2 (cos theta_1 - cos theta)^2) / (2 I_1 sin^2 theta) = M g d (cos theta_1 - cos theta) $

    いちばん沈んだところでは $dot(theta) = 0$ です。$dot(theta) = 0$ となる傾きの1つは、はじめの $theta_1$ です（$cos theta_1 - cos theta = 0$）。もう1つの $theta_2$ では $cos theta_1 - cos theta_2$ が0でないので、両辺をこれで割り、$2 I_1 sin^2 theta_2$ をかけます。
    $ p^2 (cos theta_1 - cos theta_2) = 2 I_1 M g d sin^2 theta_2 $
    これが $theta_2$ を決める式です。

    $theta_1 = 60 degree$、$p^2 = 4 I_1 M g d$ を入れて $2 I_1 M g d$ で割り、$z = cos theta_2$ と書きます。
    $ 2 (1 / 2 - z) = 1 - z^2, quad "つまり" quad z^2 - 2 z = 0 $
    解は $z = 0$ と $z = 2$ で、$cos theta_2$ は1以下なので $z = 0$ です。軸は、ちょうど水平（$90 degree$）まで倒れて、そこからもどります。

    #kotae[$p^2 (cos theta_1 - cos theta_2) = 2 I_1 M g d sin^2 theta_2$。\ $theta_1 = 60 degree$、$p^2 = 4 I_1 M g d$ では $theta_2 = 90 degree$（水平まで倒れる）。]

    #strong[(2)]　#strong[$theta$ の方程式]。$L$ を $theta$ で偏微分します。$omega_3 = dot(psi) + dot(phi) cos theta$ の $theta$ での偏微分は $-dot(phi) sin theta$ なので、$theta$ のラグランジュ方程式は次の式です。
    $ I_1 dot.double(theta) = I_1 dot(phi)^2 sin theta cos theta - p dot(phi) sin theta + M g d sin theta $

    #strong[$u$ の1次まで残します]。$theta = theta_1 + u$ とおきます。$u$ が小さいとき $cos theta_1 - cos theta approx u sin theta_1$ なので、$dot(phi)$ は $u$ に比例する小さな量です。
    $ dot(phi) approx (p u sin theta_1) / (I_1 sin^2 theta_1) = (p u) / (I_1 sin theta_1) $
    これを使って、右辺の3つの項を調べます。
    - 1つめ：$dot(phi)^2$ は $u$ の2次なので落とします。
    - 2つめ：$-p dot(phi) sin theta approx -(p^2 \/ I_1) u$ です。
    - 3つめ：$M g d sin theta approx M g d sin theta_1 + M g d cos theta_1 u$ です。

    3つめの、$u$ に比例する部分を、2つめと比べます。係数の比は $I_1 M g d cos theta_1 \/ p^2$ で、速いこまの条件 $I_1 M g d << p^2$ から1よりずっと小さいので、落とせます。いっぽう、$M g d sin theta_1$ は $u$ がかかっていないので、落とせません。残る方程式は次のとおりです。
    $ I_1 dot.double(u) = -p^2 / I_1 u + M g d sin theta_1 $

    #strong[$u$ を求めます]。両辺を $I_1$ で割り、右辺を $p^2 \/ I_1^2$ でくくります。
    $ dot.double(u) = -omega_upright(n)^2 (u - u_0), quad omega_upright(n) = p / I_1, quad u_0 = (I_1 M g d sin theta_1) / p^2 $
    $u - u_0$ は、角振動数 $omega_upright(n)$ の単振動をします。はじめの値は $u - u_0 = -u_0$、はじめの速さは0なので、$u - u_0$ は $-u_0 cos omega_upright(n) t$ です。
    $ u = u_0 (1 - cos omega_upright(n) t) $
    $u$ はいちばん大きいところでも $2 u_0$ で、$I_1 M g d << p^2$ なら確かに1よりずっと小さく、はじめの見込みと合っています。

    #strong[$phi$ を求めます]。$dot(phi) sin theta_1 = (p \/ I_1) u = omega_upright(n) u$ なので、時刻0から積分します。
    $ phi sin theta_1 = u_0 integral_0^t omega_upright(n) (1 - cos omega_upright(n) t') dif t' = u_0 (omega_upright(n) t - sin omega_upright(n) t) $

    #strong[道筋]。O から軸の先までの距離を $s$ とします。軸の先は、半径 $s$ の球面の上を動きます。その動きは、下向き（傾きの増える向き）に $s u$、水平な向きに $s sin theta_1 dot phi$ です。せまい範囲の球面は平らとみなせるので、$tau = omega_upright(n) t$ と書くと、道筋の横と縦は $s u_0 (tau - sin tau)$ と $s u_0 (1 - cos tau)$ です。

    これは、半径 $s u_0$ の円が、水平な直線の下側をすべらずに転がるとき、円周の1点が描くサイクロイドです（図2）。$tau$ は、円が転がった角です。

    #zu([2], fig2, [静かにはなした速いこまの、軸の先の道筋（$s = 1$ とした長さで、下ほど大きく傾く）。半径 $u_0$ の円（点線）が、$theta = theta_1$ の線の下側を転がるときのサイクロイド。緑の破線は平均の傾き。])

    #kotae[$theta = theta_1 + u_0 (1 - cos omega_upright(n) t)$、$phi sin theta_1 = u_0 (omega_upright(n) t - sin omega_upright(n) t)$。\ $omega_upright(n) = p \/ I_1$、$u_0 = I_1 M g d sin theta_1 \/ p^2$。軸の先はサイクロイドを描く。]

    #strong[(3)]　$p$ と $M g d$ を計算します。
    $ p = 4.0 times 10^(-4) times 250 = 0.10 "kg" dot "m"^2\/"s", quad M g d = 0.20 times 9.8 times 0.050 = 0.098 "N" dot "m" $
    $I_1 M g d \/ p^2$ は $6.86 times 10^(-3)$ です。1よりずっと小さいので、(2) の結果が使えます。これに $sin 30 degree = 1 \/ 2$ をかけて、$u_0 = 3.43 times 10^(-3)$ です。

    - 沈む角度：$2 u_0 = 6.86 times 10^(-3)$~rad で、$180 degree \/ pi approx 57.3 degree$ をかけて約 $0.39 degree$ です。
    - 上下する回数：$omega_upright(n) = 0.10 \/ (7.0 times 10^(-4)) approx 143$~rad/s で、$2 pi$ で割って、1秒あたり約23回です。
    - 首を振る平均の角速度：$1 - cos omega_upright(n) t$ の平均は1なので、$dot(phi)$ の平均は次の式です。
      $ (omega_upright(n) u_0) / (sin theta_1) = p / I_1 times (I_1 M g d) / p^2 = (M g d) / p = 0.098 / 0.10 = 0.98 "rad/s" $

    平均の角速度は、傾きが一定の歳差運動の角速度 $M g d \/ p$ と同じです。軸は、はなした瞬間からこの速さで回るのではなく、0と、その2倍のあいだで速くなったり遅くなったりしながら、平均としてこの速さで進みます。

    #strong[エネルギーの行き先]。いちばん沈んだとき、ポテンシャルエネルギーは $M g d sin theta_1 times 2 u_0$ だけ減っています。このとき $dot(theta) = 0$ で、自分の軸のまわりの運動エネルギー $(1 \/ 2) I_3 omega_3^2$ は変わりません。増えたのは、首を振る運動のエネルギーです。いちばん沈んだときは $dot(phi) sin theta_1 = 2 omega_upright(n) u_0$ なので、次のように等しくなります。
    $ 1 / 2 I_1 (2 omega_upright(n) u_0)^2 = 2 I_1 omega_upright(n)^2 u_0^2 = 2 M g d sin theta_1 u_0 $
    最後の等号で $I_1 omega_upright(n)^2 u_0 = M g d sin theta_1$ を使いました。首を横に振るために、軸は少しだけ沈むのです。

    #strong[目に見える動き]。軸の先が O から 10 cm のところにあるとすると、上下の幅は $0.10 times 6.86 times 10^(-3) approx 7 times 10^(-4)$~m、つまり約 0.7 mm です。これが1秒に23回くり返されるので、細かな震えにしか見えません。目で追えるのは平均の動き、つまり、ほぼ同じ傾きのまま、約 6.4 s で1周する首振りです。

    #kotae[沈む角度は約 $0.39 degree$、上下は1秒に約23回、首振りの平均は 0.98 rad/s で、$M g d \/ p$ と等しい。\ 失ったポテンシャルエネルギーは、首を振る運動エネルギーになる。沈みが小さく速いので、目には平均の首振りだけが見える。]
  ]
  #verify(
    unit: [$I_1 M g d$ は $"kg" dot "m"^2 times "kg" dot "m"^2\/"s"^2$ で、$p^2$ の単位 $("kg" dot "m"^2\/"s")^2$ と同じです。$u_0$ は単位のない数（角）、$omega_upright(n) = p \/ I_1$ は 1/s、$M g d \/ p$ も 1/s です。],
    limit: [$omega_3 -> infinity$ とすると、沈む深さ $2 u_0$ は $1 \/ omega_3^2$ に比例して0に近づき、首振りの平均も $1 \/ omega_3$ に比例して遅くなります。$g -> 0$ なら $u_0 = 0$ で、止めておいた軸は止まったままです。],
    number: [(3) のこまで、(1) の近似しない式を解くと、沈む角度は $0.40 degree$ です。(2) の近似の $0.39 degree$ とのずれは2%ほどで、落とした項の大きさの割合（$7 times 10^(-3)$ の数倍）と合っています。],
  )
  #pitfall[
    #slip([$dot(phi)$ の式を、方程式を作る前にラグランジアンに入れる], [$theta$ のラグランジュ方程式は、$dot(phi)$ を止めて $theta$ で偏微分して作ります。先に入れると、$p dot(phi) sin theta$ から出る項の符号が逆になります。], [$dot.double(u) = +omega_upright(n)^2 u + omega_upright(n)^2 u_0$ となり、(3) のこまは 0.04 s で約 $30 degree$ も倒れてしまいます。速く回すほど早く倒れることになるので、おかしいと気づけます。])
    #slip([(1) の $theta_1 = 60 degree$、$p^2 = 4 I_1 M g d$ の場合に、(2) の $2 u_0$ を使う], [$I_1 M g d \/ p^2 = 1 \/ 4$ で、1よりずっと小さいとは言えません。], [$2 u_0 = sqrt(3) \/ 4 approx 0.43$~rad、つまり約 $25 degree$ で、$theta_2 approx 85 degree$ になり、正しい $90 degree$ と合いません。])
    #slip([軸は、はなした瞬間から $M g d \/ p$ の速さで首を振ると考える], [はなした瞬間は $dot(phi) = 0$ です。首を振り始めるには、その運動エネルギーをまかなうために、軸が沈まなければなりません。], [傾きが変わらないまま首振りだけが始まると、ポテンシャルエネルギーは同じなのに運動エネルギーが増え、エネルギーの保存に反します。])
  ]
  #further[
    はなすときに、軸に水平な向きの速さをつけて $dot(phi) = M g d \/ p$ にしておくと、速いこまでは $u$ がほとんど0のままで、傾きが一定の歳差運動になります。支点に摩擦があると、細かな上下の揺れは先におさまり、なめらかな首振りだけが残ります。角の速度のかわりに一般化運動量を使って、運動方程式を組み立て直す方法は、第14巻第2節「ハミルトニアンと正準方程式」で学びます。
  ]
]
