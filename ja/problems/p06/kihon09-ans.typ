#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：A（円 4d）、B（a = 4d、e = 1/2）、C（a = 6.25d、e = 3/5）。1d を 0.58 cm で描く。原点は天体
#let fig-k09a = cetz.canvas(length: 0.58cm, {
  import cetz.draw: *
  let orb(p, e, ..st) = line(..range(181).map(i => { let t = i * 2deg; let r = p / (1 + e * calc.cos(t)); (r * calc.cos(t), r * calc.sin(t)) }), ..st)
  line((-11.4, 0), (5.2, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line((0, -4.6), (0, 4.6), stroke: (paint: c.line, thickness: 0.6pt))
  // B の中心と短軸
  line((-2, -3.46), (-2, 3.46), stroke: (paint: c.green, thickness: 0.5pt, dash: "dotted"))
  orb(4, 0.6, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  orb(3, 0.5, stroke: (paint: c.green, thickness: 1.4pt, dash: "densely-dotted"))
  orb(4, 0, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((0, 0), radius: 0.2, fill: c.ink, stroke: none)
  content((0.2, -0.2), anchor: "north-west", lab(size: 8pt)[天体])
  // 交わる点
  for s in (1, -1) {
    circle((0, 4 * s), radius: 0.14, fill: c.orange, stroke: none)
    circle((-2, 4 * s * calc.sin(60deg)), radius: 0.14, fill: c.green, stroke: none)
  }
  content((0.2, 4.15), anchor: "south-west", lab(size: 8pt, fill: c.orange)[A と C（$phi = 90 degree$）])
  content((-1.8, 2.8), anchor: "north-west", lab(size: 8pt, fill: c.green, w: 1.5cm, al: left)[A と B（$120 degree$）])
  // 名前
  content((3.0, -2.95), anchor: "north-west", lab(size: 9pt, fill: c.blue)[A])
  content((-5.6, -1.0), anchor: "west", lab(size: 9pt, fill: c.green)[B])
  content((-7.4, -4.35), anchor: "north-east", lab(size: 9pt, fill: c.orange)[C])
  // 端の距離
  content((4.2, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$4 d$])
  content((-10.2, 0.12), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$10 d$])
  content((-6.2, 0.12), anchor: "south-east", lab(size: 8pt, fill: c.green)[$6 d$])
})

#solution([9], level: "kihon", title: [3つの軌道をくらべる：大きさで決まるもの、形で決まるもの], display: [3つの軌道をくらべる：\ 大きさで決まるもの、形で決まるもの], aim: [周期とエネルギーは長半径だけで、角運動量は $p$ だけで決まることを、3つの軌道の比べ合わせから読み取ること。], fuda: "6-6, 6-7", back: [第6節の軌道の方程式と楕円の大きさ、第7節のケプラーの第3法則])[
  #plan[近点と遠点の距離は $a (1 - e)$ と $a (1 + e)$ なので、足すと $a$ が、引くと $e$ が出ます。3つの衛星は、天体の質量も衛星の質量も同じなので、比をとると $G$、$M$、$m$ が消えて、$T$ は $a^(3 \/ 2)$、$abs(E)$ は $1 \/ a$、$L$ は $sqrt(p)$ だけの比になります。]
  #solve[
    #strong[(1)]　最も近い距離 $a (1 - e)$ と最も遠い距離 $a (1 + e)$ の和は $2 a$、差は $2 a e$ です。A は、どちらも $4 d$ なので、$a = 4 d$、$e = 0$、$p = 4 d$ です。B と C は、次のようになります。
    $ "B：" quad a &= (2 d + 6 d) / 2 = 4 d, quad & e &= (6 d - 2 d) / (8 d) = 1 / 2, quad & p &= 4 d (1 - 1 / 4) = 3 d \
      "C：" quad a &= (2.5 d + 10 d) / 2 = 6.25 d, quad & e &= (10 d - 2.5 d) / (12.5 d) = 3 / 5, quad & p &= 6.25 d (1 - 9 / 25) = 4 d $
    #kotae[$a$ は $4 d$、$4 d$、$6.25 d$、$e$ は $0$、$1 \/ 2$、$3 \/ 5$、$p$ は $4 d$、$3 d$、$4 d$（A、B、C の順）。]

    #strong[(2)]　$T^2$ は $a^3$ に比例するので、$T$ の比は $a$ の比の $3 \/ 2$ 乗です。C では $a$ が A の $6.25 \/ 4 = 25 \/ 16$ 倍なので
    $ (25 / 16)^(3 \/ 2) = (5 / 4)^3 = 125 / 64 approx 1.95 $
    です。$abs(E)$ は $a$ に反比例するので、C では $16 \/ 25 = 0.64$ 倍です。$L^2$ は $p$ に比例するので、$L$ の比は $p$ の比の平方根で、B では $sqrt(3 \/ 4) = sqrt(3) \/ 2$ 倍です。(1) の結果と合わせると、次の表になります。
    #table(
      columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
      align: center,
      inset: (x: 5pt, y: 5pt),
      stroke: 0.5pt + c.line,
      [], [$a$], [$e$], [$p$], [$T$], [$abs(E)$], [$L$],
      [A], [$4 d$], [0], [$4 d$], [1], [1], [1],
      [B], [$4 d$], [$1 \/ 2$], [$3 d$], [1], [1], [$sqrt(3) \/ 2$],
      [C], [$6.25 d$], [$3 \/ 5$], [$4 d$], [$125 \/ 64$], [$16 \/ 25$], [1],
    )
    #kotae[$T$ は $1 : 1 : 125 \/ 64$、$abs(E)$ は $1 : 1 : 16 \/ 25$、$L$ は $1 : sqrt(3) \/ 2 : 1$（A、B、C の順）。]

    #strong[(3)]　A は半径 $4 d$ の円です。B は、近点が右に $2 d$、遠点が左に $6 d$ で、中心は左に $a e = 2 d$、短半径は $4 d times sqrt(3) \/ 2 approx 3.5 d$ です。C は、近点が右に $2.5 d$、遠点が左に $10 d$ で、中心は左に $3.75 d$、短半径は $6.25 d times 4 \/ 5 = 5 d$ です（図1）。
    #zu([1], fig-k09a, [天体の位置をそろえた3つの軌道。A（青の実線）と B（緑の点線）は、B の短軸の両端で交わる。A と C（橙の破線）は、天体の真上と真下で交わる。])
    交わる点は、A の上なので、$r = 4 d$ です。B の軌道の方程式で $r = 4 d$ とすると
    $ 4 d = (3 d) / (1 + (1 \/ 2) cos phi) quad "より" quad cos phi = -1 / 2 $
    で、$phi = plus.minus 120 degree$ です。C では $4 d = 4 d \/ (1 + (3 \/ 5) cos phi)$ から $cos phi = 0$ で、$phi = plus.minus 90 degree$ です。

    表で、A と B を比べます。大きさ（長半径）が同じで、形（離心率）が違います。それでも $T$ と $abs(E)$ は同じで、$L$ だけが違います。天体と衛星の質量が同じなら、$T$ と $E$ は長半径だけで決まり、形によらないのです。

    次に、A と C を比べます。長半径も離心率も違うのに、$L$ が同じです。同じなのは $p$ です。だから、$L$ を決めるのは $p$、つまり、天体の真横（$phi = plus.minus 90 degree$）での距離です。$p = a (1 - e^2)$ なので、$L$ は大きさと形の両方によります。
    #kotae[A と B は $r = 4 d$、$phi = plus.minus 120 degree$ で、A と C は $r = 4 d$、$phi = plus.minus 90 degree$ で交わる。\ $T$ と $abs(E)$ は長半径 $a$ だけで、$L$ は $p = a (1 - e^2)$ だけで決まる。]
  ]
  #verify(
    limit: [B の近点と遠点を、どちらも $4 d$ に近づけると、$a = 4 d$ のまま、$e$ は0に、$p$ は $4 d$ に近づきます。$L$ の比は1に近づき、B は A と同じ軌道になります。],
    number: [交わる点での速さを比べます。A と B は $E$ が同じで、交わる点では $r$ も同じなので、速さは同じはずです。A の速さを $v_"c"$ とすると、A では $L = m times 4 d times v_"c"$ です。B の交わる点は短軸の端なので、$L$ は $m times b times v_"c"$ で、比は $b \/ (4 d) = sqrt(3) \/ 2$ です。表の $L$ の比と一致します。],
  )
  #pitfall[
    - $L$ の比を、$p$ の比 $3 \/ 4$ のまま答える→$p$ に比例するのは $L^2$ です。→上の確かめのように、交わる点の速さから出した $sqrt(3) \/ 2 approx 0.87$ と合わないので、気づけます。
    - 3つの楕円を、中心をそろえて描く→そろえるのは、引力の中心である焦点です。→中心をそろえると、A と B は長い軸の両端で触れるだけになり、(3) の式で出した $phi = plus.minus 120 degree$ の点と合いません。
  ]
  #further[A と B は同じ周期なので、交わる点で同時にすれ違えば、1周したあと、また同じ点で出会います。A と B の速さは交わる点で同じなので、衛星を A から B の軌道へ移すには、速さを変えずに、速度の向きだけを変えればよいことになります。]
]
