// 読み物 第38巻の図（CeTZ）
// 曲線はすべて式から描く（図2.1 の点は本編と同じ模擬のデータ、図6.2 の道は checks/check_r38.py で計算しなおせるデータ）。
// 色の意味（章をまたいで変えない）：波（波動関数の実部）＝青、見つかる確率＝緑、運動量・運動エネルギー＝橙、
// エネルギー（段、E の線）＝紫、ふつうの力学の粒子＝灰の破線、壁とポテンシャルエネルギー＝灰、足した矢印＝濃い灰。
// 本編 第38巻と同じ所：波の実部＝青、2つのスリットの P₁₂＝緑。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ii
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot
#import "hits.typ": hits

#let ax(a, b, w: 0.6pt) = cetz.draw.line(a, b, stroke: (paint: c.sub, thickness: w), mark: (end: "stealth", fill: c.sub, scale: 0.4))
#let gdash = (paint: c.sub, thickness: 0.9pt, dash: "dashed")

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (hw, hh) = (1.6, 0.58)
  let node(p, t, s, col, fc) = {
    rect((p.at(0) - hw, p.at(1) - hh), (p.at(0) + hw, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    if s == none {
      content(p, box(width: 3.1cm, { set par(leading: 0.55em, justify: false, first-line-indent: 0em); set align(center); text(size: 9.5pt, weight: "bold", fill: col, t) }))
    } else {
      content((p.at(0), p.at(1) + 0.2), text(size: 9.5pt, weight: "bold", fill: col, t))
      content((p.at(0), p.at(1) - 0.26), lab(size: 8pt, fill: c.ink, s))
    }
  }
  let (x0, x1, x2) = (0, 5.35, 10.7)
  let (y0, y1, y2) = (0, -1.95, -3.9)
  let X = (x0, y0)
  let P = (x1, y0)
  let S = (x2, y0)
  let T = (x2, y1)
  let M = (x2, y2)
  let A = (x1, y2)
  let N = (x0, y2)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((x0, y2 + hh), (x0, y0 - hh), stroke: rt)
    line((x0 + hw, y0), (x1 - hw, y0), stroke: rt)
    line((x1 + hw, y0), (x2 - hw, y0), stroke: rt)
    line((x2, y0 - hh), (x2, y1 + hh), stroke: rt)
    line((x2, y1 - hh), (x2, y2 + hh), stroke: rt)
    line((x2 - hw, y2), (x1 + hw, y2), stroke: rt)
    line((x1 - hw, y2), (x0 + hw, y2), stroke: rt)
  }
  node(X, [実験], [点と、縞], c.ink, c.gray-l)
  node(P, [波動関数 $psi$], [場所ごとの矢印], c.blue, c.blue-l)
  node(S, [シュレディンガー\ 方程式], none, c.blue, c.blue-l)
  node(T, [変わらない状態], [とびとびの $E_n$], c.purple, c.purple-l)
  node(M, [動く分布], [重ね合わせ], c.green, c.green-l)
  node(A, [平均の動き], [位置と運動量], c.orange, c.orange-l)
  node(N, [ふつうの力学], [ボールの動き], c.ink, c.gray-l)
  let g = 0.07
  // 上の段
  line((x0 + hw + g, y0), (x1 - hw - g, y0), stroke: st, mark: mk)
  content(((x0 + x1) / 2, y0 + 0.12), anchor: "south", lab(size: 8pt)[長さの2乗を\ 確率と読む])
  line((x1 + hw + g, y0), (x2 - hw - g, y0), stroke: st, mark: mk)
  content(((x1 + x2) / 2, y0 + 0.12), anchor: "south", lab(size: 8pt)[エネルギーの\ 式を直す])
  // 右の列
  line((x2, y0 - hh - g), (x2, y1 + hh + g), stroke: st, mark: mk)
  content((x2 - 0.3, (y0 + y1) / 2), anchor: "east", lab(size: 8pt)[エネルギーを1つに決める])
  line((x2, y1 - hh - g), (x2, y2 + hh + g), stroke: st, mark: mk)
  content((x2 - 0.3, (y1 + y2) / 2), anchor: "east", lab(size: 8pt)[重ねて、矢印を回す])
  // 下の段
  line((x2 - hw - g, y2), (x1 + hw + g, y2), stroke: st, mark: mk)
  content(((x1 + x2) / 2, y2 + 0.12), anchor: "south", lab(size: 8pt)[平均をとる])
  line((x1 - hw - g, y2), (x0 + hw + g, y2), stroke: st, mark: mk)
  content(((x0 + x1) / 2, y2 + 0.12), anchor: "south", lab(size: 8pt)[波束が\ 細ければ])
  // 左の列（点線：予想がはずれた）
  line((x0, y2 + hh + g), (x0, y0 - hh - g), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"), mark: mk)
  content((x0 + 0.3, (y0 + y2) / 2), anchor: "west", lab(size: 8pt, al: left, w: 3cm)[予想のはずれる\ 実験が見つかった])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((x0 - 0.35, (y0 + y2) / 2), 1)
    tag(((x0 + x1) / 2, y0 - 0.35), 2)
    tag(((x1 + x2) / 2, y0 - 0.35), 3)
    tag((x2 + 0.35, (y0 + y1) / 2), 4)
    tag((x2 + 0.35, (y1 + y2) / 2), 5)
    tag(((x1 + x2) / 2, y2 - 0.35), 5)
    tag(((x0 + x1) / 2, y2 - 0.35), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.2：光子1個の勘定。W = 2.3 eV。赤（620 nm）2.0 eV、紫（400 nm）3.1 eV。棒1本が光子1個。
// 右：K_max = hf − W（h = 4.14×10⁻¹⁵ eV·s、横軸は 10¹⁴ Hz を単位に描き、目盛りは書かない）。赤 4.8、紫 7.5。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.85
  let W = 2.3
  let w = 0.26
  // 左の図
  ax((0, 0), (0, 3.75 * sy))
  content((-0.55, 3.8 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[光子1個のエネルギー（eV）])
  for v in (1, 2, 3) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.14, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  line((0, 0), (5.6, 0), stroke: 0.6pt + c.sub)
  for k in range(6) {
    rect((0.3 + k * 0.4, 0), (0.3 + k * 0.4 + w, 2.0 * sy), fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
  }
  for k in range(2) {
    let x = 3.75 + k * 0.4
    rect((x, 0), (x + w, W * sy), fill: c.purple-l, stroke: (paint: c.purple, thickness: 0.8pt))
    rect((x, W * sy), (x + w, 3.1 * sy), fill: c.orange, stroke: (paint: c.orange, thickness: 0.8pt))
  }
  line((0, W * sy), (5.6, W * sy), stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  content((0.12, W * sy + 0.06), anchor: "south-west", lab(size: 8pt)[外へ出るのに要る 2.3 eV])
  content((1.45, -0.12), anchor: "north", lab(size: 8pt)[強い赤い光\ 2.0 eV が、たくさん])
  content((4.1, -0.12), anchor: "north", lab(size: 8pt)[弱い紫の光\ 3.1 eV が、少し])
  content((4.55, 2.75 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[残り\ 0.8 eV])
  // 右の図
  group({
    translate((7.35, 1.2))
    let (sx, s2) = (0.44, 0.8)
    let hh = 0.4136
    ax((0, 0), (10.6 * sx, 0))
    content((10.7 * sx, 0.02), anchor: "west", lab(size: 8pt, fill: c.sub)[振動数])
    ax((0, -1.5 * s2), (0, 2.6 * s2))
    content((-0.1, 2.65 * s2), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$K_"max"$（eV）])
    for v in (1, 2) {
      line((0, v * s2), (-0.08, v * s2), stroke: 0.5pt + c.sub)
      content((-0.14, v * s2), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
    }
    let f0 = W / hh
    line((2.6 * sx, (hh * 2.6 - W) * s2), (f0 * sx, 0), stroke: gdash)
    line((f0 * sx, 0), (10.2 * sx, (hh * 10.2 - W) * s2), stroke: 1.4pt + c.orange)
    let fr = 3e8 / 620e-9 / 1e14
    let fv = 3e8 / 400e-9 / 1e14
    circle((fr * sx, (hh * fr - W) * s2), radius: 0.07, fill: c.red, stroke: none)
    content((fr * sx + 0.15, (hh * fr - W) * s2 - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.red)[赤：0.3 eV 足りない])
    line((fv * sx, 0), (fv * sx, (hh * fv - W) * s2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    circle((fv * sx, (hh * fv - W) * s2), radius: 0.07, fill: c.purple, stroke: none)
    content((fv * sx - 0.1, (hh * fv - W) * s2 + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.purple)[紫：0.8 eV])
  })
})

// 図1.3：波長と、相手の大きさ（10倍ごとの目盛りの軸。左の端と右の部分のあいだは切ってある）
// ボール 1.1×10⁻³⁴ m、54 eV の電子 1.67×10⁻¹⁰ m、ニッケルの原子の列の間隔 2.15×10⁻¹⁰ m、赤い光 6.2×10⁻⁷ m
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.45
  let X(e) = 3.6 + (e + 12) * sx       // 10^e m の位置（右の部分）
  let xb = 0.7                          // ボールの位置（左の部分。10^-34 m）
  line((0, 0), (1.55, 0), stroke: 0.8pt + c.sub)
  line((1.95, 0), (X(-6) + 0.55, 0), stroke: 0.8pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.5))
  for x in (1.55, 1.95) { line((x - 0.08, -0.16), (x + 0.08, 0.16), stroke: 0.8pt + c.sub) }
  let tk(x, e) = {
    line((x, -0.07), (x, 0.07), stroke: 0.6pt + c.sub)
    content((x, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$10^(#e)$])
  }
  tk(xb, -34)
  for e in range(-12, -5) { tk(X(e), e) }
  content((X(-6) + 0.6, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[m])
  let mkr(x, body, col, h) = {
    line((x, h), (x, 0.1), stroke: (paint: col, thickness: 0.9pt), mark: (end: "stealth", fill: col, scale: 0.4))
    content((x, h + 0.05), anchor: "south", lab(size: 8pt, fill: col, body))
  }
  mkr(xb + calc.log(1.1) * sx, [ボールの波長], c.blue, 0.5)
  let xe = X(calc.log(1.67e-10))
  let xn = X(calc.log(2.15e-10))
  mkr(xe, [54 eV の電子の波長], c.blue, 0.5)
  mkr(X(calc.log(6.2e-7)), [赤い光の波長], c.blue, 0.5)
  line((xn, -0.95), (xn, -0.1), stroke: (paint: c.ink, thickness: 0.9pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((xn, -1.0), anchor: "north", lab(size: 8pt)[結晶の表面の、原子の列の間隔])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：1個ずつ届く点。本編 図2.1 と同じデータの、最初の 20 個・300 個・3000 個
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (k, n) in ((0, 20), (1, 300), (2, 3000)) {
    let x0 = k * 4.0
    rect((x0, 0), (x0 + 3.4, 2.2), fill: c.gray-l, stroke: 0.5pt + c.line)
    let r = if n == 20 { 0.022 } else { 0.013 }
    for i in range(n) {
      let x = x0 + hits.at(2 * i) / 100
      let y = hits.at(2 * i + 1) / 100
      rect((x - r, y - r), (x + r, y + r), fill: c.ink, stroke: none)
    }
    content((x0 + 1.7, -0.12), anchor: "north", lab(size: 8pt)[#n 個])
    if k < 2 { arr((x0 + 3.5, 1.1), (x0 + 3.9, 1.1), color: c.sub) }
  }
})

// 図2.2：長さ1の矢印2本の足し算。向きの差 0°・90°・180° で、和の長さ 2・√2・0、2乗 4・2・0
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.25
  let g1 = (paint: c.sub, thickness: 1.1pt)
  let mk1 = (end: "stealth", fill: c.sub, scale: 0.5)
  let mk2 = (end: "stealth", fill: c.ink, scale: 0.6)
  let top = 2.05
  // そろう
  content((1.25, top), lab(size: 8.5pt)[向きがそろう])
  line((0, 0.85), (u, 0.85), stroke: g1, mark: mk1)
  line((u, 0.85), (2 * u, 0.85), stroke: g1, mark: mk1)
  line((0, 0.55), (2 * u, 0.55), stroke: 2pt + c.ink, mark: mk2)
  content((1.25, 0.05), anchor: "north", lab(size: 8.5pt)[長さ 2])
  content((1.25, -0.42), anchor: "north", text(size: 9pt, weight: "bold", fill: c.green)[$2^2 = 4$])
  // 直角
  let ox = 5.0
  content((ox + 0.65, top), lab(size: 8.5pt)[直角にずれる])
  line((ox, 0.45), (ox + u, 0.45), stroke: g1, mark: mk1)
  line((ox + u, 0.45), (ox + u, 0.45 + u), stroke: g1, mark: mk1)
  line((ox, 0.45), (ox + u, 0.45 + u), stroke: 2pt + c.ink, mark: mk2)
  content((ox + 0.65, 0.05), anchor: "north", lab(size: 8.5pt)[長さ $sqrt(2)$])
  content((ox + 0.65, -0.42), anchor: "north", text(size: 9pt, weight: "bold", fill: c.green)[$(sqrt(2))^2 = 2$])
  // 逆向き
  let oz = 9.1
  content((oz + 0.65, top), lab(size: 8.5pt)[逆を向く])
  line((oz, 0.95), (oz + u, 0.95), stroke: g1, mark: mk1)
  line((oz + u, 0.7), (oz, 0.7), stroke: g1, mark: mk1)
  circle((oz, 0.45), radius: 0.06, fill: c.ink, stroke: none)
  content((oz + 0.65, 0.05), anchor: "north", lab(size: 8.5pt)[長さ 0])
  content((oz + 0.65, -0.42), anchor: "north", text(size: 9pt, weight: "bold", fill: c.green)[$0^2 = 0$])
  content((-0.35, -0.42), anchor: "north-east", lab(size: 8pt, fill: c.green)[見つかりやすさ])
})

// 図2.3：片方だけ開けたとき P₁ = exp(−(x−s)²/(2σ²))、P₂ = exp(−(x+s)²/(2σ²))、その和、両方開けたとき
// P₁₂ = P₁ + P₂ + 2√(P₁P₂) cos(2πx/Δ)。s = 0.5、σ = 1.1、Δ = 0.8（本編 図2.2 と同じ式）
#let P23a(x) = calc.exp(-calc.pow(x - 0.5, 2) / 2.42)
#let P23b(x) = calc.exp(-calc.pow(x + 0.5, 2) / 2.42)
#let P23(x) = P23a(x) + P23b(x) + 2 * calc.sqrt(P23a(x) * P23b(x)) * calc.cos(2 * calc.pi * x / 0.8)
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 0.62)
  let x0 = -3.2 * sx
  let dt = (paint: c.sub, thickness: 1.0pt, dash: "dotted")
  curve(x => (x * sx, P23(x) * sy), -3.1, 3.1, n: 420, stroke: 1.3pt + c.green)
  fplot(x => P23a(x) + P23b(x), -3.1, 3.1, sx: sx, sy: sy, n: 120, stroke: 1.4pt + c.ink)
  fplot(P23a, -3.1, 3.1, sx: sx, sy: sy, n: 120, stroke: gdash)
  fplot(P23b, -3.1, 3.1, sx: sx, sy: sy, n: 120, stroke: dt)
  ax((x0, 0), (3.4 * sx, 0))
  content((3.45 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[壁の上の場所])
  ax((x0, 0), (x0, 3.95 * sy))
  content((x0 - 0.1, 4.0 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[見つかりやすさ])
  let lx = 3.05 * sx
  for (k, s, t, col) in (
    (0, 1.3pt + c.green, [両方開けたとき], c.green),
    (1, 1.4pt + c.ink, [ただの足し算], c.ink),
    (2, gdash, [片方だけ], c.sub),
    (3, dt, [もう片方だけ], c.sub),
  ) {
    let y = 3.7 * sy - k * 0.42
    line((lx, y), (lx + 0.5, y), stroke: s)
    content((lx + 0.6, y), anchor: "west", lab(size: 8pt, fill: col, t))
  }
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：自由な粒子の波束（本編 図3.2 と同じ式）。λ = 1、σ = 2、包みが 5 進むあいだに、さざ波の山は約 2.5 進む
#let pk31(x, vt) = {
  let k0 = 2 * calc.pi
  let sg = 2.0
  let tau = vt / (k0 * sg * sg)
  let dd = 1 + tau * tau
  let u = x - vt
  let env = calc.pow(dd, -0.25) * calc.exp(-u * u / (2 * sg * sg * dd))
  let ph = k0 * x - k0 * vt / 2 + tau * u * u / (2 * sg * sg * dd) - calc.atan(tau).rad() / 2
  (env, env * calc.cos(ph))
}
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.76, 0.62)
  for (row, vt, crest, tl) in ((0, 0.0, 0.0, [はじめ]), (1, 5.0, 2.4917, [少しあと])) {
    let y0 = -row * 1.75
    // 包みの2乗は確率密度に比例する。両時刻で積分する範囲をそろえる。
    let density(x) = (x * sx, y0 + sy * calc.pow(pk31(x, vt).first(), 2))
    line((3 * sx, y0), ..range(81).map(i => density(3 + i / 20)), (7 * sx, y0), close: true, stroke: none, fill: c.green.lighten(60%))
    curve(density, -5, 10, stroke: 1pt + c.green)
    for edge in (3, 7) {
      let x = edge * sx
      line((x, y0 - 0.72), (x, y0 + 0.72), stroke: 0.65pt + c.green)
      arr((x - 0.37, y0 + 0.78), (x + 0.37, y0 + 0.78), color: c.green, s: 0.42)
    }
    ax((-5.2 * sx, y0), (10.6 * sx, y0))
    content((10.65 * sx, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((if row == 0 { 10.4 * sx } else { -5.2 * sx }, y0 + 0.55), anchor: if row == 0 { "east" } else { "west" }, lab(size: 8.5pt)[#tl])
    for s in (1, -1) {
      line(..range(0, 151).map(i => { let x = -5 + i / 10; (x * sx, y0 + s * pk31(x, vt).at(0) * sy) }), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    }
    line(..range(0, 601).map(i => { let x = -5 + 15 * i / 600; (x * sx, y0 + pk31(x, vt).at(1) * sy) }), stroke: 1.0pt + c.blue)
    circle((crest * sx, y0 + pk31(crest, vt).at(1) * sy), radius: 0.08, fill: c.ink, stroke: none)
  }
  line((0, 0.85), (0, -3.1), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  let ya = -2.75
  line((0, ya), (2.4917 * sx, ya), stroke: 1pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((2.4917 * sx + 0.1, ya), anchor: "west", lab(size: 8pt, fill: c.blue)[さざ波の山（黒い点）が進んだ分])
  line((0, ya - 0.36), (5 * sx, ya - 0.36), stroke: 1pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.5))
  content((5 * sx + 0.1, ya - 0.36), anchor: "west", lab(size: 8pt, fill: c.sub)[包みが進んだ分])
})

// 図3.2：1つの波長の成分の、時間変化。上：熱の広がる式 e^(−θ)。下：シュレディンガー方程式 e^(−iθ)。θ = 0、π/4、π/2、3π/4
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 0.75
  let dx = 2.45
  let mk = (end: "stealth", fill: c.ink, scale: 0.55)
  content((-0.35, 1.45), anchor: "east", lab(size: 8.5pt, al: right)[熱の広がる式\ （$ii$ がない）])
  content((-0.35, 0), anchor: "east", lab(size: 8.5pt, al: right)[シュレディンガー\ 方程式（$ii$ がある）])
  for k in range(4) {
    let x = 1.0 + k * dx
    let th = k * calc.pi / 4
    line((x - 0.5, 1.1), (x + 0.5, 1.1), stroke: 0.6pt + c.sub)
    rect((x - 0.16, 1.1), (x + 0.16, 1.1 + L * calc.exp(-th)), fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
    circle((x, 0), radius: L, stroke: (paint: c.line, thickness: 0.6pt))
    line((x, 0), (x + L * calc.cos(th), -L * calc.sin(th)), stroke: 1.8pt + c.ink, mark: mk)
    circle((x, 0), radius: 0.04, fill: c.ink, stroke: none)
  }
  ax((0.6, -1.05), (1.4 + 3 * dx, -1.05))
  content((1.5 + 3 * dx, -1.05), anchor: "west", lab(size: 8pt, fill: c.sub)[時間])
})

// 図3.3：地形と波。E = 2.0 eV の電子。床 0、床 1.5 eV、壁 5.0 eV。方程式の解（右の遠くで0に収まる実数の解）をそのまま描く
// 長さの単位は nm。k = √(2m(E−V))/ℏ = 5.1232 × √(eV) /nm
#let kk = 5.1232
#let k1 = kk * calc.sqrt(2.0)
#let k2 = kk * calc.sqrt(0.5)
#let ka = kk * calc.sqrt(3.0)
#let xa33 = 2.2     // 低い床と高い床の境目
#let xb33 = 4.4     // 高い床と壁の境目
#let w33(x) = {
  if x >= xb33 { calc.exp(-ka * (x - xb33)) } else {
    let mid(x) = calc.cos(k2 * (x - xb33)) - ka / k2 * calc.sin(k2 * (x - xb33))
    let dmid(x) = -k2 * calc.sin(k2 * (x - xb33)) - ka * calc.cos(k2 * (x - xb33))
    if x >= xa33 { mid(x) } else { mid(xa33) * calc.cos(k1 * (x - xa33)) + dmid(xa33) / k1 * calc.sin(k1 * (x - xa33)) }
  }
}
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let se = 0.37
  let yb = 0         // 上の図の床の高さ
  let xe = 5.4
  line((0, yb), (xa33 * sx, yb), (xa33 * sx, yb + 1.5 * se), (xb33 * sx, yb + 1.5 * se), (xb33 * sx, yb + 5 * se), (xe * sx, yb + 5 * se), (xe * sx, yb - 0.18), (0, yb - 0.18), close: true, fill: c.gray-l, stroke: none)
  line((0, yb), (xa33 * sx, yb), (xa33 * sx, yb + 1.5 * se), (xb33 * sx, yb + 1.5 * se), (xb33 * sx, yb + 5 * se), (xe * sx, yb + 5 * se), stroke: 1.2pt + c.sub)
  line((0, yb + 2 * se), (xe * sx, yb + 2 * se), stroke: (paint: c.purple, thickness: 1.2pt))
  content((0.1, yb + 2 * se + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.purple)[エネルギー 2.0 eV])
  let rng(x, lo, hi, t) = {
    line((x, yb + lo * se), (x, yb + hi * se), stroke: (paint: c.orange, thickness: 1pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
    content((x + 0.1, yb + (lo + hi) / 2 * se), anchor: "west", lab(size: 8pt, fill: c.orange, t))
  }
  rng(0.3, 0.08, 1.92, [運動エネルギー 2.0 eV])
  line((6.4, yb + 1.5 * se), (6.4, yb + 2 * se), stroke: (paint: c.orange, thickness: 2pt))
  content((6.55, yb + 2 * se + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.orange)[0.5 eV])
  content(((xb33 + xe) / 2 * sx, yb + 3.4 * se), anchor: "center", lab(size: 8pt, fill: c.sub)[壁 5.0 eV])
  content((xa33 * sx + 0.12, yb + 0.72 * se), anchor: "west", lab(size: 8pt, fill: c.sub)[高い床 1.5 eV])
  content((0.12, yb - 0.22), anchor: "north-west", lab(size: 8pt, fill: c.sub)[低い床 0 eV])
  // 波
  let yw = -1.6
  let am = 0.26
  line((0, yw), (xe * sx, yw), stroke: 0.5pt + c.sub)
  for x in (xa33, xb33) { line((x * sx, yb - 0.18), (x * sx, yw - 1.05), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
  line(..range(0, 541).map(i => { let x = xe * i / 540; (x * sx, yw + am * w33(x)) }), stroke: 1.3pt + c.blue)
  let lam(x0, l, t) = {
    line((x0 * sx, yw - 1.12), ((x0 + l) * sx, yw - 1.12), stroke: (paint: c.blue, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.35))
    content(((x0 + l / 2) * sx, yw - 1.2), anchor: "north", lab(size: 8pt, fill: c.blue, t))
  }
  lam(0.7, 2 * calc.pi / k1, [波長 0.87 nm])
  lam(2.45, 2 * calc.pi / k2, [波長 1.7 nm])
  content(((xb33 + 0.06) * sx, yw - 1.2), anchor: "north-west", lab(size: 8pt, fill: c.blue)[しみ出す])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：ばねのポテンシャル（ℏ = m = ω = 1）で、左の遠くで0に収まる解を右へのばす。φ'' = (x² − 2E)φ を4次のルンゲ-クッタ法で解き、
// x = 0 の値を1にそろえる。E = 0.45、0.50、0.55（本編 図6.2 と同じ）
#let shoot(E) = {
  let h = 0.05
  let g(x) = x * x - 2 * E
  let x = -4.0
  // 左の遠くの形：φ ≈ |x|^(E − 1/2) e^(−x²/2)、φ'/φ ≈ −x + (E − 1/2)/x
  let y = 1.0
  let v = -x + (E - 0.5) / x
  let ys = (y,)
  for i in range(160) {
    let k1y = v
    let k1v = g(x) * y
    let k2y = v + h / 2 * k1v
    let k2v = g(x + h / 2) * (y + h / 2 * k1y)
    let k3y = v + h / 2 * k2v
    let k3v = g(x + h / 2) * (y + h / 2 * k2y)
    let k4y = v + h * k3v
    let k4v = g(x + h) * (y + h * k3y)
    y = y + h / 6 * (k1y + 2 * k2y + 2 * k3y + k4y)
    v = v + h / 6 * (k1v + 2 * k2v + 2 * k3v + k4v)
    x = x + h
    ys.push(y)
  }
  let y0 = ys.at(80)
  ys.map(q => q / y0)
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.95, 0.85)
  // 谷の形（薄く）
  let vv(x) = 0.085 * x * x
  line(..range(0, 81).map(i => { let x = -4 + i / 10; (x * sx, -3.0 + vv(x)) }), stroke: 1.2pt + c.sub)
  content((0, -2.3), lab(size: 8pt, fill: c.sub)[ばねの谷（ポテンシャルエネルギー）])
  ax((-4.2 * sx, 0), (4.5 * sx, 0))
  for (E, col, w, d) in ((0.45, c.sub, 1.1pt, "dashed"), (0.55, c.sub, 1.1pt, "dotted"), (0.5, c.blue, 1.8pt, none)) {
    let pts = ()
    let on = true
    for (i, y) in shoot(E).enumerate() {
      if calc.abs(y) > 1.75 { on = false }
      if on { pts.push(((-4 + 0.05 * i) * sx, y * sy)) }
    }
    line(..pts, stroke: (paint: col, thickness: w, dash: d))
  }
  content((3.05 * sx, 1.35 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[少し低い：はね上がる])
  content((3.05 * sx, -1.35 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[少し高い：落ちていく])
  content((3.05 * sx, 0.12), anchor: "south-west", lab(size: 8pt, fill: c.blue)[ちょうど：収まる])
})

// 図4.2：幅 1.0 nm の箱に入る波（n = 1, 2, 3）と、エネルギーの段 0.376、1.50、3.38 eV
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bw = 4.0
  let se = 1.12
  for (n, l, y) in ((1, [2.0 nm], 0.55), (2, [1.0 nm], 2.0), (3, [0.67 nm], 3.45)) {
    line((0, y - 0.55), (0, y + 0.55), stroke: 2pt + c.sub)
    line((bw, y - 0.55), (bw, y + 0.55), stroke: 2pt + c.sub)
    line((0, y), (bw, y), stroke: 0.5pt + c.sub)
    line(..range(0, 121).map(i => { let x = i / 120; (x * bw, y + 0.45 * calc.sin(n * calc.pi * x)) }), stroke: 1.4pt + c.blue)
    content((-0.15, y), anchor: "east", lab(size: 8pt)[波長 #l])
    let E = 0.376 * n * n
    line((bw + 0.12, y), (6.6, E * se), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
    line((6.65, E * se), (8.9, E * se), stroke: 2pt + c.purple)
  }
  for (n, t) in ((1, [0.38 eV]), (2, [1.5 eV]), (3, [3.4 eV])) {
    content((9.0, 0.376 * n * n * se), anchor: "west", lab(size: 8pt, fill: c.purple)[$n = #n$：#t])
  }
  ax((6.65, 0), (6.65, 4.35))
  content((6.65, 4.4), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((6.65, 0), (8.9, 0), stroke: 0.6pt + c.sub)
  content((9.0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[0])
  content((bw / 2, -0.18), anchor: "north", lab(size: 8pt, fill: c.sub)[箱の幅 1.0 nm])
})

// 図4.3：確率の密度 (2/L) sin²(nπx/L)。n = 1 と n = 10。灰の破線は、壁のあいだを一定の速さで往復する粒子の 1/L
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (bw, sy) = (4.6, 0.85)
  for (k, n) in ((0, 1), (1, 10)) {
    group({
      translate((k * 6.2, 0))
      line((0, 0), (bw, 0), stroke: 0.6pt + c.sub)
      line((0, 0), (0, 2.35 * sy), stroke: 2pt + c.sub)
      line((bw, 0), (bw, 2.35 * sy), stroke: 2pt + c.sub)
      line(..range(0, 401).map(i => { let x = i / 400; (x * bw, 2 * calc.pow(calc.sin(n * calc.pi * x), 2) * sy) }), stroke: 1.3pt + c.green)
      line((0, sy), (bw, sy), stroke: gdash)
      content((bw / 2, 2.4 * sy), anchor: "south", lab(size: 8.5pt)[$n = #n$])
    })
  }
  content((bw + 0.8, sy), anchor: "center", lab(size: 8pt, fill: c.sub)[往復する\ 粒子])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：幅 L の箱で、n = 1 と n = 2 の状態を同じ割合で重ねる。上：左から L/4 と 3L/4 での矢印（長さ sin(π/4) = 0.71 と 1）。
// n = 1 の矢印の向きをいつも右にとって描く。下：確率の密度 L|ψ|² = |sin πx + sin 2πx·e^(−iδ)|² ×（2/2）、δ = 0、90°、180°
#let D51(x, d) = {
  let a = calc.sin(calc.pi * x)
  let b = calc.sin(2 * calc.pi * x)
  a * a + b * b + 2 * a * b * calc.cos(d)
}
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (bw, sy, u) = (3.5, 0.62, 0.86)
  let g1 = (paint: c.sub, thickness: 1.0pt)
  let mk1 = (end: "stealth", fill: c.sub, scale: 0.42)
  let mk2 = (end: "stealth", fill: c.ink, scale: 0.4)
  for (k, d, t) in ((0, 0deg, [はじめ]), (1, 90deg, [向きの差が $90 degree$ 変わる]), (2, 180deg, [$180 degree$ 変わる])) {
    group({
      translate((k * 4.7, 0))
      content((bw / 2, 4.6), lab(size: 8.5pt)[#t])
      // 確率の密度
      line((0, 0), (bw, 0), stroke: 0.6pt + c.sub)
      line((0, 0), (0, 3.25 * sy), stroke: 2pt + c.sub)
      line((bw, 0), (bw, 3.25 * sy), stroke: 2pt + c.sub)
      let pts = range(0, 101).map(i => { let x = i / 100; (x * bw, D51(x, d) * sy) })
      line(..pts, close: true, fill: c.green-l, stroke: none)
      line(..pts, stroke: 1.4pt + c.green)
      for x in (0.25, 0.75) {
        line((x * bw, 0), (x * bw, 2.4), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
        // 矢印の足し算
        let s = if x < 0.5 { 1 } else { -1 }
        let y0 = 3.4
        let A = 0.7071 * u
        let bx = s * u * calc.cos(d)
        let by = -s * u * calc.sin(d)
        // 図のまん中にそろえる
        let mx = (calc.min(0, A, A + bx) + calc.max(0, A, A + bx)) / 2
        let o = (x * bw - mx, y0 - by / 2)
        let same = calc.abs(by) < 1e-6
        let up = if same { 0.17 } else { 0 }
        line((o.at(0), o.at(1) + up), (o.at(0) + A, o.at(1) + up), stroke: g1, mark: mk1)
        if same and s * calc.cos(d) < 0 {
          line((o.at(0) + A, o.at(1)), (o.at(0) + A + bx, o.at(1)), stroke: g1, mark: mk1)
        } else {
          line((o.at(0) + A, o.at(1) + up), (o.at(0) + A + bx, o.at(1) + by + up), stroke: g1, mark: mk1)
        }
        line((o.at(0), o.at(1) - up), (o.at(0) + A + bx, o.at(1) + by - up), stroke: 1.9pt + c.ink, mark: mk2)
      }
      content((0.25 * bw, 2.6), lab(size: 8pt, fill: c.sub)[左])
      content((0.75 * bw, 2.6), lab(size: 8pt, fill: c.sub)[右])
    })
  }
})

// 図5.2：同じ状態の、位置の平均 ⟨x⟩ = L/2 − (16L/(9π²)) cos ωt と、運動量の平均 ⟨p⟩ = (8ℏ/(3L)) sin ωt。横は2往復
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.7
  let a = 16 / (9 * calc.pi * calc.pi)
  let T = 2 * calc.pi
  let y0 = 1.9
  let s1 = 1.8
  for v in (0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 1.75) {
    line((v * T * sx, -0.75), (v * T * sx, y0 + s1), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  }
  rect((0, y0), (2 * T * sx, y0 + s1), stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, y0 + 0.5 * s1), (2 * T * sx, y0 + 0.5 * s1), stroke: gdash)
  line(..range(0, 161).map(i => { let t = 2 * T * i / 160; (t * sx, y0 + (0.5 - a * calc.cos(t)) * s1) }), stroke: 1.5pt + c.green)
  content((-0.12, y0), anchor: "east", lab(size: 8pt, fill: c.sub)[左の壁])
  content((-0.12, y0 + s1), anchor: "east", lab(size: 8pt, fill: c.sub)[右の壁])
  content((-0.12, y0 + s1 / 2), anchor: "east", lab(size: 8pt, fill: c.green)[位置の平均 $chevron.l x chevron.r$])
  let s2 = 0.72
  line((0, 0), (2 * T * sx, 0), stroke: gdash)
  line(..range(0, 161).map(i => { let t = 2 * T * i / 160; (t * sx, s2 * calc.sin(t)) }), stroke: 1.5pt + c.orange)
  ax((0, -0.95), (0, 1.15))
  content((-0.12, 0), anchor: "east", lab(size: 8pt, fill: c.orange)[運動量の平均 $chevron.l p chevron.r$])
  content((0.12, 1.12), anchor: "west", lab(size: 8pt, fill: c.sub)[右向き])
  content((0.12, -0.9), anchor: "west", lab(size: 8pt, fill: c.sub)[左向き])
  line((T * sx, -1.05), (2 * T * sx, -1.05), stroke: (paint: c.ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((1.5 * T * sx, -1.13), anchor: "north", lab(size: 8pt)[1往復])
  ax((2 * T * sx, 0), (2 * T * sx + 0.45, 0))
  content((2 * T * sx + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時間])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：はじめの幅が 1 と 1/2 のガウス型の波束。σ_t = σ√(1 + (t/t₀)²)、t₀ = σ²（σ = 1 のとき1）。時刻 0、0.5、1。
// 中心は等しい速さで進む。左は運動量の分布（幅は 1/(2σ) に比例するので、1 と 2）
#let gau(x, m, s) = calc.exp(-calc.pow(x - m, 2) / (2 * s * s)) / s
#let sg61(s, t) = s * calc.sqrt(1 + calc.pow(t / (s * s), 2))
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.42, 0.62)
  for (row, s, name) in ((0, 1.0, [はじめの幅が 1]), (1, 0.5, [はじめの幅が $1 \/ 2$])) {
    let y0 = -row * 2.15
    // 左：運動量の分布
    content((-0.1, y0 + 1.42), anchor: "south-west", lab(size: 8.5pt)[#name])
    line((-0.1, y0), (3.3, y0), stroke: 0.6pt + c.sub)
    let sp = 0.33 / s
    let pts = range(0, 81).map(i => { let x = 3.3 * i / 80 - 0.05; (x, y0 + 0.38 * gau(x, 1.6, sp)) })
    line(..pts, close: true, fill: c.orange-l, stroke: none)
    line(..pts, stroke: 1.2pt + c.orange)
    // 右：位置の分布
    let ox = 5.0
    line((ox - 1.3, y0), (ox + 8.0, y0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    for (j, t) in ((0, 0.0), (1, 0.5), (2, 1.0)) {
      let st = sg61(s, t)
      let m = j * 6.0
      let q = range(0, 81).map(i => { let x = m - 2.8 * st + 5.6 * st * i / 80; (ox + x * sx, y0 + sy * gau(x, m, st)) })
      line(..q, close: true, fill: c.green.transparentize(88%), stroke: none)
      line(..q, stroke: 1.2pt + c.green)
      line((ox + (m - st) * sx, y0 - 0.12), (ox + (m + st) * sx, y0 - 0.12), stroke: 1.4pt + c.green)
    }
  }
  content((1.6, -2.5), anchor: "north", lab(size: 8pt, fill: c.orange)[運動量の分布])
  content((8.0, -2.5), anchor: "north", lab(size: 8pt, fill: c.green)[位置の分布（左から順に、同じ3つの時刻）])
})

// 図6.2：谷 V = x⁴/4（質量1、ℏ = 0.002）の x = 1 から、止まった波束を放したときの位置の平均。
// 細い波束（標準偏差 0.04）、太い波束（0.30）、ふつうの粒子。0.1 ごとの値（checks/check_r38.py でもう一度計算して確かめる）
#let track-cl = (
  1.000, 0.995, 0.980, 0.956, 0.923, 0.882, 0.835, 0.781, 0.723, 0.661, 0.596, 0.529, 0.460, 0.391, 0.321, 0.250,
  0.180, 0.109, 0.038, -0.032, -0.103, -0.174, -0.245, -0.315, -0.385, -0.455, -0.523, -0.591, -0.656, -0.718, -0.777, -0.830,
  -0.879, -0.920, -0.954, -0.979, -0.994, -1.000, -0.996, -0.982, -0.958, -0.926, -0.886, -0.839, -0.786, -0.728, -0.666, -0.601,
  -0.534, -0.466, -0.397, -0.326, -0.256, -0.185, -0.115, -0.044, 0.027, 0.097, 0.168, 0.239, 0.309,
)
#let track-narrow = (
  1.000, 0.995, 0.980, 0.956, 0.923, 0.882, 0.834, 0.780, 0.722, 0.660, 0.595, 0.527, 0.459, 0.389, 0.319, 0.248,
  0.178, 0.107, 0.036, -0.035, -0.106, -0.177, -0.247, -0.318, -0.388, -0.458, -0.526, -0.593, -0.657, -0.719, -0.776, -0.829,
  -0.876, -0.916, -0.948, -0.971, -0.985, -0.989, -0.984, -0.969, -0.945, -0.913, -0.873, -0.826, -0.774, -0.717, -0.656, -0.592,
  -0.525, -0.458, -0.389, -0.319, -0.249, -0.178, -0.107, -0.037, 0.034, 0.105, 0.176, 0.246, 0.316,
)
#let track-wide = (
  1.000, 0.994, 0.975, 0.945, 0.904, 0.855, 0.799, 0.737, 0.670, 0.600, 0.529, 0.455, 0.380, 0.305, 0.229, 0.153,
  0.077, 0.001, -0.074, -0.148, -0.220, -0.289, -0.356, -0.418, -0.475, -0.526, -0.572, -0.610, -0.642, -0.666, -0.683, -0.693,
  -0.695, -0.691, -0.681, -0.665, -0.643, -0.616, -0.584, -0.549, -0.510, -0.468, -0.424, -0.378, -0.331, -0.283, -0.235, -0.187,
  -0.140, -0.095, -0.051, -0.009, 0.030, 0.067, 0.101, 0.132, 0.159, 0.183, 0.204, 0.221, 0.235,
)
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：谷と2つの波束
  let (gx, gy) = (1.35, 1.35)
  let vv(x) = 0.55 * calc.pow(x, 4)
  line(..range(0, 67).map(i => { let x = -1.42 + 2.84 * i / 66; (x * gx, vv(x) * gy) }), stroke: 1.2pt + c.sub)
  let hump(s, h, base, col, fc) = {
    let q = range(0, 61).map(i => { let x = 1 - 3 * s + 6 * s * i / 60; (x * gx, base + h * calc.exp(-calc.pow(x - 1, 2) / (2 * s * s))) })
    line(..q, close: true, fill: fc, stroke: none)
    line(..q, stroke: 1.2pt + col)
  }
  hump(0.3, 0.55, 3.35, c.green, c.green-l)
  hump(0.04, 0.55, 2.55, c.green, c.green-l)
  content((0.05 * gx, 3.62), anchor: "east", lab(size: 8pt)[太い波束])
  content((0.05 * gx, 2.8), anchor: "east", lab(size: 8pt)[細い波束])
  line((gx, 2.45), (gx, vv(1) * gy + 0.08), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((gx, vv(1) * gy + 0.02), radius: 0.09, fill: white, stroke: 1pt + c.sub)
  content((0, -0.18), anchor: "north", lab(size: 8pt, fill: c.sub)[谷（底が平らで、ふちが急）])
  // 右：平均の動き
  group({
    translate((4.05, 2.0))
    let (sx, sy) = (1.12, 1.5)
    ax((0, 0), (6.35 * sx, 0))
    content((6.4 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時間])
    ax((0, -1.15 * sy), (0, 1.2 * sy))
    content((0, 1.25 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[位置の平均])
    content((-0.1, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[谷底])
    let pl(a, st) = line(..a.enumerate().map(((i, v)) => (i * 0.1 * sx, v * sy)), stroke: st)
    pl(track-wide, (paint: c.green, thickness: 1.3pt, dash: "dotted"))
    pl(track-narrow, 1.6pt + c.green)
    pl(track-cl, (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
    for (k, st, t, col) in ((0, 1.6pt + c.green, [細い波束], c.green), (1, (paint: c.green, thickness: 1.3pt, dash: "dotted"), [太い波束], c.green), (2, (paint: c.ink, thickness: 0.9pt, dash: "dashed"), [ふつうの粒子], c.ink)) {
      let y = 1.62 - k * 0.38
      line((2.6, y), (3.15, y), stroke: st)
      content((3.25, y), anchor: "west", lab(size: 8pt, fill: col, t))
    }
  })
})

// 図1.1　同じ面積に同じ時間で届く個数と光子1個のエネルギー
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  content((2.35, 2.05), lab[届く光子の数])
  content((8.45, 2.05), lab[光子1個のエネルギー])
  for (y, n, t, col, x, e, value) in ((1.25, 8, [赤], c.red, 6.45, 2.0, [2.0 eV]), (0.35, 2, [紫], c.purple, 8.15, 3.1, [3.1 eV])) {
    content((0, y), lab(fill: col)[#t])
    for i in range(n) { circle((0.65 + i * 0.43, y), radius: 0.115, fill: col, stroke: none) }
    content((4.45, y), lab[#n 個])
    rect((x - 0.36, 0.12), (x + 0.36, 0.12 + e * 0.48), fill: col, stroke: none)
    content((x, -0.14), lab(fill: col)[#t #value])
  }
  let threshold = 0.12 + 2.3 * 0.48
  line((5.6, 0.12), (8.96, 0.12), stroke: 0.55pt + c.sub)
  line((5.6, threshold), (8.96, threshold), stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  content((9.16, threshold), anchor: "west", lab[仕事関数 2.3 eV])
})
