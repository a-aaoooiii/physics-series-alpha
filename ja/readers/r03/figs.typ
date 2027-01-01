// 読み物 第3巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r03.py で確かめる。
// 色の意味は読み物 第1巻・本編 第1巻と同じ：位置＝青、速度＝橙、加速度＝緑、力＝赤、エネルギー＝紫。
// それ以外の量（お茶の温度、時間の目盛り、γ の印）は黒と灰色。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ii
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── この巻を通して使う台車（2 kg、ばね定数 8 N/m。読み物 第2巻と同じ）──────────
#let W0 = 2.0          // 角振動数 ω0 = √(8/2)（rad/s）
#let G0 = 0.4          // 抵抗を受けるときの減衰係数 γ（1/s）

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, { set par(leading: 0.5em, justify: false, first-line-indent: 0em); align(center, text(size: 9pt, weight: "bold", fill: col, body)) })
  }
  let S = (0, 0)              // 運動方程式
  let U1 = (4.7, 1.4)        // 1階の方程式
  let U2 = (11.1, 1.4)       // つり合いの速さへ近づく
  let D1 = (4.7, -0.7)       // 2階の方程式
  let D2 = (8.1, -0.7)       // 2次方程式の解 λ
  let R1 = (11.75, 0.12)       // 増える・減る
  let R2 = (11.75, -1.6)      // 回る矢印＝振動
  let R3 = (11.75, -3.4)     // 共鳴
  let B = (5.4, -2.95)        // どんな谷の底でも
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let hh = 0.42
  // 矢印の端（箱のふちから少し離す）
  let paths = (
    ((1.2, 0.3), (3.5, 1.25)),            // S → U1
    ((5.87, 1.4), (9.62, 1.4)),         // U1 → U2
    ((1.2, -0.25), (3.5, -0.62)),         // S → D1
    ((5.87, -0.7), (7.02, -0.7)),       // D1 → D2
    ((9.18, -0.5), (10.52, 0.02)),       // D2 → R1
    ((9.18, -0.92), (10.32, -1.38)),       // D2 → R2
    ((11.75, -2.1), (11.75, -2.9)),     // R2 → R3
    ((6.98, -2.8), (10.32, -1.92)),       // B → R2
  )
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for (a, b) in paths { line(a, b, stroke: rt) }
  }
  for (a, b) in paths { line(a, b, stroke: st, mark: mk) }
  node(S, 1.12, 0.62, [運動方程式\ （微分方程式）], c.red, c.red-l)
  node(U1, 1.1, hh, [1階の方程式], c.ink, c.gray-l)
  node(U2, 1.42, 0.62, [つり合いの速さへ\ 近づく], c.orange, c.orange-l)
  node(D1, 1.1, hh, [2階の方程式], c.ink, c.gray-l)
  node(D2, 1.0, hh, [解 $lambda$ の種類], c.ink, c.gray-l)
  node(R1, 1.15, hh, [増える・減る], c.blue, c.blue-l)
  node(R2, 1.35, 0.42, [回る矢印＝振動], c.blue, c.blue-l)
  node(R3, 1.15, hh, [共鳴], c.blue, c.blue-l)
  node(B, 1.5, hh, [どの谷の底でも], c.purple, c.purple-l)
  // 矢印の名前
  let nm(p, body, anchor: "south") = content(p, anchor: anchor, lab(size: 8.5pt)[#body])
  nm((2.25, 0.95), [力が速さで決まる], anchor: "south-east")
  nm((7.73, 1.5), [分けて積み重ねる])
  nm((2.0, -0.78), [力が位置で決まる], anchor: "north")
  nm((6.4, -1.22), [指数関数を入れる], anchor: "north")
  nm((9.75, -0.18), [実数], anchor: "south-east")
  nm((9.75, -1.27), [複素数], anchor: "north-east")
  nm((11.6, -2.55), [外から押し続ける], anchor: "east")
  nm((8.3, -2.33), [拡大すると放物線], anchor: "south-east")
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-1.12, 0.62), 1)
    tag((7.73, 1.1), 2)
    tag((6.42, -0.36), 3)
    tag((13.1, -1.18), 4)
    tag((12.08, -2.5), 5)
    tag((8.35, -2.8), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：力が時刻で決まるなら一本道、位置で決まるなら輪になる
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, body, col, fc) = {
    rect((p.at(0) - 0.8, p.at(1) - 0.33), (p.at(0) + 0.8, p.at(1) + 0.33), radius: 0.1, fill: fc, stroke: (paint: col, thickness: 0.9pt))
    content(p, text(size: 8.5pt, weight: "bold", fill: col, body))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let sp = 2.65
  let go(i, y, name) = {
    line((i * sp + 0.86, y), ((i + 1) * sp - 0.86, y), stroke: st, mark: mk)
    if name != none { content(((i + 0.5) * sp, y + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[#name]) }
  }
  // 上：一本道
  let y1 = 2.0
  content((-0.8, y1 + 0.55), anchor: "south-west", text(size: 8.5pt, weight: "bold")[力が時刻で決まるとき：一本道])
  for (i, (b, col, fc)) in (([時刻], c.ink, c.gray-l), ([力], c.red, c.red-l), ([加速度], c.green, c.green-l), ([速度], c.orange, c.orange-l), ([位置], c.blue, c.blue-l)).enumerate() { node((i * sp, y1), b, col, fc) }
  go(0, y1, none); go(1, y1, [$div m$]); go(2, y1, [積分]); go(3, y1, [積分])
  // 下：輪
  let y2 = 0
  content((-0.8, y2 + 0.55), anchor: "south-west", text(size: 8.5pt, weight: "bold")[力が位置で決まるとき：輪になる])
  for (i, (b, col, fc)) in (([位置], c.blue, c.blue-l), ([力], c.red, c.red-l), ([加速度], c.green, c.green-l), ([速度], c.orange, c.orange-l)).enumerate() { node((i * sp, y2), b, col, fc) }
  go(0, y2, none); go(1, y2, [$div m$]); go(2, y2, [積分])
  line((3 * sp, y2 - 0.38), (3 * sp, y2 - 0.8), (0, y2 - 0.8), (0, y2 - 0.4), stroke: st, mark: mk)
  content((1.5 * sp, y2 - 0.72), anchor: "south", lab(size: 8pt, fill: c.sub)[積分して、もとの位置へ戻る])
})

// 図1.3：同じ台車を、同じ位置（1 m）から、違う速度で動かす。x = cos 2t + (v0/2) sin 2t
#let X12(t, v0) = calc.cos(W0 * t) + v0 / W0 * calc.sin(W0 * t)
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.1, 0.88)
  xy-axes(x1: 3.4, y0: -1.5, y1: 1.5, sx: sx, sy: sy, xt: (2, 3), yt: (-1, 1), xl: [$t$（s）], yl: [$x$（m）])
  line((sx, -0.06), (sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  content((sx + 0.05, -0.08), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$1$])   // 曲線に重ならないよう、右へずらす
  for (v0, d) in ((0, none), (2, "dashed"), (-2, "dotted")) {
    let s = if d == none { (paint: c.blue, thickness: 1.4pt) } else { (paint: c.blue, thickness: 1.3pt, dash: d) }
    fplot(t => X12(t, v0), 0, 3.4, sx: sx, sy: sy, n: 140, stroke: s)
  }
  circle((0, sy), radius: 0.07, fill: c.ink, stroke: none)
  let wl(b) = box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.blue, b))
  content((0.62 * sx, X12(0.62, 2) * sy + 0.08), anchor: "south-west", wl[押し出して離す（$+2$~m/s）])
  content((3.4 * sx + 0.08, X12(3.4, 0) * sy), anchor: "west", wl[静かに離す])
  content((1.17 * sx, -1.46 * sy), anchor: "north", wl[引き戻す向きに押して離す（$-2$~m/s）])
})

// 図1.4：20 ℃ の部屋の、温度の「進む向き」と、80 ℃・20 ℃・0 ℃ から始まる解（差は 10 分で半分）
#let T13(t, T0) = 20 + (T0 - 20) * calc.pow(0.5, t / 10)
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.19, 0.045)
  let k = calc.ln(2) / 10
  xy-axes(x1: 42, y1: 86, sx: sx, sy: sy, xt: (10, 20, 30, 40), yt: (20, 35, 50, 80), xl: [時刻（分）], yl: [温度（℃）])
  for i in range(9) {
    for j in range(9) {
      let (t, T) = (2.5 + 4.8 * i, 10.0 * j)
      let (dx, dy) = (sx, -k * (T - 20) * sy)
      let n = calc.sqrt(dx * dx + dy * dy)
      let (ux, uy) = (0.17 * dx / n, 0.17 * dy / n)
      line((t * sx - ux, T * sy - uy), (t * sx + ux, T * sy + uy), stroke: (paint: c.sub.lighten(25%), thickness: 0.7pt))
    }
  }
  for (T0, d) in ((80, none), (20, "dashed"), (0, "dotted")) {
    let s = if d == none { (paint: c.ink, thickness: 1.5pt) } else { (paint: c.ink, thickness: 1.5pt, dash: d) }
    fplot(t => T13(t, T0), 0, 42, sx: sx, sy: sy, stroke: s)
    circle((0, T0 * sy), radius: 0.07, fill: c.ink, stroke: none)
  }
  for t in (10, 20) { circle((t * sx, T13(t, 80) * sy), radius: 0.06, fill: c.ink, stroke: none) }
  let wl(b) = box(fill: white, inset: 1.2pt, lab(size: 8pt, b))
  content((10 * sx + 0.1, 50 * sy + 0.06), anchor: "south-west", wl[10分で 50 ℃])
  content((20 * sx + 0.1, 35 * sy + 0.06), anchor: "south-west", wl[20分で 35 ℃])
  content((42 * sx + 0.1, 20 * sy), anchor: "west", lab(size: 8pt)[室温 20 ℃])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：落ちる物の3つの瞬間。抵抗力が速さに比例するときの比（速さが終端速度の 0、0.6、1 倍）で描く
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let g = 1.15
  for (i, (r, name, note)) in ((0.0, [動き始め], [重力だけで加速する]), (0.6, [途中], [加速が弱まる]), (1.0, [十分に時間がたつと], [速さはほぼ一定になる])).enumerate() {
    let X = i * 4.5
    circle((X, 0), radius: 0.17, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    arr((X, -0.2), (X, -0.2 - g), color: c.red, w: 1.3pt)
    content((X + 0.16, -0.2 - g * 0.7), anchor: "west", lab(size: 8pt, fill: c.red)[重力])
    if r > 0 {
      arr((X, 0.2), (X, 0.2 + g * r), color: c.red, w: 1.3pt)
      content((X + 0.16, 0.2 + g * r * 0.7), anchor: "west", lab(size: 8pt, fill: c.red)[抵抗力])
      arr((X - 0.75, 0.35), (X - 0.75, 0.35 - g * r), color: c.orange, w: 1.3pt)
      content((X - 0.92, 0.35 - g * r / 2), anchor: "east", lab(size: 8pt, fill: c.orange)[速度])
    } else {
      content((X - 0.4, 0), anchor: "east", lab(size: 8pt, fill: c.orange)[速度 0])
      content((X + 0.1, 0.35), anchor: "west", lab(size: 8pt, fill: c.red)[抵抗力 0])
    }
    content((X, -1.55), anchor: "north", text(size: 8.5pt, weight: "bold", name))
    content((X, -1.95), anchor: "north", lab(size: 8pt, fill: c.sub)[#note])
  }
})

// 図2.2：終端速度と時間の目安 v_t/g でそろえた速さ。速さに比例 1 − e^(−s)、2乗に比例 tanh s、抵抗なし s
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 2.5)
  xy-axes(x1: 4.2, y1: 1.2, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (), xl: [時間（目安の何倍か）], yl: [速さ])
  line((0, sy), (4.2 * sx, sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), (1.22 * sx, 1.22 * sy), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dotted"))
  fplot(s => 1 - calc.exp(-s), 0, 4.2, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.4pt))
  fplot(s => calc.tanh(s), 0, 4.2, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  let y63 = 1 - calc.exp(-1)
  line((0, y63 * sy), (sx, y63 * sy), (sx, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  circle((sx, y63 * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((-0.1, y63 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[63%])
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[終端速度])
  content((1.25 * sx, 1.2 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[抵抗がないとき])
  line((2.3 * sx, 0.55 * sy), (2.62 * sx, 0.55 * sy), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((2.7 * sx, 0.55 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[速さの2乗に比例])
  line((2.3 * sx, 0.33 * sy), (2.62 * sx, 0.33 * sy), stroke: (paint: c.orange, thickness: 1.4pt))
  content((2.7 * sx, 0.33 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[速さに比例])
})

// 図2.3：つり合いの速さが 0.1 m/s ずつ上がるように押すと、速さは τ = 5 s 遅れて追いかける
#let V23(t) = 0.1 * (t - 5 + 5 * calc.exp(-t / 5))
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.32, 1.35)
  xy-axes(x1: 25, y1: 2.45, sx: sx, sy: sy, xt: (5, 10, 15, 20), yt: (1, 1.5, 2), xl: [$t$（s）], yl: [速さ（m/s）])
  fplot(t => 0.1 * t, 0, 25, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  fplot(V23, 0, 25, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.5pt))
  line((15 * sx, 1.5 * sy), (20 * sx, 1.5 * sy), stroke: (paint: c.ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((20 * sx + 0.16, 1.5 * sy - 0.14), anchor: "north-west", lab(size: 8pt)[約 5 s の遅れ])
  line((0, 1.5 * sy), (15 * sx, 1.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for x in (15, 20) { line((x * sx, 0), (x * sx, 1.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  content((25 * sx + 0.1, 2.5 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[つり合いの速さ])
  content((25 * sx + 0.1, V23(25) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[実際の速さ])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：円の上を回る点（黒）の、x 軸（縦に描く）への影（青）。右は影の位置のグラフ。横は ωt、φ = 0.9
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.2
  let th = 50deg
  let ph = 0.9
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.6pt))
  line((0, -R - 0.3), (0, R + 0.45), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, R + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  let P = (-R * calc.sin(th), R * calc.cos(th))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 1.0pt))
  circle(P, radius: 0.08, fill: c.ink, stroke: none)
  content((P.at(0) / 2 - 0.05, P.at(1) / 2 - 0.05), anchor: "north-east", lab(size: 8pt)[$a$])
  arc((0, 0), start: 90deg, stop: 90deg + th, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.1, 0.42), anchor: "west", box(fill: white, inset: 0.8pt, lab(size: 8pt)[$omega t - phi$]))
  arc((0, 0), start: 160deg, stop: 200deg, radius: R + 0.2, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((-R - 0.32, 0), anchor: "east", lab(size: 8pt)[1秒に\ 角 $omega$ ずつ])
  let ox = 2.9
  let sx = 0.98
  group({
    translate((ox, 0))
    xy-axes(x1: 7.4, y0: -1.15, y1: 1.15, sx: sx, sy: R, xt: (), yt: (), xl: [$t$], yl: [$x$])
    fplot(t => calc.cos(t - ph), 0, 7.4, sx: sx, sy: R, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
    for (y, n) in ((1, [$a$]), (-1, [$-a$])) {
      line((-0.06, y * R), (0.06, y * R), stroke: (paint: c.sub, thickness: 0.5pt))
      content((-0.1, y * R), anchor: "east", lab(size: 8pt, fill: c.sub, n))
    }
    let t1 = ph + 50 * calc.pi / 180
    circle((t1 * sx, calc.cos(50deg) * R), radius: 0.08, fill: c.blue, stroke: none)
    let (p, q) = (ph * sx, (ph + 2 * calc.pi) * sx)
    line((p, 1.12 * R), (q, 1.12 * R), stroke: (paint: c.ink, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content(((p + q) / 2, 1.15 * R), anchor: "south", lab(size: 8pt)[周期 $2 pi \/ omega$])
    line((p, 0), (p, 1.12 * R), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((q, 0), (q, 1.12 * R), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((p, -0.08), anchor: "north", box(fill: white, inset: 0.8pt, lab(size: 8pt, fill: c.sub)[$phi \/ omega$]))
  })
  // 点 → 影 → グラフ
  let y = R * calc.cos(th)
  line(P, (ox + (ph + 50 * calc.pi / 180) * sx, y), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  circle((0, y), radius: 0.08, fill: c.blue, stroke: none)
})

// 図3.2：ぶら下がった振り子（左）と、逆さに立てた振り子（右）。長さ 1 m。力は円に沿った向きの分
#let K32 = calc.sqrt(9.8)
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 1.9
  let th = 24deg
  let F = 0.75
  let ax-st = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  // 左：ぶら下がった振り子
  let O = (0, 1.1)
  line((-0.5, 1.1), (0.5, 1.1), stroke: (paint: c.sub, thickness: 1.2pt))
  line(O, (0, 1.1 - L - 0.25), stroke: ax-st)
  let P = (L * calc.sin(th), 1.1 - L * calc.cos(th))
  line(O, P, stroke: (paint: c.ink, thickness: 1.2pt))
  circle(P, radius: 0.15, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  arr(P, (P.at(0) - F * calc.cos(th), P.at(1) - F * calc.sin(th)), color: c.red, w: 1.4pt)
  content((P.at(0) - F * 0.75, P.at(1) - 0.42), anchor: "north", lab(size: 8pt, fill: c.red)[戻す])
  content((0.12, 1.1 - 0.95), anchor: "north-west", lab(size: 8pt)[$theta$])
  // 左のグラフ
  group({
    translate((2.1, 0))
    let (sx, sy) = (0.78, 0.95)
    xy-axes(x1: 4.1, y0: -1.1, y1: 1.1, sx: sx, sy: sy, xt: (2, 4), yt: (-1, 1), xl: [$t$（s）], yl: [はじめの何倍か], pad: 0.2)
    fplot(t => calc.cos(K32 * t), 0, 4.1, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.3pt))
  })
  // 右：逆さの振り子
  group({
    translate((7.55, 0))
    let O = (0, -0.95)
    line((-0.5, -0.95), (0.5, -0.95), stroke: (paint: c.sub, thickness: 1.2pt))
    line(O, (0, -0.95 + L + 0.25), stroke: ax-st)
    let P = (L * calc.sin(th), -0.95 + L * calc.cos(th))
    line(O, P, stroke: (paint: c.ink, thickness: 1.8pt))
    circle(P, radius: 0.15, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    arr(P, (P.at(0) + F * calc.cos(th), P.at(1) - F * calc.sin(th)), color: c.red, w: 1.4pt)
    content((P.at(0) + 0.5, P.at(1) - 0.42), anchor: "north", lab(size: 8pt, fill: c.red)[押しやる])
    content((0.12, 0.1), anchor: "south-west", lab(size: 8pt)[$theta$])
    group({
      translate((2.45, -0.95))
      let (sx, sy) = (1.75, 0.0195)
      xy-axes(x1: 1.7, y1: 100, sx: sx, sy: sy, xt: (0.5, 1, 1.5), yt: (50, 100), xl: [$t$（s）], yl: [はじめの何倍か], pad: 0.2)
      fplot(t => calc.cosh(K32 * t), 0, 1.7, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
    })
  })
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：位置 e^(−2it)、速度 −2i e^(−2it)、加速度 −4 e^(−2it) の3本の矢印。左 t = 0、右 t = 0.3 s
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.74
  let panel(ox, t, name) = group({
    translate((ox, 0))
    let st = (paint: c.sub, thickness: 0.5pt)
    line((-4.3 * u, 0), (1.75 * u, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -2.3 * u), (0, 2.65 * u), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((1.75 * u, 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[実軸])
    content((0.06, 2.6 * u), anchor: "north-west", lab(size: 8pt, fill: c.sub)[虚軸])
    let al = -W0 * t                       // 位置の矢印の角（rad）
    let tip(len, a) = (len * u * calc.cos(a), len * u * calc.sin(a))
    let p = tip(1, al)
    let v = tip(2, al - calc.pi / 2)
    let a = tip(4, al - calc.pi)
    for (q, col) in ((p, c.blue), (v, c.orange), (a, c.green)) {
      if calc.abs(q.at(1)) > 0.05 {
        line(q, (q.at(0), 0), stroke: (paint: col, thickness: 0.6pt, dash: "dotted"))
        circle((q.at(0), 0), radius: 0.06, fill: col, stroke: none)
      }
    }
    arr((0, 0), a, color: c.green, w: 1.4pt)
    arr((0, 0), v, color: c.orange, w: 1.4pt)
    arr((0, 0), p, color: c.blue, w: 1.6pt)
    content((-4.3 * u, 2.6 * u + 0.15), anchor: "north-west", text(size: 8.5pt, weight: "bold", name))
    if t == 0 {
      content((p.at(0), -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[位置 1])
      content((0.12, v.at(1) * 0.8), anchor: "west", lab(size: 8pt, fill: c.orange)[速度 2])
      content((a.at(0) * 0.6, 0.1), anchor: "south", lab(size: 8pt, fill: c.green)[加速度 4])
    } else {
      content((p.at(0) + 0.08, p.at(1)), anchor: "north-west", lab(size: 8pt, fill: c.blue)[位置])
      content((v.at(0) - 0.1, v.at(1)), anchor: "east", lab(size: 8pt, fill: c.orange)[速度])
      content((a.at(0) * 0.55, a.at(1) * 0.55 + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.green)[加速度])
    }
  })
  panel(0, 0, [$t = 0$])
  panel(7.0, 0.3, [$t = 0.3$~s])
})

// 図4.3：回りながら縮む矢印 e^(λt)、λ = −0.2 − 1.99i（左）と、その影（右）。台車、γ = 0.4 /s
#let W1 = calc.sqrt(W0 * W0 - G0 * G0 / 4)
#let X42(t) = calc.exp(-G0 * t / 2) * calc.cos(W1 * t)
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.42
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-R - 0.2, 0), (R + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -R - 0.1), (0, R + 0.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((R + 0.45, 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[実軸])
  content((0.06, R + 0.25), anchor: "north-west", lab(size: 8pt, fill: c.sub)[虚軸])
  let z(t) = (R * calc.exp(-G0 * t / 2) * calc.cos(W1 * t), -R * calc.exp(-G0 * t / 2) * calc.sin(W1 * t))
  curve(z, 0, 12, n: 300, stroke: (paint: c.sub, thickness: 0.7pt))
  let T = 2 * calc.pi / W1
  for k in (0, 1, 2) { let q = z(k * T); if k == 0 { arr((0, 0), q, color: c.blue, w: 1.5pt) } else { circle(q, radius: 0.05, fill: c.sub, stroke: none) } }
  arr((0, 0), z(0.35), color: c.blue.lighten(25%), w: 1.2pt)
  arr((0, 0), z(0.9), color: c.blue.lighten(45%), w: 1.2pt)
  content((R * 0.62, -R * 0.86), anchor: "north-west", lab(size: 8pt)[時計回りに\ 回りながら縮む])
  group({
    translate((4.0, 0))
    let (sx, sy) = (0.58, R)
    xy-axes(x1: 13, y0: -1.0, y1: 1.05, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$（s）], yl: [$x$（m）], pad: 0.2)
    for s in (1, -1) { fplot(t => s * calc.exp(-G0 * t / 2), 0, 13, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed")) }
    fplot(X42, 0, 13, sx: sx, sy: sy, n: 260, stroke: (paint: c.blue, thickness: 1.4pt))
    for (k, dy, an) in ((5, 0.1, "south"), (10, -0.3, "north")) { line((k * sx, -0.06), (k * sx, 0.06), stroke: st); content((k * sx, dy), anchor: an, box(fill: white, inset: 0.8pt, lab(size: 8pt, fill: c.sub)[$#k$])) }
    for y in (1, -1) { line((-0.06, y * sy), (0.06, y * sy), stroke: st); content((-0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$]) }
    circle((5 * sx, calc.exp(-1) * sy), radius: 0.06, fill: c.ink, stroke: none)
    content((5 * sx + 0.05, calc.exp(-1) * sy + 0.08), anchor: "south-west", lab(size: 8pt)[5 s で約 0.37 倍])
  })
})

// 図4.4：台車（ω0 = 2 rad/s）の抵抗だけを変える。上は λ の場所、下は 1 m のところから静かに離したときの動き
#let X43a(t) = { let g = 1.0; let w = calc.sqrt(4 - g * g / 4); calc.exp(-g * t / 2) * (calc.cos(w * t) + g / (2 * w) * calc.sin(w * t)) }
#let X43b(t) = (1 + 2 * t) * calc.exp(-2 * t)
#let L43p = -5 + calc.sqrt(21)
#let L43m = -5 - calc.sqrt(21)
#let X43c(t) = (L43m * calc.exp(L43p * t) - L43p * calc.exp(L43m * t)) / (L43m - L43p)
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.3
  let cw = 4.9
  let w1 = calc.sqrt(4 - 0.25)
  let cases = (
    ([減衰振動（$gamma = 1$~1/s）], ((-0.5, w1), (-0.5, -w1)), X43a, none),
    ([臨界減衰（$gamma = 4$~1/s）], ((-2, 0),), X43b, [9 cm]),
    ([過減衰（$gamma = 10$~1/s）], ((L43p, 0), (L43m, 0)), X43c, [45 cm]),
  )
  for (i, (name, ls, f, note)) in cases.enumerate() {
    let ox = i * cw
    let st = (paint: c.sub, thickness: 0.5pt)
    content((ox + 1.7, 4.15), anchor: "south", text(size: 8.5pt, weight: "bold", name))
    // 上：複素平面（原点は右寄り）
    let o = (ox + 3.2, 3.05)
    line((o.at(0) - 10.4 * u, o.at(1)), (o.at(0) + 1.5 * u, o.at(1)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    line((o.at(0), o.at(1) - 2.7 * u), (o.at(0), o.at(1) + 3.2 * u), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    for l in ls { circle((o.at(0) + l.at(0) * u, o.at(1) + l.at(1) * u), radius: 0.09, fill: c.ink, stroke: none) }
    if i == 0 { content((o.at(0) - 10.4 * u, o.at(1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$lambda$ の場所]) }
    if i == 1 { content((o.at(0) - 2 * u, o.at(1) + 0.14), anchor: "south", lab(size: 8pt)[重なる]) }
    // 下：動き
    group({
      translate((ox + 0.35, 0))
      let (sx, sy) = (0.66, 1.45)
      xy-axes(x1: 5, y0: -0.45, y1: 1.05, sx: sx, sy: sy, xt: (), yt: (1,), xl: [$t$（s）], yl: [$x$（m）], pad: 0.15)
      for k in (2, 4) { line((k * sx, -0.06), (k * sx, 0.06), stroke: st); content((k * sx, -0.12), anchor: "north", box(fill: if i == 0 { none } else { white }, lab(size: 8pt, fill: c.sub)[$#k$])) }
      fplot(f, 0, 5, sx: sx, sy: sy, n: 150, stroke: (paint: c.blue, thickness: 1.4pt))
      if note != none {
        circle((2 * sx, f(2) * sy), radius: 0.06, fill: c.blue, stroke: none)
        content((2 * sx + 0.08, f(2) * sy + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.blue)[2 s 後 #note])
      }
    })
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：力 cos θ と速度、かけた仕事率。左は位相がそろう（ω = ω0）、右は 90° ずれる（とてもゆっくり押す）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.46
  let xe = 4 * calc.pi
  let panel(ox, fv, fp, name, note) = group({
    translate((ox, 0))
    let st = (paint: c.sub, thickness: 0.5pt)
    content((0, 3.35), anchor: "south-west", text(size: 8.5pt, weight: "bold", name))
    // 上：力と速度
    let (y0, A) = (2.35, 0.8)
    line((0, y0), (xe * sx + 0.3, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    curve(t => (t * sx, y0 + A * calc.cos(t)), 0, xe, n: 160, stroke: (paint: c.red, thickness: 1.3pt))
    curve(t => (t * sx, y0 + A * fv(t)), 0, xe, n: 160, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
    // 下：仕事率
    let (y1, B) = (0.35, 1.1)
    for k in range(8) {
      let (a, b) = (calc.pi / 2 * k, calc.pi / 2 * (k + 1))
      let pts = range(31).map(i => { let t = a + (b - a) * i / 30; (t * sx, y1 + B * fp(t)) })
      line((a * sx, y1), ..pts, (b * sx, y1), close: true, stroke: none, fill: if fp((a + b) / 2) >= 0 { c.purple.lighten(65%) } else { c.line })
    }
    curve(t => (t * sx, y1 + B * fp(t)), 0, xe, n: 200, stroke: (paint: c.purple, thickness: 1.2pt))
    line((0, y1), (xe * sx + 0.3, y1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.35))
    content((xe * sx + 0.3, y1 - 0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$t$])
    content((0, -0.38), anchor: "north-west", lab(size: 8pt, fill: c.purple, note))
  })
  panel(0, t => 0.62 * calc.cos(t), t => 0.62 * calc.pow(calc.cos(t), 2), [力と速度の位相がそろう], [仕事率は常に0以上。エネルギーが増える])
  panel(7.3, t => -0.62 * calc.sin(t), t => -0.62 * calc.cos(t) * calc.sin(t), [力と速度の位相が 90° ずれる], [与える分と受け取る分の面積が等しい])
  content((-0.12, 2.35 + 0.72), anchor: "east", lab(size: 8pt, fill: c.red)[力])
  content((-0.12, 2.35 + 0.36), anchor: "east", lab(size: 8pt, fill: c.orange)[速度])
  content((-0.12, 0.7), anchor: "east", lab(size: 8pt, fill: c.purple)[仕事率])
})

// 図5.2：台車（ω0 = 2 rad/s、押す力 0.8 N、質量で割って f0 = 0.4 m/s²）の振れ幅（左、cm）と、力からの遅れ（右、度）
#let amp(w, g) = 40 / calc.sqrt(calc.pow(4 - w * w, 2) + g * g * w * w)
#let lag(w, g) = { let a = calc.atan2(4 - w * w, g * w); a / 1deg }
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.25, 0.056)
  xy-axes(x1: 4.3, y1: 54, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (10, 20, 50), xl: [], yl: [振れ幅（cm）], pad: 0.2)
  content((4.3 * sx + 0.2, -0.45), anchor: "north-east", lab(size: 8pt, fill: c.sub)[押す角振動数 $omega$（rad/s）])
  fplot(w => amp(w, 0.4), 0, 4.3, sx: sx, sy: sy, n: 260, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(w => amp(w, 1.0), 0, 4.3, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  for (y, g, d) in ((46, [$gamma = 0.4$~1/s], none), (38, [$gamma = 1$~1/s], "dashed")) {
    line((2.75 * sx, y * sy), (3.1 * sx, y * sy), stroke: if d == none { (paint: c.blue, thickness: 1.4pt) } else { (paint: c.blue, thickness: 1.2pt, dash: d) })
    content((3.17 * sx, y * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[#g])
  }
  group({
    translate((7.6, 0))
    let sy2 = 0.0168
    xy-axes(x1: 4.3, y1: 180, sx: sx, sy: sy2, xt: (1, 2, 3, 4), yt: (90, 180), xl: [], yl: [力からの遅れ（度）], pad: 0.2)
    content((4.3 * sx + 0.2, -0.45), anchor: "north-east", lab(size: 8pt, fill: c.sub)[押す角振動数 $omega$（rad/s）])
    line((0, 90 * sy2), (2 * sx, 90 * sy2), (2 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    fplot(w => lag(w, 0.4), 0.001, 4.3, sx: sx, sy: sy2, n: 260, stroke: (paint: c.blue, thickness: 1.4pt))
    fplot(w => lag(w, 1.0), 0.001, 4.3, sx: sx, sy: sy2, n: 200, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
    circle((2 * sx, 90 * sy2), radius: 0.06, fill: c.ink, stroke: none)
  })
})

// 図5.3：左は仕事率の平均の山（最大を1とする）。半分の高さの幅がちょうど γ。右は押すのをやめたあとのエネルギー e^(−γt)
#let P53(w) = (G0 * G0 * w * w) / (calc.pow(4 - w * w, 2) + G0 * G0 * w * w)
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 2.6)
  xy-axes(x1: 4, y1: 1.08, sx: sx, sy: sy, xt: (1, 2, 3), yt: (0.5, 1), xl: [], yl: [仕事率の平均], pad: 0.2)
  content((4 * sx + 0.2, -0.45), anchor: "north-east", lab(size: 8pt, fill: c.sub)[押す角振動数 $omega$（rad/s）])
  fplot(P53, 0.001, 4, sx: sx, sy: sy, n: 320, stroke: (paint: c.purple, thickness: 1.4pt))
  let m = calc.sqrt(4 + G0 * G0 / 4)
  let (wm, wp) = (m - G0 / 2, m + G0 / 2)
  line((0, 0.5 * sy), (wm * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((wm * sx, 0.5 * sy), (wp * sx, 0.5 * sy), stroke: (paint: c.ink, thickness: 1.2pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((wp * sx + 0.12, 0.5 * sy), anchor: "west", text(size: 8.5pt, weight: "bold")[幅 $gamma = 0.4$~rad/s])
  group({
    translate((7.4, 0))
    let sx2 = 0.55
    xy-axes(x1: 10, y1: 1.08, sx: sx2, sy: sy, xt: (5, 10), yt: (1,), xl: [], yl: [エネルギー], pad: 0.2)
    content((10 * sx2 + 0.2, -0.45), anchor: "north-east", lab(size: 8pt, fill: c.sub)[押すのをやめてからの時間（s）])
    fplot(t => calc.exp(-G0 * t), 0, 10, sx: sx2, sy: sy, stroke: (paint: c.purple, thickness: 1.4pt))
    let y = calc.exp(-1)
    line((2.5 * sx2, 0), (2.5 * sx2, y * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((0, y * sy), (2.5 * sx2, y * sy), stroke: (paint: c.ink, thickness: 1.2pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
    content((2.5 * sx2 + 0.12, y * sy + 0.1), anchor: "south-west", text(size: 8.5pt, weight: "bold")[$1 \/ gamma = 2.5$~s で約 0.37 倍])
  })
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：3つの谷と、底に重ねた放物線。振り子 1 − cos θ、2つの原子 r^(−12) − 2 r^(−6)、水に浮かぶ板 ξ²/2
#let U61b(r) = calc.pow(r, -12) - 2 * calc.pow(r, -6)
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.35)
  let us = (paint: c.purple, thickness: 1.5pt)
  let ps = (paint: c.ink, thickness: 1.1pt, dash: "dashed")
  let head(x, name) = content((x, 2.85), anchor: "south", text(size: 8.5pt, weight: "bold", name))
  // 振り子（θ = −1.6 から 4.0）
  group({
    let (sx, sy) = (0.78, 1.15)
    head(0.9, [振り子])
    line((-1.6 * sx, 0), (4.2 * sx, 0), stroke: st, mark: mk)
    content((4.2 * sx, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[振れ角])
    fplot(x => 1 - calc.cos(x), -1.6, 4.0, sx: sx, sy: sy, stroke: us)
    fplot(x => x * x / 2, -1.75, 1.95, sx: sx, sy: sy, stroke: ps)
    circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
    content((0, -0.12), anchor: "north", lab(size: 8pt)[谷（真下）])
    circle((calc.pi * sx, 2 * sy), radius: 0.07, fill: c.ink, stroke: none)
    content((calc.pi * sx, 2 * sy + 0.1), anchor: "south", lab(size: 8pt)[山（真上）])
  })
  // 2つの原子（r = 0.885 から 1.85。r0 を1、谷の深さを1とする）
  group({
    translate((4.55, 0))
    let (sx, sy) = (3.7, 1.55)
    let x(r) = (r - 0.85) * sx
    head(1.9, [2つの原子])
    line((0, 0), (3.95, 0), stroke: st, mark: mk)
    content((3.95, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[原子の間隔])
    curve(r => (x(r), (U61b(r) + 1) * sy + 0.0), 0.875, 1.85, n: 160, stroke: us)
    curve(r => (x(r), 36 * calc.pow(r - 1, 2) * sy), 0.79 + 0.06, 1.2, n: 60, stroke: ps)
    circle((x(1), 0), radius: 0.07, fill: c.ink, stroke: none)
    content((x(1), -0.12), anchor: "north", lab(size: 8pt)[谷])
  })
  // 水に浮かぶ板（つり合いからのずれ）
  group({
    translate((11.2, 0))
    let (sx, sy) = (0.85, 1.0)
    head(0, [水に浮かぶ板])
    line((-1.75, 0), (1.95, 0), stroke: st, mark: mk)
    content((1.95, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[沈み])
    fplot(x => x * x / 2, -2.0, 2.0, sx: sx, sy: sy, stroke: us)
    fplot(x => x * x / 2, -2.0, 2.0, sx: sx, sy: sy, stroke: (paint: white, thickness: 0.6pt, dash: "dashed"))
    circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
    content((0, -0.12), anchor: "north", lab(size: 8pt)[谷])
  })
})

// 区間の左端で加速度を更新する。表の最後の列も丸めずに計算する。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (i, pair) in (([時刻（s）], c.ink), ([位置（m）], c.blue), ([速度（m/s）], c.orange)).enumerate() {
    content((-0.75, -0.72*i), anchor: "east", lab(fill: pair.at(1), pair.at(0)))
  }
  let (x, v, h) = (1.0, 0.0, 0.1)
  for j in range(3) {
    let u = 3.7 * j
    if j < 2 { arr((u+0.8, 0), (u+2.9, 0), color: c.sub) }
    content((u, 0), lab(str(j*h)))
    content((u, -0.72), lab(fill: c.blue, str(calc.round(x, digits: 4))))
    content((u, -1.44), lab(fill: c.orange, str(calc.round(v, digits: 3)).replace("-", "−")))
    let a = -4*x
    x += v*h + a*h*h/2
    v += a*h
  }
})

// 直角にずれた2つの複素振幅を同じ角だけ回す。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (u, angle, name) in ((0, 0deg, [初め]), (6, -90deg, [周期の4分の1の後])) {
    let p(x, y) = (u + 0.55*(x*calc.cos(angle) - y*calc.sin(angle)),
                    0.55*(x*calc.sin(angle) + y*calc.cos(angle)))
    let o = p(0, 0)
    let a = p(3, 0)
    let b = p(3, 4)
    let dy = if u == 0 { 0 } else { 1.65 }
    translate((0, dy))
    arr(o, a, color: c.sub, w: 1pt)
    arr(a, b, color: c.sub, w: 1pt)
    arr(o, b, color: c.blue, w: 1.5pt)
    content(p(1.5, -0.55), lab[$3$])
    content(p(3.55, 2), lab[$4$])
    content(p(1.0, 2.4), lab(fill: c.blue)[$5$])
    content((u + 0.95, 2.76 - dy), lab(name))
  }
})

// 平衡点近くの U と力。同じ横軸の上に力を示す。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (u, s, name) in ((0, 1, [谷底　安定]), (6.1, -1, [山頂　不安定])) {
    content((u, 2.5), lab(name))
    let y(x) = 1.27 + s*(0.4*x*x - 0.65)
    curve(x => (u+x, y(x)), -1.8, 1.8, stroke: 1.3pt + c.purple)
    line((u, 0), (u, y(0)), stroke: (dash: "dashed", thickness: 0.6pt, paint: c.sub))
    circle((u, y(0)), radius: 0.065, fill: c.purple, stroke: none)
    for x in (-1.15, 1.15) {
      line((u+x, 0), (u+x, y(x)), stroke: 0.5pt + c.sub)
      circle((u+x, y(x)), radius: 0.06, fill: c.purple, stroke: none)
      arr((u+x, 0), (u+x - 0.8*s*x, 0), color: c.red, w: 1.4pt)
    }
    content((u, -0.37), lab[平衡点])
  }
})
