// 読み物 第36巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r36.py で確かめる。
// 色の意味は本編 第36巻と同じ：系＝青、熱浴（浴）＝橙、エネルギーの出入り＝赤、粒子の出入り＝緑。
// 温度をくらべる図では、低いほうが青、高いほうが橙。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ee
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.52
  let node(p, w, body, col, fc, dash: none) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt, dash: dash))
    content(p, box(width: 2 * w * 1cm - 4pt, align(center, par(leading: 0.42em, justify: false, first-line-indent: 0em, text(size: 9pt, weight: "bold", fill: col, body)))))
  }
  let (y1, y2, y3) = (0, -2.45, -4.7)
  let (B, S, Z, F) = ((1.05, y1), (4.95, y1), (8.85, y1), (12.5, y1))
  let (N, V, G, P) = ((1.05, y2), (4.95, y2), (8.85, y2), (12.5, y2))
  let (D, Q, X) = ((4.95, y3), (8.75, y3), (12.5, y3))
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let (wb, ws, wz, wf) = (1.0, 1.25, 1.2, 1.2)
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((B.at(0) + wb, y1), (S.at(0) - ws, y1), stroke: rt)
    line((S.at(0) + ws, y1), (Z.at(0) - wz, y1), stroke: rt)
    line((Z.at(0) + wz, y1), (F.at(0) - wf, y1), stroke: rt)
    line((F.at(0), y1 - hh), (F.at(0), y2 + hh), stroke: rt)
    line((Z.at(0), y1 - hh), (Z.at(0), y2 + hh), stroke: rt)
    line((P.at(0), y2 - hh), (P.at(0), y3 + hh), stroke: rt)
    line((X.at(0) - 1.1, y3), (Q.at(0) + 1.2, y3), stroke: rt)
    line((S.at(0), y1 - hh), (S.at(0), y2 + hh), stroke: rt)
    line((V.at(0), y2 - hh), (V.at(0), y3 + hh), stroke: rt)
    line((S.at(0) - 0.9, y1 - hh), (N.at(0) + 0.45, y2 + hh), stroke: rt)
  }
  // 矢印
  line((B.at(0) + wb + 0.06, y1), (S.at(0) - ws - 0.06, y1), stroke: st, mark: mk)
  content(((B.at(0) + wb + S.at(0) - ws) / 2, y1 + 0.12), anchor: "south", lab(size: 8pt, w: 1.5cm)[並び方が\ 減る])
  line((S.at(0) + ws + 0.06, y1), (Z.at(0) - wz - 0.06, y1), stroke: st, mark: mk)
  content(((S.at(0) + ws + Z.at(0) - wz) / 2, y1 + 0.12), anchor: "south", lab(size: 8pt)[全部足す])
  line((Z.at(0) + wz + 0.06, y1), (F.at(0) - wf - 0.06, y1), stroke: st, mark: mk)
  content(((Z.at(0) + wz + F.at(0) - wf) / 2, y1 + 0.12), anchor: "south", lab(size: 8pt, w: 1.2cm)[対数を\ とる])
  line((F.at(0), y1 - hh - 0.06), (F.at(0), y2 + hh + 0.06), stroke: st, mark: mk)
  content((F.at(0) - 0.12, (y1 + y2) / 2), anchor: "east", lab(size: 8pt, w: 1.7cm, al: right)[体積や温度を少し変える])
  line((Z.at(0), y1 - hh - 0.06), (Z.at(0), y2 + hh + 0.06), stroke: st, mark: mk)
  content((Z.at(0) - 0.12, (y1 + y2) / 2), anchor: "east", lab(size: 8pt, w: 1.75cm, al: right)[温度を変えたときの応え])
  line((S.at(0), y1 - hh - 0.06), (S.at(0), y2 + hh + 0.06), stroke: st, mark: mk)
  content((S.at(0) + 0.12, (y1 + y2) / 2 + 0.1), anchor: "west", lab(size: 8pt, w: 1.35cm, al: left)[動く速さに使う])
  line((S.at(0) - 0.9, y1 - hh - 0.06), (N.at(0) + 0.45, y2 + hh + 0.06), stroke: st, mark: mk)
  content((1.75, (y1 + y2) / 2 + 0.12), anchor: "east", lab(size: 8pt, w: 1.75cm, al: right)[粒子も出入りさせる])
  line((V.at(0), y2 - hh - 0.06), (V.at(0), y3 + hh + 0.06), stroke: st, mark: mk)
  content((V.at(0) + 0.12, (y2 + y3) / 2), anchor: "west", lab(size: 8pt, w: 1.7cm, al: left)[ぶつかり\ ながら運ぶ])
  line((P.at(0), y2 - hh - 0.06), (P.at(0), y3 + hh + 0.06), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.5))
  content((P.at(0) - 0.12, (y2 + y3) / 2), anchor: "east", lab(size: 8pt)[くらべる])
  line((X.at(0) - 1.1 - 0.06, y3), (Q.at(0) + 1.2 + 0.06, y3), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"), mark: mk)
  content(((X.at(0) - 1.1 + Q.at(0) + 1.2) / 2, y3 + 0.12), anchor: "south", lab(size: 8pt, w: 1.5cm)[合わない\ ところ])
  // 箱
  node(B, wb, [熱浴\ （温度 $T$）], c.orange, c.orange-l)
  node(S, ws, [状態1つの重み], c.blue, c.blue-l)
  node(Z, wz, [全部足した和\ （分配関数 $Z$）], c.blue, c.blue-l)
  node(F, wf, [自由\ エネルギー $F$], c.blue, c.blue-l)
  node(N, wb, [粒子の数の\ 分布], c.green, c.green-l)
  node(V, ws, [速さの分布], c.blue, c.blue-l)
  node(G, wz, [ゆらぎの\ 大きさ], c.red, c.red-l)
  node(P, 1.35, [圧力・エントロ\ ピー・エネルギー], c.blue, c.blue-l)
  node(D, ws, [拡散・粘性・\ 熱伝導], c.blue, c.blue-l)
  node(Q, 1.2, [段のある\ エネルギー？], c.sub, white, dash: "dashed")
  node(X, 1.1, [実験\ （熱容量）], c.ink, c.gray-l)
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((2.88, -0.32), 1)
    tag((6.95, -0.32), 2)
    tag((9.2, -1.22), 3)
    tag((12.9, -3.58), 4)
    tag((4.6, -3.58), 5)
    tag((3.0, -1.55), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：熱浴に囲まれた系（本編 第36巻 図1.1 と同じ配置・同じ色）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (8.0, 2.5), fill: c.orange-l, stroke: 1.4pt + c.ink)
  rect((2.8, 0.62), (5.2, 1.88), fill: c.blue-l, stroke: 0.9pt + c.blue)
  content((4.0, 1.52), lab(size: 8.5pt, fill: c.blue)[系])
  content((4.0, 1.0), lab(size: 8pt, fill: c.blue)[エネルギー $E_i$])
  content((0.2, 2.32), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[熱浴（温度 $T$）])
  content((0.2, 0.18), anchor: "south-west", lab(size: 8pt, fill: c.orange)[残りのエネルギーは、すべて熱浴がもつ])
  for (x0, x1) in ((2.0, 2.7), (6.0, 5.3)) {
    line((x0, 1.25), (x1, 1.25), stroke: 0.9pt + c.red, mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.5))
  }
  content((5.4, 1.45), anchor: "south-west", lab(size: 8pt, fill: c.red)[エネルギー])
  content((4.0, -0.12), anchor: "north", lab(size: 8pt)[全体は、外から切り離されている])
})

// 図1.2：系に粒を渡したときの、熱浴の分け方の数（渡さないときを1とする）
// 分け方の数は C(e + n − 1, n − 1)（要素 n 個、粒 e 個）。左：3個と3粒（10, 6, 3, 1）。右：1000個と1000粒
#let ways-ratio(n, e, k) = {
  // C(e−k+n−1, n−1)/C(e+n−1, n−1) = Π_{j=0}^{k−1} (e−j)/(e−j+n−1)
  let r = 1.0
  for j in range(k) { r = r * (e - j) / (e - j + n - 1) }
  r
}
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 2.1
  let bars(ox, n, e, kmax, head, labs) = {
    group({
      translate((ox, 0))
      line((-0.3, 0), (4.6, 0), stroke: 0.6pt + c.sub)
      content((2.1, 1.2 * sy + 0.12), anchor: "south", text(size: 8.5pt, weight: "bold", head))
      for k in range(kmax + 1) {
        let x = 0.3 + k * 0.92
        let y = ways-ratio(n, e, k) * sy
        rect((x - 0.28, 0), (x + 0.28, y), fill: c.orange-l, stroke: 0.8pt + c.orange)
        content((x, y + 0.06), anchor: "south", lab(size: 8pt, fill: c.orange)[#labs.at(k)])
        content((x, -0.1), anchor: "north", lab(size: 8pt)[#k])
      }
      content((2.1, -0.48), anchor: "north", lab(size: 8pt)[系に渡した粒の数])
    })
  }
  bars(0, 3, 3, 3, [小さな相手（3個で3粒）], ([1], [0.60], [0.30], [0.10]))
  bars(6.4, 1000, 1000, 4, [大きな相手（1000個で1000粒）], ([1], [0.500], [0.250], [0.125], [0.062]))
  // 倍率
  content((3.3, 1.35), anchor: "west", lab(size: 8pt, fill: c.sub, w: 1.7cm, al: left)[倍率は\ ばらばら])
  content((9.3, 1.55), anchor: "west", lab(size: 8pt, fill: c.sub, w: 2.4cm, al: left)[1粒ごとに\ ほぼ半分])
})

// 図1.3：窒素だけの大気（250 K で一様）。左：点で描いた空気の柱、右：濃さ e^(−z/7.6 km)。縦軸（高さ）は共通
#let H13 = 7.6
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.17
  let ztop = 24
  // 柱（点の高さは、濃さの分布の分位点。横の位置は黄金比の並び）
  rect((0, 0), (2.6, ztop * sy), fill: c.gray-l, stroke: 0.6pt + c.line)
  let nn = 170
  for i in range(nn) {
    let u = (i + 0.5) / nn
    let z = -H13 * calc.ln(1 - u * (1 - calc.exp(-ztop / H13)))
    let x = 0.1 + 2.4 * calc.fract((i + 1) * 0.6180339887)
    if z * sy > 0.05 { circle((x, z * sy), radius: 0.035, fill: c.blue, stroke: none) }
  }
  line((-0.15, 0), (2.75, 0), stroke: 1.2pt + c.sub)
  content((1.3, -0.12), anchor: "north", lab(size: 8pt)[空気の柱（点は分子）])
  // 曲線
  let ox = 4.6
  let sx = 4.4
  line((ox, 0), (ox + 1.12 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, 0), (ox, (ztop + 1.4) * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, (ztop + 1.7) * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[高さ（km）])
  content((ox + 1.14 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub, w: 1.7cm, al: left)[濃さ（地上を1とする）])
  for z in (5, 10, 15, 20) {
    line((ox - 0.06, z * sy), (ox + 0.06, z * sy), stroke: 0.5pt + c.sub)
    content((ox - 0.12, z * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#z])
  }
  for (v, t) in ((0.5, [0.5]), (1, [1])) {
    line((ox + v * sx, -0.06), (ox + v * sx, 0.06), stroke: 0.5pt + c.sub)
    content((ox + v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  line(..range(0, 97).map(i => { let z = ztop * i / 96; (ox + calc.exp(-z / H13) * sx, z * sy) }), stroke: 1.3pt + c.blue)
  for (z, t) in ((7.6, [7.6 km で 0.37 倍（$1 \/ ee$）]), (10, [10 km で 0.27 倍])) {
    let x = ox + calc.exp(-z / H13) * sx
    line((ox, z * sy), (x, z * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    circle((x, z * sy), radius: 0.06, fill: c.blue, stroke: none)
    content((x + 0.14, z * sy + 0.06), anchor: "west", lab(size: 8pt, fill: c.blue)[#t])
  }
})

// 図1.4：要素3個の8つの状態。左：1つ1つの重み（1、1/2、1/4、1/8）。右：上にいる数でまとめた割合（8:12:6:1、合計 27）
#let fig14 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 2.2
  let states = ((0, 0, 0), (1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 1, 0), (1, 0, 1), (0, 1, 1), (1, 1, 1))
  let col-of(k) = if calc.odd(k) { c.blue } else { c.blue.lighten(35%) }
  line((-0.4, 0), (6.6, 0), stroke: 0.6pt + c.sub)
  content((3.1, 1.2 * sy), anchor: "south", text(size: 8.5pt, weight: "bold")[状態1つずつの重み])
  for (i, s) in states.enumerate() {
    let k = s.sum()
    let x = i * 0.86 + 0.1
    let y = calc.pow(0.5, k) * sy
    rect((x - 0.24, 0), (x + 0.24, y), fill: c.blue-l, stroke: 0.8pt + c.blue)
    content((x, y + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[#(([1], [1/2], [1/4], [1/8]).at(k))])
    // 段の絵：下の段・上の段に、要素3個
    for j in range(3) {
      let xx = x - 0.22 + j * 0.22
      line((xx - 0.08, -0.72), (xx + 0.08, -0.72), stroke: 0.6pt + c.sub)
      line((xx - 0.08, -0.35), (xx + 0.08, -0.35), stroke: 0.6pt + c.sub)
      circle((xx, if s.at(j) == 1 { -0.28 } else { -0.65 }), radius: 0.065, fill: c.blue, stroke: none)
    }
  }
  content((3.1, -0.9), anchor: "north", lab(size: 8pt)[要素3個の、下の段と上の段（8通り）])
  // 右
  let ox = 8.1
  let s2 = 1.45
  line((ox - 0.4, 0), (ox + 3.9, 0), stroke: 0.6pt + c.sub)
  content((ox + 1.75, 1.2 * sy), anchor: "south", text(size: 8.5pt, weight: "bold")[上にいる数でまとめた重み])
  for (k, w, t) in ((0, 1.0, [1]), (1, 1.5, [3/2]), (2, 0.75, [3/4]), (3, 0.125, [1/8])) {
    let x = ox + 0.2 + k * 1.03
    let y = w * s2
    rect((x - 0.3, 0), (x + 0.3, y), fill: c.blue-l, stroke: 0.8pt + c.blue)
    if k > 0 and k < 3 { for j in (1, 2) { line((x - 0.3, y * j / 3), (x + 0.3, y * j / 3), stroke: 0.5pt + c.blue) } }
    content((x, y + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[#t])
    content((x, -0.1), anchor: "north", lab(size: 8pt)[#k 個])
    content((x, -0.48), anchor: "north", lab(size: 8pt, fill: c.sub)[#(([30%], [44%], [22%], [4%]).at(k))])
  }
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：要素2個の和は、1辺が 1 + 1/2 の正方形の面積
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.1
  for (p, q, f) in (
    ((0, 0), (1, 1), c.blue-l),
    ((1, 0), (1.5, 1), c.blue.lighten(80%)),
    ((0, 1), (1, 1.5), c.blue.lighten(80%)),
    ((1, 1), (1.5, 1.5), c.blue.lighten(65%)),
  ) {
    rect((p.at(0) * s, p.at(1) * s), (q.at(0) * s, q.at(1) * s), fill: f, stroke: 0.9pt + c.blue)
  }
  // 4つの状態の名前と重み
  for (x, y, name, w) in ((0.5, 0.5, [どちらも下], [1]), (1.25, 0.5, [A が上], [1/2]), (0.5, 1.25, [B が上], [1/2]), (1.25, 1.25, [両方上], [1/4])) {
    content((x * s, y * s + 0.17), lab(size: 8pt)[#name])
    content((x * s, y * s - 0.2), text(size: 10pt, weight: "bold", fill: c.blue, w))
  }
  // 辺の長さ
  let st = (paint: c.sub, thickness: 0.6pt)
  let mk = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4)
  line((0, -0.16), (s, -0.16), stroke: st, mark: mk)
  line((s, -0.16), (1.5 * s, -0.16), stroke: st, mark: mk)
  content((0.5 * s, -0.26), anchor: "north", lab(size: 8pt)[下：1])
  content((1.25 * s, -0.26), anchor: "north", lab(size: 8pt)[上：1/2])
  content((0.75 * s, -0.66), anchor: "north", lab(size: 8.5pt)[要素 A の和 3/2])
  line((-0.16, 0), (-0.16, s), stroke: st, mark: mk)
  line((-0.16, s), (-0.16, 1.5 * s), stroke: st, mark: mk)
  content((-0.26, 0.5 * s), anchor: "east", lab(size: 8pt)[下：1])
  content((-0.26, 1.25 * s), anchor: "east", lab(size: 8pt)[上：1/2])
  content((-1.45, 0.75 * s), anchor: "east", lab(size: 8.5pt, w: 1.5cm)[要素 B の\ 和 3/2])
  content((1.5 * s + 0.4, 0.75 * s + 0.3), anchor: "west", lab(size: 8.5pt)[4つの重みの和 ＝ 全体の面積])
  content((1.5 * s + 0.4, 0.75 * s - 0.35), anchor: "west", text(size: 10pt, fill: c.blue)[$3/2 times 3/2 = 9/4$])
})

// 図2.2：S(E)/k_B（青。ここでは 3 ln(1 + 2E) の形）と、E/(k_BT)（橙。傾き 1.5）。差がいちばん大きい E* = 1.5 での差が ln Z
#let S22(x) = 3 * calc.ln(1 + 2 * x)
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.0, 0.55)
  let bb = 1.5
  let es = 1.5
  line((0, 0), (4.0 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  line((0, 0), (0, 6.9 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((4.05 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[系のエネルギー $E$])
  fplot(S22, 0, 3.75, sx: sx, sy: sy, n: 160, stroke: 1.3pt + c.blue)
  fplot(x => bb * x, 0, 3.9, sx: sx, sy: sy, n: 2, stroke: 1.2pt + c.orange)
  content((3.8 * sx, S22(3.75) * sy + 0.18), anchor: "west", lab(size: 8pt, fill: c.blue, w: 3.1cm, al: left)[増える分 $S \/ k_upright(B)$\ （状態の数の対数）])
  content((3.95 * sx, bb * 3.9 * sy - 0.3), anchor: "west", lab(size: 8pt, fill: c.orange, w: 3.1cm, al: left)[減る分 $E \/ (k_upright(B) T)$\ （重みの対数）])
  for (x, main) in ((0.5, false), (es, true), (2.6, false)) {
    let col = if main { c.red } else { c.sub }
    line((x * sx, bb * x * sy + 0.03), (x * sx, S22(x) * sy - 0.03), stroke: (paint: col, thickness: if main { 1.5pt } else { 0.7pt }), mark: (start: "stealth", end: "stealth", fill: col, scale: if main { 0.5 } else { 0.35 }))
  }
  line((es * sx, 0), (es * sx, bb * es * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((es * sx, -0.1), anchor: "north", lab(size: 8pt)[$E^*$])
  content((es * sx + 0.55, 0.55), anchor: "west", lab(size: 8pt, fill: c.red, w: 3.9cm, al: left)[差がいちばん大きいところ。\ この差が $ln Z$ になる])
  line((es * sx + 0.5, 0.75), (es * sx + 0.06, 2.6 * sy), stroke: 0.5pt + c.red)
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：要素 9個・900個・9万個で、上にいる数の分布（二項分布、p = 1/3）。横軸は平均を1とした数
#let lnfac(n) = if n < 60 { range(1, n + 1).map(j => calc.ln(j)).sum(default: 0.0) } else {
  n * calc.ln(n) - n + 0.5 * calc.ln(2 * calc.pi * n) + 1 / (12 * n)
}
#let lnbin(n, k) = lnfac(n) - lnfac(k) - lnfac(n - k) + k * calc.ln(1 / 3) + (n - k) * calc.ln(2 / 3)
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.0
  let sy = 0.8
  let gap = 1.1
  for (row, nn, t1, t2) in ((2, 9, [9個], [$3 plus.minus 1.4$ 個（47%）]), (1, 900, [900個], [$300 plus.minus 14$ 個（4.7%）]), (0, 90000, [9万個], [$30000 plus.minus 141$ 個（0.47%）])) {
    let oy = row * gap
    let mean = nn / 3
    let sig = calc.sqrt(nn * 2 / 9)
    let pk = lnbin(nn, int(mean))
    line((0, oy), (2.08 * sx, oy), stroke: 0.6pt + c.sub)
    // ゆらぎの幅
    if nn < 90000 { rect(((1 - sig / mean) * sx, oy), ((1 + sig / mean) * sx, oy + 1.12 * sy), fill: c.blue-l, stroke: none) }
    if nn == 9 {
      for k in range(0, 7) {
        let y = calc.exp(lnbin(nn, k) - pk) * sy
        line((k / mean * sx, oy), (k / mean * sx, oy + y), stroke: 3pt + c.blue)
      }
    } else if nn == 900 {
      let pts = range(0, 121).map(i => { let k = 240 + i; (k / mean * sx, oy + calc.exp(lnbin(nn, k) - pk) * sy) })
      line(..pts, stroke: 1.2pt + c.blue)
    } else {
      let pts = range(0, 121).map(i => { let k = 29400 + i * 10; (k / mean * sx, oy + calc.exp(lnbin(nn, k) - pk) * sy) })
      line(..pts, stroke: 1.2pt + c.blue)
    }
    content((-0.2, oy + 0.32), anchor: "east", text(size: 9pt, weight: "bold", t1))
    content((2.15 * sx, oy + 0.32), anchor: "west", lab(size: 8.5pt, fill: c.blue)[#t2])
  }
  for (v, t) in ((0, [0]), (0.5, [0.5]), (1, [1]), (1.5, [1.5]), (2, [2])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  content((1.0 * sx, -0.5), anchor: "north", lab(size: 8pt)[上の段にいる数（平均を1とする）])
})

// 図3.2：温度を少し上げる＝山を同じだけ右へ傾ける。広い山（σ = 1.1）は大きく、せまい山（σ = 0.45）は少ししか動かない
// 重みに e^(h x) がかかると、ガウスの山の平均は σ²h だけ動く（h = 1.0）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 1.0
  let sy = 1.4
  let hill(ox, sig, head, foot) = {
    group({
      translate((ox, 0))
      let d = sig * sig * h
      line((-2.4, 0), (3.6, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
      content((3.6, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.sub)[エネルギー])
      let g(x, m) = calc.exp(-(x - m) * (x - m) / (2 * sig * sig)) * sy
      line(..range(0, 121).map(i => { let x = -2.4 + 5.7 * i / 120; (x, g(x, 0)) }), stroke: 1.3pt + c.blue)
      line(..range(0, 121).map(i => { let x = -2.4 + 5.7 * i / 120; (x, g(x, d)) }), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
      line((0, 0), (0, sy + 0.35), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
      line((d, 0), (d, sy + 0.35), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
      line((0, sy + 0.25), (d, sy + 0.25), stroke: 1.4pt + c.red, mark: (end: "stealth", fill: c.red, scale: if d > 0.5 { 0.5 } else { 0.32 }))
      content((d / 2, sy + 0.42), anchor: "south", lab(size: 8pt, fill: c.red)[#foot])
      content((0.4, -0.5), anchor: "north", text(size: 8.5pt, weight: "bold", head))
    })
  }
  hill(0, 1.1, [ゆらぎが大きい物], [平均が大きく動く])
  hill(6.8, 0.45, [ゆらぎが小さい物], [少ししか動かない])
  content((2.2, 1.35), anchor: "west", lab(size: 8pt, fill: c.orange, w: 1.5cm, al: left)[温度を少し\ 上げたあと])
  content((-0.8, 1.25), anchor: "east", lab(size: 8pt, fill: c.blue)[はじめ])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：ゆるい谷 E = x² と急な谷 E = 4x²（エネルギーの単位は k_BT）。点は、起こりやすさで11等分した代表の位置（標準正規分布の分位点）
// 高さ（エネルギー）は、どちらの谷でも同じ q²/2。平均の高さ 1/2 に破線
#let q41 = (0, 0.2299, 0.4728, 0.7479, 1.0968, 1.6906)
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 1.35
  let sx = 1.75
  let ytop = 1.62
  line((-2.6, 0.5 * sy), (8.4, 0.5 * sy), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"))
  content((8.5, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.red, w: 1.7cm, al: left)[平均の高さは\ 同じ $1/2 k_upright(B) T$])
  for (ox, a, head) in ((0, 1, [ゆるい谷]), (5.8, 4, [急な谷（4倍急）])) {
    group({
      translate((ox, 0))
      let xm = calc.sqrt(ytop / a)
      line(..range(0, 81).map(i => { let x = -xm + 2 * xm * i / 80; (x * sx, a * x * x * sy) }), stroke: 1.2pt + c.sub)
      let sig = calc.sqrt(1 / (2 * a))
      for q in q41 {
        for s in (if q == 0 { (1,) } else { (1, -1) }) {
          let x = s * q * sig
          circle((x * sx, a * x * x * sy + 0.0), radius: 0.075, fill: c.blue, stroke: none)
          line((x * sx, -0.18), (x * sx, -0.32), stroke: 0.9pt + c.blue)
        }
      }
      line((-2.4, -0.25), (2.4, -0.25), stroke: (paint: c.sub, thickness: 0.4pt))
      let xe = q41.last() * sig * sx
      line((-xe, -0.52), (xe, -0.52), stroke: 0.6pt + c.sub, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
      content((0, -0.62), anchor: "north", lab(size: 8pt)[#if a == 1 [位置の広がり] else [広がりは半分]])
      content((0, ytop * sy + 0.22), anchor: "south", text(size: 8.5pt, weight: "bold", head))
    })
  }
})

// 図4.2：2原子分子の動き（本編 第36巻 図5.1 と同じ絵）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let mol(cx, cy) = {
    line((cx - 0.45, cy), (cx + 0.45, cy), stroke: 1.2pt + c.sub)
    circle((cx - 0.45, cy), radius: 0.22, fill: c.blue-l, stroke: 0.8pt + c.blue)
    circle((cx + 0.45, cy), radius: 0.22, fill: c.blue-l, stroke: 0.8pt + c.blue)
  }
  let mk = (end: "stealth", fill: c.orange, scale: 0.45)
  mol(1.0, 1.0)
  for (dx, dy) in ((0.95, 0), (0, 0.95), (-0.55, -0.55)) {
    line((1.0, 1.0), (1.0 + dx, 1.0 + dy), stroke: 0.9pt + c.orange, mark: mk)
  }
  content((1.0, -0.1), anchor: "north", lab(size: 8.5pt)[飛ぶ：3項])
  line((5.0, 0.2), (5.0, 1.9), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  mol(5.0, 1.0)
  arc((5.0, 1.68), start: 200deg, stop: 500deg, radius: (0.32, 0.1), anchor: "origin", stroke: 0.9pt + c.orange, mark: mk)
  arc((5.0, 1.0), start: 20deg, stop: 62deg, radius: 0.78, anchor: "origin", stroke: 0.9pt + c.orange, mark: mk)
  arc((5.0, 1.0), start: 200deg, stop: 242deg, radius: 0.78, anchor: "origin", stroke: 0.9pt + c.orange, mark: mk)
  content((5.0, -0.1), anchor: "north", lab(size: 8.5pt)[回る：2項])
  for k in range(0, 6) {
    let x0 = 8.65 + k * 0.13
    line((x0, 1.0), (x0 + 0.065, 1.13), (x0 + 0.13, 1.0), stroke: 0.7pt + c.sub)
  }
  circle((8.55, 1.0), radius: 0.22, fill: c.blue-l, stroke: 0.8pt + c.blue)
  circle((9.52, 1.0), radius: 0.22, fill: c.blue-l, stroke: 0.8pt + c.blue)
  line((8.2, 1.45), (7.7, 1.45), stroke: 0.9pt + c.orange, mark: mk)
  line((9.87, 1.45), (10.37, 1.45), stroke: 0.9pt + c.orange, mark: mk)
  content((9.03, -0.1), anchor: "north", lab(size: 8.5pt)[のびちぢみする（振動）：2項])
})

// 図4.3：左：段の低いはしごと高いはしご（k_BT の長さの矢印つき）。右：段の間隔 ε のエネルギーをとる振動の熱容量（本編 第36巻 図6.4 と同じ曲線）
// C/k_B = x² eˣ/(eˣ − 1)²、x = ε/(k_BT)。低い段は k_BT = 2.5 ε、高い段は k_BT = ε/6
#let C43(t) = { let x = 1 / t; x * x * calc.exp(-x) / calc.pow(1 - calc.exp(-x), 2) }
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let kt = 0.38
  let top = 2.4
  for (x, t, n) in ((0.0, 2.5, 16), (2.5, 1 / 6, 1)) {
    let e = kt / t
    for k in range(n + 1) { line((x, k * e), (x + 0.8, k * e), stroke: 0.9pt + c.sub) }
    line((x, 0), (x, top), stroke: 0.6pt + c.line)
    line((x + 0.8, 0), (x + 0.8, top), stroke: 0.6pt + c.line)
    line((x + 1.05, 0), (x + 1.05, kt), stroke: 1.4pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.5))
    content((x + 1.15, kt / 2), anchor: "west", lab(size: 8pt, fill: c.orange)[$k_upright(B) T$])
  }
  content((0.4, -0.12), anchor: "north", lab(size: 8pt)[段が低い])
  content((2.9, -0.12), anchor: "north", lab(size: 8pt)[段が高い])
  // 右の曲線
  let ox = 6.4
  let (sx, sy) = (2.1, 1.8)
  line((ox, 0), (ox + 2.85 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, 0), (ox, 1.32 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, 1.35 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[熱容量（等分配則の値を1とする）])
  content((ox + 1.45 * sx, -0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[$k_upright(B) T$ は、段の高さの何倍か])
  for (v, t) in ((1, [1]), (2, [2])) {
    line((ox + v * sx, -0.06), (ox + v * sx, 0.06), stroke: 0.5pt + c.sub)
    content((ox + v * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  content((ox - 0.1, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  content((ox - 0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[1])
  line((ox, sy), (ox + 2.7 * sx, sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line(..range(0, 161).map(i => { let t = 0.05 + 2.6 * i / 160; (ox + t * sx, C43(t) * sy) }), stroke: 1.3pt + c.blue)
  for (t, name, pos, an) in ((2.5, [段が低い：\ まるごと受け取る], (ox + 2.5 * sx, C43(2.5) * sy - 0.2), "north"), (1 / 6, [段が高い：\ ほとんど受け取れない], (ox + 0.42 * sx, 0.5), "west")) {
    circle((ox + t * sx, C43(t) * sy), radius: 0.075, fill: c.red, stroke: none)
    content(pos, anchor: an, lab(size: 8pt, fill: c.red, w: 2.9cm, al: if an == "north" { center } else { left })[#name])
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：窒素の分子の速さの分布（本編 第36巻 図7.1 と同じ式・同じ色）。300 K の平均 476 m/s と、その2倍より速い部分（1.7%）
#let F51(v, t) = {
  let a = 4.65e-26 / (2 * 1.381e-23 * t)
  4 * calc.pi * v * v * calc.pow(a / calc.pi, 1.5) * calc.exp(-a * v * v) * 1000
}
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.0056
  let sy = 1.35
  // 2倍より速い部分
  line((952 * sx, 0), ..range(0, 41).map(i => { let v = 952 + 548 * i / 40; (v * sx, F51(v, 300) * sy) }), (1500 * sx, 0), close: true, fill: c.blue.lighten(35%), stroke: none)
  line((0, 0), (1720 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  line((0, 0), (0, 2.25 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((1735 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[速さ（m/s）])
  content((0, 2.28 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[分子の割合])
  for v in (500, 1000, 1500) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#v])
  }
  content((-0.08, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  fplot(v => F51(v, 1000), 0, 1650, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.orange)
  fplot(v => F51(v, 300), 0, 1650, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  line((476 * sx, 0), (476 * sx, F51(476, 300) * sy), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  content((500 * sx, 2.08 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[300 K（平均 476 m/s）])
  content((790 * sx, 1.18 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[1000 K])
  line((1000 * sx, 0.06 * sy), (1110 * sx, 1.5 * sy), stroke: 0.5pt + c.blue)
  content((1120 * sx, 1.6 * sy), anchor: "west", lab(size: 8pt, fill: c.blue, w: 3.3cm, al: left)[平均の2倍より速い\ 分子（300 K で 1.7%）])
})

// 図5.3：濃い気体と薄い気体の道すじ。相手の数は 40個と 20個、1歩の長さの平均は 0.61 cm と 1.24 cm（座標は種を決めて一度だけ作った）
#let path-a = ((2.44, 2.44), (1.93, 2.55), (1.85, 2.12), (2.17, 2.00), (2.21, 1.14), (2.81, 0.82), (3.19, 1.39), (3.61, 1.48), (4.16, 1.07), (4.99, 1.33), (5.17, 1.98), (4.84, 2.07), (4.92, 2.75), (4.37, 2.36), (3.86, 2.73))
#let mol-a = ((1.85, 2.65), (1.74, 2.05), (2.28, 2.08), (2.10, 1.07), (2.85, 0.70), (3.12, 1.50), (3.64, 1.61), (4.14, 0.94), (5.08, 1.23), (5.28, 2.05), (4.73, 2.00), (4.99, 2.86), (4.36, 2.23), (5.06, 0.52), (2.68, 2.84), (4.80, 1.59), (1.25, 1.34), (2.41, 0.23), (3.14, 1.94), (3.28, 0.29), (2.90, 2.50), (1.10, 1.78), (2.23, 2.94), (2.46, 0.71), (0.19, 2.90), (3.76, 0.42), (3.27, 2.85), (3.61, 2.48), (3.70, 2.97), (1.12, 2.54), (0.99, 0.61), (1.99, 0.63), (0.69, 0.34), (0.38, 0.84), (1.69, 0.21), (3.56, 1.21), (0.75, 2.81), (1.57, 1.09), (0.66, 1.27), (4.55, 2.81))
#let path-b = ((3.84, 1.91), (4.77, 1.42), (4.42, 0.63), (3.75, 2.02), (2.60, 1.56), (1.78, 2.88), (0.78, 1.70), (0.91, 0.84))
#let mol-b = ((4.89, 1.46), (4.43, 0.50), (3.80, 2.14), (2.56, 1.44), (1.79, 3.01), (0.66, 1.73), (1.02, 0.31), (3.26, 0.50), (4.88, 0.50), (3.92, 2.90), (2.69, 0.72), (2.31, 2.60), (5.29, 3.00), (0.61, 0.58), (1.66, 1.31), (1.81, 2.08), (4.45, 2.40), (2.25, 0.52), (3.78, 0.71), (0.41, 0.92))
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (ox, p, m, head, foot) in (
    (0, path-a, mol-a, [濃い気体], [運び手は多いが、1歩が短い]),
    (6.5, path-b, mol-b, [薄い気体（濃さが半分）], [運び手は半分、1歩は2倍]),
  ) {
    group({
      translate((ox, 0))
      rect((0, 0), (5.6, 3.2), fill: white, stroke: 0.6pt + c.line)
      for q in m { circle(q, radius: 0.12, fill: c.gray-l, stroke: 0.6pt + c.sub) }
      line(..p, stroke: 1.1pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.55))
      circle(p.at(0), radius: 0.09, fill: c.blue, stroke: none)
      content((2.8, 3.32), anchor: "south", text(size: 8.5pt, weight: "bold", head))
      content((2.8, -0.12), anchor: "north", lab(size: 8.5pt)[#foot])
    })
  }
})

// 図5.4：水の中の粒。沈む流れ（橙）と広がる流れ（緑）がつり合う（本編 第36巻 図8.2 と同じ絵・同じ色）
#let fig54 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (3.2, 3.4), fill: c.blue-l, stroke: 0.8pt + c.ink)
  let rows = ((0.25, 9), (0.65, 7), (1.05, 5), (1.45, 4), (1.85, 3), (2.25, 2), (2.65, 1), (3.05, 1))
  for (y, k) in rows {
    for j in range(0, k) {
      let x = 0.25 + (j + 0.5) * 2.7 / k + 0.06 * calc.rem(j * 7 + int(y * 10), 3)
      circle((x, y), radius: 0.055, fill: c.ink, stroke: none)
    }
  }
  line((3.75, 3.0), (3.75, 1.9), stroke: 1.3pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.55))
  content((3.95, 2.45), anchor: "west", lab(size: 8.5pt, fill: c.orange, w: 5.6cm, al: left)[重力で沈む流れ\ （押したときの動きやすさで決まる）])
  line((3.75, 0.4), (3.75, 1.5), stroke: 1.3pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.55))
  content((3.95, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.green, w: 5.6cm, al: left)[でたらめな歩みで広がる流れ\ （拡散係数 $D$ で決まる）])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：1辺 3 nm の見えない立方体の中の分子の数。左：4つの瞬間（0、1、0、2個）、右：割合（平均 0.66 のポアソン分布）
#let snaps = (
  ((0.20, 1.45), (1.48, 0.30)),
  ((0.86, 0.80), (1.52, 1.10), (0.35, 0.18)),
  ((0.18, 0.62), (1.20, 1.52)),
  ((0.62, 0.62), (1.08, 1.02), (1.50, 0.20)),
)
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (i, s) in snaps.enumerate() {
    let ox = i * 1.95
    group({
      translate((ox, 0.35))
      rect((0, 0), (1.7, 1.7), fill: c.orange-l, stroke: 0.5pt + c.line)
      rect((0.4, 0.4), (1.3, 1.3), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
      let k = 0
      for p in s {
        let inside = p.at(0) > 0.4 and p.at(0) < 1.3 and p.at(1) > 0.4 and p.at(1) < 1.3
        if inside { k += 1 }
        circle(p, radius: 0.075, fill: if inside { c.blue } else { c.orange }, stroke: none)
      }
      content((0.85, -0.12), anchor: "north", lab(size: 8.5pt)[#k 個])
    })
  }
  content((3.77, 2.2), anchor: "south", text(size: 8.5pt, weight: "bold")[4つの瞬間])
  let ox = 8.75
  let sy = 3.2
  line((ox - 0.15, 0.35), (ox + 3.9, 0.35), stroke: 0.6pt + c.sub)
  for (k, p, t, name) in ((0, 0.52, [52%], [0個]), (1, 0.34, [34%], [1個]), (2, 0.14, [14%], [2個以上])) {
    let x = ox + 0.6 + k * 1.3
    rect((x - 0.36, 0.35), (x + 0.36, 0.35 + p * sy), fill: c.blue-l, stroke: 0.8pt + c.blue)
    content((x, 0.35 + p * sy + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.blue)[#t])
    content((x, 0.23), anchor: "north", lab(size: 8.5pt)[#name])
  }
})

// 図6.2：席に分子がついている割合 θ = P/(P + P₀)（本編 第36巻 図9.3 と同じ曲線、横軸は対数）
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.7
  let sy = 2.1
  let x0 = -2
  let th(u) = 1 / (1 + calc.pow(10, -(u + x0)))
  line((0, 0), (4.3 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  line((0, 0), (0, 1.15 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((4.35 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[気体の圧力 $P \/ P_0$])
  content((0, 1.18 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[埋まった席の割合])
  for (k, t) in ((0, [0.01]), (1, [0.1]), (2, [1]), (3, [10]), (4, [100])) {
    line((k * sx, 0), (k * sx, -0.08), stroke: 0.5pt + c.sub)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  for (v, t) in ((0.5, [0.5]), (1.0, [1])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  line((0, sy), (4.1 * sx, sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dotted"))
  line(..range(0, 83).map(j => { let u = j * 0.05; (u * sx, th(u) * sy) }), stroke: 1.3pt + c.blue)
  for (u, t, an, dx, dy) in ((2, [$P_0$ で半分], "north-west", 0.12, -0.02), (2 + calc.log(9), [$9 P_0$ で9割], "north-west", 0.12, -0.08)) {
    circle((u * sx, th(u) * sy), radius: 0.07, fill: c.blue, stroke: none)
    content((u * sx + dx, th(u) * sy + dy), anchor: an, lab(size: 8pt, fill: c.blue)[#t])
  }
})

// 図5.2　1歩を平均自由行程にそろえた平面の例。実際の行程の長さは一定ではない。
#let path52 = ((0, 0), (0, 1), (1, 1), (1, 2), (2, 2), (3, 2), (3, 1), (4, 1), (4, 0))
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pts = path52.map(p => (p.first() * 1.12, p.last() * 1.12))
  line(..pts, stroke: 1.35pt + c.blue)
  for p in pts { circle(p, radius: 0.075, fill: c.blue, stroke: none) }
  line(pts.first(), pts.last(), stroke: (paint: c.ink, dash: "dashed", thickness: 1pt))
  content((-0.2, 0), anchor: "east", lab()[始点])
  content((4.68, 0), anchor: "west", lab()[終点])
  content((2.24, 1.08), lab(fill: c.blue)[1歩の長さ])
  content((2.24, 0.63), lab(fill: c.blue)[67 nm])
  content((6.22, 1.8), anchor: "west", lab(fill: c.blue)[折れ線に沿った道のり])
  content((6.22, 1.37), anchor: "west", lab()[$8 times 67 = 536$~nm])
  content((6.22, 0.74), anchor: "west", lab()[始点から終点までの距離])
  content((6.22, 0.31), anchor: "west", lab()[$4 times 67 = 268$~nm])
})

// 図6.3　数密度は 2.45×10²⁵ m⁻³。箱ごとに平均と相対標準偏差を同じ印で示す。
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let means = (3e-9, 1e-3).map(d => 2.45e25 * calc.pow(d, 3))
  let mark(x, y, i) = {
    if i == 0 {
      circle((x, y), radius: 0.105, fill: c.blue, stroke: none)
    } else {
      rect((x - 0.1, y - 0.1), (x + 0.1, y + 0.1), fill: c.green, stroke: none)
    }
  }
  for (i, length) in ([3 nm], [1 mm]).enumerate() {
    let x = i * 2.6 + 3.7
    mark(x, 2.44, i)
    content((x + 0.26, 2.44), anchor: "west", lab()[1辺 #length])
  }
  for (y, title, left, step, values, labels, ticks) in (
    (1.32, [平均粒子数], -2, 5, means, ([0.66], [$2.45 times 10^16$]), ([$10^(-2)$], [$10^3$], [$10^8$], [$10^13$], [$10^18$])),
    (-0.3, [標準偏差 ÷ 平均], -10, 3, means.map(n => 1 / calc.sqrt(n)), ([1.23], [$6.4 times 10^(-9)$]), ([$10^(-10)$], [$10^(-7)$], [$10^(-4)$], [$10^(-1)$], [$10^2$])),
  ) {
    content((-0.67, y), anchor: "east", lab()[#title])
    line((0, y), (9.4, y), stroke: 0.75pt + c.ink)
    for (j, t) in ticks.enumerate() {
      let x = j * 2.35
      line((x, y - 0.085), (x, y + 0.085), stroke: 0.75pt + c.ink)
      content((x, y - 0.37), lab()[#t])
    }
    for (i, value) in values.enumerate() {
      let x = (calc.log(value) - left) / step * 2.35
      mark(x, y, i)
      content((x, y + 0.4), lab(fill: if i == 0 { c.blue } else { c.green })[#labels.at(i)])
    }
  }
})
