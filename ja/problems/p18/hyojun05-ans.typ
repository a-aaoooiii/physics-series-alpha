#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2(a)：導線と像、点 P までの距離 ℓ1・ℓ2
#let fig-img = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.25
  let P = (1.5, 0.75)
  rect((-1.3, -1.75), (2.7, 0), fill: luma(228), stroke: none)
  line((-1.3, 0), (2.7, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, h), (0, -h), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, h), P, stroke: (paint: c.red, thickness: 0.8pt))
  line((0, -h), P, stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  circle(P, radius: 0.045, fill: c.ink, stroke: none)
  content((P.at(0) + 0.08, P.at(1)), anchor: "west", lab[P])
  content((0.85, 1.12), anchor: "south", lab(fill: c.red)[$ell_1$])
  content((1.05, -0.32), anchor: "west", lab(fill: c.blue)[$ell_2$])
  circle((0, h), radius: 0.12, fill: c.red-l, stroke: (paint: c.red, thickness: 0.9pt))
  content((-0.2, h), anchor: "east", lab(fill: c.red)[$lambda$])
  circle((0, -h), radius: 0.12, fill: white, stroke: (paint: c.blue, thickness: 0.9pt, dash: "densely-dotted"))
  content((0.2, -h - 0.06), anchor: "west", lab(size: 8pt, fill: c.blue)[$-lambda$（像）])
  content((-0.08, h / 2), anchor: "east", lab[$h$])
  content((-0.08, -h / 2), anchor: "east", lab[$h$])
})
// 図2(b)：地面の面電荷密度の大きさ 1 / (1 + (x/h)²)。色をつけた部分が |x| < h（全体の半分）
#let fig-sig = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.72, 1.9)
  let f(u) = 1 / (1 + u * u)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-sx, 0), ..range(41).map(i => ((-1 + i / 20) * sx, f(-1 + i / 20) * sy)), (sx, 0), close: true, fill: c.blue-l, stroke: none)
  line((-3.7 * sx, 0), (3.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.22 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.8 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.22 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$abs(sigma)$])
  curve(u => (u * sx, f(u) * sy), -3.5, 3.5, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  for (u, t) in ((-1, [$-h$]), (1, [$h$])) {
    line((u * sx, 0), (u * sx, f(u) * sy), stroke: (paint: c.blue, thickness: 0.6pt))
    content((u * sx, -0.1), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0.12, sy + 0.05), anchor: "south-west", lab(size: 8pt)[$lambda \/ (pi h)$])
  content((0, 0.42 * sy), anchor: "center", lab(size: 8pt, fill: c.blue)[半分])
})

#solution([5], level: "hyojun", title: [地面の上の長い電線], aim: [線の電荷の像を置いて、ポテンシャル・静電容量・面電荷・力を続けて求めること。同じ力を、像と仮想仕事の2つの道で確かめること。], fuda: "18-2, 18-4, 18-5, 17-3", back: [第2節の静電容量を求める手順、第4節の仮想仕事の方法、第5節の接地した平面の像、第17巻第3節の線電荷の電場])[
  #plan[
    点電荷のときと同じように、地面の下の鏡の位置に、逆符号の線の電荷を置きます。直線の電荷のポテンシャルは、2点の差として、電場の積分から求めます。2本分を足すと、地面を基準にした値が決まります。

    面電荷は地面のすぐ上の電場から、力は像の電場から求めます。仮想仕事では、$V$ を一定にするので、力はエネルギーの増える向きにはたらきます。
  ]
  #solve[
    #strong[(1)]　地面の下、深さ $h$ のところに、長さあたり $-lambda$ の像を、導線と平行に置きます（図2(a)）。点 P から、導線の軸までの距離を $ell_1$、像までの距離を $ell_2$ とします。

    1本の直線の電荷 $lambda$ について、距離 $s$ の点と、基準の距離 $s_0$ の点のポテンシャルの差は、電場の積分で
    $ integral_s^(s_0) lambda / (2 pi epsilon_0 s') dif s' = lambda / (2 pi epsilon_0) ln s_0 / s $
    です。導線の分は $s = ell_1$、像の分は $s = ell_2$ で $lambda$ を $-lambda$ にかえたものです。基準の距離はどちらも $s_0 = h$ にとります。足すと $ln h$ が消えて、次の式になります。
    $ phi = lambda / (2 pi epsilon_0) (ln h / ell_1 - ln h / ell_2) = lambda / (2 pi epsilon_0) ln ell_2 / ell_1 $

    地面の上では $ell_1 = ell_2$ なので、$phi = 0$ です。像は地面の下にあるので、地面より上の電荷は導線の電荷だけのままです。遠くでは $ell_2 \/ ell_1$ が1に近づき、$phi$ は0に近づきます。条件がそろったので、一意性から、これが地面より上の解です。

    導線の表面では、$ell_1 = a$ です。$a$ は $h$ よりずっと小さいので、像までの距離は、表面のどこでもほぼ $ell_2 = 2 h$ で、ポテンシャルは一定とみなせます。したがって
    $ V = lambda / (2 pi epsilon_0) ln (2 h) / a, quad C = lambda / V = (2 pi epsilon_0) / (ln(2 h \/ a)) $
    が求める答えです。
    #kotae[$phi = (lambda \/ (2 pi epsilon_0)) ln(ell_2 \/ ell_1)$、$V = (lambda \/ (2 pi epsilon_0)) ln(2 h \/ a)$、$C = 2 pi epsilon_0 \/ ln(2 h \/ a)$。]

    #zu([2], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
        fig-img, fig-sig,
        [(a) 導線と像], [(b) 地面の面電荷密度の大きさ],
      )
    }, [(a) 地面を鏡にした位置に、逆符号の像を置く。(b) 真下でいちばん濃く、$abs(x) < h$ の部分（色）に、全体の半分がある。])

    #strong[(2)]　真下の線から $x$ の、地面のすぐ上の点を考えます。導線までの距離も像までの距離も $ell = sqrt(x^2 + h^2)$ なので、2つの電場の大きさは、どちらも $lambda \/ (2 pi epsilon_0 ell)$ です。導線の電場は導線から遠ざかる向き、像の電場は像へ向かう向きなので、水平の成分は打ち消し合い、下向きの成分が足し合わさります。下向きの成分の割合は $h \/ ell$ なので、上向きを正として
    $ E_z = -2 times lambda / (2 pi epsilon_0 ell) times h / ell = -(lambda h) / (pi epsilon_0 (x^2 + h^2)) $
    です。地面の外向きの法線は上向きなので、面電荷密度はこれに $epsilon_0$ をかけたものです。
    $ sigma(x) = -(lambda h) / (pi (x^2 + h^2)) $

    導線の長さあたりの合計は、これを $x$ で積分したものです。$x = h tan u$ とおきます。$tan u$ の微分は $1 \/ cos^2 u$ で、$x^2 + h^2$ は $h^2 \/ cos^2 u$ なので、次のように簡単になります。
    $ (h dif x) / (x^2 + h^2) = (h^2 \/ cos^2 u) / (h^2 \/ cos^2 u) dif u = upright(d) u $
    $x$ が $-infinity$ から $infinity$ まで動くとき、$u$ は $-pi \/ 2$ から $pi \/ 2$ まで動くので
    $ integral_(-infinity)^infinity sigma dif x = -lambda / pi integral_(-pi \/ 2)^(pi \/ 2) dif u = -lambda $
    です。導線から出た電場の流線は、すべて地面に着きます。$abs(x) < h$ は $abs(u) < pi \/ 4$ にあたり、幅がちょうど半分なので、ここに半分の電荷があります（図2(b)）。
    #kotae[$sigma = -lambda h \/ (pi (x^2 + h^2))$。合計は $-lambda$ で、$abs(x) < h$ に半分。]

    #strong[(3)]　像は導線から $2 h$ の距離にあり、導線の場所に大きさ $lambda \/ (2 pi epsilon_0 times 2 h)$ の下向きの電場をつくります。導線の長さあたりの電荷は $lambda$ なので、長さあたりの力は下向きで、大きさは次のとおりです。
    $ f = lambda times lambda / (4 pi epsilon_0 h) = lambda^2 / (4 pi epsilon_0 h) $

    仮想仕事では、長さあたりの静電エネルギーは $U = C V^2 \/ 2$ です。$V$ を一定に保つとき、高さ $h$ が増える向き（上向き）の力は $+partial U \/ partial h$ です。$ln(2 h \/ a)$ を $h$ で微分すると $1 \/ h$ なので
    $ V^2 / 2 (dif C) / (dif h) = V^2 / 2 times (-(2 pi epsilon_0) / (h (ln(2 h \/ a))^2)) = -(pi epsilon_0 V^2) / (h (ln(2 h \/ a))^2) $
    です。(1) の $V \/ ln(2 h \/ a) = lambda \/ (2 pi epsilon_0)$ を入れると
    $ -(pi epsilon_0) / h times lambda^2 / (4 pi^2 epsilon_0^2) = -lambda^2 / (4 pi epsilon_0 h) $
    で、負なので下向き、大きさも像からの力と一致します。
    #kotae[下向きに $lambda^2 \/ (4 pi epsilon_0 h)$。2つの方法で一致する。]

    #strong[(4)]　$2 h \/ a = 20 \/ 0.010 = 2000 = 2 times 10^3$ なので、$ln 2000 = 0.693 + 3 times 2.303 approx 7.60$ です。これを、長さあたりの静電容量の式に入れます。
    $ C = (2 pi times 8.85 times 10^(-12)) / 7.60 approx 7.3 times 10^(-12) "F/m" $

    電場は、$lambda \/ (2 pi epsilon_0) = V \/ ln(2 h \/ a)$ を使って $V$ で書きます。真下の地面では、(2) の式で $x = 0$ として
    $ lambda / (pi epsilon_0 h) = (2 V) / (h ln(2 h \/ a)) = (2 times 1.0 times 10^5) / (10 times 7.60) approx 2.6 times 10^3 "V/m" $
    です。導線の表面では
    $ lambda / (2 pi epsilon_0 a) = V / (a ln(2 h \/ a)) = (1.0 times 10^5) / (0.010 times 7.60) approx 1.3 times 10^6 "V/m" $
    です。導線の表面のほうが $h \/ (2 a) = 500$ 倍も強く、空気の放電の目安 $3 times 10^6$~V/m に近いのは導線の表面です。
    #kotae[7.3 pF/m、地面 $2.6 times 10^3$~V/m、導線の表面 $1.3 times 10^6$~V/m。放電が先に始まるのは、導線の近く。]
  ]
  #verify(
    unit: [$lambda^2 \/ (epsilon_0 h)$ は、(C/m)² ÷ (C²/(N·m²) × m) = N/m で、長さあたりの力です。$C$ は $epsilon_0$ と同じ F/m です。],
    limit: [$h$ を大きくすると、静電容量も力も0に近づきます。地面が遠いほど、導線は地面の影響を受けなくなります。ただし、静電容量は対数でしか減らず、$h$ を10倍の 100 m にしても約 0.77 倍にしかなりません。],
    number: [導線の場所での像の電場は $lambda \/ (4 pi epsilon_0 h)$ です。これは、導線の表面の電場 $lambda \/ (2 pi epsilon_0 a)$ の $a \/ (2 h)$ 倍、つまり2000分の1です。導線のまわりの電荷が、ほぼ一様に広がるとしてよかったことがわかります。],
  )
  #pitfall[
    #slip([像を忘れ、導線のポテンシャルを $(lambda \/ (2 pi epsilon_0)) ln(h \/ a)$ とする], [導線の電荷だけでは、地面のポテンシャルは一定になりません。], [静電容量が約 8.0 pF/m と少し大きくなります。$h$ で微分すると同じ $1 \/ h$ なので、(3) の2つの力は一致してしまい、そこでは気づけません。地面の上の2点で、導線の分だけのポテンシャルをくらべます。])
    #slip([像から受ける力の距離を $h$ とする], [像があるのは、地面ではなく、地面の下の深さ $h$ のところです。], [力が2倍の $lambda^2 \/ (2 pi epsilon_0 h)$ になり、仮想仕事の結果と合いません。])
    #slip([導線と像のポテンシャルの差で $lambda$ を割る], [本物の2つの導体は、導線と地面です。像は、地面の電荷の代わりです。], [差が $2 V$ になり、静電容量が半分の約 3.7 pF/m になります。])
  ]
  #further[
    導線の表面の電場は、ほぼ $a$ に反比例します。地面より何十万 V も高いポテンシャルで電気を送る電線で、同じ向きの電線を何本か、間をあけて束ねて張ることがあるのは、束全体が太い導線の代わりになって、表面の電場を弱められるからです。
  ]
]
