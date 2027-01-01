#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：P での電場（青）・磁場（緑）・進む向き（灰）。斜めから見た図（x 右、z 上、y 奥）
#let fig-k07a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pr(ox, x, y, z) = (ox + x + 0.62 * y, z + 0.5 * y)
  let st = (paint: c.line, thickness: 0.6pt)
  let panel(ox, e, b, le, lb, ae, ab, ttl) = {
    line(pr(ox, 0, -1.25, 0), pr(ox, 0, 1.35, 0), stroke: st)
    line(pr(ox, 0, 0, -1.25), pr(ox, 0, 0, 1.2), stroke: st)
    line(pr(ox, -0.9, 0, 0), pr(ox, 0, 0, 0), stroke: st)
    content(pr(ox, 0, 1.45, 0), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$y$])
    content(pr(ox, 0, 0, 1.25), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
    arr(pr(ox, 0, 0, 0), pr(ox, 1.7, 0, 0), color: c.sub, w: 1.2pt)
    content(pr(ox, 1.78, 0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[進む向き $+x$])
    arr(pr(ox, 0, 0, 0), pr(ox, ..e), color: c.blue, w: 1.5pt)
    arr(pr(ox, 0, 0, 0), pr(ox, ..b), color: c.green, w: 1.5pt)
    content(le, anchor: ae, lab(size: 8.5pt, fill: c.blue)[$bold(E)$])
    content(lb, anchor: ab, lab(size: 8.5pt, fill: c.green)[$bold(B)$])
    circle((ox, 0), radius: 0.055, fill: c.ink, stroke: none)
    content((ox - 0.1, 0.1), anchor: "south-east", lab(size: 8pt)[P])
    content((ox + 0.4, -1.45), anchor: "north", lab(size: 8.5pt, ttl))
  }
  panel(0, (0, 0, -1.0), (0, 1.0, 0), (0.1, -0.95), (0.75, 0.42), "west", "west", [A（棒 $z$）の電波])
  panel(6.4, (0, -1.0, 0), (0, 0, -1.0), (6.4 - 0.7, -0.46), (6.5, -0.95), "east", "west", [B（輪、軸 $z$）の電波])
})

#solution([7], level: "kihon", title: [棒と輪：どの組なら受信できるか], aim: [放射場のベクトルの式から、進む向き・電場・磁場の3つの矢印を描き、棒は電場、輪は磁場に反応することを使って受信を判定すること。], fuda: "28-3, 28-7, 20-2", back: [第28巻第3節と第7節のベクトルの形の放射場、第20巻第2節のファラデーの電磁誘導の法則])[
  #plan[P では $hat(bold(r)) = bold(e)_x$ です。これを式に入れると、電場と磁場の向きが1つずつ決まります。受信できるかどうかは、棒なら「棒の向きと電場の内積」、輪なら「輪の軸の向きと磁場の内積」が0かどうかだけで決まります。]
  #solve[
    #strong[(1)]　A では $dot.double(bold(p)) = dot.double(p) bold(e)_z$ が $bold(e)_x$ に垂直なので、$hat(bold(r)) dot dot.double(bold(p)) = 0$ です。電場は $-bold(e)_z$ の向きになります。磁場は $bold(e)_x times (-bold(e)_z) = bold(e)_y$ の向きです。

    B では、電場が $bold(e)_x times bold(e)_z = -bold(e)_y$ の向きです。磁場は $bold(e)_x times (-bold(e)_y) = -bold(e)_z$ の向きです。どちらも、$bold(E) times bold(B)$ は進む向き $+x$ です（図2）。
    #zu([2], fig-k07a, [P での電場と磁場。A と B では、電場と磁場の役割が入れかわっている。])
    #kotae[A：$bold(E)$ は $-z$、$bold(B)$ は $+y$ の向き。B：$bold(E)$ は $-y$、$bold(B)$ は $-z$ の向き（図2）。]

    #strong[(2)]　棒は電場の向きにそろっていれば受信し、垂直なら受信しません。輪は、軸が磁場の向きにそろっていれば、輪を貫く磁束が変化して起電力が生じます。軸が磁場に垂直なら、磁束はいつも0です。A の電波は「電場 $z$、磁場 $y$」、B の電波は「電場 $y$、磁場 $z$」なので、次の表になります。
    #align(center, table(
      columns: (auto, auto, auto, auto, auto),
      align: center + horizon, inset: (x: 9pt, y: 5pt), stroke: 0.5pt + c.line,
      [], [ア（棒 $z$）], [イ（棒 $y$）], [ウ（輪、軸 $z$）], [エ（輪、軸 $y$）],
      [A（棒 $z$）], [できる], [できない], [できない], [できる],
      [B（輪、軸 $z$）], [できない], [できる], [できる], [できない],
    ))
    #kotae[受信できるのは、A とア、A とエ、B とイ、B とウの4組。残りの4組は受信できない。]

    #strong[(3)]　輪の軸の向きは $hat(bold(n)) = (cos beta, sin beta, 0)$ で、A の磁場は $y$ の向きです。輪の面積を $S$、P の磁場の $y$ 成分を $B_y$ とすると、磁束は $S B_y sin beta$ です。起電力は磁束の変化の割合なので、その振れ幅は $abs(sin beta)$ に比例します。軸を $x$ 軸に平行に、つまり A のほうへ向けると（$beta = 0$）、受信が消えます。

    A の向きを知らない人は、輪を回して、受信が消える向きをさがします。そのときの輪の軸の線の上に、A があります（軸のどちらの側かは、これだけではわかりません）。

    消える向きをさがすほうがよいのは、少しずれただけで受信が大きく変わるからです。消える向きから $5 degree$ ずれると、起電力は0から、最大の値の約 8.7% まで上がります。いちばん強い向きから $5 degree$ ずれても、最大の値の約 99.6% で、ほとんど変わりません。
    #kotae[振れ幅は $abs(sin beta)$ に比例し、軸を送信側へ向けると0。\ 輪を回し、受信が消えたときの軸の線の上に A がある。\ 消える向きの近くでは、わずかなずれで起電力が大きく変わるので、向きを細かく決められる。]
  ]
  #verify(
    limit: [(3) で $beta = 90 degree$ とすると、輪はエと同じ向きになり、受信は最大です。(2) の表と合います。],
    other: [輪の受信は、輪にそった電場の線積分でも確かめられます。(3) で $beta = 0$ の輪は $y z$ 平面に平行で、A からの距離がどこでもほぼ同じです。輪の左右の縦の部分には、同じ時刻に同じ電場がかかり、1周で足すと打ち消し合って0です。エの輪では、手前と奥で距離が違うので、遅れの分だけ電場に差があり、打ち消し合わずに残ります。],
  )
  #pitfall[
    #slip([輪は、軸を送信側へ向けると（正面を向けると）いちばんよく受信するとする], [輪に反応を起こすのは、輪を貫く磁場です。電磁波の磁場は進む向きに垂直なので、正面を向けた輪は貫きません。], [軸を $x$ の向きにとって (1) の磁場との内積を計算すると、A でも B でも0になります。])
    #slip([B の電波を、送信側と同じ形の輪エ（軸 $y$）で受けられるとする], [形が同じでも、軸の向きが問題です。B の磁場は $z$ の向きなので、軸が $z$ の向きの輪ウで受けます。], [エの輪は $x z$ 平面に平行で、B の電場（$y$ の向き）に垂直です。輪にそった電場がないので、起電力は生じません。])
  ]
  #further[輪の起電力の振れ幅は、最大で $omega B_0 S$ です（$B_0$ は磁場の振れ幅）。$B_0 = E_0 \/ c$ を使うと $(2 pi S \/ lambda) E_0$ となり、長さ $2 pi S \/ lambda$ の棒と同じはたらきをします。導線を何回も巻くと、巻き数の分だけ大きくなります。]
]
