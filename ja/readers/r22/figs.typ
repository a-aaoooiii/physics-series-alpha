// 読み物第22巻の図（CeTZ）
// 図に書いた数と、曲線のもとの式は checks/check_r22.py で確かめる。
// 色の意味は本編第22巻と同じ：電場 E＝青、磁場 B＝緑、電流・磁化電流＝橙、正の電荷＝赤、負の電荷＝青、
// 分極 P・電束密度 D・磁化 M（物質の答え）＝紫、誘電体の地＝うすい緑。磁場の強さ H＝灰の破線。力と、板への仕事＝黒。
// この巻でくり返し使う装置：間隔 1 mm のコンデンサー、極板の電荷 4 nC、比誘電率 4 のガラス（分極電荷 3 nC、残りは 1 nC 分）。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab

#let glass = c.green.lighten(85%)
#let pl(p, col: c.red) = cetz.draw.content(p, anchor: "center", text(size: 8pt, weight: "bold", fill: col)[$+$])
#let mi(p, col: c.blue) = cetz.draw.content(p, anchor: "center", text(size: 8pt, weight: "bold", fill: col)[$-$])

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.4
  let node(p, w, body, col, fc, h: hh, size: 9.5pt) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, box(width: 2cm * w - 0.1cm, align(center, { set par(leading: 0.5em, justify: false, first-line-indent: 0em); text(size: size, weight: "bold", fill: col, body) })))
  }
  let (yt, yd) = (2.55, 1.2)
  let (xE, xP, xb, xD) = (1.3, 6.5, 12.4, 3.9)
  let w = 1.1
  let wb = 1.35
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let wL = 1.6
  let wR = 1.72
  let xL = 1.6
  let xR = 12.4
  let ya = 3.5
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round", join: "round")
    for s in (1, -1) {
      line((xE + w, s * yt), (xb - wb, s * yt), stroke: rt)
      line((xb, s * (yt + hh)), (xb, s * ya), (xE, s * ya), (xE, s * (yt + hh)), stroke: rt)
      line((xE + 0.3, s * (yt - hh)), (xD - 0.45, s * (yd + hh)), stroke: rt)
      line((xP - 0.5, s * (yt - hh)), (xD + 0.45, s * (yd + hh)), stroke: rt)
    }
    line((xL + wL, 0), (xR - wR, 0), stroke: rt)
    line((xP + 0.6, yt - hh), (xR - 1.0, 0.55), stroke: rt)
  }
  for (s, a, b, d, e, ca, cb, cd, ce, l1, l2, l3, l4) in (
    (1, [電場 $bold(E)$], [分極 $bold(P)$], [分極電荷], [電束密度 $bold(D)$], (c.blue, c.blue-l), (c.purple, c.purple-l), (c.red, c.red-l), (c.purple, c.purple-l),
      [電荷をずらす], [表面と内部に残る], [中の電場を弱める], [足してまとめる]),
    (-1, [磁場 $bold(B)$], [磁化 $bold(M)$], [磁化電流], [磁場の強さ $bold(H)$], (c.green, c.green-l), (c.purple, c.purple-l), (c.orange, c.orange-l), (c.sub, c.gray-l),
      [電流の輪をそろえる], [縁と内部に残る], [磁場をつくる], [引いてまとめる]),
  ) {
    node((xE, s * yt), w, a, ..ca)
    node((xP, s * yt), w, b, ..cb)
    node((xb, s * yt), wb, d, ..cd)
    node((xD, s * yd), if s > 0 { 1.3 } else { 1.45 }, e, ..ce)
    line((xE + w + 0.05, s * yt), (xP - w - 0.05, s * yt), stroke: st, mark: mk)
    content(((xE + xP) / 2, s * yt + 0.13), anchor: "south", lab(size: 8.5pt, l1))
    line((xP + w + 0.05, s * yt), (xb - wb - 0.05, s * yt), stroke: st, mark: mk)
    content(((xP + w + xb - wb) / 2, s * yt + 0.13), anchor: "south", lab(size: 8.5pt, l2))
    line((xb, s * (yt + hh + 0.03)), (xb, s * ya), (xE, s * ya), (xE, s * (yt + hh + 0.05)), stroke: st, mark: mk)
    content(((xE + xb) / 2, s * ya + (if s > 0 { 0.16 } else { -0.16 })), anchor: if s > 0 { "south" } else { "north" }, lab(size: 8.5pt, l3))
    line((xE + 0.3, s * (yt - hh - 0.03)), (xD - 0.45, s * (yd + hh + 0.04)), stroke: st, mark: mk)
    line((xP - 0.5, s * (yt - hh - 0.03)), (xD + 0.45, s * (yd + hh + 0.04)), stroke: st, mark: mk)
    content((xE + 0.95, s * (yd + 0.45)), anchor: "east", lab(size: 8.5pt, l4))
    line((xD, s * (yd - hh - 0.03)), (xD, s * 0.1), stroke: st, mark: mk)
  }
  content((xD + 1.42, yd), anchor: "west", lab(size: 8.5pt, fill: c.sub)[エネルギー $1/2 bold(D) dot bold(E)$])
  // 両端の4つの式と、書き直し
  node((xL, 0), wL, [すべての電荷と電流\ で書いた4つの式], c.ink, white, h: 0.52, size: 8.5pt)
  node((xR, 0), wR, [自由な電荷と電流だけ\ で書いた4つの式], c.ink, white, h: 0.52, size: 8.5pt)
  line((xL + wL + 0.05, 0), (xR - wR - 0.05, 0), stroke: (paint: c.ink, thickness: 1.1pt), mark: (end: "stealth", fill: c.ink, scale: 0.6))
  content((7.6, if route { -0.36 } else { -0.14 }), anchor: "north", lab(size: 8.5pt)[$bold(D)$ と $bold(H)$ で書き直す（同じ法則のまま）])
  line((xP + 0.6, yt - hh - 0.03), (xR - 1.0, 0.57), stroke: st, mark: mk)
  content((xP + 3.25, 1.62), anchor: "west", lab(size: 8.5pt, w: 3.6cm, al: left)[時間とともに変わると\ 電流が流れる（分極電流）])
  // 章の番号と「＝」
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag(((xE + xb) / 2 - 1.75, ya + 0.37), 1)
    tag((2.6, 1.62), 2)
    tag((xD + 4.2, yd), 3)
    tag(((xE + xb) / 2 - 1.4, -ya - 0.37), 4)
    tag((xR - 2.35, 0.36), 5)
    circle((7.6, 0), radius: 0.3, fill: white, stroke: (paint: c.purple, thickness: 1pt))
    content((7.6, 0), text(size: 14pt, weight: "bold", fill: c.purple)[$=$])
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：電池を外したコンデンサー（下が +4 nC、上が −4 nC。印1つが 1 nC）。ガラスを差しこむと、電圧計が 1000 V から 250 V に下がる
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 1.7
  let h = 0.62
  for (ox, g, volt) in ((0, false, [1000 V]), (7.4, true, [250 V])) {
    if g { rect((ox - w, -h), (ox + w, h), fill: glass, stroke: (paint: c.green, thickness: 0.6pt)) }
    for s in (1, -1) {
      rect((ox - w, s * h), (ox + w, s * (h + 0.09)), fill: c.ink, stroke: none)
    }
    for k in range(4) {
      let x = ox - 1.275 + 0.85 * k
      pl((x, -h - 0.3))
      mi((x, h + 0.3))
      // 電場の矢印：長さは強さに比例（真空 0.96、ガラスの中 0.24）
      let L = if g { 0.24 } else { 0.96 }
      arr((x, -L / 2), (x, L / 2), color: c.blue, w: 1pt, s: 0.45)
    }
    if g {
      for k in range(3) {
        mi((ox - 0.85 + 0.85 * k, -h + 0.15))
        pl((ox - 0.85 + 0.85 * k, h - 0.15))
      }
    }
    // 電圧計
    let mx = ox + w + 0.95
    line((ox + w, h + 0.045), (mx, h + 0.045), (mx, 0.3), stroke: (paint: c.ink, thickness: 0.8pt))
    line((ox + w, -h - 0.045), (mx, -h - 0.045), (mx, -0.3), stroke: (paint: c.ink, thickness: 0.8pt))
    rect((mx - 0.62, -0.28), (mx + 0.62, 0.28), fill: white, stroke: (paint: c.ink, thickness: 0.9pt), radius: 3pt)
    content((mx, 0), text(size: 9pt, weight: "bold", volt))
    content((ox - w - 0.12, h + 0.2), anchor: "east", lab(size: 8pt, fill: c.blue)[$-4$~nC])
    content((ox - w - 0.12, -h - 0.2), anchor: "east", lab(size: 8pt, fill: c.red)[$+4$~nC])
    content((ox, -h - 0.62), anchor: "north", lab(size: 8.5pt, if g [ガラスを差しこむ] else [あいだは真空]))
  }
  line((3.55, 0), (4.15, 0), stroke: (paint: c.sub, thickness: 1.2pt), mark: (end: "stealth", fill: c.sub, scale: 0.7))
})

// 図1.2：原子核（赤い点）と電子の雲（青）。電場の中では、雲が左へ、原子核が右へずれる（本編図1.1 をもとにした）
#let fig12 = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  let ra = 0.8
  circle((0, 0), radius: ra, fill: c.blue.lighten(82%), stroke: (paint: c.blue, thickness: 0.7pt))
  circle((0, 0), radius: 0.07, fill: c.red, stroke: none)
  line((0.06, 0.06), (0.78, 0.62), stroke: (paint: c.red, thickness: 0.5pt))
  content((0.82, 0.66), anchor: "west", lab(size: 8pt, fill: c.red)[原子核])
  content((0, -0.5), lab(size: 8pt, fill: c.blue)[電子の雲])
  content((0, -1.25), anchor: "north", lab(size: 8.5pt)[電場がないとき])
  let ox = 4.4
  let dd = 0.26
  for yy in (-1.02, 1.02) {
    arr((ox - 1.35, yy), (ox + 1.2, yy), color: c.blue, w: 0.9pt, s: 0.45)
  }
  content((ox + 1.27, 1.02), anchor: "west", lab(size: 8.5pt, fill: c.blue)[電場 $bold(E)$])
  circle((ox - dd, 0), radius: ra, fill: c.blue.lighten(82%), stroke: (paint: c.blue, thickness: 0.7pt))
  circle((ox - dd, 0), radius: 0.045, fill: c.blue, stroke: none)
  circle((ox, 0), radius: 0.07, fill: c.red, stroke: none)
  arr((ox - dd, 0.3), (ox + 0.02, 0.3), color: c.purple, w: 1.4pt, s: 0.4)
  content((ox - dd / 2, 0.38), anchor: "south", lab(size: 8.5pt, fill: c.purple)[$bold(p)$])
  line((ox - dd, -0.1), (ox - dd, -0.4), stroke: (paint: c.sub, thickness: 0.5pt))
  line((ox, -0.12), (ox, -0.4), stroke: (paint: c.sub, thickness: 0.5pt))
  content((ox - dd / 2, -0.43), anchor: "north", lab(size: 8pt)[ずれ])
  content((ox, -1.25), anchor: "north", lab(size: 8.5pt)[電場の中])
})

// 図1.3：重ねた赤と青のシート。赤だけを右へずらすと、縁にだけ色が残る（本編図2.1 をもとにした）
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 1.55
  let h = 0.85
  // ずらす前
  rect((-w, -h), (w, h), fill: c.gray-l, stroke: (paint: c.blue, thickness: 0.9pt))
  rect((-w + 0.04, -h + 0.04), (w - 0.04, h - 0.04), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"))
  content((0, 0), lab(size: 8.5pt)[打ち消し合って0])
  content((0, -h - 0.45), anchor: "north", lab(size: 8.5pt)[ぴったり重ねる])
  line((2.2, 0), (2.9, 0), stroke: (paint: c.sub, thickness: 1.2pt), mark: (end: "stealth", fill: c.sub, scale: 0.7))
  // ずらしたあと
  let ox = 6.1
  let d = 0.34
  rect((ox - w, -h), (ox + w, h), fill: c.gray-l, stroke: (paint: c.blue, thickness: 0.9pt))
  rect((ox - w, -h), (ox - w + d, h), fill: c.blue.lighten(55%), stroke: none)
  rect((ox + w, -h + 0.04), (ox + w + d, h - 0.04), fill: c.red.lighten(55%), stroke: none)
  rect((ox - w + d, -h + 0.04), (ox + w + d, h - 0.04), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"))
  for y in (-0.55, 0, 0.55) {
    pl((ox + w + d / 2, y))
    mi((ox - w + d / 2, y))
  }
  arr((ox - 0.55, 0.12), (ox + 0.75, 0.12), color: c.purple, w: 1.4pt, s: 0.55)
  content((ox + 0.1, 0.2), anchor: "south", lab(size: 8.5pt, fill: c.purple)[分極 $bold(P)$])
  content((ox + 0.17, -0.2), anchor: "north", lab(size: 8.5pt)[中は0のまま])
  line((ox + w, -h - 0.16), (ox + w + d, -h - 0.16), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.28))
  content((ox + w + d + 0.08, -h - 0.16), anchor: "west", lab(size: 8pt)[ずれ])
  content((ox + w + d + 0.12, 0), anchor: "west", lab(size: 8.5pt, fill: c.red)[正が残る])
  content((ox - w - 0.12, 0), anchor: "east", lab(size: 8.5pt, fill: c.blue)[負が残る])
  content((ox, -h - 0.45), anchor: "north", lab(size: 8.5pt)[赤だけを右へずらす])
})

// 図1.4：ずれ方が場所で違うとき。境目を通って右へ動いた正の電荷が 1、2、3、4 なら、どの箱にも −1 が残る
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (bw, h) = (2.6, 0.62)
  for k in range(3) {
    rect((k * bw, -h), ((k + 1) * bw, h), fill: glass, stroke: (paint: c.green, thickness: 0.7pt))
    circle(((k + 0.5) * bw, -0.05), radius: 0.3, fill: white, stroke: (paint: c.blue, thickness: 0.8pt))
    content(((k + 0.5) * bw, -0.05), text(size: 9pt, weight: "bold", fill: c.blue)[$-1$])
  }
  for k in range(4) {
    let x = k * bw
    let L = 0.5
    line((x - L, 0.0), (x + L - 0.02, 0.0), stroke: (paint: c.red, thickness: 1.1pt * (k + 1)), mark: (end: "stealth", fill: c.red, scale: 0.45 + 0.13 * k))
    content((x, h + 0.1), anchor: "south", text(size: 9.5pt, weight: "bold", fill: c.red)[$#(k + 1)$])
  }
  content((3 * bw + 0.75, h + 0.34), anchor: "west", lab(size: 8.5pt, fill: c.red, w: 3.3cm, al: left)[境目を通って\ 右へ動いた正の電荷])
  content((3 * bw + 0.75, -0.3), anchor: "west", lab(size: 8.5pt, fill: c.blue, w: 3.3cm, al: left)[箱に残った電荷\ （入った分 $-$ 出た分）])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：D の線（紫、8本とも通り抜ける）と E の線（青、8本のうち6本がガラスの面の分極電荷で終わり、2本だけが通り抜ける）。
// 印1つが 0.5 nC：極板 8 個（4 nC）、ガラスの面 6 個（3 nC）。極板とガラスのすき間は、見やすいようにあけて描いた
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 2.35
  let (yg, yp) = (0.75, 1.35)
  let xs = range(8).map(k => -1.96 + 0.56 * k)
  for (ox, kind) in ((0, "D"), (7.2, "E")) {
    rect((ox - w, -yg), (ox + w, yg), fill: glass, stroke: (paint: c.green, thickness: 0.6pt))
    for s in (1, -1) { rect((ox - w, s * yp), (ox + w, s * (yp + 0.09)), fill: c.ink, stroke: none) }
    for (k, x0) in xs.enumerate() {
      let x = ox + x0
      pl((x, -yp - 0.27))
      mi((x, yp + 0.27))
      if kind == "D" {
        line((x, -yp + 0.02), (x, yp - 0.02), stroke: (paint: c.purple, thickness: 1pt))
        line((x, 0), (x, 0.12), stroke: (paint: c.purple, thickness: 1pt), mark: (end: "stealth", fill: c.purple, scale: 0.45))
      } else if k == 2 or k == 5 {
        line((x, -yp + 0.02), (x, yp - 0.02), stroke: (paint: c.blue, thickness: 1pt))
        line((x, 0), (x, 0.12), stroke: (paint: c.blue, thickness: 1pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
      } else {
        arr((x, -yp + 0.02), (x, -yg - 0.02), color: c.blue, w: 1pt, s: 0.4)
        arr((x, yg + 0.02), (x, yp - 0.02), color: c.blue, w: 1pt, s: 0.4)
        mi((x, -yg + 0.17))
        pl((x, yg - 0.17))
      }
    }
    content((ox, -yp - 0.55), anchor: "north", if kind == "D" { lab(size: 8.5pt, fill: c.purple)[電束密度 $bold(D)$ の線：8本のまま] } else { lab(size: 8.5pt, fill: c.blue)[電場 $bold(E)$ の線：中は8本のうち2本] })
  }
  content((3.6, 0), lab(size: 8.5pt, fill: c.green)[ガラス])
  content((3.6, yp), lab(size: 8.5pt)[極板])
  content((3.6, -yp), lab(size: 8.5pt)[極板])
})

// 図2.2：真空（上）から比誘電率4のガラス（下）へ斜めに入る電場。面にそう成分 3 は同じ、垂直な成分は 4 → 1
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.42
  rect((-3.7, -1.35), (3.7, 0), fill: glass, stroke: none)
  line((-3.7, 0), (3.7, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, -1.25), (0, 2.0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  content((-3.6, 0.28), anchor: "west", lab(size: 8.5pt)[真空])
  content((-3.6, -0.3), anchor: "west", lab(size: 8.5pt, fill: c.green)[ガラス（$epsilon_upright(r) = 4$）])
  let ds = (paint: c.blue, thickness: 0.7pt, dash: "densely-dashed")
  // 真空側：(3, −4)
  let P = (-3 * u, 4 * u)
  line(P, (0, 4 * u), stroke: ds)
  line((0, 4 * u), (0, 0), stroke: ds)
  arr(P, (0, 0), color: c.blue, w: 1.5pt, s: 0.6)
  content((-1.5 * u, 4 * u + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$3$])
  content((0.1, 2 * u), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$4$])
  content((-1.5 * u - 0.15, 2 * u - 0.05), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$bold(E)$（大きさ 5）])
  // ガラス側：(3, −1)
  let Q = (3 * u, -1 * u)
  line((0, 0), (0, -1 * u), stroke: ds)
  line((0, -1 * u), Q, stroke: ds)
  arr((0, 0), Q, color: c.blue, w: 1.5pt, s: 0.6)
  content((1.5 * u, -1 * u - 0.08), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$3$])
  content((-0.1, -0.5 * u - 0.03), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$1$])
  content((3 * u + 0.12, -1 * u - 0.02), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(E)$（およそ 3.2）])
})

// 流線をたどる部品（本編第22巻 fieldlines.typ から写した）
#let trace-f(field, p0, h: 0.02, n: 600, bx: 2.0, by: 2.0, stopf: p => false, sgn: 1) = {
  let dir(p) = {
    let (ex, ey) = field(p.at(0), p.at(1))
    let m = calc.sqrt(ex * ex + ey * ey)
    (ex / m * sgn, ey / m * sgn)
  }
  let add(p, k, s) = (p.at(0) + s * k.at(0), p.at(1) + s * k.at(1))
  let pts = (p0,)
  let p = p0
  for i in range(n) {
    let k1 = dir(p)
    let k2 = dir(add(p, k1, h / 2))
    let k3 = dir(add(p, k2, h / 2))
    let k4 = dir(add(p, k3, h))
    p = (
      p.at(0) + h / 6 * (k1.at(0) + 2 * k2.at(0) + 2 * k3.at(0) + k4.at(0)),
      p.at(1) + h / 6 * (k1.at(1) + 2 * k2.at(1) + 2 * k3.at(1) + k4.at(1)),
    )
    pts.push(p)
    if calc.abs(p.at(0)) > bx or calc.abs(p.at(1)) > by { break }
    if stopf(p) { break }
  }
  pts
}
#let fline(pts, color: c.blue, w: 0.7pt, at: 0.45) = {
  import cetz.draw: *
  line(..pts, stroke: (paint: color, thickness: w))
  let k = int(calc.max(1, calc.min(pts.len() - 2, calc.floor(pts.len() * at))))
  if pts.len() > 4 {
    line(pts.at(k - 1), pts.at(k + 1), stroke: (paint: color, thickness: w), mark: (end: "stealth", fill: color, scale: 0.45))
  }
}

// 図2.3：一様な電場（右向き）の中の、比誘電率 4 のガラスの玉（本編図4.2 と同じ計算）。
// 中の電場は 3/(εr + 2) = 1/2 倍。±0.08、±0.44 の線は左の表面で終わり、右の表面から出直す
#let fig23 = cetz.canvas(length: 1.75cm, {
  import cetz.draw: *
  let R = 0.55
  let er = 4.0
  let beta = (er - 1) / (er + 2)
  let (bx, by) = (1.5, 1.0)
  let f(x, y) = {
    let r2 = x * x + y * y
    if r2 < R * R { (3 / (er + 2), 0.0) } else {
      let r = calc.sqrt(r2)
      let k = beta * R * R * R / (r2 * r)
      (1 + k * (3 * x * x / r2 - 1), k * 3 * x * y / r2)
    }
  }
  let inside(p) = p.at(0) * p.at(0) + p.at(1) * p.at(1) < R * R
  circle((0, 0), radius: R, fill: glass, stroke: (paint: c.green, thickness: 0.8pt))
  for y0 in (-0.9, -0.66, -0.44, -0.24, -0.08, 0.08, 0.24, 0.44, 0.66, 0.9) {
    if calc.abs(y0) == 0.08 or calc.abs(y0) == 0.44 {
      fline(trace-f(f, (-bx, y0), h: 0.012, n: 400, bx: bx + 0.01, by: by, stopf: inside), at: 0.3)
      fline(trace-f(f, (bx, y0), h: 0.012, n: 400, bx: bx + 0.01, by: by, stopf: inside, sgn: -1).rev(), at: 0.7)
    } else {
      fline(trace-f(f, (-bx, y0), h: 0.012, n: 400, bx: bx + 0.01, by: by), at: 0.2)
    }
  }
  // 表面の分極電荷（P cos θ。左が負、右が正）
  for a in (0deg, 32deg, -32deg) {
    pl(((R - 0.075) * calc.cos(a), (R - 0.075) * calc.sin(a) + (if a == 0deg { 0.0 } else { 0.0 })))
    mi((-(R - 0.075) * calc.cos(a), (R - 0.075) * calc.sin(a)))
  }
  content((bx + 0.12, 0.05), anchor: "west", lab(size: 8.5pt, fill: c.blue)[遠くの電場：1])
  content((0, -by - 0.03), anchor: "north", lab(size: 8.5pt, fill: c.green)[ガラスの玉（$epsilon_upright(r) = 4$）の中：1/2])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：エネルギーの出入り（1 μJ を 0.62 cm）。電荷一定：2 = 0.5 + 1.5。電圧一定：2 + 12 = 8 + 6
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.62
  let bh = 0.5
  let bar(y, parts) = {
    let x = 0
    for (v, fc, col, tc, body, out) in parts {
      rect((x, y), (x + v * u, y + bh), fill: fc, stroke: (paint: col, thickness: 0.8pt))
      if out { content((x + v * u + 0.1, y + bh / 2), anchor: "west", lab(size: 8.5pt, fill: c.ink, body)) } else { content((x + v * u / 2, y + bh / 2), text(size: 8.5pt, fill: tc, body)) }
      x += v * u
    }
  }
  let F(v, body, out: false) = (v, c.blue-l, c.blue, c.blue, body, out)
  let W(v, body, out: false) = (v, c.ink.lighten(15%), c.ink, white, body, out)
  let B(v, body, out: false) = (v, c.gray-l, c.sub, c.ink, body, out)
  content((-2.0, 3.35), anchor: "west", text(size: 9pt, weight: "bold")[電荷を 4 nC に保つ（電池なし）])
  content((-0.12, 2.75), anchor: "east", lab(size: 8.5pt)[入れる前])
  bar(2.5, (F(2, [場 2]),))
  content((-0.12, 2.1), anchor: "east", lab(size: 8.5pt)[入れたあと])
  bar(1.85, (F(0.5, []), W(1.5, [])))
  content((2 * u + 0.12, 2.1), anchor: "west", lab(size: 8.5pt)[場 0.5、板への仕事 1.5])
  content((-2.0, 1.2), anchor: "west", text(size: 9pt, weight: "bold")[電圧を 1000 V に保つ（電池あり）])
  content((-0.12, 0.6), anchor: "east", lab(size: 8.5pt)[入れる前])
  bar(0.35, (F(2, [場 2]), B(12, [電池がする仕事 12])))
  content((-0.12, -0.05), anchor: "east", lab(size: 8.5pt)[入れたあと])
  bar(-0.3, (F(8, [場 8]), W(6, [板への仕事 6])))
  content((14 * u + 0.15, 0.15), anchor: "west", lab(size: 8.5pt, fill: c.sub)[単位は μJ])
})

// 図3.2：極板の端からはみ出した電場。端の形は、2枚の半無限の板の場の式（マクスウェルの写像）
//   x = (d/2π)(1 + p + e^p cos q)、y = (d/2π)(q + e^p sin q)、q は −π から π まで、p が線ごとの定数（ガラスがないときの形）
// 極板は x < 0、y = ±d/2。ガラスは右から入ってくる
#let fringe(p, d) = q => (d / (2 * calc.pi) * (1 + p + calc.exp(p) * calc.cos(q)), d / (2 * calc.pi) * (q + calc.exp(p) * calc.sin(q)))
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 1.9
  let hp = d / 2
  // ガラス：左の端 x = −2.1 まで入っている
  rect((-2.1, -hp + 0.04), (3.6, hp - 0.04), fill: glass, stroke: (paint: c.green, thickness: 0.8pt))
  content((2.75, 0), lab(size: 8.5pt, fill: c.green)[ガラスの板])
  for s in (1, -1) { rect((-4.6, s * hp), (0, s * (hp + 0.1)), fill: c.ink, stroke: none) }
  // あいだの一様な電場
  for x in (-4.2, -3.6, -3.0, -2.5) { arr((x, -hp + 0.06), (x, hp - 0.06), color: c.blue, w: 0.8pt, s: 0.4) }
  // 端の近くの線
  for p in (-5.4, -4.2, -2.9, -1.6, -0.55, 0.22, 0.75) {
    let g = fringe(p, d)
    let n = 60
    let pts = range(n + 1).map(i => g(-calc.pi * 0.995 + 2 * calc.pi * 0.995 * i / n))
    line(..pts, stroke: (paint: c.blue, thickness: 0.8pt))
    line(pts.at(29), pts.at(32), stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  }
  // 端の近くの分極電荷と、受ける力（黒）：下の面の負は電場と逆向き、上の面の正は電場の向き。横向きの分は、どちらも内向き
  for (sy, isp) in ((-1, false), (1, true)) {
    let p = (0.42, sy * (hp - 0.2))
    circle(p, radius: 0.13, fill: white, stroke: (paint: if isp { c.red } else { c.blue }, thickness: 0.8pt))
    if isp { pl(p) } else { mi(p) }
    // 力の向きは、この点の電場の向き（上の面で (−0.67, 0.74)）に沿う
    arr((p.at(0) - 0.67 * 0.14, p.at(1) + sy * 0.74 * 0.14), (p.at(0) - 0.67 * 0.85, p.at(1) + sy * 0.74 * 0.85), color: c.ink, w: 1.5pt, s: 0.55)
  }
  content((0.3, hp + 0.42), anchor: "west", lab(size: 8.5pt)[面の分極電荷が受ける力])
  // 板全体を引く力
  arr((4.75, 0), (3.72, 0), color: c.ink, w: 2pt, s: 0.8)
  content((4.85, 0), anchor: "west", lab(size: 8.5pt)[板は中へ])
  content((-4.7, -hp - 0.05), anchor: "east", lab(size: 8.5pt, fill: c.red)[$+$])
  content((-4.7, hp + 0.05), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$-$])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：1辺を共有する電流を少し離して示す。右は隣接する辺の和をとった結果。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let col = c.orange
  let edge(a, b) = {
    line(a, b, stroke: 0.82pt + col)
    let xy(t) = (a.at(0) + t * (b.at(0) - a.at(0)), a.at(1) + t * (b.at(1) - a.at(1)))
    arr(xy(0.26), xy(0.61), color: col, w: 0.85pt, s: 0.45)
  }
  let loop(x, y, w, h) = {
    edge((x, y), (x + w, y))
    edge((x + w, y), (x + w, y + h))
    edge((x + w, y + h), (x, y + h))
    edge((x, y + h), (x, y))
  }
  for i in range(3) {
    for j in range(2) {
      loop(1.4 * i + 0.10, 1.4 * j + 0.10, 1.2, 1.2)
    }
  }
  arr((4.6, 1.4), (5.75, 1.4), color: c.sub)
  let seam = (paint: c.sub, thickness: 0.5pt, dash: "dashed")
  line((6.2, 1.4), (10.4, 1.4), stroke: seam)
  for u in (7.6, 9.0) { line((u, 0), (u, 2.8), stroke: seam) }
  loop(6.2, 0, 4.2, 2.8)
  content((2.1, -0.47), lab[隣り合う辺では逆向き])
  content((8.3, -0.47), lab[外周に沿う電流が残る])
})

// 図4.2：接する辺の電流を同じ単位で表す。左の輪は3、右の輪は2。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let col = c.orange
  for (x, value) in ((0, 3), (2.62, 2)) {
    let w = value * 0.45pt
    rect((x, 0), (x + 2.28, 2.28), stroke: w + col)
    arr((x + 2.28, 0.58), (x + 2.28, 1.68), color: col, w: w, s: 0.43)
    arr((x, 1.68), (x, 0.58), color: col, w: w, s: 0.43)
    content((x + 1.14, 1.14), lab[電流 #value])
  }
  arr((5.42, 1.14), (6.45, 1.14), color: c.sub)
  let mid = 8.5
  line((mid, -0.05), (mid, 2.35), stroke: (paint: c.sub, dash: "dashed", thickness: 0.6pt))
  arr((mid, 0.42), (mid, 1.86), color: col, w: 1pt)
  content((mid + 0.32, 1.14), anchor: "west", lab(fill: col)[差は1])
  content((2.45, -0.44), lab[上向きに3、下向きに2])
  content((mid, -0.44), lab[境目には上向きの電流])
})

// 図4.3：同じ磁化 M の、長い円柱と玉。矢印の長さは、M を1とした大きさ（1 が 1.5 cm）。
// 円柱：B/μ0 = 1、H = 0。玉：B/μ0 = 2/3、H = −1/3
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.5
  let ys = (0.62, 0.0, -0.62)
  let draw3(ox, b, h) = {
    arr((ox - u / 2, ys.at(0)), (ox + u / 2, ys.at(0)), color: c.purple, w: 1.6pt, s: 0.6)
    arr((ox - b * u / 2, ys.at(1)), (ox + b * u / 2, ys.at(1)), color: c.green, w: 1.6pt, s: 0.6)
    if h != 0 {
      line((ox - h * u / 2, ys.at(2)), (ox + h * u / 2, ys.at(2)), stroke: (paint: c.sub, thickness: 1.6pt, dash: "densely-dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.6))
    }
  }
  // 長い円柱（途中を切って描く）
  let W = 2.6
  rect((-W, -1.1), (W, 1.1), fill: c.gray-l, stroke: none)
  line((-W, 1.1), (W, 1.1), stroke: (paint: c.ink, thickness: 0.8pt))
  line((-W, -1.1), (W, -1.1), stroke: (paint: c.ink, thickness: 0.8pt))
  for s in (-1, 1) {
    line((s * W, -1.1), (s * (W + 0.12), -0.55), (s * (W - 0.12), 0), (s * (W + 0.12), 0.55), (s * W, 1.1), stroke: (paint: c.sub, thickness: 0.6pt))
  }
  draw3(0, 1, 0)
  content((0, ys.at(2)), text(size: 9pt, fill: c.sub)[$bold(H) = bold(0)$])
  content((0, -1.65), anchor: "north", lab(size: 8.5pt)[長い円柱（途中だけを描いた）])
  let ox = 6.1
  circle((ox, 0), radius: 1.35, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  draw3(ox, 2 / 3, -1 / 3)
  content((ox, -1.65), anchor: "north", lab(size: 8.5pt)[玉])
  for (y, col, body) in ((ys.at(0), c.purple, [磁化 $bold(M)$]), (ys.at(1), c.green, [磁場（$bold(B) \/ mu_0$）]), (ys.at(2), c.sub, [磁場の強さ $bold(H)$])) {
    content((-W - 0.3, y), anchor: "east", lab(size: 8.5pt, fill: col, body))
  }
})

// 図4.4：横軸 H、縦軸 M の模式図。常磁性・反磁性（わずかな傾き）、強磁性（行きと帰りで違う道。M = tanh((H ∓ 0.45)/0.4)）
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ax(ox) = {
    let st = (paint: c.sub, thickness: 0.6pt)
    line((ox - 1.6, 0), (ox + 1.65, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.25), (ox, 1.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.7, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$H$])
    content((ox + 0.08, 1.32), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$M$])
  }
  let D = 4.7
  for k in range(3) { ax(k * D) }
  line((-1.4, -0.25), (1.4, 0.25), stroke: (paint: c.purple, thickness: 1.5pt))
  line((D - 1.4, 0.17), (D + 1.4, -0.17), stroke: (paint: c.purple, thickness: 1.5pt))
  let ox = 2 * D
  let up(h) = 1.05 * calc.tanh((h - 0.45) / 0.4)
  let dn(h) = 1.05 * calc.tanh((h + 0.45) / 0.4)
  let hs = range(61).map(i => -1.45 + 2.9 * i / 60)
  line(..hs.map(h => (ox + h, up(h))), stroke: (paint: c.purple, thickness: 1.5pt))
  line(..hs.map(h => (ox + h, dn(h))), stroke: (paint: c.purple, thickness: 1.5pt))
  arr((ox + 0.4, up(0.4)), (ox + 0.52, up(0.52)), color: c.purple, w: 1.5pt, s: 0.55)
  arr((ox - 0.4, dn(-0.4)), (ox - 0.52, dn(-0.52)), color: c.purple, w: 1.5pt, s: 0.55)
  circle((ox, dn(0)), radius: 0.07, fill: c.red, stroke: none)
  content((ox - 0.12, dn(0) + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.red)[残る磁化])
  for (k, a, b) in ((0, [常磁性], [わずかに同じ向き]), (1, [反磁性], [わずかに逆向き]), (2, [強磁性], [とても強く、行きと帰りで道が違う])) {
    content((k * D, -1.4), anchor: "north", text(size: 9pt, weight: "bold", a))
    content((k * D, -1.8), anchor: "north", lab(size: 8pt, fill: c.sub, b))
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：ガラスをはさんだコンデンサーを 4 nA で充電しているとき。ガラスの中は、分極電流 3 nA と、電荷の流れでない部分 1 nA
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (g, h) = (2.3, 1.3)
  rect((-g, -h), (g, h), fill: glass, stroke: (paint: c.green, thickness: 0.6pt))
  for s in (-1, 1) { rect((s * g, -h), (s * (g + 0.12), h), fill: c.ink, stroke: none) }
  let ws = (paint: c.orange, thickness: 2.6pt)
  let mk = (end: "stealth", fill: c.orange, scale: 0.9)
  line((-5.0, 0), (-g - 0.12, 0), stroke: ws)
  line((-3.9, 0), (-3.4, 0), stroke: ws, mark: mk)
  line((g + 0.12, 0), (5.0, 0), stroke: ws)
  line((3.6, 0), (4.1, 0), stroke: ws, mark: mk)
  content((-3.7, 0.25), anchor: "south", lab(size: 9pt, fill: c.orange)[4 nA])
  content((3.85, 0.25), anchor: "south", lab(size: 9pt, fill: c.orange)[4 nA])
  content((-3.7, -0.25), anchor: "north", lab(size: 8.5pt)[導線の電流])
  content((3.85, -0.25), anchor: "north", lab(size: 8.5pt)[導線の電流])
  // 分極電流：3本（1本が 1 nA）
  for y in (1.02, 0.72, 0.42) {
    arr((-1.9, y), (1.9, y), color: c.orange, w: 1.4pt, s: 0.55)
  }
  content((0, 0.27), anchor: "north", lab(size: 8.5pt, fill: c.orange)[分極電流 3 nA])
  line((-1.9, -0.55), (1.9, -0.55), stroke: (paint: c.blue, thickness: 1.4pt, dash: "dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  content((0, -0.65), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$epsilon_0 partial bold(E) \/ partial t$ の分 1 nA])
  for y in (-0.95, 0.95) {
    content((-g - 0.32, y), text(size: 8pt, weight: "bold", fill: c.red)[$+$])
    content((g + 0.32, y), text(size: 8pt, weight: "bold", fill: c.blue)[$-$])
  }
})

// 図5.2：2冊の帳簿。物質が決める項（P と M、紫）が、左では右辺に、右ではかっこの中にある
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (6.95, 3.95)
  let m(x) = text(fill: c.purple, weight: "bold", x)
  let P = m($bold(P)$)
  let M = m($bold(M)$)
  let mP = m($-op("div") bold(P)$)
  let mM = m($op("rot") bold(M)$)
  let pP = m($partial bold(P) \/ partial t$)
  let rowsL = (
    $epsilon_0 op("div") bold(E) = rho_upright(f) #mP$,
    $op("div") bold(B) = 0$,
    $op("rot") bold(E) = -partial bold(B) \/ partial t$,
    $op("rot") (bold(B) \/ mu_0) = bold(J)_upright(f) + #pP + #mM + epsilon_0 partial bold(E) \/ partial t$,
  )
  let rowsR = (
    $op("div") (epsilon_0 bold(E) + #P) = rho_upright(f)$,
    $op("div") bold(B) = 0$,
    $op("rot") bold(E) = -partial bold(B) \/ partial t$,
    $op("rot") (bold(B) \/ mu_0 - #M) = bold(J)_upright(f) + partial (epsilon_0 bold(E) + #P) \/ partial t$,
  )
  for (ox, ttl, rows) in ((0, [すべての電荷と電流を書く帳簿], rowsL), (w + 0.55, [自由な分だけを書く帳簿], rowsR)) {
    rect((ox, 0), (ox + w, h), fill: white, stroke: (paint: c.sub, thickness: 0.9pt), radius: 0.12)
    rect((ox, h - 0.62), (ox + w, h), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.9pt), radius: (north: 0.12))
    content((ox + w / 2, h - 0.31), text(size: 9pt, weight: "bold", ttl))
    for (k, r) in rows.enumerate() {
      let y = h - 1.08 - 0.8 * k
      content((ox + 0.2, y), anchor: "west", text(size: 9pt, r))
      if k < 3 { line((ox + 0.15, y - 0.4), (ox + w - 0.15, y - 0.4), stroke: (paint: c.line, thickness: 0.5pt)) }
    }
  }
  content((w + 0.275, h / 2 - 0.25), text(size: 15pt, weight: "bold", fill: c.purple)[$=$])
  content((w + 0.275, -0.2), anchor: "north", lab(size: 8.5pt)[まんなかの2つの式は、左右でまったく同じ])
})

// 図5.3：すき間のある鉄の輪（本編図8.1 をもとにした）
#let fig53 = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  let R = 1.25
  let w = 0.36
  let gap = 6deg
  let ink = (paint: c.ink, thickness: 0.8pt)
  let ring(r) = range(121).map(i => { let a = gap + (360deg - 2 * gap) * i / 120; (r * calc.cos(a), r * calc.sin(a)) })
  line(..ring(R + w / 2), ..ring(R - w / 2).rev(), close: true, fill: c.gray-l, stroke: ink)
  arc((0, 0), start: 0deg, stop: 360deg, radius: R, anchor: "origin", stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
  for a in (75deg, 285deg) {
    let p = (R * calc.cos(a), R * calc.sin(a))
    let t = (-calc.sin(a), calc.cos(a))
    arr((p.at(0) - 0.12 * t.at(0), p.at(1) - 0.12 * t.at(1)), (p.at(0) + 0.12 * t.at(0), p.at(1) + 0.12 * t.at(1)), color: c.green, w: 1.1pt, s: 0.6)
  }
  content((0.1, R - w / 2 - 0.17), anchor: "north", lab(size: 8.5pt, fill: c.green)[磁場 $bold(B)$])
  for k in range(9) {
    let a = 136deg + k * 11deg
    line(((R - w / 2 - 0.08) * calc.cos(a), (R - w / 2 - 0.08) * calc.sin(a)), ((R + w / 2 + 0.08) * calc.cos(a + 5deg), (R + w / 2 + 0.08) * calc.sin(a + 5deg)), stroke: (paint: c.orange, thickness: 1.1pt))
  }
  content((-R - w / 2 - 0.25, 0.0), anchor: "east", lab(size: 8.5pt, fill: c.orange)[500 回巻き\ 0.50 A])
  content((0.1, -0.35), lab(size: 8.5pt, w: 1.8cm)[鉄の輪\ 1周 63 cm])
  line((R + w / 2 + 0.06, 0), (R + w / 2 + 0.45, 0), stroke: (paint: c.sub, thickness: 0.6pt))
  content((R + w / 2 + 0.5, 0.0), anchor: "west", lab(size: 8.5pt, al: left)[すき間 1 mm])
})
