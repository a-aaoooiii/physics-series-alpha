#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 原子（半径 1）を、中心から b = 0.55 だけずれた直線で通り抜ける。右 曲がる角（単位 A/(KR)）。甲 (1−x²)^(3/2)/x、乙 x√(1−x²) + x/(1+√(1−x²))
#let fig1a = cetz.canvas(length: 1.55cm, {
  import cetz.draw: *
  let b = 0.55
  let cc = calc.sqrt(1 - b * b)
  circle((0, 0), radius: 1, stroke: (paint: c.sub, thickness: 0.8pt), fill: c.gray-l)
  line((-1.35, 0), (1.4, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-1.35, b), (1.35, b), stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((-1.38, b + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$alpha$ 粒子])
  // 粒子の位置と力
  let xp = 0.5
  line((0, 0), (xp, b), stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.3, 0.2), anchor: "north-west", lab[$r$])
  circle((xp, b), radius: 0.04, fill: c.blue, stroke: none)
  let u = calc.sqrt(xp * xp + b * b)
  arr((xp, b), (xp + 0.55 * xp / u, b + 0.55 * b / u), color: c.orange, w: 1.1pt)
  content((xp + 0.55 * xp / u + 0.04, b + 0.55 * b / u + 0.02), anchor: "west", lab(size: 8pt, fill: c.orange)[力])
  // b と半弦
  line((0, 0), (0, b), stroke: (paint: c.red, thickness: 0.7pt, dash: "dashed"))
  content((-0.05, 0.27), anchor: "east", lab(fill: c.red)[$b$])
  line((0, 0), (-cc, b), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.42, 0.2), anchor: "north-east", lab[$R$])
  circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  content((0, -0.07), anchor: "north", lab[O])
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.0
  let sy = 0.8
  xy-axes(x0: 0, x1: 1, y0: 0, y1: 3, sx: sx, sy: sy, xt: (0.5, 1), yt: (1, 2, 3), xl: [$b \/ R$], yl: [角（$A \/ (K R)$）])
  let g(x) = x * calc.sqrt(1 - x * x) + x / (1 + calc.sqrt(1 - x * x))
  fplot(x => calc.pow(1 - x * x, 1.5) / x, 0.29, 1, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt))
  fplot(g, 0, 1, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  line((0, 1.5 * sy), (sx, 1.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((sx + 0.06, 1.5 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$1.5$])
  content((0.44 * sx, 2.3 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[甲])
  content((0.38 * sx, 0.42 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[乙])
})

#solution([2], level: "hatten", title: [原子を通り抜ける α 粒子は、どれだけ曲がるか], aim: [電場から横向きの力積を求め、曲がる角に直すこと。同じ計算を2つの模型で行い、角の上限と原子の数から、実験に合わない模型を落とすこと。], fuda: "17-2, 17-4, 17-5, 7-10", back: [第5節の一様に帯電した球の電場（ガウスの法則）、第2節の電場と力、第7巻第10節のラザフォード散乱（衝突径数と散乱角）])[
  #plan[
    曲がる角が小さいときは、進む向きの運動量はほとんど変わらず、横向きの運動量だけがつきます。そこで、横向きの力を、通り抜けるあいだの時間で積分し、はじめの運動量と比べます。まっすぐ進むとみなすので、時間の積分は、直線の上の位置 $x$ の積分に直せます。

    甲では、力がはたらくのは球の中だけです。乙では、球の中と外で力の式が違うので、分けて積分します。(2) は、角を $b \/ R$ の関数にして、項ごとに上からおさえます。(3) は「1個で曲がる角の上限」と「通り抜ける原子の数」を組にして考えます。
  ]
  #solve[
    原子の中心 O を原点とし、粒子の進む向きを $x$ 軸、O から粒子の直線へ向かう向きを $y$ 軸とします。粒子は $y = b$ の直線を、速さ $v$ で進みます（図1の左）。

    曲がる角 $theta$ は、横向き（$y$ 方向）の力積 $J_y$ で決まります。粒子の質量を $m$ とすると、角が小さいので
    $ theta approx J_y / (m v) $
    です。力の $y$ 成分を $F_y$ とすると、時間 $dif t$ のあいだに $dif x = v dif t$ だけ進むことから
    $ J_y = integral F_y dif t = 1 / v integral F_y dif x $
    です。$K = (1 \/ 2) m v^2$、つまり $m v^2 = 2 K$ を使って1つにまとめると
    $ theta approx 1 / (m v^2) integral F_y dif x = 1 / (2 K) integral F_y dif x $
    です。あとは、模型ごとに $integral F_y dif x$ を計算します。

    #strong[(1)]　甲の球の中で、粒子が受ける力は、電場に電荷 $2 e$ をかけて、外向きに $A (1 \/ r^2 - r \/ R^3)$ です。$y$ 成分は、これに $b \/ r$ をかけたものなので
    $ F_y = A b (1 / r^3 - 1 / R^3), quad r = sqrt(x^2 + b^2) $
    です。球の外では力は0です。粒子が球の中にいるのは $-c <= x <= c$ で、$c = sqrt(R^2 - b^2)$ です。

    積分には、次の原始関数を使います。
    $ integral (dif x) / (x^2 + b^2)^(3\/2) = x / (b^2 sqrt(x^2 + b^2)) $
    右辺を $x$ で微分すると $(1 \/ b^2) ((x^2 + b^2) - x^2) \/ (x^2 + b^2)^(3\/2)$ となり、元に戻ることが確かめられます。$x = plus.minus c$ では $sqrt(x^2 + b^2) = R$ なので
    $ integral_(-c)^c F_y dif x = A b ((2 c) / (b^2 R) - (2 c) / R^3) = (2 A c) / (b R) (1 - b^2 / R^2) $
    です。$c \/ R = sqrt(1 - b^2 \/ R^2)$ なので、右辺は $(2 A \/ b)(1 - b^2 \/ R^2)^(3\/2)$ とまとまります。$2 K$ で割って
    $ theta = A / (K b) (1 - b^2 / R^2)^(3\/2) $
    です。粒子は、O から遠ざかる向きへ曲がります。

    $b$ を $R$ に近づけると、$theta$ は0に近づきます。球の縁をかすめる粒子は、球の中にいる距離 $2 c$ が短くなるうえに、縁の近くでは電場そのものが弱いからです。縁の近くでは、中心の正の電荷が、まわりの負の電荷にほとんど打ち消されています。

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 8mm, row-gutter: 5pt, align: center + bottom,
        fig1a, fig1b,
        [原子を通り抜ける直線], [曲がる角と $b$],
      )
    }, [左：粒子は、中心 O から $b$ だけずれた直線を進む。力（橙）は O から遠ざかる向き。右：曲がる角。甲（橙の実線）は $b -> 0$ で限りなく大きくなる。乙（青の破線）は、どこでも 1.5（点線）より小さい。])

    #kotae[$theta = (A \/ (K b))(1 - b^2 \/ R^2)^(3\/2)$。$b -> R$ で0になる。球の中を通る距離が短くなり、縁の近くの電場も弱いから。]

    #strong[(2)]　乙の電場は、球対称なのでガウスの法則で求まります。球の中では、半径 $r$ の内側の電荷が $Z e r^3 \/ R^3$ なので、電場は $Z e r \/ (4 pi epsilon_0 R^3)$、球の外では $Z e \/ (4 pi epsilon_0 r^2)$ です。電荷 $2 e$ をかけ、さらに $b \/ r$ をかけて $y$ 成分をとると
    $ F_y = (A b) / R^3 quad (r < R), quad F_y = (A b) / r^3 quad (r > R) $
    です。球の中では、$F_y$ は一定です。

    球の中の分は、長さ $2 c$ をかけるだけです。球の外の分は、左右で同じ値なので、$x > c$ の側を2倍します。原始関数の値は、$x -> infinity$ で $1 \/ b^2$、$x = c$ で $c \/ (b^2 R)$ です。2つの分を足すと、次のようになります。
    $ integral_(-infinity)^infinity F_y dif x = (2 A b c) / R^3 + 2 A b (1 / b^2 - c / (b^2 R)) = (2 A b c) / R^3 + (2 A) / b (1 - c / R) $

    $xi = b \/ R$ とおくと、$0 < xi < 1$、$c \/ R = sqrt(1 - xi^2)$ です。$2 K$ で割ると
    $ theta = A / (K R) (xi sqrt(1 - xi^2) + (1 - sqrt(1 - xi^2)) / xi) $
    です。かっこの中の2つの項を、それぞれ上からおさえます。

    1つ目の項。$(xi - sqrt(1 - xi^2))^2 >= 0$ を展開すると $1 - 2 xi sqrt(1 - xi^2) >= 0$ なので、$xi sqrt(1 - xi^2) <= 1 \/ 2$ です。

    2つ目の項。分子と分母に $1 + sqrt(1 - xi^2)$ をかけると、分子が $1 - (1 - xi^2) = xi^2$ になるので
    $ (1 - sqrt(1 - xi^2)) / xi = xi / (1 + sqrt(1 - xi^2)) < 1 $
    です。分子は1より小さく、分母は1より大きいからです。

    2つを合わせると、かっこの中は $1.5$ より小さく、$theta < 1.5 A \/ (K R)$ です。$b$ によらず成り立ちます。

    #kotae[球の中の分は $0.5 A \/ (K R)$ 以下、球の外の分は $A \/ (K R)$ より小さいので、合わせて $1.5 A \/ (K R)$ をこえない。]

    #strong[(3)]　まず、乙で1個の原子が曲げる角の上限を求めます。
    $ (1.5 A) / (K R) = (1.5 times 3.65 times 10^(-26)) / (8.0 times 10^(-13) times 1.4 times 10^(-10)) = 4.9 times 10^(-4) "rad" $
    次に、粒子が膜の中で通り抜ける原子の数を求めます。中心が粒子の直線から $R$ 以内にある原子を通り抜けるので、その中心は、断面積 $pi R^2$、長さ $1.0 times 10^(-6)$~m の円柱の中にあります。その数は
    $ 5.9 times 10^28 times 3.14 times (1.4 times 10^(-10))^2 times 1.0 times 10^(-6) = 3.6 times 10^3 $
    です。原子の外を通るときは、実際には電子が正の電荷を打ち消しているので、曲がりません。

    $90 degree$ は $pi \/ 2 = 1.57$~rad です。1個で曲がるのは $4.9 times 10^(-4)$~rad 以下なので、$90 degree$ になるには、少なくとも
    $ 1.57 / (4.9 times 10^(-4)) = 3.2 times 10^3 $
    回、曲がらなければなりません。通り抜ける原子の約9割が、どれも上限いっぱいに、しかもそろって同じ向きに曲げることになります。

    ところが、曲がる向きは、粒子が原子の中心のどちら側を通るかで決まり、原子ごとにばらばらです。角の大きさも、$b$ が小さい原子では上限よりずっと小さくなります。だから、曲がりはほとんど打ち消し合い、$90 degree$ まで積み重なることは、まずありません。乙では、実験の結果を説明できません。

    甲では、$b$ が小さいと、角は限りなく大きくなります。$0.10$~rad になる $b$ は $R$ よりずっと小さいと見当をつけて、$(1 - b^2 \/ R^2)^(3\/2)$ を1とみなすと
    $ b = A / (K theta) = (3.65 times 10^(-26)) / (8.0 times 10^(-13) times 0.10) = 4.6 times 10^(-13) "m" $
    です。$b \/ R = 3.3 times 10^(-3)$ なので、1とみなしてよかったことも確かめられます。甲の角は $b$ が大きいほど小さいので、$0.10$~rad より大きく曲がるのは、$b$ がこの値より小さいときです。

    原子の断面積に対する割合は、面積の比で
    $ (pi b^2) / (pi R^2) = (3.26 times 10^(-3))^2 = 1.1 times 10^(-5) $
    です。1個の原子ではまれでも、粒子は $3.6 times 10^3$ 個の原子を通るので、約 4% の粒子が、どこかで1回、0.10 rad より大きく曲がります。もっと中心の近くを通る、さらにまれな粒子は、もっと大きく曲がります。甲なら、大きく曲がる粒子が「ごくまれに」あることを説明できます。

    #kotae[乙：1個で $4.9 times 10^(-4)$~rad 以下、通る原子は $3.6 times 10^3$ 個。$90 degree$ には同じ向きの曲がりが $3.2 times 10^3$ 回要り、説明できない。\
    甲：$b < 4.6 times 10^(-13)$~m で、原子の断面積の $1.1 times 10^(-5)$ 倍。]
  ]
  #verify(
    unit: [$A$ は $"J" dot "m"$、$K b$ と $K R$ も $"J" dot "m"$ なので、$A \/ (K b)$ と $A \/ (K R)$ には単位がなく、角（rad）になります。],
    limit: [甲で $R -> infinity$（負の電荷がとても薄く広がる）とすると、$theta -> A \/ (K b)$ です。これは、点電荷による散乱の正確な式 $tan(theta \/ 2) = A \/ (2 K b)$ で、角を小さくしたものと同じです。乙で $b -> 0$ とすると $theta -> 0$ で、中心を通る粒子は対称性から曲がりません。],
    number: [厚さ $1.0 times 10^(-6)$~m を、原子の直径 $2.8 times 10^(-10)$~m で割ると約 $3.6 times 10^3$ で、通る原子の数と同じくらいです。また、$b = 0.6 R$ では、甲の角は $0.85 A \/ (K R)$、乙の角は $0.81 A \/ (K R)$ で、ほとんど同じです。2つの模型の違いは、中心の近くを通る粒子に現れます。],
  )
  #pitfall[
    #slip([$m v^2 = K$ として、角を2倍にする], [$K = (1 \/ 2) m v^2$ なので、$m v^2 = 2 K$ です。], [確かめの極限で、点電荷の小さな角の式 $A \/ (K b)$ と比べると、2倍になっていて気づけます。(3) の $b$ も2倍の $9.1 times 10^(-13)$~m になります。])
    #slip([(2) で、球の外で受ける力を忘れる], [乙では電子の効果を無視したので、球の外にも電場があります。], [角が $b -> R$ で0になり、点電荷と同じはずの縁での値 $A \/ (K R)$ に合いません。この誤りでも、上限は $0.5 A \/ (K R)$ で (2) の不等式は成り立つので、(2) の答えからは気づけません。])
    #slip([(3) で、$3.6 times 10^3 times 4.9 times 10^(-4) approx 1.8$~rad だから、乙でも $90 degree$ をこえられるとする], [角の大きさだけを足していて、向きを考えていません。], [どの原子でも中心の同じ側を、しかもいちばん大きく曲がる $b$ で通ることが要ります。粒子の直線に対する原子の位置を1つずつ描くと、そうそろわないことがわかります。])
  ]
  #further[
    向きがばらばらな曲がりを足すと、どれくらいになるでしょうか。どの回も同じ大きさだとして、和の2乗を展開すると、違う回どうしの積は、平均すると打ち消し合って0になります。だから、$N$ 回の和の大きさは、1回の $N$ 倍ではなく、$sqrt(N)$ 倍くらいです。乙で、どの回も上限いっぱいに曲がるとしても、$3.6 times 10^3$ 回の和は、1回の約60倍の 0.029 rad、つまり約 $1.7 degree$ にしかなりません。
  ]
]
