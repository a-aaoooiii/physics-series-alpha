#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左は ψ = √(8/3L) sin²(πx/L)（青）と φ1（灰色の破線）。右は √0.99 φ1 + √0.01 φ31（橙）と φ1。縦は √L をかけた値
#let fig-shapes = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.0
  let sy = 1.35
  let ax(x0, tl) = {
    line((x0, 0), (x0 + sx + 0.3, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((x0, 0), (x0, 1.95 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((x0 + sx, -0.12), anchor: "north", lab(size: 8pt)[$L$])
    content((x0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
    content((x0 + sx / 2, 2.1 * sy), anchor: "south", lab(size: 8pt, tl))
  }
  let pl(x0, f, n, st) = line(..range(0, n + 1).map(i => { let x = i / n; (x0 + x * sx, f(x) * sy) }), stroke: st)
  let p1(x) = calc.sqrt(2) * calc.sin(calc.pi * x)
  ax(0, [$psi prop sin^2 (pi x \/ L)$：$chevron.l H chevron.r approx 1.33 E_1$])
  pl(0, p1, 100, (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  pl(0, x => calc.sqrt(8 / 3) * calc.pow(calc.sin(calc.pi * x), 2), 100, 1.4pt + c.blue)
  content((0.2 * sx, 1.15 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$phi_1$])
  content((0.3 * sx, 0.72 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$psi$])
  let x1 = 6.4
  ax(x1, [$phi_31$ を1%：$chevron.l H chevron.r approx 10.6 E_1$])
  pl(x1, x => calc.sqrt(0.99) * p1(x) + 0.1 * calc.sqrt(2) * calc.sin(31 * calc.pi * x), 500, 1.1pt + c.orange)
  pl(x1, p1, 100, (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
})

#solution([9], level: "hyojun", title: [エネルギーが近ければ、形も近い。逆は？], aim: [エネルギーの期待値だけから、基底状態の割合を下から押さえること。形の近さとエネルギーの近さが、同じことではないと説明すること。], fuda: "38-7, 38-8, 38-9", back: [第7節の無限井戸、第8節の重ね合わせの割合、第9節のエネルギーの期待値])[
  #plan[
    $chevron.l H chevron.r = sum abs(c_n)^2 E_n$ は、固有値を割合で平均したものです。平均が $E_1$ に近いなら、$E_2$ 以上の状態はあまり混ざれません。どれだけ混ざれるかの上限は、基底状態以外がすべて、いちばん低い $E_2$ にいるときに決まります。

    (4) では反対に、小さな割合でも、とても高い固有値の状態なら、平均を大きく押し上げられることに注目します。
  ]
  #solve[
    #strong[(1)]　規格化の条件 $A^2 dot 3 L \/ 8 = 1$ から $A^2 = 8 \/ (3 L)$、$A = sqrt(8 \/ (3 L))$ です。

    微分すると、$2 sin theta cos theta = sin 2 theta$ から
    $ psi' = A dot 2 sin (pi x) / L cos (pi x) / L dot pi / L = (pi A) / L sin (2 pi x) / L $
    です。$sin^2 (2 pi x \/ L)$ の平均は $1 \/ 2$ なので、$0$ から $L$ までの積分は $L \/ 2$ です。
    $ integral_0^L abs(psi')^2 dif x = (pi^2 A^2) / L^2 dot L / 2 = pi^2 / L^2 dot 8 / (3 L) dot L / 2 = (4 pi^2) / (3 L^2) $
    これに $ℏ^2 \/ (2 m)$ をかけたものが、エネルギーの期待値です。
    $ chevron.l H chevron.r = 4 / 3 dot (pi^2 ℏ^2) / (2 m L^2) = 4 / 3 E_1 $
    #kotae[$A = sqrt(8 \/ (3 L))$、$chevron.l H chevron.r = (4 \/ 3) E_1$。]

    #strong[(2)]　基底状態以外の割合を $r = 1 - abs(c_1)^2$ とします。$n >= 2$ の状態のエネルギーは、どれも $E_2$ 以上です。
    $ chevron.l H chevron.r = abs(c_1)^2 E_1 + sum_(n >= 2) abs(c_n)^2 E_n >= (1 - r) E_1 + r E_2 $
    右辺は $E_1 + r (E_2 - E_1)$ です。$r$ について解きます。
    $ r <= (chevron.l H chevron.r - E_1) / (E_2 - E_1) = (1 \/ 3) / 3 = 1 / 9 approx 0.111 $

    $psi$ は中央について左右対称です。$n$ が偶数の $phi_n$ は、中央で符号が変わる形なので、$psi$ との積を積分すると、左半分と右半分が打ち消し合って0になります。つまり $c_2 = c_4 = dots.c = 0$ で、基底状態の次にありうるのは $E_3 = 9 E_1$ です。上の式の $E_2$ を $E_3$ におきかえられます。
    $ r <= (1 \/ 3) / (9 - 1) = 1 / 24 approx 0.042 $
    形を細かく調べなくても、少なくとも 95.8% は基底状態だとわかりました。
    #kotae[$1 \/ 9 approx 0.11$ 以下。左右対称であることも使うと $1 \/ 24 approx 0.042$ 以下。]

    #strong[(3)]　$c_1$ は $phi_1$ と $psi$ の積の積分です。
    $ c_1 = sqrt(2 / L) A integral_0^L sin^3 (pi x) / L dif x = sqrt(2 / L) sqrt(8 / (3 L)) dot (4 L) / (3 pi) = 4 / sqrt(3) dot 4 / (3 pi) = 16 / (3 sqrt(3) pi) $
    2乗すると
    $ abs(c_1)^2 = 256 / (27 pi^2) approx 256 / 266.5 approx 0.961 $
    で、残りは約 0.039 です。(2) の上限 0.042 のすぐ下です。残りのほとんどが $n = 3$ の状態なので、上限に近い値になりました。
    #kotae[$abs(c_1)^2 = 256 \/ (27 pi^2) approx 0.961$、残りは約 0.039。(2) の上限 0.042 のすぐ下。]

    #strong[(4)]　$E_31 = 31^2 E_1 = 961 E_1$ なので
    $ chevron.l H chevron.r = 0.99 E_1 + 0.01 times 961 E_1 = 10.6 E_1 $
    です。基底状態の割合は 99% なのに、エネルギーの期待値は 10 倍をこえます。

    $phi_31$ の代わりに $phi_n$ を1%混ぜると、$chevron.l H chevron.r = (0.99 + 0.01 n^2) E_1$ です。$n$ を大きくすれば、いくらでも大きくできます。割合が1に近いことだけからは、エネルギーが $E_1$ に近いとは言えません。

    混ざった $phi_31$ は、振れ幅が $phi_1$ の約 $1 \/ 10$ の、細かいさざ波です（図1の右）。割合は振れ幅の2乗で決まるので、1%しかありません。けれども、運動エネルギーを決めるのは、傾きの2乗 $abs(psi')^2$ です。波長が $1 \/ 31$ なので、傾きの振れ幅は、$phi_1$ の傾きの $31 \/ 10 approx 3.1$ 倍になります。2乗すると約 9.7 倍で、$phi_1$ の分よりずっと大きくなります。
    #zu([1], fig-shapes, [基底状態 $phi_1$（灰色の破線）とくらべた2つの波動関数。左は形が少しちがうだけで、エネルギーも近い。右は細かいさざ波があり、エネルギーが高い。])
    #kotae[約 10.6 倍。$phi_n$ を1%混ぜると $(0.99 + 0.01 n^2) E_1$ で、$n$ とともにいくらでも大きくなる。運動エネルギーは傾きの2乗で決まり、細かいさざ波は振れ幅が小さくても傾きが大きいから。]
  ]
  #verify(
    unit: [$integral abs(psi')^2 dif x$ の単位は 1/m² で、$ℏ^2 \/ (2 m)$ をかけるとエネルギーになります。割合の上限は、エネルギーどうしの比なので単位がありません。],
    limit: [$chevron.l H chevron.r = E_1$ なら、(2) の上限は0です。エネルギーの期待値がちょうど $E_1$ になるのは、基底状態そのものだけだとわかります。],
    number: [同じように $c_3$ を計算すると、$abs(c_3)^2 = abs(c_1)^2 \/ 25 approx 0.038$ です。2つの割合の和は約 0.999 で、ほかの状態はほとんど混ざっていません。],
  )
  #pitfall[
    #slip([(2) で、混ざる状態の平均を見積もるのに、$E_2$ ではなく高い固有値を使う], [上限を出すには、いちばん多く混ざれる場合を考えます。それは、混ざる状態のエネルギーがいちばん低いときです。], [$E_31$ で割ると $r <= 0.00035$ となり、(3) の本当の値 0.039 と食いちがいます。])
    #slip([「割合が 99% なので、エネルギーも約 99% は $E_1$」とする], [平均を求めるときに足すのは、（割合）×（固有値）です。割合が小さくても、固有値が大きければ平均を大きく変えます。], [(4) の和で、1%の状態の分は $9.61 E_1$ で、基底状態の分の $0.99 E_1$ より大きくなっています。])
  ]
  #further[
    (2) の式から、どんな $psi$ でも $chevron.l H chevron.r >= E_1$ だとわかります。固有値が計算できない系でも、よさそうな形の $psi$ を選んで $chevron.l H chevron.r$ を計算すれば、基底状態のエネルギーは必ずそれ以下です。この考えで基底状態を見積もるのが、第43巻第7節「変分法」です。
  ]
]
