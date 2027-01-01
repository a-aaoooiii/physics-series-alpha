#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：S(h) のグラフ（m = 0.20 kg、τ = 1.0 s、g = 9.8 m/s²）。青：放物線の候補 S = 0.5333h² − 1.3067h、橙の破線：三角形の候補 S = 0.4h² − 0.98h
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.0
  let sy = 3.1
  let st = (paint: c.sub, thickness: 0.5pt)
  let S1(h) = 0.2 * (8 / 3 * h * h - 2 / 3 * 9.8 * h)
  let S2(h) = 0.2 * (2 * h * h - 0.5 * 9.8 * h)
  line((-0.2, 0), (2.62 * sx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.0 * sy), (0, 0.28 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.62 * sx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$h$（m）])
  content((0, 0.28 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$S$（$"J" dot "s"$）])
  for (k, tx) in ((0.5, [0.5]), (1.0, [1.0]), (1.5, [1.5]), (2.0, [2.0])) {
    line((k * sx, -0.05), (k * sx, 0.05), stroke: st)
    content((k * sx, 0.12), anchor: "south", lab(size: 8pt, fill: c.sub, tx))
  }
  for (k, tx) in ((-0.2, [−0.2]), (-0.4, [−0.4]), (-0.6, [−0.6]), (-0.8, [−0.8])) {
    line((-0.05, k * sy), (0.05, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((1.225 * sx, 0), (1.225 * sx, S2(1.225) * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(S1, 0, 2.55, sx: sx, sy: sy, n: 80, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(S2, 0, 2.55, sx: sx, sy: sy, n: 80, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  circle((1.225 * sx, S1(1.225) * sy), radius: 0.08, fill: c.red, stroke: none)
  circle((1.225 * sx, S2(1.225) * sy), radius: 0.08, fill: c.red, stroke: none)
  content((1.225 * sx, S1(1.225) * sy - 0.14), anchor: "north", lab(size: 8pt, fill: c.red)[(1.225, −0.80)])
  content((1.225 * sx, S2(1.225) * sy - 0.12), anchor: "north", lab(size: 8pt, fill: c.red)[(1.225, −0.60)])
  content((2.02 * sx, S1(2.02) * sy - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[(1) の動き方])
  content((1.6 * sx, -0.38 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[(3) の動き方])
})

#solution([5], level: "kihon", title: [ボールは、なぜその高さまで上がるのか], aim: [作用を「1つの数 $h$ の関数」にして、停留する $h$ から動きを決めること。候補を限ったときの停留が、いつも実際の動きとは限らないことを見ること。], fuda: "12-5", back: [第5節のラグランジアンと作用、最小作用の原理])[
  #plan[候補の動き方を、数 $h$ を1つ決めれば決まる形にすると、作用は $h$ のふつうの関数になり、微分して0とおけば停留点が見つかります。運動エネルギーの項は $h$ の2乗、ポテンシャルエネルギーの項は $h$ の1乗に比例することに注目します。(3) では、停留点を求めたあと、候補の範囲の外へずらしたらどうなるかを考えます。]
  #solve[
    #strong[(1)]　$z_h = (4 h \/ tau^2)(tau t - t^2)$ を時刻で微分すると、$dot(z)_h = (4 h \/ tau^2)(tau - 2 t)$ です。運動エネルギーの項を積分します。$(tau - 2 t)^2$ の原始関数の1つは $-(tau - 2 t)^3 \/ 6$ なので、0から $tau$ までの積分は $tau^3 \/ 6 + tau^3 \/ 6 = tau^3 \/ 3$ です。
    $ integral_0^tau 1 / 2 m dot(z)_h^2 dif t = 1 / 2 m dot (16 h^2) / tau^4 dot tau^3 / 3 = (8 m h^2) / (3 tau) $
    ポテンシャルエネルギーの項は、$integral_0^tau t (tau - t) dif t = tau^3 \/ 2 - tau^3 \/ 3 = tau^3 \/ 6$ から
    $ integral_0^tau m g z_h dif t = m g dot (4 h) / tau^2 dot tau^3 / 6 = 2 / 3 m g h tau $
    です。1つ目から2つ目を引いて、作用は次のとおりです。
    $ S(h) = (8 m h^2) / (3 tau) - 2 / 3 m g h tau $

    $m = 0.20$~kg、$tau = 1.0$~s、$g = 9.8 space "m/s"^2$ では、$S approx 0.533 h^2 - 1.307 h$（$h$ は m、$S$ は $"J" dot "s"$）で、$h = 0$ と $h = 2.45$~m で0になる、下に凸の放物線です（図1の青）。
    #kotae[$S(h) = 8 m h^2 \/ (3 tau) - (2 \/ 3) m g h tau$。グラフは図1の青。]

    #zu([1], fig-k05, [作用 $S$ と、最高の高さ $h$ の関係（$m = 0.20$~kg、$tau = 1.0$~s）。青は (1) の動き方、橙の破線は (3) の動き方。どちらも $h = 1.225$~m で停留するが、停留した値は (1) のほうが小さい。])

    #strong[(2)]　$S(h)$ を $h$ で微分して0とおきます。
    $ (dif S) / (dif h) = (16 m h) / (3 tau) - 2 / 3 m g tau = 0 quad "より" quad h = (g tau^2) / 8 $
    このときの $S$ は、$8 m h^2 \/ (3 tau) = m g^2 tau^3 \/ 24$、$(2 \/ 3) m g h tau = m g^2 tau^3 \/ 12$ なので
    $ S = (m g^2 tau^3) / 24 - (m g^2 tau^3) / 12 = -(m g^2 tau^3) / 24 $
    です。数値を入れると、$h = 9.8 \/ 8 approx 1.2$~m、$S approx -0.80 "J" dot "s"$ です。

    運動方程式 $dot.double(z) = -g$ では、$tau \/ 2$ で最高点に着くので、はじめの速さは $g tau \/ 2$ です。最高の高さは、平均の速さ $g tau \/ 4$ と時間 $tau \/ 2$ の積で、$g tau^2 \/ 8$ です。$S$ が停留する高さと一致します。

    $h$ を0から少しずつ大きくすると、ポテンシャルエネルギーの項は $h$ に比例して $S$ を減らします。運動エネルギーの項は $S$ を増やしますが、$h^2$ に比例するので、$h$ が小さいうちはほぼ無視できます。だから、$h$ が小さすぎると、もう少し高く上がるほうが $S$ は減ります。

    $h$ が大きくなると、同じ時間で往復するために速く動かなければならず、$h^2$ の項が勝って $S$ は増えます。減る分と増える分がちょうど等しくなる高さが、停留点です。
    #kotae[$h = g tau^2 \/ 8 approx 1.2$~m、$S = -m g^2 tau^3 \/ 24 approx -0.80 "J" dot "s"$。運動方程式と一致。\ $h$ に比例して減る項と、$h^2$ に比例して増える項がつり合う高さ。]

    #strong[(3)]　$tau \/ 2$ のあいだに $h$ だけ上がるので、速さはずっと $2 h \/ tau$ です。運動エネルギーの項は $(1 \/ 2) m (2 h \/ tau)^2 dot tau = 2 m h^2 \/ tau$ です。$z$-$t$ グラフの三角形の面積は $h tau \/ 2$ なので、ポテンシャルエネルギーの項は $m g h tau \/ 2$ です。
    $ S(h) = (2 m h^2) / tau - 1 / 2 m g h tau, quad (dif S) / (dif h) = (4 m h) / tau - 1 / 2 m g tau $
    停留するのは、やはり $h = g tau^2 \/ 8 approx 1.2$~m です。そのときの作用は
    $ S = (m g^2 tau^3) / 32 - (m g^2 tau^3) / 16 = -(m g^2 tau^3) / 32 approx -0.60 "J" dot "s" $
    で、(2) の $-0.80 "J" dot "s"$ より大きくなります。

    作用の比べ方から言います。$h$ だけを変える範囲では停留しましたが、グラフの形を変えるずらし方は、まだ試していません。そこで、三角形の動き方から (2) の動き方へ、差の割合 $s$ だけ近づけた動き方の作用を考えます。

    $L$ は $z$ と $dot(z)$ の2次までの式なので、作用は $s$ の2次式です。$s = 1$ が (2) の動き方で、加速度は $-8 h \/ tau^2 = -g$ です。運動方程式を満たす実際の動きなので、最小作用の原理から、どんな形にずらしても、作用は1次では変わりません。

    つまり、2次式は $s = 1$ で停留します。$s = 0$ と $1$ での値は $-0.60$ と $-0.80$ なので
    $ S = -0.80 + 0.20 (1 - s)^2 $
    です。$s = 0$ での傾きは $-0.40$ で、0ではありません。三角形の動き方は、少し丸めるだけで作用が1次で減るので、停留していません。

    加速度からも言えます。三角形の動き方では、上がるあいだも下りるあいだも速度が一定で、加速度は0です。実際には、いつも下向きに $g$ でなければなりません。また、時刻 $tau \/ 2$ には速度が一瞬で $2 h \/ tau$ から $-2 h \/ tau$ に変わります。それには限りなく大きな力が要りますが、はたらく力は重力 $m g$ だけです。
    #kotae[$S(h) = 2 m h^2 \/ tau - (1 \/ 2) m g h tau$、同じ $h = g tau^2 \/ 8$ で $S = -m g^2 tau^3 \/ 32 approx -0.60 "J" dot "s"$。\ 形を丸めると作用がさらに減り、加速度も $-g$ ではないので、実際の動きではない。]
  ]
  #verify(
    unit: [$m g h tau$ は、エネルギー（J）× 時間（s）で $"J" dot "s"$ です。$m h^2 \/ tau$ も $"kg" dot "m"^2"/s"$ で、同じ単位です。],
    limit: [$g -> 0$ とすると、停留する高さは $h = g tau^2 \/ 8 -> 0$ です。重力がなければ、時刻0と $tau$ に同じ場所にいる動きは、止まったままの動きです。],
    number: [エネルギーでも確かめます。(2) のはじめの速さは $g tau \/ 2 = 4.9$~m/s で、高さは $v_0^2 \/ (2 g) = 4.9^2 \/ 19.6 = 1.225$~m です。],
  )
  #pitfall[
    - $L = T + U$ として作用を作る→第2項の符号が逆になり、$h > 0$ では、$S$ は $h$ とともに増えるだけです。→停留する高さが $h = -g tau^2 \/ 8$ となり、ボールが投げた場所より下へ動くことになるので、気づけます。
    - 「停留する $h$ を見つけたのだから、その候補が実際の動き」と考える→停留を確かめたのは、選んだ候補の中だけです。→(3) では高さが (2) と同じ 1.2 m になるので、高さだけを見ていると気づけません。作用の値か、加速度を比べます。
  ]
  #further[候補を $z = b_1 sin (pi t \/ tau)$ の形に限ると、停留するのは $b_1 = 4 g tau^2 \/ pi^3 approx 1.26$~m のときで、作用は約 $-0.79 "J" dot "s"$ です。三角形よりも実際の動きに近い形なので、$-0.80 "J" dot "s"$ にずっと近くなります。]
]
