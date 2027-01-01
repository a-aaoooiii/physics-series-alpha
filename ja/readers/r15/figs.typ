// 読み物第15巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r15.py で確かめる。
// 色の意味（本編第15巻の図に合わせる）：場の矢印・流れ＝橙、面と、その法線＝青、面の影＝緑、
// 打ち消し合う境目・入ってくる分（負）＝赤、スカラー場の値＝紫。発散と法則は黒と灰。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot, axes2, quiver

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hw = 1.42
  let hh = 0.52
  let node(p, name, sub, col, fc) = {
    rect((p.at(0) - hw, p.at(1) - hh), (p.at(0) + hw, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content((p.at(0), p.at(1) + 0.17), text(size: 9.5pt, weight: "bold", fill: col, name))
    content((p.at(0), p.at(1) - 0.22), text(size: 8pt, fill: c.ink, sub))
  }
  let (x1, x2, x3) = (0, 5.6, 11.6)
  let (y1, y2, y3) = (0, -2.15, -4.2)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let mk2 = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.5)
  let arc1 = ((x1, hh), (x1, 1.25), (x3, 1.25), (x3, hh))
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round", join: "round")
    line((x1 + hw, y1), (x2 - hw, y1), stroke: rt)
    line((x2, y1 - hh), (x2, y2 + hh), stroke: rt)
    line((x2 + hw, y1), (x3 - hw, y1), stroke: rt)
    line((x3, y1 - hh), (x3, y2 + hh), stroke: rt)
    line((x2 + hw, y2), (x3 - hw, y2), stroke: rt)
    line(..arc1, stroke: rt)
    line((x2, y2 - hh), (x2, y3 + hh), stroke: rt)
    line((x2 + hw, y3), (x3 - hw, y3), stroke: rt)
  }
  node((x1, y1), [スカラー場 $f$], [各点に数], c.purple, c.purple-l)
  node((x2, y1), [ベクトル場 $bold(A)$], [各点に矢印], c.orange, c.orange-l)
  node((x3, y1), [発散 $op("div") bold(A)$], [各点の湧き出し], c.ink, c.gray-l)
  node((x2, y2), [流束 $Phi$], [面を通り抜ける量], c.blue, c.blue-l)
  node((x3, y2), [発散の合計], [中の湧き出し全部], c.ink, c.gray-l)
  node((x2, y3), [連続の式], [となりへ流れる], c.ink, white)
  node((x3, y3), [拡散方程式], [温度がならされる], c.ink, white)
  // 矢印と、その名前
  line((x1 + hw + 0.06, y1), (x2 - hw - 0.06, y1), stroke: st, mark: mk)
  content(((x1 + x2) / 2, 0.12), anchor: "south", lab[勾配])
  line((x2 + hw + 0.06, y1), (x3 - hw - 0.06, y1), stroke: st, mark: mk)
  content(((x2 + x3) / 2, 0.12), anchor: "south", lab[小さな箱の])
  content(((x2 + x3) / 2, -0.12), anchor: "north", lab[出入り $div$ 体積])
  line((x2, y1 - hh - 0.06), (x2, y2 + hh + 0.06), stroke: st, mark: mk)
  content((x2 - 0.15, (y1 + y2) / 2), anchor: "east", lab[面の上で足す])
  line((x3, y1 - hh - 0.06), (x3, y2 + hh + 0.06), stroke: st, mark: mk)
  content((x3 - 0.15, (y1 + y2) / 2), anchor: "east", lab[中で足す])
  line((x2 + hw + 0.06, y2), (x3 - hw - 0.06, y2), stroke: (paint: c.sub, thickness: 1.4pt), mark: mk2)
  content(((x2 + x3) / 2, y2 + 0.14), anchor: "south", lab[ガウスの定理])
  content(((x2 + x3) / 2, y2 - 0.14), anchor: "north", lab[（等しい）])
  line(..arc1, stroke: st, mark: mk)
  content(((x1 + x3) / 2, 1.33), anchor: "south", lab[ラプラシアン（勾配をとって、その発散をとる）])
  line((x2, y2 - hh - 0.06), (x2, y3 + hh + 0.06), stroke: st, mark: mk)
  content((x2 - 0.15, (y2 + y3) / 2), anchor: "east", lab[保存する量に使う])
  line((x2 + hw + 0.06, y3), (x3 - hw - 0.06, y3), stroke: st, mark: mk)
  content(((x2 + x3) / 2, y3 + 0.12), anchor: "south", lab[熱は温度の])
  content(((x2 + x3) / 2, y3 - 0.12), anchor: "north", lab[坂を下る])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((2.0, 0.32), 1)
    tag((x2 + 0.4, -0.86), 1)
    tag((x2 + 0.4, -1.32), 3)
    tag((7.38, 0.32), 2)
    tag((7.38, -0.36), 3)
    tag((x3 + 0.4, -1.08), 2)
    tag((7.38, y2 + 0.32), 2)
    tag((7.38, y2 - 0.36), 4)
    tag((0.45, 0.95), 5)
    tag((x2 + 0.4, (y2 + y3) / 2), 6)
    tag((7.38, y3 + 0.32), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：左は部屋の断面の温度（16 + 2i + j ℃。i は左から、j は下から）、右は川の流れ（速さは 1 − (y/1.35)² に比例）
#let T11(i, j) = 16 + 2 * i + j
#let fig11 = {
  let room = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    rect((-0.6, -0.55), (4.35, 2.35), stroke: (paint: c.sub, thickness: 0.9pt), radius: 1pt)
    line((-0.6, 0.55), (-0.6, 1.7), stroke: (paint: c.blue.lighten(45%), thickness: 3pt))
    rect((4.05, -0.45), (4.27, 0.65), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
    content((-0.72, 1.12), anchor: "east", lab(size: 8pt, fill: c.sub)[窓])
    content((4.45, 0.1), anchor: "west", lab(size: 8pt, fill: c.sub)[暖房])
    for i in range(4) {
      for j in range(3) {
        circle((i * 1.15, j * 0.95 - 0.12), radius: 0.03, fill: c.sub, stroke: none)
        content((i * 1.15, j * 0.95 - 0.02), anchor: "south", text(size: 9.5pt, fill: c.purple)[#T11(i, j)])
      }
    }
  })
  let river = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let W = 1.45
    let v(y) = 1 - y * y / (1.35 * 1.35)
    rect((-0.2, W), (5.3, W + 0.16), fill: c.gray-l, stroke: none)
    rect((-0.2, -W), (5.3, -W - 0.16), fill: c.gray-l, stroke: none)
    line((-0.2, W), (5.3, W), stroke: (paint: c.sub, thickness: 0.9pt))
    line((-0.2, -W), (5.3, -W), stroke: (paint: c.sub, thickness: 0.9pt))
    for i in range(4) {
      for j in range(5) {
        let y = -1.16 + 0.58 * j
        arr((0.1 + i * 1.25, y), (0.1 + i * 1.25 + 1.05 * v(y), y), color: c.orange, w: 1.1pt, s: 0.55)
      }
    }
    content((5.4, W), anchor: "west", lab(size: 8pt, fill: c.sub)[岸])
    content((5.4, -W), anchor: "west", lab(size: 8pt, fill: c.sub)[岸])
  })
  grid(columns: 2, column-gutter: 7mm, row-gutter: 5pt, align: center + horizon,
    room, river,
    text(size: 9pt)[(a) 部屋の温度（℃）], text(size: 9pt)[(b) 上から見た川の流れ])
}

// 図1.2：広がる場 (x, y, 0) と回る場 (−y, x, 0) の、矢印（薄い）と流線
#let fig12 = {
  let faint = c.orange.lighten(55%)
  let radial = cetz.canvas(length: 1.45cm, {
    import cetz.draw: *
    quiver((x, y) => (x, y), r: 1.0, n: 7, scale: 0.2, color: faint)
    for k in range(8) {
      let t = k * calc.pi / 4 + calc.pi / 8
      arr((0.1 * calc.cos(t), 0.1 * calc.sin(t)), (1.32 * calc.cos(t), 1.32 * calc.sin(t)), color: c.orange, w: 1.2pt)
    }
    circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  })
  let circles = cetz.canvas(length: 1.45cm, {
    import cetz.draw: *
    quiver((x, y) => (-y, x), r: 1.0, n: 7, scale: 0.2, color: faint)
    for R in (0.42, 0.82, 1.22) {
      circle((0, 0), radius: R, stroke: (paint: c.orange, thickness: 1.2pt))
      for t in (calc.pi / 4, 5 * calc.pi / 4) {
        let p = (R * calc.cos(t), R * calc.sin(t))
        let d = (-calc.sin(t) * 0.12, calc.cos(t) * 0.12)
        arr((p.at(0) - d.at(0) / 2, p.at(1) - d.at(1) / 2), (p.at(0) + d.at(0) / 2, p.at(1) + d.at(1) / 2), color: c.orange, w: 1.2pt, s: 0.75)
      }
    }
    circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  })
  grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center,
    radial, circles,
    text(size: 9pt)[(a) 広がる場], text(size: 9pt)[(b) 回る場])
}

// 図1.3：速さ 2 m/s の流れの中の、面積 3 m² の枠（横から見た図）。正面・60°・平行
// 枠の長さ 1.6、流れの線は 0.2 おきに8本。枠を通るのは 8本・4本・0本
#let panel13(deg, name, val, shadow) = cetz.canvas(length: 1.05cm, {
  import cetz.draw: *
  let L = 0.8
  rect((-1.72, -2.1), (1.6, 1.2), stroke: none)
  let th = deg * 1deg
  // 枠の端（法線が流れの向きと th をなす）
  let p1 = (-L * calc.sin(th), L * calc.cos(th))
  let p2 = (L * calc.sin(th), -L * calc.cos(th))
  let half = L * calc.cos(th)
  for k in range(8) {
    let y = -0.7 + 0.2 * k
    let hit = calc.abs(y) < half
    arr((-1.45, y), (1.45, y), color: if hit { c.orange } else { c.orange.lighten(60%) }, w: if hit { 1.1pt } else { 0.8pt }, s: 0.45)
  }
  if half > 0.01 {
    line((-1.62, -half), (-1.62, half), stroke: (paint: c.green, thickness: 2.4pt))
  } else { circle((-1.62, 0), radius: 0.05, fill: c.green, stroke: none) }
  if deg > 0 and deg < 90 {
    line(p1, (-1.62, p1.at(1)), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
    line(p2, (-1.62, p2.at(1)), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"))
  }
  line(p1, p2, stroke: (paint: c.blue, thickness: 3pt))
  let nl = 1.12
  arr((0, 0), (nl * calc.cos(th), nl * calc.sin(th)), color: c.blue, w: 1.4pt, s: 0.65)
  let np = if deg == 0 { (nl + 0.05, 0.22) } else if deg == 90 { (0.2, nl - 0.05) } else { (nl * calc.cos(th) + 0.18, nl * calc.sin(th)) }
  content(np, anchor: "center", box(fill: white, inset: 1pt, lab(fill: c.blue)[$hat(bold(n))$]))
  if deg == 60 {
    arc((0, 0), start: 0deg, stop: th, radius: 0.45, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
    content((0.72, 0.4), box(fill: white, inset: 1pt, lab(size: 8pt)[$60 degree$]))
  }
  content((0, -1.02), anchor: "north", lab[#name])
  content((0, -1.42), anchor: "north", text(size: 9.5pt, weight: "bold")[#val])
  content((0, -1.86), anchor: "north", lab(size: 8pt, fill: c.green)[#shadow])
})
#let fig13 = grid(columns: 3, column-gutter: 5mm, align: top,
  panel13(0, [正面に向ける], [6 m³/s], [影は枠と同じ大きさ]),
  panel13(60, [$60 degree$ 傾ける], [3 m³/s], [影は半分]),
  panel13(90, [流れと平行], [0 m³/s], [影は0]))

// 斜めから見た箱（x は右、y は奥、z は上）
#let P3(x, y, z) = (x + 0.42 * y, z + 0.3 * y)
#let cube-back(a, st) = {
  import cetz.draw: *
  line(P3(0, a, 0), P3(a, a, 0), stroke: st)
  line(P3(0, a, 0), P3(0, 0, 0), stroke: st)
  line(P3(0, a, 0), P3(0, a, a), stroke: st)
}
#let cube-front(a, st) = {
  import cetz.draw: *
  line(P3(0, 0, 0), P3(a, 0, 0), P3(a, 0, a), P3(0, 0, a), close: true, stroke: st)
  line(P3(0, 0, a), P3(0, a, a), P3(a, a, a), P3(a, 0, a), stroke: st)
  line(P3(a, 0, 0), P3(a, a, 0), P3(a, a, a), stroke: st)
}

// 図1.4：速さ 2 m/s の川に沈めた、1辺 1 m の箱。外向きを正にすると、左は −2、右は +2 m³/s
#let fig14 = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let a = 1.7
  let bl = (paint: c.blue, thickness: 1.1pt)
  let hid = (paint: c.blue, thickness: 0.6pt, dash: "dashed")
  line(P3(0, 0, 0), P3(0, a, 0), P3(0, a, a), P3(0, 0, a), close: true, fill: c.blue-l, stroke: none)
  line(P3(a, 0, 0), P3(a, a, 0), P3(a, a, a), P3(a, 0, a), close: true, fill: c.blue-l, stroke: none)
  cube-back(a, hid)
  // 流れ（橙）：左の面から入り、右の面から出る
  arr(P3(-1.9, a / 2, a / 2 - 0.22), P3(0, a / 2, a / 2 - 0.22), color: c.orange, w: 1.6pt, s: 0.75)
  line(P3(0, a / 2, a / 2 - 0.22), P3(a, a / 2, a / 2 - 0.22), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  arr(P3(a, a / 2, a / 2 - 0.22), P3(a + 1.9, a / 2, a / 2 - 0.22), color: c.orange, w: 1.6pt, s: 0.75)
  cube-front(a, bl)
  // 外向きの法線（青）
  arr(P3(0, a / 2, a / 2 + 0.25), P3(-0.85, a / 2, a / 2 + 0.25), color: c.blue, w: 1.3pt, s: 0.65)
  arr(P3(a, a / 2, a / 2 + 0.25), P3(a + 0.85, a / 2, a / 2 + 0.25), color: c.blue, w: 1.3pt, s: 0.65)
  arr(P3(a / 2, a / 2, a), P3(a / 2, a / 2, a + 0.75), color: c.blue, w: 1.3pt, s: 0.65)
  content(P3(a / 2 + 0.12, a / 2, a + 0.6), anchor: "west", lab(fill: c.blue)[外向きの法線 $hat(bold(n))$])
  content(P3(-2.0, a / 2, a / 2 - 0.22), anchor: "east", align(right, lab[左の面から入る\ #text(fill: c.red, weight: "bold")[$-2$~m³/s]]))
  content(P3(a + 2.0, a / 2, a / 2 - 0.22), anchor: "west", lab[右の面から出る\ #text(fill: c.blue, weight: "bold")[$+2$~m³/s]])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：下流ほど速い流れ（速さ x² m/s）に置いた、1辺 0.1 m の箱。左の面は x = 1、右の面は x = 1.1
// 矢印の長さは、速さ 1 と 1.21 に比例（1 m/s を 1.5 で描く）
#let fig21 = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let a = 1.7
  let u = 1.5
  let bl = (paint: c.blue, thickness: 1.1pt)
  let hid = (paint: c.blue, thickness: 0.6pt, dash: "dashed")
  line(P3(0, 0, 0), P3(0, a, 0), P3(0, a, a), P3(0, 0, a), close: true, fill: c.blue-l, stroke: none)
  line(P3(a, 0, 0), P3(a, a, 0), P3(a, a, a), P3(a, 0, a), close: true, fill: c.blue-l, stroke: none)
  cube-back(a, hid)
  arr(P3(-1.0 * u, a / 2, a / 2), P3(0, a / 2, a / 2), color: c.orange, w: 1.8pt, s: 0.75)
  arr(P3(a, a / 2, a / 2), P3(a + 1.21 * u, a / 2, a / 2), color: c.orange, w: 1.8pt, s: 0.75)
  cube-front(a, bl)
  content(P3(-1.0 * u - 0.12, a / 2, a / 2), anchor: "east", align(right, lab[左の面（速さ 1 m/s）\ 毎秒 0.0100 m³ 入る]))
  content(P3(a + 1.21 * u + 0.12, a / 2, a / 2), anchor: "west", lab[右の面（速さ 1.21 m/s）\ 毎秒 0.0121 m³ 出る])
  content(P3(0, 0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = 1$~m])
  content(P3(a, 0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = 1.1$~m])
})

// 図2.2：3つの場に、同じ箱（0.2 ≤ x, y ≤ 0.8。奥行きは1とする）を置いて、出入りを比べる
// 一様：入る 0.6・出る 0.6、広がる：0.24・0.96、回る：0.6・0.6
#let panel22(f, inn, out) = cetz.canvas(length: 1.45cm, {
  import cetz.draw: *
  axes2(r: 1.0, pad: 0.18)
  quiver(f, r: 1.0, n: 7, scale: 0.2)
  rect((0.2, 0.2), (0.8, 0.8), stroke: (paint: c.blue, thickness: 1.5pt), fill: c.blue-l.transparentize(55%))
  let s = 1.35
  for (y, v, col, name) in ((-1.55, inn, c.red, [入る]), (-1.88, out, c.blue, [出る])) {
    content((-0.72, y), anchor: "east", lab(size: 8pt)[#name])
    rect((-0.65, y - 0.1), (-0.65 + s * v, y + 0.1), fill: col.lighten(35%), stroke: none)
    content((-0.65 + s * v + 0.05, y), anchor: "west", lab(size: 8pt)[#v])
  }
})
#let fig22 = grid(columns: 3, column-gutter: 5mm, row-gutter: 5pt, align: center,
  panel22((x, y) => (1, 0), 0.6, 0.6), panel22((x, y) => (x, y), 0.24, 0.96), panel22((x, y) => (-y, x), 0.6, 0.6),
  text(size: 9pt)[(a) 一様な場], text(size: 9pt)[(b) 広がる場], text(size: 9pt)[(c) 回る場],
  text(size: 9pt, weight: "bold")[発散は 0], text(size: 9pt, weight: "bold")[発散は 2], text(size: 9pt, weight: "bold")[発散は 0])

// 図2.3：左は、図2.1の流れの中の2つの箱（x = 1〜2、2〜3。断面 1 m²）。右は、箱を積んだ立体の断面
#let fig23 = {
  let pair = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let bl = (paint: c.blue, thickness: 1.3pt)
    let rd = (paint: c.red, thickness: 2pt)
    let num(p, s, col) = content(p, text(size: 9pt, weight: "bold", fill: col)[#s])
    // 上の段：離して描いた2つの箱
    rect((0, 0), (1.5, 1.2), fill: c.blue-l, stroke: bl)
    rect((3.0, 0), (4.5, 1.2), fill: c.blue-l, stroke: bl)
    line((1.5, 0), (1.5, 1.2), stroke: rd)
    line((3.0, 0), (3.0, 1.2), stroke: rd)
    arr((-0.75, 0.6), (-0.05, 0.6), color: c.orange, w: 1.3pt)
    arr((1.55, 0.6), (2.95, 0.6), color: c.orange, w: 1.3pt)
    arr((4.55, 0.6), (5.35, 0.6), color: c.orange, w: 1.3pt)
    num((-0.45, 0.88), [1], c.ink)
    num((1.9, 0.88), [4], c.red)
    num((2.6, 0.88), [4], c.red)
    num((4.9, 0.88), [9], c.ink)
    content((0.75, 0.6), align(center, lab[箱1\ $4 - 1 = 3$]))
    content((3.75, 0.6), align(center, lab[箱2\ $9 - 4 = 5$]))
    content((2.25, 1.3), anchor: "south", lab(size: 8pt, fill: c.red)[同じ1枚の面])
    // 下の段：くっつけた箱
    rect((0.75, -2.0), (3.75, -0.8), fill: c.blue-l, stroke: bl)
    line((2.25, -2.0), (2.25, -0.8), stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
    arr((0, -1.4), (0.7, -1.4), color: c.orange, w: 1.3pt)
    arr((3.8, -1.4), (4.6, -1.4), color: c.orange, w: 1.3pt)
    num((0.3, -1.12), [1], c.ink)
    num((4.15, -1.12), [9], c.ink)
    content((2.25, -1.4), box(fill: c.blue-l, inset: 2pt, lab[合わせて $9 - 1 = 8$]))
  })
  let block-fig = cetz.canvas(length: 1.0cm, {
    import cetz.draw: *
    let inner = (paint: c.red, thickness: 0.6pt, dash: "dashed")
    line((0, 0), (3, 0), (3, 1), (1.5, 1), (1.5, 2), (0, 2), close: true, fill: c.blue-l, stroke: none)
    for gx in (0.5, 1.0) { line((gx, 0), (gx, 2), stroke: inner) }
    for gx in (1.5, 2.0, 2.5) { line((gx, 0), (gx, 1), stroke: inner) }
    line((0, 0.5), (3, 0.5), stroke: inner)
    line((0, 1.0), (1.5, 1.0), stroke: inner)
    line((0, 1.5), (1.5, 1.5), stroke: inner)
    line((0, 0), (3, 0), (3, 1), (1.5, 1), (1.5, 2), (0, 2), close: true, stroke: (paint: c.blue, thickness: 2pt))
    let out(p, d) = arr(p, (p.at(0) + 0.42 * d.at(0), p.at(1) + 0.42 * d.at(1)), color: c.blue, w: 1.1pt, s: 0.6)
    for (p, d) in (((3, 0.5), (1, 0)), ((1.5, 1.5), (1, 0)), ((2.25, 1), (0, 1)), ((0.75, 2), (0, 1)), ((0, 0.5), (-1, 0)), ((0, 1.5), (-1, 0)), ((0.75, 0), (0, -1)), ((2.25, 0), (0, -1))) { out(p, d) }
  })
  grid(columns: 2, column-gutter: 9mm, row-gutter: 6pt, align: center + horizon,
    pair, block-fig,
    text(size: 9pt)[(a) 2つの箱を、くっつける（単位は m³/s）], text(size: 9pt)[(b) 箱を積んだ立体（断面）])
}

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：地球の緯線と経線（15° おき）。赤道の近く（緯度 0〜15°）と、緯度 60〜75° に、同じ 15° × 15° のかけら。
// 右は、緯度・経度1度ずつのかけらの辺の長さ（1度は約 111 km、緯度 60° では横が半分）
#let fig31 = {
  let al = 25deg
  let R = 1.85
  let P(th, ph) = (R * calc.sin(th) * calc.cos(ph), R * (calc.sin(th) * calc.sin(ph) * calc.sin(al) + calc.cos(th) * calc.cos(al)))
  let vis(th, ph) = -calc.sin(th) * calc.sin(ph) * calc.cos(al) + calc.cos(th) * calc.sin(al) > -0.001
  let globe = cetz.canvas(length: 1.05cm, {
    import cetz.draw: *
    let seg(f, g, n, st) = {
      // 見えている部分だけを、続きごとに描く
      let run = ()
      for i in range(n + 1) {
        let (th, ph) = f(i / n)
        if vis(th, ph) { run.push(P(th, ph)) } else { if run.len() > 1 { line(..run, stroke: st) }; run = () }
      }
      if run.len() > 1 { line(..run, stroke: st) }
    }
    circle((0, 0), radius: R, fill: white, stroke: (paint: c.blue, thickness: 1pt))
    let edge(a, b, f) = range(13).map(i => f(a + (b - a) * i / 12))
    let patch(t0, t1, p0, p1) = {
      let q = (edge(p0, p1, t => P(t0, t)) + edge(t0, t1, t => P(t, p1)) + edge(p1, p0, t => P(t1, t)) + edge(t1, t0, t => P(t, p0)))
      line(..q, close: true, fill: c.blue.lighten(60%), stroke: (paint: c.blue, thickness: 1.4pt))
    }
    let g = (paint: c.sub.lighten(35%), thickness: 0.5pt)
    for k in range(1, 12) { seg(u => (k * 15deg, 360deg * u), none, 144, g) }
    for k in range(24) { seg(u => (180deg * u, k * 15deg), none, 90, g) }
    seg(u => (90deg, 360deg * u), none, 144, (paint: c.blue, thickness: 0.9pt))
    patch(75deg, 90deg, -75deg, -60deg)
    patch(15deg, 30deg, -75deg, -60deg)
    content((P(90deg, -8deg).at(0) + 0.12, P(90deg, -8deg).at(1) - 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[赤道])
    content((0, R + 0.02), anchor: "south", lab(size: 8pt, fill: c.sub)[北極の側])
  })
  let zoom = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let s = 1.5
    let bl = (paint: c.blue, thickness: 1.4pt)
    rect((0, 0), (s, s), fill: c.blue.lighten(75%), stroke: bl)
    rect((3.3, 0), (3.3 + s / 2, s), fill: c.blue.lighten(75%), stroke: bl)
    content((-0.1, s / 2), anchor: "east", lab(size: 8pt)[111 km])
    content((s / 2, -0.1), anchor: "north", lab(size: 8pt)[111 km])
    content((3.2, s / 2), anchor: "east", lab(size: 8pt)[111 km])
    content((3.3 + s / 4, -0.1), anchor: "north", lab(size: 8pt)[56 km])
    content((s / 2, s + 0.12), anchor: "south", lab[赤道のところ])
    content((3.3 + s / 4, s + 0.12), anchor: "south", lab[緯度 $60 degree$ のところ])
  })
  grid(columns: 2, column-gutter: 10mm, row-gutter: 5pt, align: center + horizon,
    globe, zoom,
    text(size: 9pt)[(a) 緯線と経線で切ったかけら], text(size: 9pt)[(b) 緯度1度・経度1度のかけら])
}

// 図3.2：中心から広がる場。距離 r と 2r で、同じ広がりの束が通る面積は 1 と 4、場の大きさは 1 と 1/4
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 4.0
  let h = 0.62
  let Q(x, y, z) = (x + 0.38 * y, z + 0.22 * y)
  let corners = ((-1, -1), (1, -1), (1, 1), (-1, 1))
  let bl = (paint: c.blue, thickness: 1.2pt)
  // 束の4本の線
  for (y, z) in corners { line((0, 0), Q(2 * r, 2 * h * y, 2 * h * z), stroke: (paint: c.orange, thickness: 0.6pt)) }
  // 遠い面（4枚に分ける）
  line(..corners.map(q => Q(2 * r, 2 * h * q.at(0), 2 * h * q.at(1))), close: true, fill: c.blue-l, stroke: bl)
  line(Q(2 * r, 0, -2 * h), Q(2 * r, 0, 2 * h), stroke: (paint: c.blue, thickness: 0.7pt))
  line(Q(2 * r, -2 * h, 0), Q(2 * r, 2 * h, 0), stroke: (paint: c.blue, thickness: 0.7pt))
  // 近い面
  line(..corners.map(q => Q(r, h * q.at(0), h * q.at(1))), close: true, fill: c.blue-l.transparentize(15%), stroke: bl)
  circle((0, 0), radius: 0.11, fill: c.orange, stroke: none)
  content((0, -0.2), anchor: "north", lab[中心])
  // 場の矢印（長さ 1.6 と 0.4）
  arr((r, 0), (r + 1.6, 0), color: c.orange, w: 1.9pt, s: 0.7)
  arr((2 * r, 0), (2 * r + 0.4, 0), color: c.orange, w: 1.9pt, s: 0.55)
  let yb = -1.95
  for (x, a, f, m) in ((r, [1], [1], $1 times 1 = 1$), (2 * r, [4], [$1 \/ 4$], $4 times 1 \/ 4 = 1$)) {
    content((x, yb), anchor: "north", align(center, {
      set par(leading: 0.6em)
      lab[面積 #a、場の大きさ #f\ 通り抜ける量 #m]
    }))
  }
  content((r, 1.75), anchor: "south", lab(fill: c.blue)[中心から $r$])
  content((2 * r, 1.75), anchor: "south", lab(fill: c.blue)[中心から $2 r$])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.2：原点から出た細い束が、閉じた面を横切るところ（本編第7節の図と同じ作り方）
#let smooth41(pts, n: 40) = {
  let m = pts.len()
  let out = ()
  for i in range(m) {
    let p0 = pts.at(calc.rem(i - 1 + m, m))
    let p1 = pts.at(i)
    let p2 = pts.at(calc.rem(i + 1, m))
    let p3 = pts.at(calc.rem(i + 2, m))
    for k in range(n) {
      let t = k / n
      let f(a0, a1, a2, a3) = 0.5 * (2 * a1 + (a2 - a0) * t + (2 * a0 - 5 * a1 + 4 * a2 - a3) * t * t + (3 * a1 - a0 - 3 * a2 + a3) * t * t * t)
      out.push((f(p0.at(0), p1.at(0), p2.at(0), p3.at(0)), f(p0.at(1), p1.at(1), p2.at(1), p3.at(1))))
    }
  }
  out
}
#let pol41(r, d) = (r * calc.cos(d * 1deg), r * calc.sin(d * 1deg))
#let W41 = 7 // 束の半分の開き（度）
#let inside41(path) = {
  let runs = ()
  let cur = ()
  for p in path {
    let ang = calc.atan2(p.at(0), p.at(1)).deg()
    if calc.abs(ang) <= W41 and p.at(0) > 0 { cur.push(p) } else if cur.len() > 0 { runs.push(cur); cur = () }
  }
  if cur.len() > 0 { runs.push(cur) }
  runs
}
#let panel41(path, marks) = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let L = 3.3
  line((0, 0), pol41(L, W41), pol41(L, -W41), close: true, fill: c.orange-l, stroke: none)
  line(..path, close: true, fill: c.blue-l.transparentize(30%), stroke: (paint: c.blue, thickness: 1.3pt))
  line((0, 0), pol41(L, W41), stroke: (paint: c.orange, thickness: 0.7pt))
  line((0, 0), pol41(L, -W41), stroke: (paint: c.orange, thickness: 0.7pt))
  arr((0, 0), (L + 0.25, 0), color: c.orange, w: 1.0pt, s: 0.55)
  for run in inside41(path) { line(..run, stroke: (paint: c.ink, thickness: 2.4pt)) }
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.14), anchor: "north", lab(size: 8pt)[原点])
  for (x, s, col, up) in marks {
    let y = x * calc.tan(W41 * 1deg) + 0.05
    content((x + 0.05, if up { y } else { -y }), anchor: if up { "south-west" } else { "north-west" }, text(size: 9pt, weight: "bold", fill: col, s))
  }
})
#let fig42 = {
  let pa = (
    pol41(1.0, 180), pol41(1.0, 225), pol41(1.0, 270), pol41(1.0, 315),
    pol41(1.0, 0), pol41(1.0, 40), pol41(1.35, 62), pol41(1.75, 38), pol41(1.75, 0), pol41(1.8, -32), pol41(2.2, -50),
    pol41(2.65, -30), pol41(2.65, 0), pol41(2.6, 40), pol41(2.35, 78), pol41(1.6, 108), pol41(1.1, 140),
  )
  let (cx, cy, ea, eb) = (2.1, 0.2, 0.8, 0.65)
  let pb = range(360).map(k => (cx + ea * calc.cos(k * 1deg), cy + eb * calc.sin(k * 1deg)))
  let dx = ea * calc.sqrt(1 - cy * cy / (eb * eb))
  grid(columns: 2, column-gutter: 10mm, row-gutter: 5pt, align: center + horizon,
    panel41(smooth41(pa), ((1.0, [出る], c.blue, true), (1.75, [入る], c.red, true), (2.65, [出る], c.blue, true))),
    panel41(pb, ((cx - dx - 0.8, [入る], c.red, true), (cx + dx, [出る], c.blue, true))),
    text(size: 9pt)[(a) 原点を囲む面\ 差し引き1回、出る], text(size: 9pt)[(b) 原点を囲まない面\ 差し引き0])
}

// 図4.3：なまらせた場の、殻ごとの湧き出し w(r) = r² div A_ε = 3ε²r²/(r² + ε²)^(5/2)。どれも、曲線の下の面積は1
#let w42(r, e) = 3 * e * e * r * r / calc.pow(r * r + e * e, 2.5)
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.9, 0.95)
  let X = 3.0
  // いちばん細い山の下に、薄く色をつける
  let pts = range(161).map(i => { let r = 0.0001 + X * i / 160; (r * sx, w42(r, 0.25) * sy) })
  line((0, 0), ..pts, (X * sx, 0), close: true, fill: c.gray-l, stroke: none)
  line((-0.2, 0), (X * sx + 0.35, 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  line((0, -0.15), (0, 2.75), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((X * sx + 0.4, 0), anchor: "west", lab(fill: c.sub, size: 8pt)[原点からの距離 $r$])
  content((0, 2.82), anchor: "south", lab(fill: c.sub, size: 8pt)[殻ごとの湧き出し])
  for (e, st) in ((1.0, (paint: c.ink, thickness: 1.2pt)), (0.5, (paint: c.ink, thickness: 1.2pt, dash: "dashed")), (0.25, (paint: c.ink, thickness: 1.4pt, dash: "dotted"))) {
    curve(r => (r * sx, w42(r, e) * sy), 0.0001, X, n: 180, stroke: st)
  }
  content((1.55 * sx, 0.66 * sy), anchor: "west", lab[$epsilon = 1$])
  content((0.8 * sx, 1.12 * sy), anchor: "west", lab[$epsilon = 0.5$])
  content((0.4 * sx, 2.15 * sy), anchor: "west", lab[$epsilon = 0.25$])
  for t in (1, 2, 3) {
    line((t * sx, 0), (t * sx, -0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((t * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：x = 1 の値と、両どなり x = 0、2 の平均。左 f = x²（値 1、平均 2）、右 f = 5 − x²（値 4、平均 3）
#let panel51(f, up) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.55, 0.52)
  let avg = (f(0) + f(2)) / 2
  xy-axes(x1: 2.35, y1: 5.2, sx: sx, sy: sy, xt: (1, 2), yt: (), xl: [$x$], yl: [$f$], pad: 0.25)
  content((-0.05, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  for x in (1, 2) { line((x * sx, 0), (x * sx, f(x) * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed")) }
  line((0, f(0) * sy), (2 * sx, f(2) * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  fplot(f, 0, 2.2, sx: sx, sy: sy, stroke: (paint: c.purple, thickness: 1.4pt))
  for x in (0, 2) { circle((x * sx, f(x) * sy), radius: 0.07, fill: c.ink, stroke: none) }
  line((sx, f(1) * sy), (sx, avg * sy), stroke: (paint: c.red, thickness: 1.6pt))
  circle((sx, f(1) * sy), radius: 0.075, fill: c.purple, stroke: none)
  circle((sx, avg * sy), radius: 0.075, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  if up {
    content((sx - 0.12, avg * sy + 0.08), anchor: "south-east", lab(size: 8pt)[平均 $2$])
    content((sx + 0.12, f(1) * sy - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.purple)[自分の値 $1$])
    content((2 * sx + 0.12, 4 * sy), anchor: "north-west", lab(size: 8pt)[$4$])
  } else {
    content((sx - 0.12, avg * sy - 0.1), anchor: "north-east", lab(size: 8pt)[平均 $3$])
    content((sx + 0.1, f(1) * sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.purple)[自分の値 $4$])
    content((0.1, 5 * sy + 0.1), anchor: "south-west", lab(size: 8pt)[$5$])
    content((2 * sx + 0.12, 1 * sy + 0.05), anchor: "west", lab(size: 8pt)[$1$])
  }
})
#let fig51 = grid(columns: 2, column-gutter: 14mm, row-gutter: 4pt, align: center,
  panel51(x => x * x, true), panel51(x => 5 - x * x, false),
  text(size: 9pt)[(a) $f = x^2$\ 平均より1だけ低い], text(size: 9pt)[(b) $f = 5 - x^2$\ 平均より1だけ高い])

// 図5.3：鞍の形 f = x² − y²（−1 ≤ x, y ≤ 1）を、斜め上から見た図。奥の四角から順に塗る
#let F52(x, y) = x * x - y * y
#let fig53 = cetz.canvas(length: 2.15cm, {
  import cetz.draw: *
  let az = 28deg
  let el = 24deg
  let kz = 0.62
  let Q(x, y, z) = {
    let u = x * calc.cos(az) - y * calc.sin(az)
    let d = x * calc.sin(az) + y * calc.cos(az)
    (u, z * kz * calc.cos(el) + d * calc.sin(el))
  }
  let n = 16
  let g(i) = -1 + 2 * i / n
  let cells = ()
  for i in range(n) {
    for j in range(n) {
      let (x, y) = ((g(i) + g(i + 1)) / 2, (g(j) + g(j + 1)) / 2)
      cells.push((-(x * calc.sin(az) + y * calc.cos(az)), i, j))
    }
  }
  for (d, i, j) in cells.sorted(key: q => q.at(0)) {
    let v(a, b) = Q(g(a), g(b), F52(g(a), g(b)))
    line(v(i, j), v(i + 1, j), v(i + 1, j + 1), v(i, j + 1), close: true, fill: c.purple-l, stroke: (paint: c.purple.lighten(65%), thickness: 0.4pt))
  }
  curve(t => Q(t, 0, F52(t, 0)), -1, 1, n: 60, stroke: (paint: c.purple, thickness: 2pt))
  // y の向きの断面：手前（y < 0）は太く、山の向こう側（y > 0）は細く
  curve(t => Q(0, t, F52(0, t)), 0, 1, n: 40, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  curve(t => Q(0, t, F52(0, t)), -1, 0, n: 40, stroke: (paint: c.ink, thickness: 2pt, dash: "dashed"))
  circle(Q(0, 0, 0), radius: 0.035, fill: c.red, stroke: none)
  let a = Q(1, 0, 1)
  content((a.at(0) + 0.06, a.at(1)), anchor: "west", lab(fill: c.purple)[$x$ の向きには下に凸])
  let b = Q(0, -1, -1)
  content((b.at(0) + 0.1, b.at(1) - 0.06), anchor: "north-west", lab[$y$ の向きには上に凸])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：両どなりの平均との差を、1回に半分ずつ埋める。(0,0,0,8,0,0,0) → (0,0,2,4,2,0,0) → (0,0.5,2,3,2,0.5,0)。合計はどれも8
#let next61(a) = range(a.len()).map(i => {
  let l = if i == 0 { 0 } else { a.at(i - 1) }
  let r = if i == a.len() - 1 { 0 } else { a.at(i + 1) }
  a.at(i) + ((l + r) / 2 - a.at(i)) / 2
})
#let D61 = {
  let a0 = (0, 0, 0, 8, 0, 0, 0)
  let a1 = next61(a0)
  (a0, a1, next61(a1))
}
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, sy) = (0.5, 0.26)
  for (k, a) in D61.enumerate() {
    let ox = k * 4.75
    for (i, v) in a.enumerate() {
      let x = ox + i * w
      if v > 0 { rect((x + 0.04, 0), (x + w - 0.04, v * sy), fill: c.purple.lighten(55%), stroke: (paint: c.purple, thickness: 0.7pt)) }
      content((x + w / 2, v * sy + 0.06), anchor: "south", lab(size: 8pt)[#v])
    }
    line((ox - 0.08, 0), (ox + 7 * w + 0.08, 0), stroke: (paint: c.sub, thickness: 0.9pt))
    content((ox + 3.5 * w, -0.12), anchor: "north", lab[#(([はじめ], [1回め], [2回め]).at(k))])
    content((ox + 3.5 * w, -0.52), anchor: "north", lab(size: 8pt, fill: c.sub)[合計 #a.sum()])
    if k < 2 { arr((ox + 7 * w + 0.25, 0.75), (ox + 4.75 - 0.25, 0.75), color: c.sub, w: 0.9pt) }
  }
})

// 図6.2：細かい波 sin 3kx（振幅 e^(−9τ)）と、大きな波 sin kx（振幅 e^(−τ)）。τ = Dk²t = 0、0.1、0.2
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H) = (3.7, 0.55)
  let gx = 4.3
  for (row, m, name) in ((0, 3, [細かい波]), (1, 1, [大きな波])) {
    let oy = -row * 1.75
    content((-0.15, oy), anchor: "east", lab[#name])
    for (k, tau) in (0, 0.1, 0.2).enumerate() {
      let ox = k * gx
      let amp = calc.exp(-m * m * tau)
      line((ox, oy), (ox + W, oy), stroke: (paint: c.line, thickness: 0.7pt))
      if k > 0 { curve(x => (ox + x * W, oy + H * calc.sin(m * 2 * calc.pi * x)), 0, 1, n: 120, stroke: (paint: c.purple.lighten(60%), thickness: 0.7pt, dash: "dotted")) }
      curve(x => (ox + x * W, oy + H * amp * calc.sin(m * 2 * calc.pi * x)), 0, 1, n: 120, stroke: (paint: c.purple, thickness: 1.5pt))
      content((ox + W / 2, oy - H - 0.05), anchor: "north", lab(size: 8pt, fill: c.sub)[高さ #calc.round(amp * 100)%])
    }
  }
  for (k, name) in ([はじめ], [少しあと], [その2倍の時間のあと]).enumerate() {
    content((k * gx + W / 2, H + 0.12), anchor: "south", lab[#name])
  }
})

// 図4.1：半径1と2の同心球。表面積と場の強さを同じ行で読む。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (r, y, area, field) in ((1, 0, [$4 pi$], [1]), (2, -0.85, [$16 pi$], [$1 \/ 4$])) {
    circle((0, 0), radius: 0.9 * r, stroke: c.blue + 0.9pt)
    for i in range(8) {
      let p(a) = (a * calc.cos(45deg*i), a * calc.sin(45deg*i))
      arr(p(0.9*r), p(0.9*r + 0.72/(r*r)), w: 1pt, s: 0.36)
    }
    for (x, t) in ((3.8, [#r]), (5.7, area), (7.6, field), (9.5, [$4 pi$])) {
      content((x, y), lab[#t])
    }
  }
  for (x,t) in ((3.8,[半径]),(5.7,[面積]),(7.6,[強さ]),(9.5,[流束])) {
    content((x, 0.86), lab(fill: c.sub)[#t])
  }
  line((3.1, 0.45), (10.2, 0.45), stroke: c.line + 0.6pt)
  circle((0, 0), radius: 0.065, stroke: none, fill: c.ink)
})

// 図5.2：3本の直交軸を同じ倍率で投影する。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let p(a) = (1.42 * calc.cos(a), 1.42 * calc.sin(a))
  for i in range(6) {
    let a = 30deg + 60deg*i
    line((0, 0), p(a), stroke: (paint: c.sub, thickness: 0.7pt))
    circle(p(a), radius: 0.235, stroke: c.purple + 0.9pt, fill: white)
    content(p(a), lab(fill: c.purple)[1])
  }
  circle((0, 0), radius: 0.235, fill: c.purple, stroke: none)
  content((0, 0), lab(fill: white)[0])
  for (y, name, val) in ((0.8,[6点の平均],[1]), (0,[中心の値],[0]), (-0.8,[差],[$1 - 0 = 1$])) {
    content((3, y), anchor: "west", lab[#name])
    content((7.2, y), anchor: "east", lab(fill: c.purple)[#val])
  }
})
