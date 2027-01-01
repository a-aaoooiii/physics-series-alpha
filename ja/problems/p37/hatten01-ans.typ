#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1 (a)：いちばん低い2つの並び方と、隣どうしの積 τ。(b)：<σσ'> = sinh(βJ1)/√(sinh²(βJ1) + e^(−4βJ2))。J2/J1 = −0.3, −0.5, −0.8
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let row(y, pat) = {
    let n = pat.len()
    for (k, s) in pat.enumerate() {
      let x = k * 0.56
      let col = if s > 0 { c.blue } else { c.orange }
      line((x, y - 0.21 * s), (x, y + 0.21 * s), stroke: 1.1pt + col, mark: (end: ">", fill: col, scale: 0.45))
      if k < n - 1 {
        let same = s == pat.at(k + 1)
        content((x + 0.28, y - 0.48), anchor: "center", lab(size: 8.5pt, fill: if same { c.sub } else { c.red })[#if same [$+$] else [$-$]])
      }
    }
  }
  row(2.45, (1, 1, 1, 1, 1, 1, 1, 1))
  row(0.8, (1, 1, -1, -1, 1, 1, -1, -1))
  content((-0.25, 3.0), anchor: "west", lab(size: 8.5pt)[$J_2 > -J_1 \/ 2$])
  content((-0.25, 1.35), anchor: "west", lab(size: 8.5pt)[$J_2 < -J_1 \/ 2$])
  content((-0.2, 1.97), anchor: "east", lab(size: 8.5pt)[$tau$])
  content((-0.2, 0.32), anchor: "east", lab(size: 8.5pt)[$tau$])
  content((1.96, -0.45), anchor: "north", lab(size: 8pt)[(a)　いちばん低い並び方])
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let sy = 2.5
  let g(r) = t => calc.sinh(1 / t) / calc.sqrt(calc.pow(calc.sinh(1 / t), 2) + calc.exp(-4 * r / t))
  xy-axes(x0: 0, x1: 2, y0: 0, y1: 1, sx: sx, sy: sy, xt: (1, 2), yt: (0.5, 1), xl: [$k_upright(B) T \/ J_1$], yl: [$chevron.l sigma_i sigma_(i + 1) chevron.r$])
  line((0, sy / calc.sqrt(5)), (0.35 * sx, sy / calc.sqrt(5)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  fplot(g(-0.3), 0.04, 2.05, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.2pt))
  fplot(g(-0.5), 0.04, 2.05, sx: sx, sy: sy, n: 160, stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  fplot(g(-0.8), 0.04, 2.05, sx: sx, sy: sy, n: 160, stroke: (paint: c.green, thickness: 1.2pt, dash: "dash-dotted"))
  content((0.62 * sx, 0.86 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$J_2 = -0.3 J_1$])
  content((0.40 * sx, 0.315 * sy), anchor: "west", lab(size: 8.5pt, fill: c.red)[$-0.5 J_1$])
  content((0.62 * sx, 0.075 * sy), anchor: "west", lab(size: 8.5pt, fill: c.green)[$-0.8 J_1$])
  content((1.0 * sx, -0.62), anchor: "north", lab(size: 8pt)[(b)　隣どうしの積の平均])
})
#let fig1 = grid(columns: (auto, auto), column-gutter: 24pt, align: bottom, fig1a, fig1b)

#solution([1], level: "hatten", title: [2つ先の隣とも相互作用する鎖], aim: [変数を置きかえて、解き方を知っている模型に直すこと。$T -> 0$ に残るエントロピーを、自由エネルギーと数え上げの2通りで出すこと。], fuda: "37-3, 37-4, 35-4", back: [第3節のイジング模型のエネルギー、第4節の転送行列と隣どうしの積、第35巻のボルツマンのエントロピー])[
  #plan[
    向きは2回かけると1なので、$sigma_i sigma_(i + 2) = (sigma_i sigma_(i + 1))(sigma_(i + 1) sigma_(i + 2))$ と書けます。そこで、隣どうしの積 $tau_i = sigma_i sigma_(i + 1)$ を新しい変数にすると、2つ先との相互作用が、隣り合う $tau$ どうしの相互作用に変わります。

    $J_1$ は $tau$ にかかる磁場の役をするので、磁場の中の、隣どうしだけのイジング模型として、転送行列で解けます。(1) は、隣り合う $tau$ の組ごとにエネルギーを分けて、下限を出します。(3) は、低温の極限と、許される $tau$ の並べ方の数を比べます。
  ]
  #solve[
    #strong[(1)]　$sigma_(i + 1)^2 = 1$ なので、2つ先との積は、あいだの向きを2回はさんで
    $ sigma_i sigma_(i + 2) = (sigma_i sigma_(i + 1)) (sigma_(i + 1) sigma_(i + 2)) = tau_i tau_(i + 1), quad tau_i = sigma_i sigma_(i + 1) $
    と書けます。$tau_i$ は、隣どうしが同じ向きなら $+1$、逆向きなら $-1$ です。エネルギーは、$tau$ だけで書けます。
    $ E = -J_1 sum_i tau_i - J_2 sum_i tau_i tau_(i + 1) $

    下限を出すために、$-J_1 tau_i$ を、両隣の組に半分ずつ分けます。すると、$E$ は、隣り合う $tau$ の組ごとのエネルギー
    $ e(tau, tau') = -J_1 / 2 (tau + tau') - J_2 tau tau' $
    の和になります。値は3種類です。
    $ e(+, +) = -J_1 - J_2, quad e(+, -) = e(-, +) = J_2, quad e(-, -) = J_1 - J_2 $

    $e(-, -)$ は $e(+, +)$ より $2 J_1$ だけ高いので、いちばん低くなることはありません。残りの2つを比べると、$-J_1 - J_2 < J_2$ となるのは $J_2 > -J_1 \/ 2$ のときです。

    $E$ は $N$ 個の組の和なので、どんな並び方でも、$N$ と「いちばん低い $e$」の積より低くはなりません。あとは、すべての組がいちばん低い $e$ をとる並び方があることを言えば十分です。

    - $J_2 > -J_1 \/ 2$ のとき：$tau$ がすべて $+1$ なら、すべての組が $e(+, +)$ です。向きは全部そろい、上と下の2通りがあります。
    - $J_2 < -J_1 \/ 2$ のとき：$tau$ が $+$ と $-$ を交互にとれば、すべての組が $e(+, -)$ か $e(-, +)$ です。向きは、↑↑↓↓ のくり返しになります（図1(a)）。始まりの位置をずらした4通りがあります。
    - ちょうど $J_2 = -J_1 \/ 2$ のとき：$e(+, +)$ と $e(+, -)$ が、どちらも $-J_1 \/ 2$ です。上の2種類のほかにも、同じ低さの並び方がたくさんあります（(3) で数えます）。

    #zu([1], fig1, [(a) いちばん低い並び方と、隣どうしの積 $tau$（赤が $-1$）。(b) (2) で求める $chevron.l sigma_i sigma_(i + 1) chevron.r$。$T -> 0$ で、上から順に $1$、$1 \/ sqrt(5)$、$0$ に近づく。])

    #kotae[$J_2 > -J_1 \/ 2$ では全部そろい、1個あたり $-J_1 - J_2$。\ $J_2 < -J_1 \/ 2$ では ↑↑↓↓ のくり返しで、1個あたり $J_2$。\ $J_2 = -J_1 \/ 2$ では、どちらも同じ $-J_1 \/ 2$ で、ほかの並び方もある。]

    #strong[(2)]　$sigma_1$ と、すべての $tau_i$ を決めると、すべての向きが決まります。逆に、$tau$ の1つの並びには、$sigma_1 = plus.minus 1$ の2通りの向きの並びが対応します。したがって、分配関数は、$tau$ についての和の2倍です。
    $ Z = 2 sum_({tau}) exp(beta J_1 sum_i tau_i + beta J_2 sum_i tau_i tau_(i + 1)) $
    この和は、相互作用の強さが $J_2$、磁場の項 $h$ が $J_1$ の、隣どうしだけのイジング模型の分配関数です。

    (1) と同じように $J_1$ の項を両隣の組に半分ずつ分けると、組ごとの因子は $ee^(-beta e(tau, tau'))$ で、転送行列は次の形です（1行目と1列目が $+1$）。
    $ cal(T) = mat(ee^(beta (J_2 + J_1)), ee^(-beta J_2); ee^(-beta J_2), ee^(beta (J_2 - J_1))) $
    固有方程式は、トレースが $2 ee^(beta J_2) cosh beta J_1$、行列式が $ee^(2 beta J_2) - ee^(-2 beta J_2)$ なので
    $ lambda^2 - 2 ee^(beta J_2) cosh (beta J_1) lambda + ee^(2 beta J_2) - ee^(-2 beta J_2) = 0 $
    です。大きいほうの解は、$cosh^2 beta J_1 - 1 = sinh^2 beta J_1$ を使って、次のようになります。
    $ lambda_1 = ee^(beta J_2) cosh beta J_1 + sqrt(ee^(2 beta J_2) sinh^2 beta J_1 + ee^(-2 beta J_2)) $

    $N$ が大きいと、$Z$ のうち $N$ とともに大きくなる部分は $lambda_1^N$ です。はじめの2や、両端の因子は、$ln Z$ を $N$ で割ると0に近づきます。1個あたりの自由エネルギーは $f = -k_upright(B) T ln lambda_1$ です。

    $chevron.l tau chevron.r$ は、磁場の項での微分から求まります。$x = beta J_1$、$lambda_1$ の根号を $S$ とおくと
    $ (partial lambda_1) / (partial x) = ee^(beta J_2) sinh x + (ee^(2 beta J_2) sinh x cosh x) / S = (ee^(beta J_2) sinh x) / S (S + ee^(beta J_2) cosh x) $
    です。最後のかっこの中は、ちょうど $lambda_1$ です。$lambda_1$ で割って
    $ chevron.l sigma_i sigma_(i + 1) chevron.r = chevron.l tau chevron.r = (partial ln lambda_1) / (partial x) = (ee^(beta J_2) sinh beta J_1) / S = (sinh beta J_1) / sqrt(sinh^2 beta J_1 + ee^(-4 beta J_2)) $
    です。最後の等号では、分子と分母を $ee^(beta J_2)$ で割りました。グラフは図1(b) です。

    #kotae[$f = -k_upright(B) T ln [ee^(beta J_2) cosh beta J_1 + sqrt(ee^(2 beta J_2) sinh^2 beta J_1 + ee^(-2 beta J_2))]$、\ $chevron.l sigma_i sigma_(i + 1) chevron.r = sinh beta J_1 \/ sqrt(sinh^2 beta J_1 + ee^(-4 beta J_2))$。]

    #strong[(3)]　#strong[低温の極限]　$J_2 = -J_1 \/ 2$ を入れます。$x = beta J_1$ と書くと
    $ lambda_1 = ee^(-x \/ 2) cosh x + sqrt(ee^(-x) sinh^2 x + ee^x) $
    です。$T -> 0$ では $x -> infinity$ で、$cosh x$ も $sinh x$ も $ee^x \/ 2$ に近づきます。そこで
    $ lambda_1 approx 1 / 2 ee^(x \/ 2) + sqrt(1 / 4 ee^x + ee^x) = ee^(x \/ 2) (1 + sqrt(5)) / 2 $
    です。落とした項は、残した項の $ee^(-2 x)$ 倍ほどで、$T -> 0$ で急に小さくなります。

    対数をとって $-k_upright(B) T$ をかけます。$k_upright(B) T x = J_1$ なので
    $ f approx -J_1 / 2 - k_upright(B) T ln (1 + sqrt(5)) / 2 $
    です。第1項は、$e(+, +) = e(+, -) = -J_1 \/ 2$ という、いちばん低いエネルギーです。エントロピーは $s = -partial f \/ partial T$ なので、第2項の $T$ の係数が残ります。
    $ s -> k_upright(B) ln (1 + sqrt(5)) / 2 $

    数値を求めます。$1.618 = 1.6 times 1.011$ と分けると、$ln 1.011 approx 0.011$ が使えます。
    $ ln (1 + sqrt(5)) / 2 = ln 1.618 approx 0.470 + 0.011 = 0.481 $
    1 mol あたりでは、$8.314 times 0.481 approx 4.0$~J/(mol·K) です。

    相関は、$sinh x approx ee^x \/ 2$ と $ee^(-4 beta J_2) = ee^(2 x)$ を (2) の式に入れます。分子と分母の $ee^x$ が約分で消えます。
    $ chevron.l sigma_i sigma_(i + 1) chevron.r -> (1 \/ 2) / sqrt(1 \/ 4 + 1) = 1 / sqrt(5) approx 0.45 $

    #strong[直接数える]　$J_2 = -J_1 \/ 2$ では、$e(+, +)$ と $e(+, -)$ が等しく、$e(-, -)$ だけが高くなります。したがって、いちばん低い並び方は、「$tau = -1$ が2つ続かない」すべての並び方です。

    $n$ 個の $tau$ の、このような並べ方の数を $a_n$ とします。最後が $+1$ なら、その前の $n - 1$ 個は自由に選べて、$a_(n - 1)$ 通りです。最後が $-1$ なら、1つ前は $+1$ と決まり、その前の $n - 2$ 個が $a_(n - 2)$ 通りです。したがって
    $ a_n = a_(n - 1) + a_(n - 2), quad a_1 = 2, quad a_2 = 3 $
    で、$a_n$ は $2, 3, 5, 8, 13, dots$ と増えます。

    $n$ が大きいときの増え方を調べるため、$a_n = r^n$ を入れて $r^(n - 2)$ で割ると、$r^2 = r + 1$ です。解は $r = (1 plus.minus sqrt(5)) \/ 2$ で、$a_n$ は、2つの解の $n$ 乗を定数倍して足したものです。マイナスのほうは大きさが1より小さいので、$n$ とともに消えます。

    したがって $a_n$ は $((1 + sqrt(5)) \/ 2)^n$ に比例して増えます。向きの並びの数は、この2倍です。ボルツマンのエントロピー $S = k_upright(B) ln W$ を個数で割ると、2倍の分は消えて、$k_upright(B) ln ((1 + sqrt(5)) \/ 2)$ が残ります。自由エネルギーから出した値と同じです。

    #kotae[1個あたり $k_upright(B) ln ((1 + sqrt(5)) \/ 2) = 0.48 k_upright(B)$、1 mol あたり 4.0 J/(mol·K)。相関は $1 \/ sqrt(5) = 0.45$。数え上げ（$tau = -1$ が2つ続かない並べ方）とも一致する。]
  ]
  #verify(
    unit: [$beta J_1$ と $beta J_2$ は、エネルギーどうしの比で単位がありません。$lambda_1$ も単位のない数なので、$f$ は $k_upright(B) T$ と同じエネルギー、$s$ は $k_upright(B)$ と同じ J/K です。],
    limit: [$J_2 = 0$ では $lambda_1 = 2 cosh beta J_1$、相関は $tanh beta J_1$ で、隣どうしだけの鎖にもどります。$J_1 -> 0$ では $lambda_1 = 2 cosh beta J_2$ です。偶数番目どうし、奇数番目どうしの、互いに無関係な2本の鎖になるので、1個あたりは、相互作用が $J_2$ のふつうの鎖と同じです。],
    number: [(3) の相関を、数え上げでも確かめます。9個の $tau$ の並べ方は $a_9 = 89$ 通りです。真ん中が $-1$ なら、その両隣は $+1$ で、残りの左右3個ずつは $a_3^2 = 25$ 通りです。真ん中の平均は $1 - 2 times 25 \/ 89 = 0.44$ で、$1 \/ sqrt(5) = 0.45$ に近い値です。],
  )
  #pitfall[
    #slip([(1) で、「全部そろう」と「1つおきに逆向き」だけを比べる], [1つおきに逆向きの並び方は1個あたり $J_1 - J_2$ で、いつも、全部そろうより $2 J_1$ だけ高くなります。すると、$J_2$ がどんなに負でも全部そろうことになります。2つの間隔の組を両方とも考えると、周期が4つの並び方のほうが低くなります。], [$J_2 = -J_1$ で、全部そろう並び方の1個あたりは $0$、↑↑↓↓ は $-J_1$ です。4個分を書いて足すと気づけます。])
    #slip([(3) で、隣り合う $tau$ の4通りのうち3通りが許されるから、1個あたり $2 times 3 \/ 4 = 1.5$ 通りとする], [組どうしは、間の $tau$ を共有しているので、独立ではありません。エントロピーは $k_upright(B) ln 1.5 = 0.41 k_upright(B)$ になり、少なすぎます。], [$n = 3$ で試すと、$8 times (3 \/ 4)^2 = 4.5$ 通りとなり、数えた5通りと合いません。])
    #slip([(3) で、「温度0ではエネルギーが最低なので、エントロピーは0」とする], [エネルギーが最低の並び方が1通りか、$N$ によらない数なら0です。ここでは、その数が $N$ とともに指数関数的に増えます。], [4個の $tau$ でも8通りあります。並べ方を書き出すと気づけます。])
  ]
  #further[
    エントロピーが0にならないのは、$J_2$ がちょうど $-J_1 \/ 2$ のときだけです。わずかでもずれると、$k_upright(B) T$ が $abs(J_1 + 2 J_2)$ よりずっと小さい温度で、エントロピーは0へ向かいます。それより上で、$J_1 \/ k_upright(B)$ よりは十分低い温度では、分かれ目ちょうどのときと同じ $0.48 k_upright(B)$ の近くに、いったんとどまります。実際の物質で熱力学第三法則が成り立つことと、ぶつかりません。
  ]
]
