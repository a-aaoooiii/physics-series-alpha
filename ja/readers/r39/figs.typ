// 読み物 第39巻の図（CeTZ）
// 曲線はすべて式から描く。式と、図に書いた数は checks/check_r39.py で確かめる。
// 色の意味（章をまたいで変えない）：粒子の波と確率密度＝青、ふつうの粒子（古典）＝灰色の破線、段・壁・井戸＝灰色。
// 割合のグラフ（図1.2・2.3）は、はね返る割合＝青、通り抜ける割合＝橙。図4.1 は本編 図5.1、図5.3 は本編 図7.1 と同じ色。
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, fplot

#let axst = (paint: c.sub, thickness: 0.6pt)
#let axmk = (end: "stealth", fill: c.sub, scale: 0.4)
#let blu(w: 1.3pt) = (paint: c.blue, thickness: w)
#let gdash = (paint: c.sub, thickness: 0.9pt, dash: "dashed")
#let ch(q) = (calc.exp(q) + calc.exp(-q)) / 2
#let sh(q) = (calc.exp(q) - calc.exp(-q)) / 2

// 数値の約束：ℏ²/(2m) = 0.0381 eV·nm²（電子）。1.0 eV の電子の波数は 5.123 /nm、波長は 1.226 nm。
#let H = 0.0381
#let K1 = calc.sqrt(1.0 / H)

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, h, body, col, fc, size: 9.5pt) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, text(size: size, weight: "bold", fill: col, body))
  }
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let xs = (2.1, 6.8, 11.5)
  // おわりにでは1ページに収めるため、縦の間隔だけを少し詰める（箱と矢印は同じ）
  let (yt, yr, y1, y2, yb) = if route { (5.62, 4.6, 3.4, 1.95, -0.05) } else { (6.3, 5.1, 3.7, 2.05, -0.15) }
  if route {
    let rt = (paint: c.purple.transparentize(50%), thickness: 5pt, cap: "round")
    line((6.8, yt - 0.4), (6.8, yr + 0.4), stroke: rt)
    for x in xs {
      line((x, yr - 0.4), (x, y1 + 0.4), stroke: rt)
      line((x, y1 - 0.4), (x, y2 + 0.4), stroke: rt)
    }
    line((6.8, yb + 0.4), (6.8, 1.0), stroke: rt)
  }
  node((6.8, yt), 2.6, 0.4, [粒子の波 $phi$（前の巻の方程式）], c.blue, c.blue-l)
  line((6.8, yt - 0.44), (6.8, yr + 0.46), stroke: st, mark: mk)
  node((6.8, yr), 6.5, 0.4, [2つの決まり：境目でつながる ／ 遠くで限りなくふくらまない], c.ink, c.gray-l, size: 9pt)
  let cols = (
    ([段], [壁], [途中で終わる], [引き返す・通り抜ける]),
    ([井戸], [ばね], [ふちを坂にする], [とびとび・底も0でない]),
    ([点の井戸], [並んだ壁], [等間隔に並べる], [1つだけ・帯とすき間]),
  )
  for (i, (a, b, name, res)) in cols.enumerate() {
    let x = xs.at(i)
    line((x, yr - 0.44), (x, y1 + 0.46), stroke: st, mark: mk)
    node((x, y1), 1.15, 0.4, a, c.sub, white)
    line((x, y1 - 0.44), (x, y2 + 0.46), stroke: st, mark: mk)
    content((x + 0.16, (y1 + y2) / 2), anchor: "west", lab(size: 8pt)[#name])
    node((x, y2), 1.15, 0.4, b, c.sub, white)
    content((x, y2 - 0.55), anchor: "north", lab(size: 8.5pt, fill: c.blue)[#res])
  }
  node((6.8, yb), 6.5, 0.4, [広がりの下限 $sigma_x sigma_p >= ℏ \/ 2$], c.purple, c.purple-l)
  line((6.8, yb + 0.44), (6.8, 1.0), stroke: st, mark: mk)
  content((6.98, 0.66), anchor: "west", lab(size: 8pt)[閉じこめるほど、運動量が広がる])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((0.78, 3.85), 1)
    tag((0.78, 2.4), 2)
    tag((5.48, 3.85), 3)
    tag((5.48, 2.4), 4)
    tag((10.18, 3.85), 5)
    tag((10.18, 2.4), 5)
    tag((0.3, 0.35), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：波の細かさ（波数）が 0.6 倍になる境目。はね返る波の高さは 1/4、先へ進む波の高さは 1.25、長さは 1/0.6 倍
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let J = 6.4
  // (a) 太いロープから細いロープへ
  content((0, 5.95), anchor: "west", text(size: 8.5pt, weight: "bold")[(a) ロープを走る山])
  let h = 0.55
  let g(x, x0, w) = calc.exp(-(x - x0) * (x - x0) / (2 * w * w))
  let rope(y0, f) = {
    line(..range(0, 161).map(i => { let x = J * i / 160; (x, y0 + f(x)) }), stroke: (paint: c.ink, thickness: 2.8pt))
    line(..range(0, 161).map(i => { let x = J + (13.2 - J) * i / 160; (x, y0 + f(x)) }), stroke: (paint: c.ink, thickness: 1pt))
  }
  rope(4.9, x => h * g(x, J - 2.6, 0.4))
  arr((J - 2.0, 5.3), (J - 1.2, 5.3), color: c.sub, w: 0.8pt)
  content((1.0, 5.08), anchor: "south", lab(size: 8pt)[太いロープ])
  content((11.9, 5.08), anchor: "south", lab(size: 8pt)[細いロープ])
  rope(3.95, x => if x < J { h / 4 * g(x, J - 2.4, 0.4) } else { 1.25 * h * g(x, J + 2.4 / 0.6, 0.4 / 0.6) })
  arr((J - 3.5, 4.3), (J - 4.3, 4.3), color: c.sub, w: 0.8pt)
  arr((J + 5.0, 4.4), (J + 5.8, 4.4), color: c.sub, w: 0.8pt)
  content((J - 2.4, 4.2), anchor: "south", lab(size: 8pt)[小さくはね返る])
  line((J, 3.75), (J, 5.5), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  // (b) 粒子の波
  content((0, 3.3), anchor: "west", text(size: 8.5pt, weight: "bold")[(b) 段に来た電子の波])
  rect((J, -0.35), (13.2, 0.2), fill: c.gray-l, stroke: none)
  line((0, -0.35), (J, -0.35), (J, 0.2), (13.2, 0.2), stroke: (paint: c.sub, thickness: 1pt))
  content((J + 3.4, -0.08), lab(size: 8pt, fill: c.sub)[段（ポテンシャルエネルギーが高いところ）])
  let k = 2 * calc.pi / 1.45
  let A = 0.45
  line(..range(0, 241).map(i => { let x = J * i / 240; (x, 1.95 + A * calc.cos(k * (x - J))) }), stroke: blu())
  line(..range(0, 241).map(i => { let x = J * i / 240; (x, 0.6 + A / 4 * calc.cos(k * (x - J))) }), stroke: blu(w: 1pt))
  line(..range(0, 241).map(i => { let x = J + (13.2 - J) * i / 240; (x, 1.4 + 1.25 * A * calc.cos(0.6 * k * (x - J))) }), stroke: blu())
  content((3.1, 2.46), anchor: "south", lab(size: 8pt, fill: c.blue)[来る波（高さ $1$）])
  arr((4.6, 2.62), (5.4, 2.62), color: c.blue, w: 0.8pt)
  content((3.1, 0.8), anchor: "south", lab(size: 8pt, fill: c.blue)[はね返る波（高さ $1 \/ 4$）])
  arr((1.3, 0.96), (0.5, 0.96), color: c.blue, w: 0.8pt)
  content((9.8, 2.05), anchor: "south", lab(size: 8pt, fill: c.blue)[段の上の波（高さ $1.25$、波長は約1.7倍）])
  arr((9.4, 2.62), (10.2, 2.62), color: c.blue, w: 0.8pt)
  line((J, 0.2), (J, 2.95), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
})

// 図1.2：はね返る割合 R（青）と通る割合 T（橙）。横は E/V0。s = √(1 − V0/E) として R = ((1 − s)/(1 + s))²
#let rstep(e) = if e <= 1 { 1.0 } else { let s = calc.sqrt(1 - 1 / e); calc.pow((1 - s) / (1 + s), 2) }
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 2.45
  line((0, 0), (4.35 * sx, 0), stroke: axst, mark: axmk)
  content((4.38 * sx, 0), anchor: "west", lab(size: 8pt)[$E \/ V_0$])
  line((0, 0), (0, 1.2 * sy), stroke: axst, mark: axmk)
  content((0, 1.22 * sy), anchor: "south", lab(size: 8pt)[割合])
  for v in (1, 2, 3, 4) {
    line((v * sx, 0), (v * sx, -0.08), stroke: axst)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  for (v, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: axst)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  // ふつうの粒子のはね返る割合：E < V0 で1、E > V0 で0
  line((0, 1 * sy), (1 * sx, 1 * sy), (1 * sx, 0), (4 * sx, 0), stroke: gdash)
  fplot(e => rstep(e), 0, 4, sx: sx, sy: sy, n: 500, stroke: blu())
  fplot(e => 1 - rstep(e), 1, 4, sx: sx, sy: sy, n: 500, stroke: (paint: c.orange, thickness: 1.3pt))
  let e0 = 1 / 0.64
  circle((e0 * sx, sy / 16), radius: 0.07, fill: c.blue, stroke: none)
  line((e0 * sx, sy / 16 + 0.08), (e0 * sx + 0.35, 0.3 * sy), stroke: (paint: c.blue, thickness: 0.5pt))
  content((e0 * sx + 0.3, 0.31 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$E = 1.0$~eV、$V_0 = 0.64$~eV：$1 \/ 16$])
  content((3.0 * sx, 0.93 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[越える割合 $T$])
  content((3.4 * sx, 0.05 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[はね返る割合 $R$])
  content((0.5 * sx, 0.8 * sy), lab(size: 8pt, fill: c.sub, w: 1.7cm)[ふつうの\ 粒子の $R$])
})

// 図1.3：E = 1.0 eV、高さ 1.25 eV（E = 0.8V0）の段。x < 0 で 4cos²(kx + δ)、x > 0 で 3.2e^(−2κx)。
// tan δ = κ/k = 0.5。横は nm、縦は来る波だけのときを1とする確率密度。図2.1 と同じ目盛り。
#let denaxes(y1, xr) = {
  import cetz.draw: *
  let sx = 2.6
  let sy = 0.54
  line((-1.95 * sx, 0), (xr * sx, 0), stroke: axst, mark: axmk)
  content((xr * sx + 0.05, 0), anchor: "west", lab(size: 8pt)[$x$（nm）])
  line((-1.9 * sx, 0), (-1.9 * sx, 4.5 * sy), stroke: axst, mark: axmk)
  content((-1.9 * sx, 4.55 * sy), anchor: "south", lab(size: 8pt)[見つかりやすさ])
  for v in (1, 2, 3, 4) {
    line((-1.9 * sx, v * sy), (-1.9 * sx - 0.08, v * sy), stroke: axst)
    content((-1.9 * sx - 0.12, v * sy), anchor: "east", lab(size: 8pt)[$#v$])
  }
  for v in (-1, 0, 1) {
    line((v * sx, 0), (v * sx, -0.08), stroke: axst)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
}
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6
  let sy = 0.54
  rect((0, 0), (1.8 * sx, 4.3 * sy), fill: c.gray-l, stroke: none)
  denaxes(4, 1.95)
  content((0.95 * sx, 4.0 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[段（どこまでも続く）])
  let d = calc.atan(0.5)
  let kap = 0.5 * K1
  fplot(x => 4 * calc.pow(calc.cos(K1 * x * 1rad + d), 2), -1.9, 0, sx: sx, sy: sy, n: 300, stroke: blu())
  fplot(x => 3.2 * calc.exp(-2 * kap * x), 0, 1.8, sx: sx, sy: sy, n: 100, stroke: blu())
  content((0.3 * sx, 1.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[しみ出して、消えていく])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：同じ電子（E = 0.8V0）と、同じ高さの壁（κa = 1.5、a = 0.586 nm）。横を λ で測った定数は本編 図2.1 と同じ：
// x < 0 で 1.876300 + 1.872218 cos(−0.974399 − 4πx/λ)、壁の中で |C|²ch² + |D|²sh² − 2·3.098014 ch·sh、x > a で T = 0.123699
#let LAM = 2 * calc.pi / K1
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6
  let sy = 0.54
  let aa = 1.5 / (0.5 * K1)
  rect((0, 0), (aa * sx, 4.3 * sy), fill: c.gray-l, stroke: none)
  denaxes(4, 1.95)
  content((aa * sx / 2, 4.0 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[壁])
  fplot(x => 1.876300 + 1.872218 * calc.cos(-0.974399 - 4 * calc.pi * x / LAM), -1.9, 0, sx: sx, sy: sy, n: 300, stroke: blu())
  fplot(x => { let q = calc.pi * x / LAM; 2.927861 * calc.pow(ch(q), 2) + 3.298960 * calc.pow(sh(q), 2) - 2 * 3.098014 * ch(q) * sh(q) }, 0, aa, sx: sx, sy: sy, n: 60, stroke: blu())
  fplot(x => 0.123699, aa, 1.8, sx: sx, sy: sy, n: 4, stroke: blu())
  content((1.25 * sx, 0.75 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[小さな波が残る])
  arr((1.25 * sx - 0.4, 0.5 * sy), (1.25 * sx + 0.4, 0.5 * sy), color: c.blue, w: 0.8pt)
})

// 図2.2：針と表面。表面の高さ h(x) = 0.10 Σ exp(−(x − x_i)²/(2·0.09²)) nm（原子の間隔 0.28 nm、x = 0.84 nm の1個が抜けている）、
// 針までの距離 d = 0.60 − h。電流は exp(−2κ(d − 0.50))、κ = 10 /nm
#let atoms22 = (-0.28, 0.0, 0.28, 0.56, 1.12, 1.40, 1.68, 1.96)
#let hsurf(x) = atoms22.map(p => 0.10 * calc.exp(-(x - p) * (x - p) / (2 * 0.09 * 0.09))).sum()
#let cur22(x) = calc.exp(-20 * (0.60 - hsurf(x) - 0.50))
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.6
  let sv = 4.0 // 高さ方向は 1 nm を 4 cm（距離の差 0.10 nm が 0.4 cm）
  let yb = 2.75
  // 表面
  let pts = range(0, 241).map(i => { let x = 1.68 * i / 240; (x * sx, yb + (hsurf(x) - 0.10) * sv) })
  line((0, yb - 0.95), ..pts, (1.68 * sx, yb - 0.95), close: true, fill: c.gray-l, stroke: none)
  line(..pts, stroke: (paint: c.sub, thickness: 1pt))
  for p in atoms22 { if p >= 0 and p <= 1.68 { circle((p * sx, yb - 0.55), radius: 0.09, fill: c.sub, stroke: none) } }
  content((1.68 * sx + 0.25, yb - 0.5), anchor: "west", lab(size: 8pt, fill: c.sub)[表面の原子])
  // 針（表面の山から 0.50 nm 上を、同じ高さで動く）
  let tx = 0.28 * sx
  let ty = yb + 0.5 * sv
  line((tx, ty), (tx - 0.35, ty + 0.75), (tx + 0.35, ty + 0.75), close: true, fill: c.line, stroke: (paint: c.sub, thickness: 0.8pt))
  content((tx - 0.45, ty + 0.45), anchor: "east", lab(size: 8pt)[針])
  arr((tx + 0.55, ty + 0.4), (tx + 1.75, ty + 0.4), color: c.sub, w: 0.8pt)
  content((tx + 1.85, ty + 0.4), anchor: "west", lab(size: 8pt)[同じ高さのまま動かす])
  line((0, ty), (1.68 * sx, ty), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  for (p, name) in ((0.28, [0.50 nm]), (0.84, [0.60 nm])) {
    line((p * sx, ty - 0.03), (p * sx, yb + (hsurf(p) - 0.10) * sv + 0.03), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content((p * sx + 0.12, (ty + yb) / 2), anchor: "west", lab(size: 8pt)[#name])
  }
  content((0.84 * sx, yb - 0.66), anchor: "north", lab(size: 8pt)[1個抜けている])
  // 電流
  let sy = 1.25
  line((0, 0), (1.76 * sx, 0), stroke: axst, mark: axmk)
  content((1.78 * sx, 0), anchor: "west", lab(size: 8pt)[針の位置])
  line((0, 0), (0, 1.25 * sy), stroke: axst, mark: axmk)
  content((-0.12, 1.32 * sy), anchor: "east", lab(size: 8pt)[電流])
  line((0, sy), (-0.08, sy), stroke: axst)
  content((-0.12, sy), anchor: "east", lab(size: 8pt)[$1$])
  fplot(cur22, 0, 1.68, sx: sx, sy: sy, n: 300, stroke: (paint: c.orange, thickness: 1.3pt))
  content((0.84 * sx, 0.45), anchor: "south", lab(size: 8pt, fill: c.orange)[約7分の1])
})

// 図2.3：高さ 1.4 eV、厚さ 0.50 nm の壁の透過率。横は E（eV）
#let tun23(e) = {
  let V = 1.4
  let a = 0.5
  if e < 0.999 * V { let q = calc.sqrt((V - e) / H) * a; 1 / (1 + V * V * calc.pow(sh(q), 2) / (4 * e * (V - e))) }
  else if e > 1.001 * V { let q = calc.sqrt((e - V) / H) * a; 1 / (1 + V * V * calc.pow(calc.sin(q), 2) / (4 * e * (e - V))) }
  else { 1 / (1 + V * a * a / (4 * H)) }
}
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.65
  let sy = 2.4
  line((0, 0), (5.3 * sx, 0), stroke: axst, mark: axmk)
  content((5.33 * sx, 0), anchor: "west", lab(size: 8pt)[$E$（eV）])
  line((0, 0), (0, 1.2 * sy), stroke: axst, mark: axmk)
  content((0, 1.22 * sy), anchor: "south", lab(size: 8pt)[通り抜ける割合 $T$])
  for v in (1, 2, 3, 4, 5) {
    line((v * sx, 0), (v * sx, -0.08), stroke: axst)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  for (v, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: axst)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((0, 0), (1.4 * sx, 0), (1.4 * sx, 1 * sy), (5 * sx, 1 * sy), stroke: gdash)
  fplot(tun23, 0.01, 5, sx: sx, sy: sy, n: 500, stroke: (paint: c.orange, thickness: 1.3pt))
  circle((2.904 * sx, 1 * sy), radius: 0.07, fill: c.orange, stroke: none)
  content((2.904 * sx, 1.06 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[2.9 eV で、全部通る])
  line((2.904 * sx, 0), (2.904 * sx, 1 * sy), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  content((1.46 * sx, 0.12 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[壁の高さ 1.4 eV])
  content((1.34 * sx, 0.72 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[ふつうの粒子])
})

// ── 第3章 ─────────────────────────────────────────────
// 幅 1.0 nm、深さ 2.44 eV（R = 4）の有限井戸。3つの状態は ξ = 1.25235、2.47458、3.59530（E = (ξ/4)²·2.4384 eV）
#let V3 = 16 * H / 0.25
// 左の遠くで0に近づく解を、右へのばす。x は nm（井戸は −0.5〜0.5）。井戸の中の山の高さが1になるようにそろえる
#let shoot(E, x) = {
  let xi = 0.5 * calc.sqrt(E / H)
  let et = 0.5 * calc.sqrt((V3 - E) / H)
  let u = x / 0.5
  let pk = calc.sqrt(1 + (et / xi) * (et / xi))
  if u < -1 { calc.exp(et * (u + 1)) / pk }
  else if u <= 1 { (calc.cos(xi * (u + 1)) + et / xi * calc.sin(xi * (u + 1))) / pk }
  else {
    let p = calc.cos(2 * xi) + et / xi * calc.sin(2 * xi)
    let d = -xi * calc.sin(2 * xi) + et * calc.cos(2 * xi)
    ((p + d / et) / 2 * calc.exp(et * (u - 1)) + (p - d / et) / 2 * calc.exp(-et * (u - 1))) / pk
  }
}
#let E31 = calc.pow(1.2523532 / 4, 2) * V3
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.0
  let sy = 1.35
  rect((-1.05 * sx, -1.3 * sy), (-0.5 * sx, 1.35 * sy), fill: c.gray-l, stroke: none)
  rect((0.5 * sx, -1.3 * sy), (1.05 * sx, 1.35 * sy), fill: c.gray-l, stroke: none)
  line((-1.05 * sx, 0), (1.13 * sx, 0), stroke: axst, mark: axmk)
  content((1.14 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  for (E, st) in ((0.22, (paint: c.blue, thickness: 1.1pt, dash: "dashed")), (0.26, (paint: c.blue, thickness: 1.1pt, dash: "dotted")), (E31, blu(w: 1.7pt))) {
    let pts = ()
    for i in range(0, 421) {
      let x = -1.02 + 2.04 * i / 420
      let y = if E == E31 and x > 0.5 { shoot(E31, -x) } else { shoot(E, x) }
      if calc.abs(y) > 1.25 { break }
      pts.push((x * sx, y * sy))
    }
    line(..pts, stroke: st)
  }
  content((0.92 * sx, 1.22 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[低すぎる（0.22 eV）])
  content((1.03 * sx, 0.17 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[ちょうど（0.24 eV）])
  content((0.92 * sx, -1.2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[高すぎる（0.26 eV）])
  content((0, -0.75 * sy), lab(size: 8pt, fill: c.sub)[井戸（幅 1.0 nm）])
  content((-0.78 * sx, -0.75 * sy), lab(size: 8pt, fill: c.sub)[壁])
  content((0.68 * sx, -0.75 * sy), lab(size: 8pt, fill: c.sub)[壁])
  arr((-0.98 * sx, 0.55 * sy), (-0.6 * sx, 0.55 * sy), color: c.sub, w: 0.8pt)
  content((-0.79 * sx, 0.62 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[描く向き])
})

// 図3.2：3つの準位（左）と、同じ幅のかたい壁の箱の準位 0.376、1.504、3.384 eV（右）
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6
  let sy = 1.2
  let w = 1.12
  rect((-w * sx, 0), (-0.5 * sx, V3 * sy), fill: c.gray-l, stroke: none)
  rect((0.5 * sx, 0), (w * sx, V3 * sy), fill: c.gray-l, stroke: none)
  line((-w * sx, V3 * sy), (-0.5 * sx, V3 * sy), (-0.5 * sx, 0), (0.5 * sx, 0), (0.5 * sx, V3 * sy), (w * sx, V3 * sy), stroke: (paint: c.sub, thickness: 1pt))
  let amp = 0.3
  for (n, xi, lbl, sym) in ((0, 1.2523532, [0.24 eV], [左右で同じ]), (1, 2.4745768, [0.93 eV], [左右で反対]), (2, 3.5953049, [2.0 eV], [左右で同じ])) {
    let et = calc.sqrt(16 - xi * xi)
    let e = calc.pow(xi / 4, 2) * V3
    let ev = calc.rem(n, 2) == 0
    let f(x) = {
      let u = calc.abs(x / 0.5)
      let sg = if ev or x >= 0 { 1 } else { -1 }
      if u <= 1 { if ev { calc.cos(xi * u) } else { sg * calc.sin(xi * u) } }
      else { sg * (if ev { calc.cos(xi) } else { calc.sin(xi) }) * calc.exp(-et * (u - 1)) }
    }
    line((-w * sx, e * sy), (w * sx, e * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line(..range(0, 281).map(i => { let x = -w + 2 * w * i / 280; (x * sx, (e + amp * f(x)) * sy) }), stroke: blu())
    content((-w * sx - 0.1, e * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[#lbl])
    let nodes = if n == 0 { () } else if n == 1 { (0,) } else { (-0.25 * calc.pi / xi, 0.25 * calc.pi / xi) }
    for x in nodes { circle((x * sx, e * sy), radius: 0.09, fill: white, stroke: 1.1pt + c.blue) }
    content((w * sx + 0.12, e * sy), anchor: "west", lab(size: 8pt)[#(n + 1) 段目　節#n 個])
    content((w * sx + 0.12, e * sy - 0.33), anchor: "west", lab(size: 8pt, fill: c.sub)[#sym])
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt)[幅 1.0 nm、深さ 2.4 eV の井戸])
  // かたい壁の箱（右）
  let ox = 7.4
  line((ox - 1.0, 3.75 * sy), (ox - 1.0, 0), (ox + 1.0, 0), (ox + 1.0, 3.75 * sy), stroke: (paint: c.sub, thickness: 1.8pt))
  for (e, lbl) in ((0.376, [0.38 eV]), (1.504, [1.5 eV]), (3.384, [3.4 eV])) {
    line((ox - 1.0, e * sy), (ox + 1.0, e * sy), stroke: (paint: c.sub, thickness: 1.2pt))
    content((ox + 1.12, e * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[#lbl])
  }
  content((ox, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[同じ幅の、かたい壁の箱])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：幅 s = σ/ℓ のガウス型の波で、運動エネルギーの平均 1/(8s²)、ポテンシャルエネルギーの平均 s²/2 と、その和（ℏω が単位）
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.6
  let sy = 2.2
  line((0, 0), (1.85 * sx, 0), stroke: axst, mark: axmk)
  content((1.87 * sx, 0), anchor: "west", lab(size: 8pt)[波の幅 $sigma$（$ell$ が単位）])
  line((0, 0), (0, 1.72 * sy), stroke: axst, mark: axmk)
  content((0, 1.74 * sy), anchor: "south", lab(size: 8pt)[エネルギー（$ℏ omega$ が単位）])
  let m = 1 / calc.sqrt(2)
  for (v, t) in ((0.5, [$0.5$]), (m, [$0.71$]), (1, [$1$]), (1.5, [$1.5$])) {
    line((v * sx, 0), (v * sx, -0.08), stroke: axst)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  for (v, t) in ((0.5, [$0.5$]), (1, [$1$]), (1.5, [$1.5$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: axst)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(s => 1 / (8 * s * s), 0.28, 1.72, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(s => s * s / 2, 0.0, 1.72, sx: sx, sy: sy, n: 200, stroke: (paint: c.green, thickness: 1.1pt, dash: "densely-dotted"))
  fplot(s => 1 / (8 * s * s) + s * s / 2, 0.284, 1.72, sx: sx, sy: sy, n: 200, stroke: blu(w: 1.5pt))
  line((0, 0.5 * sy), (m * sx, 0.5 * sy), (m * sx, 0), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  circle((m * sx, 0.5 * sy), radius: 0.08, fill: c.ink, stroke: none)
  for v in (0.5, 1) { circle((v * sx, 0.625 * sy), radius: 0.08, fill: white, stroke: (paint: c.ink, thickness: 1pt)) }
  content((0.53 * sx, 0.68 * sy), anchor: "south-west", lab(size: 8pt)[どちらも $0.625$])
  content((0.32 * sx, 1.55 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[和])
  content((1.58 * sx, 0.11 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[運動エネルギー])
  content((1.42 * sx, 0.86 * sy), anchor: "north-west", lab(size: 8pt, fill: c.green)[ポテンシャルエネルギー])
})

// 図4.2：はしごの間隔くらべ。箱は 1、4、9、16（いちばん下を1とする）、ばねは 1/2、3/2、5/2、7/2（ℏω が単位）
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.23
  line((-1.0, 4.05), (-1.0, 0), (1.0, 0), (1.0, 4.05), stroke: (paint: c.sub, thickness: 1.6pt))
  for (i, v) in (1, 4, 9, 16).enumerate() {
    line((-1.0, v * u), (1.0, v * u), stroke: blu())
    content((1.12, v * u), anchor: "west", lab(size: 8pt, fill: c.blue)[$#v$])
  }
  content((0, -0.15), anchor: "north", lab(size: 8.5pt)[かたい壁の箱])
  content((-1.15, 0.0), anchor: "east", lab(size: 8pt, fill: c.sub)[底])
  // ばね：V = y²/2（y = x/ℓ）。ℏω = w cm、1ℓ = q cm
  let ox = 7.0
  let w = 1.04
  let q = 0.72
  let ym = calc.sqrt(7.7)
  line(..range(0, 101).map(i => { let y = -ym + 2 * ym * i / 100; (ox + y * q, y * y / 2 * w) }), stroke: (paint: c.sub, thickness: 1.6pt))
  for n in range(4) {
    let e = n + 0.5
    let yt = calc.sqrt(2 * e)
    line((ox - yt * q, e * w), (ox + yt * q, e * w), stroke: blu())
  }
  for (n, t) in ((0, [$1 \/ 2$]), (1, [$3 \/ 2$]), (2, [$5 \/ 2$]), (3, [$7 \/ 2$])) {
    content((ox + calc.sqrt(2 * (n + 0.5)) * q + 0.15, (n + 0.5) * w), anchor: "west", lab(size: 8pt, fill: c.blue)[#t])
  }
  for n in range(3) {
    line((ox, (n + 0.5) * w + 0.03), (ox, (n + 1.5) * w - 0.03), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
    content((ox + 0.1, (n + 1) * w), anchor: "west", lab(size: 8pt)[$ℏ omega$])
  }
  content((ox, -0.15), anchor: "north", lab(size: 8.5pt)[ばね])
  content((ox - 0.5, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[底])
})

// 図4.3：n = 10 の確率密度 |φ_10|²（青）と、同じエネルギーで往復するおもりの見つかりやすさ 1/(π√(21 − y²))（灰色の破線）
#let herm(n, y) = {
  let a = 1.0
  let b = 2.0 * y
  if n == 0 { return a }
  for k in range(1, n) {
    let c2 = 2.0 * y * b - 2.0 * k * a
    a = b
    b = c2
  }
  b
}
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.85
  let sy = 6.6
  let yt = calc.sqrt(21)
  line((-6.2 * sx, 0), (6.4 * sx, 0), stroke: axst, mark: axmk)
  content((6.45 * sx, 0), anchor: "west", lab(size: 8pt)[$x$（$ell$ が単位）])
  for v in (-4, -2, 0, 2, 4) {
    line((v * sx, 0), (v * sx, -0.08), stroke: axst)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  for v in (-yt, yt) { line((v * sx, 0), (v * sx, 0.36 * sy), stroke: (paint: c.line, thickness: 0.8pt)) }
  let norm = calc.pow(2, 10) * 3628800 * calc.sqrt(calc.pi)
  fplot(y => calc.pow(herm(10, y), 2) * calc.exp(-y * y) / norm, -6, 6, sx: sx, sy: sy, n: 600, stroke: blu(w: 1.1pt))
  fplot(y => calc.min(0.34, 1 / (calc.pi * calc.sqrt(yt * yt - y * y))), -yt + 0.004, yt - 0.004, sx: sx, sy: sy, n: 400, stroke: (paint: c.sub, thickness: 1.3pt, dash: "dashed"))
  content((yt * sx + 0.12, 0.33 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[折り返し点])
  content((0, 0.2 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$n = 10$ の状態])
  content((0, 0.265 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[破線：往復するおもり])
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：同じ強さ α のまま幅をせまめた井戸の束縛状態（灰色の破線。幅 1.0/κ と 0.4/κ）と、点の井戸の e^(−κ|x|)（青）。x = 0 の値を1にそろえる。
// 横は 1/κ が単位。偶関数の条件から ξ = 0.41013、0.58825、η = 0.17832、0.39238（κa = 0.2、0.5）
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.7
  let sy = 2.6
  line((-3.1 * sx, 0), (3.25 * sx, 0), stroke: axst, mark: axmk)
  content((3.28 * sx, 0), anchor: "west", lab(size: 8pt)[$x$（$1 \/ kappa$ が単位）])
  for v in (-2, -1, 1, 2) {
    line((v * sx, 0), (v * sx, -0.08), stroke: axst)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  for (aa, xi, eta, st) in ((0.5, 0.58825, 0.39238, "dotted"), (0.2, 0.41013, 0.17832, "dashed")) {
    let f(u) = { let au = calc.abs(u); if au <= aa { calc.cos(xi * au / aa) } else { calc.cos(xi) * calc.exp(-eta * (au - aa) / aa) } }
    line(..range(0, 241).map(i => { let u = -3.0 + 6.0 * i / 240; (u * sx, f(u) * sy) }), stroke: (paint: c.sub, thickness: 1pt, dash: st))
  }
  fplot(u => calc.exp(-calc.abs(u)), -3.0, 3.0, sx: sx, sy: sy, n: 240, stroke: blu(w: 1.6pt))
  arr((0, -0.08), (0, -0.95), color: c.sub, w: 1.4pt)
  content((0.15, -0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[点の井戸（幅0、強さは有限）])
  content((0.12, 1.02 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[ここで折れる])
  content((1.55 * sx, 0.72 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[点線・破線：幅のある井戸])
  content((1.55 * sx, 0.57 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[（点線のほうが幅が広い）])
})

// 図5.2：並んだ壁の中の波。P = 3。1区間（u = 0〜1）の形は φ(u) = (sin q(1 − u) + μ sin qu)/sin q（q = ka）で、1つ進むと μ 倍。
// 上：ka = 3π/2、μ = e^(iKa)（cos Ka = −0.6366）の実部。下：ka = π/2、μ = 3.537（大きいほう）
#let kpf(x) = calc.cos(x) + 3 * calc.sin(x) / x
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.0
  let walls(y0, y1) = for n in range(6) { line((n * s, y0), (n * s, y1), stroke: (paint: c.sub, thickness: 2pt)) }
  // 上：とれるエネルギー
  let q1 = 1.5 * calc.pi
  let th = calc.acos(kpf(q1)) / 1rad
  let A = 0.42
  let y1 = 3.55
  walls(y1 - 0.85, y1 + 0.85)
  line((0, y1), (5 * s, y1), stroke: (paint: c.line, thickness: 0.5pt))
  let pts = ()
  for n in range(5) {
    for i in range(0, 61) {
      let u = i / 60
      let v = (calc.sin(q1 * (1 - u)) * calc.cos(n * th) + calc.sin(q1 * u) * calc.cos((n + 1) * th)) / calc.sin(q1)
      pts.push(((n + u) * s, y1 + A * v))
    }
  }
  line(..pts, stroke: blu())
  content((5 * s + 0.2, y1 + 0.2), anchor: "west", lab(size: 8pt, fill: c.blue)[とれるエネルギー：])
  content((5 * s + 0.2, y1 - 0.2), anchor: "west", lab(size: 8pt, fill: c.blue)[どこまでも伝わる])
  // 下：とれないエネルギー
  let q2 = 0.5 * calc.pi
  let mu = kpf(q2) + calc.sqrt(kpf(q2) * kpf(q2) - 1)
  let B = 2.1 / calc.pow(mu, 4)
  walls(-0.15, 2.3)
  line((0, 0), (5 * s, 0), stroke: (paint: c.line, thickness: 0.5pt))
  let pts = ()
  for n in range(4) {
    for i in range(0, 41) {
      let u = i / 40
      let v = calc.pow(mu, n) * (calc.sin(q2 * (1 - u)) + mu * calc.sin(q2 * u)) / calc.sin(q2)
      pts.push(((n + u) * s, B * v))
    }
  }
  line(..pts, stroke: blu())
  arr((4 * s + 0.12, 2.0), (4 * s + 0.55, 2.5), color: c.blue, w: 1pt)
  for (n, t) in ((1, [3.5倍]), (2, [13倍]), (3, [44倍])) {
    content((n * s, -0.2), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0, -0.2), anchor: "north", lab(size: 8pt)[1倍])
  content((4 * s, -0.2), anchor: "north", lab(size: 8pt)[157倍])
  content((5 * s + 0.2, 1.2), anchor: "west", lab(size: 8pt, fill: c.blue)[とれないエネルギー：])
  content((5 * s + 0.2, 0.8), anchor: "west", lab(size: 8pt, fill: c.blue)[限りなくふくらむ])
})

// 図5.3：判定の数 cos ka + P sin ka/ka（P = 3）と ±1。許容帯は [1.9765, π]、[4.3493, 2π]、[7.0843, 3π]、[10.0073, 4π]
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.78
  let sy = 0.8
  rect((0, -1 * sy), (12.9 * sx, 1 * sy), fill: c.gray-l, stroke: none)
  line((0, 0), (13.2 * sx, 0), stroke: axst, mark: axmk)
  content((13.25 * sx, 0), anchor: "west", lab(size: 8pt)[$k a$])
  line((0, -1.7 * sy), (0, 4.25 * sy), stroke: axst, mark: axmk)
  content((0, 4.3 * sy), anchor: "south", lab(size: 8pt)[判定の数])
  for (v, t) in ((1, [$1$]), (-1, [$-1$]), (3, [$3$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: axst)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  let base = -1.57
  line((0, base), (13.2 * sx, base), stroke: axst, mark: axmk)
  for (a, b) in ((1.9765, calc.pi), (4.3493, 2 * calc.pi), (7.0843, 3 * calc.pi), (10.0073, 4 * calc.pi)) {
    for q in (a, b) {
      let y = kpf(q) * sy
      line((q * sx, y), (q * sx, base), stroke: (paint: c.sub, thickness: 0.65pt, dash: "dashed"))
      circle((q * sx, y), radius: 0.052, fill: c.ink, stroke: none)
    }
    line((a * sx, base), (b * sx, base), stroke: (paint: c.green, thickness: 3.4pt, cap: "butt"))
  }
  for (i, t) in ([$pi$], [$2 pi$], [$3 pi$], [$4 pi$]).enumerate() {
    content(((i + 1) * calc.pi * sx, base - 0.16), anchor: "north", lab(size: 8pt)[#t])
  }
  fplot(kpf, 0.02, 4 * calc.pi, sx: sx, sy: sy, n: 600, stroke: blu())
  for (q, t, p) in ((calc.pi / 2, [$1.91$：とれない], (3.45, 2.4)), (1.5 * calc.pi, [$-0.64$：とれる], (3.65, 1.33))) {
    let a = (q * sx, kpf(q) * sy)
    line(a, (p.first(), p.last() - 0.24), stroke: 0.55pt + c.sub)
    circle(a, radius: 0.075, fill: c.ink, stroke: none)
    content(p, lab[#t])
  }
  content((13.25 * sx, base), anchor: "west", lab[$k a$])
  content((9.3, 1.5), lab(fill: c.green)[緑は許容帯])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：つり鐘の形（ガウス型）の波の、位置（左）と運動量（右）の分布。せまい波（実線）は σx = 0.5・σp = 1、広い波（破線）は σx = 1・σp = 0.5（ℏ = 1 とする目盛り）
#let gs(x, s) = calc.exp(-x * x / (2 * s * s)) / (s * calc.sqrt(2 * calc.pi))
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.85
  let sy = 3.0
  for (ox, lbl, ttl, s1, s2) in ((0, [位置 $x$], [位置の分布], 0.5, 1.0), (7.3, [運動量 $p$], [運動量の分布], 1.0, 0.5)) {
    line((ox - 3.3 * sx, 0), (ox + 3.4 * sx, 0), stroke: axst, mark: axmk)
    content((ox + 3.4 * sx, -0.12), anchor: "north-east", lab(size: 8pt)[#lbl])
    content((ox, 0.86 * sy), anchor: "south", lab(size: 8.5pt)[#ttl])
    line(..range(0, 201).map(i => { let x = -3.2 + 6.4 * i / 200; (ox + x * sx, gs(x, s1) * sy) }), stroke: blu(w: 1.6pt))
    line(..range(0, 201).map(i => { let x = -3.2 + 6.4 * i / 200; (ox + x * sx, gs(x, s2) * sy) }), stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  }
  content((0.62 * sx, 0.6 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[せまい波])
  content((1.6 * sx, 0.2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[広い波])
  content((7.3 + 0.62 * sx, 0.6 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[広い波])
  content((7.3 + 1.6 * sx, 0.2 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[せまい波])
})

// 図6.2　ℏ = 1、位置の標準偏差はどちらも 1/2
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (ox, p, endx, title, col) in ((0, 0.5, 4.4, [運動量の広がり 1/2], c.sub), (6.8, 1, 1.52, [運動量の広がり 1], c.blue)) {
    let s = 4.7 / endx
    let f(t) = (ox + t * s, 1.14 * (0.25 - t + t * t * p * p))
    let h = 0.5 / (p * p)
    line((ox, -1.03), (ox, 1.42), stroke: axst, mark: axmk)
    line((ox, 0), (ox + 5.12, 0), stroke: axst, mark: axmk)
    content((ox + 5.3, 0), lab[$lambda$])
    content((ox - 0.13, 0), anchor: "east", lab[0])
    content((ox + 2.35, 1.61), lab[#title])
    curve(f, 0, endx, stroke: if p == 1 { blu() } else { gdash })
    if p < 1 { line(f(h), (ox + h * s, 0), stroke: 0.6pt + c.sub) }
    circle(f(h), radius: 0.069, fill: col, stroke: none)
    content((ox + h * s, if p < 1 { 0.36 } else { -0.48 }), lab(fill: col, if p < 1 { [$lambda = 2$ で $-3 \/ 4$] } else { [$lambda = 1 \/ 2$ で 0] }))
  }
})
