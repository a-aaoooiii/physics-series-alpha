#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：導体球の表面の電荷の分布（濃さは線の長さ）と、面を引く力。z 軸は上向き。上（+z）はすき間が広い
#let fig2 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let a = 0.95
  let b = 1.75
  let d = 0.34
  let st = (paint: c.sub, thickness: 0.5pt)
  circle((0, d), radius: b, fill: none, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((0, 0), radius: a, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.2pt))
  line((0, a + 0.05), (0, 2.65), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.71), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // 表面を外へ引く力（σ² に比例）
  for i in range(12) {
    let th = 15deg + i * 30deg
    let s = 1 - 0.36 * calc.cos(th)
    let f = 0.25 * s * s
    let ux = calc.sin(th)
    let uz = calc.cos(th)
    arr((a * ux, a * uz), ((a + f) * ux, (a + f) * uz), color: c.red, w: 0.9pt, s: 0.24)
  }
  arr((0, 0.05), (0, -0.62), color: c.ink, w: 1.6pt, s: 0.6)
  content((0.1, -0.2), anchor: "west", lab(size: 8pt)[力 $F_z$])
  content((2.05, 1.6), anchor: "west", lab(size: 8pt)[すき間が広い：電荷がうすい])
  content((2.05, -1.25), anchor: "west", lab(size: 8pt)[すき間がせまい：電荷が濃い])
  line((2.0, 1.6), (0.55, 1.5), stroke: (paint: c.sub, thickness: 0.4pt))
  line((2.0, -1.25), (0.55, -1.2), stroke: (paint: c.sub, thickness: 0.4pt))
})

#solution([4], level: "hatten", title: [中心がわずかにずれた球形のコンデンサー], aim: [少しずれた境界の上の条件を、ずれの1次の近似で、きりのよい球面の上の条件に直すこと。1次の力から、2次の静電容量を読むこと。], fuda: "26-8, 26-9, 18-4", back: [第9節の軸対称なラプラス方程式の一般解、第8節の直交性、第18巻の導体表面にはたらく力と仮想仕事の方法、球形コンデンサーの静電容量])[
  #plan[
    殻の球面は、原点から見ると、向きによって距離が違います。まず、球面の式を $delta$ の1次で書きます。ずれの分のポテンシャルは小さいので、「ずれた面の上で0」という条件を、テイラー展開で $r = b$ の上の条件に直せます。すると $cos theta$ だけが現れるので、$l = 1$ の項だけで解けます。

    力は、面積あたり $sigma^2 \/ (2 epsilon_0)$ の外向きの力の $z$ 成分を足します。(3) は、導体球を少し動かしたときのエネルギーの変化と力の関係を、力から静電容量へ、逆向きに使います。
  ]
  #solve[
    #strong[(1)]　#strong[殻の球面の式]　殻の球面の上の点は、中心 $(0, 0, delta)$ からの距離が $b$ です。余弦定理から、$b^2 = r^2 - 2 r delta cos theta + delta^2$ です。$delta^2$ を落とし、$r = b + epsilon$（$epsilon$ は $delta$ くらいの小さい量）を入れると、$2 b epsilon - 2 b delta cos theta = 0$ となります。
    $ r = b + delta cos theta $

    #strong[ずれのない解と、ずれの分]　$delta = 0$ のときの解は $A + B \/ r$ の形で、$r = a$ で $V_0$、$r = b$ で0です。これを $phi_0$ とします。
    $ phi_0 (r) = (V_0 a b) / (b - a) (1 / r - 1 / b) = (V_0 a (b - r)) / (r (b - a)) $
    ずれがあるときの解を $phi = phi_0 + phi_1$ と書きます。$phi_1$ は $delta$ の1次の小さい量で、ラプラス方程式を満たします。

    #strong[条件を $r = b$ に直す]　殻の上では $phi_0 (b + delta cos theta) + phi_1 (b + delta cos theta, theta) = 0$ です。$phi_0$ は $r = b$ のまわりでテイラー展開します。$phi_1$ はもう1次の量なので、$r = b$ での値にしても、違いは2次です。$phi_0 (b) = 0$ なので、次の条件が残ります。
    $ phi_1 (b, theta) = -phi'_0 (b) delta cos theta = (V_0 a delta) / (b (b - a)) cos theta $
    「′」は $r$ での微分で、$phi'_0 (r) = -V_0 a b \/ ((b - a) r^2)$ を使いました。導体球の表面では、$phi_0$ がすでに $V_0$ なので、$phi_1 (a, theta) = 0$ です。

    #strong[係数を決める]　$phi_1$ を $sum (A_l r^l + B_l \/ r^(l + 1)) P_l (cos theta)$ と書きます。2つの面の条件に現れるのは $P_1 = cos theta$ だけなので、直交性から $l = 1$ の項だけが残ります。$r = a$ で0になる組み合わせは $r - a^3 \/ r^2$ の定数倍なので、$phi_1 = k (r - a^3 \/ r^2) cos theta$ とおき、$r = b$ の条件から $k$ を決めます。
    $ k (b - a^3 / b^2) = (V_0 a delta) / (b (b - a)) quad "より" quad k = (V_0 a b delta) / ((b - a)(b^3 - a^3)) $

    #kotae[$phi = V_0 a (b - r) \/ [r (b - a)] + k (r - a^3 \/ r^2) cos theta$、\ $k = V_0 a b delta \/ [(b - a)(b^3 - a^3)]$。]

    #strong[(2)]　#strong[電荷密度]　導体球の表面では、外向きの電場 $E_r = -partial phi \/ partial r$ に $epsilon_0$ をかけたものが電荷密度です。$r - a^3 \/ r^2$ の微分は $1 + 2 a^3 \/ r^3$ で、$r = a$ では3です。
    $ sigma = sigma_0 - 3 epsilon_0 k cos theta, quad sigma_0 = (epsilon_0 V_0 b) / (a (b - a)) $
    $sigma_0$ は、中心がそろっているときの電荷密度です。

    #strong[力]　導体の表面には、面積あたり $sigma^2 \/ (2 epsilon_0)$ の外向きの力がはたらきます。$z$ 軸のまわりの対称から、残るのは $z$ 成分だけです。外向きの力の $z$ 成分は $cos theta$ 倍で、球面の面積要素は $2 pi a^2 sin theta dif theta$ です。$x = cos theta$ とおいて積分します。
    $ F_z = (2 pi a^2) / (2 epsilon_0) integral_(-1)^1 (sigma_0 - 3 epsilon_0 k x)^2 x dif x $
    2乗を開くと、$sigma_0^2 x$ の積分は、奇関数なので0です。$k^2$ の項は $delta$ の2次なので落とします（この積分も、$x^3$ が奇関数なので0です）。残るのは、2つの積の項だけです。
    $ F_z = (pi a^2) / epsilon_0 (-6 epsilon_0 sigma_0 k) integral_(-1)^1 x^2 dif x = -4 pi a^2 sigma_0 k $
    $sigma_0$ と $k$ を入れます。
    $ F_z = -(4 pi epsilon_0 V_0^2 a^2 b^2 delta) / ((b - a)^2 (b^3 - a^3)) $

    #strong[戻るか、離れるか]　殻が $+z$ の向きにずれているので、すき間は $+z$ の側で広く、$-z$ の側でせまくなっています（図2）。ポテンシャルの差はどこでも $V_0$ なので、すき間のせまい側ほど電場が強く、電荷が濃くなります。電荷密度の式の $-3 epsilon_0 k cos theta$ は、このかたよりです。

    表面を外へ引く力は $sigma^2$ に比例するので、せまい側の引く力が勝ちます。力の向きは $-z$ で、近いほうの壁へ向かいます。導体球が近いほうへ動くと、すき間はさらにせまくなり、ずれが大きくなります。元の位置には戻りません。

    #zu([2], fig2, [導体球の表面を外へ引く力（赤）。すき間のせまい側で強く、合わせた力は近いほうの壁へ向かう。ずれと力の違いは大きく描いてある。])

    #kotae[$sigma = epsilon_0 V_0 b \/ [a (b - a)] - 3 epsilon_0 k cos theta$。$F_z = -4 pi epsilon_0 V_0^2 a^2 b^2 delta \/ [(b - a)^2 (b^3 - a^3)]$。\ すき間のせまい側の電荷が濃く、そちらへ強く引かれるので、元の位置から離れていく。]

    #strong[(3)]　$cos theta$ の項は、球面の全体で足すと0になります。だから、全電荷は $delta$ の1次では変わりません。変化は2次から始まります。

    ポテンシャルの差を $V_0$ に保って導体を動かすときは、その向きの力が、静電エネルギー $U = C V_0^2 \/ 2$ の、位置での微分に等しくなります（電池が、エネルギーの増えた分の2倍の仕事をするからです）。

    殻を止めたまま、導体球を $+z$ の向きに $dif s$ だけ動かすと、殻の中心のずれは $delta$ から $delta - upright(d) s$ に減ります。$dif delta = -upright(d) s$ なので、力と静電容量の関係は、次のように符号がつきます。
    $ F_z = V_0^2 / 2 (dif C) / (dif s) = -V_0^2 / 2 (dif C) / (dif delta) $
    (2) の力を入れて、$upright(d) C \/ upright(d) delta$ について解きます。
    $ (dif C) / (dif delta) = -(2 F_z) / V_0^2 = (8 pi epsilon_0 a^2 b^2 delta) / ((b - a)^2 (b^3 - a^3)) $
    右辺は $delta$ の1次まで正しいので、0から $delta$ まで積分すると、$delta$ の2次まで正しい答えになります。中心がそろったときの静電容量を $C_0$ とします。
    $ C - C_0 = (4 pi epsilon_0 a^2 b^2 delta^2) / ((b - a)^2 (b^3 - a^3)) $
    正なので、静電容量は、ずれるとわずかに増えます。

    割合にするため、$C_0 = 4 pi a^2 sigma_0 \/ V_0 = 4 pi epsilon_0 a b \/ (b - a)$ で割ります。
    $ (C - C_0) / C_0 = (a b delta^2) / ((b - a)(b^3 - a^3)) $
    $b = 2 a$、$delta = 0.10 a$ を入れます。
    $ (2 a^2 delta^2) / (a times 7 a^3) = 2 / 7 (delta / a)^2 = 2 / 7 times 0.010 approx 0.0029 $
    増えるのは 0.29% です。

    #kotae[$C - C_0 = 4 pi epsilon_0 a^2 b^2 delta^2 \/ [(b - a)^2 (b^3 - a^3)]$ だけ増える。$b = 2 a$、$delta = 0.10 a$ では約 0.29%。]
  ]
  #verify(
    unit: [$k$ は V·m³ ÷ (m·m³) $=$ V/m で、電場の単位です。$epsilon_0 V_0^2$ は (F/m)·V² $=$ J/m $=$ N で、残りの $a^2 b^2 delta \/ [(b - a)^2 (b^3 - a^3)]$ には単位がないので、$F_z$ は N です。],
    limit: [すき間 $d = b - a$ が $a$ よりずっと小さいときは、小さな平行板コンデンサーの集まりとみなせます。板の間隔を $d + delta cos theta$ として、面積あたりの容量 $epsilon_0 \/ (d + delta cos theta)$ を球面で足すと、増えた分は $4 pi epsilon_0 a^2 delta^2 \/ (3 d^3)$ です。答えの式も、$b^3 - a^3 approx 3 a^2 d$ から同じ式になります。],
    number: [別の道でも力を確かめます。$phi_1$ の $k r cos theta = k z$ は、殻の電荷がつくる一様な電場 $-k bold(e)_z$ のポテンシャルです。全電荷 $4 pi a^2 sigma_0$ をかけると、$-4 pi a^2 sigma_0 k$ で、(2) の力と一致します。$V_0 = 1.0 times 10^4$~V、$b = 2 a$、$delta = 0.10 a$ なら、大きさは約 $6.4 times 10^(-4)$~N です。],
  )
  #pitfall[
    #slip([(1) で、殻の上の条件を、そのまま $r = b$ で $phi = 0$ とする], [ずれた球面の上の点は、$r = b$ ではなく $r = b + delta cos theta$ にあります。], [答えに $delta$ がまったく現れず、力も0になります。])
    #slip([(1) で、$phi_1 = k r cos theta$ だけにして、$r = b$ の条件だけを合わせる], [導体球の表面で $phi_1 = 0$ という条件も要ります。], [$r = a$ を入れると、$phi$ が $theta$ によって変わり、導体球の表面が等ポテンシャル面になりません。$b = 2 a$ では、力も正しい値の約 $0.29$ 倍になります。])
    #slip([(3) で、$F_z = (V_0^2 \/ 2) thin upright(d) C \/ upright(d) delta$ とする], [力の $z$ 成分に対応するのは、導体球を $+z$ へ動かす変位です。そのとき $delta$ は減ります。], [静電容量が減る答えになります。平行板で、間隔が $d$ から $d plus.minus delta$ に変わる2枚を考えると、$1 \/ (d - delta) + 1 \/ (d + delta) > 2 \/ d$ なので、増えるはずです。])
  ]
  #further[
    静電容量の変化は $delta^2$ に比例するので、小さなずれを測るには向きません。殻を上半分と下半分に分け、2つの部分の電荷の差を測れば、$delta$ の1次で変わる量になります。導体球のほうでも、上半分と下半分の電荷の差は $-6 pi epsilon_0 a^2 k$ で、$delta$ に比例します。
  ]
]
