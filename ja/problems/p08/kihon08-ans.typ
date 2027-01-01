#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：半径1の円（灰）の行き先は、長いほうの半径3（f1 の向き）、短いほうの半径 1/2（f2 の向き）の楕円（青）
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s5 = calc.sqrt(5)
  let (f1, f2) = ((2 / s5, 1 / s5), (-1 / s5, 2 / s5))
  let pt(a, b) = (a * f1.at(0) + b * f2.at(0), a * f1.at(1) + b * f2.at(1))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.2, 0), (3.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.7), (0, 1.9), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.96), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line(..range(0, 121).map(i => pt(3 * calc.cos(i * 3deg), 0.5 * calc.sin(i * 3deg))), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((0, 0), radius: 1, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  line((-3.2, 0), (3.3, 0), stroke: st)
  line((0, -1.7), (0, 1.8), stroke: st)
  arr((0, 0), pt(3, 0), color: c.blue, w: 1.6pt)
  arr((0, 0), pt(0, 0.5), color: c.red, w: 1.6pt)
  content(pt(3.16, 0), anchor: "west", lab(fill: c.blue)[$A bold(f)_1 = 3 bold(f)_1$])
  content((-1.0, 1.25), anchor: "south-east", lab(fill: c.red)[$A bold(f)_2 = bold(f)_2 \/ 2$])
  line((-1.05, 1.3), (pt(0, 0.5).at(0) - 0.05, pt(0, 0.5).at(1) + 0.06), stroke: (paint: c.red, thickness: 0.5pt))
  content((0.75, -0.8), anchor: "north-west", lab(fill: c.sub)[もとの円])
})

#solution([8], level: "kihon", title: [斜めに引きのばす], aim: [操作の言葉から、うまい基底での行列を先に書き、それをふつうの成分の行列に戻すこと。], fuda: "8-8", back: [第8節の基底変換、線形変換の行列の変わり方、直交行列])[
  #plan[引きのばす向きと縮める向きを基底に選ぶと、この線形変換は「1つ目の成分を3倍、2つ目の成分を半分」で、行列はすぐ書けます。それを、ふつうの成分の行列に戻します。右から順に、「ふつうの成分を新しい成分に直す」「$A'$ で移す」「ふつうの成分に戻す」と通訳を並べます。$bold(f)_1$、$bold(f)_2$ は正規直交基底なので、逆行列は転置で済みます。]
  #solve[
    #strong[(1)]　$(2, 1)$ の大きさは $sqrt(5)$ です。$90 degree$ の回転は $(x, y)$ を $(-y, x)$ に移すので、2つのベクトルは次のとおりです。
    $ bold(f)_1 = 1 / sqrt(5) vec(2, 1), quad bold(f)_2 = 1 / sqrt(5) vec(-1, 2) $
    この線形変換は、$bold(f)_1$ を $3 bold(f)_1$ に、$bold(f)_2$ を $(1 \/ 2) bold(f)_2$ に移します。新しい基底での成分で書くと、$(1, 0)$ が $(3, 0)$ に、$(0, 1)$ が $(0, 1 \/ 2)$ に移ることなので、これを列に並べます。
    $ A' = mat(3, 0; 0, 1 \/ 2) $
    #kotae[$bold(f)_1 = (2, 1) \/ sqrt(5)$、$bold(f)_2 = (-1, 2) \/ sqrt(5)$。$A'$ は、対角に $3$、$1 \/ 2$ が並ぶ行列。]

    #strong[(2)]　新しい成分に $P$ をかけると、ふつうの成分になります。逆に、ふつうの成分に $P^(-1)$ をかけると、新しい成分になります。$bold(f)_1$ と $bold(f)_2$ は、大きさが1で直交するので、$P$ は直交行列で、$P^(-1) = P^upright(T)$ です。ふつうの成分で書かれたベクトルに、右から順に $P^upright(T)$、$A'$、$P$ をかけると
    $ A = P A' P^upright(T) = 1 / 5 mat(2, -1; 1, 2) mat(3, 0; 0, 1 \/ 2) mat(2, 1; -1, 2) $
    です。先に右の2つをかけてから、左の行列をかけます。
    $ A = 1 / 5 mat(2, -1; 1, 2) mat(6, 3; -1 \/ 2, 1) = 1 / 5 mat(25 \/ 2, 5; 5, 5) = mat(5 \/ 2, 1; 1, 1) $
    #kotae[$A = P A' P^upright(T)$ で、1行目は $(5 \/ 2, 1)$、2行目は $(1, 1)$。]

    #strong[(3)]　$A$ をかけて確かめます。
    $ A vec(2, 1) = vec(5 + 1, 2 + 1) = 3 vec(2, 1), quad A vec(-1, 2) = vec(-5 \/ 2 + 2, -1 + 2) = 1 / 2 vec(-1, 2) $
    $(2, 1)$ は3倍に、$(-1, 2)$ は半分になっています。

    円の上の点は、新しい成分で $(cos phi, sin phi)$ と書けて、$(3 cos phi, (1 \/ 2) sin phi)$ に移ります。これは、$bold(f)_1$ の向きの長い半径が3、$bold(f)_2$ の向きの短い半径が $1 \/ 2$ の楕円です（図2）。

    内側の面積は、図2の2つの半径からは、（円周率）×（長い半径）×（短い半径）で $pi times 3 times 1 \/ 2 = 3 pi \/ 2$ です。行列式からは、面積の倍率が $det A = 5 \/ 2 times 1 - 1 times 1 = 3 \/ 2$ で、もとの円の内側の面積が $pi$ なので、やはり $3 pi \/ 2$ です。行列式の $3 \/ 2$ は、2つの倍率 $3$ と $1 \/ 2$ の積になっています。
    #kotae[$A (2, 1) = (6, 3)$、$A (-1, 2) = (-1 \/ 2, 1)$ で、正しい。\ 円は、長い半径が $(2, 1)$ の向きに3、短い半径が $1 \/ 2$ の楕円に移る。面積は $3 pi \/ 2$。]

    #zu([2], fig-k08a, [半径1の円（灰色の破線）は、$bold(f)_1$ の向きに3倍、$bold(f)_2$ の向きに半分の楕円（青）に移る。])

    #strong[(4)]　積の転置は、順番が逆になった転置の積なので
    $ A^upright(T) = (P A' P^upright(T))^upright(T) = (P^upright(T))^upright(T) A'^upright(T) P^upright(T) = P A'^upright(T) P^upright(T) $
    です。$A'$ は、対角のほかが0なので、行と列を入れかえても変わりません。つまり $A'^upright(T) = A'$ で、右辺は $P A' P^upright(T) = A$ に戻ります。

    向きと倍率を変えても、2つの向きが垂直なら、$P$ は直交行列で、$A'$ は対角に数が並ぶ形です。だから、同じ計算がそのまま成り立ちます。
    #kotae[転置すると $P A'^upright(T) P^upright(T)$ で、対角に数が並ぶ $A'$ は転置しても同じなので、$A^upright(T) = A$。]
  ]
  #verify(
    limit: [倍率をどちらも1にすると、$A' = I$ で、$A = P P^upright(T) = I$ です。引きのばしも縮めもしないなら、何も動かさない操作に戻ります。],
    number: [$(1, 0)$ を移して確かめます。新しい成分は $(2, -1) \/ sqrt(5)$ です。1つ目を3倍、2つ目を半分にすると $(6, -1 \/ 2) \/ sqrt(5)$ で、大きさの2乗は $(36 + 1 \/ 4) \/ 5 = 29 \/ 4$ です。$A$ で直接移した $(5 \/ 2, 1)$ の大きさの2乗も $25 \/ 4 + 1 = 29 \/ 4$ で、一致します。],
  )
  #pitfall[
    - $P^upright(T)$ と $P$ を逆にして、$A = P^upright(T) A' P$ とする→ふつうの成分のベクトルに、先に $P$ をかけてしまっています。→1行目が $(5 \/ 2, -1)$、2行目が $(-1, 1)$ の行列になります。転置しても変わらず、行列式も $3 \/ 2$ のままなので、それだけでは気づけません。$(2, 1)$ にかけると $(4, -1)$ となり、$(6, 3)$ にならないので気づけます。
    - 大きさを1にそろえず、$(2, 1)$ と $(-1, 2)$ を並べた行列を $P$ として、$P A' P^upright(T)$ を計算する→この $P$ では $P^upright(T) P = 5 I$ なので、$P^upright(T)$ は逆行列ではありません。→答えが5倍になり、$(2, 1)$ が $(30, 15)$ に移ってしまいます。
  ]
  #further[逆に、$A^upright(T) = A$ となる2行2列の行列は、どれも「垂直な2つの向きの伸び縮み」（倍率が負なら、向きの反転もふくみます）になっています。操作の言葉がなくても、行列だけから、その2つの向きと倍率を見つける方法は、第9巻第1節「固有値と固有ベクトル」と、第9巻第3節「実対称行列」で扱います。]
]
