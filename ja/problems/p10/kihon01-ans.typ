#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：上から f（のこぎりの歯の波）、g（四角い波）、h（周期 π・高さ半分の歯）。縦横とも同じ縮尺
#let fig-k01a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 0.42)
  let PI = calc.pi
  let st = (paint: c.sub, thickness: 0.5pt)
  let panel(y0, H, name, col, segs, jumps, yt) = {
    line((-PI * sx - 0.35, y0), (PI * sx + 0.5, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - H * sy - 0.2), (0, y0 + H * sy + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((PI * sx + 0.56, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((-PI * sx - 0.5, y0 + 0.05), anchor: "east", lab(size: 9pt, fill: col, name))
    for (jx, a, b) in jumps {
      line((jx * sx, y0 + a * sy), (jx * sx, y0 + b * sy), stroke: (paint: col, thickness: 0.6pt, dash: "dotted"))
    }
    for (x1, v1, x2, v2) in segs {
      line((x1 * sx, y0 + v1 * sy), (x2 * sx, y0 + v2 * sy), stroke: (paint: col, thickness: 1.5pt))
    }
    for (v, t, side) in yt {
      line((-0.06, y0 + v * sy), (0.06, y0 + v * sy), stroke: st)
      if side == "l" { content((-0.12, y0 + v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t)) }
      else { content((0.12, y0 + v * sy), anchor: "west", lab(size: 8pt, fill: c.sub, t)) }
    }
    for k in (-PI, PI) { line((k * sx, y0 - 0.06), (k * sx, y0 + 0.06), stroke: st) }
  }
  panel(0, PI, [$f$], c.ink, ((-PI, -PI, PI, PI),), (), ((PI, [$pi$], "l"), (-PI, [$-pi$], "r")))
  panel(-3.1, PI / 2, [$g$], c.blue, ((-PI, -PI / 2, 0, -PI / 2), (0, PI / 2, PI, PI / 2)), ((0, -PI / 2, PI / 2),), ((PI / 2, [$pi \/ 2$], "l"), (-PI / 2, [$-pi \/ 2$], "r")))
  panel(-5.5, PI / 2, [$h$], c.orange, ((-PI, -PI / 2, 0, PI / 2), (0, -PI / 2, PI, PI / 2)), ((0, -PI / 2, PI / 2),), ((PI / 2, [$pi \/ 2$], "r"), (-PI / 2, [$-pi \/ 2$], "l")))
  content((-PI * sx, -6.42), anchor: "north", lab(size: 8pt, fill: c.sub)[$-pi$])
  content((PI * sx, -6.42), anchor: "north", lab(size: 8pt, fill: c.sub)[$pi$])
  content((0, -6.62), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
})

#solution([1], level: "kihon", title: [半周期ずらして、足し引きする], aim: [「$pi$ だけずらす」操作で成分が $(-1)^n$ 倍になることを使い、積分をしないで、波を奇数番目と偶数番目の成分に分けること。], fuda: "10-1, 10-2", back: [第1節の周期関数、第2節のフーリエ級数とのこぎりの歯の波])[
  #plan[$sin n x$ を $pi$ だけずらすと、中身が $n pi$ 進みます。$n$ が奇数なら符号が変わり、偶数なら変わりません。だから、ずらした波を引けば奇数番目だけが残り、足せば偶数番目だけが残ります。(2) では、ずれた $x + pi$ が $f(x) = x$ の使える範囲（$-pi$ から $pi$ まで）を出ることに気をつけます。]
  #solve[
    #strong[(1)]　$f$ の周期は $2 pi$ なので、$f(x + 2 pi) = f(x)$ です。$g$ の式の $x$ を $x + pi$ に変えると
    $ g(x + pi) = 1 / 2 [f(x + pi) - f(x + 2 pi)] = 1 / 2 [f(x + pi) - f(x)] = -g(x) $
    です。$h$ では、引き算が足し算になるだけなので
    $ h(x + pi) = 1 / 2 [f(x + pi) + f(x + 2 pi)] = 1 / 2 [f(x + pi) + f(x)] = h(x) $
    です。使ったのは、$f$ の周期が $2 pi$ であることだけです。
    #kotae[$f(x + 2 pi) = f(x)$ から、$g(x + pi) = -g(x)$、$h(x + pi) = h(x)$。]

    #strong[(2)]　まず $0 < x < pi$ を考えます。$x + pi$ は $pi$ と $2 pi$ のあいだにあるので、$f(x) = x$ の式はそのままでは使えません。1周期もどした $x + pi - 2 pi = x - pi$ は $-pi$ と $0$ のあいだに入るので、$f(x + pi) = f(x - pi) = x - pi$ です。
    $ g(x) = 1 / 2 [x - (x - pi)] = pi / 2, quad h(x) = 1 / 2 [x + (x - pi)] = x - pi / 2 $

    次に $-pi < x < 0$ では、$x + pi$ が $0$ と $pi$ のあいだに入るので、$f(x + pi) = x + pi$ です。
    $ g(x) = 1 / 2 [x - (x + pi)] = -pi / 2, quad h(x) = 1 / 2 [x + (x + pi)] = x + pi / 2 $

    グラフは図1です。$g$ は、高さ $pi \/ 2$ の四角い波です。$h$ は、周期も高さも $f$ の半分の、のこぎりの歯の波です。
    #kotae[$0 < x < pi$ で $g = pi \/ 2$、$h = x - pi \/ 2$。$-pi < x < 0$ で $g = -pi \/ 2$、$h = x + pi \/ 2$。\ $g$ は四角い波、$h$ は周期も高さも半分ののこぎりの歯の波。]

    #zu([1], fig-k01a, [のこぎりの歯の波 $f$（上）と、$g$（中）、$h$（下）の1周期分。どの $x$ でも、$g$ と $h$ を足すと $f$ になる。])

    #strong[(3)]　$sin n(x + pi) = sin(n x + n pi)$ です。中身が $pi$ 進むごとに $sin$ の符号が変わるので、$sin n(x + pi) = (-1)^n sin n x$ です。$f$ の $n$ 番目の係数を $b_n$ と書くと、$g$ と $h$ の $n$ 番目の成分は、それぞれ
    $ (1 - (-1)^n) / 2 b_n sin n x, quad (1 + (-1)^n) / 2 b_n sin n x $
    です。$n$ が奇数なら、左が $b_n sin n x$、右が0です。$n$ が偶数なら、左が0、右が $b_n sin n x$ です。だから、$f$ の級数の奇数番目がそのまま $g$ に、偶数番目がそのまま $h$ に入ります。
    $ g(x) = 2 (sin x + (sin 3 x) / 3 + (sin 5 x) / 5 + dots.c) $
    $ h(x) = -2 ((sin 2 x) / 2 + (sin 4 x) / 4 + (sin 6 x) / 6 + dots.c) $

    求める級数の和を $s = 1 - 1 \/ 3 + 1 \/ 5 - 1 \/ 7 + dots.c$ とおきます。$x = pi \/ 2$ では、$sin x$、$sin 3 x$、$sin 5 x$、… の値が $1, -1, 1, dots$ なので、級数の値は $2 s$ です。(2) から $g(pi \/ 2) = pi \/ 2$ なので、$s = pi \/ 4$ です。

    $x = pi \/ 4$ では、$sin 2 x$、$sin 4 x$、$sin 6 x$、… の値が $1, 0, -1, 0, dots$ なので、0でない項だけを書くと
    $ h(pi / 4) = -2 (1 / 2 - 1 / 6 + 1 / 10 - dots.c) = -(1 - 1 / 3 + 1 / 5 - dots.c) = -s $
    です。(2) から $h(pi \/ 4) = pi \/ 4 - pi \/ 2 = -pi \/ 4$ なので、やはり $s = pi \/ 4$ です。
    #kotae[$pi$ ずらすと $n$ 番目の成分は $(-1)^n$ 倍になるので、差には奇数番目、和には偶数番目だけが残る。\ $g(pi \/ 2) = pi \/ 2 = 2 s$、$h(pi \/ 4) = -pi \/ 4 = -s$ で、どちらからも $s = pi \/ 4$。]
  ]
  #verify(
    number: [高さ1の四角い波の、$sin x$ の係数は $4 \/ pi$ です。$g$ は高さが $pi \/ 2$ なので、係数は $(pi \/ 2) times (4 \/ pi) = 2$ のはずで、(3) の級数の最初の係数と一致します。],
    other: [$h$ は、$f$ を縦横とも半分に縮めて、右へ $pi \/ 2$ だけずらした形のはずです。式で書くと、$h(x) = (1 \/ 2) f(2 x - pi)$ です。$f$ の級数に $2 x - pi$ を入れると、$sin n(2 x - pi) = (-1)^n sin 2 n x$ なので、$n$ 番目の項は
      $ 1 / 2 times (2 (-1)^(n + 1)) / n times (-1)^n sin 2 n x = -(sin 2 n x) / n $
      です。(3) の $h$ の級数の $n$ 番目の項 $-2 (sin 2 n x) \/ (2 n)$ と一致します。],
  )
  #pitfall[
    #slip([$0 < x < pi$ でも $f(x + pi) = x + pi$ とする], [$f(x) = x$ は、中身が $-pi$ と $pi$ のあいだにあるときだけの式です。], [$g = -pi \/ 2$、$h = x + pi \/ 2$ が全体で成り立つことになります。足すと $f = x$ に戻るので、足し算の確かめでは気づけません。$g$ がどこでも $-pi \/ 2$ では、(1) の $g(x + pi) = -g(x)$ が成り立たないので、気づけます。])
    #slip([$h$ の級数の先頭のマイナスを落とす], [$f$ の級数の偶数番目の係数は、$-2 \/ 2$、$-2 \/ 4$、… と、どれも負です。], [$x = pi \/ 4$ での値が $+pi \/ 4$ になり、図1のグラフの $-pi \/ 4$ と符号が合いません。])
  ]
  #further[$h$ は半分の大きさののこぎりの歯なので、同じ足し引きで、また四角い波とさらに半分の歯に分けられます。これをくり返すと、のこぎりの歯の波は、高さが $pi \/ 2, pi \/ 4, pi \/ 8, dots$、周期が $2 pi, pi, pi \/ 2, dots$ の四角い波の和になります。高さを全部足すと $pi$ で、歯の先の高さと合います。]
]
