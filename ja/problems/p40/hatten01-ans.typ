#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：等号の状態 ψ ∝ exp(β cosθ) e^{inθ} の確率密度。縦は L|ψ|² = exp(2β cosθ)/I0(2β)（一様なら1）。β = 0、0.5、4。I0 は級数で計算
#let bi0(z) = {
  let term = 1.0
  let s = 1.0
  for k in range(1, 40) {
    term = term * (z / 2) * (z / 2) / (k * k)
    s += term
  }
  s
}
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.42
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.35 * sx, 0), (3.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.65 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  line((0, -0.1), (0, 7.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 7.95 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$L abs(psi)^2$])
  for (v, t) in ((-calc.pi, [$-pi$]), (-calc.pi / 2, [$-pi \/ 2$]), (calc.pi / 2, [$pi \/ 2$]), (calc.pi, [$pi$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  let d(b) = t => calc.exp(2 * b * calc.cos(t)) / bi0(2 * b)
  fplot(d(0), -calc.pi, calc.pi, sx: sx, sy: sy, n: 10, stroke: (paint: c.sub, thickness: 1.2pt, dash: "dashed"))
  fplot(d(0.5), -calc.pi, calc.pi, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.3pt))
  fplot(d(4), -calc.pi, calc.pi, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  content((0.42 * sx, 6.0 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$beta = 4$（ほぼガウス型）])
  content((1.02 * sx, 2.15 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$beta = 0.5$])
  content((-3.1 * sx, 1.15 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$beta = 0$])
})

#solution([1], level: "hatten", title: [輪の上の不確定性関係], aim: [定理が使えないとき、導き方のどの条件が欠けているかをつきとめ、その条件を満たす量に取りかえて、使える不等式を作り直すこと。], fuda: "40-1, 40-2, 40-7, 39-8", back: [第7節の一般の不確定性関係の導き方（大きさの2乗が負にならないこと）と「使える条件」、第1節の部分積分で $hat(p)$ を左へ移す計算とリングの例題、第2節の交換子、第39巻第8節のガウス型の波束の等号])[
  #plan[
    一般の不確定性関係は、ケット $(hat(A)' + ii lambda hat(B)') |psi chevron.r$ の大きさの2乗から出ます。そこでは、演算子を内積の左右へ移しています。$hat(p)$ を移すのは部分積分なので、端の項に注目すると、輪の上でどこがこわれるかがわかります。

    端の項が消えるのは、1周してもつながる関数のときです。そこで、$x$ のかわりに、1周してもつながり、せまい範囲では $x$ に比例する量を選びます。(2) は、原点を4分の1周ずらした不等式も使って、2つを足します。(3) は、大きさの2乗がちょうど0になる条件を、1階の微分方程式として解きます。
  ]
  #solve[
    #strong[(1)]　#strong[使えなくなるところ]　直線の上の導き方では、$hat(x)' = hat(x) - chevron.l x chevron.r$、$hat(p)' = hat(p) - chevron.l p chevron.r$ として、$(hat(x)' + ii lambda hat(p)') |psi chevron.r$ の大きさの2乗を展開します（$lambda$ は実数）。まんなかの項には、$hat(x) psi$ と $hat(p) psi$ の内積が2つ出ます。
    $ ii lambda (chevron.l hat(x) psi, hat(p) psi chevron.r - chevron.l hat(p) psi, hat(x) psi chevron.r) $
    ここで $chevron.l hat(p) psi, hat(x) psi chevron.r = chevron.l psi, hat(p) hat(x) psi chevron.r$ と移せれば、かっこの中は $chevron.l [hat(x), hat(p)] chevron.r = ii ℏ$ になります。輪の上で、部分積分をして確かめます。
    $ chevron.l psi, hat(p) (x psi) chevron.r = integral_0^L psi^* (-ii ℏ) (x psi)' dif x = -ii ℏ [x abs(psi)^2]_0^L + chevron.l hat(p) psi, x psi chevron.r $
    端の項は $-ii ℏ L abs(psi(0))^2$ です（$psi(L) = psi(0)$）。$psi$ は1周するとつながりますが、$x psi$ は、$x = 0$ で0、$x = L$ で $L psi(0)$ なので、つながりません。だから端の項が残り、$hat(p)$ を左へ移せません。

    #strong[取りかえる量]　$f(theta)$ が1周してもつながる実数の関数なら、$f psi$ も1周してつながるので、端の項は消えます。そのうち、$theta$ が小さいところで $theta$ とほぼ同じになる、いちばん簡単なものとして、$f = sin theta$ を選びます。実数をかける演算子なので、$sin hat(theta)$ は観測量です。

    #strong[交換子]　規則 $[f(hat(x)), hat(p)] = ii ℏ f'(hat(x))$ を使います。$sin theta$ を $x$ で微分すると $(2 pi \/ L) cos theta$ で、$2 pi ℏ \/ L = p_1$ なので、次の式になります。
    $ [sin hat(theta), hat(p)] = ii p_1 cos hat(theta) $

    $sin hat(theta)$ と $hat(p)$ は、どちらも内積の左右へ移せます。したがって、一般の不確定性関係 $sigma_A sigma_B >= abs(chevron.l [hat(A), hat(B)] chevron.r) \/ 2$ が、輪の上のどんな状態でも使えます。$sin theta$ の標準偏差を $sigma_sin$ と書くと
    $ sigma_sin sigma_p >= p_1 / 2 abs(chevron.l cos theta chevron.r) $
    です。運動量の固有状態では、$chevron.l cos theta chevron.r = 0$ なので右辺も0で、食いちがいはありません。

    #strong[せまく集まったとき]　粒子が $theta = 0$ のまわりに集まると、そこでは $cos theta approx 1$、$sin theta approx theta$ とみてかまいません。$theta = 2 pi x \/ L$ なので、左辺は $(2 pi \/ L) sigma_x sigma_p$、右辺は $pi ℏ \/ L$ に近づき、$L \/ (2 pi)$ をかけると $sigma_x sigma_p >= ℏ \/ 2$ に戻ります。ほかの場所に集まったときは、そこが $theta = 0$ になるように原点を選びます（$theta = pi \/ 2$ のままだと、右辺が0になります）。

    #kotae[$x psi$ は1周してもつながらず、$hat(p)$ を左へ移すと端の項 $-ii ℏ L abs(psi(0))^2$ が残る。\ $x$ を $sin theta$ に取りかえると、どんな状態でも $sigma_sin sigma_p >= (p_1 \/ 2) abs(chevron.l cos theta chevron.r)$。]

    #strong[(2)]　(1) の右辺は、$theta$ の原点の選び方で変わります。原点によらない形にするために、4分の1周ずらした量 $cos theta$ でも、同じ不等式を作ります。$cos theta$ を $x$ で微分すると $-(2 pi \/ L) sin theta$ なので、$[cos hat(theta), hat(p)] = -ii p_1 sin hat(theta)$ です。
    $ sigma_cos sigma_p >= p_1 / 2 abs(chevron.l sin theta chevron.r) $

    2つの不等式を、それぞれ2乗して足します。
    $ (sigma_sin^2 + sigma_cos^2) sigma_p^2 >= p_1^2 / 4 (chevron.l cos theta chevron.r^2 + chevron.l sin theta chevron.r^2) $
    右辺のかっこの中は、$chevron.l ee^(ii theta) chevron.r = chevron.l cos theta chevron.r + ii chevron.l sin theta chevron.r$ の絶対値の2乗なので、$r^2$ です。左辺のかっこの中では、分散が、2乗の平均から平均の2乗を引いたものであることと、$sin^2 theta + cos^2 theta = 1$ を使います。
    $ sigma_sin^2 + sigma_cos^2 = chevron.l sin^2 theta + cos^2 theta chevron.r - r^2 = 1 - r^2 $
    まとめると、下限が $r$ だけで書けます。
    $ sigma_p >= p_1 / 2 r / sqrt(1 - r^2) $

    #strong[数値]　運動エネルギーの期待値は $chevron.l p^2 chevron.r \/ (2 m)$ です。$chevron.l p^2 chevron.r = sigma_p^2 + chevron.l p chevron.r^2$ は $sigma_p^2$ 以上なので、下限が決まります。
    $ (chevron.l p^2 chevron.r) / (2 m) >= sigma_p^2 / (2 m) >= r^2 / (4 (1 - r^2)) dot p_1^2 / (2 m) $
    $p_1 = 2 pi ℏ \/ L approx 6.63 times 10^(-25)$~kg·m/s なので、$p_1^2 \/ (2 m) approx 2.41 times 10^(-19) "J" approx 1.51 "eV"$ です。$r = 0.90$ では $r^2 \/ (4 (1 - r^2)) = 0.81 \/ 0.76 approx 1.07$ で、下限は $1.07 times 1.51 approx 1.6$~eV です。

    #kotae[$sigma_p >= (p_1 \/ 2) r \/ sqrt(1 - r^2)$。$r = 0.90$ まで集めた電子の運動エネルギーの期待値は、少なくとも 1.6 eV。]

    #strong[(3)]　$s_0 = chevron.l sin theta chevron.r$、$p_0 = chevron.l p chevron.r$ とおきます。(1) の不等式は、ケット $(sin hat(theta) - s_0 + ii lambda (hat(p) - p_0)) |psi chevron.r$ の大きさの2乗
    $ I(lambda) = sigma_sin^2 - lambda p_1 chevron.l cos theta chevron.r + lambda^2 sigma_p^2 $
    が、どんな実数 $lambda$ でも負にならないことから出ました。等号になるのは、次の2つの場合です。

    - $sigma_p = 0$ のとき：状態は運動量の固有状態 $phi_n$ で、不等式の両辺が0です。
    - $sigma_p > 0$ のとき：等号は、2次式 $I(lambda)$ の判別式が0ということです。このとき $I$ は、ある実数 $lambda_0$ で0になります。大きさが0のケットは0なので、$lambda_0$ では、上のケットそのものが0です。

    #strong[微分方程式]　2つ目の場合の条件を、波動関数で書きます。$hat(p) = -ii ℏ upright(d) \/ upright(d) x = -ii p_1 upright(d) \/ upright(d) theta$ を入れて整理すると、1階の微分方程式になります。
    $ lambda_0 p_1 (dif psi) / (dif theta) = (ii lambda_0 p_0 - sin theta + s_0) psi $
    $lambda_0 = 0$ だと、$sin theta = s_0$ となる点のほかで $psi = 0$ になってしまうので、$lambda_0 != 0$ です。両辺を $lambda_0 p_1$ で割り、$beta = 1 \/ (lambda_0 p_1)$（実数）とおいて積分します。
    $ psi = C exp(beta cos theta + beta s_0 theta + ii p_0 / p_1 theta) $

    #strong[1周して戻る条件]　$theta$ を $2 pi$ 増やすと、$cos theta$ は変わらず、$psi$ は $ee^(2 pi beta s_0) ee^(2 pi ii p_0 \/ p_1)$ 倍になります。これが1でなければなりません。絶対値が1になるのは $beta s_0 = 0$ のときで、$beta != 0$ なので $s_0 = 0$ です。位相がそろうのは、$p_0 \/ p_1$ が整数のときです。したがって
    $ psi = C ee^(beta cos theta) ee^(ii n theta) quad (beta "は実数、" n "は整数") $
    で、$beta = 0$ とすれば、1つ目の場合の $phi_n$ も含みます。逆に、この形の状態では、$abs(psi)^2$ が左右対称なので $s_0 = 0$、また $p_0 = n p_1$ で、上の方程式を満たします。どれも等号の状態です。

    #zu([1], fig1, [等号が成り立つ状態の確率密度（$n$ にはよらない）。$beta = 0$（灰色の破線）は運動量の固有状態で、一様に広がる。$beta$ が大きいほど $theta = 0$ に集まり、ガウス型に近づく。$beta < 0$ なら、山は $theta = pi$ にできる。])

    #strong[形を読む]　$beta$ が大きいと、山のまわりで $cos theta approx 1 - theta^2 \/ 2$ なので、$ee^(beta cos theta)$ は $ee^(-beta theta^2 \/ 2)$ に比例し、直線の上のガウス型の波束になります（図1）。

    #strong[$chevron.l p chevron.r$ がとれる値]　$chevron.l p chevron.r = n p_1$ で、$p_1$ の整数倍に限られます。波束を動かす因子 $ee^(ii p_0 theta \/ p_1)$ が、1周して同じ値に戻らなければならないからです。直線には「1周して戻る」条件がないので、$p_0$ はどんな実数でもかまいませんでした。

    #kotae[$psi prop ee^(beta cos theta) ee^(ii n theta)$（$beta$ は実数、$n$ は整数。$beta = 0$ は運動量の固有状態）。\ $chevron.l p chevron.r$ は $p_1$ の整数倍だけ。$ee^(ii p_0 theta \/ p_1)$ が1周して元に戻るため。]

    (1) で $cos theta$ を選んだときは、$psi prop ee^(beta sin theta) ee^(ii n theta)$ になります。原点を4分の1周ずらしただけで、同じ形の状態です。
  ]
  #verify(
    unit: [$sin theta$ と $r$ には単位がなく、$p_1 = 2 pi ℏ \/ L$ は J·s ÷ m = kg·m/s なので、(1) と (2) の両辺は、どちらも運動量の単位でそろいます。],
    limit: [せまく集まり、角の広がりが $sigma_theta << 1$ のとき、$r approx 1 - sigma_theta^2 \/ 2$ なので、$1 - r^2 approx sigma_theta^2$ です。(2) は $sigma_p >= p_1 \/ (2 sigma_theta)$ となり、$sigma_theta = 2 pi sigma_x \/ L$ を入れると $sigma_x sigma_p >= ℏ \/ 2$ に戻ります。$r = 0$ では下限も0で、運動量の固有状態と合います。],
    number: [$(phi_0 + phi_1) \/ sqrt(2)$ では、$p$ は0と $p_1$ が半々なので $sigma_p = 0.50 p_1$、$r = 1 \/ 2$ です。(2) の下限は $0.29 p_1$ で、たしかに小さくなっています。また、$r = 0.90$ は、標準偏差が約 26°（$sigma_x approx 0.073$~nm）のガウス型の山にあたります。直線の上の式では、運動エネルギーは $ℏ^2 \/ (8 m sigma_x^2) approx 1.8$~eV で、下限の 1.6 eV より少し大きい、もっともらしい値です。],
  )
  #pitfall[
    #slip([(1) で、「範囲を $-L \/ 2 <= x < L \/ 2$ にとり直して、継ぎ目を遠ざければ、$x$ のままでよい」とする], [$x psi$ は、継ぎ目で $-L psi \/ 2$ から $L psi \/ 2$ へとぶので、端の項の大きさは $ℏ L abs(psi(L \/ 2))^2$ で残ります。], [運動量の固有状態に使うと、$0 >= ℏ \/ 2$ になります。使えるのは、継ぎ目で $psi$ がほとんど0の状態だけです。])
    #slip([(2) で、$sigma_sin^2 + sigma_cos^2 <= 1$ だけを使って、$sigma_p >= p_1 r \/ 2$ で終える], [正しい不等式ですが、せまく集めるほど、この和が $1 - r^2$ と小さくなることを使っていません。], [$r -> 1$ でも下限が $p_1 \/ 2$ で止まり、$sigma_x sigma_p >= ℏ \/ 2$ に戻りません。$r = 0.90$ の下限も 0.31 eV と、5分の1ほどになります。])
    #slip([(3) で、$chevron.l p chevron.r = p_1 \/ 2$ のような等号の状態もあるとする], [$ee^(ii theta \/ 2)$ は、1周すると符号が変わります。], [$theta = pi$ と $-pi$ は同じ点なのに、$psi$ の値が $ii C ee^(-beta)$ と $-ii C ee^(-beta)$ になります。$beta$ が大きいとどちらも小さく、図では見落としやすいところです。])
  ]
  #further[
    $x$ のままでも、端の項まで書けば、$sigma_x sigma_p >= (ℏ \/ 2) abs(1 - L abs(psi(0))^2)$ が輪の上で成り立ちます。運動量の固有状態では $abs(psi(0))^2 = 1 \/ L$ なので、右辺は0です。輪の運動量に半径をかけた角運動量は、第41巻第2節「角運動量演算子」で扱います。
  ]
]
