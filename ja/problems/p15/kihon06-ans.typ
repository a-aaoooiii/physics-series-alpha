#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：f(r)。K/a を単位にして、a<r<2a で (x-1)/x²、2a<r<3a で 1/x²、3a<r<4a で (4-x)/x²（x = r/a）
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.7, 9.0)
  // 領域の色
  rect((1 * sx, 0), (2 * sx, 0.285 * sy), fill: c.orange-l, stroke: none)
  rect((3 * sx, 0), (4 * sx, 0.285 * sy), fill: c.blue-l, stroke: none)
  line((-0.25, 0), (5.0 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.25), (0, 0.33 * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.0 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  content((0, 0.33 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$f$])
  for (k, t) in ((1, [$a$]), (2, [$2 a$]), (3, [$3 a$]), (4, [$4 a$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (x, v, t) in ((2, 0.25, [$K \/ (4 a)$]), (3, 1 / 9, [$K \/ (9 a)$])) {
    line((0, v * sy), (x * sx, v * sy), (x * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  let st = (paint: c.blue, thickness: 1.7pt)
  line((0, 0), (sx, 0), stroke: st)
  fplot(x => (x - 1) / (x * x), 1, 2, sx: sx, sy: sy, stroke: st)
  fplot(x => 1 / (x * x), 2, 3, sx: sx, sy: sy, stroke: st)
  fplot(x => (4 - x) / (x * x), 3, 4, sx: sx, sy: sy, stroke: st)
  line((4 * sx, 0), (4.8 * sx, 0), stroke: st)
  for (x, v) in ((2, 0.25), (3, 1 / 9)) { circle((x * sx, v * sy), radius: 0.065, fill: c.ink, stroke: none) }
  content((1.5 * sx, 0.29 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[湧き出し])
  content((3.5 * sx, 0.29 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[吸い込み])
  content((2.5 * sx, 0.29 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[発散は0])
  content((2.45 * sx, 0.19 * sy), anchor: "south-west", lab(size: 8pt)[$K a \/ r^2$])
})

#solution([6], level: "kihon", title: [流束のグラフから、湧き出しを読む], aim: [発散を「球面を通る流束の増えた分を、殻の体積で割ったもの」と読むこと。場の大きさの増え減りと、湧き出しの有無を区別すること。], fuda: "15-6", back: [第6節の、薄い球の殻の出入りと、球対称な場の発散])[
  #plan[半径 $r$ と $r + Delta r$ の球面にはさまれた殻では、正味の流束が $F(r + Delta r) - F(r)$ です。だから、グラフが上がっていれば湧き出し、下がっていれば吸い込みです。発散は、この差を殻の体積 $4 pi r^2 Delta r$ で割ったものです。$f$ は、$F = 4 pi r^2 f$ を逆に解いて求めます。]
  #solve[
    #strong[(1)]　殻には、内側の球面から $F(r)$ が入り、外側の球面から $F(r + Delta r)$ が出ていきます。出ていくほうが多ければ、殻の中に湧き出しがあります。
    - $a < r < 2 a$：$F$ が増えているので、湧き出しがあります。
    - $3 a < r < 4 a$：$F$ が減っているので、吸い込みがあります。
    - $0 < r < a$、$2 a < r < 3 a$、$r > 4 a$：$F$ が一定なので、どちらもありません。
    #kotae[湧き出しは $a < r < 2 a$、吸い込みは $3 a < r < 4 a$。ほかの3つの領域には、どちらもない。]

    #strong[(2)]　殻の正味の流束は、$Delta r$ について1次で $(dif F \/ upright(d) r) Delta r$ です。殻の体積 $4 pi r^2 Delta r$ で割ると
    $ op("div") bold(A) = 1 / (4 pi r^2) (dif F) / (dif r) $
    となります。これは、球対称な場の発散の式 $(1 \/ r^2) dif (r^2 f) \/ upright(d) r$ に、$F = 4 pi r^2 f$ を入れたものと同じです。グラフの傾きは、$a < r < 2 a$ で $4 pi K$、$3 a < r < 4 a$ で $-4 pi K$、ほかでは0なので
    $ op("div") bold(A) = K / r^2 quad (a < r < 2 a), quad quad op("div") bold(A) = -K / r^2 quad (3 a < r < 4 a) $
    で、ほかの3つの領域では0です。

    湧き出しの合計は、球対称な関数の体積積分なので、$4 pi r^2$ をかけて $r$ で積分します。
    $ integral_a^(2 a) K / r^2 dot 4 pi r^2 dif r = 4 pi K (2 a - a) = 4 pi K a $
    これは、グラフの $r = a$ から $r = 2 a$ までに $F$ が増えた分、つまり平らなところの高さです。吸い込みの合計は、同じように計算して $-4 pi K a$ で、$3 a$ から $4 a$ までに $F$ が減った分です。2つは打ち消し合うので、$r > 4 a$ では $F = 0$ になります。
    #kotae[発散は、内側の領域から順に $0$、$K \/ r^2$、$0$、$-K \/ r^2$、$0$。\ 湧き出しの合計は $4 pi K a$（$F$ が増えた高さ）、吸い込みの合計は $-4 pi K a$。]

    #strong[(3)]　$F = 4 pi r^2 f$ から $f = F \/ (4 pi r^2)$ です。0でないところでは、次のとおりです。
    $ f = (K (r - a)) / r^2 quad (a < r < 2 a), quad f = (K a) / r^2 quad (2 a < r < 3 a), quad f = (K (4 a - r)) / r^2 quad (3 a < r < 4 a) $
    つなぎ目では、左右の式の値が一致し、$r = 2 a$ で $K \/ (4 a)$、$r = 3 a$ で $K \/ (9 a)$ です。

    いちばん大きくなるところを調べます。$a < r < 2 a$ で微分すると
    $ (dif f) / (dif r) = K (r^2 - (r - a) dot 2 r) / r^4 = (K (2 a - r)) / r^3 $
    で、この区間では正なので、$f$ は増え続けます。$r > 2 a$ では、分母の $r^2$ が増え、分子は変わらないか減るので、$f$ は減ります。だから、最大は $r = 2 a$ です（図2）。

    #zu([2], fig-k06a, [$f(r)$ のグラフ。橙の領域に湧き出し、青の領域に吸い込みがある。$2 a < r < 3 a$ では、発散が0のまま、$f$ が $1 \/ r^2$ に比例して減る。])

    $2 a < r < 3 a$ で $f$ が減るのは、同じ量の流れが、広い球面に広がって薄まるからです。球面の面積は $r^2$ に比例して増え、$f$ は $r^2$ に反比例して減るので、かけた $F$ は一定です。どの殻でも、入った分がそのまま出ていくので、途中で吸い込まれてはいません。だから、発散は0です。
    #kotae[$f(2 a) = K \/ (4 a)$ が最大で、$f(3 a) = K \/ (9 a)$。グラフは図2。\ $2 a < r < 3 a$ で $f$ が減るのは、面積が増えて薄まる分だけで、流れの合計 $F$ は変わらないから。]
  ]
  #verify(
    unit: [$F$ は（$bold(A)$ の単位）$times$ m² で、$4 pi K a$ と比べると、$K$ の単位は（$bold(A)$ の単位）$times$ m です。発散 $K \/ r^2$ の単位は（$bold(A)$ の単位）$div$ m となり、合っています。],
    number: [ガウスの定理で確かめます。半径 $5 a$ の球の中には、湧き出しと吸い込みが両方とも入るので、発散の合計は0で、$F(5 a) = 0$ と一致します。半径 $2.5 a$ の球に入るのは湧き出しだけで、合計の $4 pi K a$ は、グラフの $F(2.5 a)$ と一致します。],
  )
  #pitfall[
    - 「$f$ が減っているところには、吸い込みがある」と考える→球対称な場の発散は $dif f \/ upright(d) r$ ではなく、$r^2 f$ の変わり方で決まります。→$2 a < r < 3 a$ の両端の球面を通る流束は、どちらも $4 pi K a$ です。途中で吸い込まれたなら、外側のほうが少なくなるはずなので、気づけます。
    - $F$ が平らなところで $f$ も平らに描く→$f = F \/ (4 pi r^2)$ なので、$F$ が一定なら $f$ は $1 \/ r^2$ に比例して減ります。→$f(3 a)$ を $f(2 a)$ と同じ $K \/ (4 a)$ とすると、$3 a$ での流束が $9 pi K a$ となり、グラフの $4 pi K a$ と合わないので、気づけます。
  ]
  #further[ここでは湧き出しも吸い込みも、広がった領域にありました。湧き出しの領域を、合計 $4 pi K a$ を保ったまま原点へ縮めていくと、吸い込みの手前（$0 < r < 3 a$）では、どこでも $f = K a \/ r^2$ となり、逆2乗の場になります。流束のグラフは、原点のすぐ外から $r = 3 a$ まで、平らな線になります。]
]
