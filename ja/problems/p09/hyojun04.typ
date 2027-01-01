#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節 ステップ5と確認問題9.3 は、輪の列の基準振動を1つずつ求め、直交を確かめる。ここは、縮退した2つを位相をずらして重ね、山が輪を回る動きになることと、そのエネルギーを調べる。

// 図1：なめらかな輪に沿って、同じばねでつながれた6つのおもり。番号は反時計回り（6番を右に置く。n 番の角は 60°×n）
#let fig-ring6 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.25
  let P(r, a) = (r * calc.cos(a * 1deg), r * calc.sin(a * 1deg))
  circle((0, 0), radius: R, stroke: (paint: c.line, thickness: 0.8pt))
  for k in range(6) {
    let a0 = 60 * k + 8
    let a1 = 60 * k + 52
    let n = 9
    let pts = (P(R, a0),)
    for j in range(n) { pts.push(P(R + if calc.rem(j, 2) == 0 { 0.08 } else { -0.08 }, a0 + (a1 - a0) * (j + 0.5) / n)) }
    pts.push(P(R, a1))
    line(..pts, stroke: (paint: c.ink, thickness: 0.6pt))
  }
  for n in range(1, 7) {
    circle(P(R, 60 * n), radius: 0.17, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    content(P(R - 0.38, 60 * n), lab(size: 8.5pt, fill: c.blue)[#n])
  }
  arc((0, 0), start: -14deg, stop: 14deg, radius: R + 0.38, anchor: "origin", stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((R + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.red)[ずれ $x_6$ の正の向き])
})

#problem([4], level: "hyojun", title: [縮退した2つの形を重ねると、山が輪を回る], fuda: "9-3, 9-9", time: [35分], types: ([作図], [説明]))[
  なめらかな輪に、質量 $m$ の6つのおもりを通し、隣どうしを、ばね定数 $k$ の6本の同じばねで輪に沿ってつなぎます（図1）。つり合いの位置からのずれを、輪に沿って反時計回りを正として、$x_1$、…、$x_6$ とします。運動方程式は、番号を輪のように数えて（$x_0 = x_6$、$x_7 = x_1$）
  $ m x''_n = k (x_(n + 1) - 2 x_n + x_(n - 1)) quad (n = 1, 2, dots, 6) $
  です。$theta = 60 degree$ とします。

  #zu([1], fig-ring6, [輪に沿ってつながれた6つのおもり。隣のおもりまでの角は、つり合いの位置で $60 degree$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$x_n = cos n theta$ と $x_n = sin n theta$ が、どちらも角振動数 $omega = sqrt(k \/ m)$ の基準振動の形で、内積が0になることを確かめなさい。また、次の動きが、この2つの基準振動の重ね合わせであることを示しなさい（$a$ は正の定数）。
      $ x_n = a cos(n theta - omega t) $],
    [(2)　(1) の動きの、$t = 0$、$T \/ 6$、$T \/ 3$（$T = 2 pi \/ omega$ は周期）でのずれを、横軸を $n$、縦軸を $x_n$ として図に描きなさい。ずれがいちばん大きいおもり（山）は、どちら回りに移っていきますか。輪を1周するのにかかる時間も答えなさい。],
    [(3)　(1) の動きで、6つのおもりの速度の和が、いつも0であることを示しなさい。山は輪を回るのに、おもりは輪を回りません。それぞれのおもりがどう動いているかを説明しなさい。],
    [(4)　(1) の動きでは、6つのおもりの運動エネルギーの和も、ばねのポテンシャルエネルギーの和も、時間によらず $(3 \/ 2) k a^2$ であることを示しなさい。その場で振動する $x_n = a cos n theta cos omega t$ では、2つのエネルギーはどう変わりますか。],
  )
]
