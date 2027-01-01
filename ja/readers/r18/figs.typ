// 読み物第18巻の図（CeTZ）
// 曲線と流線はすべて式から描く。式と、図に書いた数は checks/check_r18.py で確かめる。
// 色の意味は本編第18巻と同じ：正の電荷＝赤、負の電荷＝青、電場＝橙、等ポテンシャル線・ポテンシャル＝青、導体＝薄い灰色、像＝破線の丸。
// エネルギー＝紫、力＝赤い太い矢印、手がかり・見取り図の線＝灰色。表面の電場を2つに分ける図だけは、本編の図と同じく、その場所の分＝緑、ほかの分＝青。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let metal = luma(228) // 導体の地の色（本編の図と同じ薄い灰色）

// ── 電場の流線をたどる部品（本編第18巻の fieldlines.typ から、使うものを写した）─────────
// 電荷は (x, y, q) の並び。どれも図の平面の上にあり、電場は3次元の逆2乗の場（の平面の中の成分）として計算する。
#let efield(charges, x, y) = {
  let (ex, ey) = (0.0, 0.0)
  for (cx, cy, q) in charges {
    let (dx, dy) = (x - cx, y - cy)
    let r3 = calc.pow(dx * dx + dy * dy, 1.5)
    ex += q * dx / r3
    ey += q * dy / r3
  }
  (ex, ey)
}
// 流線を、長さ h ずつ4次のルンゲ-クッタでたどる。枠 |x| <= bx、|y| <= by を出るか、stopf が true になったら止める。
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
#let starts(cx, cy, m, r0: 0.08, a0: 0deg) = range(m).map(k => {
  let a = a0 + 360deg * k / m
  (cx + r0 * calc.cos(a), cy + r0 * calc.sin(a))
})
#let fline(pts, color: c.orange, w: 0.7pt, at: 0.45, dash: none) = {
  import cetz.draw: *
  line(..pts, stroke: (paint: color, thickness: w, dash: dash))
  let k = int(calc.max(1, calc.min(pts.len() - 2, calc.floor(pts.len() * at))))
  if pts.len() > 4 {
    line(pts.at(k - 1), pts.at(k + 1), stroke: (paint: color, thickness: w), mark: (end: "stealth", fill: color, scale: 0.45))
  }
}
// 点電荷の印（正は赤の +、負は青の −）。image: true なら像（破線の丸）
#let charge(p, q, r: 0.13, image: false) = {
  import cetz.draw: *
  let col = if q > 0 { c.red } else { c.blue }
  circle(p, radius: r, fill: if image { none } else { white }, stroke: (paint: col, thickness: 0.8pt, dash: if image { "densely-dashed" } else { none }))
  let s = r * 0.55
  line((p.at(0) - s, p.at(1)), (p.at(0) + s, p.at(1)), stroke: (paint: col, thickness: 0.8pt))
  if q > 0 { line((p.at(0), p.at(1) - s), (p.at(0), p.at(1) + s), stroke: (paint: col, thickness: 0.8pt)) }
}
#let sg(p, s, size: 8pt) = cetz.draw.content(p, anchor: "center", text(size: size, weight: "bold", fill: if s > 0 { c.red } else { c.blue }, if s > 0 [$+$] else [$-$]))

// 一様な電場 (1, 0) の中の、半径 R の導体球のまわりの電場
#let sphere-field(R) = (x, y) => {
  let r2 = x * x + y * y
  let k = R * R * R / (r2 * calc.sqrt(r2))
  (1 + k * (3 * x * x / r2 - 1), k * 3 * x * y / r2)
}
// 原点に置いた、右向きの双極子の電場（大きさは、上の導体球の双極子と同じ）
#let dipole-field(R) = (x, y) => {
  let r2 = x * x + y * y
  let k = R * R * R / (r2 * calc.sqrt(r2))
  (k * (3 * x * x / r2 - 1), k * 3 * x * y / r2)
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.5
  let node(p, w, body, col, fc, h: hh) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, align(center, { set par(leading: 0.5em); text(size: 9pt, weight: "bold", fill: col, body) }))
  }
  let (xa, xb, xc) = (-4.9, -0.2, 4.75)
  let (y1, y2, y3) = (0, -2.0, -4.0)
  let (wa, wb, wc) = (1.45, 1.78, 1.75)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let xs = (2.93, 4.75, 6.57)  // 3つの解き方（簡単な答えを足す・像を置く・平均をくり返す）
  let ws = 0.87
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round", join: "round")
    line((xa + wa, y1), (xb - wb, y1), stroke: rt)                      // 第1章
    line((xb + wb, y1), (xc - wc - 0.95, y1), stroke: rt)               // 第3章（言いかえ）
    line((xc, y1 - hh), (xc, y3 + hh), stroke: rt)                      // 第3章（像）
    line((xs.at(2), y1 - hh), (xs.at(2), y2), (xs.at(2), y3 + hh), stroke: rt) // 第4章
    line((xb + 1.0, y2), (xs.at(0) - ws, y2), stroke: rt)               // 第5章
    line((xs.at(0), y1 - hh), (xs.at(0), y3 + hh), stroke: rt)          // 第5章
    line((xc - wc, y3), (xa + wa, y3), stroke: rt)                      // 第2章
  }
  // 上の段：左から右へ
  node((xa, y1), wa, [導体\ #text(size: 8pt, weight: "regular")[電荷が自由に動く]], c.ink, c.gray-l)
  node((xb, y1), wb, [中の電場は0\ #text(size: 8pt, weight: "regular")[全体が同じポテンシャル]], c.blue, c.blue-l)
  node((xc, y1), wc + 0.95, [条件に合うポテンシャルを探す\ #text(size: 8pt, weight: "regular")[境界値問題（答えは1つだけ）]], c.blue, c.blue-l)
  line((xa + wa + 0.06, y1), (xb - wb - 0.06, y1), stroke: st, mark: mk)
  content(((xa + wa + xb - wb) / 2, y1 + 0.1), anchor: "south", { set par(leading: 0.4em); align(center, lab(size: 8pt)[止まるまで\ 動く]) })
  line((xb + wb + 0.06, y1), (xc - wc - 1.01, y1), stroke: st, mark: mk)
  // 中の段：3つの解き方と、遠くから見る
  node((xb - 0.9, y2), 1.9, [遠くから見る\ #text(size: 8pt, weight: "regular")[全電荷・双極子・4重極]], c.sub, c.gray-l)
  node((xs.at(0), y2), ws, [簡単な答え\ を足す], c.green, c.green-l)
  node((xs.at(1), y2), ws, [像を置く], c.green, c.green-l)
  node((xs.at(2), y2), ws, [平均を\ くり返す], c.green, c.green-l)
  line((xb + 1.06, y2), (xs.at(0) - ws - 0.06, y2), stroke: st, mark: mk)
  content(((xb + 1.0 + xs.at(0) - ws) / 2, y2 + 0.08), anchor: "south", lab(size: 8pt)[双極子])
  for x in xs {
    line((x, y1 - hh - 0.04), (x, y2 + hh + 0.06), stroke: st, mark: mk)
  }
  // 下の段：右から左へ
  for x in xs { line((x, y2 - hh - 0.04), (x, y3 + hh + 0.06), stroke: st, mark: mk) }
  node((xc, y3), wc + 0.95, [電場 $bold(E)$ と、表面の電荷 $sigma$], c.orange, c.orange-l)
  node((xb, y3), wb, [電場の\ エネルギー], c.purple, c.purple-l)
  node((xa, y3), wa, [導体にはたらく力], c.red, c.red-l)
  line((xc - wc - 1.01, y3), (xb + wb + 0.06, y3), stroke: st, mark: mk)
  line((xb - wb - 0.06, y3), (xa + wa + 0.06, y3), stroke: st, mark: mk)
  content(((xa + wa + xb - wb) / 2, y3 + 0.1), anchor: "south", lab(size: 8pt)[少し動かす])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((-2.72, -0.32), 1)
    tag((1.8, -3.62), 2)
    tag((4.75, -1.0), 3)
    tag((6.57, -1.0), 4)
    tag((2.93, -1.0), 5)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：一様な電場 100 V/m（右向き。長さ 1.0 cm の矢印）の中に、金属の板を垂直に立てる3コマ
// 中の電場は 100、40、0 V/m。面の電荷の印は、打ち消した分 0、60、100 V/m に比例させて 0、3、5 個
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 2.3
  let w = 1.3
  let ys = (0.35, 0.88, 1.42, 1.95)
  for (k, inner, ns, name, val) in (
    (0, 1.0, 0, [置いた瞬間], [中は 100 V/m]),
    (1, 0.4, 3, [動いている途中], [中は 40 V/m]),
    (2, 0.0, 5, [落ち着いたあと], [中は 0]),
  ) {
    let ox = k * 4.75
    rect((ox, 0), (ox + w, H), fill: metal, stroke: (paint: c.ink, thickness: 0.7pt))
    for y in ys {
      arr((ox - 1.25, y), (ox - 0.25, y), color: c.orange, w: 0.9pt)
      arr((ox + w + 0.25, y), (ox + w + 1.25, y), color: c.orange, w: 0.9pt)
      if inner > 0 { arr((ox + w / 2 - inner / 2, y), (ox + w / 2 + inner / 2, y), color: c.orange, w: 0.9pt, s: if inner < 0.5 { 0.42 } else { 0.55 }) }
    }
    for i in range(ns) {
      let y = H / 2 + (i - (ns - 1) / 2) * 0.43
      sg((ox - 0.12, y), -1)
      sg((ox + w + 0.12, y), 1)
    }
    if ns > 0 and ns < 5 {
      // 電子が動く向き
      line((ox + w - 0.2, 0.12), (ox + 0.2, 0.12), stroke: (paint: c.blue, thickness: 0.7pt, dash: "densely-dashed"), mark: (end: "stealth", fill: c.blue, scale: 0.4))
    }
    content((ox + w / 2, -0.12), anchor: "north", lab(size: 8.5pt)[#name])
    content((ox + w / 2, -0.52), anchor: "north", lab(size: 8pt, fill: c.orange)[#val])
  }
  content((-1.3, H + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.orange)[外からの電場 100 V/m])
  content((4.75 + w / 2, H + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[電子は左へ動く])
})

// 図1.2：板の右の面のところで、2つの電場を足す（50 V/m を 1.0 cm で描く）
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.0 / 50
  let (x0, x1) = (-2.6, 2.9)
  let H = 2.95
  rect((x0, 0), (0, H), fill: metal, stroke: none)
  line((0, 0), (0, H), stroke: (paint: c.ink, thickness: 0.8pt))
  for y in (0.4, 0.95, 1.5, 2.05, 2.6) { sg((0.12, y - 0.2), 1) }
  content((x0 / 2, H + 0.08), anchor: "south", lab(size: 8.5pt)[金属の中])
  content((x1 / 2, H + 0.08), anchor: "south", lab(size: 8.5pt)[外])
  // 上から、この面の電荷の分、ほかの電荷の分、合計
  let (ya, yb, yc) = (2.45, 1.55, 0.55)
  let mid = 1.45
  arr((-mid + 0.5, ya), (-mid - 0.5, ya), color: c.green, w: 1.2pt)
  arr((mid - 0.5, ya), (mid + 0.5, ya), color: c.green, w: 1.2pt)
  arr((-mid - 0.5, yb), (-mid + 0.5, yb), color: c.blue, w: 1.2pt)
  arr((mid - 0.5, yb), (mid + 0.5, yb), color: c.blue, w: 1.2pt)
  arr((mid - 1.0, yc), (mid + 1.0, yc), color: c.orange, w: 1.6pt)
  for (y, a, b, col) in ((ya, [左へ 50], [右へ 50], c.green), (yb, [右へ 50], [右へ 50], c.blue)) {
    content((-mid, y + 0.13), anchor: "south", lab(size: 8pt, fill: col)[#a])
    content((mid, y + 0.13), anchor: "south", lab(size: 8pt, fill: col)[#b])
  }
  content((-mid, yc), lab(size: 8.5pt, fill: c.orange)[0])
  content((mid, yc + 0.15), anchor: "south", lab(size: 8pt, fill: c.orange)[右へ 100])
  line((x0, 1.13), (x1, 1.13), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  content((x0 - 0.15, ya), anchor: "east", lab(size: 8.5pt, fill: c.green)[この面の電荷の分])
  content((x0 - 0.15, yb), anchor: "east", lab(size: 8.5pt, fill: c.blue)[ほかの電荷の分])
  content((x0 - 0.15, yc), anchor: "east", lab(size: 8.5pt, fill: c.orange)[合わせると])
  content((x1 + 0.1, H + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[（単位は V/m）])
})

// 図1.3：空洞のある導体の球（電荷0）。左：外に電荷。右：空洞の中に電荷。
// 左の流線は、外の電荷 q（距離 a = 2.1、外側の半径 1）と、像 −q/a（距離 1/a）・+q/a（中心）の電場。右の流線は、中心からまっすぐ外へ。
#let fig13 = cetz.canvas(length: 1.28cm, {
  import cetz.draw: *
  let (Ro, Ri) = (1.0, 0.56)
  let shell() = {
    circle((0, 0), radius: Ro, fill: metal, stroke: (paint: c.ink, thickness: 0.8pt))
    circle((0, 0), radius: Ri, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  }
  // 左
  let a = 2.1
  let chs = ((-a, 0.0, 1.0), (-1 / a, 0.0, -1 / a), (0.0, 0.0, 1 / a))
  let f = (x, y) => efield(chs, x, y)
  let hit(p) = p.at(0) * p.at(0) + p.at(1) * p.at(1) < 1.001
  let clip(pts) = pts.filter(p => p.at(0) >= -2.75 and p.at(0) <= 2.0 and calc.abs(p.at(1)) <= 1.45)
  for p in starts(-a, 0, 16, r0: 0.15, a0: 11.25deg) {
    fline(clip(trace-f(f, p, h: 0.02, n: 260, bx: 2.75, by: 1.45, stopf: hit)), at: 0.4)
  }
  for an in (-54deg, -18deg, 18deg, 54deg) {  // 球に入る4本と同じ数（球の電荷は0）
    fline(clip(trace-f(f, (1.01 * calc.cos(an), 1.01 * calc.sin(an)), h: 0.02, n: 120, bx: 2.0, by: 1.45)), at: 0.5)
  }
  shell()
  for an in (140deg, 158deg, 172deg, 188deg, 202deg, 220deg) { sg((0.87 * calc.cos(an), 0.87 * calc.sin(an)), -1) }
  for an in (-60deg, -36deg, -12deg, 12deg, 36deg, 60deg) { sg((0.87 * calc.cos(an), 0.87 * calc.sin(an)), 1) }
  charge((-a, 0), 1)
  content((0, 0), align(center, { set par(leading: 0.45em); lab(size: 8.5pt)[電場\ 0] }))
  content((-0.2, -1.62), anchor: "north", lab(size: 8.5pt)[外の電荷の影響は、中へ届かない])
  // 右
  group({
    translate((5.3, 0))
    for k in range(16) {
      let an = 22.5deg * k + 11.25deg
      let (l0, l1) = (1.03, 1.85)
      let q1 = (l1 * calc.cos(an), l1 * calc.sin(an))
      let t = if calc.abs(q1.at(1)) > 1.45 { 1.45 / calc.abs(calc.sin(an)) } else { l1 }
      arr((l0 * calc.cos(an), l0 * calc.sin(an)), (t * calc.cos(an), t * calc.sin(an)), color: c.orange, w: 0.7pt, s: 0.42)
    }
    shell()
    for k in range(7) { let an = 360deg / 7 * k; // 壁の − と同じ数
      sg((0.9 * calc.cos(an), 0.9 * calc.sin(an)), 1) }
    for an in (-20deg, 5deg, 30deg, 55deg, 80deg, 150deg, 250deg) { sg((0.655 * calc.cos(an), 0.655 * calc.sin(an)), -1) }
    charge((0.2, 0.15), 1)
    content((-0.02, -0.06), anchor: "north", lab(size: 8pt)[$+1$~nC])
    content((0, -1.62), anchor: "north", lab(size: 8.5pt)[中の電荷の影響は、外へ伝わる])
  })
})

// 図1.4：同じ量の水を入れた、底の広さの違う2つの水そう（水の面積はどちらも 2.8 cm²）
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.85
  for (ox, w, h, name) in ((0, 1.75, 2.8 / 1.75, [底がせまい]), (5.6, 4.0, 2.8 / 4.0, [底が広い])) {
    rect((ox, 0), (ox + w, h), fill: c.red-l, stroke: none)
    line((ox, h), (ox + w, h), stroke: (paint: c.blue, thickness: 1.2pt))
    line((ox, H), (ox, 0), (ox + w, 0), (ox + w, H), stroke: (paint: c.ink, thickness: 1.2pt))
    content((ox + w / 2, h / 2), lab(size: 8pt, fill: c.red)[同じ量の水])
    line((ox + w + 0.2, 0), (ox + w + 0.2, h), stroke: (paint: c.blue, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.4))
    line((ox, -0.2), (ox + w, -0.2), stroke: (paint: c.sub, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + w / 2, -0.32), anchor: "north", lab(size: 8.5pt)[#name])
  }
  content((1.75 + 0.32, 0.8), anchor: "west", lab(size: 8pt, fill: c.blue)[水面が高い])
  content((5.6 + 4.0 + 0.32, 0.35), anchor: "west", lab(size: 8pt, fill: c.blue)[水面が低い])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：100 pF のコンデンサーに、1 nC ずつ4回運ぶ。V = 10Q（Q は nC、V は V）。1回ごとの仕事は、台形の面積 5、15、25、35 nJ
#let V21(q) = 10 * q
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.75, 0.072)
  for k in range(4) {
    line((k * sx, 0), ((k + 1) * sx, 0), ((k + 1) * sx, V21(k + 1) * sy), (k * sx, V21(k) * sy), close: true,
      fill: if calc.odd(k) { c.purple-l } else { c.purple.lighten(75%) }, stroke: (paint: c.purple, thickness: 0.5pt))
    let xx = if k == 0 { 0.67 } else { k + 0.5 }
    content((xx * sx, if k == 0 { 0.2 } else { (V21(k) / 2 + 1) * sy }), lab(size: 8pt, fill: c.purple)[#(10 * k + 5) nJ])
    content(((k + 0.5) * sx, -0.5), anchor: "north", lab(size: 8pt, fill: c.sub)[#{k + 1}回目])
  }
  xy-axes(x1: 4, y1: 40, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (10, 20, 30, 40), xl: [運んだ電荷 $Q$（nC）], yl: [板のあいだの差 $V$（V）])
  fplot(V21, 0, 4, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
})

// 図2.2：半径 10 cm の金属球のまわりの、電場の側で数えたエネルギー。中心から r までに入る割合は 1 − 10/r（r は cm）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.098   // 1 cm（実物）を 0.098 cm で描く
  let am = 9.5deg
  let wedge(r0, r1, fc) = {
    let n = 24
    let a(i) = -am + 2 * am * i / n
    let pts = range(n + 1).map(i => (r0 * s * calc.cos(a(i)), r0 * s * calc.sin(a(i))))
    let pts2 = range(n + 1).map(i => (r1 * s * calc.cos(a(n - i)), r1 * s * calc.sin(a(n - i))))
    line(..pts, ..pts2, close: true, fill: fc, stroke: (paint: c.purple, thickness: 0.5pt))
  }
  wedge(10, 20, c.purple.lighten(45%))
  wedge(20, 40, c.purple.lighten(70%))
  wedge(40, 100, c.purple.lighten(88%))
  circle((0, 0), radius: 10 * s, fill: metal, stroke: (paint: c.ink, thickness: 0.8pt))
  content((0, 0), align(center, { set par(leading: 0.45em); lab(size: 8.5pt)[金属球\ 電場0] }))
  content((15.2 * s, 0), text(size: 8.5pt, weight: "bold", fill: white)[50%])
  content((30 * s, 0), text(size: 8.5pt, weight: "bold", fill: c.purple)[25%])
  content((68 * s, 0), text(size: 8.5pt, weight: "bold", fill: c.purple)[15%])
  content((103 * s, 0), anchor: "west", text(size: 8.5pt, weight: "bold", fill: c.purple)[残り10%])
  for r in (10, 20, 40, 100) {
    let y = -r * s * calc.sin(am) - 0.05
    let y0 = -1.95
    line((r * s * calc.cos(am), if r == 10 { -0.95 * 0.25 } else { y }), (r * s, y0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((r * s, y0 - 0.06), anchor: "north", lab(size: 8pt, fill: c.sub)[#if r == 100 [1 m] else [#r cm]])
  }
  content((-0.98, -2.02), anchor: "north", lab(size: 8pt, fill: c.sub)[中心から])
})

// 図2.4：間隔を1%だけ広げるときのエネルギーの出入り（nJ）。帯の太さは、エネルギーに比例（1.6 nJ で 0.64 cm）
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let box3(x, y, body, col, fc, w: 1.0) = {
    rect((x - w, y - 0.5), (x + w, y + 0.5), radius: 0.1, fill: fc, stroke: (paint: col, thickness: 0.9pt))
    content((x, y), align(center, { set par(leading: 0.45em); lab(size: 8.5pt, fill: col)[#body] }))
  }
  // 太い帯の矢印
  let band(x0, x1, y, e, col) = {
    let h = e * 0.2
    let hd = calc.max(0.28, h + 0.12)
    line((x0, y - h), (x1 - 0.3, y - h), (x1 - 0.3, y - hd), (x1, y), (x1 - 0.3, y + hd), (x1 - 0.3, y + h), (x0, y + h), close: true, fill: col.lighten(45%), stroke: (paint: col, thickness: 0.6pt))
  }
  let (xh, xc, xb) = (0, 4.4, 9.0)
  // 電池なし
  let y = 1.55
  content((-1.1, y + 0.72), anchor: "south-west", text(size: 8.5pt, weight: "bold")[電池につながないとき（電荷が変わらない）])
  box3(xh, y, [広げる手], c.ink, white, w: 0.95)
  box3(xc, y, [コンデンサー\ $80 → 80.8$], c.purple, c.purple-l, w: 1.25)
  band(xh + 1.05, xc - 1.35, y, 0.8, c.purple)
  content(((xh + xc) / 2 - 0.2, y + 0.33), anchor: "south", lab(size: 8pt, fill: c.purple)[0.8])
  // 電池あり
  let y = -0.4
  content((-1.1, y + 0.72), anchor: "south-west", text(size: 8.5pt, weight: "bold")[電池につないだとき（ポテンシャルの差が変わらない）])
  box3(xh, y, [広げる手], c.ink, white, w: 0.95)
  box3(xc, y, [コンデンサー\ $80 → 79.2$], c.purple, c.purple-l, w: 1.25)
  box3(xb, y, [電池], c.ink, white, w: 0.95)
  band(xh + 1.05, xc - 1.35, y, 0.8, c.purple)
  band(xc + 1.35, xb - 1.05, y, 1.6, c.purple)
  content(((xh + xc) / 2 - 0.2, y + 0.33), anchor: "south", lab(size: 8pt, fill: c.purple)[0.8])
  content(((xc + xb) / 2 + 0.1, y + 0.46), anchor: "south", lab(size: 8pt, fill: c.purple)[1.6])
  content((xb + 0.95, y + 1.95), anchor: "east", lab(size: 8pt, fill: c.sub)[（単位は nJ）])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：接地した金属の面の上 d = 10 cm に、+1 nC。左は本当のようす、右は計算のようす（像 −1 nC）
// 流線は、どちらも電荷と像の組の電場をたどる。左は面に着いたところで止める
#let fig31 = cetz.canvas(length: 1.3cm, {
  import cetz.draw: *
  let d = 0.75
  let (bx, by) = (2.0, 1.75)
  let chs = ((0.0, d, 1.0), (0.0, -d, -1.0))
  let f = (x, y) => efield(chs, x, y)
  let sps = starts(0, d, 14, r0: 0.14, a0: 90deg / 7)
  // 左：本当のようす
  rect((-bx, -1.3), (bx, 0), fill: metal, stroke: none)
  for p in sps { fline(trace-f(f, p, h: 0.015, n: 700, bx: bx, by: by, stopf: p => p.at(1) < 0), at: 0.4) }
  line((-bx, 0), (bx, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  // 表面の負の電荷：間を、濃さ d/(s² + d²)^(3/2) に合わせて、中心ほどつめて並べる
  for s in (0.0, 0.17, 0.35, 0.56, 0.83, 1.23) { for u in if s == 0 { (1,) } else { (1, -1) } { sg((u * s, -0.13), -1) } }
  charge((0, d), 1)
  content((0.2, d + 0.03), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$+1$~nC]))
  content((0, -0.72), lab(size: 8.5pt)[金属の中：電場 0])
  content((0, by + 0.12), anchor: "south", lab(size: 8.5pt)[本当のようす])
  // 右：計算のようす
  group({
    translate((5.2, 0))
    for p in sps {
      let pts = trace-f(f, p, h: 0.015, n: 900, bx: bx, by: by, stopf: p => p.at(1) < 0)
      fline(pts, at: 0.4)
      // 面の下は、上と対称（電場は −q に入る）。薄い色で描く
      if pts.last().at(1) < 0.02 {
        let low = pts.map(p => (p.at(0), -p.at(1))).rev().filter(p => p.at(1) > -1.3)
        line(..low, stroke: (paint: c.orange.lighten(55%), thickness: 0.6pt))
      }
    }
    line((-bx, 0), (bx, 0), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
    charge((0, d), 1)
    content((0.2, d + 0.03), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$+1$~nC]))
    charge((0, -d), -1, image: true)
    content((0.2, -d), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.blue)[像 $-1$~nC]))
    content((bx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[0 V])
    // 面の上の1点から、2つの電荷まで同じ距離
    let P = (-0.75, 0)
    line((0, d), P, (0, -d), stroke: (paint: c.ink, thickness: 0.6pt, dash: "densely-dotted"))
    circle(P, radius: 0.045, fill: c.ink, stroke: none)
    content((0, by + 0.12), anchor: "south", lab(size: 8.5pt)[計算のようす])
  })
})

// 図3.2：接地した導体球の像。左は q が遠いとき（a = 4R）、右は近いとき（a = 1.25R）。丸の面積は電荷の大きさに比例
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.25
  let rq = 0.18
  let one(ox, ratio, name) = {
    group({
      translate((ox, 0))
      let a = ratio * R
      let b = R * R / a
      let m = R / a
      circle((0, 0), radius: R, fill: metal, stroke: (paint: c.ink, thickness: 0.8pt))
      line((0, 0), (a, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
      circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
      charge((b, 0), -1, r: rq * calc.sqrt(m), image: true)
      charge((a, 0), 1, r: rq)
      content((0.1, -R - 0.12), anchor: "north", lab(size: 8.5pt)[#name])
    })
  }
  one(0, 4, [電荷が遠いとき])
  content((5, 0.25), anchor: "south", lab(size: 8pt, fill: c.red)[$+1$~nC])
  content((0.1, 0.22), anchor: "south", lab(size: 8pt, fill: c.blue)[像 $-0.25$~nC])
  for x in (0, 1.25 / 4) { line((x, -0.13), (x, -0.4), stroke: (paint: c.sub, thickness: 0.4pt)) }
  content((1.25 / 8, -0.42), anchor: "north", lab(size: 8pt, fill: c.blue)[2.5 cm])
  line((0, 1.45), (5, 1.45), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((2.5, 1.5), anchor: "south", lab(size: 8pt, fill: c.sub)[40 cm])
  one(8.5, 1.25, [電荷が近いとき])
  content((8.5 + 1.5625, 0.26), anchor: "south-west", lab(size: 8pt, fill: c.red)[$+1$~nC])
  content((8.5 + 0.1, 0.22), anchor: "south", lab(size: 8pt, fill: c.blue)[像 $-0.8$~nC])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：1 nC の電荷から 1 m の点と、そこから 10 cm の6つの点のポテンシャル（9/距離 V）。球は大きく描いてある
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.4
  let xq = -5.4
  line((xq, 0), (-r, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  charge((xq, 0), 1)
  content((xq, 0.25), anchor: "south", lab(size: 8pt, fill: c.red)[$+1$~nC])
  circle((0, 0), radius: r, fill: gradient.linear(c.red.lighten(62%), c.gray-l, c.blue.lighten(62%)), stroke: (paint: c.sub, thickness: 0.7pt))
  let o = (0.5, 0.4) // 奥の向き
  for (p, an, dx, dy, t, col) in (
    ((-r, 0), "east", -0.12, 0.2, [10.00 V], c.red),
    ((r, 0), "west", 0.12, 0, [8.18 V], c.blue),
    ((0, r), "south", 0, 0.1, [8.96 V], c.ink),
    ((0, -r), "north", 0, -0.1, [8.96 V], c.ink),
  ) {
    line((0, 0), p, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    circle(p, radius: 0.07, fill: col, stroke: none)
    content((p.at(0) + dx, p.at(1) + dy), anchor: an, lab(size: 8pt, fill: col)[#t])
  }
  for (p, q, an, t) in ((o, (1.45, 1.15), "west", [奥も 8.96 V]), ((-o.at(0), -o.at(1)), (-1.45, -1.15), "east", [手前も 8.96 V])) {
    line((0, 0), p, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line(p, q, stroke: (paint: c.sub, thickness: 0.4pt))
    circle(p, radius: 0.07, fill: c.ink, stroke: none)
    content((q.at(0) + (if an == "west" { 0.06 } else { -0.06 }), q.at(1)), anchor: an, lab(size: 8pt)[#t])
  }
  circle((0, 0), radius: 0.08, fill: c.purple, stroke: none)
  content((-0.08, 0.1), anchor: "south-east", text(size: 8.5pt, weight: "bold", fill: c.purple)[9 V])
  line((xq, -2.0), (0, -2.0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((-2.7, -1.95), anchor: "south", lab(size: 8pt, fill: c.sub)[1 m])
  content((r + 0.35, -1.75), anchor: "west", lab(size: 8pt, fill: c.sub)[球の半径は 10 cm\ （大きく描いてある）])
})

// 図4.2：枠に張った石けん膜（鞍の形）。高さは X² − Y²（−1 <= X, Y <= 1）。ラプラス方程式（平面）を満たす形
#let H42(x, y) = x * x - y * y
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pj(x, y, z) = (2.35 * x + 1.15 * y, -0.35 * x + 0.85 * y + 1.0 * z)
  let n = 12
  let u(i) = -1 + 2 * i / n
  // 奥（y が大きい、x が小さい）から手前へ塗る
  for jj in range(n) {
    let j = n - 1 - jj
    for i in range(n) {
      let (x0, x1, y0, y1) = (u(i), u(i + 1), u(j), u(j + 1))
      let hm = H42((x0 + x1) / 2, (y0 + y1) / 2)
      let fc = if hm > 0 { c.red.lighten(100% - 45% * hm) } else { c.blue.lighten(100% + 45% * hm) }
      line(pj(x0, y0, H42(x0, y0)), pj(x1, y0, H42(x1, y0)), pj(x1, y1, H42(x1, y1)), pj(x0, y1, H42(x0, y1)), close: true,
        fill: fc, stroke: (paint: c.sub.lighten(40%), thickness: 0.3pt))
    }
  }
  let edge(g) = line(..range(31).map(i => g(-1 + 2 * i / 30)), stroke: (paint: c.ink, thickness: 1.5pt))
  edge(t => pj(t, -1, H42(t, -1)))
  edge(t => pj(t, 1, H42(t, 1)))
  edge(t => pj(-1, t, H42(-1, t)))
  edge(t => pj(1, t, H42(1, t)))
  // まん中を通る2本の道
  let path(g, d) = line(..range(31).map(i => g(-0.62 + 1.24 * i / 30)), stroke: (paint: c.purple, thickness: 1.8pt, dash: d))
  path(t => pj(t, 0, H42(t, 0)), none)
  path(t => pj(0, t, H42(0, t)), "densely-dashed")
  circle(pj(0, 0, 0), radius: 0.09, fill: c.purple, stroke: none)
  for (y, col, d, w, t) in (
    (0.95, c.purple, none, 1.8pt, [まん中がいちばん低い道]),
    (0.4, c.purple, "densely-dashed", 1.8pt, [まん中がいちばん高い道]),
    (-0.15, c.ink, none, 1.5pt, [枠]),
  ) {
    line((3.8, y), (4.5, y), stroke: (paint: col, thickness: w, dash: d))
    content((4.65, y), anchor: "west", lab(size: 8.5pt, fill: col)[#t])
  }
  content((3.8, -0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[赤いほど高く、青いほど低い])
})

// 図4.3：緩和法。上の辺 100 V、ほかの辺 0 V。内部の4点の値（上の2点、下の2点）
#let G43 = ((0, 0), (25, 0), (31.25, 6.25), (37.5, 12.5))
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let g = 0.99
  let W = 3 * g
  for (k, name) in ((0, [はじめ]), (1, [1回目]), (2, [2回目]), (3, [行き先])) {
    let ox = k * (W + 0.62)
    let (uu, ll) = G43.at(k)
    group({
      translate((ox, 0))
      for i in (1, 2) {
        line((i * g, 0), (i * g, W), stroke: (paint: c.line, thickness: 0.6pt))
        line((0, i * g), (W, i * g), stroke: (paint: c.line, thickness: 0.6pt))
      }
      line((0, W), (0, 0), (W, 0), (W, W), stroke: (paint: c.blue, thickness: 1.6pt))
      line((0.03, W), (W - 0.03, W), stroke: (paint: c.red, thickness: 2pt))
      for (i, j, v) in ((1, 2, uu), (2, 2, uu), (1, 1, ll), (2, 1, ll)) {
        // 値が高いほど濃い赤
        content((i * g, j * g), box(fill: c.red.lighten(100% - v * 1.2%), inset: (x: 1.5pt, y: 2.5pt), radius: 2pt, stroke: 0.4pt + c.line, lab(size: 8pt)[#v]))
      }
      content((W / 2, W + 0.08), anchor: "south", lab(size: 8pt, fill: c.red)[100 V])
      content((W / 2, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[0 V])
      content((W / 2, -0.5), anchor: "north", lab(size: 8.5pt)[#name])
    })
    if k < 3 { content((ox + W + 0.31, W / 2), if k < 2 { text(size: 10pt, fill: c.sub)[→] } else { text(size: 10pt, fill: c.sub)[…] }) }
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：3つの並び（1 nC、間隔 1 cm）の、並びの線の先 10 cm と 1 m のポテンシャル
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (x1, x2, x3, x4) = (0, 3.7, 6.7, 10.0)
  let rowh = 1.08
  let top = 3 * rowh
  for (x, t) in ((x1, [電荷の並び]), (x2, [10 cm 先]), (x3, [1 m 先]), (x4, [距離が10倍になると])) {
    content((x, top + 0.02), anchor: "south", lab(size: 8.5pt, fill: c.sub)[#t])
  }
  for i in range(4) { line((-1.6, i * rowh - 0.05), (11.7, i * rowh - 0.05), stroke: (paint: c.line, thickness: 0.6pt)) }
  let g = 0.55
  for (i, qs, a, b, r) in (
    (2, ((0, 1, 0.15),), [90 V], [9.0 V], [ちょうど 1/10]),
    (1, ((-g / 2, -1, 0.15), (g / 2, 1, 0.15)), [10 V], [0.091 V], [約 1/100]),
    (0, ((-g, 1, 0.15), (0, -1, 0.21), (g, 1, 0.15)), [1.8 V], [0.0018 V], [約 1/1000]),
  ) {
    let y = (i + 0.5) * rowh - 0.05
    for (x, s, rr) in qs {
      charge((x, y + 0.13), s, r: rr)
      content((x, y - 0.1), anchor: "north", lab(size: 8pt, fill: if s > 0 { c.red } else { c.blue })[#if s > 0 [$+1$] else if rr > 0.2 [$-2$] else [$-1$]])
    }
    content((x2, y), lab(size: 9.5pt)[#a])
    content((x3, y), lab(size: 9.5pt)[#b])
    content((x4, y), text(size: 9.5pt, weight: "bold", fill: c.purple)[#r])
  }
})

// 図5.2：一様な電場 ＋ 中心の双極子の電場 ＝ 導体球のまわりの電場。どれも式から流線をたどる
#let fig52 = cetz.canvas(length: 1.22cm, {
  import cetz.draw: *
  let R = 0.6
  let (bx, by) = (1.5, 1.3)
  let ys = (-1.08, -0.81, -0.54, -0.27, 0.0, 0.27, 0.54, 0.81, 1.08)
  let dash-ball() = circle((0, 0), radius: R, fill: none, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  // 一様な電場
  for y in ys { fline(((-bx, y), (-0.8, y), (-0.1, y), (0.0, y), (0.1, y), (0.8, y), (bx, y)), at: 0.5) }
  dash-ball()
  content((bx + 0.33, 0), text(size: 13pt, fill: c.sub)[$+$])
  // 双極子（球の外だけ）。双極子の流線は r = L sin²θ
  group({
    translate((3.66, 0))
    for L in (0.72, 0.95, 1.35, 2.2, 5.0) {
      for u in (1, -1) {
        let t0 = calc.asin(calc.sqrt(R / L))
        let run = ()
        let runs = ()
        for i in range(81) {
          let t = t0 + (180deg - 2 * t0) * i / 80
          let r = L * calc.pow(calc.sin(t), 2)
          let p = (r * calc.cos(t), u * r * calc.sin(t))
          if calc.abs(p.at(0)) <= bx and calc.abs(p.at(1)) <= by { run.push(p) } else { if run.len() > 1 { runs.push(run) }; run = () }
        }
        if run.len() > 1 { runs.push(run) }
        for q in runs { fline(q, at: 0.5) }
      }
    }
    arr((R + 0.02, 0), (bx, 0), color: c.orange, w: 0.7pt, s: 0.4)
    arr((-bx, 0), (-R - 0.02, 0), color: c.orange, w: 0.7pt, s: 0.4)
    dash-ball()
    arr((-0.28, 0), (0.28, 0), color: c.purple, w: 2pt, s: 0.6)
    content((bx + 0.33, 0), text(size: 13pt, fill: c.sub)[$=$])
  })
  // 導体球
  group({
    translate((7.32, 0))
    let f = sphere-field(R)
    let inside(p) = p.at(0) * p.at(0) + p.at(1) * p.at(1) < (R + 0.005) * (R + 0.005)
    for y0 in (-1.12, -0.9, -0.68, -0.45, -0.2, 0.2, 0.45, 0.68, 0.9, 1.12) {
      let pts = trace-f(f, (-bx, y0), h: 0.015, n: 500, bx: bx + 0.01, by: by, stopf: inside)
      fline(pts, at: 0.3)
      if calc.abs(pts.last().at(0)) < bx {
        let pts2 = trace-f(f, (bx, y0), h: 0.015, n: 500, bx: bx + 0.01, by: by, stopf: inside, sgn: -1)
        fline(pts2.rev(), at: 0.7)
      }
    }
    circle((0, 0), radius: R, fill: metal, stroke: (paint: c.ink, thickness: 0.8pt))
    for a in (135deg, 160deg, 180deg, 200deg, 225deg) { sg((0.49 * calc.cos(a), 0.49 * calc.sin(a)), -1) }
    for a in (-45deg, -20deg, 0deg, 20deg, 45deg) { sg((0.49 * calc.cos(a), 0.49 * calc.sin(a)), 1) }
  })
  for (x, t, a, b) in (
    (0, [一様な電場], [右へ 100], [右へ 100]),
    (3.66, [中心の双極子], [右へ 200], [左へ 100]),
    (7.32, [金属球のまわり], [右へ 300], [0]),
  ) {
    content((x, by + 0.1), anchor: "south", lab(size: 8.5pt)[#t])
    content((x, -by - 0.22), anchor: "north", lab(size: 8.5pt, fill: c.orange)[#a])
    content((x, -by - 0.55), anchor: "north", lab(size: 8.5pt, fill: c.orange)[#b])
  }
  content((-bx - 0.1, -by - 0.22), anchor: "north-east", lab(size: 8pt)[左右の端])
  content((-bx - 0.1, -by - 0.55), anchor: "north-east", lab(size: 8pt)[上下の端])
  // 表面直外を拡大し、100 V/mを0.56とする共通の長さで比較する。
  for (x, a, name) in ((0.4, 0deg, [極]), (5.92, 90deg, [赤道])) {
    let y = -3.18
    let u = calc.cos(a)
    let v = calc.sin(a)
    let f = sphere-field(R)
    let (ex, ey) = f(R*u, R*v)
    let center = (x - u*1.4, y - v*1.4)
    let face(t) = (center.at(0) + 1.4*calc.cos(t), center.at(1) + 1.4*calc.sin(t))
    curve(face, a - 31deg, a + 31deg, stroke: c.ink + 0.9pt)
    for b in (-20deg, 20deg) {
      let (xx, yy) = face(a+b)
      line((xx, yy), (xx - 0.2*u, yy - 0.2*v), stroke: metal + 1.6pt)
    }
    if calc.abs(ex) > 0.001 { arr((x, y), (x + 0.56*ex, y + 0.56*ey), w: 1.65pt) }
    circle((x, y), radius: 0.06, fill: c.orange, stroke: none)
    content((x + 0.8, y - 0.98), lab[#name　#calc.round(100*ex) V/m])
  }
})

// 図2.3：導体の右面を拡大。電場は右を正とし、矢印1本は50 V/m。
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((-3.3,-1.22), (0,1.16), fill: metal, stroke: none)
  line((0,-1.22), (0,1.16), stroke: c.sub + 0.8pt)
  for y in (-0.9,-0.45,0,0.45,0.9) { sg((0.16,y), 1) }
  for s in (-1,1) {
    let x = 1.8 * s
    content((x,1.47), lab(if s < 0 { [内側] } else { [外側] }))
    arr((x - s*0.56,0.72), (x + s*0.56,0.72), color: c.green, w: 1.4pt)
    arr((x - 0.56,0), (x + 0.56,0), color: c.blue, w: 1.4pt)
    if s > 0 { arr((x - 1.12,-0.8), (x + 1.12,-0.8), w: 1.6pt) }
    else { content((x,-0.8), lab[0]) }
  }
  content((3.5,0.72), anchor: "west", lab(fill: c.green)[小片の電場　50 V/m])
  content((3.5,0), anchor: "west", lab(fill: c.blue)[ほかの電荷の電場　50 V/m])
  content((3.5,-0.8), anchor: "west", lab(fill: c.orange)[合計　外側は100 V/m])
})
