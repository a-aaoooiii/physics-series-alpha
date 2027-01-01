// 読み物第28巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r28.py で確かめる。
// 色の意味（全部の章で同じ）：電場と電気力線＝青、磁場＝緑、電流と、電荷の揺れ・加速度＝橙、
// 光と知らせの進み方＝赤、ポテンシャル＝紫、強さの分布と道具＝灰。電荷は、＋と−を書いた丸。
// 青い光・赤い光（図4.2）だけは、光の色そのものを使う。
// 印：⊙ は紙面の裏から表へ、⊗ は表から裏へ向かう矢印。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// ── 部品 ─────────────────────────────────────────────
#let outof(p, col, r: 0.1) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.9pt))
  circle(p, radius: r * 0.33, fill: col, stroke: none)
}
#let into(p, col, r: 0.1) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: col, thickness: 0.9pt))
  let d = r * 0.7
  line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: 0.8pt))
  line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: 0.8pt))
}
// 往復する揺れ（両矢印）
#let shake(a, b, color: c.orange, w: 1pt, s: 0.45) = cetz.draw.line(a, b, stroke: (paint: color, thickness: w), mark: (start: "stealth", end: "stealth", fill: color, scale: s))
// 符号つきの電荷
#let charge(p, sgn, r: 0.15) = {
  import cetz.draw: *
  circle(p, radius: r, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  line((p.at(0) - r * 0.55, p.at(1)), (p.at(0) + r * 0.55, p.at(1)), stroke: (paint: c.ink, thickness: 0.9pt))
  if sgn > 0 { line((p.at(0), p.at(1) - r * 0.55), (p.at(0), p.at(1) + r * 0.55), stroke: (paint: c.ink, thickness: 0.9pt)) }
}
// 立っている人。p は足もと、u は上の向き（単位ベクトル）、h は背の高さ
#let person(p, u, h: 0.55) = {
  import cetz.draw: *
  let n = (u.at(1), -u.at(0))
  let at(a, b) = (p.at(0) + u.at(0) * a * h + n.at(0) * b * h, p.at(1) + u.at(1) * a * h + n.at(1) * b * h)
  let st = (paint: c.ink, thickness: 1pt)
  line(at(0.7, 0), at(0.32, 0), stroke: st)
  line(at(0.32, 0), at(0, 0.14), stroke: st)
  line(at(0.32, 0), at(0, -0.14), stroke: st)
  line(at(0.55, -0.18), at(0.55, 0.18), stroke: st)
  circle(at(0.86, 0), radius: 0.15 * h, fill: c.ink, stroke: none)
}

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
// route: true のとき、各章の関係を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.44
  let node(p, w, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, align(center, par(leading: 0.42em, first-line-indent: 0em, text(size: 9pt, weight: "bold", fill: col, body))))
  }
  let S = (0.88, 0)     // 電荷と電流
  let A = (5.35, 0)     // 遅延ポテンシャル
  let F = (9.7, 0)      // 放射場
  let D = (13.55, 0)    // 別の電子
  let P = (9.7, -2.3)   // 放射電力
  let V = (5.35, 1.95)  // 速く動く電荷
  let K = (13.55, 1.95) // 空の色
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round", join: "round")
    line((1.9, 0), (3.95, 0), stroke: rt)
    line((6.75, 0), (8.6, 0), stroke: rt)
    line((9.7, -0.44), (9.7, -1.86), stroke: rt)
    line((10.8, 0.16), (12.6, 0.16), stroke: rt)
    line((12.6, -0.16), (10.8, -0.16), stroke: rt)
    line((8.5, -2.3), (0.88, -2.3), (0.88, -0.44), stroke: rt)
    line((5.35, 0.44), (5.35, 1.51), stroke: rt)
    line((13.55, 0.44), (13.55, 1.51), stroke: rt)
  }
  line((1.8, 0), (4.03, 0), stroke: st, mark: mk)
  content((2.9, 0.1), anchor: "south", lab(size: 8pt)[速さ $c$ で遅れて])
  content((2.9, -0.1), anchor: "north", lab(size: 8pt)[足し合わせる])
  line((6.67, 0), (8.68, 0), stroke: st, mark: mk)
  content((7.66, 0.1), anchor: "south", lab(size: 8pt)[微分して、])
  content((7.66, -0.1), anchor: "north", lab(size: 8pt)[遠くで残る分])
  line((9.7, -0.46), (9.7, -1.84), stroke: st, mark: mk)
  content((9.82, -1.0), anchor: "west", lab(size: 8pt)[2乗して、])
  content((9.82, -1.36), anchor: "west", lab(size: 8pt)[球面全体で足す])
  line((10.72, 0.16), (12.68, 0.16), stroke: st, mark: mk)
  content((11.7, 0.24), anchor: "south", lab(size: 8pt)[揺する])
  line((12.68, -0.16), (10.72, -0.16), stroke: st, mark: mk)
  content((11.7, -0.24), anchor: "north", lab(size: 8pt)[また光を出す])
  line((8.48, -2.3), (0.88, -2.3), (0.88, -0.46), stroke: st, mark: mk)
  content((4.75, -2.17), anchor: "south", lab(size: 8pt)[出ていった分だけ、源のエネルギーが減る])
  content((4.75, -2.43), anchor: "north", lab(size: 8pt, fill: c.sub)[アンテナの放射抵抗、弱まっていく揺れ])
  line((5.35, 0.46), (5.35, 1.49), stroke: st, mark: mk)
  content((5.5, 0.98), anchor: "west", lab(size: 8pt)[電荷が1つ、速く動くとき])
  line((13.55, 0.46), (13.55, 1.49), stroke: st, mark: mk)
  node(S, 0.88, [電荷と電流], c.orange, c.orange-l)
  node(A, 1.3, [遅延ポテンシャル\ $phi$、$bold(A)$], c.purple, c.purple-l)
  node(F, 1.0, [放射場（光）], c.blue, c.blue-l)
  node(D, 0.85, [別の電子], c.orange, c.orange-l)
  node(P, 1.2, [放射電力 $P$], c.red, c.red-l)
  node(V, 1.75, [動く点電荷の\ ポテンシャル], c.ink, white)
  node(K, 0.85, [空の色], c.ink, white)
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((2.9, 0.68), 1)
    tag((8.4, 0.62), 2)
    tag((9.36, -1.15), 3)
    tag((11.7, 0.84), 4)
    tag((1.3, -1.95), 5)
    tag((5.0, 0.98), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：時刻0に、長い導線の全体でいっせいに電流を流しはじめる。導線から 3.6 m の点 P に、時刻 t までに
// 知らせが届くのは、P を中心とする半径 ct の円の中だけ（6 ns：1.8 m、12 ns：3.6 m、20 ns：6.0 m → 上下 4.8 m）
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.37         // 1 m を 0.37 cm
  let s = 3.6
  let hw = 6.3 * k
  for (ox, ns, ct) in ((0, 6, 1.8), (4.0, 12, 3.6), (8.9, 20, 6.0)) {
    group({
      translate((ox, 0))
      line((0, -hw), (0, hw), stroke: (paint: c.orange.lighten(45%), thickness: 1.1pt))
      if ct > s {
        let z = calc.sqrt(ct * ct - s * s)
        line((0, -z * k), (0, z * k), stroke: (paint: c.orange, thickness: 3.6pt))
        line((s * k, 0), (0, z * k), stroke: (paint: c.red, thickness: 0.6pt))
        content((s * k / 2 + 0.12, z * k / 2), anchor: "south-west", lab(size: 8pt, fill: c.red)[$6.0$~m])
        line((0.22, 0), (0.22, -z * k), stroke: (paint: c.orange, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
        content((0.32, -z * k * 0.6), anchor: "west", lab(size: 8pt, fill: c.orange)[$4.8$~m])
      }
      line((0, 0), (s * k, 0), stroke: (paint: c.sub, thickness: 0.5pt))
      if ct > 2 { content((s * k / 2, -0.06), anchor: "north", lab(size: 8pt, fill: c.sub)[$3.6$~m]) }
      circle((s * k, 0), radius: ct * k, stroke: (paint: c.red, thickness: 1pt, dash: "dashed"))
      circle((s * k, 0), radius: 0.06, fill: c.ink, stroke: none)
      content((s * k + 0.08, 0.03), anchor: "south-west", lab(size: 8.5pt)[P])
      content((s * k, -hw - 0.12), anchor: "north", lab(size: 8.5pt)[#ns ns（円の半径 #if ct == 1.8 [1.8] else if ct == 3.6 [3.6] else [6.0] m）])
    })
  }
  content((0.1, hw - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.orange)[導線])
})

// 図1.3：波長（上）と、物の大きさ（下）。10倍ごとの目盛り
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let x(m) = (calc.log(m) + 10.5) * 0.78
  line((x(3e-11), 0), (x(4e7), 0), stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for e in range(-10, 8) {
    let X = (e + 10.5) * 0.78
    line((X, -0.05), (X, 0.05), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  for (m, t) in ((1e-9, [1 nm]), (1e-6, [1 μm]), (1e-3, [1 mm]), (1, [1 m]), (1e3, [1 km]), (1e6, [1000 km])) {
    line((x(m), -0.09), (x(m), 0.09), stroke: (paint: c.sub, thickness: 0.9pt))
    content((x(m), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (m, t, u) in ((5e-7, [目に見える光], [約 500 nm]), (0.30, [携帯電話], [30 cm]), (30, [10 MHz の電波], [30 m]), (6e6, [家庭の電気], [6000 km])) {
    line((x(m), 0.62), (x(m), 0.1), stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
    let o = if m == 30 { 0.45 } else if m == 0.30 { -0.15 } else { 0 }
    content((x(m) + o, 0.68), anchor: "south", lab(size: 8pt, fill: c.red, u))
    content((x(m) + o, 1.0), anchor: "south", lab(size: 8pt, fill: c.red, t))
  }
  for (m, t, u) in ((1e-10, [原子], [約 0.1 nm]), (0.1, [手のひら], [約 10 cm]), (5, [部屋], [約 5 m])) {
    line((x(m), -1.0), (x(m), -0.52), stroke: (paint: c.ink, thickness: 0.8pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
    content((x(m), -1.06), anchor: "north", lab(size: 8pt, t))
    content((x(m), -1.38), anchor: "north", lab(size: 8pt, u))
  }
  content((x(3e-11) + 1.55, 1.0), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[波長])
  content((x(3e-11) + 1.55, -1.06), anchor: "north-west", lab(size: 8.5pt)[物の大きさ])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：2つの球のアンテナ。遠くの点 P へ向かう2本の道のりの差は d cosθ（P はずっと遠くなので、2本はほぼ平行）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d2 = 0.95
  let th = 48deg
  let u = (calc.sin(th), calc.cos(th))
  let L = 3.3
  // アンテナの軸
  line((0, -1.35), (0, 2.1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, -d2), (0, d2), stroke: (paint: c.ink, thickness: 1.4pt))
  // 2本の道
  line((0, d2), (u.at(0) * L, d2 + u.at(1) * L * 0.86), stroke: none)
  line((0, d2), (u.at(0) * L, d2 + u.at(1) * L), stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  let foot = 2 * d2 * calc.cos(th)
  line((0, -d2), (u.at(0) * foot, -d2 + u.at(1) * foot), stroke: (paint: c.purple, thickness: 3pt))
  line((u.at(0) * foot, -d2 + u.at(1) * foot), (u.at(0) * (L + foot), -d2 + u.at(1) * (L + foot)), stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  line((0, d2), (u.at(0) * foot, -d2 + u.at(1) * foot), stroke: (paint: c.purple, thickness: 0.6pt, dash: "dashed"))
  charge((0, d2), 1)
  charge((0, -d2), -1)
  arr((-0.2, -0.35), (-0.2, 0.35), color: c.orange, w: 1.1pt)
  content((-0.3, 0), anchor: "east", lab(size: 8pt, fill: c.orange)[電流])
  content((-0.3, d2), anchor: "east", lab(size: 8pt)[近いほうの球])
  content((-0.3, -d2), anchor: "east", lab(size: 8pt)[遠いほうの球])
  // 角
  arc((0, d2), start: 90deg, stop: 90deg - th, radius: 0.55, anchor: "origin", stroke: 0.5pt + c.ink)
  content((0.32, d2 + 0.75), lab(size: 8pt)[$theta$])
  content((u.at(0) * foot / 2 + 0.2, -d2 + u.at(1) * foot / 2 - 0.12), anchor: "north-west", lab(size: 8.5pt, fill: c.purple)[道のりの差 $d cos theta$])
  content((u.at(0) * L + 0.15, d2 + u.at(1) * L - 0.42), anchor: "west", lab(size: 8pt)[遠くの点 P へ])
  // 位相を半周期ずらすと電荷も電流も反転する。両者が0でない瞬間を選ぶ。
  for (x, sign, name) in ((-8.45, 1, [初め]), (-5.58, -1, [50 ns後])) {
    line((x, -d2), (x, d2), stroke: c.ink + 1.15pt)
    charge((x, d2), sign, r: 0.21)
    charge((x, -d2), -sign, r: 0.21)
    arr((x + 0.31, -sign * 0.49), (x + 0.31, sign * 0.49), color: c.orange, w: 1.55pt)
    content((x, 1.62), lab(name))
    content((x + 0.48, 0), anchor: "west", lab([電流], fill: c.orange))
  }
  line((-9.29, -d2), (-9.29, d2), stroke: c.sub + 0.6pt)
  for y in (-d2, d2) { line((-9.4, y), (-9.02, y), stroke: c.sub + 0.6pt) }
  content((-9.4, 0), anchor: "east", lab([50 cm]))
  line((-3.63, -1.27), (-3.63, 2.02), stroke: c.line + 0.7pt)
})

// 図2.2：1つの球のポテンシャルに対する、打ち消し残りの割合（両対数）。
// 距離の差：0.50/r。遅れの差：2π·0.50/30 = 0.105（距離によらない）。r = λ/2π = 4.77 m で入れかわる
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.0
  let sy = 0.78
  let y0 = -3.6
  let Y(v) = (calc.log(v) - y0) * sy
  let X(r) = calc.log(r) * sx
  let rc = 30 / (2 * calc.pi)
  rect((0, 0), (X(rc), -y0 * sy), fill: c.gray-l, stroke: none)
  rect((X(rc), 0), (3 * sx, -y0 * sy), fill: c.purple-l, stroke: none)
  content((X(rc) / 2, -y0 * sy + 0.08), anchor: "south", lab(size: 8.5pt)[近くの領域])
  content(((X(rc) + 3 * sx) / 2, -y0 * sy + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.purple)[遠くの領域])
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (3 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, -y0 * sy + 0.1), stroke: st)
  content((3 * sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[距離 $r$])
  for (r, t) in ((1, [1 m]), (10, [10 m]), (100, [100 m]), (1000, [1 km])) {
    line((X(r), -0.06), (X(r), 0.06), stroke: st)
    content((X(r), -0.13), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (v, t) in ((1, [100%]), (0.1, [10%]), (0.01, [1%]), (0.001, [0.1%])) {
    line((-0.06, Y(v)), (0.06, Y(v)), stroke: st)
    content((-0.12, Y(v)), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((X(2), Y(0.5 / 2)), (X(1000), Y(0.5 / 1000)), stroke: (paint: c.ink, thickness: 1.4pt, dash: "dashed"))
  let a = 2 * calc.pi * 0.5 / 30
  line((X(2), Y(a)), (X(1000), Y(a)), stroke: (paint: c.purple, thickness: 1.6pt))
  circle((X(rc), Y(a)), radius: 0.07, fill: c.red, stroke: none)
  line((X(rc), 0), (X(rc), Y(a)), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  content((X(rc) + 0.08, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.red)[約 4.8 m])
  content((X(130), Y(a) + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.purple)[残り2：遅れの差])
  content((X(75), Y(0.5 / 75) + 0.12), anchor: "south-west", lab(size: 8.5pt)[残り1：距離の差])
})

// 図2.3：振動双極子の電気力線（すべての項を残した電場）。sin²θ·f(ρ) の等しい線、f = cos(τ−ρ)/ρ − sin(τ−ρ)（ρ = kr、τ = ωt）
#let F23(rho, tau) = calc.cos(tau - rho) / rho - calc.sin(tau - rho)
#let RM = 10.2
#let runs23(tau, sg, C) = {
  let g(x) = sg * F23(x, tau) - C
  let n = 320
  let x0 = 0.12
  let out = ()
  let xa = none
  let bis(a, b) = {
    let (lo, hi) = (a, b)
    let s0 = g(lo) >= 0
    for _ in range(22) {
      let mid = (lo + hi) / 2
      if (g(mid) >= 0) == s0 { lo = mid } else { hi = mid }
    }
    (lo + hi) / 2
  }
  let prev = x0
  let pin = g(x0) >= 0
  if pin { xa = x0 }
  for i in range(1, n + 1) {
    let x = x0 + (RM - x0) * i / n
    let isin = g(x) >= 0
    if isin and not pin { xa = bis(prev, x) }
    if pin and not isin { out.push((xa, bis(prev, x))); xa = none }
    prev = x
    pin = isin
  }
  if xa != none { out.push((xa, RM)) }
  out
}
#let loop23(a, b, tau, sg, C, m: 36) = range(m + 1).map(j => {
  let x = a + (b - a) * (1 - calc.cos(calc.pi * j / m)) / 2
  let s2 = calc.min(1, calc.max(0, C / calc.max(1e-6, sg * F23(x, tau))))
  (x * calc.sqrt(s2), x * calc.sqrt(1 - s2))
})
#let panel23(tau, k) = {
  import cetz.draw: *
  // 同じ半周期に出た力線（いちばん内側の、正の組）に色をつけて、離れていくようすを追う
  let (a, b) = runs23(tau, 1, 0.15).first()
  let up = loop23(a, b, tau, 1, 0.15)
  for mir in (1, -1) {
    line(..(up + up.map(p => (p.at(0), -p.at(1))).rev()).map(p => (mir * p.at(0) * k, p.at(1) * k)), close: true, fill: c.blue.lighten(78%), stroke: none)
  }
  for C in (0.15, 0.45, 0.8, 1.4, 2.6) {
    for sg in (1, -1) {
      for (a, b) in runs23(tau, sg, C) {
        let up = loop23(a, b, tau, sg, C)
        let dn = up.map(p => (p.at(0), -p.at(1)))
        let open = b >= RM - 1e-6
        let inner = a <= 0.1201
        for mir in (1, -1) {
          let pts = if open { dn.rev() + (if inner { ((0, 0),) } else { () }) + up } else { up + dn.rev() }
          let pts = pts.map(p => (mir * p.at(0) * k, p.at(1) * k))
          let sty = (paint: c.blue, thickness: 0.7pt)
          if open and not inner { line(..up.rev().map(p => (mir * p.at(0) * k, p.at(1) * k)), ..dn.map(p => (mir * p.at(0) * k, p.at(1) * k)), stroke: sty) } else if open { line(..pts, stroke: sty) } else { line(..pts, close: true, stroke: sty) }
          // 赤道の上での向き：E_z ∝ f'(ρ)
          if C == 0.45 and not open {
            let e = 0.01
            let fp = F23(b + e, tau) - F23(b - e, tau)
            let sgn = if fp > 0 { 1 } else { -1 }
            line((mir * b * k, -0.05 * sgn), (mir * b * k, 0.05 * sgn), stroke: (paint: c.blue, thickness: 0.7pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
          }
        }
      }
    }
  }
}
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.165
  let gap = 3.62
  for (i, ns, q) in ((0, [0 ns], 1), (1, [12.5 ns], 0.7), (2, [25 ns], 0), (3, [37.5 ns], -0.7)) {
    group({
      translate((i * gap, 0))
      panel23(i * calc.pi / 4, k)
      circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
      if q != 0 {
        arr((0, -0.27 * q), (0, 0.27 * q), color: c.orange, w: 1.5pt, s: 0.5)
      }
      content((0, -RM * k - 0.12), anchor: "north", lab(size: 8.5pt)[#ns])
    })
  }
  // 波長の目盛り
  let w = 2 * calc.pi * k
  let y = RM * k + 0.22
  line((-w / 2, y), (w / 2, y), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((w / 2 + 0.08, y), anchor: "west", lab(size: 8pt, fill: c.red)[波長 30 m])
})

// 図2.4：向きと強さ。灰色の曲線は sin²θ。見る向きごとに、視線に垂直な揺れだけが見える（青の長さは sinθ に比例）
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.5
  let pts = range(0, 91).map(i => {
    let t = 2deg * i
    let rr = S * calc.pow(calc.sin(t), 2)
    (rr * calc.sin(t), rr * calc.cos(t))
  })
  line(..pts, fill: c.gray-l, stroke: (paint: c.line, thickness: 1.2pt))
  line(..pts.map(p => (-p.at(0), p.at(1))), fill: c.gray-l, stroke: (paint: c.line, thickness: 1.2pt))
  shake((0, -0.42), (0, 0.42), w: 1.6pt, s: 0.55)
  content((0, -0.66), anchor: "north", lab(size: 8pt, fill: c.orange)[電荷の揺れ])
  let R = 2.75
  for (deg, dx, dy, an, t) in (
    (0, 0.25, 0.05, "west", [真上：見える揺れは 0]),
    (45, 0.35, 0.12, "west", [斜め：約 0.7 倍]),
    (90, 0.22, 0, "west", [真横：いちばん大きい]),
  ) {
    let t0 = deg * 1deg
    let u = (calc.sin(t0), calc.cos(t0))
    let e = (calc.cos(t0), -calc.sin(t0))
    line((u.at(0) * 0.55, u.at(1) * 0.55), (u.at(0) * (R - 0.12), u.at(1) * (R - 0.12)), stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
    let L = 0.42 * calc.sin(t0)
    let b = (u.at(0) * R, u.at(1) * R)
    if L > 0.01 { shake((b.at(0) - e.at(0) * L, b.at(1) - e.at(1) * L), (b.at(0) + e.at(0) * L, b.at(1) + e.at(1) * L), color: c.blue, w: 1.3pt) } else { circle(b, radius: 0.05, fill: c.blue, stroke: none) }
    content((b.at(0) + dx, b.at(1) + dy), anchor: an, lab(size: 8.5pt, t))
  }
  content((2.05, 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[視線])
  content((-1.62, 0), anchor: "east", lab(size: 8pt, fill: c.sub, w: 2.2cm, al: right)[向きごとの強さ])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：同じ広がりの中を進む光。距離が 1・2・3 倍なら、面積は 1・4・9 倍、強さは 1・1/4・1/9 倍
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.62       // 距離1での1辺
  let dx = 3.1       // 距離1つ分
  let sk = 0.42      // 斜めに見る割合
  let corner(n, a, b) = (n * dx + (a - 0.5) * n * u * sk, (b - 0.5) * n * u * 1.15 + (a - 0.5) * n * u * 0.55)
  for (a, b) in ((0, 0), (1, 0), (0, 1), (1, 1)) {
    line((0, 0), corner(3, a, b), stroke: (paint: c.red, thickness: 0.6pt))
  }
  for n in (1, 2, 3) {
    line(corner(n, 0, 0), corner(n, 1, 0), corner(n, 1, 1), corner(n, 0, 1), close: true, fill: c.red-l.transparentize(15%), stroke: (paint: c.red, thickness: 0.9pt))
    for j in range(1, n) {
      line(corner(n, j / n, 0), corner(n, j / n, 1), stroke: (paint: c.red, thickness: 0.5pt))
      line(corner(n, 0, j / n), corner(n, 1, j / n), stroke: (paint: c.red, thickness: 0.5pt))
    }
  }
  circle((0, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((-0.15, 0), anchor: "east", lab(size: 8.5pt)[源])
  for (n, r, a, s) in ((1, [距離 $r$], [面積 $1$], [強さ $1$]), (2, [距離 $2 r$], [面積 $4$], [強さ $1 \/ 4$]), (3, [距離 $3 r$], [面積 $9$], [強さ $1 \/ 9$])) {
    content((n * dx, -1.72), anchor: "north", lab(size: 8.5pt, r))
    content((n * dx, -2.12), anchor: "north", lab(size: 8.5pt, a))
    content((n * dx, -2.52), anchor: "north", lab(size: 8.5pt, fill: c.red, s))
  }
})

// 図3.2：折れた電気力線。原点で止まっていた電荷を、短いあいだだけ右へ加速し、そのあと等速で動かす。
// 外（半径 ct より外）は、もとの位置から出る力線、内は、いまの位置から出る力線。薄い殻の中で、同じ向きの力線どうしがつながる
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.2
  let w = 0.4
  let x0 = 0.78
  let Ro = 2.8
  circle((0, 0), radius: R, fill: c.red-l, stroke: none)
  circle((0, 0), radius: R - w, fill: white, stroke: none)
  circle((0, 0), radius: R, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  circle((0, 0), radius: R - w, stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  for i in range(16) {
    let t = i * 22.5deg
    let u = (calc.cos(t), calc.sin(t))
    // いまの位置 (x0, 0) から向き t へのばし、半径 R−w の円にとどくまで
    let b = x0 * u.at(0)
    let s = -b + calc.sqrt(b * b - x0 * x0 + (R - w) * (R - w))
    let pin = (x0 + s * u.at(0), s * u.at(1))
    let pout = (R * u.at(0), R * u.at(1))
    line((x0, 0), pin, stroke: (paint: c.blue, thickness: 0.9pt))
    line(pin, pout, stroke: (paint: c.blue, thickness: 1.9pt))
    line(pout, (Ro * u.at(0), Ro * u.at(1)), stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.35))
  }
  circle((0, 0), radius: 0.09, fill: white, stroke: (paint: c.sub, thickness: 0.8pt, dash: "densely-dotted"))
  charge((x0, 0), 1, r: 0.16)
  content((-0.2, -0.14), anchor: "north", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.sub)[もとの位置]))
  // 説明
  content((3.75, 2.35), anchor: "west", lab(size: 8.5pt)[外側：まだ知らない])
  content((3.75, 1.98), anchor: "west", lab(size: 8pt, fill: c.sub)[（力線はもとの位置から）])
  line((3.7, 2.2), (2.35, 1.6), stroke: (paint: c.sub, thickness: 0.5pt))
  content((3.75, 0.95), anchor: "west", lab(size: 8.5pt, fill: c.red)[殻：加速していたあいだの分])
  content((3.75, 0.58), anchor: "west", lab(size: 8pt, fill: c.red)[（外へ速さ $c$ で広がる）])
  line((3.7, 0.8), (1.98, 0.45), stroke: (paint: c.red, thickness: 0.5pt))
  content((3.75, -0.85), anchor: "west", lab(size: 8.5pt)[内側：もう知っている])
  content((3.75, -1.22), anchor: "west", lab(size: 8pt, fill: c.sub)[（力線はいまの位置から）])
  line((3.7, -1.0), (1.55, -0.55), stroke: (paint: c.sub, thickness: 0.5pt))
  arr((4.1, -2.35), (5.2, -2.35), color: c.orange, w: 1.4pt)
  content((5.3, -2.35), anchor: "west", lab(size: 8.5pt, fill: c.orange)[押した向き])
})

// 図3.3：古典物理の原子。左：r = a₀(1 − u)^{1/3}（u = t/t₀）で縮む軌道（回る数は少なく描いた。角速度は r^{-3/2} に比例）。右：半径の曲線
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.55
  let N = 6.4
  let g(q) = {
    // q = 1 − √(1−u) を 0→1 で動かすと、角は 2πNq、r = a(1−q)^{2/3}
    let r = a * calc.pow(1 - q, 2 / 3)
    let f = 2 * calc.pi * N * q
    (r * calc.cos(f), r * calc.sin(f))
  }
  circle((0, 0), radius: a, stroke: (paint: c.line, thickness: 0.8pt, dash: "dashed"))
  curve(g, 0, 0.985, n: 520, stroke: (paint: c.ink, thickness: 0.8pt))
  charge((0, 0), 1, r: 0.14)
  charge((a, 0), -1, r: 0.13)
  content((0, -a - 0.15), anchor: "north", lab(size: 8.5pt)[光を出しながら落ちる電子])
  group({
    translate((4.3, -1.35))
    let (sx, sy) = (4.6, 2.35)
    xy-axes(x0: 0, x1: 1.16, y0: 0, y1: 1.05, sx: sx, sy: sy, xt: (), yt: (), xl: [時間], yl: [軌道の半径], pad: 0.3)
    fplot(x => calc.pow(1 - x, 1 / 3), 0, 1, sx: sx, sy: sy, n: 240, stroke: (paint: c.ink, thickness: 1.4pt))
    line((sx, -0.06), (sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.red)[$1.6 times 10^(-11)$~s])
    content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[はじめ])
    content((-0.3, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  })
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：光の電場に揺すられた電子が、四方へ光を出し直す（左から来る、上下に揺れる光。強さの分布は sin²）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 入ってくる光
  curve(x => (x, 0.42 * calc.sin(2 * calc.pi * (x + 6.1) / 1.2)), -6.1, -2.5, n: 160, stroke: (paint: c.blue, thickness: 1.1pt))
  arr((-5.2, -0.75), (-3.4, -0.75), color: c.red, w: 1.2pt)
  content((-4.3, -0.85), anchor: "north", lab(size: 8.5pt, fill: c.red)[来る光])
  content((-4.3, 0.55), anchor: "south", lab(size: 8.5pt, fill: c.blue)[電場])
  // 分布
  let S = 1.25
  let pts = range(0, 91).map(i => {
    let t = 2deg * i
    let rr = S * calc.pow(calc.sin(t), 2)
    (rr * calc.sin(t), rr * calc.cos(t))
  })
  line(..pts, fill: c.gray-l, stroke: (paint: c.line, thickness: 1pt))
  line(..pts.map(p => (-p.at(0), p.at(1))), fill: c.gray-l, stroke: (paint: c.line, thickness: 1pt))
  // 出し直した光：長さは sin² に比例
  for deg in (30, 60, 90, 120, 150, 210, 240, 270, 300, 330) {
    let t = deg * 1deg
    let s2 = calc.pow(calc.sin(t), 2)
    let u = (calc.sin(t), calc.cos(t))
    let r0 = 0.3
    let r1 = r0 + 1.9 * s2
    line((u.at(0) * r0, u.at(1) * r0), (u.at(0) * r1, u.at(1) * r1), stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  }
  shake((0, -0.5), (0, 0.5), w: 1.6pt, s: 0.5)
  circle((0, 0), radius: 0.1, fill: c.ink, stroke: none)
  content((0, 1.02), anchor: "south", lab(size: 8.5pt, fill: c.orange)[揺すられる電子])
  content((2.35, 0.0), anchor: "west", lab(size: 8.5pt, fill: c.red)[出し直された光])
  content((0, -1.02), anchor: "north", lab(size: 8pt, fill: c.sub)[揺れの向きには出ない])
})

// 図4.2：昼の空と夕日。太陽の光は左上から平行に来る。昼の人（角 135°）には真上から、夕方の人（角 45°）には地面にすれすれに届く。
// 空気の層は、見やすいように厚く描いた
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 7.0
  let h = 1.0
  let blue = rgb("#2f6fd6")
  let redc = rgb("#d23b2a")
  let sun = rgb("#e0a800")
  let P(ang, r) = (r * calc.cos(ang), -R + r * calc.sin(ang))
  let arcp(r, a, b, n: 60) = range(n + 1).map(i => P(a + (b - a) * i / n, r))
  let add(p, u, l) = (p.at(0) + u.at(0) * l, p.at(1) + u.at(1) * l)
  let (a0, a1) = (37deg, 143deg)
  line(..arcp(R + h, a0, a1), ..arcp(R, a1, a0), close: true, fill: c.blue-l, stroke: none)
  line(..arcp(R + h, a0, a1), stroke: (paint: c.blue.lighten(50%), thickness: 0.6pt, dash: "dashed"))
  line(..arcp(R, a0, a1), stroke: (paint: c.ink, thickness: 1.2pt))
  let dn(a) = (calc.cos(a), calc.sin(a))
  let an = 135deg
  let ae = 45deg
  let s = (-calc.cos(an), -calc.sin(an))   // 光の進む向き
  let e = (calc.sin(an), -calc.cos(an))    // それに垂直な向き
  // 昼の光
  for off in (-0.55, 0.55, 1.1) {
    let q = add(P(an, R + 0.12), e, off)
    line(add(q, s, -2.3), q, stroke: (paint: sun, thickness: 1.5pt), mark: (end: "stealth", fill: sun, scale: 0.4))
  }
  person(P(an, R), dn(an), h: 0.5)
  let eye = P(an, R + 0.43)
  // 散らされた青：光の道の途中から、昼の人の目へ
  for (off, back) in ((0.55, 0.62), (1.1, 0.5), (-0.55, 0.62)) {
    let q = add(add(P(an, R + 0.12), e, off), s, -back)
    let v = (eye.at(0) - q.at(0), eye.at(1) - q.at(1))
    line(q, add(q, v, 0.82), stroke: (paint: blue, thickness: 1.2pt), mark: (end: "stealth", fill: blue, scale: 0.4))
  }
  // 夕方の光：空気に入ってから目に届くまで、だんだん赤くなる
  let ee = P(ae, R + 0.43)
  let chord = calc.sqrt((R + h) * (R + h) - (R + 0.43) * (R + 0.43))
  line(add(ee, s, -chord - 2.0), add(ee, s, -chord), stroke: (paint: sun, thickness: 1.8pt))
  let n = 20
  for i in range(n) {
    let m = (i + 0.5) / n * 100%
    line(add(ee, s, -chord * (1 - i / n)), add(ee, s, -chord * (1 - (i + 1) / n)), stroke: (paint: color.mix((sun, 100% - m), (redc, m)), thickness: 1.8pt))
  }
  arr(add(ee, s, -0.5), add(ee, s, -0.12), color: redc, w: 1.8pt, s: 0.5)
  for (l, sg) in ((2.4, 1), (2.0, -1), (1.6, 1), (1.2, -1)) {
    let q = add(ee, s, -l)
    line(q, add(add(q, e, 0.5 * sg), s, 0.12), stroke: (paint: blue, thickness: 1pt), mark: (end: "stealth", fill: blue, scale: 0.35))
  }
  person(P(ae, R), dn(ae), h: 0.5)
  // 文字
  content(add(add(P(an, R + 0.12), e, 1.35), s, -2.3), anchor: "west", lab(size: 8.5pt)[太陽の光])
  content((-4.15, -2.2), anchor: "west", lab(size: 8.5pt)[昼：光が通る空気は短い])
  content((4.15, -2.2), anchor: "east", lab(size: 8.5pt)[夕方：光が通る空気は長い])
  content((0, 0.42), lab(size: 8.5pt, fill: c.blue)[空気])
  content(add(add(ee, s, -1.55), e, 0.75), anchor: "south-west", lab(size: 8.5pt, fill: blue)[青は横へ散る])
  content(add(add(ee, s, -0.35), e, 0.3), anchor: "south-west", lab(size: 8.5pt, fill: redc)[赤が残る])
})

// 図4.3：真横から見ると、偏って見える。進む向きに垂直な2つの揺れのうち、下の人には、紙面に垂直な揺れだけが見える
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 来る光（自然光）
  arr((-5.4, 0), (-0.45, 0), color: c.red, w: 1.3pt, s: 0.55)
  for x in (-4.6, -3.2, -1.8) {
    shake((x, -0.42), (x, 0.42), color: c.blue, w: 1.1pt)
    outof((x + 0.5, 0), c.blue, r: 0.12)
  }
  content((-3.2, 0.62), anchor: "south", lab(size: 8.5pt)[太陽の光：どちらの揺れも同じだけ混ざる])
  // 電子
  shake((0, -0.5), (0, 0.5), color: c.orange, w: 1.4pt)
  outof((0, 0), c.orange, r: 0.13)
  content((0.28, 0.12), anchor: "south-west", lab(size: 8.5pt, fill: c.orange)[揺すられる電子])
  // 下へ出る光
  line((0, -0.62), (0, -1.85), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  for y in (-0.85, -1.35) { outof((0, y), c.blue, r: 0.12) }
  content((0.35, -1.05), anchor: "west", lab(size: 8.5pt)[真横へ出る光：紙面に垂直な揺れだけ])
  person((0, -2.5), (0, 1), h: 0.55)
  content((0.35, -2.2), anchor: "west", lab(size: 8.5pt)[空を見上げる人])
  // 見えない揺れ
  content((-0.35, -1.05), anchor: "east", lab(size: 8.5pt, fill: c.sub)[上下の揺れは視線にそうので、見えない])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：棒（電気双極子）と輪（磁気双極子）の放射。電場（青）と磁場（緑）の役割が入れかわる。
// 左：p̈ が上向き → 右の側で E は下向き（θ̂）、B は紙面に入る。右：m̈ が上向き → 右の側で B は下向き（θ̂）、E は手前向き
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R0 = 1.95
  let S = 1.45
  let base(kind) = {
    let pts = range(0, 91).map(i => {
      let t = 2deg * i
      let rr = S * calc.pow(calc.sin(t), 2)
      (rr * calc.sin(t), rr * calc.cos(t))
    })
    line(..pts, fill: c.gray-l, stroke: (paint: c.line, thickness: 1pt))
    line(..pts.map(p => (-p.at(0), p.at(1))), fill: c.gray-l, stroke: (paint: c.line, thickness: 1pt))
    let (ca, cb) = if kind == "e" { (c.blue, c.green) } else { (c.green, c.blue) }
    for deg in (40, 65, 90, 115, 140) {
      let t = deg * 1deg
      let b = (R0 * calc.sin(t), R0 * calc.cos(t))
      let et = (calc.cos(t), -calc.sin(t))
      let L = 0.24 * calc.sin(t)
      for m in (1, -1) {
        arr((m * (b.at(0) - et.at(0) * L), b.at(1) - et.at(1) * L), (m * (b.at(0) + et.at(0) * L), b.at(1) + et.at(1) * L), color: ca, w: 1.1pt)
        let q = (m * (b.at(0) + 0.36 * calc.sin(t)), b.at(1) + 0.36 * calc.cos(t))
        // 左の図：右の側の B は紙面に入る。右の図：右の側の E は手前
        if (kind == "e") == (m > 0) { into(q, cb, r: 0.085) } else { outof(q, cb, r: 0.085) }
      }
    }
  }
  base("e")
  line((0, -0.5), (0, 0.5), stroke: (paint: c.ink, thickness: 1.2pt))
  charge((0, 0.5), 1, r: 0.12)
  charge((0, -0.5), -1, r: 0.12)
  arr((-0.2, -0.28), (-0.2, 0.28), color: c.orange, w: 1.1pt)
  content((0, -2.05), anchor: "north", lab(size: 8.5pt)[棒：電荷が行き来する])
  group({
    translate((6.9, 0))
    base("m")
    circle((0, 0), radius: (0.5, 0.17), stroke: (paint: c.orange, thickness: 1.4pt))
    arr((-0.08, -0.168), (0.1, -0.168), color: c.orange, w: 1.4pt, s: 0.5)
    content((0, -2.05), anchor: "north", lab(size: 8.5pt)[輪：電流が回るだけ])
  })
  content((3.45, 0.55), lab(size: 8.5pt, fill: c.blue)[電場])
  content((3.45, 0.1), lab(size: 8.5pt, fill: c.green)[磁場])
})

// 図5.2：早く弱まる揺れと、長く続く揺れ（γ/ω₀ = 0.20、0.05）。右はスペクトルの山（高さが半分のところの幅が γ）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (oy, g, t1) in ((2.45, 0.20, [早く弱まる揺れ]), (0, 0.05, [長く続く揺れ])) {
    let sx = 0.082
    let sy = 0.72
    line((0, oy), (6.75, oy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((6.8, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[時間])
    curve(tv => (tv * sx, oy + sy * calc.exp(-g * tv / 2)), 0, 80, n: 60, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    curve(tv => (tv * sx, oy + sy * calc.exp(-g * tv / 2) * calc.cos(tv)), 0, 80, n: 640, stroke: (paint: c.orange, thickness: 1pt))
    content((3.3, oy + 0.72), anchor: "west", lab(size: 8.5pt, t1))
    // スペクトル
    let cx = 10.9
    let kx = 3.6
    let ky = 1.25
    let by = oy - 0.55
    line((cx - 1.9, by), (cx + 1.9, by), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    curve(u => (cx + u * kx, by + ky * (g * g / 4) / (u * u + g * g / 4)), -0.5, 0.48, n: 300, stroke: (paint: c.red, thickness: 1.2pt))
    let hw = g / 2 * kx
    line((cx - hw, by + ky / 2), (cx + hw, by + ky / 2), stroke: (paint: c.ink, thickness: 1.2pt))
    content((cx + hw + 0.12, by + ky / 2), anchor: "west", lab(size: 8.5pt, if g > 0.1 [幅が広い] else [幅がせまい]))
  }
  content((12.9, -0.55), anchor: "west", lab(size: 8pt, fill: c.sub)[振動数])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：光の速さの 0.60 倍で近づく電荷。いまの位置は P から 3.0 m、いま P に届いた光が出たのは 7.5 m 手前（25 ns 前）
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 1.5
  let P = 0
  line((-7.9 * k, 0), (0.5, 0), stroke: (paint: c.line, thickness: 1pt))
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((0.0, -0.18), anchor: "north", lab(size: 8.5pt)[P])
  // 遅れた位置
  circle((-7.5 * k, 0), radius: 0.16, fill: white, stroke: (paint: c.sub, thickness: 0.9pt, dash: "densely-dotted"))
  content((-7.5 * k - 0.1, -0.24), anchor: "north-west", lab(size: 8.5pt, fill: c.sub)[25 ns 前の位置])
  charge((-3.0 * k, 0), 1, r: 0.16)
  content((-3.0 * k, -0.24), anchor: "north", lab(size: 8.5pt)[いまの位置])
  // 光の道
  line((-7.5 * k, 0.62), (0, 0.62), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  content((-3.75 * k, 0.72), anchor: "south", lab(size: 8.5pt, fill: c.red)[光は 25 ns で 7.5 m 進み、いま P に着く])
  line((-7.5 * k, 0.2), (-7.5 * k, 0.62), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  line((0, 0.12), (0, 0.62), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  // 電荷の道
  line((-7.5 * k + 0.22, 0.0), (-3.0 * k - 0.22, 0.0), stroke: (paint: c.ink, thickness: 1.2pt), mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content((-5.25 * k, 0.08), anchor: "south", lab(size: 8.5pt)[電荷は 4.5 m 進む])
  // いまの距離
  line((-3.0 * k, -0.85), (0, -0.85), stroke: (paint: c.sub, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((-1.5 * k, -0.95), anchor: "north", lab(size: 8.5pt, fill: c.sub)[3.0 m])
})

// 図6.2：近づく棒の伸び。長さ 0.60 m の棒が 0.60c で P へ近づく。後ろの端の光は 5.0 ns 早く出て、前の端の光といっしょに届く
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 3.3      // 1 m を 3.3 cm
  let X(d) = (4.5 - d) * k     // P からの距離 d（m）を図の横の位置に（右へ行くほど P に近い）
  let rod(y, a, b, f, st) = rect((X(a), y - 0.13), (X(b), y + 0.13), fill: f, stroke: st, radius: 0.04)
  let stt = (paint: c.ink, thickness: 0.9pt)
  let (y1, y2, y3) = (2.4, 1.2, 0)
  for d in (4.5, 3.0) { line((X(d), y1 + 0.35), (X(d), y3 - 0.35), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted")) }
  // 5.0 ns 前
  rod(y1, 4.5, 3.9, c.gray-l, stt)
  circle((X(4.5), y1), radius: 0.09, fill: c.red, stroke: none)
  content((X(4.5) - 0.3, y1), anchor: "east", lab(size: 8.5pt)[5.0 ns 前])
  content((X(4.5) + 0.05, y1 + 0.2), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[後ろの端から光が出る])
  // 前の端から光が出る時刻
  rod(y2, 3.6, 3.0, c.gray-l, stt)
  arr((X(4.5), y2 + 0.42), (X(3.0), y2 + 0.42), color: c.red, w: 1.2pt)
  content((X(3.95), y2 + 0.47), anchor: "south", lab(size: 8.5pt, fill: c.red)[光は 1.5 m 進む])
  line((X(4.5), y2), (X(3.6) - 0.05, y2), stroke: (paint: c.ink, thickness: 0.9pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  content((X(4.05), y2 - 0.08), anchor: "north", lab(size: 8.5pt)[棒は 0.90 m 進む])
  circle((X(3.0), y2), radius: 0.09, fill: c.red, stroke: none)
  content((X(4.5) - 0.3, y2), anchor: "east", lab(size: 8.5pt)[そのあと])
  content((X(3.0) + 0.15, y2), anchor: "west", lab(size: 8.5pt, fill: c.red, w: 3.5cm, al: left)[前の端の光が出て、\ いっしょに進みはじめる])
  // P が受けとる姿
  rect((X(4.5), y3 - 0.22), (X(3.0), y3 + 0.22), fill: c.purple-l, stroke: (paint: c.purple, thickness: 1.1pt), radius: 0.04)
  content((X(3.75), y3), lab(size: 8.5pt, fill: c.purple)[1.5 m に伸びた棒])
  content((X(4.5) - 0.3, y3), anchor: "east", lab(size: 8.5pt, fill: c.purple)[P が見る姿])
  arr((X(3.0) + 0.35, y3), (X(3.0) + 1.3, y3), color: c.red, w: 1.2pt)
  content((X(3.0) + 1.4, y3), anchor: "west", lab(size: 8.5pt)[P へ])
})

// 図1.2　観測時刻30 ns、光速0.30 m/ns。3本の長さは距離に比例。
#let fig-sources = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let p = (0, 0)
  for (d, a) in ((3, 34deg), (6, 0deg), (9, -12deg)) {
    let q = (-0.78 * d * calc.cos(a), 0.78 * d * calc.sin(a))
    let t = 30 - calc.round(d / 0.30)
    arr(q, p, color: c.red, w: 1.05pt)
    charge(q, 1, r: 0.15)
    content((q.at(0) - 0.28, q.at(1)), anchor: "east", lab([#d m　出発 #t ns]))
  }
  circle(p, radius: 0.09, fill: c.ink, stroke: none)
  content((0.25, 0), anchor: "west", lab([P　到着 30 ns]))
})
