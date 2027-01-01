#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：3つの壁の温度。横軸は 位置/a（1〜2）、縦軸は T
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (6.4, 3.4)
  let X(x) = (x - 1) * sx
  line((-0.1, 0), (sx + 0.6, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, sy + 0.5), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[位置])
  content((0, sy + 0.56), anchor: "south", lab(size: 8pt, fill: c.sub)[温度 $T$])
  for (x, t) in ((1, [$a$]), (1.5, [$1.5 a$]), (2, [$2 a$])) {
    line((X(x), -0.06), (X(x), 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((X(x), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in ((1, [1]), (0.5, [0.5]), (1 / 3, [$1 \/ 3$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  for v in (0.5, 1 / 3) { line((0, v * sy), (X(1.5), v * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed")) }
  line((X(1.5), 0), (X(1.5), 0.5 * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  let draw(f, st) = curve(x => (X(x), f(x) * sy), 1, 2, n: 80, stroke: st)
  draw(x => 2 - x, (paint: c.green, thickness: 1.5pt))
  draw(x => calc.ln(2 / x) / calc.ln(2), (paint: c.blue, thickness: 1.5pt, dash: "dashed"))
  draw(x => 2 / x - 1, (paint: c.orange, thickness: 1.7pt))
  for (v, col) in ((0.5, c.green), (calc.ln(4 / 3) / calc.ln(2), c.blue), (1 / 3, c.orange)) { circle((X(1.5), v * sy), radius: 0.065, fill: col, stroke: none) }
  // 札（右上に、線の見本つきで並べる）
  for (i, (st, t)) in (((paint: c.green, thickness: 1.5pt), [平らな壁　$T = 2 - z \/ a$]), ((paint: c.blue, thickness: 1.5pt, dash: "dashed"), [円筒の壁　$T = ln (2 a \/ s) \/ ln 2$]), ((paint: c.orange, thickness: 1.7pt), [球の殻の壁　$T = 2 a \/ r - 1$])).enumerate() {
    let y = sy * 0.98 - 0.48 * i
    line((3.0, y), (3.6, y), stroke: st)
    content((3.72, y), anchor: "west", lab(size: 8pt, t))
  }
})

#solution([8], level: "kihon", title: [球対称な調和関数を、すべて見つける], aim: [対称な場の発散の式とラプラシアンをつなぎ、偏微分の式を1変数の積分に直して解くこと。温度の下がり方を、面積の変わり方で読むこと。], fuda: "15-6, 15-8", back: [第6節の球対称・軸対称な場の発散、第8節のラプラシアン（勾配の発散）])[
  #plan[ラプラシアンは「勾配をとってから発散をとる」操作です。$f(r)$ の勾配は球対称な場になるので、球対称な場の発散の式がそのまま使えます。すると $nabla^2 f = 0$ は、「$r^2 f'(r)$ は一定」という式になり、$r$ で1回積分すれば $f$ が決まります。]
  #solve[
    #strong[(1)]　$f(r)$ を $x$ で偏微分します。$r$ が $x$ の関数なので、合成関数の微分から
    $ (partial f) / (partial x) = f'(r) (partial r) / (partial x) = f'(r) x / r $
    です。$y$、$z$ も同じ形なので、3つを並べると
    $ nabla f = f'(r) ((x, y, z)) / r = f'(r) hat(bold(r)) $
    となります。これは、大きさが $r$ だけで決まる球対称な場です。球対称な場の発散は $op("div") (g(r) hat(bold(r))) = (1 \/ r^2) dif (r^2 g) \/ upright(d) r$ なので、$g$ に $f'(r)$ を入れると、求める式になります。
    #kotae[$nabla f = f'(r) hat(bold(r))$ に、球対称な場の発散の式を使うと、$nabla^2 f = (1 \/ r^2) dif (r^2 f') \/ upright(d) r$。]

    #strong[(2)]　$nabla^2 f = 0$ なら、$r > 0$ のどこでも $dif (r^2 f') \/ upright(d) r = 0$ です。導関数がどこでも0の関数は定数なので、$C$ を定数として
    $ r^2 f'(r) = C quad "つまり" quad f'(r) = C / r^2 $
    です。積分すると $f = A - C \/ r$ です。$B = -C$ と書きかえると、$f = A + B \/ r$ になります（$A$、$B$ は定数）。

    $s$ だけで決まる関数では、$nabla f = f'(s) hat(bold(s))$ が軸対称な場なので、発散は $(1 \/ s) dif (s f') \/ upright(d) s$ です。これが0なら $s f'(s) = B$（定数）で、$f' = B \/ s$ を積分して $f = A + B ln s$ です。

    $z$ だけで決まる関数では、$nabla^2 f = f''(z) = 0$ なので、2回積分して $f = A + B z$ です。
    #kotae[$r$ だけなら $A + B \/ r$、$s$ だけなら $A + B ln s$、$z$ だけなら $A + B z$（$A$、$B$ は定数）。]

    #strong[(3)]　温度は、どの壁でも1つの変数だけで決まるので、(2) で求めた式が使えます。それぞれの式の $A$、$B$ を、内側で1、外側で0になるように決めます。

    平らな壁では、$z$ の1次式で、$a$ で1、$2 a$ で0になるのは $T = 2 - z \/ a$ です。まん中では $2 - 1.5 = 0.5$ です。

    円筒の壁では、$2 a$ で0になるように、$T = B (ln s - ln 2 a) = -B ln (2 a \/ s)$ と書きます。$s = a$ で $-B ln 2 = 1$ なので、次のように決まります。
    $ T = (ln (2 a \/ s)) / (ln 2), quad T(1.5 a) = (ln (4 \/ 3)) / (ln 2) = 0.29 / 0.69 approx 0.42 $

    球の殻の壁では、$T = A + B \/ r$ に $A + B \/ a = 1$、$A + B \/ (2 a) = 0$ を入れて引き算すると、$B \/ (2 a) = 1$ です。$B = 2 a$、$A = -1$ なので、次のとおりです。グラフは図1です。
    $ T = (2 a) / r - 1, quad T(1.5 a) = 4 / 3 - 1 = 1 / 3 $

    #zu([1], fig-k08a, [3つの壁の温度。どれも内側で1、外側で0だが、壁が強く曲がっているほど、内側で急に下がる。丸は、まん中の温度。])

    理由を考えます。$nabla^2 T = op("div") (nabla T) = 0$ なので、壁の中のどの球面でも、通り抜ける $nabla T$ の流束は同じです。流束は、球面の上の $T'(r)$ に、面積 $4 pi r^2$ をかけたものです。内側の球面ほど面積が小さいので、同じ流束になるには、傾きの大きさ $|T'(r)|$ が大きくなければなりません。外側の面は、内側の面の4倍の面積なので、傾きは4分の1です。
    #kotae[まん中の温度は、平らな壁 0.5、円筒の壁 0.42、球の殻の壁 $1 \/ 3$（図1）。\ 球の殻では「傾き $times$ 面積」が一定なので、面積の小さい内側ほど傾きが急になる。]
  ]
  #verify(
    limit: [壁の厚さを $a$ のまま、内側の半径だけをとても大きくすると、壁はほとんど平らに見えるはずです。内側の半径を $R$ とすると、球の殻のまん中の温度は $R \/ (2 R + a)$ で、$R = a$ なら $1 \/ 3$、$R$ を大きくすると $1 \/ 2$ に近づき、平らな壁の値に戻ります。],
    number: [傾きを比べます。球の殻では $T' = -2 a \/ r^2$ なので、内側で $-2 \/ a$、外側で $-1 \/ (2 a)$、比は4です。円筒では、内側と外側の傾きの比は2で、円筒の面積の比と同じです。平らな壁では、どこでも $-1 \/ a$ です。],
  )
  #pitfall[
    - $nabla^2 f = f''(r)$ として、球の殻でも $f = A + B r$ とする→$f'(r) hat(bold(r))$ の発散には、球面の広がりを表す項も入ります。→$f = r$ では $nabla f = hat(bold(r))$ で、発散は $2 \/ r$ です。0ではないので、気づけます。
    - 円筒の壁にも $A + B \/ s$ を使う→まん中の温度は、球の殻と同じ $1 \/ 3$ になってしまいます。→この式では、傾き（$1 \/ s^2$ に比例）と側面の面積（$s$ に比例）をかけた流束が、$s$ によって変わります。途中に湧き出しも吸い込みもないことと合わないので、気づけます。
  ]
  #further[(1) の式は、$nabla^2 f = (1 \/ r) dif^2 (r f) \/ upright(d) r^2$ とも書けます（右辺を積の微分で展開すると、どちらも $f'' + 2 f' \/ r$ になります）。この形で見ると、$nabla^2 f = 0$ は「$r f$ が $r$ の1次式」という条件で、$f = A + B \/ r$ が一度に出てきます。]
]
