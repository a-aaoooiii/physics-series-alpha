// 図の部品（CeTZ）
// どの巻の図もここの部品で描き、色・線の太さ・矢印の形をそろえる。
// 図の中の文字は本文と同じ書体で組まれる（CeTZ は Typst の文字をそのまま使う）。

#import "@preview/cetz:0.5.3"
#import "physics.typ": c

// 矢印（CeTZ の描画の中で使う）
#let arr(a, b, color: c.orange, w: 0.9pt, s: 0.55) = cetz.draw.line(
  a, b, stroke: (paint: color, thickness: w), mark: (end: "stealth", fill: color, scale: s),
)

// 2次元のベクトル場を、格子点に矢印で描く。f は (x, y) => (u, v)。
// 矢印の根元がその点の値を表す。重ならないよう、すべての矢印を同じ割合 scale で縮めて描く。
#let quiver(f, r: 1.0, n: 7, scale: 0.2, color: c.orange) = {
  for i in range(n) {
    for j in range(n) {
      let x = -r + 2 * r * i / (n - 1)
      let y = -r + 2 * r * j / (n - 1)
      let (u, v) = f(x, y)
      if calc.sqrt(u * u + v * v) > 1e-9 {
        arr((x, y), (x + u * scale, y + v * scale), color: color)
      } else {
        cetz.draw.circle((x, y), radius: 0.03, fill: color, stroke: none)
      }
    }
  }
}

// 座標軸（薄い灰色の矢印）
#let axes2(r: 1.0, pad: 0.25, xl: [$x$], yl: [$y$]) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-r - pad, 0), (r + pad, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -r - pad), (0, r + pad), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((r + pad + 0.06, 0), anchor: "west", text(size: 8pt, fill: c.sub, xl))
  content((0, r + pad + 0.06), anchor: "south", text(size: 8pt, fill: c.sub, yl))
}

// 曲線を折れ線で描く。g は t => (x, y)、t は t0 から t1 まで
#let curve(g, t0, t1, n: 90, ..style) = cetz.draw.line(..range(n + 1).map(i => g(t0 + (t1 - t0) * i / n)), ..style)

// 図の中の小さな文字。w を渡すと、その幅で折り返す（英語版で、長い言葉が線や別の文字に重なるときに使う。al はそろえ方）
#let lab(body, size: 8.5pt, fill: c.ink, w: none, al: center) = {
  let it = text(size: size, fill: fill, body)
  if w == none { it } else { box(width: w, align(al, par(leading: 0.45em, justify: false, first-line-indent: 0em, it))) }
}

// 関数のグラフ用の座標軸。データの座標 (t, y) を、図の座標 (t·sx, y·sy) に写して描く。
// xt・yt は目盛りを打つ値の並び。目盛りの文字は、横軸は下、縦軸は左に置く。
#let xy-axes(x0: 0, x1: 4, y0: 0, y1: 4, sx: 1.0, sy: 1.0, xt: (), yt: (), xl: [$t$], yl: [$x$], pad: 0.35) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((x0 * sx - 0.25, 0), (x1 * sx + pad, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, y0 * sy - 0.25), (0, y1 * sy + pad), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 * sx + pad + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
  content((0, y1 * sy + pad + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  for k in xt {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in yt {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
}

// y = f(t) のグラフを、xy-axes と同じ縮尺 sx・sy で描く
#let fplot(f, t0, t1, sx: 1.0, sy: 1.0, n: 90, ..style) = curve(t => (t * sx, f(t) * sy), t0, t1, n: n, ..style)
