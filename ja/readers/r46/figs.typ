// 読み物 第46巻の図（CeTZ）
// 曲線と矢印はすべて式から描く。式と、図に書いた数は checks/check_r46.py で確かめる。
// 色の意味（章をまたいで変えない）：
//   緑＝回転（続けて回す道すじ、空間の回転）　橙＝裏返し（軸と、裏が上になった板）
//   青＝板・状態・準位・席　紫＝動かすと混ざり合う2つ組（と、見取り図のたどった道）
//   赤＝注目するところ（順番の食いちがい、言えないことの「？」、空いた席）　灰＝比べるための線
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee
#import "/template/common/figs.typ": arr, curve, lab

#let bl(body, col: c.ink, size: 9.5pt) = text(size: size, weight: "bold", fill: col, body)
#let two(a, b, size: 8.5pt, col: c.ink, al: center) = box(align(al, { set par(leading: 0.5em, first-line-indent: 0em, justify: false); lab(size: size, fill: col)[#a \ #b] }))

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 0.925cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let hh = 0.62
  let yb = -2.75
  // 道（太い線）は、箱と矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((3.7, 0), (5.5, 0), stroke: rt)
    line((9.9, 0), (11.8, 0), stroke: rt)
    line((13.6, -hh), (13.6, yb + 0.85), stroke: rt)
    line((1.85, yb + hh), (1.85, -hh), stroke: rt)
  }
  let node(x0, x1, y, t1, t2, col, fc, h: hh) = {
    rect((x0, y - h), (x1, y + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(((x0 + x1) / 2, y + 0.22), bl(t1, col: col))
    content(((x0 + x1) / 2, y - 0.25), lab(size: 8.5pt)[#t2])
  }
  node(0, 3.7, 0, [変わらない動かし方], [群：かけ算の表], c.green, c.green-l)
  node(5.5, 9.9, 0, [行列の組：表現], [分けられない組 ＝ 既約表現], c.blue, c.blue-l)
  node(11.8, 15.4, 0, [1つの数：指標], [行列の対角の和], c.blue, c.blue-l)
  node(0, 3.7, yb, [無限にある回転], [スピンも、同じ規則], c.green, c.green-l)
  // 矢印
  line((3.78, 0), (5.42, 0), stroke: st, mark: mk)
  content((4.6, 0.12), anchor: "south", two([行列で], [まねる]))
  line((9.98, 0), (11.72, 0), stroke: st, mark: mk)
  content((10.85, 0.12), anchor: "south", two([対角の], [和をとる]))
  line((1.85, yb + hh + 0.06), (1.85, -hh - 0.06), stroke: st, mark: mk)
  content((2.1, yb / 2), anchor: "west", two([小さな回転3つに縮める], [（リー代数）], al: left))
  line((13.6, -hh - 0.06), (13.6, yb + 0.91), stroke: st, mark: mk)
  content((13.35, (yb + 0.23) / 2), anchor: "east", lab[平均して数える])
  // 答えの箱
  rect((9.5, yb - 0.85), (15.4, yb + 0.85), radius: 0.12, fill: c.purple-l, stroke: (paint: c.purple, thickness: 1.2pt))
  content((12.45, yb + 0.52), bl([言えること], col: c.purple))
  content((12.45, yb + 0.04), lab(size: 8.5pt)[いくつに分かれるか・どれが0か・比])
  content((12.45, yb - 0.46), lab(size: 8.5pt, fill: c.sub)[原子の準位と光、粒子の席])
  rect((5.5, yb - 0.85), (8.9, yb + 0.85), radius: 0.12, fill: white, stroke: (paint: c.red, thickness: 1pt, dash: "dashed"))
  content((7.2, yb + 0.52), bl([言えないこと], col: c.red))
  content((7.2, yb + 0.04), lab(size: 8.5pt)[全体の大きさ])
  content((7.2, yb - 0.46), lab(size: 8.5pt)[準位の順番と間隔])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((0, hh), 1)
    tag((4.6, -0.32), 2)
    tag((10.85, -0.32), 3)
    tag((1.5, yb / 2), 4)
    tag((14.5, yb + 0.85), 5)
    tag((15.0, yb + 0.85), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 机に固定した場所 1、2、3 は、90°、210°、330° の向き
#let dirs = (90deg, 210deg, 330deg)
#let tp(cx, cy, k, f) = (cx + f * calc.cos(dirs.at(k)), cy + f * calc.sin(dirs.at(k)))
// 板。labs は、場所1、2、3にある角の名前。back: true なら、裏が上
#let board(cx, cy, R, labs, back: false, nums: false, size: 9pt) = {
  import cetz.draw: *
  line(tp(cx, cy, 0, R), tp(cx, cy, 1, R), tp(cx, cy, 2, R), close: true, fill: if back { c.orange-l } else { c.blue-l }, stroke: (paint: if back { c.orange } else { c.blue }, thickness: 0.9pt))
  for k in range(3) {
    content(tp(cx, cy, k, 0.55 * R), bl(labs.at(k), size: size))
    if nums { content(tp(cx, cy, k, R + 0.25), lab(size: 8pt, fill: c.sub)[#(k + 1)]) }
  }
}
// 6つの動きのあとの角の並び（場所1、2、3の順）
#let after = (e: ("a", "b", "c"), r: ("c", "a", "b"), r2: ("b", "c", "a"), s1: ("a", "c", "b"), s2: ("c", "b", "a"), s3: ("b", "a", "c"))

// 図1.1：左は板と動かし方、右は6つの動きのあとの角の場所
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.4
  for k in range(3) {
    line(tp(0, 0, k, 1.12 * R), tp(0, 0, k, -0.92 * R), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
    content(tp(0, 0, k, -1.1 * R), lab(size: 9pt, fill: c.orange)[$s_#(k + 1)$])
  }
  line(tp(0, 0, 0, R), tp(0, 0, 1, R), tp(0, 0, 2, R), close: true, fill: c.blue-l.transparentize(35%), stroke: 1pt + c.blue)
  for k in range(3) {
    let p = tp(0, 0, k, 0.62 * R)
    content((p.at(0) + if k == 0 { 0.2 } else { 0 }, p.at(1) + if k == 0 { 0 } else { 0.18 }), bl(after.e.at(k), size: 10pt))
    content(tp(0, 0, k, 1.3 * R), lab(size: 9pt)[#(k + 1)])
  }
  arc((2.1 * calc.cos(100deg), 2.1 * calc.sin(100deg)), start: 100deg, stop: 195deg, radius: 2.1, stroke: 1pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((2.25 * calc.cos(148deg), 2.25 * calc.sin(148deg)), anchor: "south-east", two([$r$], [（$120 degree$）], col: c.green))
  // 右：6つの動きのあと
  let x0 = 4.6
  let dx = 2.75
  let items = (
    (0, 1, after.e, false, $e$, [何もしない]), (1, 1, after.r, false, $r$, [120° 回す]), (2, 1, after.r2, false, $r^2$, [240° 回す]),
    (0, 0, after.s1, true, $s_1$, [裏返す]), (1, 0, after.s2, true, $s_2$, [裏返す]), (2, 0, after.s3, true, $s_3$, [裏返す]),
  )
  for (i, j, labs, back, name, what) in items {
    let cx = x0 + i * dx
    let cy = j * 2.15 - 0.85
    board(cx, cy, 0.68, labs, back: back)
    content((cx + 0.62, cy + 0.42), anchor: "west", lab(size: 9.5pt, fill: if back { c.orange } else { c.green }, name))
    content((cx, cy - 0.46), anchor: "north", lab(size: 8pt, fill: c.sub, what))
  }
})

// 図1.2：続ける順番で結果が変わる
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.72
  let go(x1, x2, y, t, col) = {
    line((x1, y), (x2, y), stroke: 1pt + col, mark: (end: "stealth", fill: col, scale: 0.5))
    content(((x1 + x2) / 2, y + 0.12), anchor: "south", lab(size: 8.5pt, fill: col, t))
  }
  for (y, mid, end, b1, t1, c1, t2, c2, res) in (
    (2.1, after.s1, after.s3, true, [裏返す $s_1$], c.orange, [回す $r$], c.green, [$r s_1$：$s_3$ と同じ]),
    (0, after.r, after.s2, false, [回す $r$], c.green, [裏返す $s_1$], c.orange, [$s_1 r$：$s_2$ と同じ]),
  ) {
    board(0, y, R, after.e, nums: true)
    go(1.1, 2.9, y, t1, c1)
    board(4.0, y, R, mid, back: b1)
    go(5.1, 6.9, y, t2, c2)
    board(8.0, y, R, end, back: true)
    content((9.1, y), anchor: "west", lab(size: 9.5pt, res))
  }
})

// 図1.3：かけ算の表（行：あとにする動き、列：先にする動き）。右は種類だけを見たもの
#let names = ("e", "r", "r2", "s1", "s2", "s3")
#let nm = (e: $e$, r: $r$, r2: $r^2$, s1: $s_1$, s2: $s_2$, s3: $s_3$)
#let mult = (
  e: ("e", "r", "r2", "s1", "s2", "s3"),
  r: ("r", "r2", "e", "s3", "s1", "s2"),
  r2: ("r2", "e", "r", "s2", "s3", "s1"),
  s1: ("s1", "s2", "s3", "e", "r", "r2"),
  s2: ("s2", "s3", "s1", "r2", "e", "r"),
  s3: ("s3", "s1", "s2", "r", "r2", "e"),
)
#let isflip(n) = n.starts-with("s")
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (0.84, 0.56)
  let y0 = 6 * h
  content((3 * w, y0 + 0.78), anchor: "south", lab(size: 8.5pt, fill: c.sub)[先にする動き])
  content((-1.0, y0 / 2), anchor: "east", two([あとに], [する動き], col: c.sub))
  for (i, n) in names.enumerate() {
    let col = if isflip(n) { c.orange } else { c.green }
    content(((i + 0.5) * w, y0 + 0.38), text(size: 10pt, fill: col, nm.at(n)))
    content((-0.45, y0 - (i + 0.5) * h), text(size: 10pt, fill: col, nm.at(n)))
  }
  for (i, a) in names.enumerate() {
    for (j, p) in mult.at(a).enumerate() {
      let f = isflip(p)
      rect((j * w, y0 - (i + 1) * h), ((j + 1) * w, y0 - i * h), fill: if f { c.orange-l } else { c.green-l }, stroke: 0.5pt + c.line)
      content(((j + 0.5) * w, y0 - (i + 0.5) * h), text(size: 10pt, fill: if f { c.orange } else { c.green }, nm.at(p)))
    }
  }
  line((3 * w, 0), (3 * w, y0), stroke: 1.2pt + c.sub)
  line((0, 3 * h), (6 * w, 3 * h), stroke: 1.2pt + c.sub)
  rect((0, 0), (6 * w, y0), stroke: 0.9pt + c.sub)
  // 回転の積と、同じ3列にある剰余類
  rect((0, 3 * h), (3 * w, y0), stroke: 1.65pt + c.green)
  rect((0.045, 2 * h + 0.04), (3 * w - 0.045, 3 * h - 0.075), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  // 右：種類だけの表
  let x0 = 8.6
  let (W, H) = (1.7, 0.95)
  let yt = 2.55
  for (i, t) in ((0, [回転]), (1, [裏返し])) {
    let col = if i == 0 { c.green } else { c.orange }
    content((x0 + (i + 0.5) * W, yt + 0.14), anchor: "south", lab(size: 9pt, fill: col, t))
    content((x0 - 0.12, yt - (i + 0.5) * H), anchor: "east", lab(size: 9pt, fill: col, t))
    for j in (0, 1) {
      let f = i != j
      rect((x0 + j * W, yt - (i + 1) * H), (x0 + (j + 1) * W, yt - i * H), fill: if f { c.orange-l } else { c.green-l }, stroke: 0.8pt + c.sub)
      content((x0 + (j + 0.5) * W, yt - (i + 0.5) * H), bl(if f { [裏返し] } else { [回転] }, col: if f { c.orange } else { c.green }, size: 9pt))
    }
  }
})

// ── 第2章 ─────────────────────────────────────────────
// 3つの原子と、それぞれの係数。青＝正、白＝負、灰＝0
#let trio(cx, cy, R, w, rad: 0.24) = {
  import cetz.draw: *
  line(tp(cx, cy, 0, R), tp(cx, cy, 1, R), tp(cx, cy, 2, R), close: true, stroke: 0.7pt + c.line)
  for k in range(3) {
    let a = w.at(k)
    circle(tp(cx, cy, k, R), radius: rad, fill: if a > 0 { c.blue } else if a < 0 { white } else { c.gray-l }, stroke: (paint: if a == 0 { c.sub } else { c.blue }, thickness: 0.9pt))
    content(tp(cx, cy, k, R), text(size: 8.5pt, weight: "bold", fill: if a > 0 { white } else if a < 0 { c.blue } else { c.sub }, if a < 0 { $-#calc.abs(a)$ } else { $#a$ }))
  }
}
// 図2.1：準位 −2t（1つ）と t（2つ）。縦の位置は t を 0.95 cm として描く
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.95
  // 左：原子の並び
  let (ax, ay) = (0, -0.35)
  line(tp(ax, ay, 0, 1.0), tp(ax, ay, 1, 1.0), tp(ax, ay, 2, 1.0), close: true, stroke: 0.9pt + c.sub)
  for k in range(3) {
    circle(tp(ax, ay, k, 1.0), radius: 0.27, fill: c.gray-l, stroke: 0.9pt + c.ink)
    content(tp(ax, ay, k, 1.0), lab(size: 8.5pt)[#(k + 1)])
  }
  content((ax, ay - 1.0), anchor: "north", lab(size: 8.5pt, fill: c.sub)[3つの原子])
  // 縦軸
  let x0 = 3.0
  line((x0, -2 * u - 0.35), (x0, u + 1.0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((x0, u + 1.08), anchor: "south", lab(size: 8.5pt, fill: c.sub)[エネルギー])
  for (e, t) in ((-2, $-2 t$), (0, $0$), (1, $t$)) {
    line((x0 - 0.07, e * u), (x0 + 0.07, e * u), stroke: 0.6pt + c.sub)
    content((x0 - 0.16, e * u), anchor: "east", lab(size: 9pt, t))
  }
  line((3.7, -2 * u), (5.5, -2 * u), stroke: 1.6pt + c.blue)
  trio(6.75, -2 * u + 0.15, 0.62, (1, 1, 1))
  content((7.9, -2 * u), anchor: "west", lab(size: 8.5pt)[1つだけ])
  line((3.7, u), (5.5, u), stroke: 1.6pt + c.purple)
  line((8.6, u), (10.4, u), stroke: 1.6pt + c.purple)
  trio(6.75, u + 0.05, 0.62, (0, -1, 1))
  trio(11.65, u + 0.05, 0.62, (2, -1, -1))
  content((7.05, u - 1.0), anchor: "west", lab(size: 8.5pt, fill: c.purple)[見た目は違うのに、同じ高さ])
})

// 図2.2：(0,−1,1) を r で回していく。下は、対応する平面の矢印（0°、120°、240°）。右は3本をつないだもの
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 3.1
  let ys = (2.1, 0)
  let states = ((0, -1, 1), (1, 0, -1), (-1, 1, 0))
  let L = 0.85
  for i in range(3) {
    let X = i * dx
    trio(X, ys.at(0), 0.66, states.at(i))
    circle((X, ys.at(1)), radius: L, stroke: (paint: c.line, thickness: 0.6pt))
    let a = i * 120deg
    arr((X, ys.at(1)), (X + L * calc.cos(a), ys.at(1) + L * calc.sin(a)), color: c.purple, w: 1.6pt, s: 0.6)
    if i < 2 {
      for y in ys {
        line((X + 1.1, y), (X + dx - 1.1, y), stroke: 1pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.5))
      }
      content((X + dx / 2, ys.at(0) + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.green)[$r$])
      content((X + dx / 2, ys.at(1) + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.green)[120°])
    }
  }
  // 右：足すと0
  let ox = 8.75
  line((8.0, -0.95), (8.0, 3.0), stroke: (paint: c.line, thickness: 0.6pt))
  content((10.35, 2.1), two([場所ごとに足すと、], [どこも 0]))
  let q = ((ox + 0.75, -0.75),)
  for i in range(3) {
    let a = i * 120deg
    let p = q.last()
    q.push((p.at(0) + 1.5 * calc.cos(a), p.at(1) + 1.5 * calc.sin(a)))
    arr(p, q.last(), color: c.purple, w: 1.6pt, s: 0.6)
  }
  content((ox + 2.5, 0.2), anchor: "west", two([つなぐと、], [出発点に戻る], al: left))
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：動かない原子の数。とどまる原子だけを青にする
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.95
  let dx = 4.6
  for (i, stay, t, col, n) in ((0, (1, 1, 1), [何もしない $e$], c.sub, 3), (1, (0, 0, 0), [回す $r$], c.green, 0), (2, (1, 0, 0), [裏返す $s_1$], c.orange, 1)) {
    let X = i * dx
    line(tp(X, 0, 0, R), tp(X, 0, 1, R), tp(X, 0, 2, R), close: true, stroke: 0.7pt + c.line)
    if i == 2 { line((X, 1.45), (X, -0.8), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed")) }
    for k in range(3) {
      let s = stay.at(k) == 1
      circle(tp(X, 0, k, R), radius: 0.24, fill: if s { c.blue } else { white }, stroke: (paint: if s { c.blue } else { c.sub }, thickness: 0.9pt))
      content(tp(X, 0, k, R), text(size: 8.5pt, weight: "bold", fill: if s { white } else { c.sub }, str(k + 1)))
    }
    if i == 1 {
      for k in range(3) {
        let a = dirs.at(k) + 22deg
        arc((X + 1.3 * calc.cos(a), 1.3 * calc.sin(a)), start: a, stop: a + 76deg, radius: 1.3, stroke: 1pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.45))
      }
    }
    if i == 2 {
      line((X - 0.5, -0.47), (X + 0.5, -0.47), stroke: 1pt + c.orange, mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.45))
    }
    content((X, 1.55), anchor: "south", lab(size: 9pt, fill: if i == 0 { c.ink } else { col }, t))
    content((X, -1.35), anchor: "north", [#lab(size: 8.5pt)[動かない原子]#h(5pt)#bl(str(n), col: c.blue, size: 13pt)])
  }
})

// 図3.2：部品の指標（Γ1、Γ2、Γ3）と、3つの原子の指標を、6つの動きについて棒で描く
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.3
  let (x0, dx) = (3.9, 1.05)
  let rows = (
    (0, [3つの原子], c.ink, (3, 0, 0, 1, 1, 1), none),
    (-1.45, [$Gamma_1$：1つ（変わらない）], c.blue, (1, 1, 1, 1, 1, 1), 1),
    (-2.55, [$Gamma_2$：1つ（裏返すと逆）], c.sub, (1, 1, 1, -1, -1, -1), 0),
    (-3.8, [$Gamma_3$：2つ組], c.purple, (2, -1, -1, 0, 0, 0), 1),
  )
  for (i, n) in names.enumerate() {
    content((x0 + i * dx, 1.55), text(size: 10pt, fill: if isflip(n) { c.orange } else { c.green }, nm.at(n)))
  }
  content((x0 + 6 * dx + 0.55, 1.55), lab(size: 8.5pt)[かけて平均])
  for (y, name, col, vals, m) in rows {
    line((x0 - 0.5, y), (x0 + 5 * dx + 0.5, y), stroke: 0.6pt + c.sub)
    content((x0 - 0.7, y), anchor: "east", lab(size: 9pt, fill: col, name))
    for (i, v) in vals.enumerate() {
      let X = x0 + i * dx
      if v != 0 { rect((X - 0.22, y), (X + 0.22, y + v * u), fill: col.lighten(35%), stroke: 0.6pt + col) }
      let below = v < 0
      content((X, y + v * u + if below { -0.06 } else { 0.06 }), anchor: if below { "north" } else { "south" }, lab(size: 8.5pt)[$#v$])
    }
    if m != none { content((x0 + 6 * dx + 0.55, y), bl(str(m), col: col, size: 13pt)) }
  }
  line((x0 - 3.7, -0.62), (x0 + 6 * dx + 1.35, -0.62), stroke: (paint: c.line, thickness: 0.6pt))
})

// 図3.3：三角形の分子の、面の中の動き。平行移動（2つ組）・回転・広がる振動・2つ組の振動
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.72
  let mol(cx, col, d) = {
    line(tp(cx, 0, 0, R), tp(cx, 0, 1, R), tp(cx, 0, 2, R), close: true, stroke: 0.6pt + c.line)
    for k in range(3) {
      let p = tp(cx, 0, k, R)
      circle(p, radius: 0.09, fill: c.ink, stroke: none)
      let v = d.at(k)
      line(p, (p.at(0) + 0.52 * v.at(0), p.at(1) + 0.52 * v.at(1)), stroke: 1.3pt + col, mark: (end: "stealth", fill: col, scale: 0.45))
    }
  }
  let pol(a) = (calc.cos(a), calc.sin(a))
  mol(0, c.sub, ((1, 0), (1, 0), (1, 0)))
  mol(3.0, c.sub, dirs.map(a => pol(a + 90deg)))
  mol(6.3, c.blue, dirs.map(a => pol(a)))
  mol(9.6, c.purple, dirs.map(a => pol(-a)))
  mol(12.3, c.purple, dirs.map(a => pol(90deg - a)))
  content((0, -1.05), anchor: "north", two([平行移動（横）], [$Gamma_3$ の片方], col: c.sub))
  content((3.0, -1.05), anchor: "north", two([全体の回転], [$Gamma_2$], col: c.sub))
  content((6.3, -1.05), anchor: "north", two([広がる振動], [$Gamma_1$], col: c.blue))
  content((10.95, -1.05), anchor: "north", two([2つ組の振動（同じ振動数）], [$Gamma_3$], col: c.purple))
  line((4.65, -1.9), (4.65, 1.35), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：90° を N 回に分けて、v → v + εGv と進んだ道すじ（ε = 90°/N をラジアンで）。N = 3、10 と、円（細かくした行き先）
#let spiral(N) = {
  let eps = calc.pi / 2 / N
  let p = (1.0, 0.0)
  let out = (p,)
  for i in range(N) {
    p = (p.at(0) - eps * p.at(1), p.at(1) + eps * p.at(0))
    out.push(p)
  }
  out
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.3
  let P(p) = (p.at(0) * S, p.at(1) * S)
  line((-0.2, 0), (S + 0.7, 0), stroke: 0.5pt + c.sub)
  line((0, -0.2), (0, 1.5 * S), stroke: 0.5pt + c.sub)
  arr((0, 0), (S, 0), color: c.blue, w: 1.5pt)
  content((S / 2, -0.12), anchor: "north", lab(size: 8.5pt, fill: c.blue)[はじめの矢印（長さ 1）])
  curve(t => (S * calc.cos(t), S * calc.sin(t)), 0, calc.pi / 2, stroke: 1.8pt + c.green)
  for (N, st) in ((3, (paint: c.ink, thickness: 0.9pt, dash: "dashed")), (10, (paint: c.ink, thickness: 0.9pt))) {
    let pts = spiral(N)
    line(..pts.map(P), stroke: st)
    for p in pts.slice(1) { circle(P(p), radius: 0.045, fill: c.ink, stroke: none) }
  }
  // はじめの1歩（直角の向き）
  arr((S, 0), (S, S * calc.pi / 6), color: c.red, w: 1.4pt)
  content((S + 0.12, S * calc.pi / 12), anchor: "west", two([はじめの1歩は、], [矢印と直角], col: c.red, al: left))
  let e3 = P(spiral(3).last())
  let e10 = P(spiral(10).last())
  line((e3.at(0) - 0.1, e3.at(1)), (-0.5, e3.at(1)), stroke: 0.4pt + c.sub)
  content((-0.55, e3.at(1)), anchor: "east", lab(size: 8.5pt)[3回に分ける：長さ 1.44])
  line((-0.08, e10.at(1)), (-0.5, e10.at(1) + 0.1), stroke: 0.4pt + c.sub)
  content((-0.55, e10.at(1) + 0.1), anchor: "east", lab(size: 8.5pt)[10回に分ける：長さ 1.13])
  line((-0.08, S), (-0.5, S - 0.12), stroke: 0.4pt + c.green)
  content((-0.55, S - 0.12), anchor: "east", lab(size: 8.5pt, fill: c.green)[限りなく細かくする：90° の回転])
})

// 図4.2：長さ 1 m の棒の先を、正面（x 軸の先）から見る。先に y 軸、あとに x 軸のまわりに 10° ずつ（A）と、逆の順（B）
// A の行き先 (y, z) = (sin²10°, −sin10° cos10°) = (3.0, −17.1) cm、B の行き先 (0, −sin10°) = (0, −17.4) cm
#let tipA = (100 * calc.pow(calc.sin(10deg), 2), -100 * calc.sin(10deg) * calc.cos(10deg))
#let tipB = (0.0, -100 * calc.sin(10deg))
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：棒と3つの軸（x は手前、y は右、z は上）
  let O = (0, 0)
  let ax = (paint: c.sub, thickness: 0.7pt)
  let am = (end: "stealth", fill: c.sub, scale: 0.45)
  line(O, (2.0, 0), stroke: ax, mark: am)
  content((2.08, 0), anchor: "west", lab(size: 9pt, fill: c.sub)[$y$])
  line(O, (0, 1.8), stroke: ax, mark: am)
  content((0, 1.88), anchor: "south", lab(size: 9pt, fill: c.sub)[$z$])
  line(O, (-1.55, -1.15), stroke: ax, mark: am)
  content((-1.6, -1.2), anchor: "north-east", lab(size: 9pt, fill: c.sub)[$x$（手前）])
  line(O, (-1.2, -0.89), stroke: (paint: c.blue, thickness: 3pt, cap: "round"))
  circle((-1.2, -0.89), radius: 0.09, fill: c.blue, stroke: none)
  content((-1.3, -0.62), anchor: "east", lab(size: 8.5pt, fill: c.blue)[1 m の棒])
  // 右：正面から見た棒の先。1 cm を 0.17 cm で描く
  let k = 0.17
  let T(p, ox) = (ox + p.at(0) * k, 1.5 + p.at(1) * k)
  for (ox, name) in ((5.3, [$y$ 軸のまわりが先]), (9.6, [$x$ 軸のまわりが先])) {
    line((ox - 0.9, 1.5), (ox + 1.7, 1.5), stroke: (paint: c.line, thickness: 0.7pt))
    line((ox, 1.95), (ox, -2.0), stroke: (paint: c.line, thickness: 0.7pt))
    content((ox + 0.2, 2.1), anchor: "south", bl(name, size: 9pt))
    circle(T((0, 0), ox), radius: 0.09, fill: c.blue, stroke: none)
    line(T((0, 0), ox), T((0, tipB.at(1) + 0.4), ox), stroke: 1.4pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.55))
    content((ox - 0.12, 0.1), anchor: "east", two([17 cm], [下がる], col: c.green, al: right))
  }
  // A：x 軸のまわりに 10° 回す弧（中心は x 軸、半径 100 sin10°）
  let rr = -tipB.at(1)
  curve(t => T((rr * calc.sin(t * 1deg), -rr * calc.cos(t * 1deg)), 5.3), 0, 10, n: 12, stroke: 1.8pt + c.red)
  circle(T(tipA, 5.3), radius: 0.09, fill: c.blue, stroke: none)
  content((T(tipA, 5.3).at(0) + 0.18, T(tipA, 5.3).at(1)), anchor: "west", two([右へ], [3 cm 振れる], col: c.red, al: left))
  // B
  circle(T(tipB, 9.6), radius: 0.09, fill: c.blue, stroke: none)
  content((T(tipB, 9.6).at(0) + 0.2, T(tipB, 9.6).at(1)), anchor: "west", two([横には], [振れない], al: left))
  content((9.6 + 0.2, 1.42), anchor: "north-west", two([1回目では], [動かない], al: left))
})

// 図4.3：スピンの回し方（左、720° で1周）と、空間の回転（右、360° で1周）。1つの回転に、2つの回し方が対応する
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (r1, r2, cx) = (1.45, 0.95, 6.4)
  circle((0, 0), radius: r1, stroke: 1.4pt + c.blue)
  circle((cx, 0), radius: r2, stroke: 1.4pt + c.green)
  content((0, r1 + 0.25), anchor: "south", bl([スピンの回し方 SU(2)：720° で1周], col: c.blue, size: 9pt))
  content((cx, r1 + 0.25), anchor: "south", bl([空間の回転 SO(3)：360° で1周], col: c.green, size: 9pt))
  // 点：SU(2) は右が 0°、左が 360°、上が 180°、下が 540°。SO(3) は左が 0°（＝360°）、右が 180°
  circle((r1, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((r1 - 0.17, 0), anchor: "east", lab(size: 9pt)[$U = I$])
  circle((-r1, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((-r1 + 0.17, 0), anchor: "west", lab(size: 9pt)[$-I$])
  content((-r1 - 0.15, 0), anchor: "east", lab(size: 8.5pt, fill: c.sub)[360°])
  content((0, r1 - 0.15), anchor: "north", lab(size: 8.5pt, fill: c.sub)[180°])
  content((0, -r1 + 0.15), anchor: "south", lab(size: 8.5pt, fill: c.sub)[540°])
  circle((cx - r2, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((cx - r2 + 0.17, 0), anchor: "west", lab(size: 8.5pt)[回さない])
  content((cx + r2 + 0.14, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[180°])
  let sa = (paint: c.sub, thickness: 1pt)
  let sm = (end: "stealth", fill: c.sub, scale: 0.5)
  line((r1 + 0.16, 0), (cx - r2 - 0.16, 0), stroke: sa, mark: sm)
  bezier((-r1 + 0.02, -0.16), (cx - r2 - 0.1, -0.16), (-1.9, -2.5), (3.4, -2.3), stroke: sa, mark: sm)
  content((0.4, -2.02), anchor: "north-west", lab(size: 8.5pt)[$I$ と $-I$ は、どちらも「回さない」に対応する])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：l = 2 の5つの重なりが、正三角形の対称性の場所で 1・2・2 に分かれる（順番と間隔は一例）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for i in range(5) { line((i * 0.5, 0), (i * 0.5 + 0.38, 0), stroke: 1.8pt + c.blue) }
  content((1.19, 0.2), anchor: "south", lab(size: 9pt)[5つの重なり（$l = 2$）])
  content((1.19, -1.2), anchor: "north", bl([まわりに何もない原子], size: 9pt))
  for (y, n, t) in ((0.95, 2, [2つ組]), (0.1, 1, [1つ]), (-0.8, 2, [2つ組])) {
    line((2.55, 0), (4.45, y), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    for i in range(n) { line((4.6 + i * 0.5, y), (4.98 + i * 0.5, y), stroke: 1.8pt + if n == 2 { c.purple } else { c.blue }) }
    content((5.75, y), anchor: "west", lab(size: 9pt, fill: if n == 2 { c.purple } else { c.blue }, t))
  }
  content((5.4, -1.2), anchor: "north", bl([正三角形のまん中], size: 9pt))
  // 言えないこと
  let xr = 7.55
  for (a, b) in ((0.95, 0.1), (0.1, -0.8)) {
    line((xr, a - 0.06), (xr, b + 0.06), stroke: 0.9pt + c.red, mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.4))
    content((xr + 0.18, (a + b) / 2), anchor: "west", bl([？], col: c.red, size: 10pt))
  }
  content((xr + 0.75, 0.08), anchor: "west", two([間隔も、上下の順番も、], [対称性だけでは言えない], col: c.red, al: left))
})

// 図5.2：下の j = 1/2、m = 1/2 から、上の j' = 3/2 への強さの比 3 : 2 : 1（太さが比に比例）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let xs = (0, 2.2, 4.4, 6.6)
  let yu = 2.5
  for (i, t) in (([$-3 \/ 2$]), ([$-1 \/ 2$]), ([$1 \/ 2$]), ([$3 \/ 2$])).enumerate() {
    line((xs.at(i) - 0.6, yu), (xs.at(i) + 0.6, yu), stroke: 1.8pt + c.blue)
    content((xs.at(i), yu + 0.12), anchor: "south", lab(size: 9pt, t))
  }
  for (i, t) in ((1, [$-1 \/ 2$]), (2, [$1 \/ 2$])) {
    line((xs.at(i) - 0.6, 0), (xs.at(i) + 0.6, 0), stroke: 1.8pt + c.blue)
    content((xs.at(i), -0.12), anchor: "north", lab(size: 9pt, t))
  }
  content((-0.85, yu), anchor: "east", lab(size: 9pt)[上の準位 $j' = 3 \/ 2$（数字は $m'$）])
  content((-0.85, 0), anchor: "east", lab(size: 9pt)[下の準位 $j = 1 \/ 2$（数字は $m$）])
  for (b, s, x0, dx) in ((3, 3, 4.65, 0.28), (2, 2, 4.4, 0.24), (1, 1, 4.15, -0.24)) {
    let x1 = xs.at(b)
    line((x0, 0.1), (x1, yu - 0.1), stroke: (paint: c.ink, thickness: 1.1pt * s), mark: (end: "stealth", fill: c.ink, scale: 0.4 + 0.1 * s))
    let t = 0.5
    content((x0 + t * (x1 - x0) + dx, 0.1 + t * (yu - 0.2)), anchor: if dx > 0 { "west" } else { "east" }, bl(str(s), col: c.ink, size: 12pt))
  }
})

// ── 第6章 ─────────────────────────────────────────────
// 席の平面：横が I₃、縦が Y（縦は √3/2 倍して描く）
#let seat(i3, y, s) = (i3 * s, y * s * calc.sqrt(3) / 2)
#let qs = ((0.5, 1 / 3), (-0.5, 1 / 3), (0, -2 / 3))
#let qn = ($u$, $d$, $s$)
#let an = ($overline(u)$, $overline(d)$, $overline(s)$)

// 図6.1：クォークの三角形、反クォークの逆三角形、角に逆三角形を置いた足し算
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.7
  let axes(ox, w, h) = {
    line((ox - w, 0), (ox + w, 0), stroke: (paint: c.line, thickness: 0.6pt), mark: (end: "stealth", fill: c.line, scale: 0.35))
    line((ox, -h), (ox, h), stroke: (paint: c.line, thickness: 0.6pt), mark: (end: "stealth", fill: c.line, scale: 0.35))
    content((ox + w + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$I_3$])
    content((ox, h + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$Y$])
  }
  // 左：クォーク
  axes(0, 1.55, 1.35)
  for (v, t) in ((-0.5, [$-1 \/ 2$]), (0.5, [$1 \/ 2$])) {
    let x = v * s
    line((x, -0.07), (x, 0.07), stroke: 0.8pt + c.sub)
    content((x, -0.15), anchor: "north", lab(fill: c.sub, t))
  }
  for (v, t) in ((1 / 3, [$1 \/ 3$]), (-2 / 3, [$-2 \/ 3$])) {
    let y = seat(0, v, s).at(1)
    line((-0.09, y), (0.09, y), stroke: 0.8pt + c.sub)
    content((-0.14, y + if v > 0 { 0.33 } else { -0.23 }), anchor: "east", lab(fill: c.sub, t))
  }
  line(..qs.map(q => seat(q.at(0), q.at(1), s)), close: true, stroke: 1.2pt + c.blue)
  for (k, (dx, dy, an1)) in ((0.12, 0.08, "south-west"), (-0.12, 0.08, "south-east"), (0.22, -0.09, "north-west")).enumerate() {
    let p = seat(..qs.at(k), s)
    circle(p, radius: 0.1, fill: c.blue, stroke: none)
    content((p.at(0) + dx, p.at(1) + dy), anchor: an1, text(size: 10pt, qn.at(k)))
  }
  content((0, -2.05), anchor: "north", bl([クォークの席], size: 9pt))
  content((2.2, 0), text(size: 15pt, weight: "bold", fill: c.sub, [＋]))
  // 中：反クォーク
  let o2 = 4.3
  axes(o2, 1.35, 1.35)
  line(..qs.map(q => { let p = seat(-q.at(0), -q.at(1), s); (o2 + p.at(0), p.at(1)) }), close: true, stroke: (paint: c.sub, thickness: 1.2pt, dash: "dashed"))
  for (k, (dx, dy, an1)) in ((-0.12, -0.08, "north-east"), (0.12, -0.08, "north-west"), (0.22, 0.1, "south-west")).enumerate() {
    let p = seat(-qs.at(k).at(0), -qs.at(k).at(1), s)
    circle((o2 + p.at(0), p.at(1)), radius: 0.1, fill: white, stroke: 1.2pt + c.sub)
    content((o2 + p.at(0) + dx, p.at(1) + dy), anchor: an1, text(size: 10pt, an.at(k)))
  }
  content((o2, -2.05), anchor: "north", bl([反クォークの席], size: 9pt))
  content((6.5, 0), text(size: 15pt, weight: "bold", fill: c.sub, [＝]))
  // 右：クォークの三角形の角に、逆三角形を1つずつ置く
  let o3 = 9.6
  line(..qs.map(q => { let p = seat(q.at(0), q.at(1), s); (o3 + p.at(0), p.at(1)) }), close: true, stroke: 1.2pt + c.blue.lighten(30%))
  for q in qs {
    line(..qs.map(a => { let p = seat(q.at(0) - a.at(0), q.at(1) - a.at(1), s); (o3 + p.at(0), p.at(1)) }), close: true, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  }
  let place = ((0, 2, 0.12, 0.08, "south-west"), (1, 2, -0.12, 0.08, "south-east"), (0, 1, 0.16, 0, "west"), (1, 0, -0.16, 0, "east"), (2, 1, 0.12, -0.08, "north-west"), (2, 0, -0.12, -0.08, "north-east"))
  for (a, b, dx, dy, an1) in place {
    let p = seat(qs.at(a).at(0) - qs.at(b).at(0), qs.at(a).at(1) - qs.at(b).at(1), s)
    circle((o3 + p.at(0), p.at(1)), radius: 0.1, fill: c.ink, stroke: none)
    content((o3 + p.at(0) + dx, p.at(1) + dy), anchor: an1, text(size: 10pt, [#qn.at(a)#h(1pt)#an.at(b)]))
  }
  for r in (0.1, 0.17, 0.24) { circle((o3, 0), radius: r, fill: if r == 0.1 { c.ink } else { none }, stroke: 0.8pt + c.ink) }
  content((o3, -2.05), anchor: "north", bl([足し算の席：6つと、まん中に3つ], size: 9pt))
})

// 図6.2：10の組の席と、段ごとの質量（MeV）。いちばん下の席だけが空いていた
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.75
  let P(i3, y) = { let p = seat(i3, y, s); (p.at(0), p.at(1) * 0.86) }
  line(P(-1.5, 1), P(1.5, 1), P(0, -2), close: true, stroke: 1pt + c.blue)
  let seats = ((-1.5, 1, "ddd"), (-0.5, 1, "udd"), (0.5, 1, "uud"), (1.5, 1, "uuu"), (-1, 0, "dds"), (0, 0, "uds"), (1, 0, "uus"), (-0.5, -1, "dss"), (0.5, -1, "uss"), (0, -2, "sss"))
  for (i3, y, t) in seats {
    let om = y == -2
    rect((P(i3, y).at(0) - 0.4, P(i3, y).at(1) - 0.23), (P(i3, y).at(0) + 0.4, P(i3, y).at(1) + 0.23), radius: 0.1, fill: if om { white } else { c.blue-l }, stroke: (paint: if om { c.red } else { c.blue }, thickness: 1pt, dash: if om { "dashed" } else { "solid" }))
    content(P(i3, y), text(size: 9pt, weight: "bold", fill: if om { c.red } else { c.blue }, t))
  }
  let xs = -3.55
  content((xs, P(0, 1).at(1) + 0.55), lab(size: 8.5pt, fill: c.sub)[s の数])
  let xm = 4.1
  content((xm + 0.65, P(0, 1).at(1) + 0.55), lab(size: 8.5pt, fill: c.sub)[質量（MeV）])
  for (y, n, m) in ((1, 0, "1232"), (0, 1, "1385"), (-1, 2, "1533"), (-2, 3, none)) {
    let Y = P(0, y).at(1)
    content((xs, Y), lab(size: 9.5pt)[#n])
    let x1 = (1.5 - n * 0.5) * s + 0.5
    line((x1, Y), (xm - 0.1, Y), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
    if m != none { content((xm, Y), anchor: "west", bl(m, col: c.blue, size: 10pt)) } else {
      content((xm, Y), anchor: "west", bl([約1680], col: c.red, size: 10pt))
      content((xm + 1.35, Y), anchor: "west", lab(size: 8.5pt)[（予想。見つかった値は 1672）])
    }
  }
  for (y, d, col) in ((0.5, [差 153], c.ink), (-0.5, [差 148], c.ink), (-1.5, [もう1段、約 150], c.red)) {
    let Y = P(0, y).at(1)
    line((xm + 0.4, Y + 0.38), (xm + 0.4, Y - 0.38), stroke: 0.9pt + col, mark: (end: "stealth", fill: col, scale: 0.4))
    content((xm + 0.6, Y), anchor: "west", lab(size: 8.5pt, fill: col, d))
  }
})
