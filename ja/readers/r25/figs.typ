// 読み物第25巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r25.py で確かめる（図を直したら、そちらも直す）。
// 色の意味（章をまたいで同じ）：
//   青＝右向きの線・1歩と、場の向きにそう線（流線・電気力線）。橙＝上向きの線・1歩と、等ポテンシャル線（線は破線）。
//   緑＝写したあとの点や形（像）。紫＝たどる道（窓）。赤＝特異点（×）や縁などの特別な点。
//   一様な流れ U z では、流線（右向きの線）が青、等ポテンシャル線（上向きの線）が橙になるので、第1・2章と第2・6章で色がそろう。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c, ii
#import "/template/common/figs.typ": arr, curve, lab, axes2, xy-axes, fplot

// ── 小さな部品 ─────────────────────────────────────
// 特異点の印（×）
#let xm(p, col: c.red, d: 0.09, w: 1.5pt) = {
  import cetz.draw: *
  line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: w))
  line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: w))
}
#let pol(r, t) = (r * calc.cos(t), r * calc.sin(t))
#let cmul(p, q) = (p.at(0) * q.at(0) - p.at(1) * q.at(1), p.at(0) * q.at(1) + p.at(1) * q.at(0))
// 座標軸（正の向きと負の向きの長さを別に決める）
#let ax(x0, x1, y0, y1, xl: [実軸], yl: [虚軸]) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((x0, 0), (x1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0), (0, y1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  if xl != none { content((x1 + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl)) }
  if yl != none { content((0, y1 + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub, yl)) }
}
#let bl(body, col, size: 8pt) = box(fill: white, inset: 1.2pt, lab(size: size, fill: col, body))
#let cap(body) = text(size: 9pt, body)

// ── 見取り図（はじめに図0.1、おわりに図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let hh = 0.47
  let node(p, w, ttl, sub, col, fc) = {
    rect((p.at(0) - w, p.at(1) - hh), (p.at(0) + w, p.at(1) + hh), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content((p.at(0), p.at(1) + 0.17), text(size: 9.5pt, weight: "bold", fill: col, ttl))
    content((p.at(0), p.at(1) - 0.23), lab(size: 8pt, fill: c.sub, sub))
  }
  let A = (7.2, 0)
  let B = (7.2, -1.6)
  let D = (7.2, -3.2)
  let F = (7.2, -4.8)
  let C = (1.5, -1.6)
  let H = (1.5, -4.8)
  let E = (12.8, -3.2)
  let G = (12.8, -4.8)
  let (wa, wb, wc, wd) = (2.0, 1.65, 1.5, 1.6)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round")
    line((A.at(0), A.at(1) - hh), (B.at(0), B.at(1) + hh), stroke: rt)
    line((B.at(0) - wb, B.at(1)), (C.at(0) + wc, C.at(1)), stroke: rt)
    line((C.at(0), C.at(1) - hh), (H.at(0), H.at(1) + hh), stroke: rt)
    line((B.at(0), B.at(1) - hh), (D.at(0), D.at(1) + hh), stroke: rt)
    line((D.at(0) + wd, D.at(1)), (E.at(0) - wd, E.at(1)), stroke: rt)
    line((D.at(0), D.at(1) - hh), (F.at(0), F.at(1) + hh), stroke: rt)
    line((F.at(0) + wd, F.at(1)), (G.at(0) - wd, G.at(1)), stroke: rt)
  }
  node(A, wa, [平面の点としての複素数], [かけ算は、回して伸ばす], c.ink, c.gray-l)
  node(B, wb, [正則関数], [どの向きでも同じ微分], c.purple, c.purple-l)
  node(C, wc, [平面の場], [湧き出しも渦もない], c.blue, c.blue-l)
  node(H, wc, [形を写した場], [隅の流れ、板の縁], c.blue, c.blue-l)
  node(D, wd, [1周の積分は0], [道と、その内側で正則], c.green, c.green-l)
  node(E, wd, [縁が中を決める], [円の中心は、縁の平均], c.green, c.green-l)
  node(F, wd, [留数だけが残る], [特異点の強さを数える], c.red, c.red-l)
  node(G, wd, [実数の積分と応答], [因果律が見える], c.orange, c.orange-l)
  let v(p, q, body) = {
    line((p.at(0), p.at(1) - hh - 0.06), (q.at(0), q.at(1) + hh + 0.07), stroke: st, mark: mk)
    content((p.at(0) + 0.22, (p.at(1) + q.at(1)) / 2), anchor: "west", lab(size: 8.5pt, body))
  }
  v(A, B, [すぐそばでは、回して伸ばすだけ])
  v(B, D, [コーシーの積分定理])
  v(D, F, [道を縮める])
  v(C, H, [角を保って写す])
  line((C.at(0) + wc + 0.07, C.at(1)), (B.at(0) - wb - 0.07, B.at(1)), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.5))
  let mx = (C.at(0) + wc + B.at(0) - wb) / 2
  content((mx, B.at(1) + 0.14), anchor: "south", lab(size: 8pt)[コーシー-リーマン])
  content((mx, B.at(1) - 0.14), anchor: "north", lab(size: 8pt)[の関係式])
  let h(p, q, wp, wq, up, dn) = {
    line((p.at(0) + wp + 0.06, p.at(1)), (q.at(0) - wq - 0.07, q.at(1)), stroke: st, mark: mk)
    let m = (p.at(0) + wp + q.at(0) - wq) / 2
    content((m, p.at(1) + 0.14), anchor: "south", lab(size: 8.5pt, up))
    content((m, p.at(1) - 0.14), anchor: "north", lab(size: 8.5pt, dn))
  }
  h(D, E, wd, wd, [1点だけ], [正則でなくす])
  h(F, G, wd, wd, [半円を足して], [閉じる])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((A.at(0) - wa - 0.32, A.at(1)), 1)
    tag((B.at(0) - 0.3, (A.at(1) + B.at(1)) / 2), 2)
    tag((3.32, B.at(1) - 0.36), 2)
    tag((B.at(0) - 0.3, (B.at(1) + D.at(1)) / 2), 3)
    tag((9.1, D.at(1) + 0.36), 4)
    tag((D.at(0) - 0.3, (D.at(1) + F.at(1)) / 2), 4)
    tag((9.15, F.at(1) - 0.36), 5)
    tag((C.at(0) - 0.3, (C.at(1) + H.at(1)) / 2), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：写真（かどは 0、2、2+i、i）に 1+i をかける。どの点も 45° 回って √2 倍になる
#let fig11 = {
  let photo(m, col, fc, tip, nm) = {
    import cetz.draw: *
    let f(p) = cmul(m, p)
    line(f((0, 0)), f((2, 0)), f((2, 1)), f((0, 1)), close: true, fill: fc, stroke: (paint: col, thickness: 1pt))
    // 写真の中身：山と太陽（裏返っていないことが見えるように、左右で形を変える）
    line(..((0.15, 0.12), (0.65, 0.72), (0.95, 0.36), (1.2, 0.56), (1.6, 0.12)).map(f), close: true, fill: col.transparentize(70%), stroke: (paint: col, thickness: 0.7pt))
    circle(f((1.62, 0.7)), radius: 0.11 * calc.sqrt(m.at(0) * m.at(0) + m.at(1) * m.at(1)), fill: col, stroke: none)
    arr((0, 0), f((2, 1)), color: col, w: 1.3pt, s: 0.6)
    circle(f((2, 1)), radius: 0.05, fill: col, stroke: none)
  }
  let grid-pts() = {
    import cetz.draw: *
    for x in range(-1, 4) { line((x, -0.25), (x, 3.3), stroke: (paint: c.line, thickness: 0.4pt)) }
    for y in range(0, 4) { line((-1.3, y), (3.2, y), stroke: (paint: c.line, thickness: 0.4pt)) }
    ax(-1.3, 3.3, -0.3, 3.4)
    content((1, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
    content((-0.08, 1), anchor: "east", bl([$ii$], c.sub))
  }
  let pa = cetz.canvas(length: 1.02cm, {
    import cetz.draw: *
    grid-pts()
    photo((1, 0), c.blue, c.blue-l, none, none)
    content((2.06, 1.06), anchor: "south-west", bl([$2 + ii$], c.blue))
  })
  let pb = cetz.canvas(length: 1.02cm, {
    import cetz.draw: *
    grid-pts()
    photo((1, 1), c.green, c.green-l, none, none)
    content((1.1, 3.08), anchor: "south-west", bl([$1 + 3 ii$], c.green))
    content((2.08, 1.95), anchor: "west", bl([$2 + 2 ii$], c.green))
    arc((0, 0), start: 0deg, stop: 45deg, radius: 0.75, anchor: "origin", stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
    content((0.82, 0.32), anchor: "west", bl([$45 degree$], c.red))
  })
  grid(columns: 3, column-gutter: 4mm, row-gutter: 4pt, align: center + horizon,
    pa, text(size: 9pt)[$times (1 + ii)$#linebreak()→], pb,
    cap[(a) もとの写真], [], cap[(b) $1 + ii$ をかけたあと])
}

// 図1.2：方眼（0 ≦ x, y ≦ 1.5、0.5 おき）を z² で写す。右向きの線 y = b（青）と上向きの線 x = a（橙の破線）
#let fig12 = {
  let ks = (0.5, 1.0, 1.5)
  let pa = cetz.canvas(length: 1.5cm, {
    import cetz.draw: *
    ax(-0.25, 1.85, -0.25, 1.75)
    for b in ks { line((0, b), (1.5, b), stroke: (paint: c.blue, thickness: 1pt)) }
    for a in ks { line((a, 0), (a, 1.5), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed")) }
    circle((1, 1), radius: 0.055, fill: c.red, stroke: none)
    content((1.04, 1.05), anchor: "south-west", bl([$1 + ii$], c.red))
    content((1, -0.05), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
    content((-0.05, 1), anchor: "east", lab(size: 8pt, fill: c.sub)[$ii$])
  })
  let pb = cetz.canvas(length: 0.8cm, {
    import cetz.draw: *
    ax(-2.6, 2.85, -0.35, 4.75)
    for b in ks { curve(x => (x * x - b * b, 2 * b * x), 0, 1.5, n: 60, stroke: (paint: c.blue, thickness: 1pt)) }
    for a in ks { curve(y => (a * a - y * y, 2 * a * y), 0, 1.5, n: 60, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed")) }
    circle((0, 2), radius: 0.1, fill: c.red, stroke: none)
    content((0.16, 2.2), anchor: "south-west", bl([$2 ii$], c.red))
    content((1, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
    content((-1, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$-1$])
  })
  grid(columns: 3, column-gutter: 6mm, row-gutter: 4pt, align: center + horizon,
    pa, text(size: 9pt)[2乗#linebreak()→], pb,
    cap[(a) $z$ の平面の方眼], [], cap[(b) $z^2$ の行き先])
}

// 図1.3：z が 4 から半径4の円を1周すると、√z は 2 から −2 へ（半径2の半円）。2周目で 2 に戻る
#let fig13 = {
  let num(p, n, col) = {
    import cetz.draw: *
    circle(p, radius: 0.17, fill: col, stroke: none)
    content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
  }
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let R = 1.5
    ax(-2.05, 2.35, -1.95, 1.95)
    circle((0, 0), radius: R, stroke: (paint: c.blue, thickness: 1.2pt))
    arc((0, 0), start: 30deg, stop: 58deg, radius: R, anchor: "origin", stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
    for (k, t) in ((1, 90deg), (2, 180deg), (3, 270deg)) { num(pol(R, t), k, c.blue) }
    num((R, 0.19), 0, c.blue)
    num((R, -0.19), 4, c.blue)
    content((R + 0.24, 0.2), anchor: "south-west", bl([$4$], c.blue))
    content((0.24, R + 0.06), anchor: "south-west", bl([$4 ii$], c.blue))
    content((-R - 0.24, 0.1), anchor: "south-east", bl([$-4$], c.blue))
    content((0.24, -R - 0.06), anchor: "north-west", bl([$-4 ii$], c.blue))
    xm((0, 0))
  })
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let R = 1.5
    ax(-2.05, 2.35, -1.95, 1.95)
    arc((0, 0), start: 0deg, stop: 180deg, radius: R, anchor: "origin", stroke: (paint: c.green, thickness: 1.4pt))
    arc((0, 0), start: 60deg, stop: 74deg, radius: R, anchor: "origin", stroke: (paint: c.green, thickness: 1.4pt), mark: (end: "stealth", fill: c.green, scale: 0.6))
    arc((0, 0), start: 180deg, stop: 360deg, radius: R, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
    arc((0, 0), start: 262deg, stop: 280deg, radius: R, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
    for k in range(5) { num(pol(R, k * 45deg), k, c.green) }
    content((R + 0.24, 0.1), anchor: "south-west", bl([$2$], c.green))
    content((0.24, R + 0.06), anchor: "south-west", bl([$2 ii$], c.green))
    content((-R - 0.24, 0.1), anchor: "south-east", bl([$-2$], c.green))
    content((0.75, -1.5), anchor: "north-west", bl([2周目], c.green))
  })
  grid(columns: 2, column-gutter: 12mm, row-gutter: 4pt, align: center + horizon,
    pa, pb,
    cap[(a) $z$ の動き（半径4の円を1周）], cap[(b) $sqrt(z)$ の動き（半径2の円を半周）])
}

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：1+i から、長さ 0.1 の1歩を8方向に出し、行き先のずれを描く（どれも同じ倍率で拡大。0.1 → 0.62 cm）
#let fig21 = {
  let z0 = (1.0, 1.0)
  let mag = 6.2
  let panel(g, dir, fill-al) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    rect((-1.95, -1.95), (1.95, 1.95), stroke: (paint: c.line, thickness: 0.5pt))
    let tips = range(8).map(k => {
      let h = pol(0.1, k * 45deg)
      let w = g(h)
      (w.at(0) * mag, w.at(1) * mag)
    })
    line(..tips, close: true, fill: c.gray-l, stroke: (paint: c.line, thickness: 0.6pt))
    for k in range(8) {
      let col = if k == 0 { c.blue } else if k == 2 { c.orange } else { c.sub.lighten(35%) }
      arr((0, 0), tips.at(k), color: col, w: if k == 0 or k == 2 { 1.5pt } else { 0.7pt }, s: if k == 0 or k == 2 { 0.6 } else { 0.4 })
    }
    circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
    // 青 → 橙に回る向き
    let a0 = calc.atan2(tips.at(0).at(0), tips.at(0).at(1))
    let r = 0.36
    arc((0, 0), start: a0, stop: a0 + dir * 82deg, radius: r, anchor: "origin", stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  })
  let sq(h) = { let q = cmul(z0, h); let hh = cmul(h, h); (2 * q.at(0) + hh.at(0), 2 * q.at(1) + hh.at(1)) }
  grid(columns: 3, column-gutter: 5mm, row-gutter: 4pt, align: center + horizon,
    panel(h => h, 1, none), panel(sq, 1, none), panel(h => (h.at(0), -h.at(1)), -1, none),
    cap[(a) 8方向の1歩], cap[(b) $z^2$ での行き先], cap[(c) 折り返し $overline(z)$ での行き先])
}

// 図2.3：3つの部品。流線（青の実線）と等ポテンシャル線（橙の破線）。円の半径は等比（1.75 倍ずつ。φ や ψ の刻みが等しい）
#let radii22 = (0.45, 0.45 * 1.75, 0.45 * 1.75 * 1.75)
#let fig23 = {
  let sb = (paint: c.blue, thickness: 1pt)
  let so = (paint: c.orange, thickness: 0.9pt, dash: "dashed")
  let frame() = cetz.draw.rect((-1.8, -1.8), (1.8, 1.8), stroke: (paint: c.line, thickness: 0.5pt))
  let ys = (-1.2, -0.6, 0.0, 0.6, 1.2)
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    frame()
    for x in ys { line((x, -1.65), (x, 1.65), stroke: so) }
    for y in ys {
      line((-1.65, y), (1.65, y), stroke: sb)
      arr((-0.55, y), (-0.12, y), color: c.blue, w: 1pt, s: 0.5)
    }
  })
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    frame()
    for r in radii22 { circle((0, 0), radius: r, stroke: so) }
    for k in range(12) {
      line(pol(0.12, k * 30deg), pol(1.65, k * 30deg), stroke: sb)
      arr(pol(0.9, k * 30deg), pol(1.2, k * 30deg), color: c.blue, w: 1pt, s: 0.45)
    }
    xm((0, 0))
  })
  let pc = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    frame()
    for k in range(12) { line(pol(0.12, k * 30deg), pol(1.65, k * 30deg), stroke: so) }
    for r in radii22 {
      circle((0, 0), radius: r, stroke: sb)
      for t in (45deg, 225deg) {
        arc((0, 0), start: t - 3deg / r, stop: t + 9deg / r, radius: r, anchor: "origin", stroke: sb, mark: (end: "stealth", fill: c.blue, scale: 0.5))
      }
    }
    xm((0, 0))
  })
  grid(columns: 3, column-gutter: 6mm, row-gutter: 4pt, align: center + horizon,
    pa, pb, pc,
    cap[(a) 一様な流れ], cap[(b) 湧き出し], cap[(c) 渦])
}

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：(a) 1/(1+x²) と、級数を x⁸ まで・x¹⁰ まで足したもの。(b) 平面では、±i が円を止めている
#let F31(x) = 1 / (1 + x * x)
#let S31(x, N) = { let q = -x * x; let pw = 1; let sm = 0; for n in range(N + 1) { sm += pw; pw *= q }; sm }
#let fig31 = {
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let (sx, sy) = (1.35, 1.5)
    line((-2.2 * sx, 0), (2.25 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.45 * sy), (0, 1.75 * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((2.25 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    for x in (-1, 1) {
      line((x * sx, -0.4 * sy), (x * sx, 1.6 * sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
      content((x * sx * 0.96, -0.1), anchor: if x > 0 { "north-east" } else { "north-west" }, lab(size: 8pt, fill: c.red)[$#x$])
    }
    content((-2 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$-2$])
    content((2 * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$2$])
    // 級数の途中までの和（枠 −0.4〜1.6 の中だけ）
    for (N, xe, d) in ((4, 1.0971, "dashed"), (5, 1.0523, "dotted")) {
      curve(x => (x * sx, S31(x, N) * sy), -xe, xe, n: 120, stroke: (paint: c.green, thickness: 1.2pt, dash: d))
    }
    curve(x => (x * sx, F31(x) * sy), -2.1, 2.1, n: 100, stroke: (paint: c.ink, thickness: 1.4pt))
    content((1.2 * sx, 1.45 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$x^8$ まで])
    content((1.12 * sx, -0.4 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$x^10$ まで])
    content((1.55 * sx, 0.42 * sy), anchor: "south-west", lab(size: 8pt)[もとの関数])
  })
  let pb = cetz.canvas(length: 1.15cm, {
    import cetz.draw: *
    circle((0, 0), radius: 1, fill: c.green-l, stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
    ax(-1.6, 1.7, -1.5, 1.5)
    line((-1, 0), (1, 0), stroke: (paint: c.green, thickness: 2.4pt))
    xm((0, 1))
    xm((0, -1))
    content((0.13, 1.06), anchor: "south-west", lab(fill: c.red)[$ii$])
    content((0.13, -1.06), anchor: "north-west", lab(fill: c.red)[$-ii$])
    content((1.05, -0.07), anchor: "north-west", lab(size: 8pt)[$1$])
    content((-1.05, -0.07), anchor: "north-east", lab(size: 8pt)[$-1$])
  })
  grid(columns: 2, column-gutter: 8mm, row-gutter: 4pt, align: center + horizon,
    pa, pb,
    cap[(a) 実軸の上だけを見る], cap[(b) 平面に出て見る])
}

// 図3.2：log z のらせん階段。1段は 15°（24段で1周）。1周で1階（2π）上がる。足もとの円が、z の動く道
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b) = (1.6, 0.4)        // 円を斜めから見たときの横と縦の半径
  let q = 0.6                    // 踏み板の内側の端（外側を1として）
  let H = 1.7                    // 1階分の高さ（図の cm）
  let base = 1.05
  let P(r, t, y) = (r * a * calc.cos(t), r * b * calc.sin(t) + y)
  // 足もと：z の道
  curve(t => P(1, t * 1deg, 0), 0, 360, n: 72, stroke: (paint: c.purple, thickness: 1.4pt))
  curve(t => P(1, t * 1deg, 0), 280, 306, n: 10, stroke: (paint: c.purple, thickness: 1.4pt), mark: (end: "stealth", fill: c.purple, scale: 0.6))
  xm((0, 0))
  content((-0.15, 0), anchor: "east", lab(size: 8pt, fill: c.red)[原点])
  content((a + 0.22, 0), anchor: "west", lab(size: 8.5pt, fill: c.purple)[点 $z$（1周ごとに、同じ点へ戻る）])
  line((a, 0.08), (a, base + 2 * H), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  // 段：低いほうから順に描く。奥（sin > 0）は薄く
  for k in range(48) {
    let (t0, t1) = (k * 15deg, (k + 1) * 15deg)
    let back = calc.sin(t0 + 7.5deg) > 0
    let col = if back { c.green.lighten(45%) } else { c.green }
    let y0 = base + H * k / 24
    let y1 = base + H * (k + 1) / 24
    line(P(q, t0, y0), P(1, t0, y0), P(1, t1, y0), P(q, t1, y0), close: true, fill: if back { c.green-l } else { c.green.lighten(75%) }, stroke: (paint: col, thickness: 0.6pt))
    line(P(1, t1, y0), P(1, t1, y1), P(q, t1, y1), P(q, t1, y0), close: true, fill: if back { c.green-l } else { c.green.lighten(55%) }, stroke: (paint: col, thickness: 0.6pt))
  }
  // 同じ点 z の上の、1階ごとの値
  for k in range(3) {
    circle((a, base + k * H), radius: 0.085, fill: c.red, stroke: none)
    content((a + 0.22, base + k * H), anchor: "west", lab(size: 8.5pt)[#if k == 0 [はじめの $log z$] else if k == 1 [1周あと：$2 pi ii$ だけ増える] else [2周あと：$4 pi ii$ だけ増える]])
  }
  circle((a, 0), radius: 0.08, fill: c.purple, stroke: none)
})

// 図3.4：(a) 湧き出し 1/z と2つの窓。(b) 源のまわりの小さな円へ、道を縮める
#let W33a(t) = { let r = 0.95 + 0.12 * calc.cos(3 * t) + 0.08 * calc.sin(2 * t); (r * calc.cos(t), r * calc.sin(t)) }
#let fig34 = {
  let field() = {
    for k in range(16) {
      let t = k * 22.5deg
      cetz.draw.line(pol(0.14, t), pol(2.35, t), stroke: (paint: c.blue.lighten(35%), thickness: 0.8pt))
      arr(pol(1.55, t), pol(1.85, t), color: c.blue.lighten(20%), w: 0.8pt, s: 0.42)
    }
  }
  let ps = (paint: c.purple, thickness: 1.8pt)
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    field()
    curve(W33a, 0, 2 * calc.pi, n: 90, close: true, stroke: ps)
    curve(W33a, 1.72, 1.95, n: 6, stroke: ps, mark: (end: "stealth", fill: c.purple, scale: 0.6))
    let m = pol(1.72, 326.25deg)
    circle(m, radius: 0.42, stroke: ps)
    arc(m, start: 100deg, stop: 130deg, radius: 0.42, anchor: "origin", stroke: ps, mark: (end: "stealth", fill: c.purple, scale: 0.55))
    content((-0.98, 0.72), anchor: "south-east", bl([窓 A], c.purple, size: 9pt))
    content((m.at(0) + 0.36, m.at(1) - 0.36), anchor: "north-west", bl([窓 B], c.purple, size: 9pt))
    xm((0, 0))
  })
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let g(s) = t => { let p = W33a(t); let q = (0.36 * calc.cos(t), 0.36 * calc.sin(t)); (s * 1.95 * p.at(0) + (1 - s) * q.at(0), s * 1.95 * p.at(1) + (1 - s) * q.at(1)) }
    curve(g(1), 0, 2 * calc.pi, n: 90, close: true, fill: c.purple-l, stroke: none)
    circle((0, 0), radius: 0.36, fill: white, stroke: none)
    for s in (0.68, 0.36) { curve(g(s), 0, 2 * calc.pi, n: 90, close: true, stroke: (paint: c.purple, thickness: 0.8pt, dash: "dashed")) }
    curve(g(1), 0, 2 * calc.pi, n: 90, close: true, stroke: ps)
    curve(g(1), 1.72, 1.9, n: 6, stroke: ps, mark: (end: "stealth", fill: c.purple, scale: 0.6))
    curve(g(0), 0, 2 * calc.pi, n: 60, close: true, stroke: ps)
    for t in (3.7, 5.5) {
      let (p, q) = (g(0.95)(t), g(0.12)(t))
      arr(p, q, color: c.sub, w: 0.8pt, s: 0.45)
    }
    xm((0, 0))
  })
  grid(columns: 2, column-gutter: 12mm, row-gutter: 4pt, align: center + horizon,
    pa, pb,
    cap[(a) 湧き出しのまわりの、2つの窓], cap[(b) 道を、小さな円まで縮める])
}

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：f = z² の実部 x² − y² を、1 を中心とする半径1の円板の上に濃さで塗る（−0.5〜4）。縁の4点の値の平均が、中心の値
#let U41(x, y) = x * x - y * y
#let tone41(u) = { let s = calc.max(0, calc.min(1, (u + 0.5) / 4.5)); color.mix((white, (1 - s) * 100%), (c.green, s * 100%)) }
#let fig41 = cetz.canvas(length: 1.5cm, {
  import cetz.draw: *
  let (nr, nt) = (10, 48)
  for i in range(nr) {
    for j in range(nt) {
      let (r0, r1) = (i / nr, (i + 1) / nr)
      let (t0, t1) = (j * 360deg / nt, (j + 1) * 360deg / nt)
      let m = pol((r0 + r1) / 2, (t0 + t1) / 2)
      let col = tone41(U41(1 + m.at(0), m.at(1)))
      line(pol(r0, t0), pol(r1, t0), pol(r1, t1), pol(r0, t1), close: true, fill: col, stroke: (paint: col, thickness: 0.3pt))
    }
  }
  circle((0, 0), radius: 1, stroke: (paint: c.purple, thickness: 1.8pt))
  for (t, z, w, an, d) in (
    (0deg, [$2$], [$4$], "west", (0.12, 0)),
    (90deg, [$1 + ii$], [$2 ii$], "south", (0, 0.1)),
    (180deg, [$0$], [$0$], "east", (-0.12, 0)),
    (270deg, [$1 - ii$], [$-2 ii$], "north", (0, -0.1)),
  ) {
    let p = pol(1, t)
    circle(p, radius: 0.055, fill: c.purple, stroke: none)
    content((p.at(0) + d.at(0), p.at(1) + d.at(1)), anchor: an, lab(size: 8.5pt)[点 #z：値 #w])
  }
  circle((0, 0), radius: 0.055, fill: c.red, stroke: none)
  content((0, -0.1), anchor: "north", box(fill: white.transparentize(25%), inset: 1.5pt, radius: 1.5pt, lab(size: 8.5pt, fill: c.red)[点 $1$：値 $1$]))
})

// 図4.2：単位円の上の8点での zⁿ dz の矢印（1歩は 45° 分。矢印は向きと長さの比だけを見る）
#let fig42 = {
  let panel(n) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let R = 1.15
    circle((0, 0), radius: R, stroke: (paint: c.purple, thickness: 0.9pt))
    xm((0, 0), d: 0.07, w: 1.2pt, col: if n < 0 { c.red } else { c.line })
    for k in range(8) {
      let t = k * 45deg
      let p = pol(R, t)
      let d = pol(0.62, (n + 1) * t + 90deg)
      arr((p.at(0) - d.at(0) / 2, p.at(1) - d.at(1) / 2), (p.at(0) + d.at(0) / 2, p.at(1) + d.at(1) / 2), color: c.green, w: 1.4pt, s: 0.55)
      circle(p, radius: 0.035, fill: c.purple, stroke: none)
    }
    rect((-1.55, -1.55), (1.55, 1.55), stroke: none)
  })
  grid(columns: 3, column-gutter: 10mm, row-gutter: 4pt, align: center + horizon,
    panel(0), panel(-1), panel(-2),
    cap[(a) $1$ の項（合計は0）], cap[(b) $1 \/ z$ の項（残る）], cap[(c) $1 \/ z^2$ の項（合計は0）])
}

// 図4.3：1/(z(1−z)) = 1/z − 1/(z−1)。0 に湧き出し、1 に吸い込み。窓は |z| = 1/2 と |z| = 2
// 流線は arg z − arg(z−1) が一定の円弧（中心 1/2 + ik、半径 √(1/4 + k²)）
#let fig43 = cetz.canvas(length: 1.0cm, {
  import cetz.draw: *
  let sb = (paint: c.blue.lighten(20%), thickness: 0.9pt)
  let (X0, X1, Y0, Y1) = (-2.3, 2.9, -2.1, 2.1)
  let inside(p) = p.at(0) >= X0 and p.at(0) <= X1 and p.at(1) >= Y0 and p.at(1) <= Y1
  // 偏角の差 α = 30°, 60°, …, 150°（上下）の円弧。0 から出て 1 に入る
  for al in (30deg, 60deg, 90deg, 120deg, 150deg) {
    for sg in (1, -1) {
      let k = 0.5 / calc.tan(al)
      let rr = 0.5 / calc.sin(al)
      // 0 と 1 を見こむ角が α の弧：中心 (1/2, sg·k)
      let a0 = calc.atan2(-0.5, -k)
      let a1 = calc.atan2(0.5, -k)
      // 上の弧を a0 から時計回りに a1 まで
      let st = a0
      let en = a1
      if en > st { en = en - 360deg }
      let N = 80
      let seg = ()
      let segs = ()
      for i in range(N + 1) {
        let t = st + (en - st) * i / N
        let p = (0.5 + rr * calc.cos(t), sg * (k + rr * calc.sin(t)))
        if inside(p) { seg.push(p) } else { if seg.len() > 1 { segs.push(seg) }; seg = () }
      }
      if seg.len() > 1 { segs.push(seg) }
      for s in segs { line(..s, stroke: sb) }
      let m = (0.5, sg * (k + rr))
      if inside(m) { arr((m.at(0) - 0.1, m.at(1)), (m.at(0) + 0.1, m.at(1)), color: c.blue, w: 0.9pt, s: 0.42) }
    }
  }
  line((0, 0), (1, 0), stroke: sb)
  arr((0.62, 0), (0.8, 0), color: c.blue, w: 0.9pt, s: 0.42)
  line((0, 0), (X0, 0), stroke: sb)
  arr((-1.1, 0), (-1.35, 0), color: c.blue, w: 0.9pt, s: 0.42)
  line((X1, 0), (1, 0), stroke: sb)
  arr((2.55, 0), (2.3, 0), color: c.blue, w: 0.9pt, s: 0.42)
  let ps = (paint: c.purple, thickness: 1.8pt)
  circle((0, 0), radius: 0.5, stroke: ps)
  circle((0, 0), radius: 2, stroke: ps)
  arc((0, 0), start: 128deg, stop: 140deg, radius: 2, anchor: "origin", stroke: ps, mark: (end: "stealth", fill: c.purple, scale: 0.6))
  xm((0, 0))
  xm((1, 0))
  line((-2.35, -1.0), pol(0.5, 212deg), stroke: (paint: c.purple, thickness: 0.6pt))
  content((-2.4, -1.0), anchor: "east", lab(size: 8.5pt, fill: c.purple)[小さな窓：$2 pi ii$])
  content((-1.6, 1.42), anchor: "south-east", lab(size: 8.5pt, fill: c.purple)[大きな窓：$0$])
  content((0.06, -0.12), anchor: "north-east", bl([$0$], c.red))
  content((1.08, -0.1), anchor: "north-west", bl([$1$], c.red))
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：(a) 1/(1+x²) のグラフの下の面積。(b) 実軸に、上の半円を足して閉じた道。中に入る特異点は i だけ
#let fig51 = {
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let (sx, sy) = (0.62, 1.9)
    let pts = range(121).map(i => { let x = -4.4 + 8.8 * i / 120; (x * sx, F31(x) * sy) })
    line((-4.4 * sx, 0), ..pts, (4.4 * sx, 0), close: true, fill: c.gray-l, stroke: none)
    line((-4.6 * sx, 0), (4.9 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.1), (0, 1.3 * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((4.9 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    line(..pts, stroke: (paint: c.ink, thickness: 1.4pt))
    content((-0.1, sy + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$1$])
    content((0, 0.4 * sy), bl([面積は？], c.ink, size: 8.5pt))
    content((1.05 * sx, 0.62 * sy), anchor: "west", lab(size: 8.5pt)[$1 \/ (1 + x^2)$])
  })
  let pb = cetz.canvas(length: 1.05cm, {
    import cetz.draw: *
    let R = 1.9
    arc((0, 0), start: 0deg, stop: 180deg, radius: R, anchor: "origin", mode: "CLOSE", fill: c.purple-l, stroke: none)
    ax(-2.3, 2.4, -1.05, 2.3)
    line((-R, 0), (R, 0), stroke: (paint: c.purple, thickness: 2pt))
    arr((-1.2, 0), (-0.8, 0), color: c.purple, w: 2pt, s: 0.65)
    arr((0.9, 0), (1.3, 0), color: c.purple, w: 2pt, s: 0.65)
    arc((0, 0), start: 0deg, stop: 180deg, radius: R, anchor: "origin", stroke: (paint: c.purple, thickness: 1.5pt, dash: "dashed"))
    arc((0, 0), start: 122deg, stop: 134deg, radius: R, anchor: "origin", stroke: (paint: c.purple, thickness: 1.5pt), mark: (end: "stealth", fill: c.purple, scale: 0.65))
    xm((0, 0.75))
    xm((0, -0.75), col: c.sub, w: 0.9pt)
    content((0.16, 0.75), anchor: "west", lab(fill: c.red)[$ii$（中）])
    content((0.16, -0.75), anchor: "west", lab(fill: c.sub)[$-ii$（外）])
    content((R, -0.08), anchor: "north", lab(size: 8pt)[$R$])
    content((-R, -0.08), anchor: "north", lab(size: 8pt)[$-R$])
    content((1.45, 1.42), anchor: "south-west", lab(size: 8pt, fill: c.purple)[足した半円])
  })
  grid(columns: 2, column-gutter: 8mm, row-gutter: 4pt, align: center + horizon,
    pa, pb,
    cap[(a) 求めたいもの], cap[(b) 平面で、道を閉じる])
}

// 図5.2：(a) 応答関数の極 ±6 − 0.5i と、閉じる側。(b) その応答 G(t) ∝ e^(−0.5t) sin 6t（たたく前は0）
#let G52(t) = calc.exp(-0.5 * t) * calc.sin(6 * t)
#let fig52 = {
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let R = 1.9
    arc((0, 0), start: 0deg, stop: 180deg, radius: R, anchor: "origin", mode: "CLOSE", fill: c.gray-l, stroke: none)
    arc((0, 0), start: 180deg, stop: 360deg, radius: R, anchor: "origin", mode: "CLOSE", fill: c.purple-l, stroke: none)
    ax(-2.3, 2.35, -2.2, 2.25, xl: none, yl: none)
    line((-R, 0), (R, 0), stroke: (paint: c.purple, thickness: 2pt))
    arr((-1.0, 0), (-0.5, 0), color: c.purple, w: 2pt, s: 0.65)
    arr((0.6, 0), (1.1, 0), color: c.purple, w: 2pt, s: 0.65)
    arc((0, 0), start: 0deg, stop: 180deg, radius: R, anchor: "origin", stroke: (paint: c.sub, thickness: 1.2pt, dash: "dashed"))
    arc((0, 0), start: 60deg, stop: 72deg, radius: R, anchor: "origin", stroke: (paint: c.sub, thickness: 1.2pt), mark: (end: "stealth", fill: c.sub, scale: 0.6))
    arc((0, 0), start: 360deg, stop: 180deg, radius: R, anchor: "origin", stroke: (paint: c.purple, thickness: 1.4pt, dash: "dashed"))
    arc((0, 0), start: 300deg, stop: 288deg, radius: R, anchor: "origin", stroke: (paint: c.purple, thickness: 1.4pt), mark: (end: "stealth", fill: c.purple, scale: 0.6))
    for sg in (1, -1) {
      xm((sg * 0.98, -0.6))
      line((sg * 0.98, -0.08), (sg * 0.98, -0.48), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
    }
    content((0.98, -0.74), anchor: "north", lab(size: 8pt, fill: c.red)[$6 - 0.5 ii$])
    content((-0.98, -0.74), anchor: "north", lab(size: 8pt, fill: c.red)[$-6 - 0.5 ii$])
    content((0, 0.95), box(fill: c.gray-l, inset: 1.2pt, lab(fill: c.sub)[たたく前（$t < 0$）\ 特異点は、1つもない]))
    content((0, -1.27), box(fill: c.purple-l, inset: 1.2pt, lab(fill: c.purple)[たたいた後（$t > 0$）]))
    content((2.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$ の\ 実軸])
  })
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let (sx, sy) = (0.95, 1.5)
    line((-1.2 * sx, 0), (5.1 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -1.0 * sy), (0, 1.15 * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((5.1 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
    content((0.08, 1.15 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[動き])
    for sg in (1, -1) { curve(t => (t * sx, sg * calc.exp(-0.5 * t) * sy), 0, 4.9, n: 60, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed")) }
    line((-1.15 * sx, 0), (0, 0), stroke: (paint: c.blue, thickness: 2pt))
    curve(t => (t * sx, G52(t) * sy), 0, 4.9, n: 260, stroke: (paint: c.blue, thickness: 1.3pt))
    for k in (1, 2, 3, 4) {
      line((k * sx, -0.05), (k * sx, 0.05), stroke: (paint: c.sub, thickness: 0.5pt))
    }
    line((2 * sx, 0), (2 * sx, calc.exp(-1) * sy), stroke: (paint: c.red, thickness: 0.9pt))
    circle((2 * sx, calc.exp(-1) * sy), radius: 0.05, fill: c.red, stroke: none)
    content((2 * sx + 0.05, calc.exp(-1) * sy + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.red)[2 s で約 0.37 倍])
    content((2 * sx, -0.62 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[$2$])
    line((2 * sx, -0.08), (2 * sx, -0.6 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((-0.62 * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[ずっと0])
  })
  grid(columns: 2, column-gutter: 5mm, row-gutter: 4pt, align: center + horizon,
    pa, pb,
    cap[(a) 応答関数の極と、閉じる側], cap[(b) たたかれた振動子の動き])
}

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：上半分の一様な流れ（w の平面）と、直角の隅の流れ（z の平面）。w = z²。流線 Im w = 2xy、等ポテンシャル線 Re w = x² − y²
#let fig61 = {
  let sb = (paint: c.blue, thickness: 1.1pt)
  let so = (paint: c.orange, thickness: 0.8pt, dash: "dashed")
  let wall = (paint: c.ink, thickness: 2.8pt)
  let ks = (0.5, 1.0, 1.5, 2.0)
  let pa = cetz.canvas(length: 0.92cm, {
    import cetz.draw: *
    let (X, Y) = (2.5, 2.35)
    for k in (-2.0, -1.0, 0.0, 1.0, 2.0) { line((k, 0), (k, Y), stroke: so) }
    for k in ks {
      line((-X, k), (X, k), stroke: sb)
      arr((-0.75, k), (-0.35, k), color: c.blue, w: 1.1pt, s: 0.5)
      arr((1.3, k), (1.7, k), color: c.blue, w: 1.1pt, s: 0.5)
    }
    line((-X, 0), (X, 0), stroke: wall)
    circle((0, 0), radius: 0.08, fill: c.red, stroke: none)
    content((0, -0.14), anchor: "north", lab(size: 8pt)[まっすぐな壁])
  })
  let pb = cetz.canvas(length: 1.95cm, {
    import cetz.draw: *
    let L = 1.62
    let sq = (paint: c.orange, thickness: 0.8pt, dash: "dashed")
    // 等ポテンシャル線 x² − y² = k
    line((0, 0), (L, L), stroke: sq)
    for k in (1.0, 2.0) {
      let m = calc.sqrt(L * L - k)
      curve(t => (calc.sqrt(k + t * t), t), 0, m, n: 40, stroke: sq)
      curve(t => (t, calc.sqrt(k + t * t)), 0, m, n: 40, stroke: sq)
    }
    // 流線 2xy = k
    for k in ks {
      let a = k / (2 * L)
      curve(t => (t, k / (2 * t)), a, L, n: 80, stroke: sb)
      // 入ってくる側（上）と出ていく側（右）の矢印
      let y0 = 1.42
      let x0 = k / (2 * y0)
      let y1 = 1.24
      arr((x0, y0), (k / (2 * y1), y1), color: c.blue, w: 1.1pt, s: 0.5)
      arr((y1, k / (2 * y1)), (y0, k / (2 * y0)), color: c.blue, w: 1.1pt, s: 0.5)
    }
    line((0, L + 0.05), (0, 0), (L + 0.05, 0), stroke: wall)
    circle((0, 0), radius: 0.04, fill: c.red, stroke: none)
    content((0.82, -0.07), anchor: "north", lab(size: 8pt)[直角の隅])
  })
  grid(columns: 3, column-gutter: 5mm, row-gutter: 4pt, align: center + horizon,
    pa, text(size: 9pt)[$w = z^2$\ で写す#linebreak()←], pb,
    cap[(a) $w$ の平面（まっすぐな流れ）], [], cap[(b) $z$ の平面（隅の流れ）])
}

// 図6.2：(a) 平らな導体の面の前の一様な電場（w の平面、右半分）。(b) z = w² で戻した、板の縁のまわりの電場
// 等ポテンシャル線 Re w = c（橙の破線、0.4 おき）→ 左に開いた放物線。電気力線 Im w = d（青）→ 右に開いた放物線
#let fig62 = {
  let sb = (paint: c.blue, thickness: 1pt)
  let so = (paint: c.orange, thickness: 0.9pt, dash: "dashed")
  let ks = (0.4, 0.8, 1.2)
  let metal = (paint: c.ink, thickness: 3pt)
  let pa = cetz.canvas(length: 1.02cm, {
    import cetz.draw: *
    for cc in ks { line((cc, -1.45), (cc, 1.45), stroke: so) }
    line((0, 0), (1.6, 0), stroke: sb)
    arr((0.95, 0), (1.1, 0), color: c.blue, w: 1pt, s: 0.5)
    for d in ks {
      for sg in (1, -1) {
        line((0, sg * d), (1.6, sg * d), stroke: sb)
        arr((0.95, sg * d), (1.1, sg * d), color: c.blue, w: 1pt, s: 0.5)
      }
    }
    line((0, -1.5), (0, 1.5), stroke: metal)
    circle((0, 0), radius: 0.06, fill: c.red, stroke: none)
    content((-0.12, 1.1), anchor: "east", lab(size: 8pt)[平らな\ 導体])
  })
  let pb = cetz.canvas(length: 1.02cm, {
    import cetz.draw: *
    // 図の範囲：−2.2 ≦ x ≦ 1.8、−2 ≦ y ≦ 2
    for cc in ks {
      let m = calc.min(2.0 / (2 * cc), calc.sqrt(cc * cc + 2.2))
      curve(t => (cc * cc - t * t, 2 * cc * t), -m, m, n: 80, stroke: so)
    }
    line((0, 0), (1.8, 0), stroke: sb)
    arr((1.0, 0), (1.15, 0), color: c.blue, w: 1pt, s: 0.5)
    for d in ks {
      for sg in (1, -1) {
        let dd = sg * d
        let m = calc.min(2.0 / (2 * d), calc.sqrt(1.8 + d * d))
        curve(s => (s * s - dd * dd, 2 * s * dd), 0, m, n: 60, stroke: sb)
        let s0 = 0.62 * m
        let p0 = (s0 * s0 - dd * dd, 2 * s0 * dd)
        let tn = calc.sqrt(s0 * s0 + dd * dd)
        arr(p0, (p0.at(0) + 0.15 * s0 / tn, p0.at(1) + 0.15 * dd / tn), color: c.blue, w: 1pt, s: 0.5)
      }
    }
    line((-2.2, 0), (0, 0), stroke: metal)
    circle((0, 0), radius: 0.07, fill: c.red, stroke: none)
    content((0.1, -0.09), anchor: "north-west", bl([縁], c.red))
    content((-1.8, -0.12), anchor: "north", bl([導体の板], c.ink))
  })
  grid(columns: 3, column-gutter: 6mm, row-gutter: 4pt, align: center + horizon,
    pa, text(size: 9pt)[$w = sqrt(z)$\ で写す#linebreak()←], pb,
    cap[(a) $w$ の平面（平らな面の前）], [], cap[(b) $z$ の平面（板の縁のまわり）])
}

// 図2.2　点 1+i での線形近似。2本の像は同じ縮尺。
#let fig-turn = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 0.77
  let a = cmul((2, 2), (h, 0))
  let b = cmul((2, 2), (0, h))
  let o = (8.2, 0)
  arr((0, 0), (h, 0), color: c.blue, w: 1.5pt)
  arr((0, 0), (0, h), color: c.orange, w: 1.5pt)
  content((h + 0.18, 0), anchor: "west", lab([右], fill: c.blue))
  content((0, h + 0.18), anchor: "south", lab([上], fill: c.orange))
  arr((2.1, 0.45), (5, 0.45), color: c.sub)
  content((3.55, 0.88), lab([$2 + 2 ii$ を掛ける]))
  for (p, txt, dx) in ((a, [右の像], 1), (b, [上の像], -1)) {
    let q = (o.at(0) + p.at(0), p.at(1))
    arr(o, q, color: c.green, w: 1.5pt)
    content((q.at(0) + dx * 0.25, q.at(1) + 0.28), lab(txt, fill: c.green))
  }
  line((8.02, 0.18), (8.2, 0.36), (8.38, 0.18), stroke: c.sub + 0.65pt)
  content((8.2, 1.17), lab([90度]))
  content((8.2, -0.38), lab([長さはともに $sqrt(8)$ 倍], fill: c.green))
})

// 図3.3　円弧の各区間で dz = i z dθ。左の円弧と右の和は別の縮尺。
#let fig-sum = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let step = 0.1
  let r = 2
  let pos(t) = (6 * r * calc.sin(t), 6 * r * (1 - calc.cos(t)))
  let path = pos
  curve(path, 0, 5 * step, stroke: c.purple + 1pt)
  for j in range(5) {
    let a = pos(j * step)
    let b = pos((j + 1) * step)
    arr(a, b, color: c.purple, w: 1.45pt, s: 0.52)
    circle(a, radius: 0.046, fill: c.purple, stroke: none)
    let mid = pos((j + 0.5) * step)
    content((mid.at(0), mid.at(1) + 0.43), lab(str(j + 1), fill: c.purple))
    let y = j * step * 5
    arr((9.6, y), (9.6, y + step * 5), color: c.green, w: 1.3pt, s: 0.45)
    content((9.25, y + 0.25), lab(str(j + 1), fill: c.green))
  }
  content((2.8, -0.38), lab([各区間の角度は0.1ラジアン]))
  arr((6.35, 0.95), (8.53, 0.95), color: c.sub)
  content((7.44, 1.35), lab([$1 \/ z$ を掛ける]))
  content((10, 1.25), anchor: "west", lab([各区間で $0.1 ii$], fill: c.green))
  content((9.6, -0.38), lab([5区間で $0.5 ii$]))
})
