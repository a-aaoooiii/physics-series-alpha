#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：いちばん低い基準振動の形。X1 = √x J_{1/3}((2/3)√Λ1 x^{3/2}) を、級数（x·Σ(−1)^k (s/2)^{2k}/(k!(4/3)_k)）で描き、高さを1にそろえる。Λ1 = 18.956。最大は x = 0.568L
#let x1shape(q) = {
  let s2 = 18.95627 * q * q * q / 9   // (s/2)² = Λ x³/9
  let term = 1.0
  let sum = 0.0
  for k in range(0, 30) {
    sum += term
    term = -term * s2 / ((k + 1) * (k + 4 / 3))
  }
  q * sum
}
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 7.0
  let sy = 2.0
  let st = (paint: c.sub, thickness: 0.5pt)
  // 線密度（下に、太さで表す）
  line((0, -0.95), (sx, -0.72), (sx, -1.18), close: true, fill: c.line, stroke: none)
  content((sx + 0.12, -0.95), anchor: "west", lab(size: 8pt, fill: c.sub)[線密度])
  line((-0.15, 0), (1.08 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.08 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x \/ L$])
  content((0, 1.15 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$X$])
  for k in (0.5, 1) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  let top = x1shape(0.56817)
  fplot(q => calc.sin(calc.pi * q), 0, 1, sx: sx, sy: sy, n: 100, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(q => x1shape(q) / top, 0, 1, sx: sx, sy: sy, n: 100, stroke: (paint: c.blue, thickness: 1.3pt))
  line((0.568 * sx, 0), (0.568 * sx, sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  content((0.8 * sx, 0.86 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[この弦（山は $0.57 L$）])
  content((0.24 * sx, 0.78 * sy), anchor: "south-east", lab(size: 8pt, fill: c.orange)[一様な弦])
})

#solution([1], level: "hatten", title: [太さが変わる弦の、いちばん低い音], aim: [変数を置きかえて知っている方程式に直し、端の条件で解を選ぶこと。グリーン関数の積分から固有値の逆数の和を出し、固有値を求めずに上下からはさむこと。], fuda: "27-2, 27-3, 27-5, 27-8", back: [第2節の、線密度が重みになる弦、第3節のベッセルの方程式とノイマン関数、第5節の弦のグリーン関数、第8節のグリーン関数を固有関数の和で書く式])[
  #plan[
    (1) では、$X$ の方程式を $s$ での微分に書きかえ、ベッセルの方程式と係数を比べます。解は2つあるので、左の端の条件でどちらを使うかを決めます。

    (2) では、グリーン関数を $X_n$ の和で書くと、係数に $1 \/ Lambda_n$ が入ります。重み $rho$ をかけて積分すると、直交性で $1 \/ Lambda_n$ や $1 \/ Lambda_n^2$ の和だけが残ります。一方、$G$ の形はわかっているので、同じ積分は多項式の計算で求まります。

    (3) は、和のすべての項が正であることと、$Lambda_n >= Lambda_1$ を使います。
  ]
  #solve[
    #strong[(1)]　弦の運動方程式 $rho partial^2 u \/ partial t^2 = T partial^2 u \/ partial x^2$ に $u = X cos omega t$ を入れると、次の式になります（′ は $x$ での微分です）。
    $ X'' + kappa^2 x X = 0, quad kappa^2 = (rho_1 omega^2) / (T L) $

    $s = b x^(3 \/ 2)$（$b$ は、あとで選ぶ正の定数）とおきます。$dif s \/ upright(d) x = (3 b \/ 2) sqrt(x)$ なので、$X = sqrt(x) v(s)$ を1回微分すると次のとおりです。
    $ X' = 1 / 2 x^(-1 \/ 2) v + (3 b) / 2 x (dif v) / (dif s) $
    もう1回微分します。$upright(d) v \/ upright(d) s$ の係数は、1つ目の項から $(1 \/ 2)(3 b \/ 2)$、2つ目の項から $3 b \/ 2$ が出て、合わせて $9 b \/ 4$ です。
    $ X'' = -1 / 4 x^(-3 \/ 2) v + (9 b) / 4 (dif v) / (dif s) + (9 b^2) / 4 x^(3 \/ 2) (dif^2 v) / (dif s^2) $
    これを $X'' + kappa^2 x X = 0$ に入れ、全体に $(4 \/ 9) x^(3 \/ 2)$ をかけます。$b x^(3 \/ 2) = s$、$b^2 x^3 = s^2$ と書けるので、次の形にまとまります。
    $ s^2 (dif^2 v) / (dif s^2) + s (dif v) / (dif s) + ((4 kappa^2) / (9 b^2) s^2 - 1 / 9) v = 0 $
    $b = 2 kappa \/ 3$ と選ぶと、$s^2$ の係数が1になり、次数 $nu = 1 \/ 3$ のベッセルの方程式です。

    #strong[端の条件]　解は、$J_(1 \/ 3) (s)$ と、もう1つの解 $N_(1 \/ 3) (s)$ の重ね合わせです。$s$ が小さいとき、$J_(1 \/ 3)$ は $s^(1 \/ 3)$ に、$N_(1 \/ 3)$ は $s^(-1 \/ 3)$ に比例します。$s^(1 \/ 3)$ は $sqrt(x)$ に比例するので、$sqrt(x)$ をかけた $X$ は、左の端の近くで次のようにふるまいます。
    $ sqrt(x) J_(1 \/ 3) (s) prop sqrt(x) sqrt(x) = x, quad quad sqrt(x) N_(1 \/ 3) (s) prop sqrt(x) / sqrt(x) = 1 $
    どちらも有限ですが、$x = 0$ で0になるのは $J_(1 \/ 3)$ のほうです。左の端を止めているので、$N_(1 \/ 3)$ は使えません。

    右の端では $J_(1 \/ 3) (2 kappa L^(3 \/ 2) \/ 3) = 0$ なので、$2 kappa L^(3 \/ 2) \/ 3 = alpha_n$ です。$kappa^2 L^3 = rho_1 L^2 omega^2 \/ T = Lambda$ なので、$2 sqrt(Lambda_n) \/ 3 = alpha_n$ となります。

    #kotae[次数は $1 \/ 3$。$X_n = sqrt(x) thin J_(1 \/ 3) (alpha_n (x \/ L)^(3 \/ 2))$（とその定数倍）、$Lambda_n = 9 alpha_n^2 \/ 4$。]

    #strong[(2)]　$X_n$ の方程式 $-T X'' = omega^2 rho X$ は、重みが $w = rho$、固有値が $lambda = omega^2$ の、固有値の問題です。一方、$G$ は $-T partial^2 G \/ partial x^2 = delta(x - x')$ を満たします。これは $lambda = 0$ のグリーン関数なので、固有関数の和で次のように書けます。
    $ G(x, x') = sum_n (X_n (x) X_n (x')) / (N_n omega_n^2), quad N_n = integral_0^L X_n^2 rho dif x $

    #strong[1つ目の和]　$x' = x$ とおき、$rho(x)$ をかけて積分します。各項の分子の積分は $N_n$ なので、$1 \/ omega_n^2$ だけが残ります。
    $ integral_0^L G(x, x) rho(x) dif x = sum_n 1 / omega_n^2 $

    #strong[2つ目の和]　$G^2$ に $rho(x) rho(x')$ をかけて、$x$ と $x'$ の両方で積分します。和の2乗なので、番号 $n$ と $m$ の二重の和になります。
    $ integral_0^L integral_0^L G^2 rho(x) rho(x') dif x dif x' = sum_n sum_m 1 / (N_n N_m omega_n^2 omega_m^2) (integral_0^L X_n X_m rho dif x)^2 = sum_n 1 / omega_n^4 $
    $x$ の積分と $x'$ の積分が同じ値なので2乗になり、直交性で $n = m$ の項の $N_n^2$ が残りました。

    #strong[$Lambda$ に直す]　$1 \/ Lambda_n = (T \/ (rho_1 L^2)) \/ omega_n^2$ です。$xi = x \/ L$、$xi' = x' \/ L$ とおくと、$G$ は $L \/ T$ に、$rho$ は $rho_1$ に、$dif x$ は $L$ に比例する部分がくくり出せて、定数はすべて消えます。
    $ S_1 = integral_0^1 xi (1 - xi) dot xi dif xi = 1 / 3 - 1 / 4 = 1 / 12 $

    $S_2$ では、$G^2 rho(x) rho(x')$ が $x$ と $x'$ を入れかえても同じなので、$xi < xi'$ の側だけを積分して2倍します。先に $xi$ で積分します。
    $ S_2 = 2 integral_0^1 xi' (1 - xi')^2 (integral_0^(xi') xi^2 dot xi dif xi) dif xi' = 1 / 2 integral_0^1 xi'^5 (1 - xi')^2 dif xi' $
    $(1 - xi')^2$ を展開して積分します。
    $ S_2 = 1 / 2 (1 / 6 - 2 / 7 + 1 / 8) = 1 / 2 dot (28 - 48 + 21) / 168 = 1 / 336 $

    #kotae[$S_1 = 1 \/ 12$、$S_2 = 1 \/ 336$。]

    #strong[(3)]　#strong[下限]　$omega_n^2 > 0$ なので、和の項はすべて正です。$S_2$ は、最初の項 $1 \/ Lambda_1^2$ より大きいので、$Lambda_1 > sqrt(336) approx 18.33$ です。$S_1 > 1 \/ Lambda_1$ からも $Lambda_1 > 12$ が出ますが、$S_2$ から出した下限のほうが大きく、よい下限です。

    #strong[上限]　どの $n$ でも $Lambda_n >= Lambda_1$ なので、$1 \/ Lambda_n^2 <= (1 \/ Lambda_1)(1 \/ Lambda_n)$ です。すべての $n$ で足すと $S_2 < S_1 \/ Lambda_1$ となり、上限が決まります。
    $ Lambda_1 < S_1 / S_2 = 336 / 12 = 28 $

    #strong[正しい値]　$Lambda_1 = (9 \/ 4) times 8.427 approx 18.96$ です。角振動数は $sqrt(Lambda)$ に比例するので、角振動数で比べます。下限は $sqrt(18.33 \/ 18.96) approx 0.983$ 倍で、2% 足りないだけです。上限は $sqrt(28 \/ 18.96) approx 1.22$ 倍で、22% も大きすぎます。

    #strong[理由]　下限で捨てたのは、$S_2$ の2番目からあとの項です。$1 \/ Lambda_n^2$ は $n$ とともにすばやく小さくなるので、捨てた分は最初の項の $Lambda_1^2 S_2 - 1 = 18.96^2 \/ 336 - 1 approx 0.07$ 倍しかありません。

    上限では、2番目からあとの項を、それぞれ $Lambda_n \/ Lambda_1$ 倍に大きくしました。その合計は、最初の項と比べると $Lambda_1 S_1 - 1 = 18.96 \/ 12 - 1 approx 0.58$ 倍もあります。$1 \/ Lambda_n$ はゆっくりしか小さくならないので、あとの項が大きく残ってしまいます。

    #strong[一様な弦]　全質量は $integral_0^L rho dif x = rho_1 L \/ 2$ なので、同じ全質量の一様な弦の線密度は $rho_1 \/ 2$ です。いちばん低い角振動数は $omega^2 = (T \/ (rho_1 \/ 2)) (pi \/ L)^2$ で、$Lambda = 2 pi^2 approx 19.74$ にあたります。$sqrt(18.96 \/ 19.74) approx 0.980$ なので、太さの変わる弦のほうが、振動数で 2% だけ低い音です。

    #zu([1], fig1, [いちばん低い基準振動の形を、高さをそろえて描いた。青の実線は、線密度が $x$ に比例する弦、橙の破線は、同じ全質量の一様な弦。下の三角形は、線密度の変わり方。山は、重い右の側へ少し寄る。])

    #kotae[$18.33 < Lambda_1 < 28$。正しい値は 18.96 で、下限のほうがずっと近い。$1 \/ Lambda_n^2$ の和では、2番目からあとの項が小さいから。同じ全質量の一様な弦（$2 pi^2 approx 19.74$）より、振動数で 2% 低い。]
  ]
  #verify(
    unit: [$rho_1 L^2 omega^2 \/ T$ は、(kg/m)·m²·(1/s²) を N で割ったもので、N $=$ kg·m/s² なので単位が消えます。$integral G rho dif x$ は (m/N)(kg/m)·m $=$ s² で、$1 \/ omega_n^2$ とそろいます。],
    limit: [$J_(1 \/ 3)$ の零点の間隔は、$n$ が大きいほど $pi$ に近づきます。$omega_n$ の間隔でいえば、$(3 pi \/ 2) sqrt(T \/ rho_1) \/ L$ です。これは、波が弦を片道進む時間 $integral_0^L sqrt(rho \/ T) dif x = (2 L \/ 3) sqrt(rho_1 \/ T)$ で $pi$ を割ったものです。一様な弦の、$omega_n$ の間隔と同じ決まり方です。],
    number: [$J_(1 \/ 3)$ の2番目の零点は 6.033 で、$Lambda_2 = 81.9$ です。$S_2$ のはじめの2項の和 $1 \/ 18.96^2 + 1 \/ 81.9^2 approx 0.002931$ は、$1 \/ 336 approx 0.002976$ の 98% をこえます。],
  )
  #pitfall[
    #slip([(1) で、「$x = 0$ で有限だから $J_(1 \/ 3)$ だけ」とする], [この弦では、$sqrt(x) N_(1 \/ 3)$ も $x = 0$ で有限です。$N$ を除くのは、「端を止めている」という条件です。], [答えの式は同じになるので、値では気づけません。$x -> 0$ での $X$ の値を、2つの解のそれぞれで調べると気づけます。])
    #slip([(2) の $S_2$ で、$xi < xi'$ の側だけを積分して、2倍を忘れる], [$x > x'$ の側にも、同じ大きさの積分があります。], [$S_2 = 1 \/ 672$ となり、下限は $sqrt(672) approx 25.9$ です。正しい値 18.96 が、下限より小さくなってしまいます。])
    #slip([(2) で、重み $rho$ をつけずに $integral G(x, x) dif x$ を計算する], [直交性は重み $rho$ つきなので、重みがないと $N_n$ が約分されません。], [$integral G(x, x) dif x = L^2 \/ (6 T)$ の単位は m²/N で、$1 \/ omega_n^2$ の s² とそろいません。])
  ]
  #further[
    $1 \/ Lambda_n^3$、$1 \/ Lambda_n^4$ の和も同じように作れて、べきを上げるほど、はさむ幅はせまくなります。また、$X'' + kappa^2 x X = 0$ の形の方程式は、一定の力を受ける粒子の波でも現れ、第43巻第9節「WKB近似と接続公式」で、折り返し点のまわりの解として使います。
  ]
]
