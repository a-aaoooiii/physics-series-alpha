#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節ステップ2・確認問題3.1・到達テスト3 は、1つの面ではね返る光が直線偏光になることを扱う。ここは板の2つ目の面でも p 偏光が反射しないことを示し、窓をくり返し通りぬける側の光が直線偏光にそろうことを、面の数で数える。

// 図1：レーザーの管。窓（厚さ t、屈折率 1.5）の法線が光となす角は θB = 56.3°。右の窓の法線は (cosθB, sinθB)、左の窓は左右対称。
// 窓の中の光は、横線から 56.3° − 33.7° = 22.6° 傾き、窓を出ると、少し上にずれて横線に戻る。
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let tB = calc.atan(1.5)
  let t2 = 90deg - tB
  let t = 0.26
  let xR = 5.6
  let path = t / calc.cos(t2)
  let (dx, dy) = (path * calc.cos(tB - t2), path * calc.sin(tB - t2))
  let hh = 0.62 // 管の半分の太さ
  let k = hh / calc.cos(tB) // 窓の面にそった長さの半分
  // 左右の窓。sg = 1 が右、−1 が左
  for (x0, sg) in ((xR, 1), (0, -1)) {
    let p(X, Y) = (x0 + sg * X, Y)
    let a1 = p(-(k + 0.12) * calc.sin(tB), (k + 0.12) * calc.cos(tB))
    let a2 = p((k + 0.12) * calc.sin(tB), -(k + 0.12) * calc.cos(tB))
    let n = (sg * t * calc.cos(tB), t * calc.sin(tB))
    let add(q) = (q.at(0) + n.at(0), q.at(1) + n.at(1))
    line(a1, a2, add(a2), add(a1), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  }
  // 管
  let e = hh * calc.tan(tB)
  line((e, hh), (xR - e, hh), stroke: (paint: c.ink, thickness: 1.0pt))
  line((-e, -hh), (xR + e, -hh), stroke: (paint: c.ink, thickness: 1.0pt))
  content((xR / 2, 0.3), lab(size: 8pt)[管の中の気体])
  // 光
  let rs = (paint: c.red, thickness: 1.2pt)
  let mL = -2.6
  let mR = xR + 2.6
  line((mL, dy), (-dx, dy), (0, 0), (xR, 0), (xR + dx, dy), (mR, dy), stroke: rs)
  for (a, b, y) in ((xR + 1.5, xR + 2.2, dy), (-1.5, -2.2, dy)) { arr((a, y), (b, y), color: c.red, w: 1.2pt, s: 0.5) }
  arr((2.2, 0), (3.0, 0), color: c.red, w: 1.2pt, s: 0.5)
  // 鏡
  for m in (mL - 0.12, mR) { rect((m, -0.55), (m + 0.12, 0.75), fill: c.sub, stroke: none) }
  content((mL - 0.06, 0.85), anchor: "south", lab(size: 8pt)[鏡])
  content((mR + 0.06, 0.85), anchor: "south", lab(size: 8pt)[鏡])
  // 右の窓の法線と角、はね返った光
  let N = (xR - 1.75 * calc.cos(tB), -1.75 * calc.sin(tB))
  line(N, (xR, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((N.at(0) - 0.05, N.at(1) + 0.02), anchor: "east", lab(size: 8pt, fill: c.sub)[窓の法線])
  arc((xR, 0), start: 180deg, stop: 180deg + tB, radius: 0.46, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((xR - 0.72, -0.34), lab(size: 8pt)[$theta_upright(B)$])
  let rd = 2 * tB
  arr((xR, 0), (xR - 1.75 * calc.cos(rd), -1.75 * calc.sin(rd)), color: c.orange, w: 0.9pt, s: 0.45)
  content((xR - 1.75 * calc.cos(rd) + 0.08, -1.62), anchor: "west", lab(size: 8pt, fill: c.orange)[はね返った光（戻らない）])
  content((-0.62, 0.95), anchor: "south", lab(size: 8pt, fill: c.blue)[窓])
  content((xR + 0.62, 0.95), anchor: "south", lab(size: 8pt, fill: c.blue)[窓])
})

#problem([4], level: "kihon", title: [ブルースター角の窓], fuda: "24-3, 24-2", time: [20分], types: ([説明],))[
  図1 は、レーザーの管を横から見たものです。管の両端には、屈折率 $n = 1.50$ のガラスの平行な板（窓）が、傾けて取りつけてあります。光は、2枚の鏡のあいだを何度も往復し、その一部が、片方の鏡を通りぬけて外へ出ます。

  #zu([1], fig-k04, [レーザーの管と、両端の傾いた窓。赤い線が光の道すじで、光は、2つの窓を通りぬけて鏡のあいだを往復する。])

  光が窓の法線となす角は、空気からガラスへのブルースター角 $theta_upright(B)$（$tan theta_upright(B) = n$）です。管の中の気体の屈折率は、空気と同じく1とします。光の束は細いので、窓の面ではね返った光は束から外れて、戻ってきません。窓は光を吸収しないとします。電場が図の面（入射面）の中にある光を p 偏光、図の面に垂直な光を s 偏光と呼びます。

  屈折率 $n_1$ の物質から $n_2$ の物質へ入射角 $theta_1$ で当たる光は、$tan theta_1 = n_2 \/ n_1$ のとき p 偏光が反射しません。s 偏光の電場の反射の比は、屈折角を $theta_2$ として、次の式です。
  $ r_upright(s) = (n_1 cos theta_1 - n_2 cos theta_2) / (n_1 cos theta_1 + n_2 cos theta_2) $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　空気から窓に入る面での屈折角が $90 degree - theta_upright(B)$ であることを示しなさい。それを使って、p 偏光が、窓から空気へ出る面でも反射しないことを示しなさい。],
    [(2)　窓に入る面と出る面のそれぞれで、s 偏光の $r_upright(s)$ を $n$ で表しなさい。また、s 偏光の光の強度のうち、窓1枚を通りぬける割合を求めなさい（$12^4 = 20736$、$13^4 = 28561$）。],
    [(3)　往復する光が、窓を合わせて20回通りぬけました。窓を通るときの損失だけを考えると、s 偏光と p 偏光の強度は、それぞれはじめの何倍になりますか（$ln (13 \/ 12) approx 0.0800$、$ee^(-6.4) approx 1.7 times 10^(-3)$ を使ってよい）。このレーザーから出る光が、ほぼ直線偏光になる理由と、その電場の向きを説明しなさい。],
  )
]
