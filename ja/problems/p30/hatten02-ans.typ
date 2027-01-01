#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：T/T0 と b = ωA/c。曲線は (1) の積分 (2/π)∫(1+ε)/√(1+ε/2) ds（ε = (b²/2)cos²s）を、図の中で台形の和で計算したもの。破線は T0 の線（1）と 4A/c の線（2b/π）
#let ratio(b) = {
  let n = 40
  let sum = 0.0
  for i in range(n + 1) {
    let s = calc.pi / 2 * i / n
    let ep = b * b / 2 * calc.pow(calc.cos(s), 2)
    let f = (1 + ep) / calc.sqrt(1 + ep / 2)
    sum += if i == 0 or i == n { f / 2 } else { f }
  }
  sum / n
}
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 1.15
  xy-axes(x0: 0, x1: 5.4, y0: 0, y1: 3.75, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5), yt: (1, 2, 3), xl: [$omega A \/ c$], yl: [$T \/ T_0$])
  line((0, sy), (3.6 * sx, sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((3.6 * sx + 0.08, sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$T = T_0$])
  line((0, 0), (5.35 * sx, 5.35 * 2 / calc.pi * sy), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  content((3.35 * sx, 3.35 * 2 / calc.pi * sy - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$T = 4 A \/ c$])
  curve(b => (b * sx, ratio(b) * sy), 0, 5.35, n: 60, stroke: (paint: c.blue, thickness: 1.5pt))
  for b in (1, 2, 5) { circle((b * sx, ratio(b) * sy), radius: 0.055, fill: c.blue, stroke: none) }
  content((1 * sx - 0.03, ratio(1) * sy + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$1.17$])
  content((2 * sx - 0.05, ratio(2) * sy + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$1.60$])
  content((5 * sx - 0.08, ratio(5) * sy + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$3.32$])
})

#solution([2], level: "hatten", title: [光に近い速さで往復する電子], aim: [位置で変わる力のもとでの相対論的な運動を、エネルギーの保存から解くこと。1つの積分を、小さいときの展開と、大きいときの上下からの不等式で読むこと。], fuda: "30-3, 30-5, 3-5", back: [第3節の仕事と運動エネルギー $(gamma_u - 1) m c^2$、第5節の力と加速度の関係、第3巻第5節の単振動])[
  #plan[
    力が位置だけで決まるので、時間を追わなくても、仕事と運動エネルギーの関係から、位置ごとの速さがわかります。周期は、かかる時間 $dif x \/ u$ を足し合わせたものです。

    端では速さが0になり、$1 \/ u$ が限りなく大きくなります。単振動と同じように $x = A sin s$ とおくと、端でも困らない積分に直せます。(1) の展開、(2) の極限と不等式、(3) の考え方の点検を、どれもこの1つの積分から行います。
  ]
  #solve[
    #strong[(1)]　#strong[速さ]　電子は $x = plus.minus A$ で一瞬止まります。$x = A$ から位置 $x$ までに力 $-k x$ がする仕事は $k (A^2 - x^2) \/ 2$ です。相対論でも、された仕事の分だけ運動エネルギー $(gamma_u - 1) m c^2$ が増えるので、$epsilon = gamma_u - 1$ とおくと
    $ epsilon = (k (A^2 - x^2)) / (2 m c^2) $
    です。$gamma_u = 1 + epsilon$ を $u^2 \/ c^2 = 1 - 1 \/ gamma_u^2$ に入れると、速さが出ます。
    $ u = c sqrt(1 - 1 / (1 + epsilon)^2) = (c sqrt(epsilon (2 + epsilon))) / (1 + epsilon) $

    #strong[周期の積分]　1往復で、0から $A$ までの道のりを4回通ります。
    $ T = 4 integral_0^A (dif x) / u $
    $x = A sin s$ とおくと、$A^2 - x^2 = A^2 cos^2 s$ です。$k = m omega^2$ なので、$b = omega A \/ c$ と書いて
    $ epsilon = b^2 / 2 cos^2 s, quad sqrt(2 epsilon) = b cos s, quad upright(d) x = A cos s dif s $
    です。$sqrt(epsilon (2 + epsilon)) = sqrt(2 epsilon) sqrt(1 + epsilon \/ 2)$ と書き直して入れると、$cos s$ が約分で消えます。
    $ (dif x) / u = (1 + epsilon) / (c b cos s sqrt(1 + epsilon \/ 2)) A cos s dif s = 1 / omega (1 + epsilon) / sqrt(1 + epsilon \/ 2) dif s $
    $x$ の積分は端の $A$ で $1 \/ u$ が限りなく大きくなるので、少し手前で止めて、止める点を $A$ に近づけます。$s$ で書くと、限りなく大きくなるものはもうないので、極限は次の積分です。
    $ T = 4 / omega integral_0^(pi \/ 2) f dif s, quad f = (1 + epsilon) / sqrt(1 + epsilon \/ 2) $

    #strong[小さい振れ]　$k A^2 \/ (m c^2)$ は $b^2$ です。これが小さければ、$epsilon$ は電子がどこにいても小さい量なので、$1 \/ sqrt(1 + epsilon \/ 2) approx 1 - epsilon \/ 4$ と近似できます。$epsilon$ について1次まで
    $ f approx (1 + epsilon) (1 - epsilon / 4) approx 1 + 3 / 4 epsilon = 1 + (3 b^2) / 8 cos^2 s $
    です。0から $pi \/ 2$ までの積分は、1が $pi \/ 2$、$cos^2 s$ が $pi \/ 4$ なので
    $ T approx 4 / omega (pi / 2 + (3 b^2) / 8 dot pi / 4) = (2 pi) / omega (1 + 3 / 16 b^2) = T_0 (1 + 3 / 16 (k A^2) / (m c^2)) $
    です。周期は、単振動の $T_0$ より長くなります。

    #kotae[$u = c sqrt(epsilon (2 + epsilon)) \/ (1 + epsilon)$、$epsilon = k (A^2 - x^2) \/ (2 m c^2)$。\ $T$ は $T_0$ より、割合で $(3 \/ 16) k A^2 \/ (m c^2)$ だけ長い。]

    #strong[(2)]　#strong[$f$ をはさむ]　$(1 + epsilon)^2 = epsilon (2 + epsilon) + 1$ を使うと、$f$ の2乗は
    $ f^2 = (2 (1 + epsilon)^2) / (2 + epsilon) = 2 epsilon + 2 / (2 + epsilon) $
    と書けます。最後の項は、$epsilon >= 0$ で0より大きく1以下なので
    $ 2 epsilon < f^2 <= 2 epsilon + 1 $
    です。$2 epsilon + 1 <= (sqrt(2 epsilon) + 1)^2$ なので、$sqrt(2 epsilon) = b cos s$ を使って
    $ b cos s < f <= b cos s + 1 $
    です。0から $pi \/ 2$ まで積分して $4 \/ omega$ をかけます。$cos s$ の積分は1で、$4 b \/ omega = 4 A \/ c$、$(4 \/ omega)(pi \/ 2) = T_0$ です。周期は、次のようにはさまれます。
    $ (4 A) / c < T <= (4 A) / c + T_0 $

    #strong[大きい振れ]　この不等式を $4 A \/ c$ で割ると、右辺は $1 + pi \/ (2 b)$ です。$b$ が大きくなると1に近づくので、$T$ は $4 A \/ c$ に近づきます。往復の道のり $4 A$ を、光の速さで進む時間です。振れが大きいと、端のすぐ近くを除いて、電子はほとんど光の速さで進みます。

    #strong[$T_0$ よりも大きいこと]　$f^2$ から1を引くと
    $ f^2 - 1 = 2 epsilon + 2 / (2 + epsilon) - 1 = (epsilon (3 + 2 epsilon)) / (2 + epsilon) $
    です。端（$epsilon = 0$）を除いて正なので、$f > 1$ です。積分して $T > (4 \/ omega)(pi \/ 2) = T_0$ となります。$T > 4 A \/ c$ は、上の不等式の左側で示しました（速さがいつも $c$ より小さいことからもわかります）。

    #strong[グラフ]　$4 A \/ c$ を $T_0 = 2 pi \/ omega$ で割ると $2 b \/ pi$ なので、横軸 $b$、縦軸 $T \/ T_0$ のグラフでは、原点を通る直線です。曲線は、高さ1の水平な線と、この直線の両方より上にあります。$b$ が小さいところでは放物線 $1 + 3 b^2 \/ 16$ で水平に出発し、$b$ が大きくなると直線に近づきます（図1）。

    #zu([1], fig1, [周期の比 $T \/ T_0$（青）。灰色と橙の破線は $T = T_0$ と $T = 4 A \/ c$ で、曲線はどちらよりも上にある。曲線と3つの点の値は、(1) の積分を計算機で求めたもの。手でかくときは、2本の破線と、$1 + 3 b^2 \/ 16$ の出だしがあればよい。])

    #kotae[$T$ は $4 A \/ c$ に近づく。どんな振れ幅でも $T > T_0$、$T > 4 A \/ c$。グラフは図1。]

    #strong[(3)]　#strong[見積もり]　いちばん速いのは中心で、$gamma_u = 1 + b^2 \/ 2$ です。$sqrt(gamma_u) approx 1 + b^2 \/ 4$ なので、この考えでは、ずれは $b^2 \/ 4$ になります。(1) の $3 b^2 \/ 16$ の $4 \/ 3$ 倍です。

    #strong[どこがまちがいか]　まちがいは2つあります。

    1つめは、$gamma_u$ が場所によって変わることです。中心では $1 + b^2 \/ 2$ ですが、端では1です。いちばん大きい値をずっと使うと、ずれを大きく見積もりすぎます。

    2つめは、「質量が $gamma_u$ 倍」とみなせるのが、力が速度に垂直なときだけだということです。ここでは力が速度と同じ直線の上にあるので、$bold(p) = gamma_u m bold(u)$ の $gamma_u$ も変わり、力と加速度の関係は $F = gamma_u^3 m a$ です。

    1つめだけを直しても、正しい値にはなりません。$cos^2 s$ の平均は $1 \/ 2$ なので、$epsilon$ を $s$ で平均すると $b^2 \/ 4$ です。この平均の $gamma_u = 1 + b^2 \/ 4$ を使うと、ずれは $b^2 \/ 8$ で、こんどは小さすぎます。

    正しい数え方は (1) です。同じ位置で比べると、速さはニュートン力学の値 $c sqrt(2 epsilon)$ の $1 \/ f$ 倍で、通りぬける時間は $f approx 1 + 3 epsilon \/ 4$ 倍です。$epsilon$ の平均 $b^2 \/ 4$ を入れると、$3 b^2 \/ 16$ になります。

    #strong[数値]　表面から静かに放すので、振れ幅 $A$ は球の半径です。中心と表面での電子のポテンシャルエネルギーの差 $k A^2 \/ 2$ は、静電ポテンシャルの差 10~kV から 10~keV です。
    $ b^2 = (k A^2) / (m c^2) = (2 times 10) / 511 = 0.0391, quad 3 / 16 b^2 = 0.0073 $
    周期は、$T_0$ より 0.73% 長くなります。

    #kotae[ずれは、(1) の $4 \/ 3$ 倍（$k A^2 \/ (4 m c^2)$）に見積もられる。まちがいは、場所で変わる $gamma_u$ にいちばん大きい値を使ったことと、速度と同じ向きの力に $gamma_u m$ を使ったこと。\ 10~kV の球では、0.73% 長い。]
  ]
  #verify(
    unit: [$k A^2$ も $m c^2$ も J なので、$epsilon$ と $b$ には単位がありません。$T_0$ も $4 A \/ c$ も s で、和をとった不等式の単位もそろっています。],
    limit: [$c$ を限りなく大きくすると、$epsilon -> 0$ で $u -> omega sqrt(A^2 - x^2)$、$T -> T_0$ となり、単振動に戻ります。このとき周期は、振れ幅によりません。],
    number: [10~kV の球で、(1) の積分をそのまま計算機で求めると $T \/ T_0 = 1.0073$ で、1次の式と一致します。$b = 2$ では、不等式が $1.27 < T \/ T_0 <= 2.27$、計算機の値が $1.60$ で、あいだに入っています。],
  )
  #pitfall[
    #slip([$u = omega sqrt(A^2 - x^2)$ をそのまま使う], [ニュートン力学の運動エネルギー $m u^2 \/ 2$ を使った速さです。], [周期が、どんな振れ幅でも $T_0$ になります。$omega A > c$ のとき、中心での速さが $c$ をこえてしまうことで気づけます。])
    #slip([(1) で、$f$ の補正を、時間ではなく位置 $x$ で平均する], [足し合わせるのは時間です。電子は端の近くで長い時間をすごすので、$x$ の平均では、速い中心の重みが大きすぎます。], [$1 - x^2 \/ A^2$ の $x$ での平均は $2 \/ 3$ で、ずれは $b^2 \/ 4$ になります。(3) の誤った考えと同じ値になるので、2つが一致しても安心できません。])
    #slip([大きい振れでも、いちばん大きい $gamma_u$ を使って $T_0 sqrt(gamma_u)$ とする], [ほとんどの場所で、速さはもう $c$ で頭打ちになっています。], [$sqrt(2) pi A \/ c approx 4.44 A \/ c$ になります。$4 A \/ c$ より大きいので、(2) の下からの不等式だけでは気づけません。$c$ で進む時間より1割も長いのはなぜか、と考えると気づけます。])
  ]
  #further[
    力がどこでも同じ大きさ $m g$ で中心を向くなら、双曲線運動を4回つないだ往復になり、周期は $4 sqrt(2 A \/ g + A^2 \/ c^2)$ と正確に求まります。小さい振れでニュートン力学の $4 sqrt(2 A \/ g)$ に、大きい振れで同じ $4 A \/ c$ に近づきます。
  ]
]
