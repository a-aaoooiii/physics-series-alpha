#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 積み重なる席の模型。右 θ(y)（c = 1 と 100）と、1層だけの式 100y/(1 + 100y)（点線）
#let th(y, k) = k * y / ((1 - y) * (1 - y + k * y))
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：席
  let w = 0.5
  rect((0, -0.28), (6 * w, 0), fill: c.gray-l, stroke: 0.6pt + c.sub)
  let hs = (1, 0, 2, 1, 4, 1)
  for (i, k) in hs.enumerate() {
    line((i * w, 0), (i * w, 0.1), stroke: 0.5pt + c.sub)
    for j in range(k) {
      circle(((i + 0.5) * w, 0.22 + 0.42 * j), radius: 0.19, fill: if j == 0 { c.blue } else { c.orange-l }, stroke: 0.6pt + (if j == 0 { c.blue } else { c.orange }))
    }
  }
  line((6 * w, 0), (6 * w, 0.1), stroke: 0.5pt + c.sub)
  content((-0.12, 0.22), anchor: "east", lab(size: 8pt, fill: c.blue)[$-epsilon_1$])
  content((-0.12, 0.9), anchor: "east", lab(size: 8pt, fill: c.orange)[$-epsilon_2$])
  content((3 * w, -0.4), anchor: "north", lab(size: 8pt)[表面の席])
  // 右：グラフ
  let ox = 4.4
  let oy = -0.28
  let sx = 4.2
  let sy = 0.62
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 0.15, oy), (ox + 1.08 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 0.12), (ox, oy + 5.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 1.08 * sx + 0.06, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  content((ox, oy + 5.6 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$theta$])
  for (k, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((ox + k * sx, oy - 0.06), (ox + k * sx, oy + 0.06), stroke: st)
    content((ox + k * sx, oy - 0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for k in (1, 2, 3, 4, 5) {
    line((ox - 0.06, oy + k * sy), (ox + 0.06, oy + k * sy), stroke: st)
    content((ox - 0.12, oy + k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((ox + sx, oy), (ox + sx, oy + 5.3 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(y => (ox + y * sx, oy + 100 * y / (1 + 100 * y) * sy), 0, 0.98, n: 200, stroke: (paint: c.green, thickness: 1.1pt, dash: "dotted"))
  curve(y => (ox + y * sx, oy + th(y, 1) * sy), 0, 0.838, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  curve(y => (ox + y * sx, oy + th(y, 100) * sy), 0, 0.808, n: 300, stroke: (paint: c.blue, thickness: 1.5pt))
  content((ox + 0.1 * sx, oy + 1.72 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$c = 100$])
  content((ox + 0.69 * sx, oy + 1.75 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$c = 1$])
  content((ox + 1.02 * sx, oy + 0.99 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[1層だけの式])
})

// 図2：y/[q(1 − y)] を y に対して描いた直線
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 18
  let sy = 0.0095
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (0.36 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 365 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.36 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  content((0.1, 365 * sy + 0.02), anchor: "south", lab(size: 8pt, fill: c.sub)[$y \/ [q (1 - y)]$（1/mol）])
  for (k, t) in ((0.1, [$0.1$]), (0.2, [$0.2$]), (0.3, [$0.3$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for k in (100, 200, 300) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((0, 10 * sy), (0.33 * sx, (10 + 990 * 0.33) * sy), stroke: (paint: c.blue, thickness: 1.2pt))
  for (y, q) in ((0.05, 0.885), (0.10, 1.019), (0.20, 1.202), (0.30, 1.396)) {
    circle((y * sx, y / (q * 0.001 * (1 - y)) * sy), radius: 0.075, fill: c.orange, stroke: none)
  }
  line((0.95, 0.2), (0.06, 0.1), stroke: 0.4pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.35))
  content((1.0, 0.22), anchor: "west", lab(size: 8pt)[切片 10])
  content((0.215 * sx, 200 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[傾き 990])
})

#solution([5], level: "hatten", title: [粉 1 g の広さを、気体で測る], aim: [席に何個でもつく場合の大分配関数を足し上げ、平均の数を求めること。測定値が直線に乗る軸を式から選び、傾きと切片から、目に見えない1層分の量を読むこと。], fuda: "36-2, 36-3, 36-9", back: [第9節の大分配関数と表面の席、第3節の理想気体の化学ポテンシャル、第2節の分配関数、第33巻第7節の蒸気圧])[
  #plan[
    席どうしは影響し合わないので、席1つの大分配関数だけを考えます。分子が0個、1個、2個、……の場合を足すと、2個目からは同じ因子 $y$ がかかっていくので、等比級数になります。平均の数は、$ln$ をとって $mu$ で微分すれば出ます。

    (3) では、$theta$ が $y$ の分数式なので、逆数に近い形にすると、$y$ の1次式になりそうです。分母の $(1 - y)$ と分子の $y$ を左辺に集めると、右辺が直線になります。
  ]
  #solve[
    #strong[(1)]　#strong[席1つの大分配関数]　席の上に分子が $k$ 個（$k >= 1$）あるとき、エネルギーは $-epsilon_1 - (k - 1) epsilon_2$ で、微視状態は1つです。その項は
    $ ee^(beta (epsilon_1 + (k - 1) epsilon_2 + k mu)) = ee^(beta (epsilon_1 - epsilon_2)) ee^(k beta (epsilon_2 + mu)) = c y^k $
    です。$epsilon_1$ を $epsilon_2 + (epsilon_1 - epsilon_2)$ と書きかえて、$k$ 個分の $epsilon_2$ をまとめました。空の席の1を足し、$y < 1$ で等比級数の和をとります。
    $ xi = 1 + c sum_(k = 1)^infinity y^k = 1 + (c y) / (1 - y) = (1 - y + c y) / (1 - y) $

    #strong[平均の数]　平均は $theta = k_upright(B) T thin partial ln xi \/ partial mu$ です。$y$ を $mu$ で微分すると $beta y$ なので、$theta = y thin upright(d) ln xi \/ upright(d) y$ と書けます。
    $ theta = y [(c - 1) / (1 - y + c y) + 1 / (1 - y)] $
    通分した分子は $(c - 1)(1 - y) + (1 - y + c y) = c$ です。
    $ theta = (c y) / ((1 - y) (1 - y + c y)) $

    #strong[$y$ と圧力]　与えられた $ee^(beta mu)$ は $P$ に比例するので、$y = ee^(beta epsilon_2) ee^(beta mu)$ も $P$ に比例します。$y = 1$ となる圧力を $P^*$ とすると、$y = P \/ P^*$ です。
    $ P^* = (k_upright(B) T (2 pi m k_upright(B) T)^(3 \/ 2)) / h^3 ee^(-epsilon_2 \/ (k_upright(B) T)) $

    #strong[$P^*$ の意味]　液体の模型では、分子1つの分配関数は1項だけの $ee^(beta epsilon_2)$ です。1分子あたりの自由エネルギー、つまり化学ポテンシャルは
    $ mu_"液" = -k_upright(B) T ln ee^(beta epsilon_2) = -epsilon_2 $
    です（液体の体積は、気体にくらべてとても小さいので無視しました）。液体と気体が共存するのは $mu = mu_"液" = -epsilon_2$ のときで、これは $y = ee^(beta (epsilon_2 + mu)) = 1$ と同じ条件です。だから、$P^*$ は、液体と共存する気体の圧力です。

    #kotae[$theta = c y \/ [(1 - y)(1 - y + c y)]$。\ $y = 1$ は $mu = -epsilon_2 = mu_"液"$ と同じ条件なので、$y = P \/ P^*$ の $P^*$ は、液体と共存する気体の圧力。]

    #strong[(2)]　#strong[グラフ]　$c = 1$ では、分母の $1 - y + c y$ が1になり、$theta = y \/ (1 - y)$ です。原点から傾き1で始まり、だんだん急になります。

    $c = 100$ では、$y = 0.01$ のあたりまでに急に増えて $theta approx 0.5$ になり、$y = 0.1$ では $theta approx 1.02$ です。そのあとしばらくゆるやかに増え、$y = 0.5$ で約 2.0、$y = 0.8$ で約 5.0 と、また急になります（図1の右）。

    #zu([1], fig1, [左：席の上に積み重なる分子の模型。1層目（青）のエネルギーは $-epsilon_1$、2層目から（橙）は $-epsilon_2$。右：平均の数 $theta$。$c = 100$（青）では、1層目がほぼ埋まったあと、2層目からがゆっくり増える。緑の点線は、1個までしかつかない式 $c y \/ (1 + c y)$。])

    #strong[$c$ が大きく、$y$ が小さいとき]　$1 - y$ を1で近似すると
    $ theta approx (c y) / (1 + c y) = P / (P + P^* \/ c) $
    です。席に1個までしかつかないときの式 $theta = P \/ (P + P_0)$ と同じ形です。$P^* \/ c$ は、$ee^(-epsilon_2 \/ (k_upright(B) T))$ に $ee^(-(epsilon_1 - epsilon_2) \/ (k_upright(B) T))$ をかけて $ee^(-epsilon_1 \/ (k_upright(B) T))$ にしたもので、エネルギー $-epsilon_1$ の席の $P_0$ そのものです。圧力が低いうちは、強くつく1層目だけを考えればよいのです。

    #strong[$y -> 1$]　分母の $1 - y$ が0に近づき、$theta approx 1 \/ (1 - y)$ は、$c$ によらず限りなく大きくなります。$y = 1$ は、気体が液体と共存する圧力でした。層がどこまでも厚くなるのは、表面で気体が液体に変わり始めることを表します。厚い層の外側の分子にとっては、下が粉の表面かどうかは関係なく、液体の表面と同じです。だから、$c$ によらなくなります。

    #kotae[グラフは図1。$c >> 1$、$y << 1$ では $theta approx c y \/ (1 + c y)$ で、1個までしかつかない席の式に戻る。\ $y -> 1$ では $theta approx 1 \/ (1 - y)$ が限りなく大きくなる。気体が液体に変わり始めることを表す。]

    #strong[(3)]　#strong[軸を選ぶ]　ついた量は $q = q_1 theta$ です。(1) の式の逆数をとり、$y$ をかけて $1 - y$ で割ると、右辺は $y$ の1次式になります。
    $ y / (q (1 - y)) = (1 - y + c y) / (q_1 c) = 1 / (q_1 c) + (c - 1) / (q_1 c) y $
    縦軸に $y \/ [q (1 - y)]$、横軸に $y$ をとれば、直線に乗るはずです。左辺は、測った $q$ と $y$ だけで計算できます。
    #align(center, table(columns: 5, align: center + horizon, inset: (x: 10pt, y: 4pt), stroke: 0.5pt + c.line,
      [$y$], [0.05], [0.10], [0.20], [0.30],
      [$y \/ [q (1 - y)]$（1/mol）], [59.5], [109], [208], [307],
    ))

    #strong[傾きと切片]　両端の点から、傾きは $(307 - 59.5) \/ 0.25 = 990$ です。直線を $y = 0$ までのばすと、切片は $59.5 - 990 times 0.05 = 10$ です（どちらも単位は 1/mol。図2）。

    #zu([2], fig2, [測定値を、縦軸 $y \/ [q (1 - y)]$ で描き直したもの。4つの点は、切片 10、傾き 990（どちらも 1/mol）の直線に乗る。])

    切片と傾きを足すと、$1 \/ (q_1 c) + (c - 1) \/ (q_1 c) = 1 \/ q_1$ です。また、傾きを切片で割ると $c - 1$ です。
    $ q_1 = 1 / (10 + 990) "mol" = 1.0 times 10^(-3) "mol", quad c = 990 / 10 + 1 = 100 $

    #strong[表面積]　1層分の分子の数に、分子1個の広さをかけます。
    $ 1.0 times 10^(-3) times 6.022 times 10^23 times 0.16 times (10^(-9))^2 space "m"^2 approx 96 space "m"^2 $
    たった 1 g の粉に、1辺 10 m 近い正方形ほどの表面があります。

    #strong[エネルギーの差]　$c = ee^((epsilon_1 - epsilon_2) \/ (k_upright(B) T))$ を解きます。
    $ epsilon_1 - epsilon_2 = k_upright(B) T ln c = 1.381 times 10^(-23) times 77 times ln 100 "J" approx 4.9 times 10^(-21) "J" $
    粉の表面は、液体の窒素の表面より、分子1個あたりこれだけ強く分子を引きつけます。

    #kotae[縦軸は $y \/ [q (1 - y)]$。切片 10、傾き 990（1/mol）から、$q_1 = 1.0 times 10^(-3)$~mol、$c = 100$。\ 表面積は約 96 m²、$epsilon_1 - epsilon_2 approx 4.9 times 10^(-21)$~J（約 0.031 eV）。]
  ]
  #verify(
    unit: [$beta (epsilon_2 + mu)$ は単位のない数なので、$y$、$c$、$theta$ にも単位がありません。$P^*$ は、J に $"m"^(-3)$ をかけた Pa です。直線の傾きと切片は、どちらも 1/mol で、足して逆数にすると mol になります。],
    limit: [$c -> infinity$（1層目だけがとても強くつく）では $theta -> 1 \/ (1 - y)$ です。どんなに低い圧力でも1層目は埋まり、$y -> 0$ で $theta -> 1$ になります。$y$ が0に近いところでは $theta approx c y$ で、ついた量は圧力に比例します。],
    number: [求めた $c = 100$ を (1) の式に戻して、$y = 0.20$ での値を確かめます。$theta$ は $20 \/ (0.80 times 20.8) approx 1.202$ なので、$q_1$ をかけると、測定値の $1.202 times 10^(-3)$~mol と合います。また、粉が密度 $2.0 times 10^3$~kg/m³ の球の粒なら、表面積÷質量は $3 \/ ("密度" times "半径")$ です。96 m²/g になる半径は約 16 nm で、とても細かい粉としてありうる大きさです。],
  )
  #pitfall[
    #slip([1個までしかつかない式で考え、いちばん多い測定値 $1.396 times 10^(-3)$~mol を1層分とする], [$y = 0.30$ では、2層目からにも、もうかなりの分子がついています。], [表面積が約 135 m² と、4割も大きく出ます。測定値は $y$ とともに増え続け、頭打ちになっていません。1層で止まるなら、一定の値に近づくはずです。])
    #slip([2個目からのエネルギーも $-epsilon_1$ とする], [$xi$ が $1 \/ (1 - c y)$ になり、$c y < 1$ でしか和がとれません。], [$c = 100$ なら $y = 0.01$ で限りなく大きくなってしまいます。$y = 0.05$ や $0.30$ でも、ついた量が $10^(-3)$~mol ほどで収まっている測定と合いません。])
    #slip([縦軸を $y \/ q$ にして、直線を引く], [$1 - y$ で割るのを忘れると、$y$ の1次式になりません。], [4つの値は 56.5、98.1、166、215 で、区間ごとの傾きが 830、680、490 と減っていきます。点が直線に乗らず、曲がっていることで気づけます。])
  ]
  #further[
    この模型は、横にとなり合う分子どうしの引き合いを考えていないので、$y$ が 0.3 をこえるあたりから、実物と合いにくくなります。横に引き合う効果を平均でならして取り入れる方法は、第37巻第5節「平均場近似」で学びます。
  ]
]
