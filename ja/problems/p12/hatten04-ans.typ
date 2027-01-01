#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：θ₀ = 60°、I = mR²/4（RΩ₀²/g = 2）のときの有効ポテンシャル（単位 mgR、θ₀ で 0 にそろえた）
// 放した輪 1/(1/4 + sin²θ) − cosθ − 1/2（青の実線）、回し続ける輪 −cosθ − sin²θ + 5/4（橙の破線）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.05
  let sy = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  let s2(d) = calc.pow(calc.sin(d * 1deg), 2)
  let ff(d) = 1 / (0.25 + s2(d)) - calc.cos(d * 1deg) - 0.5
  let fd(d) = -calc.cos(d * 1deg) - s2(d) + 1.25
  line((-0.2, 0), (138 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((138 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 1.35 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U_"eff"$（$theta_0$ で0にそろえた）])
  for d in (30, 60, 90, 120) {
    line((d * sx, -0.06), (d * sx, 0.06), stroke: st)
    content((d * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#d degree$])
  }
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$m g R$])
  content((-0.12, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  curve(d => (d * sx, ff(d) * sy), 19.6, 127, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(d => (d * sx, fd(d) * sy), 0, 127, n: 160, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  circle((60 * sx, 0), radius: 0.075, fill: c.red, stroke: 0.6pt + white)
  content((26 * sx, 1.05 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[放した輪])
  content((1.5 * sx, 0.29 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.orange, w: 1.25cm)[回し\ 続ける輪])
})

#solution([4], level: "hatten", title: [回し続ける輪、放した輪], aim: [循環座標から出る保存量で変数を1つ減らすこと。外から一定に保つ量と、運動から決まる量を区別し、その違いがつり合いと振動のどこに現れるかを見分けること。], fuda: "12-7, 12-9, 5-9", back: [第7節の循環座標・保存量で変数を減らす手順、第9節の回る輪のビーズ、第5巻第9節の慣性モーメント])[
  #plan[
    放した輪では $phi$ がラグランジアンに入らないので、$p = partial L \/ partial dot(phi)$ が一定です。先に $theta$ の方程式を出し、そのあとで $dot(phi)$ を $p$ で書きかえます。

    つり合いと振動は、2つの輪に共通の形で書くと見通しがよくなります。どちらの輪でも、輪の角速度を $w(theta)$ とすれば、$theta$ の方程式は同じ形です。違うのは、$theta$ をずらしたときに $w$ が変わるかどうかだけです。
  ]
  #solve[
    #strong[(1)]　ビーズの軸からの距離は $R sin theta$ です。ビーズの速度は、輪に沿った $R dot(theta)$ と、軸のまわりに回る $R sin theta dot(phi)$ に分かれ、2つは垂直です。輪の回転の運動エネルギー $(1 \/ 2) I dot(phi)^2$ を加えると、ラグランジアンは次のとおりです。
    $ L = 1 / 2 I dot(phi)^2 + 1 / 2 m R^2 (dot(theta)^2 + dot(phi)^2 sin^2 theta) + m g R cos theta $

    $L$ には $phi$ が入っていません。$phi$ のラグランジュ方程式から
    $ p = (partial L) / (partial dot(phi)) = (I + m R^2 sin^2 theta) dot(phi) = "一定" $
    です。これは、輪とビーズを合わせた、軸のまわりの角運動量です。かっこの中は、ビーズの位置で決まる、全体の慣性モーメントなので、$J(theta) = I + m R^2 sin^2 theta$ と書きます。

    次に、$dot(phi)$ を止めたまま $theta$ で偏微分して、$theta$ の方程式を出します。
    $ m R^2 dot.double(theta) = m R^2 dot(phi)^2 sin theta cos theta - m g R sin theta $
    ここではじめて、$dot(phi) = p \/ J(theta)$ を入れます。右辺を、$theta$ だけの関数の微分にまとめます。$J$ を $theta$ で微分すると $2 m R^2 sin theta cos theta$ なので
    $ upright(d) / (upright(d) theta) (p^2 / (2 J)) = -p^2 / (2 J^2) dot 2 m R^2 sin theta cos theta = -m R^2 (p / J)^2 sin theta cos theta $
    です。右辺の第1項は、これに $-1$ をかけたものです。したがって
    $ m R^2 dot.double(theta) = -(dif U_"eff") / (dif theta), quad U_"eff" (theta) = p^2 / (2 (I + m R^2 sin^2 theta)) - m g R cos theta $
    となり、$theta$ の運動は、$U_"eff"$ の中の動きと同じです。

    #strong[先に入れてはいけない理由]。$theta$ のラグランジュ方程式は、$dot(phi)$ を止めたまま $theta$ だけをずらして導いた式です。先に $dot(phi) = p \/ J(theta)$ を $L$ に入れると、$theta$ で微分するときに $dot(phi)$ までいっしょに変わります。このとき、$L$ には $+p^2 \/ (2 J)$ が入るので、方程式の回転の項の符号が逆になってしまいます。

    #kotae[$p = (I + m R^2 sin^2 theta) dot(phi)$ が一定。$U_"eff" (theta) = p^2 \/ (2 (I + m R^2 sin^2 theta)) - m g R cos theta$。\ $theta$ の方程式は $dot(phi)$ を止めてずらした式なので、$dot(phi)$ を消すのは方程式を出したあと。]

    #strong[(2)]　輪の角速度を $w$ と書くと、$theta$ の方程式は、どちらの輪でも同じ形です。右辺を $sin theta$ でくくります。
    $ m R^2 dot.double(theta) = -m R sin theta (g - R w^2 cos theta) $
    放した輪では $w = p \/ J(theta)$、回し続ける輪では $w = Omega$（一定）です。

    $theta_0$ で止まっているときは $dot.double(theta) = 0$、$w = Omega_0$ です。$sin theta_0 != 0$ なので、どちらの輪でも
    $ cos theta_0 = g / (R Omega_0^2) $
    です。止まっているあいだは、放した輪も一定の角速度で回るので、つり合いだけを見ても、2つの輪は区別できません。

    #strong[最下点]の近くでは、$sin theta approx theta$、$cos theta approx 1$ です。放した輪でも、$sin^2 theta$ は2次の小さな量なので、1次までの近似では $w approx p \/ I$ と一定にしてかまいません。この値を $Omega_0$ とすると、どちらの輪でも
    $ dot.double(theta) approx (Omega_0^2 - g / R) theta $
    です。右辺の係数が正になる $Omega_0 > sqrt(g \/ R)$ で、最下点は不安定になります。境の角速度も同じです。

    #kotae[どちらの輪でも、$cos theta_0 = g \/ (R Omega_0^2)$。\ 最下点が不安定になる境も、どちらも $sqrt(g \/ R)$ で同じ。]

    #strong[(3)]　$theta = theta_0 + xi$ とおき、$xi$ について1次まで残します。(2) の方程式の、かっこの中を $G(theta) = g - R w^2 cos theta$ とおくと、$G(theta_0) = 0$ です。そのため、$xi$ の1次の項は、$G$ の変化だけから出ます。$G$ の $theta$ での微分を $G'$ と書くと
    $ m R^2 dot.double(xi) approx -m R sin theta_0 thin G'(theta_0) xi, quad G' = R w^2 sin theta - 2 R w (dif w) / (dif theta) cos theta $
    です。2つ目の式では、$w^2$ と $cos theta$ の積の微分を使いました。

    #strong[回し続ける輪]では $w$ が変わらないので、$G'$ の第2項は0です。$w = Omega_0$ を入れて $m R^2$ で割ると、$dot.double(xi) = -Omega_0^2 sin^2 theta_0 thin xi$ で、角振動数は $Omega_0 sin theta_0$ です。

    #strong[放した輪]では、$w = p \/ J$ なので
    $ (dif w) / (dif theta) = -p / J^2 dot 2 m R^2 sin theta cos theta = -w (2 m R^2 sin theta cos theta) / J $
    です。負なので、ビーズが外へ出ると、輪は遅くなります。これを $G'$ の第2項に入れると、2つのマイナスが重なって正の項が加わります。角振動数を $omega$ とすると
    $ omega^2 = Omega_0^2 sin^2 theta_0 (1 + (4 m R^2 cos^2 theta_0) / (I + m R^2 sin^2 theta_0)) $
    で、回し続ける輪より大きくなります。

    #strong[数値]を入れます。$sin^2 60 degree = 3 \/ 4$、$cos^2 60 degree = 1 \/ 4$ です。分母は $m R^2 (1 \/ 4 + 3 \/ 4) = m R^2$、分子も $m R^2$ なので、かっこの中は2です。角振動数の2乗が2倍なので、角振動数は $sqrt(2) approx 1.4$ 倍です。

    #strong[グラフ]は、エネルギーの単位を $m g R$ として描きます。(2) から $R Omega_0^2 \/ g = 1 \/ cos 60 degree = 2$ で、$p = J(theta_0) Omega_0 = m R^2 Omega_0$ です。放した輪と回し続ける輪は、それぞれ次の式になります。
    $ U_"eff" / (m g R) = 1 / (1 \/ 4 + sin^2 theta) - cos theta, quad U_"eff" / (m g R) = -cos theta - sin^2 theta $
    $60 degree$ での値は $1 \/ 2$ と $-5 \/ 4$ なので、それぞれから引いて、高さをそろえました（図2）。谷の位置は同じですが、放した輪の谷のほうが、狭くて急です。

    #zu([2], fig2, [$theta_0 = 60 degree$、$I = (1 \/ 4) m R^2$ のときの有効ポテンシャル。谷の底（赤い点）は同じ角にあるが、放した輪（青の実線）の谷は、回し続ける輪（橙の破線）の谷より急。])

    #strong[違いが生まれる理由]。放した輪では、角運動量 $p$ が一定です。ビーズが外へずれると、全体の慣性モーメントが増えて、輪は遅くなります。すると、ビーズを外へ押す遠心力が弱くなり、重力がビーズを強く引き戻します。

    反対に、ビーズが内へずれると、輪は速くなり、遠心力が強くなって、ビーズを外へ押し戻します。どちらへずれても、輪の速さの変化が、戻す力を強めるのです。回し続ける輪では、モーターが角速度を保つので、この効果がありません。

    #kotae[回し続ける輪：$Omega_0 sin theta_0$。\ 放した輪：$Omega_0 sin theta_0 sqrt(1 + 4 m R^2 cos^2 theta_0 \/ (I + m R^2 sin^2 theta_0))$。\ $theta_0 = 60 degree$、$I = (1 \/ 4) m R^2$ では $sqrt(2)$ 倍（約 1.4 倍）。ずれると輪の速さが変わり、戻す力を強める。]
  ]
  #verify(
    unit: [$g \/ (R Omega_0^2)$ は $("m/s"^2) \/ ("m" dot "s"^(-2))$ で単位がなく、$cos theta_0$ と等しくできます。$p^2 \/ (2 J)$ は、$("kg" dot "m"^2"/s")^2$ を $"kg" dot "m"^2$ で割って $"kg" dot "m"^2"/s"^2 = "J"$ です。],
    limit: [$I -> infinity$（とても重い輪）では、ビーズが動いても輪の速さは変わらず、放した輪の角振動数は $Omega_0 sin theta_0$ になり、回し続ける輪と一致します。$I -> 0$（軽い輪）では、角振動数の2乗は $Omega_0^2 (1 + 3 cos^2 theta_0)$ です。$theta_0$ も小さいと $2 Omega_0$ に近づきます。これは、浅いおわんの底で楕円を描く玉が、1周するあいだに2回、中心に近づくことと合っています。],
    number: [$theta_0 = 60 degree$、$I = (1 \/ 4) m R^2$ では、$p$ を止めたまま、ビーズを外へ 0.10 rad ずらすと、輪の角速度は約 0.93 倍になります。遠心力は角速度の2乗に比例するので、同じ位置での強さは約 0.86 倍に減ります。運動方程式を小さな時間の刻みで追って周期を測っても、$omega^2 approx 1.5 Omega_0^2$ です。],
  )
  #pitfall[
    #slip([$dot(phi) = p \/ J$ を先に $L$ に入れてから、$theta$ の方程式を出す], [$theta$ をずらすときに $dot(phi)$ まで動かしてしまい、回転の項の符号が逆になります。], [つり合いの式が $cos theta_0 = -g \/ (R Omega_0^2)$ となり、60° のかわりに 120° が出ます。輪の上半分では、重力も遠心力も、ビーズを $theta$ の小さいほうへ押すので、つり合うはずがないことで気づけます。])
    #slip([放した輪でも、輪の角速度は $Omega_0$ のままだとして振動を求める], [一定なのは角速度ではなく、角運動量 $p$ です。], [答えが $Omega_0 sin theta_0$ で、$I$ によらなくなります。軽い輪でも重い輪でも同じになるのはおかしい、と気づけます。つり合いの位置は正しく出るので、(2) では気づけません。])
    #slip([(2) で $sin theta_0$ で割って、$cos theta_0 = g \/ (R Omega_0^2)$ だけをつり合いとする], [$sin theta = 0$ の最下点と最上点も、つり合いの位置です。], [$Omega_0 < sqrt(g \/ R)$ では、$cos theta_0$ が1より大きくなり、つり合いの位置が1つもなくなってしまいます。ゆっくり回る輪のビーズが底にいられることと合いません。])
  ]
  #further[
    放した輪では、モーターの仕事がないので、力学的エネルギー $T + U$ が一定に保たれます。回し続ける輪では、モーターがエネルギーを出し入れするので、$T + U$ は変わり、かわりに別の量が一定になります。2つの場合をまとめる見方は、第13巻第3節「エネルギーの保存」で学びます。
  ]
]
