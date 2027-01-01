#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：圧力 f P3 での μ（J/mol）。x = T − 300（−30〜30）、縦は −2500〜2500
#let R = 8.314
#let mus(d) = -50 * d
#let mul(d) = -80 * d
#let mug(f, d) = -180 * d + R * (300 + d) * calc.ln(f)
#let panel(f, title, marks, thick) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.054
  let sy = 0.00074
  let P(d, m) = (d * sx, m * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  rect(P(-30, -2500), P(30, 2500), stroke: st)
  line(P(-30, 0), P(30, 0), stroke: (paint: c.line, thickness: 0.5pt))
  for (d, t) in ((-30, [270]), (0, [300]), (30, [330])) {
    line(P(d, -2500), (d * sx, -2500 * sy + 0.08), stroke: st)
    content((d * sx, -2500 * sy - 0.08), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (g, col) in ((mus, c.blue), (mul, c.green), (d => mug(f, d), c.red)) {
    // 縦軸の範囲に入るところだけを描く
    let a = -30.0
    let b = 30.0
    while calc.abs(g(a)) > 2500 { a += 0.02 }
    while calc.abs(g(b)) > 2500 { b -= 0.02 }
    line(P(a, g(a)), P(b, g(b)), stroke: (paint: col, thickness: 0.7pt, dash: "dashed"))
  }
  for (k, a, b) in thick {
    let g = if k == "s" { mus } else if k == "l" { mul } else { d => mug(f, d) }
    let col = if k == "s" { c.blue } else if k == "l" { c.green } else { c.red }
    let b2 = b
    while calc.abs(g(b2)) > 2500 { b2 -= 0.02 }
    line(P(a, g(a)), P(b2, g(b2)), stroke: 1.7pt + col)
  }
  for (d, g, t, anc, dx, dy) in marks {
    circle(P(d, g(d)), radius: 0.07, fill: c.ink, stroke: none)
    content((d * sx + dx, g(d) * sy + dy), anchor: anc, box(fill: white, inset: 1pt, lab(size: 8pt, t)))
  }
  content((0, 2500 * sy + 0.12), anchor: "south", title)
})
#let ds = 12.734
#let dl = 16.346
#let dv = 18.346
#let fig8 = grid(columns: 3, column-gutter: 11pt, align: bottom,
  panel(1, lab[圧力 $P_3$], ((0, mus, [300 K], "south-west", 0.1, 0.06),), (("s", -30, 0), ("g", 0, 30))),
  panel(2, lab[圧力 $2 P_3$], ((0, mus, [300 K], "north-east", -0.05, -0.1), (dv, mul, [318 K], "north-east", -0.08, -0.04)), (("s", -30, 0), ("l", 0, dv), ("g", dv, 30))),
  panel(0.5, lab[圧力 $P_3 \/ 2$], ((-ds, mus, [287 K], "north-east", -0.06, -0.12), (-dl, mul, [284 K], "south-west", 0.1, 0.08)), (("s", -30, -ds), ("g", -ds, 30))),
)

// 図2：三重点の近くの相図。ln(P/P3) = (Δs/R)(1 − 300/T)、Δs = 130（固体と気体）、100（液体と気体）
#let fig8b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.115
  let sy = 1.45
  let X(t) = (t - 270) * sx
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (X(334), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 2.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(334) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$（K）])
  content((0, 2.78 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$P \/ P_3$])
  for (y, t) in ((0.5, [0.5]), (1, [1]), (2, [2])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: st)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
    line((0, y * sy), (X(330), y * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  }
  for (t, l) in ((287.3, [287]), (300, [300]), (318.3, [318])) {
    line((X(t), -0.06), (X(t), 0.06), stroke: st)
    content((X(t), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  let p(ds, t) = calc.exp(ds / R * (1 - 300 / t))
  curve(t => (X(t), p(130, t) * sy), 270, 300, stroke: 1.4pt + c.ink)
  curve(t => (X(t), p(100, t) * sy), 300, 324.5, stroke: 1.4pt + c.ink)
  curve(t => (X(t), p(100, t) * sy), 276, 300, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((X(300), sy), (X(300), 2.55 * sy), stroke: 1.4pt + c.ink)
  circle((X(300), sy), radius: 0.075, fill: c.red, stroke: none)
  content((X(300) + 0.12, sy - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.red)[三重点])
  circle((X(287.27), 0.5 * sy), radius: 0.065, fill: c.ink, stroke: none)
  circle((X(318.35), 2 * sy), radius: 0.065, fill: c.ink, stroke: none)
  circle((X(300), 2 * sy), radius: 0.065, fill: c.ink, stroke: none)
  circle((X(283.65), 0.5 * sy), radius: 0.065, fill: white, stroke: 0.8pt + c.sub)
  content((X(284), 1.55 * sy), lab[固体])
  content((X(307), 2.35 * sy), lab[液体])
  content((X(320), 0.72 * sy), lab[気体])
})

#solution([8], level: "kihon", title: [圧力を下げると、液体が消える], aim: [3つの相の $mu$ の直線のうち、圧力で大きく動くのは気体の線だけであることから、現れる相と相図の形を読むこと。], fuda: "33-6", back: [第6節の「$mu$ がいちばん低い相が現れる」と相図])[
  #plan[$dif mu = -s dif T + v dif P$ のうち、圧力一定では $-s dif T$、温度一定では $v dif P$ だけが残ります。前者から直線の傾き、後者から圧力を変えたときの線のずれがわかります。交点は、三重点からの温度の差 $x = T - 300 "K"$ を使うと、計算が短くなります。]
  #solve[
    #strong[(1)]　圧力一定なら $dif mu = -s dif T$ で、$s$ が一定なので、$mu$ は傾き $-s$ の直線です。三重点（300 K）では、どの相も0です。$x = T - 300 "K"$ と書くと（以下、$x$ は K、$mu$ は J/mol で測った数値です）
    $ mu_"固" = -50 x, quad mu_"液" = -80 x, quad mu_"気" = -180 x $
    です。3本の直線は、300 K の1点で交わります（図1の左）。いちばん低いのは、300 K より下で固体、上で気体です。液体は、三重点で、ほかの2つと並ぶだけです。
    #zu([1], fig8, [3つの圧力での $mu$（縦軸は $-2500$ から $2500$~J/mol）。固体が青、液体が緑、気体が赤で、太い線がいちばん低い相。圧力を変えると、気体の線だけが上下に動く。])
    #kotae[傾き $-50$、$-80$、$-180$~J/(mol·K) の3本の直線で、300 K で1点に交わる。]

    #strong[(2)]　温度一定なら $dif mu = v dif P$ です。固体と液体では、$v$ を無視するので、$mu$ は変わりません。気体では $v = R T \/ P$ なので、$P_3$ から $f P_3$ まで積分します。
    $ integral_(P_3)^(f P_3) (R T) / P dif P = R T ln f $
    $f = 2$ では、気体の線が $R T ln 2 = 5.76 (300 + x)$ だけ上がります（図1の中）。固体と液体の線は動かないので、融点は 300 K のままです。沸点では、液体と気体の線が交わります。
    $ -80 x = -180 x + 5.76 (300 + x) $
    移項すると $(100 - 5.76) x = 1728$ で、$x = 1728 \/ 94.24 approx 18.3$ です。
    #kotae[$R T ln f$ は、気体の $v = R T \/ P$ を積分したもの。融点 300 K、沸点 318 K。]

    #strong[(3)]　$ln (1 \/ 2) = -ln 2$ なので、気体の線は $5.76 (300 + x)$ だけ下がります（図1の右）。

    300 K より下では、固体の線が液体の線より下にあります。300 K 以上では、気体の線が液体の線より下にあります。どの温度でも、液体より低い相が、ほかに必ずあります。だから、液体は現れません。

    固体と気体の線が交わる温度を求めます。
    $ -50 x = -180 x - 5.76 (300 + x), quad "つまり" quad x = -1728 / 135.76 approx -12.7 $
    液体と気体の線では、次のようになります。
    $ -80 x = -180 x - 5.76 (300 + x), quad "つまり" quad x = -1728 / 105.76 approx -16.3 $
    この交点（284 K）は、固体の線より上にあります。$x = -16.3$ では、固体の $mu$ は 815 J/mol、液体と気体の $mu$ は 1304 J/mol です。
    #kotae[300 K より下では固体が、300 K 以上では気体が、いつも液体より低い。\ 固体から気体に変わるのは 287 K、液体と気体の線の交点は 284 K。]

    #strong[(4)]　2つの相が共存する温度は、圧力 $2 P_3$ では 300 K（固体と液体）と 318 K（液体と気体）、圧力 $P_3 \/ 2$ では 287 K（固体と気体）です。これらの点と三重点を、なめらかな線で結びます（図2）。固体と液体の体積を無視したので、固体と液体の境は、縦の直線です。

    圧力を $P_3$ から半分にしたとき、固体と気体の共存する温度は 12.7 K 下がります。液体と気体の線を三重点の下へ延ばすと、共存する温度は 16.3 K 下がります。同じ圧力の差に対して、温度の差が小さいのは、固体と気体のほうです。こちらの傾きが急です。
    #zu([2], fig8b, [三重点の近くの相図。黒い丸が、(2) と (3) で求めた点。破線は、液体と気体の共存曲線を、三重点の下まで延ばしたもの（白い丸が 284 K）。そこでは固体のほうが $mu$ が低いので、実際には現れない。])
    #kotae[図2。傾きが急なのは、固体と気体の共存曲線。]
  ]
  #verify(
    limit: [$f$ を1に近づけると、$R T ln f$ は0に近づき、融点も沸点も 300 K に近づきます。3つの相が共存する三重点に戻ります。],
    number: [(2) の 318 K で値を比べます。液体は $-80 times 18.34 approx -1467$~J/mol、気体は $-180 times 18.34 + 5.76 times 318.34 approx -1468$~J/mol で、丸めの範囲で等しくなります。固体は $-917$~J/mol で、どちらよりも高い値です。],
  )
  #pitfall[
    #slip([気体の線のずれを、$R times 300 times ln f$ で一定とする], [ずれは $R T ln f$ で、温度が高いほど大きくなります。], [沸点が $1728 \/ 100 = 17.3$~K 上の 317 K になります。交点の温度で液体と気体の $mu$ を計算し直すと、気体のほうが 100 J/mol ほど高く、等しくなりません。])
    #slip([(3) の 284 K を、$P_3 \/ 2$ での沸点とする], [液体と気体の $mu$ は等しくても、固体のほうが低いので、液体も気体も平衡では現れません。], [図1の右で、284 K の縦線の上をたどると、いちばん下にあるのは固体の線です。])
  ]
  #further[固体と気体の線が交わる条件を、$1 \/ 2$ を入れずに $f$ のまま整理すると、次の式になります。
    $ ln f = 130 / R (1 - 300 / T) $
    これは、昇華熱が $130 times 300 = 3.9 times 10^4$~J/mol で一定のときの、共存する圧力の式と同じです。]
]
