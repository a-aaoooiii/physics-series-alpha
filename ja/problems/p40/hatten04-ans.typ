#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 V(x)（E_b = ℏ²κ²/2m を単位に −2/cosh²(κx)）、エネルギー −1 の束縛状態 φ0 ∝ 1/cosh κx。
// 右 k = κ の定常状態の |φ|²（来る波の振幅 1）。この井戸（青）は (k² + κ² tanh²κx)/(k² + κ²) で、左にゆれがない。
// デルタ関数の井戸（橙の破線、β = κ/k = 1）は x < 0 で 1.5 − cos2kx + sin2kx、x > 0 で 0.5。
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.62
  let sy = 0.95
  // 左の図
  line((-3.4 * sx, 0), (3.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.62 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$kappa x$])
  line((0, -2.15 * sy), (0, 0.95 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 0.97 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  let ch(u) = (calc.exp(u) + calc.exp(-u)) / 2
  fplot(u => -2 / (ch(u) * ch(u)), -3.3, 3.3, sx: sx, sy: sy, n: 120, stroke: (paint: c.ink, thickness: 1.2pt))
  line((-3.3 * sx, -sy), (3.3 * sx, -sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  fplot(u => -1 + 0.75 / ch(u), -3.3, 3.3, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  content((-3.35 * sx, -sy), anchor: "east", lab(size: 8pt)[$-E_"b"$])
  content((-2.0 * sx, -0.62 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$phi_0$])
  content((0.75 * sx, -1.55 * sy), anchor: "west", lab(size: 8pt)[$V(x)$])
  // 右の図
  let ox = 7.6
  let tx = 0.55
  let ty = 0.95
  let y0 = -1.6
  line((ox - 4.6 * tx, y0), (ox + 4.4 * tx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 4.42 * tx, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$kappa x$])
  line((ox, y0 - 0.08), (ox, y0 + 3.05 * ty), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, y0 + 3.07 * ty), anchor: "south", lab(size: 8pt, fill: c.sub)[$abs(phi)^2$])
  let th(u) = (calc.exp(u) - calc.exp(-u)) / (calc.exp(u) + calc.exp(-u))
  curve(u => (ox + u * tx, y0 + ty * (1.5 - calc.cos(2 * u) + calc.sin(2 * u))), -4.5, 0, n: 160, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line((ox, y0 + 0.5 * ty), (ox + 4.2 * tx, y0 + 0.5 * ty), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(u => (ox + u * tx, y0 + ty * (1 + th(u) * th(u)) / 2), -4.5, 4.2, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  content((ox + 1.7 * tx, y0 + 1.08 * ty), anchor: "south-west", lab(size: 8pt, fill: c.blue)[この井戸])
  content((ox + 1.9 * tx, y0 + 0.72 * ty), anchor: "west", lab(size: 8pt, fill: c.orange)[デルタ関数])
})

#solution([4], level: "hatten", title: [井戸を、積に分けて解く], aim: [ハミルトニアンを演算子の積に分け、逆の順の積がやさしい問題になることを使って、基底状態・束縛状態の数・散乱までを代数で求めること。], fuda: "40-4, 40-7, 40-9, 39-6", back: [第4節のエルミート共役、第7節の $[f(hat(x)), hat(p)] = ii ℏ f'(hat(x))$、第9節の2乗の和を積に分ける方法と「$hat(a) |0 chevron.r = 0$」、第39巻第6節のデルタ関数の井戸の反射率])[
  #plan[
    $hat(A)^dagger hat(A)$ の期待値は、$hat(A) |psi chevron.r$ の大きさの2乗なので、負になりません。$hat(A)^dagger hat(A)$ が $hat(H)$ に定数を足したものなら、エネルギーの下限がすぐに決まり、下限になる状態は、1階の方程式 $hat(A) phi = 0$ で決まります。ばねの基底状態と同じ道すじです。

    逆の順の $hat(A) hat(A)^dagger$ が、もっとやさしい粒子のハミルトニアンになっていれば、そちらの固有関数に $hat(A)^dagger$ をかけて、井戸の固有関数を作れます。(2) と (3) は、この行き来を使います。
  ]
  #solve[
    #strong[(1)]　#strong[積を計算する]　$W(x) = ℏ kappa tanh kappa x$ と書きます。$W(hat(x))$ と $hat(p)$ はエルミートなので、$hat(A)^dagger = (W - ii hat(p)) \/ sqrt(2 m)$ です。順番に注意して展開します。
    $ hat(A)^dagger hat(A) = 1 / (2 m) (W - ii hat(p))(W + ii hat(p)) = 1 / (2 m) (hat(p)^2 + W^2 + ii [W, hat(p)]) $
    逆の順では、交換子の符号だけが変わります。
    $ hat(A) hat(A)^dagger = 1 / (2 m) (hat(p)^2 + W^2 - ii [W, hat(p)]) $

    交換子は $[W, hat(p)] = ii ℏ W'$ で、$W' = ℏ kappa^2 \/ cosh^2 kappa x$ なので、$ii [W, hat(p)] = -ℏ^2 kappa^2 \/ cosh^2 kappa x$ です。また、$W^2 = ℏ^2 kappa^2 (1 - 1 \/ cosh^2 kappa x)$ です。$hat(A)^dagger hat(A)$ では、$1 \/ cosh^2$ の項が2つ重なります。
    $ hat(A)^dagger hat(A) = hat(p)^2 / (2 m) - (ℏ^2 kappa^2) / (m cosh^2 kappa x) + (ℏ^2 kappa^2) / (2 m) = hat(H) + (ℏ^2 kappa^2) / (2 m) $
    $hat(A) hat(A)^dagger$ では、$1 \/ cosh^2$ の項が打ち消し合います。
    $ hat(A) hat(A)^dagger = hat(p)^2 / (2 m) + (ℏ^2 kappa^2) / (2 m) $
    残ったのは、井戸のない、自由な粒子のハミルトニアンに定数を足したものです。

    #strong[いちばん低いエネルギー]　規格化したどんな状態でも、$chevron.l psi|hat(A)^dagger hat(A)|psi chevron.r$ は $hat(A) |psi chevron.r$ の大きさの2乗で、0以上です。したがって、エネルギーの期待値は
    $ chevron.l psi|hat(H)|psi chevron.r >= -(ℏ^2 kappa^2) / (2 m) $
    です。等号になるのは $hat(A) phi_0 = 0$ のときです。$ii hat(p) = ℏ upright(d) \/ upright(d) x$ なので、位置表示では1階の微分方程式になります。
    $ (dif phi_0) / (dif x) = -kappa tanh kappa x thin phi_0 $
    両辺を $phi_0$ で割って積分します。$ln cosh kappa x$ の導関数が $kappa tanh kappa x$ なので、次のようになります。
    $ ln phi_0 = -ln cosh kappa x + "定数", quad phi_0 = C / (cosh kappa x) $

    この関数は遠くで0に近づき、規格化できます。$integral upright(d) x \/ cosh^2 kappa x = [(tanh kappa x) \/ kappa]_(-infinity)^infinity = 2 \/ kappa$ なので、$C = sqrt(kappa \/ 2)$ です。$hat(A) phi_0 = 0$ から $hat(H) phi_0 = -(ℏ^2 kappa^2 \/ (2 m)) phi_0$ で、たしかにエネルギー固有状態です。

    #kotae[$hat(A)^dagger hat(A) = hat(H) + ℏ^2 kappa^2 \/ (2 m)$、$hat(A) hat(A)^dagger = hat(p)^2 \/ (2 m) + ℏ^2 kappa^2 \/ (2 m)$（自由な粒子）。\ いちばん低いエネルギーは $-ℏ^2 kappa^2 \/ (2 m)$、波動関数は $phi_0 = sqrt(kappa \/ 2) \/ cosh kappa x$。]

    #strong[(2)]　規格化した束縛状態 $phi$ があり、$hat(H) phi = E phi$ だとします。$epsilon = E + ℏ^2 kappa^2 \/ (2 m)$ とおくと、(1) から $hat(A)^dagger hat(A) phi = epsilon phi$ です。$phi$ との内積をとると、$hat(A) phi$ の大きさの2乗は $epsilon$ なので、$epsilon >= 0$ です。

    #strong[$epsilon = 0$ のとき]　$hat(A) phi = 0$ です。1階の微分方程式の解は、定数倍をのぞいて1つなので、$phi$ は $phi_0$ と同じ状態です。

    #strong[$epsilon > 0$ のとき]　$chi = hat(A) phi$ とおくと、大きさの2乗が $epsilon$ なので、$chi$ は0ではなく、規格化もできます。$hat(A)^dagger hat(A) phi = epsilon phi$ の両辺に、左から $hat(A)$ をかけます。
    $ hat(A) hat(A)^dagger (hat(A) phi) = epsilon hat(A) phi quad "つまり" quad hat(p)^2 / (2 m) chi = E chi $
    $chi$ は、自由な粒子の、規格化できるエネルギー固有状態ということになります。ところが、$-(ℏ^2 \/ (2 m)) chi'' = E chi$ の解は、次のどれかです。

    - $E > 0$ なら、$sin$ と $cos$ の重ね合わせで、遠くまで同じ振幅で波打ちます。
    - $E = 0$ なら、1次式 $a + b x$ です。
    - $E < 0$ なら、$ee^(q x)$ と $ee^(-q x)$（$q = sqrt(-2 m E) \/ ℏ$）の重ね合わせで、左右の少なくとも一方で限りなく大きくなります。

    どれも、$chi = 0$ でないかぎり規格化できません。矛盾なので、$epsilon > 0$ の束縛状態はありません。

    #kotae[別の束縛状態 $phi$ があれば、$hat(A) phi$ が自由な粒子の束縛状態になってしまい、矛盾する。束縛状態は $phi_0$ の1つだけ。]

    #strong[(3)]　#strong[固有関数を作る]　(2) とは逆向きに移ります。自由な粒子の固有関数 $ee^(ii k x)$ は、$hat(A) hat(A)^dagger ee^(ii k x) = epsilon_k ee^(ii k x)$、$epsilon_k = ℏ^2 (k^2 + kappa^2) \/ (2 m)$ を満たします。左から $hat(A)^dagger$ をかけると
    $ hat(A)^dagger hat(A) (hat(A)^dagger ee^(ii k x)) = epsilon_k (hat(A)^dagger ee^(ii k x)) $
    です。$hat(H) = hat(A)^dagger hat(A) - ℏ^2 kappa^2 \/ (2 m)$ なので、$hat(A)^dagger ee^(ii k x)$ は、エネルギー $ℏ^2 k^2 \/ (2 m)$ の、井戸の固有関数です。$-ii hat(p) ee^(ii k x) = -ii ℏ k ee^(ii k x)$ から、形は次のとおりです。
    $ hat(A)^dagger ee^(ii k x) = ℏ / sqrt(2 m) (kappa tanh kappa x - ii k) ee^(ii k x) $

    #strong[遠くの形]　$tanh kappa x$ は、遠くの左で $-1$、遠くの右で1に近づきます。
    $ x -> -infinity : quad -(kappa + ii k) ee^(ii k x), quad quad x -> infinity : quad (kappa - ii k) ee^(ii k x) $
    左には、右へ進む $ee^(ii k x)$ だけがあり、はね返る $ee^(-ii k x)$ がありません。右にも、右へ進む波だけがあるので、これは左から当てた粒子の定常状態そのものです。したがって、どんな $k > 0$ でも $r = 0$ です。

    来る波の振幅で割って、$t$ を求めます。分子と分母に $ii$ をかけると、形がそろいます。
    $ t = (kappa - ii k) / (-(kappa + ii k)) = (k + ii kappa) / (k - ii kappa) $
    分子と分母は共役な複素数なので、$abs(t) = 1$ です。粒子は必ず通りぬけ、変わるのは位相だけです。$k + ii kappa = sqrt(k^2 + kappa^2) ee^(ii delta)$（$tan delta = kappa \/ k$）と書くと、$t = ee^(2 ii delta)$ です。

    #strong[波束の位置]　波束は、少しずつ $k$ の違う波の重ね合わせで、その中心は、$k$ を少し変えても位相がそろうところにあります。$omega(k) = ℏ k^2 \/ (2 m)$ として、通りぬけた波の位相 $k x - omega(k) t' + 2 delta(k)$（$t'$ は時刻）を $k$ で微分し、0とおきます。
    $ x = (dif omega) / (dif k) t' - 2 (dif delta) / (dif k) $
    1つ目の項は、井戸がないときの中心です。$delta = arctan(kappa \/ k)$ を微分すると
    $ (dif delta) / (dif k) = 1 / (1 + kappa^2 \/ k^2) dot (-kappa / k^2) = -kappa / (k^2 + kappa^2) $
    なので、波束は $2 kappa \/ (k^2 + kappa^2)$ だけ前にいます。井戸の中では速く動くので、先へ進むのです。

    #zu([1], fig1, [左：この井戸と、ただ1つの束縛状態 $phi_0$（青。高さは見やすく調整）。$E_"b" = ℏ^2 kappa^2 \/ (2 m)$。右：$k = kappa$ の粒子を左から当てたときの $abs(phi)^2$（来る波の振幅は1）。この井戸（青）では左にゆれがなく、はね返る波がない。デルタ関数の井戸（橙の破線）では、来る波とはね返る波が干渉して波打つ。])

    #strong[デルタ関数の井戸と比べる]　この井戸の束縛状態から $E_"b" = ℏ^2 kappa^2 \/ (2 m)$ です。同じ $E_"b"$ のデルタ関数の井戸に、$E = E_"b"$ の粒子を当てると、反射率は $E_"b" \/ (E_"b" + E_"b") = 1 \/ 2$ で、半分がはね返ります。同じエネルギーの粒子でも、この井戸ではまったくはね返りません（図1の右）。「井戸に来た粒子は、少しははね返る」は、正しくありません。はね返るかどうかは、井戸があるかどうかではなく、その形と深さで決まります。

    #kotae[$r = 0$（どんな $k > 0$ でも）、$t = (k + ii kappa) \/ (k - ii kappa)$ で $abs(t) = 1$。波束は、井戸がないときより $2 kappa \/ (k^2 + kappa^2)$ だけ前にいる。\ デルタ関数の井戸では半分がはね返るので、この考えは正しくない。反射は、井戸の形と深さで決まる。]
  ]
  #verify(
    unit: [$ℏ kappa$ も $hat(p)$ も運動量なので、$hat(A)^dagger hat(A)$ は「運動量の2乗 ÷ 質量」で、エネルギーです。$kappa$ と $k$ は 1/m なので、$2 kappa \/ (k^2 + kappa^2)$ は長さです。],
    limit: [$kappa -> 0$ では井戸が消え、$t -> 1$、前へ出る距離も0です。$k >> kappa$ の速い粒子では、前へ出る距離は $2 kappa \/ k^2$ です。古典の粒子なら、井戸の中で速さ $v = ℏ k \/ m$ が $abs(V) \/ (m v)$ だけ増えるので、前へ出る距離は $integral abs(V) \/ (m v^2) dif x = (kappa^2 \/ k^2) dot 2 \/ kappa$ で、同じ値です。],
    number: [$k = kappa$ では $t = (1 + ii) \/ (1 - ii) = ii$ で、位相は 90° 進み、波束は $1 \/ kappa$ だけ前にいます。また、$hat(H) phi_0$ を直接計算すると、$phi''_0 = kappa^2 (1 - 2 \/ cosh^2 kappa x) phi_0$ から、運動エネルギーの項の $1 \/ cosh^2$ が $V$ と打ち消し合い、$-(ℏ^2 kappa^2 \/ (2 m)) phi_0$ だけが残ります。],
  )
  #pitfall[
    #slip([(1) で、$(W - ii hat(p))(W + ii hat(p)) = W^2 + hat(p)^2$ と、数のように展開する], [$W(hat(x))$ と $hat(p)$ は交換しないので、$ii [W, hat(p)]$ が残ります。], [$hat(A)^dagger hat(A)$ と $hat(A) hat(A)^dagger$ が同じになり、井戸の深さが $V$ の半分になってしまいます。$hat(H)$ と形が合わないことで気づけます。])
    #slip([(3) で、$hat(A)^dagger$ のかわりに $hat(A)$ を $ee^(ii k x)$ にかける], [$hat(A)$ は、井戸の固有関数を自由な粒子の固有関数へ移す演算子です。向きが逆です。], [$(kappa tanh kappa x + ii k) ee^(ii k x)$ は、$t = (k - ii kappa) \/ (k + ii kappa)$ となり、波束がうしろへずれます。引力の井戸で遅れるのは、速い粒子の極限と合いません。])
    #slip([(3) の結果を、「$-1 \/ cosh^2$ の形の井戸は、どれもはね返さない」と広げる], [$1 \/ cosh^2$ の項が打ち消し合ったのは、深さがちょうど $ℏ^2 kappa^2 \/ m$ だからです。], [深さを半分にして数値で解くと、$k = 0.5 kappa$ の反射率は約 0.14 で、0になりません。])
  ]
  #further[
    $hat(A)$ の $ℏ kappa$ を $2 ℏ kappa$ に替えて同じ計算をすると、深さが3倍の井戸と、この問題の井戸が結びつきます。深さが3倍の井戸も粒子をはね返さず、束縛状態は2つになります。3次元の中心力でも、散乱は、遠くでの波の位相の変わり方で決まります（第44巻第9節「部分波展開」）。
  ]
]
