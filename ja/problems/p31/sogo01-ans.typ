#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 ビームの断面。陽子1個にはたらく電場の力（外向き）と磁場の力（内向き）。右 軸からの距離 s と電場 E_s
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.2
  circle((0, 0), radius: R, fill: c.orange-l, stroke: 0.8pt + c.orange)
  // 電流は手前向き
  circle((0, 0), radius: 0.11, stroke: 0.7pt + c.ink, fill: white)
  circle((0, 0), radius: 0.03, fill: c.ink, stroke: none)
  content((-0.18, 0), anchor: "east", lab(size: 8pt)[$x$])
  // 磁場（反時計回り）
  for d in (70, 150, 230) {
    arc((1.62 * calc.cos(d * 1deg), 1.62 * calc.sin(d * 1deg)), start: d * 1deg, stop: (d + 48) * 1deg, radius: 1.62, stroke: (paint: c.green, thickness: 1.1pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  }
  content((-1.5, 1.35), anchor: "east", lab(size: 8.5pt, fill: c.green)[$bold(B)$])
  // 陽子と力
  let px = 0.72
  arr((px + 0.08, 0.07), (px + 1.5, 0.07), color: c.blue, w: 1.3pt)
  arr((px - 0.08, -0.07), (px - 0.6, -0.07), color: c.green, w: 1.3pt)
  circle((px, 0), radius: 0.09, fill: c.red, stroke: none)
  content((px + 1.55, 0.07), anchor: "west", lab(size: 8pt, fill: c.blue)[電場の力 $e E_s$])
  line((0.4, -0.14), (0.72, -0.78), (1.72, -0.78), stroke: (paint: c.green, thickness: 0.5pt))
  content((1.78, -0.78), anchor: "west", lab(size: 8pt, fill: c.green)[磁場の力 $beta^2 e E_s$])
  // 右：E_s(s)
  let ox = 6.4
  let oy = -1.35
  let sx = 0.85
  let sy = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 0.15, oy), (ox + 4.4 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 0.1), (ox, oy + 1.22 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 4.4 * sx + 0.05, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$（mm）])
  content((ox, oy + 1.22 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$E_s$（$10^4$~V/m）])
  for k in (1, 2, 3, 4) {
    line((ox + k * sx, oy - 0.06), (ox + k * sx, oy + 0.06), stroke: st)
    content((ox + k * sx, oy - 0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for (v, tx) in ((0.5, [$0.5$]), (1.0, [$1.0$])) {
    line((ox - 0.06, oy + v * sy), (ox + 0.06, oy + v * sy), stroke: st)
    content((ox - 0.12, oy + v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  line((ox, oy), (ox + sx, oy + sy), stroke: 1.4pt + c.blue)
  curve(u => (ox + u * sx, oy + sy / u), 1, 4.2, stroke: (paint: c.blue, thickness: 1.4pt))
  line((ox + 2 * sx, oy), (ox + 2 * sx, oy + 0.5 * sy), (ox, oy + 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((ox + 1.3 * sx, oy + 0.95 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[表面 $s = a$])
})

#solution([1], level: "sogo", title: [1本の陽子ビームを、2つの系と1つの作用で読む], aim: [電荷が止まって見える系で考え、4元の量として実験室へ戻す道すじを、電流・ポテンシャル・場・力・作用・エネルギーのすべてで通し、直接の計算と合うことを確かめること。], fuda: "31", back: [第1節の4元電流、第2節の4元ポテンシャル、第3〜5節の電磁場テンソルと場の変換、第6節の等速運動する電荷の場、第7節の荷電粒子のラグランジアン、第8・9節のラグランジアン密度とエネルギー運動量テンソル])[
  #plan[
    陽子と一緒に動く S′ では、止まった電荷の円柱があるだけなので、静電気の問題です。S での量は、4元電流・4元ポテンシャル・場の変換の式で、S′ から戻します。

    前半の (1)〜(4) で場を求め、後半の (5)〜(8) で、その場の中の陽子の動き、作用、エネルギーの流れを読みます。どこでも、電場の項と磁場の項の差 $1 - beta^2 = 1 \/ gamma^2$ が顔を出します。
  ]
  #solve[
    #strong[(1)]　1秒間に断面を通る電荷は、長さ $V$ の分の $lambda V$ です。これが $I$ なので
    $ lambda = I / V = 0.10 / (1.8 times 10^8) approx 5.6 times 10^(-10) "C/m" $
    です。S での電荷密度は $rho = lambda \/ (pi a^2)$ です。S では、ビームの長さが $1 \/ gamma$ に縮んで見えるので、電荷密度は S′ の $gamma$ 倍です。$gamma = 1.25$ から
    $ rho_0 = lambda / (gamma pi a^2) = (5.56 times 10^(-10)) / (1.25 times pi times (1.0 times 10^(-3))^2) approx 1.4 times 10^(-4) space "C/m"^3 $
    です。4元電流は、$rho_0$ に陽子の4元速度をかけたものです。S′ では陽子は止まっているので $(c rho_0, 0, 0, 0)$、S では $(gamma rho_0 c, gamma rho_0 V, 0, 0)$ です。

    #kotae[$lambda = 5.6 times 10^(-10)$~C/m、$rho_0 = 1.4 times 10^(-4)$~C/m³。\ 4元電流は、S′ で $(c rho_0, 0, 0, 0)$、S で $gamma rho_0 (c, V, 0, 0)$。]

    #strong[(2)]　S′ で、ビームと軸が同じ、半径 $s$（$s < a$）、長さ $ell$ の円柱にガウスの法則を使います。電場は軸から遠ざかる向きで、側面だけを通るので
    $ 2 pi s ell E'_s = (rho_0 pi s^2 ell) / epsilon_0 quad "より" quad E'_s = (rho_0 s) / (2 epsilon_0) $
    です。$phi'$ は $-E'_s$ を軸から $s$ まで積分したもので、$phi' = -rho_0 s^2 \/ (4 epsilon_0)$ です。

    S′ では $A'^mu = (phi' \/ c, 0, 0, 0)$ です。S へ戻す変換は、時間成分が $gamma (A'^0 + beta A'^1)$、$x$ 成分が $gamma (A'^1 + beta A'^0)$ なので
    $ phi / c = gamma phi' / c, quad A_x = gamma beta phi' / c = V / c^2 gamma phi' = V / c^2 phi, quad A_y = A_z = 0 $
    です。$s^2 = y^2 + z^2$ は変換で変わらないので、$phi = -gamma rho_0 s^2 \/ (4 epsilon_0)$ です。

    #strong[方程式を確かめる]　$phi$ は $t$ にも $x$ にもよらないので、$square$ は $partial^2 \/ partial y^2 + partial^2 \/ partial z^2$ です。$s^2$ にかけると4なので
    $ square phi = -(gamma rho_0) / epsilon_0 $
    です。$A^0 = phi \/ c$、$A_x = V phi \/ c^2$ と $1 \/ epsilon_0 = mu_0 c^2$ から、次のとおりです。
    $ square A^0 = -mu_0 gamma rho_0 c = -mu_0 J^0, quad square A_x = -mu_0 gamma rho_0 V = -mu_0 J^1 $
    $partial_mu A^mu$ は、$A^0$ の $t$ での微分と、$A_x$ の $x$ での微分の和で、どちらも0です。

    #kotae[ガウスの法則から $phi' = -rho_0 s^2 \/ (4 epsilon_0)$。変換して $phi = gamma phi'$、$A_x = V phi \/ c^2$。\ $square A^mu = -mu_0 J^mu$ と $partial_mu A^mu = 0$ を満たす。]

    #strong[(3)]　$phi$ も $A_x$ も時刻によらないので、$bold(E) = -nabla phi$ です。$s$ の向きの成分は、次のとおりです。
    $ E_s = -(dif phi) / (dif s) = (gamma rho_0 s) / (2 epsilon_0) $

    磁場は $bold(B) = op("rot") bold(A)$ です。$A_x$ だけが0でないので、$B_y = partial A_x \/ partial z$、$B_z = -partial A_x \/ partial y$ です。$y$ 軸の上（$y = s$、$z = 0$）では $B_y = 0$ で
    $ B_z = -V / c^2 (dif phi) / (dif s) = V / c^2 E_s $
    です。$x$ の向きに右ねじを進めるとき、$y$ 軸の上では $+z$ の向きに回るので、右ねじの向きです。ビームは軸のまわりに対称なので、ほかの向きでも同じです。

    表面（$s = a$）では、$gamma rho_0 pi a^2 = lambda$ から $E_s = lambda \/ (2 pi epsilon_0 a)$ です。
    $ E_s &= (2 times 9.0 times 10^9 times 5.56 times 10^(-10)) / (1.0 times 10^(-3)) approx 1.0 times 10^4 "V/m" \
      B &= (1.8 times 10^8 times 1.0 times 10^4) / (9.0 times 10^16) = 2.0 times 10^(-5) "T" $
    $B$ は、直線電流の磁場 $mu_0 I \/ (2 pi a) = 2.0 times 10^(-5)$~T と同じ値です。

    $y$ 軸の上では $E_y = E_s$ と $B_z = V E_s \/ c^2$ だけが0でないので、$F^(0 2) = E_s \/ c$、$F^(1 2) = V E_s \/ c^2$ と、添字を入れかえて符号を変えた $F^(2 0)$、$F^(2 1)$ です。

    #kotae[$E_s = gamma rho_0 s \/ (2 epsilon_0)$、$B = V E_s \/ c^2$（右ねじの向き）。表面で $1.0 times 10^4$~V/m と $2.0 times 10^(-5)$~T。\ $F^(0 2) = -F^(2 0) = E_s \/ c$、$F^(1 2) = -F^(2 1) = V E_s \/ c^2$。]

    #strong[(4)]　動く点電荷の電場は、すぐ横を通る瞬間にいちばん強く、止まった電荷の $gamma$ 倍です。陽子1個では
    $ E_1 = (gamma e) / (4 pi epsilon_0 s^2) = (1.25 times 9.0 times 10^9 times 1.6 times 10^(-19)) / (2.0 times 10^(-3))^2 = 4.5 times 10^(-4) "V/m" $
    です。ビームの外（$s > a$）では、全部の電荷が軸の上にあるのと同じなので
    $ E_"全体" = lambda / (2 pi epsilon_0 s) = (2 times 9.0 times 10^9 times 5.56 times 10^(-10)) / (2.0 times 10^(-3)) = 5.0 times 10^3 "V/m" $
    です。2つの比をとると
    $ E_"全体" / E_1 = lambda / (2 pi epsilon_0 s) dot (4 pi epsilon_0 s^2) / (gamma e) = lambda / e dot (2 s) / gamma approx 1.1 times 10^7 $
    です。$lambda \/ e$ は長さあたりの陽子の数なので、比は、長さ $2 s \/ gamma = 3.2$~mm の中の陽子の数です。

    いつも約1100万個の陽子が場をつくっているので、1個が入ったり出たりしても、場は1000万分の1ほどしか変わりません。陽子どうしの間隔も、S′ で $(rho_0 \/ e)^(-1 \/ 3) approx 10$~μm で、$s$ やビームの半径よりずっと短くなっています。だから、1個ずつの粒ではなく、なめらかな電荷の流れとみてかまいません。

    #kotae[1個の最大は $4.5 times 10^(-4)$~V/m、全体は $5.0 times 10^3$~V/m。比 $1.1 times 10^7$ は、長さ $2 s \/ gamma = 3.2$~mm の中の陽子の数。\ いつもこれだけ多くの陽子が場をつくるので、粒の出入りは目立たない。]

    #strong[(5)]　陽子のラグランジアンは $L = -m c^2 sqrt(1 - v^2 \/ c^2) - e phi + e v_x A_x$ です。$A_x = V phi \/ c^2$ を入れると、場の項は1つにまとまります。
    $ -e phi + e v_x V / c^2 phi = -e phi (1 - (v_x V) / c^2) $

    横の動きは小さく、力は軸から遠ざかる向きだけなので、陽子は軸から遠ざかる直線の上を動きます。$s$ についてのラグランジュ方程式を立てます。$v^2 = v_x^2 + dot(s)^2$ から $partial L \/ partial dot(s) = m dot(s) \/ sqrt(1 - v^2 \/ c^2)$ です。横の動きが小さければ、$v$ も $v_x$ も $V$ とみてよいので、これは $gamma m dot(s)$ で、かっこの中は $1 - V^2 \/ c^2 = 1 \/ gamma^2$ です。
    $ gamma m (dif^2 s) / (dif t^2) = -e / gamma^2 (dif phi) / (dif s) = e / gamma^2 dot (gamma rho_0 s) / (2 epsilon_0) quad "より" quad (dif^2 s) / (dif t^2) = (e rho_0) / (2 epsilon_0 m gamma^2) s $
    外向きの電場の力 $e E_s$ を、内向きの磁場の力 $e V B = beta^2 e E_s$ が一部打ち消し、差の $e E_s \/ gamma^2$ が残っています（図1の左）。

    #zu([1], fig1, [左：ビームの断面（$x$ の向きは紙面の裏から表へ）。陽子（赤）を、電場は外へ、磁場は内へ押す。右：実験室での電場。中では $s$ に比例し、外では $1 \/ s$ で弱まる。])

    #strong[S′ で確かめる]　S′ では電場だけがあり、陽子の速さは遅いので $m dif^2 s \/ upright(d) t'^2 = e rho_0 s \/ (2 epsilon_0)$ です。$s$ は横の長さなので、2つの系で同じです。陽子と一緒に動く時計では時間がゆっくり進み、$dif t' = upright(d) t \/ gamma$ です。$dif^2 s \/ upright(d) t'^2 = gamma^2 dif^2 s \/ upright(d) t^2$ を入れると、同じ式になります。

    #strong[1割ふえる時間]　$Omega = sqrt(e rho_0 \/ (2 epsilon_0 m gamma^2))$ とおきます。$1 \/ (2 epsilon_0) = 2 pi times 9.0 times 10^9$ を使うと、$Omega approx 2.2 times 10^7$~1/s です。はじめ横に動いていないので、広がりはじめは、加速度を $Omega^2 s_0$（$s_0$ ははじめの距離）とみて
    $ s approx s_0 (1 + 1 / 2 Omega^2 t^2) $
    です。どの陽子も同じ割合で広がるので、ビームは一様なままです。$Omega^2 t^2 \/ 2 = 0.1$ から
    $ t = sqrt(0.20) / Omega = 0.447 / (2.2 times 10^7) approx 2.0 times 10^(-8) "s" $
    です。このあいだに $V t = 1.8 times 10^8 times 2.0 times 10^(-8) = 3.6$~m 進みます。

    #kotae[$dif^2 s \/ upright(d) t^2 = e rho_0 s \/ (2 epsilon_0 m gamma^2)$。S′ の式を時間の遅れで直しても同じ。\ 半径が1割ふえるのは約 $2.0 times 10^(-8)$~s 後、約 3.6 m 進んだとき。]

    #strong[(6)]　S で、ビームの電荷密度は $gamma rho_0$、混ぜた負の電荷の密度は $-f gamma rho_0$ です。電場は電荷密度の合計に比例するので、$(1 - f) E_s$ になります（$E_s$ はビームだけの値）。負の電荷は止まっていて電流をつくらないので、磁場は変わりません。陽子にはたらく、軸から遠ざかる向きの力は
    $ e (1 - f) E_s - e V B = e E_s (1 - f - beta^2) = e E_s (1 / gamma^2 - f) $
    です。$f > 1 \/ gamma^2$ なら力は内向きで、ビームはしぼみます。

    $beta = 0.60$ では $1 \/ gamma^2 = 1 - 0.36 = 0.64$、$beta = 0.99$ では $1 - 0.9801 approx 0.020$ です。速いビームでは、磁場の力が、電場の力のほとんどをすでに打ち消しています。残りの $1 \/ gamma^2$ を消すだけでよいので、電荷密度の2%の負の電荷でも、ビームはまとまります。

    #kotae[外向きの力は $e E_s (1 \/ gamma^2 - f)$ で、$f > 1 \/ gamma^2$ なら内向き。$1 \/ gamma^2$ は $beta = 0.60$ で 0.64、$beta = 0.99$ で 0.020。\ 速いほど、磁場の力が電場の力を打ち消した残りが小さい。]

    #strong[(7)]　$U^mu$ は一定なので、$F^(mu nu) = partial^mu A^nu - partial^nu A^mu = (U^nu partial^mu psi - U^mu partial^nu psi) \/ c^2$ です。同じ形の $F_(mu nu)$ とかけて和をとると、4つの項のうち2つずつが同じ値になります。
    $ F_(mu nu) F^(mu nu) = 2 / c^4 ((U_nu U^nu) (partial_mu psi partial^mu psi) - (U^mu partial_mu psi)^2) $
    $U_nu U^nu = -c^2$ です。$psi$ は $t$ と $x$ によらず、$U^mu$ は時間と $x$ の成分しかもたないので、$U^mu partial_mu psi = 0$ です。同じ理由で $partial_mu psi partial^mu psi = abs(nabla psi)^2$ です。
    $ -1 / (4 mu_0) F_(mu nu) F^(mu nu) = 1 / (2 mu_0 c^2) abs(nabla psi)^2 = epsilon_0 / 2 abs(nabla psi)^2 $
    もう1つの項は、$J^mu = rho_0 U^mu$ から $J^mu A_mu = rho_0 psi U^mu U_mu \/ c^2 = -rho_0 psi$ です。合わせると
    $ cal(L) = epsilon_0 / 2 abs(nabla psi)^2 - rho_0 psi $
    です。使ったのは、添字を和でつぶした量と、$x$ の向きの変換で変わらない $y$、$z$、$rho_0$ だけなので、S でも S′ でも同じ式です。

    場のオイラー-ラグランジュ方程式は、$partial cal(L) \/ partial (partial_y psi) = epsilon_0 partial_y psi$、$partial cal(L) \/ partial psi = -rho_0$ などから
    $ epsilon_0 ((partial^2 psi) / (partial y^2) + (partial^2 psi) / (partial z^2)) + rho_0 = 0 quad "つまり" quad nabla^2 psi = -rho_0 / epsilon_0 $
    で、ポアソン方程式です。$phi' = -rho_0 (y^2 + z^2) \/ (4 epsilon_0)$ では $nabla^2 phi' = -4 rho_0 \/ (4 epsilon_0) = -rho_0 \/ epsilon_0$ となり、満たします。$psi = phi'$ とすると、$A^mu = psi U^mu \/ c^2$ は (2) の4元ポテンシャルそのものです。

    #kotae[$U_mu U^mu = -c^2$ と $U^mu partial_mu psi = 0$ から、どの系でも $cal(L) = (epsilon_0 \/ 2) abs(nabla psi)^2 - rho_0 psi$。\ 停留の条件は $nabla^2 psi = -rho_0 \/ epsilon_0$ で、$phi'$ が満たす。]

    #strong[(8)]　導体の管の中でも、対称性とガウスの法則・アンペールの法則から、場はこれまでと同じです。電場は軸から遠ざかる向き、磁場は軸のまわりを回る向きなので、エネルギーの流れは $+x$ の向きで
    $ S_x = 1 / mu_0 E_s B = V / (mu_0 c^2) E_s^2 = epsilon_0 V E_s^2 $
    です。断面で足します。$E_s$ は、中では $lambda s \/ (2 pi epsilon_0 a^2)$、外では $lambda \/ (2 pi epsilon_0 s)$ です（図1の右）。
    $ integral_0^b S_x 2 pi s dif s = (V lambda^2) / (2 pi epsilon_0) (integral_0^a s^3 / a^4 dif s + integral_a^b (dif s) / s) = (V lambda^2) / (2 pi epsilon_0) (1 / 4 + ln b / a) $

    $V lambda^2 = I^2 \/ V$ なので、係数は $2 times 9.0 times 10^9 times 0.10^2 \/ (1.8 times 10^8) = 1.0$~W です。$b \/ a = 20$ を入れると、次のとおりです。
    $ 1.0 times (0.25 + 2.996) "W" approx 3.2 "W" $

    #strong[陽子と比べる]　毎秒通る陽子の数は $I \/ e$ で、1個の運動エネルギーは $(gamma - 1) m c^2$ なので
    $ (gamma - 1) m c^2 I / e = 0.25 times 1.67 times 10^(-27) times 9.0 times 10^16 times 0.10 / (1.6 times 10^(-19)) approx 2.3 times 10^7 "W" $
    です。場が運ぶ分は、その $1.4 times 10^(-7)$ 倍しかありません。

    #strong[場の運動量]　運動量の密度は、エネルギーの流れを $c^2$ で割った $S_x \/ c^2$ です。断面で足すと、長さあたりの運動量は
    $ 3.2 / (9.0 times 10^16) approx 3.6 times 10^(-17) "kg/s" $
    で、1 m あたり $3.6 times 10^(-17)$~kg·m/s です。

    #kotae[場が運ぶエネルギーは毎秒 $(V lambda^2 \/ (2 pi epsilon_0)) (1 \/ 4 + ln (b \/ a)) = 3.2$~W で、陽子が運ぶ $2.3 times 10^7$~W の $1.4 times 10^(-7)$ 倍。\ 場の運動量は、長さ 1 m あたり $3.6 times 10^(-17)$~kg·m/s。]
  ]
  #verify(
    unit: [$V lambda^2 \/ epsilon_0$ は (m/s)(C²/m²)(N·m²/C²) = N·m/s = W です。$e rho_0 \/ (epsilon_0 m)$ は、$e rho_0 \/ epsilon_0$ が N/m なので (N/m)/kg = 1/s² で、$Omega$ は 1/s です。],
    limit: [$V -> 0$ では $gamma -> 1$ で、磁場は消え、(5) は電場だけで押される式、(6) の条件は $f > 1$（負の電荷のほうが多い）になります。$V -> c$ では $1 \/ gamma^2 -> 0$ で、(5) の広がりはどこまでも遅くなり、(6) では、ほんのわずかな負の電荷でもビームがしぼみます。],
    number: [表面で、不変量 $E^2 - c^2 B^2$ を2つの系で比べます。S では $(1 - beta^2) E_s^2$ で、その平方根は $0.80 times 1.0 times 10^4 = 8.0 times 10^3$~V/m です。S′ には電場だけがあり、$rho_0 a \/ (2 epsilon_0)$ を計算すると $8.0 times 10^3$~V/m で、一致します。],
  )
  #pitfall[
    #slip([(1) で $rho_0 = lambda \/ (pi a^2)$ とし、$gamma$ で割るのを忘れる], [$lambda$ は S で測った値で、S′ の線密度は $lambda \/ gamma$ です。], [$rho_0 = 1.8 times 10^(-4)$~C/m³ になります。(3) の表面の電場が $1.25 times 10^4$~V/m、磁場が $2.5 times 10^(-5)$~T となり、$mu_0 I \/ (2 pi a)$ と合わないので気づけます。])
    #slip([(5) で、電場の力だけを考える], [動く陽子は、ビーム自身の磁場からも力を受けます。], [時刻が $1.6 times 10^(-8)$~s、距離が 2.9 m になります。S′ から直した答えと $gamma$ 倍だけ食いちがうことで気づけます。])
    #slip([(6) で、しぼむ条件を $f > 1$ とする], [磁場の内向きの力を忘れています。], [$f = 1$ では電場が0で、残るのは内向きの磁場の力だけです。つり合う $f$ は1より小さいはずだと気づけます。])
  ]
  #further[
    実際の加速器では、磁石で外から磁場をかけて、ビームをまとめます。(5) の広がる力は $1 \/ gamma^2$ で小さくなるので、ビームが広がりやすいのは、まだ遅い、加速のはじめのほうです。
  ]
]
