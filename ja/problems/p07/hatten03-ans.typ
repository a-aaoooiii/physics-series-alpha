#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：ステーションから見た道筋。長さの単位は v/ω（v = 0.10 m/s で 88 m）、τ = ωt が 0〜2π。図1と同じ向きに、上が外向き x、左が進む向き y（横の座標は −y）
// 前へ：x = 2(1 − cos τ)、y = −3τ + 4 sin τ。外へ：x = sin τ、y = −2(1 − cos τ)
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.47
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (20.3 * u, 0), stroke: st)
  arr((0, 0), (-2.6 * u, 0), color: c.sub, w: 0.6pt, s: 0.4)
  line((0, -0.7 * u), (0, 4.6 * u), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 4.75 * u), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$（外向き）])
  content((-2.7 * u, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$y$（進む向き）])
  let P(t) = ((3 * t - 4 * calc.sin(t)) * u, 2 * (1 - calc.cos(t)) * u)
  curve(P, 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (2 * (1 - calc.cos(t)) * u, calc.sin(t) * u), 0, 2 * calc.pi, n: 90, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  // 1/4 周ごとの点
  for i in (1, 2, 3, 4) { circle(P(i * calc.pi / 2), radius: 0.06, fill: c.blue, stroke: none) }
  let m = 3 * calc.pi * u
  content((2 * m, -0.12), anchor: "north", lab(size: 8pt, fill: c.blue)[1周後：$3 v T$ 後ろ])
  content((m, 4 * u + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[前へ投げた工具])
  content((2.4 * u, -1.05 * u - 0.06), anchor: "north", lab(size: 8pt, fill: c.orange)[外へ投げた工具])
  line((m, 0), (m, 4 * u - 0.08), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((m + 0.08, 1.7 * u), anchor: "west", lab(size: 8pt, fill: c.sub)[$4 v \/ omega$])
  rect((-0.1, -0.07), (0.1, 0.07), fill: c.orange-l, stroke: (paint: c.ink, thickness: 0.8pt))
  content((-0.12, -0.24), anchor: "north-east", lab(size: 8pt)[ステーション])
})

#solution([3], level: "hatten", title: [前へ投げた工具は、1周すると後ろにいる], aim: [回転座標系で、引力・遠心力・コリオリ力を小さなずれの1次まで計算し、打ち消し合う部分を取り除くこと。得た運動を、慣性系の楕円軌道の周期で確かめること。], fuda: "7-6, 7-7, 7-8, 6-7", back: [第7節の遠心力とコリオリ力、第6節の宇宙ステーションの中の見かけの重力、第8節の片方の式を積分してもう片方に入れる計算、第6巻第7節の第3法則])[
  #plan[
    ステーションの場所では、引力と遠心力がちょうど打ち消し合っています。工具が少しずれると、2つの力の変わり方がちがうので、わずかな差が残ります。その差を1次の近似で求め、コリオリ力を足したものが (1) の式です。

    (2) は、$y$ の式を1回積分して $y'$ を $x$ で表し、$x$ の式に入れて、$x$ だけの単振動の式にします。(3) は、投げた瞬間の速さから全エネルギーを出し、長半径、周期の順に、もとの軌道からのずれを追います。
  ]
  #solve[
    #strong[(1)]　#strong[引力]。地球の中心から距離 $r$ の物体にはたらく引力の加速度の大きさは、$r^2$ に反比例します。ステーションは引力だけで半径 $r_0$、角速度 $omega$ の等速円運動をしているので、$r = r_0$ では $r_0 omega^2$ です。したがって、大きさは $r_0^3 omega^2 \/ r^2$ と書けます。

    向きは地球の中心、つまり、位置 $(r_0 + x, y)$ と反対の向きです。この向きの単位ベクトルは $-(r_0 + x, y) \/ r$ なので、引力の加速度は次のとおりです。
    $ -(r_0^3 omega^2) / r^3 (r_0 + x, space y), quad r = sqrt((r_0 + x)^2 + y^2) $

    $r^2 = r_0^2 (1 + 2 x \/ r_0 + dots.c)$ で、残りは $x \/ r_0$、$y \/ r_0$ の2次の項です。$1 \/ r^3 = (r^2)^(-3 \/ 2)$ なので、1次の近似 $(1 + s)^n approx 1 + n s$ を $s = 2 x \/ r_0$、$n = -3 \/ 2$ で使います。
    $ r_0^3 / r^3 approx 1 - 3 / 2 dot (2 x) / r_0 = 1 - (3 x) / r_0 $
    これを入れて、2次の項を落とすと、引力の加速度の2つの成分が出ます。
    $ "外向き：" quad &-omega^2 (r_0 + x) (1 - (3 x) / r_0) approx -omega^2 r_0 + 2 omega^2 x \
      "進む向き：" quad &-omega^2 y (1 - (3 x) / r_0) approx -omega^2 y $

    #strong[遠心力]。加速度は、軸（地球の中心）から遠ざかる向きに、距離の $omega^2$ 倍です。成分で書くと $(omega^2 r_0 + omega^2 x, space omega^2 y)$ です。引力と足すと、$omega^2 r_0$ と $omega^2 y$ が打ち消し合い、外向きの $3 omega^2 x$ だけが残ります。

    #strong[コリオリ力]。図1で、紙面から手前へ向かう向きを $z$ とすると、$x$、$y$、$z$ は右手の向きに並びます。軌道は反時計回りなので、$bold(omega) = (0, 0, omega)$ です。工具の速度は $(x', y', 0)$ なので、加速度は
    $ -2 bold(omega) times (x', y', 0) = -2 (-omega y', space omega x', 0) = (2 omega y', space -2 omega x', 0) $
    です。すべて足すと、示したい式になります。
    $ x'' = 3 omega^2 x + 2 omega y', quad y'' = -2 omega x' $

    #kotae[引力と遠心力の和は、1次の近似で外向きの $3 omega^2 x$ だけ。コリオリ力を足すと、示したい2つの式になる。]

    #strong[(2)]　2つの式には $x$ と $y$ が混ざっています。$y$ の式の両辺は、どちらも時刻の微分の形なので、そのまま1回積分できます。はじめの $y'$ の値を $w$ とします。$x(0) = 0$ なので
    $ y' = w - 2 omega x $
    です。これを $x$ の式に入れると、$x$ だけの式になります。
    $ x'' = 3 omega^2 x + 2 omega (w - 2 omega x) = -omega^2 x + 2 omega w = -omega^2 (x - (2 w) / omega) $
    $x - 2 w \/ omega$ が、角振動数 $omega$ の単振動をするという式です。工具は、$x = 2 w \/ omega$ を中心に、ステーションの1周と同じ周期で、外と内へ振れます。

    #strong[前へ投げたとき]。はじめの条件は $x(0) = 0$、$x'(0) = 0$、$w = v$ です。$x - 2 v \/ omega$ は、はじめの値が $-2 v \/ omega$、速度が0なので、$-(2 v \/ omega) cos omega t$ です。
    $ x = (2 v) / omega (1 - cos omega t) $
    これを $y' = v - 2 omega x$ に入れ、$y(0) = 0$ から積分します。
    $ y' = v - 4 v (1 - cos omega t) = -3 v + 4 v cos omega t, quad y = -3 v t + (4 v) / omega sin omega t $

    #strong[外へ投げたとき]。はじめの条件は $x(0) = 0$、$x'(0) = v$、$w = 0$ です。振れの中心は $x = 0$ なので
    $ x = v / omega sin omega t $
    です。$y' = -2 omega x = -2 v sin omega t$ を $y(0) = 0$ から積分します。
    $ y = -(2 v) / omega (1 - cos omega t) $

    #strong[道筋の形]（図2）。前へ投げた工具は、はじめだけ前へ進み、外側へ上がりながら後ろへ流れます。いちばん外では $x = 4 v \/ omega$ で、1周すると $x = 0$ に戻りますが、$y$ には $-3 v t$ の項があるので、1周ごとに $3 v T$ ずつ後ろへ離れていきます。

    外へ投げた工具では、$cos^2 omega t + sin^2 omega t = 1$ から時刻を消すと
    $ (x / (v \/ omega))^2 + ((y + 2 v \/ omega) / (2 v \/ omega))^2 = 1 $
    です。中心が $2 v \/ omega$ だけ後ろにあり、$x$ の向きの半分の長さが $v \/ omega$、$y$ の向きの半分の長さが $2 v \/ omega$ の楕円で、1周するとステーションに戻ってきます。

    #zu([2], fig2, [ステーションから見た工具の道筋（1周分）。図1と同じく、左が進む向き、上が外向き。前へ投げた工具（青。点は $1 \/ 4$ 周ごと）は、外側を通って後ろへ離れる。外へ投げた工具（橙の破線）は、楕円を描いて戻ってくる。])

    #strong[数値]。$T = 92 times 60 = 5520$~s、$omega = 2 pi \/ T approx 1.14 times 10^(-3)$~rad/s なので、$v \/ omega approx 88$~m です。前へ投げた工具は、1周後に
    $ 3 v T = 3 times 0.10 times 5520 = 1656 "m" approx 1.7 "km" $
    だけ後ろにあります。$sin omega T = 0$、$cos omega T = 1$ なので、高さはステーションと同じです。外へ投げた工具は、外と内へ 88 m ずつ振れ、後ろへ最大 $4 v \/ omega approx 351$~m まで離れたあと、1周後にはステーションに戻っています。どちらのずれも $r_0$ よりずっと小さく、近似と合います。

    #kotae[前へ：$x = (2 v \/ omega)(1 - cos omega t)$、$y = -3 v t + (4 v \/ omega) sin omega t$。1周後は約 1.7 km 後ろ。\ 外へ：$x = (v \/ omega) sin omega t$、$y = -(2 v \/ omega)(1 - cos omega t)$。後ろ側に楕円を描き、1周後はステーションの位置。]

    #strong[(3)]　慣性系で見たステーションの速さを $V = r_0 omega$ とします。投げた場所ではステーションに対して前向きに速さ $v$ なので、慣性系での工具の速さは $V + v$ です。$v$ は $V$ よりずっと小さいので、$v \/ V$ の1次まで残します。

    #strong[全エネルギー]。ステーションの円運動の式 $G M \/ r_0^2 = V^2 \/ r_0$ から、$G M = r_0 V^2$ です。工具の全エネルギーは
    $ 1 / 2 m (V + v)^2 - (G M m) / r_0 approx 1 / 2 m V^2 + m V v - m V^2 = -1 / 2 m V^2 (1 - (2 v) / V) $
    です。工具の軌道の長半径を $a$ とすると、これが $-G M m \/ (2 a) = -r_0 m V^2 \/ (2 a)$ に等しいので、長半径は $r_0$ より少し大きくなります。
    $ r_0 / a = 1 - (2 v) / V, quad a approx r_0 (1 + (2 v) / V) $

    #strong[周期]。周期の2乗は $a^3$ に比例し、半径 $r_0$ の円軌道の周期が $T$ です。工具の周期を $T_1$ とすると
    $ T_1 = T (a / r_0)^(3 \/ 2) approx T (1 + 3 / 2 dot (2 v) / V) = T (1 + (3 v) / V) $
    です。工具は、投げられた点に、ステーションより $3 v T \/ V$ だけ遅れて戻ってきます。

    ステーションが1周して投げた点に戻った瞬間、工具はその点の手前にいて、あと $3 v T \/ V$ の時間で着きます。工具の速さはほぼ $V$ なので、遅れの距離は次のとおりで、(2) と一致します。
    $ V dot (3 v T) / V = 3 v T $

    #strong[遅れる理由]。前へ押された工具は、エネルギーが増えるので、ステーションより大きな軌道に移ります。大きな軌道は、道のりが長いうえに、地球から遠いところでは引力が弱く、速さも遅くなります。そのため、1周にかかる時間が長くなり、同じ時間がたったとき、工具はステーションの後ろにいます。

    #kotae[長半径は $r_0 (1 + 2 v \/ V)$、周期は $T (1 + 3 v \/ V)$ に延び、遅れは $V times 3 v T \/ V = 3 v T$（$V = r_0 omega$）で、(2) と一致。\ 前へ押すとエネルギーが増えて大きな軌道に移り、1周に時間がかかるので後ろに遅れる。]
  ]
  #verify(
    unit: [$omega^2 x$ も $omega y'$ も $"m/s"^2$ で、$x''$ とそろいます。$v \/ omega$ は $("m/s") \/ ("1/s") = "m"$、$3 v T$ も m で、長さです。],
    limit: [$omega t$ が小さいうちは、$cos omega t approx 1$、$sin omega t approx omega t$ から、前へ投げた工具は $x approx 0$、$y approx v t$ です。投げた直後は、力がない場所と同じように、まっすぐ前へ進んで見えます。ずれて見えるのは、1周の時間 $T$ に比べて無視できない時間がたってからです。],
    number: [前へ投げた場合、$V = 2 pi r_0 \/ T = 2 pi times 6.8 times 10^6 \/ 5520 approx 7.7 times 10^3$~m/s です。周期の延びは $3 v T \/ V approx 0.21$~s で、このあいだに速さ $V$ で進む距離は約 1.7 km です。0.10 m/s のわずかな速さの差が、1周のあいだに、これだけの距離に育ちます。],
  )
  #pitfall[
    #slip([引力をどこでも $omega^2 r_0$ のままとし、遠心力の変化だけを入れる], [外側へずれると、遠心力が強くなるだけでなく、引力も弱くなります。引力の変化のほうが $2 omega^2 x$ で、遠心力の変化 $omega^2 x$ の2倍あります。], [$x'' = omega^2 x + 2 omega y'$ となり、$y'$ を消すと $x'' = -3 omega^2 x + 2 omega v$ です。振動の周期がステーションの1周と合わず、$1 \/ sqrt(3) approx 0.58$ 倍になります。工具は慣性系では閉じた軌道を回るのですから、ほぼ1周で同じ高さに戻るはずで、食いちがいに気づけます。])
    #slip([「前へ 0.10 m/s で投げたのだから、1周後は $v T = 552$~m 前にいる」とする], [ステーションの座標系は慣性系ではありません。速度をもつとコリオリ力で外へ押し上げられ、外へ動くと、コリオリ力で後ろへ押されます。], [慣性系で考えると、エネルギーが増えた工具の軌道は大きくなり、周期は延びます。先に戻ってくることはないので、前にいるという答えと合いません。])
  ]
  #further[
    前の宇宙船に追いつきたいときは、前へ加速するのではなく、いったん速さを落とします。小さな軌道に移って、周期が短くなるからです。(1) の $3 omega^2 x$ のうち、$2 omega^2 x$ は場所による引力のちがい、$omega^2 x$ は遠心力のちがいです。引力のちがいのほうは、第48巻第1節「等価原理」で、潮の満ち干を起こす力として扱います。
  ]
]
