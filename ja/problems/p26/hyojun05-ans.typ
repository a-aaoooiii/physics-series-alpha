#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：縁（灰の点線）、深さ 0.1λ（青の破線）、0.2λ（赤）での u/V0。横は x/λ（−1/2〜1/2）
#let ue(q, d) = calc.exp(-2 * calc.pi * d) * calc.cos(2 * calc.pi * q) + calc.exp(-6 * calc.pi * d) * calc.cos(6 * calc.pi * q)
#let fig-depth = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 8.0
  let sy = 0.95
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.5 * sx - 0.25, 0), (0.5 * sx + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.5 * sx + 0.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -2.1 * sy), (0, 2.1 * sy + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.1 * sy + 0.41), anchor: "south", lab(size: 8pt, fill: c.sub)[$u$])
  for (v, t) in ((-0.5, [$-lambda \/ 2$]), (0.5, [$lambda \/ 2$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, 0.13), anchor: "south", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in ((-2, [$-2 V_0$]), (-1, [$-V_0$]), (1, [$V_0$]), (2, [$2 V_0$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.13, v * sy + if v == 2 { 0.16 } else { 0 }), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.sub, t)))
  }
  fplot(q => ue(q, 0), -0.5, 0.5, sx: sx, sy: sy, n: 160, stroke: (paint: c.sub, thickness: 1.0pt, dash: "dotted"))
  fplot(q => ue(q, 0.1), -0.5, 0.5, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  fplot(q => ue(q, 0.2), -0.5, 0.5, sx: sx, sy: sy, n: 160, stroke: (paint: c.red, thickness: 1.4pt))
  content((0.075 * sx, 1.55 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[縁 $y = 0$])
  arr((1.55, 1.05), (0.045 * sx, ue(0.045, 0.1) * sy + 0.04), color: c.blue, w: 0.6pt, s: 0.3)
  content((1.6, 1.05), anchor: "west", lab(size: 8pt, fill: c.blue)[$y = 0.1 lambda$])
  arr((-1.75, 0.95), (-0.07 * sx, ue(0.07, 0.2) * sy + 0.04), color: c.red, w: 0.6pt, s: 0.3)
  content((-1.8, 0.95), anchor: "east", lab(size: 8pt, fill: c.red)[$y = 0.2 lambda$])
})

#solution([5], level: "hyojun", title: [細かい模様は、波長くらいの奥で見えなくなる], display: [細かい模様は、\ 波長くらいの奥で見えなくなる], aim: [縁の形が違っても、模様の消え方が波長だけで決まることを見ること。消え方の式を逆に使い、離れたところからどこまで細かい模様を読めるかを見積もること。], fuda: "26-4, 26-5", back: [第4節の変数分離と、番号の大きい項の消え方、第5節の極座標の変数分離])[
  #plan[
    まず、縁の模様が1つの波だけの場合を解きます。$x$ の向きに波打つので、$y$ の向きは指数関数になり、遠くで0になるほうを選びます。2つの波がまざった縁の値は、1つずつ解いて足します。円では $r^m$ と $r^(-m)$ を使い、同じ波長で比べるために、振幅を $ee$ の指数の形に直します。(3) は、振幅の式を「見える」条件にして、波長について解きます。
  ]
  #solve[
    #strong[(1)]　$k = 2 pi \/ lambda$ と書きます。縁の値が $cos k x$ の形なので、$u = cos(k x) Y(y)$ とおいてラプラス方程式に入れると
    $ -k^2 cos(k x) Y + cos(k x) Y'' = 0 quad "つまり" quad Y'' = k^2 Y $
    です。解は $ee^(k y)$ と $ee^(-k y)$ の組み合わせです。$y -> infinity$ で0になるのは $ee^(-k y)$ のほうだけで、$y = 0$ で $V_0$ になるように定数を決めると
    $ u = V_0 cos (2 pi x) / lambda ee^(-2 pi y \/ lambda) $
    です。境界の値を決めた解は1つなので、これが答えです。

    2つめの縁の値では、$cos(6 pi x \/ lambda)$ は波長 $lambda \/ 3$ の波です。上の式の $lambda$ を $lambda \/ 3$ に変えたものを足します。
    $ u = V_0 (cos (2 pi x) / lambda ee^(-2 pi y \/ lambda) + cos (6 pi x) / lambda ee^(-6 pi y \/ lambda)) $
    2つの波の振幅は、$y = 0.1 lambda$ で $0.533 V_0$ と $0.152 V_0$、$y = 0.2 lambda$ で $0.285 V_0$ と $0.023 V_0$ です。

    描くために、いくつかの点の値を求めます。$x = 0$ では2つの波がどちらも山です。$x = lambda \/ 6$ では、長い波が $1 \/ 2$、短い波が $-1$ です。$x = lambda \/ 4$ ではどちらも0です（$V_0$ を単位）。
    #align(center, table(columns: 6, stroke: 0.4pt + c.line, inset: 5pt, align: center + horizon,
      [$x$], [$0$], [$lambda \/ 6$], [$lambda \/ 4$], [$lambda \/ 3$], [$lambda \/ 2$],
      [$y = 0$], [$2$], [$-0.5$], [$0$], [$0.5$], [$-2$],
      [$y = 0.1 lambda$], [$0.69$], [$0.11$], [$0$], [$-0.11$], [$-0.69$],
      [$y = 0.2 lambda$], [$0.31$], [$0.12$], [$0$], [$-0.12$], [$-0.31$],
    ))
    縁の値には細かい凹凸がありますが、$0.2 lambda$ 入っただけで、ほぼ波長 $lambda$ の波だけになります（図1）。
    #kotae[$u = V_0 cos(2 pi x \/ lambda) ee^(-2 pi y \/ lambda)$。2つめの縁の値では、波長 $lambda \/ 3$ の波が先に消える（図1）。]

    #strong[(2)]　円の中では中心で有限な $r^m$ を、円の外では遠くで0になる $r^(-m)$ を使います。$r = a$ で $V_0 cos m phi$ になるように定数を決めると、次の式になります。
    $ u_"中" = V_0 (r / a)^m cos m phi, quad quad u_"外" = V_0 (r / a)^(-m) cos m phi $
    縁から $d$ だけ離れた点は、中では $r = a - d$、外では $r = a + d$ です。振幅は、中で $V_0 (1 - d \/ a)^m$、外で $V_0 (1 + d \/ a)^(-m)$ です。

    同じ波長で比べるために、$a = m lambda \/ (2 pi)$ を使って $a$ を消すと、$d \/ a = 2 pi d \/ (m lambda)$ です。中の振幅は、$(dots)^m = ee^(m ln(dots))$ と書くと
    $ V_0 ee^(m ln(1 - 2 pi d \/ (m lambda))) $
    です。$lambda$ と $d$ を変えずに $m$ を大きくすると、$2 pi d \/ (m lambda)$ は小さくなるので、$ln(1 + s) approx s$ を使えます。指数は
    $ m ln(1 - (2 pi d) / (m lambda)) approx m times (-(2 pi d) / (m lambda)) = -(2 pi d) / lambda $
    で、$m$ が消えます。外の振幅の指数も
    $ -m ln(1 + (2 pi d) / (m lambda)) approx -(2 pi d) / lambda $
    です。どちらも $V_0 ee^(-2 pi d \/ lambda)$ に近づき、(1) の、深さ $d$ での振幅と同じです。$m$ を大きくすると $a$ も大きくなり、縁はまっすぐに近づくので、半平面の答えに戻るのです。
    #kotae[中は $V_0 (1 - d \/ a)^m$、外は $V_0 (1 + d \/ a)^(-m)$。$lambda$ と $d$ を変えずに $m$ を大きくすると、どちらも $V_0 ee^(-2 pi d \/ lambda)$ に近づく。]

    #strong[(3)]　距離 $d$ での振幅 $V_0 ee^(-2 pi d \/ lambda)$ が、誤差 $0.01 V_0$ より大きければ読みとれます。
    $ ee^(-2 pi d \/ lambda) > 1 / 100 $
    両辺の対数をとると $-2 pi d \/ lambda > -ln 100$、つまり $2 pi d \/ lambda < ln 100$ です。これを $lambda$ について解きます。
    $ lambda > (2 pi d) / (ln 100) approx 6.28 / 4.61 d approx 1.4 d $

    誤差が $10^(-4) V_0$ になると、$ln 100$ が $ln 10^4 = 2 ln 100$ に変わるので、下限は半分の約 $0.68 d$ です。100倍よい測り方をしても、読める模様は2倍細かくなるだけです。これに対して、距離 $d$ を半分にすれば、測り方が同じでも2倍細かい模様が読めます。
    #kotae[$d$ のおよそ1.4倍より長い模様。測り方を100倍よくしても、およそ0.68倍までにしかならない。]

    #strong[(4)]　ラプラス方程式は、$partial^2 u \/ partial y^2 = -partial^2 u \/ partial x^2$ と書けます。2階微分はグラフの曲がり方を表すので、$x$ の向きに山になっている（上に凸の）ところでは、$y$ の向きには同じ大きさだけ逆に曲がっていなければなりません。

    波長が短いほど、$x$ の向きの曲がりは急です。振幅が同じなら、曲がりは $(2 pi \/ lambda)^2$ に比例し、波長が $1 \/ 3$ なら9倍になります。そのため $y$ の向きにも急に曲がり、振幅は短い距離で0に近づきます。言いかえると、細かい模様では、高いところと低いところが近いので、少し離れるだけで両方の影響が混ざり、打ち消し合うのです。
    #kotae[$x$ の向きの曲がりと $y$ の向きの曲がりは、大きさが等しく符号が逆。細かい模様は $x$ の向きに急に曲がるので、$y$ の向きにも急に曲がって、短い距離で0に近づく。]
  ]
  #zu([1], fig-depth, [縁の値に2つの波長がまざっているときの $u$。縁（灰の点線）の細かい凹凸は、$0.1 lambda$（青の破線）でほとんど消え、$0.2 lambda$（赤）では、波長 $lambda$ の波だけに見える。])
  #verify(
    unit: [$y \/ lambda$、$d \/ a$、$2 pi d \/ lambda$ は、どれも長さを長さで割ったもので、単位がありません。指数とべきの中身は単位のない数になっています。],
    limit: [$lambda -> infinity$ では $ee^(-2 pi y \/ lambda) -> 1$ です。縁の値が一定なら、中もどこでも同じ値になることと合います（遠くで0という条件は、限りなく遠くへ押しやられます）。],
    number: [$m = 10$、$d = 0.1 a$ なら、$2 pi d \/ lambda = m d \/ a = 1$ です。中は $0.9^10 approx 0.349$、外は $1.1^(-10) approx 0.386$ で、$ee^(-1) approx 0.368$ をはさみ、差は5%ほどです。$m = 10$ でも、もう近い値です。],
  )
  #pitfall[
    #slip([(1) の2つの波に、同じ $ee^(-2 pi y \/ lambda)$ をかける], [2つめの波の波長は $lambda \/ 3$ なので、指数は3倍です。], [$y = 0.1 lambda$ での形が、縁の形をそのまま縮めたものになります。$x = lambda \/ 6$ の値は $-0.27 V_0$ で、正しい $+0.11 V_0$ と符号まで違います。])
    #slip([(2) で、波長を $lambda = 2 pi \/ m$ とする], [$2 pi \/ m$ は角度で測った波の間隔です。縁にそった長さにするには、半径 $a$ をかけます。], [指数 $2 pi d \/ lambda$ が $m d$ になり、長さの単位が残ります。])
    #slip([測り方を100倍よくすれば、100倍細かい模様が読める], [式に入るのは誤差の対数です。], [下限が $0.014 d$ になりますが、波長 $0.014 d$ の模様の振幅は、$d$ だけ離れると $ee^(-450)$ 倍ほどです。$10^(-4)$ とは、くらべものになりません。])
  ]
  #further[
    拡散方程式で今の温度から過去の温度を読むときにも、細かい形の振幅は指数関数で小さくなっているので、読める細かさの限界は、誤差の対数でしか広がりません。細かい模様を見るには、測り方をよくするより、近づくほうがずっと有利です。
  ]
]
