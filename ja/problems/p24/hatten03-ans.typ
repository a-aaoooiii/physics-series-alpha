#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：n = 1.5、θ1 = 45° の透過率 T = 1/(1 + (25/9) sinh²κd)（青の実線）と、広いすき間の近似 1.44 e^(−2κd)（橙の破線、T ≦ 1 の範囲）。κλ0 = 2π√0.125 = 2.2214
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.4
  let sy = 2.5
  let kl = 2 * calc.pi * calc.sqrt(0.125)
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.15, 0), (1.12 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.12 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.12 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$d \/ lambda_0$])
  content((0, 1.12 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$T$])
  for (k, tx) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((0, 0.5 * sy), (0.256 * sx, 0.5 * sy), (0.256 * sx, 0), stroke: dot)
  content((0.256 * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0.26$])
  fplot(s => 1.44 * calc.exp(-2 * kl * s), 0.0821, 1.05, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(s => 1 / (1 + 25 / 9 * calc.pow(calc.sinh(kl * s), 2)), 0, 1.05, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  circle((0.256 * sx, 0.5 * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((0.31 * sx, 0.55 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[(2) の式])
  content((0.155 * sx, 0.86 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[広いすき間の近似 $1.44 ee^(-2 kappa d)$])
})

#solution([3], level: "hatten", title: [両側から照らして、すき間を通りぬける光を求める], aim: [対称な2つの場合に分けて境界条件を軽くし、重ね合わせで元の問題に戻すこと。減る場と増える場の重なりが、流れを生むと確かめること。], fuda: "24-1, 24-2, 24-3, 2-7", back: [第2節の s 偏光の境界条件、第3節のエバネッセント波とその流れの時間平均、第2巻の双曲線関数])[
  #plan[
    左からだけ当てる場合をそのまま解くと、未知数が4つの連立方程式になります。左右から同じ振幅で当てると、場はまん中について対称か、符号だけが逆になるので、すき間の場の未知数は1つで、条件も片方の面だけで済みます。

    方程式も境界条件も線形なので、2つの場合を足して半分にしたものも正しい場で、右からの入射波が消えます。(3) は、2つの項を入れたまま、電場と磁場の強さの積を時間で平均します。
  ]
  #solve[
    #strong[(1)]　#strong[場の方程式]　すき間は真空と同じなので、波動方程式から $partial^2 \/ partial x^2$ が $-k_x^2$、$partial^2 \/ partial t^2$ が $-omega^2$ をかけることを使うと、次の式になります。
    $ (dif^2 tilde(E)) / (dif z^2) = (k_x^2 - k_0^2) tilde(E) = kappa^2 tilde(E) $
    解は $ee^(kappa z)$ と $ee^(-kappa z)$ の重ね合わせで、$cosh kappa z$ と $sinh kappa z$ の重ね合わせとも書けます。

    #strong[対称性]　同じ向きに当てる場合は、装置も入射波も、$z$ を $-z$ に取りかえても変わりません。入射波を決めれば場は1つに決まるので、場も $tilde(E)(-z) = tilde(E)(z)$ です。逆向きの場合は、取りかえると入射波の符号だけが変わるので、$tilde(E)(-z) = -tilde(E)(z)$ です。したがって、$C$、$D$ を定数として、すき間の中の場は、同じ向きなら $tilde(E) = C cosh kappa z$、逆向きなら $tilde(E) = D sinh kappa z$ です。

    #strong[境界条件]　面では、電場の接線成分 $tilde(E)$ と、磁場の強さの接線成分 $tilde(H)_x$ がつながります。ファラデーの法則 $op("rot") tilde(bold(E)) = ii omega mu_0 tilde(bold(H))$ の $x$ 成分は $-upright(d) tilde(E) \/ upright(d) z = ii omega mu_0 tilde(H)_x$ なので、$tilde(E)$ と $upright(d) tilde(E) \/ upright(d) z$ がつながる、と言いかえられます。

    左のガラス（$z < -d \/ 2$）では、右へ進む入射波と、左へ離れていく波があります。
    $ tilde(E) = ee^(ii q (z + d \/ 2)) + r ee^(-ii q (z + d \/ 2)) $
    左の面 $z = -d \/ 2$ では、$tilde(E) = 1 + r$、$upright(d) tilde(E) \/ upright(d) z = ii q (1 - r)$ です。

    #strong[同じ向きの場合]　すき間の側では、$upright(d) tilde(E) \/ upright(d) z = kappa C sinh kappa z$ です。左の面 $z = -d \/ 2$ での $tilde(E)$ と $upright(d) tilde(E) \/ upright(d) z$ を、ガラスの側と等しいとおきます（$sinh$ は、$z$ が負なら負です）。
    $ 1 + r_+ = C cosh (kappa d) / 2, quad ii q (1 - r_+) = -kappa C sinh (kappa d) / 2 $
    $C$ を消すため、2つ目の式を1つ目の式で割り、さらに $ii q$ で割ります（$-1 \/ ii = ii$）。右辺の実数を $u$ とおきます。
    $ (1 - r_+) / (1 + r_+) = ii u, quad u = kappa / q tanh (kappa d) / 2 $
    分母をはらうと $1 - r_+ = ii u (1 + r_+)$ で、$r_+$ について解けます。

    #strong[逆向きの場合]　同じように、$1 + r_- = -D sinh(kappa d \/ 2)$、$ii q (1 - r_-) = kappa D cosh(kappa d \/ 2)$ です。割り算をすると、$tanh$ が $1 \/ tanh$ に変わるだけです。
    $ r_+ = (1 - ii u) / (1 + ii u), quad r_- = (1 - ii v) / (1 + ii v), quad v = kappa / (q tanh(kappa d \/ 2)) $

    $u$ と $v$ は実数なので、どちらも分子と分母の絶対値が等しく（$sqrt(1 + u^2)$ と $sqrt(1 + v^2)$）、$abs(r_+) = abs(r_-) = 1$ です。左右から同じ強さの光が来て、同じ強さの光が離れていきます。

    #kotae[すき間の場は、同じ向きなら $cosh kappa z$、逆向きなら $sinh kappa z$ に比例。\ $r_+ = (1 - ii u) \/ (1 + ii u)$、$r_- = (1 - ii v) \/ (1 + ii v)$、$u = (kappa \/ q) tanh(kappa d \/ 2)$、$v = (kappa \/ q) \/ tanh(kappa d \/ 2)$。$u$、$v$ が実数なので、絶対値は1。]

    #strong[(2)]　2つの場合の場を足して、半分にします。左の面の入射波は $(1 + 1) \/ 2 = 1$、右の面の入射波は $(1 - 1) \/ 2 = 0$ で、左からだけ当てた場になります。

    右の面から右のガラスへ離れていく波の複素振幅は、対称性から、同じ向きの場合に $r_+$、逆向きの場合に $-r_-$ です。足して半分にすると、透過の比 $t$ になります。
    $ t = (r_+ - r_-) / 2 = 1 / 2 dot ((1 - ii u)(1 + ii v) - (1 - ii v)(1 + ii u)) / ((1 + ii u)(1 + ii v)) = (ii (v - u)) / ((1 + ii u)(1 + ii v)) $
    分子を展開すると、1 と $u v$ の項が消えて、$2 ii (v - u)$ が残ります。

    両側のガラスは同じ屈折率で、角も同じなので、透過率は $T = abs(t)^2$ です。逆数のほうが簡単になります。分母の絶対値の2乗は $(1 + u^2)(1 + v^2)$ で、これは $(v - u)^2 + (1 + u v)^2$ と書きなおせます（展開すると、どちらも $1 + u^2 + v^2 + u^2 v^2$ です）。
    $ 1 / T = ((1 + u^2)(1 + v^2)) / (v - u)^2 = 1 + ((1 + u v) / (v - u))^2 $

    $u$ と $v$ の積は、$tanh$ が約分されて $kappa^2 \/ q^2$ です。$u$ と $v$ の差は、$w = kappa d \/ 2$ とおいて通分します。分子には $cosh^2 w - sinh^2 w = 1$ を、分母には $2 sinh w cosh w = sinh 2 w$ を使います。
    $ v - u = kappa / q ((cosh w) / (sinh w) - (sinh w) / (cosh w)) = kappa / q dot 1 / (sinh w cosh w) = (2 kappa) / (q sinh kappa d) $
    これを入れると $(1 + u v) \/ (v - u) = (q^2 + kappa^2) sinh kappa d \/ (2 q kappa)$ となり、透過率が決まります。
    $ T = [1 + ((q^2 + kappa^2) / (2 q kappa))^2 sinh^2 kappa d]^(-1) $

    #strong[数値]　$n = 1.50$、$theta_1 = 45 degree$ では、$n^2 sin^2 theta_1$ も $n^2 cos^2 theta_1$ も $2.25 times 0.5 = 1.125$ です。$q^2 = 1.125 thin k_0^2$、$kappa^2 = (1.125 - 1) k_0^2 = 0.125 thin k_0^2$ を、$sinh^2$ の前の係数に入れます。
    $ ((q^2 + kappa^2) / (2 q kappa))^2 = 1.25^2 / (4 times 1.125 times 0.125) = 1.5625 / 0.5625 = 25 / 9 $
    $T = 1 \/ 2$ になるのは、$(25 \/ 9) sinh^2 kappa d = 1$、つまり $sinh kappa d = 3 \/ 5$ のときです。$s = ee^(kappa d)$ とおくと $s - 1 \/ s = 1.2$、つまり $s^2 - 1.2 s - 1 = 0$ です。正の解は $s = 0.6 + sqrt(1.36) approx 1.766$ なので、$kappa d = ln 1.766 approx 0.569$ です。

    $kappa = sqrt(0.125) thin k_0 approx 0.3536 times 2 pi \/ lambda_0 approx 2.22 \/ lambda_0$ なので、$d approx 0.569 \/ 2.22 thin lambda_0 approx 0.26 lambda_0$ です。波長 600 nm の光なら、約 150 nm のすき間です。

    $d = lambda_0$ では $kappa d approx 2.22$ です。$ee^(-kappa d)$ は $ee^(kappa d)$ よりずっと小さいので、$sinh kappa d approx ee^(kappa d) \/ 2$ とみて、分母の1も落とします。
    $ T approx 9 / 25 dot 4 ee^(-2 kappa d) = 1.44 ee^(-2 kappa d) approx 1.44 / 85 approx 0.017 $

    #zu([2], fig2, [$n = 1.50$、$theta_1 = 45 degree$ のときの透過率。すき間が波長の4分の1ほどで半分になり、波長と同じ幅では 2% も通らない。])

    #kotae[$T = 1 \/ [1 + ((q^2 + kappa^2) \/ (2 q kappa))^2 sinh^2 kappa d]$。半分が通りぬけるのは $d approx 0.26 lambda_0$、$d = lambda_0$ では $T approx 0.017$。]

    #strong[(3)]　電場は $y$ 成分だけなので、ポインティングベクトル $bold(E) times bold(H)$ の $z$ 成分は $-E_y H_x$ です。(1) で使ったファラデーの法則から $tilde(H)_x = (ii \/ (mu_0 omega)) upright(d) tilde(E) \/ upright(d) z$ です。積の時間平均は、一方の複素共役をかけて実部をとり、半分にしたものです。
    $ chevron.l S_z chevron.r = -1 / 2 op("Re")[overline(tilde(E)) tilde(H)_x] = -1 / (2 mu_0 omega) op("Re")[ii overline(tilde(E)) (dif tilde(E)) / (dif z)] = 1 / (2 mu_0 omega) op("Im")[overline(tilde(E)) (dif tilde(E)) / (dif z)] $
    最後の等号では、$op("Re")[ii w] = -op("Im") w$ を使いました。

    $upright(d) tilde(E) \/ upright(d) z = kappa (-tilde(P) ee^(-kappa z) + tilde(Q) ee^(kappa z))$ を入れて展開します。
    $ overline(tilde(E)) (dif tilde(E)) / (dif z) = kappa (-abs(tilde(P))^2 ee^(-2 kappa z) + abs(tilde(Q))^2 ee^(2 kappa z) + overline(tilde(P)) tilde(Q) - tilde(P) overline(tilde(Q))) $
    はじめの2つの項は実数なので、虚部には現れません。残りの2つは互いに複素共役で、差は $2 ii op("Im")[overline(tilde(P)) tilde(Q)]$ です。
    $ chevron.l S_z chevron.r = kappa / (mu_0 omega) op("Im")[overline(tilde(P)) tilde(Q)] $
    $ee^(-kappa z)$ と $ee^(kappa z)$ が打ち消し合ったので、$z$ によりません。吸収がないので、すき間のどの断面でも、同じ流れになります。

    #strong[なぜ流れるのか]　$tilde(P) ee^(-kappa z)$ だけの場では、電場と磁場の強さの位相が $90 degree$ ずれていて、エネルギーは行ったり来たりするだけです。$tilde(Q) ee^(kappa z)$ だけの場でも同じです。境目が1つだけのときは、奥へ行くほど大きくなる $tilde(Q)$ の場がないので、流れは0です。

    すき間の右の端には、もう1つのガラスの面があります。そこで場の一部がはね返り、右の面から左へ減る場、つまり $tilde(Q) ee^(kappa z)$ が生まれます。すると、一方の場の電場と、もう一方の場の磁場の強さが重なります。2つの場の位相がずれていれば、この組み合わせは $90 degree$ のずれからはずれ、平均が0でない流れになります。

    #kotae[$chevron.l S_z chevron.r = (kappa \/ (mu_0 omega)) op("Im")[overline(tilde(P)) tilde(Q)]$ で、$z$ によらない。右の面があるために、奥へ減る場と奥へ増える場が、位相のずれた形で重なり、一方の電場ともう一方の磁場の強さの積が、平均0でなくなるから。]
  ]
  #verify(
    unit: [$q$ と $kappa$ はどちらも 1/m なので、$kappa \/ q$、$kappa d$、$T$ に単位はありません。$chevron.l S_z chevron.r$ は、(1/m)(V/m)² ÷ ((H/m)(1/s)) で、H $=$ V·s/A を使うと W/m² になります。],
    limit: [$d -> 0$ では $sinh kappa d -> 0$ で $T -> 1$ です。すき間がなくなれば、1つのガラスと同じです。$d -> infinity$ では $T -> 0$ で、ふつうの全反射に戻ります。],
    number: [(3) を (2) と比べます。右の面で $tilde(E) = t$、$upright(d) tilde(E) \/ upright(d) z = ii q t$ から $tilde(P)$、$tilde(Q)$ を求めると、$op("Im")[overline(tilde(P)) tilde(Q)] = q abs(t)^2 \/ (2 kappa)$ です。流れは $q abs(t)^2 \/ (2 mu_0 omega)$ となり、右のガラスを進む光の流れと一致します。],
  )
  #pitfall[
    #slip([(2) で、2つの場合を足しただけで、半分にしない], [左の入射波の振幅が2になってしまいます。], [透過率が4倍になり、$d -> 0$ で $T -> 4$ と、入ってきた光より多くなります。極限を確かめると気づけます。])
    #slip([透過率を、振幅の減り方だけから $ee^(-2 kappa d)$ とする], [右の面からはね返る場と、面での割合の係数が入っていません。], [半分になるすき間が $0.16 lambda_0$ と出ますが、その幅での正しい $T$ は約 0.74 です。広いすき間でも、$1.44$ 倍の違いが残ります。])
    #slip([(3) で、$tilde(P)$ の場の流れと $tilde(Q)$ の場の流れを別々に求めて足す], [流れは電場と磁場の強さの積なので、一方の電場ともう一方の磁場の強さをかけた項があります。], [どちらの流れも0なので、和も0になります。右のガラスへ光が進んでいくことと合いません。])
  ]
  #further[
    粒子の波でも、エネルギーが足りずに入れないはずの壁の中で、波は $ee^(-kappa z)$ と $ee^(kappa z)$ の和になり、壁が薄いと向こうへ通りぬけます。第39巻第2節「トンネル効果」では、同じ形の式で、通りぬける確率を求めます。
  ]
]
