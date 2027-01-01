#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) y = e^x と、t = 1/2, 1, 2 の接線（切片 t(1 − ln t)）。(b) F/U0 = t(1 − ln t)
#let fig-a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 1.75
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.1 * sx, 0), (1.45 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 3.05 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.48 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.08 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$y = U \/ U_0$])
  for k in (-2, -1, 1) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  // 接線
  let tan(t, x0, x1, col, d) = {
    let b = t * (1 - calc.ln(t))
    line((x0 * sx, (t * x0 + b) * sy), (x1 * sx, (t * x1 + b) * sy), stroke: (paint: col, thickness: 0.9pt, dash: d))
    circle((calc.ln(t) * sx, t * sy), radius: 0.06, fill: col, stroke: none)
    circle((0, b * sy), radius: 0.075, fill: white, stroke: 1pt + col)
  }
  tan(0.5, -1.55, 1.12, c.green, "dash-dotted")
  tan(1, -0.95, 1.12, c.orange, "dashed")
  tan(2, -0.29, 1.12, c.red, "solid")
  curve(x => (x * sx, calc.exp(x) * sy), -2, 1.04, stroke: 1.5pt + c.blue)
  content((1.16 * sx, 2.854 * sy), anchor: "west", lab(fill: c.red)[$t = 2$])
  content((1.16 * sx, 2.12 * sy), anchor: "west", lab(fill: c.orange)[$t = 1$])
  content((1.16 * sx, 1.407 * sy), anchor: "west", lab(fill: c.green)[$t = 1 \/ 2$])
  content((-1.45 * sx, 0.36 * sy), anchor: "south", lab(fill: c.blue)[$y = ee^x$])
  // 切片の値（左の空いたところから線で結ぶ）
  for (yy, b, col, tx) in ((1.62, 1.0, c.orange, [1]), (1.28, 0.8466, c.green, [0.85])) {
    line((-0.62 * sx, yy * sy), (-0.06, b * sy + 0.05), stroke: (paint: col, thickness: 0.4pt))
    content((-0.64 * sx, yy * sy), anchor: "east", lab(fill: col, tx))
  }
  line((0.42 * sx, 0.3 * sy), (0.07, 0.6137 * sy - 0.05), stroke: (paint: c.red, thickness: 0.4pt))
  content((0.44 * sx, 0.28 * sy), anchor: "west", lab(fill: c.red)[0.61])
  content((-0.3 * sx, -0.75), lab[(a) $U$ と $S$])
})
#let fig-b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 2.6
  let f(t) = t * (1 - calc.ln(t))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (3.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.45 * sy), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.34 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 1.38 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$F \/ U_0$])
  for (k, tx) in ((1, [1]), (2, [2]), (3, [3])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[1])
  let dot = (paint: c.line, thickness: 0.6pt, dash: "dotted")
  line((0, sy), (sx, sy), (sx, 0), stroke: dot)
  curve(t => (t * sx, f(t) * sy), 0.004, 3, stroke: 1.5pt + c.blue)
  for (t, col, tx, dx, dy, an) in ((0.5, c.green, [0.85], 0.12, -0.05, "north-west"), (1, c.orange, [1], 0.0, 0.1, "south"), (2, c.red, [0.61], 0.12, 0.03, "south-west")) {
    circle((t * sx, f(t) * sy), radius: 0.07, fill: col, stroke: none)
    content((t * sx + dx, f(t) * sy + dy), anchor: an, lab(fill: col, tx))
  }
  content((1.5 * sx, -0.75 * sy), lab[(b) $F$ と $T$])
})

// 図2：(a) 下に凸。接点の接線（切片 F）と、別の点を通る同じ傾きの線（切片 U(S') − TS'）。(b) 上に凸
#let fig-c(convex) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (4.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 3.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$S$])
  content((0, 3.55), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$])
  let g(x) = if convex { 1.2 + 0.1 * x + 0.12 * x * x } else { 0.5 + 1.1 * x - 0.12 * x * x }
  let dg(x) = if convex { 0.1 + 0.24 * x } else { 1.1 - 0.24 * x }
  let x0 = if convex { 2.4 } else { 2.0 }
  let x1 = if convex { 0.9 } else { 3.6 }
  let m = dg(x0)
  let b0 = g(x0) - m * x0
  let b1 = g(x1) - m * x1
  line((0, b0), (4.3, b0 + 4.3 * m), stroke: 0.9pt + c.orange)
  line((0, b1), (4.3, b1 + 4.3 * m), stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  curve(x => (x, g(x)), 0.15, 4.2, stroke: 1.5pt + c.blue)
  circle((x0, g(x0)), radius: 0.075, fill: c.orange, stroke: none)
  circle((x1, g(x1)), radius: 0.075, fill: c.green, stroke: none)
  circle((0, b0), radius: 0.075, fill: white, stroke: 1pt + c.orange)
  circle((0, b1), radius: 0.075, fill: white, stroke: 1pt + c.green)
  line((x0, g(x0)), (x0, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  line((x1, g(x1)), (x1, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  content((x0, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[接点])
  content((x1, -0.12), anchor: "north", lab(size: 8pt, fill: c.green)[$S'$])
  content((-0.14, b0), anchor: "east", lab(size: 8pt, fill: c.orange)[$F$])
  content((-0.14, b1), anchor: "east", lab(size: 8pt, fill: c.green)[$U(S') - T S'$])
  content((2.0, -0.85), if convex { lab[(a) 下に凸：接点で最小] } else { lab[(b) 上に凸：接点で最大] })
})

#solution([2], level: "kihon", title: [接線の切片で、自由エネルギーを読む], aim: [$F = U - T S$ を「$U$ と $S$ のグラフの接線が縦軸を切る高さ」と読み、$F$ の最小と熱容量の符号を、同じ図で説明できること。], fuda: "33-2, 33-5", back: [第2節のヘルムホルツの自由エネルギーとルジャンドル変換、第5節の「温度と体積が一定なら $F$ が最小」])[
  #plan[温度は、$U$ と $S$ のグラフの接線の傾きです。傾きと通る点がわかれば、接線が縦軸を切る高さは計算できます。(2) では、$S$ を $T$ で表して $F = U - T S$ に入れます。(3) では、傾き $T$ の直線を、接点ではなく点 $(S', U(S'))$ を通るように引いて、縦軸を切る高さを比べます。]
  #solve[
    #strong[(1)]　点 $(S, U)$ を通る傾き $T$ の直線は、横に $S$ だけ戻ると、縦に $T S$ だけ下がります。だから、$S = 0$ の縦軸を切る高さは $U - T S = F$ です。

    $x$ と $y$ で書き直します。温度は
    $ T = (dif U) / (dif S) = U_0 / C ee^(S \/ C) $
    なので、$t = C T \/ U_0 = ee^x$ です。つまり、$t$ は $y = ee^x$ の接線の傾きで、接点は $x = ln t$、$y = t$ です。縦軸を切る高さは、$y - t x$ にこれを入れて
    $ F / U_0 = t - t ln t = t (1 - ln t) $
    です。$ln (1 \/ 2) = -0.693$、$ln 1 = 0$ なので、値は次のとおりです（図1(a) の白い丸）。
    $ t = 1 / 2 "：" quad &1 / 2 times 1.693 approx 0.85 \
      t = 1 "：" quad &1 times 1 = 1 \
      t = 2 "：" quad &2 times 0.307 approx 0.61 $
    #zu([1], grid(columns: 2, column-gutter: 10pt, align: bottom, fig-a, fig-b), [(a) $y = ee^x$ と3本の接線。白い丸が、縦軸を切る高さ $F \/ U_0$。(b) その高さを、傾き $t$ の関数として描いたもの。同じ色の点が対応する。])
    #kotae[縦軸を切る高さは $U - T S = F$。$F \/ U_0 = t (1 - ln t)$ で、\ $t = 1 \/ 2$、$1$、$2$ のとき、0.85、1、0.61。]

    #strong[(2)]　(1) の式に $t = C T \/ U_0$ を戻すと、$F$ は $T$ の関数になります。
    $ F = C T (1 - ln (C T) / U_0) $
    $T$ で微分します。積の微分で、かっこの中の導関数は $-1 \/ T$ なので
    $ (dif F) / (dif T) = C (1 - ln (C T) / U_0) - C = -C ln (C T) / U_0 $
    です。$ln (C T \/ U_0) = ln t = S \/ C$ なので、右辺は $-S$ です。

    グラフは、$t = 1$（$S = 0$）で傾きが0になり、そこで最大の1です（図1(b)）。$t < 1$ では $S < 0$ なので上がり、$t > 1$ では $S > 0$ なので下がります。右の端の $t = 3$ では、$F \/ U_0 = 3 times (1 - 1.099) approx -0.30$ です。もう1回微分して、曲がり方を調べます。
    $ (dif^2 U) / (dif S^2) = U_0 / C^2 ee^(S \/ C) > 0, quad (dif^2 F) / (dif T^2) = -C / T < 0 $
    $U$ と $S$ のグラフは下に凸、$F$ と $T$ のグラフは上に凸です。
    #kotae[$F = C T (1 - ln (C T \/ U_0))$、傾きは $-C ln (C T \/ U_0) = -S$。\ $U$ と $S$ のグラフは下に凸、$F$ と $T$ のグラフは上に凸。]

    #strong[(3)]　(1) と同じ考え方で、点 $(S', U(S'))$ を通る傾き $T$ の直線が、縦軸を切る高さが $U(S') - T S'$ です。接点を通る直線（接線）と平行です。

    グラフが下に凸なら、曲線は、接点のほかでは接線より上にあります。だから、別の点を通る平行な線は、接線より上を通り、縦軸を切る高さも $F$ より高くなります（図2(a)）。つまり、$U(S') - T S'$ は接点で最小で、その値が $F$ です。接点は、物体の温度が熱源の温度 $T$ と等しい状態です。物体の状態がそこからずれても、$U - T S$ が減る向き、つまり接点へ戻る向きに変わります。

    #zu([2], grid(columns: 2, column-gutter: 14pt, align: bottom, fig-c(true), fig-c(false)), [熱源の温度 $T$ を傾きとする平行な2本の線（橙は接線、緑は点 $S'$ を通る線）。(a) 曲線が下に凸なら、縦軸を切る高さは接線がいちばん低い。(b) 上に凸なら、接線がいちばん高い（模式図）。])

    上に凸なら、曲線は接線より下にあります。接点での $U - T S$ は最大です（図2(b)）。少しでもずれると、$U - T S$ が減る向き、つまり接点から離れる向きに変わり続けます。温度は熱源と等しくても、平衡になりません。$S$ が増えると傾き $T$ が減るので、これは熱容量が負の場合です。
    #kotae[点 $(S', U(S'))$ を通る傾き $T$ の直線が、縦軸を切る高さ。\ 下に凸なら、接点で最小の $F$。上に凸（熱容量が負）なら最大で、平衡にならない。]
  ]
  #verify(
    limit: [$T$ を0に近づけると、$t ln t$ は0に近づくので、$F$ は0に近づきます。$U = C T$ も0に近づき、$F = U - T S$ が $U$ に近づくことと合います。],
    number: [$t = 2$ の両どなりの値から、(2) の傾きを確かめます。$ln 1.9 = 0.642$ と $ln 2.1 = 0.742$ を使うと、$F \/ U_0$ は、$t = 1.9$ で 0.680、$t = 2.1$ で 0.542 です。差を 0.2 で割ると $-0.69$ で、$-ln 2 = -0.693$ と合います。],
  )
  #pitfall[
    #slip([切片を、グラフの左端（$x = -2$）の縦線で読む], [$F = U - T S$ は、$S = 0$ まで戻ったときの高さです。$x = 0$ でない縦線では、戻る幅が違います。], [$t = 2$ の接線は、$x = -2$ では $2 + 2 times (-2.693) approx -3.4$ の高さです。(1) の式の値 0.61 と合いません。])
    #slip([$F$ と $T$ のグラフも、下に凸に描く], [$F$ は、ルジャンドル変換 $T S - U$ の符号を変えたものです。符号を変えると、凸の向きも変わります。], [$t = 1 \/ 2$、1、2 の値 0.85、1、0.61 を点で打つと、真ん中がいちばん高くなります。])
  ]
  #further[$t = ee approx 2.72$ で $F$ は0になり、それより温度が高いと負になります。$F$ が0になる温度に特別な意味はありません。$S$ の0の置き方を変えると、縦軸の位置が動いて、切片も変わるからです。]
]
