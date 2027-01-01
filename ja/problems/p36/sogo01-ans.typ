#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：θ = P/(P + P0) を、P の常用対数を横軸にして描く。P0 = 5.0e-6 Pa（300 K）、5.4 Pa（450 K）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.78
  let sy = 2.6
  let x0 = -8
  let X(l) = (l - x0) * sx
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let th(l, p0) = 1 / (1 + p0 / calc.pow(10.0, l))
  line((-0.15, 0), (X(3.6), 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(3.6) + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$P$（Pa）])
  content((0, 1.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$theta$])
  for (l, t) in ((-7, [$10^(-7)$]), (-5, [$10^(-5)$]), (-3, [$10^(-3)$]), (-1, [$10^(-1)$]), (1, [$10$]), (3, [$10^3$])) {
    line((X(l), -0.06), (X(l), 0.06), stroke: st)
    content((X(l), -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (k, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0, sy), (X(3.3), sy), stroke: dot)
  line((0, 0.5 * sy), (X(0.73), 0.5 * sy), stroke: dot)
  curve(l => (X(l), th(l, 5.0e-6) * sy), -8, 3.2, n: 160, stroke: (paint: c.blue, thickness: 1.5pt))
  curve(l => (X(l), th(l, 5.4) * sy), -8, 3.2, n: 160, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  for l in (-3, -5, -7) { circle((X(l), th(l, 5.0e-6) * sy), radius: 0.075, fill: c.blue, stroke: none) }
  content((X(-3), sy + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$0.995$])
  content((X(-5) - 0.12, 0.68 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$0.67$])
  content((X(-7), 0.09 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$0.020$])
  content((X(-4.5), 0.3 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[300 K])
  content((X(1.35), 0.3 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[450 K])
})

// 図2：圧力の時間変化（両対数）。壁に分子がつかないとき（橙の破線）P1 e^(−t/t0)、t0 = 0.6737 s。
// 壁の分子も入れたとき（青）：t = T0[ln(θ1/θ) − (θ1 − θ)] + t0 ln(P1/P)、T0 = 600 τ
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.12
  let sy = 0.72
  let (lx0, ly0) = (-1.0, -7.4)
  let X(t) = (calc.log(t) - lx0) * sx
  let Y(p) = (calc.log(p) - ly0) * sy
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let p1 = 1.0e-3
  let p0 = 5.0e-6
  let t0 = 0.6737
  let tt = 33465.0
  let th(p) = p / (p + p0)
  line((-0.15, 0), (6.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 5.1 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 5.1 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$P$（Pa）])
  for (l, t) in ((0, [$1$]), (1, [$10$]), (2, [$10^2$]), (3, [$10^3$]), (4, [$10^4$]), (5, [$10^5$])) {
    line(((l - lx0) * sx, -0.06), ((l - lx0) * sx, 0.06), stroke: st)
    content(((l - lx0) * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (l, t) in ((-3, [$10^(-3)$]), (-4, [$10^(-4)$]), (-5, [$10^(-5)$]), (-6, [$10^(-6)$]), (-7, [$10^(-7)$])) {
    line((-0.06, (l - ly0) * sy), (0.06, (l - ly0) * sy), stroke: st)
    content((-0.12, (l - ly0) * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0, Y(1.0e-7)), (X(98800), Y(1.0e-7)), stroke: dot)
  // 壁なし
  curve(l => (X(calc.pow(10.0, l)), Y(p1 * calc.exp(-calc.pow(10.0, l) / t0))), -1, 0.793, n: 120, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  // 壁あり（P をパラメータに）
  curve(l => {
    let p = calc.pow(10.0, l)
    let t = tt * (calc.ln(th(p1) / th(p)) - (th(p1) - th(p))) + t0 * calc.ln(p1 / p)
    (X(t), Y(p))
  }, -3.029, -7.0, n: 160, stroke: (paint: c.blue, thickness: 1.5pt))
  content((X(7.0), Y(1.3e-6)), anchor: "west", lab(size: 8pt, fill: c.orange)[壁に分子がつかないとき])
  content((X(150), Y(1.5e-4)), anchor: "west", lab(size: 8pt, fill: c.blue)[壁の分子が出てくるとき])
  content((X(6.2) + 0.08, Y(1.0e-7) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.orange)[6 s])
  content((X(98800) + 0.1, Y(1.0e-7) + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.blue)[27 時間])
})

#solution([1], level: "sogo", title: [真空をつくる：空にするのは、空間か、壁か], display: [真空をつくる：\ 空にするのは、空間か、壁か], aim: [ボルツマン因子・分子の流束・平均自由行程・ゆらぎ・等分配則を1つの容器に使い、時間を決めているのが空間ではなく壁の分子であることを突き止めて、温める方法の意味を数で説明すること。], fuda: "36", back: [第9節の表面の席と粒子の数のゆらぎ、第7節の小さな穴を通る流束、第8節の平均自由行程、第6節のデュロン-プティの法則、第1節のボルツマン因子])[
  #plan[
    分子のいる場所は、空間と壁の2つです。はじめに、それぞれにいる数と、出ていく速さを別々に調べます。空間から口へ出る速さは流束で、壁から離れる速さは「つく数＝離れる数」のつり合いで決まります。

    数をくらべると、分子のほとんどが壁にいることが分かります。すると、引くのにかかる時間は、壁の分子が離れて、口を見つけるまでの時間で決まります。離れやすさは $ee^(-epsilon_0 \/ (k_upright(B) T))$ を通して温度で大きく変わるので、温めると排気時間が短くなります。
  ]
  #solve[
    #strong[(1)]　$theta = P \/ (P + P_0)$ の分母と分子を $P$ で割ると、$theta = 1 \/ (1 + P_0 \/ P)$ です。300 K では $P_0 = 5.0 times 10^(-6)$~Pa なので、次の値になります。
    #align(center, table(columns: 4, align: center + horizon, inset: (x: 10pt, y: 4pt), stroke: 0.5pt + c.line,
      [$P$（Pa）], [$1.0 times 10^(-3)$], [$1.0 times 10^(-5)$], [$1.0 times 10^(-7)$],
      [$P_0 \/ P$], [0.0050], [0.50], [50],
      [$theta$], [0.995], [0.67], [0.020],
    ))
    横軸を圧力の対数にすると、$theta$ は $P_0 \/ P$ だけで決まるので、温度を変えても曲線の形は同じで、左右にずれるだけです。どちらも、$P = P_0$ で $theta = 0.5$ を通ります（図1）。

    #zu([1], fig1, [席の埋まる割合。300 K（青の実線）と 450 K（橙の破線）は同じ形で、横にずれている。点は、300 K の3つの圧力での値。])

    #kotae[300 K での $theta$ は、順に 0.995、0.67、0.020。グラフは図1で、450 K の曲線は、300 K の曲線を右へ約6桁ずらしたもの。]

    #strong[(2)]　#strong[流束]　壁に当たる分子の数え方は、小さな穴を通る流束と同じです。単位面積・1秒あたりの数は $n sqrt(k_upright(B) T \/ (2 pi m))$ で、状態方程式から $n = P \/ (k_upright(B) T)$ です。
    $ Phi = P / (k_upright(B) T) sqrt((k_upright(B) T) / (2 pi m)) = P / sqrt(2 pi m k_upright(B) T) $

    #strong[つり合い]　壁の 1 m² で考えます。空いた席の割合は $1 - theta$ なので、1秒あたりにつく数は $Phi (1 - theta)$ です。ついている分子は $sigma_upright(s) theta$ 個で、1個が席にいる時間の平均が $tau$ なら、1秒あたりに離れる数は $sigma_upright(s) theta \/ tau$ です。平衡では、この2つが等しくなります。
    $ Phi (1 - theta) = (sigma_upright(s) theta) / tau, quad "つまり" quad tau = sigma_upright(s) / Phi dot theta / (1 - theta) $
    $theta = P \/ (P + P_0)$ から $theta \/ (1 - theta) = P \/ P_0$ です。$Phi$ の式も入れると、$P$ が約分されます。
    $ tau = (sigma_upright(s) sqrt(2 pi m k_upright(B) T)) / P dot P / P_0 = (sigma_upright(s) sqrt(2 pi m k_upright(B) T)) / P_0 $
    席にいる時間は、その席の分子と壁だけで決まり、まわりの圧力にはよりません。

    #strong[数値]　$m = 2.99 times 10^(-26)$~kg なので、300 K では $sqrt(2 pi m k_upright(B) T) approx 2.79 times 10^(-23)$~kg·m/s です。
    $ tau = (1.0 times 10^19 times 2.79 times 10^(-23)) / (5.0 times 10^(-6)) "s" approx 56 "s" $

    #kotae[$n = P \/ (k_upright(B) T)$ を流束の式に入れると $Phi$ の式になる。つり合いの式で $theta \/ (1 - theta) = P \/ P_0$ を使うと $P$ が消え、$tau = sigma_upright(s) sqrt(2 pi m k_upright(B) T) \/ P_0$。300 K で約 56 s。]

    #strong[(3)]　#strong[ほかの分子にぶつかる回数]　$1.0 times 10^(-3)$~Pa での平均自由行程 $ell$ は、6.8 mm を $1.0 times 10^(-3)$ で割った 6.8 m です。分子は1秒あたりに平均で $chevron.l v chevron.r$ だけ進み、$ell$ 進むごとに1回ぶつかるので、1秒あたりの回数は $chevron.l v chevron.r \/ ell$ です。

    #strong[壁にぶつかる回数]　壁全体に1秒あたりに当たる数は $Phi A_"壁"$ で、$Phi$ は $n chevron.l v chevron.r \/ 4$ とも書けます。容器の体積を $V$ とすると、空間の分子は $n V$ 個なので、1個あたりの回数は $chevron.l v chevron.r A_"壁" \/ (4 V)$ です。2つの比をとると、$chevron.l v chevron.r$ が消えます。
    $ (chevron.l v chevron.r A_"壁" \/ (4 V)) / (chevron.l v chevron.r \/ ell) = (ell A_"壁") / (4 V) = (6.8 times 6.0) / (4 times 1.0) approx 10 $
    $ell$ は圧力に反比例するので、圧力を下げるほど、この比は大きくなります。分子の向きを変えるのは、ほとんどが壁です。

    #kotae[約10倍。比は圧力に反比例するので、圧力を下げるほど大きくなる。]

    #strong[(4)]　空間の分子の数を $N$ とします。1秒あたりに口へ入る数は $Phi A_"口"$ で、$Phi = n chevron.l v chevron.r \/ 4$、$n = N \/ V$ なので
    $ (dif N) / (dif t) = -(A_"口" chevron.l v chevron.r) / (4 V) N $
    です。$N$ は $ee^(-t \/ t_0)$ に比例して減り、$t_0 = 4 V \/ (A_"口" chevron.l v chevron.r)$ です。300 K の水の分子の平均の速さは
    $ chevron.l v chevron.r = sqrt((8 k_upright(B) T) / (pi m)) = sqrt((8 times 4.14 times 10^(-21)) / (pi times 2.99 times 10^(-26))) "m/s" approx 594 "m/s" $
    なので、$t_0 = 4 times 1.0 \/ (1.0 times 10^(-2) times 594) approx 0.67$~s です。圧力は $N$ に比例するので、$10^4$ 分の1になるまでの時間が、次のように求まります。
    $ t_0 ln 10^4 approx 0.674 times 9.21 "s" approx 6.2 "s" $

    #kotae[圧力は時定数 0.67 s の指数関数で減り、$10^4$ 分の1になるのは 6.2 s 後。]

    #strong[(5)]　$1.0 times 10^(-3)$~Pa で、空間の分子の数は $P V \/ (k_upright(B) T)$、壁の分子の数は $sigma_upright(s) A_"壁" theta$ です。
    $ (1.0 times 10^(-3) times 1.0) / (4.14 times 10^(-21)) approx 2.4 times 10^17, quad 1.0 times 10^19 times 6.0 times 0.995 approx 6.0 times 10^19 $
    壁の分子のほうが、約 250 倍も多くいます。

    $theta$ が1よりずっと小さいときは、$P$ が $P_0$ よりずっと小さく、$theta approx P \/ P_0$ です。壁の数も空間の数も $P$ に比例するので、比をとると $P$ が消えます。
    $ (sigma_upright(s) A_"壁" P \/ P_0) / (P V \/ (k_upright(B) T)) = (sigma_upright(s) A_"壁" k_upright(B) T) / (P_0 V) = (6.0 times 10^19 times 4.14 times 10^(-21)) / (5.0 times 10^(-6) times 1.0) approx 5.0 times 10^4 $

    #kotae[空間に $2.4 times 10^17$ 個、壁に $6.0 times 10^19$ 個。$theta << 1$ では、どちらも $P$ に比例し、比は $sigma_upright(s) A_"壁" k_upright(B) T \/ (P_0 V) approx 5.0 times 10^4$ で一定。]

    #strong[(6)]　#strong[式を立てる]　(5) から、分子はほとんど壁にいるので、壁の数 $sigma_upright(s) A_"壁" theta$ の減り方だけを考えます。減る速さは、口へ入る数 $Phi A_"口"$ です。
    $ sigma_upright(s) A_"壁" (dif theta) / (dif t) = -Phi A_"口" $
    壁と空間がつり合っているとすると、(2) の式から $Phi = (sigma_upright(s) \/ tau) theta \/ (1 - theta)$ です。これを入れて、両辺を $sigma_upright(s) A_"壁"$ で割ります。
    $ (dif theta) / (dif t) = -A_"口" / A_"壁" dot 1 / tau dot theta / (1 - theta) $

    #strong[解く]　$theta$ を片側に集めます。$(1 - theta) \/ theta = 1 \/ theta - 1$ を積分すると $ln theta - theta$ です。端の値を入れると、$theta_1$ から $theta_2$ までの時間が決まります。
    $ t = -A_"壁" / A_"口" tau integral_(theta_1)^(theta_2) (1 / theta - 1) dif theta = A_"壁" / A_"口" tau [ln theta_1 / theta_2 - (theta_1 - theta_2)] $

    #strong[数値]　$theta_1 = 0.995$、$theta_2 = 1 \/ 51 = 0.0196$ では、角かっこの中は $3.927 - 0.975 = 2.951$ です。
    $ t approx 600 times 55.8 times 2.951 "s" approx 9.9 times 10^4 "s" $
    約 27 時間で、壁に分子がつかないときの 6.2 s の、1万倍以上です（図2）。

    #zu([2], fig2, [圧力の下がり方（両対数）。壁に分子がつかなければ数秒で下がる（橙の破線）。実際には、壁から離れた分子が空間を満たし続けるので、同じ圧力まで下げるのに 1日あまりかかる（青の実線。空間の分子の数も入れて計算した）。])

    #strong[600 の意味]　分子どうしはほとんどぶつからないので、壁から離れた分子は、次にまた壁のどこかに当たります。口に当たる割合は、面積の比 $1 \/ 600$ ほどです。席がほとんど空いているときは、口でないところに当たるたびに、席について $tau = 56$~s 待たされます。

    口を見つけるまでに、ついたり離れたりを平均で約 600 回くり返すので、出ていくまでの時間は $600 tau$（約9時間）ほどになります。飛んでいる時間ではなく、壁で待つ時間が、ほとんどすべてです。

    #kotae[壁の数が口へ入る分だけ減ることと、$Phi = (sigma_upright(s) \/ tau) theta \/ (1 - theta)$ から、与えられた式になる。300 K では $9.9 times 10^4$~s（約 27 時間）。\ 600 は、分子が口を見つけるまでに、壁についたり離れたりする回数のおよその平均。]

    #strong[(7)]　#strong[席にいる時間]　450 K では $sqrt(2 pi m k_upright(B) T) approx 3.42 times 10^(-23)$~kg·m/s、$P_0 = 5.4$~Pa です。
    $ tau = (1.0 times 10^19 times 3.42 times 10^(-23)) / 5.4 "s" approx 6.3 times 10^(-5) "s" $
    300 K の約 90 万分の1です。600 回くり返しても 0.038 s なので、壁はすぐ空になり、かかる時間は (4) の空間の分だけになります。

    #strong[300 K に戻す]　450 K、$1.0 times 10^(-6)$~Pa で口を閉じたとき、容器に残っている分子を数えます。空間と壁の数は
    $ (1.0 times 10^(-6) times 1.0) / (6.21 times 10^(-21)) approx 1.6 times 10^14, quad 6.0 times 10^19 times (1.0 times 10^(-6)) / 5.4 approx 1.1 times 10^13 $
    で、合わせて $1.7 times 10^14$ 個です。口は閉じているので、この数は変わりません。

    300 K に戻すと、(5) から、分子はほとんど壁につきます。$1.7 times 10^14$ 個を席の数 $6.0 times 10^19$ で割ると、$theta approx 2.9 times 10^(-6)$ です。1よりずっと小さいので、圧力は
    $ P approx P_0 theta = 5.0 times 10^(-6) times 2.9 times 10^(-6) "Pa" approx 1.4 times 10^(-11) "Pa" $
    です。冷えて空になった壁が、残った分子を吸い取り、ポンプで引いた圧力より、さらに5桁近く下がります。

    #kotae[450 K の $tau$ は $6.3 times 10^(-5)$~s。残った $1.7 times 10^14$ 個がほとんど壁につき、$theta approx 2.9 times 10^(-6)$ なので、$P approx P_0 theta approx 1.4 times 10^(-11)$~Pa。]

    #strong[(8)]　#strong[鉄を温める熱]　固体の原子は、運動と位置の2乗の項を、合わせて6つもちます。等分配則から、1 mol あたりの熱容量は $3 R$ です。200 kg の鉄は約 $3.58 times 10^3$~mol なので、150 K 上げる熱が決まります。
    $ 3.58 times 10^3 times 3 times 8.314 times 150 "J" approx 1.3 times 10^7 "J" $

    #strong[引き離すエネルギー]　席をすべて埋めていた $6.0 times 10^19$ 個を、1個あたり $epsilon_0$ で引き離すと
    $ 6.0 times 10^19 times 1.602 times 10^(-19) "J" approx 9.6 "J" $
    で、鉄を温める熱の 100 万分の1にもなりません。

    #strong[9.6 J では済まないわけ]　熱は、渡す相手を選べません。容器に入れた熱は、等分配則のとおり、鉄の原子のすべての2乗の項に等しく分けられます。もし 9.6 J だけを入れても、容器の温度は $1.1 times 10^(-4)$~K しか上がらず、席にいる時間はほとんど変わりません。

    ついた分子が離れるには、まわりの原子の熱運動から、たまたま $epsilon_0$ ほどの大きなエネルギーをもらう必要があります。その起こりやすさは $ee^(-epsilon_0 \/ (k_upright(B) T))$ で、温度だけで決まります。だから、熱で追い出すには、分子のついている壁の温度を上げるしかありません。壁に入れた熱は鉄の中へ広がるので、容器全体を温めることになります。

    #kotae[温める熱は約 $1.3 times 10^7$~J、引き離すエネルギーは 9.6 J。熱は鉄のすべての原子に分けられ、分子だけに渡せない。離れやすさは壁の温度で決まるので、熱で追い出すには、容器全体を温めることになる。]

    #strong[(9)]　$1.0 times 10^(-7)$~Pa の数密度は $n = 1.0 times 10^(-7) \/ (4.14 times 10^(-21)) approx 2.4 times 10^13 space "m"^(-3)$ です。1 cm³ は $10^(-6) space "m"^3$ なので、平均の数は $chevron.l N chevron.r approx 2.4 times 10^7$ 個です。

    分子は、まわりの空間と出入りしています。理想気体の決まった部分の中の数はポアソン分布にしたがい、標準偏差は $sqrt(chevron.l N chevron.r)$ です。平均で割ると、相対的なゆらぎになります。
    $ 1 / sqrt(chevron.l N chevron.r) = 1 / sqrt(2.4 times 10^7) approx 2.0 times 10^(-4) $

    1辺 0.10 mm の立方体は $1.0 times 10^(-12) space "m"^3$ なので、平均は約 24 個、相対的なゆらぎは $1 \/ sqrt(24) approx 0.20$ です。目に見えるほどの大きさの箱でも、中の数は2割もゆれています。

    「真空」は、分子が1つもない空間ではありません。真空をつくるとは、空間の分子をくみ出すことよりも、そこへ分子を送り続ける壁を空にして、つり合いの圧力を下げることです。

    #kotae[1 cm³ に約 $2.4 times 10^7$ 個で、ゆらぎは $2.0 times 10^(-4)$。1辺 0.10 mm では約 24 個で、0.20。\ 真空をつくるとは、空間だけでなく、分子を出し続ける壁を空にすること。]
  ]
  #verify(
    unit: [$2 pi m k_upright(B) T$ は kg·J で、その平方根は運動量と同じ kg·m/s です。圧力は、1 m² に1秒あたりに渡す運動量なので、これで割った $Phi$ は、1 m² に1秒あたりの個数になります。$tau$ は、1 m² あたりの個数を $Phi$ で割った形なので、s です。],
    limit: [(6) の式で $theta_1$ が1よりずっと小さいと、$t approx 600 tau ln(theta_1 \/ theta_2)$ となり、圧力は時定数 $600 tau$ の指数関数で減ります。逆に、$theta$ が1に近いうちは、角かっこの中がとても小さくなります。席の分子が少し減るだけで圧力が大きく下がるので、$P_0$ の10倍（$theta = 0.91$）までは、数分しかかかりません。],
    number: [(5) の比 $5.0 times 10^4$ は、分子が壁にいる時間と、空間を飛んでいる時間の比でもあります。壁に当たるまでの時間は $4 V \/ (A_"壁" chevron.l v chevron.r) approx 1.1 times 10^(-3)$~s です。(2) の $tau = 56$~s をこれで割ると約 $5.0 times 10^4$ で、数の比と一致します。],
  )
  #pitfall[
    #slip([空間の分子だけを考えて、「大きなポンプを使えば、すぐ真空になる」とする], [分子のほとんどは壁にいて、空間の分子がなくなっても、また壁から出てきます。], [(5) で、空間には全体の 0.4% しかいません。口の面積を2倍にしても、27 時間が 14 時間になるだけで、数秒にはなりません。])
    #slip([(6) で $Phi$ を $(sigma_upright(s) \/ tau) theta$ とし、空いた席の割合 $1 - theta$ を忘れる], [席が埋まっていると、離れた分子がまた席につきにくく、空間の圧力はもっと高くなります。], [時間が $600 tau ln(theta_1 \/ theta_2) approx 1.3 times 10^5$~s と、3割ほど長く出ます。$theta -> 1$ で $P$ が限りなく大きくなるはずなのに、そうならないことで気づけます。])
    #slip([(7) で、口を閉じたあとも $theta$ が変わらないとする], [変わらないのは分子の総数です。冷えると、空間にいた分子も壁につきます。], [$theta$ を 450 K の $1.9 times 10^(-7)$ のままにすると、圧力は $9.3 times 10^(-13)$~Pa と、15 分の1ほどに小さく出ます。空間にいた $1.6 times 10^14$ 個がどこへ行ったかを考えると気づけます。])
  ]
  #further[
    本物の容器では、席ごとに $epsilon_0$ が違い、壁の内側からも気体がしみ出すので、時間はもっと長くなります。熱の代わりに紫外線を当て、容器をあまり温めずに水を離す方法もあります。壁についた分子どうしが引き合うと、$theta$ が圧力でもっと急に変わるようになります（第37巻第5節「平均場近似」の考えで扱えます）。
  ]
]
