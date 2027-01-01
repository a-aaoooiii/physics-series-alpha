// 読み物第27巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r27.py で確かめる。
// 色の意味（章をまたいで同じ）：正・上へのずれ＝青（＋）、負・下へのずれ＝橙（−）、答えの曲線＝青、くらべる相手＝灰、
// 点の源・押す力・熱＝赤、端の条件・道の札＝紫、点に分ける道＝緑（見取り図だけ）。白黒でも読めるように、＋と−の印と線の種類も変える。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、各章の関係を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, align(center, { set par(leading: 0.55em, first-line-indent: 0em, justify: false); body }))
  }
  let ttl(col, t) = text(size: 9.5pt, weight: "bold", fill: col, t)
  let sm(t) = text(size: 8pt, fill: c.ink, t)
  let S = (0, 0)
  let K = (6.1, 1.75)
  let G = (6.1, -1.75)
  let A = (12.0, 0)
  let (ws, hs) = (1.35, 0.95)
  let (wk, hk) = (1.95, 0.72)
  let (wa, ha) = (0.95, 0.62)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  // 道（太い線）は矢印の下に敷く
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((0.6, hs), (0.6, K.at(1)), (K.at(0) - wk, K.at(1)), stroke: rt)
    line((K.at(0) + wk, K.at(1)), (A.at(0), K.at(1)), (A.at(0), ha), stroke: rt)
    line((0.6, -hs), (0.6, G.at(1)), (G.at(0) - wk, G.at(1)), stroke: rt)
    line((G.at(0) + wk, G.at(1)), (A.at(0), G.at(1)), (A.at(0), -ha), stroke: rt)
    line((K.at(0), K.at(1) - hk), (G.at(0), G.at(1) + hk), stroke: rt)
  }
  node(S, ws, hs, [#ttl(c.ink)[源のある方程式]\ #ttl(c.ink)[＋ 端の条件]\ #sm[弦・膜・球・波]], c.sub, c.gray-l)
  node(K, wk, hk, [#ttl(c.blue)[端に合う部品]\ #sm[$Y_(l m)$、$J_m$、$H_n$ と固有値 $lambda_n$]], c.blue, c.blue-l)
  node(G, wk, hk, [#ttl(c.green)[グリーン関数 $G$]\ #sm[三角形、$1 \/ (4 pi r)$、広がる殻]], c.green, c.green-l)
  node(A, wa, ha, ttl(c.purple)[答え], c.purple, c.purple-l)
  // 上の道
  line((0.6, hs + 0.06), (0.6, K.at(1)), (K.at(0) - wk - 0.06, K.at(1)), stroke: st, mark: mk)
  content((2.38, K.at(1) + 0.16), anchor: "south", lab(size: 8.5pt)[形に分ける])
  line((K.at(0) + wk + 0.06, K.at(1)), (A.at(0), K.at(1)), (A.at(0), ha + 0.06), stroke: st, mark: mk)
  content((10.05, K.at(1) + 0.16), anchor: "south", lab(size: 8.5pt)[割合を取り出し、足す])
  // 下の道
  line((0.6, -hs - 0.06), (0.6, G.at(1)), (G.at(0) - wk - 0.06, G.at(1)), stroke: st, mark: mk)
  content((2.38, G.at(1) - 0.16), anchor: "north", lab(size: 8.5pt)[点に分ける])
  line((G.at(0) + wk + 0.06, G.at(1)), (A.at(0), G.at(1)), (A.at(0), -ha - 0.06), stroke: st, mark: mk)
  content((10.05, G.at(1) - 0.16), anchor: "north", lab(size: 8.5pt)[源の強さをかけ、足す])
  // 札（直交）
  content((K.at(0), K.at(1) + hk + 0.1), anchor: "south", lab(size: 8.5pt, fill: c.blue)[端に何も残らなければ、互いに直交])
  // 橋
  line((K.at(0), K.at(1) - hk - 0.06), (G.at(0), G.at(1) + hk + 0.06), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.5))
  content((K.at(0) + (if route { 0.42 } else { 0.14 }), 0), anchor: "west", lab(size: 8.5pt)[部品を全部足すと、点になる])
  // 章の番号
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((3.26, 1.28), 1)
    tag((3.3, 2.72), 2)
    tag((3.74, 1.28), 3)
    tag((3.26, -1.28), 4)
    tag((3.74, -1.28), 5)
    tag((6.1, 0), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 球面を平面に写して描く道具（第1章）─────────────────
// 見る向き：方位角 pv、水平から上へ ev だけ上がったところから見る（平行に写す）
#let sph-view(pv, ev) = {
  let (sp, cp, se, ce) = (calc.sin(pv), calc.cos(pv), calc.sin(ev), calc.cos(ev))
  // 天頂角 th・方位角 ph の点 → (横, 縦, 手前への深さ)
  (th, ph) => {
    let (x, y, z) = (calc.sin(th) * calc.cos(ph), calc.sin(th) * calc.sin(ph), calc.cos(th))
    (-sp * x + cp * y, -se * cp * x - se * sp * y + ce * z, ce * cp * x + ce * sp * y + se * z)
  }
}
// 裏側の点は、輪郭の円の上へ寄せる
#let limb(p, R) = {
  if p.at(2) >= 0 { (R * p.at(0), R * p.at(1)) } else {
    let n = calc.max(calc.sqrt(p.at(0) * p.at(0) + p.at(1) * p.at(1)), 1e-6)
    (R * p.at(0) / n, R * p.at(1) / n)
  }
}
// 球面の小さな升（天頂角 t0〜t1、方位角 p0〜p1）を、col で塗る
#let sph-cell(V, R, o, t0, t1, p0, p1, col, nt: 4) = {
  let a = range(nt + 1).map(i => V(t0 + (t1 - t0) * i / nt, p0))
  let b = range(nt + 1).map(i => V(t1 + (t0 - t1) * i / nt, p1))
  let ps = a + b
  if ps.any(p => p.at(2) > 0) {
    let q = ps.map(p => { let (x, y) = limb(p, R); (o.at(0) + x, o.at(1) + y) })
    cetz.draw.line(..q, close: true, fill: col, stroke: 0.25pt + col)
  }
}
// 球面の上の線（g：0〜1 → (th, ph)）の、見えている部分だけを引く
#let sph-line(V, R, o, g, n: 72, ..st) = {
  let seg = ()
  for i in range(n + 1) {
    let (th, ph) = g(i / n)
    let p = V(th, ph)
    if p.at(2) >= -0.005 { seg.push((o.at(0) + R * p.at(0), o.at(1) + R * p.at(1))) } else {
      if seg.len() > 1 { cetz.draw.line(..seg, ..st) }
      seg = ()
    }
  }
  if seg.len() > 1 { cetz.draw.line(..seg, ..st) }
}

// ── 第1章 ─────────────────────────────────────────────
// 図1.2：Y_lm の実部の符号。符号は (−1)^m P_l^m(cos θ) cos mφ と同じ
#let PLM = (
  "10": x => x, "11": x => calc.sqrt(1 - x * x),
  "20": x => (3 * x * x - 1) / 2, "21": x => 3 * x * calc.sqrt(1 - x * x), "22": x => 3 * (1 - x * x),
  "30": x => (5 * x * x * x - 3 * x) / 2, "31": x => 1.5 * (5 * x * x - 1) * calc.sqrt(1 - x * x),
  "32": x => 15 * x * (1 - x * x), "33": x => 15 * calc.pow(1 - x * x, 1.5),
)
// 緯度の向きの境目（天頂角、度）
#let NODES = (
  "10": (90,), "11": (), "20": (54.7356, 125.2644), "21": (90,), "22": (),
  "30": (39.2315, 90, 140.7685), "31": (63.4349, 116.5651), "32": (90,), "33": (),
)
#let ylm-ball(l, m, R: 0.78) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let V = sph-view(-62deg, 22deg)
  let key = str(l) + str(m)
  let P = PLM.at(key)
  let tz = NODES.at(key)
  let o = (0, 0)
  let (pc, nc) = (c.blue.lighten(68%), c.orange.lighten(62%))
  // 軸（北極の先）
  let np = V(0deg, 0deg)
  circle(o, radius: R, fill: pc, stroke: none)
  // 負のところだけを、細い縦の帯で塗り重ねる
  let tb = (0,) + tz + (180,)
  let sgn = calc.pow(-1, m)
  let nstrip = 60
  for i in range(tb.len() - 1) {
    let (ta, te) = (tb.at(i), tb.at(i + 1))
    let nchunk = calc.ceil((te - ta) / 45)
    for j in range(nstrip) {
      let (pa, pe) = (j * 360 / nstrip, (j + 1) * 360 / nstrip)
      let v = sgn * P(calc.cos((ta + te) / 2 * 1deg)) * calc.cos(m * (pa + pe) / 2 * 1deg)
      if v < 0 {
        for q in range(nchunk) {
          let (t0, t1) = (ta + (te - ta) * q / nchunk, ta + (te - ta) * (q + 1) / nchunk)
          sph-cell(V, R, o, t0 * 1deg, t1 * 1deg, pa * 1deg, pe * 1deg, nc)
        }
      }
    }
  }
  // 境目の線
  let ls = (paint: c.ink, thickness: 0.8pt)
  for t in tz { sph-line(V, R, o, s => (t * 1deg, s * 360deg), stroke: ls) }
  for q in range(2 * m) {
    let ph = (90 + 180 * q) / m
    sph-line(V, R, o, s => (s * 180deg, ph * 1deg), n: 40, stroke: ls)
  }
  circle(o, radius: R, stroke: 0.9pt + c.ink)
  line((R * np.at(0), R * np.at(1)), (1.28 * R * np.at(0), 1.28 * R * np.at(1)), stroke: 0.9pt + c.sub)
  // ＋と−の印（見えている領域のまん中）
  let pcs = if m == 0 { (-62,) } else { range(2 * m).map(q => 180 * q / m) }
  for i in range(tb.len() - 1) {
    let tm = if m == 0 and tz.len() > 0 and i == 0 { tb.at(1) * 0.45 } else { (tb.at(i) + tb.at(i + 1)) / 2 }
    for pc0 in pcs {
      // 印は、領域の中で、見ている向き（−62°）にいちばん近いところへ寄せる
      let ph = if m == 0 { pc0 } else {
        let hw = 50 / m
        let d = calc.rem-euclid(-62 - pc0 + 180, 360) - 180
        pc0 + calc.max(-hw, calc.min(hw, d))
      }
      let p = V(tm * 1deg, ph * 1deg)
      if p.at(2) > 0.45 {
        let v = sgn * P(calc.cos(tm * 1deg)) * calc.cos(m * ph * 1deg)
        content((R * p.at(0), R * p.at(1)), text(size: 9pt, weight: "bold", fill: if v > 0 { c.blue } else { c.orange }, if v > 0 [$+$] else [$-$]))
      }
    }
  }
})
#let fig12 = {
  let cell(l, m) = if m > l { [] } else { stack(dir: ttb, spacing: 4pt, ylm-ball(l, m), lab(size: 8pt)[$l = #l$、$m = #m$]) }
  grid(columns: (2.55cm,) * 4, column-gutter: 0.45cm, row-gutter: 6pt, align: center + bottom,
    ..range(1, 4).map(l => range(4).map(m => cell(l, m))).flatten())
}

// 図1.1：球面の値 90x²（V）を、平均 30 と、l = 2 の2つの部品に分ける
#let F12 = (
  (th, ph) => 90 * calc.pow(calc.sin(th) * calc.cos(ph), 2),
  (th, ph) => 30,
  (th, ph) => -15 * (3 * calc.pow(calc.cos(th), 2) - 1),
  (th, ph) => 45 * calc.pow(calc.sin(th), 2) * calc.cos(2 * ph),
)
#let shade(v) = {
  let t = calc.min(calc.abs(v) / 90, 1)
  let k = 100% - 6% - t * 68%
  if v >= 0 { c.blue.lighten(k) } else { c.orange.lighten(100% - 14% - t * 90%) }
}
#let val-ball(f, vals, R: 1.12) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let V = sph-view(45deg, 28deg)
  let o = (0, 0)
  let (nt, np) = (24, 48)
  for i in range(nt) {
    for j in range(np) {
      let (t0, t1) = (i * 180deg / nt, (i + 1) * 180deg / nt)
      let (p0, p1) = (j * 360deg / np, (j + 1) * 360deg / np)
      sph-cell(V, R, o, t0, t1, p0, p1, shade(f((t0 + t1) / 2, (p0 + p1) / 2)), nt: 2)
    }
  }
  circle(o, radius: R, stroke: 0.9pt + c.ink)
  // 前（x の向き）、横（y の向き）、上（z の向き）の点
  for (k, q) in ((90deg, 0deg), (90deg, 90deg), (0deg, 0deg)).enumerate() {
    let p = V(..q)
    let a = (R * p.at(0), R * p.at(1))
    circle(a, radius: 0.045, fill: c.ink, stroke: none)
    let b = if k == 2 { (a.at(0), a.at(1) - 0.09) } else { (a.at(0) * 0.68, a.at(1) + 0.09) }
    content(b, anchor: if k == 2 { "north" } else { "south" }, text(size: 8.5pt, weight: "bold", fill: c.ink, vals.at(k)))
  }
})
#let fig11 = {
  let sym(s) = text(size: 13pt, weight: "bold", fill: c.sub, s)
  grid(columns: (2.5cm, 0.55cm, 2.5cm, 0.55cm, 2.5cm, 0.55cm, 2.5cm), row-gutter: 5pt, align: center + horizon,
    val-ball(F12.at(0), ([前 90], [横 0], [上 0])), sym("="),
    val-ball(F12.at(1), ([30], [30], [30])), sym("+"),
    val-ball(F12.at(2), ([15], [15], [−30])), sym("+"),
    val-ball(F12.at(3), ([45], [−45], [0])),
    lab(size: 8.5pt)[球面の値（V）], [], lab(size: 8.5pt)[$l = 0$（平均）], [], lab(size: 8.5pt)[$l = 2$、$m = 0$], [], lab(size: 8.5pt)[$l = 2$、$m = plus.minus 2$],
  )
}

// ── 第2章 ─────────────────────────────────────────────
// 壁（両端のとめ具）
#let peg(p, h: 0.22) = {
  cetz.draw.line((p.at(0), p.at(1) - h), (p.at(0), p.at(1) + h), stroke: 1.6pt + c.sub)
}
// 図2.1：3つのおもりをつけた弦の、3つの形。高さは (1, √2, 1)、(1, 0, −1)、(1, −√2, 1)。うすい線は A sin(nπx)（A = √2、1、√2）
#let MODES21 = ((1, calc.sqrt(2), 1), (1, 0, -1), (1, -calc.sqrt(2), 1))
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, s) = (3.4, 0.62)
  for (k, md) in MODES21.enumerate() {
    let ox = k * (W + 1.15)
    let P(i, h) = (ox + W * i / 4, h * s)
    line((ox, 0), (ox + W, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    curve(t => (ox + W * t, s * (calc.sqrt(2), 1, calc.sqrt(2)).at(k) * calc.sin((k + 1) * calc.pi * t)), 0, 1, n: 60, stroke: (paint: c.blue.lighten(60%), thickness: 2.4pt))
    line((ox, 0), P(1, md.at(0)), P(2, md.at(1)), P(3, md.at(2)), (ox + W, 0), stroke: (paint: c.ink, thickness: 0.9pt))
    peg((ox, 0))
    peg((ox + W, 0))
    for i in range(3) {
      let h = md.at(i)
      circle(P(i + 1, h), radius: 0.11, fill: if h > 0.01 { c.blue } else if h < -0.01 { c.orange } else { c.sub }, stroke: none)
      content((ox + W * (i + 1) / 4, -1.45), anchor: "base", lab(size: 8.5pt)[#([$1$], if k == 0 [$sqrt(2)$] else if k == 1 [$0$] else [$-sqrt(2)$], if k == 1 [$-1$] else [$1$]).at(i)])
    }
    content((ox + W / 2, -1.68), anchor: "north", lab(size: 8.5pt, fill: c.purple)[操作すると #("約 0.59 倍", "2 倍", "約 3.41 倍").at(k)])
  }
  content((-0.05, -1.45), anchor: "base-east", lab(size: 8.5pt, fill: c.sub)[高さ])
})

// 図2.2：端に何も残らない、3つの端。左：固定、中：上下に自由な輪、右：円の中心（輪の長さが0に縮む）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let gap = 4.6
  // 固定した端
  let sh(ox, t) = content((ox + 1.35, 1.72), anchor: "south", text(size: 9pt, weight: "bold", t))
  sh(0, [固定した端])
  curve(t => (t * 2.7, 1.15 * calc.sin(calc.pi / 2 * (2.7 - t * 2.7) / 2.7 * 1.0)), 0, 1, n: 40, stroke: 1.3pt + c.blue)
  line((0, 0), (2.7, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  peg((2.7, 0), h: 0.4)
  circle((2.7, 0), radius: 0.07, fill: c.red, stroke: none)
  content((1.35, -0.55), anchor: "north", lab(size: 8.5pt, fill: c.purple)[値が0])
  // 自由な端
  sh(gap, [上下に自由な端])
  curve(t => (gap + t * 2.7, 1.15 * calc.sin(calc.pi / 2 * t)), 0, 1, n: 40, stroke: 1.3pt + c.blue)
  line((gap, 0), (gap + 2.7, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  line((gap + 2.7, -0.4), (gap + 2.7, 1.6), stroke: 1.6pt + c.sub)
  circle((gap + 2.7, 1.15), radius: 0.12, fill: white, stroke: 1.3pt + c.red)
  line((gap + 1.95, 1.15), (gap + 2.55, 1.15), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  content((gap + 1.35, -0.55), anchor: "north", lab(size: 8.5pt, fill: c.purple)[傾きが0])
  // 円の中心
  sh(2 * gap, [円の中心])
  for r in (0.92, 0.66, 0.4, 0.18) { circle((2 * gap + 1.35, 0.58), radius: r, stroke: (paint: c.blue, thickness: 0.5pt + r * 0.9pt)) }
  circle((2 * gap + 1.35, 0.58), radius: 0.07, fill: c.red, stroke: none)
  content((2 * gap + 1.35, -0.55), anchor: "north", lab(size: 8.5pt, fill: c.purple)[輪の長さが0])
})

// 図2.3：まん中のおもりだけ質量が2倍。形は (1, 1.618, 1) と (1, −0.618, 1)
#let GR = (1 + calc.sqrt(5)) / 2
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, s) = (5.6, 0.62)
  let P(i, h) = (W * i / 4, h * s)
  line((0, 0), (W, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  for (md, dsh, col) in (((1, GR, 1), "solid", c.ink), ((1, 1 - GR, 1), "dashed", c.sub)) {
    line((0, 0), P(1, md.at(0)), P(2, md.at(1)), P(3, md.at(2)), (W, 0), stroke: (paint: col, thickness: 1pt, dash: dsh))
  }
  peg((0, 0))
  peg((W, 0))
  for i in (1, 3) { circle(P(i, 1), radius: 0.11, fill: c.blue, stroke: none) }
  circle(P(2, GR), radius: 0.17, fill: c.blue, stroke: none)
  circle(P(2, 1 - GR), radius: 0.17, fill: c.orange, stroke: none)
  content((W / 2, GR * s + 0.24), anchor: "south", lab(size: 8.5pt)[$1.618$])
  content((W / 2 + 0.28, (1 - GR) * s - 0.06), anchor: "west", lab(size: 8.5pt)[$-0.618$])
  content((W / 4 - 0.15, s + 0.05), anchor: "south-east", lab(size: 8.5pt)[$1$])
  content((3 * W / 4 + 0.15, s + 0.05), anchor: "south-west", lab(size: 8.5pt)[$1$])
  // 計算の表
  let rows = (
    (-1.0, [高さどうしの積], ([$1$], [$-1$], [$1$]), [足すと 1], c.red),
    (-1.5, [質量], ([$1$], [$2$], [$1$]), [], c.sub),
    (-2.0, [質量をかけた積], ([$1$], [$-2$], [$1$]), [足すと 0], c.blue),
  )
  line((-2.9, -0.72), (W + 1.9, -0.72), stroke: 0.5pt + c.line)
  line((-2.9, -1.76), (W + 1.9, -1.76), stroke: 0.5pt + c.line)
  for (y, nm, vs, sm, col) in rows {
    content((-0.3, y), anchor: "east", lab(size: 8.5pt)[#nm])
    for i in range(3) { content((W * (i + 1) / 4, y), lab(size: 8.5pt)[#vs.at(i)]) }
    content((W + 0.3, y), anchor: "west", text(size: 8.5pt, weight: "bold", fill: col, sm))
  }
})

// ── 第3章 ─────────────────────────────────────────────
// ベッセル関数 J_m(x)（級数。28項。x ≤ 10 で十分な精度）
#let besj(m, xv) = {
  let s = 0.0
  let term = if m == 0 { 1.0 } else { calc.pow(xv / 2, m) / calc.fact(m) }
  for k in range(0, 28) {
    s += term
    term = -term * (xv / 2) * (xv / 2) / ((k + 1) * (k + 1 + m))
  }
  s
}
#let sinc(x) = if calc.abs(x) < 1e-9 { 1.0 } else { calc.sin(x) / x }
// 図3.1：中心のまわりの波の形：弦 cos x（灰）、膜 J_0（青）、球 sin x / x（緑の破線）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.12, 1.35)
  xy-axes(x0: 0, x1: 10, y0: -1.0, y1: 1.05, sx: sx, sy: sy, xt: (), yt: (-1, 1), xl: [$x$], yl: [])
  fplot(x => calc.cos(x), 0, 10, sx: sx, sy: sy, n: 140, stroke: (paint: c.sub.lighten(35%), thickness: 1.1pt))
  fplot(sinc, 0, 10, sx: sx, sy: sy, n: 140, stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
  fplot(x => besj(0, x), 0, 10, sx: sx, sy: sy, n: 110, stroke: (paint: c.blue, thickness: 1.5pt))
  for (z, col) in ((1.5708, c.sub.lighten(35%)), (4.7124, c.sub.lighten(35%)), (7.8540, c.sub.lighten(35%)), (2.4048, c.blue), (5.5201, c.blue), (8.6537, c.blue), (3.1416, c.green), (6.2832, c.green), (9.4248, c.green)) {
    circle((z * sx, 0), radius: 0.055, fill: col, stroke: none)
  }
  for (z, t) in ((2.4048, [2.405]), (5.5201, [5.520]), (8.6537, [8.654])) {
    line((z * sx, -0.09), (z * sx, -1.02 * sy), stroke: (paint: c.blue, thickness: 0.4pt, dash: "dotted"))
    content((z * sx, -1.05 * sy), anchor: "north", lab(size: 8.5pt, fill: c.blue)[#t])
  }
  content((6.2832 * sx, 1.09 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[弦 $cos x$])
  content((7.62 * sx, 0.34 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[膜 $J_0 (x)$])
  content((1.42 * sx, 0.74 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.green)[球 $sin x \/ x$])
})

// 図3.2：弦と膜の振動数の比（数直線）と、上から見た膜の形
#let drum-at(o, m, nod, R: 0.6) = {
  import cetz.draw: *
  let radii = (1.0,) + nod.rev()
  let nb = radii.len()
  let nsec = if m == 0 { 1 } else { 2 * m }
  let (pc, nc) = (c.blue.lighten(68%), c.orange.lighten(62%))
  for (bi, rr) in radii.enumerate() {
    let rs = calc.pow(-1, nb - 1 - bi)
    for si in range(nsec) {
      let p0 = if m == 0 { 0 } else { -calc.pi / (2 * m) + si * calc.pi / m }
      let p1 = if m == 0 { 2 * calc.pi } else { p0 + calc.pi / m }
      let ss = if m == 0 { 1 } else { calc.pow(-1, si) }
      let up = rs * ss > 0
      let pts = range(0, 41).map(i => { let a = p0 + (p1 - p0) * i / 40; (o.at(0) + R * rr * calc.cos(a), o.at(1) + R * rr * calc.sin(a)) })
      if m == 0 { line(..pts, close: true, fill: if up { pc } else { nc }, stroke: none) } else { line(o, ..pts, close: true, fill: if up { pc } else { nc }, stroke: none) }
      let rin = if bi + 1 < nb { radii.at(bi + 1) } else { 0 }
      let rm = if rin > 0 { (rr + rin) / 2 } else if m == 0 { 0 } else { 0.55 * rr }
      let pm = if m == 0 { calc.pi / 2 } else { (p0 + p1) / 2 }
      content((o.at(0) + R * rm * calc.cos(pm), o.at(1) + R * rm * calc.sin(pm)), text(size: 8pt, weight: "bold", fill: if up { c.blue } else { c.orange }, if up [$+$] else [$-$]))
    }
  }
  for rr in nod { circle(o, radius: R * rr, stroke: 0.8pt + c.ink) }
  for k in range(m) {
    let a = calc.pi / (2 * m) + k * calc.pi / m
    line((o.at(0) + R * calc.cos(a), o.at(1) + R * calc.sin(a)), (o.at(0) - R * calc.cos(a), o.at(1) - R * calc.sin(a)), stroke: 0.8pt + c.ink)
  }
  circle(o, radius: R, stroke: 1pt + c.ink)
}
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.6
  let X(v) = (v - 0.75) * sx
  for (y, nm) in ((1.0, [弦]), (0, [膜])) {
    line((X(0.8), y), (X(4.12), y), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((X(0.8) - 0.12, y), anchor: "east", text(size: 9pt, weight: "bold", nm))
  }
  for k in range(1, 5) {
    circle((X(k), 1.0), radius: 0.075, fill: c.sub, stroke: none)
    content((X(k), 1.14), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$#k$])
    line((X(k), 0.9), (X(k), 0.0), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  }
  let ms = ((1, "1", 0, (), 1), (1.5933, "1.59", 1, (), 1.55), (2.1355, "2.14", 2, (), 1.97), (2.2954, "2.30", 0, (0.4357,), 2.37), (2.6531, "2.65", 3, (), 2.77), (2.9173, "2.92", 1, (0.5462,), 3.17))
  for (idx, (v, t, m, nod, xp)) in ms.enumerate() {
    circle((X(v), 0), radius: 0.075, fill: c.blue, stroke: none)
    line((X(v), -0.1), (X(xp), -0.42), stroke: (paint: c.blue, thickness: 0.5pt))
    content((X(xp), -0.45), anchor: "north", lab(size: 8.5pt, fill: c.blue)[#t])
    drum-at((X(xp), -1.55), m, nod)
    let rank = idx + 1
    content((X(xp), -2.44), lab([#rank;番], fill: c.sub))
  }
  content((X(4.17), 0), anchor: "north-west", lab(size: 8pt, fill: c.sub)[])
})

// 図3.3：−ψ″ + x²ψ = εψ を、x = 0 から ψ = 0、傾き1で解いた形（ε = 2.9、3、3.1）
#let shoot(e, x1: 3.6, h: 0.04) = {
  let (x, y, v) = (0.0, 0.0, 1.0)
  let out = ((0.0, 0.0),)
  let f(x, y) = (x * x - e) * y
  let n = int(calc.round(x1 / h))
  for i in range(n) {
    let (k1y, k1v) = (v, f(x, y))
    let (k2y, k2v) = (v + h / 2 * k1v, f(x + h / 2, y + h / 2 * k1y))
    let (k3y, k3v) = (v + h / 2 * k2v, f(x + h / 2, y + h / 2 * k2y))
    let (k4y, k4v) = (v + h * k3v, f(x + h, y + h * k3y))
    y += h / 6 * (k1y + 2 * k2y + 2 * k3y + k4y)
    v += h / 6 * (k1v + 2 * k2v + 2 * k3v + k4v)
    x += h
    if calc.abs(y) > 0.98 { break }
    out.push((x, y))
  }
  out
}
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.3, 1.55)
  rect((0, -0.98 * sy), (calc.sqrt(3) * sx, 0.98 * sy), fill: c.gray-l, stroke: none)
  xy-axes(x0: 0, x1: 3.7, y0: -0.9, y1: 0.95, sx: sx, sy: sy, xt: (1, 2, 3), yt: (), xl: [$x$], yl: [$psi$])
  for (e, col, d) in ((2.9, c.sub, "dashed"), (3.1, c.sub, "dotted")) {
    line(..shoot(e).map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: (paint: col, thickness: 1.3pt, dash: d))
  }
  fplot(x => x * calc.exp(-x * x / 2), 0, 3.6, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.6pt))
  content((3.62 * sx, 0.8 * sy), anchor: "west", lab(size: 8.5pt)[$epsilon = 2.9$：上へ外れる])
  content((3.62 * sx, -0.8 * sy), anchor: "west", lab(size: 8.5pt)[$epsilon = 3.1$：下へ外れる])
  content((3.62 * sx, 0.2), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$epsilon = 3$：0に近づく])
  content((0.86 * sx, -0.75 * sy), lab(size: 8.5pt, fill: c.sub)[波のように曲がる])
  content((1.74 * sx + 0.1, -0.75 * sy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[軸から離れるように曲がる])
})

// ── 第4章 ─────────────────────────────────────────────
// 弦：長さ 1 m、張力 100 N。1 N で押したときのずれ（mm）。両端を止めた場合と、右の端が上下に自由な場合
#let Gfix(x, xp) = 10 * (if x < xp { x * (1 - xp) } else { xp * (1 - x) })
#let Gfree(x, xp) = 10 * calc.min(x, xp)
// 図4.1：左は押す点を3か所に変えたとき、右は右の端を自由にしたとき
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.3, 0.95)
  xy-axes(x1: 1, y1: 2.9, sx: sx, sy: sy, xt: (0.25, 0.5, 0.75, 1), yt: (1, 2), xl: [$x$], yl: [ずれ（mm）], pad: 0.3)
  for (xp, col, d) in ((0.25, c.sub, "dashed"), (0.75, c.sub, "dotted"), (0.5, c.blue, "solid")) {
    line((0, 0), (xp * sx, Gfix(xp, xp) * sy), (sx, 0), stroke: (paint: col, thickness: if xp == 0.5 { 1.6pt } else { 1.2pt }, dash: d))
    arr((xp * sx, Gfix(xp, xp) * sy - 0.62), (xp * sx, Gfix(xp, xp) * sy - 0.06), color: c.red, w: 1.1pt)
  }
  content((0.5 * sx, 2.5 * sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[2.5])
  content((0.25 * sx - 0.08, 1.875 * sy + 0.02), anchor: "south-east", lab(size: 8.5pt, fill: c.sub)[1.875])
  content((0.75 * sx + 0.08, 1.875 * sy + 0.02), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[1.875])
  group({
    translate((7.6, 0))
    let (sx, sy) = (4.4, 0.5)
    xy-axes(x1: 1, y1: 5.5, sx: sx, sy: sy, xt: (0.5, 1), yt: (2.5, 5), xl: [$x$], yl: [ずれ（mm）], pad: 0.3)
    line((sx, -0.12), (sx, 5.6 * sy), stroke: 1.4pt + c.sub)
    line((0, 0), (0.5 * sx, 2.5 * sy), (sx, 0), stroke: (paint: c.sub, thickness: 1.2pt, dash: "dashed"))
    line((0, 0), (0.5 * sx, 5 * sy), (sx, 5 * sy), stroke: (paint: c.blue, thickness: 1.6pt))
    circle((sx, 5 * sy), radius: 0.11, fill: white, stroke: 1.2pt + c.ink)
    arr((0.5 * sx, 5 * sy - 0.62), (0.5 * sx, 5 * sy - 0.06), color: c.red, w: 1.1pt)
    content((0.56 * sx, 5 * sy + 0.08), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[右の端が自由])
    content((0.62 * sx, 2.05 * sy), anchor: "south-west", lab(size: 8.5pt, fill: c.sub)[両端を固定])
  })
})

// 図4.2：合計 1 N の力を、4つ（0.25 N）と10個（0.1 N）の点の力に分けて足す。赤い破線は一様な力の放物線 5x(1 − x)
#let sumG(x, n) = range(n).map(j => Gfix(x, (j + 0.5) / n) / n).sum()
#let fig42 = {
  let pan(n, t) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let (sx, sy) = (5.2, 1.55)
    xy-axes(x1: 1, y1: 1.35, sx: sx, sy: sy, xt: (), yt: (1,), xl: [$x$], yl: [ずれ（mm）], pad: 0.25)
    for (v, t) in ((0.5, [0.5]), (1, [1])) {
      line((v * sx, -0.06), (v * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
      content((v * sx, -0.4), anchor: "north", lab(size: 8pt, fill: c.sub, t))
    }
    for j in range(n) {
      let xp = (j + 0.5) / n
      line((0, 0), (xp * sx, Gfix(xp, xp) / n * sy), (sx, 0), stroke: (paint: c.sub.lighten(30%), thickness: 0.7pt))
      arr((xp * sx, -0.34), (xp * sx, -0.06), color: c.red, w: 0.8pt, s: 0.4)
    }
    fplot(x => 5 * x * (1 - x), 0, 1, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 2.4pt, dash: "dotted"))
    line((0, 0), ..range(n).map(j => { let xp = (j + 0.5) / n; (xp * sx, sumG(xp, n) * sy) }), (sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
    content((0.5 * sx, 1.36 * sy), anchor: "south", lab(size: 8.5pt)[#t])
  })
  grid(columns: 2, column-gutter: 0.7cm, pan(4, [4つに分ける]), pan(10, [10個に分ける]))
}

// 図4.3：左は接地した壁の前の +1 nC と像。右は、壁の円板（半径 30 cm、100 V）を、40 cm 手前から見わたす
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a) 壁は縦の線、右側が空間
  let hatch(x, y0, y1, n) = {
    for i in range(n) {
      let y = y0 + (y1 - y0) * (i + 0.5) / n
      line((x, y), (x - 0.2, y - 0.2), stroke: 0.5pt + c.sub)
    }
  }
  line((0, -1.55), (0, 1.75), stroke: 1.3pt + c.ink)
  hatch(0, -1.5, 1.8, 13)
  content((0, 1.85), anchor: "south", lab(size: 8.5pt)[接地した壁（0 V）])
  let (Q, I) = ((1.6, 0), (-1.6, 0))
  let W = (0, 1.2)
  line(Q, W, stroke: 1pt + c.blue)
  line(I, W, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  circle(W, radius: 0.06, fill: c.ink, stroke: none)
  circle(Q, radius: 0.13, fill: c.blue, stroke: none)
  circle(I, radius: 0.13, fill: white, stroke: 1.1pt + c.orange)
  content((1.85, -0.02), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$+1$~nC])
  content((-1.85, -0.02), anchor: "east", lab(size: 8.5pt, fill: c.orange)[像 $-1$~nC])
  content((1.02, 0.72), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$+$])
  content((-1.02, 0.72), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[$-$])
  line((0.05, -0.55), (1.6, -0.55), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((0.82, -0.62), anchor: "north", lab(size: 8.5pt, fill: c.sub)[10 cm])
  // (b)
  group({
    translate((6.0, 0))
    let u = 0.043  // 1 cm を 0.043 cm で描く（40 cm が 1.72 cm）
    let P = (40 * u, 0)
    line((0, -1.55), (0, 1.75), stroke: 1.3pt + c.ink)
    hatch(0, -1.5, 1.8, 13)
    // 見わたす向き（半球の輪郭）
    let r = 0.85
    let a = calc.atan(30 / 40)
    line(P, ..range(21).map(i => { let t = 180deg - a + 2 * a * i / 20; (P.at(0) + r * calc.cos(t), P.at(1) + r * calc.sin(t)) }), close: true, fill: c.blue.lighten(72%), stroke: none)
    line(..range(41).map(i => { let t = 90deg + 180deg * i / 40; (P.at(0) + r * calc.cos(t), P.at(1) + r * calc.sin(t)) }), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
    line((0, 30 * u), P, (0, -30 * u), stroke: (paint: c.blue, thickness: 0.8pt))
    line((0, -30 * u), (0, 30 * u), stroke: 4pt + c.blue)
    circle(P, radius: 0.07, fill: c.ink, stroke: none)
    content((-0.32, 0.3), anchor: "east", lab(size: 8.5pt, fill: c.blue)[100 V の円板])
    content((-0.32, -0.12), anchor: "east", lab(size: 8.5pt, fill: c.blue)[（半径 30 cm）])
    content((0, 1.85), anchor: "south", lab(size: 8.5pt)[ほかは 0 V])
    content((P.at(0) + 0.15, 0), anchor: "west", lab(size: 8.5pt)[P：20 V])
    line((0.1, -1.3), (P.at(0), -1.3), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
    content((20 * u, -1.36), anchor: "north", lab(size: 8.5pt, fill: c.sub)[40 cm])
  })
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：左は 0.05、0.10、0.15 s 後の殻（340 m/s）。右は、離れた点の記録：音（34 m）と、鉄の中の熱（1 cm。D = 2.0×10⁻⁵ m²/s）
#let heat3(t) = if t <= 0 { 0 } else { calc.pow(1 / t, 1.5) * calc.exp(-1.25 / t) }  // r²/(4D) = 1.25 s
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (k, t) in ((0, [0.05 s]), (1, [0.10 s]), (2, [0.15 s])) {
    let r = 0.66 * (k + 1)
    circle((0, 0), radius: r, stroke: (paint: c.blue.lighten(45% - k * 22%), thickness: 2.2pt))
    content((0, r), box(fill: white, inset: (x: 2pt, y: 1pt), lab(size: 8.5pt, fill: c.blue)[#t]))
  }
  circle((0, 0), radius: 0.08, fill: c.red, stroke: none)
  content((-0.12, 0), anchor: "east", lab(size: 8.5pt, fill: c.red)[源])
  circle((1.32, 0), radius: 0.08, fill: c.ink, stroke: none)
  line((0.1, 0), (1.22, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((1.44, -0.02), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8.5pt)[P]))
  content((0.68, -0.08), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.sub)[34 m]))
  // 右上：音
  group({
    translate((3.6, 0.45))
    let (sx, sy) = (36, 1.2)
    xy-axes(x1: 0.2, y1: 1.0, sx: sx, sy: sy, xt: (0.05, 0.1, 0.15, 0.2), yt: (), xl: [時刻（s）], yl: [], pad: 0.25)
    line((0, 0), (0.1 * sx, 0), (0.1 * sx, 1 * sy), (0.101 * sx + 0.02, 1 * sy), (0.101 * sx + 0.02, 0), (0.2 * sx, 0), stroke: 1.5pt + c.blue)
    content((0.108 * sx, 0.62 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[P に届く音：一瞬だけ])
  })
  // 右下：熱
  group({
    translate((3.6, -2.0))
    let (sx, sy) = (1.8, 3.35)
    xy-axes(x1: 4, y1: 0.36, sx: sx, sy: sy, xt: (1, 2, 3, 4), yt: (), xl: [時刻（s）], yl: [], pad: 0.25)
    fplot(heat3, 0.02, 4, sx: sx, sy: sy, n: 120, stroke: (paint: c.red, thickness: 1.5pt))
    content((1.55 * sx, 0.29 * sy), anchor: "west", lab(size: 8.5pt, fill: c.red)[鉄の中の熱（1 cm 先）：長く残る])
  })
})

// 図5.2：sin(k r) sin(k c t) を、波数を等間隔に変えて 1、4、16 個足し、個数の半分で割る。k ct = 45° × j。r は ct を単位にする
#let wsum(r, n) = range(1, n + 1).map(j => calc.sin(j * 45deg * r) * calc.sin(j * 45deg)).sum() * 2 / n
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (k, n, t) in ((0, 1, [1つだけ]), (1, 4, [4つ]), (2, 16, [16個])) {
    group({
      translate((k * 4.65, 0))
      let (sx, sy) = (1.12, 1.15)
      xy-axes(x1: 3, y0: -0.7, y1: 1.15, sx: sx, sy: sy, xt: (), yt: (), xl: [$r$], yl: [], pad: 0.25)
      line((sx, -0.62 * sy), (sx, 1.2 * sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
      fplot(r => wsum(r, n), 0, 3, sx: sx, sy: sy, n: 180, stroke: (paint: c.blue, thickness: 1.3pt))
      content((sx, -0.66 * sy), anchor: "north", lab(size: 8.5pt, fill: c.red)[$r = c t$])
      content((2.15 * sx, 0.95 * sy), lab(size: 8.5pt)[#t])
    })
  }
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：まん中を 1 N で押した弦（1 m、100 N）の三角形（灰）と、部品の和（1つ、2つ、3つ。奇数の n だけ）。単位は mm
#let gser(x, n) = 2000 / (calc.pi * calc.pi * 100) * range(n).map(j => { let m = 2 * j + 1; calc.sin(m * calc.pi * x) * calc.sin(m * calc.pi / 2) / (m * m) }).sum()
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (k, n, t, top) in ((0, 1, [1つ], [2.03]), (1, 2, [2つ], [2.25]), (2, 3, [3つ], [2.33])) {
    group({
      translate((k * 4.6, 0))
      let (sx, sy) = (3.3, 0.88)
      xy-axes(x1: 1, y1: 2.75, sx: sx, sy: sy, xt: (0.5, 1), yt: if k == 0 { (1, 2) } else { () }, xl: [], yl: if k == 0 [mm] else [], pad: 0.2)
      line((0, 0), (0.5 * sx, 2.5 * sy), (sx, 0), stroke: (paint: c.line, thickness: 3.2pt))
      fplot(x => gser(x, n), 0, 1, sx: sx, sy: sy, n: 100, stroke: (paint: c.blue, thickness: 1.4pt))
      content((0.8 * sx, 2.35 * sy), lab(size: 8.5pt)[#t])
      content((0.5 * sx, 1.3 * sy), anchor: "north", lab(size: 8.5pt, fill: c.blue)[#top])
    })
  }
})

// 図6.2：揺すった弦（1 m、100 N、1 m あたり 10 g）の、押した点の振れ幅（1 N あたり、mm）。左は端から 1/4、右はまん中
#let resp(f, a) = {
  let kL = calc.pi * f / 50
  1000 * calc.abs(calc.sin(kL * a) * calc.sin(kL * (1 - a)) / (100 * kL * calc.sin(kL)))
}
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let top = 12
  let pan(ox, a, t, peaks) = group({
    translate((ox, 0))
    let (sx, sy) = (0.0325, 0.24)
    for f0 in (50, 100, 150) {
      line((f0 * sx, 0), (f0 * sx, top * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    }
    xy-axes(x1: 175, y1: top, sx: sx, sy: sy, xt: (50, 100, 150), yt: (5, 10), xl: [Hz], yl: [振れ幅（mm）], pad: 0.25)
    // 図の上の端で切る（共鳴の近くは、折れ線の途中で切れるように、細かく刻む）
    let seg = ()
    let f = 1.013
    while f < 175 {
      let near = (50, 100, 150).any(f0 => calc.abs(f - f0) < 6)
      f += if near { 0.02 } else { 1.0 }
      let v = resp(f, a)
      if v <= top { seg.push((f * sx, v * sy)) } else {
        if seg.len() > 1 { line(..seg, stroke: (paint: c.blue, thickness: 1.4pt)) }
        seg = ()
      }
    }
    if seg.len() > 1 { line(..seg, stroke: (paint: c.blue, thickness: 1.4pt)) }
    content((88 * sx, top * sy + 0.42), anchor: "south", lab(size: 8.5pt)[#t])
  })
  pan(0, 0.25, [端から 25 cm を揺する], (50, 100, 150))
  pan(7.3, 0.5, [まん中を揺する], (50, 150))
})

// 図1.3　次数ごとに球面の値を基準にする。
#let fig-decay = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (x, name) in ((0, [球面　10 cm]), (6, [半径の2倍　20 cm])) {
    content((x + 1.95, 0.62), lab(name))
    for (i, l) in (0, 2, 5).enumerate() {
      let y = -0.6 * i
      let den = if x == 0 { 1 } else { calc.pow(2, l + 1) }
      let w = 3.9
      rect((x, y - 0.13), (x + w, y + 0.13), fill: c.gray-l, stroke: none)
      rect((x, y - 0.13), (x + w / den, y + 0.13), fill: c.blue, stroke: none)
      content((x + w + 0.21, y), anchor: "west", lab(if den == 1 { [1] } else { [1/#den] }, fill: c.blue))
      if x == 0 { content((-0.28, y), anchor: "east", lab([#l 次])) }
    }
  }
})

// 図5.3　音速340 m/s。縦の補助線で位置と時刻を対応させる。
#let fig-delay = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dist = 34
  let speed = 340
  let w = 8
  for (x, col, name, tm) in ((0, c.red, [音源], [発生　0秒]), (w, c.blue, [観測点], [到着　#(dist / speed)0秒])) {
    line((x, 0), (x, -1.27), stroke: (paint: c.sub, thickness: 0.55pt, dash: "dashed"))
    circle((x, 0), radius: 0.12, fill: col, stroke: none)
    circle((x, -1.27), radius: 0.075, fill: col, stroke: none)
    content((x, 0.4), lab(name, fill: col))
    content((x, -1.7), lab(tm, fill: col))
  }
  arr((0.17, 0), (w - 0.17, 0), color: c.blue, w: 1.2pt)
  content((w / 2, 0.36), lab([#dist m]))
  arr((0.12, -1.27), (w - 0.12, -1.27), color: c.sub)
  content((w / 2, -0.88), lab([音速 #speed m/s]))
})
