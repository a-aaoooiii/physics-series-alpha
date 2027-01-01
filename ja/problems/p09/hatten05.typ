#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節 ステップ5・第9節 ステップ5 は、同じ質量の輪で角振動数が重なることを見て終わる。確認問題8.4 は壁につないだ2つのおもり（縮退なし）。ここは輪の1つだけを少し重くして、重なっていた角振動数がほどけるようすを厳密に解き、その小さな差が、山の移る向きをゆっくり入れかえることまで追う。

// 図1：なめらかな輪に通した3つのおもり。1だけ少し重い
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.15
  let th = (90, 210, 330)
  let P(r, a) = (r * calc.cos(a * 1deg), r * calc.sin(a * 1deg))
  circle((0, 0), radius: R, stroke: (paint: c.line, thickness: 0.8pt))
  for k in range(3) {
    let a0 = th.at(k) + 13
    let a1 = th.at(k) + 120 - 13
    let n = 11
    let pts = (P(R, a0),)
    for j in range(n) { pts.push(P(R + if calc.rem(j, 2) == 0 { 0.09 } else { -0.09 }, a0 + (a1 - a0) * (j + 0.5) / n)) }
    pts.push(P(R, a1))
    line(..pts, stroke: (paint: c.ink, thickness: 0.6pt))
  }
  for k in range(3) {
    let heavy = k == 0
    circle(P(R, th.at(k)), radius: if heavy { 0.23 } else { 0.18 }, fill: if heavy { c.orange-l } else { c.blue-l }, stroke: (paint: if heavy { c.orange } else { c.blue }, thickness: 0.9pt))
    content(P(R, th.at(k)), lab(size: 8.5pt, fill: if heavy { c.orange } else { c.blue })[#(k + 1)])
  }
  content((0.42, R + 0.16), anchor: "west", lab(size: 8.5pt, fill: c.orange)[質量 $m (1 + epsilon)$])
  content((P(R, 330).at(0) + 0.3, P(R, 330).at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[質量 $m$])
  content((P(R, 210).at(0) - 0.3, P(R, 210).at(1)), anchor: "east", lab(size: 8.5pt, fill: c.blue)[質量 $m$])
  arc((0, 0), start: 20deg, stop: 160deg, radius: 0.55, anchor: "origin", stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((0, 0.02), lab(size: 8pt, fill: c.red)[正の向き])
})

#problem([5], level: "hatten", title: [1つだけ重いおもりが、縮退をほどく], fuda: "9-3, 9-8, 9-9, 2-1", time: [80分], types: ([説明],))[
  なめらかな輪に3つのおもりを通し、となりどうしを、ばね定数 $k$ の3本の同じばねで、輪に沿ってつなぎます。おもりは反時計回りに1、2、3の順に並んでいます（図1）。おもり1だけが少し重く、質量は $m (1 + epsilon)$ です（$epsilon > 0$）。おもり2と3の質量は $m$ です。輪に沿って反時計回りに測った、つり合いの位置からのずれを $x_1$、$x_2$、$x_3$ とします。

  #zu([1], fig1, [なめらかな輪の上の3つのおもりと、3本の同じばね。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　3つの基準振動の形と角振動数を、$epsilon$ について近似しないで求めなさい。また、どの2つの形も、質量をかけた内積で直交することを確かめなさい。],
    [(2)　$epsilon = 0$ のときは、0でない2つの角振動数が等しくなります（縮退）。この値を $omega_0$ とします。$epsilon$ が1よりずっと小さいとき、2つの角振動数の差は、$epsilon$ の1次までで、$omega_0$ の何倍になりますか。また、片方の角振動数だけが $omega_0$ から変わらない理由を説明しなさい。],
    [(3)　$epsilon = 0$ なら、次の動きができます（$b$ は正の定数）。ずれの山が、おもり1、2、3の順に反時計回りに移っていく動きです。
      $ x_n = b cos ((2 pi (n - 1)) / 3 - omega_0 t) quad (n = 1, 2, 3) $
      $epsilon$ が1よりずっと小さいとき、$t = 0$ で、おもりに、この動きと同じ位置と速度を与えます。そのあと、動きはどのように変わっていきますか。山の移る向きが、はじめてちょうど逆回りになる時刻と、それまでにおもりが振動する回数を求め、$epsilon = 0.01$ のときの回数も答えなさい。振れ幅に出てくる、$epsilon$ に比例する小さな違いは無視してかまいません。],
  )
]
