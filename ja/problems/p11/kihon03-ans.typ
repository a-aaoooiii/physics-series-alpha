#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：右へだけ進ませるための、はじめの速度 w0(x)。上に時刻0の形（薄い青）を重ねずに、下の段に描く
#let fig-k03a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.6
  // 上の段：形と、点の動く向き
  let y0 = 2.2
  let h = 1.0
  line((-3.0 * sx, y0), (3.0 * sx, y0), stroke: st)
  line((-3.0 * sx, y0), (-sx, y0), (0, y0 + h), (sx, y0), (3.0 * sx, y0), stroke: (paint: c.blue, thickness: 1.3pt))
  for X in (-0.75, -0.5, -0.25) { arr((X * sx, y0 + h * (1 + X)), (X * sx, y0 + h * (1 + X) - 0.55), color: c.orange, w: 0.9pt, s: 0.4) }
  for X in (0.25, 0.5, 0.75) { arr((X * sx, y0 + h * (1 - X)), (X * sx, y0 + h * (1 - X) + 0.55), color: c.orange, w: 0.9pt, s: 0.4) }
  arr((1.5 * sx, y0 + 0.75), (2.3 * sx, y0 + 0.75), color: c.blue, w: 0.9pt)
  content((1.9 * sx, y0 + 0.92), anchor: "south", lab(size: 8pt, fill: c.blue)[山の進む向き])
  // 下の段：w0(x)
  let q = 0.8
  line((-3.0 * sx, 0), (3.0 * sx + 0.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.0 * sx + 0.28, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-2.4 * sx, -q - 0.25), (-2.4 * sx, q + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-2.4 * sx, q + 0.42), anchor: "south", lab(size: 8pt, fill: c.sub)[$w_0$])
  for (y, l) in ((q, [$v h \/ b$]), (-q, [$-v h \/ b$])) {
    line((-2.4 * sx - 0.06, y), (-2.4 * sx + 0.06, y), stroke: st)
    content((-2.4 * sx - 0.12, y), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  line((-sx, 0), (-sx, -q), (0, -q), (0, q), (sx, q), (sx, 0), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  line((-2.4 * sx, 0), (-sx, 0), stroke: (paint: c.orange, thickness: 1.5pt))
  line((-sx, -q), (0, -q), stroke: (paint: c.orange, thickness: 1.5pt))
  line((0, q), (sx, q), stroke: (paint: c.orange, thickness: 1.5pt))
  line((sx, 0), (2.8 * sx, 0), stroke: (paint: c.orange, thickness: 1.5pt))
  content((-sx - 0.08, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-b$])
  content((-0.07, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  content((sx + 0.05, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$b$])
})

// 図3：w0 = −(1/2) v u0' のとき、時刻 2b/v の形。x = 2b に高さ 3h/4、x = −2b に高さ h/4
#let fig-k03b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.35
  let h = 1.6
  line((-3.7 * sx, 0), (3.7 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.7 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-sx, 0), (0, h), (sx, 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((0.12, h - 0.02), anchor: "south-west", lab(size: 8pt, fill: c.sub)[時刻0（高さ $h$）])
  line((-3.5 * sx, 0), (-3 * sx, 0), (-2 * sx, h / 4), (-sx, 0), (sx, 0), (2 * sx, 3 * h / 4), (3 * sx, 0), (3.5 * sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  for (x, l) in ((-3, [$-3 b$]), (-2, [$-2 b$]), (-1, [$-b$]), (0, [0]), (1, [$b$]), (2, [$2 b$]), (3, [$3 b$])) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  content((2 * sx + 0.1, 3 * h / 4), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$3 h \/ 4$])
  content((-2 * sx, h / 4 + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[$h \/ 4$])
  arr((2.75 * sx, 0.75), (3.35 * sx, 0.75), color: c.orange, w: 0.9pt)
  arr((-2.75 * sx, 0.62), (-3.35 * sx, 0.62), color: c.orange, w: 0.9pt)
})

#solution([3], level: "kihon", title: [片側へだけ進む山を作る], aim: [はじめの形と速度の両方から、右へ進む分と左へ進む分を決めること。弦の点の動きと、形の動きを結びつけること。], fuda: "11-3", back: [第3節の進行波と、はじめの条件の決め方])[
  #plan[右へだけ進む解は $u_0(x - v t)$ しかないので、これを時刻で微分して $t = 0$ とおけば、必要な速度がわかります。(2) では、$f$ と $g$ を未知の関数のまま、はじめの形と速度の2つの条件を書きます。速度の条件は $f'$ と $g'$ の式なので、形の条件も $x$ で微分してそろえると、連立方程式として解けます。]
  #solve[
    #strong[(1)]　山全体が、形を変えずに速さ $v$ で右へ進む動きは、$u(x, t) = u_0(x - v t)$ です。合成関数の微分で時刻について微分すると、中身 $x - v t$ の微分 $-v$ がかかります。$t = 0$ とおいたものが、つけるべき速度です。
    $ (partial u) / (partial t) = -v u'_0 (x - v t) quad "より" quad w_0(x) = -v u'_0 (x) $

    逆に、この速度をつければ、ほかの動きにはならないことも確かめます。どんな解も $u = f(x - v t) + g(x + v t)$ と書けるので、これに時刻0の形と速度の条件を入れると
    $ f + g = u_0, quad -v f' + v g' = w_0 = -v u'_0 $
    です。1つ目を $x$ で微分した $f' + g' = u'_0$ と、2つ目を $v$ で割った $-f' + g' = -u'_0$ を足すと、$2 g' = 0$ です。左へ進む $g$ は定数で、動く形をもちません。$f = u_0 - g$ なので、和はたしかに $u_0(x - v t)$ になります。

    グラフを描くには、図1 の傾き $u'_0$ を読みます。左の斜面（$-b < x < 0$）では $u'_0 = h \/ b$ なので $w_0 = -v h \/ b$、右の斜面（$0 < x < b$）では $u'_0 = -h \/ b$ なので $w_0 = +v h \/ b$、山の外では0です（図2）。右へ進む山の、前の斜面が上へ、後ろの斜面が下へ動きます。
    #zu([2], fig-k03a, [上：時刻0の形と、弦の点の速度の向き（橙の矢印）。下：右へだけ進ませるための速度 $w_0(x)$。])
    #kotae[$w_0 = -v u'_0$。グラフは、$-b < x < 0$ で $-v h \/ b$、$0 < x < b$ で $+v h \/ b$、その外で0。]

    #strong[(2)]　(1) と同じように、2つの条件を微分の式でそろえます。
    $ f' + g' = u'_0, quad -f' + g' = -1 / 2 u'_0 $
    2つの式を足して2で割ると $g' = u'_0 \/ 4$、1つ目から2つ目を引いて2で割ると $f' = 3 u'_0 \/ 4$ です。これを積分した $f = 3 u_0 \/ 4 + C$、$g = u_0 \/ 4 - C$ の定数 $C$ は、和では打ち消し合います（$f + g = u_0$ なので、2つの定数は符号が逆です）。したがって
    $ u(x, t) = 3 / 4 u_0(x - v t) + 1 / 4 u_0(x + v t) $
    です。高さ $3 h \/ 4$ の山が右へ、高さ $h \/ 4$ の山が左へ進みます。時刻 $2 b \/ v$ には、それぞれ $2 b$ だけ進んでいるので、2つの山は離れています（図3）。
    #zu([3], fig-k03b, [時刻 $2 b \/ v$ の弦の形（青）。$x = 2 b$ に高さ $3 h \/ 4$、$x = -2 b$ に高さ $h \/ 4$ の山がある。底の半幅は、どちらも $b$ のまま。])
    #kotae[$u = (3 \/ 4) u_0(x - v t) + (1 \/ 4) u_0(x + v t)$。時刻 $2 b \/ v$ には、$x = 2 b$ に高さ $3 h \/ 4$、$x = -2 b$ に高さ $h \/ 4$ の山（半幅はどちらも $b$）。]

    #strong[(3)]　左へだけ進む動きは $u_0(x + v t)$ です。時刻で微分すると、今度は $+v$ がかかるので、$w_0(x) = +v u'_0 (x)$ です。

    左へ進む山では、左の斜面（$-b < x < 0$）が前の斜面です。$w_0 = +v h \/ b$ なので、ここの点は上へ動きます。右の斜面（$0 < x < b$）の点は、$w_0 = -v h \/ b$ なので下へ動きます。左側が持ち上がり、右側が下がるので、いちばん高いところが左へ移っていきます。弦の点は上下に動くだけですが、形は左へ進むのです。
    #kotae[$w_0 = +v u'_0$。左の斜面（前）の点が上へ、右の斜面（後ろ）の点が下へ動くので、山の頂上が左へ移る。]
  ]
  #verify(
    limit: [速度を $w_0 = -c v u'_0$（$c$ は数）とすると、(2) と同じ計算で、右へ $(1 + c) \/ 2$ 倍、左へ $(1 - c) \/ 2$ 倍の山が進みます。$c = 0$ なら半分ずつで、静かにはなした場合に戻ります。$c = 1$ なら右だけ、$c = -1$ なら左だけで、(1) と (3) に合います。],
    other: [(2) のはじめの条件は、静かにはなす場合（右へ $1 \/ 2$、左へ $1 \/ 2$）と、(1) の場合（右へ1、左へ0）の、ちょうど平均です。波動方程式の解は重ね合わせられるので、答えも平均の、右へ $3 \/ 4$、左へ $1 \/ 4$ になります。],
  )
  #pitfall[
    #slip([右へ進ませたいので、速度を $+v u'_0$ とする], [$x - v t$ を時刻で微分すると $-v$ が出ます。傾きの符号と、点の動く向きは、右へ進むときは逆になります。], [山がこれから来る、右の斜面の点を見ます。山が近づくので、上へ動くはずです。$+v u'_0$ では、$-v h \/ b$ と下向きになってしまいます。])
    #slip([「速度が半分だから、右へ進む山の高さも半分の $h \/ 2$」とする], [高さを決めるのは速度だけではありません。形だけでも（速度0でも）、右へ $h \/ 2$ の山が進みます。], [右へ $h \/ 2$ なら、形の条件から左へも $h \/ 2$ で、速度0のときと同じです。$w_0 = 0$ ではないことと合いません。])
  ]
  #further[長いロープの端を手でさっと上下させると、右へ進む山だけができます。手は、山の前の部分を作るあいだロープを上へ、後ろの部分を作るあいだ下へ動かすので、できた山には、はじめから $w_0 = -v u'_0$ の速度がついています。だから、途中で左へ進む山は生まれません。]
]
