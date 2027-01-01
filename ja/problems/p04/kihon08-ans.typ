#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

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

// いちばん急な登りの道：X' = 4X(1 − X²)、Y' = −2Y の解。w = X²/(1 − X²) は e^(8τ) 倍、Y は e^(−2τ) 倍になる
#let k8-path(X0, Y0, tau, n: 90) = range(n + 1).map(i => {
  let t = tau * i / n
  let w = X0 * X0 / (1 - X0 * X0) * calc.exp(8 * t)
  k8-pt(calc.sqrt(w / (1 + w)), Y0 * calc.exp(-2 * t))
})

// 図2：勾配の矢印（A 0.20 を 1.1 cm、B 0.080 を 0.44 cm）と、いちばん急な登りの道
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  k8-map()
  let m(x, y) = (x * k8-s, y * k8-s)
  line(m(0, -250), m(0, -8), stroke: (paint: c.purple, thickness: 1.5pt, dash: "dashed"))
  line(..k8-path(0.02, -0.5, 2.5), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dotted"))
  line(..k8-path(0.5, -0.5, 1.9), stroke: (paint: c.green, thickness: 1.5pt, dash: "dashed"))
  let (a, b) = (m(0, -250), m(500, -100))
  arr(a, (a.at(0), a.at(1) + 1.1), color: c.red, w: 1.6pt)
  arr(b, (b.at(0), b.at(1) + 0.44), color: c.red, w: 1.6pt, s: 0.45)
  content((a.at(0) - 0.1, a.at(1) + 0.55), anchor: "east", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.red)[$nabla h$]))
  content((b.at(0) + 0.1, b.at(1) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.red)[$nabla h$])
})

// 図3：P を通る東西の断面 h(x, 0) と、南北の断面 h(0, y)
#let fig-k08b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy, h0) = (0.0048, 0.0135, 140)
  let panel(ox, W, f, l, r, name) = {
    line((ox - W * sx, 0), (ox + W * sx, 0), stroke: (paint: c.sub, thickness: 0.6pt))
    content((ox - W * sx, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub, l))
    content((ox + W * sx, -0.08), anchor: "north", lab(size: 8pt, fill: c.sub, r))
    line(..range(101).map(i => { let x = -W + 2 * W * i / 100; (ox + x * sx, (f(x) - h0) * sy) }), stroke: (paint: c.blue, thickness: 1.4pt))
    let yp = (200 - h0) * sy
    line((ox - 0.7, yp), (ox + 0.7, yp), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
    circle((ox, yp), radius: 0.06, fill: c.ink, stroke: none)
    line((ox, 0), (ox, yp), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((ox, -0.08), anchor: "north", lab(size: 8.5pt)[P])
    content((ox, -0.62), anchor: "north", lab(size: 8.5pt, name))
  }
  panel(0, 700, x => 300 - 100 * calc.pow((x / 500) * (x / 500) - 1, 2), [西], [東], [東西の断面：P がいちばん低い])
  panel(6.6, 380, y => 200 - 100 * (y / 500) * (y / 500), [南], [北], [南北の断面：P がいちばん高い])
  content((-2.4, (300 - h0) * sy + 0.08), anchor: "south", lab(size: 8pt)[300 m])
  content((2.4, (300 - h0) * sy + 0.08), anchor: "south", lab(size: 8pt)[300 m])
  content((0, (200 - h0) * sy + 0.16), anchor: "south", lab(size: 8pt)[200 m])
  content((6.6, (200 - h0) * sy + 0.16), anchor: "south", lab(size: 8pt)[200 m])
})

#solution([8], level: "kihon", title: [等高線の地図だけで、山を歩く], aim: [等高線の間隔から勾配の大きさを、等高線の向きから勾配の向きを読むこと。勾配が0の点が、頂上とは限らないと知ること。], fuda: "4-8, 4-6", back: [第8節の勾配の向きと大きさ、方向微分、等高線と勾配の関係、第6節の偏微分（断面の傾き）])[
  #plan[勾配は等高線に垂直で、標高の高いほうを向きます。大きさは、その向きに 1 m 進んだときに登る高さなので、（標高の差）÷（等高線の間隔）で求めます。道は、少しずつ等高線に垂直に進めて描きます。ある向きの傾きは、方向微分 $|nabla h| cos theta$ で計算します。]
  #solve[
    #strong[(1)]　となり合う等高線の標高の差は 1 m です。等高線に垂直に進むと、A では 5.0 m で、B では 12.5 m で、1 m 登ります。
    $ "A：" 1 / 5.0 = 0.20, quad "B：" 1 / 12.5 = 0.080 $
    これが $|nabla h|$ です。等高線の間隔がせまい A のほうが、急な坂です。

    拡大図の等高線は東西にのびていて、北へ行くほど標高が上がります。だから、$nabla h$ は A でも B でも真北を向きます。矢印の長さの比は $0.20 : 0.080 = 5 : 2$ です（図2の赤）。
    #kotae[A で 0.20、B で 0.080。矢印はどちらも真北を向き、長さの比は $5 : 2$（図2）。]

    #strong[(2)]　いちばん急な登りの向きは $nabla h$ の向きで、等高線に垂直です。そこで、等高線を横切るたびに、いつも直角に横切るように線をのばします。

    A からの道は、左右対称の軸の上を進みます。軸の上では、等高線が軸を直角に横切っているので、道が東にも西にもそれません。真北へ進んで、峠 P に着きます。

    C では、等高線が東西から傾いているので、道は北東へ向かって出発し、少しずつ向きを変えて、東の山頂に着きます。はじめの向きは、山頂をまっすぐ指す向きとは違います。

    A から少し東にずれると、はじめは A からの道とほとんど同じですが、等高線がわずかに傾いているので、東へのずれが少しずつ大きくなります。峠の手前で東へ曲がり、東の山頂に着きます（図2の点線）。
    #kotae[A からは峠 P に、C からは東の山頂に着く（図2）。\ A から少しでも東にずれると、峠の手前で東へ曲がり、東の山頂に着く。]

    #strong[(3)]　東西に歩くと、P は2つの山頂のあいだの、いちばん低いところです。南北に歩くと、P はいちばん高いところです（図3）。どちらの断面でも、P での接線は水平なので、$partial h \/ partial x = partial h \/ partial y = 0$ で、$nabla h = bold(0)$ です。

    山頂なら、どの向きに歩き出しても下りになります。P では、南北は下りですが、東西は登りです。だから、勾配が0でも、P は山頂ではありません。
    #kotae[P は、東西の断面では谷の底、南北の断面では山の頂上（図3）。\ どちらも傾きは0だが、東西へは登れるので、山頂ではない。]

    #strong[(4)]　いちばん急な向きから角 $theta$ だけそれた向きの傾きは、方向微分 $|nabla h| cos theta$ です。これを 0.050 にしたいので
    $ 0.20 cos theta = 0.050 quad "より" quad cos theta = 1 / 4 $
    で、$theta approx 76 degree$ です。いちばん急な登りから東へ $76 degree$ それても、西へ $76 degree$ それても、同じ傾きになります。

    この向きに 10 m 進むと、標高は 0.50 m 上がります。けれども、いちばん急な登りの向きへは 2.5 m しか進まず（$10 cos theta = 2.5$）、ほとんど横へ動いています。同じ側へ進み続けると、登りながら、山の横へ大きくそれてしまいます。東寄りの向きと西寄りの向きを交互に使うと、横へのずれが打ち消し合うので、傾きを 0.050 に保ったまま、いちばん急な登りの向きへ進んでいけます。
    #kotae[約 $76 degree$。ゆるい道は、いちばん急な向きから大きくそれるので、\ 左右に折り返して横へのずれを打ち消し、ゆるい傾きのまま上へ進む。]
  ]
  #zu([2], fig-k08a, [勾配の矢印（赤。A で 0.20、B で 0.080）と、いちばん急な登りの道。A から峠 P へ（紫）、C から東の山頂へ（緑）、A の 10 m 東から東の山頂へ（橙の点線）。どの道も、等高線を直角に横切る。])
  #zu([3], fig-k08b, [P を通る2つの断面（縦は、横より大きくのばしてある）。赤い破線は P での接線で、どちらも水平。])
  #verify(
    limit: [(4) で、傾きを0にすると $theta = 90 degree$ で、等高線に沿った平らな道になります。傾きを 0.20 にすると $theta = 0$ です。0.20 より急な道は、$cos theta$ が1をこえるので、A では作れません。],
    number: [A の標高は 175 m、P は 200 m で、地図の縮尺から、A と P は約 250 m 離れています。平均の傾きは $25 \/ 250 = 0.10$ です。A での 0.20 から P での0まで減っていくので、そのあいだの値になるのは、もっともらしい結果です。],
  )
  #pitfall[
    - 等高線の間隔をそのまま傾きと思い、B のほうが急だとする→傾きは「1 m 進んで何 m 登るか」なので、間隔の逆数です。→傾きが 12.5 なら、1 m 進むあいだに 12.5 m も登る、壁のような崖になってしまいます。
    - 「勾配の矢印は、山頂を指す」→勾配は、その場所のすぐまわりの標高だけで決まります。→C から東の山頂へまっすぐ線を引くと、等高線と直角に交わらないので、気づけます。
    - 「$nabla h = bold(0)$ なら山頂」→谷の底や峠でも0になります。→地図で P から東へたどると、標高は 220 m、240 m と上がっていきます。
  ]
  #further[山頂と峠は、2回の偏微分でも見分けられます。P では $partial^2 h \/ partial x^2 > 0$、$partial^2 h \/ partial y^2 < 0$ で、符号が食いちがっています。斜めの向きまで含めて、どの向きにも下がるかどうかを調べる方法は、第9巻第5節「2次形式」で扱います。]
]
