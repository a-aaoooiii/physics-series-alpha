#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：巻いた割合 θ(s) = (1/2)[1 + (s−1)/√((s−1)²+4ηs)]。η = 1（灰の破線）、0.01（橙）、1e−4（青）。横は s、0.5〜1.5
#let fig-helix = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 7.6
  let sy = 2.9
  let st = (paint: c.sub, thickness: 0.5pt)
  let X(s) = (s - 0.5) * sx
  let f(s, e) = 0.5 * (1 + (s - 1) / calc.sqrt((s - 1) * (s - 1) + 4 * e * s))
  line((0, 0), (X(1.55), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(1.55) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$])
  content((0, 1.15 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[巻いた割合 $theta.alt$])
  for (k, t) in ((0.5, [$0.5$]), (0.75, [$0.75$]), (1, [$1$]), (1.25, [$1.25$]), (1.5, [$1.5$])) {
    line((X(k), -0.06), (X(k), 0.06), stroke: st)
    content((X(k), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (k, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0, sy), (X(1.5), sy), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  curve(s => (X(s), f(s, 1) * sy), 0.5, 1.5, stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  curve(s => (X(s), f(s, 0.01) * sy), 0.5, 1.5, n: 200, stroke: (paint: c.orange, thickness: 1.2pt))
  curve(s => (X(s), f(s, 0.0001) * sy), 0.5, 1.5, n: 600, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((X(1), 0.5 * sy), radius: 0.06, fill: c.ink, stroke: none)
  content((X(1.12), 1.04 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$eta = 10^(-4)$])
  content((X(0.77), 0.26 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$eta = 0.01$])
  arr((X(0.775), 0.25 * sy), (X(0.865), 0.19 * sy), color: c.orange, w: 0.5pt, s: 0.3)
  content((X(1.28), 0.47 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$eta = 1$])
})

#solution([4], level: "hyojun", title: [鎖の分子がほどける：どこまで急になれるか], aim: [並び方の重みから、転送行列を自分で作ること。割合や区間の長さのような平均の量を、固有値の微分で出すこと。], fuda: "37-4, 9-1", back: [第4節の転送行列、自由エネルギーと磁化、第9巻第1節の固有値と固有方程式])[
  #plan[
    重みは、「1つ前の状態」と「次の状態」の組ごとの因子に分けられます。区間の始まりは、「ほどけた」の次が「巻いた」になるところです。そこで、行列を書けば、磁石の鎖と同じ方法が使えます。

    巻いた単位の数は、重みの中の $s$ の指数に、区間の数は $eta$ の指数に出ています。$s$ や $eta$ で微分すると、指数が前に出て、平均が求まります。
  ]
  #solve[
    #strong[(1)]　次の単位が「ほどけた」なら、前の状態によらず因子は1です。次が「巻いた」なら、前も巻いていれば $s$、前がほどけていれば、区間が新しく始まるので $eta s$ です。
    $ cal(T) = mat(s, 1; eta s, 1) $
    固有方程式 $det(cal(T) - lambda I) = 0$ は、$(s - lambda)(1 - lambda) - eta s = 0$ で、整理すると
    $ lambda^2 - (1 + s) lambda + s (1 - eta) = 0 $
    です。根号の中は
    $ (1 + s)^2 - 4 s (1 - eta) = (1 + s)^2 - 4 s + 4 eta s = (s - 1)^2 + 4 eta s $
    なので、大きいほうの固有値は $lambda_1 = (1 \/ 2) [1 + s + D]$ です。行列は対称ではありませんが、2つの固有値は違うので対角化でき、$N$ 個かけ合わせると大きいほうの $lambda_1^N$ が残ります。
    #kotae[$cal(T)$ の成分は、1行目が $s, 1$、2行目が $eta s, 1$。固有方程式の大きいほうの解が $lambda_1$。]

    #strong[(2)]　巻いた単位が $n$ 個ある並び方の重みは、$s^n$ を含みます。$s$ で微分してから $s$ をかけると、$s (partial \/ partial s) s^n = n s^n$ と、個数 $n$ が前に出ます。すべての並び方で足して $Z$ で割ると、$n$ の平均は $(s \/ Z) (partial Z \/ partial s)$ です。$Z prop lambda_1^N$ で、$N$ が大きいときは $lambda_1^N$ の微分が主要な項になるので、平均は $N (s \/ lambda_1) (partial lambda_1 \/ partial s)$ です。$N$ で割ると $theta.alt$ です。

    $D^2 = (s - 1)^2 + 4 eta s$ の両辺を $s$ で微分して2で割ると、$D (partial D \/ partial s) = s - 1 + 2 eta$ です。したがって
    $ theta.alt = s / lambda_1 dot 1 / 2 (1 + (s - 1 + 2 eta) / D) = (s (D + s - 1 + 2 eta)) / (D (1 + s + D)) $
    です。分子を整理します。$4 eta s = D^2 - (s - 1)^2$ を使うと
    $ 2 s (D + s - 1 + 2 eta) &= 2 s D + 2 s (s - 1) + D^2 - (s - 1)^2 \ &= D^2 + 2 s D + (s - 1)(s + 1) \ &= (D + s - 1)(D + s + 1) $
    です。2行目では、$(s - 1)$ でくくって $2 s - (s - 1) = s + 1$ としました。$D + s + 1$ が分母と約されて、示す式になります。
    $ theta.alt = (D + s - 1) / (2 D) = 1 / 2 [1 + (s - 1) / D] $

    $s = 1$ では $theta.alt = 1 \/ 2$ です。$s$ が1に近いと $D approx 2 sqrt(eta)$ なので、$theta.alt approx (1 \/ 2) [1 + (s - 1) \/ (2 sqrt(eta))]$、傾きは $1 \/ (4 sqrt(eta))$ です。$eta = 1.0 times 10^(-4)$ では 25 です。

    $theta.alt = 0.9$ になるのは $(s - 1) \/ D = 0.8$ のときです。両辺を2乗して $D^2$ をかけると
    $ (s - 1)^2 = 0.64 [(s - 1)^2 + 4 eta s] quad "より" quad (s - 1)^2 = 2.56 / 0.36 eta s $
    です。$s$ は1に近いので、右辺の $s$ を1とすると $s - 1 approx (1.6 \/ 0.6) sqrt(eta) approx 0.027$ です。$theta.alt = 0.1$ は符号が逆で、$s - 1 approx -0.027$ です。$s$ が5%ほど変わるだけで、大部分がほどけた鎖から、大部分が巻いた鎖に変わります（図1）。
    #kotae[$s = 1$ で $theta.alt = 1 \/ 2$、傾き $1 \/ (4 sqrt(eta))$。$eta = 1.0 times 10^(-4)$ では、$s$ がおよそ 0.973 から 1.027 まで。]

    #strong[(3)]　巻いた区間の数は、重みの中の $eta$ の指数です。(2) と同じように、1単位あたりの区間の数の平均は $(eta \/ lambda_1) (partial lambda_1 \/ partial eta)$ です。$D (partial D \/ partial eta) = 2 s$ なので
    $ eta / lambda_1 (partial lambda_1) / (partial eta) = eta / lambda_1 dot s / D $
    です。$s = 1$ では $D = 2 sqrt(eta)$、$lambda_1 = 1 + sqrt(eta)$ なので、$sqrt(eta) \/ [2 (1 + sqrt(eta))]$ です。

    1単位あたり、巻いた単位は $1 \/ 2$ 個あります。これを区間の数で割ると、1つの区間の長さの平均です。
    $ (1 \/ 2) / (sqrt(eta) \/ [2 (1 + sqrt(eta))]) = (1 + sqrt(eta)) / sqrt(eta) = 1 + 1 / sqrt(eta) $
    $eta = 1.0 times 10^(-4)$ では 101 です。およそ100単位が、まとまって巻いたりほどけたりしています。
    #kotae[$1 + 1 \/ sqrt(eta)$。$eta = 1.0 times 10^(-4)$ では 101。]

    #strong[(4)]　右下の成分 $ee^(beta (J - h))$ で割ると、左上は $ee^(2 beta h)$、右下は1、右上と左下はどちらも $ee^(-2 beta J + beta h)$ です。対角成分の和と行列式から、固有方程式は
    $ lambda^2 - (1 + ee^(2 beta h)) lambda + ee^(2 beta h) (1 - ee^(-4 beta J)) = 0 $
    です。(1) の $lambda^2 - (1 + s) lambda + s (1 - eta) = 0$ と比べると、$s = ee^(2 beta h)$、$eta = ee^(-4 beta J)$ です。巻いた単位は上向き、ほどけた単位は下向き、$s = 1$ は磁場0に当たります。$eta$ が小さいことは、$J$ が大きい（または温度が低い）ことに当たります。

    磁石の鎖では、$T > 0$ である限り、自由エネルギーは磁場のなめらかな関数で、磁場0で磁化がとぶことはありません。ここでも同じです。$eta > 0$ なら、根号の中の $(s - 1)^2 + 4 eta s$ は、どの $s > 0$ でも0にならないので、$lambda_1$ は $s$ のなめらかな関数です。$theta.alt$ の傾きは大きくても $1 \/ (4 sqrt(eta))$ の程度で、有限です。

    相転移なら、長さが限りなく大きい鎖が、いっせいに変わるはずです。実際には、(3) のように、100単位ほどの区間がばらばらに変わっているだけです。$eta = 0$ のときだけ、$D = abs(s - 1)$ となって $s = 1$ で折れ曲がり、$theta.alt$ が0から1へとびます。
    #kotae[$s = ee^(2 beta h)$、$eta = ee^(-4 beta J)$。$eta > 0$ なら、$lambda_1$ は $s$ のなめらかな関数で、巻いた区間の長さも有限なので、相転移ではない。]
  ]
  #zu([1], fig-helix, [巻いた割合。$eta$ が小さいほど急だが、0でない限り曲線はつながっている。$eta = 1$（破線）は、単位が1つずつ独立なとき。])
  #verify(
    unit: [$s$、$eta$、$lambda_1$ は重みの比なので、どれも単位のない数です。$theta.alt$ も区間の長さも、個数の比です。],
    limit: [$eta = 1$ では $D = 1 + s$ なので、$theta.alt = s \/ (1 + s)$ です。重みが1と $s$ の2つの状態を、1つずつ独立にとるときの割合にもどります。区間の平均の長さは、$s = 1$ で $1 + 1 = 2$ です。硬貨を投げて、表が続く長さの平均と同じです。],
    number: [$theta.alt = 0.9$ と 0.1 の $s$ を、右辺の $s$ を1としないで解くと、1.027 と 0.974 です。近似とのずれは 0.001 より小さく、およその値として十分です。],
  )
  #pitfall[
    #slip([(1) で、行列の $eta s$ を右上に書く], [1行目は「前が巻いた」、2列目は「次がほどけた」なので、右上は区間の終わりです。], [固有値は同じになるので、(2) と (3) の答えでは気づけません。「ほ・巻」の並びに行列の因子を当てはめると、始まりの因子が落ちていることがわかります。])
    #slip([(2) で、$s$ をかけるのを忘れて $theta.alt = (1 \/ lambda_1) (partial lambda_1 \/ partial s)$ とする], [$s^n$ を $s$ で微分すると $n s^(n - 1)$ で、$s$ をかけて初めて $n s^n$ にもどります。], [$s = 1$ では違いが出ないので気づけません。$eta = 1$ で確かめると $1 \/ (1 + s)$ となり、$s$ が大きいほど巻かないという、逆の結果になります。])
    #slip([(4) で、「$eta = 10^(-4)$ なら傾きが 25 もあるから、相転移とみてよい」とする], [急なことと、とぶことは別です。], [$N$ を大きくしても、傾きは 25 のまま変わりません。相転移なら、$N$ とともに限りなく急になります。])
  ]
  #further[
    たんぱく質のもとになる鎖や、遺伝子をになう2本の鎖の分子は、温度を少し変えるだけで急にほどけます。まとまって変わる区間が長いほど、急に見えます。測った傾きから $eta$ を読めば、何単位くらいがいっしょに動いているかがわかります。
  ]
]
