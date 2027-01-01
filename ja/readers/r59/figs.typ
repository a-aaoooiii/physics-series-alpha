// 読み物 第59巻の図（CeTZ）
// 曲線は式か、checks/fig_flow.py の計算（flow.json）から描く。式と、図に書いた数は checks/check_r59.py で確かめる。
// 色の意味（巻を通して変えない）：流れの速さ＝青、追いかける「ひとかたまり」＝赤、面をまっすぐ押す力（圧力）＝緑、
// 面に沿ってこする・ずらす力と、粘りけを無視できないところ＝橙、エネルギー＝紫。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let flow = json("flow.json")
#let water = rgb("#dbe8f6")

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, body)
  }
  let two(a, b, col) = align(center, {
    set par(leading: 0.5em, first-line-indent: 0em, justify: false)
    text(size: 9.5pt, weight: "bold", fill: col, a)
    linebreak()
    text(size: 8pt, fill: c.ink, b)
  })
  let A = (0, 0)
  let S = (3.75, 1.15)
  let E = (3.75, -1.15)
  let bx = 5.65             // 3本に分かれるところ
  let B1 = (10.75, 2.1)
  let B2 = (10.75, 0)
  let B3 = (10.75, -2.1)
  let (wa, ha) = (1.1, 0.5)
  let (ws, hs) = (1.5, 0.58)
  let (wb, hb) = (2.55, 0.6)
  let xb = B1.at(0) - wb
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round", join: "round")
    line((A.at(0) + 0.1, -ha), (A.at(0) + 0.1, E.at(1)), (E.at(0) - ws, E.at(1)), stroke: rt)
    line((A.at(0) + 0.1, ha), (A.at(0) + 0.1, S.at(1)), (S.at(0) - ws, S.at(1)), stroke: rt)
    line((S.at(0), S.at(1) - hs), (E.at(0), E.at(1) + hs), stroke: rt)
    line((S.at(0) + ws, S.at(1)), (bx, S.at(1)), stroke: rt)
    line((E.at(0) + ws, E.at(1)), (bx, E.at(1)), stroke: rt)
    line((bx, B1.at(1)), (bx, B3.at(1)), stroke: rt)
    for B in (B1, B2, B3) { line((bx, B.at(1)), (xb, B.at(1)), stroke: rt) }
  }
  node(A, wa, ha, text(size: 9.5pt, weight: "bold", fill: c.red)[ひとかたまり], c.red, c.red-l)
  node(S, ws, hs, two([面にはたらく力], [応力テンソル], c.green), c.green, c.green-l)
  node(E, ws, hs, two([運動方程式], [力から、加速度へ], c.blue), c.blue, c.blue-l)
  node(B1, wb, hb, two([渦と翼], [ベルヌーイの定理・循環・揚力], c.ink), c.sub, white)
  node(B2, wb, hb, two([抵抗と乱れ], [薄い層・レイノルズ数・渦の階段], c.ink), c.sub, white)
  node(B3, wb, hb, two([固体と音], [フックの法則・縦波と横波], c.ink), c.sub, white)
  // ひとかたまり → 応力、運動方程式
  line((A.at(0) + 0.1, ha + 0.06), (A.at(0) + 0.1, S.at(1)), (S.at(0) - ws - 0.06, S.at(1)), stroke: st, mark: mk)
  line((A.at(0) + 0.1, -ha - 0.06), (A.at(0) + 0.1, E.at(1)), (E.at(0) - ws - 0.06, E.at(1)), stroke: st, mark: mk)
  content((1.15, S.at(1) + 0.12), anchor: "south", lab(size: 8.5pt)[となりから])
  content((1.15, E.at(1) - 0.12), anchor: "north", lab(size: 8.5pt)[ついていく])
  // 応力 → 運動方程式
  line((S.at(0), S.at(1) - hs - 0.06), (E.at(0), E.at(1) + hs + 0.06), stroke: st, mark: mk)
  content((S.at(0) - 0.14, 0), anchor: "east", lab(size: 8.5pt)[場所による差])
  // 3本の枝
  line((S.at(0) + ws + 0.04, S.at(1)), (bx, S.at(1)), stroke: st)
  line((E.at(0) + ws + 0.04, E.at(1)), (bx, E.at(1)), stroke: st)
  line((bx, B1.at(1)), (bx, B3.at(1)), stroke: st)
  for (B, t) in ((B1, [押すだけ]), (B2, [こすりもする]), (B3, [くずれを戻す])) {
    line((bx, B.at(1)), (xb - 0.06, B.at(1)), stroke: st, mark: mk)
    content(((bx + xb) / 2, B.at(1) + 0.1), anchor: "south", lab(size: 8pt)[#t])
  }
  // 折り返し点（破線）
  line((B1.at(0) - 1.2, B1.at(1) - hb - 0.05), (B2.at(0) - 1.2, B2.at(1) + hb + 0.05), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((B1.at(0) - 1.0, (B1.at(1) + B2.at(1)) / 2), anchor: "west", lab(size: 8.5pt, fill: c.red)[抵抗が0になってしまう])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-1.1, 0.5), 1)
    tag((2.25, 1.73), 2)
    tag((13.3, 2.7), 3)
    tag((12.85, 0.6), 4)
    tag((13.3, 0.6), 5)
    tag((13.3, -1.5), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 小川：x < 0 で幅 2 m・速さ 1 m/s、0 ≤ x ≤ 10 m で速さ 1 + x/10、幅 2/(1 + x/10)、x > 10 m で幅 1 m・速さ 2 m/s（縮尺は縦横同じ）
#let V1(x) = if x < 0 { 1.0 } else if x > 10 { 2.0 } else { 1 + x / 10 }
#let H1(x) = 1 / V1(x)      // 川幅の半分
#let bank(s, x0, x1) = {
  import cetz.draw: *
  let xs = range(0, 101).map(i => x0 + (x1 - x0) * i / 100)
  line(..xs.map(x => (x * s, H1(x) * s)), ..xs.rev().map(x => (x * s, -H1(x) * s)), close: true, fill: water, stroke: none)
  line(..xs.map(x => (x * s, H1(x) * s)), stroke: (paint: c.ink, thickness: 0.9pt))
  line(..xs.map(x => (x * s, -H1(x) * s)), stroke: (paint: c.ink, thickness: 0.9pt))
}
// 葉の位置（t = 0 で x = −2。0〜10 m では x = 10(e^{(t−2)/10} − 1)）
#let leaf(t) = if t < 2 { t - 2.0 } else {
  let x = 10 * (calc.exp((t - 2) / 10) - 1)
  if x <= 10 { x } else { 10 + 2 * (t - 2 - 10 * calc.ln(2)) }
}
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.88
  bank(s, -3, 13)
  // 場所ごとの速さ（青）：決まった場所の矢印。長さは速さに比例
  for x in (-2.6, 0.4, 3.4, 6.4, 9.4, 11.2) {
    for sg in (1, -1) {
      let y = sg * 0.6 * H1(x) * s
      arr((x * s, y), ((x + 0.72 * V1(x)) * s, y), color: c.blue, w: 1pt)
    }
  }
  // 葉（赤）：1秒ごとの位置
  for t in range(0, 11) {
    circle((leaf(t) * s, 0), radius: 0.075, fill: c.red, stroke: none)
  }
  content((-3 * s, 1.16 * s), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[青：その場所の速さ（いつも同じ）])
  content((13 * s, 1.16 * s), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[赤：葉の1秒ごとの位置])
  // 寸法
  for x in (0, 10) { line((x * s, -H1(x) * s), (x * s, -1.45 * s), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
  line((0, -1.35 * s), (10 * s, -1.35 * s), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((5 * s, -1.42 * s), anchor: "north", lab(size: 8.5pt, fill: c.sub)[10 m])
  content((-1.5 * s, -1.1 * s), anchor: "north", lab(size: 8.5pt, fill: c.blue)[1 m/s])
  content((11.5 * s, -0.62 * s), anchor: "north", lab(size: 8.5pt, fill: c.blue)[2 m/s])
})

// 図1.3：同じ1秒に通る水。幅 2 m × 1 m と、幅 1 m × 2 m（深さは同じ 0.5 m）で、面積が同じ
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.88
  bank(s, -3, 13)
  rect((-2 * s, -1 * s), (-1 * s, 1 * s), fill: c.blue.transparentize(55%), stroke: (paint: c.blue, thickness: 1pt))
  rect((10.5 * s, -0.5 * s), (12.5 * s, 0.5 * s), fill: c.blue.transparentize(55%), stroke: (paint: c.blue, thickness: 1pt))
  content((-3 * s, 1.08 * s), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[1秒分の水：幅 2 m、長さ 1 m])
  content((13 * s, 0.62 * s), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[1秒分の水：幅 1 m、長さ 2 m])
  arr((3.6 * s, 0), (5.2 * s, 0), color: c.blue, w: 1pt)
  content((4.4 * s, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.blue)[流れ])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：小さな箱の面にはたらく力。左：流れる水（まっすぐ押す力＝緑、面に沿ってこする力＝橙）。右：止まった水（どの面も同じ強さで、まっすぐ押すだけ）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.75
  let box2(ox, nl, sh) = {
    rect((ox - a, -a), (ox + a, a), stroke: (paint: c.ink, thickness: 0.9pt), fill: water)
    let g = 0.07
    // まっすぐ押す力（緑）：(右, 上, 左, 下) の長さ
    arr((ox + a + g + nl.at(0), 0), (ox + a + g, 0), color: c.green, w: 1.3pt)
    arr((ox, a + g + nl.at(1)), (ox, a + g), color: c.green, w: 1.3pt)
    arr((ox - a - g - nl.at(2), 0), (ox - a - g, 0), color: c.green, w: 1.3pt)
    arr((ox, -a - g - nl.at(3)), (ox, -a - g), color: c.green, w: 1.3pt)
    if sh > 0 {
      let h = 0.16
      arr((ox + a + h, 0.18), (ox + a + h, 0.18 + sh), color: c.orange, w: 1.3pt)
      arr((ox - a - h, -0.18), (ox - a - h, -0.18 - sh), color: c.orange, w: 1.3pt)
      arr((ox + 0.18, a + h), (ox + 0.18 + sh, a + h), color: c.orange, w: 1.3pt)
      arr((ox - 0.18, -a - h), (ox - 0.18 - sh, -a - h), color: c.orange, w: 1.3pt)
    }
  }
  box2(0, (0.65, 0.65, 0.65, 0.65), 0.52)
  box2(7.4, (0.65, 0.65, 0.65, 0.65), 0)
  content((0, -1.62), anchor: "north", lab(size: 8.5pt)[流れている水])
  content((7.4, -1.62), anchor: "north", lab(size: 8.5pt)[止まっている水])
  content((a + 0.95, 0), anchor: "west", lab(size: 8.5pt, fill: c.green)[まっすぐ押す])
  content((a + 0.3, 0.62), anchor: "west", lab(size: 8.5pt, fill: c.orange)[面に沿ってこする])
  content((7.4 + a + 0.95, 0), anchor: "west", lab(size: 8.5pt, fill: c.green)[どの面も\ 同じ強さ])
})

// 図2.2：両側から同じ強さで押される箱と、左が 10 Pa だけ高い箱（1辺 1 cm、1 g の水。加速度 1 m/s²）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.75
  let one(ox, l, r, tl, tr, name) = {
    rect((ox - a, -a), (ox + a, a), stroke: (paint: c.ink, thickness: 0.9pt), fill: water)
    for y in (-0.42, 0, 0.42) {
      arr((ox - a - 0.06 - l, y), (ox - a - 0.06, y), color: c.green, w: 1.2pt)
      arr((ox + a + 0.06 + r, y), (ox + a + 0.06, y), color: c.green, w: 1.2pt)
    }
    content((ox - a - 0.06 - l / 2, 0.62), anchor: "south", lab(size: 8.5pt, fill: c.green)[#tl])
    content((ox + a + 0.06 + r / 2, 0.62), anchor: "south", lab(size: 8.5pt, fill: c.green)[#tr])
    content((ox, -1.0), anchor: "north", lab(size: 8.5pt)[#name])
  }
  one(0, 1.15, 1.15, [$p$], [$p$], [同じ強さ：動かない])
  one(7.6, 1.5, 0.95, [$p + 10$~Pa], [$p$], [差がある：低いほうへ加速する])
  arr((7.6 - 0.45, 0), (7.6 + 0.45, 0), color: c.red, w: 1.4pt)
  content((7.6, 0.12), anchor: "south", lab(size: 8.5pt, fill: c.red)[加速])
})

// 図2.3：くびれた管と、立てた2本の細い管。断面積は 3 : 1（円い管の半径は √3 : 1）、速さは 1 と 3 m/s、水の高さの差 41 cm
#let R23(x) = 0.76 * (1 - (1 - 1 / calc.sqrt(3)) * calc.exp(-calc.pow((x - 5.4) / 1.25, 2)))
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 9.0
  let xs = range(0, 91).map(i => L * i / 90)
  line(..xs.map(x => (x, R23(x))), ..xs.rev().map(x => (x, -R23(x))), close: true, fill: water, stroke: none)
  for sg in (1, -1) { line(..xs.map(x => (x, sg * R23(x))), stroke: (paint: c.ink, thickness: 1pt)) }
  // 立てた管（水の高さ＝圧力。緑）
  let (ha, hb) = (2.2, 1.2)
  for (x0, h) in ((1.6, ha), (5.4, hb)) {
    rect((x0 - 0.14, R23(x0) - 0.03), (x0 + 0.14, h), fill: c.green.transparentize(45%), stroke: none)
    line((x0 - 0.14, R23(x0)), (x0 - 0.14, 2.5), stroke: (paint: c.ink, thickness: 0.8pt))
    line((x0 + 0.14, R23(x0)), (x0 + 0.14, 2.5), stroke: (paint: c.ink, thickness: 0.8pt))
  }
  line((1.8, ha), (6.35, ha), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((5.58, hb), (6.35, hb), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((6.2, hb), (6.2, ha), stroke: (paint: c.green, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.4))
  content((6.42, (ha + hb) / 2), anchor: "west", lab(size: 8.5pt, fill: c.green)[41 cm（4000 Pa）])
  content((1.32, 1.5), anchor: "east", lab(size: 8.5pt, fill: c.green)[圧力が高い])
  content((5.12, 0.98), anchor: "east", lab(size: 8.5pt, fill: c.green)[低い])
  // 速さ（長さは速さに比例）
  arr((1.3, 0), (1.3 + 0.62, 0), color: c.blue, w: 1.3pt)
  arr((4.47, 0), (4.47 + 1.86, 0), color: c.blue, w: 1.3pt)
  content((1.6, -0.9), anchor: "north", lab(size: 8.5pt, fill: c.blue)[1 m/s])
  content((5.4, -0.9), anchor: "north", lab(size: 8.5pt, fill: c.blue)[3 m/s])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：迎え角 10° の平らな板のまわりの流れ（flow.json の plate）。赤い点は、同時に出た上の粒（丸）と下の粒（輪）の、同じ時間ごとの位置
#let fig31 = cetz.canvas(length: 1.6cm, {
  import cetz.draw: *
  let d = flow.plate
  for l in d.lines { line(..l, stroke: (paint: c.blue.lighten(25%), thickness: 0.7pt)) }
  for l in d.lines {
    let k = l.position(p => p.at(0) > -3.3)
    let (p, q) = (l.at(k - 1), l.at(k))
    let u = calc.sqrt(calc.pow(q.at(0) - p.at(0), 2) + calc.pow(q.at(1) - p.at(1), 2))
    let (ex, ey) = ((q.at(0) - p.at(0)) / u, (q.at(1) - p.at(1)) / u)
    let t = (-3.3 - p.at(0)) / ex
    let m = (p.at(0) + ex * t, p.at(1) + ey * t)
    arr((m.at(0) - 0.13 * ex, m.at(1) - 0.13 * ey), (m.at(0) + 0.05 * ex, m.at(1) + 0.05 * ey), color: c.blue, w: 0.8pt, s: 0.45)
  }
  let clipx(ps) = ps.filter(p => p.at(0) <= 4.0)
  line(..clipx(d.pathu), stroke: (paint: c.red, thickness: 0.7pt))
  line(..clipx(d.pathl), stroke: (paint: c.red, thickness: 0.7pt))
  line(d.lead, d.trail, stroke: (paint: c.ink, thickness: 2.4pt, cap: "round"))
  for p in d.upper { circle(p, radius: 0.058, fill: c.red, stroke: none) }
  for p in d.lower { circle(p, radius: 0.052, fill: white, stroke: (paint: c.red, thickness: 1.1pt)) }
  let pu = d.upper.last()
  let pl = d.lower.last()
  content((pu.at(0) + 0.1, pu.at(1) + 0.5), anchor: "south-west", box(fill: white, inset: 1.5pt, lab(size: 8.5pt, fill: c.red)[上の粒：もう後ろの縁]))
  line((pu.at(0) + 0.35, pu.at(1) + 0.5), (pu.at(0) + 0.05, pu.at(1) + 0.08), stroke: (paint: c.red, thickness: 0.5pt))
  content((pl.at(0) + 0.15, pl.at(1) - 0.62), anchor: "north", box(fill: white, inset: 1.5pt, lab(size: 8.5pt, fill: c.red)[下の粒：まだ、まん中を過ぎたあたり]))
  line((pl.at(0) + 0.1, pl.at(1) - 0.62), (pl.at(0) + 0.02, pl.at(1) - 0.08), stroke: (paint: c.red, thickness: 0.5pt))
})

// 図3.2：流れに浮かべた小さな十字を、1/8 周ごとに。(a) 全体がいっしょに回る流れ、(b) 速さが中心からの距離に反比例する流れ
#let fig32 = {
  let panel(kind) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let R = 1.3
    circle((0, 0), radius: R, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
    circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
    for k in range(0, 8) {
      let ph = k * 45deg
      let (cx, cy) = (R * calc.cos(ph), R * calc.sin(ph))
      let rot = if kind == "a" { ph } else { 0deg }
      let d = 0.24
      line((cx - d * calc.cos(rot), cy - d * calc.sin(rot)), (cx + d * calc.cos(rot), cy + d * calc.sin(rot)), stroke: (paint: c.red, thickness: 1.8pt))
      line((cx + d * calc.sin(rot), cy - d * calc.cos(rot)), (cx - d * calc.sin(rot), cy + d * calc.cos(rot)), stroke: (paint: c.sub, thickness: 0.9pt))
    }
    // 中心からの距離による速さ（青の矢印。左の半径の上に、下向きに描く）
    for r in (0.35, 0.65, 0.95) {
      let v = if kind == "a" { 0.75 * r } else { 0.27 / r }
      arr((-r, 0), (-r, -v), color: c.blue, w: 0.9pt, s: 0.4)
    }
    arc((0, 0), start: 20deg, stop: 70deg, radius: 1.78, anchor: "origin", stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  })
  grid(columns: (auto, auto), column-gutter: 1.9cm, row-gutter: 5pt, align: center,
    panel("a"), panel("b"),
    text(size: 8.5pt)[(a) 全体がいっしょに回る（渦度がある）], text(size: 8.5pt)[(b) 外ほど遅い（中心をのぞき、渦度は0）])
}

// 図3.3：一様な流れ ＋ 1周分の回り ＝ 上が速い流れ。数は小型飛行機の例（50 m/s、上下の差 11 m/s）。回りの矢印は大きく描いた
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 8deg
  let wing(ox) = line((ox - 0.85 * calc.cos(al), 0.85 * calc.sin(al)), (ox + 0.85 * calc.cos(al), -0.85 * calc.sin(al)), stroke: (paint: c.ink, thickness: 2.4pt, cap: "round"))
  let hz(ox, y, len) = arr((ox - len / 2, y), (ox + len / 2, y), color: c.blue, w: 1.4pt)
  let (x1, x2, x3) = (0, 5.6, 11.2)
  wing(x1); wing(x2); wing(x3)
  hz(x1, 0.62, 1.7); hz(x1, -0.62, 1.7)
  hz(x2, 0.62, 0.75); hz(x2, -0.62, -0.75)
  // 回りを示す両わきの弧
  for (a0, a1) in ((35deg, -35deg), (215deg, 145deg)) {
    line(..range(0, 21).map(i => { let t = a0 + (a1 - a0) * i / 20; (x2 + 1.35 * calc.cos(t), 0.75 * calc.sin(t)) }), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  }
  hz(x3, 0.62, 2.45); hz(x3, -0.62, 0.95)
  content(((x1 + x2) / 2, 0), text(size: 15pt, weight: "bold")[＋])
  content(((x2 + x3) / 2, 0), text(size: 15pt, weight: "bold")[＝])
  let t(x, y, a, b) = content((x, y), anchor: a, lab(size: 8.5pt, fill: c.blue)[#b])
  t(x1, 0.78, "south", [50 m/s]); t(x1, -0.78, "north", [50 m/s])
  t(x2, 0.78, "south", [5.5 m/s]); t(x2, -0.78, "north", [5.5 m/s])
  t(x3, 0.78, "south", [55.5 m/s]); t(x3, -0.78, "north", [44.5 m/s])
  content((x1, -1.4), anchor: "north", lab(size: 8.5pt)[一様な流れ])
  content((x2, -1.4), anchor: "north", lab(size: 8.5pt)[1周分の回り（循環）])
  content((x3, -1.4), anchor: "north", lab(size: 8.5pt)[上が速く、下が遅い])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.2：レイノルズ数の物差し（対数）。細菌 4×10⁻⁵、霧の粒 1×10⁻²、雨粒 8×10²、投げたボール 2×10⁵、自動車 8×10⁶
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.95
  let X(e) = (e + 6) * s
  rect((X(-6), -0.17), (X(0), 0.17), fill: gradient.linear(c.orange.lighten(35%), white), stroke: none)
  rect((X(0), -0.17), (X(8), 0.17), fill: gradient.linear(white, c.blue.lighten(35%)), stroke: none)
  line((X(-6), -0.17), (X(8) + 0.35, -0.17), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for k in (-6, -4, -2, 0, 2, 4, 6, 8) {
    line((X(k), -0.17), (X(k), -0.27), stroke: (paint: c.sub, thickness: 0.6pt))
    content((X(k), -0.33), anchor: "north", lab(size: 8pt, fill: c.sub)[#if k == 0 [$1$] else [$10^#k$]])
  }
  content((X(8) + 0.4, -0.17), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$"Re"$])
  for (v, name) in ((4e-5, [泳ぐ細菌]), (1e-2, [霧の粒]), (8e2, [雨粒]), (2e5, [投げた\ ボール]), (8e6, [走る\ 自動車])) {
    let x = X(calc.log(v, base: 10))
    circle((x, 0), radius: 0.09, fill: c.red, stroke: none)
    line((x, 0.1), (x, 0.42), stroke: (paint: c.red, thickness: 0.6pt))
    content((x, 0.47), anchor: "south", lab(size: 8.5pt)[#name])
  }
  content((X(-3), -0.95), anchor: "north", text(size: 9pt, weight: "bold", fill: c.orange)[粘りけの世界])
  content((X(4), -0.95), anchor: "north", text(size: 9pt, weight: "bold", fill: c.blue)[勢いの世界])
})

// 図4.3：板の上の薄い層。上：厚さを大きく描いた図（δ ∝ √x、速さの形は u/U = 2s − s²、s = y/δ）。下：実際の割合（30 cm の板で 4.7 mm）
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 9.0
  let k = 0.36
  let xs = range(0, 61).map(i => L * i / 60)
  line((0, 0), ..xs.map(x => (x, k * calc.sqrt(x))), (L, 0), close: true, fill: c.orange-l, stroke: none)
  line(..xs.map(x => (x, k * calc.sqrt(x))), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  line((0, 0), (L, 0), stroke: (paint: c.ink, thickness: 2pt))
  for y in (0.4, 0.85, 1.3) { arr((-1.5, y), (-0.45, y), color: c.blue, w: 1pt) }
  content((-0.98, 1.42), anchor: "south", lab(size: 8.5pt, fill: c.blue)[風 $U$])
  let us = 1.05
  for x in (1.8, 7.2) {
    let d = k * calc.sqrt(x)
    line((x, 0), (x, 1.5), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line(..range(0, 31).map(i => { let e = i / 30; (x + us * (2 * e - e * e), e * d) }), (x + us, 1.5), stroke: (paint: c.blue, thickness: 1.1pt))
    for e in (0.25, 0.6, 1.0) { arr((x, e * d), (x + us * (2 * e - e * e), e * d), color: c.blue, w: 0.8pt, s: 0.4) }
    arr((x, 1.35), (x + us, 1.35), color: c.blue, w: 0.8pt, s: 0.4)
  }
  content((4.4, k * calc.sqrt(4.4) + 0.2), anchor: "south", lab(size: 8.5pt, fill: c.orange)[薄い層（境界層）])
  content((L + 0.15, 0), anchor: "west", lab(size: 8.5pt)[板（速さ 0）])
  // 実際の割合
  let y0 = -1.15
  let dr(x) = L * 0.0158 * calc.sqrt(x / L)
  line((0, y0), ..xs.map(x => (x, y0 + dr(x))), (L, y0), close: true, fill: c.orange, stroke: none)
  line((0, y0 - 0.03), (L, y0 - 0.03), stroke: (paint: c.ink, thickness: 2pt))
  content((-0.2, y0 + 0.02), anchor: "east", lab(size: 8.5pt)[実際の割合])
  content((L + 0.15, y0 + 0.02), anchor: "west", lab(size: 8.5pt, fill: c.orange)[5 mm 弱])
  content((L / 2, y0 - 0.17), anchor: "north", lab(size: 8.5pt, fill: c.sub)[30 cm])
})

// 図4.4：円柱のまわりの2つの流れ（flow.json の ideal と real）。左：粘りけなし。右：ナビエ-ストークス方程式の解（Re = 40）
// 円柱のふちの緑の濃さは表面の圧力（濃いほど高い）。左は C_p = 1 − 4 sin²θ、右は計算した値
#let cp-ideal = range(0, 19).map(k => 1 - 4 * calc.pow(calc.sin(k * 10deg), 2))
#let fig44 = {
  let panel(d, cp, real) = cetz.canvas(length: 0.69cm, {
    import cetz.draw: *
    rect((-3, -2.36), (7, 2.36), stroke: none)      // 左右の図の高さをそろえる
    let sl = (paint: c.blue, thickness: 0.75pt)
    let mir(l, sg) = l.map(p => (p.at(0), sg * p.at(1)))
    if real {
      let rim = d.rim
      line(..rim, ..mir(rim, -1).rev(), close: true, fill: c.orange-l, stroke: none)
      line(..rim, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
      line(..mir(rim, -1), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
      for e in d.eddy { for sg in (1, -1) { line(..mir(e, sg), stroke: (paint: c.orange, thickness: 0.75pt)) } }
    }
    for l in d.lines { for sg in (1, -1) { line(..mir(l, sg), stroke: sl) } }
    for l in d.lines.filter(l => l.first().at(0) < -2.9) { for sg in (1, -1) {
      let p = l.first()
      let q = l.at(1)
      let u = calc.sqrt(calc.pow(q.at(0) - p.at(0), 2) + calc.pow(q.at(1) - p.at(1), 2))
      arr((p.at(0), sg * p.at(1)), (p.at(0) + 0.45 * (q.at(0) - p.at(0)) / u, sg * (p.at(1) + 0.45 * (q.at(1) - p.at(1)) / u)), color: c.blue, w: 0.75pt, s: 0.4)
    } }
    // 圧力のふち（18 × 2 の弧）
    for k in range(0, 18) {
      let v = (cp.at(k) + cp.at(k + 1)) / 2
      let t = calc.max(0, calc.min(1, (v + 1.0) / 2.0))      // C_p = −1 以下を白、1 以上を濃い緑
      for sg in (1, -1) {
        line(..range(0, 5).map(i => { let a = sg * (k + i / 4) * 10deg; (0.86 * calc.cos(a), 0.86 * calc.sin(a)) }), stroke: (paint: c.green.lighten(100% - t * 100%), thickness: 6pt))
      }
    }
    circle((0, 0), radius: 0.72, fill: c.gray-l, stroke: none)
    circle((0, 0), radius: 1, stroke: (paint: c.ink, thickness: 0.8pt))
    circle((0, 0), radius: 0.72, stroke: (paint: c.sub, thickness: 0.4pt))
    let tx(p, a, b) = content(p, anchor: a, box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.green, b)))
    tx((-1.12, 0), "east", [高い])
    if real { tx((1.12, 0), "west", [低いまま]) } else { tx((1.12, 0), "west", [高い（前と同じ）]) }
  })
  grid(columns: (auto, auto), column-gutter: 0.5cm, row-gutter: 5pt, align: center,
    panel(flow.ideal, cp-ideal, false), panel(flow.real, flow.real.cp, true),
    text(size: 8.5pt)[粘りけなし（抵抗は0）], text(size: 8.5pt)[粘りけあり（$"Re" = 40$）])
}

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：渦の階段。大きさは段ごとに半分、ひと回りの時間は 2^(−2/3) = 0.63 倍。右の棒は、かかる時間を順に横へつないだもの（全部で 2.70）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let swirl(p, r) = {
    // 渦：外から内へ巻く線（半径 r から 0.25r へ、1.75 周）
    line(..range(0, 61).map(i => { let t = i / 60; let a = 90deg - 630deg * t; let rr = r * (1 - 0.8 * t); (p.at(0) + rr * calc.cos(a), p.at(1) + rr * calc.sin(a)) }), stroke: (paint: c.blue, thickness: calc.max(0.6, 1.3 * calc.sqrt(r)) * 1pt))
  }
  let ys = (0, -1.62, -2.72, -3.5, -4.08)
  let cx = 1.6
  let D = 1.7
  for n in range(0, 5) {
    let d = D / calc.pow(2, n)
    let m = calc.pow(2, n)
    let gap = 3.2 / m
    for j in range(0, m) { swirl((cx + (j - (m - 1) / 2) * gap, ys.at(n)), d / 2 * 0.95) }
    if n < 4 { arr((cx + 2.15, ys.at(n) - 0.12), (cx + 2.15, ys.at(n + 1) + 0.12), color: c.purple, w: 1.1pt, s: 0.45) }
  }
  content((cx + 2.28, (ys.at(0) + ys.at(1)) / 2), anchor: "west", lab(size: 8.5pt, fill: c.purple)[1 kg あたり\ 1秒に $epsilon$])
  content((cx + 2.28, (ys.at(2) + ys.at(3)) / 2), anchor: "west", lab(size: 8.5pt, fill: c.purple)[どの段も $epsilon$])
  // かかる時間の棒
  let x0 = 6.7
  let sc = 2.05
  let r = calc.pow(2, -2 / 3)
  let acc = 0.0
  for n in range(0, 5) {
    let w = calc.pow(r, n)
    rect((x0 + acc * sc, ys.at(n) - 0.15), (x0 + (acc + w) * sc, ys.at(n) + 0.15), fill: c.purple-l, stroke: (paint: c.purple, thickness: 0.8pt))
    if n < 4 { content((x0 + (acc + w / 2) * sc + if n == 3 { 0.16 } else { 0 }, ys.at(n) + 0.2), anchor: "south", lab(size: 8.5pt, fill: c.purple)[#("1", "0.63", "0.40", "0.25").at(n)]) }
    acc = acc + w
    line((x0 + acc * sc, ys.at(n) - 0.15), (x0 + acc * sc, if n < 4 { ys.at(n + 1) + 0.15 } else { -4.6 }), stroke: (paint: c.purple, thickness: 0.5pt, dash: "dotted"))
  }
  let S = 1 / (1 - r)
  line((x0 + S * sc, 0.45), (x0 + S * sc, -5.05), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  content((x0 + S * sc, 0.5), anchor: "south", lab(size: 8.5pt, fill: c.red)[2.7 で頭打ち])
  content((x0, 0.62), anchor: "south-west", lab(size: 8.5pt, fill: c.purple)[ひと回りの時間])
  // 底：熱になる
  rect((cx - 1.65, -5.6), (cx + 1.65, -4.5), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt), radius: 0.08)
  content((cx, -5.05), lab(size: 8.5pt, fill: c.orange)[いちばん下で、\ 粘りけが熱に変える])
})

// 図5.2：エネルギーの分け方（両対数の模式図）。本編 図10.2 と同じ模型（Pope 2000）
//   E(k) = C ε^{2/3} k^{−5/3} f_L(kL) f_η(kη)、C = 1.5、L = 1、η = 10⁻³
#let espec(k) = {
  let fl = calc.pow(k / calc.sqrt(k * k + 6.78), 11 / 3)
  let xe = k * 1e-3
  1.5 * calc.pow(k, -5 / 3) * fl * calc.exp(-5.2 * (calc.pow(calc.pow(xe, 4) + calc.pow(0.4, 4), 0.25) - 0.4))
}
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.0, 0.44)
  let X(lk) = (lk + 0.6) * sx
  let Y(le) = (le + 7.0) * sy
  rect((X(2.55), 0), (X(3.6), Y(0.4)), fill: c.orange-l, stroke: none)
  line((0, 0), (X(3.75), 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(0.7)), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(3.75) + 0.08, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[波数 $k$（細かさ）])
  content((0, Y(0.7) + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$E(k)$])
  let pts = range(0, 161).map(i => { let lk = -0.45 + 3.95 * i / 160; (X(lk), Y(calc.log(espec(calc.pow(10, lk)), base: 10))) }).filter(p => p.at(1) > 0.05)
  line(..pts, stroke: (paint: c.purple, thickness: 1.6pt))
  let (k1, k2) = (0.9, 2.3)
  let e1 = calc.log(espec(calc.pow(10, k1)), base: 10) + 0.75
  line((X(k1), Y(e1)), (X(k2), Y(e1 - 5 / 3 * (k2 - k1))), stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  content((X(1.65) + 0.05, Y(e1 - 5 / 3 * 0.75) + 0.05), anchor: "south-west", lab(size: 8.5pt)[傾き $-5\/3$])
  content((X(0.1), Y(-6.3)), lab(size: 8.5pt)[大きな渦])
  content((X(1.6), Y(-6.3)), lab(size: 8.5pt)[まん中：渡すだけ])
  content((X(3.08), Y(0.0)), lab(size: 8.5pt, fill: c.orange)[熱になる])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：(a) 引っぱると、伸びて、横に縮む（鋼の比 0.29 で描いた。伸びは 30% に大きくした）。(b) ずらすと、直角がくずれる
#let fig61 = {
  let s = 1.7
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let (e, p) = (0.30, 0.29)
    let (w, h) = (s * (1 + e), s * (1 - p * e))
    rect((-w / 2, -h / 2), (w / 2, h / 2), stroke: (paint: c.ink, thickness: 1.1pt), fill: c.gray-l)
    rect((-s / 2, -s / 2), (s / 2, s / 2), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    arr((w / 2 + 0.08, 0), (w / 2 + 0.85, 0), color: c.green, w: 1.4pt)
    arr((-w / 2 - 0.08, 0), (-w / 2 - 0.85, 0), color: c.green, w: 1.4pt)
    content((0, 0), lab(size: 8.5pt)[伸びて、\ 横に縮む])
  })
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let t = 0.2
    let P(x, y) = (x + t * y, y + t * x)
    let h = s / 2
    line(P(-h, -h), P(h, -h), P(h, h), P(-h, h), close: true, stroke: (paint: c.ink, thickness: 1.1pt), fill: c.gray-l)
    rect((-h, -h), (h, h), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    let g = 0.32
    arr((-0.15, h + g), (0.85, h + g), color: c.orange, w: 1.4pt)
    arr((0.15, -h - g), (-0.85, -h - g), color: c.orange, w: 1.4pt)
    arr((h + g, -0.15), (h + g, 0.85), color: c.orange, w: 1.4pt)
    arr((-h - g, 0.15), (-h - g, -0.85), color: c.orange, w: 1.4pt)
    content((0, 0), lab(size: 8.5pt)[直角が\ くずれる])
  })
  grid(columns: (auto, auto), column-gutter: 2.4cm, row-gutter: 6pt, align: center + horizon,
    pa, pb,
    text(size: 8.5pt)[(a) 引っぱる], text(size: 8.5pt)[(b) ずらす])
}

// 図6.2：縦波と横波の粒の並び（変位 A sin kx）。赤は、1つの粒とそのゆれる向き。下の矢印は、鋼の中で同じ時間に進む距離（5.8 : 3.1）
#let fig62 = {
  let L = 6.5
  let k = 2 * calc.pi / 2.6
  let A = 0.17
  let panel(kind) = cetz.canvas(length: 0.93cm, {
    import cetz.draw: *
    let n = 30
    for i in range(0, n + 1) {
      let x0 = i * L / n
      for j in range(0, 5) {
        let y0 = j * 0.3
        let (x, y) = if kind == "L" { (x0 + A * calc.sin(k * x0), y0) } else { (x0, y0 + A * calc.sin(k * x0)) }
        circle((x, y), radius: 0.042, fill: c.sub.lighten(15%), stroke: none)
      }
    }
    // 追いかける1つの粒
    let x0 = 12 * L / n
    let (x, y) = if kind == "L" { (x0 + A * calc.sin(k * x0), 0.6) } else { (x0, 0.6 + A * calc.sin(k * x0)) }
    if kind == "L" {
      line((x0 - 0.42, 0.6), (x0 + 0.42, 0.6), stroke: (paint: c.red, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.4))
    } else {
      line((x0, 0.18), (x0, 1.02), stroke: (paint: c.red, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.4))
    }
    circle((x, y), radius: 0.085, fill: c.red, stroke: none)
    let v = if kind == "L" { 5.8 } else { 3.1 }
    arr((0, -0.5), (v, -0.5), color: c.ink, w: 1.3pt)
    content((v + 0.1, -0.5), anchor: "west", lab(size: 8.5pt)[#v km/s])
    line((0, -0.5), (7.3, -0.5), stroke: none)
  })
  grid(columns: (auto, auto), column-gutter: 0.7cm, row-gutter: 6pt, align: center,
    panel("L"), panel("T"),
    text(size: 8.5pt)[(a) 縦波（押し縮める波）], text(size: 8.5pt)[(b) 横波（ずらす波）])
}

// 図1.2　同じ場所を出て1時間後に測る。温度計は温度の上昇分を示す。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (y, name, dist, rise) in ((1.43, [固定], 0, [0.5 ℃]), (0, [舟], 3, [0.5 ℃ ＋ 0.6 ℃])) {
    let x = 1.6 * dist
    content((-1.43, y + 0.3), lab()[#name])
    line((-0.54, y - 0.2), (5.65, y - 0.2), stroke: 0.75pt + c.blue)
    if dist > 0 {
      line((x - 0.63, y + 0.04), (x - 0.39, y - 0.18), (x + 0.36, y - 0.18), (x + 0.65, y + 0.04), close: true, fill: c.red, stroke: none)
      arr((0, y + 0.12), (x - 0.79, y + 0.12), color: c.red)
      content((2, y + 0.48), lab(fill: c.red)[1時間で 3 km])
    } else {
      line((-0.43, y - 0.18), (-0.43, y + 0.69), (0, y + 0.69), stroke: 1.1pt + c.sub)
    }
    rect((x - 0.06, y + 0.18), (x + 0.06, y + 0.7), radius: 0.055, stroke: 0.7pt + c.ink)
    line((x, y + 0.18), (x, y + 0.18 + (0.5 + dist * 0.2) * 0.4), stroke: 1.4pt + c.red)
    circle((x, y + 0.17), radius: 0.093, fill: c.red, stroke: none)
    content((6.18, y + 0.32), anchor: "west", lab()[#rise])
  }
})
// 図4.1　平行な板の間の定常流。圧力勾配なし。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (y, desc, speed) in ((0, [固定板], [0 m/s]), (2.1, [動く板], [1 m/s])) {
    line((0, y), (7.7, y), stroke: 2.1pt + c.ink)
    content((-0.27, y), anchor: "east", lab()[#desc])
    content((7.95, y), anchor: "west", lab(fill: c.blue)[#speed])
  }
  line((1, 0), (1, 2.1), stroke: 0.5pt + c.sub)
  line((1, 0), (4.68, 2.1), stroke: (paint: c.blue, thickness: 0.65pt, dash: "dashed"))
  for i in range(1, 6) {
    let y = 2.1 * i / 6
    arr((1, y), (1 + 3.68 * i / 6, y), color: c.blue, s: 0.42)
  }
  arr((1, 2.36), (4.68, 2.36), color: c.blue)
  for (x, y, dx) in ((5.37, 1.78, 1.98), (7.35, 0.32, -1.98)) { arr((x, y), (x + dx, y), color: c.orange) }
  content((6.36, 1.05), lab(fill: c.orange)[せん断力])
  content((-0.4, 1.05), anchor: "east", lab()[1 mm])
})
