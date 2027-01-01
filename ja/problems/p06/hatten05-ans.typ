#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ν = 4/5、e = 1/2 の軌道（5周で閉じる）。長さの単位は p。近点 2/3、遠点 2。数字は近点を通る順
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.42
  let r(q) = 1 / (1 + 0.5 * calc.cos(0.8 * q * 1deg))
  let at(q) = (s * r(q) * calc.cos(q * 1deg), s * r(q) * calc.sin(q * 1deg))
  circle((0, 0), radius: 2 * s, stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  circle((0, 0), radius: 2 / 3 * s, stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  line((-2.35 * s, 0), (2.35 * s, 0), stroke: (paint: c.line, thickness: 0.6pt))
  line((0, -2.35 * s), (0, 2.35 * s), stroke: (paint: c.line, thickness: 0.6pt))
  curve(at, 450, 1800, n: 540, stroke: (paint: c.blue, thickness: 0.9pt))
  curve(at, 0, 450, n: 180, stroke: (paint: c.orange, thickness: 1.8pt))
  for k in range(0, 4) {
    let P = at(450 * k)
    circle(P, radius: 0.065, fill: c.ink, stroke: none)
    let q = 90 * k * 1deg
    content((0.44 * s * calc.cos(q), 0.44 * s * calc.sin(q)), anchor: "center", lab(size: 8.5pt)[#(k + 1)])
  }
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0.05, -0.05), anchor: "north-west", lab(size: 8pt)[O])
  circle(at(225), radius: 0.06, fill: c.orange, stroke: none)
  let F = at(225)
  content((F.at(0) - 0.08, F.at(1) - 0.06), anchor: "north-east", lab(size: 8pt, fill: c.orange)[はじめの遠点])
  content((2 * s * calc.cos(38deg) + 0.1, 2 * s * calc.sin(38deg) + 0.06), anchor: "west", lab(size: 8pt, fill: c.sub)[$r = 2 p$])
})

#solution([5], level: "hatten", title: [最後まで解ける、花びらの軌道], aim: [小さなずれの近似で得た「近点が回る」という結果を、正確に解ける場合で確かめ、解ける理由を「角運動量の読みかえ」として見抜くこと。], fuda: "6-5, 6-6, 6-7, 6-8", back: [第6節の $u = 1 \/ r$ の微分方程式、第8節の近点の向きと $omega_r$・$omega_phi$、第5節の有効ポテンシャル、第7節の第3法則])[
  #plan[
    $1 \/ r^3$ の引力は、$u = 1 \/ r$ の微分方程式では $u$ に比例する項になります。左辺の $u$ の項とまとめられるので、方程式は単振動の形のままです。万有引力だけのときとの違いは、角についての角振動数が1から $nu$ に変わることだけです。

    近点は $cos nu phi$ が最大の向きなので、次の近点までの角が、近似なしに出ます。

    (3) の時間は、有効ポテンシャルを見くらべます。$1 \/ r^3$ の引力のポテンシャルエネルギーは $1 \/ r^2$ に比例し、$L^2 \/ (2 m r^2)$ の項と同じ形です。だから、$r$ の運動は、角運動量を小さく読みかえた万有引力の問題と同じになります。
  ]
  #solve[
    #strong[(1)]　中心力のもとで、$u = 1 \/ r$ は次の式を満たします。
    $ -(L^2 u^2) / m ((dif^2 u) / (dif phi^2) + u) = f(r) = -k u^2 - c u^3 $
    両辺を $-L^2 u^2 \/ m$ で割ります。
    $ (dif^2 u) / (dif phi^2) + u = (m k) / L^2 + (m c) / L^2 u $
    右辺の $u$ の項を左辺に移すと
    $ (dif^2 u) / (dif phi^2) + nu^2 u = (m k) / L^2, quad nu^2 = 1 - (m c) / L^2 $
    となります。$m c < L^2$ なので $nu^2$ は正で、$nu = sqrt(1 - m c \/ L^2)$ と決まります。

    右辺の定数を消すため、$s = u - m k \/ (nu^2 L^2)$ とおきます。定数を引いただけなので、2階微分は変わりません。
    $ (dif^2 s) / (dif phi^2) = -nu^2 s $
    これは、時刻のかわりに角 $phi$ で書いた、角振動数 $nu$ の単振動の式です。解は、定数 $C >= 0$ と $delta$ を使って $s = C cos (nu phi - delta)$ と書けます。

    $r$ が最小になるのは、$u$ が最大のとき、つまり余弦が1になる向きです。角をこの向きから測ると、$delta = 0$ になります。
    $ 1 / r = (m k) / (nu^2 L^2) + C cos nu phi $
    ここで
    $ p = (nu^2 L^2) / (m k) = (L^2 - m c) / (m k), quad e = C p $
    とおくと、$1 \/ r = (1 + e cos nu phi) \/ p$ で、求める形になります。

    #kotae[$nu = sqrt(1 - m c \/ L^2)$、$p = (L^2 - m c) \/ (m k)$ で、$r = p \/ (1 + e cos nu phi)$。]

    #strong[(2)]　近点を通るのは $cos nu phi = 1$ のときで、$nu phi = 0, 2 pi, 4 pi, dots$、つまり $phi = 0, 2 pi \/ nu, 4 pi \/ nu, dots$ です。近点から次の近点までに回る角は $2 pi \/ nu$ です。$nu < 1$ なので、これは1周より大きく、次の近点は1周したところより先にあります。近点の向きは、回る向きに
    $ Delta = (2 pi) / nu - 2 pi = 2 pi (1 / nu - 1) $
    だけ進みます。ここまでに、$e$ が小さいことは使っていません。

    $m c$ が $L^2$ よりずっと小さいときは、比 $m c \/ L^2$ の1次まで残す近似が使えます。
    $ 1 / nu = (1 - (m c) / L^2)^(-1 \/ 2) approx 1 + (m c) / (2 L^2), quad Delta approx 2 pi dot (m c) / (2 L^2) = (pi m c) / L^2 $

    次に、円軌道を少しずらした場合を、有効ポテンシャルから調べます。力 $-k \/ r^2 - c \/ r^3$ のポテンシャルエネルギーは $-k \/ r - c \/ (2 r^2)$ です。これに $L^2 \/ (2 m r^2)$ を足します。
    $ U_"eff" (r) = -k / r - c / (2 r^2) + L^2 / (2 m r^2) = -k / r + (L^2 - m c) / (2 m r^2) $
    円軌道の半径 $r_0$ は、微分が0になる点です。
    $ (dif U_"eff") / (dif r) = k / r^2 - (L^2 - m c) / (m r^3) = 0, quad "つまり" quad L^2 - m c = m k r_0 $
    $r_0 = (L^2 - m c) \/ (m k)$ は、(1) の $p$ と同じです（$e = 0$ なら $r = p$ なので、合っています）。2階微分の $r_0$ での値は、$L^2 - m c = m k r_0$ を使って
    $ (dif^2 U_"eff") / (dif r^2) = -(2 k) / r_0^3 + (3 (L^2 - m c)) / (m r_0^4) = -(2 k) / r_0^3 + (3 k) / r_0^3 = k / r_0^3 $
    となり、正なので、この円軌道は安定です。

    距離の振動の角振動数は $omega_r^2 = k \/ (m r_0^3)$、回る角速度は $omega_phi = L \/ (m r_0^2)$ です。比の2乗をとり、もう一度 $m k r_0 = L^2 - m c$ を使います。
    $ omega_r^2 / omega_phi^2 = k / (m r_0^3) dot (m^2 r_0^4) / L^2 = (m k r_0) / L^2 = (L^2 - m c) / L^2 = nu^2 $
    したがって、$omega_r \/ omega_phi$ は (1) の $nu$ と一致します。円に近い軌道の近似では、近点の進む角は $2 pi (omega_phi \/ omega_r - 1)$ です。この力では、それが、どんな $e$（$0 < e < 1$）でも正確に成り立っています。

    #kotae[次の近点までに、回る向きに $Delta = 2 pi (1 \/ nu - 1)$ だけ進む。$m c$ が $L^2$ よりずっと小さいとき $Delta approx pi m c \/ L^2$。\ 円に近い軌道の $omega_r \/ omega_phi$ は $nu$ に等しい。]

    #strong[(3)]　$m c \/ L^2 = 9 \/ 25$ なので、$nu = sqrt(16 \/ 25) = 4 \/ 5$ です。近点から次の近点までに回る角は $360 degree \/ nu = 450 degree$ で、近点の向きは $90 degree$ ずつ進みます。

    近点は、はじめの向きから見て $0 degree$、$90 degree$、$180 degree$、$270 degree$ の4か所を順に通ります。その次の近点までに回った角は $4 times 450 degree = 1800 degree$ で、ちょうど5周（$5 times 360 degree$）です。はじめの近点に戻り、そのあとは同じ道をくり返すので、軌道は閉じます。

    描くための点を、$cos nu phi$ が簡単な値になる角で計算します（$r = p \/ (1 + (1 \/ 2) cos nu phi)$）。

    #align(center, table(
      columns: 6,
      stroke: 0.5pt + c.line,
      inset: (x: 8pt, y: 5pt),
      align: center + horizon,
      [$nu phi$], [$0 degree$], [$60 degree$], [$90 degree$], [$120 degree$], [$180 degree$],
      [$phi$], [$0 degree$], [$75 degree$], [$112.5 degree$], [$150 degree$], [$225 degree$],
      [$r$], [$0.67 p$], [$0.8 p$], [$p$], [$1.33 p$], [$2 p$],
    ))

    近点の距離は $2 p \/ 3$、遠点の距離は $2 p$ です。$225 degree$ の遠点から先は、同じ値を逆の順にたどって $450 degree$ の近点に着きます。これを4回くり返すと、図1の軌道になります。

    #zu([1], fig1, [$nu = 4 \/ 5$、$e = 1 \/ 2$ の軌道。橙の太い線が、近点1から次の近点2までの $450 degree$。近点は1、2、3、4の順に $90 degree$ ずつ進み、5周で閉じる。破線は、近点の距離 $2 p \/ 3$ と遠点の距離 $2 p$ の円。])

    次は、近点から次の近点までの時間です。(2) の $U_"eff"$ から、全エネルギーは
    $ E = 1 / 2 m r'^2 - k / r + (nu L)^2 / (2 m r^2) $
    と書けます（$L^2 - m c = nu^2 L^2$ です）。

    これは、力が万有引力 $-k \/ r^2$ だけで、角運動量が $nu L$ の物体の式と、まったく同じです。$r$ の時間変化は、この式だけで決まります。したがって、近点から遠点を通って次の近点に戻るまでの時間は、近点と遠点の距離が同じ楕円の軌道の周期と同じです。その楕円の長半径は、近点の距離と遠点の距離の平均 $a$ なので、第3法則 $T = 2 pi sqrt(m a^3 \/ k)$ がそのまま使えます。$a$ は次の値です。
    $ a = 1 / 2 (p / (1 + e) + p / (1 - e)) = p / (1 - e^2) $

    $c$ が現れないのは、$1 \/ r^3$ の引力のはたらきが、$r$ の運動では、角運動量を $L$ から $nu L$ に読みかえることにすべて吸収されるからです。楕円の周期は、長半径だけで決まり、角運動量にはよりません。だから、$a$ が同じなら $c$ がいくらでも同じ時間になります。違いが出るのは、そのあいだに回る角のほうです。

    #kotae[近点は $90 degree$ ずつ進み、5周で閉じる。近点は4か所（図1）。\ 近点から次の近点までの時間は $2 pi sqrt(m a^3 \/ k)$。$c$ の効果は角運動量の読みかえ $L -> nu L$ に吸収され、周期は角運動量によらないので、$c$ は現れない。]
  ]
  #verify(
    unit: [力 $c \/ r^3$ から、$c$ の単位は $"N" dot "m"^3 = "kg" dot "m"^4"/s"^2$ です。$m c$ は $"kg"^2 dot "m"^4"/s"^2$ で、$L^2$ と同じ単位なので、$m c \/ L^2$ も $nu$ も単位のない数です。$p = (L^2 - m c) \/ (m k)$ は、万有引力のときの $L^2 \/ (m k)$ と同じく m です。],
    limit: [$c -> 0$ では $nu -> 1$、$p -> L^2 \/ (m k)$、$Delta -> 0$ で、万有引力だけのときの、閉じた楕円に戻ります。$m c -> L^2$ では $nu -> 0$ で、近点から次の近点までに回る角は限りなく大きくなります。中心のまわりを何周もしてから、次の近点に着く軌道です。],
    number: [(3) で、回る角を時間の側から確かめます。角速度は $L \/ (m r^2)$ で、読みかえた万有引力の問題の角速度 $nu L \/ (m r^2)$ の $1 \/ nu$ 倍です。同じ時間に、楕円のほうは $360 degree$ 回るので、こちらは $360 degree times 5 \/ 4 = 450 degree$ 回り、合っています。],
  )
  #pitfall[
    #slip([$p$ を、万有引力のときのまま $L^2 \/ (m k)$ とする], [$nu^2 u$ の項を割るときに、右辺も $nu^2$ で割ります。], [$m c \/ L^2 = 9 \/ 25$ のとき、正しい $p$ は $L^2 \/ (m k)$ の $16 \/ 25$ 倍で、約1.6倍も違います。$e = 0$ のときの $r = p$ が、(2) の $U_"eff"$ から求めた円軌道の半径と合うかを見ると気づけます。])
    #slip([近点の進む角を $2 pi (1 - nu)$ とする], [$2 pi (1 - nu)$ は、1周したときに $nu phi$ が $2 pi$ にたりない分です。物体が次の近点まで実際に回る角は $2 pi \/ nu$ です。], [$nu = 4 \/ 5$ のときに $72 degree$ となります。近点を $72 degree$ ずつ進めると、近点に着く角は $432 degree$ ですが、このとき $nu phi = 345.6 degree$ で、余弦は1になっていません。])
    #slip([(3) でも、近似の式 $Delta approx pi m c \/ L^2$ を使う], [近似は $m c \/ L^2$ が1よりずっと小さいときの式です。ここでは $0.36$ で、小さくありません。], [近似の値は $0.36 times 180 degree approx 65 degree$ で、正確な $90 degree$ と大きく違います。])
  ]
  #further[
    $1 \/ r^3$ の力が反発力（$c < 0$）なら、$nu > 1$ で、近点は回る向きと逆に戻ります。たとえば $m c \/ L^2 = -9 \/ 16$ なら $nu = 5 \/ 4$ で、$Delta = -72 degree$ です。水星の近日点が進む角のうち、一般相対論が説明する分は、$1 \/ r^3$ ではなく $1 \/ r^4$ の引力を加えたのと同じ形で現れます。くわしい計算は、第48巻第7節「近日点移動」で行います。
  ]
]
