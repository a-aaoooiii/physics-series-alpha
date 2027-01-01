#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：炎と一緒に動いて見た温度の分布。横は ξ/(D/V)、縦は w/U0
#let fig-w = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-4.3, 0), (5.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$xi$])
  line((0, -0.1), (0, sy + 0.55), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, sy + 0.6), anchor: "south", lab(size: 8pt, fill: c.sub)[$w(xi)$])
  line((-4.2, sy), (0, sy), stroke: (paint: c.red, thickness: 1.3pt))
  curve(q => (q * sx, sy * calc.exp(-q)), 0, 5, n: 100, stroke: (paint: c.red, thickness: 1.3pt))
  content((0.12, sy + 0.06), anchor: "south-west", lab[$U_0$])
  content((-2.2, sy + 0.08), anchor: "south", lab(size: 8pt)[うしろ：どこも $U_0$])
  content((1.55, 1.05), anchor: "west", lab(size: 8pt)[前：$U_0 ee^(-V xi \/ D)$])
  let y1 = sy * calc.exp(-1)
  line((0, y1), (1, y1), (1, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((-0.06, y1), (0.06, y1), stroke: st)
  content((-0.14, y1), anchor: "east", lab(size: 8pt, fill: c.sub)[$U_0 \/ ee approx 0.37 U_0$])
  line((1, -0.06), (1, 0.06), stroke: st)
  content((1, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$D \/ V$])
  circle((0, sy), radius: 0.06, fill: c.orange, stroke: none)
  content((0, -0.16), anchor: "north", lab(size: 8pt, fill: c.orange)[炎])
  arr((-3.6, 1.35), (-2.7, 1.35), color: c.red, w: 0.8pt, s: 0.4)
  content((-2.62, 1.35), anchor: "west", lab(size: 8pt, fill: c.red)[炎の進む向き])
})

#solution([2], level: "hyojun", title: [動く炎の前とうしろ], aim: [動く熱源と一緒に動く座標に移って、時刻によらない分布の問題に直すこと。熱が広がる速さと、熱源が進む速さの競争から、前に熱が出ていられる長さを読むこと。], fuda: "26-1, 26-3, 7-5", back: [第1節の方程式の分類とフーリエの法則、第3節の熱核の幅、第7巻第5節のガリレイ変換、第4巻第7節の多変数の連鎖律])[
  #plan[
    棒の上に立って見ると、温度は時刻とともに変わり続けます。炎と一緒に動いて見れば、分布は止まって見えるので、$xi = x - V t$ に取りかえて、時刻のない式にします。時刻のない式は2階の常微分方程式で、解には定数が2つ入ります。炎の位置では熱が入ってくるので、前とうしろでは定数が別々です。はるか前と、はるかうしろの条件で、それぞれ選びます。
  ]
  #solve[
    #strong[(1)]　$u(x, t) = w(xi, t)$ の $xi$ は、$x$ と $t$ の両方を含みます。$xi = x - V t$ から $partial xi \/ partial x = 1$、$partial xi \/ partial t = -V$ なので、連鎖律で
    $ (partial u) / (partial x) = (partial w) / (partial xi), quad (partial^2 u) / (partial x^2) = (partial^2 w) / (partial xi^2) $
    です。$t$ で微分するときは、$xi$ を通した変化と、$w$ が直接 $t$ による変化の両方があるので
    $ (partial u) / (partial t) = (partial w) / (partial t) - V (partial w) / (partial xi) $
    です。拡散方程式に入れて、$V$ の項を右辺に移すと
    $ (partial w) / (partial t) = D (partial^2 w) / (partial xi^2) + V (partial w) / (partial xi) $
    になります。炎と一緒に動いて見ると、棒は速さ $V$ でうしろへ流れていきます。$V partial w \/ partial xi$ は、その流れが温度の分布を運ぶ分です。

    2階の項は $D partial^2 w \/ partial xi^2$ だけです。$partial^2 w \/ partial xi partial t$ と $partial^2 w \/ partial t^2$ の項はないので、分類に使う $B^2 - A C$（ここの $C$ は2階の項の係数で、熱容量ではありません）は $0^2 - D times 0 = 0$ です。新しく増えた $V$ の項は1階なので、型を変えません。
    #kotae[$partial w \/ partial t = D thin partial^2 w \/ partial xi^2 + V partial w \/ partial xi$。放物型のまま。]

    #strong[(2)]　時刻によらないので $partial w \/ partial t = 0$ です。$xi$ での微分を「′」で書くと
    $ D w'' + V w' = 0 quad "つまり" quad (w')' = -V / D w' $
    です。$w'$ は、変わる割合が自分の大きさに比例するので、$ee^(-V xi \/ D)$ の定数倍です。もう1回積分すると、$A$、$B$ を定数として、次の形になります。
    $ w = A + B ee^(-V xi \/ D) $

    前（$xi > 0$）では、$xi -> infinity$ で指数関数が0に近づき、$w -> A$ です。はるか前は 0~℃ なので $A = 0$、炎の位置で $w(0) = U_0$ なので $B = U_0$ です。

    うしろ（$xi < 0$）では、$xi -> -infinity$ で $ee^(-V xi \/ D)$ が限りなく大きくなります。温度は有限なので $B = 0$ で、$w(0) = U_0$ から $A = U_0$ です。うしろでは、どこも同じ温度になります。側面が断熱されていて熱の逃げ場がないので、一度温まった棒は冷めないのです。グラフは図2です。
    #kotae[前は $w = U_0 ee^(-V xi \/ D)$、うしろは $w = U_0$（図2）。]

    #strong[(3)]　フーリエの法則から、$+x$ の向きの熱の流れの密度は $-kappa partial u \/ partial x = -kappa w'$ です。炎のすぐ前では $w' = -(V \/ D) U_0$ なので
    $ -kappa w' = kappa V / D U_0 = C V U_0 $
    です（$kappa = C D$ を使いました）。炎のすぐうしろでは $w' = 0$ なので、流れは0です。

    炎をはさむごく短い区間を考えると、その中の熱の量はごくわずかなので、炎から入った熱は、すべて両側へ流れ出ていきます。うしろへは流れないので、1秒に与える熱は、前へ流れ出る分だけです。
    $ S_0 (C V U_0 - 0) = C S_0 V U_0 $

    別の数え方をします。1秒のあいだに、炎は長さ $V$ だけ進みます。図2の分布はそのまま前へずれるので、棒全体で見ると、$U_0$ まで温まった部分が長さ $V$ だけ伸びます。新しく温まる体積は $S_0 V$ で、これを 0~℃ から $U_0$ まで温めるのに要る熱が、ちょうど $C S_0 V U_0$ です。
    #kotae[$C S_0 V U_0$。1秒に、長さ $V$ の棒を新しく $U_0$ まで温める熱に等しい。]

    #strong[(4)]　前の分布が $U_0 \/ ee$ になるのは、$V xi \/ D = 1$ のところです。
    $ xi = D / V = (2.0 times 10^(-5)) / (1.0 times 10^(-3)) = 2.0 times 10^(-2) "m" $
    つまり 2.0 cm です。

    幅と距離が等しいとき、$sqrt(2 D t) = V t$ の両辺を2乗して $2 D t = V^2 t^2$ です。$t > 0$ なので、$V^2 t$ で割って
    $ t = (2 D) / V^2 = (2 times 2.0 times 10^(-5)) / (1.0 times 10^(-3))^2 = 40 "s" $
    です。そのときの距離は $V t = 2 D \/ V = 4.0$~cm です。

    熱の広がりは $sqrt(t)$ に比例し、炎の進みは $t$ に比例します。点火してから 40 s くらいまでは、熱の広がりのほうが長く、熱は炎より先へ出ていきます。そのあとは、炎の進む距離のほうが長くなります。

    広がる速さで言うこともできます。幅を $ell = sqrt(2 D t)$ とすると、$ell^2 = 2 D t$ の両辺を $t$ で微分して $2 ell thin dif ell \/ upright(d) t = 2 D$、つまり
    $ (dif ell) / (dif t) = D / ell $
    です。熱は、近くへは速く、遠くへは遅く広がります。この速さが $V$ と等しくなるのが、$ell = D \/ V$ です。これより遠くへ出ようとする熱は、炎に追いつかれます。そのため、炎の前に目立って熱が出ている長さは、いつまでも $D \/ V$ くらいのままです。
    #kotae[2.0 cm。$t = 2 D \/ V^2 = 40$~s、距離は 4.0 cm。熱の広がりは $sqrt(t)$ に比例して遅くなっていき、$t$ に比例して進む炎に追いつかれるから。]
  ]
  #zu([2], fig-w, [炎と一緒に動いて見た温度の分布。前では、長さ $D \/ V$ ごとに $1 \/ ee$ 倍になる。うしろでは一定。])
  #verify(
    unit: [$D \/ V$ は m²/s を m/s で割って m、$D \/ V^2$ は m²/s を m²/s² で割って s です。$C S_0 V U_0$ は、J/(m³·K)、m²、m/s、K の積で J/s です。],
    limit: [$V$ を大きくすると、$D \/ V$ は0に近づき、炎が来るまで前はまったく温まりません。$V$ を小さくすると、前の分布はなだらかになって、遠くまで温まります。与える熱 $C S_0 V U_0$ は、$V -> 0$ で0に近づきます。],
    other-label: [熱核での確かめ],
    other: [時間 $s$ だけ前に、短い時間 $dif s$ のあいだに与えた熱は、$integral u dif x = V U_0 dif s$ の分の温度を作り、その点は今、炎から $V s$ だけうしろにあります。過去の分を熱核 $G$ で足し合わせると、今の炎の位置の温度は
    $ integral_0^infinity V U_0 G(V s, s) dif s = (V U_0) / sqrt(4 pi D) integral_0^infinity s^(-1\/2) ee^(-V^2 s \/ (4 D)) dif s $
    です。$s = q^2$ とおくとガウス積分になり、積分は $sqrt(4 pi D) \/ V$ です。全体は $U_0$ で、合っています。],
  )
  #pitfall[
    #slip([分布が変わらないので、$partial u \/ partial t = 0$ とする], [変わらないのは、炎と一緒に動いて見た $w$ です。棒の決まった点の温度 $u$ は、炎が近づくと上がります。], [$partial^2 u \/ partial x^2 = 0$ から分布は直線になり、炎の位置で $U_0$、はるか前で0という2つの条件を、同時に満たせません。])
    #slip([(1) で $V$ の項の符号を逆にする], [$partial xi \/ partial t = -V$ なので、$-V partial w \/ partial xi$ は左辺に出ます。右辺へ移すと正になります。], [$A + B ee^(+V xi \/ D)$ が (2) の解になります。前で0に近づくには $A = B = 0$ しかなく、炎の位置で $U_0$ にできないので気づけます。])
    #slip([(3) で、うしろへも同じだけ流れるとして2倍する], [うしろの温度は一定で、傾きがありません。], [$2 C S_0 V U_0$ になり、1秒に長さ $V$ を温める熱の2倍です。余った熱の行き先がありません。])
  ]
  #further[
    本当の棒は、側面からも冷めます。$xi$ の式に、温度に比例して冷める項 $-gamma w$（$gamma > 0$）を加えると、$ee^(p xi)$ の $p$ は $D p^2 + V p - gamma = 0$ の2つの根になります。根の積は $-gamma \/ D < 0$ なので、1つは負、1つは正です。前では負の根、うしろでは正の根を選ぶので、うしろの温度も、炎から離れるほど下がっていきます。
  ]
]
