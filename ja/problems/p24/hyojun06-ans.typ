#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左は強度（0〜1）、右は縦を 10 倍以上にのばした 0〜0.06。横軸 s = a sinθ/λ。
// 口：(cos πs/(1 − 4s²))²（青の実線）、一様なすき間：(sin πs/(πs))²（橙の破線）
#let fig-lobe = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.62
  let Fc(s) = if calc.abs(s - 0.5) < 1e-4 { calc.pi / 4 } else { calc.cos(calc.pi * s) / (1 - 4 * s * s) }
  let Fu(s) = if s < 1e-4 { 1 } else { calc.sin(calc.pi * s) / (calc.pi * s) }
  let panel(ox, top, sy, yts, title) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    line((ox - 0.1, 0), (ox + 3 * sx + 0.25, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.1), (ox, 3.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    for k in (0, 0.5, 1, 1.5, 2, 2.5, 3) {
      line((ox + k * sx, -0.05), (ox + k * sx, 0.05), stroke: st)
      content((ox + k * sx, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
    }
    for y in yts {
      line((ox - 0.05, y * sy), (ox + 0.05, y * sy), stroke: st)
      content((ox - 0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
    }
    // top をこえるところは描かない（曲線を区切って描く）
    for (F, stl) in ((Fu, (paint: c.orange, thickness: 1.1pt, dash: "dashed")), (Fc, (paint: c.blue, thickness: 1.2pt))) {
      let s0 = 0
      if top < 1 {
        for i in range(301) { let s = i / 200; if calc.pow(F(s), 2) > top { s0 = s } }
      }
      curve(s => (ox + s * sx, calc.min(top, calc.pow(F(s), 2)) * sy), s0, 3, n: 240, stroke: stl)
    }
    content((ox + 1.5 * sx, -0.55), anchor: "north", lab(size: 8pt, fill: c.sub)[$a sin theta \/ lambda$])
    content((ox + 1.5 * sx, 3.2), anchor: "south", lab(size: 8.5pt, title))
  }
  panel(0, 1, 2.8, (0.5, 1), [(a)　強度])
  panel(6.5, 0.06, 2.8 / 0.06, (0.02, 0.04, 0.06), [(b)　縦をのばしたもの])
  // 凡例（線の見本と名前）
  for (y, col, dsh, t) in ((2.35, c.blue, "solid", [ラッパの口]), (1.95, c.orange, "dashed", [一様なすき間])) {
    line((1.22 * sx, y), (1.22 * sx + 0.55, y), stroke: (paint: col, thickness: 1.2pt, dash: dsh))
    content((1.22 * sx + 0.65, y), anchor: "west", lab(size: 8pt, fill: col, t))
  }
  content((6.5 + 1.72 * sx, 2.2), anchor: "west", lab(size: 8pt, fill: c.orange)[一様なすき間])
  content((6.5 + 1.2 * sx, 2.68), anchor: "west", lab(size: 8pt, fill: c.blue)[ラッパの口])
})

#solution([6], level: "hyojun", title: [ラッパの口から広がる電波], aim: [すき間の形が変わると、遠くの模様がどう変わるかを、フーリエ変換の性質で計算すること。束の広がりと、まわりへのもれを、別々に見分けること。], fuda: "24-5, 24-8, 10-6", back: [第5節のフラウンホーファー回折、第8節の $"TE"_10$ 波の形、第10巻第6節のフーリエ変換の性質])[
  #plan[
    口での電場は、「一様なすき間」に $cos(pi x \/ a)$ をかけた形です。$cos$ を指数関数2つに分けると、指数関数をかけた関数の変換は、波数をずらすだけで求まります。一様なすき間の変換はわかっているので、それを左右にずらして足せば、積分をやり直さずに済みます。あとは、分子の0と分母の0に注意して、模様を読みます。
  ]
  #solve[
    #strong[(1)]　一様なすき間の変換を $F(k_x) = 2 sin(k_x a \/ 2) \/ k_x$ と書きます。口での電場は
    $ A(x) = 1 / 2 ee^(ii pi x \/ a) + 1 / 2 ee^(-ii pi x \/ a) quad (abs(x) < a / 2) $
    です。関数に $ee^(ii k_0 x)$ をかけると、変換は $k_x$ の向きに $k_0$ だけずれて、$F(k_x - k_0)$ になります。$ee^(ii k_0 x) ee^(-ii k_x x) = ee^(-ii (k_x - k_0) x)$ だからです。$k_0 = plus.minus pi \/ a$ の2つを足して
    $ tilde(A) = 1 / 2 F(k_x - pi / a) + 1 / 2 F(k_x + pi / a) = sin(u - pi \/ 2) / (k_x - pi \/ a) + sin(u + pi \/ 2) / (k_x + pi \/ a) $
    です。$(k_x minus.plus pi \/ a) a \/ 2 = u minus.plus pi \/ 2$ を使いました。

    $sin(u - pi \/ 2) = -cos u$、$sin(u + pi \/ 2) = cos u$ なので、$cos u$ でくくって通分します。
    $ tilde(A) = cos u (1 / (k_x + pi \/ a) - 1 / (k_x - pi \/ a)) = cos u dot (2 pi \/ a) / ((pi \/ a)^2 - k_x^2) $
    分母と分子に $(a \/ pi)^2$ をかけると、分子は $2 a \/ pi$、分母は $1 - (k_x a \/ pi)^2$ です。$k_x a \/ pi = 2 u \/ pi$ なので、示す式になります。
    $ tilde(A) = (2 a) / pi dot (cos u) / (1 - (2 u \/ pi)^2) $
    #kotae[一様なすき間の変換を $plus.minus pi \/ a$ だけずらして半分ずつ足し、通分すると、示す式になる。]

    #strong[(2)]　$u = pi \/ 2 + epsilon$ とおき、$epsilon$ を0に近づけます。分子は $cos(pi \/ 2 + epsilon) = -sin epsilon approx -epsilon$ です。分母は
    $ 1 - (1 + (2 epsilon) / pi)^2 = -(4 epsilon) / pi - (4 epsilon^2) / pi^2 approx -(4 epsilon) / pi $
    なので、比は $pi \/ 4$ に近づきます。したがって $tilde(A) -> (2 a \/ pi) times (pi \/ 4) = a \/ 2$ です。$theta = 0$ での値 $2 a \/ pi$ の約 0.79 倍もあり、この向きは暗くありません。

    暗くなるのは、分母が0でなく、$cos u = 0$ のときです。$u = pi \/ 2$ を除いた最初の点は $u = 3 pi \/ 2$ で、$u = pi a sin theta \/ lambda$ から
    $ (a sin theta) / lambda = 3 / 2 $
    です。一様なすき間では、$sin u = 0$ の最初の点は $u = pi$、つまり $a sin theta \/ lambda = 1$ です。まん中の明るい帯は、口のほうが 1.5 倍広くなります。
    #kotae[極限は $a \/ 2$ で、暗くない。最初に暗くなるのは $a sin theta \/ lambda = 3 \/ 2$ で、一様なすき間（1）の 1.5 倍。]

    #strong[(3)]　$s = a sin theta \/ lambda$ とおくと $u = pi s$ です。まん中の値で割って2乗すると、強度は、口では $[cos pi s \/ (1 - 4 s^2)]^2$、一様なすき間では $[sin pi s \/ (pi s)]^2$ です。値を入れると、次の表になります。

    #align(center, table(
      columns: 7, stroke: 0.4pt + c.line, inset: (x: 5pt, y: 5pt), align: center + horizon,
      [$s$], [$0$], [$0.5$], [$1$], [$1.5$], [$2$], [$2.5$],
      [ラッパの口], [$1$], [$0.62$], [$1 \/ 9 approx 0.11$], [$0$], [$1 \/ 225 approx 0.0044$], [$0$],
      [一様なすき間], [$1$], [$0.41$], [$0$], [$0.045$], [$0$], [$0.016$],
    ))

    たとえば、口の $s = 2$ では $cos 2 pi = 1$、$1 - 4 times 4 = -15$ なので、振幅は $-1 \/ 15$ です。一様なすき間の $s = 1.5$ では、振幅が $-1 \/ (1.5 pi) = -2 \/ (3 pi)$ で、2乗が約 0.045 です。グラフは図2のとおりです。
    #kotae[表と図2のとおり。まん中の帯は口のほうが広く、その外のもれは口のほうが約10分の1と小さい。]

    #strong[(4)]　$lambda \/ a = 3.0 \/ 30 = 0.10$ です。最初に暗くなる向きは、口で $sin theta = 1.5 times 0.10 = 0.15$ から約 $8.6 degree$、一様なすき間で $sin theta = 0.10$ から約 $5.7 degree$ です。

    この計算は、口の各点からの波の位相が $k_x x$ だけで決まるほど遠いときに使えます。その目安は、距離が $a^2 \/ lambda$ よりずっと大きいことです。
    $ a^2 / lambda = (0.30^2) / 0.030 = 3.0 "m" $
    なので、3 m よりずっと遠く、たとえば 30 m ほど離れて測ります。

    もれの大きさは、口のふちの形で決まります。一様なすき間では、電場がふちで1から0へ急に切れます。急な切れ目を作るには、細かく変わる成分、つまり大きな波数 $k_x$ の成分がたくさん要ります。大きな $k_x$ は大きな角 $theta$ の向きなので、まわりへのもれになります。

    ラッパの口では、電場がふちへ向かってなめらかに0になります。急な切れ目がないので、大きな波数の成分が少なく、もれが減ります。そのかわり、電波が強いのは口の中央に限られ、幅がせまくなったのと同じなので、まん中の帯は広がります。
    #kotae[口は約 $8.6 degree$、一様なすき間は約 $5.7 degree$。3 m よりずっと遠くで測る。ふちに急な切れ目がなく、大きな波数の成分が少ないので、もれが小さい。]
  ]
  #zu([2], fig-lobe, [ラッパの口（青の実線）と一様なすき間（橙の破線）の強度。横軸は $a sin theta \/ lambda$。(b) は、もれを見るために縦をのばしたもの。])
  #verify(
    unit: [$tilde(A)$ は、単位のない $A(x)$ を長さで積分したものなので、m です。答えの $2 a \/ pi$ も長さです。$u$ と $a sin theta \/ lambda$ は、長さの比で、単位をもちません。],
    limit: [$theta = 0$ では $u = 0$ で、$tilde(A) = 2 a \/ pi$ です。これは $cos(pi x \/ a)$ を $-a \/ 2$ から $a \/ 2$ まで積分した、山の面積そのものです。],
    number: [まん中の外でいちばん明るいところ（2番目の山）を細かく計算すると、口では $a sin theta \/ lambda approx 1.89$ で約 0.5%、一様なすき間では約 $1.43$ で約 4.7% です。もれは、約10分の1に減っています。],
  )
  #pitfall[
    #slip([$cos u = 0$ から、最初に暗い向きを $u = pi \/ 2$ とする], [$u = pi \/ 2$ では分母も0なので、極限をとらないと値がわかりません。], [最初に暗い向きが、(4) で約 $2.9 degree$ になります。一様なすき間の $5.7 degree$ より細い束になり、「せまい形ほど広がる」ことと逆です。])
    #slip([もれが減るのだから、まん中の束も細くなると考える], [束の太さを決めるのは、電場の強いところの幅です。もれを決めるのは、ふちの切れ目の急さです。別々のことです。], [最初に暗くなる $a sin theta \/ lambda$ を比べます。口は 1.5、一様なすき間は 1 で、束は口のほうが太くなっています。])
  ]
  #further[
    ふちを弱めてもれを減らすくふうは、明るい星のすぐそばの暗い惑星を探す望遠鏡にも使われています。なお、口を広げない細い導波管（幅が波長と同じくらい）では、電波が大きな角まで広がるので、角が小さいとしたこの計算は使えません。
  ]
]
