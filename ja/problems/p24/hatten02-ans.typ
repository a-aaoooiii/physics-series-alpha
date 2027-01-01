#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：縞のはっきりさ V と穴の間隔 d。横軸は dα/λ。2つの点 |cos(πs)|（橙の破線）、一様な帯 |sin(πs)/(πs)|（青の実線）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.4
  let sy = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (2.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$d alpha \/ lambda$])
  content((0, 1.15 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$V$])
  for (k, tx) in ((0.5, [$1 \/ 2$]), (1, [$1$]), (1.5, [$3 \/ 2$]), (2, [$2$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  fplot(s => calc.abs(calc.cos(calc.pi * s)), 0, 2.1, sx: sx, sy: sy, n: 420, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(s => if s < 1e-6 { 1 } else { calc.abs(calc.sin(calc.pi * s) / (calc.pi * s)) }, 0, 2.1, sx: sx, sy: sy, n: 420, stroke: (paint: c.blue, thickness: 1.3pt))
  content((0.17 * sx, 1.02 * sy), anchor: "south-west", lab(size: 8pt, fill: c.blue)[一様な帯])
  content((1.0 * sx, 1.04 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[2つの点])
})

#solution([2], level: "hatten", title: [縞が消える間隔から、星の大きさを測る], aim: [光源の1点ごとの縞を強度で足し、縞のはっきりさが光源の形のフーリエ変換で決まることを導いて、縞の消え方から光源の大きさを逆算すること。], fuda: "24-4, 24-5, 24-6, 10-5", back: [第4節の2つの光の強度と光の波の列、第5節の遠くでの位相と幅のあるスリットの積分、第6節のレイリーの条件、第10巻のフーリエ変換])[
  #plan[
    まず、光源の1点だけの光が作る縞を求めます。このときは、2つの穴を通った光が干渉するので、振幅で足します。点の向き $beta$ がずれると、縞の位置もずれます。

    違う点からの光は、位相の差がでたらめに変わるので干渉せず、強度で足します。少しずつずれた縞を足すと、明暗がならされて、縞はぼやけます。その足し算が、$B(beta)$ のフーリエ変換になります。あとは、2つの点と帯について積分し、いつ0になるかを調べます。
  ]
  #solve[
    #strong[(1)]　穴を結ぶ向きに座標 $x$ をとり、2つの穴を $x = d \/ 2$ と $x = -d \/ 2$ に置きます。$k = 2 pi \/ lambda$ とします。

    #strong[1点からの光]　角 $beta$ の向きに進む光の、板の上での位相は $k x sin beta approx k beta x$ です。穴 $x$ から角 $theta$ の向きに出る光は、焦点の面までの道のりが、軸の上の点から出る光より $x sin theta approx theta x$ だけ短くなります。そこで、位相には $-k theta x$ が加わります。合わせると、穴 $x$ を通った光の位相は、共通の部分を除いて $k (beta - theta) x$ です。

    $x = d \/ 2$ と $x = -d \/ 2$ では、位相が $k d (theta - beta)$ だけ違います。2つの光の強度はどちらも $B(beta) dif beta$ なので、重ねた強度は、2つの光の強度の式から次のようになります。
    $ 2 B(beta) dif beta {1 + cos[k d (theta - beta)]} $
    縞のまん中は $theta = beta$ の向きです。光源の点の向きがずれると、縞も同じ角だけずれます。

    #strong[すべての点の足し算]　違う点からの光は干渉しないので、強度を足します。
    $ I(theta) = 2 integral B(beta) {1 + cos[k d (theta - beta)]} dif beta $
    $theta$ を積分の外に出すため、$cos[k d (theta - beta)] = op("Re")[ee^(ii k d theta) ee^(-ii k d beta)]$ と書きます。残る積分は、$B(beta)$ のフーリエ変換です。角 $beta$ についての波数にあたる文字を $q$ として、次のように書きます。
    $ tilde(B)(q) = integral B(beta) ee^(-ii q beta) dif beta $
    足し算に現れるのは、$q = k d$ での値と、$q = 0$ での値 $tilde(B)(0) = integral B dif beta$（全体の明るさ）です。
    $ I(theta) = 2 tilde(B)(0) + 2 op("Re")[ee^(ii k d theta) tilde(B)(k d)] $

    複素数 $tilde(B)(k d)$ の偏角を $chi$ とすると、第2項は $2 abs(tilde(B)(k d)) cos(k d theta + chi)$ です。$theta$ が変わると、$cos$ は $1$ と $-1$ のあいだを動くので、最大と最小は $2 tilde(B)(0) plus.minus 2 abs(tilde(B)(k d))$ です。差を和で割ると、縞のはっきりさは次の式になります。
    $ V = abs(tilde(B)(k d)) / (tilde(B)(0)) = (abs(integral B(beta) ee^(-ii k d beta) dif beta)) / (integral B(beta) dif beta) $

    #strong[2つの点]　$beta = alpha \/ 2$ と $beta = -alpha \/ 2$ に、同じ明るさの点があるとします。積分は2つの項の和になります。
    $ V = 1 / 2 abs(ee^(-ii k d alpha \/ 2) + ee^(ii k d alpha \/ 2)) = abs(cos (k d alpha) / 2) = abs(cos (pi d alpha) / lambda) $
    最初に0になるのは $pi d alpha \/ lambda = pi \/ 2$、つまり $d = lambda \/ (2 alpha)$ のときです。このとき、2つの点が作る縞は、縞の間隔（角で $lambda \/ d = 2 alpha$）のちょうど半分だけずれていて、一方の明るいところに、もう一方の暗いところが重なっています。

    #kotae[$I(theta) = 2 integral B(beta) {1 + cos[k d (theta - beta)]} dif beta$、$V = abs(integral B(beta) ee^(-ii k d beta) dif beta) \/ integral B(beta) dif beta$（$k = 2 pi \/ lambda$）。\ 2つの点では $V = abs(cos(pi d alpha \/ lambda))$ で、最初に消えるのは $d = lambda \/ (2 alpha)$。]

    #strong[(2)]　$abs(beta) < alpha \/ 2$ で $B$ が一定なので、幅のあるスリットの回折と同じ積分になります。
    $ integral_(-alpha \/ 2)^(alpha \/ 2) ee^(-ii k d beta) dif beta = (2 sin(k d alpha \/ 2)) / (k d) = alpha (sin u) / u, quad u = (k d alpha) / 2 = (pi d alpha) / lambda $
    帯の幅 $alpha$ で割って、$V = abs(sin u \/ u)$ です（図2）。最初に0になるのは $u = pi$、つまり $d = lambda \/ alpha$ のときです。

    #zu([2], fig2, [縞のはっきりさ $V$ と、穴の間隔 $d$。同じ幅 $alpha$ でも、2つの点（橙の破線）は $d = lambda \/ (2 alpha)$ で、一様な帯（青）は $d = lambda \/ alpha$ で、初めて縞が消える。])

    #strong[スリット $upright(S)_0$ の理由]　ランプは、いろいろな点が別々に光る、広がった光源です。広がりの角が $alpha$ なら、間隔 $d$ の2つのスリットで縞がはっきり見えるのは、$d alpha$ が $lambda$ よりずっと小さいときだけです。

    たとえば、幅 1.0 cm のランプを 0.50 m 離して直接当てると、$alpha = 0.020$~rad です。(2) の数値では $u = pi d alpha \/ lambda approx 29$ で、$V <= 1 \/ u approx 0.035$ となり、縞はほとんど見えません。細いスリット $upright(S)_0$ に通すと、光源の幅が $upright(S)_0$ の幅までせまくなり、縞が見えるようになります。

    $upright(S)_0$ の幅を $w$、$upright(S)_0$ から2つのスリットまでの距離を $ell$ とすると、$alpha = w \/ ell$ です。縞が消える条件 $alpha = lambda \/ d$ から、幅は次のように求まります。
    $ w = (lambda ell) / d = (5.50 times 10^(-7) times 0.50) / (2.5 times 10^(-4)) = 1.1 times 10^(-3) "m" $
    縞をはっきり見るには、$upright(S)_0$ を、これよりずっと細くします。幅が10分の1の 0.11 mm なら、$u = pi \/ 10$ で $V approx 0.98$ です。

    #kotae[$d = lambda \/ alpha$ で最初に消える。$upright(S)_0$ は光源の幅をせまくし、光源の各点が作る縞のずれを、縞の間隔よりずっと小さくする。縞が消える幅は 1.1 mm。]

    #strong[(3)]　$d = 1.22 lambda \/ alpha$ を $alpha$ について解きます。
    $ alpha = (1.22 lambda) / d = (1.22 times 5.50 times 10^(-7)) / 3.0 approx 2.24 times 10^(-7) "rad" $
    度に直すと $2.24 times 10^(-7) times 180 \/ pi approx 1.28 times 10^(-5)$ 度で、3600 をかけて約 0.046 秒です。

    角が小さいので、直径は距離に角をかけたものです。これを太陽の直径で割ります。
    $ 5.0 times 10^18 times 2.24 times 10^(-7) = 1.12 times 10^12 "m", quad (1.12 times 10^12) / (1.4 times 10^9) = 800 $
    太陽の約 800 倍の、とても大きな星です。

    口径 3.0 m の望遠鏡で見分けられる最も小さい角は、レイリーの条件の $1.22 lambda \/ D$ に $D = 3.0$~m を入れたもので、この $alpha$ と同じ値です。2つの穴の間隔は、ちょうど口径と同じ長さです。

    同じ細かさに届く理由は、向きの違いを見分ける手がかりにあります。角 $alpha$ だけ違う向きから来る2つの光は、間隔 $d$ の2つの点に届くとき、道のりの差が $d alpha$ だけ違います。これが波長くらいになって初めて、光は向きの違いを、縞のずれとして表します。

    大きなレンズでも、いちばん細かい違いを決めるのは、レンズの端から端までの、いちばん遠い2点の組です。途中の面をふさいでも、遠い2点が残っていれば、同じ細かさの違いが見えます。ただし、集まる光はずっと少なく、1つの $d$ でわかるのは $tilde(B)(k d)$ の1つの値だけなので、$d$ を変えながらくり返し測ることになります。

    #kotae[$alpha approx 2.2 times 10^(-7)$~rad、約 0.046 秒。直径は太陽の約 800 倍。口径 3.0 m の望遠鏡で見分けられる角と同じ。細かさを決めるのは、光を集める面の広さではなく、いちばん離れた2点の間隔だから。]
  ]
  #verify(
    unit: [$d alpha$ は長さと角（単位なし）の積で、長さです。$pi d alpha \/ lambda$ に単位はありません。$V$ は強度どうしの比で、単位をもたず、$0 <= V <= 1$ です。],
    limit: [$alpha -> 0$（光源が1点）では、2つの点でも帯でも $V -> 1$ で、縞の暗いところは真っ暗になり、強度の等しい2つの光の干渉に戻ります。$d -> 0$ でも $V -> 1$ です。],
    number: [太陽と同じ大きさの星が同じ距離にあれば、$alpha$ は800分の1になり、縞が消える間隔は $3.0 times 800 = 2400$~m です。小さく見える星ほど、穴を遠く離さないと大きさがわかりません。],
  )
  #pitfall[
    #slip([光源の各点からの光を、強度ではなく振幅で足す], [違う点からの光は、位相の差がでたらめに変わるので、時間で平均すると干渉の項が消えます。], [帯の振幅を足すと、2つの穴に届く光はいつも同じ強さと位相になり、$d$ をいくら広げても $V = 1$ のままです。「縞が消える」という事実と合いません。])
    #slip([(2) で、帯を両端の2つの点でおきかえる], [両端の2点の縞が打ち消し合っても、あいだの点の縞が残ります。], [消える間隔が $d = lambda \/ (2 alpha)$ となり、$upright(S)_0$ の幅が半分の 0.55 mm と出ます。その幅の帯では $u = pi \/ 2$ で、$V = 2 \/ pi approx 0.64$ の縞がまだ見えています。])
    #slip([(3) で、円い星に帯の式 $d = lambda \/ alpha$ を使う], [円い星を帯に分けると、端の帯ほど短く、明るさがまん中に寄っています。], [$alpha approx 1.8 times 10^(-7)$~rad で、直径が太陽の約 650 倍と、2割ほど小さく出ます。円い穴の回折の 1.22 と同じ数が、ここでも要ることを思い出すと気づけます。])
  ]
  #further[
    縞のはっきりさ $V$ だけでなく、縞の位置（偏角 $chi$）も測ると、$tilde(B)(k d)$ が複素数として決まります。いろいろな $d$ で集めて逆変換すれば、光源の形 $B(beta)$ そのものを描けます。光の強さのゆらぎを使って星の大きさを測る別の方法は、第55巻第11節「光の量子性」に出てきます。
  ]
]
