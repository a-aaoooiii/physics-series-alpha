#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：|x1| + |x2| ≤ R の領域（ひし形の向きに置いた正方形）、薄い殻、外側の1辺 2R の正方形と、内側に接する円
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.8
  let r = 1.0
  let d = 0.2
  let dia(a) = ((a, 0), (0, a), (-a, 0), (0, -a))
  rect((-R, -R), (R, R), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line(..dia(R), close: true, fill: c.blue-l, stroke: 1.2pt + c.blue)
  line(..dia(r + d), close: true, fill: c.orange-l, stroke: 0.7pt + c.orange)
  line(..dia(r), close: true, fill: c.blue-l, stroke: 0.7pt + c.orange)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.3, 0), (2.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.2), (0, 2.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x_1$])
  content((0, 2.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$x_2$])
  content((R + 0.05, -0.08), anchor: "north-west", lab(size: 8pt)[$R$])
  content((-R - 0.05, -0.08), anchor: "north-east", lab(size: 8pt)[$-R$])
  content((0.07, R + 0.04), anchor: "south-west", lab(size: 8pt)[$R$])
  content((0.07, -R - 0.04), anchor: "north-west", lab(size: 8pt)[$-R$])
  // 引き出し線
  line((0.6, 0.5), (2.5, 1.0), stroke: 0.5pt + c.orange)
  content((2.55, 1.0), anchor: "west", lab(size: 8.5pt, fill: c.orange)[薄い殻：$abs(x_1) + abs(x_2)$ が $r$ と $r + dif r$ のあいだ])
  line((R, 1.65), (2.5, 1.75), stroke: 0.5pt + c.sub)
  content((2.55, 1.75), anchor: "west", lab(size: 8.5pt, fill: c.sub)[(4) の立方体（$n = 2$ では1辺 $2 R$ の正方形）])
})

#solution([6], level: "kihon", title: [角ばった球の体積], aim: [球の体積を求めた「同じ積分を2通りに計算する」考えを、違う形の領域に自分であてはめ、状態数を定数まで求めること。], fuda: "35-3, 35-6, 10-7", back: [第3節の相空間での状態数、第6節の高次元球の体積の導き方、第10巻のガンマ関数])[
  #plan[被積分関数の $ee^(-(abs(x_1) + dots.c + abs(x_n)))$ は、変数ごとの積に分けられます。一方で、領域の「大きさ」$r = abs(x_1) + dots.c + abs(x_n)$ だけの関数でもあります。球のときの $x_1^2 + dots.c + x_n^2$ と同じ役目を、この和がしています。(3) の運動量の領域は、$sum abs(p_i) <= E \/ c$ で、この形そのものです。]
  #solve[
    #strong[(1)]　$x_1 >= 0$、$x_2 >= 0$ の部分では、$x_1 + x_2 <= R$ なので、直角をはさむ2辺が $R$ の三角形です。符号を変えた残りの3つの部分も同じ形で、全体は、対角線の長さが $2 R$ の正方形になります（図1）。三角形4つ分の面積は $4 times R^2 \/ 2 = 2 R^2$ です。
    #kotae[対角線が座標軸に重なる正方形で、面積は $2 R^2$。]
    #zu([1], fig-k06, [$n = 2$ の領域（青）と、(2) で使う薄い殻（橙）。])

    #strong[(2)]　1つ目の計算です。被積分関数は $ee^(-abs(x_1)) ee^(-abs(x_2)) dots.c ee^(-abs(x_n))$ と積に分かれるので、$I$ は1変数の積分を $n$ 回かけたものです。1変数の積分は、$x > 0$ と $x < 0$ の部分が等しいので
    $ integral_(-infinity)^infinity ee^(-abs(x)) dif x = 2 integral_0^infinity ee^(-x) dif x = 2 $
    です。したがって $I = 2^n$ です。

    2つ目の計算です。和 $abs(x_1) + dots.c + abs(x_n)$ が $r$ と $r + dif r$ のあいだにある殻の体積は、大きい領域から小さい領域を引いたものです。
    $ D_n (r + dif r)^n - D_n r^n = n D_n r^(n - 1) dif r $
    この殻の中では、被積分関数はどこでも $ee^(-r)$ です。殻を全部足し、問題文の積分の式を使うと
    $ I = integral_0^infinity ee^(-r) n D_n r^(n - 1) dif r = n D_n (n - 1)! = n! D_n $
    です。2つの $I$ を等しいとおきます。
    $ n! D_n = 2^n, quad "つまり" quad D_n = 2^n / n! $
    $n = 2$ では $D_2 = 4 \/ 2 = 2$ で、(1) の $2 R^2$ と合います。
    #kotae[$D_n = 2^n \/ n!$ で、体積は $(2 R)^n \/ n!$。]

    #strong[(3)]　座標の積分は、粒子ごとに線の長さ $L$ なので $L^N$ です。運動量の条件は、エネルギーの合計が $E$ 以下であることなので、両辺を $c$ で割ると
    $ abs(p_1) + abs(p_2) + dots.c + abs(p_N) <= E / c $
    です。これは、(2) の形で $n = N$、$R = E \/ c$ としたものです。自由度は $N$ なので、$h^N$ で割ります。
    $ Omega(E, L) = 1 / h^N times L^N times ((2 E) / c)^N 1 / N! = 1 / N! ((2 L E) / (h c))^N $
    分母の $N!$ は、運動量の領域の形から出てきたものです。粒子は番号つきで数えているので、「見分けがつかないから割る」$N!$ ではありません。

    対数をとると、$S = N k_upright(B) ln E + N k_upright(B) ln L + "定数"$ です（定数は $E$ にも $L$ にもよりません）。$E$ と $L$ で微分します。
    $ 1 / T = (partial S) / (partial E) = (N k_upright(B)) / E, quad f / T = (partial S) / (partial L) = (N k_upright(B)) / L $
    #kotae[$Omega = (2 L E \/ (h c))^N \/ N!$、$E = N k_upright(B) T$、$f = N k_upright(B) T \/ L$。]

    #strong[(4)]　立方体の体積は $(2 R)^n$ なので、割合は
    $ ((2 R)^n \/ n!) / (2 R)^n = 1 / n! $
    です。$n = 10$ では、$10! = 3628800$ なので、約 $2.8 times 10^(-7)$ です。球の割合も、同じ立方体の体積で割って求めます。
    $ (pi^5 R^(10) \/ 120) / (2 R)^(10) = 306 / (120 times 1024) approx 2.5 times 10^(-3) $

    立方体の中の点をでたらめに選ぶと、$abs(x_i)$ の平均は $R \/ 2$ です。10個を足すと $5 R$ くらいになるので、和が $R$ 以下になることは、めったにありません。球でも、$x_i^2$ の平均は $R^2 \/ 3$ で、10個を足すと $3.3 R^2$ くらいになり、$R^2$ を大きくこえます。

    つまり、立方体の体積の大部分は、これらの形の外側にあります。中心からの距離は $sqrt(3.3) R approx 1.8 R$ くらいで、中心から $R$ 以内には、体積の 0.25% しかありません。

    といっても、頂点（角）のそばに集まっているのでもありません。$abs(x_i)$ は0から $R$ まで一様に散らばるので、$R - abs(x_i)$ の散らばり方も同じです。だから、いちばん近い頂点までの距離も $1.8 R$ くらいで、頂点から $R$ 以内にある体積も、全部の頂点を合わせて 0.25% だけです。
    #kotae[領域は $1 \/ n!$ で、$n = 10$ では約 $2.8 times 10^(-7)$。球は約 $2.5 times 10^(-3)$。\ 立方体の体積の大部分は、これらの形の外、中心から $R$ より遠いところにある。]
  ]
  #verify(
    unit: [(3) の $L E \/ (h c)$ の単位は、m·J を、J·s と m/s の積で割ったもので、単位のない数になります。$f$ は J を m で割った N で、力の単位です。],
    number: [$n = 3$ の領域は正八面体です。底面が (1) の正方形（面積 $2 R^2$）、高さ $R$ の四角すいを上下に2つ合わせた形なので、体積は $2 times (1 \/ 3) times 2 R^2 times R = 4 R^3 \/ 3$ です。$D_3 = 8 \/ 6 = 4 \/ 3$ と一致します。],
  )
  #pitfall[
    #slip([殻の体積を $D_n r^(n - 1) dif r$ とする], [殻の体積は、$D_n r^n$ を $r$ で微分したものなので、$n$ がかかります。], [$D_n = 2^n \/ (n - 1)!$ となり、$n = 2$ で面積が $4 R^2$ になって、(1) と合いません。])
    #slip([1変数の積分を $integral_0^infinity ee^(-x) dif x = 1$ とする], [$x$ は負の値もとります。$abs(x)$ なので、負の側の積分も同じ値です。], [$D_n = 1 \/ n!$ となり、$n = 2$ で $R^2 \/ 2$ です。図1の4つの三角形のうち、1つ分しか数えていません。])
    #slip([(3) で「番号つきだから $N!$ で割らない」と、分母の $N!$ を消す], [この $N!$ は、$sum abs(p_i) <= E \/ c$ という領域の体積の一部です。], [温度と力は微分で求めるので、正しく出てしまい、気づけません。$N = 2$ で確かめると、$(p_1, p_2)$ の領域は $4 (E \/ c)^2$ ではなく $2 (E \/ c)^2$ です。])
  ]
  #further[同じ考えで、$abs(x_1)^a + dots.c + abs(x_n)^a <= R^a$ の体積（$a$ は正の数）も求まります。
    $ ((2 Gamma(1 + 1 \/ a))^n) / Gamma(1 + n \/ a) R^n $
    $a = 1$ がこの問題の形、$a = 2$ が球（$2 Gamma(3 \/ 2) = sqrt(pi)$）になります。]
]
