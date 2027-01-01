// 読み物第19巻の図（CeTZ）
// 曲線は式から描く。式と、図に書いた数は checks/check_r19.py、流線のデータ lines.json は checks/lines_r19.py で確かめる。
// 色の意味（全部の章で同じ）：電流と動く電荷＝橙、磁場＝緑、力＝紫、ベクトルポテンシャル＝青、磁気モーメント＝赤、
// 静電場（比べるため）＝灰、考えの中で引く道・面・箱＝黒。
// 印：⊙ は紙面の裏から表へ、⊗ は表から裏へ向かう矢印。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let fl = json("lines.json")

#let odot(p, r: 0.1, col: c.orange) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  circle(p, radius: r * 0.28, fill: col, stroke: none)
}
#let otimes(p, r: 0.1, col: c.orange) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.68
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y - e), (x + e, y + e), stroke: (paint: col, thickness: 0.8pt))
  line((x - e, y + e), (x + e, y - e), stroke: (paint: col, thickness: 0.8pt))
}
// 電荷の丸（＋・−）
#let charge(p, sg: 1, r: 0.14, col: c.orange) = {
  import cetz.draw: *
  let (x, y) = p
  let e = r * 0.58
  circle(p, radius: r, fill: col, stroke: none)
  line((x - e, y), (x + e, y), stroke: (paint: white, thickness: 0.9pt))
  if sg > 0 { line((x, y - e), (x, y + e), stroke: (paint: white, thickness: 0.9pt)) }
}
// 図の下の短い説明。2行のときは ml: true（中央そろえ）
// 円にそった矢印（中心 o、半径 r、角 a から b へ）
#let arcarr(o, r, a, b, color: c.green, w: 0.8pt, s: 0.5) = cetz.draw.arc(
  o, start: a, stop: b, radius: r, anchor: "origin", stroke: (paint: color, thickness: w), mark: (end: "stealth", fill: color, scale: s),
)
#let tcap(p, body, size: 8.5pt, fill: c.ink, anchor: "north", ml: false) = cetz.draw.content(p, anchor: anchor, { let it = lab(size: size, fill: fill, body); if ml { align(center, it) } else { it } })

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.4
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: 9.5pt, weight: "bold", fill: col, body))
  }
  let J = (0, 0)
  let B = (5.8, 0)
  let F = (10.9, 0)
  let A = (2.9, 1.82)
  let M = (2.9, -1.82)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let ways = (
    ((1.0, 0.14), (4.8, 0.14)),      // 電流 → 磁場
    ((4.8, -0.14), (1.0, -0.14)),    // 磁場 → 電流
    ((6.8, 0), (10.1, 0)),           // 磁場 → 力
    ((0.1, 0.45), (1.3, 1.38)),      // 電流 → A
    ((4.5, 1.38), (5.7, 0.45)),      // A → 磁場
    ((0.1, -0.45), (1.3, -1.38)),    // 電流 → 輪
    ((4.35, -1.38), (5.5, -0.45)),   // 輪 → 磁場
    ((5.8, -0.45), (4.65, -1.38)),   // 磁場 → 輪
  )
  if route {
    let rt = (paint: c.purple.transparentize(55%), thickness: 5pt, cap: "round")
    line((1.0, 0), (4.8, 0), stroke: rt)
    line(..ways.at(2), stroke: rt)
    line(..ways.at(3), stroke: rt)
    line(..ways.at(4), stroke: rt)
    line(..ways.at(5), stroke: rt)
    line((4.5, -1.38), (5.65, -0.45), stroke: rt)
  }
  for (i, w) in ways.enumerate() {
    line(..w, stroke: if i == 1 { (paint: c.sub, thickness: 0.8pt, dash: "dashed") } else { st }, mark: mk)
  }
  // 磁場から自分へ戻る輪（始まりも終わりもない）
  arc((6.62, 0.72), start: 205deg, stop: -65deg, radius: 0.36, anchor: "origin", stroke: st, mark: mk)
  node(J, 0.95, [電流 $bold(J)$], c.orange, c.orange-l)
  node(B, 0.95, [磁場 $bold(B)$], c.green, c.green-l)
  node(F, 0.75, [力], c.purple, c.purple-l)
  node(A, 2.05, [ベクトルポテンシャル $bold(A)$], c.blue, c.blue-l)
  node(M, 1.6, [小さな電流の輪 $bold(m)$], c.red, c.red-l)
  let t(p, a, body) = content(p, anchor: a, lab(size: 8.5pt, body))
  t((2.9, 0.24), "south", [ビオ-サバールの法則])
  t((2.9, -0.26), "north", [アンペールの法則])
  t((8.5, 0.12), "south", [ローレンツ力])
  t((8.5, -0.14), "north", [動く電荷を真横へ押す])
  t((0.4, 1.02), "east", [電荷と同じ形の式])
  t((4.72, 0.95), "east", [回転をとる])
  t((0.4, -1.02), "east", [小さく閉じる])
  t((4.6, -0.98), "east", [遠くでは磁石の形])
  t((5.5, -1.02), "west", [回されて、引かれる])
  t((7.1, 1.0), "west", [始まりも終わりもない])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.18, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-0.95, 0.4), 1)
    tag((7.35, 0.34), 2)
    tag((1.17, 0.44), 3)
    tag((1.17, -0.46), 4)
    tag((6.62, 1.36), 4)
    tag((0.85, 2.22), 5)
    tag((1.3, -2.22), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：スイッチの前と後。どの電子も、同時に、少しずつ動き始める
#let EL11 = ((0.35, 0.1), (1.05, -0.12), (1.75, 0.06), (2.5, -0.05), (3.2, 0.13), (3.95, -0.12), (4.7, 0.04), (5.4, -0.1), (6.1, 0.12), (6.85, -0.03), (7.55, 0.1), (8.25, -0.1))
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let row(oy, on, title) = {
    content((0, oy + 0.42), anchor: "south-west", lab(size: 8.5pt)[#title])
    rect((0, oy - 0.3), (8.8, oy + 0.3), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt), radius: 0.06)
    // スイッチ
    line((-1.6, oy), (-1.05, oy), stroke: (paint: c.ink, thickness: 1.1pt))
    line((-0.45, oy), (0, oy), stroke: (paint: c.ink, thickness: 1.1pt))
    circle((-1.05, oy), radius: 0.05, fill: c.ink, stroke: none)
    circle((-0.45, oy), radius: 0.05, fill: c.ink, stroke: none)
    line((-1.05, oy), if on { (-0.45, oy) } else { (-0.52, oy + 0.32) }, stroke: (paint: c.ink, thickness: 1.1pt))
    // 明かり
    line((8.8, oy), (9.25, oy), stroke: (paint: c.ink, thickness: 1.1pt))
    circle((9.55, oy), radius: 0.3, fill: if on { rgb("#ffe08a") } else { white }, stroke: (paint: c.ink, thickness: 1pt))
    if on {
      for k in range(8) {
        let a = k * 45deg
        line((9.55 + 0.38 * calc.cos(a), oy + 0.38 * calc.sin(a)), (9.55 + 0.5 * calc.cos(a), oy + 0.5 * calc.sin(a)), stroke: (paint: c.ink, thickness: 0.7pt))
      }
    }
    for (x, y) in EL11 {
      charge((x, oy + y), sg: -1, r: 0.09)
      if on { arr((x - 0.11, oy + y), (x - 0.42, oy + y), color: c.orange, w: 0.8pt, s: 0.4) }
    }
  }
  row(1.4, false, [スイッチを入れる前])
  row(0, true, [入れた直後：どこの電子も、ほとんど同時に動き始める])
})

// 図1.2：太いところ（4.0 mm²）と細いところ（1.0 mm²）。1秒に面を通り抜ける分（同じ体積）
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (H, h) = (0.76, 0.38)
  let wire = (paint: c.sub, thickness: 0.8pt)
  line((0, -H), (4.6, -H), (4.6, -h), (10.6, -h), (10.6, h), (4.6, h), (4.6, H), (0, H), close: true, fill: c.gray-l, stroke: wire)
  // 1秒に通り抜ける分：太いところは長さ 0.45、細いところは 1.8（4倍）
  for (x, l, hh) in ((2.6, 0.45, H), (8.6, 1.8, h)) {
    rect((x - l, -hh), (x, hh), fill: c.orange.lighten(65%), stroke: none)
    line((x, -hh), (x, hh), stroke: (paint: c.ink, thickness: 1.6pt))
  }
  arr((2.7, 0), (2.7 + 0.4, 0), color: c.orange, w: 1.1pt)
  arr((8.7, 0), (8.7 + 1.3, 0), color: c.orange, w: 1.1pt)
  arr((-1.0, 0), (-0.15, 0), color: c.orange, w: 1.3pt)
  arr((10.75, 0), (11.6, 0), color: c.orange, w: 1.3pt)
  content((-0.6, 0.12), anchor: "south", lab(fill: c.orange)[1.0 A])
  content((11.2, 0.12), anchor: "south", lab(fill: c.orange)[1.0 A])
  tcap((2.3, H + 0.1), [太いところ（4.0 mm²）], anchor: "south")
  tcap((7.7, H + 0.1), [細いところ（1.0 mm²）], anchor: "south")
  tcap((2.4, -H - 0.12), [1秒に 0.018 mm 分], fill: c.orange)
  tcap((7.7, -h - 0.12), [1秒に 0.07 mm 分], fill: c.orange)
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：電荷の動かし方を変えて、力を調べる（磁場は上向き、正の電荷）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, name, kind) = group({
    translate((ox, 0))
    for x in (-1.2, -0.6, 0.6, 1.2) { arr((x, -0.85), (x, 0.95), color: c.green, w: 0.7pt, s: 0.45) }
    if kind == 1 {
      arr((0, 0.1), (0, 0.85), color: c.orange, w: 1.3pt)
      content((-0.08, 0.6), anchor: "east", box(fill: white, inset: 1pt, lab(fill: c.orange)[$bold(v)$]))
    }
    if kind == 2 {
      arr((0.1, 0), (1.05, 0), color: c.orange, w: 1.3pt)
      content((0.85, 0.08), anchor: "south", box(fill: white, inset: 1pt, lab(fill: c.orange)[$bold(v)$]))
      odot((0, -0.45), r: 0.17, col: c.purple)
      content((0.24, -0.47), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.purple)[力]))
    }
    charge((0, 0), r: 0.15)
    tcap((0, -1.0), name, ml: true)
  })
  panel(0, [止まっている\ 力は 0], 0)
  panel(4.4, [磁場の向きに動く\ 力は 0], 1)
  panel(8.8, [磁場を横切って動く\ 力は手前向き], 2)
  content((-1.3, 0.85), anchor: "east", lab(fill: c.green)[$bold(B)$])
})

// 図2.2：一様な磁場（⊙）の中の円運動。左：正の電荷。右：同じ点から出た、速さが2倍ちがう電子
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dots(x0, x1, y0, y1, d) = {
    let i = 0
    let y = y0
    while y <= y1 + 1e-6 {
      let x = x0
      while x <= x1 + 1e-6 {
        circle((x, y), radius: 0.055, fill: white, stroke: (paint: c.green.lighten(35%), thickness: 0.5pt))
        circle((x, y), radius: 0.016, fill: c.green.lighten(35%), stroke: none)
        x = x + d
      }
      y = y + d
    }
  }
  // 左：正の電荷は時計回り
  dots(-1.75, 1.75, -1.75, 1.75, 0.7)
  let R = 1.25
  circle((0, 0), radius: R, stroke: (paint: c.orange, thickness: 1pt))
  for a in (100deg, -20deg, 220deg) {
    let p = (R * calc.cos(a), R * calc.sin(a))
    let t = (calc.sin(a), -calc.cos(a))
    arr(p, (p.at(0) + 0.8 * t.at(0), p.at(1) + 0.8 * t.at(1)), color: c.orange, w: 1.2pt)
    arr(p, (p.at(0) - 0.62 * calc.cos(a), p.at(1) - 0.62 * calc.sin(a)), color: c.purple, w: 1.2pt)
    charge(p, r: 0.12)
  }
  content((0.62, 1.42), anchor: "south", box(fill: white, inset: 1pt, lab(fill: c.orange)[$bold(v)$]))
  content((0.02, 0.72), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.purple)[力]))
  tcap((0, -2.0), [正の電荷：時計回り])
  // 右：電子は反時計回り。P から上へ出る。中心は P の左
  group({
    translate((8.0, 0))
    dots(-3.5, 0.7, -1.75, 1.75, 0.7)
    for (r, th) in ((0.8, 1pt), (1.6, 1pt)) {
      circle((-r, 0), radius: r, stroke: (paint: c.orange, thickness: th))
    }
    for (k, nm) in ((90deg, [4分の1周]), (180deg, [半周]), (270deg, [4分の3周])) {
      let q(r) = (-r + r * calc.cos(k), r * calc.sin(k))
      line((0, 0), q(1.6), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
      for r in (0.8, 1.6) { charge(q(r), sg: -1, r: 0.11) }
    }
    content((-1.6, 1.78), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8pt)[4分の1周]))
    content((-3.38, 0), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8pt)[半周]))
    content((-1.6, -1.78), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8pt)[4分の3周]))
    arr((0, 0), (0, 0.5), color: c.orange, w: 1.2pt, s: 0.4)
    arr((0, 0), (0, 1.0), color: c.orange, w: 1.2pt)
    circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
    content((0.12, -0.05), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[出発点]))
    tcap((-1.4, -2.35), [電子：反時計回り。速さ2倍なら、半径も2倍])
  })
})

// 図2.3：ホール効果。電流はどちらも右向き、磁場は手前向き（⊙）。正でも負でも、下の側へ押される
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let panel(ox, sg, title) = group({
    translate((ox, 0))
    let (w, h) = (4.8, 1.7)
    rect((0, 0), (w, h), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
    for p in ((0.4, 0.5), (0.4, 1.2), (1.1, 0.5), (3.1, 0.5), (3.1, 1.2), (4.45, 0.5), (4.45, 1.2)) { odot(p, r: 0.075, col: c.green) }
    let x0 = 2.1
    let y0 = 0.98
    arr((x0 + sg * 0.12, y0), (x0 + sg * 0.85, y0), color: c.orange, w: 1.2pt)
    arr((x0, y0 - 0.12), (x0, y0 - 0.66), color: c.purple, w: 1.2pt)
    charge((x0, y0), sg: sg, r: 0.14)
    content((x0 + sg * 0.6, y0 + 0.09), anchor: "south", lab(fill: c.orange)[$bold(v)$])
    content((x0 + 0.12, y0 - 0.5), anchor: "west", lab(size: 8.5pt, fill: c.purple)[力])
    // たまった電荷
    for k in range(8) {
      let x = 0.4 + k * 0.57
      content((x, 0.14), text(size: 9pt, weight: "bold", fill: c.ink, if sg > 0 { $+$ } else { $-$ }))
      content((x, h - 0.14), text(size: 9pt, weight: "bold", fill: c.ink, if sg > 0 { $-$ } else { $+$ }))
    }
    // 横向きの電場
    let ex = 3.72
    if sg > 0 { arr((ex, 0.4), (ex, 1.35), color: c.sub, w: 1pt) } else { arr((ex, 1.35), (ex, 0.4), color: c.sub, w: 1pt) }
    content((ex + 0.06, 0.86), anchor: "west", lab(size: 8pt, fill: c.sub)[電場])
    arr((1.6, h + 0.2), (3.2, h + 0.2), color: c.orange, w: 1.3pt)
    content((1.5, h + 0.2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[電流])
    tcap((w / 2, -0.12), title)
  })
  panel(0, 1, [正の電荷が右へ動くと、下が正になる])
  panel(6.0, -1, [電子が左へ動くと、下が負になる（銅）])
})

// 図2.4：一様な磁場の中の長方形の輪を、横から見た図（輪は辺が見えて線分になる）
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let th = 35deg
  let hb = 1.35
  let p1 = (-hb * calc.cos(th), hb * calc.sin(th))
  let p2 = (hb * calc.cos(th), -hb * calc.sin(th))
  for x in (-2.9, -2.1, 2.1, 2.9) { arr((x, -1.35), (x, 1.45), color: c.green, w: 0.7pt) }
  content((-3.0, 1.3), anchor: "east", lab(fill: c.green)[$bold(B)$])
  line(p1, p2, stroke: (paint: c.ink, thickness: 1.8pt))
  // 面に垂直な向き
  let n = (calc.sin(th), calc.cos(th))
  arr((0, 0), (1.25 * n.at(0), 1.25 * n.at(1)), color: c.red, w: 1.1pt)
  content((1.25 * n.at(0) + 0.08, 1.25 * n.at(1)), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.red)[面に垂直な向き]))
  line((0, 0), (0, 1.3), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arcarr((0, 0), 0.95, 90deg - th + 3deg, 90deg - 3deg, color: c.purple, w: 1.2pt, s: 0.5)
  // 力
  arr((p1.at(0) - 0.2, p1.at(1)), (p1.at(0) - 1.35, p1.at(1)), color: c.purple, w: 1.4pt)
  arr((p2.at(0) + 0.2, p2.at(1)), (p2.at(0) + 1.35, p2.at(1)), color: c.purple, w: 1.4pt)
  content((p1.at(0) - 0.55, p1.at(1) + 0.08), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.purple)[力]))
  content((p2.at(0) + 0.55, p2.at(1) - 0.1), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.purple)[力]))
  odot(p1, r: 0.16)
  otimes(p2, r: 0.16)
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：電流の小さな部分がつくる磁場。強さは sin χ / (距離)²（真横の近い点を1とする）
#let S31(x, y) = { let r2 = x * x + y * y; calc.abs(x) / calc.sqrt(r2) / r2 }
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：横から
  let d = 1.15
  line((0, -1.75), (0, 1.8), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  let k = 0.5 * calc.sqrt(2)
  for (x, y, nm) in ((1, 0, [1]), (k, k, [0.7]), (2, 0, [0.25]), (-1, 0, [1]), (-k, k, [0.7]), (-2, 0, [0.25])) {
    line((0, 0), (x * d, y * d), stroke: (paint: c.line, thickness: 0.5pt))
    let s = S31(x, y)
    let rr = 0.1 + 0.12 * s
    if x > 0 { otimes((x * d, y * d), r: rr, col: c.green) } else { odot((x * d, y * d), r: rr, col: c.green) }
    content((x * d + if x > 0 { rr + 0.05 } else { -rr - 0.05 }, y * d + if y == 0 { 0.2 } else { 0.05 }), anchor: if x > 0 { "south-west" } else { "south-east" }, lab(size: 8pt, fill: c.green, nm))
  }
  circle((0, 1.15), radius: 0.05, fill: c.green, stroke: none)
  content((0.08, 1.3), anchor: "west", lab(size: 8pt, fill: c.green)[0])
  arr((0, -0.32), (0, 0.38), color: c.orange, w: 3pt, s: 0.9)
  content((-0.12, -0.42), anchor: "north-east", lab(size: 8.5pt, fill: c.orange)[電流])
  tcap((0, -1.85), [横から見た図（数字は強さ）])
  // 右：電流の先のほうから
  group({
    translate((6.6, 0))
    for (r, w, sp) in ((0.6, 1.4pt, 62deg), (1.1, 1pt, 30deg), (1.6, 0.6pt, 16deg)) {
      circle((0, 0), radius: r, stroke: (paint: c.green.lighten(45%), thickness: 0.5pt))
      for a in (20deg, 140deg, 260deg) { arcarr((0, 0), r, a, a + sp, w: w, s: 0.55) }
    }
    odot((0, 0), r: 0.17)
    tcap((0, -1.85), [電流の先のほうから見た図])
  })
})

// 図3.2：円の手前側は実線。上から見た断面では同じ縮尺で磁場の長さを比べる。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let green = c.green
  let rim = 0.65pt + green
  for r in (0.85, 1.7) {
    let ring(t) = (r * calc.cos(t), 0.39 * r * calc.sin(t))
    curve(ring, 0, calc.pi, stroke: (paint: green, thickness: 0.65pt, dash: "dashed"))
    curve(ring, -calc.pi, 0, stroke: rim)
    arr(ring(-1.32), ring(-1.05), color: green, s: 0.5)
  }
  line((0, -1.55), (0, 1.55), stroke: 2pt + c.orange)
  arr((0, 0.93), (0, 1.65), color: c.orange, w: 1.6pt, s: 0.55)
  content((0.23, 1.26), anchor: "west", lab(fill: c.orange)[電流])
  content((0, -2.03), lab[斜め上から])
  let x = 5.1
  circle((x, 0), radius: 0.14, stroke: 1pt + c.orange, fill: white)
  circle((x, 0), radius: 0.055, fill: c.orange, stroke: none)
  for r in (0.85, 1.7) {
    circle((x, 0), radius: r, stroke: rim)
    circle((x + r, 0), radius: 0.055, fill: green, stroke: none)
    arr((x + r, 0), (x + r, 0.85 / r), color: green, w: 1pt)
    arr((x - r, 0), (x - r, -0.85 / r), color: green, w: 1pt)
  }
  content((x, -2.03), lab[上から見た断面])
  content((x + 2.0, 1.05), anchor: "west", lab(fill: green)[近くで強い])
  content((x + 2.0, 0.25), anchor: "west", lab(fill: green)[遠くで弱い])
})

// 図3.3：円電流の軸の上。向かい合う2つの部分の磁場は、横向きが打ち消し合い、軸の向きだけが残る
#let fig33 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let R = 1.3
  let zp = 1.45
  line((0, -0.65), (0, 2.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.1, -0.62), anchor: "west", lab(size: 8pt, fill: c.sub)[輪の軸])
  circle((0, 0), radius: (R, 0.36), stroke: (paint: c.orange, thickness: 1.5pt))
  arcarr((0, 0), (R, 0.36), -112deg, -72deg, color: c.orange, w: 1.5pt, s: 0.6)
  content((-0.75, -0.42), anchor: "north", lab(size: 8.5pt, fill: c.orange)[電流])
  for sg in (1, -1) {
    circle((sg * R, 0), radius: 0.075, fill: c.orange, stroke: none)
    line((sg * R, 0), (0, zp), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  let k = 0.85 / calc.sqrt(zp * zp + R * R)
  let t(sg) = (sg * zp * k, zp + R * k)
  let top = (0, zp + 2 * R * k)
  for sg in (1, -1) {
    line(t(sg), top, stroke: (paint: c.green, thickness: 0.5pt, dash: "dashed"))
    arr((0, zp), t(sg), color: c.green, w: 0.9pt)
  }
  arr((0, zp), top, color: c.green, w: 1.9pt)
  circle((0, zp), radius: 0.055, fill: c.ink, stroke: none)
  content((R + 0.12, 0), anchor: "west", lab(size: 8pt)[右の部分])
  content((-R - 0.12, 0), anchor: "east", lab(size: 8pt)[左の部分])
  content((t(1).at(0) + 0.08, t(1).at(1)), anchor: "west", lab(size: 8pt, fill: c.green)[右の部分がつくる磁場])
  content((t(-1).at(0) - 0.08, t(-1).at(1)), anchor: "east", lab(size: 8pt, fill: c.green)[左の部分がつくる磁場])
  content((0.1, top.at(1) + 0.05), anchor: "west", lab(size: 8pt, fill: c.green)[合計])
})

// 図3.4：半径 1.0 cm の輪を 1.0 cm おきに並べたときの、軸の上の磁場（輪1個の中心の値を1とする）
#let L33(z) = calc.pow(1 + z * z, -1.5)
#let G33(m, z) = range(-m, m + 1).map(k => L33(z - k)).sum()
#let fig34 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.37, 1.15)
  let gst = (paint: c.sub, thickness: 0.5pt)
  line((-14.3 * sx, 0), (14.6 * sx, 0), stroke: gst, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((14.7 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[軸の上の\ 位置（cm）])
  line((-14.3 * sx, 0), (-14.3 * sx, 2.5 * sy), stroke: gst, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-14.3 * sx, 2.5 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.sub)[磁場（輪1個の中心を1とする）])
  for y in (1, 2) {
    line((-14.3 * sx, y * sy), (14.3 * sx, y * sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
    content((-14.3 * sx - 0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  for x in (-10, -5, 0, 5, 10) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: gst)
    content((x * sx, -0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$])
  }
  // 並んだ輪（横から見て、縦の短い線）
  for k in range(-10, 11) { line((k * sx, -0.32), (k * sx, -0.12), stroke: (paint: c.orange, thickness: 1.2pt)) }
  let g = c.green
  fplot(z => G33(10, z), -14.2, 14.2, sx: sx, sy: sy, n: 230, stroke: (paint: g, thickness: 1.6pt))
  fplot(z => G33(1, z), -14.2, 14.2, sx: sx, sy: sy, n: 180, stroke: (paint: g, thickness: 1pt, dash: "dashed"))
  fplot(z => G33(0, z), -14.2, 14.2, sx: sx, sy: sy, n: 180, stroke: (paint: g, thickness: 0.8pt))
  content((3.6 * sx, 2 * sy + 0.1), anchor: "south-west", lab(size: 8pt, fill: g)[21個])
  content((1.75 * sx, 1.25 * sy), anchor: "west", lab(size: 8pt, fill: g)[3個])
  content((0, 0.3 * sy), lab(size: 8pt, fill: g)[1個])
  for s in (-1, 1) { circle((s * 10.5 * sx, G33(10, 10.5) * sy), radius: 0.06, fill: c.ink, stroke: none) }
  content((10.8 * sx, 1.12 * sy), anchor: "south-west", lab(size: 8pt)[端では半分])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：箱に入る分と出る分。左：正の電荷の電場。右：円電流の磁場（流線は lines.json）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bx = (paint: c.ink, thickness: 1pt, dash: "dashed")
  for k in range(12) {
    let a = 15deg + k * 30deg
    line((0.12 * calc.cos(a), 0.12 * calc.sin(a)), (1.65 * calc.cos(a), 1.65 * calc.sin(a)), stroke: (paint: c.sub, thickness: 0.7pt))
    arr((1.15 * calc.cos(a), 1.15 * calc.sin(a)), (1.4 * calc.cos(a), 1.4 * calc.sin(a)), color: c.sub, w: 0.7pt, s: 0.5)
  }
  charge((0, 0), r: 0.17, col: c.sub)
  rect((-0.8, -0.65), (0.8, 0.65), stroke: bx)
  tcap((0, -1.95), [正の電荷の電場：出ていくだけ])
  group({
    translate((7.2, 0))
    let s = 1.0
    line((0, -1.7), (0, 1.7), stroke: (paint: c.green, thickness: 0.7pt))
    for ln in fl.near { line(..ln.map(p => (p.at(0) * s, p.at(1) * s)), stroke: (paint: c.green, thickness: 0.7pt)) }
    for x in (-0.58, -0.2, 0.2, 0.58) { arr((x, -0.08), (x, 0.12), color: c.green, w: 0.7pt, s: 0.5) }
    odot((-1, 0), r: 0.13)
    otimes((1, 0), r: 0.13)
    rect((0.12, 0.72), (1.45, 1.35), stroke: bx)
    rect((-1.55, -0.45), (-0.68, 0.38), stroke: bx)
    tcap((0, -1.95), [電流の輪の磁場：入った分だけ、出ていく])
  })
})

// 図4.2：左：導線（⊙）を囲む道2つ（半径 1.0 cm と 2.0 cm）と、囲まない道。右：導線の外の羽根車は、運ばれても向きを変えない
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pst = (paint: c.ink, thickness: 1.1pt)
  for (r, l) in ((1.0, 0.9), (2.0, 0.45)) {
    circle((0, 0), radius: r, stroke: pst)
    for a in (75deg, 165deg, 255deg) {
      let p = (r * calc.cos(a), r * calc.sin(a))
      arr(p, (p.at(0) - l * calc.sin(a), p.at(1) + l * calc.cos(a)), color: c.green, w: 1.3pt, s: 0.5)
    }
  }
  odot((0, 0), r: 0.17)
  content((0, -0.24), anchor: "north", lab(size: 8pt, fill: c.orange)[1.0 A])
  content((0, 0.3), anchor: "south", lab(size: 8pt)[1.0 cm])
  content((-1.42, 1.5), anchor: "south-east", box(fill: white, inset: 1pt, lab(size: 8pt)[2.0 cm]))
  // 囲まない道（扇形の帯：半径 1.3〜1.7、角 −25°〜25°）
  let (a0, a1, ra, rb) = (-24deg, 24deg, 1.28, 1.72)
  arc((0, 0), start: a0, stop: a1, radius: rb, anchor: "origin", stroke: (paint: c.ink, thickness: 1.1pt, dash: "dashed"))
  arc((0, 0), start: a0, stop: a1, radius: ra, anchor: "origin", stroke: (paint: c.ink, thickness: 1.1pt, dash: "dashed"))
  for a in (a0, a1) { line((ra * calc.cos(a), ra * calc.sin(a)), (rb * calc.cos(a), rb * calc.sin(a)), stroke: (paint: c.ink, thickness: 1.1pt, dash: "dashed")) }
  content((2.15, 0), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[囲まない道]))
  line((1.75, 0), (2.15, 0), stroke: (paint: c.ink, thickness: 0.5pt))
  tcap((0, -2.2), [道にそって磁場を足す])
  // 右：羽根車
  group({
    translate((7.6, 0))
    for (r, w) in ((0.62, 1.3pt), (1.3, 0.9pt), (1.98, 0.6pt)) {
      circle((0, 0), radius: r, stroke: (paint: c.green.lighten(45%), thickness: 0.5pt))
      for a in (40deg, 130deg, 220deg, 310deg) { arcarr((0, 0), r, a, a + 0.42 / r / r * 57.3deg + 4deg, w: w, s: 0.5) }
    }
    odot((0, 0), r: 0.17)
    for a in (0deg, 90deg, 180deg, 270deg) {
      let (x, y) = (1.3 * calc.cos(a), 1.3 * calc.sin(a))
      circle((x, y), radius: 0.36, fill: white, stroke: none)
      line((x - 0.32, y), (x + 0.32, y), stroke: (paint: c.ink, thickness: 1.1pt))
      line((x, y - 0.32), (x, y + 0.32), stroke: (paint: c.ink, thickness: 1.1pt))
      circle((x, y + 0.32), radius: 0.085, fill: c.ink, stroke: none)
    }
    tcap((0, -2.2), [導線の外の羽根車（黒い印は、いつも上）])
  })
})

// 図4.3：半径 1.0 mm の太い導線（1.0 A、一様）。B は中で s に比例、外で 1/s。表面で 2.0×10⁻⁴ T
#let B43(s) = if s <= 1 { 2 * s } else { 2 / s }
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 1.0, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.2pt))
  circle((0, 0), radius: 0.5, fill: c.orange.lighten(65%), stroke: (paint: c.ink, thickness: 1.1pt))
  circle((0, 0), radius: 1.45, stroke: (paint: c.ink, thickness: 1.1pt, dash: "dashed"))
  content((0, 0), lab(size: 8pt)[$1\/4$])
  content((0, -0.74), lab(size: 8pt, fill: c.orange)[導線])
  tcap((0, -1.62), [円が囲む電流])
  group({
    translate((3.6, -1.2))
    let (sx, sy) = (1.35, 1.0)
    line((sx, 0), (sx, 2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    xy-axes(x1: 4, y1: 2.2, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (1, 2), xl: [軸からの距離（mm）], yl: [磁場（$10^(-4)$~T）])
    fplot(B43, 0, 1, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.4pt))
    fplot(B43, 1, 4, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.4pt))
    circle((0.5 * sx, B43(0.5) * sy), radius: 0.06, fill: c.ink, stroke: none)
    content((1.1 * sx, 2 * sy + 0.02), anchor: "south-west", lab(size: 8pt)[表面])
    content((0.5 * sx, 0.18), lab(size: 8pt, fill: c.orange)[中])
    content((2.6 * sx, 0.18), lab(size: 8pt, fill: c.sub)[外])
  })
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：同じ形。左：帯電した直線のまわりの φ（棒の高さ）。右：直線電流のまわりの A（矢印の長さ）。どちらも ln(s₀/s)、s₀ = 5
#let H51(s) = calc.ln(5 / s)
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ss = (0.7, 1.4, 2.1, 2.8, 3.5, 4.2)
  // 左
  line((0, -0.35), (0, 2.35), stroke: (paint: c.sub, thickness: 2.2pt))
  for k in range(5) { charge((0, 0.0 + k * 0.5), r: 0.12, col: c.sub) }
  line((0, -0.35), (4.7, -0.35), stroke: (paint: c.line, thickness: 0.6pt))
  for s in ss { rect((s - 0.11, -0.35), (s + 0.11, -0.35 + H51(s)), fill: c.sub.lighten(55%), stroke: (paint: c.sub, thickness: 0.6pt)) }
  curve(s => (s, -0.35 + H51(s)), 0.42, 4.6, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((1.75, 1.75), anchor: "west", lab(size: 8.5pt, fill: c.sub)[ポテンシャル $phi$ の値])
  tcap((2.2, -0.55), [帯電した直線のまわり])
  // 右
  group({
    translate((7.0, 0))
    arr((0, -0.35), (0, 2.45), color: c.orange, w: 2.4pt, s: 0.8)
    content((-0.12, 2.2), anchor: "east", lab(fill: c.orange)[電流])
    line((0, -0.35), (4.7, -0.35), stroke: (paint: c.line, thickness: 0.6pt))
    for s in ss { arr((s, -0.35), (s, -0.35 + H51(s)), color: c.blue, w: 1.5pt, s: if s > 4 { 0.35 } else { 0.55 }) }
    curve(s => (s, -0.35 + H51(s)), 0.42, 4.6, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    content((0.8, 1.95), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$bold(A)$])
    // 羽根車と磁場
    let (x, y) = (3.0, 1.55)
    line((x - 0.3, y), (x + 0.3, y), stroke: (paint: c.ink, thickness: 1.1pt))
    line((x, y - 0.3), (x, y + 0.3), stroke: (paint: c.ink, thickness: 1.1pt))
    circle((x, y + 0.3), radius: 0.075, fill: c.ink, stroke: none)
    arcarr((x, y), 0.46, 155deg, 15deg, color: c.ink, w: 0.9pt, s: 0.5)
    otimes((4.05, y), r: 0.17, col: c.green)
    content((4.28, y), anchor: "west", lab(fill: c.green)[$bold(B)$])
    tcap((2.2, -0.55), [まっすぐな電流のまわり])
  })
})

// 図5.2：長いソレノイド（半径 2.0 cm）を軸の向きから見た図と、外の半径 4.0 cm の円。A の長さは大きさに比例（中 s/R、外 R/s）
#let A52(s, R) = if s <= R { s / R } else { R / s }
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.95
  circle((0, 0), radius: R, fill: c.green-l, stroke: (paint: c.orange, thickness: 2pt))
  for (x, y) in ((0, 0), (0.32, 0.18), (-0.32, 0.18), (0, -0.36), (0.7, -0.28), (-0.7, -0.28), (0, 0.72)) { odot((x, y), r: 0.085, col: c.green) }
  circle((0, 0), radius: 2 * R, stroke: (paint: c.ink, thickness: 1.1pt, dash: "dashed"))
  for r in (0.55, 1.35, 2 * R) {
    let sp = 0.92 * 57.3deg / r * A52(r, R)
    for a in (35deg, 155deg, 275deg) { arcarr((0, 0), r, a, a + sp, color: c.blue, w: 1.4pt, s: 0.55) }
  }
  content((1.42 * calc.cos(58deg) + 0.05, 1.42 * calc.sin(58deg) + 0.05), anchor: "south-west", box(fill: white, inset: 1pt, lab(fill: c.blue)[$bold(A)$]))
  let note(y, p, col, body) = {
    line((2.75, y), p, stroke: (paint: col, thickness: 0.6pt))
    content((2.85, y), anchor: "west", lab(size: 8.5pt, fill: col, body))
  }
  note(1.3, (1.9 * calc.cos(25deg), 1.9 * calc.sin(25deg)), c.ink, [半径 4.0 cm の円：磁場は 0、循環は $6.3 times 10^(-6)$~T·m²])
  note(0.0, (0.72, 0.1), c.green, [中の磁場（手前向き）：$5.0 times 10^(-3)$~T])
  note(-1.2, (0.95 * calc.cos(-40deg), 0.95 * calc.sin(-40deg)), c.orange, [ソレノイドの巻き線（半径 2.0 cm）])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：左：小さな円電流の磁場。右：正負の電荷の組の電場（流線は lines.json。赤道を同じ距離で横切る線どうし）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.25
  let draw(lns, col) = for ln in lns { line(..ln.map(p => (p.at(0) * s, p.at(1) * s)), stroke: (paint: col, thickness: 0.7pt)) }
  let down(col) = for x in (0.55, 0.95, 1.5) { for sg in (1, -1) { arr((sg * x * s, 0.1), (sg * x * s, -0.12), color: col, w: 0.7pt, s: 0.5) } }
  line((0, -1.5 * s), (0, 1.5 * s), stroke: (paint: c.green, thickness: 0.7pt))
  draw(fl.loop, c.green)
  down(c.green)
  arr((0, -0.2), (0, 0.42), color: c.green, w: 1.6pt)
  odot((-fl.A * s, 0), r: 0.12)
  otimes((fl.A * s, 0), r: 0.12)
  tcap((0, -1.5 * s - 0.15), [小さな電流の輪の磁場\ まん中では上向き], ml: true)
  group({
    translate((6.4, 0))
    line((0, fl.H * s), (0, 1.5 * s), stroke: (paint: c.sub, thickness: 0.7pt))
    line((0, -1.5 * s), (0, -fl.H * s), stroke: (paint: c.sub, thickness: 0.7pt))
    draw(fl.pair, c.sub)
    down(c.sub)
    arr((0, 0.17), (0, -0.2), color: c.sub, w: 1.6pt, s: 0.5)
    charge((0, fl.H * s + 0.06), r: 0.14, col: c.sub)
    charge((0, -fl.H * s - 0.06), sg: -1, r: 0.14, col: c.sub)
    tcap((0, -1.5 * s - 0.15), [正負の電荷の組の電場\ まん中では下向き], ml: true)
  })
})

// 図6.2：左：一様な磁場の中の輪（回される）。右：上ほど強い磁場の中の輪（引かれる）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左
  for x in (-1.75, -1.05, 1.05, 1.75) { arr((x, -1.3), (x, 1.45), color: c.green, w: 0.8pt) }
  let th = 45deg
  let hb = 0.75
  let p1 = (-hb * calc.cos(th), hb * calc.sin(th))
  let p2 = (hb * calc.cos(th), -hb * calc.sin(th))
  line(p1, p2, stroke: (paint: c.ink, thickness: 1.6pt))
  arr((0, 0), (0.75, 0.75), color: c.red, w: 1.6pt)
  content((0.6, 0.45), anchor: "north-west", lab(fill: c.red)[$bold(m)$])
  arcarr((0, 0), 1.1, 50deg, 85deg, color: c.purple, w: 1.3pt, s: 0.55)
  odot(p1, r: 0.13)
  otimes(p2, r: 0.13)
  tcap((0, -1.45), [一様な磁場：回されるだけ])
  // 右：流線は上へいくほど寄り集まる
  group({
    translate((6.4, 0))
    for k in (-3, -2, -1, 1, 2, 3) {
      let g(y) = (k * 0.62 * calc.exp(-0.34 * y), y)
      curve(g, -1.3, 1.45, stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
    }
    let a = 0.95
    line((-a, 0), (a, 0), stroke: (paint: c.ink, thickness: 1.6pt))
    arr((0, 0), (0, 0.8), color: c.red, w: 1.6pt)
    content((-0.1, 0.62), anchor: "east", lab(fill: c.red)[$bold(m)$])
    // 端にはたらく力は、磁場に垂直：右端で磁場は内へ傾くので、力は外向きと少し上向き
    for sg in (1, -1) {
      let sl = 0.34 * a
      let n = calc.sqrt(1 + sl * sl)
      arr((sg * (a + 0.14), 0.05), (sg * (a + 0.14 + 0.95 / n), 0.05 + 0.95 * sl / n), color: c.purple, w: 1.4pt)
    }
    content((a + 1.2, 0.33), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.purple)[力]))
    odot((-a, 0), r: 0.13)
    otimes((a, 0), r: 0.13)
    tcap((0, -1.45), [上ほど強い磁場：強いほうへ引かれる])
  })
})
