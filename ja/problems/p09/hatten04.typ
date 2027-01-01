#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節 ステップ2・確認問題9.1・到達テスト7 は、外から押さない列の基準振動。第10節の例題・確認問題10.1・10.2 は、2つか3つのおもりを力で押す強制振動。ここは N 個の列の端の位置を動かし、最大の角振動数の下と上で応え方がまったく変わることを、三角関数と双曲線関数の2つの形で求め、式を解かない不等式でも説明する。

// 図1：左端（橙の棒）を動かすおもりの列。右端は壁
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let spring(x0, x1) = {
    let n = 12
    let pts = ((x0, 0), (x0 + 0.1, 0))
    for i in range(n) {
      let x = x0 + 0.1 + (x1 - x0 - 0.2) * (i + 0.5) / n
      pts.push((x, if calc.rem(i, 2) == 0 { 0.11 } else { -0.11 }))
    }
    pts.push((x1 - 0.1, 0))
    pts.push((x1, 0))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  let r = 0.19
  // 動かす端
  rect((-0.1, -0.45), (0.0, 0.45), fill: c.orange, stroke: none)
  line((-0.55, 0.72), (0.45, 0.72), stroke: (paint: c.orange, thickness: 1pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.5))
  content((-0.05, 0.8), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$x_0 = a cos omega t$])
  let xs = (1.4, 2.8, 4.2)
  spring(0, xs.at(0) - r)
  spring(xs.at(0) + r, xs.at(1) - r)
  spring(xs.at(1) + r, xs.at(2) - r)
  line((xs.at(2) + r, 0), (xs.at(2) + 0.5, 0), stroke: (paint: c.ink, thickness: 0.7pt))
  content((5.05, 0), lab(size: 9pt)[$dots.c$])
  line((5.4, 0), (5.7, 0), stroke: (paint: c.ink, thickness: 0.7pt))
  let xe = 5.9
  let xw = 7.3
  spring(xe + r, xw)
  for (k, x) in ((1, xs.at(0)), (2, xs.at(1)), (3, xs.at(2)), ([$N$], xe)) {
    circle((x, 0), radius: r, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    content((x, -0.32), anchor: "north", lab(size: 8.5pt, fill: c.blue)[#k])
  }
  // 壁
  line((xw, -0.5), (xw, 0.5), stroke: (paint: c.ink, thickness: 1.2pt))
  for i in range(6) { line((xw, -0.42 + 0.17 * i), (xw + 0.14, -0.52 + 0.17 * i), stroke: (paint: c.sub, thickness: 0.5pt)) }
  content((xw + 0.22, 0), anchor: "west", lab(size: 8.5pt)[壁])
})

#problem([4], level: "hatten", title: [列の端をゆさぶる：届くゆれと、しみこんで消えるゆれ], fuda: "9-9, 9-10, 2-7", time: [80分], types: ([長い計算], [説明]))[
  質量 $m$ の $N$ 個のおもりを、ばね定数 $k$ の $N + 1$ 本のばねで一直線につなぎます。右端のばねの端は壁に固定し、左端のばねの端は、手で $x_0 = a cos omega t$ と動かします（$a$ は正の定数。図1）。$n$ 番目のおもりの、つり合いの位置からのずれを $x_n$ とします（右向きが正）。

  #zu([1], fig1, [左端のばねの端を動かす、おもりの列。おもりは $N$ 個、ばねは $N + 1$ 本。])

  抵抗はごく小さく、自由な振動が消えたあとの動きを考えます。このとき、おもりはすべて角振動数 $omega$ で振動し、抵抗の項は無視できます（共鳴が起こる角振動数のところは除きます）。そこで $x_n = X_n cos omega t$ とおきます。$X_n$ は符号のついた振幅で、負なら、左端と逆向きに動いていることを表します。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$omega < 2 sqrt(k \/ m)$ のとき、$omega = 2 sqrt(k \/ m) sin (theta \/ 2)$ となる角 $theta$（$0 < theta < pi$）を使って、$X_n$ を求めなさい。また、共鳴が起こる角振動数は、両端を固定したおもり $N$ 個の列の、基準振動の角振動数とすべて一致することを示し、その理由を説明しなさい。],
    [(2)　$omega > 2 sqrt(k \/ m)$ のとき、$omega = 2 sqrt(k \/ m) cosh (eta \/ 2)$ となる数 $eta > 0$ を使って、$X_n$ を求め、共鳴が起こらないことを示しなさい。また、とても長い列（$N$ が10よりずっと大きい）で $omega^2 = 9 k \/ (2 m)$ のとき、振幅 $abs(X_n)$ が $a \/ 1000$ より小さくなるのは、何番目のおもりからですか。],
    [(3)　$omega > 2 sqrt(k \/ m)$ なら、振幅がいちばん大きいのは、必ず、ゆさぶっている左端です。このことを、(2) の式を使わずに、「1つのおもりを、両どなりのばねが引きもどせる力には限りがある」ことから説明しなさい。],
  )
]
