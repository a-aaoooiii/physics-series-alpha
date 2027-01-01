#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：網のところの角。角は見やすいように大きく描く（sin α1 = 0.6、sin α2 = 0.3）
#let fig-angle = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a1, a2) = (36.87deg, 17.46deg)
  // 法線を水平に、網を鉛直に描く
  line((-0.06, -1.5), (-0.06, 1.5), stroke: (paint: c.ink, thickness: 1.1pt, dash: (2.2pt, 1.4pt)))
  line((0.06, -1.5), (0.06, 1.5), stroke: (paint: c.ink, thickness: 1.1pt, dash: (2.2pt, 1.4pt)))
  line((-2.6, 0), (3.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((3.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[網の法線])
  let L1 = 1.5
  let L2 = 3.0
  let s1 = (-L1 * calc.cos(a1), L1 * calc.sin(a1))
  let e2 = (L2 * calc.cos(a2), -L2 * calc.sin(a2))
  arr(s1, (-0.03, 0.02), color: c.blue, w: 1.3pt)
  arr((0.03, -0.01), e2, color: c.blue, w: 1.3pt)
  // 網にそう成分（緑）
  arr((s1.at(0), s1.at(1)), (s1.at(0), 0), color: c.green, w: 1pt)
  arr((e2.at(0), 0), e2, color: c.green, w: 1pt)
  content((s1.at(0) - 0.1, 0.45), anchor: "east", lab(size: 8pt, fill: c.green)[同じ長さ])
  content((e2.at(0) + 0.1, -0.48), anchor: "west", lab(size: 8pt, fill: c.green)[同じ長さ])
  content((-0.66, 0.62), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$v_1$])
  content((1.75, -0.62), anchor: "north", lab(size: 8pt, fill: c.blue)[$v_2$])
  curve(t => (-0.6 * calc.cos(t * 1deg), 0.6 * calc.sin(t * 1deg)), 0, 36.87, n: 20, stroke: (paint: c.ink, thickness: 0.5pt))
  content((-0.66, 0.19), anchor: "east", lab(size: 8pt)[$alpha_1$])
  curve(t => (1.25 * calc.cos(t * 1deg), -1.25 * calc.sin(t * 1deg)), 0, 17.46, n: 20, stroke: (paint: c.ink, thickness: 0.5pt))
  content((1.33, -0.19), anchor: "west", lab(size: 8pt)[$alpha_2$])
  content((-1.6, -1.2), lab(size: 8pt)[$V_1$])
  content((1.6, -1.35), lab(size: 8pt)[$V_2$])
})

// 図3：V1 = 100 V、V2 = 400 V の3本の道すじ。R = 2.6、h/R = 0.25（近似なしの角で描く）
#let fig-rays = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.6
  let g = 0.1
  let mesh(rad, a) = curve(t => (R - rad * calc.cos(t * 1deg), rad * calc.sin(t * 1deg)), -a, a, stroke: (paint: c.ink, thickness: 1pt, dash: (2pt, 1.3pt)))
  mesh(R, 26)
  mesh(R - g, 27)
  line((-2.2, 0), (7.0, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  let h = 0.25 * R
  let a1 = calc.asin(0.25)
  let a2 = calc.asin(0.125)
  let x0 = R - R * calc.cos(a1)
  let xf = x0 + h / calc.tan(a1 - a2)
  let xe = xf + 1.5
  for s in (1, -1) {
    line((-2.2, s * h), (x0, s * h), (xe, s * h - s * (xe - x0) * calc.tan(a1 - a2)), stroke: (paint: c.blue, thickness: 1.2pt))
    line((-1.5, s * h), (-1.2, s * h), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  }
  line((-2.2, 0), (xe, 0), stroke: (paint: c.blue, thickness: 1.2pt))
  line((-1.5, 0), (-1.2, 0), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  circle((R, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((R, -0.4), anchor: "north", lab[C])
  circle((2 * R, 0), radius: 0.08, fill: c.orange, stroke: none)
  content((2 * R, 0.32), anchor: "south", lab(fill: c.orange)[集まる点])
  // 距離
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3)
  line((0, -1.45), (R, -1.45), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((R / 2, -1.5), anchor: "north", lab[$R$])
  line((0, -1.95), (2 * R, -1.95), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((1.5 * R, -2.0), anchor: "north", lab[$f = 2 R$])
  for x in (0, R, 2 * R) {
    line((x, if x == 0 { -0.05 } else if x == R { -0.78 } else { -0.12 }), (x, if x == R { -1.55 } else { -2.05 }), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
  content((-1.7, 1.15), lab(size: 8pt)[100 V])
  content((2.4, 1.15), lab(size: 8pt)[400 V])
})

#solution([6], level: "hyojun", title: [電子を集める、曲がった網], aim: [電場に垂直な向きの速度が変わらないことと、エネルギー保存から、粒子の道すじの曲がり方を決めること。小さい角の1次の近似で、1点に集まることを示すこと。], fuda: "17-7, 2-1", back: [第7節の静電ポテンシャルとエネルギー保存、第2巻第1節の1次の近似])[
  #plan[
    電子の速さは、ポテンシャルだけで決まります。速度の向きは、「網の面にそう成分は変わらない」ことで決まります。この2つで (1) の角の式ができます。(2) では、網の法線がいつも中心 C を通ることを使って $alpha_1$ を $h$ で表し、網をこえたあとの向きが軸に対してどれだけ傾くかを求めます。角はどれも小さいので、1次の近似で計算します。
  ]
  #solve[
    #strong[(1)]　2枚の網のすき間の電場は、網の面に垂直です。だから、電子が受ける力も網の面に垂直で、面にそう向きの力は0です。力のない向きの速度は変わらないので、網の面にそう成分は、網をこえる前と後で同じです。速さをそれぞれ $v_1$、$v_2$ とすると、この成分は $v_1 sin alpha_1$ と $v_2 sin alpha_2$ です（図2）。この2つが等しいので、次の式が成り立ちます。
    $ v_1 sin alpha_1 = v_2 sin alpha_2 $

    速さは、エネルギー保存から決まります。電子はポテンシャル0の場所で止まっていたので、全エネルギーは0です。ポテンシャル $V$ の場所でのポテンシャルエネルギーは $-e V$ なので
    $ 1 / 2 m v^2 - e V = 0 quad "より" quad v = sqrt((2 e V) / m) $
    です。速さは $sqrt(V)$ に比例します。上の式に入れて、両辺を共通の $sqrt(2 e \/ m)$ で割ると、$sqrt(V_1) sin alpha_1 = sqrt(V_2) sin alpha_2$ です。
    #kotae[すき間の力は網の面に垂直なので、面にそう成分は変わらない。これと $v = sqrt(2 e V \/ m)$ から、示すべき式になる。]

    #zu([2], fig-angle, [網のところを拡大した図（角は大きく描いてある）。網の面にそう成分（緑）は変わらず、網に垂直な成分だけが増えるので、電子の向きは法線に近づく。])

    #strong[(2)]　電子が網に当たる点を P とします。網の法線は、中心 C と P を結ぶ直線です。CP の長さは $R$、P の軸からの距離は $h$ なので、法線と軸がつくる角のサインは $h \/ R$ です。電子は軸に平行に来るので、これが $alpha_1$ です。$h$ は $R$ よりずっと小さいので、1次の近似で次のように書けます。
    $ alpha_1 approx sin alpha_1 = h / R, quad alpha_2 approx sin alpha_2 = sqrt(V_1 / V_2) h / R $

    $V_2 > V_1$ なので $alpha_2 < alpha_1$ です。網をこえた電子の向きは、軸に平行な向きから、法線のほうへ $alpha_1 - alpha_2$ だけ回っています。法線は C へ、つまり軸へ向かうので、電子は軸に近づいていきます。軸からの距離 $h$ が0になるまでに進む距離が $f$ なので、小さい角では $h \/ f approx alpha_1 - alpha_2$ です。
    $ h / f = h / R (1 - sqrt(V_1 / V_2)) quad "より" quad f = R / (1 - sqrt(V_1 \/ V_2)) = (R sqrt(V_2)) / (sqrt(V_2) - sqrt(V_1)) $
    両辺の $h$ が消えたので、どの $h$ の電子も同じ点を通ります。なお、P は、網が軸と交わる点から、軸の向きに $h^2 \/ (2 R)$ くらい右にあります。$h$ の2乗の小さな量なので、ここでは無視しました。
    #kotae[$f = R sqrt(V_2) \/ (sqrt(V_2) - sqrt(V_1))$]

    #strong[(3)]　$sqrt(100) = 10$、$sqrt(400) = 20$、$sqrt(225) = 15$ です。
    - $V_2 = 400$~V：$f = 20 R \/ (20 - 10) = 2 R$ です。
    - $V_2 = 225$~V：$f = 15 R \/ (15 - 10) = 3 R$ です。
    400 V の場合の道すじは図3です。軸の上の電子は、網に垂直に当たるので（$alpha_1 = 0$）、まっすぐ進みます。軸から離れた2つの電子は、網で折れ曲がり、中心 C の先で軸を横切ります。電場があるのは網のすき間だけなので、その前と後では、道すじはまっすぐです。
    #kotae[400 V で $2 R$、225 V で $3 R$。道すじは図3。]

    #zu([3], fig-rays, [$V_1 = 100$~V、$V_2 = 400$~V のときの3つの電子の道すじ。図では見やすいように $h = 0.25 R$ と大きくとった。])

    #strong[(4)]　(1) の式は、左右のポテンシャルの大きさがどうであっても成り立ちます。左が 400 V、右が 100 V なら
    $ sin alpha_2 = sqrt(400 / 100) sin alpha_1 = 2 sin alpha_1 $
    です。$sin alpha_2$ は1をこえられないので、$sin alpha_1 <= 1 \/ 2$、つまり $alpha_1 <= 30 degree$ でなければなりません。

    理由を、網に垂直な向きの運動で考えます。左側での電子の運動エネルギーは 400 eV です。このうち、網に垂直な成分の運動エネルギー $(1 \/ 2) m (v_1 cos alpha_1)^2$ は、$400 cos^2 alpha_1$（eV）です。すき間の電場は、こんどは電子を左へ押しもどす向きで、こえるには $e (400 - 100) "V" = 300$~eV を失います。失えるのは、網に垂直な成分の分だけです。面にそう成分は、力を受けないので使えません。こえるための条件は
    $ 400 cos^2 alpha_1 >= 300 quad "つまり" quad cos alpha_1 >= sqrt(3) / 2 $
    で、$alpha_1 <= 30 degree$ と同じです。$alpha_1$ がこれより大きい電子は、すき間の途中で網に垂直な速度が0になり、左へもどされます。
    #kotae[$30 degree$。$alpha_1 > 30 degree$ では、網に垂直な向きの運動エネルギーが、こえるのに要る 300 eV に足りない。]

    #strong[(5)]　イオンの質量を $M$、電荷を $-q$ とします。ポテンシャル $V$ の場所での速さは $sqrt(2 q V \/ M)$ です。質量も電荷も、左側と右側の速さに同じ割合で影響するので、比は
    $ v_1 / v_2 = sqrt(V_1 / V_2) $
    のままです。角の式 (1) に入るのは、速さの比だけです。だから、曲がり方も集まる点も、電子と同じになります。違うのは、そこに着くまでの時間です。
    #kotae[電子と同じ点（網から $f$ の点）に集まる。曲がり方は速さの比だけで決まり、比は $sqrt(V_1 \/ V_2)$ で、質量にも電荷にもよらないから。]
  ]
  #verify(
    unit: [$sqrt(V_2) \/ (sqrt(V_2) - sqrt(V_1))$ では V の単位が約分で消えるので、$f$ は $R$ と同じ m です。],
    limit: [$V_2$ を $V_1$ に近づけると、分母が0に近づき、$f$ は限りなく大きくなります。ポテンシャルの差がなければ曲がらないので、もっともです。$V_2$ を限りなく大きくすると、$alpha_2$ は0に近づき、$f$ は $R$ に近づきます。どの電子も法線の向きに進み、中心 C に集まるからです。],
    number: [$V_2 = 400$~V、$h = 0.10 R$ で、近似を使わずに計算機で計算すると、網から $1.997 R$ のところで軸を横切ります。(3) の $2 R$ とのずれは約0.1%です。],
  )
  #pitfall[
    #slip([角の式を $V_1 sin alpha_1 = V_2 sin alpha_2$ とする], [ポテンシャルに比例するのは運動エネルギーで、速さはその平方根に比例します。], [こえられない角が、(4) で約 $14 degree$ になります。網に垂直な向きの運動エネルギーで計算した $30 degree$ と合いません。])
    #slip([(2) で、軸に対する傾きを $alpha_2$ とする], [$alpha_2$ は法線から測った角です。軸から測った傾きは $alpha_1 - alpha_2$ です。], [$V_2 = 400$~V では $alpha_2 = alpha_1 \/ 2$ なので、答えはたまたま同じ $2 R$ になり、気づけません。225 V では $1.5 R$ となり、正しい $3 R$ の半分になります。$V_2$ を $V_1$ に近づけると $f -> R$ となり、曲がらないはずなのに集まってしまうことからも気づけます。])
    #slip([右側の速さを、差 $V_2 - V_1$ だけで $sqrt(2 e (V_2 - V_1) \/ m)$ とする], [左側ですでにもっている運動エネルギー $e V_1$ を忘れています。], [$V_2 = V_1$ とすると、網をこえたとたんに電子が止まることになってしまいます。])
  ]
  #further[
    光も、境の面で同じように曲がります（第24巻第1節「反射と屈折の法則」）。$sqrt(V)$ が、物質の光を曲げる強さ（屈折率）と同じ役をするので、曲がった網は、電子のためのレンズだと言えます。ガラスの球面のレンズと同じく、軸から遠いところを通るほど、集まる点は少しずれます。$V_2 = 400$~V で $h = 0.50 R$ の電子は、少し手前の約 $1.9 R$ で軸を横切ります。
  ]
]
