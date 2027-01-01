// 読み物 第34巻の図（CeTZ）
// 曲線はすべて式から描く。乱数の図は、一度だけ作って固定した値を使う。式と、図に書いた数は checks/check_r34.py で確かめる。
// 色の意味（章をまたいで変えない）：
//   青＝出た値・測った値と、その分布／緑＝ばらつき（標準偏差）の目安／
//   橙＝重ねてくらべるなめらかな線（ガウス分布、熱核、最小二乗法の直線）／
//   赤＝いま注目するところ（検出器の知らせ、分かったこと、直線からのずれ）／灰＝くらべるための線
// 章のファイルからは、使う図の名前だけを import する（companion.typ の部品を上書きしないように）。

#import "@preview/cetz:0.5.3"
#import "/template/common/physics.typ": c
#import "/template/common/figs.typ": arr, curve, lab, xy-axes, fplot

// 図4.3 のデータ：平均の動き（numpy の default_rng(3408・3416・3403) で一度だけ作って固定）。足した個数 n = 1, 2, 3, 5, 7, 10, 15, …, 1000
#let mean-gauss = (
  (-1.66, -0.07, -0.12, -0.12, 0.18, 0.39, 0.19, 0.23, 0.31, 0.29, 0.2, 0.14, 0.06, -0.04, -0.09, -0.12, -0.08, -0.1, -0.12, -0.09, -0.08, -0.06, -0.05, -0.02, 0.03, 0.01, -0.02, -0.04, -0.06, -0.06, -0.04, -0.03, -0, -0.02, -0.01, -0.01, -0.02, -0.02, -0.01, 0.02, 0.03, 0.06, 0.05, 0.06, 0.05, 0.06, 0.06, 0.05, 0.06, 0.05, 0.05, 0.05, 0.05, 0.06, 0.05, 0.05, 0.04, 0.04, 0.05, 0.05, 0.06, 0.06, 0.05, 0.05, 0.06, 0.05, 0.05, 0.05, 0.05, 0.06, 0.05, 0.05, 0.04, 0.05, 0.05, 0.04, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.04, 0.05, 0.05, 0.04, 0.04, 0.05, 0.04, 0.04, 0.04, 0.04, 0.05, 0.05, 0.05, 0.05, 0.04, 0.04, 0.04, 0.04, 0.05, 0.05, 0.06, 0.05, 0.05, 0.05, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.03, 0.04, 0.04, 0.04, 0.04, 0.04, 0.05, 0.05, 0.05, 0.05, 0.05, 0.06, 0.06, 0.06, 0.06, 0.06, 0.06, 0.06, 0.05, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.03, 0.04, 0.03, 0.03, 0.04, 0.04, 0.03, 0.03, 0.03, 0.04, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0, 0.01, 0.01, 0, 0, 0, -0, -0, -0, 0, 0),
  (-0.11, 0.54, -0.19, 0.04, -0.29, -0.09, 0.05, 0.3, 0.27, 0.33, 0.23, 0.22, 0.21, 0.14, 0.16, 0.17, 0.16, 0.16, 0.19, 0.17, 0.15, 0.11, 0.08, 0.07, 0.05, 0.05, 0.03, 0.04, 0.01, 0.02, 0.01, 0.02, 0.05, 0.04, 0.04, 0.03, 0.02, 0.02, 0.01, -0, 0.02, 0, -0, -0, 0.01, 0.02, 0.01, 0, -0, -0.02, -0.03, -0.02, -0.01, -0.01, -0.03, -0.02, -0.02, -0.02, -0.03, -0.02, -0.02, -0.02, -0.02, -0.01, -0, -0.01, -0, 0, 0.02, 0.03, 0.02, 0.02, 0.02, 0.04, 0.04, 0.05, 0.04, 0.05, 0.05, 0.06, 0.06, 0.05, 0.06, 0.05, 0.05, 0.04, 0.03, 0.02, 0.01, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.03, 0.03, 0.04, 0.04, 0.03, 0.03, 0.04, 0.04, 0.04, 0.03, 0.04, 0.04, 0.04, 0.04, 0.04, 0.05, 0.06, 0.06, 0.06, 0.06, 0.06, 0.05, 0.06, 0.06, 0.06, 0.06, 0.06, 0.06, 0.06, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.05, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.04, 0.05, 0.05, 0.05, 0.04, 0.04, 0.04, 0.03, 0.04, 0.04, 0.04, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.04, 0.03, 0.03, 0.03, 0.04, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.03, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.02, 0.03, 0.02, 0.03, 0.03, 0.03, 0.03, 0.03),
  (0.98, -0.19, -0.48, -0.33, 0.01, 0.1, 0.08, 0.19, 0.26, 0.18, 0.25, 0.25, 0.2, 0.15, 0.13, 0.16, 0.19, 0.2, 0.17, 0.13, 0.15, 0.09, 0.1, 0.07, 0.06, 0.05, 0.05, 0.08, 0.05, 0.04, 0.04, 0.03, 0.03, 0.03, 0.04, 0.06, 0.05, 0.03, 0.01, 0.02, 0.02, 0.02, 0.01, 0.03, 0.02, 0.02, 0.02, -0.01, -0, -0.02, -0.01, -0.01, -0, 0, 0.01, 0.01, -0, 0, -0.01, -0.01, -0.01, -0.02, -0.01, -0.01, -0, 0, -0, 0, 0.02, 0.01, -0, -0, -0.01, -0.01, -0.01, -0.02, -0.01, -0, -0, -0.01, 0, 0, 0, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.02, 0.02, 0.02, 0.02, 0.02, 0.01, 0.01, 0.01, 0, 0.01, 0.01, 0, 0.01, 0.01, 0.01, 0.02, 0.01, 0, 0, -0, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0, -0, -0.01, -0.01, -0.01, -0.01, -0.02, -0.02, -0.02, -0.02, -0.02, -0.01, -0.02, -0.02, -0.02, -0.02, -0.03, -0.03, -0.03, -0.02, -0.02, -0.01, -0.01, -0.01, -0.02, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0, 0, 0, -0, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.02, -0.02, -0.02, -0.02, -0.02, -0.02, -0.02, -0.01, -0.02, -0.02, -0.02, -0.01, -0.02, -0.01, -0.02, -0.02, -0.02, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0, -0, -0, -0, -0, -0, -0, -0.01, -0.01, -0.01),
)
#let mean-lorentz = (
  (-0.42, -0.42, 0.07, 3.43, 2.49, 1.55, 3.49, 2.8, 2.27, 2, 1.67, 1.68, 1.9, 1.72, 0.93, 0.34, 0.35, 0.43, 0.36, 0.27, 0.21, -0.09, -0.04, 0.1, -0.09, -1.46, -1.47, -1.53, -1.22, -1.58, -1.4, -1.4, -1.37, -1.32, -1.14, -1.15, -1.09, -3.86, -3.7, -3.51, -3.42, -3.3, -3.16, -3.15, -3.07, -3, -2.96, -2.48, -2.34, -2.26, -2.2, -2.16, -2.12, -2.05, -2.08, -2, -1.96, -1.94, -2.1, -2.1, -2.08, -2.05, -2.03, -1.96, -1.93, -1.83, -1.82, -1.78, -1.76, -1.73, -1.73, -1.71, -1.69, -1.65, -1.58, -1.54, -1.52, -1.41, -1.39, -1.36, -1.34, -1.33, -1.31, -1.3, -1.28, -1.26, -1.25, -1.22, -1.09, -1.08, -1.08, -1.07, -1.07, -1.06, -1.06, -0.72, -0.71, -0.73, -0.72, -0.72, -0.82, -0.8, -0.79, -0.75, -0.76, -0.54, -0.53, -0.53, -0.51, -0.55, -0.5, -0.52, -0.52, -0.52, -0.51, -0.5, -0.45, -0.44, -0.42, -0.37, -0.36, -0.36, -0.36, -0.35, -0.35, -0.36, -0.35, -0.36, -0.34, -0.37, -0.37, -0.4, -0.41, -0.37, -0.38, -0.38, -0.38, -0.38, -0.13, -0.14, -0.14, -0.14, -0.14, -0.13, -0.11, -0.02, -0.03, -0.05, -0, -0.09, -0.09, -0.09, -0.09, -0.1, -0.1, -0.11, -0.1, -0.05, -0.06, -0.06, -0.02, -0.05, -0.05, -0.04, -0.03, -0.02, -0.03, -0.03, -0.03, -0.01, -0, -0.02, -0.02, -0.02, -0.02, -0.04, -0.04, -0.04, -0.02, -0.02, -0.02, -0.01, 0.01, 0.01, 0, -0.01, -0, -0.01, -0.01, -0.02, -0.03, -0, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, -0.01, 0.01, 0.02),
  (0.34, -1.29, 0.13, -1.36, -0.84, -1.29, 0.75, 1.89, 0.8, 0.73, 0.63, 0.06, -0.22, 0.05, 0.06, 0.11, 0.39, 0.33, -2.68, -2.49, -2.36, -2.11, -2.05, -2.04, -1.94, -2.5, -2.33, -2.21, -2.18, -1.99, -1.89, -1.82, -1.75, 0.28, -2.53, -2.45, -2.96, -2.9, -2.81, -2.92, -2.83, -2.62, -2.5, -2.43, -2.36, -2.32, -2.26, -2.21, -2.18, -2.12, -1.68, -1.63, -1.57, -1.56, -1.5, -1.41, -1.38, -1.34, -1.31, -0.47, -0.46, -0.48, -0.48, -0.51, -0.51, -0.52, -0.45, -0.41, -0.39, -0.39, -0.36, -0.38, -0.39, -0.39, -0.41, -0.38, -0.37, -0.35, -0.29, -0.28, -0.28, -0.28, -0.32, -0.32, -0.31, -0.31, -0.33, -0.33, -0.32, -0.29, -0.28, 0.05, 0.06, 0.06, 0.06, 0.08, 0.07, 0.08, 0.1, 0.1, 0.35, 0.31, 0.31, 0.3, 0.29, 0.29, 0.29, 0.3, 0.32, -0.11, -0.2, -1.17, -1.15, -1.15, -1.15, -1.13, -1.12, -1.11, -1.1, -1.09, -1.28, -1.27, -1.27, -1.27, -1.26, -1.24, -1.22, -1.23, -1.24, -1.24, -1.26, -1.24, -1.23, -1.21, -1.19, -1.18, -1.18, -1.19, -1.19, -1.2, -1.18, -4.34, -4.3, -4.26, -4.21, -4.17, -4.14, -4.1, -4.1, -4.23, -4.16, -4.06, -4.03, -4.01, -3.98, -3.95, -3.93, -3.9, -3.87, -3.85, -3.81, -3.79, -3.77, -3.75, -3.72, -3.7, -3.62, -3.6, -3.57, -3.56, -3.54, -3.5, -3.48, -3.46, -3.44, -3.42, -3.4, -3.39, -3.37, -3.34, -3.31, -3.28, -3.26, -3.24, -3.24, -3.22, -3.22, -3.2, -3.17, -3.14, -3.12, -3.11, -3.01, -3, -2.98, -2.96, -2.96, -2.96, -2.96, -2.94, -2.92, -2.9, -2.89, -2.87),
  (-1.71, -1.06, -0.79, -0.21, 0.3, 0.03, -0.16, -0.31, -0.13, -0.03, 0.43, 0.22, 0.23, 0.28, 0.37, 0.38, 0.37, 0.24, 0.23, 0.26, 0.24, 0.3, 0.23, 0.21, 0.01, -0.09, -0.65, -0.62, -0.67, -0.66, -0.73, 1.71, 1.65, 1.64, 1.59, 1.42, 1.4, 1.24, 0.97, 0.94, 0.94, 0.89, 0.86, 0.82, 0.8, 0.78, 0.97, 0.97, 0.98, 1, 0.99, 0.98, 1.19, 1.17, 1.15, 1.14, 1.1, 1.09, 1.07, 1.03, 0.99, 0.95, 1.04, 1.16, 1.11, 1.07, 1.06, 1.03, 0.98, 0.97, 0.98, 0.96, -1.07, -1.07, -1.06, -1.06, -1.06, -1.02, -0.96, -0.69, -0.72, -0.45, -0.35, -0.86, -0.86, -0.84, -0.62, -0.59, -0.6, -0.59, -0.76, -0.75, -0.75, -0.67, -0.66, -0.64, -0.66, -0.67, -0.68, -0.67, -0.67, -0.66, -0.63, -0.65, -0.61, -0.51, -0.4, -0.38, -0.41, -0.41, -0.4, -0.4, -0.39, -0.38, -0.35, -0.39, -0.39, -0.38, -0.38, -0.38, -0.37, -0.38, -0.38, -0.37, -0.21, -0.21, -0.19, -0.18, -0.17, -0.12, -0.12, -0.12, -0.11, -0.11, -0.11, -0.15, -0.15, -0.15, -0.14, -0.14, -1.11, -1.12, -1.13, -1.13, -1.12, -1.13, -1.12, -1.12, -1.11, -1.11, -1.1, -1.09, -1.09, -1.06, -1.05, -1.04, -1.26, -1.22, -1.22, -1.21, -1.29, -1.28, -1.24, -1.22, -1.23, -1.21, -1.35, -1.33, -1.33, -1.32, -1.32, -1.31, -1.3, -1.3, -1.29, -1.29, -1.28, -1.29, -1.25, -1.26, -1.25, -1.23, -1.21, -1.2, -1.19, -1.18, -1.16, -1.16, -1.18, -1.17, -1.26, -1.24, -1.25, -2.17, -2.16, -2.42, -2.4, -2.39, -2.38, -2.36, -2.35, -2.33, -2.32, -2.31),
)
// 図3.1 のデータ：平均4のポアソン分布から取り出した 60 個（default_rng(3403)）
#let counts31 = (6, 2, 1, 2, 3, 0, 7, 1, 3, 3, 2, 8, 4, 4, 2, 3, 2, 10, 5, 7, 3, 3, 5, 4, 3, 3, 4, 2, 4, 8, 4, 4, 0, 3, 6, 5, 2, 4, 10, 4, 5, 4, 3, 6, 4, 4, 5, 4, 4, 1, 4, 5, 3, 5, 6, 2, 7, 4, 5, 5)
// 図3.3 のデータ：平均 0.25 s の指数分布の間隔を足して作った、10 s のあいだの 39 個の時刻（default_rng(3404)）
#let times33 = (0.27, 1.04, 1.08, 1.32, 1.4, 1.45, 1.6, 1.72, 1.86, 2, 2.16, 2.31, 2.39, 2.51, 3.02, 3.54, 4.25, 4.35, 4.36, 4.45, 4.65, 4.76, 4.93, 4.97, 5.29, 5.86, 6.27, 6.96, 7.34, 7.82, 7.96, 8.06, 8.16, 8.74, 8.98, 9, 9.02, 9.45, 9.7)

// ── 分布の式 ─────────────────────────────────────────
#let gauss(x, mu, s) = calc.exp(-(x - mu) * (x - mu) / (2 * s * s)) / (s * calc.sqrt(2 * calc.pi))
// 二項分布 P(n)（n = 0..N）を、となりどうしの比で順に作る
#let binom-list(N, p) = {
  let out = ()
  let P = calc.pow(1 - p, N)
  for n in range(N + 1) {
    out.push(P)
    P = P * (N - n) / (n + 1) * p / (1 - p)
  }
  out
}
// ポアソン分布 P(n)（n = 0..nmax）
#let poisson-list(lam, nmax) = {
  let out = ()
  let P = calc.exp(-lam)
  for n in range(nmax + 1) {
    out.push(P)
    P = P * lam / (n + 1)
  }
  out
}
// 目盛りつきの軸の部品（矢印の形を図のあいだでそろえる）
#let ax(a, b) = cetz.draw.line(a, b, stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
#let xtick(x, y0, body) = {
  import cetz.draw: *
  line((x, y0 - 0.06), (x, y0 + 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
  content((x, y0 - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub, body))
}
#let ytick(x0, y, body) = {
  import cetz.draw: *
  line((x0 - 0.06, y), (x0 + 0.06, y), stroke: (paint: c.sub, thickness: 0.5pt))
  content((x0 - 0.12, y), anchor: "east", lab(size: 8pt, fill: c.sub, body))
}

// ── 見取り図（はじめに 図0.1、おわりに 図0.2）─────────────────
// route: true のとき、この巻でたどった道を、章の番号つきの太い線で重ねる
#let map-draw(route: false) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let node(p, w, h, body, col, fc) = {
    rect((p.at(0) - w, p.at(1) - h), (p.at(0) + w, p.at(1) + h), radius: 0.12, fill: fc, stroke: (paint: col, thickness: 1pt))
    content(p, { set par(leading: 0.5em, first-line-indent: 0em); set align(center); text(size: 9.5pt, weight: "bold", fill: col, body) })
  }
  let small(it) = text(size: 8pt, weight: "regular", fill: c.ink, it)
  let st = (paint: c.sub, thickness: 0.8pt)
  let mk = (end: "stealth", fill: c.sub, scale: 0.5)
  let (A, B, M) = ((1.45, 0), (6.1, 0), (11.35, 0))
  let S = (7.6, -2.15)
  let K = (1.9, -2.15)
  let (W, G, T) = ((1.9, -4.5), (6.75, -4.5), (11.45, -4.5))
  if route {
    let rt = (paint: c.purple.transparentize(45%), thickness: 5pt, cap: "round")
    line((2.9, 0), (5.2, 0), stroke: rt)
    line((7.0, 0), (9.45, 0), stroke: rt)
    line((10.6, -0.45), (9.6, -1.6), stroke: rt)
    line((4.7, -2.15), (3.65, -2.15), stroke: rt)
    line((6.75, -2.75), (6.75, -3.9), stroke: rt)
    line((5.3, -2.75), (3.1, -3.9), stroke: rt)
    line((9.6, -2.75), (10.9, -3.9), stroke: rt)
  }
  node(A, 1.45, 0.45, [でたらめな1回], c.blue, c.blue-l)
  node(B, 0.9, 0.45, [分布], c.blue, c.blue-l)
  node(M, 1.9, 0.45, [平均 $mu$ と標準偏差 $sigma$], c.green, c.green-l)
  node(S, 2.9, 0.6, [独立なものを $N$ 個足す\ #small[平均は $N$ 倍、ばらつきは $sqrt(N)$ 倍]], c.red, c.red-l)
  node(K, 1.75, 0.6, [数える\ #small[ばらつきは $sqrt(n)$ ほど]], c.green, c.green-l)
  node(W, 1.75, 0.6, [でたらめに歩く\ #small[広がりは $sqrt(t)$ に比例]], c.purple, c.purple-l)
  node(G, 1.7, 0.6, [ガウス分布\ #small[つり鐘の形]], c.orange, c.orange-l)
  node(T, 1.75, 0.6, [何回も測る\ #small[平均のばらつきは $sigma \/ sqrt(N)$]], c.purple, c.purple-l)
  line((2.98, 0), (5.12, 0), stroke: st, mark: mk)
  content((4.05, 0.12), anchor: "south", lab(size: 8pt, w: 2.3cm)[起こりやすさを\ 数にする])
  line((7.08, 0), (9.37, 0), stroke: st, mark: mk)
  content((8.22, 0.12), anchor: "south", lab(size: 8pt, w: 2.2cm)[2つの数に\ まとめる])
  line((10.6, -0.53), (9.65, -1.48), stroke: st, mark: mk)
  content((10.35, -1.0), anchor: "west", lab(size: 8pt)[たくさん集める])
  line((4.62, -2.15), (3.73, -2.15), stroke: st, mark: mk)
  content((4.18, -2.02), anchor: "south", lab(size: 8pt, w: 1.2cm)[0か1\ を足す])
  line((6.75, -2.83), (6.75, -3.82), stroke: st, mark: mk)
  content((6.88, -3.34), anchor: "west", lab(size: 8pt)[分散が有限で、\ $N$ が大きい])
  line((5.3, -2.83), (3.2, -3.82), stroke: st, mark: mk)
  content((4.05, -3.25), anchor: "south-east", lab(size: 8pt)[1歩ずつ足す])
  line((9.6, -2.83), (10.8, -3.82), stroke: st, mark: mk)
  content((10.45, -3.3), anchor: "west", lab(size: 8pt)[足して、$N$ で割る])
  if route {
    let tag(p, n) = {
      circle(p, radius: 0.2, fill: c.purple, stroke: none)
      content(p, text(size: 8pt, weight: "bold", fill: white, str(n)))
    }
    tag((4.05, -0.35), 1)
    tag((8.22, -0.35), 2)
    tag((0.15, -1.55), 3)
    tag((5.05, -3.9), 4)
    tag((0.15, -3.9), 5)
    tag((13.2, -3.9), 6)
  }
})
#let figmap = map-draw(route: false)
#let figmap2 = map-draw(route: true)

// ── 第1章 ─────────────────────────────────────────────
// 図1.1：1万個の出来事を面積で。上の帯は横 11.8 cm × 縦 1.7 cm が 10000 個（左の細い帯が信号 100 個）。
// 知らせた部分は、信号の 95%（縦に 95%）と雑音の 2%（縦に 2%）。下の帯は、知らせた 293 個だけを抜き出したもの。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H, y0) = (11.8, 1.7, 1.55)
  let ws = 0.01 * W
  rect((ws, y0), (W, y0 + H), fill: c.gray-l, stroke: 0.5pt + c.sub)
  rect((0, y0), (ws, y0 + H), fill: c.blue-l, stroke: 0.5pt + c.blue)
  rect((0, y0), (ws, y0 + 0.95 * H), fill: c.red, stroke: none)
  rect((ws, y0), (W, y0 + 0.02 * H), fill: c.red, stroke: none)
  content(((ws + W) / 2, y0 + 0.62 * H), lab[雑音 9900 個])
  line((0.06, y0 + H + 0.02), (0.3, y0 + H + 0.28), stroke: 0.5pt + c.blue)
  content((0.34, y0 + H + 0.26), anchor: "west", lab(fill: c.blue)[信号 100 個])
  content((0.3, y0 + 0.36 * H), anchor: "west", lab(size: 8pt, fill: c.red)[95 個で知らせる])
  content((W - 0.1, y0 + 0.17 * H), anchor: "east", lab(size: 8pt, fill: c.red)[198 個で、まちがって知らせる])
  // 抜き出した帯（1個 0.03 cm）
  let k = 0.03
  let hb = 0.6
  arr((5.4, y0 - 0.12), (5.4, hb + 0.14), color: c.red, w: 1pt)
  content((5.6, (y0 + hb) / 2), anchor: "west", lab(size: 8pt, fill: c.red)[知らせたものだけを抜き出す])
  let x0 = 1.0
  rect((x0, 0), (x0 + 95 * k, hb), fill: c.blue-l, stroke: 1pt + c.red)
  rect((x0 + 95 * k, 0), (x0 + 293 * k, hb), fill: c.gray-l, stroke: 1pt + c.red)
  content((x0 + 95 * k / 2, hb / 2), lab(fill: c.blue)[本物の信号 95 個])
  content((x0 + (95 + 293) * k / 2, hb / 2), lab[雑音 198 個])
  content((x0 + 293 * k + 0.12, hb / 2), anchor: "west", lab(size: 8pt, fill: c.red)[合わせて 293 個])
})

// 図1.2：2つのサイコロの 36 通り。1つ目が6の行（赤い枠）だけを見たとき、印の割合が変わるか、変わらないか
#let dice-grid(ox, test, title, all, row) = {
  import cetz.draw: *
  let s = 0.4
  for i in range(1, 7) {
    for j in range(1, 7) {
      let (x, y) = (ox + (j - 1) * s, (i - 1) * s)
      let hit = test(i, j)
      rect((x, y), (x + s, y + s), fill: if hit { c.blue-l } else { white }, stroke: 0.5pt + c.line)
      if hit { circle((x + s / 2, y + s / 2), radius: 0.09, fill: c.blue, stroke: none) }
    }
    content((ox - 0.1, (i - 0.5) * s), anchor: "east", lab(size: 8pt, fill: c.sub)[#i])
    content((ox + (i - 0.5) * s, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub)[#i])
  }
  rect((ox, 5 * s), (ox + 6 * s, 6 * s), fill: none, stroke: 1.6pt + c.red)
  content((ox + 3 * s, -0.42), anchor: "north", lab(size: 8pt, fill: c.sub)[2つ目の目])
  content((ox + 3 * s, 6 * s + 0.16), anchor: "south", text(size: 9pt, weight: "bold", fill: c.blue, title))
  content((ox + 6 * s + 0.2, 5.5 * s), anchor: "west", lab(size: 8.5pt, fill: c.red)[この行では #row])
  content((ox + 6 * s + 0.2, 2.6 * s), anchor: "west", lab(size: 8.5pt)[全体では #all])
}
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  content((-0.55, 3 * 0.4), angle: 90deg, lab(size: 8pt, fill: c.sub)[1つ目の目])
  dice-grid(0, (i, j) => i + j >= 10, [和が10以上], [$6 \/ 36 = 1 \/ 6$], [$3 \/ 6 = 1 \/ 2$])
  dice-grid(7.1, (i, j) => i + j == 7, [和が7], [$6 \/ 36 = 1 \/ 6$], [$1 \/ 6$（同じ）])
})

// ── 第2章 ─────────────────────────────────────────────
// 図2.1：平均寿命 10 s の原子核が崩壊するまでの時間。柱の高さは「区間に入る確率 ÷ 幅」、曲線は p(t) = (1/10)e^(−t/10)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.128, 27)
  let tau = 10
  for (ox, w, name) in ((0, 5, [幅 5 s ごと]), (7.3, 1, [幅 1 s ごと])) {
    group({
      translate((ox, 0))
      if w == 1 {
        line((10 * sx, 0), ..range(31).map(i => { let t = 10 + i / 3; (t * sx, calc.exp(-t / tau) / tau * sy) }), (20 * sx, 0), close: true, fill: c.blue.transparentize(65%), stroke: none)
      }
      for i in range(int(40 / w)) {
        let (t0, t1) = (i * w, (i + 1) * w)
        let h = (calc.exp(-t0 / tau) - calc.exp(-t1 / tau)) / w
        rect((t0 * sx, 0), (t1 * sx, h * sy), fill: if w == 1 { c.gray-l.transparentize(70%) } else { c.gray-l }, stroke: if w == 1 { 0.4pt + c.line } else { 0.5pt + c.sub })
      }
      if w == 1 {
        fplot(t => calc.exp(-t / tau) / tau, 0, 41, sx: sx, sy: sy, stroke: 1.3pt + c.blue)
        content((13.2 * sx, 0.048 * sy), anchor: "west", lab(fill: c.blue)[$p(t)$])
        line((16 * sx, 0.012 * sy), (21.5 * sx, 0.036 * sy), stroke: 0.5pt + c.blue)
        content((21.8 * sx, 0.038 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[面積 0.23])
      }
      ax((0, 0), (43 * sx, 0))
      ax((0, 0), (0, 0.115 * sy))
      content((43 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
      content((0, 0.115 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[確率 $div$ 幅（1/s）])
      for t in (10, 20, 30, 40) { xtick(t * sx, 0, [#t]) }
      for v in (0.05, 0.1) { ytick(0, v * sy, [#v]) }
      content((40 * sx, 0.098 * sy), anchor: "east", text(size: 9pt, weight: "bold", name))
    })
  }
})

// 図2.2：平均が同じで、標準偏差の違う2つの分布（σ = 0.6 と 1.4）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.15, 3.2)
  ax((-3.6 * sx, 0), (3.8 * sx, 0))
  content((3.85 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  fplot(x => gauss(x, 0, 0.6), -3.4, 3.4, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.blue)
  fplot(x => gauss(x, 0, 1.4), -3.4, 3.4, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  line((0, 0), (0, 0.72 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  xtick(0, 0, [平均 $mu$])
  let (h1, h2) = (gauss(0.6, 0, 0.6) * sy, gauss(1.4, 0, 1.4) * sy)
  arr((0, h1), (0.6 * sx, h1), color: c.green, w: 1.2pt)
  content((0.72 * sx, h1), anchor: "west", lab(fill: c.green)[標準偏差が小さい])
  arr((0, h2), (-1.4 * sx, h2), color: c.green, w: 1.2pt)
  content((-1.5 * sx, h2 + 0.08), anchor: "south-east", lab(fill: c.green)[標準偏差が大きい])
})

// 図2.3：表 +1・裏 −1 のコイン4枚の 16 通り。1つの箱が1通り（青い丸が表、白い丸が裏）で、和ごとに積む
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (cw, ch) = (1.12, 0.4)
  let count = (0, 0, 0, 0, 0)
  for b in range(16) {
    let bits = range(4).map(i => calc.rem(calc.quo(b, calc.pow(2, i)), 2))
    let k = bits.sum()
    let (x, y) = (k * 2.1, count.at(k) * ch)
    count.at(k) += 1
    rect((x - cw / 2, y + 0.03), (x + cw / 2, y + ch - 0.03), fill: c.gray-l, stroke: 0.5pt + c.line, radius: 1.5pt)
    for i in range(4) {
      circle((x + (i - 1.5) * 0.25, y + ch / 2), radius: 0.085, fill: if bits.at(i) == 1 { c.blue } else { white }, stroke: 0.7pt + c.blue)
    }
  }
  ax((-1.0, 0), (9.5, 0))
  content((9.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[4枚の和])
  for (k, s) in ((0, $-4$), (1, $-2$), (2, $0$), (3, $+2$), (4, $+4$)) {
    xtick(k * 2.1, 0, s)
    content((k * 2.1, count.at(k) * ch + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[#count.at(k)通り])
  }
  // ばらつきの目安 ±2
  line((2.1, -0.72), (6.3, -0.72), stroke: 1.2pt + c.green, mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.5))
  content((4.2, -0.8), anchor: "north", lab(fill: c.green)[ばらつきの目安 $plus.minus 2$])
})

// 図2.4：足した枚数 N と、合計の最大 N（灰の破線）、ばらつき √N（緑）
#let fig24 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.075, 0.021)
  fplot(n => n, 0, 100, sx: sx, sy: sy, stroke: (paint: c.sub, thickness: 1pt, dash: "dashed"))
  fplot(n => calc.sqrt(n), 0, 100, sx: sx, sy: sy, stroke: 1.5pt + c.green)
  ax((0, 0), (107 * sx, 0))
  ax((0, 0), (0, 108 * sy))
  content((108 * sx, -0.14), anchor: "north-west", lab(size: 8pt, fill: c.sub)[足した枚数 $N$])
  for n in (4, 25, 50, 75, 100) { xtick(n * sx, 0, [#n]) }
  for v in (50, 100) { ytick(0, v * sy, [#v]) }
  circle((100 * sx, 100 * sy), radius: 0.06, fill: c.sub, stroke: none)
  circle((100 * sx, 10 * sy), radius: 0.07, fill: c.green, stroke: none)
  circle((4 * sx, 2 * sy), radius: 0.07, fill: c.green, stroke: none)
  content((100 * sx + 0.15, 100 * sy), anchor: "west", lab(fill: c.sub)[全部が表なら $100$])
  content((100 * sx + 0.15, 10 * sy + 0.06), anchor: "west", lab(fill: c.green)[ばらつきは $sqrt(100) = 10$])
})

// ── 第3章 ─────────────────────────────────────────────
// 図3.1：平均4の数えを 60 秒ぶん。右は、同じデータを個数ごとに積んだもの（青）と、ポアソン分布の 60 倍（橙の点）
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.128, 0.3)
  rect((0, 2 * sy), (60.5 * sx, 6 * sy), fill: c.green-l, stroke: none)
  line((0, 4 * sy), (60.5 * sx, 4 * sy), stroke: 0.9pt + c.green)
  for (i, n) in counts31.enumerate() {
    line(((i + 0.7) * sx, 0), ((i + 0.7) * sx, n * sy), stroke: 2pt + c.blue)
  }
  ax((0, 0), (63 * sx, 0))
  ax((0, 0), (0, 11.2 * sy))
  content((63 * sx - 0.1, -0.14), anchor: "north-west", lab(size: 8pt, fill: c.sub)[時刻（s）])
  content((0, 11.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[1秒間の数])
  for t in (10, 20, 30, 40, 50, 60) { xtick(t * sx, 0, [#t]) }
  for v in (0, 2, 4, 6, 8, 10) { ytick(0, v * sy, [#v]) }
  // 右：積んだもの
  group({
    translate((9.6, 0))
    let kx = 0.16
    let P = poisson-list(4, 10)
    for n in range(11) {
      let m = counts31.filter(v => v == n).len()
      if m > 0 { rect((0, (n - 0.38) * sy), (m * kx, (n + 0.38) * sy), fill: c.blue-l, stroke: 0.6pt + c.blue) }
    }
    line(..range(11).map(n => (60 * P.at(n) * kx, n * sy)), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
    for n in range(11) { circle((60 * P.at(n) * kx, n * sy), radius: 0.065, fill: c.orange, stroke: none) }
    ax((0, -0.2), (0, 11.2 * sy))
    ax((0, -0.2), (17.5 * kx, -0.2))
    content((17.5 * kx + 0.06, -0.2), anchor: "west", lab(size: 8pt, fill: c.sub)[秒の数])
    for v in (5, 10, 15) { xtick(v * kx, -0.2, [#v]) }
    for v in (0, 2, 4, 6, 8, 10) { ytick(0, v * sy, [#v]) }
    content((1.35, 9.2 * sy), anchor: "west", lab(fill: c.orange)[ポアソン分布])
  })
})

// 図3.3：上：1秒に平均4個の割合で、でたらめに来た粒子の時刻（10 s ぶん）。下：次の1個までの時間の分布 p(t) = 4e^(−4t)
#let fig33 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.18
  let y0 = 2.6
  for t in times33 { line((t * sx, y0), (t * sx, y0 + 0.62), stroke: 1.3pt + c.blue) }
  ax((0, y0), (10.35 * sx, y0))
  content((10.35 * sx + 0.06, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻（s）])
  for t in range(0, 11, step: 2) { xtick(t * sx, y0, [#t]) }
  // 下
  let (kx, ky) = (5.6, 0.36)
  line((0, 0), ..range(21).map(i => { let t = 0.1 * i / 20; (t * kx, 4 * calc.exp(-4 * t) * ky) }), (0.1 * kx, 0), close: true, fill: c.blue.transparentize(70%), stroke: none)
  fplot(t => 4 * calc.exp(-4 * t), 0, 1.25, sx: kx, sy: ky, stroke: 1.3pt + c.blue)
  ax((0, 0), (1.32 * kx, 0))
  ax((0, 0), (0, 4.4 * ky))
  content((1.32 * kx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[次の1個までの時間（s）])
  content((0.12, 4.4 * ky), anchor: "west", lab(size: 8pt, fill: c.sub)[確率 $div$ 幅])
  for t in (0.25, 0.5, 0.75, 1) { xtick(t * kx, 0, [#t]) }
  line((0.05 * kx, 1.6 * ky), (0.24 * kx, 3.0 * ky), stroke: 0.5pt + c.blue)
  content((0.25 * kx, 3.1 * ky), anchor: "west", lab(fill: c.blue)[0.1 s 以内に次が来る：33%])
})

// ── 第4章 ─────────────────────────────────────────────
// 図4.1：サイコロ 1・2・3 個の和の確率（青）。3個には、同じ平均と標準偏差のガウス分布（橙の破線）を重ねる
#let dice-ways(m) = {
  let w = (1,)
  for _ in range(m) {
    let nw = range(w.len() + 6).map(_ => 0)
    for (i, v) in w.enumerate() { for d in range(1, 7) { nw.at(i + d) += v } }
    w = nw
  }
  w
}
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 10
  for (ox, m, sx, ticks) in ((0, 1, 0.42, (1, 6)), (4.0, 2, 0.31, (2, 7, 12)), (8.9, 3, 0.25, (3, 10, 18))) {
    group({
      translate((ox, 0))
      let w = dice-ways(m)
      let tot = calc.pow(6, m)
      let x(s) = (s - m + 0.75) * sx
      for s in range(m, 6 * m + 1) {
        rect((x(s) - 0.42 * sx, 0), (x(s) + 0.42 * sx, w.at(s) / tot * sy), fill: c.blue-l, stroke: 0.6pt + c.blue)
      }
      if m == 3 {
        let sg = calc.sqrt(35 / 4)
        line(..range(81).map(i => { let s = 2 + 17 * i / 80; (x(s), gauss(s, 10.5, sg) * sy) }), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
        content((x(13.9), 0.118 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[ガウス分布])
      }
      line((-0.05, 0), (x(6 * m) + 0.6 * sx, 0), stroke: 0.5pt + c.sub)
      for s in ticks { xtick(x(s), 0, [#s]) }
      content(((x(m) + x(6 * m)) / 2, -0.55), anchor: "north", text(size: 9pt, weight: "bold")[#(m)個#if m > 1 [の和]])
    })
  }
})

// 図4.2：もとの形の違う3つ（平ら、指数分布、0か1）を N 個足し、平均0・標準偏差1にそろえたもの（青）と、ガウス分布（橙の破線）
#let fact(n) = { let f = 1.0; for i in range(2, n + 1) { f = f * i }; f }
// [0, 1] の一様な値を N 個足した和の確率密度（アーウィン・ホールの式。対称なので小さいほうの側で計算する）
#let uni-sum(N, x) = {
  if x <= 0 or x >= N { return 0.0 }
  let y = calc.min(x, N - x)
  let (s, b) = (0.0, 1.0)
  for k in range(int(calc.floor(y)) + 1) {
    s += (if calc.rem(k, 2) == 0 { 1 } else { -1 }) * b * calc.pow(y - k, N - 1)
    b = b * (N - k) / (k + 1)
  }
  s / fact(N - 1)
}
// 平均1の指数分布の値を N 個足した和の確率密度
#let exp-sum(N, x) = if x < 0 { 0.0 } else if N == 1 { calc.exp(-x) } else if x == 0 { 0.0 } else { calc.exp((N - 1) * calc.ln(x) - x - calc.ln(fact(N - 1))) }
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.55, 1.8)
  let (dx, dy) = (4.2, 1.5)
  for (col, name) in ((0, [平ら（一様）]), (1, [指数分布]), (2, [0か1（半々）])) {
    content((col * dx, 1.95), anchor: "south", text(size: 9pt, weight: "bold", fill: c.blue, name))
    for (row, N) in ((0, 1), (1, 4), (2, 30)) {
      let (ox, oy) = (col * dx, -row * dy)
      group({
        translate((ox, oy))
        if col == 0 {
          let s = calc.sqrt(N / 12)
          if N == 1 {
            let zb = 0.5 / s
            line((-3.2 * sx, 0), (-zb * sx, 0), (-zb * sx, s * sy), (zb * sx, s * sy), (zb * sx, 0), (3.2 * sx, 0), stroke: 1.3pt + c.blue)
          } else {
            fplot(z => s * uni-sum(N, N / 2 + s * z), -3.2, 3.2, sx: sx, sy: sy, n: 100, stroke: 1.3pt + c.blue)
          }
        } else if col == 1 {
          let s = calc.sqrt(N)
          if N == 1 {
            line((-3.2 * sx, 0), (-1 * sx, 0), ..range(61).map(i => { let z = -1 + 4.2 * i / 60; (z * sx, calc.exp(-(z + 1)) * sy) }), stroke: 1.3pt + c.blue)
          } else {
            fplot(z => s * exp-sum(N, N + s * z), -3.2, 3.2, sx: sx, sy: sy, n: 100, stroke: 1.3pt + c.blue)
          }
        } else {
          // 棒の高さは P(n) ÷ 間隔。間隔は、そろえた目盛りで 2/√N
          let s = calc.sqrt(N) / 2
          let P = binom-list(N, 0.5)
          for n in range(N + 1) {
            let z = (n - N / 2) / s
            if calc.abs(z) < 3.2 {
              if N == 1 { rect((z * sx - 0.05, 0), (z * sx + 0.05, 0.5 * sy), fill: c.blue-l, stroke: 0.6pt + c.blue) } else {
                rect(((z - 0.42 / s) * sx, 0), ((z + 0.42 / s) * sx, P.at(n) * s * sy), fill: c.blue-l, stroke: 0.6pt + c.blue)
              }
            }
          }
        }
        if N > 1 { fplot(z => gauss(z, 0, 1), -3.2, 3.2, sx: sx, sy: sy, n: 80, stroke: (paint: c.orange, thickness: 1pt, dash: "dashed")) }
        line((-3.3 * sx, 0), (3.3 * sx, 0), stroke: 0.5pt + c.sub)
        if N == 30 { for z in (-2, 0, 2) { xtick(z * sx, 0, [$#z$]) } }
      })
    }
  }
  for (row, N) in ((0, 1), (1, 4), (2, 30)) {
    content((-2.15, -row * dy + 0.45), anchor: "east", lab(size: 9pt)[#N 個])
  }
})

// 図4.3：平均の動き。左はガウス分布（標準偏差1）、右はローレンツ型（壁からの距離 b = 1）。3回ずつ（青・紫・灰）
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.0054, 0.32)
  let ns = (1, 2, 3, 5, 7) + range(10, 1001, step: 5)
  for (ox, data, name, note) in ((0, mean-gauss, [ガウス分布], [0に落ち着いていく]), (7.0, mean-lorentz, [ローレンツ型], [何個足しても、跳ぶ])) {
    group({
      translate((ox, 0))
      line((0, 0), (1000 * sx, 0), stroke: 0.5pt + c.line)
      for (d, col) in data.zip((c.blue, c.purple, c.sub)) {
        line(..ns.zip(d).map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: 0.9pt + col)
      }
      ax((0, -5 * sy), (1060 * sx, -5 * sy))
      ax((0, -5 * sy), (0, 5.2 * sy))
      content((1060 * sx - 0.05, -5 * sy - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$N$])
      content((0, 5.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$N$ 個の平均])
      for n in (250, 500, 750, 1000) { if n < 1000 { xtick(n * sx, -5 * sy, [#n]) } }
      for v in (-4, -2, 0, 2, 4) { ytick(0, v * sy, [$#v$]) }
      content((1000 * sx, 4.6 * sy), anchor: "east", text(size: 9pt, weight: "bold", name))
      content((1000 * sx, 3.4 * sy), anchor: "east", lab(size: 8pt, note))
    })
  }
})

// ── 第5章 ─────────────────────────────────────────────
// 図5.1：3つのランダムウォーク（100 歩。本編 第34巻 図8.1 と同じ並び）と、±√N（緑の破線）
#let walks = (
  "+++-+--+++-----++-----++++++-++-+------+--+---------+-+------+--+-+++++-+++-+++-++--+++++++++--++++-",
  "+++++-+---+--+--+-++-++-+---+----+++-+++++-++++-+-++----+++--++++++++++++----++--++-++--++----+-++-+",
  "+-+---+++-+--++-++---+--+-+++--+++-+----+--------++---+++-++-++++--+--+-++-+-+-++-+--+--+-+-+-------",
)
#let walk-pos(w) = { let (p, out) = (0, (0,)); for ch in w.clusters() { p += if ch == "+" { 1 } else { -1 }; out.push(p) }; out }
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.088, 0.075)
  let yb = -21
  line(..range(61).map(i => { let n = i * i / 36; (n * sx, calc.sqrt(n) * sy) }), ..range(61).rev().map(i => { let n = i * i / 36; (n * sx, -calc.sqrt(n) * sy) }), close: true, fill: c.green-l, stroke: none)
  for s in (1, -1) { line(..range(61).map(i => { let n = i * i / 36; (n * sx, s * calc.sqrt(n) * sy) }), stroke: (paint: c.green, thickness: 1pt, dash: "dashed")) }
  line((0, 0), (100 * sx, 0), stroke: 0.5pt + c.line)
  for (w, col) in walks.zip((c.blue, c.purple, c.sub)) {
    line(..walk-pos(w).enumerate().map(p => (p.at(0) * sx, p.at(1) * sy)), stroke: 1pt + col)
  }
  ax((0, yb * sy), (106 * sx, yb * sy))
  ax((0, yb * sy), (0, 22.5 * sy))
  content((106 * sx + 0.06, yb * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[歩数 $N$])
  content((0, 22.5 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[位置（歩幅 $a$ を1とする）])
  for n in (25, 50, 75, 100) { xtick(n * sx, yb * sy, [#n]) }
  for v in (-20, -10, 0, 10, 20) { ytick(0, v * sy, [$#v$]) }
  content((100 * sx + 0.12, 10 * sy), anchor: "west", lab(size: 8.5pt, fill: c.green)[$+sqrt(N)$])
  content((100 * sx + 0.12, -10 * sy), anchor: "west", lab(size: 8.5pt, fill: c.green)[$-sqrt(N)$])
})

// 図5.2：20 歩のあとの位置の確率（青の棒）と、熱核に、とりうる値の間隔 2a をかけたもの（橙の曲線）
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.26, 11.5)
  let N = 20
  let P = binom-list(N, 0.5)
  for n in range(N + 1) {
    let x = 2 * n - N
    rect(((x - 0.7) * sx, 0), ((x + 0.7) * sx, P.at(n) * sy), fill: c.blue-l, stroke: 0.6pt + c.blue)
  }
  fplot(x => 2 * gauss(x, 0, calc.sqrt(N)), -21, 21, sx: sx, sy: sy, n: 140, stroke: 1.3pt + c.orange)
  ax((-22 * sx, 0), (23 * sx, 0))
  content((23 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[位置])
  for v in (-20, -10, 0, 10, 20) { xtick(v * sx, 0, [$#v$]) }
  content((5.5 * sx, 0.13 * sy), anchor: "west", lab(fill: c.orange)[熱核（間隔の2をかけたもの）])
  content((-5.4 * sx, 0.13 * sy), anchor: "east", lab(fill: c.blue)[20 歩のあとの確率])
  // ばらつきの目安 ±√20
  let s = calc.sqrt(N)
  line((-s * sx, -0.62), (s * sx, -0.62), stroke: 1.2pt + c.green, mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.5))
  content((0, -0.8), anchor: "north", lab(size: 8pt, fill: c.green)[ばらつきの目安 $plus.minus sqrt(20) approx plus.minus 4.5$])
})

// ── 第6章 ─────────────────────────────────────────────
// 図6.1：独立なばらつき 3 と 4 は、直角三角形の2辺のように足して 5。いつも同じ向きにずれるなら、まっすぐつないで 7
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.62
  let g = (paint: c.green, thickness: 1.6pt)
  line((0, 0), (4 * u, 0), stroke: g)
  line((4 * u, 0), (4 * u, 3 * u), stroke: g)
  line((0, 0), (4 * u, 3 * u), stroke: (paint: c.red, thickness: 2pt))
  line((4 * u - 0.2, 0), (4 * u - 0.2, 0.2), (4 * u, 0.2), stroke: 0.6pt + c.sub)
  content((2 * u, -0.1), anchor: "north", lab(fill: c.green)[4 mm])
  content((4 * u + 0.1, 1.5 * u), anchor: "west", lab(fill: c.green)[3 mm])
  content((1.8 * u, 1.62 * u), anchor: "south-east", lab(fill: c.red)[5 mm])
  content((2 * u, -0.62), anchor: "north", text(size: 9pt, weight: "bold")[独立なとき])
  let x0 = 6.0
  line((x0, 0), (x0 + 4 * u, 0), stroke: g)
  line((x0 + 4 * u, 0), (x0 + 7 * u, 0), stroke: g)
  for k in (0, 4, 7) { line((x0 + k * u, -0.1), (x0 + k * u, 0.1), stroke: 0.8pt + c.ink) }
  content((x0 + 2 * u, -0.1), anchor: "north", lab(fill: c.green)[4 mm])
  content((x0 + 5.5 * u, -0.1), anchor: "north", lab(fill: c.green)[3 mm])
  line((x0, 0.45), (x0 + 7 * u, 0.45), stroke: (paint: c.red, thickness: 2pt))
  content((x0 + 3.5 * u, 0.55), anchor: "south", lab(fill: c.red)[7 mm])
  content((x0 + 3.5 * u, -0.62), anchor: "north", text(size: 9pt, weight: "bold")[いつも同じ向きに、同じ割合でずれるとき])
})

// 図6.3：3つの測定点と、縦向きのばねで引かれた棒 y = 2.0x + 0.1。ずれ（−0.1、+0.2、−0.1）は10倍に引きのばして描く
#let spring(x, y0, y1, n: 7, w: 0.11, col: c.red) = {
  let L = y1 - y0
  let pts = ((x, y0), (x, y0 + 0.12 * L))
  for i in range(n) { pts.push((x + (if calc.rem(i, 2) == 0 { w } else { -w }), y0 + L * (0.12 + 0.76 * (i + 0.5) / n))) }
  pts.push((x, y0 + 0.88 * L))
  pts.push((x, y1))
  cetz.draw.line(..pts, stroke: 1pt + col)
}
#let data63 = ((1, 2.0), (2, 4.3), (3, 6.0))
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.5, 0.43)
  let f(x) = 2.0 * x + 0.1
  let mag = 10
  ax((0, 0), (3.75 * sx, 0))
  ax((0, 0), (0, 7.6 * sy))
  content((3.75 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 7.6 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for x in (1, 2, 3) { xtick(x * sx, 0, [#x]) }
  for (x, y) in data63 {
    let r = y - f(x)
    let (yl, yp) = (f(x) * sy, (f(x) + mag * r) * sy)
    spring(x * sx, yl, yp, n: if calc.abs(r) > 0.15 { 7 } else { 5 })
    circle((x * sx, yp), radius: 0.09, fill: c.blue, stroke: none)
    let name = [$(#x, #str(y)#if calc.fract(y) == 0 [.0])$]
    content((x * sx, yp + (if r > 0 { 0.14 } else { -0.14 })), anchor: if r > 0 { "south" } else { "north" }, lab(fill: c.blue, name))
  }
  line((0.45 * sx, f(0.45) * sy), (3.5 * sx, f(3.5) * sy), stroke: 2.4pt + c.orange)
  content((3.5 * sx + 0.1, f(3.5) * sy), anchor: "west", lab(fill: c.orange)[$y = 2.0 x + 0.1$])
  content((1 * sx + 0.22, (f(1) - 0.45) * sy), anchor: "west", lab(fill: c.red)[$-0.1$])
  content((2 * sx - 0.22, (f(2) + 1.1) * sy), anchor: "east", lab(fill: c.red)[$+0.2$])
  content((3 * sx + 0.22, (f(3) - 0.45) * sy), anchor: "west", lab(fill: c.red)[$-0.1$])
})

// 図3.2　1行が1通り。崩壊した位置を赤い二重丸で表す。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for j in range(4) {
    let x = 1.15 * j
    content((x, 2.33), lab()[#(str(j + 1) + "番")])
    for i in range(4) {
      let p = (x, 1.74 - 0.55 * i)
      if i == j { circle(p, radius: 0.205, stroke: 0.9pt + c.red) }
      circle(p, radius: 0.115, fill: if i == j { c.red } else { c.blue }, stroke: none)
    }
  }
  for (x, col, tag) in ((5.45, c.red, [崩壊]), (8.02, c.blue, [残る])) {
    if col == c.red { circle((x, 2.04), radius: 0.205, stroke: 0.9pt + col) }
    circle((x, 2.04), radius: 0.115, fill: col, stroke: none)
    content((x + 0.37, 2.04), anchor: "west", lab()[#tag])
  }
  content((5.2, 1.2), anchor: "west", lab()[各行の確率　$0.2 times 0.8^3 = 0.1024$])
  content((5.2, 0.4), anchor: "west", lab()[4行の合計　$4 times 0.1024 = 0.4096$])
})

// 図5.3　同じ拡散係数で比較。基準の長さと時間をそれぞれ1とする。
#let fig53 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  for (y, title, n, color) in ((1.5, [距離], 3, c.blue), (0, [時間], 9, c.green)) {
    content((-0.55, y), anchor: "east", lab()[#title])
    line((0, y), (9, y), stroke: 0.9pt + color)
    for i in range(n + 1) {
      let x = 9 * i / n
      line((x, y - 0.08), (x, y + 0.08), stroke: 0.8pt + color)
      if i == 0 or n == 3 or i in (1, 4, 9) {
        content((x, y + if y > 0 { 0.35 } else { -0.35 }), lab(fill: color)[#i#if i > 0 [倍]])
      }
    }
  }
  for k in (1, 2, 3) {
    circle((3 * k, 1.5), radius: 0.08, fill: c.blue, stroke: none)
    arr((3 * k, 1.38), (k * k, 0.09), color: c.sub)
    circle((k * k, 0), radius: 0.08, fill: c.green, stroke: none)
  }
})

// 図6.2　共通の遅れと標準偏差を同じ縮尺で描く。横の線は平均の中心から左右に標準偏差1つ分。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let scale = 23
  let bias = 0.2 * scale
  content((0, 2.18), lab()[真の値])
  content((bias, 2.18), lab(fill: c.red)[平均の中心])
  content((8.37, 2.18), lab(fill: c.green)[標準偏差])
  for x in (0, bias) {
    line((x, -0.15), (x, 1.91), stroke: (paint: if x == 0 { c.sub } else { c.red }, dash: "dashed", thickness: 0.8pt))
  }
  for (i, n) in (1, 4, 100).enumerate() {
    let y = 1.5 - 0.69 * i
    let sd = 0.1 / calc.sqrt(n)
    content((-0.62, y), anchor: "east", lab()[#n 回])
    arr((0, y), (bias - 0.06, y), color: c.red, w: 0.8pt, s: 0.4)
    line((bias - sd * scale, y - 0.18), (bias + sd * scale, y - 0.18), stroke: 1.55pt + c.green)
    for d in (-1, 1) {
      let x = bias + d * sd * scale
      line((x, y - 0.08), (x, y - 0.28), stroke: 1pt + c.green)
    }
    content((8.37, y - 0.05), lab(fill: c.green)[#sd s])
  }
  content((bias / 2, 1.88), lab(fill: c.red)[遅れ 0.2 s])
})
