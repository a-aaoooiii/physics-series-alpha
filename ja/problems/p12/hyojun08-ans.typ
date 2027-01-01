#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：同じ運動を、(a) 慣性系と (b) 皿の上で見る。番号 0〜4 は Ωt = 0, 45, 90, 135, 180 度
#let fig-two = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let k = 1.9
  let axes(ox, xl, yl) = {
    line((ox - 2.2, 0), (ox + 2.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.6), (ox, 1.6), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 2.8, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
    content((ox, 1.65), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  }
  // (a)
  axes(0, [$x$], [$y$])
  line((-k, 0), (k, 0), stroke: (paint: c.blue, thickness: 1.8pt))
  arr((0.75 * k, 0.5), (0.3 * k, 0.5), color: c.blue, w: 1pt)
  for (i, t) in (0deg, 45deg, 90deg, 135deg, 180deg).enumerate() {
    let q = (k * calc.cos(t), 0)
    circle(q, radius: 0.085, fill: c.orange, stroke: none)
    content((q.at(0) + if i == 2 { 0.16 } else { 0 }, -0.16), anchor: "north", lab(size: 8.5pt, fill: c.orange)[#i])
  }
  content((k, 0.12), anchor: "south", lab(size: 8pt)[$x_0$])
  content((-k, 0.12), anchor: "south", lab(size: 8pt)[$-x_0$])
  content((0, -1.75), anchor: "north", lab(size: 8.5pt)[(a) 慣性系で見る])
  // (b)
  let ox = 6.7
  axes(ox, [$X$], [$Y$])
  circle((ox + k / 2, 0), radius: k / 2, stroke: (paint: c.blue, thickness: 1.8pt), fill: none)
  circle((ox + k / 2, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((ox + k / 2, 0.08), anchor: "south", lab(size: 8pt)[中心])
  let P(t) = (ox + k * calc.cos(t) * calc.cos(t), -k * calc.cos(t) * calc.sin(t))
  let labs = (([0、4], "south-west", 0.08, 0.1), ([1], "north", 0, -0.14), ([2], "south-east", -0.12, 0.1), ([3], "south", 0, 0.14))
  for (i, t) in (0deg, 45deg, 90deg, 135deg).enumerate() {
    let q = P(t)
    circle(q, radius: 0.085, fill: c.orange, stroke: none)
    let (tx, an, dx, dy) = labs.at(i)
    content((q.at(0) + dx, q.at(1) + dy), anchor: an, lab(size: 8.5pt, fill: c.orange, tx))
  }
  // 進む向き（時計回り）
  arc((ox + k / 2, 0), start: -25deg, stop: -65deg, radius: k / 2 + 0.22, anchor: "origin", stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((ox, -1.75), anchor: "north", lab(size: 8.5pt)[(b) 皿の上で見る])
})

#solution([8], level: "hyojun", title: [回るくぼんだ皿の上の玉], aim: [回転系のラグランジアンの項どうしが打ち消し合うことを見つけ、残ったコリオリ力だけの運動を読むこと。同じ運動を、2つの座標系で描き分けること。], fuda: "12-9, 7-7", back: [第9節の回転系のラグランジアン、第7巻第7節のコリオリ力と遠心力])[
  #plan[
    遠心力の項 $(1 \/ 2) m Omega^2 (X^2 + Y^2)$ と、重力の項 $-m g z = -m g (X^2 + Y^2) \/ (2 a)$ は、どちらも $X^2 + Y^2$ に比例し、符号が逆です。皿の形がちょうどよければ、2つは消えます。残る力はコリオリ力だけで、速度に垂直です。

    (2) と (4) では、同じ運動を慣性系から見直します。なめらかな皿は、面に垂直な力しか出しません。その力は、皿が回っていても止まっていても同じです。
  ]
  #solve[
    #strong[(1)]　高さ $z = (X^2 + Y^2) \/ (2 a)$ を時刻で微分すると $dot(z) = (X dot(X) + Y dot(Y)) \/ a$ です。これを入れて、$X^2 + Y^2$ の項をまとめます。
    $ L = 1 / 2 m (dot(X)^2 + dot(Y)^2) + (m (X dot(X) + Y dot(Y))^2) / (2 a^2) + m Omega (X dot(Y) - Y dot(X)) + 1 / 2 m (Omega^2 - g / a) (X^2 + Y^2) $
    $Omega^2 = g \/ a$ のとき、最後の項が消えます。遠心力の項と重力の項が打ち消し合ったのです。

    残った項は、どれも $dot(X)$ や $dot(Y)$ の1次か2次です。$X$、$Y$ が一定なら、次の2つはどちらも0です。
    - $partial L \/ partial X$ と $partial L \/ partial Y$：どの項にも $dot(X)$ か $dot(Y)$ がかけ算で残るので0です。
    - $partial L \/ partial dot(X)$ と $partial L \/ partial dot(Y)$ の時間微分：$X$、$Y$、$dot(X)$、$dot(Y)$ がどれも変わらないので0です。
    したがって、$X$、$Y$ が一定の動きは、値が何であっても、ラグランジュ方程式を満たします。皿に対して止まった玉は、どこでも止まったままでいられます。
    #kotae[$Omega^2 = g \/ a$ のとき、遠心力の項と重力の項が打ち消し合う。残る項は速度を含むので、$X$、$Y$ が一定の動きは、どこでも方程式を満たす。]

    #strong[(2)]　皿に対して止まった玉は、慣性系から見ると、軸のまわりを角速度 $Omega$ で回る等速円運動をしています。

    軸からの距離が $s$ なら、中心に向かう力 $m Omega^2 s$ が必要です。これを出しているのは、皿の垂直抗力の水平の成分です。皿の面が水平となす角を $alpha$ とすると、$tan alpha$ は皿の傾き $upright(d) z \/ upright(d) s = s \/ a$ です。垂直抗力 $N$ の鉛直の成分は重力とつり合うので $N cos alpha = m g$ で、水平の成分は
    $ N sin alpha = m g tan alpha = (m g) / a s $
    です。これが $m Omega^2 s$ と等しいのは $Omega^2 = g \/ a$ のときで、$s$ にはよりません。(1) と同じ条件です。

    皿の回転は、玉の運動そのものには影響しません。皿は回転対称で、なめらかなので、玉を押す力は、皿が回っていても止まっていても同じです。$Omega$ が決めているのは、「どんな速さで回る人から見るか」です。玉が角速度 $sqrt(g \/ a)$ で円を描いているとき、同じ角速度で回る皿から見れば、玉は止まって見えます。
    #kotae[軸のまわりを角速度 $Omega$ で回る等速円運動。必要な力は、垂直抗力の水平の成分。\ 皿の回転は、玉の運動には影響しない。変わるのは、見る座標系。]

    #strong[(3)]　$dot(z)^2$ の項を無視し、$Omega^2 = g \/ a$ とすると、ラグランジアンは
    $ L = 1 / 2 m (dot(X)^2 + dot(Y)^2) + m Omega (X dot(Y) - Y dot(X)) $
    です。$X$ について偏微分すると、次のとおりです。
    $ (partial L) / (partial dot(X)) = m dot(X) - m Omega Y, quad (partial L) / (partial X) = m Omega dot(Y) $
    1つ目を時刻で微分して2つ目を引くと、$X$ の方程式は $m dot.double(X) - 2 m Omega dot(Y) = 0$ です。$Y$ も同じように計算して、2本の方程式は次のようになります。
    $ dot.double(X) = 2 Omega dot(Y), quad dot.double(Y) = -2 Omega dot(X) $

    右辺の加速度 $2 Omega (dot(Y), -dot(X))$ は、速度 $(dot(X), dot(Y))$ との内積が $2 Omega (dot(Y) dot(X) - dot(X) dot(Y)) = 0$ なので、いつも速度に垂直です。だから速さは変わらず、$V$ のままです。加速度の大きさも、いつも $2 Omega V$ で一定です。

    速さが一定で、速度に垂直な加速度の大きさも一定なら、速度の向きは一定の割合で変わり続けます。これは等速円運動です。半径を $rho$ とすると、中心向きの加速度は $V^2 \/ rho$ なので
    $ V^2 / rho = 2 Omega V, quad "つまり" quad rho = V / (2 Omega) $
    で、角速度の大きさは $V \/ rho = 2 Omega$ です。

    回る向きは、$X$ の正の向きに動く瞬間を見るとわかります。$dot(X) > 0$、$dot(Y) = 0$ なら $dot.double(Y) < 0$ で、進む向きの右へ曲がります。右へ曲がり続けるので、時計回り、つまり皿の回転と逆の向きです。

    $a = 2.45$~m では、$Omega^2 = 9.8 \/ 2.45 = 4.0$ から $Omega = 2.0$~rad/s です。半径 $rho$ と周期は、次の値です。
    $ rho = 0.20 / (2 times 2.0) = 0.050 "m", quad (2 pi) / (2 Omega) = pi / 2.0 approx 1.6 "s" $
    皿が1回転する時間は $2 pi \/ Omega approx 3.1$~s なので、玉は、皿が半回転するあいだに円を1周します。
    #kotae[$dot.double(X) = 2 Omega dot(Y)$、$dot.double(Y) = -2 Omega dot(X)$。加速度は速度に垂直で、大きさ $2 Omega V$ が一定。\ 半径 $V \/ (2 Omega)$、時計回りに角速度 $2 Omega$。数値では 5.0 cm、約 1.6 s。]

    #strong[(4)]　慣性系では、玉にはたらく力は重力と垂直抗力だけです。最下点の近くのポテンシャルエネルギーは $m g (x^2 + y^2) \/ (2 a)$ なので、方程式は
    $ dot.double(x) = - g / a x = -Omega^2 x, quad dot.double(y) = -Omega^2 y $
    です。どちらも単振動で、$x(0) = x_0$、$y(0) = 0$、速度0から
    $ x = x_0 cos Omega t, quad y = 0 $
    です。玉は、直線の上を往復します。

    これを問題文の関係式に入れて、$X$ と $Y$ に直します。$y = 0$ なので、$sin$ や $cos$ が $x$ にかかる項だけが残ります。そのあと、倍角の公式で $2 Omega t$ の式に書きかえます。
    $ X &= x_0 cos^2 Omega t = x_0 / 2 + x_0 / 2 cos 2 Omega t \
      Y &= -x_0 cos Omega t sin Omega t = -x_0 / 2 sin 2 Omega t $
    これは、中心が $(x_0 \/ 2, 0)$、半径が $x_0 \/ 2$ の円の上を、角速度 $2 Omega$ で時計回りに回る動きです。

    図2に、5つの時刻の位置を並べます。慣性系で中心を通る瞬間（$Omega t = 90°$）には、皿の上でも中心 $X = Y = 0$ を通ります。慣性系で反対側の端 $-x_0$ に着いたとき（$Omega t = 180°$）は、皿がちょうど半回転しています。そのため、皿の上では、はじめと同じ点に戻って見えます。
    #kotae[慣性系では $x = x_0 cos Omega t$、$y = 0$ の往復。\ 皿の上では、中心 $(x_0 \/ 2, 0)$、半径 $x_0 \/ 2$ の円を、角速度 $2 Omega$ で時計回り（図2）。]

    #zu([2], fig-two, [同じ運動を、(a) 慣性系と (b) 皿の上で見たもの。番号0〜4は、$Omega t = 0$、45°、90°、135°、180° の位置。慣性系で端から端まで動くあいだに、皿の上では円を1周する。])
  ]
  #verify(
    unit: [$g \/ a$ は（m/s²）÷ m = 1/s² で、$Omega^2$ と同じ単位です。$V \/ (2 Omega)$ は（m/s）÷（1/s）= m で、長さです。],
    limit: [$V -> 0$ とすると、円の半径 $V \/ (2 Omega)$ は0になり、玉は止まったままです。(1) の「どこに置いても止まったまま」に戻ります。],
    number: [(4) を (3) の式で確かめます。はじめ、慣性系で止まっている玉は、皿から見ると、皿の動く速さ $Omega x_0$ で逆向き（$Y$ の負の向き）に動いています。$V = Omega x_0$ を入れると、半径は $V \/ (2 Omega) = x_0 \/ 2$ で、(4) の円の半径と一致します。],
  )
  #pitfall[
    #slip([$Omega^2 = g \/ a$ なら、玉を静かに（慣性系で速度0で）置いても、皿に対して止まっていると考える。], [皿に対して止まるには、慣性系で、皿と同じ速さ $Omega s$ で回っていなければなりません。], [これは、ちょうど (4) の置き方です。玉は止まらず、慣性系では往復し、皿の上では円を描きます。])
    #slip([コリオリ力の2を落として、半径を $V \/ Omega$、角速度を $Omega$ とする。], [$X$ の方程式の $m Omega dot(Y)$ は、$partial L \/ partial X$ からと、$partial L \/ partial dot(X)$ の時間微分からの、2か所から出ます。], [半径 10 cm、周期 3.1 s になります。(4) の玉では $V = Omega x_0$ なので半径が $x_0$ になり、円は中心 O を通りません。(4) の円は $Omega t = 90°$ で O を通ります。])
    #slip([皿が反時計回りだから、皿の上の円も反時計回りだとする。], [コリオリ力は、反時計回りの系では、進む向きの右向きです。], [問題の (4) の玉は、慣性系で止まったところから始まります。反時計回りに回る皿からは、はじめ $Y$ の負の向き（時計回り）に動いて見えます。])
  ]
  #further[
    容器の水を一定の角速度 $Omega$ で回すと、水面は $z = Omega^2 s^2 \/ (2 g)$ の形になります。これは $a = g \/ Omega^2$ の皿と同じ形で、(1) のとおり、水面のどこにある水も、容器といっしょに回ったまま止まっていられます。回る地球の海や大気の動きでも、重力と遠心力の打ち消し合ったあとに残るコリオリ力が、流れの向きを決めます。
  ]
]
