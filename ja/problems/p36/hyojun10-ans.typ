#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：θ のグラフ。横軸 u = ln(P/P_1/2)、θ = (s/√q + s²)/(1 + 2s/√q + s²)、s = e^u
#let fig-theta = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th(u, q) = { let s = calc.exp(u); let r = s / calc.sqrt(q); (r + s * s) / (1 + 2 * r + s * s) }
  let (sx, sy) = (1.25, 3.4)
  let st = (paint: c.sub, thickness: 0.5pt)
  let (ua, ub) = (calc.ln(4.0 / 7.2), calc.ln(13 / 7.2))
  // 4.0 kPa と 13 kPa
  for (u, l) in ((ua, [4.0 kPa]), (ub, [13 kPa])) {
    line((u * sx, 0), (u * sx, 1.06 * sy), stroke: (paint: c.green, thickness: 0.7pt, dash: "dotted"))
    content((u * sx, 1.08 * sy), anchor: "south", lab(size: 8pt, fill: c.green, l))
  }
  line((-3.3 * sx, 0), (3.45 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-3.3 * sx, 0), (-3.3 * sx, 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.45 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$ln (P \/ P_(1 \/ 2))$])
  content((-3.3 * sx, 1.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$theta$])
  for u in range(-3, 4) {
    line((u * sx, 0), (u * sx, -0.08), stroke: st)
    content((u * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#u$])
  }
  for (v, l) in ((0, $0$), (0.5, $0.5$), (1, $1$)) {
    line((-3.3 * sx, v * sy), (-3.3 * sx - 0.08, v * sy), stroke: st)
    content((-3.3 * sx - 0.14, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
    if v > 0 { line((-3.3 * sx, v * sy), (3.2 * sx, v * sy), stroke: (paint: c.line, thickness: 0.4pt)) }
  }
  curve(u => (u * sx, th(u, 1) * sy), -3.2, 3.2, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  curve(u => (u * sx, th(u, 100) * sy), -3.2, 3.2, stroke: 1.3pt + c.orange)
  circle((0, 0.5 * sy), radius: 0.07, fill: c.ink, stroke: none)
  content((-1.75 * sx, 0.29 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$q = 1$])
  content((-0.40 * sx, 0.17 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$q = 100$])
})

#solution([10], level: "hyojun", title: [2つ並ぶと、強くつく席], aim: [席どうしが影響し合うときの大分配関数を、微視状態を並べて作ること。曲線の急さ（応答）と、ついた数のゆらぎが、同じ量で決まることを確かめること。], fuda: "36-4, 36-9", back: [第9節の大分配関数と表面の席、第4節のゆらぎと応答の関係])[
  #plan[
    席が2つしかないので、運び手の微視状態は4つだけです。すべて書き出して、グランドカノニカル分布の重み $ee^(-beta (E - mu N))$ をつけます。席どうしが影響し合うので、「席1つの分のかけ算」は使えません。

    割合も分散も、書き出した確率から求められます。$ln P$ で微分することは、$beta mu$ で微分することと同じ、という点が、(2) と (3) をつなぐ鍵です。
  ]
  #solve[
    #strong[(1)]　微視状態は、次の4つです。
    - 空（$N = 0$、$E = 0$）：重みは1。
    - どちらか一方の席だけに1個（$N = 1$、$E = -epsilon_0$）：重みは $ee^(beta (epsilon_0 + mu)) = y$ で、席の選び方が2通りあるので、合わせて $2 y$。
    - 両方の席（$N = 2$、$E = -2 epsilon_0 - J$）：重みは $ee^(beta (2 epsilon_0 + J + 2 mu)) = q y^2$。
    足し合わせると
    $ Xi = 1 + 2 y + q y^2 $
    です。ついた数の平均は $chevron.l N chevron.r = (1 times 2 y + 2 times q y^2) \/ Xi$ なので
    $ theta = (chevron.l N chevron.r) / 2 = (y + q y^2) / (1 + 2 y + q y^2) $
    です。$theta = 1 \/ 2$ とおき、分母を払うと $2 y + 2 q y^2 = 1 + 2 y + q y^2$ で、$q y^2 = 1$ が残ります。
    #kotae[$Xi = 1 + 2 y + q y^2$、$theta = (y + q y^2) \/ (1 + 2 y + q y^2)$。半分埋まるのは $y = 1 \/ sqrt(q)$。]

    #strong[(2)]　$y$ は圧力に比例し、$P = P_(1 \/ 2)$ で $1 \/ sqrt(q)$ なので、$s = P \/ P_(1 \/ 2)$ とおくと $y = s \/ sqrt(q)$ です。(1) の式に入れると
    $ theta = (s \/ sqrt(q) + s^2) / (1 + 2 s \/ sqrt(q) + s^2) $
    です。$q = 1$ では、分母が $(1 + s)^2$ になるので、$theta = s \/ (1 + s)$ と、席が互いに関係しないときの形です。$q = 100$ では $sqrt(q) = 10$ です。いくつかの点を計算すると、次のようになります。
    #align(center, {
      set text(size: 9pt)
      set par(justify: false)
      table(
        columns: (auto,) + (1.5cm,) * 5,
        stroke: 0.5pt + c.line,
        inset: (x: 5pt, y: 4.5pt),
        align: center + horizon,
        fill: (x, _) => if x == 0 { c.gray-l } else { none },
        [$ln s$], [$-2$], [$-1$], [$0$], [$1$], [$2$],
        [$q = 1$ の $theta$], [0.12], [0.27], [0.50], [0.73], [0.88],
        [$q = 100$ の $theta$], [0.03], [0.14], [0.50], [0.86], [0.97],
      )
    })
    これをなめらかにつなぐと、図1になります。

    傾きは、$upright(d) s \/ upright(d) (ln s) = s$ に注意して、$theta$ の式を商の微分で微分し、$s = 1$ を入れます。分子を $f = s \/ sqrt(q) + s^2$、分母を $g = 1 + 2 s \/ sqrt(q) + s^2$ とすると、$s = 1$ では $f = 1 + 1 \/ sqrt(q)$、$g = 2 f$、$f' = 2 + 1 \/ sqrt(q)$、$g' = 2 + 2 \/ sqrt(q) = 2 f$ なので
    $ (dif theta) / (dif (ln s)) = (f' g - f g') / g^2 = (2 f f' - 2 f^2) / (4 f^2) = (f' - f) / (2 f) = 1 / (2 (1 + 1 \/ sqrt(q))) = 1 / 2 times sqrt(q) / (1 + sqrt(q)) $
    です。$q = 1$ で $1 \/ 4$、$q = 100$ で約 0.45、$q$ を限りなく大きくすると $1 \/ 2$ です。
    #zu([1], fig-theta, [席の埋まる割合。破線は $q = 1$、実線は $q = 100$。半分埋まる圧力をそろえてある。点線は (4) の2つの圧力。])
    #kotae[グラフは図1。$P = P_(1 \/ 2)$ での傾きは $(1 \/ 2) sqrt(q) \/ (1 + sqrt(q))$ で、$q = 1$ で 0.25、$q = 100$ で約 0.45。]

    #strong[(3)]　グランドカノニカル分布では、粒子の数の分散は $sigma_N^2 = k_upright(B) T thin partial chevron.l N chevron.r \/ partial mu$ です。温度を止めると、$ee^(beta mu)$ が $P$ に比例するので、$ln P = beta mu + ("定数")$ です。$ln P$ で微分することは、$beta mu$ で微分することと同じなので
    $ (dif theta) / (dif (ln P)) = 1 / 2 (partial chevron.l N chevron.r) / (partial (beta mu)) = 1 / 2 k_upright(B) T (partial chevron.l N chevron.r) / (partial mu) = 1 / 2 sigma_N^2 $
    です。圧力を変えたときの応答が、圧力を変えないときのゆらぎで決まっています。

    $P = P_(1 \/ 2)$ では、重みは、空が1、1個が $2 \/ sqrt(q)$、2個が $q y^2 = 1$ です。
    - $q = 1$：重みは $1 : 2 : 1$ なので、確率は 0.25、0.50、0.25。
    - $q = 100$：重みは $1 : 0.2 : 1$ なので、確率は約 0.45、0.09、0.45。
    平均はどちらも1個ですが、中身が違います。$q = 100$ では、1個だけついた状態がめったになく、空か満員かのどちらかです。そのため、平均の1個からのずれが大きく、分散は 0.50 から 0.91 に増えます。

    満員になると余分にエネルギーが下がるので、圧力が少し上がるだけで、空の運び手がまとまって満員に変わります。応答が大きいことと、ゆらぎが大きいことは、同じことの2つの現れです。
    #kotae[傾きは $sigma_N^2 \/ 2$。0、1、2個の確率は、$q = 1$ で 0.25、0.50、0.25、\ $q = 100$ で約 0.45、0.09、0.45。「空か満員か」になるほど、ゆらぎも応答も大きい。]

    #strong[(4)]　積むところでは $s = 13 \/ 7.2 approx 1.81$、降ろすところでは $s = 4.0 \/ 7.2 approx 0.556$ です。(2) の式に入れると
    - $q = 1$：0.64 から 0.36 へ下がり、差は約 0.29。
    - $q = 100$：0.74 から 0.26 へ下がり、差は約 0.49。
    - $q -> infinity$：$theta = s^2 \/ (1 + s^2)$ となるので、0.77 から 0.24 へ下がり、差は約 0.53。
    です（差は、丸める前の値から計算しました）。

    $q = 100$ の運び手は、同じ2つの圧力のあいだを行き来して、$q = 1$ の約1.7倍の分子を降ろせます。並ぶと強くつくおかげで、積むところでは割合が 0.64 から 0.74 に上がり、降ろすところでは、まとめて離れて 0.36 から 0.26 に下がるからです。ただし、席が2つだけなら、どんなに強くしても、差は 0.53 までです。
    #kotae[降ろせる割合は、$q = 1$ で約 0.29、$q = 100$ で約 0.49、$q -> infinity$ で約 0.53。\ 曲線が急になるので、同じ圧力の差で、より多く積んで、より多く降ろせる。]
  ]
  #verify(
    unit: [$y$ と $q$ は指数関数の値なので、単位がありません。$theta$ も $ln (P \/ P_(1 \/ 2))$ も、単位のない数です。],
    limit: [$q = 1$ では $Xi = (1 + y)^2$ で、互いに影響しない席2つ分の積になります。圧力が低い $y -> 0$ では、$q$ によらず $theta approx y$ です。1個めがつくときは、まだ隣がいないからです。],
    number: [$q = 100$ は、体温の 310 K では $J = k_upright(B) T ln 100 approx 0.12$~eV にあたります。$k_upright(B) T$ の5倍足らずのエネルギーで、曲線の形がはっきり変わります。],
  )
  #pitfall[
    #slip([1個だけついた状態の重みを $2 y$ でなく $y$ とする], [左の席につくか、右の席につくかは、別の微視状態です。], [$q = 1$ で $Xi = 1 + y + y^2$ となり、互いに影響しない席2つ分の $(1 + y)^2$ と合いません。])
    #slip([(4) で、$P_0$ を変えずに、$q$ だけを100にする], [並ぶと強くつく分、半分埋まる圧力は $P_0 \/ 10$ に下がります。(2) のように、半分の圧力をそろえてくらべます。], [$P_0 = 7.2$~kPa のままだと、降ろす 4.0 kPa でも $theta approx 0.95$ で、ほとんど降ろせません。])
  ]
  #further[
    席が面の上に限りなくたくさん並び、となりどうしが引き合うと、曲線はもっと急になります。温度が低いと、ある圧力で、ほとんど空からほとんど満員へ、とんで変わるようにもなります。たくさんの相手を平均で置きかえる方法で、このことを調べられます（第37巻第5節「平均場近似」）。
  ]
]
