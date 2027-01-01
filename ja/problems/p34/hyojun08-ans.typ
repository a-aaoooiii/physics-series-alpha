#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：P = 9.16u + 118.5 の直線と、上下に σ_P(u) = 0.20√(1/5 + u²/10) を30倍に拡大してつけた帯。点は測定値
#let fig-band = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let sy = 0.031
  let X(u) = (u + 13.6) * sx
  let L(u) = 9.16 * u + 118.5
  let W(u) = 30 * 0.20 * calc.sqrt(0.2 + u * u / 10)
  let st = (paint: c.sub, thickness: 0.5pt)
  let u0 = -118.5 / 9.16
  let us = range(61).map(i => u0 + (2.4 - u0) * i / 60)
  let up = us.map(u => (X(u), (L(u) + W(u)) * sy))
  let dn = us.rev().map(u => (X(u), (L(u) - W(u)) * sy))
  line(..up, ..dn, close: true, fill: c.blue-l, stroke: none)
  line(..up, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  line(..dn, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  line((X(-13.6) - 0.1, 0), (X(2.4) + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(2.4) + 0.57, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$u$])
  line((X(0), -0.1), (X(0), 150 * sy + 0.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(0), 150 * sy + 0.16), anchor: "south", lab(size: 8pt, fill: c.sub)[$P$（kPa）])
  for (k, s) in ((-10, [$-10$]), (-8, [$-8$]), (-6, [$-6$]), (-4, [$-4$]), (-2, [$-2$]), (0, [0]), (2, [2])) {
    line((X(k), -0.06), (X(k), 0.06), stroke: st)
    content((X(k), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  for k in (50, 100) {
    line((X(0) - 0.06, k * sy), (X(0) + 0.06, k * sy), stroke: st)
    content((X(0) + 0.12, k * sy - 0.02), anchor: "west", lab(size: 8pt, fill: c.sub)[#k])
  }
  line((X(u0), 0), (X(2.4), L(2.4) * sy), stroke: (paint: c.blue, thickness: 1.2pt))
  for (u, p) in ((-2, 100.3), (-1, 109.2), (0, 118.6), (1, 127.4), (2, 137.0)) {
    circle((X(u), p * sy), radius: 0.07, fill: c.orange, stroke: none)
  }
  circle((X(u0), 0), radius: 0.07, fill: c.red, stroke: none)
  content((X(u0) + 0.3, -0.92), anchor: "north", lab(size: 8.5pt, fill: c.red)[$u_0 approx -12.94$（$t_0 approx -273$ ℃）])
  let dm = (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35)
  line((X(-2), -0.62), (X(2), -0.62), stroke: (paint: c.orange, thickness: 0.6pt), mark: dm)
  content((X(0), -0.78), anchor: "north", lab(size: 8pt, fill: c.orange)[測った範囲（0〜100 ℃）])
  content((X(-5.6), 34 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[帯の幅は30倍に拡大])
})

#solution([8], level: "hyojun", title: [直線を外へ延ばして、絶対零度を言い当てる], aim: [最小2乗法の直線の値が、測った範囲から離れるほど不確かになることを式で表すこと。どこで測ると遠くまで言い当てられるかを判断すること。], fuda: "34-9, 34-10", back: [第9節の共分散と1次式の分散、第10節の最小2乗法と傾きのばらつき、第32巻第2節の理想気体])[
  #plan[
    横軸を取りかえるのは、$u$ の平均を0にするためです。平均が0なら最小2乗法の計算が軽くなり、傾き $alpha$ と真ん中の高さ $beta$ のばらつきが、別々に扱えるようになります。

    直線の値 $alpha u + beta$ のばらつきは、$alpha$ と $beta$ のばらつきを誤差の伝播で合わせて出します。圧力の向きのばらつきは、直線の傾きで割ると、温度の向きのばらつきに直せます。
  ]
  #solve[
    #strong[(1)]　横軸の値は、小さいほうから順に $u = -2, -1, 0, 1, 2$ になります。和は $sum u_i = 0$、2乗の和は $sum u_i^2 = 4 + 1 + 0 + 1 + 4 = 10$ です。残差の2乗の和 $sum (P_i - alpha u_i - beta)^2$ を $alpha$ と $beta$ で偏微分して0とおくと
    $ sum u_i P_i = alpha sum u_i^2 + beta sum u_i = 10 alpha, quad sum P_i = alpha sum u_i + 5 beta = 5 beta $
    と、2つの式が別々に解けます。
    $ alpha = (-2 times 100.3 - 109.2 + 127.4 + 2 times 137.0) / 10 = 91.6 / 10 = 9.16, quad beta = 592.5 / 5 = 118.5 $
    単位はどちらも kPa です。$P = 0$ になる点は、次のとおりです。
    $ u_0 = -beta / alpha = -118.5 / 9.16 approx -12.937, quad t_0 = 25 (u_0 + 2) approx -273.4 $
    #kotae[$P = 9.16 u + 118.5$（kPa）。$u_0 approx -12.94$、$t_0 approx -273$ ℃。]

    #strong[(2)]　$alpha = sum (u_i \/ 10) P_i$、$beta = sum (1 \/ 5) P_i$ は、どちらも $P_i$ の1次式です。平均からのずれどうしをかけて期待値をとると、違う番号の $P_i$ と $P_j$ は独立なので0になり、同じ番号の積だけが $sigma^2$ を残します。
    $ sigma_(alpha beta) = sum_i u_i / 10 dot 1 / 5 dot sigma^2 = sigma^2 / 50 sum_i u_i = 0 $
    横軸の真ん中を $u = 0$ にとったおかげで、共分散が0になりました。それぞれの分散は
    $ sigma_alpha^2 = sigma^2 sum_i (u_i / 10)^2 = sigma^2 / 10, quad sigma_beta^2 = 5 times (1 / 5)^2 sigma^2 = sigma^2 / 5 $
    です。$alpha u + beta$ は、係数が $u$ と1の1次式で、共分散の項がないので
    $ sigma_P (u)^2 = u^2 sigma_alpha^2 + sigma_beta^2 = sigma^2 (1 / 5 + u^2 / 10) $
    です。平方根をとると、示したい式になります。

    値は、$sigma = 0.20$~kPa をかけて求めます。
    - $u = 0$：$0.20 sqrt(0.2) approx 0.09$~kPa
    - $u = plus.minus 2$：$0.20 sqrt(0.2 + 0.4) approx 0.15$~kPa
    - $u = u_0$：$u_0^2 \/ 10 approx 16.7$ なので、$0.20 sqrt(16.9) approx 0.82$~kPa

    帯は、測った範囲の真ん中でいちばん細く、左右へ離れるほど太くなります（図1）。1つの測定のばらつきは 0.20 kPa なので、測った範囲の中では、直線の値のほうが、1回の測定より確かです。範囲の外では、傾きのわずかなずれが、離れた距離の分だけ拡大されます。
    #kotae[$sigma_(alpha beta) = 0$ なので、$sigma_P (u)^2 = u^2 sigma^2 \/ 10 + sigma^2 \/ 5$。$u = 0, plus.minus 2, u_0$ で0.09、0.15、0.82 kPa。帯は $u = 0$ でくびれる。]
    #zu([1], fig-band, [測定値（点）と、最小2乗法の直線。帯は、直線の値のばらつき $plus.minus sigma_P (u)$ を30倍に拡大したもの。])

    #strong[(3)]　$u_0$ のところで、直線の高さは $plus.minus 0.82$~kPa だけ上下にばらつきます。直線の傾きは、$u$ が1変わると 9.16 kPa なので、温度で 1 ℃ あたり $9.16 \/ 25 approx 0.366$~kPa です。高さが 0.82 kPa 変わると、横軸と交わる位置は
    $ sigma_(t_0) approx 0.82 / 0.366 approx 2.2 "℃" $
    だけ動きます。傾き $alpha$ もばらつきますが、その影響は $sigma_P (u_0)$ の中の $u_0^2 sigma_alpha^2$ に、もう入っています。だから、割るときの傾きは 9.16 kPa のままで済みます。$t_0 = -273 plus.minus 2$ ℃ です。
    #kotae[$t_0 = -273 plus.minus 2$ ℃（$plus.minus$ のあとは標準偏差）。]

    #strong[(4)]　#strong[案ア]では、それぞれの温度で4回の平均をとると、圧力のばらつきが $sigma \/ sqrt(4) = sigma \/ 2$ になります。ほかは同じなので、$t_0$ のばらつきは半分の約 1.1 ℃ です。

    #strong[案イ]では、温度を50で割って、$u' = t \/ 50$ とおきます。$u'$ の値は $-2, -1, 0, 1, 2$ となり、(2) の式がそのまま使えます。$t_0 approx -273$ ℃ は $u'_0 approx -5.46$ なので、$(u'_0)^2 \/ 10 approx 2.98$ で、高さのばらつきは $0.20 sqrt(3.18) approx 0.36$~kPa です。同じ気体なので、1 ℃ あたりの傾きは 0.366 kPa のままです。割り算すると、次のようになります。
    $ sigma_(t_0) approx (0.20 times 1.78) / 0.366 approx 1.0 "℃" $

    案イは、たった5回で、20回測る案アより良くなります。もとの測り方では、真ん中の 50 ℃ から $-273$ ℃ まで、323 ℃ も延ばします。測った範囲の半分の幅 50 ℃ の6.5倍です。案イでは、真ん中が 0 ℃ なので延ばすのは 273 ℃ で、半分の幅 100 ℃ の2.7倍で済みます。回数を4倍にしても半分にしかならないばらつきが、測る場所を変えるだけで半分より小さくなるのです。
    #kotae[案アは約 1.1 ℃、案イは約 1.0 ℃。測る範囲を広げて、延ばす距離を短くした案イが、少ない回数で得。]
  ]
  #verify(
    unit: [$alpha$ と $beta$ は kPa、$u$ には単位がないので、$sigma_P$ は kPa です。それを kPa/℃ の傾きで割ると、℃ になります。],
    limit: [測定のばらつき $sigma$ を0にすると、$sigma_P$ も $sigma_(t_0)$ も0です。また、$u = 0$ では $sigma_P = sigma \/ sqrt(5)$ で、5回の測定の平均のばらつきと同じです。],
    number: [直線からの残差は、順に0.12、$-0.14$、0.10、$-0.26$、0.18 kPa です。合計は0で、2乗の和を $5 - 2 = 3$ で割ると $0.144 \/ 3 = 0.048$、平方根は約 0.22 kPa です。与えられた $sigma = 0.20$~kPa と、ちょうど合う大きさです。],
  )
  #pitfall[
    #slip([(3) で、$t = 0$ の切片と傾きを独立とみなして、$t_0 = -$（切片）$\/$（傾き）に誤差の伝播を使う], [$t = 0$（$u = -2$）は、測った範囲の真ん中ではありません。傾きが大きく出たときは切片が小さく出るので、2つの共分散は負です。], [ばらつきが約 1.9 ℃ と、小さく出ます。負の共分散の項を入れると、2.2 ℃ に戻ります。])
    #slip([$t_0$ のばらつきを、測定のばらつき 0.20 kPa を傾きで割って求める], [0.20 kPa は1回の測定のばらつきで、延ばした先の直線の高さのばらつきではありません。], [約 0.5 ℃ となり、$t_0$ がどれだけ遠くても同じ値になってしまいます。遠くへ延ばすほど不確かになるはずです。])
  ]
  #further[
    実際に認められている絶対零度は $-273.15$ ℃ で、$-273 plus.minus 2$ ℃ の範囲に入っています。ただし、この $plus.minus$ は「気体が理想気体の直線にのる」ことが前提です。直線からの曲がりがあれば、回数をいくら増やしても、そのずれは減りません。第63巻第1節「測定と不確かさ」では、ばらつきとは別のこのようなずれを、分けて扱います。
  ]
]
