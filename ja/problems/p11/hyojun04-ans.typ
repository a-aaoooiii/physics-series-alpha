#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：動かない線。左＝差 y = x、中＝和 y = L − x、右＝(1,3)+(3,1) の閉じた輪 sin²α + sin²β = 3/2
#let fig-nodal = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 2.9
  let gap = 1.35
  let red = (paint: c.red, thickness: 1.2pt, dash: "dashed")
  let frame(ox, name) = {
    rect((ox, 0), (ox + w, w), stroke: (paint: c.ink, thickness: 1.1pt))
    content((ox + w / 2, -0.42), anchor: "north", lab(size: 8.5pt, name))
  }
  // 左
  line((0, 0), (w, 0), (w, w), close: true, fill: c.blue-l, stroke: none)
  line((0, 0), (w, w), stroke: red)
  frame(0, [$(1, 2) - (2, 1)$])
  content((0.68 * w, 0.32 * w), lab(size: 11pt, fill: c.blue)[$+$])
  content((0.32 * w, 0.68 * w), lab(size: 11pt, fill: c.blue)[$-$])
  // 中
  let o1 = w + gap
  line((o1, 0), (o1 + w, 0), (o1, w), close: true, fill: c.blue-l, stroke: none)
  line((o1, w), (o1 + w, 0), stroke: red)
  frame(o1, [$(1, 2) + (2, 1)$])
  content((o1 + 0.3 * w, 0.3 * w), lab(size: 11pt, fill: c.blue)[$+$])
  content((o1 + 0.7 * w, 0.7 * w), lab(size: 11pt, fill: c.blue)[$-$])
  // 右
  let o2 = 2 * (w + gap)
  rect((o2, 0), (o2 + w, w), fill: c.blue-l, stroke: none)
  let n = 60
  let lower = range(n + 1).map(i => {
    let al = calc.pi / 4 + calc.pi / 2 * (1 - calc.cos(calc.pi * i / n)) / 2
    let s2 = calc.min(1, 1.5 - calc.pow(calc.sin(al), 2))
    (al, calc.asin(calc.sqrt(s2)).rad())
  })
  let pts = lower.map(((al, be)) => (o2 + w * al / calc.pi, w * be / calc.pi)) + lower.rev().map(((al, be)) => (o2 + w * al / calc.pi, w * (1 - be / calc.pi)))
  line(..pts, close: true, fill: white, stroke: red)
  frame(o2, [$(1, 3) + (3, 1)$])
  content((o2 + 0.5 * w, 0.5 * w), lab(size: 11pt, fill: c.blue)[$-$])
  content((o2 + 0.14 * w, 0.14 * w), lab(size: 11pt, fill: c.blue)[$+$])
  for (al, be) in ((0.5, 0.25), (0.5, 0.75), (0.25, 0.5), (0.75, 0.5), (1 / 3, 1 / 3), (2 / 3, 1 / 3), (1 / 3, 2 / 3), (2 / 3, 2 / 3)) {
    circle((o2 + al * w, be * w), radius: 0.05, fill: c.red, stroke: none)
  }
  let st = (paint: c.sub, thickness: 0.5pt)
  for (q, l) in ((0.25, [$L \/ 4$]), (0.75, [$3 L \/ 4$])) {
    line((o2 + w, q * w), (o2 + w + 0.1, q * w), stroke: st)
    content((o2 + w + 0.15, q * w), anchor: "west", lab(size: 8pt, fill: c.sub, l))
  }
})

#solution([4], level: "hyojun", title: [四角い膜の、動かない線], aim: [変数分離法を2回使って、膜の基準振動を求めること。振動数が同じ基準振動は、重ねても基準振動で、動かない線の形が変わることを、式と図で確かめること。], fuda: "11-5, 11-6, 11-10, 9-3", back: [第5節の弦の基準振動、第6節の変数分離法、第10節の膜の波動方程式、第9巻第3節の固有値の縮退])[
  #plan[
    弦では、時刻の関数と場所の関数に1回分けました。膜では場所の変数が2つあるので、もう1回分けて、$x$ の式と $y$ の式を作ります。(3) では、和や差を因数分解して、膜の中で0になる因数を探します。(4) は、三角形の膜の振動を対角線で折り返して、正方形の膜の振動につなげます。
  ]
  #solve[
    #strong[(1)]　$u = X Y q$ を波動方程式に入れると、$X Y q'' = v^2 (X'' Y q + X Y'' q)$ です（「′」は、それぞれの関数を自分の変数で微分したもの）。両辺を $v^2 X Y q$ で割ると
    $ (q'') / (v^2 q) = (X'') / X + (Y'') / Y $
    となります。左辺は $t$ だけの関数、右辺は $x$ と $y$ だけの関数なので、両辺は定数です。

    次に、この定数から $Y'' \/ Y$ を引いたものが $X'' \/ X$ に等しいことを使います。$X'' \/ X$ は $x$ だけの関数で、もう一方は $y$ だけの関数なので、これも定数です。これを $-k_x^2$ とおき、同じように $Y'' \/ Y = -k_y^2$ とおくと、3つの式に分かれます。
    $ X'' = -k_x^2 X, quad Y'' = -k_y^2 Y, quad q'' = -v^2 (k_x^2 + k_y^2) q $

    $X$ の式と、辺 $x = 0$、$x = L$ で $X = 0$ という条件は、両端を固定した弦と同じです。そのため、$X = sin(m pi x \/ L)$、$k_x = m pi \/ L$（$m = 1, 2, 3, dots$）です。分離定数を負の数としたのは、弦のときと同じく、0や正の数では $X = 0$ しか残らないからです。同じように、$Y = sin(n pi y \/ L)$、$k_y = n pi \/ L$ です。

    $q$ の式は単振動の式なので、$q = cos(omega_(m n) t - phi)$（とその定数倍）で、角振動数は
    $ omega_(m n) = v sqrt(k_x^2 + k_y^2) = (pi v) / L sqrt(m^2 + n^2) $
    です。$2 pi$ で割ると、振動数 $f_(m n) = (v \/ (2 L)) sqrt(m^2 + n^2)$ が得られます。
    #kotae[2回の分離で、$x$ の向きにも $y$ の向きにも、両端固定の弦の形が出る。$f_(m n) = (v \/ (2 L)) sqrt(m^2 + n^2)$。]

    #strong[(2)]　$f_(1 1) = (v \/ (2 L)) sqrt(2) = 100$~Hz なので、$f_(m n) = 100 sqrt((m^2 + n^2) \/ 2)$~Hz です。$m^2 + n^2$ の小さい順に並べます。
    #align(center, table(
      columns: 4, align: center + horizon, inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.line,
      [$(m, n)$], [$m^2 + n^2$], [計算], [振動数],
      [$(1, 1)$], [2], [$100$], [100 Hz],
      [$(1, 2)$、$(2, 1)$], [5], [$100 sqrt(5 \/ 2) = 50 sqrt(10)$], [158 Hz],
      [$(2, 2)$], [8], [$100 sqrt(4) = 200$], [200 Hz],
      [$(1, 3)$、$(3, 1)$], [10], [$100 sqrt(5)$], [224 Hz],
      [$(2, 3)$、$(3, 2)$], [13], [$100 sqrt(13 \/ 2) = 50 sqrt(26)$], [255 Hz],
    ))
    次は $(1, 4)$ の $m^2 + n^2 = 17$ なので、低いほうからの5つは、この表のとおりです。

    基本振動が 100~Hz の弦なら、振動数は 100、200、300~Hz、…と、100~Hz の整数倍だけです。どの倍振動も $1 \/ 100$~s ごとにもとに戻るので、弦全体の動きは $1 \/ 100$~s ごとに同じ形をくり返します。これが、はっきりした高さの音に聞こえる理由です。膜では、158~Hz や 224~Hz のように、整数倍でない振動数が混ざります。全体の動きは、短い時間では同じ形をくり返さないので、音の高さがはっきりしません。
    #kotae[100、158、200、224、255 Hz。振動数が $(1, 1)$ の整数倍に並ばないので、全体の動きが決まった周期でくり返さず、高さがはっきりしない。]

    #strong[(3)]　$alpha = pi x \/ L$、$beta = pi y \/ L$ とおきます。膜の中では、どちらも0と $pi$ のあいだにあり、$sin alpha > 0$、$sin beta > 0$ です。

    差は、$sin 2 theta = 2 sin theta cos theta$ を使って因数分解できます。
    $ sin alpha sin 2 beta - sin 2 alpha sin beta = 2 sin alpha sin beta (cos beta - cos alpha) $
    膜の中で0になれるのは、かっこの中だけです。$cos$ は0から $pi$ まで減り続けるので、$cos beta = cos alpha$ となるのは $beta = alpha$、つまり $y = x$ のときだけです。

    和では、かっこの中が足し算の $cos alpha + cos beta$ に変わります。これが0になる条件は、次のように書けます。
    $ cos beta = -cos alpha = cos(pi - alpha) $
    したがって $beta = pi - alpha$、つまり $y = L - x$ です。動かない線は、もう一方の対角線に変わります。

    $(1, 3) + (3, 1)$ には、3倍角の式を使います。
    $ sin alpha (3 sin beta - 4 sin^3 beta) + (3 sin alpha - 4 sin^3 alpha) sin beta
    = sin alpha sin beta (6 - 4 sin^2 alpha - 4 sin^2 beta) $
    かっこの中が0になるのは、次の式が成り立つところです。
    $ sin^2 (pi x) / L + sin^2 (pi y) / L = 3 / 2 $

    この線の形を調べます。$x = L \/ 2$ では $sin^2 beta = 1 \/ 2$ なので、$y = L \/ 4$ と $3 L \/ 4$ です。$x$ と $y$ を入れかえても同じ式なので、$y = L \/ 2$ では $x = L \/ 4$ と $3 L \/ 4$ です。対角線 $y = x$ の上では $sin^2 alpha = 3 \/ 4$ なので、$x = L \/ 3$ と $2 L \/ 3$ です。

    また、$sin^2 beta$ は1をこえないので、$sin^2 alpha >= 1 \/ 2$、つまり $x$ は $L \/ 4$ から $3 L \/ 4$ までに限られます。線は膜のふちに届かず、まん中を囲む閉じた輪になります（図2の右）。
    #zu([2], fig-nodal, [動かない線（赤の破線）と、ある瞬間のずれの符号。左：対角線 $y = x$。中：対角線 $y = L - x$。右：閉じた輪。赤い点は、(3) で求めた点とその対称な点。])

    #kotae[差は $y = x$、和は $y = L - x$、$(1, 3) + (3, 1)$ は $sin^2 (pi x \/ L) + sin^2 (pi y \/ L) = 3 \/ 2$ の閉じた輪（図2）。]

    #strong[(4)]　まず、158~Hz の振動が、三角形の膜でも許されることを確かめます。(3) の差 $(1, 2) - (2, 1)$ は、正方形の辺だけでなく、対角線 $y = x$ の上でもいつも0です。だから、対角線で切った三角形の部分だけを取り出しても、3つの辺が動かないという条件を満たし、波動方程式も満たします（図2の左の、色をつけた半分）。

    次に、これより低い振動がないことを確かめます。三角形の膜の基準振動を1つとり、対角線を鏡にして映し、上下を逆にして、残りの半分につなぎます。固定端で、上下が逆の「鏡の山」をつないだのと同じ考え方で、対角線ではずれが0のまま、なめらかにつながります。こうして、$x$ と $y$ を入れかえると符号が変わる、正方形の膜の振動ができます。

    つまり、三角形の膜で許される振動数は、正方形の膜の振動数のうち、$x$ と $y$ を入れかえると符号が変わる形を作れるものだけです。正方形の膜の 100~Hz の振動は、$(1, 1)$ とその定数倍だけです。その形 $sin alpha sin beta$ は、$alpha$ と $beta$ を入れかえても変わらず、対角線の上でも0になりません。その次に低いのが、差 $(1, 2) - (2, 1)$ の 158~Hz です。
    #kotae[158 Hz。差 $(1, 2) - (2, 1)$ が対角線の上で0なので許され、100 Hz の $(1, 1)$ は対角線の上で動くので許されない。]
  ]
  #verify(
    unit: [$v \/ (2 L)$ は（m/s）を m で割るので 1/s、つまり Hz です。$sqrt(m^2 + n^2)$ には単位がありません。],
    limit: [$y$ の向きの辺だけを $L'$ にのばすと、同じ計算で $f = (v \/ 2) sqrt((m \/ L)^2 + (n \/ L')^2)$ です。$L' -> infinity$ では $m v \/ (2 L)$ となり、両端を固定した長さ $L$ の弦の振動数に戻ります。],
    number: [輪の上の点を、3倍角の式を使わずに確かめます。$x = L \/ 2$、$y = L \/ 4$ では、$sin 90 degree sin 135 degree + sin 270 degree sin 45 degree$ です。$1 \/ sqrt(2) - 1 \/ sqrt(2) = 0$ となり、たしかに動きません。],
  )
  #pitfall[
    #slip([$f_(m n)$ が $m + n$ に比例するとする], [2つの向きの波数は、2乗して足します（$omega^2 = v^2 (k_x^2 + k_y^2)$）。], [$(1, 2)$ が $100 times 3 \/ 2 = 150$~Hz になり、158~Hz と合いません。$(2, 2)$ ではどちらも 200~Hz になるので、$m = n$ の振動だけを見ていると気づけません。])
    #slip([どんな2つの基準振動を足しても、形を保って振動するとする], [形を保つのは、振動数が同じときだけです。], [たとえば $(1, 1)$ と $(1, 2)$ を足すと、100~Hz と 158~Hz で別々に振動するので、2つの割合が時刻とともに変わり、動かない線はできません。])
    #slip([(4) で、面積が半分だから振動数は $sqrt(2)$ 倍とする], [面積を同じ形のまま半分にすれば $sqrt(2)$ 倍ですが、正方形と三角形では形が違います。], [約 141~Hz となりますが、正方形の膜には 141~Hz の振動がありません。対角線で折り返して正方形につなげないので、おかしいとわかります。])
  ]
  #further[
    和と差のほかに、$(1, 2)$ と $(2, 1)$ を違う割合で足すと、動かない線は曲線になります。振動数が同じ基準振動が2つあるときは、どの組み合わせも基準振動です。円い膜では、形が正弦関数の代わりに別の関数になります（第27巻第3節「ベッセル関数」）。
  ]
]
