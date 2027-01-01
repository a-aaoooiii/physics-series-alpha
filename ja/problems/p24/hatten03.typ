#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編はすき間を通りぬける光を言葉で触れるだけ（第3節のよくある誤解）で、確認問題3.3 と到達テスト2 は境目が1つの全反射。ここは境目が2つのすき間で、左右から照らす対称な2つの場合を重ねて透過率を導き、エネルギーが流れる理由を、減る場と増える場の重なりから問う。

// 図1：(a) 左からだけ当てる。(b) 左右の両方から当てる
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let H = 1.45
  let W = 1.95
  let g = 0.42
  let th = 45deg
  let st = (paint: c.sub, thickness: 0.5pt)
  let ci = calc.cos(th)
  let si = calc.sin(th)
  let panel(ox, both) = {
    let P(x, y) = (ox + x, y)
    rect(P(-g - W, -H), P(-g, H), fill: c.blue-l, stroke: none)
    rect(P(g, -H), P(g + W, H), fill: c.blue-l, stroke: none)
    line(P(-g, -H), P(-g, H), stroke: (paint: c.ink, thickness: 0.9pt))
    line(P(g, -H), P(g, H), stroke: (paint: c.ink, thickness: 0.9pt))
    // 左から
    let L = 1.7
    arr(P(-g - L * ci, -L * si), P(-g - 0.45 * L * ci, -0.45 * L * si), color: c.red, w: 1.1pt, s: 0.45)
    line(P(-g - 0.45 * L * ci, -0.45 * L * si), P(-g, 0), stroke: (paint: c.red, thickness: 1.1pt))
    arr(P(-g, 0), P(-g - L * ci, L * si), color: c.orange, w: 1.1pt, s: 0.45)
    arr(P(g, 0), P(g + L * ci, L * si), color: c.orange, w: 1.1pt, s: 0.45)
    if both {
      arr(P(g + L * ci, -L * si), P(g + 0.45 * L * ci, -0.45 * L * si), color: c.red, w: 1.1pt, s: 0.45)
      line(P(g + 0.45 * L * ci, -0.45 * L * si), P(g, 0), stroke: (paint: c.red, thickness: 1.1pt))
    }
    line(P(-g - W, 0), P(-g, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    arc(P(-g, 0), start: 180deg, stop: 180deg + th, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
    content(P(-g - 0.8 * calc.cos(th / 2), -0.8 * calc.sin(th / 2)), lab(size: 8pt)[$theta_1$])
    line(P(-g, -H - 0.16), P(g, -H - 0.16), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
    content(P(0, -H - 0.22), anchor: "north", lab(size: 8pt)[$d$])
    content(P(-g - W / 2, H + 0.06), anchor: "south", lab(size: 8pt)[ガラス（$n$）])
    content(P(g + W / 2, H + 0.06), anchor: "south", lab(size: 8pt)[ガラス（$n$）])
  }
  panel(0, false)
  panel(6.1, true)
  // 座標軸
  arr((-g - W, -H - 0.62), (-g - W + 0.6, -H - 0.62), color: c.sub, w: 0.5pt, s: 0.35)
  content((-g - W + 0.65, -H - 0.62), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  arr((-g - W, -H - 0.62), (-g - W, -H - 0.08), color: c.sub, w: 0.5pt, s: 0.35)
  content((-g - W - 0.05, -H - 0.2), anchor: "east", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, -H - 0.75), anchor: "north", lab(size: 8.5pt)[(a)　左からだけ])
  content((6.1, -H - 0.75), anchor: "north", lab(size: 8.5pt)[(b)　左右の両方から])
})

#problem([3], level: "hatten", title: [両側から照らして、すき間を通りぬける光を求める], fuda: "24-1, 24-2, 24-3, 2-7", time: [80分], types: ([長い計算], [説明]))[
  屈折率 $n$ の2つのガラスが、平らな面を平行にして、幅 $d$ のすき間（屈折率1）をはさんで向き合っています。面に垂直に $z$ 軸をとり、すき間のまん中を $z = 0$ とします。左のガラスから、臨界角より大きい入射角 $theta_1$ で、角振動数 $omega$ の s 偏光の光を面に当てます（図1(a)）。すき間がせまいと、光の一部は、すき間を通りぬけて右のガラスを進みます。

  真空の中の波数を $k_0$、波長を $lambda_0$ とします。ガラスの中の波数の $z$ 成分の大きさを $q = n k_0 cos theta_1$ とし、すき間の中の場の減り方の定数を $kappa = k_0 sqrt(n^2 sin^2 theta_1 - 1)$ とします。電場は $y$ の向きで、どこでも $tilde(E)(z) ee^(ii (k_x x - omega t))$（$k_x = n k_0 sin theta_1$）の実部の形です。どちらの物質でも $mu = mu_0$ で、光の吸収はありません。

  #zu([1], fig1, [すき間をはさんだ2つのガラス。赤はすき間へ向かう光、橙はすき間から離れていく光。(a) 左からだけ当てる。(b) 左右の両方から、同じ角で当てる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　はじめに、左右の両方から、同じ角 $theta_1$、同じ振幅の光を当てます（図1(b)）。それぞれの面に届いたときの入射波の電場の複素振幅を、左の面で1、右の面で $+1$（同じ向き）または $-1$（逆向き）とします。2つの場合のそれぞれについて、すき間の中の $tilde(E)(z)$ の形を、左右の対称性から決めなさい。また、左の面から左のガラスへ離れていく波の、左の面での電場の複素振幅 $r_+$（同じ向きの場合）と $r_-$（逆向きの場合）を求め、どちらの場合も $abs(r_plus.minus) = 1$ であることを示しなさい。],
    [(2)　左からだけ光を当てたとき（図1(a)）の透過率 $T$ を、(1) の結果を使って、$q$、$kappa$、$d$ で表しなさい。$n = 1.50$、$theta_1 = 45 degree$ のとき、光の半分が通りぬけるすき間の幅は $lambda_0$ の何倍ですか。すき間が $lambda_0$ と同じ幅だと、$T$ はいくらですか（$sqrt(1.36) approx 1.166$、$ln 1.766 approx 0.569$、$ee^(4.44) approx 85$）。],
    [(3)　左からだけ光を当てたとき、すき間の中の場は $tilde(E)(z) = tilde(P) ee^(-kappa z) + tilde(Q) ee^(kappa z)$ と書けます（$tilde(P)$、$tilde(Q)$ は複素数の定数）。エネルギーの流れの $z$ 成分の時間平均を $tilde(P)$ と $tilde(Q)$ で表し、$z$ によらないことを示しなさい。境目が1つだけの全反射では、向こう側に場があっても、エネルギーは奥へ流れません。すき間では流れるのはなぜか、説明しなさい。],
  )
]
