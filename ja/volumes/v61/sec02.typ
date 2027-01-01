#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2.3 の軌道のデータは checks/fig_dpend.py でつくる（摩擦のある振り子、b = 0.3）。
#let dp = json("dpend.json")

// ── 図 ─────────────────────────────────────────────
// 図2.1：トレース τ と行列式 Δ の平面での、固定点の分類。赤の放物線 Δ = τ²/4 の上は固有値が複素数（渦状点）、
// 下で Δ > 0 なら実数で同じ符号（結節点）、Δ < 0 は鞍点。正の Δ 軸（緑）が渦心点。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.95
  xy-axes(x0: -3.3, x1: 3.3, y0: -1.5, y1: 3.1, sx: sx, sy: sy, xt: (), yt: (), xl: [$tau$], yl: [$Delta$])
  fplot(x => x * x / 4, -3.3, 3.3, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.1pt))
  line((0, 0), (0, 3.05 * sy), stroke: (paint: c.green, thickness: 2pt))
  content((0.15, -0.85 * sy), anchor: "west", lab(size: 8pt)[鞍点（$Delta < 0$）])
  content((-1.75 * sx, 2.35 * sy), lab(size: 8pt)[安定な渦状点])
  content((1.75 * sx, 2.35 * sy), lab(size: 8pt)[不安定な渦状点])
  content((-2.75 * sx, 0.5 * sy), align(center, lab(size: 8pt)[安定な\ 結節点]))
  content((2.75 * sx, 0.5 * sy), align(center, lab(size: 8pt)[不安定な\ 結節点]))
  content((0.12, 3.05 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[渦心点（$tau = 0$）])
  content((-3.3 * sx, 2.72 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.red)[$Delta = tau^2 slash 4$])
})

// 図2.2：4つの型の固定点のまわりの軌道（線形の系）。
// (a) 鞍点 ẋ = x、ẏ = −y（xy = 一定の双曲線。赤は近づく向き、橙は離れる向き）。
// (b) 安定な結節点 ẋ = −x、ẏ = −2y（y = kx² の放物線。遅い向き x 軸に沿って入る）。
// (c) 安定な渦状点 ẋ = −0.2x − y、ẏ = x − 0.2y（r = r₀e^{−0.2t}、反時計回り）。
// (d) 渦心点 ẋ = y、ẏ = −2x（楕円 x² + y²/2 = 一定、時計回り）。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.35
  let gap = 3.25
  let arr(ox, p, d, col) = {
    let n = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
    let u = (d.at(0) / n * 0.11, d.at(1) / n * 0.11)
    let q = (ox + p.at(0) * s, p.at(1) * s)
    line((q.at(0) - u.at(0), q.at(1) - u.at(1)), (q.at(0) + u.at(0), q.at(1) + u.at(1)), stroke: (paint: col, thickness: 0.7pt), mark: (end: "stealth", fill: col, scale: 0.42))
  }
  let frame(ox, title) = {
    rect((ox - s, -s), (ox + s, s), stroke: (paint: c.sub, thickness: 0.4pt))
    content((ox, -s - 0.12), anchor: "north", lab(size: 8pt, title))
  }
  let pl(ox, pts, st) = line(..pts.map(p => (ox + p.at(0) * s, p.at(1) * s)), stroke: st)
  let tb = (paint: c.blue, thickness: 0.7pt)
  // (a) 鞍点
  let ox = 0
  frame(ox, [(a) 鞍点])
  for cc in (0.08, 0.3, 0.62) {
    for (sxg, syg) in ((1, 1), (1, -1), (-1, 1), (-1, -1)) {
      pl(ox, range(0, 31).map(j => { let u = cc * calc.pow(1 / cc, j / 30); (sxg * u, syg * cc / u) }), tb)
      let u = calc.sqrt(cc)
      arr(ox, (sxg * u, syg * cc / u), (sxg * u, -syg * cc / u), c.blue)
    }
  }
  line((ox - s, 0), (ox + s, 0), stroke: (paint: c.orange, thickness: 1.1pt))
  line((ox, -s), (ox, s), stroke: (paint: c.red, thickness: 1.1pt))
  for sg in (1, -1) {
    arr(ox, (sg * 0.7, 0), (sg, 0), c.orange)
    arr(ox, (0, sg * 0.7), (0, -sg), c.red)
  }
  circle((ox, 0), radius: 0.07, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  // (b) 安定な結節点
  let ox = gap
  frame(ox, [(b) 安定な結節点])
  for k in (0.45, 1.3, 4.0) {
    for kg in (k, -k) {
      let xm = calc.min(1, calc.sqrt(1 / k))
      for sg in (1, -1) {
        pl(ox, range(0, 31).map(j => { let x = sg * xm * j / 30; (x, kg * x * x) }), tb)
        let x = sg * xm * 0.62
        arr(ox, (x, kg * x * x), (-x, -2 * kg * x * x), c.blue)
      }
    }
  }
  line((ox - s, 0), (ox + s, 0), stroke: tb)
  line((ox, -s), (ox, s), stroke: tb)
  for sg in (1, -1) {
    arr(ox, (sg * 0.75, 0), (-sg, 0), c.blue)
    arr(ox, (0, sg * 0.75), (0, -sg), c.blue)
  }
  circle((ox, 0), radius: 0.07, fill: c.ink, stroke: none)
  // (c) 安定な渦状点
  let ox = 2 * gap
  frame(ox, [(c) 安定な渦状点])
  for th0 in (0, calc.pi) {
    let pts = range(0, 241).map(j => { let t = j / 240 * 15; let r = 0.95 * calc.exp(-0.2 * t); (r * calc.cos(t + th0), r * calc.sin(t + th0)) })
    pl(ox, pts, tb)
    for t in (0.9, 4.0) {
      let r = 0.95 * calc.exp(-0.2 * t)
      let (x, y) = (r * calc.cos(t + th0), r * calc.sin(t + th0))
      arr(ox, (x, y), (-0.2 * x - y, x - 0.2 * y), c.blue)
    }
  }
  circle((ox, 0), radius: 0.07, fill: c.ink, stroke: none)
  // (d) 渦心点
  let ox = 3 * gap
  frame(ox, [(d) 渦心点])
  for a in (0.25, 0.45, 0.65) {
    pl(ox, range(0, 61).map(j => { let p = 2 * calc.pi * j / 60; (a * calc.cos(p), calc.sqrt(2) * a * calc.sin(p)) }), tb)
    let p = 0.6
    let (x, y) = (a * calc.cos(p), calc.sqrt(2) * a * calc.sin(p))
    arr(ox, (x, y), (y, -2 * x), c.blue)
  }
  circle((ox, 0), radius: 0.06, fill: c.ink, stroke: none)
})

// 図2.3：摩擦のある振り子 θ' = ω、ω' = −sin θ − 0.3ω の相空間の軌道（checks/fig_dpend.py）。
// 青はふつうの軌道、赤は鞍点 (±π, 0) に入ってくる軌道、橙は鞍点から出ていく軌道。黒丸は安定な渦状点、白丸は鞍点。
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.78
  let (x0, x1, y0, y1) = dp.win
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((x0 * sx, y0 * sy), (x1 * sx, y1 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  line((x0 * sx, 0), (x1 * sx, 0), stroke: st)
  line((0, y0 * sy), (0, y1 * sy), stroke: st)
  content((x1 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, y1 * sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega$])
  for (k, t) in ((-1, [$-pi$]), (1, [$pi$])) {
    line((k * calc.pi * sx, y0 * sy), (k * calc.pi * sx, y0 * sy + 0.08), stroke: st)
    content((k * calc.pi * sx, y0 * sy - 0.08), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in ((-2, [$-2$]), (2, [$2$])) {
    line((x0 * sx, v * sy), (x0 * sx + 0.08, v * sy), stroke: st)
    content((x0 * sx - 0.08, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  for seg in dp.orbits { line(..seg.map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: (paint: c.blue, thickness: 0.7pt)) }
  for seg in dp.unstable { line(..seg.map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: (paint: c.orange, thickness: 0.9pt)) }
  for seg in dp.stable { line(..seg.map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: (paint: c.red, thickness: 1.1pt)) }
  for (i, a) in dp.arrows.enumerate() {
    let col = if i < 4 { c.blue } else if i < 8 { c.red } else { c.orange }
    let (px, py, dx, dy) = a
    let n = calc.sqrt(dx * dx * sx * sx + dy * dy * sy * sy)
    let u = (dx * sx / n * 0.12, dy * sy / n * 0.12)
    line((px * sx - u.at(0), py * sy - u.at(1)), (px * sx + u.at(0), py * sy + u.at(1)), stroke: (paint: col, thickness: 0.8pt), mark: (end: "stealth", fill: col, scale: 0.45))
  }
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  for k in (-1, 1) { circle((k * calc.pi * sx, 0), radius: 0.08, fill: white, stroke: (paint: c.ink, thickness: 0.8pt)) }
})

#opener(no: 2, title: [固定点の分類], subtitle: [固定点のまわりを1#sym.wj;次まで書き、固有値で軌道の形を分ける])

#goals(time: [70〜90分],
  [2~次元の力学系の固定点で、偏導関数を並べた行列（ヤコビ行列）を求め、1#sym.wj;次まで書いた線形の系をつくれる],
  [ヤコビ行列のトレースと行列式から、固定点を鞍点・結節点・渦状点・渦心点に分ける#strong[固定点の分類]ができ、まわりの軌道の形を描ける],
  [1#sym.wj;次の近似で型と安定性が決まる場合（固有値の実部が0でない）と、決まらない場合（渦心点）を区別できる],
)

#prereq[#box[第61巻第1節]（固定点）、#box[第9巻第1節]・#box[第2節]（固有値、トレース）、#box[第9巻第6節]（連立線形微分方程式）、#box[第3巻第8節]（減衰振動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]で見た振り子の2~つの固定点は、まわりの軌道の形がまったくちがいました。真下$(0, 0)$のまわりでは軌道が閉じて回り、真上$(pi, 0)$のまわりでは、双曲線のように近づいてから離れていきました。

振り子ではエネルギーが保たれるので、その等高線から軌道の形がわかりました。けれども、摩擦がある系や、保存量が見つからない系では、この方法は使えません。

この節では、固定点のまわりで右辺を1#sym.wj;次まで書いて、#box[第9巻]の連立線形微分方程式に持ちこみ、行列の固有値から軌道の形を分類します。

#recall(src: [#box[第61巻第1節]、#box[第9巻第1節]・#box[第2節]・#box[第6節]、#box[第3巻第8節]])[
  - 固定点（#box[第1節]）：$dif bold(x) slash upright(d) t = bold(f)(bold(x))$で$bold(f)(bold(x)^*) = bold(0)$となる点です。1~次元では、$f'(x^*)$が負なら安定、正なら不安定でした。
  - 固有値とトレース（#box[第9巻第1節]・#box[第2節]）：2#sym.wj;行2#sym.wj;列の行列$A$の固有値$lambda$は、固有方程式$lambda^2 - (op("tr") A) lambda + det A = 0$の解です。トレース$op("tr") A$は対角の成分の和で、2~つの固有値の和がトレース、積が行列式$det A$です。
  - 連立線形微分方程式（#box[第9巻第6節]）：$dot(bold(x)) = A bold(x)$の解では、固有値$lambda$の固有ベクトルの向きの成分が$ee^(lambda t)$~倍になります。$lambda = alpha + ii beta$が複素数なら、実部$alpha$が成分のふえ方・減り方を、虚部$beta$が振動の角振動数を決めます。
  - 減衰振動（#box[第3巻第8節]）：$dot.double(x) + gamma dot(x) + omega_0^2 x = 0$の解は、$gamma < 2 omega_0$なら角振動数$omega_1 = sqrt(omega_0^2 - gamma^2 slash 4)$の減衰振動、$gamma = 2 omega_0$なら臨界減衰、$gamma > 2 omega_0$なら過減衰でした。
]

#part[固定点のまわりを1#sym.wj;次まで書く]

#step(1, [偏導関数を並べた行列])[
  2~次元の力学系
  $ dot(x) = f(x, y), quad dot(y) = g(x, y) $
  の固定点を$(x^*, y^*)$とし（$f = g = 0$）、$x = x^* + xi$、$y = y^* + eta$とおきます。$f$を$xi$と$eta$について1#sym.wj;次まで書くと
  $ f(x^* + xi, y^* + eta) approx f(x^*, y^*) + (partial f) / (partial x) xi + (partial f) / (partial y) eta $
  で（偏導関数は固定点での値）、$f(x^*, y^*) = 0$です。$g$も同じなので
  $ mat(dot(xi); dot(eta)) = J mat(xi; eta), quad J = mat((partial f) / (partial x), (partial f) / (partial y); (partial g) / (partial x), (partial g) / (partial y)) $
  となります。偏導関数を並べたこの行列$J$を、固定点でのヤコビ行列（Jacobian matrix）と呼びます。

  固定点の近くの運動は、一定の行列$J$の連立線形微分方程式で近似できます。
]

#step(2, [固有値は、トレースと行列式で決まる])[
  $J$の成分を$J_(i j)$（$i$#sym.wj;行$j$#sym.wj;列）と書き、トレースを$tau$、行列式を$Delta$とします。
  $ tau = J_(11) + J_(22), quad Delta = J_(11) J_(22) - J_(12) J_(21) $
  固有値$lambda$は$lambda^2 - tau lambda + Delta = 0$の解で
  $ lambda_(plus.minus) = (tau plus.minus sqrt(tau^2 - 4 Delta)) / 2 $
  です。2~つの固有値がちがえば、それぞれの固有ベクトルを$bold(v)_(plus.minus)$として、ずれは
  $ mat(xi; eta) = c_+ ee^(lambda_+ t) bold(v)_+ + c_- ee^(lambda_- t) bold(v)_- $
  と書けます（$c_(plus.minus)$は、初めの状態で決まる定数）。固定点のまわりの軌道の形は、$tau$と$Delta$の2~つの数で分類できます。
]

#readeq[
  - #strong[意味]：$lambda_+ + lambda_- = tau$、$lambda_+ lambda_- = Delta$です（固有値の和と積）。
  - #strong[符号]：$Delta < 0$なら積が負で、2~つの固有値は実数で符号が逆です。$Delta > 0$で$tau^2 < 4 Delta$なら複素数で、実部は$tau slash 2$です。
  - #strong[単位]：$tau$と$lambda$は時間の逆数、$Delta$は時間の逆数の2#sym.wj;乗の単位です。
  - #strong[確かめ]：$J$が対角の行列なら、固有値は対角の成分そのものです。
]

#part[4~つの型]

#step(3, [鞍点：$Delta < 0$])[
  $Delta < 0$なら、$tau^2 - 4 Delta > 0$で固有値は実数で、$lambda_+ > 0 > lambda_-$です。$bold(v)_-$の向きの成分は減り、$bold(v)_+$の向きの成分はふえます。

  そのため、ほとんどの軌道は、$bold(v)_-$の向きから近づいてきて、$bold(v)_+$の向きへ離れていきます（図2.2(a)）。

  固定点に近づいていくのは、$bold(v)_-$の直線の上から出発した状態だけです。
]

#step(4, [結節点：$0 < Delta < tau^2 slash 4$])[
  2~つの固有値は実数で、同じ符号（$tau$の符号）です。$tau < 0$なら、両方の成分が減り、すべての軌道が固定点に近づきます。

  $tau > 0$なら、すべての軌道が離れていきます。安定な場合には、絶対値の大きい固有値の成分が先に消えるので、軌道は、絶対値の小さい固有値の固有ベクトルの向き（遅い向き）に沿って入ってきます（図2.2(b)）。
]

#step(5, [渦状点と渦心点：$Delta > tau^2 slash 4$])[
  固有値は複素数で
  $ lambda_(plus.minus) = tau / 2 plus.minus ii beta, quad beta = sqrt(Delta - tau^2 / 4) $
  です。実部$tau slash 2$がずれのふえ方・減り方を、$beta$が回る角振動数を決めます。$tau < 0$なら、軌道は回りながら近づき（図2.2(c)）、$tau > 0$なら回りながら離れます。

  $tau = 0$なら、固有値は$plus.minus ii sqrt(Delta)$で、ずれはふえも減りもせず、軌道は固定点を囲む閉じた曲線（楕円）になります（図2.2(d)）。

  回る向きは、$J_(21)$の符号でわかります。$(xi, eta) = (1, 0)$での速度は$(J_(11), J_(21))$なので、$J_(21) > 0$なら上へ動き、反時計回りです。
]

#definition(title: [定義　固定点の分類])[
  2~次元の力学系の固定点を、ヤコビ行列のトレース$tau$と行列式$Delta$で次の4~つの型に分けることを、#strong[固定点の分類]と呼びます（図2.1）。
  - 鞍点（saddle point）：$Delta < 0$。不安定です。
  - 結節点（node）：$0 < Delta < tau^2 slash 4$。$tau < 0$なら安定、$tau > 0$なら不安定です。
  - 渦状点（spiral point）：$Delta > tau^2 slash 4$、$tau != 0$。$tau < 0$なら安定、$tau > 0$なら不安定です。
  - 渦心点（center）：$tau = 0$、$Delta > 0$。
  境目の$tau^2 = 4 Delta$（固有値が重なる。下の「手が止まりやすいところ」）と$Delta = 0$（固有値に0があり、1#sym.wj;次の近似では決まらない）は、別に扱います。
]

#zu("2.1", fig21, [ヤコビ行列のトレース$tau$と行列式$Delta$の平面での、固定点の分類。赤の放物線$Delta = tau^2 slash 4$の上は固有値が複素数（渦状点）、下で$Delta > 0$なら結節点、$Delta < 0$は鞍点。緑の正の$Delta$#sym.wj;軸が渦心点。])

#zu("2.2", fig22, [4~つの型の固定点のまわりの軌道。(a) $dot(x) = x$、$dot(y) = -y$。赤の向きから近づき、橙の向きへ離れる。(b) $dot(x) = -x$、$dot(y) = -2 y$。遅い向き（$x$#sym.wj;軸）に沿って入る。(c) $dot(x) = -0.2 x - y$、$dot(y) = x - 0.2 y$。(d) $dot(x) = y$、$dot(y) = -2 x$。])

#example("read-2",split:false,title: [減衰振動を、相空間で見る])[
  $dot.double(x) + gamma dot(x) + omega_0^2 x = 0$を、$v = dot(x)$として$dot(x) = v$、$dot(v) = -omega_0^2 x - gamma v$と書きます。右辺は1#sym.wj;次式なので、ヤコビ行列はどこでも
  $ J = mat(0, 1; -omega_0^2, -gamma), quad tau = -gamma, quad Delta = omega_0^2, quad tau^2 - 4 Delta = gamma^2 - 4 omega_0^2 $
  です。$0 < gamma < 2 omega_0$（減衰振動）なら安定な渦状点で、回る角振動数$beta = sqrt(omega_0^2 - gamma^2 slash 4)$は、#box[第3巻]の$omega_1$と同じです。$gamma > 2 omega_0$（過減衰）なら安定な結節点、$gamma = 2 omega_0$（臨界減衰）は境目の放物線の上、$gamma = 0$（単振動）は渦心点です。

  $gamma$を大きくしていくと、図2.1の点$(tau, Delta)$は、高さ$omega_0^2$のまま左へ動き、放物線を横切ります。
]

#part[振り子をもう1回]

#step(6, [振り子の2~つの固定点])[
  振り子$dot(theta) = omega$、$dot(omega) = -sin theta$では、固定点$(theta^*, 0)$でのヤコビ行列は
  $ J = mat(0, 1; -cos theta^*, 0) $
  です。真下$(0, 0)$では$tau = 0$、$Delta = 1$で渦心点です。真上$(pi, 0)$では$Delta = -1$で鞍点で、固有値は$plus.minus 1$、固有ベクトルは$(1, 1)$（$lambda = 1$）と$(1, -1)$（$lambda = -1$）です。

  #box[第1節]の展開から、セパラトリクスは$(pi, 0)$の近くで$omega = plus.minus (theta - pi)$です。近づく向き$(1, -1)$と離れる向き$(1, 1)$は、ちょうどセパラトリクスの向きです。

  摩擦を入れて$dot(omega) = -sin theta - b omega$（$b > 0$）にすると、$(0, 0)$では$tau = -b$、$Delta = 1$なので、$b < 2$なら安定な渦状点です。$(pi, 0)$では$Delta = -1$のままで、鞍点です（図2.3）。
]

#zu("2.3", fig23, [摩擦のある振り子（$dot(omega) = -sin theta - 0.3 omega$）の相空間の軌道。赤は鞍点$(plus.minus pi, 0)$に入ってくる軌道、橙は鞍点から出ていく軌道。2~本の赤の曲線のあいだから出発した状態は真下$theta = 0$に落ち着き、外から出発した状態は、となりの真下（$theta = plus.minus 2 pi$）に落ち着く。])

#misread[
  「不安定な固定点には、近づいてくる軌道はない」は誤りです。鞍点では、近づく向き$bold(v)_-$の上から出発した状態は、無限の時間をかけて固定点に近づきます。

  振り子のセパラトリクスの上の状態が真上に近づくのが、その例です。このような特別な軌道は、図2.3の赤の曲線のように、行き先の異なる状態の境目になります。
]

#part[1#sym.wj;次の近似で決まること、決まらないこと]

#step(7, [固有値の実部が0でなければ、1#sym.wj;次の近似で決まる])[
  非線形の系では、1#sym.wj;次まで書いて落とした2#sym.wj;次以上の項が、軌道の形を変えないかが問題です。固有値の実部が0でなければ、固定点に十分近いところでは、落とした項は1#sym.wj;次の項よりずっと小さく、形は変わりません（下の定理。この巻では証明しません）。
]

#theorem(title: [定理　1#sym.wj;次の近似で決まる場合])[
  $bold(f)$がなめらかで、固定点でのヤコビ行列の固有値に、実部が0のものがないとします（このような固定点を、双曲型と呼びます）。

  このとき、固定点の十分近くの軌道のようすは、1#sym.wj;次まで書いた線形の系と同じです。鞍点は鞍点、結節点は結節点、渦状点は渦状点のままで、安定性も変わりません。
]

#step(8, [渦心点は、1#sym.wj;次の近似では決まらない])[
  渦心点は固有値の実部が0で、双曲型ではありません。たとえば
  $ dot(x) = -y + a x (x^2 + y^2), quad dot(y) = x + a y (x^2 + y^2) $
  の原点のヤコビ行列は、1#sym.wj;行目が$(0, -1)$、2#sym.wj;行目が$(1, 0)$で、$a$によらず渦心点です。極座標$x = r cos phi$、$y = r sin phi$に直すと、$r^2 = x^2 + y^2$と$tan phi = y slash x$を時間で微分して
  $ r dot(r) = x dot(x) + y dot(y) = a r^4, quad r^2 dot(phi) = x dot(y) - y dot(x) = r^2 $
  です（2~つめは、$tan phi = y slash x$の微分$dot(phi) slash cos^2 phi = (x dot(y) - y dot(x)) slash x^2$に$x^2 = r^2 cos^2 phi$をかけました）。よって$dot(r) = a r^3$、$dot(phi) = 1$です。$a < 0$なら、軌道は回りながら（指数関数よりゆっくり）原点に近づき、$a > 0$なら離れていきます。

  $a = 0$のときだけ、軌道は閉じた円です。1#sym.wj;次の近似では見えない3#sym.wj;次の小さな項が、安定性を決めてしまいます。

  渦心点が本当に閉じた軌道に囲まれるとわかるのは、たとえば保存量があるときです。振り子のように、保存量$E$が固定点で極小になるなら、まわりの軌道は$E$の閉じた等高線なので、渦心点はそのまま残ります。
]

#stuck[
  #qa(
    [固有値が重なる$tau^2 = 4 Delta$のときは、どんな形になりますか。],
    [$J$が単位行列の定数倍なら、どの向きも固有ベクトルなので、軌道は固定点に向かう（または固定点から出る）まっすぐな線です。そうでなければ、固有ベクトルの向きは1~つだけで、軌道はその向きに沿って入ってくる、結節点と渦状点の中間の形になります。減衰振動の臨界減衰が、この場合です。],
  )
]

#summary[固定点のまわりを1#sym.wj;次まで書き、$tau$と$Delta$で4~つの型に分けます。\ 固有値の実部が0でなければ、非線形の系でもこの分類が使えます。]

#exercise("E2-0", [回転の向きと減衰],kind:[例題])[
無次元の平面で右を$x$の正方向、上を$y$の正方向とします。$dot(x)=-2x+3y$、$dot(y)=-3x-2y$に従う点が$(1,0)$を出発します。原点の型、回転の向き、原点からの距離が半分になる時刻を求めてください。時間も無次元です。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  線形の系$dot(bold(x)) = A bold(x)$を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　次の各行列について、$tau$と$Delta$を求め、原点の型と安定性を答えなさい。各組は順に$A$の第1行と第2行です。\ （i）$(1,2)$と$(3,2)$　（ii）$(-2,1)$と$(-1,-2)$　（iii）$(-3,1)$と$(1,-3)$],
    [(2)　（i）で、原点に近づく軌道はどの直線上にありますか。],
    [(3)　（ii）で、軌道が回る向きと角振動数を答えなさい。],
    [(4)　（iii）で、ほとんどの軌道はどの向きから原点に近づきますか。],
  )
]

#exercise("s2.2", [2.2])[
  えさになる生き物の数$x$と、それを食べる生き物の数$y$が、$dot(x) = x - x y$、$dot(y) = -y + x y$で変わるとします（数と時間の単位はうまく選びました。$x >= 0$、$y >= 0$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　固定点をすべて求め、それぞれのヤコビ行列から型を答えなさい。],
    [(2)　$x > 0$、$y > 0$で、$V = x - ln x + y - ln y$が保たれることを示しなさい。],
    [(3)　（1）と（2）から、$(1, 1)$のまわりの軌道はどんな形と言えますか。回る向きも答えなさい。],
  )
]

#exercise("s2.3", [2.3])[
  摩擦のある振り子$dot(theta) = omega$、$dot(omega) = -sin theta - b omega$（$b > 0$）を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$b = 0.5$のとき、$(0, 0)$と$(pi, 0)$の型を答えなさい。$(0, 0)$のまわりで、ずれが小さくなる割合と、回る角振動数を求めなさい。],
    [(2)　$b = 0.5$で、$(pi, 0)$に入ってくる向きと出ていく向きを答えなさい。],
    [(3)　$E = omega^2 slash 2 - cos theta$について、$dif E slash upright(d) t = -b omega^2$を示し、ほとんどの状態が最後にはどこかの真下の状態に落ち着く理由を説明しなさい。],
  )
]

#deepdive[
  定理のもとになっているのは、ハートマン-グロブマンの定理と呼ばれる定理です。双曲型の固定点の近くの軌道は、連続的に変形すると、線形の系の軌道にぴったり重ねられる、というものです（結節点と渦状点の区別が残ることは、もう少しくわしい議論で示されます）。

  3~次元以上でも同じで、実部が正の固有値と負の固有値がいくつずつあるかで、固定点のまわりの形が決まります。

  #box[第7節]では、ローレンツ方程式の固定点を、この見方で3~次元で調べます。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([固定点でヤコビ行列を求め、1#sym.wj;次まで書いた線形の系をつくれる], [ステップ1・2、式を読む、確認問題2.2・2.3]),
  ([トレースと行列式から固定点を4~つの型に分類し、軌道の形を描ける], [ステップ3〜6、定義（固定点の分類）、図2.1〜2.3、#study-ref("read-2")[解説例「減衰振動を、相空間で見る」]、よくある誤解、確認問題2.1・2.3]),
  ([1#sym.wj;次の近似で決まる場合と決まらない場合を区別できる], [ステップ7・8、定理、手が止まりやすいところ、確認問題2.2]),
)

#nextsec([第3節　リミットサイクル])[
  減衰振動は、固定点に落ち着いて止まりました。けれども、時計の振り子や心臓の拍動は、決まった振幅で振動し続けます。

  次の節では、固定点ではなく閉じた軌道に引きこまれる運動、リミットサイクルを調べます。
]
]
