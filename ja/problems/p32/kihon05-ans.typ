#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1・図2・図3 の軸。横 S（幅 1.0 J/K を 2.0 cm）、縦 T（300 K を 1.1 cm）
#let ts-axes(ox) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 0.2, 0), (ox + 3.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.2), (ox, 2.85), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 3.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$S$])
  content((ox, 2.9), anchor: "south", lab(size: 8pt, fill: c.sub)[$T$])
  for (y, t) in ((1.1, [300]), (2.2, [600])) {
    line((ox - 0.06, y), (ox + 0.06, y), stroke: st)
    content((ox - 0.12, y), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
}
#let s1 = 0.6
#let s2 = 2.6
// 矢印つきの辺（まん中に矢じり）
#let edge(a, b, col) = {
  import cetz.draw: *
  line(a, b, stroke: 1.3pt + col)
  let m = (a.at(0) + 0.58 * (b.at(0) - a.at(0)), a.at(1) + 0.58 * (b.at(1) - a.at(1)))
  arr(a, m, color: col, w: 1.3pt, s: 0.5)
}
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (1) カルノー
  let o = 0
  rect((o + s1, 0), (o + s2, 1.1), fill: c.gray-l, stroke: none)
  rect((o + s1, 1.1), (o + s2, 2.2), fill: c.orange-l, stroke: none)
  ts-axes(o)
  edge((o + s1, 2.2), (o + s2, 2.2), c.red)
  edge((o + s2, 2.2), (o + s2, 1.1), c.ink)
  edge((o + s2, 1.1), (o + s1, 1.1), c.blue)
  edge((o + s1, 1.1), (o + s1, 2.2), c.ink)
  content((o + 1.6, 1.65), lab[$W' = 300$])
  content((o + 1.6, 0.55), lab[$Q_"L" = 300$])
  content((o + 1.6, -0.25), anchor: "north", lab(size: 8.5pt)[(1) カルノーサイクル])
  // (あ)
  let o = 5.0
  rect((o + s1, 0), (o + s2, 1.1), fill: c.gray-l, stroke: none)
  line((o + s1, 1.1), (o + s2, 2.2), (o + s2, 1.1), close: true, fill: c.orange-l, stroke: none)
  ts-axes(o)
  edge((o + s1, 1.1), (o + s2, 2.2), c.red)
  edge((o + s2, 2.2), (o + s2, 1.1), c.ink)
  edge((o + s2, 1.1), (o + s1, 1.1), c.blue)
  content((o + 1.95, 1.4), lab[150])
  content((o + 1.6, 0.55), lab[$Q_"L" = 300$])
  content((o + 1.6, -0.25), anchor: "north", lab(size: 8.5pt)[(2)(あ)])
  // (い)
  let o = 10.0
  line((o + s1, 0), (o + s1, 1.1), (o + s2, 2.2), (o + s2, 0), close: true, fill: c.gray-l, stroke: none)
  line((o + s1, 1.1), (o + s1, 2.2), (o + s2, 2.2), close: true, fill: c.orange-l, stroke: none)
  ts-axes(o)
  edge((o + s1, 1.1), (o + s1, 2.2), c.ink)
  edge((o + s1, 2.2), (o + s2, 2.2), c.red)
  edge((o + s2, 2.2), (o + s1, 1.1), c.blue)
  content((o + 1.2, 1.88), lab[150])
  content((o + 1.75, 0.75), lab[$Q_"L" = 450$])
  content((o + 1.6, -0.25), anchor: "north", lab(size: 8.5pt)[(2)(い)])
})

// 図2：行きと帰りの線が1本ずつのサイクル。上の線は T_max の横線の下、下の線は T_min の横線の上
#let fig-k05b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let up(x) = 2.1 + 1.05 * calc.sin((x - 1.0) / 3.6 * 180deg) + 0.12 * (x - 1.0) / 3.6
  let lo(x) = 2.1 - 1.1 * calc.sin((x - 1.0) / 3.6 * 180deg) + 0.12 * (x - 1.0) / 3.6
  let st = (paint: c.sub, thickness: 0.5pt)
  let pts-up = range(61).map(i => { let x = 1.0 + 3.6 * i / 60; (x, up(x)) })
  let pts-lo = range(61).map(i => { let x = 1.0 + 3.6 * (60 - i) / 60; (x, lo(x)) })
  line(..pts-up, ..pts-lo, close: true, fill: c.orange-l, stroke: none)
  line((-0.2, 0), (5.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 3.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$S$])
  content((0, 3.95), anchor: "south", lab(size: 8pt, fill: c.sub)[$T$])
  for (y, t) in ((3.4, [$T_"max"$]), (0.85, [$T_"min"$])) {
    line((0, y), (5.1, y), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    content((-0.1, y), anchor: "east", lab(size: 8.5pt, t))
  }
  for (x, t) in ((1.0, [$S_1$]), (4.6, [$S_2$])) {
    line((x, 0), (x, 3.4), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
    content((x, -0.12), anchor: "north", lab(size: 8.5pt, t))
  }
  line(..pts-up, stroke: 1.3pt + c.red)
  line(..pts-lo, stroke: 1.3pt + c.blue)
  arr((2.5, up(2.5)), (2.75, up(2.75)), color: c.red, w: 1.3pt, s: 0.5)
  arr((3.0, lo(3.0)), (2.75, lo(2.75)), color: c.blue, w: 1.3pt, s: 0.5)
  content((2.8, 2.72), lab(fill: c.red)[行き])
  content((2.8, 1.48), lab(fill: c.blue)[帰り])
})

#solution([5], level: "kihon", title: [$T$ と $S$ の平面に、サイクルを描く], aim: [可逆な過程の熱を、$T$ と $S$ の平面の面積として読み、効率の大小と上限を図で説明すること。], fuda: "32-5, 32-8", back: [第5節の熱効率とカルノーサイクル、第8節のエントロピーの定義 $dif S = upright(d)' Q_"rev" \/ T$])[
  #plan[入る熱が $T dif S$ なので、線と横軸のあいだの面積が熱になります。右へ進む部分（$S$ が増える）で熱を受け取り、左へ進む部分で熱を出します。真下や真上へ進む部分は $dif S = 0$ で、熱の出入りがない断熱過程です。(3) では、行きの線の下の面積を大きいほうから、帰りの線の下の面積を小さいほうから、長方形でおさえます。]
  #solve[
    #strong[(1)]　等温過程は横線、可逆な断熱過程は $S$ が変わらないので縦線です。1周は長方形になります（図1の左）。

    上の辺では右へ進むので、熱を受け取ります。下の辺では左へ進むので、熱を出します。どちらも、辺と横軸のあいだの面積です。$S$ が変わる幅は 1.0 J/K なので、次の値になります。
    $ Q_"H" = 600 times 1.0 "J" = 600 "J", quad Q_"L" = 300 times 1.0 "J" = 300 "J" $
    仕事 $W' = Q_"H" - Q_"L" = 300$~J は、2つの面積の差、つまり、長方形の中の面積です。
    #kotae[$Q_"H" = 600$~J（上の辺から横軸まで）、$Q_"L" = 300$~J（下の辺から横軸まで）、\ $W' = 300$~J（囲まれた面積）。]
    #zu([1], fig-k05, [3つのサイクル。縦軸は K、面積の数字は J。橙の部分が仕事 $W'$、灰色の部分が出す熱 $Q_"L"$、2つを合わせたものが受け取る熱 $Q_"H"$。])

    #strong[(2)]　(あ) で熱を受け取るのは、斜めの辺です。その下は、高さが 300 K から 600 K まで変わる台形で、面積は高さの平均 450 K を使って $450 times 1.0 "J" = 450$~J です。出す熱は 300 K の横線の下の 300 J なので、$W' = 150$~J で、効率は $150 \/ 450 = 1 \/ 3$ です。

    (い) で熱を受け取るのは、600 K の横線で、$Q_"H" = 600$~J です。出す熱は、斜めの辺の下の台形の 450 J です。$W' = 150$~J で、効率は $150 \/ 600 = 1 \/ 4$ です。

    囲まれた三角形の面積はどちらも同じなので、仕事は同じです。違うのは、同じ仕事のために受け取る熱です。(あ) では、熱を平均 450 K で受け取り、すべてをいちばん低い 300 K で捨てます。(い) では、すべてをいちばん高い 600 K で受け取りますが、捨てるときの温度が平均 450 K と高く、捨てる熱が多くなります。捨てる熱と受け取る熱の比は、(あ) では $300 \/ 450 = 2 \/ 3$、(い) では $450 \/ 600 = 3 \/ 4$ です。
    #kotae[(あ) $Q_"H" = 450$~J、$Q_"L" = 300$~J、$W' = 150$~J、$eta = 1 \/ 3$。\ (い) $Q_"H" = 600$~J、$Q_"L" = 450$~J、$W' = 150$~J、$eta = 1 \/ 4$。\ (い) は熱を捨てる温度が高く、同じ仕事のために多くの熱を受け取って捨てるから。]

    #strong[(3)]　$S$ のいちばん小さい値を $S_1$、いちばん大きい値を $S_2$ とします。行きの線は $S_1$ から $S_2$ へ、帰りの線は $S_2$ から $S_1$ へ進みます（図2）。
    #zu([2], fig-k05b, [行き（赤、熱を受け取る）と帰り（青、熱を出す）の線が1本ずつのサイクル。行きの線は $T_"max"$ の横線をこえず、帰りの線は $T_"min"$ の横線より下に出ない。])

    受け取る熱 $Q_"H"$ は、行きの線の下の面積です。行きの線は高さ $T_"max"$ をこえないので、面積は、高さ $T_"max"$、幅 $S_2 - S_1$ の長方形より大きくなりません。出す熱 $Q_"L"$ は、帰りの線の下の面積です。帰りの線は高さ $T_"min"$ を下まわらないので、面積は、高さ $T_"min"$ の長方形より小さくなりません。
    $ Q_"H" <= T_"max" (S_2 - S_1), quad Q_"L" >= T_"min" (S_2 - S_1) $
    分母が大きいほうへ、分子が小さいほうへおさえられているので、比は
    $ Q_"L" / Q_"H" >= (T_"min" (S_2 - S_1)) / (T_"max" (S_2 - S_1)) = T_"min" / T_"max" $
    です。したがって、$eta = 1 - Q_"L" \/ Q_"H" <= 1 - T_"min" \/ T_"max"$ です。

    等しくなるには、2つの不等式がどちらも等号でなければなりません。それは、行きの線がずっと $T_"max"$、帰りの線がずっと $T_"min"$ のとき、つまり長方形のときです。これがカルノーサイクルです。
    #kotae[$Q_"H" <= T_"max" (S_2 - S_1)$、$Q_"L" >= T_"min" (S_2 - S_1)$ から $eta <= 1 - T_"min" \/ T_"max"$。\ 等しくなるのは、長方形（カルノーサイクル）のとき。]
  ]
  #verify(
    unit: [横が J/K、縦が K なので、面積の単位は J で、熱や仕事と同じです。],
    limit: [(あ) と (い) で、いちばん高い温度を 300 K に近づけると、三角形がつぶれて仕事は0に近づき、効率も0に近づきます。温度の差がなければ仕事が取れないことに合います。],
    number: [600 K と 300 K のカルノーサイクルの効率は $1 - 300 \/ 600 = 1 \/ 2$ です。(あ) の $1 \/ 3$ も (い) の $1 \/ 4$ も、これより小さく、(3) の結果に合います。],
  )
  #pitfall[
    #slip([効率を、三角形の面積とカルノーサイクルの長方形の面積の比で比べ、「どちらも仕事が半分だから、効率も $1 \/ 2$ の半分の $1 \/ 4$」とする], [効率の分母は、そのサイクルが受け取る熱です。(あ) が受け取る熱は、600 J ではなく 450 J です。], [(い) では正しい値になるので、気づけません。(あ) で、捨てる熱の割合 $300 \/ 450$ から $1 - 2 \/ 3 = 1 \/ 3$ を出して比べると、食いちがいます。])
    #slip([縦線（断熱過程）の横の面積も、熱に数える], [熱は、線の下の、幅 $dif S$ の細い長方形の面積の和です。縦線には幅がないので、面積は0です。], [断熱過程は、熱の出入りがない過程です。])
  ]
  #further[帰りの線が行きの線の上に来るように、左回りにまわすと、熱を低い温度で受け取り、高い温度で出す装置になります。冷蔵庫がこれで、囲まれた面積は、外からしてもらう仕事です。(1) の長方形を左回りにまわすと、300 J の仕事をしてもらって、300 K の熱源から 300 J の熱を取り出し、600 K の熱源へ 600 J の熱を出します。]
]
