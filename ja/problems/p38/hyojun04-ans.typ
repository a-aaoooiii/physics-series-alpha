#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：σ と σ_t の両対数グラフ。σ* = √(λD/4π) を単位として σ_t/σ* = √(x² + 1/x²)。最小は x = 1 で √2
#let fig-loglog = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.75
  let lg(x) = calc.log(x, base: 10)
  let x0 = -1.25
  let x1 = 1.25
  let y0 = -0.35
  let y1 = 1.3
  // 目盛り線
  for d in (-1, 0, 1) {
    line((d * u, y0 * u), (d * u, y1 * u), stroke: 0.4pt + c.line)
    content((d * u, y0 * u - 0.1), anchor: "north", lab(size: 8pt)[#if d == -1 [$0.1 sigma_*$] else if d == 0 [$sigma_*$] else [$10 sigma_*$]])
  }
  for d in (0, 1) {
    line((x0 * u, d * u), (x1 * u, d * u), stroke: 0.4pt + c.line)
    content((x0 * u - 0.1, d * u), anchor: "east", lab(size: 8pt)[#if d == 0 [$sigma_*$] else [$10 sigma_*$]])
  }
  line((x0 * u, y0 * u), (x1 * u + 0.25, y0 * u), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((x0 * u, y0 * u), (x0 * u, y1 * u + 0.25), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 * u + 0.32, y0 * u), anchor: "west", lab(size: 8pt)[穴での幅 $sigma$])
  content((x0 * u, y1 * u + 0.3), anchor: "south", lab(size: 8pt)[スクリーンでの幅 $sigma_t$])
  // 漸近線
  line((-0.33 * u, -0.33 * u), (1.2 * u, 1.2 * u), stroke: (paint: c.green, thickness: 1.0pt, dash: "dashed"))
  line((0.33 * u, -0.33 * u), (-1.2 * u, 1.2 * u), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  // 曲線
  line(..range(0, 121).map(i => { let l = -1.2 + 2.4 * i / 120; let x = calc.pow(10, l); (l * u, lg(calc.sqrt(x * x + 1 / (x * x))) * u) }), stroke: 1.5pt + c.blue)
  circle((0, lg(calc.sqrt(2)) * u), radius: 0.07, fill: c.ink, stroke: none)
  content((0, lg(calc.sqrt(2)) * u + 0.68), anchor: "south", lab(size: 8pt)[最小 $sqrt(2) sigma_*$])
  line((0, lg(calc.sqrt(2)) * u + 0.66), (0, lg(calc.sqrt(2)) * u + 0.1), stroke: 0.5pt + c.ink)
  content((1.25 * u, 1.15 * u), anchor: "west", lab(size: 8pt, fill: c.green)[$sigma_t = sigma$])
  content((-1.02 * u, 1.22 * u), anchor: "west", lab(size: 8pt, fill: c.orange)[$sigma_t = lambda D \/ (4 pi sigma)$])
})

#solution([4], level: "hyojun", title: [いちばん細く届ける], aim: [波束の広がりの式から、いちばん小さくなる条件を見つけること。結果を波長で書きなおし、粒子の種類によらない形にすること。], fuda: "38-3, 38-10, 24-5", back: [第3節のド・ブロイの関係、第10節の波束の広がり、第24巻第5節の回折])[
  #plan[
    穴が大きいと、点ははじめから大きいままです。穴が小さいと、飛ぶあいだに大きく広がります。どちらでもない、ちょうどよい幅があるはずです。$sigma_t^2$ を $sigma^2$ の式に直すと、$sigma^2$ に比例する項と、反比例する項の和になります。

    飛ぶ時間は $t = D \/ v$ です。$ℏ \/ (m v)$ が波長と結びつくので、$m$ と $v$ は波長にまとまります。
  ]
  #solve[
    #strong[(1)]　$sigma_t$ を2乗して、$t_0 = 2 m sigma^2 \/ ℏ$ を入れます。
    $ sigma_t^2 = sigma^2 + sigma^2 ((ℏ t) / (2 m sigma^2))^2 = sigma^2 + ((ℏ t) / (2 m))^2 1 / sigma^2 $
    1つ目の項は $sigma$ とともに増え、2つ目の項は減ります。2つの正の数 $a$、$b$ の和は $a + b = (sqrt(a) - sqrt(b))^2 + 2 sqrt(a b)$ と書けて、ここでは積 $a b$ が $(ℏ t \/ (2 m))^2$ と一定です。だから、和がいちばん小さくなるのは、2つの項が等しいときです。
    $ sigma^2 = ((ℏ t) / (2 m))^2 1 / sigma^2 quad "より" quad sigma^2 = (ℏ t) / (2 m) $
    このとき2つの項は等しいので、$sigma_t^2 = 2 sigma^2 = ℏ t \/ m$ です。$sigma_t$ は $sigma$ の $sqrt(2)$ 倍になります。
    #kotae[$sigma = sqrt(ℏ t \/ (2 m))$ のとき、$sigma_t = sqrt(ℏ t \/ m)$。穴を出たときの幅の $sqrt(2)$ 倍。]

    #strong[(2)]　$t = D \/ v$ です。また、$m v = h \/ lambda = 2 pi ℏ \/ lambda$ なので $ℏ \/ (m v) = lambda \/ (2 pi)$ です。
    $ (ℏ t) / (2 m) = (ℏ D) / (2 m v) = (lambda D) / (4 pi) $
    これを (1) の式に入れると
    $ sigma_t = sqrt(sigma^2 + ((lambda D) / (4 pi sigma))^2) $
    で、いちばん小さい値は $sqrt(2 times lambda D \/ (4 pi)) = sqrt(lambda D \/ (2 pi))$ です。質量も速さも、波長を通してだけ入ります。同じ波長なら、電子でも中性子でも、いちばん小さい点の大きさは同じなのです。

    グラフを描くために、両端のようすを調べます。$sigma$ が大きいと、2つ目の項が小さくなり、$sigma_t approx sigma$ です。両対数のグラフでは、傾き $1$ の直線になります。$sigma$ が小さいと、1つ目の項が小さくなり、$sigma_t approx lambda D \/ (4 pi sigma)$ です。反比例なので、傾き $-1$ の直線です。2つの直線は $sigma_* = sqrt(lambda D \/ (4 pi))$ で交わり、曲線はそこで交点の $sqrt(2)$ 倍の高さを通ります（図1）。
    #zu([1], fig-loglog, [穴での幅と、スクリーンでの幅（青。両対数目盛り）。$sigma_* = sqrt(lambda D \/ (4 pi))$。広い穴では $sigma_t approx sigma$（緑）、せまい穴では $sigma$ に反比例する（橙）。])
    #kotae[$sigma_t = sqrt(sigma^2 + (lambda D \/ (4 pi sigma))^2)$、いちばん小さい値は $sqrt(lambda D \/ (2 pi))$。グラフは図1。]

    #strong[(3)]　$sqrt(lambda D \/ (2 pi))$ に入れます。
    $ "(ア)" quad &sqrt((0.12 times 10^(-9) times 1.0) / (2 pi)) approx sqrt(19.1 times 10^(-12)) "m" approx 4.4 times 10^(-6) "m" \
      "(イ)" quad &sqrt((2.5 times 10^(-12) times 1.0) / (2 pi)) approx sqrt(0.398 times 10^(-12)) "m" approx 6.3 times 10^(-7) "m" \
      "(ウ)" quad &sqrt((600 times 10^(-9) times 0.10) / (2 pi)) approx sqrt(0.955 times 10^(-8)) "m" approx 0.98 times 10^(-4) "m" $
    電子でも、小さな穴だけでは 4 μm ほどの点までしか作れません。小さな穴のカメラの写真が少しぼけるのは、作りが悪いからではなく、波の性質のためです。
    #kotae[(ア) 約 4.4 μm、(イ) 約 0.63 μm、(ウ) 約 0.1 mm。]

    #strong[(4)]　穴を出たときの波動関数は、標準偏差 $sigma$ のガウス型です。これを波数で分けると、$k$ の標準偏差は $1 \/ (2 sigma)$ なので、$x$ の向きの運動量の標準偏差は $ℏ \/ (2 sigma)$ です。穴をせまくするほど、横向きの運動量は広く分かれます。

    穴を出たあとは力がはたらかないので、運動量の分布は変わりません。横向きの速さは標準偏差 $ℏ \/ (2 m sigma)$ でばらついたままで、時間 $t$ のあとの位置は $ℏ t \/ (2 m sigma)$ くらい散らばります。これが、(1) の2つ目の項の平方根です。穴をせまくして得をした分より、この散らばりのほうが大きくなると、点はかえって大きくなります。
    #kotae[$x$ の範囲をせまく決めると、$x$ の向きの運動量の分布が $ℏ \/ (2 sigma)$ に広がり、飛ぶあいだに横へ散らばるから。]
  ]
  #verify(
    unit: [$lambda D$ は m² なので、$sqrt(lambda D \/ (2 pi))$ は m です。(1) の $ℏ t \/ m$ も、J·s·s/kg = m² です。],
    limit: [$lambda -> 0$ では $sigma_t = sigma$ で、穴の形がそのまま写ります。粒子がまっすぐ飛ぶとみたときの結果です。$D -> 0$ でも、同じように広がりません。],
    number: [(ウ) で、穴の幅を、いちばんよい $sigma = 0.069$~mm の半分にすると、$sigma_t approx 0.14$~mm に増えます。2倍にしても約 0.14 mm です。図1の曲線は $sigma = sigma_*$ の左右で対称なので、半分でも2倍でも同じ値になります。],
  )
  #pitfall[
    #slip([$sigma$ が小さいほど点も小さいと考える], [穴を出た瞬間の幅だけを見ています。飛ぶあいだの広がりは、$sigma$ に反比例して大きくなります。], [(2) の式で $sigma -> 0$ とすると、$sigma_t$ は限りなく大きくなります。])
    #slip([「軽い粒子ほど点が大きくなる」と、いつでも言えるとする], [$sqrt(ℏ t \/ m)$ は、同じ時間 $t$ で比べた式です。同じ距離 $D$ で比べると、質量と速さは $lambda$ にまとまります。], [同じ波長の電子と中性子を比べます。電子は約 1840 分の1の質量で、約 1840 倍速いので、$t \/ m$ は同じになります。])
    #slip([波動関数を $ee^(-x^2 \/ (2 sigma^2))$ と思いこみ、広がりの式を $t_0 = m sigma^2 \/ ℏ$ として使う], [この問題の $sigma$ は、確率密度の標準偏差です。波動関数は $ee^(-x^2 \/ (4 sigma^2))$ です。], [最小の値が $sqrt(2 ℏ t \/ m)$ と $sqrt(2)$ 倍になります。運動量の標準偏差 $ℏ \/ (2 sigma)$ から広がりを出しなおすと、合わないことに気づけます。])
  ]
  #further[
    穴の代わりにレンズを使うと、はじめの波動関数の位相が場所で変わり、波束を1度すぼめられます。そのときは、同じ距離でも、もっと小さな点が作れます。位置をせまく決めると運動量の分布が広がるという関係は、第39巻第8節「不確定性関係」でまとめます。
  ]
]
