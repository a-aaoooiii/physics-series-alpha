// 読み物 第44巻の図（CeTZ）
// 曲線はすべて式から描く（図3.3 のイオン化エネルギーだけは、本編 第44巻 図5.2 と同じ実測値）。
// 式と、図に書いた数は checks/check_r44.py で確かめる。
// 色の意味は本編 第44巻と同じ：許される遷移・ボース粒子・入ってくる波・3重項＝青、フェルミ粒子・散乱された波・1重項＝橙、
// 許されないもの＝赤の破線、検出器＝緑。比べる相手（何もないとき、見分けられるとき）＝灰。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ね、下に「何から読むか」の札をつける
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, body, col, fc, h: 0.36) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9pt, weight: "bold", fill: col, body))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // はじめにでは、ゆったり描く（おわりには1ページに収めるため、少し詰める）
  let (y0, y1, y2, y3) = if route { (0, -1.2, -2.75, -4.3) } else { (0, -1.4, -3.25, -5.1) }
  let (x1, x2, x3) = (2.2, 7.1, 12.2)
  let (xa, xb) = (5.75, 8.6)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((x1, y1 - 0.45), (x1, y2 + 0.4), stroke: rt)
    line((x1, y2 - 0.4), (x1, y3 + 0.4), stroke: rt)
    line((x2, y1 - 0.45), (x2, y2 + 0.4), stroke: rt)
    line((x2 - 0.5, y2 - 0.4), (xa, y3 + 0.4), stroke: rt)
    line((x2 + 0.5, y2 - 0.4), (xb, y3 + 0.4), stroke: rt)
    line((x3, y1 - 0.45), (x3, y2 + 0.4), stroke: rt)
    line((x3, y2 - 0.4), (x3, y3 + 0.4), stroke: rt)
  }
  node((x2, y0), 2.6, [準位と状態（これまでの巻）], c.sub, c.gray-l)
  node((x2, y1), 6.6, [矢印（振幅）を足して、2乗する], c.purple, c.purple-l, h: 0.42)
  node((x1, y2), 1.6, [移る速さと寿命], c.blue, c.blue-l)
  node((x1, y3), 1.6, [出る光の色と道], c.blue, c.blue-l)
  node((x2, y2), 1.6, [集まる・避ける], c.orange, c.orange-l)
  node((xa, y3), 0.85, [周期表], c.orange, c.orange-l)
  node((xb, y3), 1.65, [スピンで変わる反発], c.orange, c.orange-l)
  node((x3, y2), 1.6, [飛び散る向き], c.green, c.green-l)
  node((x3, y3), 1.7, [影と、とどまる粒子], c.green, c.green-l)
  line((x2, y0 - 0.4), (x2, y1 + 0.46), stroke: st, mark: mk)
  content((x2 + 0.15, (y0 + y1) / 2), anchor: "west", lab(size: 8.5pt)[揺さぶる、入れかえる、ぶつける])
  let down(x, a, b) = line((x, a), (x, b), stroke: st, mark: mk)
  down(x1, y1 - 0.46, y2 + 0.4)
  down(x2, y1 - 0.46, y2 + 0.4)
  down(x3, y1 - 0.46, y2 + 0.4)
  down(x1, y2 - 0.4, y3 + 0.4)
  down(x3, y2 - 0.4, y3 + 0.4)
  line((x2 - 0.5, y2 - 0.4), (xa, y3 + 0.4), stroke: st, mark: mk)
  line((x2 + 0.5, y2 - 0.4), (xb, y3 + 0.4), stroke: st, mark: mk)
  let dx = if route { 0.38 } else { 0.15 }
  let m1 = (y1 + y2) / 2 - 0.02
  let m2 = (y2 + y3) / 2
  content((x1 + dx, m1), anchor: "west", lab(size: 8.5pt, al: left, w: 2.2cm)[時刻ごとの\ 矢印を足す])
  content((x2 + dx, m1), anchor: "west", lab(size: 8.5pt, al: left, w: 3cm)[入れかえた2つを、\ 足すか引く])
  content((x3 + dx, m1), anchor: "west", lab(size: 8.5pt, al: left, w: 2.2cm)[標的のあちこち\ の波を足す])
  content((x1 + dx, m2), anchor: "west", lab(size: 8.5pt, al: left, w: 1.6cm)[光で\ 揺さぶる])
  content((xa + 0.25 - dx + 0.1, m2), anchor: "east", lab(size: 8.5pt, al: right, w: 1.7cm)[席を下から\ 埋める])
  content((xb - 0.3 + dx, m2), anchor: "west", lab(size: 8.5pt, al: left, w: 1.6cm)[反発を\ 平均する])
  content((x3 + dx, m2), anchor: "west", lab(size: 8.5pt, al: left, w: 2.8cm)[角運動量ごとに、\ ずれを見る])
  // 同じ関係（寿命と幅）
  let yb = if route { y3 - 1.1 } else { y3 - 0.7 }
  line((x1 - 1.6, y2), (x1 - 1.95, y2), (x1 - 1.95, yb), (x3 + 1.95, yb), (x3 + 1.95, y3), (x3 + 1.7, y3), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  content((x2, yb), box(fill: white, inset: (x: 4pt, y: 1pt), lab(size: 8.5pt, fill: c.sub)[同じ関係：幅が細いほど、長くとどまる]))
  if route {
    for (x, t) in ((x1, [光から読む]), (x2 + 0.1, [元素の並びから読む]), (x3, [飛び散り方から読む])) {
      content((x, y3 - 0.65), text(size: 9pt, weight: "bold", fill: c.purple, t))
    }
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((x1, (y1 + y2) / 2), 1)
    tag((x1, (y2 + y3) / 2), 2)
    tag((x2, (y1 + y2) / 2), 3)
    tag((8.1, (y2 + y3) / 2), 4)
    tag((x3, (y1 + y2) / 2), 5)
    tag((x3, (y2 + y3) / 2), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：長さ1の矢印を足す。(a) そろった4本、(b) 90°ずつ回る2本、(c) 90°ずつ回る4本
#let chain(o, n, turn, u, col: c.blue) = {
  // o から、長さ u の矢印を n 本つなぐ。k 本めの向きは turn × k
  let p = o
  for k in range(n) {
    let q = (p.at(0) + u * calc.cos(turn * k), p.at(1) + u * calc.sin(turn * k))
    arr(p, q, color: col, w: 1.3pt)
    p = q
  }
}
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.05
  // (a)
  chain((0, 0.55), 4, 0deg, u)
  arr((0, 0.1), (4 * u, 0.1), color: c.ink, w: 2.2pt, s: 0.75)
  content((2 * u, -0.1), anchor: "north", lab(size: 8.5pt)[合計の長さ $4$、2乗は $16$])
  content((2 * u, 1.45), anchor: "south", text(size: 9pt, weight: "bold")[(a)　調子が合う])
  // (b)
  let xb = 6.1
  chain((xb, 0.1), 2, 90deg, u)
  arr((xb, 0.1), (xb + u, 0.1 + u), color: c.ink, w: 2.2pt, s: 0.75)
  content((xb + u / 2, -0.1), anchor: "north", lab(size: 8.5pt)[長さ $1.4$、2乗は $2$])
  content((xb + u / 2, 1.45), anchor: "south", text(size: 9pt, weight: "bold")[(b)　ずれて、2本])
  // (c)
  let xc = 10.6
  chain((xc, 0.1), 4, 90deg, u)
  circle((xc, 0.1), radius: 0.08, fill: c.ink, stroke: none)
  content((xc + u / 2, -0.1), anchor: "north", lab(size: 8.5pt)[1周して、合計 $0$])
  content((xc + u / 2, 1.45), anchor: "south", text(size: 9pt, weight: "bold")[(c)　ずれて、4本])
})

// 図1.2：遷移確率の山 sin²(Δt/2)/(Δ/2)²。t = 2（橙）と t = 4（青）。下に、びっしり並んだ行き先と、山の幅（最初の0まで）
#let P12(d, t) = if calc.abs(d) < 1e-6 { t * t } else { calc.pow(calc.sin(d * t / 2), 2) / calc.pow(d / 2, 2) }
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.5
  let sy = 0.17
  let P(d, y) = (d * sx, y * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(-10, 0), P(10.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((P(10.4, 0).at(0) + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[調子のずれ $Delta$])
  line(P(0, 0), P(0, 18), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.12, 18 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[移る確率（つながりの強さをそろえて比べる）])
  curve(d => P(d, P12(d, 2)), -9.6, 9.6, n: 300, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(d => P(d, P12(d, 4)), -9.6, 9.6, n: 400, stroke: 1.3pt + c.blue)
  content(P(1.15, 13), anchor: "west", lab(size: 8.5pt, fill: c.blue)[時間 $4$：高さ $16$])
  content(P(2.5, 4), anchor: "west", lab(size: 8.5pt, fill: c.orange)[時間 $2$：高さ $4$])
  // 幅（最初の0まで）
  for (y, w, col, t) in ((-0.32, calc.pi, c.orange, [時間 $2$ で移れる幅]), (-0.62, calc.pi / 2, c.blue, [時間 $4$ で移れる幅])) {
    line((-w * sx, y), (w * sx, y), stroke: 3pt + col)
    content((calc.pi * sx + 0.2, y), anchor: "west", lab(size: 8pt, fill: col)[#t])
  }
  // 行き先（びっしり並んだ状態）
  for k in range(-48, 49) {
    line((k * 0.1, -1.2), (k * 0.1, -0.92), stroke: (paint: c.ink, thickness: 0.5pt))
  }
  content((0, -1.28), anchor: "north", lab(size: 8.5pt)[びっしり並んだ行き先（1本が1つの状態）])
})

// 図1.3：左は残った原子の数（1 ns ごとに1割ずつ）。右は、寿命の短い状態と長い状態から出る光の色の広がり
#let tau13 = -1 / calc.ln(0.9)
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.31
  let sy = 0.0029
  for k in range(21) {
    let n = 1000 * calc.pow(0.9, k)
    rect((k * sx - 0.1, 0), (k * sx + 0.1, n * sy), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.6pt))
  }
  curve(t => (t * sx, 1000 * calc.exp(-t / tau13) * sy), 0, 20.6, n: 120, stroke: 1.2pt + c.blue)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.3, 0), (21.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((21.6 * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[時間])
  content((0, 1000 * sy + 0.5), anchor: "west", lab(size: 8pt, fill: c.sub)[残っている原子の数])
  for k in (0, 5, 10, 15, 20) { content((k * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#k]) }
  content((20.9 * sx, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[ns])
  for (k, t) in ((0, [1000]), (1, [900]), (2, [810]), (3, [729])) {
    content((k * sx + 0.12 + k * 0.03, 1000 * calc.pow(0.9, k) * sy + 0.03), anchor: "south-west", lab(size: 8pt)[#t])
  }
  let y1 = 1000 / calc.e * sy
  line((tau13 * sx, 0), (tau13 * sx, y1 + 0.75), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  content((tau13 * sx + 0.1, y1 + 0.62), anchor: "west", lab(size: 8.5pt, fill: c.orange)[寿命 $tau$：残りは約37%])
  // 右：光の色の広がり 1/(1 + (2x/w)²)
  let ox = 11.0
  let sx2 = 0.62
  let L(x, w) = 1 / (1 + calc.pow(2 * x / w, 2))
  line((ox - 2.9, 0), (ox + 3.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[出る光のエネルギー])
  curve(x => (ox + x * sx2, 2.4 * L(x, 2.4)), -4.5, 4.5, n: 160, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(x => (ox + x * sx2, 2.4 * L(x, 0.6)), -4.5, 4.5, n: 400, stroke: 1.2pt + c.blue)
  content((ox + 0.28, 2.3), anchor: "west", lab(size: 8.5pt, fill: c.blue)[寿命が長い])
  content((ox + 0.98, 1.15), anchor: "west", lab(size: 8.5pt, fill: c.orange)[寿命が短い])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：丸い波（s）と8の字の波（p）を混ぜると偏る。丸い波どうしでは偏らない。
// 波は S = e^{−r}、P = x e^{−r/2}・0.6、大きい丸い波 S2 = 0.55 e^{−r/2}（形を見せるためのもの。長さは規格化していない）。＋は青、−は橙。右はしは2乗（濃さ）
#let S21(x, y) = calc.exp(-calc.sqrt(x * x + y * y))
#let P21(x, y) = 0.6 * x * calc.exp(-calc.sqrt(x * x + y * y) / 2)
#let B21(x, y) = 0.55 * calc.exp(-calc.sqrt(x * x + y * y) / 2)
#let cloud21(o, f, half, n, r, peak, square: false) = {
  import cetz.draw: *
  let d = 2 * half / n
  let h = 2 * r / n
  for i in range(n) {
    for j in range(n) {
      let (a, b) = (-half + (i + 0.5) * d, -half + (j + 0.5) * d)
      if a * a + b * b < 0.95 * half * half {
        let v = f(a, b)
        let s = if square { calc.min(1, v * v / peak) } else { calc.min(1, calc.abs(v) / peak) }
        if s > 0.03 {
          let col = if square { c.ink } else if v > 0 { c.blue } else { c.orange }
          rect((o.at(0) - r + i * h, o.at(1) - r + j * h), (o.at(0) - r + (i + 1) * h + 0.012, o.at(1) - r + (j + 1) * h + 0.012), fill: color.mix((col, s * 88%), (white, 100% - s * 88%)), stroke: none)
        }
      }
    }
  }
  circle(o, radius: r, stroke: (paint: c.line, thickness: 0.6pt))
  line((o.at(0), o.at(1) - r), (o.at(0), o.at(1) + r), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
}
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.72
  let n = 30
  let half = 4.2
  let xs = (1.0, 4.4, 8.4)
  let rows = (
    (2.4, S21, P21, 1.0, 0.45, (a, b) => S21(a, b) + P21(a, b), 1.0, [丸い波（s）], [8の字の波（p）], ([$1$], [$1$]), ([$-1$], [$1$]), ([$0$], [$4$]), [右に寄る], c.blue),
    (0, S21, B21, 1.0, 0.55, (a, b) => S21(a, b) + B21(a, b), 1.6, [丸い波], [大きい丸い波], ([$1$], [$1$]), ([$0.5$], [$0.5$]), ([$2.25$], [$2.25$]), [寄らない], c.red),
  )
  for (y, f, g, pf, pg, s, ps, nf, ng, vf, vg, vs, note, col) in rows {
    cloud21((xs.at(0), y), f, half, n, r, pf)
    cloud21((xs.at(1), y), g, half, n, r, pg)
    cloud21((xs.at(2), y), s, half, n, r, ps, square: true)
    content(((xs.at(0) + xs.at(1)) / 2, y), text(size: 13pt, weight: "bold", fill: c.sub)[＋])
    arr((xs.at(1) + r + 0.2, y), (xs.at(2) - r - 0.2, y), color: c.sub, w: 0.9pt)
    content(((xs.at(1) + xs.at(2)) / 2, y + 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[足して2乗])
    for (x, nm) in ((xs.at(0), nf), (xs.at(1), ng)) { content((x, y + r + 0.08), anchor: "south", lab(size: 8.5pt)[#nm]) }
    content((xs.at(2), y + r + 0.08), anchor: "south", lab(size: 8.5pt)[雲の濃さ])
    for (x, v) in ((xs.at(0), vf), (xs.at(1), vg), (xs.at(2), vs)) {
      content((x - 0.38, y - r - 0.06), anchor: "north", lab(size: 8.5pt)[#v.at(0)])
      content((x + 0.38, y - r - 0.06), anchor: "north", lab(size: 8.5pt)[#v.at(1)])
    }
    content((xs.at(2) + r + 0.25, y), anchor: "west", text(size: 9pt, weight: "bold", fill: col, note))
  }
})

// 図2.2：水素の準位のはしご。3d → 2p → 1s の道（太い青）、ほかの許される遷移（細い青）、許されない 2s → 1s（赤の破線）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let col = (0, 3.0, 6.0)
  let w = 1.7
  let yy = (0, 2.0, 3.15)
  for (n, e) in ((0, [$-13.6$~eV]), (1, [$-3.4$~eV]), (2, [$-1.5$~eV])) {
    content((-0.25, yy.at(n)), anchor: "east", lab(size: 8pt, fill: c.sub)[#e])
  }
  let lv = ((0, 0, "1s"), (0, 1, "2s"), (1, 1, "2p"), (0, 2, "3s"), (1, 2, "3p"), (2, 2, "3d"))
  for (k, n, t) in lv {
    line((col.at(k), yy.at(n)), (col.at(k) + w, yy.at(n)), stroke: 1.5pt + c.ink)
    if k == 0 and n < 2 {
      content((col.at(k) + 0.02, yy.at(n) + 0.06), anchor: "south-west", lab(size: 8.5pt)[#t])
    } else if t == "2p" {
      content((col.at(k) + w - 0.02, yy.at(n) - 0.08), anchor: "north-east", lab(size: 8.5pt)[#t])
    } else {
      content((col.at(k) + w / 2, yy.at(n) + 0.06), anchor: "south", lab(size: 8.5pt)[#t])
    }
  }
  for (k, t) in ((0, [丸い雲（$l = 0$）]), (1, [8の字の雲（$l = 1$）]), (2, [$l = 2$ の雲])) {
    content((col.at(k) + w / 2, -0.3), anchor: "north", lab(size: 8.5pt, fill: c.sub)[#t])
  }
  let thin = (paint: c.blue, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.blue, scale: 0.45)
  line((col.at(1) + 0.25, yy.at(2) - 0.05), (col.at(0) + 1.3, yy.at(1) + 0.06), stroke: thin, mark: mk)
  line((col.at(0) + 1.35, yy.at(2) - 0.05), (col.at(1) + 0.35, yy.at(1) + 0.06), stroke: thin, mark: mk)
  line((col.at(1) + 0.55, yy.at(2) - 0.05), (col.at(0) + 1.0, yy.at(0) + 0.06), stroke: thin, mark: mk)
  let bold = (paint: c.blue, thickness: 2.2pt)
  let mb = (end: "stealth", fill: c.blue, scale: 0.8)
  line((col.at(2) + 0.35, yy.at(2) - 0.06), (col.at(1) + 1.15, yy.at(1) + 0.08), stroke: bold, mark: mb)
  line((col.at(1) + 0.5, yy.at(1) - 0.06), (col.at(0) + 1.45, yy.at(0) + 0.08), stroke: bold, mark: mb)
  content((5.75, 2.5), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$1.89$~eV（赤い光）])
  content((2.95, 0.9), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$10.2$~eV（紫外線）])
  line((col.at(0) + 0.5, yy.at(1) - 0.05), (col.at(0) + 0.5, yy.at(0) + 0.06), stroke: (paint: c.red, thickness: 1pt, dash: "dashed"))
  content((col.at(0) + 0.5, 1.0), lab(size: 12pt, fill: c.red)[×])
  content((col.at(0) + 0.28, 1.0), anchor: "east", lab(size: 8.5pt, fill: c.red)[下りられない])
})

// 図2.3：2つの準位のあいだの、吸収・誘導放出・自然放出（本編 図3.2 と同じ）
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let wave(x0, y0, x1, col) = {
    curve(s => (x0 + (x1 - x0) * s, y0 + 0.09 * calc.sin(2 * calc.pi * 4 * s)), 0, 1, n: 60, stroke: 0.9pt + col)
    line((x1 - 0.05, y0), (x1 + 0.12, y0), stroke: 0.9pt + col, mark: (end: "stealth", fill: col, scale: 0.45))
  }
  for (k, t) in ((0, [吸収]), (1, [誘導放出]), (2, [自然放出])) {
    let x = k * 4.5
    line((x + 1.5, 0), (x + 3.1, 0), stroke: 1.3pt + c.ink)
    line((x + 1.5, 1.4), (x + 3.1, 1.4), stroke: 1.3pt + c.ink)
    content((x + 2.3, -0.3), anchor: "north", text(size: 9pt, weight: "bold")[#t])
  }
  let jump(x, a, b) = {
    circle((x, a), radius: 0.1, fill: c.blue, stroke: none)
    line((x, a + (b - a) * 0.1), (x, a + (b - a) * 0.92), stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  }
  wave(0.1, 0.7, 1.4, c.red)
  jump(2.3, 0, 1.4)
  wave(4.5, 0.7, 5.8, c.red)
  jump(6.8, 1.4, 0)
  wave(7.3, 0.92, 8.2, c.red)
  wave(7.3, 0.48, 8.2, c.red)
  jump(11.3, 1.4, 0)
  wave(11.8, 0.7, 12.7, c.red)
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：上の段は「場所が2つだけの世界」の矢印の表。A = (1, 1)、B = (1, −1)（左, 右）。横が粒子1、縦が粒子2の場所。
//        ① A(x1)B(x2)、② B(x1)A(x2)、①＋②、①−②。
//        下の段は、幅 L の井戸の n = 1、2 に1つずつ入れたときの2乗（横 x1、縦 x2。濃いほど大きい。4つとも同じ目盛り、最大 4.74/L²）
#let W31(k, x, y) = {
  let p1(u) = calc.sqrt(2) * calc.sin(calc.pi * u)
  let p2(u) = calc.sqrt(2) * calc.sin(2 * calc.pi * u)
  let (a, b) = (p1(x) * p2(y), p2(x) * p1(y))
  if k == 0 { a * a } else if k == 1 { b * b } else if k == 2 { 0.5 * (a + b) * (a + b) } else { 0.5 * (a - b) * (a - b) }
}
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let q = 0.66          // 表の1ます
  let s = 2.1           // 地図の1辺
  let gap = 1.6
  let nn = 28
  let yT = 3.1         // 表の下の端
  // (左下, 右下, 左上, 右上)：横が粒子1、縦が粒子2
  let tabs = ((1, 1, -1, -1), (1, -1, 1, -1), (2, 0, 0, -2), (0, 2, -2, 0))
  let cols = (c.sub, c.sub, c.blue, c.orange)
  let names = ([①　並べ方1], [②　入れかえた形], [①＋②　足す], [①−②　引く])
  for k in range(4) {
    let x0 = k * (s + gap)
    let tx = x0 + s / 2 - q
    for (i, v) in tabs.at(k).enumerate() {
      let (cx, cy) = (tx + calc.rem(i, 2) * q, yT + calc.quo(i, 2) * q)
      let f = if k < 2 { white } else { color.mix((cols.at(k), calc.abs(v) * 13%), (white, 100% - calc.abs(v) * 13%)) }
      rect((cx, cy), (cx + q, cy + q), stroke: 0.6pt + c.sub, fill: f)
      content((cx + q / 2, cy + q / 2), text(size: 9.5pt, weight: if v == 0 { "regular" } else { "bold" }, fill: if v == 0 { c.sub } else { c.ink })[$#v$])
    }
    content((x0 + s / 2, yT + 2 * q + 0.1), anchor: "south", text(size: 9pt, weight: "bold", fill: cols.at(k), names.at(k)))
    content((tx + q / 2, yT - 0.07), anchor: "north", lab(size: 8pt, fill: c.sub)[左])
    content((tx + 1.5 * q, yT - 0.07), anchor: "north", lab(size: 8pt, fill: c.sub)[右])
    content((tx - 0.07, yT + q / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[左])
    content((tx - 0.07, yT + 1.5 * q), anchor: "east", lab(size: 8pt, fill: c.sub)[右])
    for i in range(nn) {
      for j in range(nn) {
        let v = calc.min(1, W31(k, (i + 0.5) / nn, (j + 0.5) / nn) / 4.75)
        if v > 0.012 {
          rect((x0 + i * s / nn, j * s / nn), (x0 + calc.min(s, (i + 1) * s / nn + 0.012), calc.min(s, (j + 1) * s / nn + 0.012)), fill: color.mix((cols.at(k), v * 100%), (white, (1 - v) * 100%)), stroke: none)
        }
      }
    }
    rect((x0, 0), (x0 + s, s), stroke: 0.6pt + c.sub)
    line((x0, 0), (x0 + s, s), stroke: (paint: c.ink, thickness: 0.5pt, dash: "dashed"))
    content((x0 + s / 2, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[粒子1の場所])
  }
  content((-0.24, s / 2), angle: 90deg, lab(size: 8pt, fill: c.sub)[粒子2の場所])
})

// 図3.3：左は、席を下から埋める図（ナトリウムの11個まで）。右は、最初のイオン化エネルギー（eV、本編 図5.2 と同じ NIST の値）
#let ie32 = (13.598, 24.587, 5.392, 9.323, 8.298, 11.260, 14.534, 13.618, 17.423, 21.565, 5.139, 7.646, 5.986, 8.152, 10.487, 10.360, 12.968, 15.760, 4.341, 6.113, 6.561, 6.828, 6.746, 6.767, 7.434, 7.902, 7.881, 7.640, 7.726, 9.394, 5.999, 7.899, 9.789, 9.752, 11.814, 14.000)
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 0.44
  let up(x, y) = line((x, y + 0.07), (x, y + b - 0.06), stroke: 0.9pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.32))
  let dn(x, y) = line((x, y + b - 0.07), (x, y + 0.06), stroke: 0.9pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.32))
  // (名前, 列の x, 高さ, 箱の数, 入っている電子の数)
  let shells = (("1s", 0.5, 0.0, 1, 2), ("2s", 0.5, 1.15, 1, 2), ("2p", 1.35, 1.45, 3, 6), ("3s", 0.5, 2.35, 1, 1), ("3p", 1.35, 2.65, 3, 0), ("4s", 0.5, 3.55, 1, 0), ("3d", 3.05, 3.7, 5, 0), ("4p", 1.35, 4.0, 3, 0))
  for (nm, x, y, k, e) in shells {
    for i in range(k) {
      rect((x + i * b, y), (x + (i + 1) * b, y + b), stroke: 0.6pt + c.ink, fill: white)
      let u = if i < calc.min(e, k) { 1 } else { 0 }
      let d = if i < e - k { 1 } else { 0 }
      if u == 1 { up(x + i * b + 0.13, y) }
      if d == 1 { dn(x + i * b + 0.31, y) }
    }
    if nm.ends-with("s") {
      content((x - 0.06, y + b / 2), anchor: "east", lab(size: 8.5pt)[#nm])
    } else {
      content((x + k * b / 2, y + b + 0.07), anchor: "south", lab(size: 8.5pt)[#nm])
    }
  }
  for (y0, y1, t) in ((-0.05, 0.5, [2]), (1.1, 1.95, [8]), (2.3, 3.15, [8]), (3.5, 4.5, [18])) {
    line((5.45, y0), (5.55, y0), (5.55, y1), (5.45, y1), stroke: 0.7pt + c.purple)
    content((5.65, (y0 + y1) / 2), anchor: "west", text(size: 9pt, weight: "bold", fill: c.purple)[#t 席])
  }
  arr((-0.2, 0.0), (-0.2, 4.6), color: c.sub, w: 0.6pt)
  content((-0.2, 4.7), anchor: "south", lab(size: 8pt, fill: c.sub)[高い])
  content((2.6, -0.35), anchor: "north", lab(size: 8.5pt)[ナトリウムの11個の座り方])
  // 右：イオン化エネルギー
  let (ox, sx, sy) = (7.6, 0.158, 0.155)
  let P(z, e) = (ox + z * sx, e * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(P(0, 0), P(38.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, 0), P(0, 27.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox - 0.3, 28 * sy), anchor: "south-west", lab(size: 8pt, fill: c.sub)[電子を1つ取り去るエネルギー（eV）])
  for e in (10, 20) {
    line((ox - 0.05, e * sy), (ox + 0.05, e * sy), stroke: st)
    content((ox - 0.1, e * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#e])
  }
  for z in (2, 10, 18, 36) {
    line((P(z, 0).at(0), -0.05), (P(z, 0).at(0), 0.05), stroke: st)
    content((P(z, 0).at(0), -0.09), anchor: "north", lab(size: 8pt, fill: c.sub)[#z])
  }
  content((ox + 19 * sx, -0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[原子番号（電子の数）])
  line(..range(36).map(i => P(i + 1, ie32.at(i))), stroke: 0.8pt + c.sub)
  for i in range(36) { circle(P(i + 1, ie32.at(i)), radius: 0.04, fill: c.sub, stroke: none) }
  for (z, t) in ((2, "He"), (10, "Ne"), (18, "Ar"), (36, "Kr")) {
    circle(P(z, ie32.at(z - 1)), radius: 0.075, fill: c.purple, stroke: none)
    content((P(z, 0).at(0), ie32.at(z - 1) * sy + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.purple)[#t])
  }
  for (z, t) in ((3, "Li"), (11, "Na"), (19, "K")) {
    circle(P(z, ie32.at(z - 1)), radius: 0.075, fill: c.green, stroke: none)
    content((P(z, 0).at(0), ie32.at(z - 1) * sy - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.green)[#t])
  }
  for (z, t, an, dx) in ((7, "N", "south", -0.04), (8, "O", "north", 0.02)) {
    content((P(z, 0).at(0) + dx, ie32.at(z - 1) * sy + (if z == 7 { 0.09 } else { -0.08 })), anchor: an, lab(size: 8pt, fill: c.sub)[#t])
  }
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：ヘリウムの 1s2s の準位。反発なし −68.0、+J（11.4）、±K（1.2）で1重項 −55.4 と3重項 −57.8。右は実測（本編 図6.1 と同じ）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.23
  let Y(e) = (e + 70) * sy
  let lv(x0, x1, e, col) = line((x0, Y(e)), (x1, Y(e)), stroke: 1.8pt + col)
  let dots = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  lv(0, 1.7, -68.0, c.ink)
  content((0.85, Y(-68.0) - 0.1), anchor: "north", lab(size: 8.5pt)[反発がないとき $-68.0$])
  line((1.7, Y(-68.0)), (2.7, Y(-56.6)), stroke: dots)
  lv(2.7, 4.3, -56.6, c.sub)
  content((3.5, Y(-56.6) + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.sub)[ふつうの反発 $J$])
  line((4.3, Y(-56.6)), (5.2, Y(-55.4)), stroke: dots)
  line((4.3, Y(-56.6)), (5.2, Y(-57.8)), stroke: dots)
  lv(5.2, 6.8, -55.4, c.orange)
  lv(5.2, 6.8, -57.8, c.blue)
  content((6.9, Y(-55.4) + 0.08), anchor: "west", lab(size: 8.5pt, fill: c.orange)[1重項（足す）$+K$：$-55.4$])
  content((6.9, Y(-57.8) - 0.02), anchor: "west", lab(size: 8.5pt, fill: c.blue)[3重項（引く）$-K$：$-57.8$])
  lv(11.7, 13.0, -58.4, c.orange)
  lv(11.7, 13.0, -59.2, c.blue)
  content((12.35, Y(-58.4) + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$-58.4$])
  content((12.35, Y(-59.2) - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$-59.2$])
  content((12.35, Y(-53.4)), anchor: "south", lab(size: 8.5pt, fill: c.sub)[測った値])
  content((3.5, Y(-53.4)), anchor: "south", lab(size: 8.5pt, fill: c.sub)[計算した値（eV）])
  line((11.0, Y(-69.5)), (11.0, Y(-52.4)), stroke: (paint: c.line, thickness: 0.6pt))
})

// 図4.2：フントの規則による 2p の電子の入り方（本編 図6.2 と同じ）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 0.72
  let up(x, y) = line((x, y + 0.12), (x, y + 0.6), stroke: 1.2pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.5))
  let dn(x, y) = line((x, y + 0.6), (x, y + 0.12), stroke: 1.2pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.5))
  let atoms = (([炭素（2個）], (1, 1, 0), (0, 0, 0)), ([窒素（3個）], (1, 1, 1), (0, 0, 0)), ([酸素（4個）], (1, 1, 1), (1, 0, 0)))
  for (k, a) in atoms.enumerate() {
    let (name, u, d) = a
    let x0 = k * 3.9
    for i in range(3) {
      rect((x0 + i * b, 0), (x0 + (i + 1) * b, b), stroke: 0.8pt + c.ink)
      if u.at(i) == 1 { up(x0 + i * b + (if d.at(i) == 1 { 0.23 } else { 0.36 }), 0) }
      if d.at(i) == 1 { dn(x0 + i * b + 0.49, 0) }
    }
    content((x0 + 1.5 * b, b + 0.1), anchor: "south", lab(size: 8.5pt)[#name])
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：散乱の設定（本編 図7.1 と同じ色）。平面波（青）、標的から広がる球面波（橙）、検出器（緑）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for i in range(6) {
    let x = -5.6 + i * 0.5
    line((x, -1.25), (x, 1.25), stroke: 0.9pt + c.blue)
  }
  line((-6.0, 0), (4.6, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((-4.35, 1.35), anchor: "south", lab(size: 8.5pt, fill: c.blue)[まっすぐ来る波])
  for r in (0.5, 1.0, 1.5, 2.0) {
    circle((0, 0), radius: r, stroke: (paint: c.orange, thickness: 1.3pt - r * 0.4pt))
  }
  circle((0, 0), radius: 0.17, fill: c.ink, stroke: none)
  content((-0.1, -0.24), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8.5pt)[標的]))
  let th = 38deg
  line((0, 0), (3.0 * calc.cos(th), 3.0 * calc.sin(th)), stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  let d1 = 3.0
  line((d1 * calc.cos(th - 5deg), d1 * calc.sin(th - 5deg)), (d1 * calc.cos(th + 5deg), d1 * calc.sin(th + 5deg)), stroke: 3.5pt + c.green)
  content((3.2 * calc.cos(th), 3.2 * calc.sin(th)), anchor: "west", lab(size: 8.5pt, fill: c.green)[検出器])
  arc((0, 0), start: 0deg, stop: th, radius: 0.8, anchor: "origin", stroke: 0.7pt + c.ink)
  content((1.15 * calc.cos(19deg), 1.15 * calc.sin(19deg)), box(fill: white, inset: 0.8pt, lab(size: 8.5pt)[$theta$]))
  content((1.75, -1.45), anchor: "west", lab(size: 8.5pt, fill: c.orange)[標的から広がる波])
})

// 図5.2：横に置いた幅 W の弱い棒。4つに分けた部分からの波を足す。右は向きごとの強さ (sin u/u)²、u = πW sinθ/λ（実線 W = 4λ、破線 W = 2λ）
#let I52(th, w) = {
  let u = calc.pi * w * calc.sin(th * 1deg)
  if calc.abs(u) < 1e-6 { 1 } else { calc.pow(calc.sin(u) / u, 2) }
}
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：棒と4本の道
  for i in range(4) { line((-1.5 + i * 0.33, -1.0), (-1.5 + i * 0.33, 1.0), stroke: 0.9pt + c.blue) }
  let th = 30deg
  let q = 0.5
  let (ux, uy) = (calc.cos(th), calc.sin(th))
  for k in range(4) {
    let y = -0.75 + k * q
    rect((-0.08, y - q / 2 + 0.03), (0.08, y + q / 2 - 0.03), fill: c.ink, stroke: none)
    line((0.1, y + 0.1 * uy / ux), (2.6 * ux, y + 2.6 * uy), stroke: (paint: c.orange, thickness: 0.9pt), mark: (end: "stealth", fill: c.orange, scale: 0.4))
  }
  // いちばん上の部分から引いた垂線（破線）と、そこまでの道のりの差（緑）。1本下がるごとに、q sinθ ずつ増える
  let ft(k) = (k * q * uy * ux, 0.75 - k * q + k * q * uy * uy)
  line((0, 0.75), ft(3), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for k in (1, 2, 3) { line((0.09, 0.75 - k * q + 0.09 * uy / ux), ft(k), stroke: 2.4pt + c.green) }
  content((0.32, -1.0), anchor: "north-west", lab(size: 8pt, fill: c.green)[道のりの差（1本ごとに増える）])
  line((-0.32, -0.97), (-0.32, 0.97), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.32, 1.05), anchor: "south", lab(size: 8.5pt)[幅])
  content((0.9, -1.75), anchor: "north", lab(size: 8.5pt)[4つの部分からの波を足す])
  // 右：グラフ
  let (ox, sx, sy) = (5.6, 0.082, 2.6)
  let oy = -1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 0.1, oy), (ox + 95 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 0.1), (ox, oy + 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 0.12, oy + 1.13 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[その向きの強さ（真正面を1として）])
  for a in (0, 30, 60, 90) {
    line((ox + a * sx, oy - 0.05), (ox + a * sx, oy + 0.05), stroke: st)
    content((ox + a * sx, oy - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#a degree$])
  }
  content((ox + 47 * sx, oy - 0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[散乱の角 $theta$])
  curve(a => (ox + a * sx, oy + I52(a, 2) * sy), 0, 90, n: 240, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(a => (ox + a * sx, oy + I52(a, 4) * sy), 0, 90, n: 300, stroke: 1.4pt + c.orange)
  content((ox + 18 * sx, oy + 0.62 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[破線：幅が波長の2倍])
  content((ox + 18 * sx, oy + 0.78 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[実線：幅が波長の4倍])
  for (a, t) in ((14.48, [$14.5 degree$]), (30, [$30 degree$])) {
    circle((ox + a * sx, oy), radius: 0.07, fill: c.ink, stroke: none)
  }
  content((ox + 14.48 * sx, oy - 0.1), anchor: "north", lab(size: 8pt)[$14.5 degree$])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：回っていない波 u(r)（ka = 1）。灰色の破線は標的がないとき sin kr。
// (a) かたい球：sin(k(r − a))。(b) 引き合う井戸（K0 a = 1.2）：中は B sin Kr、外は sin(kr + δ0)、K cot Ka = k cot(ka + δ0)
#let K61 = calc.sqrt(1 + 1.44)
#let d61 = calc.atan(calc.tan(K61 * 1rad) / K61).rad() - 1   // ka + δ0 = arctan(tan(Ka)/K)
#let U61b(x) = if x < 1 { calc.sin(1 + d61) / calc.sin(K61) * calc.sin(K61 * x) } else { calc.sin(x + d61) }
#let U61a(x) = if x < 1 { 0 } else { calc.sin(x - 1) }
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 0.9
  for (k, f, col, ttl, bg) in ((0, U61a, c.orange, [(a)　かたい球：外へ押し出される], c.gray-l), (1, U61b, c.blue, [(b)　引き合う井戸：内へ引きこまれる], c.blue-l)) {
    let x0 = k * 7.1
    let P(x, y) = (x0 + x * sx, y * sy)
    rect(P(0, -1.2), P(1, 1.2), fill: bg, stroke: none)
    line(P(0, 0), P(9.7, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line(P(0, -1.2), P(0, 1.2), stroke: 0.5pt + c.sub)
    content((P(9.7, 0).at(0) + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
    content(P(0.5, -1.25), anchor: "north", lab(size: 8pt, fill: c.sub)[標的])
    curve(x => P(x, calc.sin(x)), 0, 9.3, n: 160, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
    curve(x => P(x, f(x)), 0, 9.3, n: 279, stroke: 1.4pt + col)
    content(P(5.1, -1.72), anchor: "north", lab(size: 8.5pt)[#ttl])
    let sh = if k == 0 { 1 } else { -d61 }
    line(P(7.854, 1.13), P(7.854 + sh, 1.13), stroke: 1.1pt + col, mark: (end: "stealth", fill: col, scale: 0.45))
  }
  content((7.854 * sx + 0.35, 1.13 * sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.orange)[球の半径のぶん])
  content((7.1 + 7.854 * sx - 0.2, 1.13 * sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[内へ])
})

// 図6.2：標的のうしろの影（模式図。本編 図10.1 と同じ）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0.25, -0.42), (4.9, 0.42), fill: c.gray-l, stroke: none)
  for i in range(5) {
    let x = -4.2 + i * 0.5
    line((x, -1.35), (x, 1.35), stroke: 0.9pt + c.blue)
  }
  content((-3.2, 1.45), anchor: "south", lab(size: 8.5pt, fill: c.blue)[まっすぐ来る波])
  for r in (0.65, 1.2) { circle((0, 0), radius: r, stroke: (paint: c.orange, thickness: 0.9pt)) }
  content((0.1, 1.32), anchor: "south", lab(size: 8.5pt, fill: c.orange)[標的から広がる波])
  circle((0, 0), radius: 0.15, fill: c.ink, stroke: none)
  content((0, -0.2), anchor: "north", lab(size: 8.5pt)[標的])
  content((3.0, 0), anchor: "center", text(size: 9pt, weight: "bold", fill: c.sub)[影])
  line((5.0, -1.5), (5.0, 1.5), stroke: 1.2pt + c.ink)
  line((5.9, -1.5), (5.9, 1.5), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  let prof = range(0, 61).map(i => {
    let y = -1.5 + i * 0.05
    (5.0 + 0.9 * (1 - 0.45 * calc.exp(-y * y / 0.16)), y)
  })
  line(..prof, stroke: 1.4pt + c.blue)
  content((5.95, 1.05), anchor: "west", lab(size: 8.5pt, fill: c.sub)[標的がないとき])
  arr((6.35, 0), (5.62, 0), color: c.ink, w: 0.7pt, s: 0.4)
  content((6.4, 0), anchor: "west", lab(size: 8.5pt, al: left, w: 3cm)[へこみの分が、\ 横へ散らされた数])
  content((5.0, -1.58), anchor: "north", lab(size: 8.5pt)[スクリーン])
})

// 図6.3：半径 1 nm の殻（g = 20）に電子をぶつける。左は模式図。右は回っていない波の sin²δ0（橙）、殻の中の波の強さ（青）、通りぬけられない球の sin²(ka)（灰の破線）。
// cot(ka + δ0) = cot ka + g/(ka)。横軸は E = 0.0381 (ka)² eV。
// 中の波の強さは、外の波 sin(kr + δ0) を1としたとき 1/(sin²x + (cos x + g sin x/x)²)（x = ka）。いちばん強いところ（0.3420 eV で 46.5）で割って描く。
// 半分の高さの幅は、青が 0.0094 eV（Γ と同じ）、橙が 0.0119 eV（殻の表面ではね返る波が重なって、左へふくらむ）
#let g63 = 20
#let S63(E) = {
  let x = calc.sqrt(E / 0.0381)
  let co = calc.cos(x) / calc.sin(x) + g63 / x
  let th = calc.atan2(co, 1).rad()   // cot Θ = co、0 < Θ < π
  calc.pow(calc.sin(th - x), 2)
}
#let H63(E) = calc.pow(calc.sin(calc.sqrt(E / 0.0381)), 2)
#let A63(E) = {
  let x = calc.sqrt(E / 0.0381)
  1 / (calc.pow(calc.sin(x), 2) + calc.pow(calc.cos(x) + g63 * calc.sin(x) / x, 2)) / 46.54
}
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：殻の中で往復する電子
  circle((0, 0), radius: 1.25, stroke: 2.2pt + c.ink, fill: c.blue-l)
  arr((-2.5, 0), (-1.4, 0), color: c.blue, w: 1.3pt)
  content((-2.5, 0.12), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[電子])
  for (y, a, b) in ((0.36, -1.02, 1.02), (0.0, 1.08, -1.08), (-0.36, -1.02, 1.02)) {
    arr((a, y), (b, y), color: c.blue, w: 1pt, s: 0.45)
  }
  arr((1.4, 0), (2.2, 0), color: c.orange, w: 1.1pt, s: 0.45)
  arr((1.4 * calc.cos(50deg), 1.4 * calc.sin(50deg)), (2.2 * calc.cos(50deg), 2.2 * calc.sin(50deg)), color: c.orange, w: 1.1pt, s: 0.45)
  arr((1.4 * calc.cos(50deg), -1.4 * calc.sin(50deg)), (2.2 * calc.cos(50deg), -2.2 * calc.sin(50deg)), color: c.orange, w: 1.1pt, s: 0.45)
  content((0, -1.45), anchor: "north", lab(size: 8.5pt)[殻（半径 1 nm）])
  // 右：共鳴の山
  let (ox, oy, sx, sy) = (4.4, -1.3, 32.0, 2.5)
  let E0 = 0.24
  let E1 = 0.445
  let Q(E, y) = (ox + (E - E0) * sx, oy + y * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 0.1, oy), (Q(E1, 0).at(0) + 0.5, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 0.1), (ox, oy + 1.17 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 0.12, oy + 1.17 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[強さ（どちらも、最大を1として）])
  for (E, t) in ((0.25, [0.25]), (0.30, [0.30]), (0.35, [0.35]), (0.40, [0.40])) {
    line((Q(E, 0).at(0), oy - 0.05), (Q(E, 0).at(0), oy + 0.05), stroke: st)
    content((Q(E, 0).at(0), oy - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  content((Q(0.345, 0).at(0), oy - 0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[電子のエネルギー（eV）])
  curve(E => Q(E, H63(E)), E0, E1, n: 120, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  curve(E => Q(E, S63(E)), E0, E1, n: 900, stroke: 1.4pt + c.orange)
  curve(E => Q(E, A63(E)), E0, E1, n: 900, stroke: 1.4pt + c.blue)
  let Er = 0.3420   // 中の波がいちばん強いところ
  let Ga = 0.0095
  line(Q(Er - Ga / 2, 0.5), Q(Er + Ga / 2, 0.5), stroke: 1.6pt + c.red)
  line(Q(Er + Ga / 2 + 0.001, 0.5), Q(Er + 0.017, 0.6), stroke: (paint: c.red, thickness: 0.5pt))
  content(Q(Er + 0.018, 0.61), anchor: "west", lab(size: 8.5pt, fill: c.red)[幅 $Gamma = 0.0095$~eV])
  content(Q(Er + 0.005, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.blue)[殻の中の波の強さ])
  content(Q(0.262, 0.52), anchor: "west", lab(size: 8.5pt, fill: c.orange)[散乱の強さ])
  content(Q(0.378, 0.2), anchor: "west", lab(size: 8pt, fill: c.sub)[通りぬけられない球])
})

// 図3.2　同じ空間軌道でのスピン状態の占有
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, allowed) in ((0, true), (6.8, false)) {
    for (k, label) in ([上向き], [下向き]).enumerate() {
      let u = x + k * 2.24
      let wrong = not allowed and k == 0
      content((u, 1.62), lab[#label])
      rect((u - 1.06, 0), (u + 1.06, 1.29), radius: 0.08, fill: if wrong { c.red-l } else { c.gray-l },
        stroke: if wrong { (paint: c.red, thickness: 1pt, dash: "dashed") } else { 0.7pt + c.sub })
      if allowed {
        arr((u, 0.22 + k * 0.84), (u, 1.06 - k * 0.84), color: c.orange, w: 1.6pt)
      } else if wrong {
        for dx in (-0.27, 0.27) { arr((u + dx, 0.22), (u + dx, 1.06), color: c.orange, w: 1.6pt) }
      } else { content((u, 0.64), lab(fill: c.sub)[空席]) }
    }
    content((x + 1.12, -0.42), lab(fill: if allowed { c.ink } else { c.red }, if allowed { [異なる状態　入れる] } else { [同じ状態　入れない] }))
  }
})

// 図5.3　波数ベクトルの差と、フーリエ成分の波長。長さは入射波長を単位とする。
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (o, th) in ((0, 30deg), (6.55, 90deg)) {
    let k = 2.6
    let dest = (o + k * calc.cos(th), k * calc.sin(th))
    let length = 1 / (2 * calc.sin(th / 2))
    arr((o, 0), (o + k, 0), color: c.blue, w: 1.35pt)
    arr((o, 0), dest, color: c.orange, w: 1.35pt)
    arr((o + k, 0), dest, color: c.green, w: 1pt)
    curve(t => (o + 0.62 * calc.cos(t), 0.62 * calc.sin(t)), 0deg, th, stroke: 0.6pt + c.sub)
    content((o + 1.21 * calc.cos(th / 2), 1.21 * calc.sin(th / 2)), lab(size: 8pt, if th == 30deg { [30°] } else { [90°] }))
    content((o + k / 2, -0.33), lab(fill: c.blue)[入射波])
    content((dest.first() - 0.02, dest.last() + 0.35), lab(fill: c.orange)[散乱波])
    content((o + k * (1 + calc.cos(th)) / 2 + 0.3, dest.last() / 2 + 0.15), anchor: "west", lab(fill: c.green)[$bold(q)$])
    content((o + 3.72, 2.44), lab[対応する長さ])
    line((o + 3.72 - length / 2, 1.58), (o + 3.72 + length / 2, 1.58), stroke: 1.6pt + c.sub)
    content((o + 3.72, 2.02), lab[約 #calc.round(length, digits: 2) 波長])
  }
})
