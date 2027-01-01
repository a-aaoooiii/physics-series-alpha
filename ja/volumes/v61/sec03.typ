#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図3.2・図3.3 のデータは checks/fig_vdp.py でつくる（ファン・デル・ポール振動子を数値で解いたもの）。
#let vd = json("vdp.json")

// ── 図 ─────────────────────────────────────────────
// 図3.1：ṙ = r(1 − r²)、φ̇ = 1。(a) r の1~次元の流れ（白丸 r = 0 は不安定、黒丸 r = 1 は安定）。
// (b) 相空間の軌道。内側（r₀ = 0.08）と外側（r₀ = 1.9）から出発した軌道が、赤の円 r = 1 に近づく。
// r(t) = 1/√(1 + (1/r₀² − 1)e^{−2t})、φ = φ₀ + t（反時計回り）。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a)
  let sx = 2.0
  let sy = 2.6
  xy-axes(x0: 0, x1: 1.4, y0: -0.6, y1: 0.5, sx: sx, sy: sy, xt: (), yt: (), xl: [$r$], yl: [$dot(r)$])
  fplot(r => r * (1 - r * r), 0, 1.2, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  line((0.2 * sx, 0), (0.75 * sx, 0), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  line((1.38 * sx, 0), (1.12 * sx, 0), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((1 * sx - 0.1, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$1$])
  circle((0, 0), radius: 0.08, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  circle((1 * sx, 0), radius: 0.08, fill: c.ink, stroke: none)
  content((0.7 * sx, -0.6 * sy - 0.35), lab(size: 8pt)[(a) $r$の動き])
  // (b)
  let ox = 6.4
  let s = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 2.1 * s, 0), (ox + 2.2 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -2.1 * s), (ox, 2.2 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 2.2 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox, 2.2 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let rt(r0, t) = 1 / calc.sqrt(1 + (1 / (r0 * r0) - 1) * calc.exp(-2 * t))
  for (r0, ph0, tm) in ((0.08, 0, 9.0), (1.9, calc.pi, 6.0)) {
    let pts = range(0, 301).map(j => { let t = tm * j / 300; let r = rt(r0, t); (ox + r * calc.cos(ph0 + t) * s, r * calc.sin(ph0 + t) * s) })
    line(..pts, stroke: (paint: c.blue, thickness: 0.7pt))
    for t in (if r0 < 1 { (1.6, 3.2) } else { (0.35, 1.5) }) {
      let r = rt(r0, t)
      let p = ph0 + t
      let (x, y) = (r * calc.cos(p), r * calc.sin(p))
      let dr = r * (1 - r * r)
      let (dx, dy) = (dr * calc.cos(p) - r * calc.sin(p), dr * calc.sin(p) + r * calc.cos(p))
      let n = calc.sqrt(dx * dx + dy * dy)
      line((ox + x * s - dx / n * 0.11, y * s - dy / n * 0.11), (ox + x * s + dx / n * 0.11, y * s + dy / n * 0.11), stroke: (paint: c.blue, thickness: 0.7pt), mark: (end: "stealth", fill: c.blue, scale: 0.42))
    }
  }
  circle((ox, 0), radius: 1 * s, stroke: (paint: c.red, thickness: 1.3pt))
  circle((ox, 0), radius: 0.06, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  content((ox + 0.75 * s, 0.95 * s), anchor: "south-west", lab(size: 8pt, fill: c.red)[$r = 1$])
  content((ox, -2.1 * s - 0.35), lab(size: 8pt)[(b) 相空間の軌道])
})

// 図3.2：ファン・デル・ポール振動子。(a) μ = 1 の相空間 (x, v)。赤がリミットサイクル（横幅 ±2.01）、
// 青は内側 (0.1, 0) と外側 (0, ±3.6) から出発した軌道。(b) μ = 0.2、x(0) = 0.5 の x(t)。振幅が 2 に近づく。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.0 * s, 0), (3.3 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -3.8 * s), (0, 4.1 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.3 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 4.1 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$v$])
  for tr in vd.traj { line(..tr.map(p => (p.at(0) * s, p.at(1) * s)), stroke: (paint: c.blue, thickness: 0.6pt)) }
  line(..vd.limit.map(p => (p.at(0) * s, p.at(1) * s)), stroke: (paint: c.red, thickness: 1.3pt))
  for (i, f) in ((0, 0.12), (0, 0.4), (1, 0.15), (2, 0.15)) {
    let tr = vd.traj.at(i)
    let k = int(tr.len() * f)
    let (a, b) = (tr.at(k), tr.at(k + 2))
    let (dx, dy) = (b.at(0) - a.at(0), b.at(1) - a.at(1))
    let n = calc.sqrt(dx * dx + dy * dy)
    line((a.at(0) * s - dx / n * 0.11, a.at(1) * s - dy / n * 0.11), (a.at(0) * s + dx / n * 0.11, a.at(1) * s + dy / n * 0.11), stroke: (paint: c.blue, thickness: 0.7pt), mark: (end: "stealth", fill: c.blue, scale: 0.42))
  }
  circle((0, 0), radius: 0.06, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  content((-0.9 * s, 2.75 * s), anchor: "south-east", lab(size: 8pt, fill: c.red)[リミットサイクル])
  line((-0.95 * s, 2.7 * s), (-0.04 * s, 2.15 * s), stroke: (paint: c.red, thickness: 0.5pt))
  content((0, -3.8 * s - 0.5), lab(size: 8pt)[(a) $mu = 1$の相空間])
  // (b)
  let ox = 3.0
  let tx = 0.17
  let ty = 0.62
  let ts = vd.ts.at("0.2")
  let st2 = (paint: c.sub, thickness: 0.5pt)
  line((ox, 0), (ox + 40 * tx + 0.3, 0), stroke: st2, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -2.4 * ty), (ox, 2.6 * ty), stroke: st2, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 40 * tx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((ox, 2.6 * ty + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  for (v, t) in ((-2, [$-2$]), (2, [$2$])) {
    line((ox, v * ty), (ox + 40 * tx, v * ty), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    content((ox - 0.08, v * ty), anchor: "east", lab(size: 7.5pt, fill: c.sub, t))
  }
  for (v, t) in ((20, [$20$]), (40, [$40$])) {
    line((ox + v * tx, -0.06), (ox + v * tx, 0.06), stroke: st2)
    content((ox + v * tx, -2.0 * ty - 0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub, t))
  }
  line(..ts.map(p => (ox + p.at(0) * tx, p.at(1) * ty)), stroke: (paint: c.blue, thickness: 0.8pt))
  content((ox + 20 * tx, -3.8 * s - 0.5), lab(size: 8pt)[(b) $mu = 0.2$、$x(0) = 0.5$の$x(t)$])
})

// 図3.3：μ = 5 の緩和振動。(a) x(t)（x(0) = 0.5）。(b) y = v/μ + x³/3 − x の平面でのリミットサイクル（赤）と、
// 曲線 y = F(x) = x³/3 − x（灰の破線）。状態は |x| > 1 の枝をゆっくり進み、x = ±1 で横にとぶ。
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let tx = 0.17
  let ty = 0.62
  let ts = vd.ts.at("5.0")
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (40 * tx + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.4 * ty), (0, 2.6 * ty), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((40 * tx + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 2.6 * ty + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  for (v, t) in ((-2, [$-2$]), (2, [$2$])) {
    line((0, v * ty), (40 * tx, v * ty), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
    content((-0.08, v * ty), anchor: "east", lab(size: 7.5pt, fill: c.sub, t))
  }
  for (v, t) in ((20, [$20$]), (40, [$40$])) {
    line((v * tx, -0.06), (v * tx, 0.06), stroke: st)
    content((v * tx, -2.0 * ty - 0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub, t))
  }
  line(..ts.map(p => (p.at(0) * tx, p.at(1) * ty)), stroke: (paint: c.blue, thickness: 0.8pt))
  content((20 * tx, -2.4 * ty - 0.55), lab(size: 8pt)[(a) $mu = 5$の$x(t)$])
  // (b)
  let ox = 10.3
  let sx = 0.95
  let sy = 1.3
  line((ox - 2.6 * sx, 0), (ox + 2.7 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -1.2 * sy), (ox, 1.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 2.7 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox, 1.3 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for (v, t) in ((-1, [$-1$]), (1, [$1$])) {
    line((ox + v * sx, -0.06), (ox + v * sx, 0.06), stroke: st)
    content((ox + v * sx, if v > 0 { 0.1 } else { -0.12 }), anchor: if v > 0 { "south" } else { "north" }, lab(size: 7.5pt, fill: c.sub, t))
  }
  line(..range(0, 81).map(j => { let x = -2.25 + 4.5 * j / 80; (ox + x * sx, (x * x * x / 3 - x) * sy) }), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line(..vd.lienard5.map(p => (ox + p.at(0) * sx, p.at(1) * sy)), stroke: (paint: c.red, thickness: 1.1pt))
  // 進む向きの矢印：遅い枝（x = ±1.5）と、とぶところ（x = ±0.5）に、データの点の並びから向きをとって置く
  let pts = vd.lienard5
  for (xt, up) in ((1.5, false), (-1.5, true), (0.5, true), (-0.5, false)) {
    let best = 0
    let bd = 1e9
    for (i, p) in pts.enumerate() {
      if i + 3 < pts.len() and ((p.at(1) > 0) == up) {
        let d = calc.abs(p.at(0) - xt)
        if d < bd { bd = d; best = i }
      }
    }
    let (a, b) = (pts.at(best), pts.at(best + 3))
    let (dx, dy) = ((b.at(0) - a.at(0)) * sx, (b.at(1) - a.at(1)) * sy)
    let n = calc.sqrt(dx * dx + dy * dy)
    let q = (ox + a.at(0) * sx, a.at(1) * sy)
    line((q.at(0) - dx / n * 0.12, q.at(1) - dy / n * 0.12), (q.at(0) + dx / n * 0.12, q.at(1) + dy / n * 0.12), stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  }
  content((ox, -1.2 * sy - 0.55), lab(size: 8pt)[(b) $(x, y)$の平面での1周])
})

#opener(no: 3, title: [リミットサイクル], subtitle: [決まった振幅の振動に、まわりの軌道が引きこまれる])

#goals(time: [70〜90分],
  [#strong[リミットサイクル]を、まわりの軌道が近づく（または離れる）孤立した閉じた軌道として説明し、極座標で書ける系で求めて安定性を判定できる],
  [ファン・デル・ポール振動子で、振れ幅が小さいと負の減衰、大きいと正の減衰になることから、振幅がほぼ2の振動に落ち着くことを、1~周のエネルギーの収支で示せる],
  [ポアンカレ-ベンディクソンの定理を使い、軌道を閉じこめる領域からリミットサイクルがあることを示せる。平面の力学系ではカオスが起こらないことを説明できる],
)

#prereq[#box[第61巻第1節]・#box[第2節]（固定点、固定点の分類）、#box[第3巻第8節]（減衰振動）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

振り子時計、心臓の拍動、弓でこするバイオリンの弦、電子回路の発振器は、どれも外から周期的な力を加えなくても、決まった振幅と周期で振動し続けます。

単振動にも閉じた軌道はありますが、振幅は初めの状態で決まり、わずかな摩擦で消えてしまいます（#box[第2節]の渦心点）。

初めの状態によらず決まった振幅に引きこまれる振動は、線形の方程式では表せません。この節では、まわりの軌道を引きこむ閉じた軌道、リミットサイクルを調べます。

#recall(src: [#box[第61巻第1節]・#box[第2節]、#box[第3巻第8節]])[
  - 1~次元の固定点（#box[第1節]）：$dot(x) = f(x)$の固定点$x^*$は、$f'(x^*)$が負なら安定、正なら不安定です。初期値を$x_0$とすると、ロジスティック成長の式$dot(x)=r x(1-x slash K)$の解は
    $ x(t) = K / (1 + (K slash x_0 - 1) ee^(-r t)) $
    でした。
  - 固定点の分類（#box[第2節]）：ヤコビ行列のトレース$tau$と行列式$Delta$で、$Delta > tau^2 slash 4$なら渦状点（$tau < 0$で安定、$tau > 0$で不安定）です。渦心点（$tau = 0$）のまわりの閉じた軌道は、1#sym.wj;次の近似では決まらず、小さな非線形の項でくずれることがありました。
  - 減衰振動（#box[第3巻第8節]）：抵抗力$-b v$を受けるばねの運動では、エネルギー$E = (1 slash 2) m v^2 + (1 slash 2) k x^2$が、1~秒あたり$b v^2$の割合で減りました。$gamma = b slash m$が$omega_0$よりずっと小さいときは、1~周期でならして$ee^(-gamma t)$で小さくなります。
]

#part[閉じた軌道に引きこまれる]

#step(1, [極座標で書ける例])[
  平面の力学系を、極座標$x = r cos phi$、$y = r sin phi$（以下の$r$は半径です）で
  $ dot(r) = r (1 - r^2), quad dot(phi) = 1 $
  と与えます。$r$の式だけで閉じているので、$r$は1~次元の力学系です。$f(r) = r - r^3$の固定点は$r = 0$と$r = 1$で
  $ f'(r) = 1 - 3 r^2, quad f'(0) = 1 > 0, quad f'(1) = -2 < 0 $
  なので、$r = 0$は不安定、$r = 1$は安定です。$phi$は一定の速さで増えるので、$r = 1$は半径1の円をまわる軌道で、内側からも外側からも、軌道はこの円に近づきます（図3.1）。

  $u = r^2$とおくと$dot(u) = 2 r dot(r) = 2 u (1 - u)$で、#box[第1節]のロジスティック成長（ふえる割合2、$K = 1$）と同じ形なので
  $ r(t) = 1 / sqrt(1 + (1 slash r_0^2 - 1) ee^(-2 t)) $
  です（$r_0 = r(0)$）。直交座標に戻すと$dot(x) = dot(r) cos phi - r dot(phi) sin phi$などから
  $ dot(x) = x - y - x (x^2 + y^2), quad dot(y) = x + y - y (x^2 + y^2) $
  です。原点のヤコビ行列は1#sym.wj;行目$(1, -1)$、2#sym.wj;行目$(1, 1)$で、$tau = 2$、$Delta = 2$の不安定な渦状点です。
]

#zu("3.1", fig31, [$dot(r) = r (1 - r^2)$、$dot(phi) = 1$の軌道。(a) $r$の1~次元の流れ。(b)内側と外側から出発した軌道が、赤の円$r = 1$に近づく。])

#definition(title: [定義　リミットサイクル])[
  まわりに、ほかの閉じた軌道がない（孤立した）閉じた軌道を、#strong[リミットサイクル]（limit cycle）と呼びます。

  近くの軌道がすべて近づいてくるとき安定、離れていくとき不安定と言います。
]

#step(2, [渦心点のまわりの閉じた軌道とのちがい])[
  単振動$dot.double(x) + x = 0$の軌道も閉じた円ですが、どの半径の円も軌道なので、孤立していません。状態を少しずらすと、となりの円に移ったまま戻りません。

  安定なリミットサイクルでは、ずらしても同じ軌道に戻ってきます。振幅と周期が、初めの状態によらず、系そのもので決まります。時計や心臓の振動が持っているのは、この性質です。
]

#part[ファン・デル・ポール振動子]

#step(3, [負の減衰])[
  真空管の発振回路を調べたファン・デル・ポールは、次の式を考えました。
  $ dot.double(x) - mu (1 - x^2) dot(x) + x = 0 quad (mu > 0) $
  #box[第3巻]の減衰振動$dot.double(x) + gamma dot(x) + omega_0^2 x = 0$と比べると、減衰係数$gamma$の代わりに$-mu (1 - x^2)$が入#sym.wj;っています。#h(1.2pt)$abs(x) < 1$では減衰の係数が負で振動を大きくし、#h(1.2pt)$abs(x) > 1$では正で小さくします。

  $v = dot(x)$として、固定点は原点だけで、ヤコビ行列は1#sym.wj;行目$(0, 1)$、2#sym.wj;行目$(-1, mu)$です。$tau = mu > 0$、$Delta = 1$なので、原点は不安定です（$mu < 2$なら渦状点）。

  小さな振動は大きくなり、大きな振動は小さくなるので、そのあいだの振幅で振動が続くと考えられます（図3.2(a)）。
]

#step(4, [1~周のエネルギーの収支（$mu$が小さいとき）])[
  $E = (dot(x)^2 + x^2) slash 2$とおくと、式から$dot.double(x) = mu (1 - x^2) dot(x) - x$なので
  $ (dif E) / (dif t) = dot(x) dot.double(x) + x dot(x) = mu (1 - x^2) dot(x)^2 $
  です。$mu$が小さいと、1~周のあいだの運動はほぼ単振動$x approx A cos t$、$dot(x) approx -A sin t$で、振幅$A$はゆっくり変わります。

  1~周（時間$2 pi$）でならした値を$chevron.l dots chevron.r$と書くと
  $ chevron.l (1 - x^2) dot(x)^2 chevron.r = A^2 chevron.l sin^2 t chevron.r - A^4 chevron.l cos^2 t sin^2 t chevron.r = A^2 / 2 - A^4 / 8 $
  です。ここで、$chevron.l sin^2 t chevron.r = 1 slash 2$と
  $ chevron.l cos^2 t sin^2 t chevron.r = 1 / 4 chevron.l sin^2 2 t chevron.r = 1 / 8 $
  を使いました。$E approx A^2 slash 2$から$dif E slash upright(d) t = A thin dif A slash upright(d) t$なので
  $ (dif A) / (dif t) = (mu A) / 2 (1 - A^2 / 4) $
  です。これは$A$の1~次元の力学系です。右辺を$A$で微分した値は、$A = 0$で$mu slash 2 > 0$、$A = 2$で$-mu < 0$なので、固定点$A = 0$は不安定、$A = 2$は安定です。

  振幅は、初めの状態によらず2に近づきます（図3.2(b)）。
]

#readeq[
  - #strong[意味]：右辺は、減衰の項がする仕事率$dif E slash upright(d) t$を1~周でならし、$A$で割ったものです。#h(1.2pt)$abs(x) < 1$のところで得るエネルギーと、#h(1.2pt)$abs(x) > 1$のところで失うエネルギーがつり合う振幅が、$A = 2$です。
  - #strong[符号]：$0 < A < 2$で正（振幅が増える）、$A > 2$で負（減る）です。
  - #strong[確かめ]：数値で解くと、$mu = 0.2$で周期6.30（$2 pi approx 6.28$）、$x$の最大値2.000、$mu = 1$で周期6.66、最大値2.01です。
  - #strong[大きさ]：$A = 2$に近づく割合は、右辺を$A$で微分した値の大きさ$mu$で、$mu$が小さいほど、引きこまれるのに長い時間（$1 slash mu$ほど）がかかります。
]

#zu("3.2", fig32, [ファン・デル・ポール振動子。(a) $mu = 1$の相空間。内側と外側から出発した軌道（青）が、赤のリミットサイクル（$x$の幅は$plus.minus 2.01$）に近づく。(b) $mu = 0.2$で$x(0) = 0.5$から出発した$x(t)$。振幅が2に近づく。])

#step(5, [$mu$が大きいとき：緩和振動])[
  $mu$が大きいと、振動の形は大きくゆがみ、ゆっくりした変化と急なとびが交互に来ます（図3.3(a)）。

  $F(x) = x^3 slash 3 - x$とおくと、式は$(dif slash upright(d) t) (dot(x) + mu F(x)) = -x$と書けるので、$y = dot(x) slash mu + F(x)$を変数にすると
  $ dot(x) = mu (y - F(x)), quad dot(y) = -x / mu $
  です。$mu$が大きいと、$y$はゆっくりとしか変わらず、$x$は、$y = F(x)$の曲線から離れているあいだは、速さ$mu$ほどで急に変わります。

  そのため状態は、すぐに曲線$y = F(x)$の上に来ます。$F'(x) < 0$の真ん中の枝（#h(1.2pt)$abs(x) < 1$）では、曲線から少しずれると、$x$の動きでずれがさらに広がるので、状態は$abs(x) > 1$の枝の上をゆっくり進みます。

  枝の端$x = plus.minus 1$（$F(plus.minus 1) = minus.plus 2 slash 3$）に着くと、横にとんで、反対側の枝の$x = minus.plus 2$（$F(minus.plus 2) = minus.plus 2 slash 3$）に移ります（図3.3(b)）。
]

#step(6, [緩和振動の周期])[
  枝の上では$y = F(x)$なので、$dot(y) = F'(x) dot(x) = (x^2 - 1) dot(x)$です。これが$-x slash mu$に等しいので、$dif t = -mu (x^2 - 1) slash x thin dif x$です。$x = 2$から$x = 1$まで進む時間は
  $ integral_2^1 (-mu (x^2 - 1) / x) dif x = mu integral_1^2 (x - 1 / x) dif x = mu (3 / 2 - ln 2) $
  で、とぶ時間は短いので、周期は2~つの枝の分を合わせて
  $ T approx (3 - 2 ln 2) mu approx 1.61 mu $
  です。振幅は、ここでも約2です。数値で解くと、$mu = 20$で周期34.7で、この見積もり（32.3）より1#sym.wj;割近く長くなります。

  $mu$が大きくなるほど、比は1に近づきます。このように、ゆっくりためて急に放つ振動を、緩和振動と呼びます。
]

#zu("3.3", fig33, [$mu = 5$の緩和振動。(a) $x(t)$。ゆっくりした変化と急なとびが交互に来る。(b) $y = dot(x) slash mu + F(x)$の平面での1~周（赤）。灰の破線は$y = F(x) = x^3 slash 3 - x$で、状態は$abs(x) > 1$の枝をゆっくり進み、$x = plus.minus 1$の近くで横にとぶ。])

#misread[
  「振動が続くのは、エネルギーが保たれているから」というのは、単振動の場合の話です。ファン・デル・ポール振動子では、エネルギーは保たれず、#h(1.2pt)$abs(x) < 1$のあいだに増え、#h(1.2pt)$abs(x) > 1$のあいだに減ります。

  リミットサイクルの上では、1~周の増えと減りがちょうどつり合っています。振幅がこのつり合いで決まるので、初めの状態によりません。
]

#part[平面では、何が起こりうるか]

#step(7, [軌道を閉じこめる領域])[
  式を解かずに、リミットサイクルがあることを示す方法があります。ステップ1の例で、円環$1 slash 2 <= r <= 2$を考えます。

  内側の円$r = 1 slash 2$では$dot(r) = (1 slash 2)(3 slash 4) > 0$、外側の円$r = 2$では$dot(r) = 2 dot (-3) < 0$なので、円環に入った軌道は、外に出られません。

  しかも、円環の中に固定点はありません。軌道は、固定点に近づくこともできず、交わることもできないので、円環の中でぐるぐる回るしかありません。

  このとき、円環の中に閉じた軌道がある、というのが次の定理です。
]

#theorem(title: [定理　ポアンカレ-ベンディクソンの定理])[
  平面の力学系（$bold(f)$はなめらか）で、有界な（ある円の内側におさまる）閉じた領域$R$の中に固定点がなく、ある軌道が、ある時刻から先ずっと$R$の中にとどまるとします。

  このとき、$R$の中に閉じた軌道があります。$R$にとどまる軌道は、それ自体が閉じているか、時間とともに閉じた軌道に近づきます。
]

#step(8, [平面では、カオスは起こらない])[
  この定理を強めた形（この巻では証明しません）から、平面の力学系で有界な範囲にとどまる軌道は、固定点の数が有限なら、最後には固定点に近づくか、閉じた軌道に近づくか、固定点とそれらを結ぶ軌道（セパラトリクスのような軌道）の組に近づくかの、どれかになります。

  軌道が交わらないことと、平面の閉じた曲線が内側と外側を分けることが、軌道の行き先をこれだけにしぼります。

  そのため、平面の自励系では、#box[第6節]で調べるカオス（どこまでも規則性のない、くり返さない運動）は起こりません。

  カオスには、少なくとも3~次元の状態の空間（#box[第7節]）か、時間を飛び飛びに進める写像（#box[第5節]）が必要です。
]

#stuck[
  #qa(
    [ステップ4で、1~周のあいだ$A$を一定とみてよいのはなぜですか。],
    [$dif A slash upright(d) t$は$mu$に比例するので、1~周（時間$2 pi$）での$A$の変化は、$A$の$mu$~倍ほどの小さい量です。$A$の変化をならしの中に入れても、$mu^2$の大きさの補正しか出ません。ゆっくり変わる量を、速く変わる量の1~周でならしてから調べるこの方法を、平均化法と呼びます。],
  )
]

#summary[リミットサイクルは孤立した閉じた軌道で、振幅が初めの状態によりません。\ 平面では閉じこめる領域から閉じた軌道が示せ、カオスは起こりません。]

#exercise("E3-0", [1周したときのずれ],kind:[例題])[
極座標で$dot(r)=r(4-r^2)$、$dot(phi)=4$とします。角度はラジアンで、半径と時間は無次元です。安定なリミットサイクルの半径と周期を求めてください。

そこから半径をわずかに増やすと、1周後の半径のずれは初めの何倍ですか。ずれの1#sym.wj;次までで答えてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  極座標で$dot(r) = r (r - 1)(2 - r)$、$dot(phi) = 1$と与えた平面の力学系を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　閉じた軌道になる円をすべて求め、それぞれ安定か不安定かを答えなさい。],
    [(2)　原点は安定ですか、不安定ですか。],
    [(3)　$r(0) = 0.5$と$r(0) = 1.5$から出発した状態は、それぞれどこへ向かいますか。],
  )
]

#exercise("s3.2", [3.2])[
  レイリーの方程式$dot.double(x) - mu (dot(x) - dot(x)^3 slash 3) + x = 0$（$mu > 0$）を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　原点のヤコビ行列を求め、$0 < mu < 2$での原点の型を答えなさい。],
    [(2)　$E = (dot(x)^2 + x^2) slash 2$として$dif E slash upright(d) t$を求め、$mu$が小さいときに、$x approx A cos t$として1~周でならし、振幅が近づく値を求めなさい。$sin^4 t = (3 - 4 cos 2 t + cos 4 t) slash 8$を使ってよいです。],
    [(3)　$x(t)$がこの式を満たすとき、$y = dot(x)$がファン・デル・ポール振動子の式を満たすことを示しなさい。],
  )
]

#exercise("s3.3", [3.3])[
  $dot(x) = x - y - x (x^2 + 2 y^2)$、$dot(y) = x + y - y (x^2 + 2 y^2)$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$r dot(r) = x dot(x) + y dot(y)$を使い、$dot(r) = r (1 - r^2 (1 + sin^2 phi))$を示しなさい。],
    [(2)　円$r=1 slash 2$の上で$dot(r)>0$、円$r=2$の上で$dot(r)<0$となることを示しなさい。],
    [(3)　原点以外に固定点がないことを示し、円環$1 slash 2 <= r <= 2$の中に閉じた軌道があることを説明しなさい。この系でカオスが起こらない理由も答えなさい。],
  )
]

#deepdive[
  リミットサイクルで振動する2~つの系を弱く結ぶと、2~つの振動のずれ（位相の差）が一定の値に落ち着くことがあります。

  同じ梁にかけた2~つの振り子時計の振り子が、やがて逆向きにそろって振れることを、ホイヘンスが1665~年に見つけました。

  心臓のペースメーカーの細胞どうしや、ホタルの光の明滅がそろうのも、同じしくみの引きこみ（同期）です。

  振動の振幅が決まっていて、位相だけが自由に動けることが、引きこみを起こしやすくしています。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([リミットサイクルを説明し、極座標で書ける系で求めて安定性を判定できる], [ステップ1・2、定義（リミットサイクル）、図3.1、確認問題3.1]),
  ([ファン・デル・ポール振動子で、振幅がほぼ2に落ち着くことをエネルギーの収支で示せる], [ステップ3〜6、式を読む、図3.2・3.3、よくある誤解、手が止まりやすいところ、確認問題3.2]),
  ([閉じこめる領域から閉じた軌道を示し、平面ではカオスが起こらないことを説明できる], [ステップ7・8、定理、確認問題3.3]),
)

#nextsec([第4節　分岐])[
  ファン・デル・ポール振動子の$mu$を負から正に変えると、原点が安定から不安定に変わり、振動が生まれます。

  次の節では、パラメータを変えたときに、固定点やリミットサイクルが生まれたり消えたりする「分岐」を調べます。
]
]
