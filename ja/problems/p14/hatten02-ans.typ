#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：周期の延び（%）と a/R。線は (2) の式 25(1 − 6β)(a/R)²。点は、近似しないで数値積分した値（checks/check_p14_hatten.py で確かめる）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 22.0
  let sy = 1.35
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (0.33 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 2.75 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.33 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$a \/ R$])
  content((0, 2.75 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[周期の延び（%）])
  for (k, tx) in ((0.1, [$0.1$]), (0.2, [$0.2$]), (0.3, [$0.3$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  for (k, tx) in ((1, [$1$]), (2, [$2$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  let xs = (0.05, 0.1, 0.15, 0.2, 0.25, 0.3)
  for (cf, col, ds, ys) in (
    (25.0, c.blue, "solid", (0.062, 0.250, 0.560, 0.993, 1.545, 2.213)),
    (6.25, c.orange, "dashed", (0.016, 0.063, 0.142, 0.254, 0.401, 0.583)),
    (0.0, c.green, "solid", (0.000, 0.002, 0.011, 0.036, 0.087, 0.179)),
  ) {
    curve(x => (x * sx, cf * x * x * sy), 0, 0.31, n: 60, stroke: (paint: col, thickness: 1.2pt, dash: ds))
    for (x, y) in xs.zip(ys) { circle((x * sx, y * sy), radius: 0.055, fill: col, stroke: none) }
  }
  content((0.245 * sx, 1.62 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[放物線（$beta = 0$）])
  content((0.315 * sx, 0.66 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[円（$beta = 1 \/ 8$）])
  content((0.315 * sx, 0.19 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[(3) の谷])
})

#solution([2], level: "hatten", title: [周期が振れ幅によらない谷を探す], aim: [形が少しだけ違う谷の周期を、運動を解き直さずに、作用変数の小さなずれから求めること。どの項が小さなずれなのかを、運動エネルギーの側も含めて自分で選ぶこと。], fuda: "14-2, 14-5, 14-8, 2-4", back: [第8節の作用変数と $T = upright(d) J \/ upright(d) E$、第2節の一般化運動量とハミルトニアンの作り方、第5節の座標だけの正準変換、第2巻第4節のテイラー展開])[
  #plan[
    (1) は、$q$ と $E$ を止めたまま $lambda$ を少し増やしたとき、軌道の $p$ がどれだけ動くかを調べます。それを1周足したものが、囲む面積のずれです。

    (2) は、針金の形からハミルトニアンを作り、底の近くの単振動 $H_0$ と、小さなずれに分けます。針金が傾いている分だけ、運動エネルギーの側にもずれが出ることに気をつけます。あとは (1) で $J$ を求め、$T = upright(d) J \/ upright(d) E$ で周期にします。

    (3) は、(2) の式で $a^2$ の係数を0にします。長さ $s$ で書き直すと、その意味が見えます。
  ]
  #solve[
    #strong[(1)]　軌道は $H_0 (q, p) + lambda V(q, p) = E$ の曲線です。$q$ と $E$ を止めて、両辺を $lambda$ で微分します。$p$ は $lambda$ とともに変わるので
    $ (partial H) / (partial p) (partial p) / (partial lambda) + V = 0 $
    です。$partial H \/ partial p = dot(q)$ なので、$partial p \/ partial lambda = -V \/ dot(q)$ です。

    $J = integral.cont p dif q$ を $lambda$ で微分します。積分の端は折り返し点で、$lambda$ とともに少し動きますが、そこでは $p = 0$ なので、端の移動による項は消えます。したがって
    $ (partial J) / (partial lambda) = integral.cont (partial p) / (partial lambda) dif q = -integral.cont V (dif q) / dot(q) = -integral.cont V dif t $
    です。右辺は、$V$ を1周期のあいだ時間で積分したもので、周期と平均の積です。

    $lambda$ の1次までのずれは、$lambda = 0$ でのこの値に $lambda$ をかけたものです。$lambda = 0$ の運動は $H_0$ だけの運動なので
    $ J(E) approx J_0 (E) - lambda T_0 chevron.l V chevron.r $
    です。$V$ が正なら、同じエネルギーでも運動エネルギーに回る分が減り、軌道の囲む面積が小さくなります。

    #kotae[$J(E) approx J_0 (E) - lambda T_0 chevron.l V chevron.r$（$T_0$、$chevron.l V chevron.r$ は、同じ $E$ の、$H_0$ だけの運動の値）。]

    #strong[(2)]　#strong[ハミルトニアンを作る。]　針金の傾きを $z' = upright(d) z \/ upright(d) x$ とします。鉛直な向きの速度は $dot(z) = z' dot(x)$ なので、運動エネルギーは $(1 \/ 2) m (1 + z'^2) dot(x)^2$ です。一般化運動量は $p = m (1 + z'^2) dot(x)$ なので、$dot(x)$ を $p$ で書くと、次のハミルトニアンになります。
    $ H = p^2 / (2 m (1 + z'^2)) + m g z $

    #strong[小さなずれに分ける。]　底の近くでは、$z' approx x \/ R$ で、$1 \/ (1 + z'^2) approx 1 - x^2 \/ R^2$ です。$z$ の式も入れて、$H$ を大きい項と小さい項に分けます。
    $ H approx underbrace(p^2 / (2 m) + (m g) / (2 R) x^2, H_0) + underbrace(-(p^2 x^2) / (2 m R^2) + (m g beta) / R^3 x^4, lambda V) $
    $lambda V$ の2つの項は、どちらも $H_0$ の項の $(a \/ R)^2$ 倍ほどの大きさです。はじめの項は、針金が傾いている分だけ、同じ $x$ の動きに大きな運動エネルギーが要ることを表します。次の項は、谷の形が放物線からずれる分です。ここで省いた項は $(a \/ R)^4$ 倍ほどなので、$a \/ R$ の2次までの答えには現れません。

    #strong[$lambda V$ の平均。]　$H_0$ は、角振動数 $omega = sqrt(g \/ R)$ の単振動です。いちばん大きな $x$ を $A$ とすると
    $ x = A sin omega t, quad p = m omega A cos omega t, quad E = (m g) / (2 R) A^2 $
    です。要る平均は2つです。$sin^2 u = (1 - cos 2 u) \/ 2$、$sin u cos u = (sin 2 u) \/ 2$ を使うと
    $ chevron.l sin^4 u chevron.r = 1 / 4 chevron.l 1 - 2 cos 2 u + cos^2 2 u chevron.r = 1 / 4 (1 + 1 / 2) = 3 / 8, quad chevron.l sin^2 u cos^2 u chevron.r = 1 / 4 chevron.l sin^2 2 u chevron.r = 1 / 8 $
    です。$m omega^2 = m g \/ R$ なので
    $ lambda chevron.l V chevron.r = -(m g A^4) / (2 R^3) dot 1 / 8 + (m g beta A^4) / R^3 dot 3 / 8 = (m g A^4) / (16 R^3) (6 beta - 1) $
    です。$A^2 = 2 R E \/ (m g)$ を入れて、$E$ の式にします。
    $ lambda chevron.l V chevron.r = ((6 beta - 1) E^2) / (4 m g R) $

    #strong[作用変数から周期へ。]　単振動では $J_0 = 2 pi E \/ omega$、$T_0 = 2 pi \/ omega$ です。(1) の式から
    $ J(E) approx (2 pi) / omega (E + (1 - 6 beta) / (4 m g R) E^2) $
    です。周期は、これを $E$ で微分したものです。
    $ T = (dif J) / (dif E) approx (2 pi) / omega (1 + (1 - 6 beta) / (2 m g R) E) $

    最後に、$E$ を振れ幅 $a$ で書きます。$x = a$ でビーズは一瞬止まるので、$E = m g z(a)$ です。かっこの中の $E \/ (m g R)$ は、それだけで $(a \/ R)^2$ ほどの小さな数なので、$E approx m g a^2 \/ (2 R)$ と、いちばん大きな項だけで足ります。次の項は $(a \/ R)^4$ ほどの違いしか生みません。
    $ T approx 2 pi sqrt(R / g) (1 + (1 - 6 beta) / 4 (a / R)^2) $

    #kotae[$T approx 2 pi sqrt(R \/ g) thin [1 + ((1 - 6 beta) \/ 4)(a \/ R)^2]$]

    #strong[(3)]　(2) の $a^2$ の係数が0になるのは、$beta = 1 \/ 6$ のときです。

    長さ $s$ で書き直します。針金の短い部分の長さは $dif s = sqrt(1 + z'^2) dif x approx (1 + x^2 \/ (2 R^2)) dif x$ なので、底から積分すると
    $ s approx x + x^3 / (6 R^2) $
    です。両辺を2乗して4次まで残すと $s^2 approx x^2 + x^4 \/ (3 R^2)$ です。$x^2$ について解き、小さい項の $x^4$ は $s^4$ と書いてよいので、$x^2 approx s^2 - s^4 \/ (3 R^2)$ です。針金の形の式に入れると
    $ z approx s^2 / (2 R) + (beta - 1 / 6) s^4 / R^3 $
    です。$beta = 1 \/ 6$ の谷では $s^4$ の項が消え、高さが $s^2$ に比例します。

    $s$ を座標にとる正準変換をすると、運動エネルギーは $(1 \/ 2) m dot(s)^2$ で、係数は場所によりません。ポテンシャルエネルギーは $m g s^2 \/ (2 R)$ です。つまりこの谷は、針金にそって測ると、ばねの谷と同じ形をしています。だから、$a^2$ の項まで、周期が振れ幅によりません。

    放物線は $beta = 0$ なので、(2) の式から、周期の延びる割合は $(a \/ R)^2 \/ 4$ です。

    半径 $R$ の円の形も、4次まで展開します。$u$ が小さいとき $sqrt(1 - u) approx 1 - u \/ 2 - u^2 \/ 8$ です。$u = x^2 \/ R^2$ とおくと、次のようになります。
    $ z = R - sqrt(R^2 - x^2) = R (1 - sqrt(1 - x^2 / R^2)) approx x^2 / (2 R) + x^4 / (8 R^3) $
    比べると $beta = 1 \/ 8$ で、係数は $(1 - 6 \/ 8) \/ 4 = 1 \/ 16$ です。

    $(a \/ R)^2 = 0.040$ を入れると、放物線では $0.040 \/ 4 = 0.010$、円では $0.040 \/ 16 = 0.0025$ です。どちらも $beta < 1 \/ 6$ なので、振れが大きいほど、周期は長くなります（図2）。

    #zu([2], fig2, [周期が、とても小さい振れのときと比べて延びる割合。線は (2) の式、点は、近似をせずに数値計算した値。(3) の谷（$beta = 1 \/ 6$）の線は、横軸と重なる。])

    #kotae[$beta = 1 \/ 6$。$z approx s^2 \/ (2 R)$ で、針金にそって測ると、ばねの谷と同じ形になる。\ $a = 0.20 R$ では、放物線の周期は約 1.0%、円の周期は約 0.25% 長い。]
  ]
  #verify(
    unit: [$T_0 chevron.l V chevron.r$ の単位は s·J で、作用変数の単位 J·s と同じです。$E \/ (m g R)$ は J ÷ J で単位のない数なので、$J(E)$ の2つの項の単位はそろっています。],
    limit: [$beta = 1 \/ 8$ の円の針金は、長さ $R$ の振り子と同じ運動です。いちばん大きな振れの角を $theta_0$ とすると $a = R sin theta_0 approx R theta_0$ で、周期は $1 + theta_0^2 \/ 16$ 倍です。振り子の周期を直接積分して求めた、よく知られた結果に戻ります。],
    number: [近似をせずに、1往復の時間を数値で積分すると、$a = 0.20 R$ での延びは、放物線で 0.99%、円で 0.25% です。$beta = 1 \/ 6$ の谷では 0.04% で、(2) で省いた $a^4$ の項の大きさにあたります。],
  )
  #pitfall[
    - 運動エネルギーを $p^2 \/ (2 m)$ のままにして、谷の形のずれだけを考える誤り：周期の係数が $(1 - 6 beta) \/ 4$ ではなく $-3 beta \/ 2$ になり、放物線では延びが0、円では周期が 0.75% 短くなってしまいます。円の針金は振り子と同じなので、振れが大きいほど周期が延びるはずです。符号が逆になることで気づけます。
    - 周期を $T = J \/ E$ で求める誤り：$J$ が $E$ に比例する単振動では正しい値になりますが、$E^2$ の項があると、延びが半分になります（放物線で 0.5%）。$J$ を $E$ で微分すると、$E^2$ の項だけが2倍になることを思い出すと気づけます。
    - (1) の符号を逆にして $J_0 + lambda T_0 chevron.l V chevron.r$ とする誤り：円の周期が 0.25% 短くなります。$V > 0$ を足すと、同じ $E$ で許される $p$ が小さくなり、面積は減るはずだと考えると気づけます。
  ]
  #further[
    $z$ が $s^2$ にぴったり比例する谷では、どんな振れ幅でも周期が同じです。その形はサイクロイドで、底の近くで展開すると、ちょうど $beta = 1 \/ 6$ になります。また、(1) の式は $J(E) approx J_0 (E - lambda chevron.l V chevron.r)$ とも読めます。同じ $J$ で比べると、エネルギーは $lambda chevron.l V chevron.r$ だけ上がるということです。量子力学で、小さな力を足したときのエネルギーのずれも、同じ形になります（第43巻第1節「摂動論」）。
  ]
]
