#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：b = c = 1、ε = 1 の基底状態。V1 = 0、1、π²/4、6 で E = 0.61685、1.41105、2.46740、4.28735（checks で確かめる）。
// φ は |x| < 1 で E > V1 なら cos(√(E − V1) x)、E < V1 なら cosh(√(V1 − E) x)。1 < |x| < 2 で D sin(√E (2 − |x|))（x = 1 でつなぐ）。いちばん大きい値を1にそろえ、E の線を0として描く。
#let gs(v1, e, x) = {
  let ax = calc.abs(x)
  let q = calc.sqrt(calc.abs(e - v1))
  let k = calc.sqrt(e)
  let inn(u) = if e > v1 { calc.cos(q * u) } else { (calc.exp(q * u) + calc.exp(-q * u)) / 2 }
  if ax <= 1 { inn(ax) } else { inn(1) * calc.sin(k * (2 - ax)) / calc.sin(k) }
}
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.68
  let ve = 0.42
  let amp = 0.85
  for (i, v1, e, mx, tv, te) in (
    (0, 0.0, 0.61685, 1.0, [$V_1 = 0$], [$0.62$]),
    (1, 1.0, 1.41105, 1.0, [$V_1 = 1 epsilon$], [$1.41$]),
    (2, 2.46740, 2.46740, 1.0, [$V_1 = 2.47 epsilon$], [$2.47$]),
    (3, 6.0, 4.28735, 2.26248, [$V_1 = 6 epsilon$], [$4.29$]),
  ) {
    let ox = i * 3.35
    let X(u) = ox + u * sx
    if v1 > 0 { rect((X(-1), 0), (X(1), v1 * ve), fill: c.gray-l, stroke: none) }
    line((X(-2), 3.2), (X(-2), 0), (X(-1), 0), (X(-1), v1 * ve), (X(1), v1 * ve), (X(1), 0), (X(2), 0), (X(2), 3.2), stroke: 1.0pt + c.sub)
    line((X(-2), e * ve), (X(2), e * ve), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
    line(..range(0, 161).map(n => { let u = -2 + 4 * n / 160; (X(u), e * ve + amp * gs(v1, if e == v1 { e + 0.0000001 } else { e }, u) / mx) }), stroke: 1.4pt + c.blue)
    content((X(0), -0.12), anchor: "north", lab(size: 8pt)[#tv])
    content((X(0), 3.25), anchor: "south", lab(size: 8pt, fill: c.orange)[$E = #te epsilon$])
  }
})

// 図3：奇関数の状態で E = V1 の場合（b = c = 1、k = 2.02876）。|x| < 1 で直線 sx、1 < x < 2 で D sin k(2 − x)（D = s/sin k。いちばん大きい値 D を1にそろえる）。
#let fig-k04b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 0.8
  let k = 2.02876
  let s = calc.sin(k)
  rect((-sx, -1.15 * sy), (sx, 1.15 * sy), fill: c.gray-l, stroke: none)
  line((-2 * sx, 0), (2.25 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.3 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  for v in (-2, 2) { line((v * sx, -1.15 * sy), (v * sx, 1.15 * sy), stroke: 1.2pt + c.sub) }
  let f(u) = if calc.abs(u) <= 1 { s * u } else { (if u > 0 { 1 } else { -1 }) * calc.sin(k * (2 - calc.abs(u))) }
  line(..range(0, 201).map(i => { let u = -2 + 4 * i / 200; (u * sx, f(u) * sy) }), stroke: 1.4pt + c.blue)
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  for (v, t) in ((-2, [$-2 c$]), (-1, [$-c$]), (1, [$c$]), (2, [$2 c$])) { content((v * sx, -1.2 * sy), anchor: "north", lab(size: 8pt)[#t]) }
})

#solution([4], level: "kihon", title: [まんなかが平らな波動関数], aim: [エネルギーと床の高さの大小が、波動関数の曲がる向きを決めることを、平らになる境目から理解すること。], fuda: "39-3, 39-4", back: [第3節のつなぎの条件、第4節のパリティと節定理])[
  #plan[$phi'' = (2 m \/ ℏ^2)(V - E) phi$ なので、$E$ が床の高さにちょうど等しいところでは $phi'' = 0$ で、$phi$ は曲がらず、直線になります。偶関数なら水平な直線、奇関数なら原点を通る直線です。あとは、両側の $V = 0$ の部分の波を、$x = b$ で値と傾きがつながり、壁で0になるように決めます。]
  #solve[
    #strong[(1)]　$|x| < b$ では $V = V_1 = E$ なので $phi'' = 0$ で、$phi$ は直線です。基底状態は節をもたないので、奇関数ではなく偶関数です（奇関数は $x = 0$ が節になります）。直線で偶関数なのは、水平な直線だけです。その高さを $A$ とします。

    $b < x < b + c$ では $V = 0$ なので、$phi'' = -k^2 phi$、$k = sqrt(2 m V_1) \/ ℏ$ です。$x = b$ で値が $A$、傾きが0につながる解は
    $ phi = A cos k(x - b) $
    です。壁 $x = b + c$ で0になるには $cos k c = 0$、つまり $k c = pi \/ 2, 3 pi \/ 2, dots$ です。基底状態は途中に節がないので、$k c = pi \/ 2$ です。両側の部分は、それぞれ4分の1波長になります。これを $V_1 = ℏ^2 k^2 \/ (2 m)$ に入れます。
    #kotae[$|x| < b$ で $phi$ は水平な直線（一定）。$V_1 = pi^2 ℏ^2 \/ (8 m c^2)$。]

    #strong[(2)]　まんなかでは $phi$ が水平で、運動エネルギーは $E - V_1 = 0$ です。エネルギーは、すべて床の高さの分です。両側では $V = 0$ で、運動エネルギーが $ℏ^2 k^2 \/ (2 m) = V_1$ です。どちらの部分でも、合計は $V_1$ です。

    まんなかを広げると、粒子がそこに見つかる確率は増えます。けれども、どこにいても合計が $V_1$ なので、エネルギーは変わりません。波の形で見ると、両側の4分の1波長が、形を変えずに左右へ離れるだけです。

    確率は、$|phi|^2$ の面積の比で求めます。まんなかの面積は $2 b A^2$ です。両側は、4分の1波長のあいだの $cos^2$ の平均が $1 \/ 2$ なので、片側が $c A^2 \/ 2$、合わせて $c A^2$ です。
    $ (2 b A^2) / (2 b A^2 + c A^2) = (2 b) / (2 b + c) $
    #kotae[まんなかでは運動エネルギーが0で、床の高さの $V_1$ だけ。両側の合計も $V_1$ なので、広げても変わらない。\ 見つかる確率は $2 b \/ (2 b + c)$。]

    #strong[(3)]　4つの形は図2 のとおりです。
    #zu([2], fig-k04a, [基底状態の $phi$（青）。エネルギー $E$（橙の破線）を0として描いた。灰色は、まんなかの高い床。])
    まんなかでは $phi'' = -(2 m \/ ℏ^2)(E - V_1) phi$ です。基底状態は $phi > 0$ にとれるので、曲がる向きは $E - V_1$ の符号で決まります。
    - $V_1 = 0$、$1 epsilon$：$E > V_1$ で $phi'' < 0$ です。$cos$ の形の山になります。$V_1$ が高いほど、山はゆるやかになります。
    - $V_1 = 2.47 epsilon$：$E = V_1$ で、平らです（(1) の値は $pi^2 epsilon \/ 4 approx 2.47 epsilon$ です）。
    - $V_1 = 6 epsilon$：$E < V_1$ で $phi'' > 0$ です。$cosh$ の形のくぼみになり、両側に2つの山ができます。
    #kotae[図2。まんなかは山→平ら→くぼみと変わる。$E$ が床より高ければ山、低ければくぼみになる。]

    #strong[(4)]　$|x| < b$ で直線、かつ奇関数なので、$phi = s x$（$s$ は定数）です。$b < x < b + c$ では、壁で0になる形に $phi = D sin k(b + c - x)$ とおきます。$x = b$ で値と傾きをつなぐと
    $ s b = D sin k c, quad s = -k D cos k c $
    です。1つめを2つめで割ると $b = -tan k c \/ k$ となり、$tan k c = -k b$ が出ます。

    $b = c$ では $tan k c = -k c$ です。$V_1 = ℏ^2 k^2 \/ (2 m) = (k c)^2 epsilon$ なので、$k c = 2.03$ を入れて $V_1 = 2.03^2 epsilon approx 4.12 epsilon$ です。

    節を数えます（図3）。$|x| < c$ では $x = 0$ だけです。$c < x < 2 c$ では、$sin$ の中身が 2.03 から0まで変わりますが、$pi$ より小さいので、途中で0になりません。節は $x = 0$ の1つだけなので、下から2番目です。
    #zu([3], fig-k04b, [奇関数の状態のエネルギーが床の高さに等しいとき（$b = c$）。灰色の部分（高い床）で、$phi$ は原点を通る直線になる。])
    #kotae[$V_1 approx 4.12 epsilon$。節が $x = 0$ の1つだけなので、下から2番目の状態。]
  ]
  #verify(
    limit: [$b -> 0$ では、(1) の $V_1$ は、幅 $2 c$ の無限井戸の基底状態 $pi^2 ℏ^2 \/ (2 m (2 c)^2)$ と同じです。(4) では $tan k c = 0$ から $k c = pi$ で、幅 $2 c$ の無限井戸の2番目のエネルギーになります。まんなかを取り去った箱に、正しく戻ります。],
    number: [(3) で与えられた値では、$V_1 = 1 epsilon$ のとき $E > V_1$、$V_1 = 6 epsilon$ のとき $E < V_1$ です。$E$ と $V_1$ の大小が入れかわるのはそのあいだで、$2.47 epsilon$ はたしかにこの範囲にあります。],
  )
  #pitfall[
    #slip([両側に半波長が入ると考えて、$k c = pi$ とする], [半波長が入るのは、両端で $phi = 0$ のときです。$x = b$ では、$phi$ は0ではなく、傾きが0です。], [$V_1 = pi^2 epsilon approx 9.87 epsilon$ となります。(3) では $V_1 = 6 epsilon$ で、もう $E < V_1$ なので、合いません。])
    #slip([(4) で $D sin k(b + c - x)$ の傾きの符号を落とし、$tan k c = k b$ とする], [$x$ は $b + c - x$ の中で負の符号をもつので、微分すると $-k D cos k(b + c - x)$ です。], [$b = c$ のいちばん小さい解は $k c approx 4.49$ で、$pi$ をこえます。両側にも節ができて、「まんなかの直線と、節1つ」の状態になりません。])
  ]
  #further[$V_1$ をどんどん高くすると、まんなかに粒子がほとんど入れなくなり、箱は幅 $c$ の2つの部屋に分かれていきます。基底状態と2番目の状態のエネルギーは、どちらも、幅 $c$ の無限井戸の $pi^2 epsilon approx 9.87 epsilon$ に下から近づきます。]
]
