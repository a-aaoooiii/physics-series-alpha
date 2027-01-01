#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：z 軸の上の電場の大きさ E(z)/E(0)。近似なしの式：E ∝ (h − z)/(1 + (h − z)²)^{3/2} + (h + z)/(1 + (h + z)²)^{3/2}（a = 1）
#let f1(s) = s / calc.pow(1 + s * s, 1.5)
#let ez(z, h) = (f1(h - z) + f1(h + z)) / (2 * f1(h))
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.4
  let y0 = 0.86
  let sy = 21
  let Y(v) = (v - y0) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((0, Y(0.99)), (0.85 * sx, Y(1.01)), fill: c.gray-l, stroke: none)
  line((-0.15, 0), (0.92 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(1.025)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.92 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z \/ a$])
  content((0, Y(1.025) + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[原点の電場との比])
  for (k, t) in ((0.2, [$0.2$]), (0.4, [$0.4$]), (0.6, [$0.6$]), (0.8, [$0.8$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (k, t) in ((0.9, [$0.90$]), (0.95, [$0.95$]), (1.0, [$1$])) {
    line((-0.06, Y(k)), (0.06, Y(k)), stroke: st)
    content((-0.12, Y(k)), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  fplot(z => Y(ez(z, calc.sqrt(1.5))), 0, 0.745, sx: sx, sy: 1, n: 90, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(z => Y(ez(z, 1.0)), 0, 0.52, sx: sx, sy: 1, n: 90, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((0.66 * sx, Y(0.955)), anchor: "west", lab(fill: c.blue)[$h = 1.22 a$])
  content((0.36 * sx, Y(0.925)), anchor: "east", lab(fill: c.orange)[$h = a$])
  for (z, col) in ((0.39, c.blue), (0.163, c.orange)) {
    line((z * sx, 0), (z * sx, Y(0.99)), stroke: (paint: col, thickness: 0.6pt, dash: "dotted"))
    circle((z * sx, Y(0.99)), radius: 0.055, fill: col, stroke: none)
  }
})

#solution([5], level: "hatten", title: [2つの帯電した輪で、一様な電場を作る], aim: [軸の上の値を母関数の形に読みかえて、軸の外まで広げること。級数のどの項を消せば電場が一様になるかを見つけ、残った項で範囲を見積もること。], fuda: "26-7, 26-8, 26-10, 17-8", back: [第8節の母関数、第10節の「$z$ 軸の上の値から、全体を求める」方法、第7節のルジャンドル多項式、第17巻のポテンシャルの重ね合わせ])[
  #plan[
    軸の上の点から輪までの距離は、輪のどこでも同じです。その距離を、原点から輪までの距離 $R$ と、輪を見る向きの角で書くと、母関数の形になります。軸の上の級数の各項に $P_l (cos theta)$ をかければ、軸の外の値です。

    一様な電場のポテンシャルは $r cos theta$ に比例し、これは $l = 1$ の項です。ほかの項はどれも電場を一様でなくします。原点の近くでずれをほぼ決めるのは、$l = 1$ の次に残る項なので、それが0になる間隔を選びます。
  ]
  #solve[
    #strong[(1)]　原点から輪の上の点までの距離を $R = sqrt(a^2 + h^2)$、$z$ 軸の正の向きから測った、上の輪の点の角を $alpha$ とします（$cos alpha = h \/ R$、$sin alpha = a \/ R$）。軸の上の点 $z$ から上の輪までの距離の2乗は、次のとおりです。
    $ a^2 + (z - h)^2 = R^2 - 2 h z + z^2 = R^2 [1 - 2 cos alpha z / R + (z / R)^2] $
    上の輪だけのポテンシャルは、$Q \/ (4 pi epsilon_0)$ をこの距離で割ったものです。$t = z \/ R$、$x = cos alpha$ とおくと母関数の形なので、$abs(z) < R$ で次のように展開できます。
    $ Q / (4 pi epsilon_0 R) dot 1 / sqrt(1 - 2 x t + t^2) = Q / (4 pi epsilon_0 R) sum_(l = 0)^infinity P_l (cos alpha) (z / R)^l $

    下の輪は、電荷が $-Q$ で、輪を見る角の $cos$ が $-cos alpha$ です。$P_l (-x) = (-1)^l P_l (x)$ なので、下の輪の級数は、上の輪の級数の $-(-1)^l$ 倍です。2つを足すと、偶数の $l$ は打ち消し合い、奇数の $l$ は2倍になります。

    原点の近くには電荷がなく、ポテンシャルは方位角によりません。だから $sum A_l r^l P_l (cos theta)$ と書け、軸の上（$cos theta = 1$、$r = z$）の値から $A_l$ が読みとれます。
    $ phi = (2 Q) / (4 pi epsilon_0 R) sum_(l = 1, 3, 5, dots) P_l (cos alpha) (r / R)^l P_l (cos theta) $
    使えるのは、いちばん近い電荷までの距離より内側、$r < R$ です。

    #kotae[$R = sqrt(a^2 + h^2)$、$cos alpha = h \/ R$ として、$r < R$ で\ $phi = [2 Q \/ (4 pi epsilon_0 R)] sum_(l = 1, 3, 5, dots) P_l (cos alpha) (r \/ R)^l P_l (cos theta)$。]

    #strong[(2)]　$l = 1$ の項は $r cos theta = z$ に比例し、これだけなら電場はどこでも一様です。一様でなくする項は $l = 3, 5, dots$ で、その電場は、$l = 1$ の電場に比べて $(r \/ R)^(l - 1)$ の割合で大きくなります。原点の近くでずれをほぼ決めるのは $l = 3$ の項で、ずれは $r^2$ に比例します。これを消せば、ずれは $l = 5$ の項の $r^4$ に比例します。
    $ P_3 (cos alpha) = (5 cos^3 alpha - 3 cos alpha) / 2 = 0 quad "より" quad cos^2 alpha = 3 / 5 $
    $cos alpha = 0$ も解ですが、$h = 0$ で2つの輪が重なり、電場がなくなるので使えません。$cos^2 alpha = h^2 \/ (a^2 + h^2)$ を入れて、$h$ について解きます。
    $ 5 h^2 = 3 (a^2 + h^2) quad "より" quad h = sqrt(3 / 2) a approx 1.22 a $

    原点の電場は、$l = 1$ の項だけで決まります。$E_z = -partial phi \/ partial z$ から、次のようになります。
    $ E_z = -(2 Q cos alpha) / (4 pi epsilon_0 R^2) $
    負なので、向きは $-z$、つまり正の輪から負の輪への向きです。$R^2 = a^2 + 3 a^2 \/ 2 = 5 a^2 \/ 2$ と $cos alpha = sqrt(3 \/ 5) approx 0.775$ を入れて、大きさ $E_0$ を求めます。
    $ E_0 = Q / (4 pi epsilon_0 a^2) dot 4 / 5 sqrt(3 / 5) approx 0.620 Q / (4 pi epsilon_0 a^2) $

    #kotae[$h = sqrt(3 \/ 2) a approx 1.22 a$。原点の電場は、$-z$ の向き（正の輪から負の輪へ）で、$Q \/ (4 pi epsilon_0 a^2)$ の約 $0.620$ 倍。]

    #strong[(3)]　軸の上の電場は、$phi$ の級数で $r = z$、$cos theta = 1$ として、$z$ で微分して求めます。$z^l$ の微分で $l$ が前に出ます。原点の値との比は、$l = 1$ の項で割ったものです。
    $ E / E_0 = 1 + (3 P_3 (cos alpha)) / (cos alpha) (z / R)^2 + (5 P_5 (cos alpha)) / (cos alpha) (z / R)^4 + dots $

    #strong[$h = sqrt(3 \/ 2) a$ のとき]　$P_3 (cos alpha) = 0$ なので、次に残るのは $l = 5$ の項です。$cos^2 alpha = 0.6$ を入れます。
    $ (P_5 (cos alpha)) / (cos alpha) = (63 times 0.36 - 70 times 0.6 + 15) / 8 = -0.54, quad E / E_0 approx 1 - 2.7 (z / R)^4 $
    差が 1% になるのは、$(z \/ R)^4 = 0.01 \/ 2.7 = 1 \/ 270$ のときです。$R = sqrt(2.5) a approx 1.58 a$ を使います。
    $ abs(z) <= R / 270^(1 \/ 4) approx (1.58 a) / 4.05 approx 0.39 a $

    #strong[$h = a$ のとき]　$cos^2 alpha = 1 \/ 2$、$R = sqrt(2) a$ です。$P_3$ の項が残ります。
    $ (3 P_3 (cos alpha)) / (cos alpha) = 3 / 2 (5 / 2 - 3) = -3 / 4, quad E / E_0 approx 1 - 3 / 4 (z / R)^2 $
    差が 1% になるのは、$(z \/ R)^2 = 0.01 \/ 0.75$ のときです。
    $ abs(z) <= (0.1 R) / sqrt(0.75) approx (0.1 times 1.41 a) / 0.866 approx 0.16 a $

    間隔を選ぶだけで、一様とみなせる範囲が約2.4倍に広がります。図2は、級数を使わずに計算した、軸の上の電場です。原点の近くが平らになっています。

    #zu([2], fig2, [$z$ 軸の上の電場の大きさと、原点での値との比（近似なし）。灰色の帯は、差が 1% 以内の範囲。点は、(3) で見積もった範囲の端。])

    #kotae[$h = sqrt(3 \/ 2) a$ では $E approx E_0 [1 - 2.7 (z \/ R)^4]$ で $abs(z) <= 0.39 a$。$h = a$ では $E approx E_0 [1 - 0.75 (z \/ R)^2]$ で $abs(z) <= 0.16 a$ しかない。]
  ]
  #verify(
    unit: [$r \/ R$ と $P_l$ には単位がないので、$phi$ は $Q \/ (4 pi epsilon_0 R)$ と同じ V です。$E_0$ は $Q \/ (4 pi epsilon_0 a^2)$ と同じ V/m です。],
    limit: [$h -> 0$ では $cos alpha -> 0$ で、奇数の $l$ の $P_l (0)$ は0なので、$phi -> 0$ です（2つの輪が重なって打ち消し合います）。$h$ が $a$ よりずっと大きいと、$cos alpha -> 1$、$R -> h$ で、原点の電場は $2 Q \/ (4 pi epsilon_0 h^2)$ となり、$z = plus.minus h$ の2つの点電荷の電場に戻ります。],
    number: [原点の電場を、クーロンの法則で直接求めます。輪の小さな部分がつくる電場の $z$ 成分の割合は $h \/ R = cos alpha$ なので、2つの輪で $2 Q cos alpha \/ (4 pi epsilon_0 R^2)$ となり、(2) と同じです。],
  )
  #pitfall[
    #slip([(1) で、下の輪の角の符号を忘れ、偶数の $l$ が残る], [下の輪は、原点から見て $cos$ が $-cos alpha$ の向きにあり、$P_l (-x) = (-1)^l P_l (x)$ がかかります。], [原点の値が0になりません。電荷は $z = 0$ の面について符号だけが逆なので、その面の上では $phi = 0$ のはずです。])
    #slip([(2) で、原点の電場がいちばん強くなる間隔を選ぶ], [強さと一様さは別のことです。いちばん強いのは $h = a \/ sqrt(2)$ のときですが、$P_3$ の項が残ります。], [このとき $E approx E_0 [1 - 2 (z \/ R)^2]$ で、1% 以内の範囲は $abs(z) <= 0.087 a$ と、$h = a$ のときよりせまくなります。])
    #slip([(3) で、電場でなく、ポテンシャルの項の比 $0.54 (z \/ R)^4$ を 1% とおく], [電場は微分なので、$l = 5$ の項には5がかかります。], [範囲が $0.58 a$ になります。その点の電場は、同じ近似の式で約 5% ずれています。])
  ]
  #further[
    ずれを 1% まで許すなら、範囲はもっと広げられます。$h approx 1.34 a$ として $l = 3$ の項を少し残すと、$l = 5$ の項と打ち消し合い、$abs(z) <= 0.63 a$ までになります（近似なしの計算）。

    輪に同じ向きの電流を流して一様な磁場を作るときも、考え方は同じです。このときは $h = a \/ 2$、つまり輪の間隔が半径と等しいときに、軸の上の磁場の $z^2$ の項が消えます。帯電した輪でも、2組にふやして、輪の向き（角 $alpha$）と電荷の比を選べば、$l = 3$ と $l = 5$ の項を両方とも消せます。
  ]
]
