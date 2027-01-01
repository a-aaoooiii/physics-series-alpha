#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：ばねでつながったおもりの列と、場。おもり（青）は横に並び、となりどうしをばね（灰のジグザグ）で、
// 床とも縦のばねでつなぐ。縦の変位 φ_j を、点を細かくした極限で場 φ(x)（薄い青の曲線）と見る。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let zig(a, b, n: 7, amp: 0.07, col: c.sub) = {
    let dx = b.at(0) - a.at(0)
    let dy = b.at(1) - a.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / len
    let uy = dy / len
    let pts = (a,)
    for i in range(1, 2 * n) {
      let t = len * i / (2 * n)
      let s = if calc.rem(i, 2) == 1 { amp } else { -amp }
      pts.push((a.at(0) + ux * t - uy * s, a.at(1) + uy * t + ux * s))
    }
    pts.push(b)
    line(..pts, stroke: 0.6pt + col)
  }
  let n = 9
  let dxs = 1.0
  let disp(j) = 0.55 * calc.sin(2 * calc.pi * j / (n - 1) * 1.0)
  line((-0.4, -1.6), (dxs * (n - 1) + 0.4, -1.6), stroke: 1.0pt + c.sub)
  for j in range(0, n) {
    let xj = j * dxs
    for k in range(0, 9) {
      line((xj - 0.25 + k * 0.06, -1.6), (xj - 0.31 + k * 0.06, -1.72), stroke: 0.4pt + c.sub)
    }
  }
  curve(t => (t, 0.55 * calc.sin(2 * calc.pi * t / ((n - 1) * dxs))), 0, (n - 1) * dxs, n: 120, stroke: 2.2pt + c.blue.lighten(65%))
  for j in range(0, n) {
    let xj = j * dxs
    zig((xj, -1.6), (xj, disp(j) - 0.12), n: 5, amp: 0.06)
    if j < n - 1 {
      zig((xj + 0.12, disp(j)), ((j + 1) * dxs - 0.12, disp(j + 1)), n: 4, amp: 0.06)
    }
  }
  for j in range(0, n) {
    circle((j * dxs, disp(j)), radius: 0.12, fill: c.blue, stroke: none)
  }
  line((2 * dxs + 0.25, 0), (2 * dxs + 0.25, disp(2)), stroke: 0.6pt + c.red, mark: (end: "stealth", fill: c.red, scale: 0.35))
  content((2 * dxs + 0.32, disp(2) / 2 - 0.07), anchor: "west", lab(size: 7.5pt, fill: c.red)[$phi_j$])
  line((-0.4, 0), (dxs * (n - 1) + 0.4, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((dxs * (n - 1) + 0.5, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$x$])
  content((4.8, 1.05), anchor: "south", lab(size: 7.5pt)[となりとのばね：$(1 slash 2)(nabla phi)^2$])
  content((4.0, -1.85), anchor: "north", lab(size: 7.5pt)[床へのばね：$(1 slash 2) m^2 phi^2$])
  content((0.15, 0.9), anchor: "west", lab(size: 7.5pt, fill: c.blue)[おもりの運動：$(1 slash 2) dot(phi)^2$])
})

// 図1.2：複素スカラー場の一様な解の、複素平面での動き。(a) A e^{−iωt} は時計回りに回り、電荷の密度は +2ωA²。
// (b) A e^{+iωt} は反時計回りで −2ωA²。(c) 実数の場 A cos ωt は実軸の上を往復し、0。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, kind, title, note) = {
    line((ox - 1.35, 0), (ox + 1.35, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    line((ox, -1.35), (ox, 1.35), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    content((ox + 1.4, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[Re])
    content((ox, 1.42), anchor: "south", lab(size: 7pt, fill: c.sub)[Im])
    if kind == 0 or kind == 1 {
      circle((ox, 0), radius: 0.95, stroke: 0.9pt + c.blue)
      let ang = if kind == 0 { -40deg } else { 40deg }
      circle((ox + 0.95 * calc.cos(ang), 0.95 * calc.sin(ang)), radius: 0.08, fill: c.blue, stroke: none)
      let a1 = if kind == 0 { 75deg } else { 105deg }
      let a2 = if kind == 0 { 15deg } else { 165deg }
      let rr = 1.17
      let npts = 30
      let pts = range(npts + 1).map(i => {
        let th = a1 + (a2 - a1) * i / npts
        (ox + rr * calc.cos(th), rr * calc.sin(th))
      })
      line(..pts.slice(0, npts - 2), stroke: 1.2pt + c.orange)
      arr(pts.at(npts - 3), pts.at(npts), color: c.orange, w: 1.2pt, s: 0.5)
    } else {
      line((ox - 0.95, 0), (ox + 0.95, 0), stroke: 2.2pt + c.blue.lighten(40%))
      arr((ox - 0.4, 0.22), (ox + 0.6, 0.22), color: c.orange, w: 1.0pt, s: 0.45)
      arr((ox + 0.4, -0.22), (ox - 0.6, -0.22), color: c.orange, w: 1.0pt, s: 0.45)
    }
    content((ox, -1.55), anchor: "north", lab(size: 7.5pt)[#title])
    content((ox, -2.0), anchor: "north", lab(size: 7.5pt, fill: c.red)[#note])
  }
  panel(0, 0, [(a) $A ee^(-ii omega t)$], [電荷の密度$+2 omega A^2$])
  panel(4.2, 1, [(b) $A ee^(ii omega t)$], [電荷の密度$-2 omega A^2$])
  panel(8.4, 2, [(c) $A cos omega t$], [電荷の密度 0])
})

#opener(no: 1, title: [場のラグランジアン], subtitle: [作用の停留条件からクライン-ゴルドン方程式を導く])

#goals(time: [70〜90#sym.wj;分],
  [#strong[スカラー場のラグランジアン密度]を書き、場のオイラー-ラグランジュ方程式からクライン-ゴルドン方程式を導ける],
  [正準運動量とハミルトニアン密度を求め、場のエネルギーが負にならず、保存することを示せる],
  [複素スカラー場の保存する流れを導き、#box[第50巻]の負になりうる密度が、電荷の密度として読めることを説明できる],
)

#prereq[#box[第31巻]#sym.wj;#box[第8節]（ラグランジアン密度、場のオイラー-ラグランジュ方程式）、#box[第14巻]#sym.wj;#box[第2節]（ハミルトニアン）、#box[第50巻]#sym.wj;#box[第1・2節]（クライン-ゴルドン方程式、負になりうる密度）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第50巻]では、クライン-ゴルドン方程式やディラック方程式を、1~つの粒子の波動関数の方程式として読もうとして、負のエネルギーや負の密度の問題に突き当たりました。

この巻では読み方を変えます。電磁場が空間のどこにでもある量であるように、クライン-ゴルドン方程式の$phi$も、空間のどこにでもある「場」の値だと考えるのです。

この節では、その場の運動を、弦のときと同じく作用の原理で書きます。すると、場のエネルギーはいつも0以上になり、負になりうる密度は、電荷の密度として自然に読めるようになります。

#recall(src: [#box[第31巻]#sym.wj;#box[第8節]、#box[第14巻]#sym.wj;#box[第2節]、#box[第50巻]#sym.wj;#box[第1・2節]])[
  - ラグランジアン密度（#box[第31巻]#sym.wj;#box[第8節]）：場$u(x, t)$の作用を$integral.double cal(L) dif x dif t$と書くときの$cal(L)(u, u_t, u_x)$をラグランジアン密度と呼び、作用が停留する条件は、場のオイラー-ラグランジュ方程式
    $ partial / (partial t) (partial cal(L)) / (partial u_t) + partial / (partial x) (partial cal(L)) / (partial u_x) - (partial cal(L)) / (partial u) = 0 $
    でした。ばねの床に乗った弦$cal(L) = (1 slash 2) rho u_t^2 - (1 slash 2) S u_x^2 - (1 slash 2) kappa u^2$では、分散関係が$omega^2 = (S k^2 + kappa) slash rho$になりました。
  - ハミルトニアン（#box[第14巻]#sym.wj;#box[第2節]）：一般化運動量$p_j = partial L slash partial dot(q)_j$を使って、$H = sum_j p_j dot(q)_j - L$と作ります。位置が時刻によらず、ポテンシャルエネルギーが速度を含まなければ、値は力学的エネルギーです。
  - クライン-ゴルドン方程式（#box[第50巻]#sym.wj;#box[第1・2節]）：自然単位系（$ℏ = c = 1$）で$(nabla^2 - partial_t^2 - m^2) phi = 0$です。平面波の解は$E = plus.minus sqrt(p^2 + m^2)$の両方の符号をもち、連続の式を満たす密度$rho = (ii slash (2 m))(phi^* dot(phi) - phi dot(phi)^*)$は負になりえました。
]

#part[実スカラー場]

#step(1, [3~次元の場の作用])[
  空間の各点$bold(x)$と各時刻$t$に1~つの実数$phi(bold(x), t)$が決まっているものを、#strong[実スカラー場]と呼ぶことにします。

  弦の変位$u(x, t)$を3~次元に広げたものです。作用を
  $ S = integral dif t integral dif^3 x thin cal(L)(phi, dot(phi), nabla phi) $
  と書くと、作用が停留する条件は、#box[第31巻]と同じ計算で、$x$の微分を$x$、$y$、$z$の3~つにしたものになります（#h(1.2pt)$partial_i = partial slash partial x_i$。4#sym.wj;元勾配は$partial_mu = (partial_t, nabla)$）。
  $ partial / (partial t) (partial cal(L)) / (partial dot(phi)) + sum_(i = 1)^3 partial / (partial x_i) (partial cal(L)) / (partial (partial_i phi)) - (partial cal(L)) / (partial phi) = 0 $
]

#step(2, [クライン-ゴルドン方程式を導くラグランジアン密度])[
  ばねの床に乗った弦で、$rho = S = 1$、$kappa = m^2$とおいたものを3~次元に広げて
  $ cal(L) = 1 / 2 dot(phi)^2 - 1 / 2 (nabla phi)^2 - 1 / 2 m^2 phi^2 $
  とします。微分は$partial cal(L) slash partial dot(phi) = dot(phi)$、#h(1.2pt)$partial cal(L) slash partial (partial_i phi) = -partial_i phi$、#h(1.2pt)$partial cal(L) slash partial phi = -m^2 phi$なので、ステップ1の式は
  $ dot.double(phi) - nabla^2 phi + m^2 phi = 0 $
  で、クライン-ゴルドン方程式です（図1.1）。
]

#definition(title: [定義　スカラー場のラグランジアン密度])[
  実スカラー場$phi$の
  $ cal(L) = 1 / 2 dot(phi)^2 - 1 / 2 (nabla phi)^2 - 1 / 2 m^2 phi^2 = -1 / 2 partial_mu phi thin partial^mu phi - 1 / 2 m^2 phi^2 $
  を、#strong[スカラー場のラグランジアン密度]（scalar field Lagrangian density）と呼びます。

  ここで$eta = "diag"(-1, 1, 1, 1)$、#h(1.2pt)$partial^mu phi = eta^(mu nu) partial_nu phi$です。場のオイラー-ラグランジュ方程式は、クライン-ゴルドン方程式になります。
]

#readeq[
  - #strong[3つの項]：$dot(phi)^2 slash 2$はおもりの運動エネルギー、$(nabla phi)^2 slash 2$はとなりの点との差によるばねのエネルギー、$m^2 phi^2 slash 2$は床へのばねのエネルギーにあたります（図1.1）。質量$m$は、場を0に引き戻すばねの強さです。
  - #strong[4#sym.wj;元の形]：$partial_mu phi thin partial^mu phi = -dot(phi)^2 + (nabla phi)^2$なので、2~つの書き方は同じです。$phi$は慣性系によらない値（$phi'(x') = phi(x)$）なので、#h(1.2pt)$partial_mu phi thin partial^mu phi$もどの慣性系でも同じ値で、$cal(L)$もそうなので、方程式もどの慣性系でも同じ形になります。
  - #strong[単位]：自然単位系では作用は単位のない数で、$dif t dif^3 x$は$"eV"^(-4)$なので、$cal(L)$は$"eV"^4$、$phi$はeVの単位をもちます。
]

#zu("1.1", fig11, [ばねでつながったおもりの列と場。おもりはとなりどうしと床にばねでつながっていて、縦の変位$phi_j$をもつ。点を細かくした極限で、変位を場$phi(x)$と見る。ラグランジアン密度の各項は順に、おもりの運動、隣とのばね、床につないだばねに対応する。])

#part[場のエネルギー]

#step(3, [正準運動量とハミルトニアン密度])[
  粒子の一般化運動量$p_j = partial L slash partial dot(q)_j$にならって、場の各点の#strong[正準運動量]を
  $ pi(bold(x), t) = (partial cal(L)) / (partial dot(phi)) = dot(phi) $
  とします。$H = sum_j p_j dot(q)_j - L$の和を空間の積分にかえて、$H = integral cal(H) dif^3 x$の密度は
  $ cal(H) = pi dot(phi) - cal(L) = 1 / 2 pi^2 + 1 / 2 (nabla phi)^2 + 1 / 2 m^2 phi^2 $
  です。
]

#step(4, [エネルギーの保存])[
  $H$を時間で微分すると、$dot(pi) = dot.double(phi)$で
  $ (dif H) / (dif t) = integral (dot(phi) dot.double(phi) + nabla phi dot nabla dot(phi) + m^2 phi dot(phi)) dif^3 x $
  です。第2項を空間座標について部分積分すると$-integral dot(phi) nabla^2 phi dif^3 x$を得ます（周期境界条件では向かい合う面で打ち消し合うため、境界の項は0）。したがって
  $ (dif H) / (dif t) = integral dot(phi) (dot.double(phi) - nabla^2 phi + m^2 phi) dif^3 x = 0 $
  で、かっこの中はクライン-ゴルドン方程式から0です。
]

#theorem(title: [定理　スカラー場のエネルギー])[
  実スカラー場のエネルギー$H = integral ((1 slash 2) pi^2 + (1 slash 2) (nabla phi)^2 + (1 slash 2) m^2 phi^2) dif^3 x$は、0以上で、遠くで0になる場がクライン-ゴルドン方程式にしたがうとき一定です。
]

#readeq[
  - #strong[#box[第50巻]との違い]：平面波$cos(bold(k) dot bold(x) - omega t)$は、$ee^(-ii omega t)$と$ee^(ii omega t)$の両方の時間の依存をふくみますが、場のエネルギーは2#sym.wj;乗の和なので負になりません。「振動数が負の成分」は、「エネルギーが負の状態」ではないのです。
  - #strong[確かめ]：一様な場$phi = A cos m t$（$bold(k) = 0$）では
    $ cal(H) = 1 / 2 m^2 A^2 sin^2 m t + 1 / 2 m^2 A^2 cos^2 m t = 1 / 2 m^2 A^2 $
    で、一定です。
]

#part[複素スカラー場と電荷]

#step(5, [複素スカラー場])[
  複素数の値をとる場$phi$のラグランジアン密度を
  $ cal(L) = abs(dot(phi))^2 - abs(nabla phi)^2 - m^2 abs(phi)^2 $
  とします。$phi$と$phi^*$を別の場として変分します。$phi^*$についての方程式は、#h(1.2pt)$partial cal(L) slash partial dot(phi)^* = dot(phi)$などから
  $ dot.double(phi) - nabla^2 phi + m^2 phi = 0 $
  で、$phi$についての方程式はその複素共役です。$phi = (phi_1 + ii phi_2) slash sqrt(2)$（$phi_1$、$phi_2$は実数）と書くと、$cal(L)$は$phi_1$と$phi_2$の実スカラー場のラグランジアン密度の和になります（確認問題1.2）。

  エネルギーの密度も2~つの和$abs(dot(phi))^2 + abs(nabla phi)^2 + m^2 abs(phi)^2$で、0以上です。
]

#step(6, [位相の対称性と保存する流れ])[
  $cal(L)$は、$phi -> ee^(ii theta) phi$（$theta$は定数）と変えても変わりません。これに対応して保存する量があります。$j^0 = ii (phi^* dot(phi) - phi dot(phi)^*)$、$bold(j) = -ii (phi^* nabla phi - phi nabla phi^*)$とおくと
  $ partial_t j^0 = ii (phi^* dot.double(phi) - phi dot.double(phi)^*) = ii (phi^* nabla^2 phi - phi nabla^2 phi^*) = -nabla dot bold(j) $
  です。2~つめの等号ではクライン-ゴルドン方程式$dot.double(phi) = nabla^2 phi - m^2 phi$を代入しました。$m^2$を含む項は互いに打ち消し合います。したがって$partial_t j^0 + nabla dot bold(j) = 0$で、$Q = integral j^0 dif^3 x$は保存します。
]

#readeq[
  - #strong[#box[第50巻]の密度]：$j^0$は、#box[第50巻]の密度$rho = (ii slash (2 m))(phi^* dot(phi) - phi dot(phi)^*)$の$2 m$~倍です。確率密度としては負になって困りましたが、場の保存量としては、正にも負にもなる電荷の密度と読めば困りません。
  - #strong[符号]：$ee^(-ii omega t)$と$ee^(ii omega t)$では$Q$の符号が逆です（#study-ref("read-1")[解説例「一様な複素スカラー場の電荷」]、図1.2）。場を量子化すると、この2~つが、電荷が逆の粒子と反粒子になります（#box[第4節]）。
]

#example("read-1",split:false,title: [一様な複素スカラー場の電荷])[
  一様な解$phi = A ee^(-ii omega t)$（$A$は正の実数、$omega = m$）では、$dot(phi) = -ii omega phi$なので
  $ j^0 = ii (A ee^(ii omega t) (-ii omega A ee^(-ii omega t)) - A ee^(-ii omega t) (ii omega A ee^(ii omega t))) = ii (-ii omega - ii omega) A^2 = 2 omega A^2 $
  です。逆向きに回る$phi = A ee^(ii omega t)$では、同じ計算で、符号が逆の$j^0 = -2 omega A^2$になります。実数の場$A cos omega t = (A slash 2)(ee^(-ii omega t) + ee^(ii omega t))$では、$phi^* dot(phi)$が実数なので$j^0 = 0$です（図1.2）。エネルギーの密度は、どれも正です。
]

#zu("1.2", fig12, [一様な複素スカラー場の、複素平面での動き。(a) $A ee^(-ii omega t)$は時計回りに回り、電荷の密度は正。(b) $A ee^(ii omega t)$は反時計回りで、負。(c)実数の場は実軸の上を往復し、電荷の密度は0。])

#stuck[
  #qa(
    [ステップ5で、$phi$と$phi^*$を別々の場として変分してよいのは、なぜですか。],
    [複素数の場は、2~つの実数の場$phi_1$、$phi_2$と同じだけの自由度をもちます。$phi_1$と$phi_2$を独立に変分することは、$phi = (phi_1 + ii phi_2) slash sqrt(2)$と$phi^* = (phi_1 - ii phi_2) slash sqrt(2)$を独立に変分することと同じです。どちらで計算しても、同じ方程式が出ます。],
  )
]

#misread[
  「この巻の$phi$も、1~つの粒子の波動関数だ」というのは誤りです。$phi$は、電磁場と同じく空間のどこにでもある場の値で、粒子はこのあとの節で、場を量子化したときの振動の単位（量子）として現れます。

  だからこそ、$j^0$が負になっても困らないのです。
]

#summary[スカラー場のラグランジアン密度から、クライン-ゴルドン方程式が出ます。\ 場のエネルギーは0以上で、複素スカラー場では電荷が保存します。]

#exercise("E1-0", [同じ場を別の尺度で測る],kind:[例題])[
$ℏ=c=1$とします。実スカラー場のラグランジアン密度が
$ cal(L)=2 dot(u)^2-2(nabla u)^2-2m^2 u^2 $
です。正準運動量$p$を求め、ハミルトニアン密度を$u,p$で書いてください。場を$phi=2u$と置き直すと、$phi$の正準運動量は$p$の何倍ですか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  実スカラー場を調べます（自然単位系）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$cal(L) = -(1 slash 2) partial_mu phi thin partial^mu phi - (1 slash 2) m^2 phi^2$に、4#sym.wj;元の形の場のオイラー-ラグランジュ方程式$partial_mu (partial cal(L) slash partial (partial_mu phi)) - partial cal(L) slash partial phi = 0$を当てて、クライン-ゴルドン方程式を導きなさい。],
    [(2)　平面波$phi = A cos(bold(k) dot bold(x) - omega t)$（$omega^2 = k^2 + m^2$）のエネルギーの密度$cal(H)$を求め、時間で平均すると$(1 slash 2) omega^2 A^2$になることを示しなさい。],
    [(3)　$cal(L)$に$-(lambda slash 4!) phi^4$の項を加えるとき、$lambda$の単位を答えなさい。また、場の方程式を書き、エネルギー（$cal(H)$に$(lambda slash 4!) phi^4$が加わる）が保存することを示しなさい。],
  )
]

#exercise("s1.2", [1.2])[
  複素スカラー場を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$phi = (phi_1 + ii phi_2) slash sqrt(2)$とおくと、#h(1.2pt)$abs(dot(phi))^2 - abs(nabla phi)^2 - m^2 abs(phi)^2$が、$phi_1$と$phi_2$の実スカラー場のラグランジアン密度の和になることを示しなさい。],
    [(2)　$j^0$と$bold(j)$を$phi_1$、$phi_2$で書き、#h(1.2pt)$partial_t j^0 + nabla dot bold(j) = 0$を、$phi_1$、$phi_2$がしたがう方程式から確かめなさい。$phi_2 = 0$のとき（実数の場）、$j^0$はいくらですか。],
    [(3)　$phi = a ee^(ii (bold(k) dot bold(x) - omega t)) + b ee^(ii (bold(k) dot bold(x) + omega t))$について、$j^0$を時間で平均した値を求め、#box[第50巻]の密度$rho$の時間平均$(omega slash m)(abs(a)^2 - abs(b)^2)$と比べなさい。],
  )
]

#exercise("s1.3", [1.3])[
  ばねの床に乗った弦（#box[第31巻]#sym.wj;#box[第8節]）と比べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　弦の$cal(L) = (1 slash 2) rho u_t^2 - (1 slash 2) S u_x^2 - (1 slash 2) kappa u^2$で、波の速さを$v = sqrt(S slash rho)$と書きます。$u = phi slash sqrt(rho)$とおいて、$x$と$v t$を座標にすると、$cal(L)$がスカラー場のラグランジアン密度（1~次元）の定数倍になることを示し、$m$にあたる量を求めなさい。],
    [(2)　$rho = 1.0 times 10^(-2)$~#box[kg/m]、$S = 1.0 times 10^2$~N、$kappa = 1.0 times 10^2 space "N/m"^2$のとき、(1)の$m$にあたる量（$"m"^(-1)$の単位）と、いちばん低い角振動数を求めなさい。],
  )
]

#deepdive[
  ステップ6のように、作用を変えない連続的な変換（対称性）があると、保存する流れが1~つ決まります。

  これがネーターの定理（#box[第13巻]#sym.wj;#box[第2節]「ネーターの定理」）の、場の場合です。時間と空間の平行移動に対しては、エネルギーと運動量の密度と流れ（場のエネルギー運動量テンソル）が保存します。

  $phi^4$の項をもつ場は、自己相互作用のある場の、いちばん簡単な例で、#box[第57巻]#sym.wj;#box[第11節]「ヒッグス機構」で使います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([スカラー場のラグランジアン密度から、クライン-ゴルドン方程式を導ける], [ステップ1・2、定義、式を読む（最初）、図1.1、確認問題1.1(1)(3)・1.3]),
  ([正準運動量とハミルトニアン密度を求め、エネルギーが0以上で保存することを示せる], [ステップ3・4、定理、式を読む（2~つめ）、確認問題1.1(2)(3)]),
  ([複素スカラー場の保存する流れを導き、電荷の密度として読める理由を説明できる], [ステップ5・6、式を読む（3~つめ）、#study-ref("read-1")[解説例「一様な複素スカラー場の電荷」]、図1.2、手が止まりやすいところ、よくある誤解、確認問題1.2]),
)

#nextsec([第2節　振動子の集まりとしての場])[
  箱の中の場を正弦波の成分に分けると、成分の1~つ1~つが独立な調和振動子になることを見ます。場は、無数の振動子の集まりです。
]
]
