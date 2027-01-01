#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：N = 4、j = 1 の、ずれ x_n = cos((n − 1/2)·45°)（青、n = 1〜4）と、伸び y_n = −2 sin(22.5°) sin(45° n)（緑、n と n+1 の真ん中に描く）
#let fig-twin = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 0.85
  let row(y0) = line((-0.2 * sx, y0), (5.2 * sx, y0), stroke: (paint: c.line, thickness: 0.5pt))
  row(0)
  curve(u => (u * sx, calc.cos((u - 0.5) * 45deg) * sy), 0, 5, n: 100, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for n in range(0, 6) {
    let v = calc.cos((n - 0.5) * 45deg)
    let real = n >= 1 and n <= 4
    line((n * sx, 0), (n * sx, v * sy), stroke: (paint: if real { c.blue } else { c.line }, thickness: 0.7pt))
    circle((n * sx, v * sy), radius: 0.08, fill: if real { c.blue } else { white }, stroke: if real { none } else { (paint: c.sub, thickness: 0.8pt) })
    content((n * sx, if v > 0 { -0.12 } else { 0.12 }), anchor: if v > 0 { "north" } else { "south" }, lab(size: 8pt, fill: c.sub)[#n])
  }
  content((5.3 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.blue)[ずれ $x_n$])
  let y0 = -1.75
  row(y0)
  curve(u => ((u + 0.5) * sx, y0 - 2 * calc.sin(22.5deg) * calc.sin(u * 45deg) * sy), 0, 4, n: 100, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for n in range(0, 5) {
    let v = -2 * calc.sin(22.5deg) * calc.sin(n * 45deg)
    let real = n >= 1 and n <= 3
    line(((n + 0.5) * sx, y0), ((n + 0.5) * sx, y0 + v * sy), stroke: (paint: c.green, thickness: 0.7pt))
    circle(((n + 0.5) * sx, y0 + v * sy), radius: 0.08, fill: if real { c.green } else { white }, stroke: if real { none } else { (paint: c.sub, thickness: 0.8pt) })
    content(((n + 0.5) * sx, y0 + 0.16), anchor: "south", lab(size: 8pt, fill: c.sub)[#n])
  }
  content((5.3 * sx, y0), anchor: "west", lab(size: 8.5pt, fill: c.green)[伸び $y_n$])
})

#solution([9], level: "hyojun", title: [両端が自由な列と、壁につないだ列は双子], aim: [端の条件を、仮のおもりを使って中と同じ式に直すこと。ずれの代わりにばねの伸びを変数にとり、違う2つの列が同じ角振動数をもつ理由を示すこと。], fuda: "9-9", back: [第9節の両端を固定した列の運動方程式と端の条件、正弦関数の形の基準振動])[
  #plan[
    中のおもりの式はどれも同じ形なので、端の2つも同じ形にそろえてしまえば、列の全体を1つの式で扱えます。仮のおもりは、端に「ばねの力がはたらかない」ことを、式の上で表す道具です。

    (3) では、変数をおもりのずれから、ばねの伸びに替えます。ばねの伸びを決めるのは両隣のおもりで、おもりの加速度を決めるのは両隣のばねです。この「隣どうし」の関係が、どちらから見ても同じ形をしています。
  ]
  #solve[
    #strong[(1)]　左端のおもり1についているのは、おもり2とのあいだのばねだけなので、$m x''_1 = k (x_2 - x_1)$ です。一方、中のおもりと同じ形の式に $n = 1$、$x_0 = x_1$ を入れると
    $ m x''_1 = k (x_2 - 2 x_1 + x_0) = k (x_2 - 2 x_1 + x_1) = k (x_2 - x_1) $
    で、同じ式になります。仮のおもりとのあいだのばねが、いつも伸び縮みしないので、力を出さないのです。右端も、$x_(N + 1) = x_N$ とすれば
    $ m x''_N = k (x_(N + 1) - 2 x_N + x_(N - 1)) = -k (x_N - x_(N - 1)) $
    となり、左のばねだけがついたおもりの式と同じです。

    次に、$x_n = cos (n - 1 \/ 2) theta$ を入れます。使うのは、加法定理から出る次の2つの公式です。
    $ cos(alpha + beta) + cos(alpha - beta) = 2 cos alpha cos beta, quad cos(alpha + beta) - cos(alpha - beta) = -2 sin alpha sin beta $
    1つ目の公式で $alpha = (n - 1 \/ 2) theta$、$beta = theta$ とすると、$x_(n + 1) + x_(n - 1) = 2 cos theta dot x_n$ なので
    $ x_(n + 1) - 2 x_n + x_(n - 1) = -2 (1 - cos theta) x_n = -4 sin^2 theta / 2 dot x_n $
    です。どの $n$ でも $x_n$ の同じ数倍なので、$m omega^2 = 4 k sin^2(theta \/ 2)$ とすれば、運動方程式を満たします。

    残るのは、仮のおもりの条件です。左端は、$x_0 = cos(-theta \/ 2) = cos(theta \/ 2) = x_1$ で、どんな $theta$ でも成り立ちます。右端は、2つ目の公式で $alpha = N theta$、$beta = theta \/ 2$ として
    $ x_(N + 1) - x_N = cos(N + 1 / 2) theta - cos(N - 1 / 2) theta = -2 sin N theta sin theta / 2 $
    です。これが0になるのは $sin N theta = 0$ か $sin (theta \/ 2) = 0$ のときです。$0 <= theta < pi$ では、$theta = 0$ も含めて
    $ theta_j = (j pi) / N quad (j = 0, 1, dots, N - 1) $
    の $N$ 個です。角振動数はすべて違うので、おもりの数と同じ $N$ 個の基準振動が、これで全部そろいました。
    #kotae[$theta_j = j pi \/ N$（$j = 0, 1, dots, N - 1$）で、$omega_j = 2 sqrt(k \/ m) sin (j pi \/ (2 N))$。]

    #strong[(2)]　$N = 4$ では $theta_j = 0 degree$、$45 degree$、$90 degree$、$135 degree$ です。$m omega^2 \/ k = 4 sin^2(theta \/ 2) = 2 - 2 cos theta$ に入れると、順に
    $ 0, quad 2 - sqrt(2), quad 2, quad 2 + sqrt(2) $
    です。0を除いた3つは、両端を壁に固定した3つのおもりの列の値と、ぴったり同じです。
    #kotae[$0$、$2 - sqrt(2)$、$2$、$2 + sqrt(2)$。0を除くと、両端を固定した3つのおもりの列と同じ。]

    #strong[(3)]　(1) で、仮のおもりも含めれば、$n = 1, dots, N$ のどのおもりも同じ形の式に従うことがわかりました。おもりが受ける力を、伸びで書き直します。右のばねの伸びが $y_n = x_(n + 1) - x_n$、左のばねの伸びが $y_(n - 1) = x_n - x_(n - 1)$ なので
    $ m x''_n = k (y_n - y_(n - 1)) quad (n = 1, dots, N) $
    です。おもり $n + 1$ の式から、おもり $n$ の式を引くと、左辺は $m (x''_(n + 1) - x''_n) = m y''_n$ です。右辺を整理して
    $ m y''_n = k (y_(n + 1) - y_n) - k (y_n - y_(n - 1)) = k (y_(n + 1) - 2 y_n + y_(n - 1)) quad (n = 1, dots, N - 1) $
    です。端は、仮のおもりの決め方から $y_0 = x_1 - x_0 = 0$、$y_N = x_(N + 1) - x_N = 0$ です。

    これは、ずれを $y_1$、…、$y_(N - 1)$ とし、両端の $y_0$、$y_N$ を壁として0に固定した、$N - 1$ 個のおもりの列の運動方程式と、一字一句同じです。同じ式なら、基準振動の角振動数も同じです。

    壁につながない列が0でない角振動数で振動しているときは、どれかのばねが必ず伸び縮みしています（どのばねも伸び縮みしなければ、力がはたらかず、振動しません）。そのため、伸びの列も、同じ角振動数で振動します。0でない角振動数は (1) から $N - 1$ 個あり、伸びの列の基準振動の数も $N - 1$ 個です。したがって、壁につながない $N$ 個の列の0でない角振動数は、両端を固定した $N - 1$ 個の列の角振動数と、いつも一致します。
    #kotae[$m y''_n = k (y_(n + 1) - 2 y_n + y_(n - 1))$、$y_0 = y_N = 0$。\ 両端を固定した $N - 1$ 個のおもりの列と、同じ式と端の条件になる。]

    #strong[(4)]　$omega = 0$（$theta = 0$）の形は、すべての $x_n$ が1、つまり、全員がそろって同じだけずれた形です。列の全体が、形を変えずに止まっているか、一定の速さで動いていくだけです。このとき、どのばねも伸びないので、$y_n$ はすべて0です。伸びだけを見ている列では、「何も起きていない」のと同じで、振動としては現れません。

    0でない $theta$ では、2つ目の公式で $alpha = n theta$、$beta = theta \/ 2$ として
    $ y_n = cos(n + 1 / 2) theta - cos(n - 1 / 2) theta = -2 sin theta / 2 dot sin n theta $
    です。$-2 sin(theta \/ 2)$ は $n$ によらない数なので、形は $sin n theta$ に比例します。$theta_j = j pi \/ N$（$j = 1, dots, N - 1$）では、$n = 0$ と $n = N$ で0になり、両端を固定した $N - 1$ 個の列の基準振動の形そのものです（図2）。
    #kotae[全員がそろって動くと、どのばねも伸びず、$y_n$ がすべて0になるから。\ $y_n = -2 sin(theta \/ 2) sin n theta$ で、$sin n theta$ に比例する。]

    #zu([2], fig-twin, [$N = 4$、$theta = 45 degree$ の基準振動。上：おもりのずれ $x_n$（白い丸は仮のおもり）。下：同じ動きの、ばねの伸び $y_n$。となりのおもりの真ん中に描いた。伸びは両端で0になり、壁に固定した3つのおもりの列の、いちばんゆっくりした基準振動の形になる。])
  ]
  #verify(
    unit: [$y_n$ は $x_n$ の差なので長さ（m）で、$m y''_n$ も $k y_n$ も N です。$m omega^2 \/ k$ は kg·(1/s²) ÷（N/m）で、単位がありません。],
    limit: [$N$ を大きくすると、0でないいちばん小さい角振動数 $2 sqrt(k \/ m) sin(pi \/ (2 N))$ は0に近づきます。長い列ほど、ゆっくりしたゆれが起こります。両端を固定した長い列でも同じで、端の違いは目立たなくなります。],
    number: [$N = 2$ では $theta = 0$ と $90 degree$ で、$m omega^2 \/ k$ は0と2です。ばね1本でつながれた2つの同じおもりは、換算質量 $m \/ 2$ から $omega^2 = 2 k \/ m$ なので、合っています。伸びの列は、2本のばねにはさまれた1つのおもりで、やはり $2 k \/ m$ です。],
  )
  #colbreak()
  #pitfall[
    #slip([端が自由なのだから、$x_0 = 0$、$x_(N + 1) = 0$ とする], [$x_0 = 0$ は「動かない壁につないだ」という条件です。端のおもりが、ないはずのばねで $-k x_1$ の力を受けてしまいます。], [$N = 2$ で確かめると、$m omega^2 \/ k$ が1と3になり、0が出てきません。壁につながない列なら、全体がそろって動く $omega = 0$ が必ずあるはずです。])
    #slip([$j = 0$ を「動かない形だから」と捨て、基準振動が $N - 1$ 個だと答える], [$theta = 0$ の形は $x_n = 1$ で、零ベクトルではありません。全体がそろって動く、りっぱな動きです。], [おもりの数と基準振動の数を比べます。$N$ 個のおもりのどんな始まり方も表すには、形が $N$ 個要ります。])
  ]
  #further[
    管の中の空気や弦の振動でも、「ずれ」と「伸び縮み」のどちらを見るかで、端の条件が入れかわります。ずれが自由な端では伸び縮みが0になり、ずれが止まった端では伸び縮みがいちばん大きくなります（第11巻第5節「定在波と境界条件」）。
  ]
]
