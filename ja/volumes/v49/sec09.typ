#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.2：物質だけの宇宙の a(t) を今の値 a_0 で割ったもの。今（τ = 0）に a/a_0 = 1、膨張率 H = 1 をそろえ、密度を臨界密度の 2 倍（k = 1）、
// 1 倍（k = 0）、0.3 倍（k = −1）にしたもの。横軸は τ = H(t − t_0)（H は今の膨張率）。
// k = 1：a = 1 − cos η、t = η − sin η（a = 1 は η = π/2）。k = 0：a = (1 + 1.5τ)^(2/3)。
// k = −1：a = A(cosh η − 1)、t = B(sinh η − η)、A = 0.3/1.4、B = 0.3/(2·0.7^1.5)。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.05
  let sy = 1.0
  let ymax = 3.2
  xy-axes(x0: -1.1, x1: 5.9, y0: 0, y1: ymax, sx: sx, sy: sy, xt: (-1, 1, 2, 3, 4, 5), yt: (2, 3), xl: [$H (t - t_0)$], yl: [$a slash a_0$])
  content((0.1, -0.14), anchor: "north-west", lab(size: 8pt, fill: c.sub)[今])
  let t1p = calc.pi / 2 - 1
  let kp = range(0, 121).map(j => { let e = j * 2 * calc.pi / 120; ((e - calc.sin(e) - t1p) * sx, (1 - calc.cos(e)) * sy) })
  line(..kp, stroke: 1.2pt + c.blue)
  let k0 = range(0, 121).map(j => { let tau = -2 / 3 + j * (3.15 + 2 / 3) / 120; (tau * sx, calc.pow(1 + 1.5 * tau, 2 / 3) * sy) })
  line(..k0, stroke: 1.2pt + c.green)
  let A = 0.3 / 1.4
  let B = 0.3 / (2 * calc.pow(0.7, 1.5))
  let e1 = calc.ln(1 + 1 / A + calc.sqrt(calc.pow(1 + 1 / A, 2) - 1))
  let t1m = B * ((calc.exp(e1) - calc.exp(-e1)) / 2 - e1)
  let km = range(0, 121).map(j => { let e = j * 3.6 / 120; ((B * ((calc.exp(e) - calc.exp(-e)) / 2 - e) - t1m) * sx, A * ((calc.exp(e) + calc.exp(-e)) / 2 - 1) * sy) }).filter(q => q.at(1) <= ymax * sy)
  line(..km, stroke: 1.2pt + c.orange)
  // 縦軸の 1 の目盛り。数字は、a < 1 の曲線が通る軸の左を避けて、右下に置く
  line((-0.06, 1 * sy), (0.06, 1 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
  circle((0, 1 * sy), radius: 0.06, fill: c.ink, stroke: none)
  content((0.12, 0.97 * sy), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$1$])
  content((1.22 * sx, 2.86 * sy), anchor: "east", lab(size: 7.5pt, fill: c.orange)[#align(right)[$k = -1$ \ （0.3倍）]])
  content((3.2 * sx, 2.9 * sy), anchor: "west", lab(size: 7.5pt, fill: c.green)[$k = 0$（1倍）])
  content((2.57 * sx, 2.08 * sy), anchor: "south", lab(size: 7.5pt, fill: c.blue)[$k = 1$（2倍）])
})

// 図9.1：密度とスケール因子（両対数）。物質は a^(−3)、放射は a^(−4) で薄まる。
// 今（a/a0 = 1）の物質の密度を 1、放射を 10^(−4) としたとき、a/a0 = 10^(−4) で等しい。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let sy = 0.235
  let P(u, v) = ((u + 5) * sx, (v + 4) * sy)
  line(P(-5, -4), P(0.35, -4), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(-5, -4), P(-5, 17), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(0.4, -4), anchor: "west", lab(size: 8pt, fill: c.sub)[$a slash a_0$])
  content(P(-4.95, 17.2), anchor: "south-west", lab(size: 8pt, fill: c.sub)[密度（今の物質の密度を1とする）])
  for (u, t) in ((-5, [$10^(-5)$]), (-4, [$10^(-4)$]), (-3, [$10^(-3)$]), (-2, [$10^(-2)$]), (-1, [$10^(-1)$]), (0, [1])) {
    line(P(u, -4), ((u + 5) * sx, -0.07), stroke: 0.5pt + c.sub)
    content(((u + 5) * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  for (v, t) in ((-4, [$10^(-4)$]), (0, [1]), (4, [$10^4$]), (8, [$10^8$]), (12, [$10^12$]), (16, [$10^16$])) {
    line(P(-5, v), (-0.07, (v + 4) * sy), stroke: 0.5pt + c.sub)
    content((-0.1, (v + 4) * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  line(P(-5, 15), P(0, 0), stroke: 1.2pt + c.blue)
  line(P(-5, 16), P(0, -4), stroke: 1.2pt + c.orange)
  circle(P(-4, 12), radius: 0.06, fill: c.ink, stroke: none)
  line(P(-4, 12), P(-4, -4), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content(P(-1.6, 5.2), anchor: "south-west", lab(size: 7.5pt, fill: c.blue)[物質（$a^(-3)$に比例）])
  content(P(-2.0, 2.0), anchor: "north-east", lab(size: 7.5pt, fill: c.orange)[放射（$a^(-4)$に比例）])
  content(P(-3.9, 12.3), anchor: "south-west", lab(size: 7.5pt)[等しくなる])
})

#opener(no: 9, title: [フリードマン方程式], subtitle: [宇宙の中身が、膨張の速さを決める])

#goals(time: [80〜100分],
  [FLRW計量のリッチテンソルを計算し、アインシュタイン方程式から#strong[フリードマン方程式]と、膨張の加速度の式を導ける],
  [エネルギー運動量の保存から密度の変わり方を導き、物質だけ・放射だけの平らな宇宙で$a(t)$を求められる],
  [膨張が減速する理由と、空間の曲がりが#strong[臨界密度]との大小で決まることを説明できる],
)

#prereq[#box[第8節]（FLRW計量、宇宙論的赤方偏移）、#box[第1節]（完全流体、曲がった時空の保存の式）、#box[第2節]（アインシュタイン方程式、トレースを逆にした形）、#box[第3節]（対角の計量のクリストッフェル記号、リッチテンソルの式）、#box[第32巻]#sym.wj;#box[第3節]（熱力学第一法則）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第8節]では、一様で等方な宇宙の計量を、対称性だけから組み立てました。残っているのは、スケール因子$a(t)$が時間とともにどう変わるかです。

宇宙の中身が変わると、膨張の速さも変わるのでしょうか。アインシュタイン方程式の右辺に物質や光の密度と圧力を入れ、左辺の計量と結びます。

1922~年にフリードマンは、宇宙が膨張したり収縮したりする解を見つけました。ここでは、物質だけの場合と放射だけの場合に分けて、スケール因子を時刻の関数として求めます。

#recall(src: [#box[第8節]、#box[第1・2・3節]、#box[第32巻]#sym.wj;#box[第3節]])[
  - FLRW計量（#box[第8節]）：$upright(d) s^2 = -upright(d) t^2 + a(t)^2 (dif chi^2 + S_k (chi)^2 dif Omega^2)$で、$S_k = sin chi$、$chi$、$sinh chi$（$k = 1$、$0$、#h(1.2pt)$-1$）は$S''_k = -k S_k$、$S'^2_k = 1 - k S_k^2$を満たします。膨張率は$H = dot(a) slash a$、宇宙論的赤方偏移は$1 + z = a(t_0) slash a(t_"e")$です。
  - 完全流体と保存の式（#box[第1節]）：$T^(mu nu) = (rho + p) u^mu u^nu + p g^(mu nu)$で
    $ nabla_mu T^(mu nu) = partial_mu T^(mu nu) + Gamma^mu_(mu lambda) T^(lambda nu) + Gamma^nu_(mu lambda) T^(mu lambda) = 0 $
    を満たします。光の気体では$p = rho slash 3$、ゆっくり動く粒子の集まりでは$p$は$rho$よりずっと小さく、$p = 0$（ちり）とみなせます。
  - アインシュタイン方程式（#box[第2節]）：$R_(mu nu) - (1 slash 2) g_(mu nu) R = 8 pi G T_(mu nu)$で、トレースを逆にした形は
    $ R_(mu nu) = 8 pi G (T_(mu nu) - 1 / 2 g_(mu nu) T), quad T = g^(mu nu) T_(mu nu) $
    です。止まった完全流体では、$R_(0 0) = 4 pi G (rho + 3 p)$となり、圧力も重力の源になりました。#box[第2節]の#study-ref("read-3")[解説例「圧力も重力の源になる」]で使った関係です。
  - 熱力学第一法則（#box[第32巻]#sym.wj;#box[第3節]）：準静的な過程で、仕事が体積の変化によるものだけなら$dif U = upright(d)' Q - P dif V$です。熱の出入りがなければ、内部エネルギーは、体積を押し広げる仕事の分だけ減ります。
  - 対角の計量（#box[第3節]ステップ2・3）：0でないクリストッフェル記号は
    $ Gamma^lambda_(mu mu) = -(partial_lambda g_(mu mu)) / (2 g_(lambda lambda)) quad (lambda != mu), quad Gamma^mu_(mu nu) = (partial_nu g_(mu mu)) / (2 g_(mu mu)) $
    の形に限られます。ここでは繰り返す添字について和をとりません。リッチテンソルは
    $ R_(j l) = partial_i Gamma^i_(l j) - partial_l partial_j ln sqrt(|g|) + (partial_m ln sqrt(|g|)) Gamma^m_(l j) - Gamma^i_(l m) Gamma^m_(i j) $
    です（$i$、$m$の和は、$t$もふくむ4~つの座標でとります）。
]

#part[FLRW計量の曲がり]

#step(1, [クリストッフェル記号])[
  座標を$(t, chi, theta, phi)$とすると、FLRW計量は対角で、$g_(t t) = -1$、$g_(chi chi) = a^2$、$g_(theta theta) = a^2 S^2$、$g_(phi phi) = a^2 S^2 sin^2 theta$です（$S = S_k (chi)$、$dot(a) = upright(d) a slash upright(d) t$、$S' = upright(d) S slash upright(d) chi$）。#box[第3節]の式から、0でないクリストッフェル記号は
  $ Gamma^t_(chi chi) = a dot(a), quad Gamma^t_(theta theta) = a dot(a) S^2, quad Gamma^t_(phi phi) = a dot(a) S^2 sin^2 theta $
  $ Gamma^chi_(t chi) = Gamma^theta_(t theta) = Gamma^phi_(t phi) = dot(a) / a $
  と、空間だけの
  $ Gamma^chi_(theta theta) = -S S', quad Gamma^chi_(phi phi) = -S S' sin^2 theta, quad Gamma^theta_(chi theta) = Gamma^phi_(chi phi) = S' / S $
  $ Gamma^theta_(phi phi) = -sin theta cos theta, quad Gamma^phi_(theta phi) = cot theta $
  と、下の添字を入れかえたものです。空間の添字$i$、$j$では$Gamma^t_(i j) = (dot(a) slash a) g_(i j)$とまとめられます。行列式は$g = -a^6 S^4 sin^2 theta$なので
  $ partial_t ln sqrt(|g|) = (3 dot(a)) / a, quad partial_chi ln sqrt(|g|) = (2 S') / S, quad partial_theta ln sqrt(|g|) = cot theta $
  です。
]

#step(2, [$R_(t t)$])[
  リッチテンソルの式の4~つの項を求めます。$Gamma^i_(t t)$はすべて0なので、第1~項と第3~項は0です。第2~項は$-partial_t (3 dot(a) slash a) = -3 dot.double(a) slash a + 3 dot(a)^2 slash a^2$です。

  第4~項の$Gamma^i_(t m) Gamma^m_(i t)$で0でないのは、$(i, m)$が$(chi, chi)$、$(theta, theta)$、$(phi, phi)$の3~つで、どれも$(dot(a) slash a)^2$です。第4~項にマイナスをつけて足すと
  $ R_(t t) = -(3 dot.double(a)) / a + (3 dot(a)^2) / a^2 - (3 dot(a)^2) / a^2 = -(3 dot.double(a)) / a $
  です。
]

#step(3, [空間の成分])[
  等方なので、$R_(t i)$は0です（0でなければ、空間の中の1~つの向きを決めてしまいます）。$R_(i j)$も、等方なら$g_(i j)$に比例します（確認問題9.1(1)）。

  比例の係数を、$R_(chi chi)$で求めます。第1~項は$partial_t Gamma^t_(chi chi) = dot(a)^2 + a dot.double(a)$、第2~項は$-partial_chi (2 S' slash S) = -2 S'' slash S + 2 S'^2 slash S^2$、第3~項は$m = t$だけが残って$(3 dot(a) slash a)(a dot(a)) = 3 dot(a)^2$です。

  第4~項の$Gamma^i_(chi m) Gamma^m_(i chi)$は、$(i, m)$が$(t, chi)$と$(chi, t)$で$a dot(a) dot dot(a) slash a$ずつ、$(theta, theta)$と$(phi, phi)$で$(S' slash S)^2$ずつなので、和は$2 dot(a)^2 + 2 S'^2 slash S^2$です。合わせて、$S'' = -k S$を使うと
  $ R_(chi chi) &= (dot(a)^2 + a dot.double(a)) + (-(2 S'') / S + (2 S'^2) / S^2) + 3 dot(a)^2 - (2 dot(a)^2 + (2 S'^2) / S^2) \
    &= a dot.double(a) + 2 dot(a)^2 - (2 S'') / S = a dot.double(a) + 2 dot(a)^2 + 2 k $
  です。$g_(chi chi) = a^2$なので
  $ R_(i j) = (dot.double(a) / a + (2 dot(a)^2) / a^2 + (2 k) / a^2) g_(i j) $
  です。空間の曲がり$k$は、$2 k slash a^2$の形で入ります。
]

#part[フリードマン方程式]

#step(4, [物質の側])[
  共動する観測者は物質と一緒に動くので（#box[第8節]ステップ1）、物質の4#sym.wj;元速度は$u^mu = (1, 0, 0, 0)$、添字を下げると$u_mu = (-1, 0, 0, 0)$です。完全流体のテンソルの添字を下げると
  $ T_(t t) = (rho + p) - p = rho, quad T_(i j) = p g_(i j), quad T = -rho + 3 p $
  です。トレースを逆にした形に入れると
  $ R_(t t) = 8 pi G (rho - 1 / 2 (-1)(-rho + 3 p)) = 4 pi G (rho + 3 p) $
  $ R_(i j) = 8 pi G (p - 1 / 2 (-rho + 3 p)) g_(i j) = 4 pi G (rho - p) g_(i j) $
  です。
]

#step(5, [2~つの式])[
  ステップ2と4の$R_(t t)$を等しいとおくと、#h(1.2pt)$-3 dot.double(a) slash a = 4 pi G (rho + 3 p)$です。ステップ3と4の$R_(i j)$の係数を等しいとおくと
  $ dot.double(a) / a + (2 dot(a)^2) / a^2 + (2 k) / a^2 = 4 pi G (rho - p) $
  です。これに$dot.double(a) slash a = -(4 pi G slash 3)(rho + 3 p)$を入れると
  $ (2 dot(a)^2) / a^2 + (2 k) / a^2 = 4 pi G (rho - p) + (4 pi G) / 3 (rho + 3 p) = (16 pi G) / 3 rho $
  で、$p$が消えます。
]

#theorem(title: [定理　フリードマン方程式])[
  一様で等方な宇宙で、スケール因子は
  $ (dot(a) / a)^2 = (8 pi G) / 3 rho - k / a^2, quad dot.double(a) / a = -(4 pi G) / 3 (rho + 3 p) $
  を満たします。1~つめの式を#strong[フリードマン方程式]（Friedmann equation）と呼びます。2~つめの式は、膨張の加速度を決めます。
]

#readeq[
  - #strong[意味]：1~つめの式は、膨張の速さ$H = dot(a) slash a$が、密度$rho$と空間の曲がり$k$で決まることを表します。2~つめの式から、$rho + 3 p > 0$のふつうの物質や光では$dot.double(a) < 0$で、膨張はだんだん遅くなります。重力が、遠ざかる銀河を引きもどす向きにはたらくからです。圧力も、#box[第2節]で見たとおり、引力を強める向きに入ります。
  - #strong[単位]：SIでは$(dot(a) slash a)^2 = (8 pi G slash 3) rho - k c^2 slash a^2$で、$rho$は質量の密度（$"kg/m"^3$）、2~つめの式の$rho + 3 p$は$rho + 3 p slash c^2$です。
  - #strong[確かめ]：2~つの式は、次のステップ6の保存の式と組になっています。1~つめの式を時間で微分し、保存の式を使うと、2~つめの式が出ます（確認問題9.1(2)）。
]

#analogy[
  半径$D = a chi$の、一様なちりの球を考えます。外の物質は殻の中に力をおよぼさない（図3.2）ので、表面の銀河は中の質量$M$だけに引かれ、1~kgあたりのエネルギー$(1 slash 2) dot(D)^2 - G M slash D = E$が一定です。

  $M = (4 pi slash 3) rho D^3$を入れて$D^2 slash 2$で割ると
  $ (dot(a) / a)^2 = (8 pi G) / 3 rho + (2 E) / (chi^2 a^2) $
  で、$k$を$-2 E slash chi^2$と読めば、フリードマン方程式と同じ形です。$k = 1$はエネルギーが負（いつか引きもどされる）、$k = -1$は正（逃げきる）にあたります。

  ただし、圧力が重力の源になること（$rho + 3 p$）は、このたとえには出てきません。$k$が空間の曲がりであることも、一般相対論でわかることです。
]

#part[膨張する宇宙の解]

#step(6, [密度の変わり方])[
  保存の式$nabla_mu T^(mu nu) = 0$の$nu = t$の成分を計算します。$T^(t t) = rho$は$t$だけの関数で、$T^(t i) = 0$、$T^(i j) = p g^(i j)$です。第2~項は$Gamma^mu_(mu t) T^(t t) = partial_t ln sqrt(|g|) times rho = 3 (dot(a) slash a) rho$、第3~項は$Gamma^t_(i j) T^(i j) = (dot(a) slash a) g_(i j) p g^(i j) = 3 (dot(a) slash a) p$なので
  $ dot(rho) + (3 dot(a)) / a (rho + p) = 0 $
  です。両辺に$a^3$をかけて積の微分にまとめると、$dif (rho a^3) slash upright(d) t=-p dif (a^3) slash upright(d) t$です。共動座標で境界を固定した領域の体積$V$は$a^3$に比例します。左辺を領域内のエネルギーの変化率に直すと、右辺は$-p dif V slash upright(d) t$です。熱の出入りがないときの熱力学第一法則と同じ形になります。
]

#readeq[
  - #strong[ちり]（$p = 0$）：$rho a^3$が一定で、$rho$は$a^(-3)$に比例します。粒子の数は変わらず、体積が$a^3$~倍になるだけです。
  - #strong[放射]（光の気体、$p = rho slash 3$）：$dot(rho) + 4 (dot(a) slash a) rho = 0$から、$rho$は$a^(-4)$に比例します。光子の数の密度は$a^(-3)$に比例し、1~つの光子のエネルギー（$h f$、波長に反比例）は、#box[第8節]の赤方偏移で$a^(-1)$に比例して下がるので、合わせて$a^(-4)$です。
  - #strong[混ざっているとき]：$a$が小さい昔ほど、放射の割合が大きくなります（図9.1）。
]

#zu("9.1", fig91, [物質と放射の密度とスケール因子（両対数）。物質は$a^(-3)$、放射は$a^(-4)$に比例して薄まる。図は、今の放射の密度を物質の$10^(-4)$~倍としたもので、$a slash a_0 = 10^(-4)$より昔は放射のほうが多い。])

#step(7, [平らな宇宙の解])[
  $k = 0$とします。物質だけなら、ある時刻の値$rho_1$、$a_1$を使って$rho = rho_1 (a_1 slash a)^3$なので、フリードマン方程式は
  $ dot(a)^2 = (8 pi G rho_1 a_1^3) / 3 dot 1 / a, quad sqrt(a) dif a = C dif t quad (C = sqrt((8 pi G rho_1 a_1^3) / 3)) $
  です。膨張する解では$dot(a)>0$なので正の平方根を選びました。$a=0$となる時刻を$t=0$にとって積分すると、$(2 slash 3) a^(3 slash 2)=C t$です。両辺を$2 slash 3$~乗すると
  $ a prop t^(2 slash 3), quad H = dot(a) / a = 2 / (3 t) $
  です。放射だけなら$rho=rho_1 (a_1 slash a)^4$なので、今度は$a dot(a)$が一定です。これは$a^2$の時間微分の半分ですから、$a^2$が$t$に比例し、
  $ a prop t^(1 slash 2), quad H = 1 / (2 t) $
  です（確認問題9.2(1)）。どちらも、時間をさかのぼると、ある時刻に$a = 0$になります。そこでは、銀河のあいだの距離がすべて0で、密度は無限大です。
]

#example("read-13",split:false,title: [放射だけの宇宙の密度])[
  放射だけの平らな宇宙では、$H = 1 slash (2 t)$をフリードマン方程式に入れて
  $ rho = (3 H^2) / (8 pi G) = 3 / (32 pi G t^2) $
  です。密度を決めるのは膨張開始からの時間$t$です。$t=1$~sでの質量密度をSIで求めると
  $ rho = 3 / (32 pi times 6.67 times 10^(-11) times 1^2) space "kg/m"^3 approx 4.5 times 10^8 space "kg/m"^3 $
  で、水の約45#sym.wj;万倍です。
]

#stuck[
  #qa(
    [放射の密度は$a^(-4)$に比例して下がりますが、そのエネルギーはどこへ行ったのですか。],
    [ステップ6のとおり、共動座標の領域の中のエネルギーは、圧力が領域を押し広げる仕事の分だけ減ります。ただし、宇宙全体を1~つの系として、全体のエネルギーが保存するとはいえません。#box[第1節]で見たとおり、曲がった時空の$nabla_mu T^(mu nu) = 0$は、全体のエネルギーが一定という意味の保存則とはかぎらないからです。],
  )
]

#step(8, [空間の曲がりと密度])[
  フリードマン方程式を$k$について解くと
  $ k / a^2 = (8 pi G) / 3 rho - H^2 = (8 pi G) / 3 (rho - rho_"c"), quad rho_"c" = (3 H^2) / (8 pi G) $
  です。$a^2 > 0$なので、$k$の符号は$rho - rho_"c"$の符号と同じです。ある時刻の膨張率$H$と密度$rho$を測れば、空間の曲がり方がわかります。
]

#definition(title: [定義　臨界密度])[
  膨張率が$H$の時刻に
  $ rho_"c" = (3 H^2) / (8 pi G) $
  を#strong[臨界密度]（critical density）と呼びます。$rho > rho_"c"$なら$k = 1$、$rho = rho_"c"$なら$k = 0$、$rho < rho_"c"$なら$k = -1$です。
]

#example("read-14",split:false,title: [臨界密度の大きさ])[
  #box[第8節]の#study-ref("read-11")[解説例「光より速く遠ざかる距離」]と同じく、今の宇宙に近い膨張率$H=2.2 times 10^(-18) space "s"^(-1)$を使います。臨界密度の式に代入すると
  $ rho_"c" = (3 times (2.2 times 10^(-18))^2) / (8 pi times 6.67 times 10^(-11)) space "kg/m"^3 approx 8.7 times 10^(-27) space "kg/m"^3 $
  です。水素原子の質量$1.67 times 10^(-27)$~kgで割ると、$1 space "m"^3$あたり約5~個です。空気（約$1.2 space "kg/m"^3$）とくらべて、とても薄い密度で、空間が平らかどうかが決まります。
]

#zu("9.2", fig92, [物質だけの宇宙のスケール因子を、今（時刻$t_0$、黒い点）の値$a_0$で割ったもの。今の膨張率$H$をそろえ、密度を臨界密度の2~倍（$k = 1$、青）、1~倍（$k = 0$、緑）、0.3~倍（$k = -1$、橙）にした。$k = 1$では膨張が止まって縮みはじめる。])

#readeq[
  - #strong[行く末]：物質だけなら、$rho a^3$が一定なので$dot(a)^2 = C^2 slash a - k$です。$k = 1$では、$a = C^2$で$dot(a) = 0$になり、$dot.double(a) < 0$なので、そこから縮みはじめます。$k = 0$では、$dot(a)$は0に近づきながら、膨張を続けます。$k = -1$では、$dot(a)$は1（光の速さ）に近づき、膨張を続けます（図9.2、確認問題9.3）。
  - #strong[曲がりは変わらない]：$k$は定数なので、ある時刻に平らな宇宙は、いつまでも平らです。
]

#misread[
  「宇宙は、空間の中の1#sym.wj;点から爆発して広がった」は誤りです。$a -> 0$は、空間のどの点でも、銀河のあいだの距離が同時に0に近づくことで、空間の中に中心はありません（#box[第8節]で見たとおり、どの銀河から見ても同じです）。

  $k = 0$、#h(1.2pt)$-1$なら、空間は$a -> 0$のときでも、どこまでも続いています。
]

#summary[宇宙の膨張は、フリードマン方程式$(dot(a) slash a)^2 = (8 pi G slash 3) rho - k slash a^2$にしたがいます。\ 物質は$a^(-3)$、放射は$a^(-4)$で薄まり、平らな宇宙では$a prop t^(2 slash 3)$、$t^(1 slash 2)$です。]

#exercise("E9-0", [膨張率が半分になるまで],kind:[例題])[
空間が平らで宇宙定数が0の膨張宇宙を2つ考えます。一方は圧力のない物質だけ、もう一方は放射だけを含みます。膨張率が初めの半分になるまでに、密度とスケール因子はそれぞれ何倍になりますか。
]

#part[確認問題]

#exercise("s9.1", [9.1])[
  フリードマン方程式の道すじを確かめます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$R_(theta theta) = (a dot.double(a) + 2 dot(a)^2 + 2 k) S^2$を、リッチテンソルの式で確かめなさい（$S'^2 = 1 - k S^2$を使います）。],
    [(2)　フリードマン方程式を時間で微分し、ステップ6の式を使って、膨張の加速度の式を導きなさい。],
    [(3)　平らな宇宙を、直交座標の共動座標で$dif s^2 = -upright(d) t^2 + a^2 (dif x^2 + dif y^2 + dif z^2)$と書きます。0でないクリストッフェル記号と$R_(t t)$、$R_(x x)$を求め、アインシュタイン方程式から$k = 0$のフリードマン方程式を導きなさい。],
  )
]

#exercise("s9.2", [9.2])[
  宇宙の中身と膨張の速さを調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　放射（$p = rho slash 3$）だけの平らな宇宙で、ステップ6の式から$rho$が$a^(-4)$に比例することを導き、$a$が$t^(1 slash 2)$に比例し、$H = 1 slash (2 t)$となることを示しなさい。],
    [(2)　物質だけの平らな宇宙で、密度が$rho = 1 slash (6 pi G t^2)$となることを示しなさい（$c = 1$）。],
    [(3)　今、放射のエネルギーの密度が物質の$1 slash 3400$だとします。2~つが等しかったとき、$a$は今の何分の1でしたか。そのとき出た光の赤方偏移$z$も求めなさい。],
  )
]

#exercise("s9.3", [9.3])[
  空間の曲がりと、宇宙の行く末を調べます（物質だけ、$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$k = 1$のとき、ある時刻の密度$rho_1$とスケール因子$a_1$を使って、膨張が止まるときのスケール因子$a_"max"$を表しなさい。そのあと縮みはじめるのはなぜですか。],
    [(2)　その時刻に$rho_1 = 2 rho_"c"$なら、$a_"max"$は$a_1$の何倍ですか。],
    [(3)　$k = -1$のとき、$a$が大きくなると$dot(a)$が1に近づくことを示しなさい。そのとき、$a$は$t$とともにどう増えますか。],
  )
]

#deepdive[
  アインシュタインは1917~年、宇宙は止まっていると考えて、方程式に$Lambda g_(mu nu)$の項（宇宙項。$Lambda$は#box[第2節]の深追い注意の宇宙定数）を加えました。

  宇宙項はフリードマン方程式に$Lambda slash 3$を足し、$Lambda > 0$なら$p = -rho$の物質のように、膨張を加速させる向きにはたらきます。

  1998~年に、遠くの超新星の観測から、今の宇宙の膨張は加速していることがわかりました。これは#box[第58巻]#sym.wj;#box[第12節]「暗黒物質と暗黒エネルギー」で扱います。

  今の膨張率から、$a = 0$からの時間を見積もるのは#box[第58巻]#sym.wj;#box[第9節]「膨張する宇宙」、放射が多かった熱い昔の宇宙で軽い原子核ができたことは#box[第58巻]#sym.wj;#box[第11節]「ビッグバン元素合成」です。

  $a -> 0$の近くでは密度が限りなく大きくなり、一般相対論そのものが使えなくなると考えられています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([FLRW計量のリッチテンソルから、フリードマン方程式と膨張の加速度の式を導ける], [ステップ1〜5、定理（フリードマン方程式）、式を読む（定理のあと）、確認問題9.1]),
  ([保存の式から密度の変わり方を導き、平らな宇宙の$a(t)$を求められる], [ステップ6・7、式を読む（ステップ6のあと）、図9.1、#study-ref("read-13")[解説例「放射だけの宇宙の密度」]、手が止まりやすいところ、確認問題9.2]),
  ([膨張が減速する理由と、空間の曲がりと臨界密度の関係を説明できる], [式を読む（定理のあと）、たとえの限界、ステップ8、定義（臨界密度）、#study-ref("read-14")[解説例「臨界密度の大きさ」]、図9.2、式を読む（図9.2のあと）、よくある誤解、確認問題9.3]),
)

#nextsec([第50巻　場の量子論入門Ⅰ])[
  次の巻からは、量子力学と特殊相対論を1~つにします。相対論的な波動方程式を作ると、スピンと反粒子が自然に出てきます。

  この巻の宇宙と天体の話は、#box[第58巻]で、星の一生や宇宙の歴史と合わせて、もう1回使います。
]
]
