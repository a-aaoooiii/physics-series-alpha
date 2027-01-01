// 読み物 第50巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r50.py で確かめる。
// 色の意味（章をまたいで変えない）：正のエネルギーと電子＝青、負のエネルギーと穴（陽電子）＝赤、光＝橙の実線（波線）、
// 遅い粒子の近似・ならしたもの＝橙の破線、磁場＝緑、スピン＝紫、そのほか（軌道、ブランコ、客、直しの棒）＝黒と灰。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let axst = (paint: c.sub, thickness: 0.5pt)
#let axmk = (end: "stealth", fill: c.sub, scale: 0.4)
// 何行かの小さな文字（行のあきを詰め、字下げをしない）
#let ml(body, size: 8pt, fill: c.ink, al: center) = { set par(leading: 0.55em, first-line-indent: 0em, justify: false); align(al, lab(size: size, fill: fill, body)) }
// 光の波線（a から b へ）
#let wavy(a, b, amp: 0.07, waves: 6, w: 1.0pt) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let len = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / len, dy / len)
  let n = 120
  let pts = range(n + 1).map(i => {
    let t = (len - 0.15) * i / n
    let s = amp * calc.sin(2 * calc.pi * waves * i / n)
    (a.at(0) + ux * t - uy * s, a.at(1) + uy * t + ux * s)
  })
  cetz.draw.line(..pts, stroke: w + c.orange)
  arr((b.at(0) - ux * 0.25, b.at(1) - uy * 0.25), b, color: c.orange, w: w, s: 0.5)
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let node(x0, y0, x1, y1, body, col, fc) = {
    rect((x0, y0), (x1, y1), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(((x0 + x1) / 2, (y0 + y1) / 2), body)
  }
  let b(body, col, size: 9pt) = { set par(leading: 0.5em, first-line-indent: 0em); align(center, text(size: size, weight: "bold", fill: col, body)) }
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt(w) = (paint: c.purple.transparentize(45%), thickness: w, cap: "round", join: "round")
    line((2.5, 0), (4.05, 0), stroke: rt(5pt))
    line((5.55, 0.72), (5.55, 1.85), (7.4, 1.85), stroke: rt(3pt))
    line((10.7, 1.85), (11.3, 2.4), stroke: rt(3pt))
    line((10.7, 1.85), (11.3, 1.3), stroke: rt(3pt))
    line((5.55, -0.72), (5.55, -1.85), (7.4, -1.85), stroke: rt(5pt))
    line((9.0, 1.3), (9.0, -1.3), stroke: rt(3pt))
    line((10.7, -1.85), (11.3, -1.85), stroke: rt(8pt))
  }
  // 矢印
  line((2.56, 0), (3.98, 0), stroke: st, mark: mk)
  content((3.28, 0.12), anchor: "south", ml[波の式に\ する])
  line((5.55, 0.76), (5.55, 1.85), (7.33, 1.85), stroke: st, mark: mk)
  content((5.42, 1.3), anchor: "east", ml(al: right)[平方根を、\ 行列で開く])
  line((5.55, -0.76), (5.55, -1.85), (7.33, -1.85), stroke: st, mark: mk)
  content((5.42, -1.3), anchor: "east", ml(al: right)[符号が、\ 2つある])
  line((10.74, 1.87), (11.24, 2.36), stroke: st, mark: mk)
  line((10.74, 1.83), (11.24, 1.34), stroke: st, mark: mk)
  line((9.0, 1.24), (9.0, -1.23), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"), mark: mk)
  content((9.16, 0.25), anchor: "west", ml(al: left)[マイナスは、\ まだ残る])
  line((10.76, -1.85), (11.24, -1.85), stroke: st, mark: mk)
  content((10.85, -2.5), anchor: "north", ml[全部埋めて、1つ抜く（1つの状態に1個だけ）])
  line((12.65, -1.24), (12.65, -0.55), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"), mark: mk)
  content((12.65, -0.28), text(size: 11pt, weight: "bold", fill: c.sub)[？])
  content((12.5, -0.88), anchor: "east", ml[粒子の数が変わる])
  // 箱
  node(0, -0.65, 2.5, 0.65, b([相対論の\ エネルギーの式\ $E^2 = p^2 + m^2$], c.ink), c.ink, c.gray-l)
  node(4.05, -0.72, 7.05, 0.72, { set par(leading: 0.5em, first-line-indent: 0em); align(center)[#b([クライン-ゴルドン\ 方程式], c.ink) #v(-5pt) #lab(size: 8pt, fill: c.sub)[スピンのない粒子]] }, c.ink, c.gray-l)
  node(7.4, 1.3, 10.7, 2.4, { set par(leading: 0.5em, first-line-indent: 0em); align(center)[#b([ディラック方程式], c.ink) #v(-5pt) #lab(size: 8pt, fill: c.sub)[4つの成分]] }, c.ink, c.gray-l)
  node(7.4, -2.4, 10.7, -1.3, { set par(leading: 0.5em, first-line-indent: 0em); align(center)[#b([負のエネルギー], c.red) #v(-5pt) #lab(size: 8pt, fill: c.red)[捨てられない、底がない]] }, c.red, c.red-l)
  node(11.3, 2.07, 14.0, 2.73, b([スピン $1 \/ 2$], c.purple, size: 8.5pt), c.purple, c.purple-l)
  node(11.3, 0.97, 14.0, 1.63, b([$g = 2$、3つの直し], c.purple, size: 8.5pt), c.purple, c.purple-l)
  node(11.3, -2.4, 14.0, -1.3, { set par(leading: 0.5em, first-line-indent: 0em); align(center)[#text(size: 9pt, weight: "bold")[#text(fill: c.blue)[電子]と#text(fill: c.red)[陽電子]] #v(-5pt) #lab(size: 8pt)[1組ででき、消える]] }, c.blue, c.blue-l)
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((3.28, -0.35), 1)
    tag((7.4, -1.3), 2)
    tag((7.4, 2.4), 3)
    tag((11.3, 2.73), 4)
    tag((11.3, 0.97), 5)
    tag((11.3, -1.3), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：エネルギーと運動量（質量を単位）。相対論 √(1 + p²)（青）、遅い粒子の式 1 + p²/2（橙の破線）、光 p（灰の破線）。
// 点は、運動エネルギー 1 MeV の電子（p/m = 2.78、E/m = 2.96）
#let p1MeV = 2.783
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.7, 0.92)
  xy-axes(x0: 0, x1: 3.3, y0: 0, y1: 4.3, sx: sx, sy: sy, xt: (1, 2, 3), yt: (1, 2, 3, 4), xl: [運動量 $p \/ m$], yl: [エネルギー $E \/ m$])
  fplot(x => x, 0, 3.25, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(x => 1 + x * x / 2, 0, 2.57, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  fplot(x => calc.sqrt(1 + x * x), 0, 3.25, sx: sx, sy: sy, stroke: 1.4pt + c.blue)
  content((3.32 * sx, 3.42 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[相対論 $sqrt(p^2 + m^2)$])
  content((3.32 * sx, 3.02 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[光 $E = p$])
  content((2.5 * sx, 4.32 * sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[遅い粒子の式 $m + p^2 \/ (2 m)$])
  circle((p1MeV * sx, calc.sqrt(1 + p1MeV * p1MeV) * sy), radius: 0.08, fill: c.blue, stroke: none)
  line((p1MeV * sx, 0), (p1MeV * sx, calc.sqrt(1 + p1MeV * p1MeV) * sy - 0.1), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  content((p1MeV * sx - 0.1, 0.42), anchor: "east", lab(size: 8pt, fill: c.blue)[1 MeV の電子])
})

// 図1.2：上は、外から見た矢印（1コマに 70° ずつ時計回り）。下は、速い回転（1コマに 60°）に乗って見た矢印（10° ずつ）。
// 本物の比は 7 対 1 ではなく、水素原子の電子で約4万対1
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 1.18
  let R = 0.45
  for (row, step, col, name) in ((1, 70, c.blue, [外から見る]), (0, 10, c.blue, [速い回転に\ 乗って見る])) {
    let y = row * 1.35
    content((-0.75, y), anchor: "east", ml(al: right, size: 8.5pt, name))
    for k in range(9) {
      let x = k * dx
      let a = -step * k * 1deg
      circle((x, y), radius: R, fill: white, stroke: 0.5pt + c.line)
      arr((x, y), (x + R * calc.cos(a), y + R * calc.sin(a)), color: col, w: 1.4pt, s: 0.45)
    }
  }
  line((-0.4, -0.72), (8 * dx + 0.5, -0.72), stroke: axst, mark: axmk)
  content((8 * dx + 0.58, -0.72), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：ブランコの写真2枚。同じ位置（つり下げたところから 12° 傾く）で、動く向きが逆。うすい絵は、少しあと
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 4.7
  let H = 2.75
  let L = 1.85
  let swing(ox, deg, col, w) = {
    let (px, py) = (ox + W / 2, H - 0.35)
    let a = deg * 1deg
    let p = (px + L * calc.sin(a), py - L * calc.cos(a))
    line((px, py), p, stroke: w + col)
    let (ux, uy) = (calc.cos(a), calc.sin(a))
    line((p.at(0) - 0.32 * ux, p.at(1) - 0.32 * uy), (p.at(0) + 0.32 * ux, p.at(1) + 0.32 * uy), stroke: (w + 1.6pt) + col)
  }
  for (ox, sgn, t) in ((0, 1, [右へ動いている途中]), (6.0, -1, [左へ動いている途中])) {
    rect((ox, 0), (ox + W, H), fill: white, stroke: 0.8pt + c.sub, radius: 2pt)
    line((ox + 1.2, H - 0.35), (ox + W - 1.2, H - 0.35), stroke: 1.6pt + c.sub)
    swing(ox, 12 + sgn * 24, c.line, 0.8pt)
    let p = (ox + W / 2 + L * calc.sin(12deg), H - 0.35 - L * calc.cos(12deg))
    swing(ox, 12, c.ink, 1.1pt)
    circle(p, radius: 0.075, fill: c.ink, stroke: none)
    let y = 0.24
    arr((p.at(0), y), (p.at(0) + sgn * 1.05, y), color: c.ink, w: 1.3pt)
    content((ox + W / 2, -0.12), anchor: "north", lab(size: 8.5pt, t))
  }
})

// 図2.2：止めて放した波 cos mt（上）は、時計回りの矢印（青、長さ 1/2）と反時計回りの矢印（赤、長さ 1/2）の和（下）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 10.8 / 360
  let sy = 0.72
  let yc = -1.75
  let ys = -2.62
  let U = 0.92 // 長さ 1 の矢印
  line((0, 0), (360 * sx + 0.55, 0), stroke: axst, mark: axmk)
  line((0, -sy - 0.12), (0, sy + 0.3), stroke: axst, mark: axmk)
  content((360 * sx + 0.63, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$m t$])
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((-0.12, -sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-1$])
  curve(d => (d * sx, calc.cos(d * 1deg) * sy), 0, 360, n: 120, stroke: 1.3pt + c.ink)
  content((0.45, sy + 0.12), anchor: "south-west", lab(size: 8.5pt)[波 $cos m t$])
  for k in range(7) {
    let d = 60 * k
    let x = d * sx
    circle((x, calc.cos(d * 1deg) * sy), radius: 0.07, fill: c.ink, stroke: none)
    line((x, calc.cos(d * 1deg) * sy - 0.1), (x, yc + 0.5), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
    circle((x, yc), radius: U / 2, fill: white, stroke: 0.5pt + c.line)
    let off = if calc.rem(d, 180) == 0 { 0.045 } else { 0 }
    arr((x, yc + off), (x + U / 2 * calc.cos(-d * 1deg), yc + off + U / 2 * calc.sin(-d * 1deg)), color: c.blue, w: 1.3pt, s: 0.4)
    arr((x, yc - off), (x + U / 2 * calc.cos(d * 1deg), yc - off + U / 2 * calc.sin(d * 1deg)), color: c.red, w: 1.3pt, s: 0.4)
    line((x, ys - 0.1), (x, ys + 0.1), stroke: 0.5pt + c.sub)
    arr((x, ys), (x + U * calc.cos(d * 1deg), ys), color: c.ink, w: 1.5pt, s: 0.45)
    content((x, ys - 0.2), anchor: "north", lab(size: 8pt, fill: c.sub)[$#d degree$])
  }
  content((-0.72, yc), anchor: "east", ml(al: right)[#text(fill: c.blue)[正の半分]と\ #text(fill: c.red)[負の半分]])
  content((-0.72, ys), anchor: "east", lab(size: 8pt)[足すと])
})

// 図2.3：エネルギーの範囲。E ≥ m（青）と E ≤ −m（赤）、あいだのすき間 2m。光を出しながら、どこまでも落ちる
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 5.4
  rect((0, 0.75), (W, 2.0), fill: c.blue-l, stroke: none)
  rect((0, -2.35), (W, -0.75), fill: c.red-l, stroke: none)
  line((0, 0.75), (W, 0.75), stroke: 1pt + c.blue)
  line((0, -0.75), (W, -0.75), stroke: 1pt + c.red)
  line((-0.35, -2.5), (-0.35, 2.25), stroke: axst, mark: axmk)
  content((-0.35, 2.3), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  content((W + 0.12, 0.75), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$m$])
  content((W + 0.12, -0.75), anchor: "west", lab(size: 8.5pt, fill: c.red)[$-m$])
  line((W + 0.95, 0.75), (W + 0.95, -0.75), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((W + 1.08, 0), anchor: "west", lab(size: 8.5pt)[すき間 $2 m$])
  content((0.15, 1.7), anchor: "west", lab(size: 8.5pt, fill: c.blue)[正のエネルギー])
  content((0.15, -2.1), anchor: "west", lab(size: 8.5pt, fill: c.red)[負のエネルギー])
  content((W + 0.12, -2.1), anchor: "west", lab(size: 8.5pt, fill: c.red)[ずっと下まで続く])
  let x0 = 2.1
  circle((x0, 1.05), radius: 0.09, fill: c.blue, stroke: none)
  arr((x0, 0.93), (x0 + 0.3, -1.0), color: c.ink, w: 0.9pt, s: 0.45)
  arr((x0 + 0.36, -1.06), (x0 + 0.6, -1.58), color: c.ink, w: 0.9pt, s: 0.45)
  arr((x0 + 0.66, -1.64), (x0 + 0.9, -2.2), color: c.ink, w: 0.9pt, s: 0.45)
  wavy((x0 + 0.25, 0.0), (x0 + 1.75, 0.22), waves: 5)
  wavy((x0 + 0.6, -1.3), (x0 + 1.95, -1.12), waves: 4)
  wavy((x0 + 0.9, -1.9), (x0 + 2.25, -1.72), waves: 4)
  content((x0 + 1.85, 0.24), anchor: "west", lab(size: 8.5pt, fill: c.orange)[光])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：左は 3-4-5 の直角三角形。右は (3a + 4b)² の4つのます。9a² と 16b² だけを残し、12ab と 12ba を消したい
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  line((0, 0), (4 * s, 0), (4 * s, 3 * s), close: true, fill: c.gray-l, stroke: 1.1pt + c.ink)
  line((0, 0), (4 * s, 3 * s), stroke: 2pt + c.blue)
  line((4 * s - 0.2, 0), (4 * s - 0.2, 0.2), (4 * s, 0.2), stroke: 0.6pt + c.ink)
  content((2 * s, -0.12), anchor: "north", lab(size: 8.5pt)[質量 $m = 4$])
  content((4 * s + 0.1, 1.5 * s), anchor: "west", lab(size: 8.5pt)[運動量 $p = 3$])
  content((2 * s - 0.15, 1.5 * s + 0.12), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$E = 5$])
  let (ox, w, h) = (7.2, 1.75, 0.85)
  let cells = ((0, 1, $9 a^2$, true), (1, 1, $12 a b$, false), (0, 0, $12 b a$, false), (1, 0, $16 b^2$, true))
  for (i, j, t, keep) in cells {
    rect((ox + i * w, j * h), (ox + (i + 1) * w, (j + 1) * h), fill: if keep { white } else { c.gray-l }, stroke: 0.8pt + c.sub)
    if not keep {
      line((ox + i * w + 0.25, j * h + 0.14), (ox + (i + 1) * w - 0.25, (j + 1) * h - 0.14), stroke: 1.2pt + c.sub.lighten(55%))
      line((ox + i * w + 0.25, (j + 1) * h - 0.14), (ox + (i + 1) * w - 0.25, j * h + 0.14), stroke: 1.2pt + c.sub.lighten(55%))
    }
    content((ox + (i + 0.5) * w, (j + 0.5) * h), text(size: 10pt, t))
  }
  content((ox + 0.5 * w, 2 * h + 0.1), anchor: "south", lab(size: 9pt)[$3 a$])
  content((ox + 1.5 * w, 2 * h + 0.1), anchor: "south", lab(size: 9pt)[$4 b$])
  content((ox - 0.12, 1.5 * h), anchor: "east", lab(size: 9pt)[$3 a$])
  content((ox - 0.12, 0.5 * h), anchor: "east", lab(size: 9pt)[$4 b$])
  content((ox + 2 * w + 0.15, 1.5 * h), anchor: "west", lab(size: 8pt, fill: c.sub)[× は消したい])
  content((ox + w, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[残りは $9 + 16 = 25$])
})

// 図3.2：(2, 1) という組に、σ_z（2つ目の符号を変える）と σ_x（入れかえる）を、順番を変えてほどこす。答えは (−1, 2) と (1, −2)
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.33
  let r = 0.88
  let gap = 4.0
  let panel(ox, oy, v, bold: false) = {
    line((ox - r, oy), (ox + r, oy), stroke: axst, mark: axmk)
    line((ox, oy - r), (ox, oy + r), stroke: axst, mark: axmk)
    arr((ox, oy), (ox + v.at(0) * s, oy + v.at(1) * s), color: c.ink, w: if bold { 2pt } else { 1.4pt }, s: 0.5)
  }
  let sg(k) = if k < 0 { $-#calc.abs(k)$ } else { $#k$ }
  for (row, seq, ops) in (
    (1, ((2, 1), (2, -1), (-1, 2)), ([$sigma_z$], [2つ目の\ 符号を変える], [$sigma_x$], [入れかえる])),
    (0, ((2, 1), (1, 2), (1, -2)), ([$sigma_x$], [入れかえる], [$sigma_z$], [2つ目の\ 符号を変える])),
  ) {
    let oy = row * 2.0
    for (k, v) in seq.enumerate() {
      let ox = k * gap
      panel(ox, oy, v, bold: k == 2)
      content((ox - 0.1, oy - 0.55), anchor: "east", lab(size: 9pt)[$(#sg(v.at(0)), #sg(v.at(1)))$])
      if k < 2 {
        arr((ox + 1.45, oy + 0.1), (ox + gap - 1.1, oy + 0.1), color: c.sub, w: 0.9pt)
        content((ox + (0.35 + gap) / 2, oy + 0.2), anchor: "south", ml(size: 8.5pt)[#text(size: 10pt, ops.at(2 * k))\ #ops.at(2 * k + 1)])
      }
    }
  }
  line((2 * gap + 1.2, 2.0), (2 * gap + 1.4, 2.0), (2 * gap + 1.4, 0), (2 * gap + 1.2, 0), stroke: 0.7pt + c.sub)
  content((2 * gap + 1.55, 1.0), anchor: "west", ml(size: 8.5pt)[足すと\ $(0, 0)$])
})

// 図3.3：動ける向きの数ごとに、要る行列の数と、行列の大きさ（＝波の成分の数）
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.12
  let grid-icon(x, y, n) = {
    let a = 0.21
    let s = n * a
    for i in range(n) { for j in range(n) { rect((x - s / 2 + i * a, y - s / 2 + j * a), (x - s / 2 + (i + 1) * a, y - s / 2 + (j + 1) * a), fill: c.gray-l, stroke: 0.6pt + c.ink) } }
  }
  for (x, t) in ((1.3, [動ける向き]), (5.15, [式に入るもの]), (8.55, [要る行列]), (10.95, [行列の大きさ]), (13.1, [波の成分])) {
    content((x, 3 * h + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.sub, t))
  }
  line((0, 3 * h), (14, 3 * h), stroke: 0.8pt + c.sub)
  let rows = (
    ([1本の線の上], ($p_x$, $m$), 2, 2),
    ([面の上], ($p_x$, $p_y$, $m$), 3, 2),
    ([空間の中], ($p_x$, $p_y$, $p_z$, $m$), 4, 4),
  )
  for (k, (nm, items, nmat, size)) in rows.enumerate() {
    let y = (2.5 - k) * h
    if k == 2 { rect((0, y - h / 2), (14, y + h / 2), fill: c.gray-l, stroke: none) }
    content((1.3, y), lab(size: 9pt, nm))
    for (i, it) in items.enumerate() {
      let x = 3.55 + i * 0.86
      rect((x - 0.36, y - 0.25), (x + 0.36, y + 0.25), radius: 0.08, fill: white, stroke: 0.7pt + c.sub)
      content((x, y), text(size: 9pt, it))
    }
    content((8.55, y), text(size: 9.5pt, weight: "bold", str(nmat) + "つ"))
    grid-icon(10.35, y, size)
    content((10.95, y), anchor: "west", lab(size: 8.5pt, str(size) + "行" + str(size) + "列"))
    content((13.1, y), text(size: 9.5pt, weight: "bold", str(size) + "つ"))
    line((0, y - h / 2), (14, y - h / 2), stroke: 0.5pt + c.line)
  }
})

// 図3.4：同じ行列の2つの固有ベクトル。入力から2つの項と出力を計算する。
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (i, t) in ([入力], [$3 sigma_x$ の分], [$4 sigma_z$ の分], [出力], [倍率]).enumerate() {
    content((i * 2.72, 1.64), lab(fill: c.sub, t))
  }
  for (y, a, b, col) in ((0.85, 3, 1, c.blue), (0, 1, -3, c.red)) {
    let (x, z) = (3 * b + 4 * a, 3 * a - 4 * b)
    let pair(u, v) = lab(size: 9.5pt, fill: col)[$(#u, #v)$]
    content((0, y), pair(a, b))
    arr((0.85, y), (1.65, y), color: c.sub)
    content((2.72, y), pair(3 * b, 3 * a))
    content((4.08, y), lab()[$+$])
    content((5.44, y), pair(4 * a, -4 * b))
    content((6.8, y), lab()[$=$])
    content((8.16, y), pair(x, z))
    rect((10.08, y - 0.31), (11.68, y + 0.31), radius: 0.09, stroke: 0.8pt + col)
    content((10.88, y), lab(size: 10pt, fill: col, if x > 0 { [$+5$] } else { [$-5$] }))
  }
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：止まった電子の4つの成分。1・2つ目は時計回り（E = m、青）、3・4つ目は反時計回り（E = −m、赤）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.46
  let clock(x, y, col, cw) = {
    circle((x, y), radius: R, fill: white, stroke: 0.6pt + c.line)
    arr((x, y), (x + R * calc.cos(50deg), y + R * calc.sin(50deg)), color: col, w: 1.6pt, s: 0.45)
    let rr = R + 0.16
    let pts = if cw { range(25).map(i => 40deg - i * 4deg) } else { range(25).map(i => 60deg + i * 4deg) }
    line(..pts.map(a => (x + rr * calc.cos(a), y + rr * calc.sin(a))), stroke: 0.9pt + col, mark: (end: "stealth", fill: col, scale: 0.45))
  }
  let (x1, x2) = (3.6, 7.4)
  for (y, col, cw, nm, r, n1, n2) in ((1.6, c.blue, true, [エネルギー $m$], [時計回り], [1つ目], [2つ目]), (0, c.red, false, [エネルギー $-m$], [反時計回り], [3つ目], [4つ目])) {
    rect((0, y - 0.74), (9.3, y + 0.74), fill: if cw { c.blue-l } else { c.red-l }, stroke: none, radius: 3pt)
    content((0.2, y + 0.18), anchor: "west", lab(size: 9pt, fill: col, nm))
    content((0.2, y - 0.25), anchor: "west", lab(size: 8pt, fill: col, r))
    clock(x1, y, col, cw)
    clock(x2, y, col, cw)
    content((x1 + 0.85, y - 0.48), anchor: "west", lab(size: 8.5pt, n1))
    content((x2 + 0.85, y - 0.48), anchor: "west", lab(size: 8.5pt, n2))
  }
  line((x1, 2.44), (x1, 2.58), (x2, 2.58), (x2, 2.44), stroke: 0.7pt + c.purple)
  content(((x1 + x2) / 2, 2.66), anchor: "south", lab(size: 8.5pt, fill: c.purple)[左の列と右の列は、何が違う？])
})

// 図4.2：角運動量の帳簿（縦の成分の平均、ℏ が単位）。p = 3、m = 4、E = 5、出発は1つ目の成分だけ。
// 軌道 0.36 sin²(Et)（黒）、スピン 0.50 − 0.36 sin²(Et)（紫）、和 0.50（灰の破線）。横軸は Et/π（ゆれの回数）
#let S42(u) = 0.5 - 0.36 * calc.pow(calc.sin(u * 180deg), 2)
#let L42(u) = 0.36 * calc.pow(calc.sin(u * 180deg), 2)
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.9
  let sy = 4.6
  line((0, 0), (2 * sx + 0.45, 0), stroke: axst, mark: axmk)
  line((0, 0), (0, 0.5 * sy + 0.55), stroke: axst, mark: axmk)
  content((2 * sx + 0.52, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
  content((0, 0.5 * sy + 0.6), anchor: "south", lab(size: 8pt, fill: c.sub)[縦の成分の平均（$ℏ$）])
  for (v, t) in ((0, [0]), (0.14, [0.14]), (0.36, [0.36]), (0.5, [0.50])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: axst)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  for v in (0.14, 0.36) { line((0, v * sy), (0.5 * sx, v * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted")) }
  line((0, 0.5 * sy), (2 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 1.3pt, dash: "dashed"))
  curve(u => (u * sx, S42(u) * sy), 0, 2, n: 120, stroke: 1.5pt + c.purple)
  curve(u => (u * sx, L42(u) * sy), 0, 2, n: 120, stroke: 1.5pt + c.ink)
  content((2 * sx + 0.12, 0.5 * sy + 0.22), anchor: "west", lab(size: 8.5pt, fill: c.sub)[和])
  content((2 * sx + 0.12, 0.5 * sy - 0.2), anchor: "west", lab(size: 8.5pt, fill: c.purple)[スピン])
  content((2 * sx + 0.12, 0.36), anchor: "west", lab(size: 8.5pt)[軌道])
})

// 図4.3：運動量を第3軸方向にとり、上の2成分の大きさが等しい規格化した正エネルギー解。
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, r, t) in ((0, 0, [静止時]), (5.72, 3 / (5 + 4), [運動時])) {
    let a = 1 / calc.sqrt(2 * (1 + r * r))
    content((x + 1.95, 2.43), lab(t))
    for (j, v) in (a, a, r * a, r * a).enumerate() {
      let y = 1.78 - j * 0.55 - if j >= 2 { 0.22 } else { 0 }
      content((x - 0.28, y), lab(fill: c.sub)[#(j + 1)])
      line((x, y), (x + 3.6, y), stroke: 0.55pt + c.line)
      if v > 0 {
        rect((x, y - 0.105), (x + 4.8 * v, y + 0.105), fill: c.blue, stroke: none)
      } else {
        circle((x, y), radius: 0.06, fill: white, stroke: 0.8pt + c.blue)
      }
      content((x + 3.86, y), anchor: "west", lab(fill: c.blue)[#calc.round(v, digits: 2)])
    }
    line((x - 0.5, 0.85), (x + 4.56, 0.85), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：磁場（緑、紙面の手前向き）の中を、右→上（実線）と、上→右（破線）で動く。着いたときの波の矢印の向きがずれる
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.8
  rect((0, 0), (a, a), fill: c.green-l, stroke: none)
  for i in range(3) { for j in range(3) {
    let p = (0.34 + i * 0.56, 0.34 + j * 0.56)
    circle(p, radius: 0.12, stroke: 0.8pt + c.green)
    circle(p, radius: 0.035, fill: c.green, stroke: none)
  } }
  line((0, 0), (a, 0), (a, a - 0.08), stroke: 1.5pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.55))
  line((0, 0), (0, a), (a - 0.08, a), stroke: (paint: c.ink, thickness: 1.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.ink, scale: 0.55))
  circle((0, 0), radius: 0.09, fill: c.ink, stroke: none)
  circle((a, a), radius: 0.09, fill: c.ink, stroke: none)
  content((-0.18, 0.12), anchor: "east", lab(size: 8.5pt)[出発])
  content((a / 2, -0.2), anchor: "north", lab(size: 8.5pt)[右へ動いてから、上へ])
  content((a / 2, a + 0.14), anchor: "south", lab(size: 8.5pt)[上へ動いてから、右へ])
  content((-0.18, a / 2 + 0.1), anchor: "east", lab(size: 8.5pt, fill: c.green)[囲んだ磁場])
  // 着いたときの矢印（2本の向きの差は、見やすいように 35° に描いた）
  let (ox, oy, L) = (6.4, 0.75, 1.0)
  line((a + 0.3, a - 0.15), (ox - 0.92, oy + 0.6), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  circle((ox, oy), radius: L, stroke: 0.5pt + c.line)
  arr((ox, oy), (ox + L * calc.cos(30deg), oy + L * calc.sin(30deg)), color: c.blue, w: 1.6pt)
  cetz.draw.line((ox, oy), (ox + L * calc.cos(65deg), oy + L * calc.sin(65deg)), stroke: (paint: c.blue, thickness: 1.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  let arc-pts = range(13).map(i => { let t = 30deg + i * 35deg / 12; (ox + 0.62 * calc.cos(t), oy + 0.62 * calc.sin(t)) })
  line(..arc-pts, stroke: 1.4pt + c.green)
  content((ox + L + 0.2, oy + 0.55), anchor: "west", ml(al: left, size: 8.5pt)[着いたときの波の矢印。\ #text(fill: c.green)[向きの差]は、\ 囲んだ磁場の分])
})

// 図5.2：場所のぼやけ（模式図。幅 h は、実際には原子の大きさの 1/137 ほど）。
// (a) 谷 −1/|x|（黒）と、半径 h の球面でならしたもの −1/max(|x|, h)（橙の破線）。(b) s 状態 1.5e^{−2|x|}（青）と p 状態 1.1(x²/4)e^{2−|x|}（灰の一点鎖線）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy, h) = (0.92, 0.55, 0.6)
  let ytop = 0.95
  let yb = -2.05
  let nuc(x, y) = circle((x, y), radius: 0.075, fill: c.ink, stroke: none)
  // (a)
  content((-3.0 * sx, ytop), anchor: "west", lab(size: 8.5pt)[(a) 原子核がつくる谷])
  rect((-h * sx, yb), (h * sx, 0), fill: c.gray-l, stroke: none)
  line((-3.0 * sx, 0), (3.15 * sx, 0), stroke: axst)
  fplot(t => -1 / t, 0.27, 3.0, sx: sx, sy: sy, stroke: 1.4pt + c.ink)
  fplot(t => 1 / t, -3.0, -0.27, sx: sx, sy: sy, stroke: 1.4pt + c.ink)
  line((-h * sx, -sy / h), (h * sx, -sy / h), stroke: (paint: c.orange, thickness: 2pt, dash: "dashed"))
  nuc(0, 0)
  content((0, 0.12), anchor: "south", lab(size: 8pt)[原子核])
  content((h * sx + 0.55, -sy / h - 0.35), anchor: "west", lab(size: 8.5pt, fill: c.orange)[ならした底])
  line((h * sx + 0.5, -sy / h - 0.33), (h * sx - 0.15, -sy / h - 0.04), stroke: 0.5pt + c.orange)
  content((0, yb - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[ならす幅])
  // (b)
  let ox = 7.1
  let sb = 1.45
  content((ox - 3.0 * sx, ytop), anchor: "west", lab(size: 8.5pt)[(b) 電子の見つかりやすさ])
  rect((ox - h * sx, yb), (ox + h * sx, yb + 1.62 * sb), fill: c.gray-l, stroke: none)
  line((ox - 3.0 * sx, yb), (ox + 3.15 * sx, yb), stroke: axst)
  curve(t => (ox + t * sx, yb + 1.1 * t * t / 4 * calc.exp(2 - calc.abs(t)) * sb), -3.0, 3.0, n: 160, stroke: (paint: c.sub, thickness: 1.3pt, dash: "dash-dotted"))
  curve(t => (ox + t * sx, yb + 1.5 * calc.exp(-2 * calc.abs(t)) * sb), -3.0, 3.0, n: 160, stroke: 1.5pt + c.blue)
  nuc(ox, yb)
  content((ox + h * sx + 0.1, yb + 1.42 * sb), anchor: "west", lab(size: 8.5pt, fill: c.blue)[s 状態（中心にもいる）])
  content((ox + 1.35 * sx, yb + 0.5 * sb), anchor: "west", lab(size: 8.5pt, fill: c.sub)[p 状態（中心にはいない）])
  content((ox, yb - 0.1), anchor: "north", lab(size: 8pt)[原子核])
})

// 図5.3：水素の 1s 準位の3つの直し（mα⁴ = 1.45×10⁻³ eV が単位）。−5/8、+1/2、0、合計 −1/8
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sy, w, dx) = (2.2, 1.15, 2.75)
  line((0, 0), (4 * dx - 0.3, 0), stroke: 0.7pt + c.sub)
  line((3 * dx - 0.2, -5 / 8 * sy - 0.45), (3 * dx - 0.2, 0.5 * sy + 0.45), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  for (k, (nm, v, tx)) in (([速さの直し], -5 / 8, [$-5 \/ 8$]), ([場所のぼやけ], 1 / 2, [$+1 \/ 2$]), ([スピンと軌道], 0, [$0$]), ([合計], -1 / 8, [$-1 \/ 8$])).enumerate() {
    let xc = 1.2 + k * dx
    let last = k == 3
    if v != 0 { rect((xc - w / 2, 0), (xc + w / 2, v * sy), fill: if last { c.ink } else { c.line }, stroke: 0.9pt + c.ink) } else { line((xc - w / 2, 0), (xc + w / 2, 0), stroke: 2.4pt + c.ink) }
    let up = v >= 0
    content((xc, if up { v * sy + 0.1 } else { v * sy - 0.1 }), anchor: if up { "south" } else { "north" }, text(size: 10pt, weight: "bold", tx))
    content((xc, if up { -0.14 } else { 0.14 }), anchor: if up { "north" } else { "south" }, lab(size: 8.5pt, nm))
  }
})

// ── 第6章 ─────────────────────────────────────────────

// 図6.1：ディラックの海の仮定。負の準位の空席と占有を区別する。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, gap, t) in ((0, true, [空席あり]), (6, false, [満席])) {
    content((x, 2.59), lab(t))
    for (i, y) in (2.08, 0.85, 0.4, -0.05).enumerate() {
      let col = if i == 0 { c.blue } else { c.red }
      line((x - 1.47, y), (x + 1.47, y), stroke: 0.65pt + c.sub)
      circle((x, y), radius: 0.115, fill: if gap and i == 1 { white } else { col }, stroke: 1pt + col)
    }
    if gap { arr((x, 1.9), (x, 1.04), color: c.blue, w: 1.25pt) }
    else {
      line((x, 1.9), (x, 1.4), stroke: (paint: c.sub, dash: "dashed"))
      for s in (-1, 1) { line((x - 0.13, 1.4 - s * 0.13), (x + 0.13, 1.4 + s * 0.13), stroke: 1.35pt + c.red) }
    }
  }
  content((-1.76, 2.08), anchor: "east", lab(fill: c.blue)[正の準位])
  content((-1.76, 0.4), anchor: "east", lab(fill: c.red)[負の準位])
  content((3, 1.47), lab(fill: c.sub)[エネルギー 0])
})

// 図6.2：満席の列に1つの空席。右どなりの人が左の空席へ移ると、空席は右へ動く
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.78
  let row(ox, oy, hole) = for k in range(7) {
    let x = ox + k * d
    let open = k == hole
    rect((x - 0.31, oy - 0.42), (x + 0.31, oy + 0.1), radius: 0.08, fill: if open { white } else { c.gray-l }, stroke: if open { (paint: c.red, thickness: 1.3pt, dash: "dashed") } else { 0.7pt + c.sub })
    if not open {
      circle((x, oy + 0.3), radius: 0.17, fill: c.sub, stroke: none)
      rect((x - 0.2, oy - 0.22), (x + 0.2, oy + 0.1), radius: 0.1, fill: c.sub, stroke: none)
    }
  }
  let ox2 = 7.4
  row(0, 0, 2)
  row(ox2, 0, 3)
  let ty = 0.62
  // 左の絵：3番目（番号3）の人が、左の空席（番号2）へ
  curve(t => (3 * d - t * d, ty + 0.28 * calc.sin(t * 180deg)), 0, 0.93, n: 20, stroke: 1pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content((2.5 * d, 1.0), anchor: "south", lab(size: 8.5pt)[人は、左へ])
  content((2 * d, -0.52), anchor: "north", lab(size: 8.5pt, fill: c.red)[空席])
  arr((6 * d + 0.65, 0), (ox2 - 0.6, 0), color: c.sub, w: 1.1pt)
  arr((ox2 + 2 * d, -0.68), (ox2 + 3 * d, -0.68), color: c.red, w: 1.3pt)
  content((ox2 + 2.5 * d, -0.86), anchor: "north", lab(size: 8.5pt, fill: c.red)[空席は、右へ])
})

// 図6.3：左は、海（赤の点）から電子を1つ持ち上げて、電子（青）と穴（赤い輪）が1組できるところ。右は、出会って2つの光になるところ
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, up) = (5.6, 0.75)
  content((0, 2.35), anchor: "south-west", lab(size: 8.5pt)[1組ができる])
  rect((0, up), (W, 2.2), fill: c.blue-l, stroke: 0.7pt + c.blue)
  rect((0, -2.35), (W, -up), fill: c.red-l, stroke: 0.7pt + c.red)
  content((0.15, 1.95), anchor: "west", lab(size: 8pt, fill: c.blue)[空いている])
  for i in range(13) { for j in range(4) {
    if not (i == 3 and j == 0) { circle((0.4 + i * 0.4, -up - 0.28 - j * 0.36), radius: 0.075, fill: c.red, stroke: none) }
  } }
  let (hx, hy) = (0.4 + 3 * 0.4, -up - 0.28)
  circle((hx, hy), radius: 0.12, fill: white, stroke: 1.2pt + c.red)
  content((hx + 1.2, -0.5), anchor: "west", lab(size: 8.5pt, fill: c.red)[穴（陽電子）])
  line((hx + 1.15, -0.52), (hx + 0.14, hy + 0.06), stroke: 0.5pt + c.red)
  circle((3.7, 1.4), radius: 0.11, fill: c.blue, stroke: none)
  content((3.88, 1.4), anchor: "west", lab(size: 8.5pt, fill: c.blue)[電子])
  arr((hx + 0.1, hy + 0.12), (3.62, 1.3), color: c.ink, w: 1.1pt, s: 0.5)
  wavy((0.5, 0.35), (hx - 0.1, hy + 0.2), waves: 5)
  content((0.45, 0.42), anchor: "east", lab(size: 8.5pt, fill: c.orange)[光])
  line((W + 0.3, -up), (W + 0.3, up), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((W + 0.42, 0), anchor: "west", ml(al: left, size: 8.5pt)[$2 m$\ 1.022 MeV])
  // 右：対消滅
  let bx = 10.9
  content((bx - 2.3, 2.35), anchor: "south-west", lab(size: 8.5pt)[1組が消える])
  circle((bx - 0.55, 1.4), radius: 0.11, fill: c.blue, stroke: none)
  circle((bx + 0.55, 1.4), radius: 0.12, fill: white, stroke: 1.2pt + c.red)
  content((bx - 0.75, 1.4), anchor: "east", lab(size: 8.5pt, fill: c.blue)[電子])
  content((bx + 0.77, 1.4), anchor: "west", lab(size: 8.5pt, fill: c.red)[陽電子])
  arr((bx, 1.05), (bx, 0.3), color: c.sub, w: 1.1pt)
  wavy((bx - 0.12, -0.25), (bx - 2.2, -0.25), waves: 6)
  wavy((bx + 0.12, -0.25), (bx + 2.2, -0.25), waves: 6)
  content((bx - 1.2, -0.45), anchor: "north", lab(size: 8.5pt, fill: c.orange)[511 keV の光])
  content((bx + 1.2, -0.45), anchor: "north", lab(size: 8.5pt, fill: c.orange)[511 keV の光])
})
