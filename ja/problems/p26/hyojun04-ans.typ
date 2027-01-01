#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：本物の熱（青の破線）と像（灰の点線）と、その和・差（赤）。長さは b、時刻は 2Dt = (0.8 b)^2
#let gk(q, sg) = calc.exp(-q * q / (2 * sg * sg)) / (sg * calc.sqrt(2 * calc.pi))
#let mirror(sgn) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.98
  let sy = 2.5
  let sg = 0.8
  let st = (paint: c.sub, thickness: 0.5pt)
  // 棒の外（x < 0）
  rect((-2.6 * sx, if sgn > 0 { -0.02 } else { -0.55 * sy }), (0, 0.85 * sy), fill: c.gray-l, stroke: none)
  line((-2.6 * sx, 0), (3.25 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.25 * sx + 0.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, if sgn > 0 { -0.1 } else { -0.55 * sy }), (0, 0.85 * sy), stroke: (paint: c.ink, thickness: 1.2pt))
  content((-1.3 * sx, 0.72 * sy), lab(size: 8pt, fill: c.sub)[棒の外])
  curve(q => (q * sx, sgn * gk(q + 1, sg) * sy), -2.6, 3, n: 120, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dotted"))
  curve(q => (q * sx, gk(q - 1, sg) * sy), -2.6, 3, n: 120, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  curve(q => (q * sx, (gk(q - 1, sg) + sgn * gk(q + 1, sg)) * sy), 0, 3, n: 120, stroke: (paint: c.red, thickness: 1.4pt))
  for (v, t) in ((1, [$b$]), (-1, [$-b$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    if sgn > 0 or v > 0 { content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t)) } else { content((v * sx, 0.3), anchor: "south", lab(size: 8pt, fill: c.sub, t)) }
  }
  content((1.95 * sx, 0.46 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[$u \/ A_0$])
})
#let fig-mirror = grid(columns: (1fr, 1fr), column-gutter: 8pt, row-gutter: 6pt, align: center + bottom,
  mirror(1), mirror(-1),
  lab(size: 8pt)[(a) 断熱の端（同じ符号の像）], lab(size: 8pt)[(b) 0~℃ の端（逆の符号の像）],
)

#solution([4], level: "hyojun", title: [壁のそばに置いた熱：断熱の壁と冷たい壁], display: [壁のそばに置いた熱：\ 断熱の壁と冷たい壁], aim: [端の条件を、鏡の像の符号に置きかえて解くこと。解から、端での出来事の時刻と、残った熱の減り方を読むこと。], fuda: "26-2, 26-3, 18-5", back: [第2節の拡散方程式の変数分離、第3節の熱核、第18巻第5節の鏡像法])[
  #plan[
    端がなければ、答えは熱核1つです。端の条件を満たすために、棒の外の $x = -b$ に、もう1つの熱を置いたと考えます。像は棒の外にあるので、棒の中の方程式と初めの条件を変えません。同じ符号の像なら左右対称になって端の傾きが0に、逆の符号の像なら打ち消し合って端の温度が0になります。(2) からは、端での値を時刻の関数と見て調べます。
  ]
  #solve[
    #strong[(1)]　まず方程式です。$G(x - b, t)$ と $G(x + b, t)$ は、熱核を $x$ の向きにずらしたものなので、どちらも拡散方程式を満たします。方程式は線形なので、和も差も満たします。

    初めの条件では、$t -> 0$ で、$G(x - b, t)$ は $x = b$ に集まった面積1の山になります。$G(x + b, t)$ は $x = -b$ に集まった山になり、棒の外（$x < 0$）にあるので、棒の中では0です。したがって、どちらの式も、$x = b$ の1点に $integral u dif x = A_0$ の熱を集めた状態から始まります。

    端の条件を調べます。$G$ は $x$ の偶関数なので、その $x$ での微分は奇関数です。微分を $G'(x, t)$ と書くと、$G'(-b, t) = -G'(b, t)$ です。(a) の端の傾きは
    $ (partial u) / (partial x) (0, t) = A_0 [G'(-b, t) + G'(b, t)] = 0 $
    で、断熱の条件を満たします。(b) の端の温度は
    $ u(0, t) = A_0 [G(-b, t) - G(b, t)] = 0 $
    で、いつも 0~℃ です（図1）。どちらも、右のほうの遠くでは0に近づきます。
    #kotae[像は棒の外にあるので、方程式と初めの条件は変わらない。端では、同じ符号の像が傾きを、逆の符号の像が温度を打ち消す。]
    #zu([1], fig-mirror, [本物の熱（青の破線）、像（灰の点線）と、棒の中の温度（赤）。$sqrt(2 D t) = 0.8 b$ の時刻。(a) では端で傾きが0、(b) では端で温度が0になる。])

    #strong[(2)]　(a) の端の温度は、2つの項が等しいので
    $ u(0, t) = 2 A_0 G(b, t) = (2 A_0) / sqrt(4 pi D t) ee^(-b^2 \/ (4 D t)) $
    です。$t^(-1\/2) ee^(-b^2 \/ (4 D t))$ を $t$ で微分すると、積の微分で
    $ t^(-1\/2) ee^(-b^2 \/ (4 D t)) (-1 / (2 t) + b^2 / (4 D t^2)) $
    です。かっこの中が0になるのは $t = b^2 \/ (2 D)$ で、その前は正、あとは負なので、ここで最大です。

    (b) で端から出ていく熱は、$-x$ の向きの熱の流れです。フーリエの法則と $kappa = C D$ から、1 m² あたり1秒に $C D (partial u \/ partial x)(0, t)$ です。熱核の微分は $G'(x, t) = -x \/ (2 D t) G(x, t)$ なので
    $ (partial u) / (partial x) (0, t) = A_0 [G'(-b, t) - G'(b, t)] = A_0 b / (D t) G(b, t) $
    です。したがって、出ていく熱は $C A_0 (b \/ t) G(b, t)$ で、時刻については $t^(-3\/2) ee^(-b^2 \/ (4 D t))$ に比例します。(a) と同じように $t$ で微分すると、かっこの中が
    $ -3 / (2 t) + b^2 / (4 D t^2) $
    に変わるので、$t = b^2 \/ (6 D)$ で最大です。

    (b) の時刻は、(a) の3分の1です。$G(b, t)$ に、時間とともに小さくなる $1 \/ t$ がかかるので、最大が早くなります。
    #kotae[(a) の端の温度は $t = b^2 \/ (2 D)$、(b) で出ていく熱は $t = b^2 \/ (6 D)$ で最大。]

    #strong[(3)]　棒に残っている熱は $integral_0^infinity u dif x$ に比例し、初めは $A_0$ なので
    $ N(t) = integral_0^infinity G(x - b, t) dif x - integral_0^infinity G(x + b, t) dif x $
    です。1つめで $x - b$ を、2つめで $x + b$ を、あらためて $x$ と書くと
    $ N(t) = integral_(-b)^infinity G(x, t) dif x - integral_b^infinity G(x, t) dif x = integral_(-b)^b G(x, t) dif x $
    です。$x > b$ の部分が打ち消し合い、あいだの $-b < x < b$ だけが残りました。

    $t$ が $b^2 \/ D$ よりずっと大きいとき、$abs(x) <= b$ では $x^2 \/ (4 D t)$ がほとんど0なので、$G$ は $1 \/ sqrt(4 pi D t)$ という一定の値とみなせます。幅 $2 b$ をかけて
    $ N(t) approx (2 b) / sqrt(4 pi D t) = b / sqrt(pi D t) $
    です。これが $1 \/ 10$ になるのは、$pi D t = 100 b^2$ のときで
    $ t = 100 / pi dot b^2 / D approx 32 b^2 / D $
    です。$b^2 \/ D$ よりずっと大きいので、使った近似とも合っています。

    鉄で $b = 1.0$~cm なら、$b^2 \/ D = 10^(-4) \/ (2.0 times 10^(-5)) = 5.0$~s です。出ていく熱が最大になるのは $5.0 \/ 6 approx 0.83$~s、残りが10%になるのは $5.0 times 100 \/ pi approx 1.6 times 10^2$~s です。
    #kotae[$N(t) approx b \/ sqrt(pi D t)$。残りが10%になるのは $b^2 \/ D$ の約32倍の時刻。鉄では、最大が約0.83 s、残り10%が約 $1.6 times 10^2$~s。]

    #strong[(4)]　どちらの棒でも、0~℃ の端 $x = 0$ で0になる形は $sin k x$ で、$ee^(-D k^2 t)$ のように消えます。波数の小さい、なだらかな形ほどゆっくり消えます。

    長さ $L$ の棒では、もう一方の端でも0になるために、$k = n pi \/ L$ に限られます。いちばん小さい波数は $pi \/ L$ なので、どの形も $ee^(-pi^2 D t \/ L^2)$ か、それより速く消えます。長い時間のあとは、この指数関数が残ります。

    (b) の棒には、もう一方の端がありません。$k$ はどんなに小さい正の数でもよく、いちばんゆっくり消える形というものがありません。時刻 $t$ には、$D k^2 t$ が1より大きい形はほぼ消えて、$k$ が0から $1 \/ sqrt(D t)$ くらいまでの形が残っています。残っている波数の範囲は、$1 \/ sqrt(t)$ に比例してせまくなります。

    残った熱も、同じ割合で減ります。長い時間のあとに残る形は、どれも $k b$ が1よりずっと小さく、同じくらいの熱を受けもつからです。$x = b$ に置いた熱から出る $sin k x$ の振幅は、$sin k b approx k b$ に比例します。$sin k x$ の山1つの面積は $2 \/ k$ なので、振幅をかけると $k$ が消えます。だから、残った熱は波数の範囲に比例し、指数関数のように、ある時定数で消えきることはありません。
    #kotae[長さ $L$ の棒では、波数に下限 $pi \/ L$ があり、その形の指数関数で消える。(b) では下限がなく、残る波数の範囲が $1 \/ sqrt(t)$ に比例してせまくなるだけ。]
  ]
  #verify(
    unit: [$b^2 \/ D$ は m² を m²/s で割って s です。$G$ は 1/m なので、$integral G dif x$ と $b \/ sqrt(pi D t)$ には単位がなく、割合になっています。],
    limit: [(b) で $b$ を0に近づけると、$N(t) = integral_(-b)^b G dif x$ は0に近づきます。冷たい端に置いた熱は、すぐに全部出ていきます。(a) で $b -> 0$ とすると、$u -> 2 A_0 G(x, t)$ です。端で折り返された分だけ、端のない棒の2倍の温度になります。],
    number: [$t = 100 b^2 \/ (pi D)$ で、近似しない $N$ の値は0.0997です。0.10との差は0.3%ほどで、$G$ を一定とみなしてよかったことがわかります。],
  )
  #pitfall[
    #slip([断熱の端に、逆の符号の像を置く], [断熱で0になるのは、温度でなく傾きです。], [端の温度がいつも0になり、熱が端から出ていきます。$integral_0^infinity u dif x$ を求めると $A_0$ より小さく、断熱なのに熱が減ってしまいます。])
    #slip([(3) で、残りは本物の熱の山だけだと考える], [$integral_(-b)^infinity G dif x$ だけを数え、像の分を引いていません。], [長い時間のあとで $1 \/ 2$ に近づき、冷たい端にふれ続けているのに、熱の半分がいつまでも残ることになります。])
    #slip([(b) でも、出ていく熱は $t = b^2 \/ (2 D)$ で最大とする], [端の温度はいつも0で、出ていく熱を決めるのは傾きです。$G(b, t)$ に $b \/ (D t)$ がかかります。], [鉄の棒なら 2.5 s になり、正しい 0.83 s の3倍です。流れの式を書き出して、$t$ のべきが $-3\/2$ になることを見れば気づけます。])
  ]
  #further[
    (b) では、$integral_0^infinity x u dif x$ がいつまでも $A_0 b$ のまま変わりません（$t$ で微分して部分積分すると0になります）。残った熱の、端からの平均の距離は $b \/ N approx sqrt(pi D t)$ です。端の近くの熱から先に出ていき、残っているのは、遠くへ広がった熱なのです。両端を 0~℃ に保つ棒なら、像を限りなく並べれば、同じ方法で解けます。
  ]
]
