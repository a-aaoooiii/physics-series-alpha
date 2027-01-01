#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節の例題 δ(x²−a²) と確認問題8.1(3) は、変数変換の式で積分の値を求める。ここは同じ式を、往復する点が「どこに何秒いたか」を数える道具として使い、時間の割合の分布を作って読む。

// 図1：等しい時間の間隔で並べた、往復する光の点（ストロボ写真）
#let fig-strobe = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = 3.2
  line((-A - 0.5, 0), (A + 0.7, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((A + 0.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for j in range(0, 13) {
    circle((A * calc.cos(j * calc.pi / 12), 0), radius: 0.085, fill: c.orange, stroke: none)
  }
  for (x, t) in ((-A, [$-A$]), (0, [$0$]), (A, [$A$])) {
    line((x, -0.16), (x, -0.24), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x, -0.3), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

#problem([6], level: "hyojun", title: [往復する物体は、どこに長くいるか], fuda: "10-8", time: [30分], types: ([作図], [説明]))[
  小さな光の点が、直線の上を $x(t) = A cos omega t$（$A > 0$）で往復しています。1周期を $T = 2 pi \/ omega$ とします。図1は、光の点の位置を、等しい時間の間隔で記録して重ねたものです。

  #zu([1], fig-strobe, [端から端まで動くあいだ（半周期）を12等分した、13の時刻の光の点の位置。])

  カメラのシャッターを1周期よりずっと長い時間開けて、この光の点を1枚の写真に写すと、写真の上の明るさは、光の点がその場所にいた時間に比例します。そこで、1周期のうち、光の点が $x$ と $x + dif x$ のあいだにいる時間の割合を $rho(x) dif x$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$rho(x)$ が次の式で書ける理由を、デルタ関数を、幅 $w$、高さ $1 \/ w$ の四角い山の $w -> 0$ の極限に戻して説明しなさい。
      $ rho(x) = 1 / T integral_0^T delta(x - A cos omega t) dif t $],
    [(2)　$rho(x)$ を求め、$-A <= x <= A$ とその外側を含むグラフを描きなさい。],
    [(3)　$integral_(-infinity)^infinity rho(x) dif x = 1$ を確かめなさい。また、$x^2$ の1周期の平均を、$rho(x)$ を使う計算と、時刻 $t$ についての平均の2通りで求め、一致することを確かめなさい。],
    [(4)　光の点が $|x| < A \/ 2$ にいる時間の割合を求めなさい。また、左右の端のそれぞれから長さ $A \/ 100$ までの、2つのせまい範囲にいる時間の割合は、合わせてどれだけですか（$theta$ が小さいとき、$cos theta approx 1 - theta^2 \/ 2$ を使ってかまいません）。どちらも、同じ直線の上を一定の速さで往復する点の場合と比べなさい。$rho(x)$ が両端で限りなく大きくなるのに、割合が1をこえないのはなぜですか。],
  )
]
