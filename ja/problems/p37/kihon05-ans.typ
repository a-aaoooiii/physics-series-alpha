#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) T/T_c = m/artanh m（自発磁化）。点は m = 0.5、0.8、0.9。
//      (b) h/(zJ) = (T/T_c) artanh m − m。T = 1.25T_c（青）、T_c（緑の破線）、0.75T_c（橙。|m| < 1/2 は点線）。赤い矢印が平衡でのとび。
#let artanh(m) = 0.5 * calc.ln((1 + m) / (1 - m))
#let fig-k05a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a)
  let (ax, ay) = (3.3, 3.2)
  let st = (paint: c.sub, thickness: 0.5pt)
  xy-axes(x0: 0, x1: 1, y0: 0, y1: 1, sx: ax, sy: ay, xt: (0.5, 1), yt: (0.5, 1), xl: [$T \/ T_upright(c)$], yl: [(a) $m$])
  content((-0.12, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  line((0, ay), ..range(0, 100).map(i => { let m = 0.99999 - 0.98 * i / 99; (m / artanh(m) * ax, m * ay) }), (ax, 0), stroke: 1.3pt + c.blue)
  line((ax, 0), (1.1 * ax, 0), stroke: 1.3pt + c.blue)
  for (m, t) in ((0.5, [$0.91$]), (0.8, [$0.73$]), (0.9, [$0.61$])) {
    let x = m / artanh(m) * ax
    circle((x, m * ay), radius: 0.06, fill: c.blue, stroke: none)
    content((x - 0.1, m * ay - 0.04), anchor: "north-east", lab(size: 8pt, fill: c.blue, t))
  }
  // (b)
  let (ox, oy, bx, by) = (8.0, 1.6, 2.35, 4.0)
  line((ox - 2.6, oy), (ox + 2.65, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 1.85), (ox, oy + 1.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 2.71, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$m$])
  content((ox, oy + 2.0), anchor: "south", lab(size: 8pt, fill: c.sub)[(b) $h \/ (z J)$])
  for (k, t) in ((-1, [$-1$]), (-0.5, [$-0.5$]), (0.5, [$0.5$]), (1, [$1$])) {
    line((ox + k * bx, oy - 0.06), (ox + k * bx, oy + 0.06), stroke: st)
  }
  content((ox + bx, oy - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
  content((ox - bx, oy - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$-1$])
  for (k, t) in ((0.3, [$0.3$]), (-0.3, [$-0.3$])) {
    line((ox - 0.06, oy + k * by), (ox + 0.06, oy + k * by), stroke: st)
    content((if k > 0 { ox - 0.12 } else { ox + 0.12 }, oy + k * by), anchor: if k > 0 { "east" } else { "west" }, lab(size: 8pt, fill: c.sub, t))
  }
  let hh(m, t) = t * artanh(m) - m
  let draw-h(t, m0, m1, stroke) = line(..range(0, 81).map(i => { let m = m0 + (m1 - m0) * i / 80; (ox + m * bx, oy + hh(m, t) * by) }), stroke: stroke)
  draw-h(1.25, -0.725, 0.725, 1.2pt + c.blue)
  draw-h(1.0, -0.855, 0.855, (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  draw-h(0.75, 0.5, 0.955, 1.4pt + c.orange)
  draw-h(0.75, -0.955, -0.5, 1.4pt + c.orange)
  draw-h(0.75, -0.5, 0.5, (paint: c.orange, thickness: 1.2pt, dash: "dotted"))
  for s in (1, -1) {
    circle((ox + s * 0.5 * bx, oy - s * 0.088 * by), radius: 0.06, fill: c.orange, stroke: none)
  }
  arr((ox - 0.776 * bx, oy), (ox + 0.74 * bx, oy), color: c.red, w: 1.1pt, s: 0.5)
  circle((ox - 0.776 * bx, oy), radius: 0.055, fill: c.red, stroke: none)
  circle((ox + 0.776 * bx, oy), radius: 0.055, fill: c.red, stroke: none)
  content((ox + 0.64 * bx, oy + 0.37 * by), anchor: "east", lab(size: 8pt, fill: c.blue)[$1.25 T_upright(c)$])
  content((ox - 0.86 * bx, oy - 0.44 * by), anchor: "north", lab(size: 8pt, fill: c.green)[$T_upright(c)$])
  content((ox - 0.98 * bx, oy - 0.3 * by), anchor: "east", lab(size: 8pt, fill: c.orange)[$0.75 T_upright(c)$])
})

#solution([5], level: "kihon", title: [解けない式を、逆から読む], aim: [解けない自己無撞着方程式を、$m$ から $T$ と $h$ を読む式に直して正確なグラフを描き、磁場による1次転移と、実現しない部分を読み取ること。], fuda: "37-5, 37-6, 37-8, 33-8", back: [第5節の自己無撞着方程式、第6節の $m$ を決めたときの自由エネルギー、第8節の磁場で起こる1次転移、第33巻の等温線の不安定な部分])[
  #plan[両辺の $op("artanh")$ をとると、右辺の $tanh$ が外れて、$T$ と $h$ が1次式の中に出てきます。$m$ を横軸の側に回せば、くり返し計算なしでグラフが描けます。(3) では、グラフの傾き $dif h \/ upright(d) m$ が、$m$ を決めたときの自由エネルギーの曲がり方と同じものであることに注目します。]
  #solve[
    #strong[(1)]　$h = 0$ とし、$z J = k_upright(B) T_upright(c)$ を使うと、$m = tanh (m T_upright(c) \/ T)$ です。両辺の $op("artanh")$ をとると $op("artanh") m = m T_upright(c) \/ T$ なので
    $ T / T_upright(c) = m / (op("artanh") m) $
    です。$m = 0.5$、$0.8$、$0.9$ では、$(1 + m) \/ (1 - m)$ が3、9、19 になります。$ln 9 = 2 ln 3$ なので、$op("artanh") m$ は、順に $1.099 \/ 2 = 0.5495$、$1.099$、$2.944 \/ 2 = 1.472$ です。
    $ 0.5 / 0.5495 approx 0.91, quad 0.8 / 1.099 approx 0.73, quad 0.9 / 1.472 approx 0.61 $

    端も調べます。$m -> 0$ では $op("artanh") m approx m$ なので $T \/ T_upright(c) -> 1$、$m -> 1$ では $op("artanh") m -> infinity$ なので $T \/ T_upright(c) -> 0$ です。これらの点をなめらかに結ぶと、図1 (a) になります。
    #kotae[$T \/ T_upright(c) = m \/ op("artanh") m$。$m = 0.5$、$0.8$、$0.9$ で $0.91$、$0.73$、$0.61$（図1 (a)）。]

    #strong[(2)]　同じように両辺の $op("artanh")$ をとると $k_upright(B) T op("artanh") m = z J m + h$ です。$z J = k_upright(B) T_upright(c)$ で割って、$h$ について解くと
    $ h / (z J) = T / T_upright(c) op("artanh") m - m $
    です。$m$ の符号を変えると $h$ の符号も変わるので、グラフは原点について対称です。$m = 0.5$ と $0.8$ での値は、次のとおりです。
    #align(center, table(columns: (auto, auto, auto, auto), align: center, inset: (x: 8pt, y: 3.5pt), stroke: 0.5pt + c.sub,
      [], [$1.25 T_upright(c)$], [$T_upright(c)$], [$0.75 T_upright(c)$],
      [$m = 0.5$], [0.19], [0.05], [$-0.088$],
      [$m = 0.8$], [0.57], [0.30], [0.024],
    ))

    傾きを求めます。$op("artanh") m$ を $ln (1 + m)$ と $ln (1 - m)$ の差の半分とみて微分すると
    $ (dif) / (dif m) op("artanh") m = 1 / 2 (1 / (1 + m) + 1 / (1 - m)) = 1 / (1 - m^2) $
    です。したがって、グラフの傾きは次のようになります。
    $ (dif) / (dif m) (h / (z J)) = T / T_upright(c) dot 1 / (1 - m^2) - 1 $
    これが0になるのは $m^2 = 1 - T \/ T_upright(c)$ のときで、$T = 0.75 T_upright(c)$ なら $m = plus.minus 1 \/ 2$ です。$m = 1 \/ 2$ では $0.75 times 0.5495 - 0.5 = -0.088$、$m = -1 \/ 2$ ではその逆です。グラフは図1 (b) です。
    #kotae[$h \/ (z J) = (T \/ T_upright(c)) op("artanh") m - m$（図1 (b)）。\ $0.75 T_upright(c)$ で傾きが0になるのは $m = plus.minus 1 \/ 2$ で、$h \/ (z J) = minus.plus 0.088$（複号同順）。]

    #strong[(3)]　磁化を $m$ に決めたときの、1つあたりの自由エネルギーは
    $ f(m) = -(z J) / 2 m^2 - k_upright(B) T s((1 + m) / 2) - h m $
    です（$s(x) = -x ln x - (1 - x) ln (1 - x)$）。$s'(x) = ln ((1 - x) \/ x)$ から
    $ f'(m) = k_upright(B) T op("artanh") m - z J m - h $
    で、$f'(m) = 0$ が、いま解いている式そのものです。もう1回微分した $f''(m)$ は、(2) で求めた傾きに $z J$ をかけたもの、つまりグラフの傾き $dif h \/ upright(d) m$ です。

    だから、$m$ が増えると $h$ が減る部分（$abs(m) < 1 \/ 2$）では $f'' < 0$ で、そこは自由エネルギーの谷ではなく、山の頂上です。少しでもずれると、両側の谷のどちらかへ離れていくので、この状態は実現しません。

    平衡で実現するのは、いちばん低い谷です。$h < 0$ では $m < 0$ の谷が、$h > 0$ では $m > 0$ の谷が低く、$h = 0$ で高さが入れかわります。$h = 0$ の谷の位置は、(1) のグラフで $T \/ T_upright(c) = 0.75$ のところを読むと、$m approx plus.minus 0.78$ です。そこで、$h$ を負から正へ増やすと、$h = 0$ で $m$ が約 $-0.78$ から約 $+0.78$ へとびます（図1 (b) の赤い矢印）。

    ファン・デル・ワールスの等温線では、$h$ に圧力 $P$、$m$ に密度が当たります。くねりの中の、体積が増えると圧力も増える部分（密度が増えると圧力が減る部分）が、$abs(m) < 1 \/ 2$ に当たります。ここも安定性の条件 $(partial P \/ partial V)_T < 0$ を満たさず、実現しません。代わりに、決まった圧力で、気体から液体へ密度がとびます。
    #kotae[この部分は $f(m)$ の山の頂上なので、実現しない。$h = 0$ で $m$ が約 $-0.78$ から約 $+0.78$ へとぶ。\ $h$ は圧力、$m$ は密度、この部分は、等温線の $(partial P \/ partial V)_T > 0$ の部分に当たる。]
  ]
  #zu([1], fig-k05a, [(a) 平均場近似の自発磁化。(b) 磁化 $m$ と磁場の関係。青は $1.25 T_upright(c)$、緑の破線は $T_upright(c)$、橙は $0.75 T_upright(c)$。橙の点線は実現しない部分、赤い矢印は平衡でのとび。])
  #verify(
    limit: [$m$ が小さいと $op("artanh") m approx m + m^3 \/ 3$ なので、(1) は $T \/ T_upright(c) approx 1 - m^2 \/ 3$、つまり $m^2 approx 3 (T_upright(c) - T) \/ T_upright(c)$ です。$T_upright(c)$ のすぐ下の自発磁化の式に戻ります。],
    number: [(1) の点を、もとの式に入れて確かめます。$m = 0.8$、$T = 0.728 T_upright(c)$ では、$tanh (0.8 \/ 0.728) = tanh 1.099 = (9 - 1) \/ (9 + 1) = 0.8$ で、もとに戻ります。],
  )
  #pitfall[
    #slip([傾きが0になる $m = plus.minus 1 \/ 2$ を、$0.75 T_upright(c)$ の自発磁化と答える], [自発磁化は、磁場が0のときの谷の位置です。$m = plus.minus 1 \/ 2$ では $h$ が0ではなく、谷が消える限界を表しています。], [$m = 1 \/ 2$ を (1) の式に入れると、$h = 0$ になる温度は $0.75 T_upright(c)$ ではなく $0.91 T_upright(c)$ です。])
    #slip([$h$ を増やすと、いつも $h = 0.088 z J$ になってからとぶと考える], [$0.088 z J$ は、もとの谷がなくなる磁場です。平衡では、谷の高さが入れかわる $h = 0$ でとびます。], [$m = -0.78$ の状態に $h > 0$ がかかっているあいだ、$f$ は反対側の谷のほうが低くなっています。いちばん低い谷にいないので、平衡ではありません。])
  ]
  #further[もとの谷に取り残された状態は、$h$ が0をこえても、$0.088 z J$ までは続くことがあります。これが、磁石のヒステリシスです。(b) の曲線が原点について対称なので、$h = 0$ の横線は、くねりを面積の等しい2つの部分に分けています。ファン・デル・ワールスの等温線で、共存する圧力を決める等面積則と同じ形です。]
]
