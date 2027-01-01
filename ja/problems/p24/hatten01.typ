#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「プリズムと光ファイバー」と確認問題3.2 は、光を芯に閉じこめる角の条件（(1) では、その値を問題文で与える）。ここは、閉じこめられた光が進むのにかかる時間を比べ、屈折率が場所で変わる芯で、光の道と時間を自分で組み立てる。確認問題1.3 の T(x) は1つの境目を通る時間で、道の全体の時間はここだけ。

// 図1：(a) 一様な芯と、全反射をくり返す光。(b) 屈折率が軸から離れるほど小さい芯（色が濃いほど屈折率が大きい）。軸を角 φ0 で横切る向きだけを描き、道の形は描かない
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 4.7
  let H = 0.75
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  rect((0, -H - 0.42), (W, H + 0.42), fill: c.gray-l, stroke: none)
  rect((0, -H), (W, H), fill: c.blue-l, stroke: none)
  line((0, H), (W, H), stroke: (paint: c.ink, thickness: 0.7pt))
  line((0, -H), (W, -H), stroke: (paint: c.ink, thickness: 0.7pt))
  line((-0.15, 0), (W + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  let th = 32deg
  let dz = H / calc.tan(th)
  let pts = ((0, 0), (dz, H), (3 * dz, -H), (3 * dz + (W - 3 * dz), -H + (W - 3 * dz) * calc.tan(th)))
  line(..pts, stroke: (paint: c.red, thickness: 1.1pt))
  arr((0, 0), (0.62 * dz, 0.62 * H), color: c.red, w: 1.1pt, s: 0.45)
  arr((dz, H), (dz + 1.35 * dz, H - 1.35 * H), color: c.red, w: 1.1pt, s: 0.45)
  arc((0, 0), start: 0deg, stop: th, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.74, 0.2), lab(size: 8pt)[$phi$])
  content((W - 0.06, H + 0.21), anchor: "east", lab(size: 8pt, fill: c.sub)[外側（1.47）])
  content((0.08, -H + 0.2), anchor: "west", lab(size: 8pt)[芯（$n_0$）])
  content((W / 2, -H - 0.58), anchor: "north", lab(size: 8.5pt)[(a)　一様な芯])
  // (b)
  let ox = 6.3
  let n = 24
  for i in range(n) {
    let y0 = -H + 2 * H * i / n
    let y1 = -H + 2 * H * (i + 1) / n
    let m = (y0 + y1) / 2 / H
    rect((ox, y0), (ox + W, y1), fill: c.blue.lighten((58 + 38 * m * m) * 1%), stroke: none)
  }
  line((ox - 0.15, 0), (ox + W + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + W + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((ox + 0.9, -H - 0.1), (ox + 0.9, H + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 0.9, H + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  arr((ox + 0.9, 0), (ox + 0.9 + 0.95 * calc.cos(th), 0.95 * calc.sin(th)), color: c.red, w: 1.1pt, s: 0.45)
  arc((ox + 0.9, 0), start: 0deg, stop: th, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((ox + 0.9 + 0.76, 0.2), lab(size: 8pt)[$phi_0$])
  content((ox + W - 0.1, 0.22), anchor: "east", lab(size: 8pt)[屈折率 $n(x)$])
  content((ox + W / 2, -H - 0.58), anchor: "north", lab(size: 8.5pt)[(b)　屈折率が場所で変わる芯])
})

#problem([1], level: "hatten", title: [遠まわりしても遅れない光], fuda: "24-1, 24-3, 3-5", time: [75分], types: ([長い計算], [見積もり]))[
  光ファイバーの芯の中では、軸に対していろいろな角の光が、いっしょに進みます。斜めの光は遠まわりをするので、短い光の信号（パルス）を入れても、出口では時間に広がってしまいます。芯の屈折率を場所で変えて、この広がりを小さくします。

  芯の軸を $z$ 軸とし、光の道はどれも $x z$ 平面の中にあるとします（$x$ は軸からのずれ）。光は、屈折率 $n$ のところを速さ $c \/ n$ で進み、$n$ は波長によらないとします。角は rad で測ります。数値が要るときは、$n_0 = 1.50$、$L = 1.0$~km、$c = 3.00 times 10^8$~m/s とします。

  #zu([1], fig1, [光ファイバーの芯（縮尺は正しくない）。(b) では、色が濃いところほど屈折率が大きい。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　芯の屈折率がどこでも $n_0$ で、まわりを屈折率 1.47 の物質で包んだファイバーを考えます（図1(a)）。境目で全反射をくり返して進めるのは、軸となす角が約 0.20 rad までの光です。軸となす角が $phi$ の光が、軸にそって長さ $L$ を進む時間を求め、軸の上をまっすぐ進む光との時間の差を、$phi$ が小さいとして、0でない最初の項まで求めなさい。],
    [(2)　芯の屈折率が $n(x)^2 = n_0^2 (1 - alpha^2 x^2)$ と変わるファイバーを考えます（$alpha$ は正の定数。図1(b)）。屈折率は光の1波長のあいだにほとんど変わらず、途中での反射は無視できます。$z = 0$ で軸を角 $phi_0$ で横切る光の道 $x(z)$ を求めなさい。$alpha = 8.0 times 10^3 "/m"$、$phi_0 = 0.20$ のとき、軸からいちばん離れる距離と、軸を横切る間隔はいくらですか（$sin 0.20 approx 0.199$、$cos 0.20 approx 0.980$）。また、軸の上の1点から、いろいろな小さい角で出た光は、そのあとどう進みますか。],
    [(3)　(2) の光が、軸にそって長さ $L$（軸を横切る間隔よりずっと長い）を進む時間を求め、軸の上をまっすぐ進む光との時間の差を、$phi_0$ が小さいとして、0でない最初の項まで求めなさい。角が0から $0.20$ までの光を含む短いパルスは、長さ 1.0 km の出口で、(1) と (2) のファイバーでは、それぞれどれだけの時間に広がりますか。(2) で、遠まわりをする光がほとんど遅れない理由も説明しなさい。],
  )
]
