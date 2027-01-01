#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：振動する電気双極子の模型。z = ±d/2の小さな球に ±q(t)、あいだの細い導線を電流I(t) = dq/dtが流れる。
// 遠くの点Pまでの距離はr、z軸とのなす角は θ。2つの球からの距離r± は、r ∓ (d/2) cos θ で近似できる。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d2 = 0.55
  line((0, -1.0), (0, 1.25), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.08, 1.2), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, -d2), (0, d2), stroke: 1.2pt + c.ink)
  circle((0, d2), radius: 0.13, fill: c.orange-l, stroke: 0.8pt + c.orange)
  circle((0, -d2), radius: 0.13, fill: c.blue-l, stroke: 0.8pt + c.blue)
  content((-0.2, d2), anchor: "east", lab(size: 8pt, fill: c.orange)[$+q(t)$])
  content((-0.2, -d2), anchor: "east", lab(size: 8pt, fill: c.blue)[$-q(t)$])
  arr((-0.14, -0.25), (-0.14, 0.2), color: c.green, w: 0.8pt)
  content((-0.22, -0.02), anchor: "east", lab(size: 8pt, fill: c.green)[$I(t)$])
  let P = (3.4, 1.6)
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  content((P.at(0) + 0.1, P.at(1)), anchor: "west", lab(size: 8pt)[P])
  line((0, 0), P, stroke: 0.7pt + c.ink)
  line((0, d2), P, stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  line((0, -d2), P, stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  content((1.05, 0.30), anchor: "center", lab(size: 8pt)[$r$])
  arc((0, 0), start: 90deg, stop: 25.2deg, radius: 0.38, anchor: "origin", stroke: 0.5pt + c.ink)
  content((0.41, 0.46), anchor: "center", lab(size: 8pt)[$theta$])
  content((0.6, -0.65), anchor: "west", lab(size: 8pt, fill: c.sub)[球の間隔$d$])
})

#opener(no: 2, title: [振動する電気双極子], subtitle: [いちばん簡単な放射の源の遅延ポテンシャルを、近似して求める])

#goals(time: [80〜100分],
  [2つの小さな球と導線でできた#strong[振動双極子]の模型を説明し、電荷と電流を双極子モーメントで書ける],
  [遅延ポテンシャルを、大きさ$d$が距離$r$と波長$lambda$より十分小さいとして近似し、$phi$と$bold(A)$を$p$と$dot(p)$で書ける],
  [$phi$の2つの項の比$k r$から、近くの領域と遠くの領域を区別し、静的な双極子のポテンシャルに戻ることを確かめられる],
)

#prereq[第1節（遅延ポテンシャル）、第17巻第10節（電気双極子）、第3巻第7節（複素表示）、第27巻第7節（外へ向かう球面波）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ラジオの送信アンテナの中では、電子が上下に行ったり来たりしています。アンテナの上の端と下の端には、電荷が交互にたまり、全体としては、向きが振動する電気双極子です。

原子や分子が光を出したり、散乱したりするときも、電子の雲がずれて、小さな振動する双極子になります（第6節）。

この節では、振動する双極子の遅延ポテンシャルを求めます。大きさが小さいことを使って近似すると、きれいな式になります。次の節で、それを微分して電場と磁場を求めます。

#recall(src: [第1節、第17巻第10節、第3巻第7節、第27巻第7節])[
  - 遅延ポテンシャル（第1節）：$R = abs(bold(r) - bold(r)')$、$t_"r" = t - R \/ c$として、次の式です。
    $ phi = 1 / (4 pi epsilon_0) integral (rho(bold(r)', t_"r")) / R dif V', quad bold(A) = mu_0 / (4 pi) integral (bold(J)(bold(r)', t_"r")) / R dif V' $
  - 電気双極子（第17巻第10節）：$-q$から$q$へ向かう、大きさ$p = q d$のベクトルが双極子モーメント$bold(p)$で、遠くのポテンシャルは$phi = p cos theta \/ (4 pi epsilon_0 r^2)$です。
  - 複素表示（第3巻第7節）：$p(t) = op("Re")[tilde(p) dot ee^(-ii omega t)]$と書き、計算のあとで実部をとります。
  - 外へ向かう球面波（第27巻第7節）：角振動数$omega$の点の源の成分は、$k = omega \/ c$として$ee^(ii (k r - omega t)) \/ (4 pi r)$でした。
]

#part[模型を作る]

#step(1, [2つの球と導線])[
  $z$軸の上の$z = d \/ 2$と$z = -d \/ 2$に小さな金属の球を置き、細い導線でつなぎます（図2.1）。上の球の電荷を$q(t)$、下の球の電荷を$-q(t)$とします。

  電荷は保存するので、導線を上向きに流れる電流は$I(t) = dot(q)(t)$です。双極子モーメントは
  $ bold(p)(t) = q(t) d thin bold(e)_z, quad dot(bold(p))(t) = I(t) d thin bold(e)_z $
  です。$q(t) = q_0 cos omega t$なら、$bold(p) = p_0 cos omega t thin bold(e)_z$（$p_0 = q_0 d$）です。
]

#zu("2.1", fig21, [振動する電気双極子の模型。$z = plus.minus d \/ 2$の小さな球に$plus.minus q(t)$がたまり、あいだの導線を電流$I(t) = dot(q)$が流れる。遠くの点Pまでの距離を$r$、$z$軸となす角を$theta$とする。])

#definition(title: [定義　振動双極子])[
  双極子モーメント$bold(p)(t)$が時間とともに変わり、大きさ$d$が、調べる点までの距離$r$と、出す波の波長$lambda = 2 pi c \/ omega$のどちらよりも十分小さい源を、#strong[振動双極子]（oscillating dipole）と呼びます。
]

#part[遅延ポテンシャルを近似する]

#step(2, [スカラーポテンシャル])[
  2つの球は点電荷とみなせるので、球からPまでの距離を$r_plus.minus$として
  $ phi = 1 / (4 pi epsilon_0) ((q(t - r_+ \/ c)) / r_+ - (q(t - r_- \/ c)) / r_-) $
  です。$d << r$なので、$r_plus.minus approx r minus.plus (d \/ 2) cos theta$です。$g(r) = q(t - r \/ c) \/ r$とおくと、かっこの中は
  $ g(r_+) - g(r_-) approx (r_+ - r_-) (partial g) / (partial r) = -d cos theta (partial g) / (partial r), quad (partial g) / (partial r) = -(dot(q)(t_"r")) / (r c) - (q(t_"r")) / r^2 $
  です（$t_"r" = t - r \/ c$）。したがって
  $ phi = (cos theta) / (4 pi epsilon_0) ((p(t_"r")) / r^2 + (dot(p)(t_"r")) / (r c)) $
  です。かっこの中を$r_+ - r_-$の1次の項だけで近似するには、$q$が時間$d \/ c$のあいだにあまり変わらないこと、つまり$d << lambda$も必要です。
]

#step(3, [ベクトルポテンシャル])[
  電流は導線の中だけを$z$の向きに流れ、導線の長さは$d$です。$d << r$、$d << lambda$なら、導線のどの点からの距離も遅れも、ほぼ$r$と$r \/ c$なので
  $ bold(A) = mu_0 / (4 pi) integral_(-d \/ 2)^(d \/ 2) (I(t - R \/ c)) / R dif z' thin bold(e)_z approx (mu_0 I(t_"r") d) / (4 pi r) bold(e)_z = (mu_0 dot(p)(t_"r")) / (4 pi r) bold(e)_z $
  です。$phi$は$plus.minus q$の打ち消し合いの残りなので$d$の1次まで要りましたが、$bold(A)$は打ち消し合わず、$R approx r$でも$d$に比例する値（$dot(p) = I d$）が残ります。
]

#readeq[
  - #strong[意味]：$phi$の1つ目の項は、静的な双極子のポテンシャルを遅らせたもの、2つ目の項は、電荷の変わる割合による新しい項で、$1 \/ r$でしか小さくなりません。
  - #strong[符号]：$p > 0$なら、1つ目の項は$+q$の側で正です。$bold(A)$は電流の向きです。
  - #strong[単位]：$p \/ r^2$も$dot(p) \/ (r c)$もC/mで、$1 \/ (4 pi epsilon_0)$をかけるとVです。
  - #strong[確かめ]：$p$が時刻によらなければ、$dot(p) = 0$で、$phi = p cos theta \/ (4 pi epsilon_0 r^2)$（第17巻の双極子のポテンシャル）、$bold(A) = bold(0)$に戻ります。
]

#step(4, [複素表示で書く])[
  $p(t) = op("Re")[tilde(p) dot ee^(-ii omega t)]$とします。$p(t_"r")$は$tilde(p) dot ee^(-ii omega (t - r \/ c)) = tilde(p) dot ee^(ii (k r - omega t))$、$dot(p)$は$-ii omega$倍なので
  $ phi = op("Re")[(tilde(p) cos theta) / (4 pi epsilon_0 r^2) (1 - ii k r) dot ee^(ii (k r - omega t))], quad bold(A) = op("Re")[(-ii omega mu_0 tilde(p)) / (4 pi r) dot ee^(ii (k r - omega t)) bold(e)_z] $
  です（$k = omega \/ c$）。$bold(A)$は、第27巻の外へ向かう球面波$ee^(ii (k r - omega t)) \/ (4 pi r)$に、$-ii omega mu_0 tilde(p)$をかけたものです。
]

#part[近くと遠く]

#step(5, [$k r$で、2つの領域に分ける])[
  ステップ4の$phi$のかっこの中で、2つの項の大きさの比は$k r = 2 pi r \/ lambda$です。
  - #strong[近くの領域]（near zone、$r << lambda$、$k r << 1$）：1つ目の項が主で、各時刻の静的な双極子のポテンシャルとほとんど同じです（第1節の準定常の場合）。
  - #strong[遠くの領域]（far zone、$r >> lambda$、$k r >> 1$）：2つ目の項が主で、$phi$も$bold(A)$も$1 \/ r$で小さくなる、外へ向かう球面波です。
  遠くの領域を、放射の領域と呼びます。次の節では、この領域の電場と磁場を求めます。
]

#example("read-3",split:false,title: [FM放送のアンテナのまわり])[
  FM放送（約80~MHz）の電波の波長は$lambda = c \/ f = (3.0 times 10^8 \/ 8.0 times 10^7)$~m $approx 3.8$~mです。アンテナから$r = 10$~cmでは$k r = 2 pi times 0.10 \/ 3.8 approx 0.17$で近くの領域、1~kmでは$k r approx 1.7 times 10^3$で遠くの領域です。ラジオで受信するのは、遠くの領域の場です。
]

#stuck[
  #qa(
    [なぜ$d << r$だけでなく、$d << lambda$も必要なのですか。],
    [$r_+$と$r_-$の差$d cos theta$は、遅れの差$d cos theta \/ c$も生みます。そのあいだに電荷が大きく変わると、$g(r_+) - g(r_-)$を1次の項だけで近似できなくなります。電荷が変わる時間の目安は周期$T = lambda \/ c$なので、$d \/ c << T$、つまり$d << lambda$が必要です。$d$が波長と同じくらいの長いアンテナは、第7節で少しだけ扱います。],
  )
  #qa(
    [導線の上では電流$I(t)$がどこでも同じとしましたが、本当ですか。],
    [この模型では近似的に同じです。導線の長さ$d$が波長より十分短ければ、電流が導線を伝わる時間$d \/ c$のあいだに電流はほとんど変わらないので、どこでも同じとしてよいです。電荷がたまるのは両端の球だけで、導線の途中にはたまりません。],
  )
]

#misread[
  「振動する双極子のまわりのポテンシャルは、どこでも、静的な双極子のポテンシャルを遅らせただけ」は誤りです。

  遅らせた静的な項$p \/ r^2$のほかに、変わる割合の項$dot(p) \/ (r c)$があり、遠くの領域ではこちらが主になります。

  この項が、$bold(A)$と合わさって、遠くまで届く電磁波になります（第3節）。
]

#summary[振動双極子では$phi = (cos theta \/ 4 pi epsilon_0)(p \/ r^2 + dot(p) \/ (r c))$、$bold(A) = mu_0 dot(p) bold(e)_z \/ (4 pi r)$です。\ 遠くの領域（$k r >> 1$）では$dot(p)$の項が主で、$1 \/ r$で小さくなる球面波です。]

#exercise("E2-0", [電荷が0の瞬間のポテンシャル],kind:[例題])[
真空中で、$z$軸上の$z=plus.minus d \/ 2$の位置にそれぞれ$plus.minus q(t)$の電荷があり、両者を導線でつなぎます。$q(t)=Q cos omega t$、$Q>0$とし、$d$は波長$lambda$より十分短いとします。

$+z$軸上の距離$r >> d$の点で、$omega(t-r \/ c)=pi \/ 2$のときのスカラーポテンシャル$phi$を求めてください。$d$の1次までとし、$1 \/ r^2$の項も調べます。

真空の誘電率を$epsilon_0$、光の速さを$c$とします。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  ステップ2の$phi$について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$p = p_0 cos omega t$のとき、$phi$を$t_"r" = t - r \/ c$の$cos$と$sin$で書きなさい。],
    [(2)　2つの項の振れ幅の比を、$k r = 0.1$、1、10で求めなさい。],
  )
]

#exercise("s2.2", [2.2])[
  ステップ2・3の$phi$と$bold(A)$が、ローレンツゲージの条件を満たすことを確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A) = A_z (r, t) bold(e)_z$で$A_z$が$r$だけによるとき、$op("div") bold(A) = partial A_z \/ partial z = cos theta thin partial A_z \/ partial r$を示しなさい。],
    [(2)　$op("div") bold(A)$と$mu_0 epsilon_0 partial phi \/ partial t$を$p$とその微分で書き、和が0になることを確かめなさい。],
  )
]

#exercise("s2.3", [2.3])[
  長さ$d = 0.50$~mの短いアンテナに、振れ幅$I_0 = 2.0$~A、振動数10~MHzの電流が流れています。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　波長を求め、$d << lambda$が成り立っていることを確かめなさい。],
    [(2)　双極子モーメントの振れ幅$p_0$を求めなさい。$I = dot(q)$と$dot(p) = I d$を使いなさい。],
  )
]

#deepdive[
  双極子の近似は、源の大きさを波長で割った量$d \/ lambda$の1次までをとったものです。次の次数をとると、磁気双極子と電気4重極の放射が現れます（第7節）。

  原子の大きさは0.1~nmほどで、可視光の波長500~nmよりずっと小さいので、原子が光を出すときには、この双極子の近似がよく成り立ちます（第44巻第3節「光の吸収と放出」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([振動双極子の模型で、電荷・電流・双極子モーメントの関係を説明できる], [ステップ1、定義、図2.1、確認問題2.3]),
  ([$d << r$、$d << lambda$の近似で、$phi$と$bold(A)$を$p$と$dot(p)$で書ける], [ステップ2〜4、式を読む、手が止まりやすいところ、確認問題2.2]),
  ([$k r$で近くと遠くの領域を区別し、静的な場合に戻ることを確かめられる], [ステップ5、#study-ref("read-3")[解説例「FM放送のアンテナのまわり」]、よくある誤解、確認問題2.1]),
)

#nextsec([第3節　双極子放射の場])[
  遠くの領域で、ポテンシャルを微分して電場と磁場を求めます。$1 \/ r$で小さくなる場が、向きによってどう変わるかを調べます。
]
]
