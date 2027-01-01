#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：複素振幅の矢印（Q = 10。u/ω1 を1とする）。押す直前の矢印（破線）＋ i（橙）＝ 押した直後の矢印（青）
// 直後 Z = i/(1 − ρe^(−iθ))、直前 Z − i。θ = ω1τ
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let k = 0.8
  let steady(rho, th) = {
    let (dr, di) = (1 - rho * calc.cos(th), rho * calc.sin(th))
    let n = dr * dr + di * di
    // i/(dr + i di) = (di + i dr)/n
    (di / n, dr / n)
  }
  let panel(ox, turns, title) = {
    let rho = calc.exp(-calc.pi * turns / 10)
    let (zx, zy) = steady(rho, 2 * calc.pi * turns)
    line((ox - 0.75, 0), (ox + 1.75, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.75), (ox, 3.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.75, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[実軸])
    content((ox, 3.4), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
    // 直前・直後の矢印が重なるときは、少し左右にずらして描く
    let d = if calc.abs(zx) < 0.05 { 0.07 } else { 0 }
    line((ox - d, 0), (ox + zx * k - d, (zy - 1) * k), stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.45))
    line((ox + zx * k - d, (zy - 1) * k), (ox + zx * k - d, zy * k), stroke: (paint: c.orange, thickness: 1.5pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
    line((ox + d, 0), (ox + zx * k + d, zy * k), stroke: (paint: c.blue, thickness: 1.4pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
    content((ox + 0.45, -1.0), anchor: "north", lab(size: 8pt, title))
  }
  panel(0, 1, [毎回ちょうど\ ($tau = T_1$)])
  panel(4.0, 1.05, [毎回、少し遅れて\ ($tau = 1.05 T_1$)])
  panel(8.0, 1.5, [1.5 往復ごと\ ($tau = 1.5 T_1$)])
  content((0.17, 1.4), anchor: "west", lab(size: 8pt, fill: c.blue)[直後])
  content((-0.17, 0.9), anchor: "east", lab(size: 8pt, fill: c.sub)[直前])
  content((-0.17, 2.5), anchor: "east", lab(size: 8pt, fill: c.orange)[押す])
  content((8.2, 0.42), anchor: "west", lab(size: 8pt, fill: c.blue)[直後])
  content((7.8, -0.3), anchor: "east", lab(size: 8pt, fill: c.sub)[直前])
})

// 図2：A を u/ω0 で割ったもの（Q = 30）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6
  let sy = 0.3
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  let f(x) = {
    let rho = calc.exp(-calc.pi * x / 30)
    1 / calc.sqrt(1 - 2 * rho * calc.cos(2 * calc.pi * x) + rho * rho)
  }
  xy-axes(x0: 0, x1: 3.5, y0: 0, y1: 10.8, sx: sx, sy: sy, xt: (), yt: (5, 10), xl: [$tau$], yl: [$A$（$u \/ omega_1$ を1とする）])
  for (k, l) in ((1, [$T_1$]), (1.5, [$1.5 T_1$]), (2, [$2 T_1$]), (3, [$3 T_1$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  fplot(f, 0.5, 3.5, sx: sx, sy: sy, n: 900, stroke: (paint: c.blue, thickness: 1.3pt))
  content((1.08 * sx, 9.6 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[毎回])
  content((2.08 * sx, 5.2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[2回に1回])
  content((3.08 * sx, 3.7 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[3回に1回])
})

#solution([4], level: "hatten", title: [一瞬ずつ押すブランコ], aim: [一瞬の力を、複素振幅の矢印に小さな矢印を足すこととして扱い、「1回分たっても同じ」という条件から、続けたあとの振れ幅を決めること。共鳴の幅が、力の形によらず減衰で決まることを確かめること。], fuda: "3-7, 3-8, 3-9, 3-10", back: [第7節の複素振幅の足し算、第8節の減衰振動の複素表示、第9節の「はじめの揺れ方の違いは消える」こと、第10節の共鳴の幅と Q値])[
  #plan[
    押すたびに運動を1本の式で書き続けると、$cos$ の足し算がどんどん長くなります。複素表示なら、押すことは「決まった矢印を1本足す」、次に押すまで待つことは「決まった複素数をかける」になります。

    十分長く続けたあとは、1回分たっても矢印が変わらないはずです。この条件が、複素振幅の1次方程式になります。(2)(3) では、その絶対値を、1より少し小さい $rho$ と、押すタイミングのずれの2つに分けて読みます。
  ]
  #solve[
    #strong[(1)]　$Omega = omega_1 - ii gamma \/ 2$ とおくと、$x = A upright(e)^(-gamma s \/ 2) cos (omega_1 s - phi)$ は
    $ x = op("Re") [Z upright(e)^(-ii Omega s)], quad Z = A upright(e)^(ii phi) $
    と書けます。$abs(Z) = A$ が、押した直後の振れ幅です。

    まず、1回押すと $Z$ がどう変わるかを調べます。押した瞬間（$s = 0$）の変位は $op("Re") Z$、速度は $op("Re") [-ii Omega Z]$ です。押すことで $Z$ が $D$ だけ増えたとします。変位は変わらないので $op("Re") D = 0$ で、$D = ii q$（$q$ は実数）と書けます。速度の増えた分は
    $ op("Re") [-ii Omega dot ii q] = op("Re") [Omega q] = omega_1 q $
    で、これが $u$ なので $q = u \/ omega_1$ です。1回押すことは、複素振幅に $ii u \/ omega_1$ を足すことです。

    次に、押してから間隔 $tau$ だけ待つと、$upright(e)^(-ii Omega tau)$ がかかります。$rho = upright(e)^(-gamma tau \/ 2)$ とおくと
    $ upright(e)^(-ii Omega tau) = rho upright(e)^(-ii omega_1 tau) $
    で、矢印は $rho$ 倍に縮み、角 $omega_1 tau$ だけ時計回りに回ります。したがって、押した直後の複素振幅を、1回目から順に $Z_1, Z_2, dots$ とすると
    $ Z_(n+1) = rho upright(e)^(-ii omega_1 tau) Z_n + ii u / omega_1 $
    です。はじめの揺れ方が違う2つの場合を比べると、$ii u \/ omega_1$ は引き算で消え、$Z_n$ の差は、1回ごとに $rho upright(e)^(-ii omega_1 tau)$ 倍になります。その絶対値 $rho$ は1より小さいので、差は0に近づきます。つまり、どんな揺れ方から始めても、$Z_n$ は同じ値に近づきます。その値 $Z$ は、1回分たっても変わらない値なので
    $ Z = rho upright(e)^(-ii omega_1 tau) Z + ii u / omega_1 quad "より" quad Z = (ii u \/ omega_1) / (1 - rho upright(e)^(-ii omega_1 tau)) $
    です。分母の実部は $1 - rho cos omega_1 tau$、虚部は $rho sin omega_1 tau$ で、2乗して足すと絶対値の2乗になるので、押した直後の振れ幅は次のとおりです。
    $ A = abs(Z) = u / omega_1 dot 1 / sqrt(1 - 2 rho cos omega_1 tau + rho^2) $

    #kotae[はじめの揺れ方の違いは、押すごとに $rho$ 倍に縮んで消えるので、決まった値に近づく。\
    $A = (u \/ omega_1) \/ sqrt(1 - 2 rho cos omega_1 tau + rho^2)$、$rho = upright(e)^(-gamma tau \/ 2)$。]

    #strong[(2)]　根号の中を、減衰による部分と、タイミングによる部分に分けます。
    $ 1 - 2 rho cos omega_1 tau + rho^2 = (1 - rho)^2 + 2 rho (1 - cos omega_1 tau) $
    2つ目の項は0以上で、$omega_1 tau = 2 pi n$、つまり $tau = n T_1$（$n = 1, 2, 3, dots$）のとき0になります。$tau$ が $T_1$ の半分だけ変わるあいだに、2つ目の項は0から4近くまで大きく変わりますが、$rho$ はほとんど変わりません。そのため、$A$ はほぼ $tau = n T_1$ で山になります。

    $tau$ がごく短いときは、休みなく押し続けるのと同じで、ブランコは押す向きにずれたまま、ほとんど動きません。式の $A$ は大きくなりますが、振れているのではないので、問題文では $tau$ を $T_1$ の半分より長いとして、この場合を除いてあります。

    山の高さを求めます。$omega_1 approx omega_0$ なので、$tau = n T_1$ では $gamma tau \/ 2 = n pi gamma \/ omega_1 approx n pi \/ Q$ です。これが1よりずっと小さいとき、$1 - rho approx n pi \/ Q$ なので
    $ A = u / omega_1 dot 1 / (1 - rho) approx u / omega_0 dot Q / (n pi) $
    です。$n$ が小さいほど高いので、いちばん大きいのは毎回押す $tau = T_1$ のときです。数値では $u \/ omega_0 = 0.10 times 3.0 \/ (2 pi) approx 0.048$~m で、$A approx 0.048 times 30 \/ pi approx 0.46$~m です。2回に1回なら約 0.23 m、3回に1回なら約 0.15 m です。

    1.5 往復ごとでは $cos omega_1 tau = cos 3 pi = -1$ です。$rho = upright(e)^(-1.5 pi \/ 30) = upright(e)^(-0.157) = 0.85$ なので
    $ A = u / omega_1 dot 1 / (1 + rho) approx 0.048 / 1.85 approx 0.026 "m" $
    で、毎回押すときの $1 \/ 18$ ほどしかありません（図2）。

    違いが生まれる理由は、押す瞬間の動く向きです。$tau = n T_1$ では $Z$ は $ii$ の正の数倍で、$x$ が0を正の向きに通るとき、つまり押す向きにいちばん速く動いているときに押すことになります。足す矢印の向きが、いつもそれまでの矢印とそろうので（図1の左）、振れ幅は毎回 $u \/ omega_1$ ずつ増えます。押す回数を減らすと、次に押すまでに減る分が $n$ 倍になるだけで、向きはそろったままです。

    1.5 往復ごとでは、次に押すとき、ブランコは押す向きと逆に動いています。押すと、まずそれまでの動きを打ち消してしまうので（図1の右）、続けても育ちません。

    #zu([1], fig1, [複素振幅の矢印（$Q = 10$ の場合）。押す直前の矢印（破線）に、押す矢印 $ii u \/ omega_1$（橙）を足すと、押した直後の矢印（青）になる。毎回ちょうどのときは3本の向きがそろい、1.5 往復ごとでは打ち消し合う。左右の図では、重なる矢印を少しずらして描いた。まん中は、(3) の $T_1 \/ (2 Q)$ だけ遅れた場合。])

    #zu([2], fig2, [$Q = 30$ のときの、押す間隔 $tau$ と振れ幅 $A$。$tau$ が $T_1$ の整数倍のところに山があり、その高さは、およそ $1 : 1 \/ 2 : 1 \/ 3$。])

    #kotae[$tau = T_1$ のとき最大で、$A approx (u \/ omega_0) Q \/ pi approx 0.46$~m。\
    2回に1回は約 0.23 m、3回に1回は約 0.15 m、1.5 往復ごとは約 0.026 m。\
    $n T_1$ ごとならいつも動く向きに押し、1.5 往復ごとでは動く向きと逆に押すから。]

    #strong[(3)]　間隔を $tau = T_1 + delta$ とすると、$omega_1 tau = 2 pi + omega_1 delta$ です。$omega_1 delta$ は小さいので、$1 - cos omega_1 tau$ は $(omega_1 delta)^2 \/ 2$ とみなせます。$rho$ は $T_1$ のときの値とほぼ同じで、$1 - rho approx pi \/ Q$、$2 rho approx 2$ としてかまいません。(2) の分け方から、根号の中は
    $ (1 - rho)^2 + 2 rho (1 - cos omega_1 tau) approx (pi / Q)^2 + (omega_1 delta)^2 $
    です。$A^2$ はこの逆数に比例するので、半分になるのは、2つの項が等しくなるとき、つまり $omega_1 abs(delta) = pi \/ Q$ のときです。$T_1 = 2 pi \/ omega_1$ なので
    $ abs(delta) = pi / (omega_1 Q) = T_1 / (2 Q) = 3.0 / 60 = 0.050 "s" $
    です。周期の 2% 足らずのずれで、エネルギー（$A^2$ に比例）が半分になってしまいます。1回のずれは小さくても、ブランコには前の何回分もの揺れが残っていて、ずれが積み重なるからです。

    押す角振動数 $2 pi \/ tau$ に直します。$delta$ が $T_1$ よりずっと小さいので
    $ (2 pi) / (T_1 + delta) approx (2 pi) / T_1 (1 - delta / T_1) = omega_1 - omega_1 delta / T_1 $
    で、$abs(delta) = T_1 \/ (2 Q)$ のときのずれは $omega_1 \/ (2 Q) approx omega_0 \/ (2 Q) = gamma \/ 2$ です。大きいほうと小さいほうの両側を合わせた幅は
    $ 2 times gamma / 2 = gamma $
    で、$F_0 cos omega t$ の力で押し続けたときの共鳴の幅 $gamma$ と同じです。共鳴の鋭さは、押す力の形ではなく、揺れがどれだけ長く残るか（減衰）で決まっているのです。

    #kotae[ずれは約 $T_1 \/ (2 Q) = 0.050$~s。角振動数の幅に直すと $gamma$ で、$cos$ の力の共鳴の幅と同じ。]
  ]
  #verify(
    unit: [$u \/ omega_1$ は (m/s) ÷ (1/s) $=$ m で、振れ幅の単位です。$rho$ も $omega_1 tau$ も単位のない数なので、$A$ は m になります。(3) の $T_1 \/ (2 Q)$ は s です。],
    limit: [$tau -> infinity$ とすると $rho -> 0$ で、$A -> u \/ omega_1$ です。前の揺れがすべて消えてから押すので、止まっているブランコを1回押したときの振れ幅になります。$gamma -> 0$ とすると、$tau = n T_1$ で $rho -> 1$ となり、$A$ は限りなく大きくなります。抵抗のない共鳴と同じです。],
    number: [(1) の式に近似をせずに $tau = T_1$、$2 T_1$、$3 T_1$ を入れると、0.48 m、0.25 m、0.18 m です。$n pi \/ Q$ が大きくなるほど、$1 - rho approx n pi \/ Q$ の近似が粗くなります（$n = 3$ で約 15% のずれ）。],
    other: [毎回押すときは、エネルギーのつり合いからも求められます。押す瞬間の速さは約 $omega_0 A$ なので、1回押すと運動エネルギーが約 $m omega_0 A u$ 増えます。1往復で失う割合は $2 pi \/ Q$ なので、失う分は $(2 pi \/ Q) dot (1 \/ 2) m omega_0^2 A^2$ です。等しいとおくと $A = u Q \/ (pi omega_0)$ で、(2) と一致します。],
    other-label: [別の道すじ],
  )
  #pitfall[
    - (1) で、待つあいだに縮む割合を、エネルギーの減り方と取りちがえて $rho = upright(e)^(-gamma tau)$ とする誤り：毎回押すときの $A$ が半分の約 0.23 m になります。別の道すじの、エネルギーのつり合いと合わないことで気づけます。
    - (2) で、押すたびに振れ幅が $u \/ omega_1$ ずつ増えると、いつでも考える誤り：1.5 往復ごとでも $A = (u \/ omega_1) \/ (1 - rho) approx 0.33$~m と出ます。そのとき、押す瞬間のブランコがどちら向きに動いているかを図に描くと、打ち消し合うとわかります。
    - (3) で、片側のずれだけを見て、幅を $gamma \/ 2$ とする誤り：間隔は、短いほうにも長いほうにもずれます。山のグラフの半分の高さに線を引くと、両側で交わることで気づけます。
  ]
  #further[
    1回だけ押したときの揺れは $(u \/ omega_1) upright(e)^(-gamma s \/ 2) sin omega_1 s$ です。どんな力も、一瞬ずつの力が並んだものとみなせるので、この揺れを足し合わせれば、どんな力への応えも求められます。この考え方は、第10巻第11節「線形応答」で一般の形にします。
  ]
]
