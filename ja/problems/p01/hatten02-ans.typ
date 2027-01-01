#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：x(t) = x0 (1 − t/T)^(2/3)（実線）と、x0 での速さのまま進んだ場合（破線、1.5T で原点）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.0
  let sy = 2.4
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  xy-axes(x0: 0, x1: 1.6, y0: 0, y1: 1.1, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [$x$])
  for (k, tx) in ((0.6464, [$0.65 T$]), (1, [$T$]), (1.5, [$1.5 T$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  for (k, tx) in ((0.5, [$x_0 \/ 2$]), (1, [$x_0$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((0, 0.5 * sy), (0.6464 * sx, 0.5 * sy), stroke: dot)
  line((0.6464 * sx, 0), (0.6464 * sx, 0.5 * sy), stroke: dot)
  line((0, sy), (1.5 * sx, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((1.2 * sx, 0.2 * sy + 0.18), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$x_0$ での速さのまま])
  fplot(u => calc.pow(1 - u, 2 / 3), 0, 0.99999, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.3 * sx, 0.86 * sy), anchor: "south-west", lab(fill: c.blue)[$x = x_0 (1 - t \/ T)^(2 \/ 3)$])
})

// 図2：左 円の4分の1（y = √(1 − w²)）。右 遠くから来た物体（実線）と、x0 で静かに離した物体（1点鎖線）の x(t)
// 静かに離した場合は x = x0 (1 − w²)、t = 3T ∫_0^w √(1 − s²) ds（w = 1 で t = (3π/4) T ≈ 2.36 T）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 左：円の4分の1
  let r = 1.9
  line((0, 0), ..range(61).map(i => { let th = i / 60 * 90deg; (r * calc.cos(th), r * calc.sin(th)) }), close: true, fill: c.blue-l, stroke: none)
  line((-0.2, 0), (r + 0.55, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, r + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((r + 0.61, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$w$])
  content((0, r + 0.51), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  curve(th => (r * calc.cos(th), r * calc.sin(th)), 0deg, 90deg, n: 60, stroke: (paint: c.blue, thickness: 1.4pt))
  content((r, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
  content((-0.12, r), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((0.4 * r, 0.4 * r), anchor: "center", lab(size: 8pt)[面積 $pi \/ 4$])
  content((0.78 * r, 0.76 * r), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$y = sqrt(1 - w^2)$])
  // 右：2つの x(t)
  let ox = 5.0
  let sx = 2.0
  let sy = 1.9
  let tw(w) = 1.5 * (w * calc.sqrt(1 - w * w) + calc.asin(w) / 1rad)
  line((ox - 0.2, 0), (ox + 2.62 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.2), (ox, sy + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 2.62 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((ox, sy + 0.51), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  for (k, tx) in ((1, [$T$]), (2.3562, [$2.36 T$])) {
    line((ox + k * sx, -0.06), (ox + k * sx, 0.06), stroke: st)
    content((ox + k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  line((ox - 0.06, sy), (ox + 0.06, sy), stroke: st)
  content((ox - 0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$x_0$])
  curve(u => (ox + u * sx, calc.pow(1 - u, 2 / 3) * sy), 0, 0.99999, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(w => (ox + tw(w) * sx, (1 - w * w) * sy), 0, 1, n: 160, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dash-dotted"))
  content((ox + 0.52 * sx, 0.2 * sy), anchor: "center", lab(size: 8pt, fill: c.blue)[遠くから])
  content((ox + 1.62 * sx, 0.78 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[静かに離す])
})

#solution([2], level: "hatten", title: [時間を位置の積分で求める], aim: [速度が位置の関数でわかっているとき、置換積分で「かかる時間」を位置の積分に直すこと。同じ力でも、力学的エネルギーの値が違えば時間が変わることを、積分を計算して比べること。], fuda: "1-6, 1-8, 1-10", back: [第6節の置換積分、第10節のポテンシャルエネルギーと無限大までの積分、第3・4節の合成関数の微分と2階微分])[
  #plan[
    速度 $V$ は「1 s あたりに進む距離」なので、その逆数 $1 \/ abs(V)$ は「1 m 進むのにかかる時間」です。それを位置で積分すれば、かかる時間になるはずです。これを、時刻の積分を位置の積分に取りかえる置換積分で示します。

    (2) は、力からポテンシャルエネルギーを作り、遠くで止まっていたことから力学的エネルギーを決めて速さを出し、(1) の式に入れます。(3) は、時間の式を位置について逆に解き、微分して確かめます。静かに離した場合は、力学的エネルギーの値だけが変わります。出てくる積分は、円の面積に直します。
  ]
  #solve[
    #strong[(1)]　「1 m 進むのにかかる時間」$1 \/ V$ を、通った区間で積分した
    $ t_2 - t_1 = integral_(x_1)^(x_2) (dif x) / V(x) $
    が、求める式です。これを示します。物体の位置を $x(t)$ とすると、速度は $dif x \/ upright(d) t = V(x(t))$ です。そのあいだ $V(x) != 0$ なので、両辺を $V(x(t))$ で割ると
    $ 1 = 1 / V(x(t)) (dif x) / (dif t) $
    です。両辺を時刻 $t_1$ から $t_2$ まで積分します。左辺の積分は $t_2 - t_1$ です。

    右辺は、$f(u) = 1 \/ V(u)$、中の関数を $x(t)$ とした置換積分の形 $integral f(x(t)) (dif x \/ upright(d) t) dif t$ そのものです。$V$ はなめらかで、そのあいだ0にならないので、$f = 1 \/ V$ もなめらかに変わり、置換積分が使えます。積分区間を $x(t_1) = x_1$ から $x(t_2) = x_2$ に置き換えて
    $ t_2 - t_1 = integral_(t_1)^(t_2) 1 / V(x(t)) (dif x) / (dif t) dif t = integral_(x_1)^(x_2) (dif x) / V(x) $
    です。

    $x_2 < x_1$ のときを考えます。$V(x(t))$ は時刻について切れ目なく変わり、そのあいだ0にならないので、符号が変わりません（正から負へ変わるなら、途中で0を通るはずです）。物体は $x_1$ から、それより小さい $x_2$ へ進んだので、$V < 0$ です。積分の上端と下端を入れかえると、マイナスがつくので
    $ integral_(x_1)^(x_2) (dif x) / V(x) = integral_(x_2)^(x_1) (dif x) / (-V(x)) = integral_(x_2)^(x_1) (dif x) / abs(V(x)) $
    です。最後の積分は、下端が上端より小さく、被積分関数 $1 \/ abs(V)$ が正なので、正です。

    #kotae[$t_2 - t_1 = integral_(x_1)^(x_2) dif x \/ V(x)$。$x_2 < x_1$ では $V < 0$ で、上端と下端を入れかえると、正の関数 $1 \/ abs(V)$ の積分になる。]

    #strong[(2)]　まず、ポテンシャルエネルギーを作ります。十分遠くを基準にとると
    $ U(x) = - integral_infinity^x (- alpha / s^2) dif s = integral_infinity^x alpha / s^2 dif s = [- alpha / s]_infinity^x = - alpha / x $
    です（$integral_infinity^x$ は、$integral_X^x$ の $X -> infinity$ の極限です）。

    ほかの力ははたらかないので、力学的エネルギー $E = (1 \/ 2) m v^2 + U(x)$ は一定です。十分遠くでは、速さも $U = -alpha \/ x$ も0に近づくので、$E = 0$ です。したがって
    $ 1 / 2 m V^2 - alpha / x = 0 quad "より" quad abs(V(x)) = sqrt((2 alpha) / (m x)) $
    です。物体は原点に向かって（負の向きに）動くので、$V(x) = -sqrt(2 alpha \/ (m x))$ です。

    (1) の式を、$x_1 = x_0$ から原点まで使います。原点では $V$ が限りなく大きくなりますが、被積分関数 $1 \/ abs(V) = sqrt(m x \/ (2 alpha))$ は $x -> 0$ で0に近づき、0 から $x_0$ まで切れ目なく続くので、そのまま積分できます。
    $ T(x_0) = integral_(x_0)^0 (dif x) / V(x) = integral_0^(x_0) (dif x) / abs(V(x)) = sqrt(m / (2 alpha)) integral_0^(x_0) sqrt(x) dif x $
    $sqrt(x)$ の原始関数の1つは $(2 \/ 3) x^(3 \/ 2)$ なので
    $ T(x_0) = sqrt(m / (2 alpha)) [2 / 3 x^(3 \/ 2)]_0^(x_0) = 2 / 3 sqrt(m / (2 alpha)) x_0^(3 \/ 2) $
    です。$x_0^(3 \/ 2)$ に比例するので、$x_0$ を4倍にすると $4^(3 \/ 2) = 2^3 = 8$ 倍になります。

    $x_0$ から $x_0 \/ 2$ までの時間は、$x_0$ から原点までの時間から、$x_0 \/ 2$ から原点までの時間を引いたものです。$(1 \/ 2)^(3 \/ 2) = 1 \/ (2 sqrt(2)) = sqrt(2) \/ 4$ なので
    $ T(x_0) - T(x_0 / 2) = (1 - sqrt(2) / 4) T(x_0) approx 0.65 T(x_0) $
    です。遠いところではまだ遅いので、距離の前半に、全体の半分より長い時間がかかります（図1）。

    #zu([1], fig1, [$x(t)$ のグラフ（実線）。$x_0 \/ 2$ に着くのは $0.65 T$ で、原点に着くのは $T$。破線は、$x_0$ での速さのまま進んだ場合で、原点に着くのは $1.5 T$。])

    #kotae[$T(x_0) = (2 \/ 3) sqrt(m \/ (2 alpha)) x_0^(3 \/ 2)$。$x_0$ を4倍にすると、$T$ は8倍。\
    $x_0 \/ 2$ まで進むのにかかる時間は、$T(x_0)$ の $1 - sqrt(2) \/ 4 approx 0.65$ 倍。]

    #strong[(3)]　時刻 $t$ に位置 $x$ にいるとします。(1) の式から、$x_0$ から $x$ までにかかった時間が $t$ なので、(2) と同じ積分で
    $ t = integral_x^(x_0) (dif x') / abs(V(x')) = T(x_0) - T(x) = 2 / 3 sqrt(m / (2 alpha)) (x_0^(3 \/ 2) - x^(3 \/ 2)) $
    です（積分の変数を $x'$ と書きました）。これを $x^(3 \/ 2)$ について解きます。$c = (3 \/ 2) sqrt(2 alpha \/ m)$ とおき、両辺に $c$ をかけて移項すると
    $ x^(3 \/ 2) = x_0^(3 \/ 2) - c t quad "より" quad x(t) = (x_0^(3 \/ 2) - c t)^(2 \/ 3) quad (0 <= t < T(x_0)) $
    です。$T(x_0) = x_0^(3 \/ 2) \/ c$ なので、$x(t) = x_0 (1 - t \/ T(x_0))^(2 \/ 3)$ とも書けます。

    2回微分して確かめます。$w = x_0^(3 \/ 2) - c t$ とおくと、$dif w \/ upright(d) t = -c$ です。$x = w^(2 \/ 3)$ を、合成関数の微分で微分すると
    $ (dif x) / (dif t) = 2 / 3 w^(-1 \/ 3) dot (-c) = - (2 c) / 3 dot 1 / sqrt(x) $
    です（$w^(1 \/ 3) = x^(1 \/ 2)$ を使いました）。$2 c \/ 3 = sqrt(2 alpha \/ m)$ なので、これは (2) の $V(x)$ と一致します。もう1回、合成関数の微分で微分すると
    $ (dif^2 x) / (dif t^2) = - (2 c) / 3 dot (- 1 / 2) x^(-3 \/ 2) (dif x) / (dif t) = c / 3 x^(-3 \/ 2) dot (- (2 c) / 3 x^(-1 \/ 2)) = - (2 c^2) / 9 dot 1 / x^2 $
    です。$2 c^2 \/ 9 = (2 \/ 9) dot (9 \/ 4) dot (2 alpha \/ m) = alpha \/ m$ なので
    $ m (dif^2 x) / (dif t^2) = - alpha / x^2 = F(x) $
    で、運動方程式を満たします。

    次に、$x_0$ で静かに離した場合です。速さ0で $x_0$ から出発するので、力学的エネルギーは $E = U(x_0) = -alpha \/ x_0$ です。(2) と同じように速さを求めると
    $ 1 / 2 m V^2 = alpha / x - alpha / x_0 = (alpha (x_0 - x)) / (x_0 x) quad "より" quad 1 / abs(V(x)) = sqrt((m x_0) / (2 alpha)) sqrt(x / (x_0 - x)) $
    です。

    $x = x_0$ では $V = 0$ で、$1 \/ abs(V)$ が限りなく大きくなります。(1) の式は $V != 0$ のところでしか使えません。そこで、$h$ を小さな正の数として、$x_0$ より少し内側の $x_0 (1 - h^2)$ から原点までの時間を求め、あとで $h$ を0に近づけます。

    分母の $sqrt(x_0 - x)$ をなくすために、$w = sqrt(1 - x \/ x_0)$、つまり $x = x_0 (1 - w^2)$ とおきます。すると
    $ sqrt(x / (x_0 - x)) = sqrt(1 - w^2) / w, quad dif x = -2 x_0 w dif w $
    で、分母の $w$ が約分できます。$x = 0$ で $w = 1$、$x = x_0 (1 - h^2)$ で $w = h$ なので
    $ integral_0^(x_0 (1 - h^2)) sqrt(x / (x_0 - x)) dif x = integral_1^h sqrt(1 - w^2) / w (-2 x_0 w) dif w = 2 x_0 integral_h^1 sqrt(1 - w^2) dif w $
    です。

    $h$ を0に近づけます。物体は、離した瞬間から原点向きの力で動き出すので、$x_0$ から $x_0 (1 - h^2)$ までの時間は0に近づきます。したがって、$x_0$ から原点までの時間 $T_"静"$ は
    $ T_"静" = sqrt((m x_0) / (2 alpha)) dot 2 x_0 integral_0^1 sqrt(1 - w^2) dif w $
    です。$y = sqrt(1 - w^2)$ のグラフは、半径1の円 $w^2 + y^2 = 1$ の上半分です。そのうち $0 <= w <= 1$ の部分の下の面積は、円の面積 $pi$ の4分の1です（図2の左）。
    $ T_"静" = sqrt((m x_0) / (2 alpha)) dot 2 x_0 dot pi / 4 = pi / 2 sqrt(m / (2 alpha)) x_0^(3 \/ 2) $
    (2) の $T(x_0)$ と比べると
    $ T_"静" / T(x_0) = (pi \/ 2) / (2 \/ 3) = (3 pi) / 4 approx 2.36 $
    です。

    #zu([2], fig2, [左：$y = sqrt(1 - w^2)$ の下の面積は、半径1の円の4分の1。右：遠くから来て $x_0$ を通る物体（実線）と、$x_0$ で静かに離した物体（1点鎖線）の $x(t)$。離した物体は、はじめがゆっくりなので、原点に着くのが遅い。])

    #kotae[$x(t) = x_0 (1 - t \/ T(x_0))^(2 \/ 3)$（$0 <= t < T(x_0)$）。静かに離した場合の時間は、$T(x_0)$ の $3 pi \/ 4 approx 2.36$ 倍。]
  ]
  #verify(
    unit: [$F = -alpha \/ x^2$ から、$alpha$ の単位は $"N" dot "m"^2 = "kg" dot "m"^3"/s"^2$ です。$m \/ alpha$ の単位は $"s"^2"/m"^3$ なので、$sqrt(m \/ alpha) x_0^(3 \/ 2)$ の単位は s で、時間になっています。],
    limit: [$alpha$ を大きくする（強く引く）と $T$ は小さくなり、$alpha -> infinity$ で0に近づきます。$x_0 -> infinity$ では $T$ は限りなく大きくなり、遠くで止まっていた物体が動き出すには限りなく長い時間がかかる、という場面とも合います。],
    number: [$sqrt(m \/ (2 alpha)) x_0^(3 \/ 2) = x_0 \/ abs(V(x_0))$ なので、$T(x_0)$ は、$x_0$ での速さのまま進む時間 $x_0 \/ abs(V(x_0))$ の 2/3 倍です。実際は近づくほど速くなるので、短くなるのは見込みと合います（図1の破線）。静かに離した場合は、$x_0$ での力がずっと続くとすると、$x_0 = (1 \/ 2)(alpha \/ (m x_0^2)) t^2$ から $t = sqrt(2 m \/ alpha) x_0^(3 \/ 2) = 3 T(x_0)$ です。実際は近づくほど力が強くなるので、3倍より短い 2.36 倍は、もっともらしい値です。],
    other: [(2) の $V(x)$ を、速度が位置で決まるときの加速度の式 $a = V (dif V \/ upright(d) x)$ に入れても確かめられます。
      $ a = V (dif V) / (dif x) = -sqrt((2 alpha) / m) x^(-1 \/ 2) dot 1 / 2 sqrt((2 alpha) / m) x^(-3 \/ 2) = - alpha / (m x^2) $
      で、(3) の2回微分と一致します。],
    other-label: [別の道すじ],
  )
  #pitfall[
    - (2) で $V$ を正のまま $integral_(x_0)^0 dif x \/ V$ を計算し、負の時間を出す誤り：原点に向かう運動では $V < 0$ です。時間が負になったら、$V$ の符号か、積分の向きを見直します。
    - (2) で、ポテンシャルエネルギーの基準を $x_0$ にしたまま $E = 0$ とする誤り：$E = 0$ は、十分遠くを $U$ の基準にしたときの値です。$x_0$ を基準にして $E = 0$ とすると、$x_0$ で速さ0になり、(3) の静かに離した場合の時間が出てしまいます。(2) の物体が $x_0$ を通るときの速さが0になっていないかで気づけます。
    - (3) で $w^(2 \/ 3)$ を微分するとき、中の関数の微分 $-c$ をかけ忘れる誤り：速度が正、つまり原点から遠ざかる向きになってしまいます。速度の符号が運動の向きと合うかで気づけます。
  ]
  #further[
    太陽が地球を引く力も距離の2乗に反比例するので（第6巻第1節「万有引力」）、同じ計算ができます。遠くで止まっていた物体が、地球の軌道の位置から太陽の中心まで落ちる時間は約27日です。地球がその場で急に止まった場合は、その $3 pi \/ 4$ 倍で、約65日かかります。
  ]
]
