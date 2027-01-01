#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：I(β) = 4 + 2 cos(2β − 60°) のグラフ（単位 10^-3 kg·m²）。丸は測った3つの値
#let fig-graph = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.15 / 30, 0.48)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (180 * sx + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 7.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((180 * sx + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$beta$])
  content((0, 7.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$I(beta)$（$10^(-3) "kg" dot "m"^2$）])
  for b in (0, 30, 60, 90, 120, 150, 180) {
    line((b * sx, -0.06), (b * sx, 0.06), stroke: st)
    if b != 0 { content((b * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#b degree$]) }
  }
  for v in (2, 4, 6) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  line((0, 4 * sy), (180 * sx, 4 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let f(b) = 4 + 2 * calc.cos(2 * b * 1deg - 60deg)
  curve(b => (b * sx, f(b) * sy), 0, 180, stroke: (paint: c.blue, thickness: 1.4pt))
  for (b, v, col) in ((30, 6, c.red), (120, 2, c.red)) {
    line((b * sx, 0), (b * sx, v * sy), stroke: (paint: col, thickness: 0.7pt, dash: "dashed"))
  }
  content((30 * sx, 6 * sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[最大 6.0])
  content((120 * sx + 0.1, 1 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[最小 2.0])
  for b in (0, 45, 90) {
    circle((b * sx, f(b) * sy), radius: 0.07, fill: c.orange, stroke: none)
  }
  content((45 * sx + 0.1, f(45) * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.orange)[5.73])
  content((90 * sx + 0.08, f(90) * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.orange)[3.00])
  content((0.1, 5 * sy - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.orange)[5.00])
})

#solution([7], level: "hyojun", title: [中の見えない箱の主軸を、4回の測定で当てる], aim: [慣性テンソルを、どの向きの慣性モーメントも答えてくれる量として使うこと。測った値から逆に主軸を決め、形の見当と、回転の安定性を読むこと。], fuda: "13-7, 13-8", back: [第7節の $bold(n)^upright(T) I bold(n)$ と主軸、第8節の自由回転の安定性])[
  #plan[
    単位ベクトル $bold(n)$ の向きの軸のまわりの慣性モーメントは $bold(n)^upright(T) I bold(n)$ です。面の中の向き $bold(n) = (cos beta, sin beta, 0)$ を入れると、$I(beta)$ が $beta$ の式になり、測った値から成分が決まります。

    主軸は、$I(beta)$ がいちばん大きい向きと、いちばん小さい向きです。主慣性モーメントが3つともわかれば、(3) の広がりも (4) の安定性も、その大小から出ます。
  ]
  #solve[
    #strong[(1)]　$bold(n)^upright(T) I bold(n)$ を成分で書きます。$bold(n)$ の $z$ 成分は0なので、$x$ と $y$ の成分だけが残り
    $ I(beta) = I_(x x) cos^2 beta + I_(y y) sin^2 beta + 2 I_(x y) sin beta cos beta $
    です。ここで、三角関数の倍角の公式から出る、次の3つの式を使います。
    $ cos^2 beta = (1 + cos 2 beta) / 2, quad sin^2 beta = (1 - cos 2 beta) / 2, quad 2 sin beta cos beta = sin 2 beta $
    入れてまとめると
    $ I(beta) = (I_(x x) + I_(y y)) / 2 + (I_(x x) - I_(y y)) / 2 cos 2 beta + I_(x y) sin 2 beta $
    です。$beta = 0 degree$ で $I_(x x)$、$beta = 90 degree$ で $I_(y y)$ になるので、$I_(x x) = 5.00$、$I_(y y) = 3.00$ です。$beta = 45 degree$ では $cos 2 beta = 0$、$sin 2 beta = 1$ なので
    $ 5.73 = (5.00 + 3.00) / 2 + I_(x y) quad "より" quad I_(x y) = 1.73 $
    です（どれも単位は $10^(-3) "kg" dot "m"^2$。以下も同じです）。

    $I(beta)$ を決めているのは、3つの数 $I_(x x)$、$I_(y y)$、$I_(x y)$ だけです。中のおもりがどんなに込み入った置き方でも、慣性モーメントの向きによる変わり方は、この形しかありません。だから、3つの向きを測れば3つの数が決まり、残りの向きは計算でわかります。2階のテンソルは、「どの向きの軸をたずねても、回しにくさを答えてくれる」1まとまりの量なのです。
    #kotae[$I(beta) = (I_(x x) + I_(y y)) \/ 2 + ((I_(x x) - I_(y y)) \/ 2) cos 2 beta + I_(x y) sin 2 beta$。\ $I_(x x) = 5.00$、$I_(y y) = 3.00$、$I_(x y) = 1.73$（$10^(-3) "kg" dot "m"^2$）。決める数が3つしかないから。]

    #strong[(2)]　求めた3つの成分の値を (1) の式に入れると、$I(beta) = 4 + cos 2 beta + sqrt(3) sin 2 beta$ です。$1 = 2 cos 60 degree$、$sqrt(3) = 2 sin 60 degree$ と書けるので、加法定理から
    $ cos 2 beta + sqrt(3) sin 2 beta = 2 (cos 60 degree cos 2 beta + sin 60 degree sin 2 beta) = 2 cos(2 beta - 60 degree) $
    で、$I(beta) = 4 + 2 cos(2 beta - 60 degree)$ です（図2）。最大は $2 beta - 60 degree = 0$、つまり $beta = 30 degree$ で $6.0$、最小は $2 beta - 60 degree = 180 degree$、つまり $beta = 120 degree$ で $2.0$ です。

    この2つの向きが主軸であることを確かめます。$beta = 30 degree$ の向きは $(sqrt(3), 1)$ に比例するので
    $ mat(5, sqrt(3); sqrt(3), 3) vec(sqrt(3), 1) = vec(6 sqrt(3), 6) = 6 vec(sqrt(3), 1) $
    で、たしかに固有値6の固有ベクトルです。$beta = 120 degree$ の向き $(-1, sqrt(3))$ も、同じ計算で固有値2の固有ベクトルです。また、箱は $x y$ 面について対称なので $I_(x z) = I_(y z) = 0$ で、$z$ 軸も主軸です。
    #kotae[主軸は $beta = 30 degree$、$beta = 120 degree$、$z$ 軸。主慣性モーメントは、順に $6.0$、$2.0$、$7.0$（$10^(-3) "kg" dot "m"^2$）。]

    #zu([2], fig-graph, [$I(beta) = 4 + 2 cos(2 beta - 60 degree)$ のグラフ。丸は測った3つの値。測った向きの中に、いちばん大きい向きも、いちばん小さい向きもない。])

    #strong[(3)]　$beta = 30 degree$ の向きを $x_1$、$beta = 120 degree$ の向きを $x_2$、$z$ の向きを $x_3$ とすると、主慣性モーメントは
    $ I_1 = sum m (x_2^2 + x_3^2) = 6.0, quad I_2 = sum m (x_3^2 + x_1^2) = 2.0, quad I_3 = sum m (x_1^2 + x_2^2) = 7.0 $
    です。$sum m x_1^2$ だけを取り出すには、$x_1^2$ を含む $I_2$ と $I_3$ を足して、$I_1$ を引き、2で割ります。
    $ sum m x_1^2 & = (I_2 + I_3 - I_1) / 2 = (2.0 + 7.0 - 6.0) / 2 = 1.5 \
      sum m x_2^2 & = (I_3 + I_1 - I_2) / 2 = (7.0 + 6.0 - 2.0) / 2 = 5.5 \
      sum m x_3^2 & = (I_1 + I_2 - I_3) / 2 = (6.0 + 2.0 - 7.0) / 2 = 0.50 $
    単位は $10^(-3) "kg" dot "m"^2$ です。$M = 0.50$~kg で割って平方根をとります。
    - $x_1$ の向き（$30 degree$）：$sqrt(3.0 times 10^(-3)) approx 0.055$~m
    - $x_2$ の向き（$120 degree$）：$sqrt(11 times 10^(-3)) approx 0.10$~m
    - $x_3$ の向き（$z$）：$sqrt(1.0 times 10^(-3)) approx 0.032$~m
    質量は、$beta = 120 degree$ の向きに長くのびて広がっています。箱そのものが、図1のように上から見て正方形なら、この偏りは中のおもりによるものです。おもりは $120 degree$ の向きに並んでいると考えられます。上下の広がりは小さいけれども、0ではないので、薄い板のようにはなっていません。
    #kotae[$30 degree$ の向きに約 5.5 cm、$120 degree$ の向きに約 10 cm、$z$ の向きに約 3.2 cm。\ おもりは、$120 degree$ の向きに細長く並んでいる。]

    #strong[(4)]　トルクのない回転は、主慣性モーメントがまん中の大きさの主軸のまわりで不安定です。おもりをつける前は $2.0 < 6.0 < 7.0$ なので、それは $beta = 30 degree$ の軸です。

    おもりは $z$ 軸の上にあるので、$z$ 軸のまわりは $7.0$ のままです。$x y$ 面の中の軸からは、どの向きでも 0.10~m 離れているので、$I(beta)$ は $beta$ によらず $s = 2 mu times (0.10 "m")^2$ だけ増えます。最大と最小の向きは変わらず、上下の対称性も残るので、3本の主軸は元のままです。$s$ も $10^(-3) "kg" dot "m"^2$ を単位にすると、主慣性モーメントは
    $ I_1 = 6.0 + s, quad I_2 = 2.0 + s, quad I_3 = 7.0 $
    です。$s$ を増やすと、$s = 1.0$ で $I_1$ が、$s = 5.0$ で $I_2$ が $7.0$ を追いこし、まん中の軸が入れかわります。
    - $s < 1.0$：$I_2 < I_1 < I_3$ なので、$beta = 30 degree$ の軸のまわりが不安定です。
    - $1.0 < s < 5.0$：$I_2 < I_3 < I_1$ なので、$z$ 軸のまわりが不安定です。
    - $s > 5.0$：$I_3 < I_2 < I_1$ なので、$beta = 120 degree$ の軸のまわりが不安定です。
    $2 times (0.10 "m")^2 = 0.020 space "m"^2$ なので、$s$ が $1.0 times 10^(-3) "kg" dot "m"^2$ になるのは $mu = 0.050$~kg、その5倍になるのは $mu = 0.25$~kg のときです。
    #kotae[不安定な主軸は、$beta = 30 degree$ の軸、$z$ 軸、$beta = 120 degree$ の軸の順に入れかわる。\ 入れかわるのは、$mu = 0.050$~kg と $mu = 0.25$~kg のとき。]
  ]
  #verify(
    unit: [$sum m x_1^2 \/ M$ は（kg·m²）÷ kg で m² なので、平方根は m です。(4) の $s$ も kg·m² で、慣性モーメントに足せます。],
    limit: [もし箱が薄い板で、$z$ の向きの広がりが0なら、$I_3 = I_1 + I_2 = 8.0$ のはずです。測った値 $7.0$ はそれより小さく、厚みがあることと合います。また、(4) のおもりをとても重くすると、質量はほとんど $z$ 軸の上に集まります。$z$ 軸のまわりがいちばん回しやすくなり、$s > 5.0$ の大小の順と合います。],
    number: [直角に交わる2つの向きの和は、いつも $I(beta) + I(beta + 90 degree) = 8.0$ です。$0 degree$ と $90 degree$ で $5.00 + 3.00$、$30 degree$ と $120 degree$ で $6.0 + 2.0$ となり、合います。],
  )
  #pitfall[
    #slip([$I(45 degree)$ の値を、そのまま $I_(x y) = 5.73$ とする], [$beta = 45 degree$ では、$I_(x x)$ と $I_(y y)$ の平均も加わります。], [$I(beta)$ の振れ幅は約 5.8 となり、最小値が $4 - 5.8 = -1.8$ と負になります。慣性モーメントは負になりません。])
    #slip([測った中で最大の $beta = 45 degree$ を、主軸とする], [主軸は、測った向きの中にあるとは限りません。], [$45 degree$ の向き $(1, 1)$ に慣性テンソルをかけると $(6.73, 4.73)$ で、$(1, 1)$ と平行になりません。])
    #slip([$2 cos(2 beta + 60 degree)$ とまとめて、主軸を $150 degree$ と $60 degree$ とする], [加法定理では $cos(A - B) = cos A cos B + sin A sin B$ です。sin の項が正なら、引き算になります。], [$beta = 45 degree$ を入れると $4 + 2 cos 150 degree approx 2.27$ で、測った $5.73$ と合いません。])
  ]
  #further[
    上下の対称性がわからない箱では、慣性テンソルに決める数が6つあるので、6つの向きを測ります。応力テンソルも同じ形の2階のテンソルで、面の向きを変えたときの力の変わり方を、同じ考え方で扱います（第59巻第2節「応力テンソル」）。
  ]
]
