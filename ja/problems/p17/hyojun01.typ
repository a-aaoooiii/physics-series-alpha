#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の「線電荷の電場」（例題・確認問題3.1・3.2）は、線が1点につくる電場を求める。ここは線と線のあいだの力。次元解析で「間隔によらない」と先に言い当て、積分で数の係数を決め、角を変え、間隔によらない理由を力の分布から説明する。

// 図1：直角に渡した2本の糸（斜め上から見る）。x が右、y が奥、z が上
#let fig-cross = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let P(x, y, z) = (x + 0.62 * y, 0.4 * y + z)
  let d = 1.35
  // 糸 A（x 軸の向き）
  line(P(-2.4, 0, 0), P(2.4, 0, 0), stroke: (paint: c.red, thickness: 2pt))
  line(P(-3.0, 0, 0), P(-2.4, 0, 0), stroke: (paint: c.red, thickness: 1.4pt, dash: "dotted"))
  line(P(2.4, 0, 0), P(3.0, 0, 0), stroke: (paint: c.red, thickness: 1.4pt, dash: "dotted"))
  // 糸 B（y 軸の向き、高さ d）
  line(P(0, -2.0, d), P(0, 2.0, d), stroke: (paint: c.blue, thickness: 2pt))
  line(P(0, -2.6, d), P(0, -2.0, d), stroke: (paint: c.blue, thickness: 1.4pt, dash: "dotted"))
  line(P(0, 2.0, d), P(0, 2.6, d), stroke: (paint: c.blue, thickness: 1.4pt, dash: "dotted"))
  // 間隔
  line(P(0, 0, 0.08), P(0, 0, d - 0.08), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.1, 0.6), anchor: "west", lab[$d$])
  content((3.12, 0), anchor: "west", lab(fill: c.red)[糸 A（$lambda_1$）])
  content((1.75, 2.35), anchor: "west", lab(fill: c.blue)[糸 B（$lambda_2$）])
})

#problem([1], level: "hyojun", title: [十字に渡した2本の糸], fuda: "17-3, 2-8", time: [30分], types: ([説明],))[
  真空の中に、無限に長いまっすぐな2本の糸 A、B があります（図1）。糸の太さは無視できます。A には線電荷密度 $lambda_1$、B には $lambda_2$ の電荷が、どちらも一様に固定されています（$lambda_1 > 0$、$lambda_2 > 0$）。2本の糸はたがいに直角の向きに渡してあり、いちばん近いところの間隔は $d$ です。

  1本の無限に長い糸（線電荷密度 $lambda$）から距離 $s$ の点の電場は、糸に垂直で、糸から遠ざかる向きに、大きさ $lambda \/ (2 pi epsilon_0 s)$ です。このことは使ってかまいません。

  #zu([1], fig-cross, [直角の向きに渡した2本の糸を、斜め上から見た図。いちばん近いところの間隔が $d$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　B が A から受ける力の大きさ $F$ は、$lambda_1$、$lambda_2$、$epsilon_0$、$d$ だけで決まるはずです。積分をせずに、次元解析を使って、$F = C lambda_1 lambda_2 \/ epsilon_0$（$C$ は次元をもたない数）となり、$F$ が $d$ によらないことを示しなさい。],
    [(2)　B を小さな部分に分けて力を足し合わせ、$C$ の値を求めなさい。力の向きも答えなさい。],
    [(3)　間隔 $d$ はそのままで、2本の糸の向きのなす角を $theta$（$0 < theta <= 90 degree$）に変えると、力の大きさはいくらになりますか。また、$theta$ を0に近づけると力が限りなく大きくなる理由を、平行な2本の糸の「長さあたりの力」と比べて説明しなさい。],
    [(4)　直角に渡した糸にもどします。$d$ を小さくすると、B のまん中のあたりの電場は強くなります。それなのに、力の合計が変わらないのはなぜですか。力の半分を受けているのが、B のどの範囲かを調べて説明しなさい。],
    [(5)　$lambda_1 = lambda_2 = 1.0 times 10^(-6)$~C/m、$epsilon_0 = 8.85 times 10^(-12) space "C"^2"/(N" dot "m"^2")"$ のとき、力の大きさを求めなさい。また、B の長さが、A にいちばん近い点から両側へ $20 d$ ずつしかないとすると、力はその何%になりますか。$tan alpha = 20$ となる角は $alpha = 1.52$（rad）です。],
  )
]
