#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：θ = 2、n = 4 の点の並びと、単位円、e^(2i)
#let fig-steps = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.35
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.35 * s, 0), (1.45 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.25), (0, 1.75 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.45 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[実軸])
  content((0, 1.75 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[虚軸])
  // 単位円（上半分と少し）
  curve(a => (s * calc.cos(a * 1rad), s * calc.sin(a * 1rad)), 0, 3.14159, n: 90, stroke: (paint: c.blue, thickness: 1.2pt))
  content((-0.97 * s, 0.38 * s), anchor: "south-east", lab(fill: c.blue)[単位円])
  let z = ((1, 0), (1, 0.5), (0.75, 1), (0.25, 1.375), (-0.4375, 1.5))
  let q(k) = (z.at(k).at(0) * s, z.at(k).at(1) * s)
  for k in range(1, 5) { line((0, 0), q(k), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed")) }
  for k in range(4) { arr(q(k), q(k + 1), color: c.orange, w: 1.3pt) }
  // z_1 と z_2 の直角の印
  let u = (0.8944, 0.4472)
  let w = (-0.4472, 0.8944)
  let d = 0.17
  let b = q(1)
  line((b.at(0) - d * u.at(0), b.at(1) - d * u.at(1)), (b.at(0) - d * u.at(0) + d * w.at(0), b.at(1) - d * u.at(1) + d * w.at(1)), (b.at(0) + d * w.at(0), b.at(1) + d * w.at(1)), stroke: (paint: c.ink, thickness: 0.6pt))
  for k in range(5) { circle(q(k), radius: 0.05, fill: c.orange, stroke: none) }
  content((s + 0.06, -0.1), anchor: "north-west", lab[$z_0 = 1$])
  content((q(1).at(0) + 0.1, q(1).at(1)), anchor: "west", lab[$z_1$])
  content((q(2).at(0) + 0.1, q(2).at(1) + 0.04), anchor: "south-west", lab[$z_2$])
  content((q(3).at(0) + 0.08, q(3).at(1) + 0.06), anchor: "south-west", lab[$z_3$])
  content((q(4).at(0) - 0.1, q(4).at(1) + 0.03), anchor: "south-east", lab[$z_4$])
  let e = (-0.4161 * s, 0.9093 * s)
  circle(e, radius: 0.065, fill: c.blue, stroke: none)
  content((e.at(0) - 0.08, e.at(1) + 0.05), anchor: "south-east", lab(fill: c.blue)[$ee^(2 ii)$])
})

#solution([7], level: "hyojun", title: [直角に少しずつ進むと、円になる], aim: [オイラーの公式を、「矢印に直角な小さな1歩」の積み重ねとして見ること。近似のずれが、1歩ごとのずれの次数と歩数で決まることを読むこと。], fuda: "2-1, 2-2, 2-6, 2-7", back: [第2節の自然対数の定義、第3節の $arctan$ の導関数、第6節のかけ算の意味（拡大と回転）、第7節のオイラーの公式])[
  #plan[
    複素数のかけ算は、絶対値のかけ算と偏角の足し算でした。同じ数を $n$ 回かけるので、絶対値は $n$ 乗、偏角は $n$ 倍と、別々に調べられます。

    絶対値の $n$ 乗は、自然対数をとると $n$ 倍になって扱いやすくなります。偏角のほうは $arctan$ の原点の近くの様子で決まります。どちらも、1歩の大きさ $h = theta \/ n$ の何次からずれるかに注目します。
  ]
  #solve[
    #strong[(1)]　$ii$ をかけることは、反時計回りに $90 degree$ 回すことです。だから、$z_k$ の矢印に直角に左へ、長さが $theta \/ n$ 倍の1歩は、$ii (theta \/ n) z_k$ と書けます。これをいまの点に足します。
    $ z_(k + 1) = z_k + ii theta / n z_k = (1 + ii theta / n) z_k $

    $theta = 2$、$n = 4$ では、毎回 $1 + 0.5 ii$ をかけます。
    - $z_1 = 1 + 0.5 ii$
    - $z_2 = (1 + 0.5 ii)^2 = 1 + ii - 0.25 = 0.75 + ii$
    - $z_3 = (0.75 + ii)(1 + 0.5 ii) = 0.25 + 1.375 ii$
    - $z_4 = (0.25 + 1.375 ii)(1 + 0.5 ii) = -0.4375 + 1.5 ii$

    1回に、絶対値は $|1 + 0.5 ii| = sqrt(1.25)$ 倍になり、偏角は $arctan 0.5$ だけ増えます。4回では、絶対値が $1.25^2 = 1.5625$、偏角が $4 times 0.4636 approx 1.85$ です。

    いっぽう、$ee^(2 ii) approx -0.416 + 0.909 ii$ は、絶対値が1、偏角が2です。4歩では、点は外へ大きくふくらみ、角は少し足りません（図1）。
    #kotae[$z_4 = -0.4375 + 1.5 ii$ で、絶対値は約 1.56、偏角は約 1.85。図は図1。\ $ee^(2 ii)$（絶対値1、偏角2）より外にあり、角は少し足りない。]

    #zu([1], fig-steps, [$theta = 2$、$n = 4$ の1歩ずつの動き（橙）。どの1歩も、それまでの矢印（破線）に直角なので、原点からの距離が少しずつ増え、単位円（青）の外へ出ていく。])

    #strong[(2)]　$x >= 0$ のとき、$ln (1 + x)$ は、$1 \/ t$ のグラフの下の、$t = 1$ から $1 + x$ までの面積です。この範囲で $0 < 1 \/ t <= 1$ なので、面積は0以上で、高さ1、幅 $x$ の長方形の面積 $x$ 以下です。だから $0 <= ln (1 + x) <= x$ です。

    $z_n = (1 + ii theta \/ n)^n$ の絶対値を調べます。$|1 + ii theta \/ n| = sqrt(1 + theta^2 \/ n^2)$ の $n$ 乗なので、自然対数をとると
    $ ln |z_n| = n / 2 ln (1 + theta^2 / n^2) $
    となります。いま示した不等式を、$x = theta^2 \/ n^2$ として使います。
    $ 0 <= ln |z_n| <= n / 2 dot theta^2 / n^2 = theta^2 / (2 n) $
    $n$ を限りなく大きくすると右端は0に近づくので、$ln |z_n|$ は0に、$|z_n|$ は $ee^0 = 1$ に近づきます。

    次に偏角です。1回に回る角は $arctan (theta \/ n)$ で、$90 degree$ より小さい正の角です。これを $n$ 回足したものが $z_n$ の偏角です。$h = theta \/ n$ とおくと
    $ n arctan theta / n = theta dot (arctan h) / h $
    と書けます。$arctan 0 = 0$ なので、$(arctan h) \/ h$ は、$h -> 0$ で $arctan$ の原点での微分 $1 \/ (1 + 0^2) = 1$ に近づきます。したがって、偏角は $theta$ に近づきます。

    絶対値が1、偏角が $theta$ の点は $ee^(ii theta)$ なので、$(1 + ii theta \/ n)^n -> ee^(ii theta)$ です。
    #kotae[$0 <= ln |z_n| <= theta^2 \/ (2 n)$ から、$|z_n|$ は1に近づく。\ $arctan$ の原点での傾きが1なので、偏角は $theta$ に近づき、$(1 + ii theta \/ n)^n -> ee^(ii theta)$。]

    #strong[(3)]　$n$ が大きいとき、$ln (1 + x) approx x$ から $ln |z_n| approx theta^2 \/ (2 n)$ です。$theta = 2 pi$、$n = 100$ では
    $ theta^2 / (2 n) = (4 pi^2) / 200 approx 39.48 / 200 approx 0.197 $
    なので、距離は $ee^(0.197)$ です。3次まで展開すると、$1 + 0.197 + 0.0194 + 0.0013 approx 1.22$ です。1周したのに、もとの点には戻らず、約 22% も外へふくらんでいます。

    ずれが小さいときは $|z_n| approx 1 + theta^2 \/ (2 n)$ です。これを 1.01 にするには
    $ n = theta^2 / (2 times 0.01) approx 39.48 / 0.02 = 1974 $
    つまり、およそ2000回に分ける必要があります。

    偏角のずれには、$arctan h$ の展開が要ります。$arctan$ の導関数は $1 \/ (1 + s^2) approx 1 - s^2$ なので、0から $h$ まで積分して $arctan h approx h - h^3 \/ 3$ です。$h = theta \/ n$ を $n$ 倍します。
    $ theta - n arctan theta / n approx theta - n (theta / n - theta^3 / (3 n^3)) = theta^3 / (3 n^2) $
    $n = 100$ では $(2 pi)^3 \/ 30000 approx 0.0083$ で、約 $0.5 degree$ しか足りません。

    違いの理由を、1歩ごとに見ます。1歩で、矢印の長さは $sqrt(1 + h^2) approx 1 + h^2 \/ 2$ 倍になります。直角に進むので $h$ の1次の変化はなく、ずれは2次です。いっぽう、回る角 $arctan h$ は、1次の $h$ が正しい角で、2次の項はなく、ずれは3次です。

    これが $n$ 歩ぶん積もります。
    $ "距離" : quad n times h^2 / 2 = theta^2 / (2 n), quad quad "偏角" : quad n times h^3 / 3 = theta^3 / (3 n^2) $
    偏角のほうが、1歩のずれの次数が1つ高いので、$1 \/ n$ がもう1つ多くかかり、速く小さくなります。
    #kotae[約 1.22。1% にするには、およそ2000回。\ 1歩のずれが、距離は $theta \/ n$ の2次、偏角は3次だから。]
  ]
  #verify(
    limit: [$theta -> 0$ では、$ln |z_n| <= theta^2 \/ (2 n)$ も偏角のずれ $theta^3 \/ (3 n^2)$ も0に近づきます。ごく短く進むだけなら、少ない歩数でも円からほとんど外れません。],
    number: [$z_4$ の絶対値の2乗を、成分から計算すると、$0.4375^2 + 1.5^2 approx 2.441$ です。(1) の $1.5625$ の2乗も約 2.441 で、一致します。],
    other: [$z_n = (1 + ii theta \/ n)^n$ を二項定理で展開すると、$1 + ii theta + dots.c$ と始まり、3つ目の項は $(1 - 1 \/ n) (ii theta)^2 \/ 2$ です。$n -> infinity$ で $(ii theta)^2 \/ 2!$ に近づき、$ee^(ii theta)$ の級数の項と一致します。],
  )
  #pitfall[
    - (1) で、直角に進むから矢印の長さは変わらないと考える誤りです。$|z_4| = 1$ となってしまいます。直角三角形の斜辺は、どちらの辺よりも長いので、1歩ごとに $sqrt(1.25) approx 1.12$ 倍になります。
    - (1) で、いつも同じ1歩 $0.5 ii$ を足す誤りです。$z_4 = 1 + 2 ii$ となり、点はまっすぐ上へ進むだけで、回りません。進む向きと長さは、いまの矢印に合わせて毎回変わります。
    - (1) の偏角を $arctan (1.5 \/ (-0.4375)) approx -1.29$ とする誤りです。$z_4$ は実部が負で虚部が正なので、偏角は $pi \/ 2$ と $pi$ のあいだにあるはずです。$pi$ を足すと約 1.85 で、4回ぶんの足し算と一致します。
  ]
  #further[
    計算機で物体の動きを追うときも、短い時間ごとに「いまの速度の向きへまっすぐ進む」ことをくり返します。円を回る動きをこの方法で追うと、(3) と同じように、少しずつ外へふくらみます。$(1 + lambda t \/ n)^n -> ee^(lambda t)$ という見方は、数を行列にかえても成り立ち、第9巻第6節「連立微分方程式と行列」の行列の指数関数につながります。
  ]
]
