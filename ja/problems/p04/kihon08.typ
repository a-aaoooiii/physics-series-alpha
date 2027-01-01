#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.2・例題「いちばん急な登り坂と、高さが変わらない向き」は、山の式から勾配を計算する。ここは式を使わず、等高線の間隔と形だけから勾配の大きさと向きを読み、勾配が0でも頂上でない点（峠）と、なだらかな道の向きを考える。

// 山の地図。標高 h = 300 − 100{(x/500)² − 1}² − 100(y/500)²（m。原稿だけの式で、問題文には出さない）
// 等高線は X = x/500、Y = y/500 として (X² − 1)² + Y² = q（q = (300 − h)/100）から、角 φ で表して描く
#let k8-s = 0.0068 // 1 m を 0.0068 cm
#let k8-W = 700
#let k8-H = 380
#let k8-pt(X, Y) = (X * 500 * k8-s, Y * 500 * k8-s)
#let k8-contour(h, ..style) = {
  let q = (300 - h) / 100
  let rq = calc.sqrt(q)
  let n = 90
  let right = if q < 1 {
    range(2 * n + 1).map(i => { let f = 360deg * i / (2 * n); (calc.sqrt(1 + rq * calc.cos(f)), rq * calc.sin(f)) })
  } else {
    let fm = calc.acos(-1 / rq)
    range(2 * n + 1).map(i => {
      let w = (i - n) / n
      let f = fm * (1 - calc.pow(1 - calc.abs(w), 2)) * (if w < 0 { -1 } else { 1 })
      (calc.sqrt(calc.max(0, 1 + rq * calc.cos(f))), rq * calc.sin(f))
    })
  }
  let (mx, my) = (k8-W / 500, k8-H / 500)
  let inb(p) = calc.abs(p.at(0)) <= mx and calc.abs(p.at(1)) <= my
  let cut(p, q) = { // p は中、q は外。地図の枠との交点
    let t = 1.0
    for k in (0, 1) {
      let m = (mx, my).at(k)
      let d = q.at(k) - p.at(k)
      if q.at(k) > m { t = calc.min(t, (m - p.at(k)) / d) }
      if q.at(k) < -m { t = calc.min(t, (-m - p.at(k)) / d) }
    }
    (p.at(0) + t * (q.at(0) - p.at(0)), p.at(1) + t * (q.at(1) - p.at(1)))
  }
  for sgn in (1, -1) {
    let pts = right.map(p => (sgn * p.at(0), p.at(1)))
    let runs = ()
    let cur = ()
    for i in range(pts.len()) {
      let p = pts.at(i)
      if inb(p) {
        if cur.len() == 0 and i > 0 { cur.push(cut(p, pts.at(i - 1))) }
        cur.push(p)
      } else if cur.len() > 0 {
        cur.push(cut(cur.last(), p))
        runs.push(cur)
        cur = ()
      }
    }
    if cur.len() > 0 { runs.push(cur) }
    for r in runs { if r.len() > 1 { cetz.draw.line(..r.map(p => k8-pt(..p)), ..style) } }
  }
}
#let k8-map() = {
  import cetz.draw: *
  let m(x, y) = (x * k8-s, y * k8-s)
  rect(m(-k8-W, -k8-H), m(k8-W, k8-H), fill: white, stroke: (paint: c.sub, thickness: 0.7pt))
  for h in (280, 260, 240, 220, 200, 180, 160) {
    k8-contour(h, stroke: (paint: c.blue, thickness: if h == 200 { 1.1pt } else { 0.7pt }))
  }
  for (x, y, h) in ((-500, 224, 280), (-500, 316, 260), (-410, 351, 240), (-326, -343, 220), (-242, 321, 200), (0, 224, 180), (0, 316, 160)) {
    content(m(x, y), box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.blue)[#h]))
  }
  for (x, l) in ((-500, [西の山頂]), (500, [東の山頂])) {
    line(m(x - 14, -8), m(x + 14, -8), m(x, 18), close: true, fill: c.ink, stroke: none)
    content(m(x + (if x < 0 { 12 } else { -12 }), 30), anchor: "south", lab(size: 8pt, w: 1.3cm)[#l\ 300 m])
  }
  for (x, y, l, an, dx, dy) in ((0, -250, [A], "west", 0.12, 0), (500, -100, [B], "north-west", 0.06, 0.03), (250, -250, [C], "north-east", -0.06, -0.02), (0, 0, [P], "west", 0.22, 0)) {
    circle(m(x, y), radius: 0.06, fill: c.ink, stroke: none)
    content((x * k8-s + dx, y * k8-s + dy), anchor: an, lab(size: 9pt, strong(l)))
  }
}

// 図1：地図（左）と、A・B のまわりの拡大図（右。1 m を 0.085 cm）
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  k8-map()
  // 縮尺
  let (x0, y0) = (-4.6, -2.35)
  line((x0, y0), (x0 + 200 * k8-s, y0), stroke: (paint: c.ink, thickness: 1.2pt))
  for x in (x0, x0 + 200 * k8-s) { line((x, y0 - 0.07), (x, y0 + 0.07), stroke: (paint: c.ink, thickness: 0.8pt)) }
  content((x0 + 100 * k8-s, y0 + 0.08), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8pt)[200 m]))
  // 方角
  rect((4.1, 1.35), (4.7, 2.52), fill: white, stroke: (paint: c.sub, thickness: 0.4pt))
  arr((4.4, 1.78), (4.4, 2.42), color: c.ink, w: 0.9pt, s: 0.45)
  content((4.4, 1.72), anchor: "north", lab(size: 8pt)[北])
  // 拡大図
  let zoom(oy, name, dy, hs, mid, off: 0) = {
    // off：拡大図のまん中から、点までのずれ（縦）
    let u = 0.085
    let (w, h) = (2.7, 2.1)
    let ox = 5.3
    rect((ox, oy - h / 2), (ox + w, oy + h / 2), fill: white, stroke: (paint: c.sub, thickness: 0.7pt))
    for hv in hs {
      let y = oy + off + (hv - mid) * dy * u
      line((ox, y), (ox + w, y), stroke: (paint: c.blue, thickness: 0.8pt))
      content((ox + w + 0.08, y), anchor: "west", lab(size: 8pt, fill: c.blue)[#hv])
    }
    circle((ox + 0.8, oy + off), radius: 0.06, fill: c.ink, stroke: none)
    content((ox + 0.72, oy + off + 0.03), anchor: "south-east", lab(size: 9pt, strong(name)))
    let y1 = oy + off + dy * u
    line((ox + 1.35, oy + off), (ox + 1.35, y1), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.28))
    content((ox + 1.45, (oy + off + y1) / 2), anchor: "west", box(fill: white, inset: (x: 1.5pt, y: 0.5pt), lab(size: 8pt, fill: c.red)[#(str(dy) + if dy == 5 { ".0" }) m]))
    content((ox + w / 2, oy + h / 2 + 0.1), anchor: "south", lab(size: 8pt)[#name のまわり（拡大図）])
  }
  zoom(1.25, [A], 5, (173, 174, 175, 176, 177), 175)
  zoom(-1.55, [B], 12.5, (296, 297), 296, off: -0.5)
})

#problem([8], level: "kihon", title: [等高線の地図だけで、山を歩く], fuda: "4-8, 4-6", time: [20分], types: ([作図], [説明]))[
  図1の左は、2つの山頂をもつ山の地図です。上が北で、等高線は標高 20 m おきに描いてあります。A、B、C は斜面の上の3つの地点、P は2つの山頂のあいだにある峠です。地図は、A と P を通る南北の線について、左右対称です。

  右の2つは、A と B のすぐまわりを拡大した図で、標高 1 m おきの等高線が描いてあります。拡大した範囲では、等高線はまっすぐで、間隔は一定とみなします。標高を $h$ とし、水平に 1 m 進むと何 m 登るかを「傾き」と呼びます。

  #zu([1], fig-k08, [左：山の地図（数は標高、m）。右：A と B のすぐまわり。赤い矢印は、となり合う 1 m おきの等高線の、水平な間隔。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　A と B での、いちばん急な登り坂の傾きを、拡大図から求めなさい。また、図1の地図の A と B に、勾配 $nabla h$ の矢印を、向きと長さの比が正しくなるように描き入れなさい。],
    [(2)　A と C のそれぞれから、いつもいちばん急な登りの向きに進む道を、地図に描きなさい。それぞれ、どこに着きますか。A からほんの少しだけ東にずれた点から出発すると、道はどう変わりますか。],
    [(3)　P では $nabla h = bold(0)$ ですが、P は山頂ではありません。P を通って東西に歩くときと、南北に歩くときの、標高の変わり方のおおまかなグラフを描いて、このことを説明しなさい。],
    [(4)　A を通る、傾き 0.050 の登り道を作ります。いちばん急な登りの向きから、何度それた向きに作ればよいですか（$cos 76 degree approx 1 \/ 4$）。山道が、折り返しながら登るように作られている理由を、1文で書きなさい。],
  )
]
