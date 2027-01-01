// 読み物 第32巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r32.py で確かめる。
// 色の意味（章をまたいで変えない）：高温と受け取る熱＝赤、低温と捨てる熱＝青、仕事＝緑、
// 状態だけで決まる量（内部エネルギー・エントロピー・温度）＝紫、断熱の線＝黒。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── くり返し使う小さな部品 ─────────────────────────────
// 熱源（横長の箱）。hot: true なら赤、false なら青
#let source(x0, x1, y0, h, body, hot: true) = {
  import cetz.draw: *
  let (col, fc) = if hot { (c.red, c.red-l) } else { (c.blue, c.blue-l) }
  rect((x0, y0), (x1, y0 + h), fill: fc, stroke: (paint: col, thickness: 0.9pt), radius: 1.5pt)
  content(((x0 + x1) / 2, y0 + h / 2), lab(size: 8.5pt)[#body])
}
// 機械（丸）
#let engine(p, body, r: 0.46) = {
  import cetz.draw: *
  circle(p, radius: r, stroke: (paint: c.ink, thickness: 0.9pt), fill: white)
  content(p, lab(size: 8.5pt)[#body])
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.5
  let (x1, x2, x3) = (1.9, 6.6, 11.8)
  let (w1, w2, w3) = (1.9, 1.52, 1.6)
  let (y1, y2, y3) = (3.86, 2.08, 0.3)
  // state: true は「状態だけで決まる量」（紫の箱）
  let node(x, y, w, body, sub: none, state: false) = {
    let (col, fc) = if state { (c.purple, c.purple-l) } else { (c.ink, c.gray-l) }
    rect((x - w, y - hh), (x + w, y + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    if sub == none {
      content((x, y), text(size: 9.5pt, weight: "bold", fill: col, body))
    } else {
      content((x, y + 0.2), text(size: 9.5pt, weight: "bold", fill: col, body))
      content((x, y - 0.21), text(size: 8pt, fill: c.ink, sub))
    }
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let xa = -0.45
  let ya = y3 - hh - 0.55
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round", join: "round")
    line((x1 + w1, y1), (x3 - w3, y1), stroke: rt)                         // 第1章
    line((x1, y2 - hh), (x1, y3 + hh), stroke: rt)                         // 第2章
    line((x1 + w1, y2), (x2 - w2, y2), stroke: rt)                         // 第3章
    line((x2 + w2, y2), (x3 - w3, y2), stroke: rt)                         // 第3章
    line((x3, y2 + hh), (x3, y1 - hh), stroke: rt)                         // 第4章
    line((x3, y2 - hh), (x3, y3 + hh), stroke: rt)                         // 第5章
    line((x1 + w1, y3), (x2 - w2, y3), stroke: rt)                         // 第6章
    line((x3 - w3, y3), (x2 + w2, y3), stroke: rt)                         // 第6章
    line((x3, y3 - hh), (x3, ya), (xa, ya), (xa, y1), (x1 - w1, y1), stroke: rt) // 第5・6章
  }
  node(x1, y1, w1, [熱平衡], sub: [触れ合わせても変わらない])
  node(x3, y1, w3, [温度 $T$], state: true)
  node(x1, y2, w1, [熱 $Q$・仕事 $W$], sub: [道で変わる])
  node(x2, y2, w2, [くり返す機械], sub: [カルノーサイクル])
  node(x3, y2, w3, [第二法則], sub: [捨てる熱が要る])
  node(x1, y3, w1, [内部エネルギー $U$], state: true)
  node(x2, y3, w2, [$dif U = T dif S - P dif V$], state: true)
  node(x3, y3, w3, [エントロピー $S$], state: true)
  let g = 0.06
  line((x1 + w1 + g, y1), (x3 - w3 - g, y1), stroke: st, mark: mk)
  content((x2, y1 + 0.12), anchor: "south", lab(size: 8.5pt)[第0法則と、うすい気体])
  line((x1, y2 - hh - g), (x1, y3 + hh + g), stroke: st, mark: mk)
  content((x1 + 0.3, (y2 + y3) / 2), anchor: "west", lab(size: 8.5pt)[第一法則：足す])
  line((x1 + w1 + g, y2), (x2 - w2 - g, y2), stroke: st, mark: mk)
  content(((x1 + w1 + x2 - w2) / 2, y2 + 0.22), anchor: "south", lab(size: 8.5pt)[1周する])
  line((x2 + w2 + g, y2), (x3 - w3 - g, y2), stroke: st, mark: mk)
  content(((x2 + w2 + x3 - w3) / 2, y2 + 0.22), anchor: "south", lab(size: 8.5pt)[0にできる？])
  line((x3, y2 + hh + g), (x3, y1 - hh - g), stroke: st, mark: mk)
  content((x3 - 0.3, (y1 + y2) / 2), anchor: "east", lab(size: 8.5pt)[物質によらない目盛り])
  line((x3, y2 - hh - g), (x3, y3 + hh + g), stroke: st, mark: mk)
  content((x3 - 0.3, (y2 + y3) / 2), anchor: "east", lab(size: 8.5pt)[熱 $div$ 温度を足す])
  line((x1 + w1 + g, y3), (x2 - w2 - g, y3), stroke: st, mark: mk)
  line((x3 - w3 - g, y3), (x2 + w2 + g, y3), stroke: st, mark: mk)
  line((x3, y3 - hh - g), (x3, ya), (xa, ya), (xa, y1), (x1 - w1 - g, y1), stroke: st, mark: mk)
  content((x2, ya + 0.1), anchor: "south", lab(size: 8.5pt)[増えられなくなったら、止まる])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((4.35, 3.86), 1)
    tag((1.9, 1.19), 2)
    tag((4.44, 2.08), 3)
    tag((11.8, 2.95), 4)
    tag((11.8, 1.2), 5)
    tag((4.44, 0.3), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：第0法則。スープと温度計、湯と温度計が熱平衡なら、スープと湯も熱平衡（本編 図1.1 (b) と同じ配置）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, body) = {
    rect((p.at(0) - w, p.at(1) - 0.38), (p.at(0) + w, p.at(1) + 0.38), stroke: (paint: c.ink, thickness: 0.9pt), fill: c.gray-l, radius: 2pt)
    content(p, lab(size: 9pt)[#body])
  }
  node((1.2, 1.9), 1.2, [A　スープ])
  node((7.4, 1.9), 1.2, [B　ふろの湯])
  node((4.3, 0), 1.2, [C　温度計])
  line((1.7, 1.46), (3.3, 0.44), stroke: (paint: c.ink, thickness: 1.2pt))
  line((6.9, 1.46), (5.3, 0.44), stroke: (paint: c.ink, thickness: 1.2pt))
  line((2.5, 1.9), (6.1, 1.9), stroke: (paint: c.purple, thickness: 1.3pt, dash: "dashed"))
  content((2.2, 0.82), anchor: "east", lab(size: 8.5pt)[熱平衡（確かめた）])
  content((6.4, 0.82), anchor: "west", lab(size: 8.5pt)[熱平衡（確かめた）])
  content((4.3, 2.02), anchor: "south", lab(size: 8.5pt, fill: c.purple)[それなら、ここも熱平衡])
})

// 図1.2：1 mol の理想気体の等温線 P = RT/V（300、500、800 K）。横軸 V（10⁻³ m³）、縦軸 P（10⁵ Pa）
// X と Y は 500 K の線の上（V = 10、25）
#let P12(T, v) = 8.314 * T / (v * 1e-3) / 1e5
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.19, 0.55)
  xy-axes(x1: 42, y1: 6, sx: sx, sy: sy, xt: (10, 20, 30, 40), yt: (2, 4, 6), xl: [体積 $V$（$10^(-3) space "m"^3$）], yl: [圧力 $P$（$10^5$~Pa）])
  for (T, col, d) in ((300, c.blue, none), (500, c.ink, "dashed"), (800, c.red, none)) {
    let s = if d == none { (paint: col, thickness: 1.3pt) } else { (paint: col, thickness: 1.1pt, dash: d) }
    fplot(v => P12(T, v), P12(T, 6.2), 41, sx: sx, sy: sy, n: 120, stroke: s)
  }
  content((17 * sx, P12(800, 17) * sy + 0.12), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[800 K])
  content((34 * sx, 1.61 * sy), lab(size: 8.5pt)[500 K])
  content((9 * sx, P12(300, 9) * sy - 0.1), anchor: "north-east", lab(size: 8.5pt, fill: c.blue)[300 K])
  for (v, name) in ((10, [X]), (25, [Y])) {
    circle((v * sx, P12(500, v) * sy), radius: 0.075, fill: c.ink, stroke: none)
    content((v * sx + 0.08, P12(500, v) * sy + 0.06), anchor: "south-west", lab(size: 9pt)[#name])
  }
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：2つの入り口。羽根車の仕事 3.9 kJ でも、火の熱 3.9 kJ でも、水の内部エネルギーは同じだけ増える
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 容器と水の内部エネルギー
  let (xa, xb) = (4.6, 7.9)
  rect((xa, 0), (xb, 1.35), stroke: none, fill: c.purple-l)
  rect((xa, 1.35), (xb, 1.95), stroke: none, fill: c.purple.transparentize(65%))
  line((xa, 2.6), (xa, 0), (xb, 0), (xb, 2.6), stroke: (paint: c.ink, thickness: 1.6pt))
  line((xa, 1.35), (xb, 1.35), stroke: (paint: c.purple, thickness: 0.7pt, dash: "dashed"))
  content(((xa + xb) / 2, 0.68), lab(size: 8.5pt, fill: c.purple)[水 1.0 kg の\ 内部エネルギー])
  content(((xa + xb) / 2, 1.65), lab(size: 8.5pt, fill: c.purple)[$+3.9$~kJ（0.93 K）])
  // 左：羽根車とおもり
  line((0.25, 2.55), (2.0, 2.55), stroke: (paint: c.sub, thickness: 0.7pt))
  line((0.6, 2.55), (0.6, 1.35), stroke: (paint: c.sub, thickness: 0.7pt))
  rect((0.12, 0.75), (1.08, 1.35), fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.9pt))
  content((0.6, 1.05), lab(size: 8pt)[10 kg])
  line((0.6, 0.65), (0.6, 0.1), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.75, 0.32), anchor: "west", lab(size: 8pt, fill: c.sub)[2.0 m を20回])
  circle((2.0, 1.95), radius: 0.6, stroke: (paint: c.sub, thickness: 0.6pt), fill: white)
  for k in range(3) {
    let a = 20deg + k * 60deg
    line((2.0 - 0.52 * calc.cos(a), 1.95 - 0.52 * calc.sin(a)), (2.0 + 0.52 * calc.cos(a), 1.95 + 0.52 * calc.sin(a)), stroke: (paint: c.ink, thickness: 1.6pt))
  }
  content((2.42, 1.25), anchor: "north", lab(size: 8.5pt)[羽根車（水の中）])
  arr((2.75, 1.95), (4.45, 1.95), color: c.green, w: 1.8pt, s: 0.7)
  content((3.55, 2.1), anchor: "south", lab(size: 8.5pt, fill: c.green)[仕事 3.9 kJ])
  // 右：火（外の炎と、中の炎）
  let fx = 10.7
  let flame(s, y0, fc) = merge-path(fill: fc, stroke: (paint: c.red, thickness: 0.9pt), close: true, {
    bezier((fx, y0), (fx + 0.12 * s, y0 + 1.4 * s), (fx - 1.05 * s, y0 + 0.05 * s), (fx - 0.1 * s, y0 + 0.75 * s))
    bezier((fx + 0.12 * s, y0 + 1.4 * s), (fx, y0), (fx + 0.2 * s, y0 + 0.85 * s), (fx + 1.0 * s, y0 + 0.2 * s))
  })
  flame(0.92, 1.3, c.red-l)
  flame(0.48, 1.34, c.red.transparentize(60%))
  content((fx, 1.2), anchor: "north", lab(size: 8.5pt)[火])
  arr((9.85, 1.95), (8.05, 1.95), color: c.red, w: 1.8pt, s: 0.7)
  content((8.95, 2.1), anchor: "south", lab(size: 8.5pt, fill: c.red)[熱 3.9 kJ])
  content((3.55, 1.72), anchor: "north", lab(size: 8.5pt)[入り口1])
  content((8.95, 1.72), anchor: "north", lab(size: 8.5pt)[入り口2])
})

// 図2.2：P–V 図の2つの道（本編 図3.2 と同じ状態）。A(10, 2.0)、C(20, 2.0)、D(10, 1.0)、B(20, 1.0)
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.28, 1.45)
  let P(v, p) = (v * sx, p * sy)
  rect(P(10, 0), P(20, 1.0), stroke: none, fill: c.green-l)
  rect(P(10, 1.0), P(20, 2.0), stroke: none, fill: c.green.transparentize(72%))
  xy-axes(x1: 24, y1: 2.35, sx: sx, sy: sy, xt: (10, 20), yt: (1, 2), xl: [体積 $V$（L）], yl: [圧力 $P$（$10^5$~Pa）])
  let mk = (end: "stealth", fill: c.ink, scale: 0.6)
  line(P(10, 2.0), P(20, 2.0), stroke: (paint: c.ink, thickness: 1.5pt), mark: mk)
  line(P(20, 2.0), P(20, 1.06), stroke: (paint: c.ink, thickness: 1.5pt), mark: mk)
  line(P(10, 2.0), P(10, 1.04), stroke: (paint: c.ink, thickness: 1.5pt, dash: "dashed"), mark: mk)
  line(P(10, 1.0), P(19.7, 1.0), stroke: (paint: c.ink, thickness: 1.5pt, dash: "dashed"), mark: mk)
  for (v, p, name, anc) in ((10, 2.0, [A], "south-east"), (20, 1.0, [B], "north-west")) {
    circle(P(v, p), radius: 0.075, fill: c.ink, stroke: none)
    content(P(v, p), anchor: anc, padding: 0.08, lab(size: 9.5pt)[#name])
  }
  content(P(15, 2.0), anchor: "south", padding: 0.1, lab(size: 8.5pt)[道1（実線）])
  content(P(15, 1.02), anchor: "south", padding: 0.08, lab(size: 8.5pt)[道2（破線）])
  content(P(15, 0.5), lab(size: 8.5pt, fill: c.green)[1.0 kJ])
  content(P(15, 1.6), lab(size: 8.5pt, fill: c.green)[1.0 kJ])
  // 右に、2つの道の仕事
  content(P(27.5, 1.75), anchor: "west", lab(size: 8.5pt)[道1が外にする仕事：])
  content(P(27.5, 1.52), anchor: "west", lab(size: 8.5pt, fill: c.green)[上と下の面積で 2.0 kJ])
  content(P(27.5, 1.1), anchor: "west", lab(size: 8.5pt)[道2が外にする仕事：])
  content(P(27.5, 0.87), anchor: "west", lab(size: 8.5pt, fill: c.green)[下の面積だけで 1.0 kJ])
})

// 図2.4：同じ点（300 K）から押し縮める。温度一定 P/P₀ = V₀/V（青）と、断熱 P/P₀ = (V₀/V)^1.4（黒）
// 体積が半分のとき、圧力は 2 倍と 2.64 倍、温度は 300 K と 396 K
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (4.3, 0.7)
  xy-axes(x1: 1.75, y1: 4.4, sx: sx, sy: sy, xt: (0.5, 1, 1.5), yt: (1, 2, 3, 4), xl: [体積 $V \/ V_0$], yl: [圧力 $P \/ P_0$])
  line((0.5 * sx, 0), (0.5 * sx, 2.639 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(v => 1 / v, 0.232, 1.7, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(v => calc.pow(v, -1.4), 0.352, 1.7, sx: sx, sy: sy, n: 120, stroke: (paint: c.ink, thickness: 1.4pt))
  circle((1 * sx, 1 * sy), radius: 0.075, fill: c.ink, stroke: none)
  content((1 * sx + 0.08, 1 * sy + 0.08), anchor: "south-west", lab(size: 8.5pt)[はじめ 300 K])
  circle((0.5 * sx, 2 * sy), radius: 0.075, fill: c.blue, stroke: none)
  content((0.5 * sx - 0.12, 2 * sy - 0.08), anchor: "north-east", lab(size: 8.5pt, fill: c.blue)[300 K のまま])
  circle((0.5 * sx, calc.pow(2, 1.4) * sy), radius: 0.075, fill: c.red, stroke: none)
  content((0.5 * sx + 0.14, calc.pow(2, 1.4) * sy + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[396 K に上がる])
  let lx = 4.9
  line((lx, 2.75), (lx + 0.55, 2.75), stroke: (paint: c.ink, thickness: 1.4pt))
  content((lx + 0.68, 2.75), anchor: "west", lab(size: 8.5pt)[熱の出入りなし（断熱）])
  line((lx, 2.3), (lx + 0.55, 2.3), stroke: (paint: c.blue, thickness: 1.4pt))
  content((lx + 0.68, 2.3), anchor: "west", lab(size: 8.5pt, fill: c.blue)[温度を一定に保つ])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：ふくらんだ気体を、同じ温度で押し戻すか、冷やして押し戻すか。返す仕事が違う
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, title, temp, hot, inward, q, result) = {
    // inward: true なら熱が気体に入り、ピストンは外へ。false なら熱が出て、ピストンは中へ
    content((ox + 2.0, 4.05), lab(size: 8.5pt)[#strong(title)])
    let (col, fc) = if hot { (c.red, c.red-l) } else { (c.blue, c.blue-l) }
    // 気体と筒
    rect((ox + 0.1, 2.0), (ox + 2.1, 3.25), stroke: none, fill: fc)
    line((ox + 3.0, 3.25), (ox + 0.1, 3.25), (ox + 0.1, 2.0), (ox + 3.0, 2.0), stroke: (paint: c.ink, thickness: 1.3pt))
    rect((ox + 2.1, 2.03), (ox + 2.3, 3.22), stroke: (paint: c.ink, thickness: 0.8pt), fill: c.gray-l)
    content((ox + 1.05, 2.62), lab(size: 8.5pt, fill: col)[#temp])
    // 仕事
    if inward { arr((ox + 2.35, 2.62), (ox + 3.4, 2.62), color: c.green, w: 1.6pt, s: 0.65) } else { arr((ox + 3.4, 2.62), (ox + 2.38, 2.62), color: c.green, w: 1.6pt, s: 0.65) }
    content((ox + 2.95, 2.78), anchor: "south", lab(size: 8pt, fill: c.green)[#q])
    // 熱源と熱
    rect((ox + 0.1, 0.35), (ox + 2.1, 0.9), stroke: (paint: col, thickness: 0.9pt), fill: fc, radius: 1.5pt)
    content((ox + 1.1, 0.62), lab(size: 8.5pt)[#temp の熱源])
    if inward { arr((ox + 1.1, 0.95), (ox + 1.1, 1.95), color: col, w: 1.6pt, s: 0.65) } else { arr((ox + 1.1, 1.95), (ox + 1.1, 0.95), color: col, w: 1.6pt, s: 0.65) }
    content((ox + 1.25, 1.45), anchor: "west", lab(size: 8pt, fill: col)[熱 #q])
    content((ox + 2.0, -0.05), lab(size: 8.5pt)[#result])
  }
  panel(0, [ふくらむ], [800 K], true, true, [1000 J], [仕事を 1000 J もらう])
  panel(4.7, [熱いまま押し戻す], [800 K], true, false, [1000 J], [全部返して、残りは0])
  panel(9.4, [冷やしてから押し戻す], [300 K], false, false, [375 J], [625 J が手もとに残る])
  line((4.4, 0.1), (4.4, 4.0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  line((9.1, 0.1), (9.1, 4.0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
})

// 図3.2：理想気体（γ = 5/3、nR = 1 の単位）のカルノーサイクル。T_H = 800、T_L = 300（300 K を 1 とする目盛り）
// ふくらむ倍率は 2。V：1 → 2（①）→ 8.71（②）→ 4.35（③）→ 1（④）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.12, 1.62)
  let (TH, TL) = (8 / 3, 1.0)
  let r = calc.pow(TH / TL, 1.5)
  let (VA, VB) = (1.0, 2.0)
  let (VC, VD) = (VB * r, VA * r)
  let up(v) = TH / v
  let lo(v) = TL / v
  let adB(v) = TH * calc.pow(VB, 2 / 3) / calc.pow(v, 5 / 3)
  let adA(v) = TL * calc.pow(VD, 2 / 3) / calc.pow(v, 5 / 3)
  let pts = ()
  for i in range(41) { let v = VA + (VB - VA) * i / 40; pts.push((v * sx, up(v) * sy)) }
  for i in range(61) { let v = VB + (VC - VB) * i / 60; pts.push((v * sx, adB(v) * sy)) }
  for i in range(41) { let v = VC - (VC - VD) * i / 40; pts.push((v * sx, lo(v) * sy)) }
  for i in range(61) { let v = VD - (VD - VA) * i / 60; pts.push((v * sx, adA(v) * sy)) }
  line(..pts, close: true, stroke: none, fill: c.green.transparentize(80%))
  xy-axes(x1: 9.3, y1: 2.85, sx: sx, sy: sy, xl: [体積 $V$], yl: [圧力 $P$])
  fplot(up, VA, VB, sx: sx, sy: sy, stroke: 1.6pt + c.red)
  fplot(adB, VB, VC, sx: sx, sy: sy, stroke: 1.6pt + c.ink)
  fplot(lo, VD, VC, sx: sx, sy: sy, stroke: 1.6pt + c.blue)
  fplot(adA, VA, VD, sx: sx, sy: sy, stroke: 1.6pt + c.ink)
  let mk(v1, v2, f, col) = line((v1 * sx, f(v1) * sy), (v2 * sx, f(v2) * sy), stroke: 1.6pt + col, mark: (end: ">", fill: col, scale: 0.7))
  mk(1.4, 1.46, up, c.red)
  mk(3.5, 3.62, adB, c.ink)
  mk(6.6, 6.4, lo, c.blue)
  mk(1.72, 1.66, adA, c.ink)
  for (v, p) in ((VA, up(VA)), (VB, up(VB)), (VC, lo(VC)), (VD, lo(VD))) {
    circle((v * sx, p * sy), radius: 0.065, fill: c.ink, stroke: none)
  }
  content((1.42 * sx + 0.14, up(1.42) * sy + 0.08), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[① 800 K でふくらむ：熱 1000 J を受け取る])
  content((3.4 * sx + 0.1, adB(3.4) * sy + 0.12), anchor: "south-west", lab(size: 8.5pt)[② 断熱でふくらみ、300 K まで冷える])
  content((6.5 * sx, -0.14), anchor: "north", lab(size: 8.5pt, fill: c.blue)[③ 300 K で縮む：熱 375 J を捨てる])
  content((1.35 * sx, 0.42 * sy), lab(size: 8.5pt)[④ 断熱で縮み、\ 800 K に戻る])
  // 囲まれた面積
  line((2.35 * sx, 0.9 * sy), (3.1 * sx, 1.32 * sy), stroke: (paint: c.green, thickness: 0.7pt))
  circle((2.35 * sx, 0.9 * sy), radius: 0.05, fill: c.green, stroke: none)
  content((3.1 * sx + 0.08, 1.32 * sy + 0.04), anchor: "west", lab(size: 8.5pt, fill: c.green)[囲まれた面積が、仕事 625 J])
})

// 図3.3：クラウジウスの原理を破る X と、カルノーサイクル C を合わせる（本編 図6.1 (a) と同じ配置）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  source(0, 6.4, 2.9, 0.55, [高温の熱源（800 K）], hot: true)
  source(0, 6.4, 0, 0.55, [低温の熱源（300 K）], hot: false)
  engine((1.9, 1.72), [C])
  engine((4.7, 1.72), [X])
  arr((1.9, 2.87), (1.9, 2.23), color: c.red, w: 1.5pt, s: 0.65)
  content((2.05, 2.56), anchor: "west", lab(size: 8.5pt, fill: c.red)[1000 J])
  arr((1.9, 1.23), (1.9, 0.58), color: c.blue, w: 1.5pt, s: 0.65)
  content((2.05, 0.91), anchor: "west", lab(size: 8.5pt, fill: c.blue)[375 J])
  arr((1.42, 1.72), (-0.35, 1.72), color: c.green, w: 1.5pt, s: 0.65)
  content((0.5, 1.84), anchor: "south", lab(size: 8.5pt, fill: c.green)[仕事 625 J])
  arr((4.7, 0.57), (4.7, 1.22), color: c.blue, w: 1.5pt, s: 0.65)
  content((4.85, 0.91), anchor: "west", lab(size: 8.5pt, fill: c.blue)[375 J])
  arr((4.7, 2.22), (4.7, 2.86), color: c.red, w: 1.5pt, s: 0.65)
  content((4.85, 2.56), anchor: "west", lab(size: 8.5pt, fill: c.red)[375 J])
  content((6.75, 3.17), anchor: "west", lab(size: 8.5pt)[差し引き 625 J を失う])
  content((6.75, 1.72), anchor: "west", lab(size: 8.5pt)[ほかの変化は、何もない])
  content((6.75, 0.27), anchor: "west", lab(size: 8.5pt)[差し引き0（元どおり）])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：700 J の機械と、逆に回した可逆な機械（本編 図7.1 と同じ配置）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  source(0, 7.2, 2.9, 0.55, [高温の熱源（800 K）], hot: true)
  source(0, 7.2, 0, 0.55, [低温の熱源（300 K）], hot: false)
  engine((1.9, 1.72), [E])
  engine((5.3, 1.72), [R])
  arr((1.9, 2.87), (1.9, 2.23), color: c.red, w: 1.5pt, s: 0.65)
  content((2.05, 2.56), anchor: "west", lab(size: 8.5pt, fill: c.red)[1000 J])
  arr((1.9, 1.23), (1.9, 0.58), color: c.blue, w: 1.5pt, s: 0.65)
  content((2.05, 0.91), anchor: "west", lab(size: 8.5pt, fill: c.blue)[300 J])
  arr((2.4, 1.72), (4.8, 1.72), color: c.green, w: 1.5pt, s: 0.65)
  content((3.6, 1.84), anchor: "south", lab(size: 8.5pt, fill: c.green)[625 J])
  arr((1.42, 1.72), (-0.35, 1.72), color: c.green, w: 1.5pt, s: 0.65)
  content((0.5, 1.84), anchor: "south", lab(size: 8.5pt, fill: c.green)[残り 75 J])
  arr((5.3, 0.57), (5.3, 1.22), color: c.blue, w: 1.5pt, s: 0.65)
  content((5.45, 0.91), anchor: "west", lab(size: 8.5pt, fill: c.blue)[375 J])
  arr((5.3, 2.22), (5.3, 2.86), color: c.red, w: 1.5pt, s: 0.65)
  content((5.45, 2.56), anchor: "west", lab(size: 8.5pt, fill: c.red)[1000 J])
  content((7.5, 3.17), anchor: "west", lab(size: 8.5pt)[差し引き0（元どおり）])
  content((5.9, 1.72), anchor: "west", lab(size: 8.5pt)[逆に回した可逆な機械])
  content((7.5, 0.27), anchor: "west", lab(size: 8.5pt)[差し引き 75 J を失う])
})

// 図4.2：可逆な機械をつなぐ。600 → 400 → 300 K で、熱は 600 → 400 → 300 J。1台で 600 → 300 K でも同じ
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hs = 0.5
  let r = 0.48
  let (yt, ym) = (4.6, 2.3)           // 600 K と 400 K の熱源の下の端（300 K は 0）
  let (y1, y2, y3) = (3.7, 1.4, 2.55) // 1台目、2台目、1台で回す機械の高さ
  source(0, 11.4, yt, hs, [600 K の熱源], hot: true)
  rect((0, ym), (6.4, ym + hs), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.9pt), radius: 1.5pt)
  content((0.2, ym + hs / 2), anchor: "west", lab(size: 8.5pt)[400 K の熱源（元どおり）])
  source(0, 11.4, 0, hs, [300 K の熱源], hot: false)
  engine((3.4, y1), text(size: 8pt)[1台目], r: r)
  engine((3.4, y2), text(size: 8pt)[2台目], r: r)
  engine((9.0, y3), text(size: 8pt)[1台で], r: r)
  let q(x, y0, y1, col, t) = {
    arr((x, y0 - 0.02), (x, y1 + 0.03), color: col, w: 1.5pt, s: 0.55)
    content((x + 0.15, (y0 + y1) / 2), anchor: "west", lab(size: 8.5pt, fill: col)[#t])
  }
  q(3.4, yt, y1 + r, c.red, [600 J])
  q(3.4, y1 - r, ym + hs, c.ink, [400 J])
  q(3.4, ym, y2 + r, c.ink, [400 J])
  q(3.4, y2 - r, hs, c.blue, [300 J])
  q(9.0, yt, y3 + r, c.red, [600 J])
  q(9.0, y3 - r, hs, c.blue, [300 J])
  let w(x0, x1, y, t) = {
    arr((x0, y), (x1, y), color: c.green, w: 1.5pt, s: 0.6)
    content(((x0 + x1) / 2, y + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.green)[#t])
  }
  w(3.4 - r - 0.02, 1.0, y1, [仕事 200 J])
  w(3.4 - r - 0.02, 1.0, y2, [仕事 100 J])
  w(9.0 + r + 0.02, 11.4, y3, [仕事 300 J])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：可逆な機械。左は熱の帯（1000 J → 仕事 625 J と 375 J）、右は「熱 ÷ 温度」の帯（1.25 J/K のまま）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hs = 0.55
  let (yt, yb) = (3.6, 0.55)
  source(0, 11.6, yt, hs, [], hot: true)
  source(0, 11.6, 0, hs, [], hot: false)
  content((0.2, yt + hs / 2), anchor: "west", lab(size: 8.5pt)[800 K の熱源])
  content((0.2, hs / 2), anchor: "west", lab(size: 8.5pt)[300 K の熱源])
  // 左：熱の帯。1000 J を 2.0 cm で描く
  let k = 2.0 / 1000
  let x0 = 2.6
  let xm = x0 + 375 * k
  let x1 = x0 + 1000 * k
  let ym = 2.45
  rect((x0, ym), (x1, yt), fill: c.red.transparentize(65%), stroke: none)
  line((x0, ym), (xm, ym), (xm, yb), (x0, yb), close: true, fill: c.blue.transparentize(65%), stroke: none)
  let gw = 625 * k  // 仕事 625 J の帯の太さ（曲がったあとも同じ太さ）
  line((xm, ym), (x1 + 0.55, ym), (x1 + 0.55, ym + 0.12), (x1 + 1.2, ym - gw / 2), (x1 + 0.55, ym - gw - 0.12), (x1 + 0.55, ym - gw), (xm, ym - gw), close: true, fill: c.green.transparentize(65%), stroke: none)
  content(((x0 + x1) / 2, (ym + yt) / 2), lab(size: 8.5pt, fill: c.red)[熱 1000 J])
  content((x0 - 0.12, (yb + ym) / 2 - 0.2), anchor: "east", lab(size: 8.5pt, fill: c.blue)[熱 375 J])
  content(((xm + x1) / 2 + 0.4, ym - gw / 2), lab(size: 8.5pt, fill: c.green)[仕事 625 J])
  // 右：熱 ÷ 温度の帯。1.25 J/K を 1.25 cm で描く
  let xr = 7.9
  rect((xr, yb), (xr + 1.25, yt), fill: c.purple.transparentize(65%), stroke: none)
  content((xr + 0.625, yt - 0.35), lab(size: 8.5pt, fill: c.purple)[1.25])
  content((xr + 0.625, yb + 0.35), lab(size: 8.5pt, fill: c.purple)[1.25])
  content((xr + 1.45, yt - 0.35), anchor: "west", lab(size: 8.5pt, fill: c.purple)[$1000 div 800$])
  content((xr + 1.45, yb + 0.35), anchor: "west", lab(size: 8.5pt, fill: c.purple)[$375 div 300$])
  content((3.6, yt + hs + 0.12), anchor: "south", lab(size: 8.5pt)[#strong[熱]（J）])
  content((xr + 0.625, yt + hs + 0.12), anchor: "south", lab(size: 8.5pt)[#strong[熱 $div$ 温度]（J/K）])
})

// 図5.3：400 K の物から 300 K の物へ、熱 1000 J が直接移る。「熱 ÷ 温度」は 2.5 から 3.33 に太くなる
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hs = 0.55
  let (yt, yb) = (3.0, 0.55)
  source(0, 11.6, yt, hs, [], hot: true)
  source(0, 11.6, 0, hs, [], hot: false)
  content((0.2, yt + hs / 2), anchor: "west", lab(size: 8.5pt)[400 K の物])
  content((0.2, hs / 2), anchor: "west", lab(size: 8.5pt)[300 K の物])
  rect((2.6, yb), (4.6, yt), fill: gradient.linear(c.red.transparentize(65%), c.blue.transparentize(65%), angle: 90deg), stroke: none)
  content((3.6, yt - 0.35), lab(size: 8.5pt, fill: c.red)[熱 1000 J])
  content((3.6, yb + 0.35), lab(size: 8.5pt, fill: c.blue)[熱 1000 J])
  // 2.5 J/K を 1.5 cm、3.333 J/K を 2.0 cm で描く
  let xc = 8.5
  let k = 0.6
  let (a, b) = (2.5 * k / 2, 1000 / 300 * k / 2)
  line((xc - a, yt), (xc + a, yt), (xc + b, yb), (xc - b, yb), close: true, fill: c.purple.transparentize(65%), stroke: none)
  line((xc - a, yt), (xc - a, yb), stroke: (paint: c.purple, thickness: 0.7pt, dash: "dashed"))
  line((xc + a, yt), (xc + a, yb), stroke: (paint: c.purple, thickness: 0.7pt, dash: "dashed"))
  content((xc, yt - 0.35), lab(size: 8.5pt, fill: c.purple)[2.5])
  content((xc, yb + 0.35), lab(size: 8.5pt, fill: c.purple)[3.33])
  content((xc + 1.2, (yt + yb) / 2), anchor: "west", lab(size: 8.5pt, fill: c.purple)[途中で\ 0.83 増える])
  content((3.6, yt + hs + 0.12), anchor: "south", lab(size: 8.5pt)[#strong[熱]（J）])
  content((xc, yt + hs + 0.12), anchor: "south", lab(size: 8.5pt)[#strong[熱 $div$ 温度]（J/K）])
})

// 図5.4：353 K と 293 K の水 1.0 kg ずつ（C = 4.2 kJ/K）を触れ合わせる。移った熱 x（kJ）と全体の ΔS（J/K）（本編 図9.1 と同じ曲線）
#let dS54(x) = 4200 * (calc.ln((353 - x / 4.2) / 353) + calc.ln((293 + x / 4.2) / 293))
#let fig54 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.033, 0.075)
  xy-axes(x1: 262, y1: 42, sx: sx, sy: sy, xt: (63, 126, 189, 252), yt: (10, 20, 30, 40), xl: [移った熱（kJ）], yl: [全体のエントロピーの増え（J/K）])
  fplot(dS54, 0, 126, sx: sx, sy: sy, n: 90, stroke: (paint: c.purple, thickness: 1.8pt))
  fplot(dS54, 126, 252, sx: sx, sy: sy, n: 90, stroke: (paint: c.purple, thickness: 1.1pt, dash: "dashed"))
  line((126 * sx, 0), (126 * sx, dS54(126) * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  circle((126 * sx, dS54(126) * sy), radius: 0.08, fill: c.purple, stroke: none)
  content((126 * sx, dS54(126) * sy + 0.14), anchor: "south", lab(size: 8.5pt)[どちらも 323 K：ここで止まる])
  circle((0, 0), radius: 0.07, fill: c.purple, stroke: none)
  arr((30 * sx, dS54(30) * sy + 0.32), (75 * sx, dS54(75) * sy + 0.32), color: c.purple, w: 1.1pt)
  content((26 * sx, dS54(26) * sy + 0.42), anchor: "east", lab(size: 8.5pt, fill: c.purple)[進む])
  content((63 * sx, 9 * sy), lab(size: 8.5pt)[お湯のほうが\ 温度が高い])
  content((173 * sx, 9 * sy), lab(size: 8.5pt)[お湯のほうが低く\ なってしまう])
  content((205 * sx, dS54(205) * sy + 0.2), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[ひとりでには進まない])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：体積一定の理想気体の U と S（U は exp(S/C_V) に比例。本編 図10.1 と同じ式）。300 K と 600 K の点での接線
// 図の S は C_V を単位にした目盛り s（300 K を s = 0）、U は 300 K の値を単位にした u = e^s
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.0, 1.02)
  let off = 0.75
  let U(s) = calc.exp(s)
  let P(s, u) = ((s + off) * sx, u * sy)
  xy-axes(x1: 1.95, y1: 3.0, sx: sx, sy: sy, xl: [エントロピー $S$], yl: [内部エネルギー $U$])
  curve(s => P(s, U(s)), -0.7, 1.05, stroke: (paint: c.purple, thickness: 1.5pt))
  for (s0, col, half) in ((0, c.blue, 0.5), (calc.ln(2), c.red, 0.38)) {
    let u0 = U(s0)
    line(P(s0 - half, u0 - half * u0), P(s0 + half, u0 + half * u0), stroke: (paint: col, thickness: 1.3pt))
    circle(P(s0, u0), radius: 0.07, fill: col, stroke: none)
  }
  content(P(0.5, 1.42), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[300 K の点での接線])
  content(P(0.62, 2.08), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[600 K の点での接線（2倍急）])
})

// 図6.2：同じ 1 J を移す。400 K の坂では左へ 1/400、300 K の坂では右へ 1/300（J/K）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 960  // 1 J/K を 960 cm で描く：1/400 → 2.4 cm、1/300 → 3.2 cm
  let h = 1.35 // 1 J の高さ
  let ax(ox, w, title, col) = {
    line((ox, 0), (ox + w, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, 0), (ox, 2.55), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + w + 0.05, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$S$])
    content((ox, 2.62), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$U$])
    content((ox + w / 2 + 0.1, 3.15), lab(size: 8.5pt, fill: col)[#title])
  }
  let dash = (paint: c.ink, thickness: 0.6pt, dash: "dotted")
  // 左：400 K の物（1 J 失う）
  let ox = 0
  ax(ox, 4.6, [400 K の物（急な坂）], c.red)
  let (a, b) = ((ox + 1.0, 0.65), (ox + 1.0 + k / 400, 0.65 + h))
  line((a.at(0) - 0.4, a.at(1) - 0.4 * h / (k / 400)), (b.at(0) + 0.4, b.at(1) + 0.4 * h / (k / 400)), stroke: (paint: c.red, thickness: 1pt))
  arr(b, a, color: c.red, w: 2pt, s: 0.75)
  line(b, (b.at(0), a.at(1)), a, stroke: dash)
  content((b.at(0) + 0.1, (a.at(1) + b.at(1)) / 2), anchor: "west", lab(size: 8.5pt)[1 J 減る])
  content(((a.at(0) + b.at(0)) / 2, a.at(1) - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.purple)[$1 \/ 400$ 減る])
  // 右：300 K の物（1 J 受け取る）
  let ox = 6.9
  ax(ox, 5.6, [300 K の物（ゆるい坂）], c.blue)
  let (a, b) = ((ox + 1.0, 0.65), (ox + 1.0 + k / 300, 0.65 + h))
  line((a.at(0) - 0.4, a.at(1) - 0.4 * h / (k / 300)), (b.at(0) + 0.4, b.at(1) + 0.4 * h / (k / 300)), stroke: (paint: c.blue, thickness: 1pt))
  arr(a, b, color: c.blue, w: 2pt, s: 0.75)
  line(a, (b.at(0), a.at(1)), b, stroke: dash)
  content((b.at(0) + 0.1, (a.at(1) + b.at(1)) / 2), anchor: "west", lab(size: 8.5pt)[1 J 増える])
  content(((a.at(0) + b.at(0)) / 2, a.at(1) - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.purple)[$1 \/ 300$ 増える])
  // あいだの矢印：1 J が移る
  arr((5.15, 1.32), (6.6, 1.32), color: c.red, w: 1.6pt, s: 0.65)
  content((5.87, 1.45), anchor: "south", lab(size: 8.5pt, fill: c.red)[熱 1 J])
})

// 図2.3　熱の矢印の長さは入熱に比例。右の破線は加熱前のピストン。
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, q, h, title) in ((3.2, 208, 0.96, [体積一定]), (10, 291, 1.32, [圧力一定])) {
    rect((x - 1.1, 0), (x + 1.1, h), fill: c.purple-l, stroke: none)
    line((x - 1.1, 1.52), (x - 1.1, 0), (x + 1.1, 0), (x + 1.1, 1.52), stroke: 1pt + c.ink)
    line((x - 1.1, h), (x + 1.1, h), stroke: 2.8pt + c.ink)
    content((x, 1.9), lab()[#title])
    content((x, 0.48), lab(fill: c.purple)[$Delta U = +208$~J])
    arr((x - 1.11 - q / 140, 0.48), (x - 1.11, 0.48), color: c.red, w: 1.7pt)
    content((x - 2.2, 0.88), lab(fill: c.red)[熱 #q J])
    if q == 291 {
      line((x - 1.1, 0.96), (x + 1.1, 0.96), stroke: (dash: "dashed", paint: c.sub))
      arr((x + 0.85, h), (x + 0.85, 2.16), color: c.green, w: 1.4pt)
      content((x + 1.2, 1.88), anchor: "west", lab(fill: c.green)[仕事 83 J])
    } else {
      for d in (-1, 1) { rect((x + d * 1.1, h), (x + d * 0.85, h + 0.25), fill: c.ink, stroke: none) }
      content((x + 1.35, 0.5), anchor: "west", lab(fill: c.green)[仕事 0 J])
    }
  }
})

// 図3.4　箱と床を合わせて考える。右の赤い線は摩擦で温まった面。
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for x in (1.5, 7.2) {
    rect((x - 1.5, -0.2), (x + 1.7, 0), fill: c.gray-l, stroke: none)
    line((x - 1.5, 0), (x + 1.7, 0), stroke: 0.9pt + c.ink)
    rect((x - 0.65, 0), (x + 0.65, 0.84), fill: if x < 2 { c.gray-l } else { c.red-l }, stroke: 0.9pt + c.ink)
  }
  content((1.5, 0.42), lab()[箱])
  arr((2.25, 0.42), (3.18, 0.42), color: c.ink)
  content((1.5, 1.2), lab()[運動エネルギー])
  arr((4.02, 0.42), (5.45, 0.42), color: c.sub)
  content((4.73, 0.88), lab()[摩擦])
  content((7.2, 0.42), lab()[停止])
  line((5.7, 0), (7.96, 0), stroke: 2pt + c.red)
  content((7.2, 1.2), lab(fill: c.red)[箱と床が温まる])
  content((9.3, 1.18), anchor: "west", lab(fill: c.purple)[元に戻す条件])
  content((9.3, 0.65), anchor: "west", lab()[箱の位置と速度を戻す])
  content((9.3, 0.12), anchor: "west", lab()[床を含む周囲も元どおり])
})

// 図5.2　2つの可逆な行きと共通の帰り。矢印は進む向き。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (h, col, caption) in ((1.05, c.red, [道1]), (0, c.ink, [道2]), (-1.05, c.purple, [帰り])) {
    let p(t) = (6 * t, 4 * h * t * (1 - t))
    curve(p, 0, 1, stroke: 1pt + col)
    arr(p(0.42), p(if h < 0 { 0.34 } else { 0.51 }), color: col)
    content((3.65, h + if h < 0 { -0.22 } else { 0.22 }), lab(fill: col)[#caption])
  }
  for (x, name) in ((0, [A]), (6, [B])) {
    circle((x, 0), radius: 0.075, fill: c.ink, stroke: none)
    content((x + if x == 0 { -0.35 } else { 0.35 }, 0), lab()[#name])
  }
  content((9.75, 0.91), lab()[各区間で熱を温度で割った和])
  content((9.75, 0.17), lab()[道1でも道2でも　$+4.6$~J/K])
  content((9.75, -0.56), lab(fill: c.purple)[帰りは $-4.6$~J/K　1周で 0])
})
