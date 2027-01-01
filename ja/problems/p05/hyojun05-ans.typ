#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：楕円の道すじ（半分の幅 0.50 m と 0.30 m）。点は1周の 1/16 ごとの位置。2つの扇形は同じ時間（1/16 周）に掃く部分で、面積が等しい
#let fig-ell = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 7.0
  let P(u) = (0.5 * s * calc.cos(u), 0.3 * s * calc.sin(u))
  let sector(u0, u1, col) = {
    let pts = ((0, 0),)
    for i in range(0, 13) { pts.push(P(u0 + (u1 - u0) * i / 12)) }
    line(..pts, close: true, fill: col, stroke: none)
  }
  sector(0deg, 22.5deg, c.blue-l)
  sector(90deg, 112.5deg, c.orange-l)
  line((-4.0, 0), (4.35, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.4), (0, 2.65), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（m）])
  content((0, 2.71), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$（m）])
  curve(P, 0deg, 360deg, stroke: (paint: c.ink, thickness: 1.2pt))
  for u in (0deg, 22.5deg) { line((0, 0), P(u), stroke: (paint: c.blue, thickness: 0.7pt)) }
  for u in (90deg, 112.5deg) { line((0, 0), P(u), stroke: (paint: c.orange, thickness: 0.7pt)) }
  for k in range(16) { circle(P(22.5deg * k), radius: 0.055, fill: c.ink, stroke: none) }
  // 速度（長さは速さに比例。0.60 m/s と 1.0 m/s）
  arr((3.5, 0), (3.5, 0.6 * 1.7), color: c.green, w: 1.2pt)
  content((3.62, 0.75), anchor: "west", lab(fill: c.green)[$0.60$~m/s])
  arr((0, 2.1), (-1.7, 2.1), color: c.green, w: 1.2pt)
  content((-1.0, 2.2), anchor: "south", lab(fill: c.green)[$1.0$~m/s])
  content((3.62, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0.50$])
  content((0.1, 2.14), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$0.30$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((-0.1, -0.1), anchor: "north-east", lab[O])
})

#solution([5], level: "hyojun", title: [ばねの力で引かれて、楕円をえがく], aim: [成分ごとの単振動を合わせて道すじを作ること。角運動量の保存を、面積・時間・速さの3つの面から確かめること。], fuda: "5-5", back: [第5節の中心力と角運動量保存則、面積速度、第3巻第5節の単振動])[
  #plan[
    力 $-k bold(r)$ は、成分に分けると $-k x$ と $-k y$ です。$x$ の式に $y$ は出てこないので、2つの別々の単振動として解けます。2つの解から時刻を消すと、道すじの式になります。

    そのあとは、力がいつも O を向く（中心力である）ことを使います。O のまわりの角運動量は一定なので、値は、いちばん計算しやすい時刻0で決めてしまえます。
  ]
  #solve[
    #strong[(1)]　運動方程式 $m bold(a) = -k bold(r)$ を成分に分け、$m$ で割ります。
    $ (dif^2 x) / (dif t^2) = - k / m x, quad (dif^2 y) / (dif t^2) = - k / m y $
    どちらも単振動の式で、角振動数は同じ $omega = sqrt(k \/ m) = sqrt(2.0 \/ 0.50) = 2.0$~rad/s です。

    時刻0の条件に合わせます。
    - $x$ 成分は、位置が 0.50 m、速度が0なので、$cos$ の形です。$x = 0.50 cos omega t$
    - $y$ 成分は、位置が0、速度が 0.60 m/s なので、$sin$ の形です。$y = B sin omega t$ とおくと、時刻0の速度は $B omega$ なので、$B = 0.60 \/ 2.0 = 0.30$~m です。
    したがって、位置は次のとおりです（単位は m、$t$ の単位は s）。
    $ x = 0.50 cos 2.0 t, quad y = 0.30 sin 2.0 t $

    $cos^2 + sin^2 = 1$ を使って、時刻を消します。
    $ (x / 0.50)^2 + (y / 0.30)^2 = 1 $
    これは O を中心とする、横の半分の幅 0.50 m、縦の半分の幅 0.30 m の楕円です（図2）。$2.0 t$ が $2 pi$ だけ進むと元に戻るので、1周の時間は $T = 2 pi \/ 2.0 = pi$~s です。
    #kotae[$x = 0.50 cos 2.0 t$、$y = 0.30 sin 2.0 t$（m）。道すじは図2の楕円で、1周の時間は $pi approx 3.1$~s。]

    #zu([2], fig-ell, [道すじの楕円。黒い点は、1周の時間の $1 \/ 16$ ごとの位置。色をつけた2つの部分は、同じ $1 \/ 16$ 周のあいだに掃いた部分で、形はちがっても面積は等しい。緑は、いちばん遠い点といちばん近い点での速度。])

    #strong[(2)]　時刻0では、$bold(r)$ と $bold(v)$ が直交しています。角運動量の大きさは、距離と運動量の積です。
    $ |bold(L)| = m r v = 0.50 times 0.50 times 0.60 = 0.15 "kg" dot "m"^2"/s" $
    面積速度は $|bold(L)|$ を $2 m$ で割ったものなので
    $ (|bold(L)|) / (2 m) = 0.15 / (2 times 0.50) = 0.15 space "m"^2"/s" $
    です。力は O に向かう中心力なので、O のまわりのトルクは0で、どちらの値も時刻によりません。

    いっぽう、楕円の面積は $pi times 0.50 times 0.30 = 0.15 pi$（m²）です。これを1周の時間 $pi$~s で割ると、$0.15$~m²/s です。面積速度が一定だから、1周で掃いた全体の面積を時間で割っても、時刻0での値と一致するのです。
    #kotae[$|bold(L)| = 0.15$~kg·m²/s、面積速度は 0.15 m²/s。$0.15 pi \/ pi = 0.15$ で一致する。]

    #strong[(3)]　O からの距離の2乗を、(1) の解から計算します。$sin^2 = 1 - cos^2$ を使って、$cos$ だけにそろえます。
    $ r^2 = 0.25 cos^2 2.0 t + 0.09 sin^2 2.0 t = 0.09 + 0.16 cos^2 2.0 t $
    いちばん小さいのは $cos 2.0 t = 0$ のときで、$r = 0.30$~m、場所は $(0, plus.minus 0.30)$ です。

    ここでは $r$ が最小なので、$bold(r)$ と $bold(v)$ は直交しています。角運動量の保存から、距離と速さの積は時刻0と同じです。
    $ 0.30 v = 0.50 times 0.60 quad "より" quad v = 1.0 "m/s" $

    (1) の解を微分すると、速度は $(-1.0 sin 2.0 t, 0.60 cos 2.0 t)$ です。$cos 2.0 t = 0$ のとき $sin 2.0 t = plus.minus 1$ なので、速さは 1.0 m/s で、一致します。
    #kotae[いちばん近いのは $(0, plus.minus 0.30)$ で、速さは 1.0 m/s。]

    #strong[(4)]　出発の速さが $v_0$ なら、(1) と同じ計算で $y = (v_0 \/ omega) sin omega t$ です。縦の半分の幅は $v_0 \/ omega = v_0 \/ 2.0$ で、横の半分の幅は 0.50 m のまま変わりません。円になるのは、2つが等しいときです。
    $ v_0 / 2.0 = 0.50 quad "より" quad v_0 = 1.0 "m/s" $

    $v_0$ がこれより大きいと、縦の半分の幅が 0.50 m をこえ、楕円は縦に長くなります。O にいちばん近いのは、出発点 $(0.50, 0)$ と、反対側の $(-0.50, 0)$ です。

    1周の時間は $2 pi \/ omega = 2 pi sqrt(m \/ k)$ で、$v_0$ は入っていません。速く出発すると、道すじは長くなりますが、その分だけ速く動くので、1周の時間は同じ $pi$~s です。
    #kotae[円になるのは $v_0 = 1.0$~m/s。それより速いと、出発点と反対側の $(-0.50, 0)$ がいちばん近い。1周の時間は変わらない。]

    #strong[(5)]　面積速度が一定になるのに要るのは、「力が、決まった1点と物体を結ぶ直線に沿っている」ことだけです。このとき、その点のまわりのトルクが0になり、角運動量が変わりません。力の大きさが距離とともにどう変わるかも、その点が楕円のどこにあるかも、使っていません。
    #kotae[どちらの力も、決まった1点（O、太陽）に向かう中心力で、その点のまわりのトルクが0だから。]
  ]
  #verify(
    unit: [$k \/ m$ の単位は $("N/m")\/"kg" = "s"^(-2)$ なので、$omega = sqrt(k \/ m)$ は rad/s です。面積速度は $"kg" dot "m"^2"/s"$ を kg で割って $"m"^2"/s"$ です。],
    limit: [$v_0 -> 0$ とすると、縦の半分の幅は0に近づき、道すじは $x$ 軸の上の行き来になります。まっすぐなばねの単振動に戻り、角運動量も0です。],
    number: [力学的エネルギーでも確かめます。この力のポテンシャルエネルギーは $k r^2 \/ 2$ です。時刻0では $0.09 + 0.25 = 0.34$~J、いちばん近い点では $0.25 + 0.09 = 0.34$~J（運動エネルギー、ポテンシャルエネルギーの順）で、等しくなります。],
  )
  #pitfall[
    #slip([$r v$ が、道すじのどこでも一定だとする。], [一定なのは $r v sin alpha$（$alpha$ は $bold(r)$ と $bold(v)$ のなす角）です。$r v$ と書けるのは、2つが直交する点だけです。], [1周の $1 \/ 8$ だけ進んだ点では $r approx 0.41$~m、$v approx 0.82$~m/s で、積は約 0.34 です。時刻0の 0.30 と合いません。])
    #slip([角振動数を $k \/ m$（平方根なし）とする。], [$omega^2$ が $k \/ m$ です。], [$omega = 4.0$~rad/s とすると、縦の半分の幅は 0.15 m、1周の時間は $pi \/ 2$~s です。面積÷時間は 0.15 m²/s のままなので、(2) では気づけません。円になる速さが 2.0 m/s となり、そのとき円運動に要る力 $m v^2 \/ r = 4.0$~N が、ばねの力 $k r = 1.0$~N と合わないことで気づけます。])
    #slip([道すじが長いほど、1周に時間がかかると考える。], [O から離れるほど力が強くなり、速く動くからです。], [(4) の $T = 2 pi sqrt(m \/ k)$ に、$v_0$ が入っていないことを確かめます。])
  ]
  #further[
    O からの距離の2乗に反比例する引力でも、近くを回り続ける物体の道すじは楕円になります。そのときの力の中心は、楕円の中心からずれた点です。第6巻第6節「軌道の方程式」で導きます。
  ]
]
