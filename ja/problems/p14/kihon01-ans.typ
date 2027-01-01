#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：f = x²/2（青）と f1 = (x − 2)²/2 + 1（緑）、それぞれの傾き1の接線（破線）。接点 (1, 1/2)、(3, 3/2)、切片 −1/2、−3/2
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.1 * s, 0), (4.6 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.0 * s), (0, 3.3 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.6 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.3 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for k in (1, 2, 3, 4) {
    line((k * s, -0.05), (k * s, 0.05), stroke: st)
    content((k * s, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  // 接線
  line((-0.7 * s, -1.2 * s), (3.3 * s, 2.8 * s), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  line((-0.4 * s, -1.9 * s), (4.2 * s, 2.7 * s), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  // グラフ
  fplot(x => x * x / 2, -2.05, 2.35, sx: s, sy: s, stroke: (paint: c.blue, thickness: 1.2pt))
  fplot(x => (x - 2) * (x - 2) / 2 + 1, 0.35, 3.95, sx: s, sy: s, stroke: (paint: c.green, thickness: 1.2pt))
  content((-2.05 * s, 2.1 * s + 0.05), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$y = f(x)$])
  content((3.95 * s, 2.901 * s + 0.05), anchor: "south", lab(size: 8.5pt, fill: c.green)[$y = f_1 (x)$])
  // 接点
  circle((1 * s, 0.5 * s), radius: 0.07, fill: c.blue, stroke: none)
  circle((3 * s, 1.5 * s), radius: 0.07, fill: c.green, stroke: none)
  line((-0.12 * s, 1.35 * s), (0.94 * s, 0.56 * s), stroke: (paint: c.blue, thickness: 0.5pt))
  content((-0.14 * s, 1.38 * s), anchor: "east", lab(size: 8pt, fill: c.blue)[接点 $(1, 1 \/ 2)$])
  content((3 * s + 0.14, 1.5 * s - 0.08), anchor: "west", lab(size: 8pt, fill: c.green)[接点 $(3, 3 \/ 2)$])
  // 切片
  circle((0, -0.5 * s), radius: 0.07, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  circle((0, -1.5 * s), radius: 0.07, fill: white, stroke: (paint: c.green, thickness: 1pt))
  content((-0.14, -0.42 * s), anchor: "east", lab(size: 8pt, fill: c.blue)[$-g(1) = -1 \/ 2$])
  content((0.16, -1.58 * s), anchor: "west", lab(size: 8pt, fill: c.green)[$-g_1 (1) = -3 \/ 2$])
})

#solution([1], level: "kihon", title: [グラフをずらすと、接線の切片はどう動くか], aim: [ルジャンドル変換を「接線が縦軸と交わる点の高さ」として使い、グラフをずらしたときの変わり方を、計算せずに言えるようになること。], fuda: "14-1", back: [第1節のルジャンドル変換の定義と、接線の図])[
  #plan[(1) は定義のとおりに計算します。傾き $p$ を $x$ で書き、$x$ について解いてから $p x - f(x)$ に入れます。(2) では、接線の式を2本書いて、縦軸と交わる点を読みます。(3) では、グラフを動かすと接線も同じだけ平行に動くことを使い、切片の動きを、右への移動と上への移動に分けて考えます。]
  #solve[
    #strong[(1)]　$f$ の傾きは $p = f'(x) = x$ なので、$x = p$ です。
    $ g(p) = p dot p - p^2 / 2 = p^2 / 2 $
    $f_1$ の傾きは $p = f'_1 (x) = x - 2$ なので、$x = p + 2$ です。このとき $f_1 = p^2 \/ 2 + 1$ なので、次のようになります。
    $ g_1 (p) = p (p + 2) - (p^2 / 2 + 1) = p^2 / 2 + 2 p - 1 $
    #kotae[$g(p) = p^2 \/ 2$、$g_1 (p) = p^2 \/ 2 + 2 p - 1$。]

    #strong[(2)]　傾き $p = 1$ の接点は、$f$ では $x = 1$、$f_1$ では $x = 1 + 2 = 3$ です。高さは $f(1) = 1 \/ 2$、$f_1 (3) = 1 \/ 2 + 1 = 3 \/ 2$ です。接点を通る傾き1の直線は、それぞれ
    $ y = 1 / 2 + (x - 1) = x - 1 / 2, quad y = 3 / 2 + (x - 3) = x - 3 / 2 $
    です。$x = 0$ とすると、縦軸と交わる点の高さは $-1 \/ 2$ と $-3 \/ 2$ です。

    (1) の式に $p = 1$ を入れると、$g(1) = 1 \/ 2$、$g_1 (1) = 1 \/ 2 + 2 - 1 = 3 \/ 2$ で、符号を変えた値が、図の高さと合います。
    #zu([1], fig-k01, [$f$（青）と $f_1$（緑）のグラフと、傾き1の接線（破線）。白い丸は、接線が縦軸と交わる点。])
    #kotae[接点は $(1, 1 \/ 2)$ と $(3, 3 \/ 2)$。縦軸と交わる点の高さは $-1 \/ 2 = -g(1)$ と $-3 \/ 2 = -g_1 (1)$。]

    #strong[(3)]　グラフを平行に動かすと、傾き $p$ の接線も、傾きを変えずに同じだけ動きます。そこで、傾き $p$ の接線 $y = p x - g(p)$ の動きを、2つに分けて追います。
    - 上へ $b$ だけ動かすと、接線も上へ $b$ 動きます。縦軸と交わる点の高さは $b$ 増えます。
    - 右へ $a$ だけ動かすと、接線は $y = p (x - a) - g(p)$ になります。縦軸と交わる点の高さは $a p$ 減ります。傾き $p$ の直線は、横に $a$ 進むあいだに $a p$ だけ上がるので、右へずらすと、同じ場所での高さが $a p$ 下がるからです。

    2つを合わせると、縦軸と交わる点の高さは $-g(p) - a p + b$ です。ルジャンドル変換は、この高さの符号を変えたものなので、$g(p) + a p - b$ です。$a = 2$、$b = 1$ とすると、(1) の $g_1 (p)$ になります。

    接点の高さは、$1 \/ 2$ から $3 \/ 2$ へ、ちょうど $b = 1$ だけ変わりました。右へ動かしても接点の高さは変わらないので、接点の高さだけでは $b$ しかわからず、$a$ はわかりません。切片まで見ると、傾き $p$ ごとに $a p$ だけ変わるので、$a$ もわかります。
    #kotae[縦軸と交わる点の高さが、上への移動で $b$ 増え、右への移動で $a p$ 減るから。\ 接点の高さからわかるのは $b$ だけで、$a$ はわからない。]
  ]
  #verify(
    limit: [$a = b = 0$ なら $g(p) + a p - b$ は $g(p)$ に戻ります。],
    number: [傾きが負の接線でも試します。$p = -2$ のとき、$f_1$ の接点は $x = p + 2 = 0$ で、縦軸の上の点 $(0, 3)$ です。接線が縦軸と交わる点の高さは3です。式でも $-g_1 (-2) = -(2 - 4 - 1) = 3$ で、合います。],
    other: [$g'_1 (p) = p + 2$ は、傾き $p$ の接点の $x$ と同じです。ルジャンドル変換の性質 $g'(p) = x$ のとおりです。],
  )
  #pitfall[
    #slip([右へ $a$ 動かしたのだから、変換も $g(p - a) + b$ になるとする], [$g$ の変数は傾き $p$ です。グラフを横に動かしても、傾きの値はずれません。], [$p = 1$ では $g(-1) + 1 = 3 \/ 2$ で、たまたま正しい値と同じになり、気づけません。$p = 2$ で比べると、$g(0) + 1 = 1$ と $g_1 (2) = 5$ で、違うとわかります。])
    #slip([上へ $b$ 動かすと、$g$ も $b$ 増えるとする], [$g$ は、縦軸と交わる点の高さの符号を変えたものなので、高さが増えると $g$ は減ります。], [$g_1 (1)$ が $1 \/ 2 + 2 + 1 = 7 \/ 2$ になり、図の高さ $-3 \/ 2$ と合いません。])
  ]
  #further[グラフを横に $c$ 倍（$c > 0$）にのばした $f(x \/ c)$ ではどうなるでしょうか。傾きが $1 \/ c$ になるので、傾き $p$ の接線は、もとのグラフの傾き $c p$ の接線をのばしたものです。横にのばしても縦軸の上の点は動かないので、変換は $g(c p)$ です。]
]
