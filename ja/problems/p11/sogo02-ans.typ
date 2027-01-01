#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：n = 1 の帯の中の2つの平面波（θ = 40°）。+θ の波（青）は sin(kx + qy)/2、−θ の波（橙）は −sin(kx − qy)/2（q = π/d）。
// 実線が山、破線が谷。へりでは一方の山と他方の谷が出会い、まん中では山と山が出会う
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 2.5
  let th = 40deg
  // q d = π、q = K sinθ、k = K cosθ なので、k = q/tanθ、π/k = d·tanθ
  let hx = d * calc.tan(th)
  let W = 9.2
  line((0, 0), (W, 0), stroke: (paint: c.ink, thickness: 2pt))
  line((0, d), (W, d), stroke: (paint: c.ink, thickness: 2pt))
  let blue-s = (paint: c.blue, thickness: 1.2pt)
  let blue-d = (paint: c.blue, thickness: 0.9pt, dash: "dashed")
  let or-s = (paint: c.orange, thickness: 1.2pt)
  let or-d = (paint: c.orange, thickness: 0.9pt, dash: "dashed")
  // +θ：山 kx + qy = 2πm（まん中で位相を合わせる）。y = 0 で x0、y = d で x0 − hx
  // −θ：山 kx − qy + π = 2πm。y = 0 で x0 − hx、y = d で x0
  let x1 = 0.55
  for i in range(5) {
    let xa = x1 + i * hx
    if xa + hx <= W {
      line((xa + hx, 0), (xa, d), stroke: if calc.even(i) { blue-s } else { blue-d })
      line((xa, 0), (xa + hx, d), stroke: if calc.even(i) { or-s } else { or-d })
    }
  }
  // へりの、山と谷が出会う点
  for i in range(1, 4) {
    let xa = x1 + i * hx
    if xa + hx <= W + hx {
      circle((xa, 0), radius: 0.1, fill: white, stroke: (paint: c.red, thickness: 1.0pt))
      circle((xa, d), radius: 0.1, fill: white, stroke: (paint: c.red, thickness: 1.0pt))
    }
  }
  // まん中の、山と山・谷と谷が出会う点
  for i in range(4) {
    let xa = x1 + (i + 0.5) * hx
    if xa + 0.5 * hx <= W {
      circle((xa, d / 2), radius: 0.09, fill: if calc.even(i) { c.ink } else { white }, stroke: (paint: c.ink, thickness: 0.8pt))
      content((xa, d / 2 + 0.17), anchor: "south", box(fill: white, inset: 1pt, lab(size: 8pt, if calc.even(i) [山] else [谷])))
    }
  }
  // 進む向き ±θ
  let ox = W + 0.45
  line((ox, d / 2), (ox + 1.5, d / 2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arr((ox, d / 2), (ox + 1.4 * calc.cos(th), d / 2 + 1.4 * calc.sin(th)), color: c.blue, w: 1.0pt, s: 0.5)
  arr((ox, d / 2), (ox + 1.4 * calc.cos(th), d / 2 - 1.4 * calc.sin(th)), color: c.orange, w: 1.0pt, s: 0.5)
  arc((ox, d / 2), start: 0deg, stop: th, radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((ox + 0.62, d / 2 + 0.2), anchor: "west", lab(size: 8pt)[$theta$])
  content((-0.12, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$y = 0$])
  content((-0.12, d), anchor: "east", lab(size: 8pt, fill: c.sub)[$y = d$])
})

// 図3：分散関係。横 k（rad/m）、縦 振動数（Hz）。f = √((50 n)² + (50 k/2π)²)
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.31
  let sy = 0.024
  let st = (paint: c.sub, thickness: 0.5pt)
  let f(n, k) = calc.sqrt(calc.pow(50 * n, 2) + calc.pow(50 * k / (2 * calc.pi), 2))
  xy-axes(x0: 0, x1: 20, y0: 0, y1: 175, sx: sx, sy: sy, xt: (5, 10, 15, 20), yt: (50, 100, 150), xl: [$k$（rad/m）], yl: [振動数（Hz）])
  curve(k => (k * sx, 50 * k / (2 * calc.pi) * sy), 0, 20, n: 10, stroke: (paint: c.green, thickness: 0.9pt, dash: "dotted"))
  for (n, col, k1) in ((1, c.blue, 20), (2, c.orange, 18.4), (3, c.purple, 12)) {
    curve(k => (k * sx, f(n, k) * sy), 0, k1, n: 80, stroke: (paint: col, thickness: 1.3pt))
  }
  line((0, 125 * sy), (20 * sx, 125 * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  content((20 * sx + 0.08, 125 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[125 Hz])
  for (k, n) in ((9.42, 2), (14.39, 1)) {
    circle((k * sx, 125 * sy), radius: 0.07, fill: c.red, stroke: none)
  }
  content((20 * sx + 0.08, f(1, 20) * sy + 0.06), anchor: "west", lab(size: 8pt, fill: c.blue)[$n = 1$])
  content((18.4 * sx + 0.04, f(2, 18.4) * sy + 0.08), anchor: "west", lab(size: 8pt, fill: c.orange)[$n = 2$])
  content((12 * sx + 0.04, f(3, 12) * sy + 0.06), anchor: "west", lab(size: 8pt, fill: c.purple)[$n = 3$])
  content((9.3 * sx, 50 * 8.4 / (2 * calc.pi) * sy), anchor: "north-west", lab(size: 8pt, fill: c.green)[$omega = v k$])
})

#solution([2], level: "sogo", title: [帯のように細長い膜を伝わる波], aim: [へりの条件が、帯を伝わる波に分散を生むしくみをつかむこと。位相速度・群速度・エネルギーの流れを、2つの平面波の図と結びつけること。], fuda: "11", back: [第5節の境界条件、第7節のエネルギーの流れ、第9節のばねの床に乗った弦と群速度、第10節の膜と平面波])[
  #plan[
    へりの条件は $y$ だけの条件なので、$y$ の向きには両端固定の弦と同じ形が決まり、$x$ の向きには自由に進む波が残ります。(2) では、積を和に直す式で、この波を2つの平面波に分けます。その図の上で、(3) の2つの速さの違いを読みます。

    (5) からは、分散関係を $k$ について解きます。$k^2$ が正なら波として進み、負なら、進まずに、離れるほど小さくなる形になります。
  ]
  #solve[
    #strong[(1)]　$u = Y(y) cos(k x - omega t)$ を波動方程式に入れます。$t$ で2回微分すると $-omega^2$ 倍、$x$ で2回微分すると $-k^2$ 倍なので
    $ -omega^2 Y = v^2 (-k^2 Y + Y''), quad "つまり" quad Y'' = -(omega^2 / v^2 - k^2) Y $
    です（$Y''$ は $y$ で2回微分した関数）。へりは固定なので、$Y(0) = Y(d) = 0$ です。

    これは、両端を固定した弦の形を決める式と同じです。かっこの中が0か負のときは、$Y$ は1次式か指数関数の和になり、両方のへりで0になるのは $Y = 0$ だけです。正のときは $q^2$ とおくと $Y = a sin q y + b cos q y$ で、$Y(0) = 0$ から $b = 0$、$Y(d) = 0$ から $q d = n pi$ です。したがって
    $ Y = a sin (n pi y) / d, quad omega^2 / v^2 - k^2 = ((n pi) / d)^2 $
    で、2つ目の式に $v^2$ をかけて移項すると、求める分散関係になります。

    次に、同じ形になる理由です。へりが固定されているので、膜は幅の向きに $sin(n pi y \/ d)$ の形に曲がっています。この曲がりのために、張力は、面積1あたり
    $ S (partial^2 u) / (partial y^2) = -S ((n pi) / d)^2 u $
    の力で、膜をもとに戻そうとします。この力は、ずれ $u$ に比例します。ばねの床の代わりに、へりに留められた膜の張力が、膜を引きもどしているのです。ばねの床の $omega_"c"$ にあたるのは $n pi v \/ d$ です。

    #kotae[へりの条件から $Y = a sin(n pi y \/ d)$、$omega^2 = v^2 k^2 + (n pi v \/ d)^2$。幅の向きの曲がりが、ずれに比例する戻す力を作るので、ばねの床と同じ形になる。]

    #strong[(2)]　$sin alpha cos beta = (1 \/ 2)[sin(beta + alpha) - sin(beta - alpha)]$ に、$alpha = n pi y \/ d$、$beta = k x - omega t$ を入れると
    $ u = a / 2 sin (k x + (n pi) / d y - omega t) - a / 2 sin (k x - (n pi) / d y - omega t) $
    です。1つ目は波数ベクトル $(k, n pi \/ d)$ の平面波、2つ目は $(k, -n pi \/ d)$ の平面波で、振幅はどちらも $a \/ 2$ です。

    波数ベクトルの大きさは、分散関係から $sqrt(k^2 + (n pi \/ d)^2) = omega \/ v$ です。$x$ 軸となす角を $plus.minus theta$ とすると
    $ cos theta = k / (omega \/ v) = (v k) / omega $
    で、2つの平面波は、$x$ 軸から $+theta$ と $-theta$ の向きに、速さ $v$ で進みます。

    $n = 1$ の山の線と谷の線は、図2のようになります。山の線は、進む向きに垂直な直線です。へり $y = 0$ では、2つの式は $(a \/ 2) sin(k x - omega t)$ と $-(a \/ 2) sin(k x - omega t)$ で、足すといつも0です。$y = d$ でも、$n pi$ だけの位相の違いがどちらにも入り、やはり打ち消し合います。

    図では、へりの上で、いつも一方の山の線と他方の谷の線が出会っています。まん中 $y = d \/ 2$ では、山と山、谷と谷が出会い、強め合います。時刻がたつと、図の全体が右へ動くので、へりの上ではいつまでも打ち消し合ったままです。

    #zu([2], fig2, [$n = 1$ の波を作る2つの平面波。$+theta$ の向きの波（青）と $-theta$ の向きの波（橙）の、山の線（実線）と谷の線（破線）。へりの赤い丸では山と谷が出会って打ち消し合い、まん中では山どうし（黒丸）と谷どうし（白丸）が出会う。])

    #kotae[振幅 $a \/ 2$ で、波数ベクトル $(k, plus.minus n pi \/ d)$ の2つの平面波の和。大きさが $omega \/ v$ なので $cos theta = v k \/ omega$。へりでは、いつも一方の山と他方の谷が重なる（図2）。]

    #strong[(3)]　$k = (omega \/ v) cos theta$ なので、位相速度は
    $ v_"p" = omega / k = v / (cos theta) $
    です。群速度は、分散関係の両辺を $k$ で微分した $2 omega v_"g" = 2 v^2 k$ から求まります。
    $ v_"g" = (v^2 k) / omega = v cos theta $

    図2で、へりの上の赤い丸や、まん中の「山」の点は、山の線と、$x$ の向きの直線との交点です。山の線は $+theta$ の向きに速さ $v$ で進みますが、斜めの線なので、$x$ の向きの直線の上の交点は、それより速く動きます。隣り合う交点の間隔は、波長 $lambda$ の $1 \/ cos theta$ 倍で、1周期にこの間隔だけ進むので、速さは $v \/ cos theta$、つまり位相速度です。交点は物でもエネルギーでもないので、$v$ より速くてもかまいません。

    一方、平面波そのものは、$plus.minus theta$ の向きに速さ $v$ で進みます。へりに当たると、$+theta$ の向きの波は $-theta$ の向きの波にかわるので、エネルギーは、2つのへりのあいだをジグザグに進みます。そのうち $x$ の向きに進む分は、速さ $v$ の $x$ 成分 $v cos theta$ で、これが群速度です。

    #kotae[$v_"p" = v \/ cos theta$ は、山の線と $x$ の向きの直線の交点の速さ。$v_"g" = v cos theta$ は、へりのあいだをジグザグに進む平面波の速さの $x$ 成分。]

    #strong[(4)]　$q = n pi \/ d$、$phi = k x - omega t$ と書くと、$u = a sin q y cos phi$ の微分は
    $ (partial u) / (partial t) = a omega sin q y sin phi, quad (partial u) / (partial x) = -a k sin q y sin phi, quad (partial u) / (partial y) = a q cos q y cos phi $
    です。$sin^2 phi$ と $cos^2 phi$ の時間平均はどちらも $1 \/ 2$、$sin^2 q y$ と $cos^2 q y$ を幅 $d$ で積分した値はどちらも $d \/ 2$ なので、どの2乗の項も、積分して平均すると $(1 \/ 2)(d \/ 2) = d \/ 4$ がかかります。

    長さ1あたりのエネルギーの平均は
    $ 1 / 2 rho omega^2 a^2 d / 4 + 1 / 2 S (k^2 + q^2) a^2 d / 4 $
    です。分散関係から $S (k^2 + q^2) = rho v^2 (k^2 + q^2) = rho omega^2$ なので、2つの項は等しく、足すと $rho omega^2 a^2 d \/ 4$ です。

    流れは $P = S k omega a^2 sin^2 q y sin^2 phi$ で、幅で積分して平均すると $S k omega a^2 d \/ 4$ です。これを、エネルギーの平均で割ると
    $ (S k omega a^2 d \/ 4) / (rho omega^2 a^2 d \/ 4) = (S k) / (rho omega) = (v^2 k) / omega = v_"g" $
    です。エネルギーは、群速度で $x$ の向きに運ばれます。

    #kotae[$S (k^2 + q^2) = rho omega^2$ を使うと、エネルギーの平均は $rho omega^2 a^2 d \/ 4$、流れの平均は $S k omega a^2 d \/ 4$ で、比は $v^2 k \/ omega = v_"g"$。]

    #strong[(5)]　分散関係を $k^2$ について解きます。$omega = 2 pi f$ として
    $ k^2 = (omega^2 - (n pi v \/ d)^2) / v^2 $
    です。波が進むには $k^2 > 0$、つまり $f$ が $n v \/ (2 d) = 50 n$~Hz より大きくなければなりません。境目の振動数は、$n = 1$、2、3 で 50、100、150 Hz です。125 Hz は、2つ目より高く、3つ目より低いので、伝わっていくのは $n = 1$ と2だけです（図3）。

    $cos theta = v k \/ omega$ に入れると
    $ cos theta = sqrt(1 - ((50 n) / 125)^2) = sqrt(1 - 0.16 n^2) $
    です。$n = 1$ では $sqrt(0.84) = sqrt(21) \/ 5 approx 0.92$、$n = 2$ では $sqrt(0.36) = 0.60$ です。群速度 $v cos theta$ は、$10 sqrt(21) approx 45.8$~m/s と 30 m/s です。

    #zu([3], fig3, [帯の分散関係。どの $n$ の曲線も、$k = 0$ で境目の振動数 50、100、150 Hz から始まる。125 Hz の線（赤）と交わるのは $n = 1$ と $n = 2$ だけ。緑の点線は (8) の一様な波 $omega = v k$。])

    #kotae[境目は $50 n$~Hz なので、125 Hz で伝わるのは $n = 1$、2。$cos theta = sqrt(21) \/ 5 approx 0.92$ と $0.60$、群速度は約 46 m/s と 30 m/s。]

    #strong[(6)]　波の列（波束）は、群速度で進みます。12 m 先に届くまでの時間は、$n = 1$ では $12 \/ 45.8 approx 0.26$~s、$n = 2$ では $12 \/ 30 = 0.40$~s です。

    10回の振動は $10 \/ 125 = 0.08$~s で終わるので、波の列の長さは 0.08 s ほどです。2つが届く時刻の差 0.14 s はそれより長いので、2つは重ならずに、分かれて届きます。

    幅の向きの形も違います。先に届く $n = 1$ では帯のまん中がいちばん大きくゆれ、あとから届く $n = 2$ では、まん中が動きません。

    #kotae[群速度で進むので、$12 \/ 45.8 approx 0.26$~s と $12 \/ 30 = 0.40$~s。差の 0.14 s が、波の列の長さ 0.08 s より長いので、分かれて届く。]

    #strong[(7)]　狭い帯の境目の振動数は、$50 n \/ (2 times 0.30) approx 83 n$~Hz で、いちばん低い $n = 1$ でも 60 Hz より高い値です。そのため、どの $n$ でも $k^2$ は負で、$cos(k x - omega t)$ の形の波は進めません。

    そこで、$x$ の向きの形を $X(x)$ として、$u = X(x) sin(n pi y' \/ 0.30 "m") cos omega t$ を波動方程式に入れると（$sin omega t$ の分も同じ形になり、時刻の原点を選んで $cos omega t$ にまとめます）
    $ X'' = kappa_n^2 X, quad kappa_n^2 = ((n pi) / (0.30 "m"))^2 - omega^2 / v^2 > 0 $
    です。解は $upright(e)^(kappa_n x)$ と $upright(e)^(-kappa_n x)$ の和ですが、狭い帯はどこまでも長いので、限りなく大きくなる $upright(e)^(kappa_n x)$ は使えません。残る $upright(e)^(-kappa_n x)$ は、$n$ が大きいほど速く小さくなるので、つなぎ目から離れると、$n = 1$ の項だけが残ります。

    $n = 1$ では $pi \/ 0.30 approx 10.5$~rad/m、$omega \/ v = 2 pi times 60 \/ 50 approx 7.54$~rad/m なので
    $ kappa = sqrt(10.47^2 - 7.54^2) "1/m" = sqrt(52.8) "1/m" approx 7.3 "1/m" $
    です。$1 \/ kappa approx 0.14$~m 進むごとに $1 \/ upright(e)$ に小さくなります。

    この形では、傾き $partial u \/ partial x$ は $cos omega t$ に、点の速度 $partial u \/ partial t$ は $sin omega t$ に比例します。その積に比例する流れ $P$ は、$sin omega t cos omega t = (1 \/ 2) sin 2 omega t$ の形で変わるので、時間平均は0です。エネルギーは行ったり来たりするだけで、先へは運ばれません。

    同じ振動が続いているとき、つなぎ目のまわりのエネルギーの平均は変わりません。狭い帯の奥へ出ていく平均の流れが0なら、広い帯からつなぎ目へ入る平均の流れも0です。広い帯で遠くまで進めるのは、60 Hz では $n = 1$ の波だけなので、送った波が運ぶエネルギーは、はね返った $n = 1$ の波が、同じだけ運び返しています。つまり、すべてはね返ります。

    #kotae[狭い帯の境目は約 83 Hz で、60 Hz では $kappa = sqrt((pi \/ 0.30)^2 - (omega \/ v)^2) approx 7.3$~1/m の、離れるほど小さくなる形になる。流れは $sin 2 omega t$ に比例して平均が0なので、送ったエネルギーはすべてはね返る。]

    #strong[(8)]　へりが自由端のときの条件は、へりで幅の向きの傾きが0になること、つまり $Y'(0) = Y'(d) = 0$ です。$Y = a cos(n pi y \/ d)$ がこの条件を満たし、分散関係は (1) と同じ形です。違うのは、$n = 0$ も許されることです。$n = 0$ では $Y$ は一定で、幅の向きに一様な波
    $ u = a cos(k x - omega t), quad omega = v k $
    になります（(1) の $sin$ の形では、$n = 0$ とすると $u = 0$ で、波がありませんでした）。

    固定したへりでは、膜はかならず幅の向きに曲がり、その戻す力のために、境目の振動数ができました。一様な波では、幅の向きに曲がらないので、余分な戻す力がありません。そのため境目がなく、どんなに低い振動数でも伝わります。

    しかも $omega = v k$ なので、どの振動数の波も同じ速さ $v$ で進みます。分散がないので、どんな形の波 $f(x - v t)$ も、形を変えずに伝わります。2つの平面波の見方では、$theta = 0$ で、まっすぐ $x$ の向きに進む1つの平面波です。

    #kotae[$a cos(n pi y \/ d) cos(k x - omega t)$（$n = 0, 1, 2, dots$）で、分散関係は同じ。$n = 0$ は $omega = v k$ で、幅の向きに曲がらず、余分な戻す力がないので、境目も分散もない。]
  ]
  #verify(
    unit: [$v \/ d$ は (m/s) ÷ m $=$ 1/s で、振動数です。$S k omega a^2 d$ は (N/m)·(1/m)·(1/s)·m²·m $=$ N·m/s $=$ W で、帯を通る仕事率です。],
    limit: [振動数が境目よりずっと高いと、$cos theta -> 1$、$v_"p"$ も $v_"g"$ も $v$ に近づき、へりの影響が小さくなります。境目に近づくと $cos theta -> 0$ で、平面波はへりのあいだを $y$ の向きに往復するだけになり、$v_"g" -> 0$ です。],
    number: [$v_"p" v_"g" = v^2$ を確かめます。125 Hz の $n = 2$ では、$v_"p" = 50 \/ 0.60 approx 83$~m/s、$v_"g" = 30$~m/s で、積は $2500 = 50^2$ です。$n = 1$ でも、$54.6 times 45.8 approx 2500$ です。],
  )
  #pitfall[
    #slip([(5) で、125 Hz は 50 Hz の整数倍でないから、伝わらないとする。], [$x$ の向きには端の条件がないので、$k$ は連続な値をとれます。とびとびになるのは、幅の向きの形だけです。], [境目より高い $omega$ なら、分散関係から $k$ が決まることで気づけます。])
    #slip([(6) で、位相速度 $v \/ cos theta$ を使って時間を求める。], [$n = 1$ が 0.22 s、$n = 2$ が 0.14 s となり、届く順が逆になります。], [膜の波は、どの向きにも速さ $v = 50$~m/s でしか進めないので、12 m に 0.24 s より短い時間で届くのはおかしいと気づけます。])
    #slip([(7) で、狭い帯でもゆれているから、エネルギーが通りぬけるとする。], [ゆれていることと、エネルギーが運ばれ続けることは別です。ずれと傾きが同じ $cos omega t$ で変わるので、流れは行きと帰りで打ち消し合います。], [流れの式に入れて、時間平均をとると0になることで気づけます。])
  ]
  #further[
    金属の管の中を伝わる電磁波も、壁の条件のために、これと同じ分散関係と境目の振動数をもちます（第24巻第8節「導波管」）。狭い帯が短いと、その先まで少しだけ波が通りぬけます。量子力学の粒子で同じことが起こるのが、第39巻第2節「トンネル効果」です。
  ]
]
