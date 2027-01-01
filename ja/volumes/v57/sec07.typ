#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let wavy(a, b, n: 6, amp: 0.08, col: c.orange) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let L = calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0))
  let (ux, uy) = ((x1 - x0) / L, (y1 - y0) / L)
  let pts = range(0, n * 12 + 1).map(i => {
    let s = i / (n * 12)
    let w = amp * calc.sin(2 * calc.pi * n * s)
    (x0 + ux * L * s - uy * w, y0 + uy * L * s + ux * w)
  })
  cetz.draw.line(..pts, stroke: (paint: col, thickness: 0.8pt))
}

// 図7.1：2つの止まった源が場の量子をやりとりする。縦が時間。(a)(b) は2つの順番、(c) は同じ源が出して吸う（距離によらない）。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let src(x, y0, y1) = line((x, y0), (x, y1), stroke: (paint: c.blue, thickness: 1.2pt))
  for (ox, lbl, e1, e2) in ((0, [(a) 1 が出して 2 が吸う], (0, 0.7), (1.6, 1.5)), (3.4, [(b) 2 が出して 1 が吸う], (1.6, 0.7), (0, 1.5))) {
    src(ox, 0, 2.2)
    src(ox + 1.6, 0, 2.2)
    wavy((ox + e1.at(0), e1.at(1)), (ox + e2.at(0), e2.at(1)), n: 5)
    circle((ox + e1.at(0), e1.at(1)), radius: 0.05, fill: c.ink, stroke: none)
    circle((ox + e2.at(0), e2.at(1)), radius: 0.05, fill: c.ink, stroke: none)
    content((ox, -0.12), anchor: "north", lab(size: 7pt, fill: c.blue)[$bold(x)_1$])
    content((ox + 1.6, -0.12), anchor: "north", lab(size: 7pt, fill: c.blue)[$bold(x)_2$])
    content((ox + 0.8, -0.55), anchor: "north", lab(size: 8pt, fill: c.ink, lbl))
  }
  let ox = 6.8
  src(ox, 0, 2.2)
  src(ox + 1.6, 0, 2.2)
  let pts = range(0, 61).map(i => { let s = i / 60; let a = -90deg + 180deg * s; (ox + 0.45 * calc.cos(a) + 0.05 * calc.sin(10 * calc.pi * s), 1.1 + 0.45 * calc.sin(a)) })
  line(..pts, stroke: (paint: c.orange, thickness: 0.8pt))
  circle((ox, 0.65), radius: 0.05, fill: c.ink, stroke: none)
  circle((ox, 1.55), radius: 0.05, fill: c.ink, stroke: none)
  content((ox, -0.12), anchor: "north", lab(size: 7pt, fill: c.blue)[$bold(x)_1$])
  content((ox + 1.6, -0.12), anchor: "north", lab(size: 7pt, fill: c.blue)[$bold(x)_2$])
  content((ox + 0.8, -0.55), anchor: "north", lab(size: 8pt, fill: c.ink)[(c) 同じ源が出して吸う])
  line((-0.6, 0), (-0.6, 2.2), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.65, 2.25), anchor: "south", lab(size: 8pt, fill: c.sub)[時間])
})

// 図7.2：伝搬関数 m²/(q² + m²)（実線）と、質量0の m²/q²（破線）。横は q/m（対数）。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 0.75
  let X(u) = (calc.log(u, base: 10) + 2) * sx
  let Y(v) = (calc.log(v, base: 10) + 4) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(100) + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(10) + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(100) + 0.35, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$q slash m$])
  content((0, Y(10) + 0.35), anchor: "south", lab(size: 7pt, fill: c.sub)[$m^2 slash (q^2 + m^2)$])
  for (u, s) in ((0.01, [0.01]), (0.1, [0.1]), (1, [1]), (10, [10]), (100, [100])) {
    line((X(u), -0.05), (X(u), 0.05), stroke: st)
    content((X(u), -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, s))
  }
  for (v, s) in ((0.0001, [$10^(-4)$]), (0.01, [$10^(-2)$]), (1, [1])) {
    line((-0.05, Y(v)), (0.05, Y(v)), stroke: st)
    content((-0.1, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub, s))
  }
  let pts = range(0, 121).map(i => { let u = calc.pow(10, -2 + 4 * i / 120); (X(u), Y(1 / (u * u + 1))) })
  line(..pts, stroke: 1.0pt + c.blue)
  let pts2 = range(0, 101).map(i => { let u = calc.pow(10, -0.5 + 2.5 * i / 100); (X(u), Y(1 / (u * u))) })
  line(..pts2, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  content((X(0.014), Y(1) - 0.2), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$q << m$：ほぼ一定 \ （接触の力）])
  content((X(6), Y(0.075)), anchor: "west", lab(size: 8pt, fill: c.blue)[$q >> m$：$1 slash q^2$に近づく])
  content((X(0.9), Y(3.0)), anchor: "west", lab(size: 8pt, fill: c.orange)[質量0なら$1 slash q^2$])
})

#opener(no: 7, title: [粒子の交換と伝搬関数], subtitle: [2~つの源が場の量子をやりとりすると、そのエネルギーの変化が力になる])

#goals(time: [90〜110分],
  [2~つの止まった源と量子化したスカラー場の相互作用を2#sym.wj;次の摂動で計算し、場の量子1~個の中間状態（#strong[仮想粒子]）からポテンシャルを導ける],
  [#strong[伝搬関数] $1 slash (q^2 + m^2)$のフーリエ変換が湯川ポテンシャルになり、質量0でクーロン型になることと、運動量の移りが小さいと接触の力になることを説明できる],
  [スカラー場のやりとりでは同じ源が引き合い、電磁場では同じ符号の電荷が反発する理由を、静的な場のエネルギーで説明できる],
)

#prereq[#box[第51巻第1・3・4節]（スカラー場のラグランジアン密度、場の量子化、フォック空間）、#box[第43巻第2節]（2#sym.wj;次の摂動）、#box[第56巻第3節]（湯川ポテンシャル）、#box[第44巻第8節]（ボルン近似）、#box[第31巻第9節]（電磁場のラグランジアン密度）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第56巻第3節]では、湯川ポテンシャルを、場の方程式$(nabla^2 - mu^2) phi = -g delta^3 (bold(r))$の解として、古典的な場の形から導きました。

そして、場の波を粒子とみて、到達距離から粒子の質量を見積もりました。では、量子論で「粒子をやりとりする」とは、正確にはどういうことでしょうか。

この節では、#box[第51巻]で量子化したスカラー場を2~つの止まった源と結合させ、2#sym.wj;次の摂動でエネルギーを計算します。

すると、場の量子を1~個だけもつ中間状態から、源の距離によるエネルギー、つまり力が出てきます。

これが、粒子のやりとりで力が生まれるという見方の中身です。

#recall(src: [#box[第51巻第1・3・4節]、#box[第43巻第2節]、#box[第56巻第3節]、#box[第44巻第8節]、#box[第31巻第9節]])[
  - 場の量子化（#box[第51巻第3節]）：1辺$L$、体積$V$の箱の中の実スカラー場は
    $ hat(phi)(bold(x)) = sum_(bold(k)) 1 / sqrt(2 omega_(bold(k)) V) (hat(a)_(bold(k)) ee^(ii bold(k) dot bold(x)) + hat(a)_(bold(k))^dagger ee^(-ii bold(k) dot bold(x))), quad omega_(bold(k)) = sqrt(k^2 + m^2) $
    で、$[hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = delta_(bold(k) bold(k)')$です。箱の中の$bold(k)$の数は、$dif^3 k$の中に$V dif^3 k slash (2 pi)^3$~個です。
  - フォック空間（#box[第51巻第4節]）：真空$|0 chevron.r$に$hat(a)_(bold(k))^dagger$をかけた$|bold(k) chevron.r$は、エネルギー$omega_(bold(k))$、運動量$bold(k)$の粒子が1~個ある状態です。$hat(a)_(bold(k)) |0 chevron.r = 0$です。
  - 2#sym.wj;次の摂動（#box[第43巻第2節]）：状態$|n chevron.r$のエネルギーの2#sym.wj;次の補正は
    $ sum_(m != n) abs(chevron.l m|hat(H)'|n chevron.r)^2 / (E_n^((0)) - E_m^((0))) $
    です。基底状態では分母が負なので、補正は0以下です。
  - 湯川ポテンシャル（#box[第56巻第3節]）：$ee^(-mu r) slash (4 pi r)$は$(nabla^2 - mu^2) phi = -delta^3 (bold(r))$の解で、そのフーリエ変換は$1 slash (k^2 + mu^2)$です。つまり
    $ integral (dif^3 k) / (2 pi)^3 (ee^(ii bold(k) dot bold(r))) / (k^2 + mu^2) = (ee^(-mu r)) / (4 pi r) $
    です。
  - ボルン近似（#box[第44巻第8節]）：散乱振幅は、ポテンシャルのフーリエ変換$tilde(V)(bold(q))$に比例します（$bold(q)$は運動量の移り）。
  - ラグランジアン密度（#box[第51巻第1節]、#box[第31巻第9節]）：実スカラー場と電磁場（$epsilon_0 = mu_0 = 1$）では
    $ cal(L)_phi &= 1 / 2 dot(phi)^2 - 1 / 2 (nabla phi)^2 - 1 / 2 m^2 phi^2 \
    cal(L)_"電磁" &= 1 / 2 (bold(E)^2 - bold(B)^2) - rho A^0 + bold(J) dot bold(A) $
    です。
]

#part[粒子のやりとりからポテンシャルへ]

#step(1, [源と場の結合])[
  位置$bold(x)_1$と$bold(x)_2$に止まった、2~つの点のような源があり、それぞれ強さ$g$でスカラー場と結合しているとします。

  源の密度を$rho(bold(x)) = g delta^3 (bold(x) - bold(x)_1) + g delta^3 (bold(x) - bold(x)_2)$として、結合のハミルトニアンを
  $ hat(H)' = -integral rho(bold(x)) hat(phi)(bold(x)) dif^3 x = -g [hat(phi)(bold(x)_1) + hat(phi)(bold(x)_2)] $
  とします。摂動がないときの基底状態は、場の量子がない真空$|0 chevron.r$で、そのエネルギーを$E_0$とします。

  $hat(phi)$は$hat(a)$と$hat(a)^dagger$の1#sym.wj;次式なので、$chevron.l 0|hat(H)'|0 chevron.r = 0$で、1#sym.wj;次の補正はありません。
]

#step(2, [場の量子1~個の中間状態])[
  2#sym.wj;次の補正では、$hat(H)'$が真空から移せる状態、つまり場の量子が1~個ある$|bold(k) chevron.r$（エネルギー$E_0 + omega_(bold(k))$）が中間状態になります。

  行列要素は、$hat(a)_(bold(k))^dagger$の項だけが残って
  $ chevron.l bold(k)|hat(phi)(bold(x))|0 chevron.r = (ee^(-ii bold(k) dot bold(x))) / sqrt(2 omega_(bold(k)) V), quad chevron.l bold(k)|hat(H)'|0 chevron.r = -g (ee^(-ii bold(k) dot bold(x)_1) + ee^(-ii bold(k) dot bold(x)_2)) / sqrt(2 omega_(bold(k)) V) $
  です。2#sym.wj;次の補正は
  $ Delta E = sum_(bold(k)) abs(chevron.l bold(k)|hat(H)'|0 chevron.r)^2 / (E_0 - (E_0 + omega_(bold(k)))) = -sum_(bold(k)) g^2 / (2 omega_(bold(k))^2 V) abs(ee^(-ii bold(k) dot bold(x)_1) + ee^(-ii bold(k) dot bold(x)_2))^2 $
  です。$bold(r) = bold(x)_1 - bold(x)_2$として、#h(1.2pt)$abs(dots)^2 = 2 + 2 cos(bold(k) dot bold(r))$です。

  「2」の項は、同じ源が場の量子を出して再び吸収する過程を表し、$bold(r)$によりません。図7.1の（c）がこの過程です。

  この項が変えるのは源自身のエネルギーだけで、力は生じません。一方、$cos(bold(k) dot bold(r))$の項は、一方の源が出した量子をもう一方が吸収する過程を表し、源の間の距離によって変わります。図7.1の（a）と（b）に示します。
]

#zu("7.1", fig71, [2#sym.wj;次の摂動の中間状態。縦軸は時間。（a）（b）では一方の源が出した量子をもう一方が吸収する。エネルギーが距離によって変わるため、力が生じる。（c）では同じ源が出して吸収するので、エネルギーは距離によらない。])

#step(3, [湯川ポテンシャルが出る])[
  距離による部分は
  $ V(r) = -g^2 / V sum_(bold(k)) (cos(bold(k) dot bold(r))) / (omega_(bold(k))^2) $
  です。左辺の$V(r)$はポテンシャルで、右辺の$V$は箱の体積です。箱を大きくすると、和は$V dif^3 k slash (2 pi)^3$をかけた積分になり、$omega_(bold(k))^2 = k^2 + m^2$です。

  $bold(k)$と$-bold(k)$の項を足すと、正弦の部分が打ち消し合います。したがって$cos(bold(k) dot bold(r))$を$ee^(ii bold(k) dot bold(r))$に置き換えても和は変わりません。よって
  $ V(r) = -g^2 integral (dif^3 k) / (2 pi)^3 (ee^(ii bold(k) dot bold(r))) / (k^2 + m^2) = -g^2 / (4 pi) (ee^(-m r)) / r $
  です。#box[第56巻第3節]の湯川ポテンシャルが、到達距離$a = 1 slash m$とともに出てきました。$V(r)$は負で、近づくほど低くなるので、同じ源どうしは引き合います（2~つの源の結合の符号が逆なら、$V(r)$は正で反発します）。
]

#part[伝搬関数と仮想粒子]

#step(4, [伝搬関数])[
  ステップ3の積分の中の$1 slash (k^2 + m^2)$は、運動量$bold(k)$を運ぶ場の量子のやりとりの「しやすさ」を表しています。

  止まった源のあいだでは、エネルギーの移り$q^0$は0で、運動量の移りは$bold(q) = bold(k)$です。一般に、4#sym.wj;元運動量$q^mu$を運ぶやりとりでは、この因子は
  $ 1 / (q^2 + m^2), quad q^2 = eta_(mu nu) q^mu q^nu = bold(q)^2 - (q^0)^2 $
  になります（この巻では示しません）。ボルン近似の散乱振幅はポテンシャルのフーリエ変換に比例するので、粒子のやりとりによる散乱の振幅は、結合の強さの2#sym.wj;乗$g^2$とこの因子の積で決まります。

  運動量の移りが小さい（$q << m$）と、因子は$1 slash m^2$でほぼ一定になり（図7.2）、そのフーリエ変換はデルタ関数です。

  重い粒子のやりとりは、2~つの粒子が触れたときだけはたらく、接触の力に見えます。逆に$q >> m$では、質量0の場合と同じ$1 slash q^2$に近づきます。
]

#definition(title: [定義　伝搬関数])[
  4#sym.wj;元運動量$q^mu$を運んで、質量$m$の粒子がやりとりされるときの因子
  $ D(q) = 1 / (q^2 + m^2), quad q^2 = bold(q)^2 - (q^0)^2 $
  を、#strong[伝搬関数]（propagator）と呼びます。止まった源のあいだでは、そのフーリエ変換が湯川ポテンシャルの形$ee^(-m r) slash (4 pi r)$になります。
]

#zu("7.2", fig72, [伝搬関数$m^2 slash (q^2 + m^2)$（実線、両方の軸は対数）。運動量の移り$q$が質量$m$よりずっと小さいとほぼ一定で、大きいと質量0の場合の$1 slash q^2$（破線）に近づく。])

#step(5, [仮想粒子])[
  ステップ2の中間状態$|bold(k) chevron.r$のエネルギーは$E_0 + omega_(bold(k))$で、はじめの$E_0$と等しくありません。摂動論の中間状態では、エネルギーが保存しなくてよく、その分母$-omega_(bold(k))$が伝搬関数の形を決めています。

  中間状態の量子そのものはエネルギー$omega_(bold(k))$をもちますが、源から源へ運ばれる4#sym.wj;元運動量を、源で保存するように数えると、止まった源のエネルギーは変わらないので$q = (0, bold(k))$です。

  この$q$は$q^2 + m^2 = k^2 + m^2 > 0$で、自由な粒子の$q^2 = -m^2$（$E^2 = p^2 + m^2$）を満たしません。エネルギーが保存しないことと、運ばれる$q$が関係を満たさないことは、同じことを別の側から見たものです。

  このように中間状態にだけ現れる粒子を、仮想粒子と呼びます。$omega_(bold(k))$だけエネルギーがずれた状態は、$1 slash omega_(bold(k))$ほどの時間しか続かず、その間に届く距離は$1 slash m$ほどです。

  これが、#box[第56巻第3節]で時間とエネルギーの関係から見積もった到達距離の、正確な意味です。
]

#definition(title: [定義　仮想粒子])[
  摂動論の中間状態にだけ現れ、エネルギーと運動量の関係$E^2 = bold(p)^2 + m^2$を満たさない粒子を、#strong[仮想粒子]（virtual particle）と呼びます。

  粒子のやりとりで力が生まれるとき、やりとりされるのは仮想粒子です。
]

#part[引力と斥力]

#step(6, [スカラー場では引き合い、電磁場では反発する])[
  ステップ3では、同じ源どうしが引き合いました。電磁場（光子）では、同じ符号の電荷は反発します。

  この違いを、止まった源のつくる古典的な場のエネルギーで見ます。時間によらない場では、スカラー場に源との結合$+rho phi$を加えたラグランジアン密度の符号を変えたものが、エネルギー
  $ H = integral [1 / 2 (nabla phi)^2 + 1 / 2 m^2 phi^2 - rho phi] dif^3 x $
  です。これを最小にする場は$(-nabla^2 + m^2) phi = rho$を満たし、部分積分を使うと
  $ H = -1 / 2 integral rho phi dif^3 x, quad "重なりの項" quad -integral rho_1 phi_2 dif^3 x = -g^2 / (4 pi) (ee^(-m r)) / r $
  です。重なりを表す2つの項$rho_1 phi_2$と$rho_2 phi_1$は、積分すると同じ値になります。源が近づくほどエネルギーが下がるので、力は引力です。

  電磁場の静電ポテンシャル$A^0$は、ラグランジアン密度$(bold(E)^2 - bold(B)^2) slash 2 - rho A^0$（#box[第31巻第9節]で$epsilon_0 = mu_0 = 1$、静的な場では$bold(E) = -nabla A^0$）に、#h(1.2pt)$+(1 slash 2)(nabla A^0)^2$と、スカラー場と逆の符号で入っています。

  $A^0$は4#sym.wj;元ポテンシャルの時間成分で、$eta^(0 0) = -1$の符号がつくからです。そのため、#h(1.2pt)$-nabla^2 A^0 = rho$の解で、エネルギーは$+(1 slash 2) integral rho A^0 dif^3 x$になり、電荷$q_1$、$q_2$の2~つの点電荷（この$q$は運動量の移りではありません）の重なりの項$+q_1 q_2 slash (4 pi r)$は、同じ符号の電荷で正、つまり斥力です。
]

#example("read-7",split:false,title: [低いエネルギーで弱い力が弱く見えるわけ])[
  光子（質量0）とWボソン（$M_"W" = 80.4$~GeV）のやりとりを、運動量の移り$q = 10$~MeVでくらべます。

  振幅は、結合の2#sym.wj;乗と伝搬関数の積に比例し、Wボソンとの結合の2#sym.wj;乗は、光子の$g^2 slash e^2 approx 4.3$~倍です（#box[第1節]のよくある誤解で見た「2~倍ほど」の2#sym.wj;乗にあたり、値の出どころは#box[第10節]で見ます）。比は
  $ (g^2 slash (q^2 + M_"W"^2)) / (e^2 slash q^2) approx 4.3 times (q / M_"W")^2 = 4.3 times ((0.010 "GeV") / (80.4 "GeV"))^2 approx 7 times 10^(-8) $
  です。結合の強さは光子より大きいのに、Wボソンが重いので、低いエネルギーでは$10^(-7)$ほどに抑えられます。

  $q$が$M_"W"$と同じくらいになると、この抑えがなくなります（確認問題7.3）。
]

#readeq[
  - #strong[力の到達距離は質量で決まる]：伝搬関数の$m^2$が、フーリエ変換で$ee^(-m r)$を生みます。質量0なら$1 slash r$で、どこまでも届きます。
  - #strong[やりとりされる粒子のスピンが符号を決める]：スピン0のやりとりは同じ源を引き寄せ、スピン1のやりとりは同じ符号の電荷を遠ざけます。重力（スピン2と考えられている）は、また引力になります（この巻では示しません）。
]

#stuck[
  #qa(
    [中間状態でエネルギーが保存しないのは、おかしくないですか。],
    [摂動論の中間状態は、計算の途中に現れるだけで、観測される状態ではありません。はじめと終わりの状態（ここでは、どちらも同じ真空$|0 chevron.r$）のあいだでは、エネルギーは保存しています。$Delta E$は、源との結合があるときとないときのエネルギーの差で、時間がたって下がるという意味ではありません。],
  )
  #qa(
    [同じ源が量子を出して吸収する「2」の項は、和をとると無限大になりませんか。],
    [なります（確認問題7.1(3)）。ただし距離によらないので、力を生みません。源の質量の決め直し（くりこみ）に吸収される量です。],
  )
]

#misread[
  「力を伝える粒子は、ボールのように一方から投げられ、他方に届く」は、正確ではありません。ボールの投げ合いでは引力を説明できませんが、ステップ3では引力が出ました。

  やりとりする仮想粒子は、自由な粒子のエネルギーと運動量の関係を満たしません。2通りの順序についてエネルギーの変化を足すと、源の間の距離に応じてエネルギーがどう変わるかがわかり、そこから力を求められます。
]

#summary[仮想粒子のやりとり（2#sym.wj;次の摂動）が、湯川ポテンシャルを生みます。\ 伝搬関数$1 slash (q^2 + m^2)$の$m$が、力の届く距離を決めます。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  2#sym.wj;次の摂動の計算を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$chevron.l 0|hat(phi)(bold(x))|0 chevron.r = 0$と$chevron.l bold(k)|hat(phi)(bold(x))|0 chevron.r = ee^(-ii bold(k) dot bold(x)) slash sqrt(2 omega_(bold(k)) V)$を示しなさい。],
    [(2)　$abs(ee^(-ii bold(k) dot bold(x)_1) + ee^(-ii bold(k) dot bold(x)_2))^2 = 2 + 2 cos(bold(k) dot bold(r))$を示しなさい。],
    [(3)　距離によらない部分$-(g^2 slash V) sum_(bold(k)) 1 slash omega_(bold(k))^2$を積分に直し、$k$の大きい側で発散することを示しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  伝搬関数とポテンシャルを調べます（$ℏ c = 197.3$~#box[MeV·fm]）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$m -> 0$のとき、ステップ3のポテンシャルが$-g^2 slash (4 pi r)$になることを確かめ、電磁気の$alpha slash r$（同じ符号の電荷どうし）を、$r = 1$~fmでMeVで求めなさい。],
    [(2)　π中間子（139.6~MeV）のやりとりで、$r = 1$、2、3~fmでの$ee^(-m r)$を求めなさい。],
    [(3)　静止した源の間で量子を交換するとき、伝搬関数の分母$q^2 + m^2$が0にならないことを示し、その量子が仮想粒子であることとどう関係するか述べなさい。質量が0の場合は運動量の移りが0でないとします。],
  )
]

#exercise("s7.3", [7.3])[
  重い粒子のやりとりを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$q << M$のとき、$1 slash (q^2 + M^2)$を$q^2 slash M^2$の1#sym.wj;次まで展開しなさい。その最初の項のフーリエ変換が、デルタ関数に比例することを述べなさい。],
    [(2)　運動量の移りが$q=100$~GeVのとき、Wボソンを交換する振幅を光子を交換する振幅で割りなさい。結合の2#sym.wj;乗の比は4.3、Wボソンの質量は80.4~GeVとします。],
    [(3)　静止した2~つの同じ符号の点電荷$q_1$、$q_2$について、ステップ6の考えで、場の重なりのエネルギーが$+q_1 q_2 slash (4 pi r)$になることを、点電荷$q_2$のつくる$A^0 = q_2 slash (4 pi r)$を使って確かめなさい。また、スカラー場と符号が逆になる理由を、ラグランジアン密度の勾配の項の符号から説明しなさい。],
  )
]

#deepdive[
  4#sym.wj;元運動量で書いた伝搬関数は、時間の順序が異なる2つの中間状態をまとめたものです。#box[図7.1の（a）と（b）]がその2通りを表します。

  場の量子論では、時空の2#sym.wj;点のあいだを粒子が伝わる振幅として定義します。仮想粒子のやりとりを図で表し、散乱の振幅を計算する規則が、#box[第8節]「ファインマン図」です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2#sym.wj;次の摂動で、場の量子1~個の中間状態から湯川ポテンシャルを導ける], [ステップ1〜3、図7.1、確認問題7.1]),
  ([伝搬関数のフーリエ変換と、質量0の場合・接触の力の場合を説明できる], [ステップ4・5、定義（伝搬関数・仮想粒子）、図7.2、#study-ref("read-7")[解説例「低いエネルギーで弱い力が弱く見えるわけ」]、確認問題7.2・7.3(1)(2)]),
  ([スカラー場と電磁場で、力の符号がちがう理由を説明できる], [ステップ6、式を読む、確認問題7.3(3)]),
)

#nextsec([第8節　ファインマン図])[
  粒子の反応を、点と線の図で表し、結合の強さと伝搬関数から振幅を組み立てる規則を学び、反応の断面積の比から、クォークの色の数を確かめます。
]
]
