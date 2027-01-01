#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：中心の温度 u(0,t)/U0。早い時刻は、鏡の像の和（恒等式 1 + 2Σ(−1)^n e^{−n²s} = √(π/s)·2Σ e^{−π²(k+1/2)²/s}）で、遅い時刻は級数で計算
#let ucen(s) = if s < 1.5 {
  calc.sqrt(calc.pi / s) * range(0, 4).map(k => calc.exp(-calc.pi * calc.pi * (k + 0.5) * (k + 0.5) / s)).sum()
} else {
  0.5 * (1 + 2 * range(1, 12).map(n => calc.pow(-1, n) * calc.exp(-n * n * s)).sum())
}
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 5.2
  let dot = (paint: c.sub, thickness: 0.6pt, dash: "dotted")
  xy-axes(x0: 0, x1: 5, y0: 0, y1: 0.52, sx: sx, sy: sy, xt: (1, 2, 3, 4, 5), yt: (0.25, 0.5), xl: [$t \/ tau$], yl: [$u(0, t) \/ U_0$])
  line((0, 0.5 * sy), (5 * sx, 0.5 * sy), stroke: dot)
  line((0, 0.45 * sy), (3 * sx, 0.45 * sy), (3 * sx, 0), stroke: dot)
  fplot(ucen, 0.02, 5, sx: sx, sy: sy, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((3 * sx, 0.45 * sy), radius: 0.06, fill: c.red, stroke: none)
  content((3 * sx + 0.1, 0.43 * sy), anchor: "north-west", lab(size: 8pt, fill: c.red)[最後の値の 90%])
  // (2) の時刻 5000 s ≈ 0.049 τ
  line((0.049 * sx, 0.02), (0.55 * sx, 0.33 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((0.32 * sx, 0.335 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[(2) の 5000 s])
  circle((0.049 * sx, 0), radius: 0.06, fill: c.orange, stroke: none)
})

// 図3：遠くから見える熱の源の位置
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  arc((0, 0), start: 5deg, stop: 175deg, radius: a, anchor: "origin", stroke: (paint: c.red, thickness: 2.2pt))
  arc((0, 0), start: 185deg, stop: 355deg, radius: a, anchor: "origin", stroke: (paint: c.blue, thickness: 2.2pt))
  line((0, -1.5), (0, 2.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.16), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  for d in (50deg, 130deg) {
    arr((1.08 * a * calc.cos(d), 1.08 * a * calc.sin(d)), (1.6 * a * calc.cos(d), 1.6 * a * calc.sin(d)), color: c.red, w: 0.9pt, s: 0.4)
    arr((1.6 * a * calc.cos(d), -1.6 * a * calc.sin(d)), (1.08 * a * calc.cos(d), -1.08 * a * calc.sin(d)), color: c.blue, w: 0.9pt, s: 0.4)
    arr((0.92 * a * calc.cos(d), 0.92 * a * calc.sin(d)), (0.5 * a * calc.cos(d), 0.5 * a * calc.sin(d)), color: c.red, w: 0.9pt, s: 0.4)
    arr((0.5 * a * calc.cos(d), -0.5 * a * calc.sin(d)), (0.92 * a * calc.cos(d), -0.92 * a * calc.sin(d)), color: c.blue, w: 0.9pt, s: 0.4)
  }
  circle((0, 1.5 * a), radius: 0.08, fill: c.orange, stroke: none)
  line((0.12, 1.5 * a), (1.75, 1.5 * a), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.8, 1.5 * a), anchor: "west", lab(size: 8pt, fill: c.orange)[遠くから見える源（$z = 3 a \/ 2$）])
  content((1.8, 0.62), anchor: "west", lab(size: 8pt, fill: c.red)[上半分：熱を出す])
  content((1.8, -0.72), anchor: "west", lab(size: 8pt, fill: c.blue)[下半分：熱を吸う])
})

#solution([1], level: "sogo", title: [岩の中の球形の殻を、上半分だけ温める], aim: [1つの場面を、早い時刻・中心の温度・落ち着いた温度・遠くの温度に分けて、それぞれに合う道具（熱核、球面の平均と変数分離、$P_l$ の展開、多重極展開）を選ぶこと。], fuda: "26", back: [第1節の方程式の型と条件、第3節の温度の違う2本の棒、第2節の拡散方程式の変数分離、第6節の球座標のラプラシアン、第7・8節のルジャンドル多項式、第9節の球面の上の値からの解、第10節の多重極展開])[
  #plan[
    早い時刻には、熱は殻の近くにしかいないので、殻は平らな壁に見えます。中心の温度は、球面の上の平均をとると向きの違いが消えて、距離だけの問題になります。$r$ をかけると、両端が0の棒と同じ式です。

    落ち着いたあとは、球面の上の値を $P_l$ に分け、中では $r^l$、外では $1 \/ r^(l + 1)$ を選びます。遠くで目立つのは $l = 0$ と $l = 1$ の項だけなので、この2つを、1点の源の温度と比べます。
  ]
  #solve[
    #strong[(1)]　殻の中では、温度は3次元の拡散方程式を満たします。初めの条件は、どこでも $u = 0$ です。境界の条件は、殻の上の値を決めるディリクレ条件で、中心では有限です。
    $ (partial u) / (partial t) = D nabla^2 u, quad u(r, theta, 0) = 0, quad u(a, theta, t) = cases(U_0 quad & (0 <= theta < pi \/ 2), 0 & (pi \/ 2 < theta <= pi)) $
    時刻について1階なので、放物型です。温度が時刻によらなくなると $partial u \/ partial t = 0$ なので、方程式はラプラス方程式 $nabla^2 u = 0$ に変わり、楕円型になります。

    ラプラス方程式の解は、境界の全体で値を決めれば、ただ1つに決まります。だから、初めの条件は要りません。初めの温度が違っていても、落ち着いた温度との差は、殻の上で0の拡散方程式の解なので、時間とともに消えます。初めの温度は、落ち着くまでの途中のようすだけを変えます。

    #kotae[$partial u \/ partial t = D nabla^2 u$（放物型）、初めは $u = 0$、殻の上半分で $U_0$、下半分で0。落ち着くと $nabla^2 u = 0$（楕円型）。境界の値だけで解が1つに決まるので、初めの条件は要らない。]

    #strong[(2)]　深さ $x > 0$ の岩で解きたいのは、初めの温度が0で、端 $x = 0$ がいつも $U_0$ の問題です。かわりに、$x < 0$ で初めの温度が $2 U_0$、$x > 0$ で0の、無限に長い棒を考えます。熱核 $G(x, t) = ee^(-x^2 \/ (4 D t)) \/ sqrt(4 pi D t)$ を使うと、その温度は次のとおりです。
    $ u = 2 U_0 integral_(-infinity)^0 G(x - x', t) dif x' = 2 U_0 integral_x^infinity G(y, t) dif y $
    2つ目の式では、$y = x - x'$ とおきました。$G$ は面積が1の偶関数なので、$x = 0$ では、どの時刻でも $2 U_0 times 1 \/ 2 = U_0$ です。$x > 0$ の部分は、方程式も、初めの条件も、端の条件も、もとの問題と同じです。

    $y = sqrt(4 D t) thin w$ とおくと、$G dif y = ee^(-w^2) dif w \/ sqrt(pi)$ なので、問題文の式になります。

    端から中へ入る熱は、フーリエの法則から、$-kappa partial u \/ partial x$ の $x = 0$ での値です。上の式では、$x$ は積分の下の端にあります。だから、$x$ で微分すると $-2 U_0 G(x, t)$ です。
    $ -kappa (partial u) / (partial x) (0, t) = 2 kappa U_0 G(0, t) = (2 kappa U_0) / sqrt(4 pi D t) = (kappa U_0) / sqrt(pi D t) $

    幅が $a \/ 10$ になるのは、$2 D t = a^2 \/ 100$ のときです。
    $ t = a^2 / (200 D) = (1.0 "m")^2 / (200 times 1.0 times 10^(-6) space "m"^2"/s") = 5.0 times 10^3 "s" $
    約1時間20分です。このころ、殻を平らな壁とみなした誤差は、1割あまりです（幅と半径の比くらい）。もっと早い時刻なら、誤差はさらに小さくなります。

    #kotae[初めの温度が $2 U_0$ と0の棒をつなぐと、つなぎ目はいつも $U_0$ なので、$x > 0$ の温度が求める解になる。入る熱は $2 kappa U_0 G(0, t) = kappa U_0 \/ sqrt(pi D t)$。幅が $a \/ 10$ になるのは $5.0 times 10^3$~s。]

    #strong[(3)]　#strong[平均の式]　温度は方位角によらないので、拡散方程式を球座標で書くと次のようになります。
    $ (partial u) / (partial t) = D [1 / r^2 (partial) / (partial r) (r^2 (partial u) / (partial r)) + 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta (partial u) / (partial theta))] $
    両辺に $(1 \/ 2) sin theta$ をかけて、$theta$ について0から $pi$ まで積分します。左辺と、右辺の第1項では、積分と微分の順序を入れかえると $overline(u)$ が現れます。第2項は、$sin theta$ が打ち消し合って、微分の積分になります。
    $ D / (2 r^2) integral_0^pi (partial) / (partial theta) (sin theta (partial u) / (partial theta)) dif theta = D / (2 r^2) [sin theta (partial u) / (partial theta)]_0^pi = 0 $
    殻の中（$r < a$）では $u$ はなめらかで、両端で $sin theta = 0$ だからです。残った式が、示したい式です。

    #strong[棒の問題に直す]　殻の上の平均は、上半分と下半分の面積が等しいので、$overline(u)(a, t) = U_0 \/ 2$ です。$v = U_0 \/ 2 - overline(u)$ も同じ方程式を満たし、$r = a$ で0、初めはどこも $U_0 \/ 2$ です。ここで $r v$ を $r$ で2回微分してみます。
    $ (partial^2 (r v)) / (partial r^2) = 2 (partial v) / (partial r) + r (partial^2 v) / (partial r^2) = 1 / r (partial) / (partial r) (r^2 (partial v) / (partial r)) $
    そこで、$v$ の式に $r$ をかけると、$r v$ の式は棒の拡散方程式と同じ形になります。
    $ (partial (r v)) / (partial t) = D (partial^2 (r v)) / (partial r^2) $

    $r = 0$ では、$v$ が有限なので $r v = 0$ です。$r = a$ でも0で、初めの値は $U_0 r \/ 2$ です。両端が0の、長さ $a$ の棒の問題なので、$sin$ の級数で解けます。係数は、部分積分で求めます。
    $ b_n = 2 / a integral_0^a (U_0 r) / 2 sin (n pi r) / a dif r = U_0 / a [-(a r) / (n pi) cos (n pi r) / a]_0^a = (-1)^(n + 1) (U_0 a) / (n pi) $
    （部分積分の残りの $cos(n pi r \/ a)$ の積分は0です。）したがって、$v$ は次のように書けます。
    $ v = 1 / r sum_(n = 1)^infinity (-1)^(n + 1) (U_0 a) / (n pi) sin (n pi r) / a ee^(-n^2 t \/ tau), quad tau = a^2 / (pi^2 D) $

    #strong[中心の温度]　$r -> 0$ では $sin(n pi r \/ a) \/ r -> n pi \/ a$ です。また、中心のまわりの小さな球面の上の平均は、$r -> 0$ で中心の値に近づくので、$u(0, t) = U_0 \/ 2 - v(0, t)$ です。
    $ u(0, t) = U_0 / 2 - U_0 sum_(n = 1)^infinity (-1)^(n + 1) ee^(-n^2 t \/ tau) = U_0 / 2 [1 + 2 sum_(n = 1)^infinity (-1)^n ee^(-n^2 t \/ tau)] $

    #kotae[角の部分は、球面の平均をとると $[sin theta partial u \/ partial theta]_0^pi = 0$ で消える。$r v$ は両端が0の棒と同じ式を満たし、$r -> 0$ として $u(0, t) = (U_0 \/ 2) [1 + 2 sum (-1)^n ee^(-n^2 t \/ tau)]$。]

    #strong[(4)]　最後の値は $U_0 \/ 2$ です。90% になるころには $n = 1$ の項だけが残っているとみて、$1 - 2 ee^(-t \/ tau) = 0.9$ を解きます。
    $ ee^(t \/ tau) = 20, quad t = tau ln 20 approx 3.00 tau, quad tau = 1.0^2 / (9.87 times 1.0 times 10^(-6)) approx 1.01 times 10^5 "s" $
    時刻は約 $3.0 times 10^5$~s で、約3.5日です。このとき $n = 2$ の項は $2 ee^(-4 times 3.00) approx 1 times 10^(-5)$ で、落としてかまいません。

    (2) の 5000 s から見ると、約60倍の時間です。10 cm まで広がるには1時間あまりでも、その10倍の深さの中心がほぼ落ち着くには、何日もかかります（図2）。

    #zu([2], fig2, [中心の温度。(2) の時刻には、中心はまだ温まりはじめていない。])

    #kotae[$t approx tau ln 20 approx 3.0 times 10^5$~s、約3.5日。]

    #strong[(5)]　殻の上の値は、平均の $U_0 \/ 2$ に、上半分で $+U_0 \/ 2$、下半分で $-U_0 \/ 2$ の段を足したものです。段を、与えられた展開で書きます。
    $ u(a, theta) = U_0 / 2 + U_0 / 2 (3 / 2 P_1 - 7 / 8 P_3 + 11 / 16 P_5 - dots) $
    ラプラス方程式の軸対称な解のうち、中心で有限なのは $r^l P_l$ です。$r = a$ で上の値に合わせるには、$P_l$ の項に $(r \/ a)^l$ をかけます。
    $ u = U_0 [1 / 2 + 3 / 4 (r / a) P_1 - 7 / 16 (r / a)^3 P_3 + 11 / 32 (r / a)^5 P_5 - dots] $
    解は一意なので、これが求める温度です。

    #strong[赤道面の温度]　いまの温度 $u$ を、赤道面で上下に折り返した温度を $u^*$ とします。$u^*$ は、上半分が0、下半分が $U_0$ の問題の解です。$u + u^*$ もラプラス方程式を満たし、殻の上ではどこでも $U_0$ なので、殻の中でもどこでも $U_0$ です。赤道面の上の点は、折り返しても動かないので $u = u^*$ です。だから $2 u = U_0$、つまり $u = U_0 \/ 2$ です。

    #kotae[殻の上の値を、平均 $U_0 \/ 2$ と段に分け、$P_l$ の項に $(r \/ a)^l$ をかける。上下を折り返した解との和がどこでも $U_0$ なので、赤道面では $U_0 \/ 2$。]

    #strong[(6)]　$z$ 軸の正の側では $P_l (1) = 1$ です。$r \/ a = 1 \/ 2$ を入れます。
    $ u = U_0 (0.5 + 0.375 - 7 / 128 + 11 / 1024) approx U_0 (0.875 - 0.0547 + 0.0107) approx 0.831 U_0 $

    中心の近くでは、$r^3$ より先の項は小さく、$r P_1 = r cos theta = z$ なので、$u approx U_0 (1 \/ 2 + 3 z \/ (4 a))$ です。熱の流れの密度は、フーリエの法則から求まります。
    $ bold(j) = -kappa nabla u = -(3 kappa U_0) / (4 a) bold(e)_z, quad (3 times 2.5 times 80) / (4 times 1.0) = 150 space "W/m"^2 $

    #kotae[$z = a \/ 2$ で約 $0.831 U_0$（約 66 K）。中心の熱の流れは下向き（$-z$ の向き）で、大きさは $3 kappa U_0 \/ (4 a) = 150$~W/m²。]

    #strong[(7)]　外では、遠くで0に近づく $1 \/ r^(l + 1)$ の形を使います。$r = a$ での値は中と同じなので、$(r \/ a)^l$ を $(a \/ r)^(l + 1)$ にかえるだけです。
    $ u = U_0 [1 / 2 (a / r) + 3 / 4 (a / r)^2 P_1 - 7 / 16 (a / r)^4 P_3 + dots] $

    半径 $r$（$r > a$）の球面を通って外へ出る熱は、$-kappa partial u \/ partial r$ を球面で積分したものです。$l >= 1$ の項は、直交性から $integral_(-1)^1 P_l dif x = 0$（$x = cos theta$）なので、球面の全体では0です。残るのは $l = 0$ の項だけです。
    $ 4 pi r^2 times kappa (U_0 a) / (2 r^2) = 2 pi kappa a U_0 $
    この値は $r$ によらないので、同じ量の熱が、どの球面も通りぬけて遠くへ出ていきます。数値を入れます。
    $ 2 pi kappa a U_0 = 2 times 3.14 times 2.5 times 1.0 times 80 approx 1.3 times 10^3 "W" $

    #kotae[$u = U_0 [(1 \/ 2)(a \/ r) + (3 \/ 4)(a \/ r)^2 P_1 - (7 \/ 16)(a \/ r)^4 P_3 + dots]$。\ 外へ出る熱は $l = 0$ の項だけで決まり、$2 pi kappa a U_0 approx 1.3$~kW。]

    #strong[(8)]　$z$ 軸の上の $z = z_0$ に源を置くと、点 $(r, theta)$ までの距離の逆数は、遠くでは母関数の級数で $1 \/ r + (z_0 \/ r^2) cos theta + dots$ です。源の温度は次のように書けます。
    $ q / (4 pi kappa) (1 / r + (z_0 cos theta) / r^2 + dots) $
    (7) の $1 \/ r$ の項と比べると、$q \/ (4 pi kappa) = U_0 a \/ 2$ です。このとき $q = 2 pi kappa a U_0$ で、(7) の熱と合っています。$1 \/ r^2$ の項も比べて、$z_0$ を決めます。
    $ (U_0 a) / 2 z_0 = 3 / 4 U_0 a^2 quad "より" quad z_0 = 3 / 2 a = 1.5 "m" $

    $z_0$ は、殻の上の熱の源を、熱の量で重みをつけて平均した位置です。殻のどの部分も熱を出しているなら、重みがすべて正なので、平均の位置は $-a$ と $a$ のあいだに入るはずです。

    ところが、下半分は岩の中でいちばん温度の低いところです（岩の中では極大にも極小にもならず、遠くで0に近づくので、温度はどこでも0と $U_0$ のあいだにあります）。だから、下半分は熱を吸っていて、重みは負です（図3）。負の重みは、熱の合計を減らします。一方、下半分では $z$ も負なので、熱の量と $z$ の積は正で、上の側に加わります。合計が小さくなり、積の和が大きくなるので、平均の位置は上へずれます。

    重みに負があると、平均の位置は、殻の外にも出られます。たとえば、$z = a \/ 2$ に重み2、$z = -a \/ 2$ に重み $-1$ を置くと、合計は1、積の和は $a + a \/ 2$ で、平均の位置は $3 a \/ 2$ です。

    #zu([3], fig3, [殻の上半分は熱を出し、下半分は熱を吸う。遠くからは、殻よりも上にある1点に源があるように見える。])

    #kotae[$z_0 = 3 a \/ 2 = 1.5$~m。下半分が熱を吸う（負の源になる）ので、重みつきの平均の位置が、殻の外へ出る。]
  ]
  #verify(
    unit: [$kappa U_0 \/ sqrt(pi D t)$ は (W/(m·K))·K ÷ m $=$ W/m²、$2 pi kappa a U_0$ は (W/(m·K))·m·K $=$ W で、そろっています。$a^2 \/ D$ は m² ÷ (m²/s) $=$ s です。],
    limit: [(2) の熱は、$t -> 0$ で限りなく大きくなります。殻のすぐ中が、はじめは冷たいままだからです。(3) で $t -> infinity$ とすると、中心は $U_0 \/ 2$ で、(5) に $r = 0$ を入れた値と同じです。(7) に $r = a$ を入れると、中と外の温度がつながります。],
    number: [(6) と同じ計算を、$z = -a \/ 2$ でもしてみます。奇数の $l$ の項の符号が変わり、$u approx 0.169 U_0$ です。$0.831$ との和は1で、(5) の対称性と合っています。(4) の時刻に、熱の広がりの幅 $sqrt(2 D t) = sqrt(0.61) approx 0.78$~m は、殻の半径と同じくらいです。],
  )
  #pitfall[
    #slip([(2) で、つなぐ棒の初めの温度を $U_0$ とする], [つなぎ目の温度は、2つの初めの温度の平均になります。], [$x = 0$ を入れると $U_0 \/ 2$ になり、殻の温度 $U_0$ と合いません。])
    #slip([(3) で、$overline(u)$ のまま $r overline(u)$ を $sin$ の級数で書く], [$r = a$ で $r overline(u) = a U_0 \/ 2$ で、0になりません。まず、落ち着いた値を引きます。], [$sin(n pi r \/ a)$ の和は $r = a$ で0なので、殻の温度がいつも0になってしまいます。])
    #slip([(8) で、源の位置を、殻の上半分のまん中あたり（$z = a \/ 2$）と考える], [下半分も、熱を吸う負の源としてはたらいています。], [$z_0 = a \/ 2$ では、$1 \/ r^2$ の項の係数が $U_0 a^2 \/ 4$ となり、(7) の $3 U_0 a^2 \/ 4$ の3分の1しかありません。])
  ]
  #further[
    殻のかわりに、温度を決めた球の表面を考えれば、球が冷めるときの中心の温度も、(3) と同じ級数で書けます。中心だけでなく、どの向きの温度も時刻とともに追うには、角の部分ごとに別の $r$ の形が要ります。その形は、第27巻第3節「ベッセル関数」で扱います。
  ]
]
