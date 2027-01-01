#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// t0 = 2τ、V = 1、τ = 1 としたときの、来る波とおもりの動き
#let yin(t) = if t <= 0 { 0 } else if t <= 2 { t } else { 2 }
#let ym(t) = if t <= 0 { 0 } else if t <= 2 { t - (1 - calc.exp(-t)) } else { 2 - (1 - calc.exp(-2)) * calc.exp(-(t - 2)) }

// 図1：t0 = 2τ のときの y_in（破線）、y（実線）、y − y_in（点線）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.6, 0), (6.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25), (0, 2.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 2.56), anchor: "south", lab(size: 8pt, fill: c.sub)[ずれ])
  for (k, tx) in ((2, [$t_0 = 2 tau$]), (4, [$4 tau$]), (6, [$6 tau$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub, tx))
  }
  line((-0.06, 2 * sy), (0.06, 2 * sy), stroke: st)
  content((-0.12, 2 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  line((-0.5, 0), (0, 0), (2 * sx, 2 * sy), (6.3 * sx, 2 * sy), stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  curve(t => (t * sx, ym(t) * sy), 0, 6.3, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (t * sx, (ym(t) - yin(t)) * sy), 0, 6.3, n: 200, stroke: (paint: c.red, thickness: 1.2pt, dash: "densely-dotted"))
  content((1.25 * sx, 1.55 * sy), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$y_"in"$])
  content((2.55 * sx, 1.36 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$y$（おもり）])
  content((2.75 * sx, -0.5 * sy), anchor: "north-west", lab(size: 8pt, fill: c.red)[$y - y_"in"$（反射波）])
})

// 図2：時刻 4τ の弦の形。右は y(4τ − x/v)、左は h + (y − y_in)(4τ − |x|/v)
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.95
  let st = (paint: c.sub, thickness: 0.5pt)
  let shape(x) = if x >= 0 { ym(4 - x) } else { yin(4 - x) + ym(4 + x) - yin(4 + x) }
  line((-6.0 * sx, 0), (5.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.8 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-6.0 * sx, 2 * sy), (0, 2 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((-6.0 * sx - 0.08, 2 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$h$])
  curve(x => (x * sx, shape(x) * sy), -5.9, 5.5, n: 400, stroke: (paint: c.blue, thickness: 1.4pt))
  for (k, tx) in ((-4, [$-4 v tau$]), (-2, [$-2 v tau$]), (2, [$2 v tau$]), (4, [$4 v tau$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  circle((0, shape(0) * sy), radius: 0.1, fill: c.orange, stroke: none)
  content((0.1, shape(0) * sy + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.orange)[おもり])
  line((-2.5 * sx, 0.72 * sy), (-3.7 * sx, 0.72 * sy), stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((-2.4 * sx, 0.72 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[反射波（へこみ）])
  line((3.0 * sx, 1.3 * sy), (4.2 * sx, 1.3 * sy), stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content((4.3 * sx, 1.3 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[透過波])
})

#solution([1], level: "hatten", title: [弦についたおもりと、崩れる波の形], aim: [つなぎ目の条件に質量を入れて、おもりの動きを1本の微分方程式にまとめること。それを正弦波と「坂」の両方で解き、振動数による通りやすさの違いが、形の崩れとして現れることを読むこと。], fuda: "11-3, 11-7, 11-8, 3-4", back: [第3節のダランベールの解、第8節のつなぎ目の条件とインピーダンス、第7節のエネルギーの流れ、第3巻第4節の1階線形微分方程式])[
  #plan[
    おもりの左と右で弦の傾きが違うと、左右の張力の縦の成分に差が残り、その差がおもりを動かします。左の弦には来る波と反射波、右の弦には透過波だけがあるとおけば、ずれが続くことから、反射波も透過波も $y$ と $y_"in"$ で書けます。進む波では、傾きを点の速度に直せるので、運動方程式は $y$ だけの式になります。

    (2) は複素表示を入れます。(3) は、おもりの速度についての1階の微分方程式を2つの区間で解いて、つなぎます。はね返るエネルギーは、反射波の流れを時間で積分して求めます。
  ]
  #solve[
    #strong[(1)]　左の弦（$x < 0$）には、来る波 $f(x - v t)$ と、おもりではね返って左へ進む波があります。右の弦（$x > 0$）には、右へ進む透過波だけがあります。右の弦は限りなく長く、戻ってくる波がないからです。そこで
    $ u = f(x - v t) + g(x + v t) quad (x < 0), quad u = p(x - v t) quad (x > 0) $
    とおきます。

    弦は切れず、おもりは弦についているので、$x = 0$ では左のずれも右のずれも $y(t)$ に等しくなります。
    $ f(-v t) + g(v t) = y(t), quad p(-v t) = y(t) $
    $f(-v t) = y_"in" (t)$ なので、反射波が $x = 0$ に作るずれは $g(v t) = y - y_"in"$、透過波が作るずれは $y$ です。

    次に、傾きを点の速度に直します。右へ進む波 $f(x - v t)$ では、傾きは $f'$、点の速度は $-v f'$ なので、傾きは（速度）の $-1 \/ v$ 倍です。左へ進む波では、同じようにして $+1 \/ v$ 倍です。$x = 0$ での点の速度は、来る波、反射波、透過波の順に $dif y_"in" \/ upright(d) t$、$dif y \/ upright(d) t - upright(d) y_"in" \/ upright(d) t$、$dif y \/ upright(d) t$ です。おもりのすぐ左の傾きは、来る波と反射波の分を足して
    $ -1 / v (dif y_"in") / (dif t) + 1 / v ((dif y) / (dif t) - (dif y_"in") / (dif t)) = 1 / v ((dif y) / (dif t) - 2 (dif y_"in") / (dif t)) $
    で、すぐ右の傾きは $-(1 \/ v)(dif y \/ upright(d) t)$ です。

    右の弦がおもりを引く力の縦の成分は、右の傾きの $S$ 倍、左の弦が引く力の縦の成分は、左の傾きの $-S$ 倍です。$S \/ v = Z$ を使うと、運動方程式は
    $ M (dif^2 y) / (dif t^2) = -Z (dif y) / (dif t) - Z ((dif y) / (dif t) - 2 (dif y_"in") / (dif t)) = 2 Z ((dif y_"in") / (dif t) - (dif y) / (dif t)) $
    です。両辺を $2 Z$ で割って、$dif y \/ upright(d) t$ を左辺に移すと
    $ M / (2 Z) (dif^2 y) / (dif t^2) + (dif y) / (dif t) = (dif y_"in") / (dif t) $
    となり、求める形で $tau = M \/ (2 Z)$ です。

    右辺を0とすると、おもりは $-2 Z (dif y \/ upright(d) t)$ の力だけを受けます。左右の弦へ波を送り出すので、おもりにとって弦は、係数 $2 Z$ の抵抗のようにはたらくのです。

    #kotae[左右の張力の差から $M (dif^2 y \/ upright(d) t^2) = 2 Z (dif y_"in" \/ upright(d) t - upright(d) y \/ upright(d) t)$。$tau = M \/ (2 Z)$。]

    #strong[(2)]　$y_"in" = op("Re")[A upright(e)^(-ii omega t)]$、$y = op("Re")[C upright(e)^(-ii omega t)]$ とおきます。時刻で1回微分すると $-ii omega$ がかかるので、(1) の式は
    $ (-omega^2 tau - ii omega) C = -ii omega A $
    です。両辺を $-ii omega$ で割ると、$-omega^2 tau \/ (-ii omega) = omega tau \/ ii = -ii omega tau$ なので
    $ (1 - ii omega tau) C = A, quad "つまり" quad C / A = 1 / (1 - ii omega tau) $
    です。反射波が $x = 0$ に作るずれは $y - y_"in"$ なので、その複素振幅を $B = C - A$ とすると
    $ B / A = 1 / (1 - ii omega tau) - 1 = (ii omega tau) / (1 - ii omega tau) $
    となります。

    正弦波が運ぶ仕事率の平均は、振幅の2乗に $(1 \/ 2) Z omega^2$ をかけた値で、左右の弦のインピーダンスは同じ $Z$ です。そこで、仕事率の割合は、振幅の比の大きさの2乗です。$|1 - ii omega tau|^2 = 1 + omega^2 tau^2$ なので
    $ T = lr(|C / A|)^2 = 1 / (1 + omega^2 tau^2), quad R = lr(|B / A|)^2 = (omega^2 tau^2) / (1 + omega^2 tau^2) $
    です。$R + T = 1$ で、おもりのところでエネルギーは失われません。振動数が低い波はよく通り、高い波ほどはね返ります。

    数値を入れると、$tau = M \/ (2 Z)$ は、$0.40 times 10^(-3) \/ 0.40 = 1.0 times 10^(-3)$~s です。$T = 1 \/ 2$ になるのは $omega tau = 1$ のときで、そのときの振動数は $omega \/ (2 pi)$、つまり次の値です。
    $ 1 / (2 pi tau) = 1 / (6.28 times 1.0 times 10^(-3) "s") approx 160 "Hz" $

    #kotae[$T = 1 \/ (1 + omega^2 tau^2)$、$R = omega^2 tau^2 \/ (1 + omega^2 tau^2)$。半分だけ通るのは $omega = 1 \/ tau$ のときで、約 160 Hz。]

    #strong[(3)]　おもりの速度を $w = upright(d) y \/ upright(d) t$ と書くと、(1) の式は $tau (dif w \/ upright(d) t) + w = upright(d) y_"in" \/ upright(d) t$ という、$w$ についての1階線形微分方程式です。弦がおもりを引く力は有限なので、$w$ は途中で飛びません。はじめは止まっているので $w(0) = 0$、$y(0) = 0$ です。

    #strong[坂のあいだ]（$0 <= t <= t_0$）では、右辺は一定の $V$ です。特解 $w = V$ に、右辺を0とした式の解 $upright(e)^(-t \/ tau)$ の定数倍を足し、$w(0) = 0$ から定数を決めると
    $ w = V (1 - upright(e)^(-t \/ tau)) $
    です。$y(0) = 0$ なので、これを0から $t$ まで積分したものが $y$ です。
    $ y = V t - V tau (1 - upright(e)^(-t \/ tau)) $

    #strong[坂のあと]（$t >= t_0$）では、右辺は0なので、$w$ は $upright(e)^(-t \/ tau)$ に比例して小さくなります。$t = t_0$ で前の区間の値につながることから
    $ w = V (1 - upright(e)^(-t_0 \/ tau)) upright(e)^(-(t - t_0) \/ tau) $
    です。$t_0$ から $t$ まで積分して、$t_0$ での値 $V t_0 - V tau (1 - upright(e)^(-t_0 \/ tau))$ に足すと
    $ y &= V t_0 - V tau (1 - upright(e)^(-t_0 \/ tau)) + V tau (1 - upright(e)^(-t_0 \/ tau)) (1 - upright(e)^(-(t - t_0) \/ tau)) \
      &= h - V tau (1 - upright(e)^(-t_0 \/ tau)) upright(e)^(-(t - t_0) \/ tau) quad (h = V t_0) $
    です。おもりは遅れて動き出し、坂が終わったあと、ゆっくり高さ $h$ に近づきます。

    #strong[グラフと弦の形]。$t_0 = 2 tau$ では $h = 2 V tau$ です。$y$ は $t_0$ で $h - V tau times 0.865 approx 0.57 h$、時刻 $4 tau$ で $h - V tau times 0.865 times 0.135 approx 0.94 h$ です（図1）。$y - y_"in"$ は、$t_0$ まで $-V tau (1 - upright(e)^(-t \/ tau))$ と下がり、そのあと0へ戻ります。

    #zu([1], fig1, [$t_0 = 2 tau$ のとき。おもり（青）は、来る波（灰の破線）より遅れ、角のとれた形で動く。差 $y - y_"in"$（赤の点線）が、反射波の $x = 0$ でのずれ。])

    右の弦の点 $x$ は、$x = 0$ の動きを $x \/ v$ だけ遅れてくり返すので、時刻 $4 tau$ のずれは $y(4 tau - x \/ v)$ です。左の弦では、反射波が $abs(x) \/ v$ だけ遅れて届き、来る波はもう高さ $h$ のところが通っているので、ずれは $h$ に $y - y_"in"$ の時刻 $4 tau - abs(x) \/ v$ の値を足したものです。図1を、右へはそのまま左右を逆に、左へは $y - y_"in"$ を $h$ からのへこみとして写すと、図2になります。

    #zu([2], fig2, [時刻 $4 tau$ の弦の形（$t_0 = 2 tau$）。右へ進む透過波は、坂の始まりと終わりがなだらかになった。左へは、下向きのへこみ（反射波）が進む。])

    #strong[はね返るエネルギー]。エネルギーの流れの大きさは、$S$ に傾きと点の速度をかけた値です。進む波では、傾きの大きさが点の速度の大きさの $1 \/ v$ 倍なので、流れの大きさは、点の速度の2乗に $S \/ v = Z$ をかけた値になります。来る波では、速度 $V$ が $t_0$ のあいだ続くので、送ったエネルギーは $Z V^2 t_0$ です。

    反射波の速度は $w - upright(d) y_"in" \/ upright(d) t$ で、坂のあいだは $w - V = -V upright(e)^(-t \/ tau)$、坂のあとは $w$ です。$E_0 = upright(e)^(-t_0 \/ tau)$ と書くと、はね返るエネルギーは
    $ Z V^2 [integral_0^(t_0) upright(e)^(-2 t \/ tau) dif t + (1 - E_0)^2 integral_(t_0)^infinity upright(e)^(-2 (t - t_0) \/ tau) dif t]
      = (Z V^2 tau) / 2 [(1 - E_0^2) + (1 - E_0)^2] $
    です。角かっこの中は $(1 - E_0)(1 + E_0 + 1 - E_0) = 2 (1 - E_0)$ なので、はね返るエネルギーは $Z V^2 tau (1 - upright(e)^(-t_0 \/ tau))$ です。送ったエネルギー $Z V^2 t_0$ で割ると、割合は
    $ tau / t_0 (1 - upright(e)^(-t_0 \/ tau)) $
    です。$t_0 = 2 tau$ では $(1 \/ 2) times 0.865 approx 0.43$ です。

    #strong[急な坂とゆるやかな坂]。急な坂（$t_0$ が $tau$ よりずっと短い）では、$upright(e)^(-t_0 \/ tau) approx 1 - t_0 \/ tau$ なので、割合は1に近づき、ほとんどはね返ります。ゆるやかな坂では $upright(e)^(-t_0 \/ tau)$ が0に近く、割合は $tau \/ t_0$ で0に近づき、ほとんど通ります。このとき、はね返るエネルギーは $Z V^2 tau = (1 \/ 2) M V^2$ で、坂の長さによりません。

    (2) と結びつけます。運ばれるエネルギーは点の速度の2乗で決まり、来る波の速度は、高さ $V$、幅 $t_0$ の長方形です。幅の反比例関係から、そこに含まれる角振動数は、およそ $1 \/ t_0$ まで広がっています。

    ゆるやかな坂では、$1 \/ t_0$ が $1 \/ tau$ よりずっと小さいので、エネルギーのほとんどを $T approx 1$ の低い振動数の波が運び、通りぬけます。急な坂では、含まれる角振動数の範囲のほとんどが $1 \/ tau$ より大きいので、エネルギーのほとんどが $R approx 1$ ではね返ります。

    急な坂でも、角振動数が $1 \/ tau$ より低い部分は通ります。そのため、おもりは $tau$ ほどの時間をかけて、最後には高さ $h$ に着きます。角がとれて形が崩れるのは、角を作っていた高い振動数の部分だけが、はね返ってなくなるからです。

    #kotae[
      $0 <= t <= t_0$：$y = V t - V tau (1 - upright(e)^(-t \/ tau))$\
      $t >= t_0$：$y = V t_0 - V tau (1 - upright(e)^(-t_0 \/ tau)) upright(e)^(-(t - t_0) \/ tau)$\
      はね返る割合は $(tau \/ t_0)(1 - upright(e)^(-t_0 \/ tau))$（$t_0 = 2 tau$ で 0.43）。急な坂は高い振動数を多く含むのでほとんどはね返り、ゆるやかな坂は低い振動数だけなのでほとんど通る。
    ]
  ]
  #verify(
    unit: [$tau = M \/ (2 Z)$ は kg ÷ (kg/s) $=$ s で、時間です。$omega tau$ には単位がなく、$Z V^2 t_0$ は (kg/s)·(m/s)²·s $=$ kg·m²/s² $=$ J で、エネルギーです。],
    limit: [$M -> 0$ では $tau -> 0$ で、$T = 1$、$y = y_"in"$ となり、おもりのない弦に戻ります。$M -> infinity$ では $R = 1$、$B \/ A -> -1$ で、すべて逆さにはね返る固定端になります。],
    number: [$t_0 = 2 tau$ で、通りぬけるエネルギーを別に計算します。$w^2$ の時間の積分は、坂のあいだが約 $0.762 V^2 tau$、坂のあとが $(0.865 V)^2 tau \/ 2 approx 0.374 V^2 tau$ です。足して $Z$ をかけると、約 $1.14 Z V^2 tau$ です。これは送った $2 Z V^2 tau$ の 0.57 倍で、はね返る 0.43 と足すと1になります。],
  )
  #pitfall[
    #slip([左の弦がおもりを押す力に、来る波の分だけを入れ、反射波を忘れる。], [$M (dif^2 y \/ upright(d) t^2) = Z (dif y_"in" \/ upright(d) t - upright(d) y \/ upright(d) t)$ となり、$tau = M \/ Z$ と2倍になります。(2) の振動数は約 80 Hz になります。], [$R + T = 1$ は、この誤りでも成り立つので気づけません。左の弦のずれが $x = 0$ で $y_"in"$ のままになり、おもりのずれ $y$ とつながらないことで気づけます。])
    #slip([「半分だけ通る」を、振幅が半分のことだと考える。], [$abs(C \/ A) = 1 \/ 2$ からは $omega tau = sqrt(3)$、約 280 Hz が出ますが、エネルギーは振幅の2乗に比例します。], [その振動数で $T$ を計算すると $1 \/ 4$ で、半分ではありません。])
    #slip([坂が終わる $t_0$ に、おもりも高さ $h$ に着いて止まるとする。], [$t_0 = 2 tau$ では、おもりはまだ $0.57 h$ にいて、速度 $0.865 V$ で動いています。坂のあとの反射を落とすので、割合は 0.43 でなく 0.25 になります。], [速度が一瞬で0になるには、限りなく大きな力が要ることで気づけます。])
  ]
  #further[
    おもりの代わりに、$x = 0$ の点を、ばね定数 $K$ のばねでつり合いの位置へ引きもどすと、$T = 1 \/ (1 + (K \/ (2 Z omega))^2)$ となり、今度は低い振動数ほど通りません。量子力学の粒子の波が、1点だけにある障害を通るときの透過率も、これと同じ形です（第39巻第6節「デルタ関数ポテンシャル」）。
  ]
]
