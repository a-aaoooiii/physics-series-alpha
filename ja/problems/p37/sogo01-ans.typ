#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：θ と μ（横は (μ − μ1)/ε、μ1 = −ε0 − 2ε）。幅10の輪にした正方格子の転送行列で計算した値（150 K の x = 0 は厳密な式の値 0.956）。
// h = (μ − μ1)/2。負の側は θ → 1 − θ
#let d250 = ((0, 0.5), (0.02, 0.5431), (0.04, 0.5846), (0.07, 0.6413), (0.1, 0.6895), (0.15, 0.7518), (0.2, 0.7966), (0.3, 0.8541), (0.4, 0.8889), (0.6, 0.9287), (0.8, 0.9507), (1.0, 0.9645))
#let d150 = ((0, 0.9557), (0.02, 0.9615), (0.04, 0.9658), (0.07, 0.9705), (0.1, 0.974), (0.15, 0.9784), (0.2, 0.9817), (0.3, 0.9864), (0.4, 0.9896), (0.6, 0.9936), (0.8, 0.9959), (1.0, 0.9974))
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.2
  let sy = 3.0
  let x0 = -1.12 * sx
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((x0, 0), (1.18 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((x0, 0), (x0, 1.14 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.2 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$mu$])
  content((x0, 1.16 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$theta$])
  for (v, t) in ((0.5, [0.5]), (1, [1])) {
    line((x0 - 0.06, v * sy), (x0 + 0.06, v * sy), stroke: 0.5pt + c.sub)
    content((x0 - 0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  line((x0, 0.5 * sy), (0, 0.5 * sy), stroke: dot)
  for (v, t) in ((-1, [$-epsilon_0 - 3 epsilon$]), (0, [$-epsilon_0 - 2 epsilon$]), (1, [$-epsilon_0 - epsilon$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: 0.5pt + c.sub)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  let up(d) = d.map(p => (p.at(0) * sx, p.at(1) * sy))
  let dn(d) = d.map(p => (-p.at(0) * sx, (1 - p.at(1)) * sy))
  line(..dn(d250).rev(), ..up(d250).slice(1), stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  line(..dn(d150).rev(), stroke: 1.4pt + c.orange)
  line(..up(d150), stroke: 1.4pt + c.orange)
  line((0, (1 - 0.9557) * sy), (0, 0.9557 * sy), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  circle((0, (1 - 0.9557) * sy), radius: 0.06, fill: c.orange, stroke: none)
  circle((0, 0.9557 * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((0.1, 0.12 * sy), anchor: "west", lab(size: 8.5pt, fill: c.orange)[0.04])
  content((-0.1, 0.92 * sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[0.96（150 K）])
  content((0.26 * sx, 0.76 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[250 K（$T > T_upright(c)$）])
})

#solution([1], level: "sogo", title: [表面についた原子の層：まばらな気体から臨界点まで], aim: [1つの場面を、イジング模型に読みかえ、常磁性から臨界点までの道具を順に使うこと。どの量が何にあたるかを、いつも言えるようにすること。], fuda: "37", back: [第2節の常磁性、第1節の第2ビリアル係数、第3〜6節のイジング模型・1次元の鎖・平均場近似・秩序変数、第7〜10節の磁化率・1次転移・臨界指数・普遍性、第36巻の表面の席])[
  #plan[
    「席に原子がある・ない」は、「向きが上・下」と同じ2択です。そこで、$n_i$ を $sigma_i$ に読みかえると、引き合いは $J$ に、化学ポテンシャルは磁場の項 $h$ にあたります。いちど対応を作れば、あとは、イジング模型で知っている結果を、面の言葉に訳していくだけです。

    数値では、$J \/ k_upright(B) = 300 \/ 4 = 75$~K をいつも使います。また、$h = 0$（$theta = 1 \/ 2$ をはさんで対称になるところ）が、すべての小問の軸になります。
  ]
  #solve[
    #strong[(1)]　$epsilon = 0$ なら席どうしは無関係なので、1つの席だけを考えます。$E - mu N$ は、空なら $0$、原子があれば $-(mu + epsilon_0)$ です。確率は $1$ と $ee^(beta (mu + epsilon_0))$ に比例するので、$x = (mu + epsilon_0) \/ (2 k_upright(B) T)$ とおくと
    $ theta = ee^(2 x) / (1 + ee^(2 x)), quad 2 theta - 1 = (ee^(2 x) - 1) / (ee^(2 x) + 1) = (ee^x - ee^(-x)) / (ee^x + ee^(-x)) = tanh x $
    です。3つ目の等号では、分子と分母に $ee^(-x)$ をかけました。

    常磁性では、向きの平均が $tanh (h \/ (k_upright(B) T))$ でした。比べると、$(mu + epsilon_0) \/ 2$ が磁場の項 $h$ に、$2 theta - 1$ が向きの平均にあたります。原子のある席が上向き、空の席が下向きです。気体の圧力を上げて $mu$ を大きくすることが、磁場を強くすることにあたります。

    #kotae[$2 theta - 1 = tanh [(mu + epsilon_0) \/ (2 k_upright(B) T)]$。磁場の項には $(mu + epsilon_0) \/ 2$、向きの平均には $2 theta - 1$ があたる。]

    #strong[(2)]　隣り合う組の両方に原子があるときだけ $n_i n_j = 1$ なので
    $ E - mu N = -epsilon sum_(chevron.l i j chevron.r) n_i n_j - (mu + epsilon_0) sum_i n_i $
    です。$n_i = (1 + sigma_i) \/ 2$ を入れると、組1つの分は
    $ n_i n_j = 1 / 4 (1 + sigma_i + sigma_j + sigma_i sigma_j) $
    です。組について足すと、正方格子では1つの席が4つの組に入るので、$sigma_i + sigma_j$ の和は $4 sum_i sigma_i$ になります。したがって
    $ E - mu N = -epsilon / 4 sum_(chevron.l i j chevron.r) sigma_i sigma_j - (epsilon + (mu + epsilon_0) / 2) sum_i sigma_i + "定数" $
    で、$J = epsilon \/ 4$、$h = (mu + epsilon_0) \/ 2 + epsilon$ のイジング模型です。

    $theta = 1 \/ 2$ は、向きの平均が0ということです。300 K では向きは自然にはそろわないので（(5) で、$T_upright(c)$ が 170 K とわかります）、これは $h = 0$ のとき、つまり $mu = -epsilon_0 - 2 epsilon$ のときです。

    $epsilon = 0$ なら $mu = -epsilon_0$ なので、$mu$ は $2 epsilon$ だけ低くなっています。圧力は $ee^(beta mu)$ に比例し、300 K では $beta epsilon = 1$ なので、圧力は $ee^(-2 beta epsilon) = ee^(-2) = 0.135$ 倍です。半分埋まった面では、1つの席の隣に平均2個の原子がいて引きとめるので、低い圧力で足ります。

    #kotae[$J = epsilon \/ 4$、$h = (mu + epsilon_0) \/ 2 + epsilon$。300 K で $theta = 1 \/ 2$ になる圧力は、引き合いがないときの $ee^(-2) = 0.14$ 倍。]

    #strong[(3)]　原子がまばらなら、気体と同じように、2個ずつの組の項だけを考えます。原子2個の位置の因子を $1 + f$、$f = ee^(-beta u) - 1$ と書きます（$u$ は、2個の位置で決まるエネルギー）。1個の位置を決めたとき、もう1個の席ごとの $f$ は、次の3種類です。
    - 同じ席（1つ）：2個は入れないので、$f = -1$
    - 隣の席（4つ）：$u = -epsilon$ なので、$f = ee^(beta epsilon) - 1$
    - それより遠い席：$u = 0$ なので、$f = 0$

    もう1個が $M$ 個の席のどこにあるかで平均すると、$chevron.l f chevron.r = c \/ M$、$c = -1 + 4 (ee^(beta epsilon) - 1)$ です。原子の組は $N^2 \/ 2$ 個なので、力がないときの自由エネルギー $F_"理想"$ からの変化は、気体のときと同じ形になります。
    $ F - F_"理想" = -k_upright(B) T N^2 / 2 chevron.l f chevron.r = -k_upright(B) T (c N^2) / (2 M) $

    $F_"理想"$ のうち広さによる部分は、1個の席の選び方が $M$ 通りなので、$-N k_upright(B) T ln M$ です。層の面積は $M A_1$ で、縁を押す力は、自由エネルギーを面積で微分してマイナスをつけたものです。
    $ Pi = -1 / A_1 (partial F) / (partial M) = (k_upright(B) T) / A_1 (N / M - (c N^2) / (2 M^2)) $
    $N \/ M = theta$ を入れて、$A_1 \/ (k_upright(B) T)$ をかけます。
    $ (Pi A_1) / (k_upright(B) T) = theta - c / 2 theta^2, quad B = -c / 2 = 1 / 2 [1 - 4 (ee^(beta epsilon) - 1)] $

    $B = 0$ は $ee^(beta epsilon) = 5 \/ 4$ のときで、$T = 300 "K" \/ ln 1.25 = 300 "K" \/ 0.223 approx 1.3 times 10^3$~K です。これより高い温度では「同じ席に入れない」効果が、低い温度では引き合いが勝ちます。気体のボイル温度にあたります。

    #kotae[同じ席で $-1$、隣の4席で $ee^(beta epsilon) - 1$ を足し、$-1 \/ 2$ をかけると $B$ になる。$B = 0$ になる温度は $1.3 times 10^3$~K。]

    #strong[(4)]　1列の席では、1つの席が2つの組に入るだけなので、$sigma_i + sigma_j$ の和は $2 sum_i sigma_i$ です。(2) と同じ計算で、$J = epsilon \/ 4$ は変わらず、$h$ の中の $epsilon$ が $epsilon \/ 2$ になります。さらに、$epsilon_0$ が $epsilon_0 + 2 epsilon$ に変わるので、列の $h$ は次のとおりです。
    $ h_"列" = (mu + epsilon_0 + 2 epsilon) / 2 + epsilon / 2 = (mu + epsilon_0 + 3 epsilon) / 2 $

    1次元の鎖では、$T > 0$ なら、$h = 0$ のとき向きの平均は0です。だから、$theta = 1 \/ 2$ になるのは $h_"列" = 0$、つまり $mu = -epsilon_0 - 3 epsilon$ のときです。面で $h = 0$ になる $mu = -epsilon_0 - 2 epsilon$ より、$epsilon$ だけ低くなっています。

    60 K では $beta epsilon = 300 \/ 60 = 5$ なので、圧力は $ee^(-beta epsilon) = ee^(-5) = 0.0067$ 倍です。隣は2つ少なくても、壁に触れる得のほうが大きいので、段差の列は、面よりずっと低い圧力で半分埋まります。

    次に、いっせいに埋まるかを考えます。$h = 0$ の鎖では、隣どうしの積 $sigma_i sigma_(i + 1)$ が互いに独立で、$plus.minus 1$ の確率は $ee^(plus.minus beta J)$ に比例しました。埋まった席と空の席が隣り合う組（境）の割合は、逆向きになる確率です。
    $ ee^(-beta J) / (ee^(beta J) + ee^(-beta J)) = 1 / (ee^(2 beta J) + 1) = 1 / (ee^(epsilon \/ (2 k_upright(B) T)) + 1) $
    60 K では $ee^(2.5) = 1 \/ sqrt(0.0067) approx 12$ なので、およそ13組に1つが境です。

    冷やすと境は急に減りますが、$T > 0$ ではなくなりません。長い列には、埋まった区間と空の区間がいくつもでき、入りまじります。圧力を上げると、埋まった区間が少しずつ長くなり、$theta$ は切れ目なく増えます。いっせいに埋まることは起こりません。1次元のイジング模型が $T > 0$ でそろわないことと、同じです。

    #kotae[列では $h = (mu + epsilon_0 + 3 epsilon) \/ 2$ となり、圧力は $ee^(-5) = 0.0067$ 倍。\ $T > 0$ では埋まった区間と空の区間の境がなくならず、$theta$ は切れ目なく変わるので、いっせいに埋まることは起こらない。]

    #strong[(5)]　正方格子では隣が4つなので、平均場近似では $k_upright(B) T_upright(c) = 4 J = epsilon$、つまり 300 K です。厳密な結果では $2.269 times 75 "K" approx 170$~K です。平均場近似は、ゆらぎがそろった状態をこわす効果を無視するので、高く出ます。

    $h = 0$、つまり $mu = -epsilon_0 - 2 epsilon$ では、すべての $sigma_i$ の符号を変えてもエネルギーは変わりません。面の言葉では、原子のある席と空の席を入れかえる対称性です。まばらな状態で、原子と空の席を全部入れかえると、混んだ状態になります。

    $T_upright(c)$ より下では、面はどちらか一方を選びます。秩序変数は、向きの平均にあたる $2 theta - 1$ です。対称な状態（$theta = 1 \/ 2$）で0になり、2つの状態の $theta$ の差に等しい大きさをもちます。

    #kotae[平均場近似で 300 K、厳密な結果で 170 K。原子のある席と空の席を入れかえる対称性が破れている。秩序変数は $2 theta - 1$（2つの状態の $theta$ の差でもよい）。]

    #strong[(6)]　150 K では $2 J \/ (k_upright(B) T) = 2 times 75 \/ 150 = 1$ なので
    $ m_0 = (1 - 1 / 1.907)^(1 \/ 8) = 0.476^(1 \/ 8) = 0.911 $
    です。向きの平均を $theta = (1 + chevron.l sigma chevron.r) \/ 2$ で直します。
    - $h$ が0より少し小さいとき：$chevron.l sigma chevron.r = -m_0$ で、$theta = 0.089 \/ 2 approx 0.04$
    - $h$ が0より少し大きいとき：$chevron.l sigma chevron.r = +m_0$ で、$theta = 1.911 \/ 2 approx 0.96$

    圧力を上げると $mu$ が増え、$mu = -epsilon_0 - 2 epsilon$ で $h$ が負から正に変わり、$theta$ がとびます。

    $T > T_upright(c)$ では、$h = 0$ で $theta = 1 \/ 2$ を通り、切れ目なく増えます（図2）。どちらのグラフも、点 $(-epsilon_0 - 2 epsilon, 1 \/ 2)$ のまわりに半回転させると、自分に重なります。原子と空の席の入れかえの対称性の表れです。

    $2 theta - 1$ は、1個あたりの自由エネルギーを $h$ で微分してマイナスをつけたもの、つまり1階の微分です。それがとぶので、1次転移です。気体が、圧力を上げると急に液体になるのと同じ形です。

    #zu([2], fig2, [埋まった席の割合 $theta$ と化学ポテンシャル $mu$。$T > T_upright(c)$（青の破線）では切れ目なく増え、150 K（橙）では、$mu = -epsilon_0 - 2 epsilon$ で 0.04 から 0.96 へとぶ。])

    #kotae[$m_0 = 0.911$ から、$theta = (1 minus.plus 0.911) \/ 2$ で、0.04 から 0.96 へとぶ。グラフは図2。自由エネルギーの1階の微分である $theta$ がとぶので、1次転移。]

    #strong[(7)]　平均場近似では $chevron.l sigma chevron.r = tanh [beta (4 J chevron.l sigma chevron.r + h)]$ です。$T > T_upright(c)$ で $h$ が小さいと、$tanh y approx y$ として、$k_upright(B) T_upright(c) = 4 J$ を使うと
    $ chevron.l sigma chevron.r = h / (k_upright(B) (T - T_upright(c))) $
    です。$theta = (1 + chevron.l sigma chevron.r) \/ 2$、$h = (mu + epsilon_0) \/ 2 + epsilon$ なので、合成関数の微分で、$1 \/ 2$ が2回かかります。
    $ (partial theta) / (partial mu) = 1 / 2 (partial chevron.l sigma chevron.r) / (partial h) (partial h) / (partial mu) = 1 / 2 times 1 / (k_upright(B) (T - T_upright(c))) times 1 / 2 = 1 / (4 k_upright(B) (T - T_upright(c))) $

    粒子の数のゆらぎは、化学ポテンシャルへの応答と $chevron.l N^2 chevron.r - chevron.l N chevron.r^2 = k_upright(B) T thin partial chevron.l N chevron.r \/ partial mu$ で結ばれています。$chevron.l N chevron.r = M theta$ を入れて、$M$ で割ります。
    $ (chevron.l N^2 chevron.r - chevron.l N chevron.r^2) / M = k_upright(B) T (partial theta) / (partial mu) = T / (4 (T - T_upright(c))) $

    $T -> infinity$ では $1 \/ 4$ になります。互いに無関係な席が、確率 $1 \/ 2$ で埋まるときの分散 $theta (1 - theta)$ と同じです。$T -> T_upright(c)$ では限りなく大きくなります。離れた席どうしが連動し、混んだ領域とまばらな領域が、大きなかたまりで現れたり消えたりするからです。臨界点の液体で、密度のゆらぎが大きくなるのと同じことです。

    #kotae[数のゆらぎは、席1つあたり $T \/ [4 (T - T_upright(c))]$。$T -> infinity$ では無関係な席の $1 \/ 4$、$T -> T_upright(c)$ では席どうしが遠くまで連動して発散する。]

    #strong[(8)]　2つの状態の $theta$ は $(1 plus.minus m_0) \/ 2$ なので、差は $m_0$ です。$T_upright(c)$ の近くで $m_0 prop (-t)^beta$ なので（この $beta$ は臨界指数）、$-t$ が $1 \/ 100$ になると、差は $1 \/ 100^beta$ になります。
    - 平均場近似：$100^(1 \/ 2) = 10$ で、10分の1。0.69 は 0.069 になるはず。
    - 3次元イジング模型：$100^(0.326) = 4.49$ で、4.5分の1。0.15 になるはず。
    - 2次元イジング模型：$100^(1 \/ 8) = 1.78$ で、1.8分の1。0.39 になるはず。

    調べた値は $0.69 \/ 0.39 approx 1.8$ なので、2次元イジング模型に合います。

    #kotae[平均場近似で10分の1、3次元で4.5分の1、2次元で1.8分の1。調べた値は1.8分の1で、2次元イジング模型に合う。]

    #strong[(9)]　$T_upright(c)$ に近づくと、相関長 $xi$ が限りなくのびます。2次元イジング模型では $xi prop abs(t)^(-1)$ なので、$-t$ が $1 \/ 100$ になると100倍です。$xi$ が席の間隔よりずっと長くなると、臨界点のまわりのふるまいは、$xi$ ほどの大きさのかたまりで決まり、原子の種類や席の細かい並び方は、ならされて見えなくなります。

    残るのは、空間の次元、秩序変数の成分の数、相互作用の届く範囲だけです。液体と気体も、面の上の原子も、秩序変数は密度の差で1成分、相互作用は近くにしか届きません。違うのは次元です。ふつうの液体と気体は3次元、面の上の原子は2次元なので、同じ原子でも $beta$ が違います。

    ななめ向かいの2個も引き合うと、埋まった席どうし、空の席どうしが、さらに集まりやすくなるので、$T_upright(c)$ は上がります。けれども、次元も、成分の数も、引き合いが近くにしか届かないことも、前と同じです。$xi$ が何百、何千もの席にまたがると、引き合いが隣の席までか、ななめの席までかの違いは見えなくなり、$beta$ は $1 \/ 8$ のままです。

    #kotae[臨界指数を決めるのは、次元と成分の数と相互作用の届く範囲。面は2次元、ふつうの液体と気体は3次元なので違う。\ ななめの引き合いを足すと $T_upright(c)$ は上がるが、$xi$ がのびる（$-t$ が $1 \/ 100$ で100倍）と違いは見えなくなるので、$beta$ は変わらない。]
  ]
  #verify(
    unit: [$beta epsilon$、$theta$、$B$ は単位のない数です。$Pi A_1$ は（N/m）×（m²）$=$ J で、$k_upright(B) T$ と同じです。$partial theta \/ partial mu$ は 1/J で、$k_upright(B) T$ をかけたゆらぎには、単位がなくなります。],
    limit: [$epsilon -> 0$ では、(3) の $B$ は $1 \/ 2$ です。引き合いがなければ、$N$ 個の置き方は $M! \/ [N! (M - N)!]$ 通りです。このエントロピーを面積で微分すると、$Pi A_1$ を $k_upright(B) T$ で割ったものは $-ln (1 - theta) = theta + theta^2 \/ 2 + dots$ となり、合っています。(4) で、壁に触れる得がなければ、列が半分埋まる圧力は、面で $h = 0$ になる圧力の $ee^(beta epsilon)$ 倍です。引きとめる隣が2つ少ない分、高い圧力が要ることと合います。],
    number: [(6) の 0.911 を、平均場近似と比べます。150 K は平均場近似の $T_upright(c)$ の半分で、$m = tanh 2 m$ の正の解は 0.96 です。厳密な値のほうが小さく、ゆらぎが秩序を少しこわしています。(8) の 0.69 と 0.39 は、(6) の厳密な式に $t$ を入れた値とも合います。],
  )
  #pitfall[
    #slip([(2) で、$n_i n_j$ を展開したときの $sigma_i + sigma_j$ の項を落とす], [$J = epsilon \/ 4$ は正しく出ますが、$h$ に $epsilon$ が入らず、$theta = 1 \/ 2$ の圧力が、引き合いのないときと同じ（1倍）になります。], [隣が引きとめるので、低い圧力で埋まるはずです。圧力が変わらないという答えは、これと合いません。])
    #slip([(3) で、「同じ席には2個入れない」を忘れて $B = -2 (ee^(beta epsilon) - 1)$ とする], [$f$ の和には、同じ席の $-1$ も入ります。剛体球の気体で、中心が近づけない範囲を $f = -1$ として数えたのと同じです。], [どの温度でも $B < 0$ で、0になる温度がありません。$epsilon = 0$ で $B = 0$ となり、置き方を数えた $1 \/ 2$ とも合いません。])
    #slip([(7) で、$1 \/ 2$ を1回しかかけず、$partial theta \/ partial mu = 1 \/ [2 k_upright(B) (T - T_upright(c))]$ とする], [$1 \/ 2$ は、$chevron.l sigma chevron.r$ から $theta$ へ直すときと、$mu$ から $h$ へ直すときの、2回出ます。], [$T -> infinity$ の数のゆらぎが $1 \/ 2$ になります。0か1しかとらない量の分散は、いちばん大きくても $1 \/ 4$ です。])
  ]
  #further[
    実際の面では、席が三角格子の形に並ぶこともあり、原子は席のまわりでゆれています。こうした違いも $T_upright(c)$ を変えますが、2次元で、1成分で、近くにしか届かないという条件が同じなら、$beta$ は変わりません。この模型を計算機の中で動かし、面が埋まっていくようすを作る方法は、第63巻第11節「メトロポリス法」で扱います。
  ]
]
