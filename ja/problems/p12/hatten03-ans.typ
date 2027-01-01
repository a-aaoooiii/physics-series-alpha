#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：U_eff/(mgℓ)。左 横に揺らす −cosΘ + (κ/2)cos²Θ、右 縦に揺らす −cosΘ + (κ/2) sin²Θ。青（実線）κ = 0.4、橙（破線）κ = 2
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let sy = 1.0
  let panel(ox, f, d0, d1, sx, ticks, ttl) = {
    let X(d) = ox + (d - d0) * sx
    line((X(d0) - 0.1, -1.35), (X(d1) + 0.3, -1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((X(0), -1.45), (X(0), 1.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((X(d1) + 0.36, -1.35), anchor: "west", lab(size: 8pt, fill: c.sub)[$Theta$])
    content((X(0), 2.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$U_"eff"$])
    for (d, tx) in ticks {
      line((X(d), -1.41), (X(d), -1.29), stroke: st)
      content((X(d), -1.48), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
    }
    curve(d => (X(d), f(d, 0.4) * sy), d0, d1, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
    curve(d => (X(d), f(d, 2) * sy), d0, d1, n: 160, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
    content(((X(d0) + X(d1)) / 2, -2.2), lab(size: 8.5pt, ttl))
  }
  let fh(d, k) = -calc.cos(d * 1deg) + k / 2 * calc.pow(calc.cos(d * 1deg), 2)
  let fv(d, k) = -calc.cos(d * 1deg) + k / 2 * calc.pow(calc.sin(d * 1deg), 2)
  let s1 = 0.0235
  panel(0, fh, -110, 110, s1, ((-60, [$-60 degree$]), (0, [$0$]), (60, [$60 degree$])), [横に揺らす（$beta = 90 degree$）])
  for d in (-60, 60) {
    circle(((d + 110) * s1, fh(d, 2)), radius: 0.07, fill: c.orange, stroke: 0.6pt + white)
    line(((d + 110) * s1, -1.35), ((d + 110) * s1, fh(d, 2) - 0.08), stroke: dot)
  }
  circle((110 * s1, fh(0, 0.4)), radius: 0.07, fill: c.blue, stroke: 0.6pt + white)
  circle((110 * s1, fh(0, 2)), radius: 0.07, fill: white, stroke: 1pt + c.orange)
  let ox = 6.9
  let s2 = 0.0165
  panel(ox, fv, -30, 260, s2, ((0, [$0$]), (90, [$90 degree$]), (180, [$180 degree$])), [縦に揺らす（$beta = 0$）])
  circle((ox + 210 * s2, fv(180, 2)), radius: 0.07, fill: c.orange, stroke: 0.6pt + white)
  circle((ox + 210 * s2, fv(180, 0.4)), radius: 0.0, fill: c.blue, stroke: none)
  circle((ox + 30 * s2, -1), radius: 0.07, fill: c.orange, stroke: 0.6pt + white)
  // 凡例
  let ly = 2.75
  line((2.2, ly), (2.75, ly), stroke: (paint: c.blue, thickness: 1.3pt))
  content((2.85, ly), anchor: "west", lab(size: 8pt, fill: c.blue)[弱い揺れ（$A omega < sqrt(2 g ell)$）])
  line((7.0, ly), (7.55, ly), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((7.65, ly), anchor: "west", lab(size: 8pt, fill: c.orange)[強い揺れ（$A omega > sqrt(2 g ell)$）])
})

#solution([3], level: "hatten", title: [支点を速く揺らす：横に傾く振り子、逆さに立つ振り子], display: [支点を速く揺らす：\ 横に傾く振り子、逆さに立つ振り子], aim: [速い動きとゆっくりした動きを、項の大きさを比べて分けること。平均して残る効果を有効ポテンシャルにまとめ、その谷と山から、つり合いの安定性を読むこと。], fuda: "12-6, 12-9, 3-11", back: [第6節のラグランジュ方程式、第9節の有効ポテンシャル、第3巻第11節の平衡点の安定性])[
  #plan[
    (1) は、支点のずれを $s(t) = A cos omega t$ とおき、おもりの速さの2乗を書けば、あとは決まった計算です。

    (2) では、方程式に $theta = Theta + xi$ を入れ、$xi$ について1次まで残します。項を「速く振動する項」と「平均しても残る項」に分け、大きさを比べて、それぞれの式を作ります。$cos omega t$ だけなら平均は0ですが、$xi$ も $cos omega t$ に比例するので、2つの積の平均が残ります。

    (3) は、$U_"eff"$ の傾きと2階微分から、谷と山を調べます。
  ]
  #solve[
    #strong[(1)]　$s(t) = A cos omega t$ とおくと、おもりの位置は次のとおりです。
    $ x = s sin beta + ell sin theta, quad y = s cos beta - ell cos theta $
    時刻で微分します。
    $ dot(x) = dot(s) sin beta + ell dot(theta) cos theta, quad dot(y) = dot(s) cos beta + ell dot(theta) sin theta $
    2乗して足すと、$sin beta cos theta + cos beta sin theta = sin(theta + beta)$ から
    $ dot(x)^2 + dot(y)^2 = dot(s)^2 + ell^2 dot(theta)^2 + 2 ell dot(s) dot(theta) sin(theta + beta) $
    です。ポテンシャルエネルギーは $U = m g y$ なので、ラグランジアンは次のとおりです。
    $ L = 1 / 2 m (dot(s)^2 + ell^2 dot(theta)^2 + 2 ell dot(s) dot(theta) sin(theta + beta)) - m g (s cos beta - ell cos theta) $

    $theta$ の方程式に要る偏微分は、次の2つです。
    $ (partial L) / (partial dot(theta)) &= m ell^2 dot(theta) + m ell dot(s) sin(theta + beta) \
      (partial L) / (partial theta) &= m ell dot(s) dot(theta) cos(theta + beta) - m g ell sin theta $
    1つ目を時刻で微分すると、$sin(theta + beta)$ の微分から $m ell dot(s) dot(theta) cos(theta + beta)$ が出ます。これは2つ目の式の第1項と同じなので、引き算で打ち消し合います。
    $ m ell^2 dot.double(theta) + m ell dot.double(s) sin(theta + beta) + m g ell sin theta = 0 $
    $m ell$ で割り、$dot.double(s) = -A omega^2 cos omega t$ を入れると、問題の式になります。

    #kotae[$ell dot.double(theta) = -g sin theta + A omega^2 cos omega t sin(theta + beta)$。決め手は、速さの2乗の $2 ell dot(s) dot(theta) sin(theta + beta)$ の項。]

    #strong[(2)]　$theta = Theta + xi$ を入れます。$xi$ は小さいので、$xi$ について1次まで残します。
    $ sin theta approx sin Theta + xi cos Theta, quad sin(theta + beta) approx sin(Theta + beta) + xi cos(Theta + beta) $
    方程式は、次の形になります。
    $ ell dot.double(Theta) + ell dot.double(xi) = -g sin Theta - g xi cos Theta + A omega^2 cos omega t sin(Theta + beta) + A omega^2 xi cos omega t cos(Theta + beta) $

    #strong[速く振動する項]を、先に取り出します。右辺の第3項は、大きさが $A omega^2$ くらいで、速く振動します。$xi$ をふくむ2つの項を、これと比べます。$xi$ の大きさが $A \/ ell$ くらいだと見こむと（あとで確かめます）、次のとおりです。

    - $g xi$ は $g A \/ ell$ くらいで、第3項の $g \/ (ell omega^2)$ 倍です。$omega$ が $sqrt(g \/ ell)$ よりずっと大きいので、ずっと小さくなります。
    - $A omega^2 xi$ は、第3項の $A \/ ell$ 倍くらいで、これもずっと小さくなります。

    したがって、速い動きを決めるのは第3項だけで
    $ ell dot.double(xi) approx A omega^2 cos omega t sin(Theta + beta) $
    です。1周期のあいだ、$Theta$ は一定とみなせます。$cos omega t$ を2回積分すると $-(cos omega t) \/ omega^2$ です。積分の定数は、$xi$ が小さいままで平均が0であることから、どちらも0です。
    $ xi approx -A / ell cos omega t sin(Theta + beta) $
    大きさは $A \/ ell$ くらいで、見こみと合っています。

    #strong[平均しても残る項]に移ります。もとの方程式の両辺を、支点の1周期で平均します。$xi$、$dot.double(xi)$、$cos omega t$ の平均は0です。残るのは、$-g sin Theta$ と、右辺の最後の項です。最後の項には、いま求めた $xi$ を入れます。
    $ A omega^2 cos(Theta + beta) chevron.l xi cos omega t chevron.r = -(A^2 omega^2) / ell sin(Theta + beta) cos(Theta + beta) chevron.l cos^2 omega t chevron.r $
    $chevron.l thin chevron.r$ は1周期の平均です。$cos^2 omega t = (1 + cos 2 omega t) \/ 2$ の平均は $1 \/ 2$ なので、平均した方程式は次のとおりです。
    $ ell dot.double(Theta) = -g sin Theta - (A^2 omega^2) / (2 ell) sin(Theta + beta) cos(Theta + beta) $

    右辺は $Theta$ だけの関数なので、ポテンシャルエネルギーの形に書けます。両辺に $m ell$ をかけます。$sin^2 (Theta + beta)$ を $Theta$ で微分すると $2 sin(Theta + beta) cos(Theta + beta)$ なので、次のようにまとまります。
    $ m ell^2 dot.double(Theta) = -(dif U_"eff") / (dif Theta), quad U_"eff" (Theta) = -m g ell cos Theta + 1 / 4 m A^2 omega^2 sin^2 (Theta + beta) $

    #kotae[$xi approx -(A \/ ell) cos omega t sin(Theta + beta)$。\ $U_"eff" (Theta) = -m g ell cos Theta + (1 \/ 4) m A^2 omega^2 sin^2 (Theta + beta)$。]

    #strong[(3)]　揺れの強さを、単位のない数 $kappa = A^2 omega^2 \/ (2 g ell)$ で表します。すると
    $ U_"eff" / (m g ell) = -cos Theta + kappa / 2 sin^2 (Theta + beta) $
    で、グラフの形は $kappa$ だけで決まります（図2）。

    #zu([2], fig2, [有効ポテンシャル（縦の単位は $m g ell$）。青の実線は弱い揺れ（$kappa = 0.4$）、橙の破線は強い揺れ（$kappa = 2$）。塗った丸は谷で、安定なつり合い。左の白い丸は、強い揺れで山に変わった真下。])

    #strong[横に揺らすとき]は、$sin^2 (Theta + 90 degree) = cos^2 Theta$ です。$Theta$ で微分すると
    $ 1 / (m g ell) (dif U_"eff") / (dif Theta) = sin Theta - kappa sin Theta cos Theta = sin Theta (1 - kappa cos Theta) $
    です。0になるのは、$sin Theta = 0$ のところと、$kappa > 1$ のときの $cos Theta = 1 \/ kappa$ のところです。もう1回微分すると $cos Theta - kappa cos 2 Theta$ です。

    - 真下（$Theta = 0$）では $1 - kappa$ です。$kappa > 1$ で負になり、谷が山に変わって不安定になります。
    - $cos Theta_0 = 1 \/ kappa$ では、$cos 2 Theta_0 = 2 \/ kappa^2 - 1$ から $1 \/ kappa - kappa (2 \/ kappa^2 - 1) = kappa - 1 \/ kappa$ です。$kappa > 1$ なら正で、谷です。

    $kappa > 1$ は $A omega > sqrt(2 g ell)$ のことです。このとき、棒は左右どちらかへ傾いた角 $plus.minus Theta_0$ で、安定につり合います。

    #strong[縦に揺らすとき]は、傾きが $sin Theta (1 + kappa cos Theta)$、2階微分が $cos Theta + kappa cos 2 Theta$ です。逆さの位置 $Theta = 180 degree$ では、$cos Theta = -1$、$cos 2 Theta = 1$ なので、2階微分は $kappa - 1$ です。$kappa > 1$ なら谷になり、逆さの位置が安定になります。条件は、横のときと同じ $A omega > sqrt(2 g ell)$ です。真下では $1 + kappa > 0$ なので、いつでも安定です。

    #strong[1つの文にまとめます]。速い揺れが生んだ $sin^2 (Theta + beta)$ は、$Theta = -beta$ と $Theta = 180 degree - beta$ で0になり、いちばん小さくなります。どちらも、棒が、揺らす直線に重なる向きです。つまり「支点を速く揺らすと、棒は、揺らす向きにそろおうとする」と言えます。横に揺らせば棒は水平に近づき、縦に揺らせば真上でも立っていられます。重力にまさるほど強く揺らしたときに、その効果が見えてきます。

    #strong[数値]では、$A omega = sqrt(2 g ell) = sqrt(3.92) approx 1.98$~m/s が境です。
    $ omega = 1.98 / 0.010 = 198 "rad/s" approx 2.0 times 10^2 "rad/s", quad omega / (2 pi) approx 32 "Hz" $
    $sqrt(g \/ ell) = 7.0$~rad/s の約28倍で、$A \/ ell = 0.05$ なので、(2) で使った2つの条件も満たしています。

    #kotae[横：$A omega > sqrt(2 g ell)$ で真下が不安定になり、$cos Theta_0 = 2 g ell \/ (A^2 omega^2)$ の角 $plus.minus Theta_0$ が安定。\ 縦：同じ $A omega > sqrt(2 g ell)$ で、逆さの位置が安定。\ 速く揺らすと、棒は揺らす向きにそろおうとする。境は約 $2.0 times 10^2$~rad/s、約 32 Hz。]
  ]
  #verify(
    unit: [$m A^2 omega^2$ の単位は $"kg" dot "m"^2"/s"^2 = "J"$ で、$m g ell$ と同じです。$xi$ は $A \/ ell$ の形で、単位のない角です。],
    limit: [$A = 0$ なら $U_"eff" = -m g ell cos Theta$ で、ふつうの振り子に戻ります。横に揺らして $kappa$ を限りなく大きくすると、$cos Theta_0 = 1 \/ kappa -> 0$ で、棒は水平、つまり揺らす向きに重なります。],
    number: [横の揺れを、境の $sqrt(2)$ 倍（約 280 rad/s）にすると、$kappa = 2$ で $Theta_0 = 60 degree$ です。もとの運動方程式を、小さな時間の刻みで追っても、棒は 60° のまわりにとどまります。縦の揺れでは、真上の近くにとどまるのは境の 1.5 倍のときで、0.8 倍のときは倒れます。],
    other: [鉛直な直径のまわりに角速度 $Omega$ で回る、半径 $ell$ の輪に通したビーズと比べます。その有効ポテンシャルの回転の項は $-(1 \/ 2) m ell^2 Omega^2 sin^2 theta$ です。横に揺らすときの揺れの項は、$cos^2 Theta = 1 - sin^2 Theta$ から、定数を除いて $-(1 \/ 4) m A^2 omega^2 sin^2 Theta$ です。2つは、$Omega^2 = A^2 omega^2 \/ (2 ell^2)$ とすると同じ形です。ビーズが輪を登り始める条件 $Omega^2 > g \/ ell$ は、$A omega > sqrt(2 g ell)$ と一致します。],
  )
  #pitfall[
    #slip([「$cos omega t$ の平均は0だから、揺れの影響は平均すると消える」とする], [$theta$ も $cos omega t$ といっしょに揺れるので、2つの積の平均は0になりません。], [どんなに速く揺らしても、ふつうの振り子と同じになってしまいます。$xi$ を無視せずに $xi cos omega t$ の平均をとると、$-(A \/ (2 ell)) sin(Theta + beta)$ が残ることで気づけます。])
    #slip([$cos^2 omega t$ の平均を1とする], [$cos^2$ と $sin^2$ の平均は等しく、和が1なので、どちらも $1 \/ 2$ です。], [境が $A omega = sqrt(g ell)$、つまり 140 rad/s になります。グラフの形は同じなので、計算だけでは気づけません。平均を $(1 + cos 2 omega t) \/ 2$ から出しなおすと気づけます。])
    #slip([逆さの位置の近くで、重力の項を $-g (Theta - pi)$ とする], [$Theta = pi + delta$ では $sin Theta = -sin delta approx -delta$ なので、重力の項 $-g sin Theta$ は $+g delta$ です。], [$A = 0$ でも逆さの位置が安定になってしまいます。揺らさない棒が逆さに立ち続けないことで気づけます。])
  ]
  #further[
    付け加わった $(1 \/ 4) m A^2 omega^2 sin^2 (Theta + beta)$ は、速い揺れの運動エネルギー $(1 \/ 2) m ell^2 dot(xi)^2$ を、1周期で平均したものと同じです（$dot(xi) = (A omega \/ ell) sin omega t sin(Theta + beta)$ を入れると確かめられます）。棒は、細かい揺れの運動エネルギーが小さくてすむ向きへ、ゆっくり動いていくのです。
  ]
]
