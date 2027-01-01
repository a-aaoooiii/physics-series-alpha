#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節の「手が止まりやすいところ」は、エネルギーが熱に変わる物体が横倒しに回るようになることを言葉で説明する。ここは円柱の寸法から、落ち着いたあとの角速度と、熱になる割合を数で出し、長い軸のまわりの回転が続く形の条件まで求める。

// 図1：細長い円柱の人工衛星。はじめは長い軸のまわりに回る（太さと長さの比は、図では正しくない）
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.42
  let H = 1.35
  let e = 0.13
  let ell-pts(y, a0, a1) = range(0, 37).map(i => { let t = a0 + (a1 - a0) * i / 36; (r * calc.cos(t), y + e * calc.sin(t)) })
  // 軸
  line((0, -H - 0.55), (0, H + 0.45), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  // 胴
  line(..ell-pts(-H, 180deg, 360deg), (r, H), ..ell-pts(H, 0deg, 180deg), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  line(..ell-pts(H, 0deg, 360deg), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
  // アンテナ（しなる）
  for s in (1, -1) {
    line(..range(0, 13).map(i => { let q = i / 12; (s * (r + 1.0 * q), -0.15 + 0.22 * q * q) }), stroke: (paint: c.ink, thickness: 0.8pt))
  }
  content((1.5, 0.08), anchor: "west", lab(size: 8pt)[しなるアンテナ（軽い）])
  // 回転
  arr((0, H + 0.4), (0, H + 1.15), color: c.green, w: 1.2pt)
  content((0.12, H + 0.95), anchor: "west", lab(fill: c.green)[$bold(omega)$、$bold(L)$])
  // 寸法
  arr((-0.95, -H), (-0.95, H), color: c.sub, w: 0.6pt, s: 0.4)
  arr((-0.95, H), (-0.95, -H), color: c.sub, w: 0.6pt, s: 0.4)
  for y in (-H, H) { line((-r - 0.08, y), (-1.08, y), stroke: (paint: c.sub, thickness: 0.4pt)) }
  content((-1.05, 0.55), anchor: "east", lab(fill: c.sub)[$b$])
  line((0, H), (r, H), stroke: (paint: c.ink, thickness: 0.7pt))
  line((r / 2, H), (0.95, H - 0.3), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.0, H - 0.32), anchor: "west", lab(fill: c.sub)[$a$])
})

#problem([9], level: "kihon", title: [細長い人工衛星が、横倒しに回るまで], fuda: "13-7, 13-8", time: [20分], types: ([見積もり], [説明]))[
  半径 $a$、長さ $b$、質量 $M$ の一様な円柱とみなせる人工衛星が、宇宙空間で、長い軸のまわりに回っています（図1）。軽くてしなるアンテナがついていて、しなるたびに、回転の運動エネルギーが少しずつ熱に変わります。外からのトルクはなく、重心のまわりの角運動量 $bold(L)$ は、向きも大きさも変わりません。アンテナの質量は無視します。

  #zu([1], fig-k09, [長い軸のまわりに回る、円柱の形の人工衛星（図の太さと長さの比は、本文の値とは違う）。])

  長い軸を主軸3、それに垂直な2本の軸を主軸1、2とすると、重心のまわりの主慣性モーメントは $I_3 = (1 \/ 2) M a^2$、$I_1 = I_2 = M (a^2 \/ 4 + b^2 \/ 12)$ です（使ってかまいません）。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　主軸の成分で書くと、角運動量の大きさの2乗と運動エネルギー $T$ は、次の式です。
      $ |bold(L)|^2 = I_1^2 omega_1^2 + I_2^2 omega_2^2 + I_3^2 omega_3^2, quad T = 1 / 2 (I_1 omega_1^2 + I_2 omega_2^2 + I_3 omega_3^2) $
      いちばん大きい主慣性モーメントを $I_"max"$ とします。$|bold(L)|$ が決まっているとき、$T >= |bold(L)|^2 \/ (2 I_"max")$ であることを示し、等しくなるのがどんな回転かを答えなさい。],
    [(2)　$a = 0.10$~m、$b = 2.0$~m で、はじめは毎分 600 回転でした。運動エネルギーがこれ以上減らなくなったとき、角速度は毎分何回転ですか。また、はじめの運動エネルギーの何%が熱になりましたか（$6 \/ 403 approx 0.0149$）。],
    [(3)　はじめと終わりで、角運動量の向きと、人工衛星の長い軸の向きは、それぞれどうなっていますか。また、長い軸のまわりの回転が、エネルギーが熱になっても続くのは、$a$ と $b$ がどんな関係のときかを求めなさい。],
  )
]
