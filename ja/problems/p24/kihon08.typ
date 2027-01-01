#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第6節ステップ1・2と確認問題6.1 は、格子に垂直に光を当てる。ここは斜めに当てたときの式を示し、左右で本数が違うことを描く。反射の法則が0次の線として入っていることと、細かすぎる格子が鏡になることまで進む。

// 図1：格子（縦）に、法線と角 θ0 をなして左下から平面波が当たる。右上へ出る光の角 θ は、まっすぐ通りぬける光の側（上）を正とする
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 0.8
  let n = 5
  let H = 2.0
  // 格子の板（すき間のところをあける）
  let ys = range(n).map(i => (i - 2) * d)
  let gap = 0.12
  let wall = (paint: c.ink, thickness: 2.4pt)
  let y = -H
  for v in ys {
    line((0, y), (0, v - gap), stroke: wall)
    y = v + gap
  }
  line((0, y), (0, H), stroke: wall)
  line((-3.2, 0), (3.2, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((3.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[法線（$z$）])
  arr((0, H), (0, H + 0.45), color: c.sub, w: 0.5pt, s: 0.4)
  content((0.1, H + 0.38), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // 入射と出る光
  let t0 = 30deg
  let t1 = 52deg
  for v in (0, d) {
    arr((-2.7 * calc.cos(t0), v - 2.7 * calc.sin(t0)), (-0.12, v - 0.07), color: c.red, w: 1.0pt, s: 0.45)
    arr((0.1, v + 0.12), (2.0 * calc.cos(t1), v + 2.0 * calc.sin(t1)), color: c.blue, w: 1.0pt, s: 0.45)
  }
  arc((0, 0), start: 180deg, stop: 180deg + t0, radius: 1.1, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((-1.32 * calc.cos(t0 / 2), -1.32 * calc.sin(t0 / 2)), lab(size: 8pt)[$theta_0$])
  arc((0, 0), start: 0deg, stop: t1, radius: 0.7, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.92 * calc.cos(t1 / 2), 0.92 * calc.sin(t1 / 2)), lab(size: 8pt)[$theta$])
  line((-0.3, d), (-0.3, 2 * d), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.38, 1.5 * d), anchor: "east", lab(size: 8pt)[$d$])
  content((-2.45, -1.5), anchor: "east", lab(size: 8pt, fill: c.red)[当てる光])
  content((1.62, 2.05), anchor: "west", lab(size: 8pt, fill: c.blue)[出る光])
})

#problem([8], level: "kihon", title: [斜めに当てた回折格子：鏡は、0次の格子], fuda: "24-6, 24-1", time: [20分], types: ([作図], [説明]))[
  細いすき間が間隔 $d$ でたくさん並んだ回折格子に、波長 $lambda$ の平面波の光を、法線と角 $theta_0$ をなして斜めに当てます（図1）。すき間から出る光の角 $theta$ も法線から測り、まっすぐ通りぬける光の側（図の上）を正とします。回折の模様は、格子から十分遠くで見ます。

  #zu([1], fig-k08, [回折格子に斜めに当てた光（赤）と、角 $theta$ の向きに出る光（青）。$x$ 軸は格子にそった向き。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　となりあうすき間を通る光の位相の差を考え、明るい線の向きが
    $ d (sin theta - sin theta_0) = m lambda quad (m = 0, plus.minus 1, plus.minus 2, dots) $
    で決まることを示しなさい。すき間に光が届く時刻が、すき間ごとにずれることに注意しなさい。],
    [(2)　$sin theta_0 = 0.50$、$lambda \/ d = 0.40$ のとき、現れる明るい線の $m$ と $sin theta$ をすべて答えなさい。また、すべての線の向きを1つの図に描きなさい。角は、$sin 6 degree approx 0.10$、$sin 17 degree approx 0.30$、$sin 44 degree approx 0.70$、$sin 64 degree approx 0.90$ を使いなさい。],
    [(3)　すき間のかわりに、間隔 $d$ で並んだ溝で光がはね返る格子でも、鏡ではね返る光の側を正として角 $theta$ を測ると、(1) と同じ式が成り立ちます。$m = 0$ の線の向きを答えなさい。また、$d < lambda \/ 2$ なら、どの角で光を当てても $m = 0$ の線しか現れないことを示しなさい。金属の表面では、原子が 0.3 nm ほどの間隔で並んでいます。波長 500 nm の光には、この面が格子ではなく鏡に見える理由を説明しなさい。],
  )
]
