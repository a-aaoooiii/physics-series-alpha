#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左は e^x（黒）、cosh x（青の破線）、sinh x（赤の点線）。右は積 cosh x · sinh x（−1〜0 は負、0〜1 は正）
#let fig-k10 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let ex(x) = calc.exp(x)
  let ch(x) = (calc.exp(x) + calc.exp(-x)) / 2
  let sh(x) = (calc.exp(x) - calc.exp(-x)) / 2
  let pane(ox, sx, sy, lo, hi, al, dl) = {
    line((ox - 1.2 * sx, 0), (ox + 1.25 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, lo * sy), (ox, hi * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.25 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    for (k, a, dy) in ((-1, al, dl), (1, "north", -0.12)) {
      line((ox + k * sx, -0.06), (ox + k * sx, 0.06), stroke: st)
      content((ox + k * sx, dy), anchor: a, lab(size: 8pt, fill: c.sub)[$#k$])
    }
  }
  let g(f, ox, sx, sy) = range(0, 81).map(i => -1 + 2 * i / 80).map(x => (ox + x * sx, f(x) * sy))
  let (sx, sy) = (1.9, 0.82)
  pane(0, sx, sy, -1.4, 2.9, "north", -0.12)
  line(..g(ex, 0, sx, sy), stroke: (paint: c.ink, thickness: 1.4pt))
  line(..g(ch, 0, sx, sy), stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  line(..g(sh, 0, sx, sy), stroke: (paint: c.red, thickness: 1.3pt, dash: "dotted"))
  content((sx + 0.1, 2.718 * sy), anchor: "west", lab[$ee^x$])
  content((sx + 0.1, 1.62 * sy), anchor: "west", lab(fill: c.blue)[$cosh x$])
  content((sx + 0.1, 1.1 * sy), anchor: "west", lab(fill: c.red)[$sinh x$])
  let ox = 7.3
  let pr(x) = ch(x) * sh(x)
  let (tx, ty) = (1.9, 0.82)
  let gp = g(pr, ox, tx, ty)
  line(..gp.slice(0, 41), (ox - tx, 0), close: true, fill: c.red-l, stroke: none)
  line(..gp.slice(40), (ox + tx, 0), close: true, fill: c.blue-l, stroke: none)
  pane(ox, tx, ty, -2.1, 2.6, "south", 0.12)
  line(..gp, stroke: (paint: c.ink, thickness: 1.4pt))
  content((ox - 0.2, 1.75 * ty), anchor: "east", lab[$cosh x sinh x$])
  content((ox + 0.62 * tx, 0.36), anchor: "center", lab(size: 9pt, fill: c.blue)[$+$])
  content((ox - 0.72 * tx, -0.4), anchor: "center", lab(size: 9pt, fill: c.red)[$-$])
})

#solution([10], level: "kihon", title: [偶関数と奇関数に分ける], aim: [計算しなくても、対称性から直交がわかることを使うこと。直交が、関数の組と区間の両方で決まることを説明すること。], fuda: "8-10", back: [第10節の関数の内積、直交関数、関数の三平方の定理])[
  #plan[(1) は、まず「分けられたとしたら、$g$ と $h$ はこれしかない」ことを、$x$ と $-x$ での値の連立方程式から出します。次に、それが本当に偶関数と奇関数になっているかを確かめます。(2) は、積 $g h$ が奇関数になることから、左右の積分が打ち消し合うことを使います。(4) では、打ち消す相手の左半分がなくなります。]
  #solve[
    #strong[(1)]　$f = g + h$ と分けられたとします。$-x$ での値は $f(-x) = g(-x) + h(-x) = g(x) - h(x)$ なので、次の2つの式が成り立ちます。
    $ f(x) = g(x) + h(x), quad f(-x) = g(x) - h(x) $
    足して2で割ると $g$ が、引いて2で割ると $h$ が決まります。だから、分け方は、あっても1通りだけです。
    $ g(x) = (f(x) + f(-x)) / 2, quad h(x) = (f(x) - f(-x)) / 2 $
    逆に、この $g$ と $h$ は、足すと $f$ になります。$x$ を $-x$ に変えると、$f(x)$ と $f(-x)$ が入れかわるので、$g$ は変わらず、$h$ は符号が変わります。つまり、$g$ は偶関数、$h$ は奇関数で、分け方は確かにあります。
    #kotae[$g(x) = [f(x) + f(-x)] \/ 2$、$h(x) = [f(x) - f(-x)] \/ 2$ で、分け方はこの1通り。]

    #strong[(2)]　積 $g h$ は、$g(-x) h(-x) = -g(x) h(x)$ なので奇関数です。左半分の積分で、$x = -s$ とおきます。$dif x = -upright(d) s$ で、区間は $s = 1$ から $0$ に変わるので
    $ integral_(-1)^0 g(x) h(x) dif x = -integral_1^0 g(-s) h(-s) dif s = integral_0^1 g(-s) h(-s) dif s = -integral_0^1 g(s) h(s) dif s $
    です。これは、右半分の積分の符号を変えたものです。左右を足すと0なので、$chevron.l g, h chevron.r = 0$ です。

    次に、$f = g + h$ の大きさの2乗を、内積の足し算の決まりで展開します。
    $ |f|^2 = chevron.l g + h, g + h chevron.r = |g|^2 + 2 chevron.l g, h chevron.r + |h|^2 = |g|^2 + |h|^2 $
    #kotae[$g h$ は奇関数で、左半分と右半分の積分が打ち消し合うので、$chevron.l g, h chevron.r = 0$。\ $|f|^2$ を展開すると、$2 chevron.l g, h chevron.r$ の項が消えて、示す式になる。]

    #strong[(3)]　(1) の式に $f(x) = ee^x$ を入れると、$g = cosh x$、$h = sinh x$ です。$ee^(2 x)$ の積分は
    $ |f|^2 = integral_(-1)^1 ee^(2 x) dif x = [ee^(2 x) / 2]_(-1)^1 = (ee^2 - ee^(-2)) / 2 = sinh 2 $
    です。$ee^(-2 x)$ の $-1$ から $1$ までの積分も、左右を入れかえただけなので、同じ $sinh 2$ です。
    $ |g|^2 &= integral_(-1)^1 (ee^(2 x) + 2 + ee^(-2 x)) / 4 dif x = (sinh 2 + 4 + sinh 2) / 4 = 1 + (sinh 2) / 2 \
      |h|^2 &= integral_(-1)^1 (ee^(2 x) - 2 + ee^(-2 x)) / 4 dif x = (sinh 2 - 4 + sinh 2) / 4 = -1 + (sinh 2) / 2 $
    2つを足すと、1と $-1$ が消えて $sinh 2$ になり、$|f|^2$ と一致します。
    #kotae[$ee^x = cosh x + sinh x$（順に、偶関数と奇関数）。\ $|f|^2 = sinh 2$、$|g|^2 = 1 + (sinh 2) \/ 2$、$|h|^2 = -1 + (sinh 2) \/ 2$。]

    #strong[(4)]　$sinh x$ の導関数が $cosh x$ なので、$sinh x cosh x$ は、$(sinh x)^2 \/ 2$ の導関数です。
    $ integral_0^1 cosh x sinh x dif x = [(sinh^2 x) / 2]_0^1 = (sinh^2 1) / 2 $
    これは正の数で、0ではありません。だから、この区間では直交しません。

    積 $cosh x sinh x$ は、$x > 0$ で正、$x < 0$ で負です（図1の右）。区間 $-1 <= x <= 1$ では、左右の面積がちょうど打ち消し合いました。区間を右半分だけにすると、打ち消す相手がなくなります。関数が同じでも、内積は区間によって変わるので、直交するかどうかも、関数の組と区間の両方で決まります。
    #kotae[$(sinh^2 1) \/ 2$ で、0ではない。\ 打ち消し合っていた左半分がなくなるから。直交は、関数の組と区間の両方で決まる。]
  ]
  #zu([1], fig-k10, [左：$ee^x$（黒）は、偶関数 $cosh x$（青の破線）と奇関数 $sinh x$（赤の点線）の和。右：積 $cosh x sinh x$。負の部分（赤）と正の部分（青）の面積は等しい。])
  #verify(
    limit: [$f$ がはじめから偶関数なら、$f(-x) = f(x)$ なので、$g = f$、$h = 0$ です。奇関数なら、$g = 0$、$h = f$ です。],
    number: [$sinh 2 approx 3.63$ なので、$|g|^2 approx 2.81$、$|h|^2 approx 0.81$ です。足すと $3.62$ で、四捨五入の分を除いて、$|f|^2$ と合います。],
  )
  #pitfall[
    - 「奇関数の積分は0だから、$|sinh x|^2$ も0」→$sinh x$ は奇関数ですが、2乗した $sinh^2 x$ は偶関数です（奇関数どうしの積は偶関数）。→大きさが0になるのは、零ベクトル、つまりどこでも0の関数だけです。(3) の値は約 $0.81$ です。
    - 「$ee^(2 x) = cosh^2 x + sinh^2 x$ が、どの $x$ でも成り立つ」と考える→2乗を展開すると、$2 cosh x sinh x$ が残ります。これは、$-1$ から $1$ まで積分して、はじめて消えます。→$x = 1$ では、左辺が約 $7.39$、右辺が約 $3.76$ で、合いません。三平方の定理は、関数の大きさについての式です。
  ]
  #further[$cos$ は偶関数、$sin$ は奇関数です。だから、くり返しのある波の形を $cos$ と $sin$ の和で書くとき、形が偶関数なら $sin$ の成分は、計算しなくても0です。このような分け方は、第10巻第2節「フーリエ級数」で扱います。]
]
