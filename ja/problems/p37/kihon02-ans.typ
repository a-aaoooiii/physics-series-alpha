#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：係数 c = 2/(2 + e^(−D/k_BT))。D > 0（青）と D < 0（橙の破線）。k_BT = |D|、2|D| の点と、高温の 2/3。
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 3.0)
  let cf(t, s) = 2 / (2 + calc.exp(-s / t))
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 1, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (0.5, 1), xl: [$k_upright(B) T \/ abs(D)$], yl: [$c$])
  content((-0.12, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  line((0, 2 / 3 * sy), (4.1 * sx, 2 / 3 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((4.15 * sx, 2 / 3 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$2 \/ 3$])
  line((0, 1 * sy), ..range(0, 120).map(i => { let t = 0.08 + (4 - 0.08) * i / 119; (t * sx, cf(t, 1) * sy) }), stroke: 1.3pt + c.blue)
  line((0, 0), ..range(0, 120).map(i => { let t = 0.08 + (4 - 0.08) * i / 119; (t * sx, cf(t, -1) * sy) }), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  for t in (1, 2) {
    circle((t * sx, cf(t, 1) * sy), radius: 0.06, fill: c.blue, stroke: none)
    circle((t * sx, cf(t, -1) * sy), radius: 0.06, fill: c.orange, stroke: none)
  }
  content((1.05 * sx, 0.9 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$D > 0$（$0.84$、$0.77$）])
  content((1.15 * sx, 0.36 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$D < 0$（$0.42$、$0.55$）])
})

#solution([2], level: "kihon", title: [向きが3つある磁気モーメント：応答は、ゆらぎで決まる], aim: [弱い磁場への応答の大きさが、磁場をかける前のゆらぎ $chevron.l mu_z^2 chevron.r_0$ だけで決まることを示し、違う模型の係数を1つの見方でまとめること。], fuda: "37-2, 36-4", back: [第2節の磁気モーメントの向きの平均とキュリーの法則、第36巻のゆらぎと応答の関係])[
  #plan[(1) は、3つの状態に確率の重みをつけて平均するだけです。(2) では、磁場の入った因子 $ee^(mu_z B \/ (k_upright(B) T))$ を磁場の1次まで展開し、残る量を磁場0の平均で書きます。(3) は、(2) の式に $D$ の入った確率を入れるだけで済みます。]
  #solve[
    #strong[(1)]　3つの状態のボルツマン因子は、$mu_z = +mu$、$0$、$-mu$ の順に $ee^x$、1、$ee^(-x)$ です。分配関数は $1 + ee^x + ee^(-x) = 1 + 2 cosh x$ なので
    $ chevron.l mu_z chevron.r = (mu ee^x + 0 - mu ee^(-x)) / (1 + 2 cosh x) = (2 mu sinh x) / (1 + 2 cosh x) $
    です。$x$ が小さいと、1次までで $sinh x approx x$、$cosh x approx 1$ です。
    #kotae[$chevron.l mu_z chevron.r = 2 mu sinh x \/ (1 + 2 cosh x)$。弱い磁場では $approx (2 \/ 3) mu x$。]

    #strong[(2)]　$mu_z$ のとる値を $mu_k$、磁場0でその値になる確率を $p_k$ とします。磁場をかけると、それぞれの重みに $ee^(mu_k B \/ (k_upright(B) T))$ がかかるので
    $ chevron.l mu_z chevron.r = (sum_k p_k mu_k ee^(mu_k B \/ (k_upright(B) T))) / (sum_k p_k ee^(mu_k B \/ (k_upright(B) T))) $
    です。弱い磁場では $ee^(mu_k B \/ (k_upright(B) T)) approx 1 + mu_k B \/ (k_upright(B) T)$ です。これを入れると、和はどれも磁場0の平均になります。
    $ chevron.l mu_z chevron.r approx (chevron.l mu_z chevron.r_0 + B / (k_upright(B) T) chevron.l mu_z^2 chevron.r_0) / (1 + B / (k_upright(B) T) chevron.l mu_z chevron.r_0) $
    $chevron.l mu_z chevron.r_0 = 0$ なので、分子の第1項と分母の第2項が消えて、求める式が残ります。

    あとは、磁場0での $mu_z^2$ の平均を求めるだけです。磁場0では、どの向きも同じ確率です。
    - 向きが2つ：$mu_z^2$ はいつも $mu^2$ なので、$chevron.l mu_z^2 chevron.r_0 = mu^2$ です。
    - 向きが3つ：$mu^2$、$0$、$mu^2$ が同じ確率なので、$chevron.l mu_z^2 chevron.r_0 = 2 mu^2 \/ 3$ です。
    - どの向きも許す：$mu_x^2 + mu_y^2 + mu_z^2 = mu^2$ で、3つの成分は対等です。平均はどれも等しいので、$chevron.l mu_z^2 chevron.r_0 = mu^2 \/ 3$ です。
    それぞれ $B \/ (k_upright(B) T)$ をかけると、$mu x$ の1倍、$2 \/ 3$ 倍、$1 \/ 3$ 倍になります。磁場をかける前に $mu_z$ が大きくゆらいでいるほど、弱い磁場でよくそろいます。
    #kotae[向きが2つ：$mu x$、3つ：$(2 \/ 3) mu x$、どの向きも：$(1 \/ 3) mu x$。\ 係数は、磁場0のゆらぎ $chevron.l mu_z^2 chevron.r_0 \/ mu^2$ そのもの。]

    #strong[(3)]　磁場0での重みは、$mu_z = plus.minus mu$ が1ずつ、$mu_z = 0$ が $ee^(-D \/ (k_upright(B) T))$ です。$+mu$ と $-mu$ は対等なので $chevron.l mu_z chevron.r_0 = 0$ で、(2) の式が使えます。$c$ は $chevron.l mu_z^2 chevron.r_0 \/ mu^2$ なので、次のようになります。
    $ c = (1 + 0 + 1) / (2 + ee^(-D \/ (k_upright(B) T))) = 2 / (2 + ee^(-D \/ (k_upright(B) T))) $

    グラフのために、極限と、いくつかの点を調べます。高温では、$D$ の符号によらず $ee^(-D \/ (k_upright(B) T)) -> 1$ で、$c -> 2 \/ 3$ です。低温では、$D > 0$ なら $ee^(-D \/ (k_upright(B) T)) -> 0$ で $c -> 1$、$D < 0$ なら $ee^(abs(D) \/ (k_upright(B) T)) -> infinity$ で $c -> 0$ です。途中の値は、次のとおりです（図1）。
    #align(center, table(columns: (auto, auto, auto), align: center, inset: (x: 8pt, y: 3.5pt), stroke: 0.5pt + c.sub,
      [$k_upright(B) T \/ abs(D)$], [$D > 0$], [$D < 0$],
      [1], [$2 \/ 2.368 approx 0.84$], [$2 \/ 4.72 approx 0.42$],
      [2], [$2 \/ 2.607 approx 0.77$], [$2 \/ 3.65 approx 0.55$],
    ))

    $D < 0$ で温度を下げると、いちばんエネルギーの低い状態は $mu_z = 0$ の1つだけなので、どの磁気モーメントもこの状態に集まります。磁場0での $mu_z$ は、平均が0であるだけでなく、ゆらぎもなくなります。弱い磁場をかけても、$plus.minus mu$ の状態に上がるには $abs(D)$ のエネルギーが要るので、磁化がほとんど出ません。
    #kotae[$c = 2 \/ (2 + ee^(-D \/ (k_upright(B) T)))$。グラフは図1。\ $D < 0$ の低温では、全部が $mu_z = 0$ の状態に集まってゆらぎが消え、磁場に応答しなくなる。]
  ]
  #zu([1], fig-k02a, [係数 $c$ の温度による変化。$D > 0$（青）と $D < 0$（橙の破線）。どちらも高温で $2 \/ 3$ に近づく。])
  #verify(
    limit: [$D -> infinity$ では $mu_z = 0$ の状態が使われなくなって $c -> 1$ で、向きが2つのときの $mu tanh x approx mu x$ に戻ります。$D = 0$ では $c = 2 \/ 3$ で、(1) と一致します。],
    number: [(1) の式に $x = 0.10$ を入れると、$2 sinh 0.10 \/ (1 + 2 cosh 0.10) approx 0.0666$ です。1次の近似は $(2 \/ 3) times 0.10 approx 0.0667$ で、差は 0.2% ほどです。],
  )
  #pitfall[
    #slip([(1) の分母で、$mu_z = 0$ の状態を数え忘れる], [この状態の項は分子では消えますが、確率を分け合う相手なので、分配関数には1として入ります。], [$chevron.l mu_z chevron.r = mu tanh x$ となり、向きが2つのときと区別がなくなります。強い磁場ではどちらも $mu$ に近づくので、そこでは気づけません。弱い磁場の係数（1 と $2 \/ 3$）で比べます。])
    #slip([(3) で、$D$ の符号を逆にして $c = 2 \/ (2 + ee^(D \/ (k_upright(B) T)))$ とする], [エネルギーが高い状態ほど、重みは小さくなります。], [$D > 0$ の低温で $c -> 0$ になります。$mu_z = 0$ が高い準位なら、低温に残るのは $plus.minus mu$ の2つなので、向きが2つのときの1に近づくはずです。])
  ]
  #further[磁化率は $c \/ T$ に比例します。$D > 0$ では低温ほど大きくなりますが、$D < 0$ では、$c$ が $ee^(-abs(D) \/ (k_upright(B) T))$ のように小さくなるので、磁化率はある温度で山になり、低温で0に向かいます。「低温ほど磁化率が大きい」のは、磁場0でゆらいでいる磁気モーメントがあるときの話です。電子の磁気モーメントの向きが2つに限られるわけは、第42巻第1節「スピン」で扱います。]
]
