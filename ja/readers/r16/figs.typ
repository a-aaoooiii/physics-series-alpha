// 読み物第16巻の図（CeTZ）
// 場の矢印と曲線はすべて式から描く。式と、図に書いた数は checks/check_r16.py で確かめる。
// 色の意味は本編第16巻と同じ：道と縁＝青、場の矢印＝橙、法線と「注目する量」＝赤、穴を囲まない道＝緑。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, axes2, quiver

// 道の上の小さな矢じり（p から角 a の向きへ、長さ 2d）
#let tick-arrow(p, a, d: 0.13, color: c.blue, w: 1pt, s: 0.6) = {
  let (dx, dy) = (d * calc.cos(a), d * calc.sin(a))
  arr((p.at(0) - dx, p.at(1) - dy), (p.at(0) + dx, p.at(1) + dy), color: color, w: w, s: s)
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.45
  let node(p, w, body, col, fc, h: 0.45) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, { set par(leading: 0.45em); align(center, text(size: 9pt, weight: "bold", fill: col, body)) })
  }
  let (X, Y) = (5.2, 2.6)
  let E = (0, 0)
  let G = (0, Y)
  let D = (-X, Y)
  let R = (X, Y)
  let P = (-X, -Y)
  let A = (X, -Y)
  let S = (0, -Y)
  let (we, wg, wd, wr, wp, wa, ws) = (0.85, 0.95, 1.4, 1.25, 1.3, 1.3, 1.35)
  let ha = 0.58
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // 外わく（丸い座標）
  let (f0, f1) = ((-6.9, -3.8), (6.9, 3.35))
  rect(f0, f1, radius: 0.2, stroke: (paint: c.sub.lighten(35%), thickness: 1pt, dash: "dashed"))
  if route { rect(f0, f1, radius: 0.2, stroke: (paint: c.purple.transparentize(45%), thickness: 5pt)) }
  content((0, f0.at(1)), box(fill: white, inset: (x: 5pt, y: 2pt), lab(size: 8.5pt)[丸い座標で書き直す道具：角を長さに直す係数（スケール因子）]))
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((0, hh), (0, Y - hh), stroke: rt)                                  // 第1章
    line((wg, Y + 0.18), (X - wr, Y + 0.18), stroke: rt)                    // 第1章
    line((X - wr, Y - 0.18), (wg, Y - 0.18), stroke: rt)                    // 第2章
    line((-we, -0.15), (-X + 0.75, -Y + hh), stroke: rt)                    // 第3章
    line((we, -0.15), (X - 0.75, -Y + ha), stroke: rt)                      // 第3章
    line((-X, Y - hh), (-X, -Y + hh), stroke: rt)                           // 第5章
    line((X, Y - hh), (X, -Y + ha), stroke: rt)                             // 第5章
    line((-X + wp, -Y), (-ws, -Y), stroke: rt)
    line((X - wa, -Y), (ws, -Y), stroke: rt)
    line((0, -Y + hh), (0, -hh), stroke: rt)
  }
  node(E, we, [場 $bold(E)$], c.orange, c.orange-l)
  node(G, wg, [循環 $Gamma$], c.blue, c.blue-l)
  node(D, wd, [発散（湧き出し）], c.green, c.green-l)
  node(R, wr, [回転（渦）], c.red, c.red-l)
  node(P, wp, [ポテンシャル $phi$], c.sub, c.gray-l)
  node(A, wa, [ベクトル\ ポテンシャル $bold(A)$], c.sub, c.gray-l, h: ha)
  node(S, ws, [$-nabla phi + op("rot") bold(A)$], c.orange, c.orange-l)
  let g = 0.08
  let t(p, anc, body) = content(p, anchor: anc, lab(size: 8pt)[#body])
  line((0, hh + g), (0, Y - hh - g), stroke: st, mark: mk)
  t((-0.14, 1.42), "east", [閉じた道に\ そって足す])
  line((wg + g, Y + 0.18), (X - wr - g, Y + 0.18), stroke: st, mark: mk)
  t(((wg + X - wr) / 2, Y + 0.28), "south", [面積で割って縮める])
  line((X - wr - g, Y - 0.18), (wg + g, Y - 0.18), stroke: st, mark: mk)
  t(((wg + X - wr) / 2, Y - 0.3), "north", [面の上で足す\ （ストークスの定理）])
  line((-we, hh - 0.1), (-X + 1.0, Y - hh - g), stroke: st, mark: mk)
  t((-3.62, 0.5), "center", [小さな箱の出入り\ （第15巻）])
  line((-we - g, -0.15), (-X + 0.75, -Y + hh + g), stroke: st, mark: mk)
  t((-2.75, -1.02), "south-east", [渦が0なら])
  line((we + g, -0.15), (X - 0.75, -Y + ha + g), stroke: st, mark: mk)
  t((2.6, -0.92), "south-west", [湧き出しが0なら])
  line((-X, Y - hh - g), (-X, -Y + hh + g), stroke: st, mark: mk)
  t((-X - 0.14, 0.0), "east", [距離で\ 割って\ 足す])
  line((X, Y - hh - g), (X, -Y + ha + g), stroke: st, mark: mk)
  t((X + 0.14, 0.0), "west", [距離で\ 割って\ 足す])
  line((-X + wp + g, -Y), (-ws - g, -Y), stroke: st, mark: mk)
  line((X - wa - g, -Y), (ws + g, -Y), stroke: st, mark: mk)
  line((0, -Y + hh + g), (0, -hh - g), stroke: st, mark: mk)
  t((0.14, -1.45), "west", [組み立てる])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((0.36, 1.0), 1)
    tag((3.95, Y - 1.3), 2)
    tag((-1.75, -1.15), 3)
    tag((1.75, -1.15), 3)
    tag((-6.9, -3.2), 4)
    tag((-X + 0.34, 1.35), 5)
    tag((X - 0.34, 0.45), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：一様な追い風・向かい風・横風。風は右向き（大きさ1）、道は楕円 (3.1cos t, 1.35sin t) を反時計回り
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b) = (3.1, 1.35)
  // 背景の風
  for y in (-1.5, -0.75, 0.0, 0.75, 1.5) {
    for x in (-5.0, 4.2) { arr((x, y), (x + 0.75, y), color: c.orange.lighten(45%), w: 0.8pt) }
  }
  for x in (-1.5, -0.35, 0.8) { arr((x, 0), (x + 0.75, 0), color: c.orange.lighten(45%), w: 0.8pt) }
  circle((0, 0), radius: (a, b), stroke: (paint: c.blue, thickness: 1.2pt))
  let pos(t) = (a * calc.cos(t), b * calc.sin(t))
  let tan(t) = { let (u, v) = (-a * calc.sin(t), b * calc.cos(t)); let n = calc.sqrt(u * u + v * v); (u / n, v / n) }
  let W = 1.15
  // 4か所での風（橙）と、進む向きの成分（赤）
  for t in (270deg, 318deg, 0deg, 90deg, 180deg) {
    let p = pos(t)
    let (u, v) = tan(t)
    let q = (p.at(0) + W * u * u, p.at(1) + W * u * v)
    arr(p, (p.at(0) + W, p.at(1)), color: c.orange, w: 1.3pt)
    if calc.abs(u) > 0.05 {
      if t == 318deg { line((p.at(0) + W, p.at(1)), q, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
      let off = if t == 270deg { -0.11 } else if t == 90deg { 0.11 } else { 0 }
      arr((p.at(0), p.at(1) + off), (q.at(0), q.at(1) + off), color: c.red, w: 1.8pt)
    }
    circle(p, radius: 0.07, fill: c.blue, stroke: none)
  }
  tick-arrow(pos(230deg), calc.atan2(tan(230deg).at(0), tan(230deg).at(1)))
  tick-arrow(pos(35deg), calc.atan2(tan(35deg).at(0), tan(35deg).at(1)))
  tick-arrow(pos(140deg), calc.atan2(tan(140deg).at(0), tan(140deg).at(1)))
  content((0, -b - 0.28), anchor: "north", lab(fill: c.red)[追い風（プラス）])
  content((0, b + 0.28), anchor: "south", lab(fill: c.red)[向かい風（マイナス）])
  content((a - 0.16, 0.16), anchor: "south-east", lab[横風（0）])
  content((-a + 0.12, 0.16), anchor: "south-west", lab[横風（0）])
  content((pos(35deg).at(0) + 0.12, pos(35deg).at(1) + 0.1), anchor: "south-west", lab(fill: c.blue)[道])
})

// 図1.2：川の流れ v = 0.5y（y は岸からの距離 m）と、岸に下の辺をのせた1辺 1 m の正方形。右は、流されながら時計回りに回る羽根車
#let cross-at(p, b, l: 0.19, back: 0.25) = {
  import cetz.draw: *
  let (cx, cy) = p
  let (u, v) = (calc.cos(b), calc.sin(b))
  if back > 0 { circle(p, radius: back, fill: white, stroke: none) }
  line((cx - l * u, cy - l * v), (cx, cy), stroke: (paint: c.ink, thickness: 1.3pt))
  line((cx, cy), (cx + l * u, cy + l * v), stroke: (paint: c.red, thickness: 1.7pt))
  line((cx + l * v, cy - l * u), (cx - l * v, cy + l * u), stroke: (paint: c.ink, thickness: 1.3pt))
}
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let m = 2.5   // 1 m を 2.5 cm
  let k = 2.6   // 0.5 m/s を 1.3 cm
  // 岸
  rect((-2.3, -0.42), (10.4, 0), fill: luma(225), stroke: none)
  line((-2.3, 0), (10.4, 0), stroke: (paint: c.sub, thickness: 1pt))
  content((-2.2, -0.21), anchor: "west", lab(size: 8pt, fill: c.sub)[岸])
  // 流れの矢印（長さは速さに比例）
  for y in (0.25, 0.5, 0.75, 1.0) {
    arr((-1.75, y * m), (-1.75 + 0.5 * y * k, y * m), color: c.orange, w: 1.1pt)
  }
  line((-1.75, 0), (-1.75, 1.12 * m), stroke: (paint: c.line, thickness: 0.6pt))
  line((-1.75, 0), (-1.75 + 0.5 * 1.1 * k, 1.1 * m), stroke: (paint: c.orange.lighten(30%), thickness: 0.6pt, dash: "dotted"))
  content((-1.75, 1.16 * m), anchor: "south", lab(size: 8pt, fill: c.orange)[流れの速さ])
  // 正方形
  let x0 = 1.15
  rect((x0, 0), (x0 + m, m), stroke: (paint: c.blue, thickness: 1.3pt))
  tick-arrow((x0 + m / 2, 0), 0deg)
  tick-arrow((x0 + m, m / 2), 90deg)
  tick-arrow((x0 + m / 2, m), 180deg)
  tick-arrow((x0, m / 2), 270deg)
  content((x0 + m / 2, 0.14), anchor: "south", lab(size: 8.5pt)[下：$0$])
  content((x0 + m - 0.16, m / 2), anchor: "east", lab(size: 8.5pt)[右：$0$])
  content((x0 + 0.16, m / 2), anchor: "west", lab(size: 8.5pt)[左：$0$])
  content((x0 + m / 2, m - 0.14), anchor: "north", lab(size: 8.5pt, fill: c.red)[上：$-0.5$])
  arr((x0 + m / 2 - 0.65, m + 0.24), (x0 + m / 2 + 0.65, m + 0.24), color: c.orange, w: 1.1pt)
  content((x0 + m + 0.1, m + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.sub)[1辺 1 m])
  // 拡大図の4端は岸から0.25、0.50、0.75 mの流速で動く。
  let (cx, cy, arm) = (7, 1.5, 0.9)
  cross-at((cx, cy), 90deg, l: arm, back: 0)
  for (dx, dy) in ((0,1), (0,-1), (-1,0), (1,0)) {
    let x = cx + dx * arm
    let y = cy + dy * arm
    let v = 0.5 * (0.5 + 0.25 * dy)
    let yy = y + if dy == 0 { 0.15 } else { 0 }
    arr((x, yy), (x + v * k, yy), color: c.orange, w: 1.15pt, s: 0.45)
    circle((x,y), radius: 0.05, fill: c.ink, stroke: none)
    if dy == 0 { content((x, y - 0.19), anchor: "north", lab(fill: c.orange)[0.25]) }
    else { content((x + v * k + 0.13, y), anchor: "west", lab(fill: c.orange)[#v]) }
  }
  content((7.3, 2.93), lab[腕の両端の流速（m/s）])
})

// 図1.3：小さな長方形。向かい合う辺で、場の成分の長さが違う分（赤）だけが残る
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (3.4, 2.0)
  rect((0, 0), (w, h), stroke: (paint: c.blue, thickness: 1.2pt))
  tick-arrow((w / 2, 0), 0deg)
  tick-arrow((w, h / 2), 90deg)
  tick-arrow((w / 2, h), 180deg)
  tick-arrow((0, h / 2), 270deg)
  // 左右の辺の E_y（左 0.8、右 1.3）
  let y0 = 0.35
  arr((-0.32, y0), (-0.32, y0 + 0.8), color: c.orange, w: 1.4pt)
  arr((w + 0.32, y0), (w + 0.32, y0 + 1.3), color: c.orange, w: 1.4pt)
  line((w + 0.52, y0 + 0.8), (w + 0.52, y0 + 1.3), stroke: (paint: c.red, thickness: 2.4pt))
  line((-0.32, y0 + 0.8), (-0.05, y0 + 0.8), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0.05, y0 + 0.8), (w + 0.6, y0 + 0.8), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-0.5, y0 + 0.4), anchor: "east", lab(fill: c.orange)[左の辺の $E_y$])
  content((w + 0.7, y0 + 0.2), anchor: "west", lab(fill: c.orange)[右の辺の $E_y$])
  content((w + 0.7, y0 + 1.08), anchor: "west", lab(fill: c.red)[違い（左右）])
  // 上下の辺の E_x（下 1.0、上 1.7）
  let x0 = 0.45
  arr((x0, -0.32), (x0 + 1.0, -0.32), color: c.orange, w: 1.4pt)
  arr((x0, h + 0.32), (x0 + 1.7, h + 0.32), color: c.orange, w: 1.4pt)
  line((x0 + 1.0, h + 0.52), (x0 + 1.7, h + 0.52), stroke: (paint: c.red, thickness: 2.4pt))
  line((x0 + 1.0, -0.32), (x0 + 1.0, h + 0.6), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((x0 + 1.15, -0.34), anchor: "west", lab(fill: c.orange)[下の辺の $E_x$])
  content((x0 - 0.1, h + 0.36), anchor: "east", lab(fill: c.orange)[上の辺の $E_x$])
  content((x0 + 1.85, h + 0.5), anchor: "west", lab(fill: c.red)[違い（上下）])
  content((w / 2, h / 2 + 0.42), anchor: "south", lab(size: 8pt, fill: c.sub)[反時計回りに1周])
})

// 図1.4：本編図2.2 と同じ描き方。(a) いっしょに回る流れ (−y, x)、(b) 渦の場 (−y, x)/(x² + y²)。十字の赤い腕で向きを示す
#let paddle-panel(f, spin) = cetz.canvas(length: 1.6cm, {
  import cetz.draw: *
  let ps = (45deg, 135deg, 225deg, 315deg).map(th => (th, (0.62 * calc.cos(th), 0.62 * calc.sin(th))))
  // 格子点の矢印（十字に重なるところは描かない）
  for i in range(6) {
    for j in range(6) {
      let (x, y) = (-1.0 + 0.4 * i, -1.0 + 0.4 * j)
      if ps.all(q => calc.sqrt(calc.pow(q.at(1).at(0) - x, 2) + calc.pow(q.at(1).at(1) - y, 2)) > 0.3) {
        let (u, v) = f(x, y)
        arr((x - 0.1 * u, y - 0.1 * v), (x + 0.1 * u, y + 0.1 * v), color: c.orange.lighten(20%), w: 1pt)
      }
    }
  }
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
  circle((0, 0), radius: 0.62, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  tick-arrow((0.62, 0), 90deg, d: 0.05, w: 0.9pt)
  tick-arrow((-0.62, 0), 270deg, d: 0.05, w: 0.9pt)
  for (th, p) in ps { cross-at(p, if spin { th } else { 0deg }, l: 0.2, back: 0.23) }
})
#let fig14 = {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center,
    paddle-panel((x, y) => (-y, x), true), paddle-panel((x, y) => { let r2 = x * x + y * y; (-y / r2 * 0.6, x / r2 * 0.6) }, false),
    [(a) いっしょに回る流れ（十字も回る）], [(b) 渦の場（十字は向きを変えない）],
  )
}

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：第1章の川に、1 m のタイルを 3×3 にしきつめる。内側の辺は打ち消し、縁だけが残る
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.25
  let n = 3
  let off = 0.14
  let lb = c.blue.lighten(35%)
  rect((-2.6, -0.4), (n * s + 3.6, 0), fill: luma(225), stroke: none)
  content((-2.5, -0.2), anchor: "west", lab(size: 8pt, fill: c.sub)[岸])
  content((-2.35, 3.25 * s), anchor: "south", lab(size: 8pt, fill: c.orange)[流れの速さ])
  // 流れ（速さは岸からの距離に比例）
  for y in (1, 2, 3) { arr((-2.35, y * s), (-2.35 + 0.55 * y, y * s), color: c.orange, w: 1.1pt) }
  line((-2.35, 0), (-2.35, 3.2 * s), stroke: (paint: c.line, thickness: 0.6pt))
  for i in range(n) {
    for j in range(n) {
      let (x0, y0) = (i * s, j * s)
      rect((x0, y0), (x0 + s, y0 + s), stroke: (paint: c.line, thickness: 0.6pt))
      let m = s / 2
      // 真ん中の列と右の列の、中段のタイルが共有する辺だけを赤で強調する
      let cr = if i == 1 and j == 1 { c.red } else { lb }
      let cl = if i == 2 and j == 1 { c.red } else { lb }
      arr((x0 + m - 0.16, y0 + off), (x0 + m + 0.16, y0 + off), color: lb, w: 0.8pt, s: 0.45)
      arr((x0 + s - off, y0 + m - 0.16), (x0 + s - off, y0 + m + 0.16), color: cr, w: if cr == c.red { 1.6pt } else { 0.8pt }, s: 0.45)
      arr((x0 + m + 0.16, y0 + s - off), (x0 + m - 0.16, y0 + s - off), color: lb, w: 0.8pt, s: 0.45)
      arr((x0 + off, y0 + m + 0.16), (x0 + off, y0 + m - 0.16), color: cl, w: if cl == c.red { 1.6pt } else { 0.8pt }, s: 0.45)
      content((x0 + m, y0 + m), lab(size: 8.5pt)[$-0.5$])
    }
  }
  rect((0, 0), (n * s, n * s), stroke: (paint: c.blue, thickness: 1.8pt))
  tick-arrow((n * s, 2.5 * s), 90deg, w: 1.4pt)
  tick-arrow((0.5 * s, n * s), 180deg, w: 1.4pt)
  content((n * s + 0.2, 2.5 * s), anchor: "west", lab(fill: c.blue)[縁 $C$])
  line((2 * s + 0.1, 1.72 * s), (n * s + 0.18, 1.72 * s), stroke: (paint: c.red, thickness: 0.5pt))
  content((n * s + 0.2, 1.72 * s), anchor: "west", lab(fill: c.red, al: left)[となりどうしで逆向き\ （打ち消し合う）])
  content((n * s + 0.2, 0.45 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[タイルの1辺は 1 m])
})

// 図2.2：本編図3.2 と同じ。同じ縁（半径 R の円）をもつ円板と半球を斜めから見た図（(x, y, z) → (x, 0.35y + z)）
#let cap-panel(dome) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.75
  let k = 0.35
  let ell(u) = (R * calc.cos(u), k * R * calc.sin(u))
  if not dome {
    line(..range(73).map(i => ell(i * 5deg)), fill: c.blue.lighten(85%), stroke: none, close: true)
  } else {
    line(..range(37).map(i => (R * calc.cos(i * 5deg), R * calc.sin(i * 5deg))), ..range(37).map(i => ell(180deg + i * 5deg)), fill: c.blue.lighten(85%), stroke: none, close: true)
    curve(u => (R * calc.cos(u), R * calc.sin(u)), 0, calc.pi, n: 60, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  curve(ell, 0, calc.pi, n: 40, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  curve(ell, calc.pi, 2 * calc.pi, n: 40, stroke: (paint: c.blue, thickness: 1.2pt))
  arr((-0.15, -k * R), (0.2, -k * R), color: c.blue, w: 1.2pt, s: 0.6)
  content((R + 0.1, -0.12), anchor: "north-west", lab(fill: c.blue)[縁])
  if not dome {
    for x in (-0.95, 0, 0.95) { arr((x, 0), (x, 0.8), color: c.red, w: 1pt) }
    content((1.12, 0.72), anchor: "west", lab(fill: c.red)[法線])
  } else {
    for a in (35deg, 90deg, 145deg) {
      let p = (R * calc.cos(a), R * calc.sin(a))
      arr(p, (p.at(0) + 0.65 * calc.cos(a), p.at(1) + 0.65 * calc.sin(a)), color: c.red, w: 1pt)
    }
    content((R * calc.cos(35deg) + 0.62, R * calc.sin(35deg) + 0.32), anchor: "west", lab(fill: c.red)[法線])
  }
})
#let fig22 = {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    cap-panel(false), cap-panel(true),
    [(a) 平らな円板], [(b) ふくらんだ半球],
  )
}

// 図2.3：横 40 m、縦 30 m の土地。原点は左下の角。右の辺と上の辺が作る三角形は、どちらも 600 m²
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.115
  let (W, H) = (40 * k, 30 * k)
  line((0, 0), (W, 0), (W, H), close: true, fill: c.blue.lighten(88%), stroke: none)
  line((0, 0), (W, H), (0, H), close: true, fill: c.green-l, stroke: none)
  for i in range(1, 6) { line((0, 0), (W, H * i / 6), stroke: (paint: c.blue.lighten(45%), thickness: 0.4pt)) }
  for i in range(1, 6) { line((0, 0), (W * i / 6, H), stroke: (paint: c.green.lighten(45%), thickness: 0.4pt)) }
  // 細い三角形を1つ強調
  line((0, 0), (W, H * 3 / 6), (W, H * 4 / 6), close: true, fill: c.red.lighten(70%), stroke: (paint: c.red, thickness: 0.7pt))
  line((0, 0), (W, H), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  rect((0, 0), (W, H), stroke: (paint: c.blue, thickness: 1.5pt))
  tick-arrow((W / 2, 0), 0deg, w: 1.3pt)
  tick-arrow((W, H * 0.25), 90deg, w: 1.3pt)
  tick-arrow((W / 2, H), 180deg, w: 1.3pt)
  tick-arrow((0, H / 2), 270deg, w: 1.3pt)
  arr((W + 0.16, H * 3 / 6), (W + 0.16, H * 4 / 6), color: c.red, w: 1.5pt, s: 0.5)
  content((W + 0.3, H * 3.5 / 6), anchor: "west", lab(fill: c.red, al: left)[少し進むたびに、\ 細い三角形が1つ])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((-0.12, -0.05), anchor: "north-east", lab[原点 O])
  content((W / 2, -0.16), anchor: "north", lab[40 m])
  content((-0.16, H / 2), anchor: "east", lab[30 m])
  content((W * 0.72, H * 0.17), box(fill: white.transparentize(15%), inset: 1.5pt, lab(fill: c.blue)[600 m²]))
  content((W * 0.24, H * 0.8), box(fill: white.transparentize(15%), inset: 1.5pt, lab(fill: c.green)[600 m²]))
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：O から (1, 1) への2つの道。左：川 (0.5y, 0)。右：(0.5y, 0.5x)
#let path-panel(f, a1, a2, b1, b2, ta, tb, tc) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.6
  let k = 0.8
  for i in range(5) {
    for j in range(5) {
      let (x, y) = (0.1 + 0.2 * i, 0.1 + 0.2 * j)
      let (u, v) = f(x, y)
      arr((x * L, y * L), (x * L + u * k, y * L + v * k), color: c.orange.lighten(25%), w: 0.8pt, s: 0.45)
    }
  }
  line((0, 0), (L, 0), (L, L), stroke: (paint: c.blue, thickness: 1.5pt))
  line((0, 0), (0, L), (L, L), stroke: (paint: c.blue, thickness: 1.5pt, dash: "dashed"))
  tick-arrow((L / 2, 0), 0deg)
  tick-arrow((L, L / 2), 90deg)
  tick-arrow((0, L / 2), 90deg)
  tick-arrow((L / 2, L), 0deg)
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  circle((L, L), radius: 0.07, fill: c.ink, stroke: none)
  content((-0.1, -0.1), anchor: "north-east", lab[O])
  content((L + 0.1, L + 0.05), anchor: "south-west", lab[P])
  content((L / 2, -0.16), anchor: "north", lab(size: 8.5pt)[$#a1$])
  content((L + 0.16, L / 2), anchor: "west", lab(size: 8.5pt)[$#a2$])
  content((-0.16, L / 2), anchor: "east", lab(size: 8.5pt)[$#b1$])
  content((L / 2, L + 0.16), anchor: "south", lab(size: 8.5pt)[$#b2$])
  content((L / 2, -0.72), anchor: "north", lab(size: 8.5pt, fill: c.blue)[右→上（実線）：$#ta$])
  content((L / 2, -1.12), anchor: "north", lab(size: 8.5pt, fill: c.blue)[上→右（破線）：$#tb$])
  content((L / 2, -1.55), anchor: "north", text(size: 9pt, weight: "bold", tc))
})
#let fig31 = grid(columns: 2, column-gutter: 20mm, align: center,
  path-panel((x, y) => (0.5 * y, 0), "0", "0", "0", "0.5", "0", "0.5", [(a) 川：道で変わる]),
  path-panel((x, y) => (0.5 * y, 0.5 * x), "0", "0.5", "0", "0.5", "0.5", "0.5", [(b) 渦のない場：同じ]),
)

// 図3.2：本編図4.1 と同じ。(a) 穴のない領域、(b) 穴のある領域
#let blob(hole) = {
  import cetz.draw: *
  let pts = range(73).map(i => {
    let u = i * 5deg
    let r = 1.35 + 0.18 * calc.cos(3 * u) + 0.08 * calc.sin(2 * u)
    (r * calc.cos(u), 0.82 * r * calc.sin(u))
  })
  line(..pts, fill: luma(232), stroke: (paint: c.line, thickness: 0.6pt), close: true)
  if hole { circle((0, 0), radius: 0.2, fill: white, stroke: (paint: c.ink, thickness: 0.7pt)) }
}
#let fig32 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  group({
    blob(false)
    circle((0.1, 0), radius: (0.85, 0.6), stroke: (paint: c.blue, thickness: 1.1pt))
    arr((0.95, -0.08), (0.95, 0.08), color: c.blue, w: 1.1pt, s: 0.6)
    circle((0.18, 0.02), radius: (0.5, 0.35), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
    circle((0.25, 0.04), radius: (0.2, 0.14), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
    circle((0.28, 0.05), radius: 0.035, fill: c.blue, stroke: none)
    content((-0.72, 0.52), anchor: "south-east", lab(fill: c.blue)[道])
    content((0, -1.4), anchor: "north", lab(size: 9pt)[(a) 穴のない領域：1点まで縮む])
  })
  group({
    translate((5.2, 0))
    blob(true)
    circle((0, 0), radius: (0.85, 0.6), stroke: (paint: c.blue, thickness: 1.1pt))
    arr((0.85, -0.08), (0.85, 0.08), color: c.blue, w: 1.1pt, s: 0.6)
    circle((0, 0), radius: (0.36, 0.29), stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
    circle((-0.9, -0.55), radius: (0.22, 0.16), stroke: (paint: c.green, thickness: 1.1pt))
    content((-0.12, 0.635), anchor: "south", lab(size: 8.5pt, fill: c.blue)[穴を囲む道])
    content((-1.22, -0.98), anchor: "north-east", lab(size: 8.5pt, fill: c.green)[穴を囲まない道])
    content((0.1, -1.4), anchor: "north", lab(size: 9pt)[(b) 穴のある領域：穴にひっかかる])
  })
})

// 図3.3：左は、ふつうの坂（傾いた平面 z = 0.45x）を1周する道。右は、らせん階段（1周で1階分 H 上がる）
// 斜めから見た図：左は (x, y, z) → (x, 0.35y + z)、右は (x, y, z) → (x, 0.25y + z)
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a) ふつうの坂
  group({
    translate((0, 0.75))
    let g = 0.45
    let q(x, y) = (x, 0.35 * y + g * x + 0.75)
    line(q(-1.8, -1.8), q(1.8, -1.8), q(1.8, 1.8), q(-1.8, 1.8), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
    for i in range(1, 6) {
      let v = -1.8 + 3.6 * i / 6
      line(q(v, -1.8), q(v, 1.8), stroke: (paint: c.line, thickness: 0.5pt))
    }
    curve(u => q(1.25 * calc.cos(u), 1.25 * calc.sin(u)), 0, 2 * calc.pi, n: 72, stroke: (paint: c.blue, thickness: 1.4pt))
    let u0 = -90deg
    let p0 = q(1.25 * calc.cos(u0), 1.25 * calc.sin(u0))
    for (a, b) in ((-46deg, -36deg), (112deg, 122deg)) {
      arr(q(1.25 * calc.cos(a), 1.25 * calc.sin(a)), q(1.25 * calc.cos(b), 1.25 * calc.sin(b)), color: c.blue, w: 1.4pt, s: 0.6)
    }
    circle(p0, radius: 0.09, fill: c.red, stroke: none)
    line((p0.at(0) + 0.05, p0.at(1) - 0.08), (0.75, -0.9), stroke: (paint: c.red, thickness: 0.5pt))
    content((0.75, -0.92), anchor: "north", lab(size: 8.5pt, fill: c.red)[1周すると、同じ高さに戻る])
  })
  content((0, -1.1), anchor: "north", lab(size: 9pt)[(a) ふつうの坂])
  // (b) らせん階段：段は 20 枚で1周、高さ H。奥の段から順に描く
  group({
    translate((6.8, 0))
    let n = 20
    let H = 2.8
    let k = 0.25
    let (ri, ro) = (0.16, 1.45)
    let v(r, a, zz) = (r * calc.cos(a), k * r * calc.sin(a) + zz)
    let start = -90deg
    let steps = range(n + 1).map(i => {
      let a0 = start + i * 360deg / n
      let a1 = a0 + 360deg / n
      (i, a0, a1, H * i / n, calc.sin((a0 + a1) / 2))
    })
    let th = H / n
    let draw-step(s) = {
      let (i, a0, a1, z, d) = s
      let am = (a0 + a1) / 2
      let fc = if i == 0 or i == n { c.red.lighten(65%) } else { white }
      // 段の外側の面（手前を向いている段だけ見える）と、踏み面
      if d < 0.1 { line(v(ro, a0, z - th), v(ro, am, z - th), v(ro, a1, z - th), v(ro, a1, z), v(ro, am, z), v(ro, a0, z), close: true, fill: luma(200), stroke: (paint: c.sub, thickness: 0.4pt)) }
      line(v(ri, a0, z), v(ro, a0, z), v(ro, am, z), v(ro, a1, z), v(ri, a1, z), close: true, fill: fc, stroke: (paint: c.sub, thickness: 0.5pt))
    }
    let order = steps.sorted(key: s => -s.at(4) * 100 + s.at(3))
    for s in order.filter(s => s.at(4) >= 0) { draw-step(s) }
    line((0, -0.1), (0, H + 0.6), stroke: (paint: c.ink, thickness: 2.2pt))
    for s in order.filter(s => s.at(4) < 0) { draw-step(s) }
    line((0, H + 0.02), (0, H + 0.6), stroke: (paint: c.ink, thickness: 2.2pt))
    content((0, H + 0.64), anchor: "south", lab(size: 8pt)[軸])
    // 1周の高さ
    let xh = 1.95
    let yb = -k * ro + 0.12
    line((xh, yb), (xh, H + yb), stroke: (paint: c.red, thickness: 1pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.5))
    line((0.45, yb), (xh + 0.1, yb), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
    line((0.45, H + yb), (xh + 0.1, H + yb), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
    content((xh + 0.15, H / 2 + yb), anchor: "west", lab(size: 8.5pt, fill: c.red, al: left)[1周すると、\ 1階分ちがう])
  })
  content((6.8, -1.1), anchor: "north", lab(size: 9pt)[(b) らせん階段])
})

// 図3.4：回転がどちらも (0, 0, 1) の2つの場。左 (−y/2, x/2)、右 (0, x)。縁は半径1の円
#let vp-panel(f) = cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  axes2(r: 1.2, pad: 0.2)
  quiver(f, r: 1.2, n: 7, scale: 0.3, color: c.orange)
  circle((0, 0), radius: 1.0, stroke: (paint: c.blue, thickness: 1.3pt))
  tick-arrow((calc.cos(45deg), calc.sin(45deg)), 135deg, d: 0.08, w: 1.3pt)
  tick-arrow((calc.cos(225deg), calc.sin(225deg)), 315deg, d: 0.08, w: 1.3pt)
})
#let fig34 = {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center,
    vp-panel((x, y) => (-y / 2, x / 2)), vp-panel((x, y) => (0, x)),
    [(a) $(-y \/ 2, thin x \/ 2, thin 0)$], [(b) $(0, thin x, thin 0)$],
  )
}

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：地球を斜め上（緯度 22°の上）から見た図。経度の差が同じ2本の経線のあいだの幅は、赤道で広く、緯度60°で半分
#let tilt = 22deg
#let globe(lat, lon, R) = (R * calc.cos(lat) * calc.sin(lon), R * (calc.sin(lat) * calc.cos(tilt) - calc.cos(lat) * calc.cos(lon) * calc.sin(tilt)))
#let vis(lat, lon) = calc.sin(lat) * calc.sin(tilt) + calc.cos(lat) * calc.cos(lon) * calc.cos(tilt) > 0
#let gline(f, t0, t1, R, n: 72, ..style) = {
  // 見えている側だけを、とぎれとぎれに描く
  let seg = ()
  for i in range(n + 1) {
    let (la, lo) = f(t0 + (t1 - t0) * i / n)
    if vis(la, lo) { seg.push(globe(la, lo, R)) } else {
      if seg.len() > 1 { cetz.draw.line(..seg, ..style) }
      seg = ()
    }
  }
  if seg.len() > 1 { cetz.draw.line(..seg, ..style) }
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.15
  circle((0, 0), radius: R, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.9pt))
  let gs = (paint: c.sub.lighten(35%), thickness: 0.5pt)
  for lo in range(-90, 91, step: 20) {
    let l = (lo + 10) * 1deg
    gline(t => (t, l), -90deg, 90deg, R, stroke: gs)
  }
  for la in (-30deg, 30deg) { gline(t => (la, t), -180deg, 180deg, R, stroke: gs) }
  for la in (0deg, 60deg) { gline(t => (la, t), -180deg, 180deg, R, stroke: (paint: c.ink, thickness: 0.8pt)) }
  // 同じ経度の差（図では 20°に広げて描く）
  let (l0, l1) = (10deg, 30deg)
  for l in (l0, l1) { gline(t => (t, l), 0deg, 90deg, R, stroke: (paint: c.blue, thickness: 1.2pt)) }
  for la in (0deg, 60deg) { gline(t => (la, t), l0, l1, R, n: 12, stroke: (paint: c.red, thickness: 3pt)) }
  let np = globe(90deg, 0deg, R)
  circle(np, radius: 0.06, fill: c.ink, stroke: none)
  content((np.at(0), R + 0.08), anchor: "south", lab(size: 8pt)[北極])
  let pe = globe(0deg, 30deg, R)
  let pn = globe(60deg, 30deg, R)
  line((pe.at(0) - 0.1, pe.at(1)), (R + 0.55, pe.at(1) - 0.0), stroke: (paint: c.red, thickness: 0.5pt))
  content((R + 0.6, pe.at(1)), anchor: "west", lab(fill: c.red, al: left)[赤道では、経度1°が約 111 km])
  line((pn.at(0) - 0.05, pn.at(1)), (R + 0.55, pn.at(1)), stroke: (paint: c.red, thickness: 0.5pt))
  content((R + 0.6, pn.at(1)), anchor: "west", lab(fill: c.red, al: left)[緯度60°では、経度1°が約 56 km])
  let pm = globe(33deg, 30deg, R)
  line(pm, (R + 0.55, pm.at(1) + 0.05), stroke: (paint: c.blue, thickness: 0.5pt))
  content((R + 0.6, pm.at(1) + 0.05), anchor: "west", lab(fill: c.blue, al: left)[経度の差が同じ2本の経線])
})

// 図4.2：軸を真上から見た曲がった箱（内側 1 m、外側 2 m、角の幅は同じ）。(a) 外向きに同じ速さの流れ、(b) 渦の場（速さ 1/s）
#let ring-panel(kind) = cetz.canvas(length: 1.55cm, {
  import cetz.draw: *
  let (s1, s2) = (1.0, 2.0)
  let (a1, a2) = (20deg, 70deg)
  let P(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let pts = (..range(13).map(i => P(s1, a1 + (a2 - a1) * i / 12)), ..range(13).map(i => P(s2, a2 - (a2 - a1) * i / 12)))
  line(..pts, close: true, fill: c.blue.lighten(90%), stroke: (paint: c.blue, thickness: 1.2pt))
  for a in (a1, a2) { line((0, 0), P(s1, a), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed")) }
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((-0.05, -0.06), anchor: "north", lab(size: 8pt)[軸])
  curve(u => P(0.4, u * 1rad), a1.rad(), a2.rad(), n: 16, stroke: (paint: c.sub, thickness: 0.5pt))
  content(P(0.45, 45deg), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$Delta phi$])
  if kind == "div" {
    // 入る矢印は2本、出る矢印は4本（面の広さに比例。長さはどれも同じ＝同じ速さ）
    for i in range(2) { let a = a1 + (a2 - a1) * (i + 0.5) / 2; arr(P(s1 - 0.2, a), P(s1 + 0.25, a), color: c.orange, w: 1.2pt) }
    for i in range(4) { let a = a1 + (a2 - a1) * (i + 0.5) / 4; arr(P(s2 - 0.2, a), P(s2 + 0.25, a), color: c.orange, w: 1.2pt) }
  } else {
    // 弧にそった流れ：内側は速さ 1、外側は速さ 1/2（弧の上に、弧にそって描く）
    let am = 45deg
    let v(r, a, L) = { let p = P(r, a); ((p.at(0) + L / 2 * calc.sin(a), p.at(1) - L / 2 * calc.cos(a)), (p.at(0) - L / 2 * calc.sin(a), p.at(1) + L / 2 * calc.cos(a))) }
    let (p, q) = v(s1 + 0.14, am, 0.7)
    arr(p, q, color: c.orange, w: 1.3pt)
    let (p, q) = v(s2 + 0.14, am, 0.35)
    arr(p, q, color: c.orange, w: 1.3pt)
    tick-arrow(P(s2, 58deg), 148deg, d: 0.07, w: 1.2pt)
    tick-arrow(P(s1, 33deg), -57deg, d: 0.07, w: 1.2pt)
    tick-arrow(P(1.5, a1), a1, d: 0.07, w: 1.2pt)
    tick-arrow(P(1.5, a2), a2 + 180deg, d: 0.07, w: 1.2pt)
  }
  content((s1 * calc.cos(a1) + 0.02, s1 * calc.sin(a1) - 0.06), anchor: "north", lab(size: 8pt, fill: c.blue)[1 m])
  content((s2 * calc.cos(a1) + 0.02, s2 * calc.sin(a1) - 0.06), anchor: "north", lab(size: 8pt, fill: c.blue)[2 m])
})
#let fig42 = {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center + bottom,
    ring-panel("div"), ring-panel("rot"),
    [(a) どこでも同じ速さで外へ流れる場], [(b) 渦の場（外の弧は2倍長く、速さは半分）],
  )
}

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：中心を通る平面で見た場。左 r/(1 + r²)^(3/2)（湧き出しだけ）、中 (−y, x, 0)/(1 + r²)^(3/2)（渦だけ）、右はその和
#let fall(x, y) = calc.pow(1 + x * x + y * y, -1.5)
#let blobfield(f, k) = cetz.canvas(length: 0.62cm, {
  import cetz.draw: *
  rect((-2.75, -2.75), (2.75, 2.75), stroke: (paint: c.line, thickness: 0.6pt))
  for i in range(8) {
    for j in range(8) {
      let (x, y) = (-2.1 + 0.6 * i, -2.1 + 0.6 * j)
      let (u, v) = f(x, y)
      // 矢印の真ん中を格子点に置く
      arr((x - u * k / 2, y - v * k / 2), (x + u * k / 2, y + v * k / 2), color: c.orange, w: 0.9pt, s: 0.4)
    }
  }
})
#let fig51 = {
  let sym(b) = pad(top: 14mm, text(size: 16pt, weight: "bold", fill: c.sub, b))
  let k = 1.5
  set text(size: 9pt)
  grid(columns: 5, column-gutter: 3mm, row-gutter: 5pt, align: (center + top,) * 5,
    blobfield((x, y) => (x * fall(x, y), y * fall(x, y)), k), sym([＋]),
    blobfield((x, y) => (-y * fall(x, y), x * fall(x, y)), k), sym([＝]),
    blobfield((x, y) => ((x - y) * fall(x, y), (x + y) * fall(x, y)), k),
    [湧き出しだけの場], [], [渦だけの場], [], [両方をもつ場],
  )
}

// 図5.2：湧き出しのかたまり（4つの小さな部分）が、点 P に作る場。大きさは 1/距離²。赤はその和
#let src = ((-0.7, 1.75), (-0.1, 0.75), (0.75, 0.15), (1.3, -0.65))
#let Pt = (2.2, 1.9)
#let contrib(q) = {
  let (dx, dy) = (Pt.at(0) - q.at(0), Pt.at(1) - q.at(1))
  let d3 = calc.pow(dx * dx + dy * dy, 1.5)
  (dx / d3, dy / d3)
}
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 6.0
  // 湧き出しのある場所：直線 (−0.8, 1.9) から (1.4, −0.8) にそった、細長い形
  let blob2 = range(61).map(i => {
    let u = i * 6deg
    let (p, q) = (2.2 * calc.cos(u), (0.85 + 0.08 * calc.cos(3 * u)) * calc.sin(u))
    (0.3 + p * calc.cos(-51deg) - q * calc.sin(-51deg), 0.5 + p * calc.sin(-51deg) + q * calc.cos(-51deg))
  })
  line(..blob2, close: true, fill: c.green-l, stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  let sum = (0, 0)
  for q in src {
    line(q, Pt, stroke: (paint: c.sub.lighten(30%), thickness: 0.5pt, dash: "dotted"))
    rect((q.at(0) - 0.12, q.at(1) - 0.12), (q.at(0) + 0.12, q.at(1) + 0.12), fill: c.green, stroke: none)
    let e = contrib(q)
    sum = (sum.at(0) + e.at(0), sum.at(1) + e.at(1))
  }
  arr(Pt, (Pt.at(0) + k * sum.at(0), Pt.at(1) + k * sum.at(1)), color: c.red, w: 2pt, s: 0.7)
  for q in src { let e = contrib(q); arr(Pt, (Pt.at(0) + k * e.at(0), Pt.at(1) + k * e.at(1)), color: c.orange, w: 1.1pt, s: 0.5) }
  circle(Pt, radius: 0.08, fill: c.ink, stroke: none)
  content((Pt.at(0) + 0.12, Pt.at(1) - 0.2), anchor: "north-west", lab[場を知りたい点 $bold(r)$])
  content((-0.75, 0.0), anchor: "east", lab(size: 8.5pt, fill: c.green, al: right)[湧き出しのある場所\ （小さな部分に分ける）])
  let tip = (Pt.at(0) + k * sum.at(0), Pt.at(1) + k * sum.at(1))
  content((tip.at(0) + 0.1, tip.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.red)[全部の和])
  content((Pt.at(0) + 1.05, Pt.at(1) + 0.2), anchor: "west", lab(size: 8.5pt, fill: c.orange, al: left)[小さな部分1つずつの場])
})

// 図5.3：図5.1の半径1の円上で同じ始点のベクトルを合成する。
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 2.4 / calc.pow(2, 1.5)
  for (i, label) in ([湧き出す成分], [回る成分], [もとの場]).enumerate() {
    let x = i * 4.3
    circle((x, 0), radius: 0.92, stroke: c.blue + 0.85pt)
    let p = (x + 0.92, 0)
    if i == 2 {
      line(p, (p.at(0)+d, 0), (p.at(0)+d, d), (p.at(0), d), p, stroke: (paint: c.sub, dash: "dashed", thickness: 0.6pt))
    }
    let dx = if i == 1 { 0 } else { d }
    let dy = if i == 0 { 0 } else { d }
    arr(p, (p.at(0)+dx, dy), w: 1.55pt)
    circle(p, radius: 0.065, fill: c.blue, stroke: none)
    content((x + 0.28, -1.32), lab[#label])
    if i < 2 { content((x + 2.42, 0), text(size: 12pt, if i == 0 {[$+$]} else {[$=$]})) }
  }
  content((4.55, -2.03), lab(fill: c.sub)[条件　空間全体でなめらかで、遠くで十分速く弱まる場])
})
