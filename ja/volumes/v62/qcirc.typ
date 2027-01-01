// 第62巻の図と式で使う部品：量子回路、ブロッホ球、ケットとブラの書き方。
// 量子回路は、左から右へ時間が進む。量子ビットの線の高さ y は、図ごとに決める。
#import "/template/physics.typ": c
#import "@preview/cetz:0.5.3"

// ── 式の書き方 ──
// ケット |x⟩、ブラ ⟨x|、内積 ⟨a|b⟩、行列の要素 ⟨a|o|b⟩、|a⟩⟨b| を、すきまなく書く。
#let ket(x) = $lr(|#x chevron.r)$
#let bra(x) = $lr(chevron.l #x|)$
#let braket(a, b) = $chevron.l class("normal", #a)|class("normal", #b) chevron.r$
#let mel(a, o, b) = $chevron.l class("normal", #a)|#o|class("normal", #b) chevron.r$
#let ketbra(a, b) = $lr(|#a chevron.r) lr(chevron.l #b|)$

// 量子ビットの線（実線1本）
#let qwire(x0, x1, y, col: c.ink) = cetz.draw.line((x0, y), (x1, y), stroke: 0.7pt + col)

// 古典ビットの線（細い2本の線）
#let cwire(x0, x1, y, col: c.ink) = {
  import cetz.draw: *
  line((x0, y + 0.03), (x1, y + 0.03), stroke: 0.45pt + col)
  line((x0, y - 0.03), (x1, y - 0.03), stroke: 0.45pt + col)
}

// 縦の古典ビットの線（測定の結果を、下のゲートへ送る）
#let cvwire(x, y0, y1, col: c.ink) = {
  import cetz.draw: *
  line((x - 0.03, y0), (x - 0.03, y1), stroke: 0.45pt + col)
  line((x + 0.03, y0), (x + 0.03, y1), stroke: 0.45pt + col)
}

// 1~量子ビットのゲート：四角の中に名前
#let gate(x, y, body, w: 0.5, h: 0.44, bg: white, col: c.ink, size: 8.5pt) = {
  import cetz.draw: *
  rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: bg, stroke: 0.7pt + col, radius: 0.03)
  content((x, y), text(size: size, fill: col, body))
}

// 何本かの線にまたがる箱（オラクルなど）
#let ubox(x, y0, y1, body, w: 0.7, pad: 0.24, bg: white, col: c.ink, size: 8.5pt) = {
  import cetz.draw: *
  rect((x - w / 2, calc.min(y0, y1) - pad), (x + w / 2, calc.max(y0, y1) + pad), fill: bg, stroke: 0.7pt + col, radius: 0.03)
  content((x, (y0 + y1) / 2), text(size: size, fill: col, body))
}

// 制御の黒丸
#let ctrl(x, y, col: c.ink) = cetz.draw.circle((x, y), radius: 0.065, fill: col, stroke: none)

// 標的の ⊕
#let targ(x, y, r: 0.14, col: c.ink) = {
  import cetz.draw: *
  circle((x, y), radius: r, fill: white, stroke: 0.7pt + col)
  line((x - r, y), (x + r, y), stroke: 0.7pt + col)
  line((x, y - r), (x, y + r), stroke: 0.7pt + col)
}

// CNOT ゲート：高さ yc の制御、高さ yt の標的
#let cnot(x, yc, yt, col: c.ink) = {
  import cetz.draw: *
  line((x, yc), (x, yt), stroke: 0.7pt + col)
  ctrl(x, yc, col: col)
  targ(x, yt, col: col)
}

// 制御つきのゲート：高さ yc の制御、高さ yt のゲート
#let cgate(x, yc, yt, body, w: 0.5, col: c.ink, size: 8.5pt) = {
  import cetz.draw: *
  line((x, yc), (x, yt), stroke: 0.7pt + col)
  ctrl(x, yc, col: col)
  gate(x, yt, body, w: w, col: col, size: size)
}

// 2本の線の状態を入れかえる SWAP ゲート：両はしの × を縦の線でつなぐ
#let swapg(x, y1, y2, r: 0.1, col: c.ink) = {
  import cetz.draw: *
  line((x, y1), (x, y2), stroke: 0.7pt + col)
  for y in (y1, y2) {
    line((x - r, y - r), (x + r, y + r), stroke: 0.9pt + col)
    line((x - r, y + r), (x + r, y - r), stroke: 0.9pt + col)
  }
}

// 測定：四角の中にメーター
#let meter(x, y, w: 0.56, h: 0.44, col: c.ink) = {
  import cetz.draw: *
  rect((x - w / 2, y - h / 2), (x + w / 2, y + h / 2), fill: white, stroke: 0.7pt + col, radius: 0.03)
  let r = 0.16
  let pts = range(0, 21).map(i => (x + r * calc.cos(calc.pi * i / 20), y - 0.09 + r * calc.sin(calc.pi * i / 20)))
  line(..pts, stroke: 0.6pt + col)
  line((x, y - 0.09), (x + 0.12, y + 0.14), stroke: 0.6pt + col, mark: (end: ">", fill: col, scale: 0.28))
}

// 線の左はしの状態の名前
#let inlabel(x, y, body, size: 8.5pt, col: c.ink) = cetz.draw.content((x - 0.08, y), anchor: "east", text(size: size, fill: col, body))

// 線の右はしの名前
#let outlabel(x, y, body, size: 8.5pt, col: c.ink) = cetz.draw.content((x + 0.08, y), anchor: "west", text(size: size, fill: col, body))

// ── ブロッホ球 ──
// 3~次元の点 v = (x, y, z) を、紙の上の点に写す。方位 30°、仰角 20° の向きから見た正射影で、
// x 軸は左下の手前、y 軸は右、z 軸は上を向き、球のりんかくは半径 R の円になる。
#let bP(v, R: 1.4) = (R * (-0.5 * v.at(0) + 0.866 * v.at(1)), R * (-0.296 * v.at(0) - 0.171 * v.at(1) + 0.940 * v.at(2)))

// 球のりんかく、赤道（点線）、3本の軸と名前
#let bsphere(R: 1.4, axis-labels: true, size: 8pt) = {
  import cetz.draw: *
  circle((0, 0), radius: R, stroke: 0.6pt + c.sub)
  let eq = range(0, 121).map(i => bP((calc.cos(2 * calc.pi * i / 120), calc.sin(2 * calc.pi * i / 120), 0), R: R))
  line(..eq, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for (v, t) in (((1.3, 0, 0), [$x$]), ((0, 1.3, 0), [$y$]), ((0, 0, 1.3), [$z$])) {
    line((0, 0), bP(v, R: R), stroke: 0.55pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.4))
    if axis-labels {
      content(bP((v.at(0) * 1.13, v.at(1) * 1.13, v.at(2) * 1.13), R: R), text(size: size, fill: c.sub, t))
    }
  }
}

// 原点から点 v への矢印
#let bvec(v, R: 1.4, col: c.orange, w: 1.3pt) = cetz.draw.line((0, 0), bP(v, R: R), stroke: w + col, mark: (end: ">", fill: col, scale: 0.5))

// 球の上の点（黒丸）
#let bdot(v, R: 1.4, col: c.blue, r: 0.055) = cetz.draw.circle(bP(v, R: R), radius: r, fill: col, stroke: none)
