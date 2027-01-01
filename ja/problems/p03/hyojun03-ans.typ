#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：半減期 2.0 h と 1.0 h の2段の崩壊。N0 を1とする
#let fig-decay = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.72, 3.2)
  let l1 = calc.ln(2) / 2
  let l2 = calc.ln(2)
  let n1(t) = calc.exp(-l1 * t)
  let n2(t) = calc.exp(-l1 * t) - calc.exp(-l2 * t)
  xy-axes(x1: 9, y1: 1, sx: sx, sy: sy, xt: (2, 4, 6, 8), yt: (0.25, 0.5, 1), xl: [$t$（h）], yl: [$N \/ N_0$], pad: 0.3)
  line((2 * sx, 0), (2 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, 0.25 * sy), (2 * sx, 0.25 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, 0.5 * sy), (2 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(n1, 0, 9, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(n2, 0, 9, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.5pt))
  fplot(t => 1 - n1(t) - n2(t), 0, 9, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.3pt, dash: "dashed"))
  circle((2 * sx, 0.25 * sy), radius: 0.055, fill: c.red, stroke: none)
  content((1.0 * sx, 0.76 * sy), anchor: "west", lab(fill: c.blue)[$N_1$（A）])
  content((2.9 * sx, 0.085 * sy), anchor: "west", lab(fill: c.red)[$N_2$（B）])
  content((6.2 * sx, 0.86 * sy), anchor: "south-east", lab(fill: c.green)[$N_3$（C）])
})

#solution([3], level: "hyojun", title: [崩壊が2段続くとき], aim: [入ってくる分と出ていく分から1階線形の方程式を立てて解き、2つの指数関数の差が、重解の $t upright(e)^(-lambda t)$ に移り変わる様子を見ること。], fuda: "2-1, 3-4, 3-6, 3-8", back: [第2巻第1節の1次の近似、第4節の積分因子、第6節の特性方程式と重解、第8節の減衰の3つの場合])[
  #plan[
    B の数は、A が崩壊した分だけ増え、B 自身が崩壊した分だけ減ります。これを式にすると、右辺に $upright(e)^(-lambda_1 t)$ が入った1階線形微分方程式になるので、積分因子で解きます。

    $lambda_1 = lambda_2$ では (1) の答えの分母が0になりますが、分子も0に近づきます。小さな差 $epsilon$ で展開すると、比の極限が見えます。(4) では、1階の式を2つ重ねると2階の式になることを使います。
  ]
  #solve[
    #strong[(1)]　1秒あたりに、B は A の崩壊で $lambda_1 N_1$ 個増え、B の崩壊で $lambda_2 N_2$ 個減ります。したがって、次の1階線形微分方程式になります。
    $ (dif N_2) / (dif t) = lambda_1 N_1 - lambda_2 N_2 quad "つまり" quad N'_2 + lambda_2 N_2 = lambda_1 N_0 upright(e)^(-lambda_1 t) $

    積分因子は $upright(e)^(lambda_2 t)$ です。両辺にかけると、左辺は積の微分になり
    $ (upright(e)^(lambda_2 t) N_2)' = lambda_1 N_0 upright(e)^((lambda_2 - lambda_1) t) $
    です。$lambda_2 - lambda_1 != 0$ なので、0から $t$ まで積分すると、$N_2 (0) = 0$ から
    $ upright(e)^(lambda_2 t) N_2 = (lambda_1 N_0) / (lambda_2 - lambda_1) (upright(e)^((lambda_2 - lambda_1) t) - 1) $
    です。両辺に $upright(e)^(-lambda_2 t)$ をかけます。
    #kotae[$N'_2 + lambda_2 N_2 = lambda_1 N_0 upright(e)^(-lambda_1 t)$、$N_2 = [lambda_1 N_0 \/ (lambda_2 - lambda_1)] (upright(e)^(-lambda_1 t) - upright(e)^(-lambda_2 t))$。]

    #strong[(2)]　$N_2$ を微分すると
    $ N'_2 = (lambda_1 N_0) / (lambda_2 - lambda_1) (lambda_2 upright(e)^(-lambda_2 t) - lambda_1 upright(e)^(-lambda_1 t)) $
    です。これが0になるのは $lambda_2 upright(e)^(-lambda_2 t) = lambda_1 upright(e)^(-lambda_1 t)$、つまり $upright(e)^((lambda_2 - lambda_1) t) = lambda_2 \/ lambda_1$ のときです。両辺の自然対数をとって
    $ t_m = (ln (lambda_2 \/ lambda_1)) / (lambda_2 - lambda_1) $
    です。$lambda_2 > lambda_1$ なら分子も分母も正、$lambda_2 < lambda_1$ ならどちらも負なので、いつも $t_m > 0$ です。

    $N'_2 (0) = lambda_1 N_0 > 0$ で、$N'_2 = 0$ となるのは $t_m$ の1回だけです。時間がたつと $N_2$ は0に近づくので、$N_2$ は $t_m$ まで増え、そのあと減ります。$t_m$ でいちばん多くなります。

    半減期 $T$ と崩壊の定数 $lambda$ の関係は $lambda = ln 2 \/ T$ です。B の半減期は A の半分なので、$lambda_2 = 2 lambda_1$ です。時刻の単位を h として
    $ t_m = (ln 2) / (2 lambda_1 - lambda_1) = (ln 2) / lambda_1 = 2.0 "h" $
    で、ちょうど A の半減期です。このとき $upright(e)^(-lambda_1 t_m) = 1 \/ 2$、$upright(e)^(-lambda_2 t_m) = 1 \/ 4$ なので
    $ N_1 = N_0 / 2, quad N_2 = (lambda_1 N_0) / lambda_1 (1 / 2 - 1 / 4) = N_0 / 4, quad N_3 = N_0 - N_1 - N_2 = N_0 / 4 $
    です（図1）。原子核の数の合計は、いつも $N_0$ です。
    #kotae[$t = ln (lambda_2 \/ lambda_1) \/ (lambda_2 - lambda_1)$。半減期 2.0 h と 1.0 h では $t = 2.0$~h で、$N_1 : N_2 : N_3 = 2 : 1 : 1$。]

    #strong[(3)]　$lambda_2 = lambda_1 + epsilon$ とおいて、(1) の答えを書き直します。
    $ N_2 = (lambda_1 N_0) / epsilon upright(e)^(-lambda_1 t) (1 - upright(e)^(-epsilon t)) $
    $epsilon t$ が1よりずっと小さいとき、1次の近似 $upright(e)^(-epsilon t) approx 1 - epsilon t$ から $1 - upright(e)^(-epsilon t) approx epsilon t$ です。分母の $epsilon$ と打ち消し合って
    $ N_2 approx (lambda_1 N_0) / epsilon upright(e)^(-lambda_1 t) dot epsilon t = N_0 lambda_1 t upright(e)^(-lambda_1 t) $
    です。$epsilon -> 0$ では、近似のずれも0に近づきます。

    次に、$lambda_1 = lambda_2 = lambda$ の方程式 $N'_2 + lambda N_2 = lambda N_0 upright(e)^(-lambda t)$ を直接解きます。積分因子 $upright(e)^(lambda t)$ をかけると、右辺の指数関数がちょうど消えて
    $ (upright(e)^(lambda t) N_2)' = lambda N_0 $
    です。右辺は定数なので、積分すると $upright(e)^(lambda t) N_2 = lambda N_0 t$（$N_2 (0) = 0$ を使いました）で、上の極限と同じ関数です。
    #kotae[どちらの道でも $N_2 = N_0 lambda t upright(e)^(-lambda t)$。]

    #strong[(4)]　(1) の式は $N'_2 + lambda_2 N_2 = lambda_1 N_1$ です。両辺を微分すると、$N'_1 = -lambda_1 N_1$ から
    $ N''_2 + lambda_2 N'_2 = lambda_1 N'_1 = -lambda_1 (lambda_1 N_1) $
    です。右辺のかっこの中 $lambda_1 N_1$ に、もう一度 $N'_2 + lambda_2 N_2$ を入れると
    $ N''_2 + lambda_2 N'_2 = -lambda_1 (N'_2 + lambda_2 N_2) $
    で、右辺を移項すると、示したい式になります。

    ばねの式と見比べると、$gamma = lambda_1 + lambda_2$、$omega_0^2 = lambda_1 lambda_2$ です。3つの場合を分けるのは、$gamma$ と $2 omega_0$ の大小、つまり $gamma^2 - 4 omega_0^2$ の符号でした。
    $ gamma^2 - 4 omega_0^2 = (lambda_1 + lambda_2)^2 - 4 lambda_1 lambda_2 = (lambda_1 - lambda_2)^2 >= 0 $
    負にはならないので、減衰振動にはなりません。$lambda_1 != lambda_2$ なら過減衰、$lambda_1 = lambda_2$ なら臨界減衰にあたります。

    次に、特性方程式を作ります。$lambda$ は崩壊の定数に使っているので、特性方程式の文字は $r$ にします。$N_2 = upright(e)^(r t)$ を代入すると、$r^2 + (lambda_1 + lambda_2) r + lambda_1 lambda_2 = 0$ で、解は $r = -lambda_1$、$-lambda_2$ です。$upright(e)^(-lambda_1 t)$ と $upright(e)^(-lambda_2 t)$ が解なので、重ね合わせの原理から、差を $lambda_2 - lambda_1$ で割った
    $ (upright(e)^(-lambda_1 t) - upright(e)^(-lambda_2 t)) / (lambda_2 - lambda_1) $
    も解です。$lambda_2$ が $lambda_1$ に近づくと、2つの指数関数は同じ関数に近づき、差は0に近づきます。けれども、差を $lambda_2 - lambda_1$ で割ったものは0にならず、(3) のとおり $t upright(e)^(-lambda_1 t)$ に近づきます。

    $lambda_1 = lambda_2 = lambda$ では、特性方程式の解は重解 $r = -lambda$ だけです。このとき加わる $t upright(e)^(-lambda t)$ は、ほとんど同じになった2つの解の「差」が残したものです。
    #kotae[$lambda_1 != lambda_2$ なら過減衰、$lambda_1 = lambda_2$ なら臨界減衰（減衰振動にはならない）。\ $t upright(e)^(-lambda t)$ は、2つの指数関数の差を、崩壊の定数の差で割ったものの極限。]
  ]
  #zu([1], fig-decay, [(2) の数値での、A（青）、B（赤）、C（緑の破線）の数。B は $t = 2.0$~h でいちばん多くなる。])
  #verify(
    unit: [$lambda$ は 1/h なので、$lambda t$ と $lambda_1 \/ (lambda_2 - lambda_1)$ は単位のない数です。$t_m$ は、単位のない数を 1/h で割るので h です。],
    limit: [$t$ が小さいとき、(1) の $N_2$ は $upright(e)^(-u) approx 1 - u$ から $lambda_1 N_0 t$ です。はじめは B の崩壊をまだ無視でき、A が崩壊した分だけ増えます。(3) の $N_0 lambda t upright(e)^(-lambda t)$ も、同じ形で始まります。],
    number: [(2) の時刻に、入る数と出る数を比べます。1 h あたり、入る数は $lambda_1 N_0 \/ 2$、出る数は $2 lambda_1 times N_0 \/ 4 = lambda_1 N_0 \/ 2$ で、等しくなります。「いちばん多いとき、増えも減りもしない」ことと合います。],
  )
  #pitfall[
    - (1) の右辺を、定数の $lambda_1 N_0$ としてしまう誤りです。入ってくる数は、そのとき残っている A の数 $N_1$ に比例するので、時間とともに減ります。定数のまま解くと、$N_2$ は $lambda_1 N_0 \/ lambda_2$（(2) の数値では $N_0 \/ 2$）に近づいて、なくなりません。最後には全部が C に変わるはずなので、気づけます。
    - (3) で、「分母が0になるので $N_2$ は無限大」または「差が0になるので $N_2 = 0$」とする誤りです。分子と分母が両方とも0に近づくので、比の極限を調べないと値はわかりません。$N_2$ は $N_0$ をこえず、A が崩壊しているあいだは0でもないはずです。正しい答えでは、$t = 1 \/ lambda$ でいちばん多く、$N_0 \/ upright(e) approx 0.37 N_0$ です。
  ]
  #further[
    $lambda_2$ が $lambda_1$ よりずっと大きい（B がすぐ崩壊する）と、しばらくして $upright(e)^(-lambda_2 t)$ の項が消え、$lambda_2 N_2 approx lambda_1 N_1$ が続くようになります。B は、A から入ってくるのと同じ速さで崩壊し、A の半減期に合わせて減っていきます。こうした関係は、第56巻第6節「放射能と崩壊の法則」でくわしく扱います。
  ]
]
