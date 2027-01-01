#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第6節のステップ4 は値が0の平面が1枚、第18巻 確認問題5.1 は接地した直角の導体。ここは断熱の壁（傾きが0）で像の符号が変わる場合を加え、3つの組み合わせで遠くの温度の減り方を比べ、熱がどこへ行ったかで説明する。

// 図1：床 z = 0 と壁 x = 0 にはさまれた四半分の空間と、熱源（y = 0 の断面）
#let fig-corner = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 5.6
  let H = 2.6
  rect((0, 0), (W, H), fill: c.gray-l, stroke: none)
  line((0, 0), (0, H), stroke: 1.8pt + c.orange)
  line((0, 0), (W, 0), stroke: 1.8pt + c.blue)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, H), (0, H + 0.35), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((W, 0), (W + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, H + 0.4), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  content((W + 0.42, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((-0.12, 1.5), anchor: "east", lab(size: 8pt, fill: c.orange)[壁 $x = 0$])
  content((3.2, -0.12), anchor: "north", lab(size: 8pt, fill: c.blue)[床 $z = 0$])
  let (a, b) = (1.5, 1.1)
  line((a, 0), (a, b), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((0, b), (a, b), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((a, b), radius: 0.08, fill: c.red, stroke: none)
  content((a + 0.14, b + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.red)[熱源 $Q$（点 $(a, 0, b)$）])
  content((a / 2, b + 0.05), anchor: "south", lab(size: 8.5pt)[$a$])
  content((a + 0.08, b / 2), anchor: "west", lab(size: 8.5pt)[$b$])
  content((3.9, 0.45), lab(size: 8pt, fill: c.sub)[物質（熱伝導率 $kappa$）])
})

#problem([7], level: "hyojun", title: [壁の性質が、像の符号と遠くの減り方を決める], display: [壁の性質が、\ 像の符号と遠くの減り方を決める], fuda: "27-6, 18-7", time: [35分], types: ([作図], [説明]))[
  $x > 0$、$z > 0$ の四半分の空間を、熱伝導率 $kappa$ の一様な物質が満たしています（図1。$y$ の向きには限りなく広がっています）。点 $(a, 0, b)$ の小さな熱源から、1秒あたり $Q$ の熱が出つづけています。遠くの温度は 0 ℃ です。時刻によらなくなった温度を $u$（℃）とすると、物質の中で
  $ kappa nabla^2 u = -Q thin delta^3 (bold(r) - bold(r)'), quad bold(r)' = (a, 0, b) $
  が成り立ちます。境界のない空間なら、解は $Q \/ (4 pi kappa abs(bold(r) - bold(r)'))$ です。床 $z = 0$ と壁 $x = 0$ は、それぞれ「0 ℃ に保つ」か「断熱（面を通る熱が0）」のどちらかです。

  #zu([1], fig-corner, [床と壁にはさまれた物質の中の熱源（$y = 0$ の断面）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　床が 0 ℃、壁が断熱のとき、像をどこに、どの符号で置けばよいですか。床と壁の条件がどちらも満たされることを確かめなさい。また、$y = 0$ の断面の中で、熱の流れる線のおおよその形を描きなさい。],
    [(2)　原点からの距離 $r$ が $a$、$b$ よりずっと大きい点 $(x, y, z)$ での $u$ を、次の3つの場合について、0でない最初の項だけで求めなさい。
    #grid(columns: (1fr,), row-gutter: 5pt,
      [• 壁も床も断熱], [• 壁は断熱、床は 0 ℃], [• 壁も床も 0 ℃])
    $abs(bold(d))$ が $r$ よりずっと小さいとき、次の展開を使ってかまいません。
    $ 1 / abs(bold(r) - bold(d)) approx 1 / r + (bold(d) dot bold(r)) / r^3 + (3 (bold(d) dot bold(r))^2 - abs(bold(d))^2 r^2) / (2 r^5) $],
    [(3)　原点を中心とする、半径 $r$（$a$、$b$ よりずっと大きい）の球面のうち、物質の中にある四半分を通って外へ出る熱は、1秒あたりいくらですか。(2) のはじめの2つの場合について求め、$Q$ と比べなさい。0 ℃ の面が増えるほど、遠くの温度が速く小さくなる理由を説明しなさい。],
  )
]
