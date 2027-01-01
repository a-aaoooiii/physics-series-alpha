#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：3つの分岐の分岐図。横は μ、縦は固定点 x*。実線（青）は安定、破線（赤）は不安定。
// (a) サドルノード分岐 ẋ = μ − x²：μ > 0 で x* = ±√μ（+ が安定）。
// (b) トランスクリティカル分岐 ẋ = μx − x²：x* = 0 と x* = μ が μ = 0 で安定性を入れかえる。
// (c) ピッチフォーク分岐 ẋ = μx − x³：μ > 0 で x* = 0 が不安定になり、x* = ±√μ（安定）が生まれる。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.0
  let gap = 4.3
  let sb = (paint: c.blue, thickness: 1.2pt)
  let sr = (paint: c.red, thickness: 1.1pt, dash: "dashed")
  let ax(ox, title) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    line((ox - 1.6 * s, 0), (ox + 1.75 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.5 * s), (ox, 1.6 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.75 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$mu$])
    content((ox, 1.6 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x^*$])
    content((ox, -1.5 * s - 0.15), anchor: "north", lab(size: 8pt, title))
  }
  // (a)
  ax(0, [(a) サドルノード分岐])
  let br(ox, sg, st) = line(..range(0, 31).map(j => { let x = 1.22 * j / 30; (ox + x * x * s, sg * x * s) }), stroke: st)
  br(0, 1, sb)
  br(0, -1, sr)
  // (b)
  let ox = gap
  ax(ox, [(b) トランスクリティカル分岐])
  line((ox - 1.4 * s, 0), (ox, 0), stroke: sb)
  line((ox, 0), (ox + 1.4 * s, 0), stroke: sr)
  line((ox - 1.4 * s, -1.4 * s), (ox, 0), stroke: sr)
  line((ox, 0), (ox + 1.4 * s, 1.4 * s), stroke: sb)
  // (c)
  let ox = 2 * gap
  ax(ox, [(c) ピッチフォーク分岐])
  line((ox - 1.4 * s, 0), (ox, 0), stroke: sb)
  line((ox, 0), (ox + 1.5 * s, 0), stroke: sr)
  br(ox, 1, sb)
  br(ox, -1, sb)
})

// 図4.2：ホップ分岐（超臨界）ṙ = μr − r³、φ̇ = 1。(a) μ = −0.3：軌道は回りながら原点に近づく。
// (b) μ = 0.3：原点から離れ、半径 √0.3 ≈ 0.55 の円（リミットサイクル、赤）に近づく。外からも近づく。
// (c) 分岐図：横は μ、縦はリミットサイクルの半径 r*。r* = √μ（実線）、原点（r = 0）は μ > 0 で不安定（破線）。
// 軌道は u = r² がロジスティック形 u̇ = 2u(μ − u) にしたがうことから、u = μ/(1 + (μ/u₀ − 1)e^{−2μt})。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.45
  let gap = 3.6
  let st = (paint: c.sub, thickness: 0.5pt)
  let tb = (paint: c.blue, thickness: 0.7pt)
  let uu(mu, u0, t) = mu / (1 + (mu / u0 - 1) * calc.exp(-2 * mu * t))
  let portrait(ox, mu, starts, title) = {
    line((ox - 1.05 * s, 0), (ox + 1.1 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.05 * s), (ox, 1.1 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.1 * s + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 1.1 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    for (r0, ph0, tm) in starts {
      let pts = range(0, 241).map(j => { let t = tm * j / 240; let r = calc.sqrt(uu(mu, r0 * r0, t)); (ox + r * calc.cos(ph0 + t) * s, r * calc.sin(ph0 + t) * s) })
      line(..pts, stroke: tb)
      let t = tm * 0.12
      let r = calc.sqrt(uu(mu, r0 * r0, t))
      let p = ph0 + t
      let dr = mu * r - r * r * r
      let (dx, dy) = (dr * calc.cos(p) - r * calc.sin(p), dr * calc.sin(p) + r * calc.cos(p))
      let n = calc.sqrt(dx * dx + dy * dy)
      let q = (ox + r * calc.cos(p) * s, r * calc.sin(p) * s)
      line((q.at(0) - dx / n * 0.1, q.at(1) - dy / n * 0.1), (q.at(0) + dx / n * 0.1, q.at(1) + dy / n * 0.1), stroke: tb, mark: (end: "stealth", fill: c.blue, scale: 0.4))
    }
    content((ox, -1.05 * s - 0.15), anchor: "north", lab(size: 8pt, title))
  }
  portrait(0, -0.3, ((0.95, 0, 9.0),), [(a) $mu = -0.3$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  let ox = gap
  portrait(ox, 0.3, ((0.05, 0, 14.0), (0.98, calc.pi, 6.0)), [(b) $mu = 0.3$])
  circle((ox, 0), radius: calc.sqrt(0.3) * s, stroke: (paint: c.red, thickness: 1.2pt))
  circle((ox, 0), radius: 0.06, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  // (c)
  let ox = 2 * gap + 0.4
  let sx = 1.6
  let sy = 1.6
  line((ox - 0.85 * sx, 0), (ox + 1.0 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.15), (ox, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 1.0 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$mu$])
  content((ox, 1.15 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$r^*$])
  line((ox - 0.8 * sx, 0), (ox, 0), stroke: (paint: c.blue, thickness: 1.6pt))
  line((ox, 0), (ox + 0.9 * sx, 0), stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  line(..range(0, 31).map(j => { let r = 0.95 * j / 30; (ox + r * r * sx, r * sy) }), stroke: (paint: c.blue, thickness: 1.2pt))
  content((ox + 0.4 * sx, 0.5 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$r^* = sqrt(mu)$])
  content((ox + 0.05 * sx, -1.05 * s - 0.15), anchor: "north", lab(size: 8pt)[(c) 分岐図])
})

// 図4.3：亜臨界のホップ分岐 ṙ = μr + r³ − r⁵ の分岐図。外の枝 r*² = (1 + √(1 + 4μ))/2（安定、実線）と
// 内の枝 r*² = (1 − √(1 + 4μ))/2（不安定、破線、−1/4 < μ < 0）。μ を上げると μ = 0 で外の枝へとび、
// 下げると μ = −1/4 まで振動が残ってから原点へ落ちる（ヒステリシス。橙の矢印）。
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.0
  let sy = 1.95
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.42 * sx, 0), (0.4 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.4 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$mu$])
  content((0, 1.35 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$r^*$])
  line((-0.25 * sx, -0.06), (-0.25 * sx, 0.06), stroke: st)
  content((-0.25 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$-1 slash 4$])
  line((-0.4 * sx, 0), (0, 0), stroke: (paint: c.blue, thickness: 1.6pt))
  line((0, 0), (0.35 * sx, 0), stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  let outer(m) = calc.sqrt((1 + calc.sqrt(1 + 4 * m)) / 2)
  let rc = 1 / calc.sqrt(2)
  line(..range(0, 41).map(j => { let r = rc + (1.129 - rc) * j / 40; ((r * r * r * r - r * r) * sx, r * sy) }), stroke: (paint: c.blue, thickness: 1.2pt))
  line(..range(0, 41).map(j => { let r = rc * j / 40; ((r * r * r * r - r * r) * sx, r * sy) }), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  // ヒステリシスの矢印
  let so = (paint: c.orange, thickness: 1.1pt)
  line((0.03 * sx, 0.08), (0.03 * sx, 0.98 * sy), stroke: so, mark: (end: "stealth", fill: c.orange, scale: 0.5))
  line((-0.265 * sx, outer(-0.25) * sy - 0.08), (-0.265 * sx, 0.1), stroke: so, mark: (end: "stealth", fill: c.orange, scale: 0.5))
  line((-0.18 * sx, 0.12), (-0.05 * sx, 0.12), stroke: so, mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line((0.14 * sx, 1.2 * sy), (-0.12 * sx, 1.1 * sy), stroke: so, mark: (end: "stealth", fill: c.orange, scale: 0.45))
  content((0.2 * sx, 0.9 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[大きな振動（安定）])
})

#opener(no: 4, title: [分岐], subtitle: [パラメータを変えると、固定点やリミットサイクルが生まれ、消え、入れかわる])

#goals(time: [70〜90分],
  [#strong[分岐]を、パラメータを変えたときに固定点やリミットサイクルの数と安定性が変わることとして説明し、分岐図を描ける],
  [サドルノード分岐・トランスクリティカル分岐・ピッチフォーク分岐の標準形を調べ、固定点の生まれ方と安定性の入れかわりを示せる],
  [超臨界のホップ分岐で振幅が$sqrt(mu)$に比例する理由と、亜臨界の例でヒステリシスが起こる理由を説明できる],
)

#prereq[#box[第61巻第1節]〜#box[第3節]（固定点、固定点の分類、リミットサイクル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

細い棒を上から押していくと、ある力をこえたところで、まっすぐな形が保てなくなり、右か左に曲がります。

レーザーは、励起をしだいに強めていくと、あるしきいをこえたところで急に光りはじめます。どちらも、パラメータ（押す力、励起の強さ）を少し変えただけで、ようすががらりと変わる例です。

この節では、パラメータを変えたときに固定点やリミットサイクルが生まれたり、消えたり、安定性を入れかえたりする「分岐」を、いくつかの標準の形で調べます。

#recall(src: [#box[第61巻第1節]〜#box[第3節]])[
  - 固定点（#box[第1節]）：$dot(x) = f(x)$の固定点$x^*$は、$f'(x^*)$が負なら安定、正なら不安定です。ずれは$ee^(f'(x^*) t)$~倍になります。
  - 固定点の分類（#box[第2節]）：2~次元ではヤコビ行列の固有値で型が決まり、固有値の実部が0でない（双曲型の）固定点では、1#sym.wj;次の近似で決まる型と安定性が、非線形の項を加えても変わりませんでした。
  - リミットサイクル（#box[第3節]）：孤立した閉じた軌道です。極座標で$dot(r) = g(r)$、$dot(phi) = 1$と書ける系では、$g(r^*) = 0$の円$r = r^*$がリミットサイクルで、$g'(r^*) < 0$なら安定でした。
]

#part[分岐とは]

#step(1, [どこで分岐が起こるか])[
  パラメータ$mu$をふくむ力学系$dot(bold(x)) = bold(f)(bold(x), mu)$を考えます。固定点が双曲型なら、$mu$を少し変えても、固定点も固有値も少し動くだけです。

  固有値の実部は0にならないので、#box[第2節]の定理から、安定性は変わりません（渦状点と結節点が入れかわることはあります）。

  固定点のまわりで数や安定性が変わるのは、ヤコビ行列の固有値の実部が0になる$mu$だけです。実数の固有値が0を通るときと、複素数の固有値の組が虚軸を横切るときの2~通りがあり、前者からステップ2〜4の3~つの分岐が、後者からステップ5・6のホップ分岐が起こります。
]

#definition(title: [定義　分岐])[
  パラメータを変えたとき、固定点やリミットサイクルの数や安定性が変わることを、#strong[分岐]（bifurcation）と呼びます。

  分岐が起こるパラメータの値を分岐点、固定点などの位置をパラメータの関数として描き、安定なものを実線、不安定なものを破線で表した図を、分岐図と呼びます。
]

#part[1~次元の3~つの分岐]

#step(2, [サドルノード分岐：固定点が2~つ同時に生まれる])[
  $ dot(x) = mu - x^2 $
  を考えます。$mu < 0$では固定点はありません。$mu > 0$では$x^* = plus.minus sqrt(mu)$の2~つがあり、$f'(x) = -2 x$から、$x^* = sqrt(mu)$は安定、$x^* = -sqrt(mu)$は不安定です（図4.1(a)）。

  $mu$を正から0に近づけると、安定な固定点と不安定な固定点がぶつかって消えます。逆に見れば、何もないところから2~つが同時に生まれます。

  分岐点$mu = 0$では$f'(0) = 0$です。
]

#step(3, [トランスクリティカル分岐：安定性を入れかえる])[
  $ dot(x) = mu x - x^2 $
  では、固定点は$x^* = 0$と$x^* = mu$で、どの$mu$にもあります。$f'(x) = mu - 2 x$から、$f'(0) = mu$、$f'(mu) = -mu$なので、$mu < 0$では$x^* = 0$が安定で$x^* = mu$が不安定、$mu > 0$では入れかわります（図4.1(b)）。

  2つの固定点は$mu=0$で重なり、そこで安定性が入れかわります。例えばレーザーの光子数を表す模型では、光子数0は常に固定点ですが、しきい値をこえると正の固定点が安定になります。
]

#step(4, [ピッチフォーク分岐：対称性が破れる])[
  $ dot(x) = mu x - x^3 $
  は、$x$を$-x$にかえても、式の形が変わりません。この性質を、$x -> -x$の対称性と言います。$mu < 0$では固定点は$x^* = 0$だけで、$f'(0) = mu < 0$なので安定です。

  $mu > 0$では$x^* = 0$が不安定になり（$f'(0) = mu > 0$）、$x^* = plus.minus sqrt(mu)$の2~つの固定点が生まれます。$f'(x) = mu - 3 x^2$から、$f'(plus.minus sqrt(mu)) = -2 mu < 0$で、どちらも安定です（図4.1(c)）。

  分岐図が3つ又のフォーク（pitchfork）の形をしていることが、名前の由来です。押された棒がまっすぐな形（$x = 0$）から右か左に曲がるのは、この形です。
]

#zu("4.1", fig41, [3~つの分岐の分岐図。実線（青）は安定な固定点、破線（赤）は不安定な固定点。(a) $dot(x) = mu - x^2$。(b) $dot(x) = mu x - x^2$。(c) $dot(x) = mu x - x^3$。])

#example("read-3",split:false,title: [固定点が消えたあとの通りにくさ])[
  固定点が消えた少しあと、$mu < 0$で$abs(mu)$が小さいとき、$dot(x) = mu - x^2 = -(abs(mu) + x^2)$は$x = 0$のあたりで小さく、状態はそこをなかなか通り抜けられません。

  状態は$x$の減る向きに進むので、$x = L$から$x = -L$まで進む時間は、$dif t = upright(d) x slash dot(x) = -upright(d) x slash (abs(mu) + x^2)$から
  $ T = integral_(-L)^L (dif x) / (abs(mu) + x^2) = 2 / sqrt(abs(mu)) arctan (L / sqrt(abs(mu))) $
  です（$x = sqrt(abs(mu)) tan u$と置いて積分します）。$L$が大きければ$T approx pi slash sqrt(abs(mu))$です。消えた固定点の「なごり」が、#h(1.2pt)$abs(mu) -> 0$で長くなる時間を生みます（確認問題4.1）。
]

#misread[
  「ピッチフォーク分岐をこえた系が$+sqrt(mu)$と$-sqrt(mu)$のどちらに落ち着くかは、方程式が決める」は誤りです。

  式は$x -> -x$で対称なので、どちらも同じように安定で、どちらに行くかは、初めの状態のわずかなずれや小さなゆらぎで決まります。

  対称な式から対称でない状態が選ばれることを、対称性の破れと呼びます。
]

#stuck[
  #qa(
    [分岐点の近くでは、状態が固定点に落ち着くのに時間がかかると聞きました。なぜですか。],
    [ずれは$ee^(f'(x^*) t)$~倍になるので、落ち着くのにかかる時間は$1 slash abs(f'(x^*))$ほどです。分岐点では$f'(x^*) = 0$なので、近づくほどこの時間は長くなります（ピッチフォーク分岐では$abs(f'(x^*)) = abs(mu)$か$2 mu$）。この現象を臨界減速と呼び、分岐が近いことを知る手がかりに使われます。],
  )
]

#part[ホップ分岐：振動が生まれる]

#step(5, [複素数の固有値が虚軸を横切る])[
  2~次元の固定点で、ヤコビ行列の固有値が$lambda = mu plus.minus ii omega$（$omega > 0$）のように、実部が$mu$とともに負から正へ変わるとします。

  $mu < 0$では安定な渦状点、$mu > 0$では不安定な渦状点です。不安定になった固定点のまわりで何が起こるかは、1#sym.wj;次の近似では決まりません（$mu = 0$では渦心点で、#box[第2節]ステップ8のとおり、3#sym.wj;次の項が決めます）。標準の形として、極座標で
  $ dot(r) = mu r - r^3, quad dot(phi) = omega $
  を考えます。$r$の式は、$r > 0$でのピッチフォーク分岐の式と同じです。$mu < 0$では$r = 0$だけが安定で、$mu > 0$では$r = 0$が不安定になり、半径
  $ r^* = sqrt(mu), quad g'(r^*) = -2 mu < 0 quad (g(r) = mu r - r^3) $
  の円が、安定なリミットサイクルになります。固定点の安定性が変わると同時に、小さな振幅の振動が生まれる分岐を、ホップ分岐と呼びます（図4.2）。
]

#readeq[
  - #strong[意味]：振動の振幅は、分岐点からの距離$mu$の平方根に比例して、0から連続に大きくなります。
  - #strong[周期]：分岐点の近くでは、周期は$2 pi slash omega$で、固有値の虚部から決まります。振幅が0でも周期は有限です。
  - #strong[確かめ]：$u = r^2$とおくと$dot(u) = 2 u (mu - u)$で、#box[第1節]のロジスティック成長（割合$2 mu$、$K = mu$）と同じ形なので、$u -> mu$です。
  - #strong[ちがい]：#box[第3節]のファン・デル・ポール振動子の振幅が$mu$によらず約2だったのは、$mu = 0$で式が単振動になる特別な場合だからです。#box[第3節]ステップ4の$dif A slash upright(d) t$では、$A$の1#sym.wj;次の項も3#sym.wj;次の項も$mu$に比例するので、つり合う振幅が$mu$によりません。
]

#zu("4.2", fig42, [ホップ分岐（$dot(r) = mu r - r^3$、$dot(phi) = 1$）。(a) $mu = -0.3$では原点に近づく。(b) $mu = 0.3$では、内からも外からも、赤の円$r = sqrt(0.3) approx 0.55$に近づく。(c)分岐図。])

#example("read-4",split:false,title: [直交座標で書いたホップ分岐])[
  $ dot(x) = mu x - y - x (x^2 + y^2), quad dot(y) = x + mu y - y (x^2 + y^2) $
  の原点のヤコビ行列は、1#sym.wj;行目が$(mu, -1)$、2#sym.wj;行目が$(1, mu)$です。$tau = 2 mu$、$Delta = mu^2 + 1$で、固有値は$lambda = mu plus.minus ii$です。#box[第2節]ステップ8と同じように極座標に直すと
  $ r dot(r) = x dot(x) + y dot(y) = mu r^2 - r^4, quad r^2 dot(phi) = x dot(y) - y dot(x) = r^2 $
  なので、$dot(r) = mu r - r^3$、$dot(phi) = 1$です。$mu > 0$で、半径$sqrt(mu)$、周期$2 pi$のリミットサイクルが生まれます（$mu = 1$は#box[第3節]ステップ1の例です）。
]

#step(6, [亜臨界のホップ分岐と、ヒステリシス])[
  3#sym.wj;次の項の符号が逆の
  $ dot(r) = mu r + r^3 - r^5 $
  では、ようすがちがいます。$mu$を負から上げていくと、$mu = 0$で原点が不安定になったとたん、状態は小さな振動ではなく、半径1ほどの大きな振動へとびうつります。

  $mu$を下げていくと、大きな振動は$mu = 0$をこえても残り、$mu = -1 slash 4$で急に消えて、原点に戻ります（図4.3。確認問題4.3）。

  $-1 slash 4 < mu < 0$では、原点と大きな振動の両方が安定で、そのあいだを不安定なリミットサイクルが分けています。

  行きと帰りで、変わる場所がちがうことをヒステリシスと呼びます。このような分岐を亜臨界、ステップ5のような分岐を超臨界と呼びます。

  亜臨界の分岐では、分岐点の手前でも大きなゆらぎで大きな振動に移りうるので、翼の振動（フラッター）など、工学では危険です。
]

#zu("4.3", fig43, [亜臨界のホップ分岐（$dot(r) = mu r + r^3 - r^5$）の分岐図。赤の破線の曲線は不安定なリミットサイクル。$mu$を上げると$mu = 0$で大きな振動へとび、下げると$mu = -1 slash 4$まで大きな振動が残る（橙の矢印。ヒステリシス）。])

#summary[分岐は、固有値の実部が0になるときに起こり、固定点が生まれ・消えます。\ 複素数の固有値が虚軸を横切ると、ホップ分岐で振動が生まれます。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  粘り気の強い液体の中の振り子に、一定のトルクをかけて回します。振り子の角度$theta$が
  $ dot(theta) = omega - a sin theta $
  で変わるとします（$omega$、$a$は正の定数）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$omega < a$のとき、固定点を求め、安定性を判定しなさい。$omega$を$a$に近づけると何が起こりますか。],
    [(2)　$omega$が$a$より少しだけ大きいとき、振り子は回り続けます。$theta = pi slash 2$の近くで右辺を2#sym.wj;次まで書き、1~周にかかる時間を見積もりなさい。],
    [(3)　1~周の時間の正確な値は$T = 2 pi slash sqrt(omega^2 - a^2)$です。（2）の見積もりが、$omega -> a$でこれに一致することを確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  鉛直な直径を軸に角速度$Omega$で回る半径$R$の輪に、ビーズが通してあり、摩擦なく動きます。真下から測った角度を$theta$とすると、輪とともに回る系での有効ポテンシャル（2~つめの項は遠心力による。#box[第12巻第9節]）は
  $ U_"eff" (theta) = m g R (1 - cos theta) - 1 / 2 m Omega^2 R^2 sin^2 theta $
  です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　つり合いの角度をすべて求め、新しいつり合いが現れる条件を答えなさい。],
    [(2)　$Omega$が（1）の境の値$Omega_"c"$より少しだけ大きいとき、新しいつり合いの角度が$sqrt(Omega - Omega_"c")$に比例することを示しなさい。],
    [(3)　つり合いの角度を$Omega$の関数として描き、どの分岐か答えなさい。],
  )
]

#exercise("s4.3", [4.3])[
  亜臨界のホップ分岐$dot(r) = mu r + r^3 - r^5$、$dot(phi) = 1$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　リミットサイクルの半径$r^*$を求め、$r^*$があるための$mu$の範囲を答えなさい。$mu$が負で0に近いとき、小さいほうの$r^*$が$sqrt(-mu)$にほぼ等しいことも示しなさい。],
    [(2)　$g(r) = mu r + r^3 - r^5$として$g'(r^*)$を$r^*$だけで表し、どちらのリミットサイクルが安定かを答えなさい。],
    [(3)　$mu$を$-0.5$から$0.1$までゆっくり上げ、また$-0.5$まで下げるとき、振動の振幅がどう変わるかを説明しなさい。],
  )
]

#deepdive[
  ピッチフォーク分岐で$x^* = plus.minus sqrt(mu)$が生まれるようすは、磁石が転移温度より下で右向きか左向きに磁化するようすと同じ形です。

  $dot(x) = -upright(d) V slash upright(d) x$、$V = -mu x^2 slash 2 + x^4 slash 4$と書けば、$V$は相転移のランダウ理論の自由エネルギーと同じ形の4#sym.wj;次式で、$mu$が温度の差にあたります（#box[第37巻第7節]「ランダウ理論」）。

  2~つのパラメータを変えられる系では、サドルノード分岐の線が尖った点で出会う形（カスプ）があらわれます。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([分岐を説明し、分岐図を描ける], [ステップ1、定義（分岐）、図4.1〜4.3、確認問題4.2(3)]),
  ([3~つの分岐の標準形を調べ、固定点の生まれ方と安定性の入れかわりを示せる], [ステップ2〜4、#study-ref("read-3")[解説例「固定点が消えたあとの通りにくさ」]、よくある誤解、手が止まりやすいところ、確認問題4.1・4.2]),
  ([ホップ分岐で$sqrt(mu)$に比例する振幅のリミットサイクルが生まれることを示し、ヒステリシスを説明できる], [ステップ5・6、式を読む、#study-ref("read-4")[解説例「直交座標で書いたホップ分岐」]、確認問題4.3]),
)

#nextsec([第5節　写像とロジスティック写像])[
  ここまでは、時間が連続に流れる力学系を調べました。次の節では、時間を飛び飛びに進める「写像」を考えます。

  ロジスティック写像では、パラメータを上げると周期が2~倍、4~倍、…と分岐をくり返し、カオスへ向かいます。
]
]
