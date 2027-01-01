#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：四角い波（灰）の、値が飛ぶ点の近く。部分和 S_19（青）と、部分和の平均 A_20（橙の破線）
#let sqS(x, nmax) = {
  let s = 0
  for n in range(1, nmax + 1, step: 2) { s += calc.sin(n * x) / n }
  4 / calc.pi * s
}
#let sqA(x, N) = {
  let s = 0
  for n in range(1, N, step: 2) { s += (1 - n / N) * calc.sin(n * x) / n }
  4 / calc.pi * s
}
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 5.4
  let sy = 2.5
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.3, 0), (1.72 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.45), (0, 1.42 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.72 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // もとの四角い波
  line((0, sy), (1.66 * sx, sy), stroke: (paint: c.sub, thickness: 1.6pt))
  // 1.18 の線
  line((0, 1.179 * sy), (0.62 * sx, 1.179 * sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dotted"))
  content((0.64 * sx, 1.179 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[約 $1.18$])
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((0.1, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0$])
  // 目盛り π/2
  line((calc.pi / 2 * sx, -0.06), (calc.pi / 2 * sx, 0.06), stroke: st)
  content((calc.pi / 2 * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$pi \/ 2$])
  fplot(x => sqS(x, 19), -0.03, 1.64, sx: sx, sy: sy, n: 260, stroke: (paint: c.blue, thickness: 1.1pt))
  fplot(x => sqA(x, 20), -0.06, 1.64, sx: sx, sy: sy, n: 260, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  line((0.115 * sx, 0.62 * sy), (0.3 * sx, 0.42 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((0.31 * sx, 0.42 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[部分和の平均 $A_20$])
  line((0.055 * sx, 0.62 * sy), (0.3 * sx, 0.18 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((0.31 * sx, 0.18 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[部分和 $S_19$])
})

#solution([1], level: "hatten", title: [部分和の平均をとると、飛び出しは消えるか], aim: [部分和とその平均を「重みをかけた積分」に直し、重みの符号から近づき方を読むこと。1点ごとの近さと2乗の誤差が、別のものさしであることを数で確かめること。], fuda: "10-1, 10-3, 10-4, 10-9", back: [第3節の複素フーリエ級数、第4節の「部分和はいちばんよい近似」とギブス現象、第9節の畳み込み（重みつきの平均）、第1節の1周期の積分])[
  #plan[
    部分和に係数の積分を入れると、$f$ に1つの関数（重み）をかけて積分した形になります。重みは等比級数の和なので、短い式にまとまります。平均 $A_N$ の重みは、部分和の重みを平均すれば求められます。

    (2) では、重みの符号を見ます。重みがいつも0以上で、合計が決まっていれば、重みつきの平均は、もとの値の範囲からはみ出しません。

    (3) は、$A_N$ も $n <= N - 1$ の部品の線形結合であることに注目します。$f - S_(N - 1)$ はこれらの部品に直交するので、三平方の定理で2つの誤差を比べられます。
  ]
  #solve[
    #strong[(1)]　係数の式は、積分の変数を $s$ と書くと、次のとおりです。
    $ c_n = 1 / (2 pi) integral_(-pi)^pi f(s) upright(e)^(-ii n s) dif s $
    これを $S_N$ に入れます。有限個の和なので、和を積分の中に入れられます。
    $ S_N (x) = 1 / (2 pi) integral_(-pi)^pi f(s) [sum_(n = -N)^N upright(e)^(ii n (x - s))] dif s $

    問題の形に合わせて、$u = x - s$ と置換します。$u$ の区間は $x - pi$ から $x + pi$ までになりますが、被積分関数は $u$ についても周期 $2 pi$ です。1周期の積分はどこから始めても同じなので、区間を $-pi$ から $pi$ までに直せます。したがって、重みは次の和です。
    $ D_N (u) = sum_(n = -N)^N upright(e)^(ii n u) $

    この和は、はじめの項が $upright(e)^(-ii N u)$、公比が $upright(e)^(ii u)$、項の数が $2 N + 1$ の等比級数です。$u != 0$ なら
    $ D_N (u) = upright(e)^(-ii N u) (1 - upright(e)^(ii (2 N + 1) u)) / (1 - upright(e)^(ii u)) $
    です。分子と分母の指数を左右対称にするため、両方に $upright(e)^(-ii u \/ 2)$ をかけます。
    $ D_N (u) = (upright(e)^(-ii (N + 1 \/ 2) u) - upright(e)^(ii (N + 1 \/ 2) u)) / (upright(e)^(-ii u \/ 2) - upright(e)^(ii u \/ 2)) = (sin (N + 1 \/ 2) u) / (sin (u \/ 2)) $
    2つ目の等号では、$upright(e)^(-ii theta) - upright(e)^(ii theta) = -2 ii sin theta$ を分子と分母の両方に使い、$-2 ii$ を約分しました。$u = 0$ では、どの項も1なので $D_N (0) = 2 N + 1$ で、$u -> 0$ の極限と一致します。

    次に $K_N$ を求めます。$A_N$ は $S_0$ から $S_(N - 1)$ までの平均なので、重みも平均になります。
    $ K_N (u) = 1 / N sum_(j = 0)^(N - 1) D_j (u) = 1 / (N sin (u \/ 2)) sum_(j = 0)^(N - 1) sin (j + 1 / 2) u $
    この和を求めるために、積を和に直す式を使います。
    $ 2 sin (j + 1 / 2) u dot sin u / 2 = cos j u - cos (j + 1) u $
    $j = 0$ から $N - 1$ まで足すと、となりどうしが打ち消し合って、両端だけが残ります。
    $ 2 sin u / 2 sum_(j = 0)^(N - 1) sin (j + 1 / 2) u = 1 - cos N u = 2 sin^2 (N u) / 2 $
    両辺を $2 sin (u \/ 2)$ で割って、$K_N$ の式に入れます。
    $ K_N (u) = 1 / N [(sin (N u \/ 2)) / (sin (u \/ 2))]^2 $
    $u = 0$ では、$D_j (0) = 2 j + 1$ の平均で $K_N (0) = N$ です。これも $u -> 0$ の極限と一致します。

    #kotae[$D_N (u) = (sin (N + 1 \/ 2) u) \/ (sin (u \/ 2))$、$K_N (u) = [sin (N u \/ 2) \/ sin (u \/ 2)]^2 \/ N$。$u = 0$ では、それぞれ $2 N + 1$、$N$。]

    #strong[(2)]　$K_N$ の性質を2つ使います。1つ目は、2乗の形なので、いつも $K_N (u) >= 0$ であることです。

    2つ目は、積分の値です。$upright(e)^(ii n u)$ を1周期で積分すると、$n != 0$ では0、$n = 0$ では $2 pi$ です。だから、どの $D_j$ の積分も $2 pi$ で、その平均である $K_N$ の積分も同じ値です。
    $ integral_(-pi)^pi K_N (u) dif u = 2 pi $

    この2つから、$A_N$ の大きさを上からおさえます。$K_N >= 0$ なので、絶対値を積分の中に入れても、重みは $K_N$ のままです。
    $ abs(A_N (x)) <= 1 / (2 pi) integral_(-pi)^pi abs(f(x - u)) K_N (u) dif u <= M / (2 pi) integral_(-pi)^pi K_N (u) dif u = M $
    四角い波なら $M = 1$ なので、$A_N$ はどこでも1をこえません。飛び出しは、どの $N$ でも起こりません。

    次に、$f$ が $x$ で連続だとして、$A_N (x) -> f(x)$ を示します。重みの積分が $2 pi$ なので、$f(x)$ も同じ重みの積分で書けて、差は次のようになります。
    $ A_N (x) - f(x) = 1 / (2 pi) integral_(-pi)^pi [f(x - u) - f(x)] K_N (u) dif u $
    どんなに小さな正の数 $epsilon$ を選んでも、$f$ は $x$ で連続なので、ある $d$（$0 < d < pi$）をとると、$abs(u) < d$ では $abs(f(x - u) - f(x)) < epsilon$ です。積分を、近くと遠くに分けます。

    - 近く（$abs(u) < d$）：差が $epsilon$ より小さく、重みの積分は $2 pi$ 以下なので、この部分の大きさは $epsilon$ 以下です。
    - 遠く（$d <= abs(u) <= pi$）：$abs(f(x - u) - f(x)) <= 2 M$ です。重みは、分子の $sin^2$ が1以下、分母が $sin^2 (d \/ 2)$ 以上なので、$K_N (u) <= 1 \/ [N sin^2 (d \/ 2)]$ です。区間の長さは $2 pi$ をこえないので、この部分の大きさは次の値以下です。
      $ 1 / (2 pi) times 2 M times 1 / (N sin^2 (d \/ 2)) times 2 pi = (2 M) / (N sin^2 (d \/ 2)) $

    $N -> infinity$ で、遠くの部分は0に近づきます。残る差は $epsilon$ 以下で、$epsilon$ はいくらでも小さく選べるので、$A_N (x) -> f(x)$ です。

    部分和の重み $D_N$ も、積分は $2 pi$ です。それでも同じ議論ができないのは、次の2つのためです。

    - $D_N$ は負にもなります（たとえば $pi \/ (N + 1 \/ 2) < u < 2 pi \/ (N + 1 \/ 2)$ のところ）。絶対値を積分の中に入れると、重みは $abs(D_N)$ に変わり、その積分は $2 pi$ より大きくなります。$abs(S_N (x)) <= M$ は出てきません。
    - 遠くの $u$ で、$D_N$ は小さくなりません。$N$ を大きくしても、細かく振動するだけで、振れの大きさは $1 \/ abs(sin (u \/ 2))$ のままです。

    実際に、四角い波の部分和は、飛ぶ点の近くで約1.18まで飛び出します。

    #kotae[$K_N >= 0$ と $integral_(-pi)^pi K_N dif u = 2 pi$ から $abs(A_N) <= M$。遠くの重みは $1 \/ N$ で小さくなるので、連続な点で $A_N -> f$。$D_N$ は負にもなり、遠くでも小さくならないので、この議論は使えない。]

    #strong[(3)]　まず、$A_N$ の係数を求めます。$n$ 番目の部品（$n <= N - 1$）は、$S_0$ から $S_(N - 1)$ までの $N$ 個のうち、$S_n$ から後の $N - n$ 個に含まれます。だから、平均した係数は $b_n$ の $(N - n) \/ N$ 倍です。
    $ A_N (x) = sum_(n = 1, 3, dots, N - 1) (1 - n / N) b_n sin n x $

    $S_(N - 1)$ との差をとると、$n$ と $b_n = 4 \/ (pi n)$ の $n$ が打ち消し合って、どの部品も同じ大きさになります。
    $ S_(N - 1) (x) - A_N (x) = sum_(n = 1, 3, dots, N - 1) n / N dot 4 / (pi n) sin n x = 4 / (pi N) sum_(n = 1, 3, dots, N - 1) sin n x $

    $f - S_(N - 1)$ は $n <= N - 1$ のすべての部品に直交するので、$S_(N - 1) - A_N$ とも直交します。$f - A_N = (f - S_(N - 1)) + (S_(N - 1) - A_N)$ に、三平方の定理を使います。
    $ abs(f - A_N)^2 = abs(f - S_(N - 1))^2 + abs(S_(N - 1) - A_N)^2 $
    ここで $abs(g)^2$ は、$g^2$ を1周期で積分した値です。$sin n x$ の大きさの2乗は $pi$ で、1から $N - 1$ までの奇数は $N \/ 2$ 個なので（$N$ は偶数）
    $ abs(S_(N - 1) - A_N)^2 = (4 / (pi N))^2 times pi times N / 2 = 8 / (pi N) $
    です。$A_N$ の誤差は、$S_(N - 1)$ の誤差より、ちょうど $8 \/ (pi N)$ だけ大きくなります。

    次に、$S_(N - 1)$ の誤差 $E$ を見積もります。使わなかった $n >= N + 1$ の奇数の部品の分なので、パーセバルの等式から次の和です。
    $ E = pi sum_(n = N + 1, N + 3, dots) b_n^2 = 16 / pi sum_(n = N + 1, N + 3, dots) 1 / n^2 $

    $1 \/ x^2$ は減っていく関数なので、幅2の区間の積分で、1つの項を下と上からはさめます。
    $ 1 / 2 integral_n^(n + 2) (dif x) / x^2 < 1 / n^2 < 1 / 2 integral_(n - 2)^n (dif x) / x^2 $
    $n = N + 1, N + 3, dots$ について足すと、区間がすき間なくつながります。左は $N + 1$ から、右は $N - 1$ から無限大までの積分になるので
    $ 1 / (2 (N + 1)) < sum_(n = N + 1, N + 3, dots) 1 / n^2 < 1 / (2 (N - 1)), quad "つまり" quad 8 / (pi (N + 1)) < E < 8 / (pi (N - 1)) $
    です。$N$ が大きければ、$E$ はほぼ $8 \/ (pi N)$ です。増えた分も $8 \/ (pi N)$ なので、$A_N$ の誤差 $E + 8 \/ (pi N)$ は、$E$ の約2倍です。上の不等式を使うと、倍率は $2 - 1 \/ N$ と $2 + 1 \/ N$ のあいだにあることもわかります。

    たとえば $N = 20$ では、$8 \/ (20 pi) approx 0.127$ です。$abs(f)^2 = 2 pi approx 6.28$ と比べると、$S_19$ の誤差は約2%、$A_20$ の誤差は約4%です。

    #zu([1], fig1, [四角い波（灰色）の、値が飛ぶ点 $x = 0$ のすぐ右。部分和 $S_19$（青）は約1.18まで飛び出す。部分和の平均 $A_20$（橙の破線）は1をこえないが、立ち上がりはゆるくなる。])

    図1を見ながら、まとめます。得るものは、飛び出しが消えることです。$A_N$ は、どの点でも1をこえません。失うものは、1周期全体で測った近さです。飛ぶ点の近くで立ち上がりがゆるくなり、2乗の誤差は約2倍になります。同じ部品を使うかぎり、2乗の誤差でいちばんよいのは、やはり部分和です。

    #kotae[$A_N$ の誤差のほうが、ちょうど $8 \/ (pi N)$ だけ大きい。$N$ が大きいとき、約2倍。飛び出しは消えるが、2乗の誤差は約2倍になる。]
  ]
  #verify(
    unit: [$u$ と $n$ には単位がないので、$D_N$ と $K_N$ にも単位がありません。だから、$S_N$ と $A_N$ の単位は $f$ と同じです。],
    limit: [$N = 1$ では、$A_1 = S_0 = c_0$ で、$f$ の平均です。$K_1 (u) = 1$ となって、重みのない平均の式に戻ります。$N -> infinity$ では、$S_(N - 1)$ の誤差も $A_N$ の誤差も0に近づきます。],
    number: [$N = 2$ で直接確かめます。$S_1 = (4 \/ pi) sin x$、$A_2 = (S_0 + S_1) \/ 2 = (2 \/ pi) sin x$ です。四角い波を $alpha sin x$ で近似した2乗の誤差は、展開して積分すると $2 pi - 8 alpha + pi alpha^2$ です。$alpha = 4 \/ pi$ では $2 pi - 16 \/ pi$、$alpha = 2 \/ pi$ では $2 pi - 12 \/ pi$ になります。差は $4 \/ pi$ で、$8 \/ (pi N)$ に $N = 2$ を入れた値と一致します。],
  )
  #pitfall[
    - (2) で、$D_N$ の積分も $2 pi$ だから $abs(S_N) <= M$ だとする誤り：絶対値を積分の中に入れると、重みは $D_N$ ではなく $abs(D_N)$ になります。四角い波で「部分和も1をこえない」という結論になり、約1.18まで飛び出すことと合わないので、気づけます。
    - (3) で、「平均したほうがなめらかだから、2乗の誤差も小さい」とする誤り：$A_N$ は $n <= N - 1$ の部品の線形結合で、その中で2乗の誤差がいちばん小さいのは $S_(N - 1)$ です。$N = 20$ では約2%が約4%に増えます。
    - (3) で、$n$ 番目の部品を含む部分和の数を、1つ多く数えて $N - n + 1$ 個とする誤り：小さい $N$ で試すとわかります。$N = 2$ なら、$sin x$ の係数が $b_1$ のままになり、$A_2 = S_1$ となります。本当は $A_2 = (S_0 + S_1) \/ 2 = S_1 \/ 2$ なので、気づけます。
  ]
  #further[
    立ち上がりのゆるさも、数で比べられます。$x = 0$ での傾きは、$S_(N - 1)$ が $2 N \/ pi$、$A_N$ が $N \/ pi$ で、平均をとると、ちょうど半分になります（$N$ は偶数。どちらも、級数を項ごとに微分して $x = 0$ とおくと求められます）。
  ]
]
