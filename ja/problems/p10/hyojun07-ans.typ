#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：縁の像 g（青）、−ℓ²g″（橙の破線）、その和（緑の太線）。横軸は x/ℓ
#let fig-edge = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.72
  let sy = 1.5
  line((-4.3 * sx, 0), (4.7 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.72 * sy), (0, 1.32 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.7 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // 和（縁）
  line((-4.2 * sx, 0), (0, 0), stroke: (paint: c.green, thickness: 2.2pt))
  line((0, sy), (4.4 * sx, sy), stroke: (paint: c.green, thickness: 2.2pt))
  // 像
  curve(u => (u * sx, sy * calc.exp(u) / 2), -4.2, 0, n: 80, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(u => (u * sx, sy * (1 - calc.exp(-u) / 2)), 0, 4.4, n: 80, stroke: (paint: c.blue, thickness: 1.2pt))
  // −ℓ²g″
  curve(u => (u * sx, -sy * calc.exp(u) / 2), -4.2, -0.001, n: 80, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  curve(u => (u * sx, sy * calc.exp(-u) / 2), 0.001, 4.4, n: 80, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for (u, t) in ((-2, [$-2 ell$]), (2, [$2 ell$])) {
    line((u * sx, -0.05), (u * sx, 0.05), stroke: st)
    content((u * sx, if u < 0 { -0.24 } else { -0.1 }), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((-0.08, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  line((-0.05, sy), (0.05, sy), stroke: st)
  content((-0.1, 0.5 * sy + 0.12), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$1 \/ 2$])
  line((-0.05, 0.5 * sy), (0.05, 0.5 * sy), stroke: st)
  content((1.35 * sx, 0.67 * sy), anchor: "west", lab(fill: c.blue)[像 $g$])
  content((2.35 * sx, 0.2 * sy), anchor: "west", lab(fill: c.orange)[$-ell^2 g''$])
  content((2.0 * sx, 1.08 * sy), anchor: "south", lab(fill: c.green)[和 $g - ell^2 g''$])
})

#solution([7], level: "hyojun", title: [微分でぼやけを取り消す], aim: [ぼやけを、成分ごとのかけ算として逆にたどること。取り消す計算が細かい誤差を大きくすることと、0倍になった成分は戻せないことを区別すること。], fuda: "10-6, 10-8, 10-9", back: [第6節の微分の変換、第8節の階段関数、第9節の畳み込み定理])[
  #plan[
    ぼやけは、波数 $k$ の成分に $1 \/ (1 + ell^2 k^2)$ をかける操作です。もとに戻すには、$1 + ell^2 k^2$ をかければよく、$k^2$ をかけることは、もとの関数では「2回微分して $-1$ 倍する」ことにあたります。

    縁の像では、$x > 0$ と $x < 0$ で式が変わるので、つなぎ目で $g'$ が飛ばないかを確かめます。飛ぶと、$g''$ にデルタ関数が入るからです。(3) と (4) では、成分ごとに何倍になるかだけを見ます。
  ]
  #solve[
    #strong[(1)]　畳み込みの変換は変換の積なので、$g = f * h$ から
    $ tilde(g)(k) = 1 / (1 + ell^2 k^2) tilde(f)(k), quad "つまり" quad tilde(f)(k) = tilde(g)(k) + ell^2 k^2 tilde(g)(k) $
    です。微分を1回すると変換に $ii k$ がかかるので、$g''$ の変換は $(ii k)^2 tilde(g) = -k^2 tilde(g)$ です。したがって、$ell^2 k^2 tilde(g)$ は $-ell^2 g''$ の変換です。右辺は $g - ell^2 g''$ の変換です。変換が等しい関数は、逆変換で同じ関数に戻るので、$f = g - ell^2 g''$ です。
    #kotae[$tilde(f) = (1 + ell^2 k^2) tilde(g)$ で、$k^2$ をかけることは $-upright(d)^2 \/ upright(d) x^2$ にあたるので、$f = g - ell^2 g''$。]

    #strong[(2)]　$theta(x')$ は $x' > 0$ で1なので、像は
    $ g(x) = integral_0^infinity h(x - x') dif x' = integral_(-infinity)^x h(u) dif u $
    です（$u = x - x'$ と置換しました）。$h$ の面積を、左の遠くから $x$ まで足したものです。$x < 0$ では
    $ g(x) = 1 / (2 ell) integral_(-infinity)^x upright(e)^(u \/ ell) dif u = 1 / 2 upright(e)^(x \/ ell) $
    です。$x > 0$ では、全体の面積1から、$x$ より右の面積を引いて
    $ g(x) = 1 - 1 / (2 ell) integral_x^infinity upright(e)^(-u \/ ell) dif u = 1 - 1 / 2 upright(e)^(-x \/ ell) $
    です。$x = 0$ では、どちらの式も $1 \/ 2$ で、$g$ はつながっています。微分すると、$x < 0$ で $upright(e)^(x \/ ell) \/ (2 ell)$、$x > 0$ で $upright(e)^(-x \/ ell) \/ (2 ell)$ で、$x = 0$ ではどちらも $1 \/ (2 ell)$ です。$g'$ も飛ばないので、$g''$ にデルタ関数は入りません。

    もう1回微分すると、$x < 0$ で $upright(e)^(x \/ ell) \/ (2 ell^2)$、$x > 0$ で $-upright(e)^(-x \/ ell) \/ (2 ell^2)$ なので
    $ g - ell^2 g'' = cases(upright(e)^(x \/ ell) \/ 2 - upright(e)^(x \/ ell) \/ 2 = 0 & quad (x < 0), 1 - upright(e)^(-x \/ ell) \/ 2 + upright(e)^(-x \/ ell) \/ 2 = 1 & quad (x > 0)) $
    で、縁 $theta(x)$ に戻りました（図1）。遠くで0にならない縁でも、同じ式が使えます。
    #kotae[$x < 0$ で $g = upright(e)^(x \/ ell) \/ 2$、$x > 0$ で $g = 1 - upright(e)^(-x \/ ell) \/ 2$。$g - ell^2 g''$ は $theta(x)$ に戻る。]

    #zu([1], fig-edge, [縁の像 $g$（青）に $-ell^2 g''$（橙の破線）を足すと、なだらかな部分がちょうど打ち消し合って、まっすぐな縁（緑）に戻る。])

    #strong[(3)]　測った像は $g + epsilon cos q x$ です。戻す計算は足し算と微分だけなので、誤差にもそのままかかります。
    $ epsilon cos q x - ell^2 (dif^2) / (dif x^2) (epsilon cos q x) = epsilon (1 + ell^2 q^2) cos q x $
    誤差は $1 + ell^2 q^2$ 倍になります。誤差の波長を $lambda$ とすると $q = 2 pi \/ lambda$ です。
    - $lambda = 2.0$~mm：$ell q = 2 pi times 0.20 \/ 2.0 = 0.20 pi$ で、$ell^2 q^2 = 0.040 times 9.87 approx 0.395$ なので、約1.4倍です。
    - $lambda = 0.10$~mm：$ell q = 2 pi times 0.20 \/ 0.10 = 4 pi$ で、$ell^2 q^2 = 16 times 9.87 approx 158$ なので、約160倍です。
    $ell$ より細かい誤差ほど、大きく拡大されます。0.10 mm の誤差が本来の明るさの1%なら、戻した形には、本来の明るさの約1.6倍の、細かい縞の形の誤差が入ります。もとの形は、誤差に埋もれて読めなくなります。
    #kotae[誤差は $epsilon (1 + ell^2 q^2) cos q x$。2.0 mm で約1.4倍、0.10 mm で約160倍。\ 後者では、1%の誤差が本来の明るさの約1.6倍になり、形が読めない。]

    #strong[(4)]　$2 sin(k a \/ 2) \/ (k a)$ が0になるのは、$k a \/ 2 = pi, 2 pi, 3 pi, dots$、つまり波長 $2 pi \/ k$ が $a$、$a \/ 2$、$a \/ 3$、… のときです。波長 $a$ の成分は、幅 $a$ の区間で平均すると、山と谷がちょうど1つずつ入って消えます。そこで、たとえば
    $ f_1 (x) = 1, quad f_2 (x) = 1 + 1 / 2 cos (2 pi x) / a $
    とします。一様な明るさ $f_1$ の像は1です。$f_2$ の縞の成分は0倍になるので、像はやはり1です。もとの明るさは違うのに、像はまったく同じです。

    「どんなぼやけも、像から計算でもとに戻せる」が誤りである理由は、次の2つです。
    - 消える成分がある：0倍になった成分は、何倍しても戻りません。像が同じ $f_1$ と $f_2$ のどちらだったのかは、像だけからは決められません。誤差がまったくなくても、戻せないのです。
    - 誤差が拡大される：(3) の装置のように、どの成分も0倍にはならなくても、小さくなった成分をもとの大きさに戻すとき、像の誤差も同じ倍率で大きくなります。細かい成分では、誤差のほうが大きくなってしまいます。
    #kotae[例：$f_1 = 1$ と $f_2 = 1 + (1 \/ 2) cos(2 pi x \/ a)$。\ 理由は、0倍になって消える成分があることと、戻す計算が誤差を拡大すること。]
  ]
  #verify(
    unit: [$g''$ の単位は、明るさの単位を m² で割ったものなので、$ell^2 g''$ の単位は明るさと同じです。$ell q$ は m に 1/m をかけて、単位のない数です。],
    limit: [ぼやけのない装置（$ell -> 0$）では、$f = g$ で、誤差の倍率 $1 + ell^2 q^2$ も1です。像をそのまま読めばよいので、誤差も増えません。],
    number: [(2) の像の傾き $g'(x)$ は $upright(e)^(-abs(x) \/ ell) \/ (2 ell)$ で、$h(x)$ そのものです。$g$ が $h$ の面積を左から足したものだったことと合います。],
  )
  #pitfall[
    #slip([(1) で、$k^2$ をかけることを $g''$ とみて、$f = g + ell^2 g''$ とする。], [微分1回で $ii k$ がかかるので、2回では $(ii k)^2 = -k^2$ です。符号が1つ変わります。], [縁の像で試すと、$x > 0$ で $1 - upright(e)^(-x \/ ell)$、$x < 0$ で $upright(e)^(x \/ ell)$ になり、縁に戻りません。])
    #slip([(3) で、誤差もぼやけて小さくなると考え、$1 \/ (1 + ell^2 q^2)$ 倍とする。], [誤差は、ぼやけたあとの像に、測るときに混ざったものです。ぼやけの操作は受けず、戻す計算だけを受けます。], [0.10 mm の誤差が約 $1 \/ 160$ になります。2回微分すると細かい形ほど大きくなることと、逆になっています。])
  ]
  #further[
    実際に像を戻すときは、細かい成分を戻すのをあきらめて、波長の長い成分だけを $1 + ell^2 k^2$ 倍します。(3) の装置で、波長 2.0 mm より短い成分に手をつけなければ、誤差の拡大は約1.4倍までで済みます。どこまで戻すかは、像の誤差の大きさで決まります。
  ]
]
