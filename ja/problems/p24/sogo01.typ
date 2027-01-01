#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題・確認問題は、節ごとに別の光や電波を扱う（例：確認問題8.1 の導波管、5.1 のスリット、6.1 の格子、到達テスト2 のプリズム）。ここは波長 3 cm の電波という1つの場面で全部の節を通し、(1) は、第8節の例題・確認問題8.1 と逆に、使いたい波から管の幅を決める。最後に、縮尺を変えても同じ法則が成り立つ理由と、縮尺をくずす項を問う。

// 図1：実験を上から見た図。(a) すき間 (b) 格子とレンズ (c) 板 (d) かたまりの面 (e) 2つのプリズム
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 0.95
  let wall = (paint: c.ink, thickness: 1.8pt)
  let gl = (paint: c.blue, thickness: 0.7pt)
  let ray(p, q) = arr(p, q, color: c.red, w: 0.9pt, s: 0.38)
  let out(p, q) = arr(p, q, color: c.orange, w: 0.9pt, s: 0.38)
  let cap(x, body) = content((x, -H - 0.12), anchor: "north", lab(size: 8pt, body))
  // (a)
  let o = 0
  for y in (-0.22, 0, 0.22) { ray((o - 0.95, y), (o - 0.12, y)) }
  line((o, H), (o, 0.32), stroke: wall)
  line((o, -0.32), (o, -H), stroke: wall)
  line((o, 0), (o + 1.25, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  out((o, 0), (o + 1.2 * calc.cos(32deg), 1.2 * calc.sin(32deg)))
  arc((o, 0), start: 0deg, stop: 32deg, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((o + 0.72, 0.19), lab(size: 8pt)[$theta$])
  cap(o + 0.1, [(a)　すき間])
  // (b)
  let o = 3.0
  for y in (-0.5, 0, 0.5) { ray((o - 0.75, y), (o - 0.1, y)) }
  for i in range(9) {
    let y = -H + 2 * H * i / 9
    line((o, y + 0.05), (o, y + 2 * H / 9 - 0.05), stroke: wall)
  }
  let r = H / calc.sin(26deg)
  arc((o + 0.32, -H), start: -26deg, stop: 26deg, radius: r, stroke: gl)
  arc((o + 0.32, H), start: 154deg, stop: 206deg, radius: r, stroke: gl)
  line((o + 1.45, -H), (o + 1.45, H), stroke: (paint: c.sub, thickness: 1.2pt))
  line((o, 0.6), (o + 0.32, 0.72), (o + 1.45, 0.42), stroke: (paint: c.orange, thickness: 0.8pt))
  line((o, -0.6), (o + 0.32, -0.48), (o + 1.45, 0.42), stroke: (paint: c.orange, thickness: 0.8pt))
  circle((o + 1.45, 0.42), radius: 0.05, fill: c.orange, stroke: none)
  cap(o + 0.45, [(b)　格子とレンズ])
  // (c)
  let o = 6.3
  rect((o - 0.13, -H), (o + 0.13, H), fill: c.blue-l, stroke: gl)
  ray((o - 1.0, 0.25), (o - 0.18, 0.25))
  out((o - 0.18, -0.2), (o - 0.85, -0.2))
  out((o + 0.18, 0.25), (o + 0.9, 0.25))
  cap(o, [(c)　板])
  // (d)
  let o = 8.5
  rect((o, -H), (o + 0.85, H), fill: c.blue-l, stroke: none)
  line((o, -H), (o, H), stroke: gl)
  line((o - 0.95, 0), (o, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let t = 50deg
  ray((o - 1.15 * calc.cos(t), -1.15 * calc.sin(t)), (o - 0.03, -0.03))
  out((o, 0), (o - 1.15 * calc.cos(t), 1.15 * calc.sin(t)))
  arc((o, 0), start: 180deg, stop: 180deg + t, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((o - 0.6, -0.24), lab(size: 8pt)[$theta_1$])
  cap(o + 0.05, [(d)　厚いかたまり])
  // (e)
  let o = 11.4
  let g = 0.16
  // 左下のプリズム：直角が左下、斜めの面が右上。右上のプリズム：直角が右上
  let L = 1.25
  let s0 = -0.62
  line((o - 0.75, s0), (o - 0.75 + L, s0), (o - 0.75, s0 + L), close: true, fill: c.blue-l, stroke: gl)
  let q = g
  line((o - 0.75 + L + q, s0 + q), (o - 0.75 + L + q, s0 + L + q), (o - 0.75 + q, s0 + L + q), close: true, fill: c.blue-l, stroke: gl)
  let hx = o - 0.75 + L / 2
  let hy = s0 + L / 2
  ray((o - 1.35, hy), (hx - 0.02, hy))
  out((hx, hy), (hx, -H - 0.02))
  out((hx + 0.16, hy), (hx + 1.15, hy))
  cap(o + 0.1, [(e)　2つのプリズム])
})

#problem([1], level: "sogo", title: [波長 3 cm の電波で、光学の実験をやり直す], fuda: "24", secs: "24-1, 24-2, 24-3, 24-4, 24-5, 24-6, 24-7, 24-8", time: [120分], types: ([作図], [見積もり], [説明]))[
  振動数 10.0 GHz の電波は、真空の中の波長が $lambda_0 = 3.00$~cm です。すき間の幅や板の厚さを、定規で測りながら、光と同じ実験ができます。電波は導波管で運び、先につけたラッパの形の送り口から出します。送り口から十分離れると、電波はほぼ平面波で、電場は、導波管の断面の短い辺の向きの直線偏光です。空気の屈折率は1、$c = 3.00 times 10^8$~m/s とします。

  #zu([1], fig1, [実験を上から見た図（縮尺は正しくない）。赤は当てる電波、橙は調べる電波。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　導波管は、中が空で、断面は短い辺が 1.00 cm、長い辺が $a$ の長方形です。10.0 GHz で $"TE"_10$ 波だけが進めるのは、$a$ が 1.50 cm と 3.00 cm のあいだのときであることを示しなさい。また、群速度を $0.80 c$ にする $a$ と、そのときの管の中の波長を求めなさい。],
    [(2)　向きを変える鏡には、アルミニウムの板を使います。よい導体の面に垂直に当たる電波が、反射で失うエネルギーの割合は、表皮の深さを $delta$ として、ほぼ $4 pi delta \/ lambda_0$ であることを示しなさい。$delta = 0.82$~μm のときの値も求めなさい。],
    [(3)　幅 12.0 cm のすき間をあけた板に、電波を垂直に当て、5.0 m 先で強度を測ります（図1(a)）。5.0 m が十分遠いことを確かめ、最初に暗くなる向きが $sin theta = 1 \/ 4$（約 $14.5 degree$）であることを示しなさい。],
    [(4)　同じ細いすき間を 6.0 cm おきに10本あけた板に、電波を垂直に当て（電場はすき間に垂直）、レンズの焦点の面で、向き $theta$ ごとの強度を測ります（図1(b)）。主な明るい線が $sin theta = 0, plus.minus 1 \/ 2$ にあり、1次の線の両どなりで強度が0になるのは $sin theta = 0.45$ と $0.55$ であることを示しなさい。別の送り口から、12.0 GHz の電波も同じ強さで当てます。2つの振動数の強度を $0 <= sin theta <= 0.7$ について図に描き、1次の線で見分けられることを説明しなさい。],
    [(5)　屈折率 1.50 のプラスチックの板に、電波を垂直に当てます（図1(c)）。2つの面ではね返った波が、厚さ 1.00 cm では打ち消し合い、0.50 cm では強め合うことを、位相から示しなさい。],
    [(6)　厚いプラスチックのかたまりの面に、電波を斜めに当てます（図1(d)。うしろの面からの反射は入らない）。はじめ、電場は紙面に垂直でした。導波管と送り口を、軸のまわりに $90 degree$ 回すと、ある入射角で反射が消え、その角は $56 degree$ と $57 degree$ のあいだでした。この反射が消える理由を説明し、屈折率が 1.48 と 1.54 のあいだにあることを示しなさい（$tan 56 degree = 1.483$、$tan 57 degree = 1.540$）。],
    [(7)　屈折率 1.50 の直角二等辺三角形のプリズムの中から、斜めの面に、s 偏光を入射角 $45 degree$ で当てると、全反射が起こります。外の場は $ee^(-kappa z)$ で減り、振幅が $1 \/ ee$ になる深さは $1 \/ kappa = 1.35$~cm です。うしろに同じプリズムを、幅 $d$ のすき間をあけて近づけると（図1(e)）、割合 $T = 1 \/ [1 + (25 \/ 9) sinh^2 kappa d]$ が通りぬけます。$d$ も 1.35 cm にすると、約 21% が通りぬけることを示し、$(1 \/ ee)^2$（約 14%）にならない理由を説明しなさい（$sinh 1 approx 1.175$）。],
    [(8)　誘電率が場所の関数 $epsilon(bold(r))$ で、透磁率が $mu_0$、電荷も電流もない装置の中で、$bold(E)(bold(r), t)$ と $bold(B)(bold(r), t)$ がマクスウェル方程式を満たすとします。$s$ を正の定数として、装置を $1 \/ s$ に縮めたとき、$bold(E)(s bold(r), s t)$ と $bold(B)(s bold(r), s t)$ が、縮めた装置でのマクスウェル方程式の解であることを示しなさい。これを使って、(3)、(4)、(5)、(7) の実験を波長 600 nm の光でくり返すときの、すき間の幅、すき間の間隔、板の厚さ、プリズムのすき間を求めなさい（屈折率は光でも同じとします。(3) と (4) の板は完全導体とみて、表面で電場の接線成分が0になる条件だけを考えます）。また、(2) の割合だけは、電気伝導度 $sigma$ の同じ金属を使うと、同じ値にならないことを示し、その理由を説明しなさい。],
  )
]
