#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let bz(u) = 0.5 * calc.pow(1 + u * u, -1.5) // μ0 I/R を単位
#let sl(u) = -1.5 * u * calc.pow(1 + u * u, -2.5) // μ0 I/R² を単位
#let st0 = (paint: c.sub, thickness: 0.5pt)

// 図2：B_z（上）と傾き（下）を縦に並べる
#let fig-stack = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.7
  let (sb, ss) = (3.2, 2.3)
  let y0 = 2.0 // 上のグラフの底
  // ±R/2 の縦の線
  for u in (-0.5, 0.5) {
    line((u * sx, -1.25), (u * sx, y0 + 0.5 * sb + 0.15), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  }
  // 上
  line((-2.2 * sx, y0), (2.25 * sx, y0), stroke: st0, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0), (0, y0 + 0.5 * sb + 0.35), stroke: st0, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  curve(u => (u * sx, y0 + bz(u) * sb), -2.1, 2.1, stroke: (paint: c.green, thickness: 1.4pt))
  content((0, y0 + 0.5 * sb + 0.4), anchor: "south", lab(size: 8pt, fill: c.green)[$B_z$])
  content((0.1, y0 + 0.5 * sb + 0.14), anchor: "west", lab(size: 8pt)[$0.5$])
  // 下
  line((-2.2 * sx, 0), (2.25 * sx, 0), stroke: st0, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.25 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((2.25 * sx + 0.06, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, -1.2), (0, 1.3), stroke: st0, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  curve(u => (u * sx, sl(u) * ss), -2.1, 2.1, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.1, 1.2), anchor: "west", box(fill: white, inset: 0.5pt, lab(size: 8pt, fill: c.blue)[傾き $upright(d) B_z \/ upright(d) z$]))
  circle((-0.5 * sx, sl(-0.5) * ss), radius: 0.06, fill: c.blue, stroke: none)
  circle((0.5 * sx, sl(0.5) * ss), radius: 0.06, fill: c.blue, stroke: none)
  content((-0.5 * sx - 0.1, sl(-0.5) * ss + 0.08), anchor: "south-east", lab(size: 8pt)[$0.429$])
  content((0.5 * sx + 0.45, sl(0.5) * ss + 0.02), anchor: "north-west", lab(size: 8pt)[$-0.429$])
  for (u, tx) in ((-2, [$-2 R$]), (-1, [$-R$]), (1, [$R$]), (2, [$2 R$])) {
    line((u * sx, -0.05), (u * sx, 0.05), stroke: st0)
    line((u * sx, y0 - 0.05), (u * sx, y0 + 0.05), stroke: st0)
    content((u * sx, if u < 0 { -0.12 } else { 0.12 }), anchor: if u < 0 { "north" } else { "south" }, lab(size: 8pt)[#tx])
  }
  content((-0.5 * sx, -1.3), anchor: "north", lab(size: 8pt, fill: c.red)[$-R \/ 2$])
  content((0.5 * sx, -1.3), anchor: "north", lab(size: 8pt, fill: c.red)[$R \/ 2$])
})
// 図3：±R/2 の2つの円電流の重ね合わせ。sg = +1 同じ向き、−1 逆向き
#let fig-two(sg) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.25
  let sb = 2.4
  line((-1.7 * sx, 0), (1.75 * sx, 0), stroke: st0, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.75 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  let (lo, hi) = if sg > 0 { (0, 2.1) } else { (-1.4, 1.5) }
  line((0, lo), (0, hi), stroke: st0, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  curve(u => (u * sx, bz(u - 0.5) * sb), -1.6, 1.6, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  curve(u => (u * sx, sg * bz(u + 0.5) * sb), -1.6, 1.6, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dash-dotted"))
  curve(u => (u * sx, (bz(u - 0.5) + sg * bz(u + 0.5)) * sb), -1.6, 1.6, stroke: (paint: c.green, thickness: 1.5pt))
  content((0.08, hi), anchor: "west", lab(size: 8pt, fill: c.green)[$B_z$ の合計])
  for (u, tx) in ((-0.5, [$-R \/ 2$]), (0.5, [$R \/ 2$])) {
    line((u * sx, -0.05), (u * sx, 0.05), stroke: st0)
    if sg > 0 { content((u * sx, -0.12), anchor: "north", lab(size: 8pt)[#tx]) } else {
      content((u * sx, if u < 0 { 0.1 } else { -0.1 }), anchor: if u < 0 { "south" } else { "north" }, lab(size: 8pt)[#tx])
    }
  }
})

#solution([6], level: "hyojun", title: [いちばん強く引かれる場所], aim: [磁場の中の小さなコイルにはたらく力を、磁場の傾きとして読むこと。1つの円電流のグラフから、2つの円電流の磁場の性質を、重ね合わせで読み取ること。], fuda: "19-5, 19-10", back: [第5節の円電流の軸の上の磁場、第10節の「場所によって違う磁場の中で受ける力」])[
  #plan[
    力は磁場の強さではなく、磁場の傾き $upright(d) B_z \/ upright(d) z$ で決まります。だから、円電流の軸の上の磁場を微分すれば力がわかり、もう1回微分すれば、力が最大になる場所がわかります。

    (4) では、新しい計算はほとんど要りません。まん中は、2つの円電流のどちらから見ても、中心から $R \/ 2$ の場所です。(3) で描いた2つのグラフの、$z = plus.minus R \/ 2$ での値を足し引きします。
  ]
  #solve[
    #strong[(1)]　円電流の軸の上の磁場は
    $ B_z = (mu_0 I R^2) / (2 (R^2 + z^2)^(3\/2)) $
    です。$z$ で微分します。$(R^2 + z^2)^(-3\/2)$ の微分は $-(3 \/ 2)(R^2 + z^2)^(-5\/2) times 2 z$ なので、力は次のとおりです。
    $ F_z = m (dif B_z) / (dif z) = -(3 mu_0 I m R^2 z) / (2 (R^2 + z^2)^(5\/2)) $
    $z > 0$ では負、$z < 0$ では正なので、力はいつも円電流の中心へ向かいます。中心（$z = 0$）では0です。
    #kotae[大きさ $3 mu_0 I m R^2 abs(z) \/ (2 (R^2 + z^2)^(5\/2))$ で、円電流の中心へ向かう向き。]

    #strong[(2)]　$z$ で決まる部分 $z (R^2 + z^2)^(-5\/2)$ を微分し、$(R^2 + z^2)^(-7\/2)$ でくくります。
    $ (R^2 + z^2)^(-5\/2) - 5 z^2 (R^2 + z^2)^(-7\/2) = (R^2 - 4 z^2) / (R^2 + z^2)^(7\/2) $
    $z > 0$ で0になるのは $z = R \/ 2$ だけで、その手前では正、先では負です。力の大きさは $z = R \/ 2$ で最大です。

    そこでは $R^2 + z^2 = (5 \/ 4) R^2$ で、$(5 \/ 4)^(5\/2) = 25 sqrt(5) \/ 32$ なので
    $ F = (3 mu_0 I m R^2) / 2 times R / 2 times 32 / (25 sqrt(5) R^5) = (24 sqrt(5)) / 125 (mu_0 I m) / R^2 approx 0.429 (mu_0 I m) / R^2 $
    です。最後から2番目の等号では、分母と分子に $sqrt(5)$ をかけました。

    数を入れると、$mu_0 I m \/ R^2 = 1.257 times 10^(-6) times 200 times 0.20 \/ 0.010 approx 5.03 times 10^(-3)$~N なので、$F approx 0.429 times 5.03 times 10^(-3) approx 2.2 times 10^(-3)$~N です。
    #kotae[$z = R \/ 2$ で最大。$F = 24 sqrt(5) mu_0 I m \/ (125 R^2) approx 0.429 mu_0 I m \/ R^2$、数を入れて $2.2 times 10^(-3)$~N。]

    #strong[(3)]　$B_z$ は $z = 0$ で最大値 $mu_0 I \/ (2 R)$ をとる左右対称の山で、遠くで0に近づきます。傾きは $z < 0$ で正、$z > 0$ で負、中心で0で、大きさが最大になるのは (2) の $z = plus.minus R \/ 2$ です（図2）。

    傾きが最大・最小になる場所では、傾きの微分、つまり $upright(d)^2 B_z \/ upright(d) z^2$ が0です。そこは $B_z$ のグラフの曲がり方が変わる場所です。$abs(z) < R \/ 2$ では上に凸の山の形、その外では下に凸のすその形で、力がいちばん強いのは、そのつなぎ目の、いちばん急な坂です。
    #kotae[グラフは図2。力がいちばん強い場所は、$B_z$ の坂がいちばん急で、曲がり方が上に凸から下に凸へ変わる場所。]

    #zu([2], fig-stack, [軸の上の磁場（上、$mu_0 I \/ R$ を単位とする）と、その傾き（下、$mu_0 I \/ R^2$ を単位とする）。赤の破線は $z = plus.minus R \/ 2$。])

    #strong[(4)]　まん中は、$z = -R \/ 2$ の円電流から見ると $+R \/ 2$ の位置、$z = R \/ 2$ の円電流から見ると $-R \/ 2$ の位置です。1つの円電流では、$z = plus.minus R \/ 2$ での磁場はどちらも
    $ (mu_0 I R^2) / 2 times 8 / (5 sqrt(5) R^3) = (4 sqrt(5)) / 25 (mu_0 I) / R approx 0.358 (mu_0 I) / R $
    で、傾きは $minus.plus 0.429 mu_0 I \/ R^2$（$+R \/ 2$ で負、$-R \/ 2$ で正）、$upright(d)^2 B_z \/ upright(d) z^2$ は0です。

    #strong[逆向き]：$z = -R \/ 2$ のほうの電流を逆にすると、その磁場と傾きの符号が変わります。磁場は打ち消し合って0、傾きは同じ符号になって2倍の $0.859 mu_0 I \/ R^2$ です。$z = R \/ 2$ のほうを逆にすると、全体の符号が変わるだけです。

    いちばん急な坂どうしが、同じ向きに重なっています。傾きが最大のところでは、少しずれても傾きはほとんど変わりません。だから、まん中の近くでは傾きがほぼ一定で、磁場は $z$ にほぼ比例します（図3(b)）。

    #strong[同じ向き]：今度は、下り坂と上り坂の、いちばん急なところどうしが重なります。傾きは、$-0.429$ と $+0.429$ が打ち消し合って0になり、坂が消えます。しかも、どちらのグラフもそこでは曲がっていないので、足したグラフも曲がりません。傾きも曲がりも0なので、まん中の近くで磁場は2つ分の $0.716 mu_0 I \/ R$ からほとんど変わらず、ほぼ一様です（図3(a)）。
    #kotae[逆向き：まん中の磁場は0、傾きの大きさは $0.859 mu_0 I \/ R^2$。\ 坂がいちばん急で曲がりが0の場所を重ねるので、逆向きでは坂が2倍になり、同じ向きでは坂が消える。]

    #zu([3], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
        fig-two(1), fig-two(-1),
        [(a) 同じ向き], [(b) 逆向き],
      )
    }, [青の破線は $z = R \/ 2$ の円電流、橙の線は $z = -R \/ 2$ の円電流の磁場。緑の太い線がその和。(a) では上が平らになり、(b) ではまっすぐな坂になる。])
  ]
  #verify(
    unit: [$mu_0 I m \/ R^2$ の単位は $"N/A"^2 times "A" times "A" dot "m"^2\/"m"^2 = "N"$ です。],
    limit: [遠く（$z >> R$）では、(1) の力は $3 mu_0 I m R^2 \/ (2 z^4)$ となり、距離の4乗に反比例します。円電流の磁気モーメント $M = I pi R^2$ を使うと $3 mu_0 M m \/ (2 pi z^4)$ で、一直線に並んだ2つの磁気双極子の力になっています。],
    number: [(4) の「ほぼ」を数で見ます。まん中から $R \/ 10$ ずれた点では、同じ向きの場合、磁場は $0.3153 + 0.4002 = 0.7155$ で、まん中の $0.7155$ と 0.01% しか違いません。逆向きの場合、傾きは $0.4172 + 0.4140 = 0.831$ で、$0.859$ より3%小さいだけです。],
  )
  #pitfall[
    #slip([「磁場がいちばん強い中心で、いちばん強く引かれる」と考える], [小さなコイルの力は、磁場の強さではなく、傾きに比例します。中心は山の頂上なので、傾きは0です。], [中心の両側で力の向きは逆です。向きが入れかわる中心で力が0でないと、つじつまが合いません。])
    #slip([力が最大の条件を $upright(d) B_z \/ upright(d) z = 0$ とする], [$upright(d) B_z \/ upright(d) z$ は力そのものです。力が最大になる条件は、それをもう1回微分したものが0になることです。], [$z = 0$ が答えになり、(1) の式に入れると力が0になってしまいます。])
    #slip([(4) の逆向きの場合、まん中は磁場が0なので、小さなコイルを置いても力がはたらかないとする], [磁場が0でも、傾きは0ではありません。], [問 (2) の数を使うと、力は $2 times 2.16 times 10^(-3) approx 4.3 times 10^(-3)$~N で、1つのときの最大の2倍です。])
  ]
  #further[
    逆向きの2つの間隔を $sqrt(3) R$ に広げると、傾きを2回微分したものもまん中で0になり、傾きがもっと広い範囲で一定になります（傾きの値は、もとの4分の3ほどになります）。場所に比例して強さが変わる磁場は、磁場の値から場所を知るのに使われ、病院の MRI の装置にも、このはたらきをするコイルが入っています。
  ]
]
