#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.1・到達テスト4(1)(3) は、磁石や電磁石と1つの輪で、向きと力だけを問う。ここは2つの電流の輪で、近づける・遠ざける・電流を減らすの3つを並べ、誘導電流がもとの電流と同じ向きになる場合もあることと、切れ目のある輪の両端のポテンシャル、手の仕事のゆくえを問う。

// 遠近をつけた水平な輪（中心の高さ y0）。奥の弧と手前の弧を分けて描き、手前の弧に電流の向きの矢印（ccw: true なら、上から見て反時計回り＝手前で左から右）
#let k04-rx = 1.15
#let k04-ry = 0.3
#let k04-pt(t, y0) = (k04-rx * calc.cos(t), y0 + k04-ry * calc.sin(t))
#let k04-back(y0, col) = cetz.draw.line(..range(37).map(i => k04-pt(calc.pi * i / 36, y0)), stroke: (paint: col, thickness: 1.4pt))
#let k04-front(y0, col, ccw: none) = {
  cetz.draw.line(..range(37).map(i => k04-pt(calc.pi + calc.pi * i / 36, y0)), stroke: (paint: col, thickness: 1.4pt))
  if ccw == true { arr(k04-pt(-2.0, y0), k04-pt(-1.45, y0), color: col, w: 1.4pt, s: 0.6) }
  if ccw == false { arr(k04-pt(-1.14, y0), k04-pt(-1.69, y0), color: col, w: 1.4pt, s: 0.6) }
}
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a) 2つの輪
  line((0, -0.75), (0, 2.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  k04-back(1.9, c.blue)
  k04-front(1.9, c.blue, ccw: true)
  content((k04-rx + 0.12, 1.9), anchor: "west", lab(fill: c.blue)[輪1（電流 $I_1$）])
  k04-back(0, c.orange)
  k04-front(0, c.orange)
  content((k04-rx + 0.12, 0), anchor: "west", lab(fill: c.orange)[輪2])
  content((0.3, -0.95), anchor: "north", lab[(a) 2つの輪])
  // (b) 切った輪2を上から見た図
  let o = (6.2, 0.9)
  arc(o, start: -80deg, stop: 260deg, radius: 1.0, anchor: "origin", stroke: (paint: c.orange, thickness: 1.4pt))
  let p = (o.at(0) + calc.cos(260deg), o.at(1) + calc.sin(260deg))
  let q = (o.at(0) + calc.cos(-80deg), o.at(1) + calc.sin(-80deg))
  circle(p, radius: 0.055, fill: c.ink, stroke: none)
  circle(q, radius: 0.055, fill: c.ink, stroke: none)
  content((p.at(0) - 0.05, p.at(1) - 0.1), anchor: "north-east", lab[P])
  content((q.at(0) + 0.05, q.at(1) - 0.1), anchor: "north-west", lab[Q])
  arc(o, start: 225deg, stop: 135deg, radius: 0.72, anchor: "origin", stroke: (paint: c.sub, thickness: 0.7pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((o.at(0) - 0.62, o.at(1)), anchor: "west", lab(size: 8pt, fill: c.sub)[時計回り])
  content((o.at(0), -0.95), anchor: "north", lab[(b) 切った輪2を、上から見た図])
})

#problem([4], level: "kihon", title: [2つの輪：何を妨げるのか], fuda: "20-4", time: [15分], types: ([作図], [説明]))[
  細い導線の輪を2つ、同じ鉛直な軸の上に、水平に置きます（図1(a)）。上の輪1には、電源で大きさを一定に保った電流 $I_1$ が、上から見て反時計回りに流れています。下の輪2は固定されていて、電源はなく、抵抗があります。輪2の自己インダクタンスは無視します。変化はゆっくりで、磁場はその時刻の電流で決まるとします（準定常電流）。

  #zu([1], fig-k04, [(a) 同じ軸の上の2つの輪。輪1の電流は、上から見て反時計回り（手前の側で左から右）。(b) (3) で使う、1か所を切った輪2。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　輪1を手で下へ動かし、輪2に近づけます。輪1の電流が輪2の内側につくる磁場の向きと、輪2に流れる誘導電流の向きを、図に描きなさい。2つの輪は引き合いますか、反発しますか。],
    [(2)　次の2つの場合について、輪2の誘導電流の向きと、2つの輪が引き合うか反発するかを答えなさい。(a) 輪1を上へ遠ざける。(b) 輪1を止めたまま、$I_1$ を、向きを変えずに減らしていく。また、「誘導電流は、いつも、もとの電流と逆向きに流れる」という文が誤りである理由を説明しなさい。],
    [(3)　輪2の1か所を切って、せまいすき間をあけます。すき間の両端に、上から見て、P から導線を時計回りにたどると Q に着くように、P、Q と名前をつけます（図1(b)）。(1) と同じように輪1を近づけるとき、P と Q では、どちらのポテンシャルが高くなりますか。このとき、2つの輪のあいだに力ははたらきますか。また、切っていない輪2に近づけるとき、手が力に逆らってする仕事は、何に変わりますか。],
  )
]
