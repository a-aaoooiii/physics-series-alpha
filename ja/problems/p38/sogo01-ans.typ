#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：t₁ = 20 ms に写る位置の分布。横は y（mm）、中心 0.118 mm、目盛り長さ ℏπt₁/(mL) = 0.046 mm。縦は |φ̃₁(k′)|² ∝ cos²(k′L/2)/(1 − (k′L/π)²)² を、まん中を1として描く
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 26
  let sy = 2.6
  let yc = 0.118
  let b = 0.046
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.6pt, dash: "dotted")
  let g(y) = {
    let q = (y - yc) / b
    if calc.abs(calc.abs(q) - 1) < 0.0005 { calc.pi * calc.pi / 16 } else { calc.pow(calc.cos(calc.pi * q / 2) / (1 - q * q), 2) }
  }
  line((-0.07 * sx, 0), (0.31 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.31 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$（mm）])
  for (v, tx) in ((0, [0]), (0.1, [0.10]), (0.2, [0.20])) {
    line((v * sx, 0), (v * sx, -0.07), stroke: st)
    content((v * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  // 初めの位置（幅 1.0 μm なので、線の太さより細い）
  line((0, 0), (0, 0.55 * sy), stroke: (paint: c.orange, thickness: 1.4pt))
  content((-0.12, 0.42 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[初めの\ 井戸の場所])
  fplot(g, -0.06, 0.296, sx: sx, sy: sy, n: 320, stroke: (paint: c.blue, thickness: 1.4pt))
  line((yc * sx, 0), (yc * sx, sy), stroke: dot)
  content((yc * sx, sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[$k' = 0$])
  for (sg, tx, an) in ((-1, [$k' = -pi \/ L$], "east"), (1, [$k' = pi \/ L$], "west")) {
    let x0 = yc + sg * b
    line((x0 * sx, 0), (x0 * sx, 0.617 * sy), stroke: dot)
    circle((x0 * sx, 0.617 * sy), radius: 0.055, fill: c.green, stroke: none)
    content((x0 * sx + sg * 0.12, 0.66 * sy), anchor: an, lab(size: 8pt, fill: c.green, tx))
  }
})

#solution([1], level: "sogo", title: [1個の原子を、箱に入れて、放して、写す], aim: [1個の原子で、閉じこめ・光子の吸収・自由な広がり・写真・再生を通し、波動関数の位相が運動を決めることと、写真に写るのが確率の分布であることを、1つにつなげること。], fuda: "38", back: [第1節のド・ブロイ波長、第2節の確率解釈、第4・6節のシュレディンガー方程式と変数分離、第5節の確率の連続の式、第7節の無限井戸、第8節の時間発展と再生、第9節の演算子と期待値、第10節の運動量表示])[
  #plan[
    前半の (1)〜(4) は、井戸の中の原子です。基底状態の大きさと確率を求め、光子を吸うと位相だけが場所によって変わることを、期待値で読みます。

    中ほどの (5)〜(7) は、放したあとの原子です。運動量表示では、力を受けない粒子の時間発展が位相をかけるだけなので、平均も広がりもここで計算します。写真は、運動量の分布を大きく引きのばしたものになります。

    (8) は、壁を残した場合です。井戸の再生を使うと、位置を決めていない波なのに、2つめの光子で必ず元に戻せることがわかります。
  ]
  #solve[
    #strong[(1)]　幅 $L$ の無限井戸の基底状態のエネルギーは $E_1 = h^2 \/ (8 m L^2)$ です。
    $ E_1 &= (6.63 times 10^(-34))^2 / (8 times 1.44 times 10^(-25) times (1.0 times 10^(-6))^2) approx 3.8 times 10^(-31) "J" \
      E_1 / k_upright(B) &= (3.82 times 10^(-31)) / (1.38 times 10^(-23)) approx 2.8 times 10^(-8) "K" $
    温度にすると 28 nK です。井戸の中では、$phi_1$ は半波長がちょうど $L$ なので、波長は $2 L = 2.0$~μm です。

    300 K の原子では、運動エネルギーが $p^2 \/ (2 m) = 3 k_upright(B) T \/ 2$ なので、$p = sqrt(3 m k_upright(B) T)$ です。波長は次のようになります。
    $ lambda = h / sqrt(3 m k_upright(B) T) = (6.63 times 10^(-34)) / sqrt(3 times 1.44 times 10^(-25) times 4.14 times 10^(-21)) approx 1.6 times 10^(-11) "m" $
    300 K の波長は 0.016 nm で、基底状態の波長の約13万分の1です。$x$ の向きの運動がもつエネルギーは、平均で、3つの向きの1つ分の $k_upright(B) T \/ 2$ です。これは $E_1$ の約54億倍で、$E_n = n^2 E_1$ なので、$n$ は7万くらいです。300 K の原子は、$n$ が数万から十数万までの、いろいろな状態に散らばっています。

    基底状態に用意するには、熱のエネルギー $k_upright(B) T$ を $E_1$ と同じくらいまで下げなければなりません。温度でいえば、数十 nK まで冷やすことが要ります。

    #kotae[$E_1 approx 3.8 times 10^(-31)$~J、$E_1 \/ k_upright(B) approx 28$~nK。波長は、基底状態で 2.0 μm、300 K で 0.016 nm。\ $k_upright(B) T$ が $E_1$ よりずっと大きいと、原子は $n$ の大きな状態に散らばるので、数十 nK まで冷やす。]

    #strong[(2)]　確率密度は $phi_1^2 = (2 \/ L) sin^2 (pi x \/ L) = (1 \/ L)(1 - cos(2 pi x \/ L))$ です。$L \/ 4$ から $3 L \/ 4$ まで積分します。
    $ integral_(L \/ 4)^(3 L \/ 4) 1 / L (1 - cos (2 pi x) / L) dif x = 1 / 2 - 1 / (2 pi) [sin (2 pi x) / L]_(L \/ 4)^(3 L \/ 4) = 1 / 2 - 1 / (2 pi) (-1 - 1) = 1 / 2 + 1 / pi $
    約 0.818 です。1000枚では、平均は約 818 枚、標準偏差は $sqrt(1000 times 0.818 times 0.182) approx 12$ 枚です。1枚ごとの位置は決まっていませんが、たくさん集めれば、割合は確率に近づきます。

    #kotae[確率は $1 \/ 2 + 1 \/ pi approx 0.82$。1000枚では、平均 818 枚、標準偏差 12 枚。]

    #strong[(3)]　$Psi(x, z, t) = psi_1 (x, t) psi_2 (z, t)$ とおきます。$psi_1$ と $psi_2$ は、それぞれ
    $ ii ℏ (partial psi_1) / (partial t) = -ℏ^2 / (2 m) (partial^2 psi_1) / (partial x^2) + V_1 psi_1, quad ii ℏ (partial psi_2) / (partial t) = -ℏ^2 / (2 m) (partial^2 psi_2) / (partial z^2) + V_2 psi_2 $
    を満たします。積の微分のあと、この2つの式を入れます。
    $ ii ℏ (partial Psi) / (partial t) &= psi_2 (ii ℏ (partial psi_1) / (partial t)) + psi_1 (ii ℏ (partial psi_2) / (partial t)) \
      &= psi_2 (-ℏ^2 / (2 m) (partial^2 psi_1) / (partial x^2) + V_1 psi_1) + psi_1 (-ℏ^2 / (2 m) (partial^2 psi_2) / (partial z^2) + V_2 psi_2) \
      &= -ℏ^2 / (2 m) ((partial^2 Psi) / (partial x^2) + (partial^2 Psi) / (partial z^2)) + (V_1 + V_2) Psi $
    最後の行では、$psi_2$ が $x$ によらず、$psi_1$ が $z$ によらないので、2階微分の中に入れました。これは、ポテンシャルエネルギー $V_1 + V_2$ の中の、2次元の方程式そのものです。

    確率密度も $abs(psi_1)^2 abs(psi_2)^2$ と積になります。$z$ について足し合わせると $abs(psi_2)^2$ の分は1になるので、$x$ の分布は $psi_1$ だけで決まります。

    #kotae[積 $psi_1 psi_2$ は、$V_1 + V_2$ の2次元の方程式を満たす。水平の運動と鉛直の運動は、別々に考えてよい。]

    #strong[(4)]　#strong[確率密度]　$abs(ee^(ii q x \/ ℏ)) = 1$ なので、$abs(phi_1 ee^(ii q x \/ ℏ))^2 = phi_1^2$ で、変わりません。

    #strong[運動量]　$psi = phi_1 ee^(ii q x \/ ℏ)$ を微分すると $psi' = (phi'_1 + (ii q \/ ℏ) phi_1) ee^(ii q x \/ ℏ)$ です。運動量の期待値は
    $ chevron.l p chevron.r = integral_0^L psi^* (-ii ℏ psi') dif x = -ii ℏ integral_0^L phi_1 phi'_1 dif x + q integral_0^L phi_1^2 dif x = q $
    です。$phi_1 phi'_1$ は $phi_1^2 \/ 2$ の微分なので、両端で0になる $phi_1$ では、積分は0です。

    #strong[エネルギー]　井戸の中では $V = 0$ なので、エネルギーは運動エネルギーだけです。$chevron.l p^2 chevron.r = ℏ^2 integral abs(psi')^2 dif x$ を使います。$phi_1$ は実数なので、$abs(psi')^2 = phi'_1^2 + (q \/ ℏ)^2 phi_1^2$ です。
    $ (chevron.l p^2 chevron.r) / (2 m) = ℏ^2 / (2 m) integral_0^L phi'_1^2 dif x + q^2 / (2 m) integral_0^L phi_1^2 dif x = E_1 + q^2 / (2 m) $
    $q = h \/ lambda$ なので、増えた分は次のように書けます。
    $ q^2 / (2 m) = h^2 / (2 m lambda^2) = (4 L^2) / lambda^2 dot h^2 / (8 m L^2) = ((2 L) / lambda)^2 E_1 = (2000 / 780)^2 E_1 approx 6.6 E_1 $

    #strong[速さ]　光子の運動量を質量で割ると、速さは 5.9 mm/s です。
    $ q = (6.63 times 10^(-34)) / (7.80 times 10^(-7)) = 8.5 times 10^(-28) "kg·m/s", quad v = q / m = (8.5 times 10^(-28)) / (1.44 times 10^(-25)) approx 5.9 times 10^(-3) "m/s" $

    #kotae[確率密度は変わらず、$chevron.l p chevron.r = q$。エネルギーは $(2 L \/ lambda)^2 E_1 approx 6.6 E_1$ だけ増える。$v approx 5.9$~mm/s。]

    #strong[(5)]　#strong[運動量表示で書く]　壁は一瞬で消えるので、その直後の波動関数は、まだ (4) のままです。井戸の中央を原点にした $phi_1$ の運動量表示を $tilde(phi)_1$ とします。中央を原点にすると $phi_1$ は実数の偶関数なので、$tilde(phi)_1$ も実数の偶関数です。

    $ee^(ii q x \/ ℏ)$ をかけると、運動量表示は $k_0 = q \/ ℏ$ だけずれます。力を受けないので、そのあとは位相だけが回ります。全体の位相をのぞいて
    $ tilde(psi)(k, t) = tilde(phi)_1 (k - k_0) ee^(-ii ℏ k^2 t \/ (2 m)) $
    です。位置の演算子 $ii upright(d) \/ upright(d) k$ をほどこすと
    $ ii (dif tilde(psi)) / (dif k) = (ii tilde(phi)'_1 (k - k_0) + (ℏ k t) / m tilde(phi)_1 (k - k_0)) ee^(-ii ℏ k^2 t \/ (2 m)) $
    です。$tilde(phi)'_1$ は $k$ での微分です。かっこの中は、第1項が純虚数、第2項が実数です。

    #strong[平均]　$tilde(psi)^*$ をかけて、$dif k \/ (2 pi)$ で積分します。第1項は、$tilde(phi)_1 tilde(phi)'_1$ が $tilde(phi)_1^2 \/ 2$ の微分なので、積分すると0です。第2項では、$k = k_0 + k'$ とおくと、$k' tilde(phi)_1 (k')^2$ が奇関数で消えます。
    $ chevron.l y chevron.r = (ℏ t) / m integral_(-infinity)^infinity k tilde(phi)_1 (k - k_0)^2 (dif k) / (2 pi) = (ℏ k_0 t) / m = v t $

    #strong[2乗の平均]　パーセバルの等式から、$chevron.l y^2 chevron.r$ は $abs(upright(d) tilde(psi) \/ upright(d) k)^2$ の積分です。実数と純虚数の和なので、絶対値の2乗は、それぞれの2乗の和になります。
    $ chevron.l y^2 chevron.r = integral_(-infinity)^infinity tilde(phi)'_1 (k')^2 (dif k') / (2 pi) + ((ℏ t) / m)^2 integral_(-infinity)^infinity (k_0 + k')^2 tilde(phi)_1 (k')^2 (dif k') / (2 pi) $
    第1項は、$t = 0$ での $y^2$ の平均 $sigma_0^2$ です。第2項の積分では、$2 k_0 k'$ の項が奇関数で消え、$k_0^2$ と、$phi_1$ での波数の2乗の平均が残ります。後者は、$E_1 = ℏ^2 (pi \/ L)^2 \/ (2 m)$ がすべて運動エネルギーなので、$(pi \/ L)^2$ です。

    平均の2乗 $(ℏ k_0 t \/ m)^2$ を引くと、分散が出ます。
    $ sigma(t)^2 = sigma_0^2 + ((ℏ t) / m)^2 (pi / L)^2 = sigma_0^2 + ((pi ℏ t) / (m L))^2 $

    #strong[数値]　鉛直の向きは力が一定なので、位置の期待値は、古典的な粒子と同じように落ちます。横と下へ動く距離は
    $ v t_1 = 5.9 times 10^(-3) times 0.020 approx 1.2 times 10^(-4) "m", quad 1 / 2 g t_1^2 = 1 / 2 times 9.8 times 0.020^2 approx 2.0 times 10^(-3) "m" $
    です。幅は、$pi ℏ = h \/ 2$ を使うと
    $ (pi ℏ t_1) / (m L) = (6.63 times 10^(-34) times 0.020) / (2 times 1.44 times 10^(-25) times 1.0 times 10^(-6)) approx 4.6 times 10^(-5) "m" $
    です。$sigma_0 = 0.18$~μm はこれよりずっと小さいので、$sigma(t_1) approx 46$~μm です。

    #kotae[$chevron.l y chevron.r = v t$、$sigma(t)^2 = sigma_0^2 + (pi ℏ t \/ (m L))^2$。\ 20 ms で、横へ 0.12 mm、下へ 2.0 mm 動き、横の標準偏差は 46 μm。]

    #strong[(6)]　#strong[2つの値]　中央を原点にすると、$phi_1 = sqrt(2 \/ L) cos(pi y \/ L)$（$abs(y) < L \/ 2$）です。$k' = 0$ では
    $ tilde(phi)_1 (0) = sqrt(2 / L) integral_(-L \/ 2)^(L \/ 2) cos (pi y) / L dif y = sqrt(2 / L) dot (2 L) / pi, quad abs(tilde(phi)_1 (0))^2 = (8 L) / pi^2 approx 0.81 L $
    です。$k' = plus.minus pi \/ L$ では、$ee^(minus.plus ii pi y \/ L)$ の虚部は奇関数なので、積分に残りません。
    $ tilde(phi)_1 (plus.minus pi / L) = sqrt(2 / L) integral_(-L \/ 2)^(L \/ 2) cos^2 (pi y) / L dif y = sqrt(2 / L) dot L / 2, quad abs(tilde(phi)_1 (plus.minus pi / L))^2 = L / 2 $
    まん中の値のほうが、約1.6倍大きくなっています。

    #strong[グラフ]　$phi_1$ は0以上の関数なので、位相 $ee^(-ii k' y)$ をかけて足すと、打ち消し合う分だけ小さくなります。どの $k'$ でも
    $ abs(tilde(phi)_1 (k')) <= integral_(-L \/ 2)^(L \/ 2) phi_1 dif y = tilde(phi)_1 (0) $
    で、いちばん高いのはまん中です。写真では、$k' = 0$ が $y = v t_1 approx 0.12$~mm に、$k' = plus.minus pi \/ L$ がそこから $plus.minus pi ℏ t_1 \/ (m L) approx plus.minus 0.046$~mm 離れた場所にあたります。$t_1$ は $m L^2 \/ ℏ approx 1.4$~ms よりずっと長いので、この読みかえを使えます。分布は、まん中が高い1つの山です（図1）。

    #zu([1], fig1, [$t_1 = 20$~ms に写る位置の分布（青）。まん中（$k' = 0$）がいちばん高く、$k' = plus.minus pi \/ L$ の場所（緑の点）では、その 0.62 倍。$k' = plus.minus 3 pi \/ L$ で0になり、その外にも山があるが、高さはまん中の 0.5% ほどしかない。初めの井戸は、この目盛りでは線の太さより細い。])

    #strong[2つの山に分かれない理由]　$ee^(ii pi y \/ L)$ と $ee^(-ii pi y \/ L)$ が、どこまでも続く波なら、運動量の分布は $plus.minus pi \/ L$ の2点に分かれます。ところが、この波は井戸の中の長さ $L$ だけで切れています。長さ $L$ で切れた波は、波数がはっきり決まらず、両側に $2 pi \/ L$ くらいずつ広がります。

    2つの中心の間隔も $2 pi \/ L$ です。広がりが間隔と同じくらいなので、2つの分布はまん中で重なります。そこでは2つの振幅が同じ符号で足されるので、間がへこまずに、いちばん高い山になるのです。

    #kotae[$abs(tilde(phi)_1 (0))^2 = 8 L \/ pi^2 approx 0.81 L$、$abs(tilde(phi)_1 (plus.minus pi \/ L))^2 = 0.50 L$。グラフは図1で、山は1つ。\ 波が長さ $L$ で切れているので、2つの波の波数の広がりが、間隔 $2 pi \/ L$ と同じくらいになって重なる。]

    #strong[(7)]　面の場所を $y_1 = v t_1$ とします。確率の連続の式 $partial abs(psi)^2 \/ partial t = -partial j \/ partial y$ を、$y_1$ から右の全体で積分します。遠くでは $j = 0$ なので
    $ dif / (dif t) integral_(y_1)^infinity abs(psi)^2 dif y = j(y_1, t) $
    です。時刻0から $t_1$ まで積分すると、左から右へ通り抜けた差し引きの確率は、右側にいる確率の増えた分になります。
    $ integral_0^(t_1) j(y_1, t) dif t = integral_(y_1)^infinity abs(psi(y, t_1))^2 dif y - integral_(y_1)^infinity abs(psi(y, 0))^2 dif y $
    第2項は0です。初めの原子は $abs(y) < L \/ 2 = 0.50$~μm にいて、面は 0.12 mm も離れているからです。

    第1項を求めるために、$t_1$ の分布が $y = v t_1$ について左右対称であることを確かめます。(5) の $tilde(psi)(k, t)$ で $k = k_0 + k'$ とおくと
    $ psi(y, t) = integral_(-infinity)^infinity tilde(phi)_1 (k') ee^(-ii ℏ (k_0 + k')^2 t \/ (2 m)) ee^(ii (k_0 + k') y) (dif k') / (2 pi) $
    です。$(k_0 + k')^2$ を展開し、$k'$ によらない位相を積分の外に出します。残る積分は
    $ integral_(-infinity)^infinity tilde(phi)_1 (k') ee^(-ii ℏ k'^2 t \/ (2 m)) ee^(ii k' (y - v t)) (dif k') / (2 pi) $
    です。$tilde(phi)_1 (k')$ は偶関数なので、$k'$ を $-k'$ に変えると、$y - v t$ の符号を変えても値が同じだとわかります。$abs(psi)^2$ は $y = v t$ について左右対称で、全体の確率は1なので、右側にいる確率は $1 \/ 2$ です。

    #kotae[通り抜けた確率は、面の右側にいる確率の増えた分。初めは0で、$t_1$ には分布が面について左右対称なので、ちょうど $1 \/ 2$。]

    #strong[(8)]　#strong[再生の時間]　$T_"rev" = 6.63 times 10^(-34) \/ (3.82 times 10^(-31)) approx 1.7 times 10^(-3)$~s で、その半分は 0.87 ms です。

    #strong[半分の時刻の波動関数]　$E_n = n^2 E_1$ なので、$t = T_"rev" \/ 2$ では、$n$ 番目の成分の位相は $ee^(-ii pi n^2)$ です。$n^2$ と $n$ は、偶数か奇数かが同じなので、この値は $(-1)^n$ です。一方、固有関数を井戸の中央で折り返すと
    $ phi_n (L - x) = sqrt(2 / L) sin (n pi - (n pi x) / L) = -(-1)^n phi_n (x) $
    です。したがって、展開の各項に $(-1)^n$ をかけることは、折り返して符号を変えることと同じです。
    $ psi(x, T_"rev" / 2) = sum_n c_n (-1)^n phi_n (x) = -sum_n c_n phi_n (L - x) = -psi(L - x, 0) $
    ここに $psi(x, 0) = phi_1 (x) ee^(ii q x \/ ℏ)$ を入れます。$phi_1 (L - x) = phi_1 (x)$ なので
    $ psi(x, T_"rev" / 2) = -phi_1 (L - x) ee^(ii q (L - x) \/ ℏ) = -ee^(ii q L \/ ℏ) phi_1 (x) ee^(-ii q x \/ ℏ) $
    です。$-ee^(ii q L \/ ℏ)$ は $x$ によらない全体の位相なので、状態を変えません。原子は、確率密度が初めと同じで、運動量の期待値が $-q$ の状態にいます。

    #strong[2つめの光子]　(4) と同じ向きの光子を吸うと、波動関数に $ee^(ii q x \/ ℏ)$ がかかります。$ee^(-ii q x \/ ℏ)$ と打ち消し合って、残るのは $phi_1 (x)$ だけです。原子は、基底状態に完全に戻ります。

    #strong[古典的な粒子]　速さ 5.9 mm/s で 0.87 ms のあいだに進む道のりは、約 5.13 μm、つまり $5.13 L$ です。初めの位置を $x_0$ とすると、1回目は $L - x_0$ 進んだところで、そのあとは $L$ 進むごとに壁に当たります。$5.13 L$ 進むあいだに当たる回数は、$x_0 < 0.87 L$ なら5回、それより右なら6回です。

    5回なら左へ動いているので、2つめの光子の運動量 $q$ と打ち消し合って止まります。6回なら右へ動いているので、止まらずに速さ $2 v$ になります。古典的な粒子は、初めの位置をそろえなければ、いつも止まるとは限りません。

    波では、位置を決めていないのに、必ず基底状態に戻ります。壁が無限に高く、$E_n$ が $n^2$ にぴったり比例するので、$T_"rev" \/ 2$ に、どの成分の位相もそろって $(-1)^n$ になるからです。

    #kotae[$T_"rev" approx 1.7$~ms。半分の時刻の波動関数は $-ee^(ii q L \/ ℏ) phi_1 (x) ee^(-ii q x \/ ℏ)$。同じ向きの光子をもう1つ吸うと、必ず基底状態に戻る。\ 古典的な粒子は、初めの位置によって、止まることも、速さ $2 v$ になることもある。]
  ]
  #verify(
    unit: [$pi ℏ t \/ (m L)$ は J·s·s ÷ (kg·m) $=$ m です。$j$ は 1/s なので、時刻で積分すると単位のない確率になります。$h \/ E_1$ は J·s ÷ J $=$ s です。],
    limit: [$q -> 0$ とすると、(4) のエネルギーの増えも (5) の $chevron.l y chevron.r$ も0で、幅の式だけがそのまま残ります。広がりは、光子とは関係なく、せまい井戸に閉じこめたことから生まれています。],
    number: [(5) の幅を、速さのばらつきからも見積もります。基底状態の運動量の標準偏差は $pi ℏ \/ L$ なので、速さのばらつきは $pi ℏ \/ (m L) approx 2.3$~mm/s です。20 ms で 46 μm になり、(5) と合います。],
  )
  #pitfall[
    #slip([(4) で、エネルギーを $(pi ℏ \/ L + q)^2 \/ (2 m)$ とする], [$phi_1$ は左向きの波も同じ割合で含むので、$q$ に比例する項は打ち消し合います。], [増えた分が約 $11.7 E_1$ になります。左向きの光子（$-q$）で計算すると別の値になり、左右対称な状態なのにおかしい、と気づけます。])
    #slip([(5) で、ガウス型の波束の式 $ℏ t \/ (2 m sigma_0)$ を使う], [ガウス型でない $phi_1$ の運動量の標準偏差は、$ℏ \/ (2 sigma_0)$ より大きい $pi ℏ \/ L$ です。], [幅が約 41 μm と、1割ほど小さく出ます。大きさが近いので、数値だけでは気づけません。問題文の式と形をくらべます。])
    #slip([(8) で、2つめの光子を、(4) と逆向きに当てる], [光子は進む向きの運動量を与えるので、$-q$ を打ち消すのは $+q$ の光子です。], [波動関数が $phi_1 ee^(-2 ii q x \/ ℏ)$ となり、エネルギーが約 $27 E_1$ に増えます。運動量の期待値が、$-q$ から0へ戻らずに $-2 q$ へ離れるので、気づけます。])
  ]
  #further[
    2つの光子のあいだの時間を $T_"rev" \/ 2$ からずらすと、完全には戻りません。戻る割合が時間でどう変わるかを調べれば、$E_1$ を測ったことになります。この割合を「測って見つかる確率」と読む約束は、第40巻第2節「測定」で決めます。
  ]
]
