#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：蒸気の中の原子1個あたりの広さ k_BT/P（左の大きな箱）と、固体の中で原子が動ける広さ v（右の谷の底）。模式図
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  // エネルギーの軸
  line((-0.5, -2.35), (-0.5, 0.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.5, 1.0), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  content((-0.62, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  content((-0.62, -2.0), anchor: "east", lab(size: 8pt, fill: c.sub)[$-epsilon_0$])
  line((-0.56, 0), (-0.44, 0), stroke: st)
  line((-0.56, -2.0), (-0.44, -2.0), stroke: st)
  // 固体の谷（放物線）から、蒸気の平らな底へ
  let vx = 1.5
  line((-0.5, -2.0), (vx, -2.0), stroke: dot)
  curve(t => (vx + t, -2.0 + 2.6 * t * t), -0.78, 0.78, n: 50, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((vx + 0.12, -1.83), radius: 0.11, fill: c.blue, stroke: none)
  line((vx - 0.33, -2.22), (vx + 0.33, -2.22), stroke: (paint: c.blue, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.35))
  content((vx, -2.32), anchor: "north", lab(size: 8pt, fill: c.blue)[固体：動ける広さ $v$])
  // 蒸気
  line((3.3, 0), (9.3, 0), stroke: (paint: c.orange, thickness: 1.4pt))
  circle((6.6, 0.2), radius: 0.11, fill: c.orange, stroke: none)
  arr((6.75, 0.2), (7.45, 0.2), color: c.orange, w: 0.8pt, s: 0.4)
  line((3.3, -0.3), (9.3, -0.3), stroke: (paint: c.orange, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((6.3, -0.4), anchor: "north", lab(size: 8pt, fill: c.orange)[蒸気：1原子あたりの広さ $V \/ N = k_upright(B) T \/ P$])
})

#solution([1], level: "hatten", title: [固体の蒸気の圧力に、プランク定数は現れるか], aim: [固体と気体の分配関数を化学ポテンシャルで1つにつなぎ、$h$ が、いつ打ち消し合い、いつ残るかを、式の成り立ちから読むこと。], fuda: "36-2, 36-3, 36-5, 36-6", back: [第5節の調和振動子の分配関数、第3節の理想気体の化学ポテンシャル、第2節の $F = -k_upright(B) T ln Z$、第6節の固体と気体の熱容量、第33巻第7節の昇華熱とクラウジウス-クラペイロンの式])[
  #plan[
    共存の条件は「化学ポテンシャルが等しい」です。固体の化学ポテンシャルは1原子の分配関数から、蒸気の化学ポテンシャルは理想気体の式から、どちらも $-k_upright(B) T ln("数")$ の形で書けます。$ln$ の中身どうしを等しいとおけば、$P$ が決まります。

    $h$ のゆくえを見るために、分配関数を「運動量の積分」と「位置の積分」に分けたまま計算します。(2) は、昇華熱から $epsilon_0$、圧力から $omega$ の順に読みます。(3) は、固体の分配関数だけを取りかえます。
  ]
  #solve[
    #strong[(1)]　#strong[固体の1原子の分配関数]　エネルギーは、谷の底の $-epsilon_0$ に、3つの向きの振動のエネルギー $p^2 \/ (2 m) + m omega^2 q^2 \/ 2$ を足したものです。古典的に扱うので、ボルツマン因子を相空間で積分し、$h^3$ で割ります。

    1つの向きの運動量の積分と位置の積分は、どちらもガウス積分です。$ee^(-a x^2)$ を $-infinity$ から $infinity$ まで積分すると $sqrt(pi \/ a)$ になることを使います。運動量では $a = 1 \/ (2 m k_upright(B) T)$、位置では $a = m omega^2 \/ (2 k_upright(B) T)$ です。
    $ integral_(-infinity)^infinity ee^(-p^2 \/ (2 m k_upright(B) T)) dif p = sqrt(2 pi m k_upright(B) T), quad integral_(-infinity)^infinity ee^(-m omega^2 q^2 \/ (2 k_upright(B) T)) dif q = sqrt((2 pi k_upright(B) T) / (m omega^2)) $
    3つの向きの分をかけ、底のエネルギーの因子 $ee^(epsilon_0 \/ (k_upright(B) T))$ をつけると
    $ z_"固" = (2 pi m k_upright(B) T)^(3 \/ 2) / h^3 thin v thin ee^(epsilon_0 \/ (k_upright(B) T)), quad v = ((2 pi k_upright(B) T) / (m omega^2))^(3 \/ 2) $
    です。位置の積分をまとめた $v$ は体積の単位をもち、原子が固体の中で動ける広さの目安になります。

    #strong[固体の化学ポテンシャル]　固体の原子は決まった場所にあって区別できるので、$N$ 個の分配関数は $z_"固"^N$ です（$N!$ では割りません）。自由エネルギーは $-N k_upright(B) T ln z_"固"$ なので、1原子あたりにすると、$mu_"固" = -k_upright(B) T ln z_"固"$ です。

    #strong[蒸気の化学ポテンシャル]　体積 $V$ に $N$ 個の原子がある理想気体では、入れかえを数え直すために $N!$ で割ることから、次の形になります。
    $ mu_"気" = -k_upright(B) T ln (V / N dot (2 pi m k_upright(B) T)^(3 \/ 2) / h^3) $
    状態方程式から、1原子あたりの広さは $V \/ N = k_upright(B) T \/ P$ です。

    #strong[等しいとおく]　$mu_"固" = mu_"気"$ から、$ln$ の中身どうしが等しくなります。
    $ (2 pi m k_upright(B) T)^(3 \/ 2) / h^3 thin v thin ee^(epsilon_0 \/ (k_upright(B) T)) = (2 pi m k_upright(B) T)^(3 \/ 2) / h^3 dot (k_upright(B) T) / P $
    両辺に共通の因子を約分し、$P$ について解くと
    $ P = (k_upright(B) T) / v thin ee^(-epsilon_0 \/ (k_upright(B) T)) = ((m omega^2) / (2 pi))^(3 \/ 2) ee^(-epsilon_0 \/ (k_upright(B) T)) / sqrt(k_upright(B) T) $
    です。2つめの形では、$v$ を入れて、$k_upright(B) T$ のべきを $1 - 3 \/ 2 = -1 \/ 2$ とまとめました。

    #strong[$h$ が消えるわけ]　$h$ は、運動量の積分といっしょに $(2 pi m k_upright(B) T)^(3 \/ 2) \/ h^3$ の形で入ります。古典的に扱う限り、運動エネルギーの式は、固体の中でも蒸気の中でも同じ $abs(bold(p))^2 \/ (2 m)$ なので、この因子は両側で同じになり、約分されます。

    残るのは、位置の積分の部分だけです。約分したあとの式は
    $ (k_upright(B) T) / P = v thin ee^(epsilon_0 \/ (k_upright(B) T)) $
    と書けます。左辺は蒸気の中の1原子あたりの広さ、右辺は固体の中で動ける広さに、谷が深い分のボルツマン因子をかけたものです。原子は「深いけれど狭い谷」と「浅いけれど広い空間」をくらべていて（図1）、運動量のことも $h$ のことも、この比べ方には入りません。

    #zu([1], fig1, [固体の中の原子（青）は、深さ $epsilon_0$ の谷の底の、狭い広さ $v$ の中を動く。蒸気の原子（橙）は、エネルギーは高いが、1原子あたり $k_upright(B) T \/ P$ の広い空間を動く（模式図。広さの比は実際とは違う）。])

    #kotae[$P = (m omega^2 \/ (2 pi))^(3 \/ 2) thin ee^(-epsilon_0 \/ (k_upright(B) T)) \/ sqrt(k_upright(B) T)$。\ $h$ は消える。運動量の積分の因子 $(2 pi m k_upright(B) T)^(3 \/ 2) \/ h^3$ が、固体と蒸気で同じだから。]

    #strong[(2)]　#strong[昇華熱から $epsilon_0$]　(1) の式の対数をとると
    $ ln P = "定数" - 1 / 2 ln T - epsilon_0 / (k_upright(B) T) $
    です。$T$ で微分して、与えられたクラウジウス-クラペイロンの式とくらべます。
    $ (dif ln P) / (dif T) = -1 / (2 T) + epsilon_0 / (k_upright(B) T^2) = (epsilon_0 - k_upright(B) T \/ 2) / (k_upright(B) T^2), quad "つまり" quad lambda = epsilon_0 - 1 / 2 k_upright(B) T $

    数を入れます。$k_upright(B) T = 1.381 times 10^(-23) times 83.8 = 1.157 times 10^(-21)$~J で、1原子あたりの昇華熱は
    $ lambda = (7.75 times 10^3) / (6.022 times 10^23) "J" = 1.287 times 10^(-20) "J" $
    なので、谷の深さは次のとおりです。
    $ epsilon_0 = 1.287 times 10^(-20) + 0.058 times 10^(-20) approx 1.34 times 10^(-20) "J" $
    これは $k_upright(B) T$ の $11.6$ 倍です。

    #strong[圧力から $v$]　(1) の $P = (k_upright(B) T \/ v) thin ee^(-epsilon_0 \/ (k_upright(B) T))$ を $v$ について解きます。蒸気の1原子あたりの広さは
    $ (k_upright(B) T) / P = (1.157 times 10^(-21)) / (6.89 times 10^4) approx 1.68 times 10^(-26) space "m"^3 $
    で、$ee^(-11.62) approx 8.98 times 10^(-6)$ をかけると、$v$ が決まります。
    $ v approx 1.68 times 10^(-26) times 8.98 times 10^(-6) approx 1.51 times 10^(-31) space "m"^3 $

    #strong[ゆれの幅と $omega$]　等分配則から $chevron.l m omega^2 q^2 \/ 2 chevron.r = k_upright(B) T \/ 2$ なので、1つの向きのずれの2乗の平均の平方根は $q_"rms" = sqrt(k_upright(B) T \/ (m omega^2))$ です。$v$ の式とくらべると
    $ v = (2 pi q_"rms"^2)^(3 \/ 2) = (sqrt(2 pi) thin q_"rms")^3 $
    です。$v$ の3乗根は $5.32 times 10^(-11)$~m なので
    $ q_"rms" = (5.32 times 10^(-11)) / sqrt(2 pi) "m" approx 2.12 times 10^(-11) "m" $
    です。これは約 0.021 nm で、となりの原子との間隔 0.38 nm の 5.6% です。原子は、間隔よりずっと狭い範囲でゆれています。

    角振動数は、$q_"rms"$ の式を $omega$ について解いて求めます。
    $ omega = 1 / q_"rms" sqrt((k_upright(B) T) / m) = 1 / (2.12 times 10^(-11)) sqrt((1.157 times 10^(-21)) / (6.634 times 10^(-26))) "rad/s" approx 6.2 times 10^12 "rad/s" $

    #kotae[$epsilon_0 approx 1.34 times 10^(-20)$~J、$omega approx 6.2 times 10^12$~rad/s。ずれの2乗の平均の平方根は約 0.021 nm で、間隔の 5.6%。]

    #strong[(3)]　#strong[圧力]　固体の原子が使える微視状態は、いちばん下の段の1つだけです。ボルツマン因子の和は1項だけになり
    $ z_"固" = ee^(epsilon_1 \/ (k_upright(B) T)), quad mu_"固" = -k_upright(B) T ln z_"固" = -epsilon_1 $
    です。蒸気の化学ポテンシャルは (1) と同じなので、等しいとおくと
    $ ee^(epsilon_1 \/ (k_upright(B) T)) = (k_upright(B) T) / P dot (2 pi m k_upright(B) T)^(3 \/ 2) / h^3 $
    です。$P$ について解きます。
    $ P = k_upright(B) T thin (2 pi m k_upright(B) T)^(3 \/ 2) / h^3 thin ee^(-epsilon_1 \/ (k_upright(B) T)) $
    こんどは $h$ が残ります。固体の原子の側は、微視状態を1つと数えるだけで、運動量の積分がありません。蒸気の側の $(2 pi m k_upright(B) T)^(3 \/ 2) \/ h^3$ を打ち消す相手がいないのです。

    #strong[昇華熱]　$P$ は $T^(5 \/ 2) ee^(-epsilon_1 \/ (k_upright(B) T))$ に比例するので
    $ (dif ln P) / (dif T) = 5 / (2 T) + epsilon_1 / (k_upright(B) T^2), quad "つまり" quad lambda = epsilon_1 + 5 / 2 k_upright(B) T $
    です。温度を上げると、(1) の $lambda = epsilon_0 - k_upright(B) T \/ 2$ は減りますが、(3) の $lambda$ は増えます。

    #strong[熱容量で読む]　昇華熱は、圧力を一定にして原子1個を固体から蒸気へ移すのに要る熱です。使い道は、エネルギーの増えた分と、蒸気が場所を広げるときに外を押す仕事 $P V \/ N = k_upright(B) T$ の2つです。固体の1原子のエネルギーを $u_"固"$ とすると
    $ lambda = (3 / 2 k_upright(B) T + k_upright(B) T) - u_"固" = 5 / 2 k_upright(B) T - u_"固" $
    です。温度を 1 K 上げると、第1項は $(5 \/ 2) k_upright(B)$ だけ増えます。これは、蒸気の1原子あたりの、圧力一定の熱容量です。第2項は、固体の1原子あたりの熱容量だけ減ります。

    古典的に扱える高い温度では、固体の原子は2乗の項を6つもち、熱容量は $3 k_upright(B)$ です。蒸気の $(5 \/ 2) k_upright(B)$ より大きいので、$lambda$ は 1 K ごとに $k_upright(B) \/ 2$ ずつ減ります。

    低い温度では、固体の原子はいちばん下の段から動けず、温度を少し上げてもエネルギーを受け取りません。固体の熱容量は0（等分配則の破れ）なので、蒸気の分だけが残り、$lambda$ は 1 K ごとに $(5 \/ 2) k_upright(B)$ ずつ増えます。

    #kotae[$P = k_upright(B) T thin (2 pi m k_upright(B) T)^(3 \/ 2) thin h^(-3) thin ee^(-epsilon_1 \/ (k_upright(B) T))$ で、$h$ が残る。$lambda = epsilon_1 + (5 \/ 2) k_upright(B) T$。\ $lambda$ の増減は、蒸気の定圧の熱容量 $(5 \/ 2) k_upright(B)$ と固体の熱容量（高温で $3 k_upright(B)$、低温で0）の差で決まり、高温では減り、低温では増える。]
  ]
  #verify(
    unit: [$k_upright(B) T \/ (m omega^2)$ は J を kg/s² で割った m² なので、$v$ は m³ です。$k_upright(B) T \/ v$ は J/m³ $=$ Pa で、圧力になっています。(3) の $(2 pi m k_upright(B) T)^(3 \/ 2) \/ h^3$ は m#super[−3] なので、こちらの $P$ も Pa です。],
    limit: [$epsilon_0 -> infinity$ では $P -> 0$ で、深い谷からは原子が出てきません。$omega$ を大きくすると $v$ が小さくなり、$P$ は大きくなります。同じ深さでも、動ける広さが狭い固体ほど、原子は蒸気の側に多くいます。(3) で $T -> 0$ とすると $lambda -> epsilon_1$ で、原子1個を引き離すエネルギーだけが残ります。],
    number: [(2) で、蒸気の1原子あたりの広さは1辺 2.6 nm の立方体、固体の中で動ける広さは1辺 0.053 nm の立方体です。体積の比は $1.1 times 10^5$ で、$ee^(11.62)$ と一致します。また、1つの向きの古典的な分配関数 $2 pi k_upright(B) T \/ (h omega)$ が1になる温度は 47 K です。83.8 K はこれより高いので、古典的な扱いは、目安としては使えます。],
  )
  #pitfall[
    #slip([昇華熱をそのまま $epsilon_0$ とする], [$P$ には $1 \/ sqrt(T)$ もかかっているので、$lambda$ と $epsilon_0$ は $k_upright(B) T \/ 2$ だけ違います。], [(1) の $ln P$ の微分に $-1 \/ (2 T)$ が残ります。$epsilon_0$ は 4% 小さいだけですが、指数の肩に入るので、$omega$ は $5.3 times 10^12$~rad/s と 15% ほど小さく出ます。])
    #slip([固体の分配関数も $N!$ で割る], [固体の原子は、いる場所で区別できます。$N!$ で割るのは蒸気だけです。], [圧力が $N$ に比例し、固体を2つに割ると、蒸気の圧力が半分になってしまいます。])
    #slip([(3) の昇華熱を、エネルギーの差だけで $epsilon_1 + (3 \/ 2) k_upright(B) T$ とする], [蒸気が場所を広げるとき、外を押す仕事 $k_upright(B) T$ も要ります。], [(3) の $P$ は $T^(5 \/ 2)$ をふくむので、微分すると $5 \/ 2$ が出ます。])
  ]
  #further[
    (3) の $epsilon_1$ は、(1) の $epsilon_0$ より少し小さくなります。いちばん下の段は谷の底より高く、その差は1つの向きあたり $h omega \/ (4 pi)$ です（第39巻第5節「調和振動子」）。(2) のアルゴンの $omega$ では、3つの向きを合わせて約 $9.8 times 10^(-22)$~J で、$epsilon_0$ の 7% ほどです。
  ]
]
