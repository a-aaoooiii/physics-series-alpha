#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横は ξ = x√(α/2D)、ξ0 = 3。(a) ずらした山 e^{−(ξ−ξ0e^{−αt})²}/√π（αt = 0, 0.5, 1.5）。(b) 1点から e^{−(ξ−ξ0e^{−αt})²/(1−e^{−2αt})}/√(π(1−e^{−2αt}))（αt = 0.05, 0.5, 1.5）
#let panel(shape, ts, cols, labs, top) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.86
  let sy = 1.55
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.9 * sx, 0), (5.1 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, top * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.1 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$xi$])
  content((0, top * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[分布])
  line((3 * sx, -0.06), (3 * sx, 0.06), stroke: st)
  content((3 * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$xi_0$])
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  for (i, t) in ts.enumerate() {
    let (col, ds) = cols.at(i)
    fplot(q => shape(q, t), -1.8, 4.9, sx: sx, sy: sy, n: 240, stroke: (paint: col, thickness: 1.2pt, dash: ds))
    let m = 3 * calc.exp(-t)
    let (dx, h, an) = labs.at(i)
    content(((m + dx) * sx, h * sy), anchor: an, lab(size: 8pt, fill: col)[$alpha t = #t$])
  }
})
#let cols = ((c.sub, "dotted"), (c.orange, "dashed"), (c.blue, "solid"))
#let fig1 = grid(columns: (1fr, 1fr), column-gutter: 6pt, row-gutter: 5pt, align: center + bottom,
  panel((q, t) => calc.exp(-calc.pow(q - 3 * calc.exp(-t), 2)) / calc.sqrt(calc.pi), (0, 0.5, 1.5), cols, ((0.12, 0.61, "south-west"), (0.2, 0.61, "south"), (0.03, 0.61, "south")), 1.55),
  panel((q, t) => { let w = 1 - calc.exp(-2 * t); calc.exp(-calc.pow(q - 3 * calc.exp(-t), 2) / w) / calc.sqrt(calc.pi * w) }, (0.05, 0.5, 1.5), cols, ((0.4, 1.35, "west"), (0, 0.82, "south"), (0.03, 0.61, "south")), 2.05),
  lab(size: 8.5pt)[(a)　ずらした山から], lab(size: 8.5pt)[(b)　1点から],
)

#solution([2], level: "hatten", title: [引き戻されながら広がる粒], aim: [流れの式から固有値の問題を作り、遠くの条件で固有値を決めること。母関数で和をまとめ、直交性で重みつき平均を取り出すこと。], fuda: "27-2, 27-4, 27-8, 15-9", back: [第4節のエルミートの方程式・母関数・漸化式・直交性、第2節の重み、第8節の固有関数展開、第15巻の連続の式と拡散方程式])[
  #plan[
    粒は生まれも消えもしないので、連続の式から $u$ の方程式ができます。時刻によらない分布は、2つの流れがつり合う分布です。この分布をくくり出すと、残りの $y$ の方程式がエルミートの方程式になります。

    (2) は、ずらした山を展開すると、係数が母関数の形になっていることに気づけば、和がまとまります。(3) は、分布そのものを求めず、$x$ と $x^2$ をエルミート多項式で書いて、直交性で必要な係数だけを取り出します。
  ]
  #solve[
    #strong[(1)]　#strong[方程式]　流れは $j = -D partial u \/ partial x - alpha x u$ です。粒の量は変わらないので、連続の式 $partial u \/ partial t = -partial j \/ partial x$ から、次の方程式になります。
    $ (partial u) / (partial t) = D (partial^2 u) / (partial x^2) + alpha (partial) / (partial x) (x u) $

    #strong[時刻によらない分布]　$partial j \/ partial x = 0$ なので、$j$ は場所によらない定数です。遠くでは $u$ が速く0に近づき、粒の流れもないので、$j = 0$ です。$D upright(d) u_"s" \/ upright(d) x = -alpha x u_"s"$ は、両辺を $D u_"s"$ で割って積分すると解けます。
    $ ln u_"s" = -(alpha x^2) / (2 D) + "定数", quad u_"s" = sqrt(alpha / (2 pi D)) thin ee^(-alpha x^2 \/ (2 D)) = sqrt(alpha / (2 pi D)) thin ee^(-xi^2) $
    指数関数の前の定数は、全体の量が1になるように、ガウス積分 $integral ee^(-a x^2) dif x = sqrt(pi \/ a)$ で決めました。

    #strong[$y$ の方程式]　$x$ での微分は $sqrt(alpha \/ (2 D))$ と $xi$ での微分の積なので、$D partial^2 \/ partial x^2 = (alpha \/ 2) partial^2 \/ partial xi^2$、$partial (x u) \/ partial x = partial (xi u) \/ partial xi$ です。$u = ee^(-xi^2) y ee^(-mu t)$（定数は省きます）を入れ、′ を $xi$ での微分とします。
    $ (ee^(-xi^2) y)'' &= ee^(-xi^2) (y'' - 4 xi y' + (4 xi^2 - 2) y) \
      (xi ee^(-xi^2) y)' &= ee^(-xi^2) (xi y' + (1 - 2 xi^2) y) $
    1つ目に $alpha \/ 2$、2つ目に $alpha$ をかけて足すと、$y$ の項は打ち消し合い、$ee^(-xi^2) alpha (y'' \/ 2 - xi y')$ が残ります。これが $-mu ee^(-xi^2) y$ に等しいので、次の式になります。
    $ y'' - 2 xi y' + (2 mu) / alpha y = 0 $

    #strong[遠くの条件]　これは $lambda = 2 mu \/ alpha$ のエルミートの方程式です。級数の解が途中で止まらないと、$y$ は $xi$ が大きいところで $ee^(xi^2)$ のように増えます。$u = ee^(-xi^2) y$ では指数関数が打ち消し合い、$u$ は $xi$ のべきのようにゆっくりしか変わりません。

    許される分布は、$ee^(-alpha x^2 \/ (4 D)) = ee^(-xi^2 \/ 2)$ より速く0に近づくものだけでした。止まらない級数はこの条件に合わないので、級数は途中で止まり、$lambda = 2 n$、つまり $mu = n alpha$ です。

    #kotae[$u_"s" = sqrt(alpha \/ (2 pi D)) ee^(-alpha x^2 \/ (2 D))$。許されるのは $mu_n = n alpha$（$n = 0, 1, 2, dots$）で、$y = H_n (xi)$。遠くの条件は、止まらない級数を除くのに使う。]

    #strong[(2)]　$xi_0 = x_0 sqrt(alpha \/ (2 D))$ とおくと、時刻0の分布は、定数 $sqrt(alpha \/ (2 pi D))$ と $ee^(-(xi - xi_0)^2)$ の積です。指数を展開すると、母関数 $ee^(2 xi s - s^2) = sum H_n (xi) s^n \/ n!$ で $s = xi_0$ とおいた形が現れます。
    $ ee^(-(xi - xi_0)^2) = ee^(-xi^2) ee^(2 xi xi_0 - xi_0^2) = ee^(-xi^2) sum_(n = 0)^infinity H_n (xi) xi_0^n / n! $
    これで、(1) の解の和に分かれました。$n$ 番目の項は、時間とともに $ee^(-n alpha t)$ 倍になります。$xi_0^n ee^(-n alpha t) = (xi_0 ee^(-alpha t))^n$ なので、和は、$s = xi_0 ee^(-alpha t)$ とおいた母関数に戻ります。
    $ u(x, t) = sqrt(alpha / (2 pi D)) thin ee^(-xi^2) sum_(n = 0)^infinity H_n (xi) (xi_0 ee^(-alpha t))^n / n! = sqrt(alpha / (2 pi D)) thin ee^(-(xi - xi_0 ee^(-alpha t))^2) $
    $xi$ を $x$ に戻すと、$u_"s"$ の中心を $x_0 ee^(-alpha t)$ にずらしたものです。

    #kotae[$u(x, t) = u_"s" (x - x_0 ee^(-alpha t))$。山は幅も高さも変えずに、中心だけが $x_0 ee^(-alpha t)$ と原点へ戻る（図1(a)）。]

    #strong[(3)]　分布を $u = ee^(-xi^2) sum c_n H_n (xi) ee^(-n alpha t)$ と書きます。両辺に $H_m (xi)$ をかけて $x$ で積分すると、$H_m H_n ee^(-xi^2)$ の直交性で、$n = m$ の項だけが残ります。
    $ integral_(-infinity)^infinity H_m (xi) u(x, t) dif x = A_m c_m ee^(-m alpha t) $
    $A_m$ は、$H_m^2 ee^(-xi^2)$ の $x$ での積分で、時刻によりません。左辺は、$u$ を重みとする $H_m (xi)$ の平均 $chevron.l H_m chevron.r$ です（$u$ の全体の量は1です）。

    時刻0では $u = delta(x - x_0)$ なので、左辺は $H_m (xi_0)$ です。したがって $A_m c_m = H_m (xi_0)$ で、$A_m$ や $c_m$ を計算しなくても、平均の時間変化がわかります。
    $ chevron.l H_m chevron.r = H_m (xi_0) thin ee^(-m alpha t) $

    #strong[中心]　$xi = H_1 \/ 2$ なので、$chevron.l xi chevron.r = (1 \/ 2) dot 2 xi_0 ee^(-alpha t) = xi_0 ee^(-alpha t)$ です。$x$ に戻すと $chevron.l x chevron.r = x_0 ee^(-alpha t)$ となり、(2) の山の中心と同じ動きです。

    #strong[幅]　$H_2 = 4 xi^2 - 2$、$H_0 = 1$ から $xi^2 = (H_2 + 2 H_0) \/ 4$ です。
    $ chevron.l xi^2 chevron.r = 1 / 4 ((4 xi_0^2 - 2) ee^(-2 alpha t) + 2) = xi_0^2 ee^(-2 alpha t) + 1 / 2 (1 - ee^(-2 alpha t)) $
    幅の2乗は、展開すると $chevron.l xi^2 chevron.r - chevron.l xi chevron.r^2$ です。引くと $xi_0^2$ の項が消えるので、幅は、はじめの場所によりません。$x^2 = (2 D \/ alpha) xi^2$ を使って $x$ に戻します。
    $ chevron.l (x - chevron.l x chevron.r)^2 chevron.r = (2 D) / alpha dot 1 / 2 (1 - ee^(-2 alpha t)) = D / alpha (1 - ee^(-2 alpha t)) $

    #strong[短い時間]　$alpha t$ が1よりずっと小さいと、$1 - ee^(-2 alpha t) approx 2 alpha t$ なので、幅の2乗は $2 D t$ に近づきます。引き戻しのない広がりと同じ値です。幅がまだ小さいので、山の右と左で引き戻しの速さがほとんど変わらず、引き戻しは山全体を運ぶだけだからです。

    #strong[長い時間]　$ee^(-2 alpha t) -> 0$ なので、$D \/ alpha$ に近づきます。これは $u_"s"$ の幅の2乗で、広がろうとする流れと、引き戻す流れがつり合った幅です。(2) の山は、はじめからこの幅だったので、太りも細りもしませんでした。

    #zu([1], fig1, [横軸は $xi = x sqrt(alpha \/ (2 D))$、$xi_0 = 3$。(a) $u_"s"$ をずらした山は、形を変えずに原点へ戻る。(b) 1点から始めると、同じ中心の動きをしながら太り、(a) の形に近づく。])

    #kotae[$chevron.l x chevron.r = x_0 ee^(-alpha t)$、幅の2乗は $(D \/ alpha)(1 - ee^(-2 alpha t))$。短い時間では $2 D t$（引き戻しが山を太らせも細らせもしない）、長い時間では $D \/ alpha$（広がりと引き戻しがつり合う）。]
  ]
  #verify(
    unit: [$D$ は m²/s、$alpha$ は 1/s なので、$D \/ alpha$ は m² で、幅の2乗の単位です。$xi = x sqrt(alpha \/ (2 D))$ と $alpha t$ には単位がなく、指数の中に置けます。],
    limit: [$alpha -> 0$ とすると、どの時刻でも、中心は $x_0$ のまま、幅の2乗は $2 D t$ になり、引き戻しのない拡散方程式の、1点から広がる山に戻ります。],
    number: [幅の2乗を $V$ とし、中心 $x_0 ee^(-alpha t)$、幅の2乗 $V$ のガウス関数の山を方程式に入れると、$dif V \/ upright(d) t = 2 D - 2 alpha V$ なら解になります。$V = (D \/ alpha)(1 - ee^(-2 alpha t))$ の微分は $2 D ee^(-2 alpha t)$ で、右辺と一致します。(2) は $V = D \/ alpha$ で、微分が0の場合です。],
  )
  #pitfall[
    #slip([(1) で、「遠くで $u -> 0$」だけを条件にする], [止まらない級数でも、$ee^(-xi^2) y$ はべきのようにゆっくり0へ近づくことがあり、$mu > 0$ なら除けません。], [$mu$ が $alpha$ の整数倍に決まらなくなります。偶関数の解が遠くで $abs(xi)^(-1 - mu \/ alpha)$ のように減ることを、方程式に $u = abs(xi)^(-q)$ を入れて確かめると気づけます。])
    #slip([(2) で、和の全体に $ee^(-alpha t)$ を1回だけかける], [減る速さは、$n$ ごとに違い、$n alpha$ です。], [全体の量が $ee^(-alpha t)$ に減ってしまい、粒が消えたことになります。$n = 0$ の項は減らないことからも気づけます。])
    #slip([(3) で、$chevron.l x^2 chevron.r$ をそのまま幅の2乗とする], [原点から測った2乗の平均には、中心のずれ $chevron.l x chevron.r^2$ が入っています。], [$t = 0$ で $x_0^2$ になります。1点に集めた粒の幅は0のはずです。])
  ]
  #further[
    ばねにつながれた、量子力学の粒子でも、いちばん低いエネルギーの山をずらして放すと、山は形を変えずに動きます。時間の因子が $ee^(-n alpha t)$ から $ee^(-ii n omega t)$ にかわるので、戻るかわりに往復します（第40巻第10節「コヒーレント状態」）。
  ]
]
