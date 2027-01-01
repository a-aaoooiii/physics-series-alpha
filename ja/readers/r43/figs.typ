// 読み物 第43巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r43.py で確かめる。
// 色の意味は本編 第43巻と同じ：正確な値と、本当の波＝青の実線、近似＝橙の破線、
// 分かれた準位の上側＝橙の実線・下側＝青の実線、本当の値（測った値）の高さ＝緑の破線、磁場＝緑の矢印、台や壁＝橙のうすい色。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

#let axst = (paint: c.sub, thickness: 0.5pt)
#let axmk = (end: "stealth", fill: c.sub, scale: 0.4)
#let bl(body, col, bg: white, size: 8pt) = box(fill: bg, inset: 1.2pt, lab(size: size, fill: col, body))

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dy = 1.46
  let hh = 0.5
  let ys = (3 * dy, 2 * dy, dy, 0)
  let (x0, x1, x2, x3, x4, x5) = (0, 1.75, 5.35, 8.75, 9.75, 14.3)
  let rows = (
    ([近くに、解ける問題がある], [摂動論], [ずれを足す], [準位のずれと、分かれ方], [混ざる量が小さいあいだ]),
    ([波の形の、見当がつく], [変分法], [平均を、いちばん低く], [上からの押さえ], [上からだけ。下からは言えない]),
    ([波長が短い], [WKB近似], [坂道を走る波], [準位と、通りぬける割合], [折り返し点の近くは、別に解く]),
    ([条件が、ゆっくり変わる], [断熱定理], [番号が残る], [番号と、道の形で決まる位相], [変化が、十分ゆっくりなら]),
  )
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    for y in ys {
      line((x1, y), (x2, y), stroke: rt)
      line((x3, y), (x4, y), stroke: rt)
    }
    line((6.9, ys.at(0) - hh), (6.9, ys.at(1) + hh), stroke: rt)
    line((6.9, ys.at(2) - hh), (6.9, ys.at(3) + hh), stroke: rt)
  }
  // 出発点の大きな箱
  rect((x0, -hh), (x1, ys.at(0) + hh), radius: 0.12, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  content(((x0 + x1) / 2, ys.at(0) / 2), { set par(leading: 0.55em, first-line-indent: 0em); align(center, text(size: 9.5pt, weight: "bold")[正確には\ 解けない\ 問題]) })
  for (i, r) in rows.enumerate() {
    let y = ys.at(i)
    line((x1 + 0.06, y), (x2 - 0.07, y), stroke: st, mark: mk)
    content(((x1 + x2) / 2 - 0.03, y + 0.1), anchor: "south", lab(size: 8pt, r.at(0)))
    rect((x2, y - hh), (x3, y + hh), radius: 0.12, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
    content(((x2 + x3) / 2, y + 0.2), text(size: 9.5pt, weight: "bold", fill: c.orange, r.at(1)))
    content(((x2 + x3) / 2, y - 0.23), lab(size: 8.5pt, r.at(2)))
    line((x3 + 0.06, y), (x4 - 0.07, y), stroke: st, mark: mk)
    rect((x4, y - hh), (x5, y + hh), radius: 0.12, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
    content(((x4 + x5) / 2, y + 0.2), text(size: 9pt, weight: "bold", fill: c.blue, r.at(3)))
    content(((x4 + x5) / 2, y - 0.23), lab(size: 8pt, r.at(4)))
  }
  // 2本の細い線
  line((6.9, ys.at(0) - hh), (6.9, ys.at(1) + hh), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((7.1, (ys.at(0) + ys.at(1)) / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[もとの状態のまま平均する])
  line((6.9, ys.at(2) - hh), (6.9, ys.at(3) + hh), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((7.1, (ys.at(2) + ys.at(3)) / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[番号は、囲む面積])
  content(((x2 + x3) / 2, ys.at(0) + hh + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[近づき方])
  content(((x4 + x5) / 2, ys.at(0) + hh + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[わかることと、言える範囲])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((x2 - 0.05, ys.at(0) - hh - 0.05), 1)
    tag((x2 + 0.37, ys.at(0) - hh - 0.05), 2)
    tag((x2 + 0.79, ys.at(0) - hh - 0.05), 3)
    tag((x2 - 0.05, ys.at(1) - hh - 0.05), 4)
    tag((x2 - 0.05, ys.at(2) - hh - 0.05), 5)
    tag((x2 - 0.05, ys.at(3) - hh - 0.05), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：ばねを (1 + ε) 倍に強くしたときの、いちばん低い準位（もとの値を1とする）。正確な √(1+ε) と、1次の摂動 1 + ε/2（接線）
#let F11(e) = calc.sqrt(1 + e)
#let G11(e) = 1 + e / 2
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.3, 2.5)
  let y0 = 0.9
  let P(e, v) = (e * sx, (v - y0) * sy)
  line((-0.2, 0), (2.15 * sx, 0), stroke: axst, mark: axmk)
  line((0, -0.1), (0, (2.12 - y0) * sy), stroke: axst, mark: axmk)
  content((2.15 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[ばねを強くした割合])
  content((0, (2.12 - y0) * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[いちばん低い準位（もとの何倍か）])
  for (e, t) in ((0.21, [21%]), (1, [100%]), (2, [200%])) {
    line((e * sx, -0.06), (e * sx, 0.06), stroke: axst)
    content((e * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in ((1, [1]), (1.5, [1.5]), (2, [2])) {
    line((-0.06, (v - y0) * sy), (0.06, (v - y0) * sy), stroke: axst)
    content((-0.12, (v - y0) * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0.21 * sx, 0), P(0.21, F11(0.21)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(e => P(e, F11(e)), 0, 2, n: 100, stroke: 1.3pt + c.blue)
  line(P(0, 1), P(2, G11(2)), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  circle(P(0.21, F11(0.21)), radius: 0.07, fill: c.blue, stroke: none)
  content((0.21 * sx + 0.35, (1.02 - y0) * sy), anchor: "west", lab(size: 8pt)[ここでは、ほとんど重なる])
  line(P(2, F11(2)), P(2, G11(2)), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((2 * sx + 0.15, (G11(2) - y0) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[1次の摂動（接線）2.00])
  content((2 * sx + 0.15, (F11(2) - y0) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[正確な値 1.73])
})

// 図1.2：差が1の2つの準位（0 と 1）を、強さ v でつなぐ。正確な 1/2 ± √(1/4 + v²) と、2次の摂動 −v²、1 + v²
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (6.2, 1.2)
  let up(v) = 0.5 + calc.sqrt(0.25 + v * v)
  let dn(v) = 0.5 - calc.sqrt(0.25 + v * v)
  let yb = -1.0 * sy
  line((0, yb), (1.08 * sx, yb), stroke: axst, mark: axmk)
  line((0, yb), (0, 2.15 * sy), stroke: axst, mark: axmk)
  content((1.08 * sx + 0.08, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[つながりの強さ])
  content((0, 2.15 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  for v in (0.1, 0.5, 1) {
    line((v * sx, yb - 0.06), (v * sx, yb + 0.06), stroke: axst)
    content((v * sx, yb - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#v])
  }
  for e in (0, 1) {
    line((0, e * sy), (1 * sx, e * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
    content((-0.12, e * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#e])
  }
  curve(v => (v * sx, up(v) * sy), 0, 1, n: 80, stroke: 1.3pt + c.blue)
  curve(v => (v * sx, dn(v) * sy), 0, 1, n: 80, stroke: 1.3pt + c.blue)
  curve(v => (v * sx, (1 + v * v) * sy), 0, 1, n: 80, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  curve(v => (v * sx, -v * v * sy), 0, 0.97, n: 80, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for (a, b) in ((1, up(0.62)), (0, dn(0.62))) {
    let s = if b > a { 1 } else { -1 }
    arr((0.62 * sx, a * sy + s * 0.03), (0.62 * sx, b * sy - s * 0.03), color: c.ink, w: 0.9pt, s: 0.4)
  }
  content((1 * sx + 0.12, up(1) * sy - 0.12), anchor: "west", lab(size: 8pt, fill: c.blue)[正確な値])
  content((1 * sx + 0.12, 2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[2次の摂動])
  content((1 * sx + 0.12, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[つながりがないとき（点線）])
  content((1 * sx + 0.12, dn(1) * sy + 0.04), anchor: "west", lab(size: 8pt, fill: c.blue)[正確な値])
})

// ── 第2章 ─────────────────────────────────────────────
#let shade(v) = color.mix((c.blue, calc.min(v, 1) * 100%), (white, (1 - calc.min(v, 1)) * 100%))

// 図2.1：正方形の箱の左下 1/4 に台（橙の枠）。もとの2つの波 φ12、φ21 と、足した波・引いた波の濃さ（同じ目盛りで塗る。最大 1.19）。
// 台の上にいる割合は、1/4、1/4、1/4 ± 16/(9π²) = 0.43、0.07
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.35
  let n = 22
  let p1(x) = calc.sin(calc.pi * x)
  let p2(x) = calc.sin(2 * calc.pi * x)
  let fs = (
    (0.0, (x, y) => calc.pow(p1(x) * p2(y), 2), [もとの波（ア）], [0.25]),
    (3.05, (x, y) => calc.pow(p2(x) * p1(y), 2), [もとの波（イ）], [0.25]),
    (7.55, (x, y) => calc.pow(p1(x) * p2(y) + p2(x) * p1(y), 2) / 2, [足した波], [0.43]),
    (10.6, (x, y) => calc.pow(p1(x) * p2(y) - p2(x) * p1(y), 2) / 2, [引いた波], [0.07]),
  )
  for (ox, f, t, v) in fs {
    for i in range(n) {
      for j in range(n) {
        let q = f((i + 0.5) / n, (j + 0.5) / n) / 1.19
        rect((ox + i * S / n, j * S / n), (ox + (i + 1) * S / n, (j + 1) * S / n), fill: shade(q), stroke: none)
      }
    }
    rect((ox, 0), (ox + S, S), stroke: 0.7pt + c.ink)
    rect((ox, 0), (ox + S / 2, S / 2), stroke: 1.6pt + c.orange)
    content((ox + S / 2, S + 0.1), anchor: "south", lab(size: 8.5pt, t))
    content((ox + S / 2, -0.12), anchor: "north", text(size: 10.5pt, weight: "bold", fill: c.orange, v))
  }
  arr((5.65, S / 2), (7.3, S / 2), color: c.ink, w: 1pt)
  content((6.47, S / 2 + 0.12), anchor: "south", lab(size: 8pt)[足す・引く])
  content((6.47, -0.34), lab(size: 8pt, fill: c.orange)[台の上の割合])
})

// 図2.2：水素の1つ上の準位の雲（z 軸をふくむ断面、一辺 24a₀）。2s、2p（m = 0）、足した波、引いた波。
// 濃さは確率密度の平方根（それぞれの最大値でそろえる）。点は原子核
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 2.35
  let n = 30
  let R = 12.0
  let fs = (
    (0.0, (r, z) => calc.pow(1 - r / 2, 2) * calc.exp(-r), [丸い雲（2s）], none),
    (3.05, (r, z) => calc.pow(z / 2, 2) * calc.exp(-r), [8の字の雲（2p）], none),
    (7.35, (r, z) => calc.pow(1 - r / 2 + z / 2, 2) * calc.exp(-r) / 2, [足した雲], [エネルギーは下がる]),
    (10.4, (r, z) => calc.pow(1 - r / 2 - z / 2, 2) * calc.exp(-r) / 2, [引いた雲], [エネルギーは上がる]),
  )
  for (k, (ox, f, t, v)) in fs.enumerate() {
    let vals = ()
    for i in range(n) {
      for j in range(n) {
        let x = -R + (i + 0.5) * 2 * R / n
        let z = -R + (j + 0.5) * 2 * R / n
        vals.push(f(calc.sqrt(x * x + z * z), z))
      }
    }
    let vmax = calc.max(..vals)
    for i in range(n) {
      for j in range(n) {
        rect((ox + i * S / n, j * S / n), (ox + (i + 1) * S / n, (j + 1) * S / n), fill: shade(calc.sqrt(vals.at(i * n + j) / vmax)), stroke: none)
      }
    }
    rect((ox, 0), (ox + S, S), stroke: 0.7pt + c.sub)
    circle((ox + S / 2, S / 2), radius: 0.055, fill: c.orange, stroke: 0.5pt + white)
    content((ox + S / 2, S + 0.1), anchor: "south", lab(size: 8.5pt, t))
    if v != none { content((ox + S / 2, -0.12), anchor: "north", lab(size: 8pt, fill: if k == 2 { c.blue } else { c.orange }, v)) }
  }
  arr((5.55, S / 2), (7.15, S / 2), color: c.ink, w: 1pt)
  content((6.35, S / 2 + 0.12), anchor: "south", lab(size: 8pt)[足す・引く])
  arr((13.1, S * 0.78), (13.1, S * 0.22), color: c.red, w: 1.4pt)
  content((13.25, S / 2), anchor: "west", { set par(leading: 0.5em, first-line-indent: 0em); lab(size: 8pt, fill: c.red)[電子が\ 引かれ\ る向き] })
})

// 図2.3：左は1つ上の準位（±3eℰa₀、0、0。単位 10⁻³ eV）、右はいちばん低い準位（−αℰ²/2。単位 10⁻⁸ eV）。横軸は電場（10⁷ V/m まで）
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.4, 0.72)
  // 左
  line((0, -1.95 * sy), (0, 2.2 * sy), stroke: axst, mark: axmk)
  line((0, 0), (1.12 * sx, 0), stroke: axst, mark: axmk)
  content((0, 2.2 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[ずれ（$10^(-3)$~eV）])
  for (v, t) in ((1.6, [$+1.6$]), (0, [$0$]), (-1.6, [$-1.6$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: axst)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0, 0), (sx, 1.587 * sy), stroke: 1.4pt + c.orange)
  line((0, 0), (sx, -1.587 * sy), stroke: 1.4pt + c.blue)
  line((0, 0), (sx, 0), stroke: 2pt + c.ink)
  content((sx + 0.12, 1.587 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[引いた雲])
  content((sx + 0.12, 0.3), anchor: "west", lab(size: 8pt)[残りの2つ])
  content((sx + 0.12, -1.587 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[足した雲])
  content((0.55 * sx, -2.35 * sy), anchor: "north", lab(size: 9pt)[1つ上の準位：比例])
  content((1.12 * sx + 0.08, -0.05), anchor: "north-west", lab(size: 8pt, fill: c.sub)[電場])
  // 右
  let ox = 7.9
  let sr = 0.525
  line((ox, -2.65 * sr), (ox, 2.2 * sy), stroke: axst, mark: axmk)
  line((ox, 0), (ox + 1.12 * sx, 0), stroke: axst, mark: axmk)
  content((ox, 2.2 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[ずれ（$10^(-8)$~eV）])
  for (v, t) in ((0, [$0$]), (-2.3, [$-2.3$])) {
    line((ox - 0.06, v * sr), (ox + 0.06, v * sr), stroke: axst)
    content((ox - 0.12, v * sr), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  curve(e => (ox + e * sx, -2.31 * e * e * sr), 0, 1, n: 60, stroke: 1.4pt + c.blue)
  content((ox + 0.55 * sx, -2.35 * sy), anchor: "north", lab(size: 9pt)[いちばん低い準位：2乗])
  content((ox + 1.12 * sx + 0.08, -0.05), anchor: "north-west", lab(size: 8pt, fill: c.sub)[電場])
  content((ox + 0.6 * sx, 1.15 * sy), box(stroke: 0.8pt + c.red, radius: 3pt, inset: (x: 5pt, y: 4pt), fill: c.red-l, lab(size: 8.5pt, fill: c.red)[縦の目盛りは約7万倍違う]))
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：左は原子核から見た絵、右は電子から見た絵。磁場 B' は、軌道の回転の軸の向き（紙面の手前向き、⊙）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.05
  let (ca, sa) = (calc.cos(-30deg), calc.sin(-30deg))
  // 左
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.19, fill: c.orange-l, stroke: 0.9pt + c.orange)
  content((0, 0), lab(size: 8pt)[$+$])
  content((0, 0.24), anchor: "south", bl([原子核], c.orange))
  circle((R * ca, R * sa), radius: 0.13, fill: c.blue-l, stroke: 0.9pt + c.blue)
  arr((R * ca + 0.08, R * sa + 0.13), (R * ca + 0.42, R * sa + 0.72), color: c.blue, w: 1.1pt)
  content((R * ca + 0.2, R * sa - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[電子])
  content((0, -R - 0.35), anchor: "north", lab(size: 8.5pt)[原子核から見ると])
  content((0, -R - 0.75), anchor: "north", lab(size: 8pt, fill: c.sub)[電子が回る。磁場はない])
  // 右
  let ex = 7.0 + R * ca
  let ey = 0
  let (px, py) = (ex - R * ca, ey - R * sa)
  circle((ex, ey), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((ex, ey), radius: 0.13, fill: c.blue-l, stroke: 0.9pt + c.blue)
  content((ex + 0.18, ey - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.blue)[電子])
  circle((px, py), radius: 0.19, fill: c.orange-l, stroke: 0.9pt + c.orange)
  content((px, py), lab(size: 8pt)[$+$])
  content((px - 0.1, py + 0.22), anchor: "south", bl([原子核], c.orange))
  arr((px - 0.11, py - 0.18), (px - 0.42, py - 0.72), color: c.orange, w: 1.1pt)
  circle((ex, ey + 0.55), radius: 0.15, stroke: 1pt + c.green)
  circle((ex, ey + 0.55), radius: 0.045, fill: c.green, stroke: none)
  content((ex + 0.2, ey + 0.55), anchor: "west", bl([磁場（手前向き）], c.green))
  content((ex, -R - 0.35), anchor: "north", lab(size: 8.5pt)[電子から見ると])
  content((ex, -R - 0.75), anchor: "north", lab(size: 8pt, fill: c.sub)[原子核が回り、磁場ができる])
})

// 図3.2：3p の6つの状態が、4つ（+1/2 ずつ）と2つ（−1 ずつ）に分かれる。右に、3s へ落ちるときの2色の光（分かれ幅は大きく誇張）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.95
  let dots(x, y, n, col) = for k in range(n) { circle((x + k * 0.36, y), radius: 0.1, fill: col, stroke: none) }
  let y3s = -2.75
  line((0, 0), (2.3, 0), stroke: 1.3pt + c.ink)
  dots(0.25, 0.2, 6, c.ink)
  content((1.15, 0.42), anchor: "south", lab(size: 8.5pt)[3p の6つ])
  line((2.3, 0), (3.5, 0.5 * u), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((2.3, 0), (3.5, -1 * u), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((3.5, 0), (9.6, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((9.7, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[重心（動かない）])
  line((3.5, 0.5 * u), (9.6, 0.5 * u), stroke: 1.5pt + c.orange)
  dots(3.75, 0.5 * u + 0.2, 4, c.orange)
  content((5.35, 0.5 * u + 0.2), anchor: "west", lab(size: 8.5pt, fill: c.orange)[そろう組：4つが $+1 \/ 2$ ずつ])
  line((3.5, -1 * u), (9.6, -1 * u), stroke: 1.5pt + c.blue)
  dots(3.75, -1 * u + 0.2, 2, c.blue)
  content((4.6, -1 * u + 0.21), anchor: "west", lab(size: 8.5pt, fill: c.blue)[逆の組：2つが $-1$ ずつ])
  // 3s
  line((3.5, y3s), (9.6, y3s), stroke: 1.3pt + c.ink)
  content((3.4, y3s), anchor: "east", lab(size: 8.5pt)[3s])
  arr((9.05, 0.5 * u - 0.04), (9.05, y3s + 0.06), color: c.orange, w: 1.3pt)
  content((9.18, -1.62), anchor: "west", lab(size: 8.5pt, fill: c.orange)[589.0 nm])
  arr((7.0, -1 * u - 0.04), (7.0, y3s + 0.06), color: c.blue, w: 1.3pt)
  content((7.13, -1.62), anchor: "west", lab(size: 8.5pt, fill: c.blue)[589.6 nm])
  // 省いた印
  for x in (7.0, 9.05) {
    rect((x - 0.16, -2.18), (x + 0.16, -2.06), fill: white, stroke: none)
    line((x - 0.18, -2.24), (x + 0.18, -2.12), stroke: 0.6pt + c.sub)
    line((x - 0.18, -2.12), (x + 0.18, -2.0), stroke: 0.6pt + c.sub)
  }
  content((5.2, -2.1), lab(size: 8pt, fill: c.sub)[あいだは約 2.1 eV])
})

// 図3.3：l = 1 の6つの状態のエネルギーを、磁場の強さの関数として正確に求めたもの。
// x = μ_B B/w、エネルギーも w を単位（w = はじめの分かれ幅 = 1.5ζ。ζ = ⟨ξ⟩ℏ²）。式は、本編 図6.2 の X = μ_B B/ζ を X = 1.5x と直した。
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (3.2, 0.48)
  let yb = -4.55 * sy
  line((0, yb), (0, 4.75 * sy), stroke: axst, mark: axmk)
  line((0, yb), (2.12 * sx, yb), stroke: axst, mark: axmk)
  content((2.12 * sx + 0.08, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[$mu_upright(B) B div$ はじめの差])
  content((0, 4.75 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  for v in (0.5, 1, 1.5, 2) {
    line((v * sx, yb - 0.06), (v * sx, yb + 0.06), stroke: axst)
    content((v * sx, yb - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#v])
  }
  let up(X) = ((X - 0.5) + calc.sqrt(calc.pow(X + 0.5, 2) + 2)) / 2
  let um(X) = ((X - 0.5) - calc.sqrt(calc.pow(X + 0.5, 2) + 2)) / 2
  let dp(X) = ((-X - 0.5) + calc.sqrt(calc.pow(-X + 0.5, 2) + 2)) / 2
  let dm(X) = ((-X - 0.5) - calc.sqrt(calc.pow(-X + 0.5, 2) + 2)) / 2
  let g(f) = x => (x * sx, f(1.5 * x) / 1.5 * sy)
  for f in (X => 0.5 + 2 * X, X => 0.5 - 2 * X, up, dp) { curve(g(f), 0, 2, n: 70, stroke: 1.2pt + c.orange) }
  for f in (um, dm) { curve(g(f), 0, 2, n: 70, stroke: 1.2pt + c.blue) }
  let xe = 2 * sx + 0.12
  for (y, t) in ((0.5 + 6, [2]), (up(3), [1]), (dp(3) + 0.32, [0]), (um(3) - 0.32, [0]), (dm(3), [$-1$]), (0.5 - 6, [$-2$])) {
    content((xe, y / 1.5 * sy), anchor: "west", lab(size: 8pt, t))
  }
  content((xe + 0.5, up(3) / 1.5 * sy + 0.1), anchor: "west", { set par(leading: 0.55em, first-line-indent: 0em); lab(size: 8pt)[強い磁場：別々に従う\ （数字は $m_l + 2 m_s$）] })
  content((-0.12, 0.5 / 1.5 * sy + 0.06), anchor: "east", lab(size: 8pt, fill: c.orange)[そろう組（4つ）])
  content((-0.12, -1 / 1.5 * sy - 0.06), anchor: "east", lab(size: 8pt, fill: c.blue)[逆の組（2つ）])
  content((0.12, 3.1 * sy), anchor: "west", { set par(leading: 0.55em, first-line-indent: 0em); lab(size: 8pt)[弱い磁場：\ 組のまま分かれる] })
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：水素原子に、ガウス型の波 e^{−βr²/a₀²} をあてはめたときの、エネルギーの平均 13.6(3β − 4√(2β/π)) eV。床は本当の値 −13.6 eV
#let F41(b) = 13.6 * (3 * b - 4 * calc.sqrt(2 * b / calc.pi))
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (6.6, 0.2)
  let Y(e) = (e + 13.6) * sy
  let bm = 8 / (9 * calc.pi)
  rect((0, Y(-13.6) - 0.55), (1.12 * sx, Y(-13.6)), fill: c.green-l, stroke: none)
  line((0, Y(-13.6)), (1.12 * sx, Y(-13.6)), stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  content((0.56 * sx, Y(-13.6) - 0.28), lab(size: 8.5pt, fill: c.green)[どんな形の波を選んでも、ここには入れない])
  line((0, Y(-13.6) - 0.55), (0, Y(2.2)), stroke: axst, mark: axmk)
  line((0, Y(0)), (1.16 * sx, Y(0)), stroke: axst, mark: axmk)
  content((0, Y(2.2) + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギーの平均（eV）])
  content((1.16 * sx + 0.08, Y(0)), anchor: "west", lab(size: 8pt, fill: c.sub)[波のとがり具合])
  for (e, t) in ((0, [$0$]), (-13.6, [$-13.6$])) {
    line((-0.06, Y(e)), (0.06, Y(e)), stroke: axst)
    content((-0.12, Y(e)), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  curve(b => (b * sx, Y(F41(b))), 0, 1.08, n: 140, stroke: 1.4pt + c.blue)
  circle((bm * sx, Y(F41(bm))), radius: 0.075, fill: c.orange, stroke: none)
  content((bm * sx + 0.15, Y(F41(bm)) + 0.38), anchor: "south", lab(size: 8pt, fill: c.orange)[いちばん低い $-11.5$])
  content((0.07 * sx, Y(-4.2)), anchor: "west", lab(size: 8pt)[広がりすぎ])
  content((0.8 * sx, Y(-3.4)), anchor: "east", lab(size: 8pt)[縮みすぎ])
  content((1.12 * sx + 0.08, Y(-13.6)), anchor: "west", lab(size: 8pt, fill: c.green)[本当の値])
})

// 図4.2：ヘリウムのエネルギーの平均 13.6(2Z'² − 8Z' + 5Z'/4) eV と、表の4点。緑の破線は測った値 −79.0 eV
#let F42(z) = 13.6 * (2 * z * z - 8 * z + 1.25 * z)
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (8.0, 0.43)
  let (x0, y0) = (1.3, -80.2)
  let P(z, e) = ((z - x0) * sx, (e - y0) * sy)
  line((0, 0), (0.93 * sx, 0), stroke: axst, mark: axmk)
  line((0, 0), (0, 8.9 * sy), stroke: axst, mark: axmk)
  content((0.93 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[感じる電荷 $Z'$])
  content((0, 8.9 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギーの平均（eV）])
  for (z, t) in ((1.4, [1.4]), (1.6, [1.6]), (1.8, [1.8]), (2.0, [2.0])) {
    line((P(z, y0).at(0), -0.06), (P(z, y0).at(0), 0.06), stroke: axst)
    content((P(z, y0).at(0), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for e in (-80, -78, -76, -74, -72) {
    line((-0.06, P(x0, e).at(1)), (0.06, P(x0, e).at(1)), stroke: axst)
    content((-0.12, P(x0, e).at(1)), anchor: "east", lab(size: 8pt, fill: c.sub)[$#e$])
  }
  curve(z => P(z, F42(z)), 1.35, 2.14, n: 80, stroke: 1.4pt + c.blue)
  line(P(x0, -79), P(2.17, -79), stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  content(P(2.18, -79), anchor: "west", lab(size: 8pt, fill: c.green)[測った値 $-79.0$])
  for (z, t, an, dx, dy) in ((1.5, [$-76.5$], "south-west", 0.05, 0.08), (1.8, [$-77.1$], "south-east", -0.02, 0.1), (2.0, [$-74.8$], "west", 0.14, -0.08)) {
    circle(P(z, F42(z)), radius: 0.065, fill: c.blue, stroke: none)
    let p = P(z, F42(z))
    content((p.at(0) + dx, p.at(1) + dy), anchor: an, lab(size: 8pt, fill: c.blue, t))
  }
  circle(P(1.69, F42(1.69)), radius: 0.08, fill: c.orange, stroke: none)
  content((P(1.69, 0).at(0), P(0, F42(1.69)).at(1) - 0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[いちばん低い $-77.5$])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1 用：エアリー関数 Ai(z) の値（z = −13.5〜2.5、0.05 刻み。scipy.special.airy で計算し、検算で照らす）
#let ai-data = ((-13.50, 0.1910), (-13.45, 0.2289), (-13.40, 0.2591), (-13.35, 0.2806), (-13.30, 0.2928), (-13.25, 0.2953), (-13.20, 0.2881), (-13.15, 0.2714), (-13.10, 0.2457), (-13.05, 0.2121), (-13.00, 0.1715), (-12.95, 0.1254), (-12.90, 0.0752), (-12.85, 0.0226), (-12.80, -0.0307), (-12.75, -0.0830), (-12.70, -0.1327), (-12.65, -0.1782), (-12.60, -0.2181), (-12.55, -0.2511), (-12.50, -0.2763), (-12.45, -0.2928), (-12.40, -0.3003), (-12.35, -0.2985), (-12.30, -0.2875), (-12.25, -0.2676), (-12.20, -0.2396), (-12.15, -0.2043), (-12.10, -0.1629), (-12.05, -0.1165), (-12.00, -0.0666), (-11.95, -0.0147), (-11.90, 0.0377), (-11.85, 0.0889), (-11.80, 0.1375), (-11.75, 0.1820), (-11.70, 0.2212), (-11.65, 0.2540), (-11.60, 0.2794), (-11.55, 0.2967), (-11.50, 0.3054), (-11.45, 0.3054), (-11.40, 0.2967), (-11.35, 0.2795), (-11.30, 0.2544), (-11.25, 0.2222), (-11.20, 0.1837), (-11.15, 0.1401), (-11.10, 0.0926), (-11.05, 0.0425), (-11.00, -0.0088), (-10.95, -0.0598), (-10.90, -0.1092), (-10.85, -0.1556), (-10.80, -0.1978), (-10.75, -0.2346), (-10.70, -0.2652), (-10.65, -0.2887), (-10.60, -0.3046), (-10.55, -0.3124), (-10.50, -0.3119), (-10.45, -0.3033), (-10.40, -0.2868), (-10.35, -0.2629), (-10.30, -0.2321), (-10.25, -0.1954), (-10.20, -0.1537), (-10.15, -0.1081), (-10.10, -0.0597), (-10.05, -0.0099), (-10.00, 0.0402), (-9.95, 0.0893), (-9.90, 0.1362), (-9.85, 0.1798), (-9.80, 0.2189), (-9.75, 0.2526), (-9.70, 0.2802), (-9.65, 0.3011), (-9.60, 0.3147), (-9.55, 0.3207), (-9.50, 0.3191), (-9.45, 0.3099), (-9.40, 0.2935), (-9.35, 0.2701), (-9.30, 0.2405), (-9.25, 0.2052), (-9.20, 0.1653), (-9.15, 0.1215), (-9.10, 0.0750), (-9.05, 0.0267), (-9.00, -0.0221), (-8.95, -0.0705), (-8.90, -0.1173), (-8.85, -0.1614), (-8.80, -0.2021), (-8.75, -0.2382), (-8.70, -0.2692), (-8.65, -0.2943), (-8.60, -0.3131), (-8.55, -0.3252), (-8.50, -0.3303), (-8.45, -0.3284), (-8.40, -0.3196), (-8.35, -0.3041), (-8.30, -0.2822), (-8.25, -0.2545), (-8.20, -0.2216), (-8.15, -0.1841), (-8.10, -0.1429), (-8.05, -0.0988), (-8.00, -0.0527), (-7.95, -0.0056), (-7.90, 0.0417), (-7.85, 0.0881), (-7.80, 0.1329), (-7.75, 0.1750), (-7.70, 0.2137), (-7.65, 0.2484), (-7.60, 0.2783), (-7.55, 0.3029), (-7.50, 0.3218), (-7.45, 0.3347), (-7.40, 0.3413), (-7.35, 0.3417), (-7.30, 0.3358), (-7.25, 0.3237), (-7.20, 0.3059), (-7.15, 0.2825), (-7.10, 0.2540), (-7.05, 0.2211), (-7.00, 0.1843), (-6.95, 0.1442), (-6.90, 0.1017), (-6.85, 0.0574), (-6.80, 0.0121), (-6.75, -0.0334), (-6.70, -0.0783), (-6.65, -0.1219), (-6.60, -0.1635), (-6.55, -0.2024), (-6.50, -0.2380), (-6.45, -0.2698), (-6.40, -0.2971), (-6.35, -0.3198), (-6.30, -0.3373), (-6.25, -0.3496), (-6.20, -0.3564), (-6.15, -0.3577), (-6.10, -0.3535), (-6.05, -0.3439), (-6.00, -0.3291), (-5.95, -0.3094), (-5.90, -0.2851), (-5.85, -0.2566), (-5.80, -0.2244), (-5.75, -0.1888), (-5.70, -0.1506), (-5.65, -0.1103), (-5.60, -0.0683), (-5.55, -0.0255), (-5.50, 0.0178), (-5.45, 0.0608), (-5.40, 0.1029), (-5.35, 0.1437), (-5.30, 0.1826), (-5.25, 0.2190), (-5.20, 0.2526), (-5.15, 0.2829), (-5.10, 0.3095), (-5.05, 0.3322), (-5.00, 0.3508), (-4.95, 0.3649), (-4.90, 0.3745), (-4.85, 0.3796), (-4.80, 0.3800), (-4.75, 0.3759), (-4.70, 0.3674), (-4.65, 0.3545), (-4.60, 0.3375), (-4.55, 0.3166), (-4.50, 0.2922), (-4.45, 0.2644), (-4.40, 0.2337), (-4.35, 0.2004), (-4.30, 0.1650), (-4.25, 0.1278), (-4.20, 0.0892), (-4.15, 0.0497), (-4.10, 0.0097), (-4.05, -0.0304), (-4.00, -0.0703), (-3.95, -0.1094), (-3.90, -0.1474), (-3.85, -0.1840), (-3.80, -0.2189), (-3.75, -0.2516), (-3.70, -0.2820), (-3.65, -0.3098), (-3.60, -0.3348), (-3.55, -0.3567), (-3.50, -0.3755), (-3.45, -0.3910), (-3.40, -0.4032), (-3.35, -0.4119), (-3.30, -0.4172), (-3.25, -0.4190), (-3.20, -0.4174), (-3.15, -0.4125), (-3.10, -0.4044), (-3.05, -0.3931), (-3.00, -0.3788), (-2.95, -0.3617), (-2.90, -0.3419), (-2.85, -0.3196), (-2.80, -0.2951), (-2.75, -0.2685), (-2.70, -0.2400), (-2.65, -0.2100), (-2.60, -0.1785), (-2.55, -0.1459), (-2.50, -0.1123), (-2.45, -0.0781), (-2.40, -0.0433), (-2.35, -0.0083), (-2.30, 0.0267), (-2.25, 0.0616), (-2.20, 0.0961), (-2.15, 0.1302), (-2.10, 0.1635), (-2.05, 0.1959), (-2.00, 0.2274), (-1.95, 0.2577), (-1.90, 0.2868), (-1.85, 0.3145), (-1.80, 0.3408), (-1.75, 0.3655), (-1.70, 0.3886), (-1.65, 0.4101), (-1.60, 0.4299), (-1.55, 0.4479), (-1.50, 0.4643), (-1.45, 0.4788), (-1.40, 0.4917), (-1.35, 0.5028), (-1.30, 0.5123), (-1.25, 0.5200), (-1.20, 0.5262), (-1.15, 0.5308), (-1.10, 0.5338), (-1.05, 0.5354), (-1.00, 0.5356), (-0.95, 0.5344), (-0.90, 0.5320), (-0.85, 0.5283), (-0.80, 0.5236), (-0.75, 0.5178), (-0.70, 0.5110), (-0.65, 0.5033), (-0.60, 0.4948), (-0.55, 0.4856), (-0.50, 0.4757), (-0.45, 0.4652), (-0.40, 0.4542), (-0.35, 0.4428), (-0.30, 0.4309), (-0.25, 0.4187), (-0.20, 0.4063), (-0.15, 0.3936), (-0.10, 0.3808), (-0.05, 0.3680), (0.00, 0.3550), (0.05, 0.3421), (0.10, 0.3292), (0.15, 0.3164), (0.20, 0.3037), (0.25, 0.2912), (0.30, 0.2788), (0.35, 0.2667), (0.40, 0.2547), (0.45, 0.2431), (0.50, 0.2317), (0.55, 0.2206), (0.60, 0.2098), (0.65, 0.1993), (0.70, 0.1892), (0.75, 0.1793), (0.80, 0.1698), (0.85, 0.1607), (0.90, 0.1519), (0.95, 0.1434), (1.00, 0.1353), (1.05, 0.1275), (1.10, 0.1200), (1.15, 0.1129), (1.20, 0.1061), (1.25, 0.0996), (1.30, 0.0935), (1.35, 0.0876), (1.40, 0.0820), (1.45, 0.0768), (1.50, 0.0717), (1.55, 0.0670), (1.60, 0.0625), (1.65, 0.0583), (1.70, 0.0543), (1.75, 0.0506), (1.80, 0.0470), (1.85, 0.0437), (1.90, 0.0406), (1.95, 0.0377), (2.00, 0.0349), (2.05, 0.0324), (2.10, 0.0300), (2.15, 0.0277), (2.20, 0.0256), (2.25, 0.0237), (2.30, 0.0218), (2.35, 0.0201), (2.40, 0.0186), (2.45, 0.0171), (2.50, 0.0157))
// 図5.1：一様な坂 V（灰）と、高さ E の線の上に描いた正確な波 Ai(z)（青）。z は折り返し点から測った位置（E − V は −z に比例）。
// 橙の破線は、近似の振幅 ±1/(√π |z|^{1/4})。z = −12.4 と −3.1 で、E − V は 4 倍違う。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.78
  let sv = 0.165
  let A = 1.95
  let (za, zb) = (-13.5, 2.5)
  // 坂
  line((za * sx, za * sv), (zb * sx, zb * sv), (zb * sx, za * sv - 0.1), (za * sx, za * sv - 0.1), close: true, fill: c.gray-l, stroke: none)
  line((za * sx, za * sv), (zb * sx, zb * sv), stroke: (paint: c.sub, thickness: 1.3pt))
  content((-9.2 * sx, -9.2 * sv - 0.2), anchor: "north-west", lab(size: 8pt, fill: c.sub)[坂（ポテンシャルエネルギー $V$）])
  // E の線
  line((za * sx, 0), (zb * sx + 0.1, 0), stroke: (paint: c.red, thickness: 0.7pt))
  content((zb * sx + 0.16, 0), anchor: "west", lab(size: 8pt, fill: c.red)[$E$])
  // 折り返し点
  line((0, -1.0), (0, 1.65), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  content((0.05, 1.68), anchor: "south", lab(size: 8pt, fill: c.red)[折り返し点])
  // E − V
  for z in (-12.4, -3.1) {
    line((z * sx, -0.02), (z * sx, z * sv), stroke: (paint: c.ink, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  }
  content((-12.4 * sx + 0.1, -1.45), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt)[$E - V$ が4倍]))
  content((-3.1 * sx + 0.35, -1.15), anchor: "north", lab(size: 8pt)[ここの $E - V$])
  // 近似の振幅
  let env(z) = A * calc.pow(-z, -0.25) / calc.sqrt(calc.pi)
  let ds = (paint: c.orange, thickness: 1pt, dash: "dashed")
  curve(s => (-calc.pow(s, 2) * sx, env(-calc.pow(s, 2))), 0.42, calc.sqrt(13.5), n: 120, stroke: ds)
  curve(s => (-calc.pow(s, 2) * sx, -env(-calc.pow(s, 2))), 2.2, calc.sqrt(13.5), n: 120, stroke: ds)
  content((-1.25 * sx, 1.62), anchor: "east", lab(size: 8pt, fill: c.orange)[近似の高さ（折り返し点で無限大）])
  // 正確な波
  line(..ai-data.map(((a, b)) => (a * sx, b * A)), stroke: 1.4pt + c.blue)
  content((0.75 * sx, 0.62), anchor: "west", lab(size: 8pt, fill: c.blue)[しみ出す])
  // 山1つの幅
  for (a, b, t) in ((-12.829, -11.936, [その半分]), (-4.088, -2.338, [山1つの幅])) {
    line((a * sx, 0.98), (b * sx, 0.98), stroke: (paint: c.blue, thickness: 0.8pt), mark: (start: "|", end: "|", scale: 0.5))
    content(((a + b) / 2 * sx, 1.06), anchor: "south", lab(size: 8pt, fill: c.blue, t))
  }
})

// 図5.2：ばねにつながれた粒子の、位置と運動量の図。n = 0〜4 の輪が囲む面積は (n + 1/2)h。n = 2 と 3 のあいだの輪（面積 h）を塗る
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.74
  circle((0, 0), radius: calc.sqrt(7) * s, fill: c.orange-l, stroke: none)
  circle((0, 0), radius: calc.sqrt(5) * s, fill: white, stroke: none)
  circle((0, 0), radius: s, fill: c.blue-l, stroke: none)
  line((-3.3 * s, 0), (3.6 * s, 0), stroke: axst, mark: axmk)
  line((0, -3.3 * s), (0, 3.6 * s), stroke: axst, mark: axmk)
  content((3.6 * s + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[位置])
  content((0, 3.6 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[運動量])
  for n in range(5) {
    let r = calc.sqrt(2 * n + 1) * s
    circle((0, 0), radius: r, stroke: 1pt + c.blue)
    content((r * calc.cos(-40deg), r * calc.sin(-40deg)), box(fill: white, inset: 0.6pt, lab(size: 8pt, fill: c.blue)[#n]))
  }
  let rm = calc.sqrt(6) * s
  line((rm * calc.cos(25deg), rm * calc.sin(25deg)), (3.1, 1.5), stroke: (paint: c.ink, thickness: 0.5pt))
  content((3.15, 1.5), anchor: "west", lab(size: 8.5pt, fill: c.orange)[となりの輪とのあいだ：$h$])
  line((0.45 * s, 0.5 * s), (3.1, 2.15), stroke: (paint: c.ink, thickness: 0.5pt))
  content((3.15, 2.15), anchor: "west", lab(size: 8.5pt, fill: c.blue)[いちばん内側（0番）：$h \/ 2$])
  content((3.15, -1.6), anchor: "west", lab(size: 8.5pt, fill: c.blue)[数字は、番号 $n$])
})

// 図5.3：金属の表面の外にできる三角の山。高さ 4.5 eV、傾き 5 eV/nm（厚さ 0.9 nm）と 2.5 eV/nm（厚さ 1.8 nm）
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.9, 0.56)
  let P(x, e) = (x * sx, e * sy)
  rect(P(-0.75, -1.6), P(0, 0), fill: c.gray-l, stroke: none)
  content(P(-0.375, -0.8), lab(size: 8pt)[金属の中の電子])
  line(P(0, 0), P(0, 4.5), P(1.8, 0), close: true, fill: c.orange-l, stroke: none)
  line(P(0, 0), P(0, 4.5), P(0.9, 0), close: true, fill: c.orange.transparentize(62%), stroke: none)
  line(P(0, -1.6), P(0, 4.5), stroke: 0.9pt + c.ink)
  line(P(0, 4.5), P(1.22, -1.6), stroke: 1.4pt + c.blue)
  line(P(0, 4.5), P(2.44, -1.6), stroke: (paint: c.blue, thickness: 1.4pt, dash: "dashed"))
  line(P(-0.75, 0), P(2.75, 0), stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((P(2.75, 0).at(0) + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.red)[通りぬける])
  line(P(-0.1, 0.05), P(-0.1, 4.5), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content(P(-0.14, 2.25), anchor: "east", lab(size: 8pt)[4.5 eV])
  for (w, y, t) in ((0.9, -0.42, [0.9 nm]), (1.8, -0.98, [1.8 nm])) {
    line((0, y), (w * sx, y), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content((w * sx * 0.5, y), box(fill: white, inset: 1pt, lab(size: 8pt, t)))
  }
  line(P(0.32, 2.9), P(1.32, 3.75), stroke: (paint: c.ink, thickness: 0.5pt))
  content(P(1.36, 3.75), anchor: "west", lab(size: 8.5pt, fill: c.blue)[強い電場（5 V/nm）：100万分の2])
  line(P(0.95, 2.125), P(1.32, 2.6), stroke: (paint: c.ink, thickness: 0.5pt))
  content(P(1.36, 2.6), anchor: "west", lab(size: 8.5pt, fill: c.blue)[半分の電場（破線）：1兆分の5])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：幅 L の箱の1番の波を、幅 2L に、ゆっくり広げたあとと、急に広げた直後。破線は、新しい箱の1番の波
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (L, sy) = (1.75, 1.05)
  let s2 = calc.sqrt(2)
  let box2(ox, w) = {
    line((ox, 0), (ox + w, 0), stroke: 0.6pt + c.sub)
    line((ox, 0), (ox, 1.75), stroke: 1.5pt + c.ink)
    line((ox + w, 0), (ox + w, 1.75), stroke: 1.5pt + c.ink)
  }
  box2(0, L)
  curve(u => (u * L, s2 * calc.sin(calc.pi * u) * sy), 0, 1, n: 60, stroke: 1.4pt + c.blue)
  content((L / 2, -0.12), anchor: "north", lab(size: 8.5pt)[はじめ（1番）])
  // ゆっくり
  let o1 = 4.2
  box2(o1, 2 * L)
  line((o1 + L, 0), (o1 + L, 1.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  curve(u => (o1 + u * L, calc.sin(calc.pi * u / 2) * sy), 0, 2, n: 80, stroke: 1.4pt + c.blue)
  content((o1 + L, -0.12), anchor: "north", lab(size: 8.5pt)[ゆっくり広げたあと])
  content((o1 + L, -0.55), anchor: "north", lab(size: 8pt, fill: c.blue)[1番のまま。エネルギーは $1 \/ 4$])
  // 急に
  let o2 = 10.0
  box2(o2, 2 * L)
  line((o2 + L, 0), (o2 + L, 1.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  curve(u => (o2 + u * L, calc.sin(calc.pi * u / 2) * sy), 0, 2, n: 80, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  line(..range(61).map(i => (o2 + i / 60 * L, s2 * calc.sin(calc.pi * i / 60) * sy)), (o2 + 2 * L, 0), stroke: 1.4pt + c.blue)
  content((o2 + 1.5 * L + 0.1, 1.06), anchor: "south", lab(size: 8pt, fill: c.sub)[新しい1番])
  content((o2 + L, -0.12), anchor: "north", lab(size: 8.5pt)[急に広げた直後])
  content((o2 + L, -0.55), anchor: "north", lab(size: 8pt, fill: c.blue)[形は元のまま。新しい1番は 36%])
  arr((L + 0.4, 0.85), (o1 - 0.4, 0.85), color: c.sub, w: 0.9pt)
  content(((L + o1) / 2, 0.95), anchor: "south", lab(size: 8pt, fill: c.sub)[壁を動かす])
  content(((o1 + 2 * L + o2) / 2, 0.85), lab(size: 8.5pt, fill: c.sub)[または])
})

// 図6.3：球を斜め上（高さの角 el、方位 az）から見た正射影。左：磁場の矢印が、軸から 60° の円すいを1周する。切り取る広さ Ω = π。
// 右：北極から赤道へ、赤道にそって 90°、北極へ。矢印の向きを変えないように運ぶと、90° 回って戻る。
#let proj(v, az, el) = {
  let (x, y, z) = v
  (
    -calc.sin(az) * x + calc.cos(az) * y,
    -calc.sin(el) * calc.cos(az) * x - calc.sin(el) * calc.sin(az) * y + calc.cos(el) * z,
  )
}
#let depth(v, az, el) = v.at(0) * calc.cos(el) * calc.cos(az) + v.at(1) * calc.cos(el) * calc.sin(az) + v.at(2) * calc.sin(el)
#let sph(th, ph) = (calc.sin(th) * calc.cos(ph), calc.sin(th) * calc.sin(ph), calc.cos(th))
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.95
  let (az, el) = (45deg, 28deg)
  let P(v, ox) = { let (a, b) = proj(v, az, el); (ox + R * a, R * b) }
  // 緯線・経線の弧を、見える側（実線）と裏側（破線）に分けて描く
  let ring(f, t0, t1, ox, col, w, back: true) = {
    let n = 96
    for i in range(n) {
      let (a, b) = (t0 + (t1 - t0) * i / n, t0 + (t1 - t0) * (i + 1) / n)
      let vis = depth(f((a + b) / 2), az, el) >= 0
      if vis or (back and calc.rem(i, 4) < 2) {
        line(P(f(a), ox), P(f(b), ox), stroke: (paint: col, thickness: if vis { w } else { w * 0.6 }))
      }
    }
  }
  // 左：円すい
  let o1 = 0
  let th = 60deg
  let sa = calc.asin(calc.cos(th) / calc.cos(el))
  let cone(p) = sph(th, p)
  let ell = range(73).map(i => P(cone(i * 5deg), o1))
  let cap = range(41).map(i => { let a = sa + (180deg - 2 * sa) * i / 40; (o1 + R * calc.cos(a), R * calc.sin(a)) })
  line(..cap, close: true, fill: c.orange-l, stroke: none)
  line(..ell, close: true, fill: c.orange-l, stroke: none)
  circle((o1, 0), radius: R, stroke: 0.7pt + c.sub)
  ring(p => sph(90deg, p), 0deg, 360deg, o1, c.sub, 0.5pt)
  ring(cone, 0deg, 360deg, o1, c.orange, 1.7pt)
  line(P(cone(105deg), o1), P(cone(119deg), o1), stroke: 1.7pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.7)) // 回る向き（軸の先から見て反時計回り）
  line((o1, 0), P((0, 0, 1.28), o1), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for p in (-60deg, 10deg, 80deg, 150deg) {
    let q = P(cone(p), o1)
    line((o1, 0), q, stroke: 1.2pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.5))
  }
  content((o1, R * 0.66), bl([切り取る広さ $Omega$], c.orange, bg: c.orange-l))
  content((o1, -R - 0.15), anchor: "north", lab(size: 8.5pt)[磁場の矢印（緑）が1周する])
  // 右：3つの直角の三角形
  let o2 = 7.6
  let tri = (
    ..range(31).map(i => P(sph(i * 3deg, 0deg), o2)),
    ..range(31).map(i => P(sph(90deg, i * 3deg), o2)),
    ..range(31).map(i => P(sph(90deg - i * 3deg, 90deg), o2)),
  )
  line(..tri, close: true, fill: c.orange-l, stroke: none)
  circle((o2, 0), radius: R, stroke: 0.7pt + c.sub)
  ring(p => sph(90deg, p), 0deg, 360deg, o2, c.sub, 0.5pt)
  line(..tri, close: true, stroke: 1.5pt + c.orange)
  // 運ぶ矢印：1本目の道では南向き、赤道でも南向き、帰りも南向きのまま
  let tip(th, ph, d) = { // 点 (th, ph) で南向き（経線の接線）の矢印の先（長さ d）
    let v = sph(th, ph)
    let e = (calc.cos(th) * calc.cos(ph), calc.cos(th) * calc.sin(ph), -calc.sin(th))
    (v.at(0) + d * e.at(0), v.at(1) + d * e.at(1), v.at(2) + d * e.at(2))
  }
  let ar(th, ph, col, w, d: 0.34) = line(P(sph(th, ph), o2), P(tip(th, ph, d), o2), stroke: w + col, mark: (end: "stealth", fill: col, scale: 0.5))
  for (t, p) in ((45deg, 0deg), (90deg, 0deg), (90deg, 45deg), (90deg, 90deg), (45deg, 90deg)) { ar(t, p, c.ink, 1pt) }
  ar(0deg, 0deg, c.blue, 1.8pt, d: 0.5)
  ar(0deg, 90deg, c.red, 1.8pt, d: 0.5)
  circle(P((0, 0, 1), o2), radius: 0.06, fill: c.ink, stroke: none)
  content((o2 - 0.3, R + 0.28), anchor: "south-east", lab(size: 8pt, fill: c.blue)[出発のとき])
  line((o2 - 0.35, R + 0.27), (P(tip(0deg, 0deg, 0.4), o2).at(0) + 0.0, P(tip(0deg, 0deg, 0.4), o2).at(1) + 0.08), stroke: 0.5pt + c.blue)
  content((o2 + 0.3, R + 0.28), anchor: "south-west", lab(size: 8pt, fill: c.red)[戻ったとき])
  line((o2 + 0.35, R + 0.27), (P(tip(0deg, 90deg, 0.4), o2).at(0), P(tip(0deg, 90deg, 0.4), o2).at(1) + 0.08), stroke: 0.5pt + c.red)
  content((o2, -R - 0.15), anchor: "north", lab(size: 8.5pt)[向きを変えずに運んでも、$90 degree$ 回って戻る])
})

// 図6.2　箱の電子の準位。エネルギーをeV、時間をfsで示す。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (o, width) in ((0, 1), (6.65, 2)) {
    let unit = 0.376 / (width * width)
    let gap = 3 * unit
    let span = 1.65 * unit
    content((o + 2.42, 2.95), lab[幅 #width nm])
    line((o, 0), (o + 5.2, 0), stroke: 0.5pt + c.line)
    for (n, col) in ((1, c.blue), (2, c.orange)) {
      let y = n * n * span
      line((o, y), (o + 2.02, y), stroke: 1.2pt + col)
      content((o - 0.15, y), anchor: "east", lab(fill: col)[#n])
    }
    let x = o + 2.28
    line((x, span), (x, 4 * span), stroke: 0.8pt + c.ink)
    for y in (span, 4 * span) { line((x - 0.1, y), (x + 0.1, y), stroke: 0.8pt + c.ink) }
    content((x + 0.25, 2.5 * span), anchor: "west", lab[差 #calc.round(gap, digits: 2) eV])
    content((o + 2.42, -0.47), lab(fill: c.blue)[時間の目安　約 #calc.round(0.6582 / gap, digits: 1) fs])
  }
})
