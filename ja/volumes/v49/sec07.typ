#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：円軌道の連星が近づいて合体する直前の重力波の形（見積もり）。合体までの時間を τ として、
// 振動数 f = 35 Hz × (τ/0.2 s)^(−3/8)、振幅 ∝ f^(2/3)、位相 φ = −(16π/5) f0 τ0 (τ/τ0)^(5/8)。τ = 0.2 s から 0.005 s まで。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 45.0
  let sy = 1.1
  let t0 = 0.2
  let f0 = 35.0
  let fend = f0 * calc.pow(0.005 / t0, -3 / 8)
  line((-0.205 * sx, 0), (0.012 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0.013 * sx, 0), anchor: "west", lab(size: 8pt)[時刻（s）])
  for k in (-0.2, -0.15, -0.1, -0.05, 0) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: 0.5pt + c.sub)
    content((k * sx, -1.25), anchor: "north", lab(size: 7.5pt)[$#k$])
  }
  line((-0.205 * sx, -1.15), (-0.205 * sx, 1.25), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((-0.205 * sx, 1.3), anchor: "south", lab(size: 8pt)[$h$（相対値）])
  let pts = range(0, 601).map(j => {
    let tau = t0 * calc.pow(0.005 / t0, j / 600)
    let f = f0 * calc.pow(tau / t0, -3 / 8)
    let ph = -(16 * calc.pi / 5) * f0 * t0 * calc.pow(tau / t0, 5 / 8)
    let amp = calc.pow(f / fend, 2 / 3)
    (-tau * sx, amp * calc.cos(ph) * sy)
  })
  line(..pts, stroke: 0.9pt + c.blue)
  content((-0.19 * sx, -0.75 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[約 35 Hz])
  content((-0.004 * sx, 1.1 * sy), anchor: "south-east", lab(size: 8pt, fill: c.sub)[約 140 Hz])
})

// 図7.2：重力波干渉計（マイケルソン型）。レーザーの光を半透明の鏡で2つに分け、直角の2本の腕（長さ L）の先の
// 鏡で反射させて重ね、光検出器で強度を測る。+ の偏りの重力波で、x の腕がのびると y の腕が縮む（破線の鏡）。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bs = (0, 0)
  rect((-2.9, -0.25), (-1.6, 0.25), fill: c.red-l, stroke: 0.7pt + c.red)
  content((-2.25, 0.0), lab(size: 8pt)[レーザー])
  line((-1.6, 0), (4.3, 0), stroke: 1.0pt + c.red.transparentize(30%))
  line((0, 0), (0, 3.3), stroke: 1.0pt + c.red.transparentize(30%))
  line((0, 0), (0, -1.1), stroke: 1.0pt + c.red.transparentize(30%))
  line((-0.3, -0.3), (0.3, 0.3), stroke: 1.6pt + c.blue)
  content((0.35, -0.3), anchor: "north-west", lab(size: 8pt, fill: c.blue)[半透明の鏡])
  rect((4.3, -0.4), (4.45, 0.4), fill: c.ink, stroke: none)
  rect((-0.4, 3.3), (0.4, 3.45), fill: c.ink, stroke: none)
  rect((4.6, -0.4), (4.75, 0.4), fill: none, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  rect((-0.4, 3.0), (0.4, 3.15), fill: none, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  content((4.9, 0.55), anchor: "south", lab(size: 8pt)[鏡])
  content((0.5, 3.38), anchor: "west", lab(size: 8pt)[鏡])
  arr((4.47, -0.6), (4.72, -0.6), color: c.orange, s: 0.4)
  arr((0.6, 3.15), (0.6, 2.95), color: c.orange, s: 0.4)
  content((4.6, -0.75), anchor: "north", lab(size: 8pt, fill: c.orange)[のびる])
  content((0.75, 2.9), anchor: "north-west", lab(size: 8pt, fill: c.orange)[縮む])
  line((0.15, 0.6), (4.15, 0.6), stroke: 0.5pt + c.sub, mark: (start: "|", end: "|", scale: 0.4))
  content((2.15, 0.65), anchor: "south", lab(size: 8pt)[腕$L$（$x$の向き）])
  line((-0.6, 0.15), (-0.6, 3.2), stroke: 0.5pt + c.sub, mark: (start: "|", end: "|", scale: 0.4))
  content((-0.7, 1.7), anchor: "east", lab(size: 8pt)[腕$L$（$y$の向き）])
  rect((-0.3, -1.4), (0.3, -1.1), fill: c.gray-l, stroke: 0.7pt + c.ink)
  content((0.4, -1.25), anchor: "west", lab(size: 8pt)[光検出器（2つの光の干渉）])
})

#opener(no: 7, title: [重力波の放射と検出], subtitle: [回る連星が出し、干渉計がとらえる])

#goals(time: [80〜100分],
  [線形化した方程式を遅延ポテンシャルの形で解き、遠くの重力波が質量の分布の2~次のモーメントの2~階微分で決まること（#strong[重力の4~重極放射]）を導ける],
  [円軌道の連星が出す重力波の振動数と振幅、放射の電力を計算し、軌道が縮む速さを見積もれる],
  [#strong[重力波干渉計]が、2~本の腕の長さの差を光の干渉で測るしくみを説明し、測る大きさを見積もれる],
)

#prereq[#box[第5・6節]（線形化したアインシュタイン方程式、重力波、TTゲージ）、#box[第6巻]#sym.wj;#box[第3・7節]（換算質量、ケプラーの法則）、#box[第18巻]#sym.wj;#box[第7節]（4~重極）、#box[第24巻]#sym.wj;#box[第4節]（光の干渉）、#box[第28巻]#sym.wj;#box[第1節]（遅延ポテンシャル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第6節]で、重力波は時空のゆがみの波で、通るときに距離を$h slash 2$の割合でのび縮みさせることを見ました。

どんな物体が、どれほど強い重力波を出すのでしょうか。#box[第28巻]では、電荷の運動と電磁波を遅延ポテンシャルで結びました。

同じ方法で#box[第5節]の方程式を解き、連星が重力波を出すと2つの天体がなぜ近づくのかを調べます。さらに、2015~年に初めて重力波をとらえた干渉計で、光が通る距離の差を計算します。

#recall(src: [#box[第5・6節]、#box[第6巻]#sym.wj;#box[第3・7節]、#box[第18巻]#sym.wj;#box[第7節]、#box[第24巻]#sym.wj;#box[第4節]、#box[第28巻]#sym.wj;#box[第1節]])[
  - 線形化した方程式と重力波（#box[第5・6節]）：ローレンツゲージで$square overline(h)_(mu nu) = -16 pi G T_(mu nu)$です（$c = 1$）。$z$の向きに進む重力波は、TTゲージに移ると$h_+ = (overline(h)_(x x) - overline(h)_(y y)) slash 2$、$h_times = overline(h)_(x y)$の2~つの偏りだけになりました（#box[第6節]ステップ3の$A'_(1 1)$、$A'_(1 2)$）。
  - 遅延ポテンシャル（#box[第28巻]#sym.wj;#box[第1節]）：$square bold(A) = -mu_0 bold(J)$の解は、$R = |bold(r) - bold(r)'|$として
    $ bold(A)(bold(r), t) = mu_0 / (4 pi) integral (bold(J)(bold(r)', t - R)) / R dif V' $
    でした（$c = 1$）。源の各点の、距離$R$を光が進む時間だけ前の値で決まります。
  - 4~重極（#box[第18巻]#sym.wj;#box[第7節]）：電荷の分布の形を表す量として、4~重極モーメント$Q_(j k) = sum_a q_a (3 x_(a j) x_(a k) - r_a^2 delta_(j k))$を作りました。遠くのポテンシャルでは、全電荷、双極子の次に現れる項です。
  - 連星（#box[第6巻]#sym.wj;#box[第3・7節]）：質量$m_1$、$m_2$の2~つの天体の相対運動は、換算質量$mu = m_1 m_2 slash M$（$M = m_1 + m_2$）の1~つの物体の運動になります。間隔$a$の円軌道では、角速度$Omega$は$Omega^2 = G M slash a^3$（ケプラーの第3法則）、エネルギーは$E = mu (a Omega)^2 slash 2 - G m_1 m_2 slash a = -G m_1 m_2 slash (2 a)$です。
  - 光の干渉（#box[第24巻]#sym.wj;#box[第4節]）：強度$I_1$、$I_2$の同じ振動数の光を重ねると、強度は位相の差$Delta phi$によって$I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi$になります。
]

#part[重力波を出すもの]

#step(1, [遅延ポテンシャルの形の解])[
  $square overline(h)_(mu nu) = -16 pi G T_(mu nu)$は、$square bold(A) = -mu_0 bold(J)$の$mu_0$を$16 pi G$に、$bold(J)$を$T_(mu nu)$に置きかえた式なので、解も同じ形で
  $ overline(h)_(mu nu)(bold(r), t) = 4 G integral (T_(mu nu)(bold(r)', t - R)) / R dif V' $
  です（$mu_0 slash (4 pi)$が$16 pi G slash (4 pi) = 4 G$になります）。源から遠く（距離$r$が源の大きさよりずっと大きい）、源の動きがゆっくり（源の大きさが重力波の波長よりずっと小さい）なら、分母の$R$も遅れの$t - R$も、源の中心までの$r$で置きかえてよく
  $ overline(h)_(i j) approx (4 G) / r integral T_(i j)(bold(r)', t - r) dif V' $
  です。重力波を決める空間の成分$overline(h)_(i j)$には、$T_(i j)$の積分が必要です。
]

#step(2, [$T_(i j)$の積分を、質量の分布で書く])[
  保存の式$partial_0 T^(0 0) + partial_k T^(k 0) = 0$と$partial_0 T^(0 i) + partial_k T^(k i) = 0$を使います（$h$の1~次では平らな時空の式です）。時間でもう1~回微分して、2~つめの式を入れると
  $ partial_0^2 T^(0 0) = -partial_k partial_0 T^(k 0) = partial_k partial_l T^(l k) $
  です。これに$x^i x^j$をかけて空間全体で積分し、部分積分を2~回します（物質の外では$T = 0$なので、端の項は0です）。

  $partial_k partial_l (x^i x^j) = delta^i_k delta^j_l + delta^j_k delta^i_l$なので
  $ (dif^2) / (dif t^2) integral T^(0 0) x^i x^j dif V = integral T^(k l) partial_k partial_l (x^i x^j) dif V = 2 integral T^(i j) dif V $
  です。ゆっくり動く物質では$T^(0 0) approx rho$（質量の密度）なので、質量の分布の2~次のモーメント
  $ I^(i j) (t) = integral rho x^i x^j dif V $
  を使うと、#h(1.2pt)$integral T^(i j) dif V = (1 slash 2) dot.double(I)^(i j)$です。
]

#theorem(title: [定理　4~重極公式])[
  ゆっくり動く源から遠く（距離$r$）では
  $ overline(h)_(i j) (bold(r), t) = (2 G) / r dot.double(I)_(i j) (t - r) $
  です（$c = 1$。SIでは右辺に$1 slash c^4$がかかります）。$z$の向きに進む重力波の偏りは
  $ h_+ = G / r (dot.double(I)_(x x) - dot.double(I)_(y y)), quad h_times = (2 G) / r dot.double(I)_(x y) $
  です。
]

#stuck[
  #qa(
    [連星の星は重力で動いているのに、ステップ2で平らな時空の保存の式を使ってよいのですか。],
    [厳密には、重力の場そのものもエネルギーと運動量をもつので、物質だけの$T^(mu nu)$では保存の式が成り立ちません。重力の分を足した量で同じ計算をすると、ゆっくり動く源では、質量の分布から作った$I_(i j)$の同じ公式になります（この巻では導きません）。],
  )
]

#definition(title: [定義　重力の4~重極放射])[
  質量の分布の2~次のモーメント$I_(i j)$が時間とともに変わるとき、その2~階微分に比例する重力波が出ることを、#strong[重力の4~重極放射]（gravitational quadrupole radiation）と呼びます。

  $I_(i j)$からトレースを引いた$I_(i j) - (1 slash 3) delta_(i j) I_(k k)$は、#box[第18巻]の4~重極モーメントの$1 slash 3$と同じ形で、分布の形（球からのずれ）を表します。
]

#readeq[
  - #strong[意味]：全体の質量$integral rho dif V$は保存するので、時間とともに変わらず、重力波を出しません。質量の双極子モーメント$integral rho x^i dif V$（全体の質量と、質量の中心の位置の積）の2~階微分も、運動量の保存から0です（確認問題7.1(3)）。電磁気と違って、重力では双極子の放射がなく、4~重極がいちばん低い次数です。
  - #strong[符号]：$I_(i j)$は形のずれ方で、のびる向きと縮む向きが偏りの符号を決めます。球対称な分布は$I_(x x) = I_(y y)$、$I_(x y) = 0$のままで、重力波を出しません（#box[第3節]のバーコフの定理と合います）。
  - #strong[単位]：$I_(i j)$は$"kg" dot "m"^2$で、$G dot.double(I) slash (c^4 r)$は単位のない数です。
  - #strong[確かめ]：止まった物体では$dot.double(I) = 0$で、波はありません。
]

#part[回る連星]

#step(3, [連星の4~重極と、重力波の振動数])[
  間隔$a$の円軌道を角速度$Omega$で回る連星を、軌道面を$x y$面にとって考えます。2~つの天体の位置は、重心から$bold(x)_1 = (m_2 slash M) bold(x)$、$bold(x)_2 = -(m_1 slash M) bold(x)$（$bold(x) = (a cos Omega t, a sin Omega t)$は相対位置）なので、$m_1 (m_2 slash M)^2 + m_2 (m_1 slash M)^2 = mu$から$I_(i j) = mu x^i x^j$です。2~倍角の公式で
  $ I_(x x) = (mu a^2) / 2 (1 + cos 2 Omega t), quad I_(y y) = (mu a^2) / 2 (1 - cos 2 Omega t), quad I_(x y) = (mu a^2) / 2 sin 2 Omega t $
  です。2~階微分して4~重極公式に入れると、軌道面に垂直な$z$#sym.wj;軸の上の遠くでは
  $ h_+ = -(4 G mu a^2 Omega^2) / r cos 2 Omega (t - r), quad h_times = -(4 G mu a^2 Omega^2) / r sin 2 Omega (t - r) $
  です。半周すると2つの天体の相対位置は逆向きになりますが、座標の積$x^i x^j$は元に戻ります。重力波の角振動数が$2 Omega$になるのはこのためです。ケプラーの法則$Omega^2=G M slash a^3$を使うと、振幅は
  $ h_0 = (4 G mu a^2 Omega^2) / r = (4 G^2 m_1 m_2) / (a r) $
  です。
]

#example("read-9",split:false,title: [合体の直前のブラックホール連星（見積もり）])[
  2015~年にとらえられた重力波を出したのは、質量が太陽の36~倍と29~倍のブラックホールの連星で、距離は約$1.3 times 10^25$~mでした。

  太陽の$G M_dot.o = 1.48$~km（$c = 1$）を使うと、$G m_1 = 53.3$~km、$G m_2 = 42.9$~kmです。合体の少し前、間隔が$a = 350$~kmのとき、振幅は
  $ h_0 = (4 times 5.33 times 10^4 times 4.29 times 10^4) / (3.5 times 10^5 times 1.3 times 10^25) approx 2 times 10^(-21) $
  で、とらえられた値（約$1 times 10^(-21)$）と同じ程度です。$G M = 96.2$~kmに$c^2$をかけてSIに直すと、$Omega^2 = G M slash a^3$から$Omega approx 450 "rad/s"$で、重力波の振動数は$2 Omega slash (2 pi) approx 140$~Hzです。

  間隔が縮むにつれて、振動数と振幅がともに大きくなります（図7.1）。
]

#zu("7.1", fig71, [円軌道の連星が合体する直前の重力波の形（見積もり）。合体に近づくほど、振動数（約35~Hzから約140~Hz）と振幅がともに大きくなる。])

#step(4, [放射の電力と、縮む軌道])[
  重力波が運ぶエネルギーの流れ（#box[第6節]の深追い注意）を、4~重極公式の$h$で計算し、源を囲む球面全体で足すと、放射の電力は
  $ P = G / 5 chevron.l dot.triple(Q)_(i j) dot.triple(Q)_(i j) chevron.r, quad Q_(i j) = I_(i j) - 1 / 3 delta_(i j) I_(k k) $
  になります（$c = 1$。係数までふくめた計算は深追い注意。$chevron.l dots.c chevron.r$は時間の平均）。円軌道の連星では$I_(k k) = mu a^2$は一定なので$dot.triple(Q)_(i j) = dot.triple(I)_(i j)$で、
  $ dot.triple(I)_(x x) = -dot.triple(I)_(y y) = 4 mu a^2 Omega^3 sin 2 Omega t, quad dot.triple(I)_(x y) = -4 mu a^2 Omega^3 cos 2 Omega t $
  から$dot.triple(I)_(i j) dot.triple(I)_(i j) = 32 mu^2 a^4 Omega^6$（時間によらない）です。$Omega^2 = G M slash a^3$を入れると
  $ P = 32 / 5 G mu^2 a^4 Omega^6 = 32 / 5 (G^4 m_1^2 m_2^2 M) / a^5 $
  です。連星はこの割合でエネルギーを失います。$E = -G m_1 m_2 slash (2 a)$を時間で微分すると
  $ (dif E) / (dif t) = (G m_1 m_2) / (2 a^2) (dif a) / (dif t) = -P $
  なので
  $ (dif a) / (dif t) = -64 / 5 (G^3 m_1 m_2 M) / a^3 $
  です。間隔は縮み続け、やがて合体します。
]

#readeq[
  - #strong[意味]：$P$は$a^(-5)$に比例します。間隔が縮むほど連星は急速にエネルギーを失います。#study-ref("read-9")[解説例「合体の直前のブラックホール連星（見積もり）」]の間隔350~kmは、全質量から計算した$6 G M=577$~kmより小さい値です。#box[第48巻]#sym.wj;#box[第7節]で求めた安定な円軌道の限界は、軽い物体が重い天体を回る場合の値です。質量が近い連星にこの限界をそのまま当てはめられません。合体直前の円軌道の計算は概算です。
  - #strong[単位]：SIでは$P = (32 slash 5) G^4 m_1^2 m_2^2 M slash (c^5 a^5)$です。$c^5 slash G = 3.6 times 10^52$~Wという大きな数が基準になります。
  - #strong[確かめ]：#box[第6節]の深追い注意のエネルギーの流れ$chevron.l dot(h)_+^2 + dot(h)_times^2 chevron.r slash (16 pi G)$を$z$#sym.wj;軸の上で求め、$4 pi r^2$をかけると$16 G mu^2 a^4 Omega^6$で、$P$の$5 slash 2$~倍です。重力波は軌道面に垂直な向きにいちばん強く出て、軌道面の向きには弱いので、球面全体で平均すると、この$2 slash 5$になります。
]

#part[重力波をとらえる]

#step(5, [干渉計で、腕の長さの差を測る])[
  レーザーの光を半透明の鏡で2~つに分け、直角に置いた長さ$L$の2~本の腕（$x$と$y$の向き）の先の鏡で反射させてから、もう1回重ねます（図7.2）。

  鏡は糸でつるしてあり、腕の向きには自由な粒子とみなせます。真上（$z$の向き）から$+$の偏りの重力波が来ると、#box[第6節]の結果から、2~本の腕の長さは$L (1 + h slash 2)$と$L (1 - h slash 2)$になります。光は腕を往復するので、2~つの光の進む距離の差は
  $ Delta = 2 (L (1 + h / 2) - L (1 - h / 2)) = 2 L h $
  です。波長$lambda$の光では、位相の差は$Delta phi = 2 pi Delta slash lambda = 4 pi L h slash lambda$だけ変わり、重ねた光の強度が$cos Delta phi$にしたがって変わります。
]

#definition(title: [定義　重力波干渉計])[
  直角に置いた2~本の長い腕にそって光を往復させ、戻った2~つの光を重ねて、腕の長さの差を光の干渉で測る装置を、#strong[重力波干渉計]（gravitational-wave interferometer）と呼びます。
]

#zu("7.2", fig72, [重力波干渉計（マイケルソン型）。光を2~本の腕に分けて往復させ、重ねた光の強度を測る。#h(1.2pt)$+$の偏りの重力波が真上から来ると、一方の腕がのびるとき、もう一方は縮む（破線）。])

#example("read-10",split:false,title: [干渉計で測る量])[
  アメリカのLIGOは、腕の長さ$L = 4.0$~km、光の波長$lambda = 1.064 times 10^(-6)$~mです。$h = 1.0 times 10^(-21)$のとき
  $ Delta = 2 L h = 8.0 times 10^(-18) "m", quad Delta phi = (2 pi Delta) / lambda approx 4.7 times 10^(-11) "rad" $
  で、とても小さな位相の差です。実際の装置では、腕の中で光を何百回も往復させて実質の長さをのばし、強いレーザーを使って、この差を読みとれるようにしています。

  日本のKAGRA（岐阜県の地下、腕3~km）や、ヨーロッパのVirgo（腕3~km）も、同じしくみです。
]

#misread[
  「重力波は光の波長ものび縮みさせるので、干渉計では測れない」という心配は、当たりません。腕の中の光の波長も変わりますが、ステップ5の干渉計で光が腕にいるのは往復の約$3 times 10^(-5)$~sだけで、LIGOが測る重力波（数十〜数百Hz）の周期よりずっと短いので、そのあいだの$h$の変化による波長の変化は無視できます。

  レーザーからは同じ波長の光が入りつづけ、これが物差しになります。干渉計が測っているのは、長さ$L (1 plus.minus h slash 2)$の腕を往復する時間（往復する距離）のずれです。
]

#summary[遠くの重力波は$(2 G slash r) dot.double(I)_(i j)$で、連星は軌道の2~倍の振動数の重力波を出します。\ 干渉計は、2~本の腕を往復する光の道のりの差$2 L h$を光の干渉で測ります。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  4~重極公式の道すじを確かめます（$c = 1$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　2~つの保存の式から、#h(1.2pt)$partial_0^2 T^(0 0) = partial_k partial_l T^(k l)$を導きなさい（$T$は対称）。],
    [(2)　部分積分を2~回して、$(upright(d)^2 slash upright(d) t^2) integral T^(0 0) x^i x^j dif V = 2 integral T^(i j) dif V$を示しなさい。],
    [(3)　$integral T^(0 0) x^i dif V$の時間の2~階微分が0であることを示し、重力では双極子の放射がない理由を説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  中性子星の連星を調べます。$c = 3.0 times 10^8$~#box[m/s]とし、太陽の質量は、長さで表した値$G M_dot.o slash c^2 = 1.48$~kmを使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ3の$I_(i j)$から、$z$#sym.wj;軸の上の$h_+$、$h_times$を導きなさい。],
    [(2)　太陽の1.4~倍の中性子星2~つが$a = 100$~kmの円軌道を回り、距離が$1.2 times 10^24$~mのとき、振幅$h_0$と、重力波の振動数を求めなさい。],
    [(3)　（2）の連星の放射の電力をWで求め、太陽が出す光の電力（$3.8 times 10^26$~W）とくらべなさい（$c^5 slash G = 3.6 times 10^52$~W）。],
  )
]

#exercise("s7.3", [7.3])[
  連星の合体までの時間と、干渉計の大きさを見積もります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ4の$upright(d) a slash upright(d) t$の式を積分し、間隔$a_0$の円軌道から合体するまでの時間を求めなさい。],
    [(2)　太陽の1.4~倍の中性子星2~つが$a_0 = 2.0 times 10^9$~mの円軌道を回っているとき、合体まで何年かかりますか（1~年$= 3.16 times 10^7$~s）。],
    [(3)　腕の長さ3.0~km、光の波長$1.064 times 10^(-6)$~mの干渉計の真上から$h_+ = 1.0 times 10^(-21)$の重力波が来たときの、位相の差を求めなさい。$h_times$の偏りだけの重力波が真上から来たときはどうなるかを、#box[第6節]の定理を使って説明しなさい。],
  )
]

#deepdive[
  電力の式の係数は、#box[第6節]の深追い注意のエネルギーの流れに、4~重極公式の$h$からTTの部分だけを取り出して入れ、向きについて球面で平均して求めます（向きの平均から$2 slash 5$が出て、$G slash 5$になります）。

  1974~年に見つかったパルサーの連星PSR B1913+16（この発見は1993~年のノーベル物理学賞）は、離心率が0.62と大きいため、円軌道の式の約12~倍の速さで軌道が縮み、その後の長い観測で、一般相対論の計算と0.2%ほどで一致しています。

  2015~年のLIGOによる重力波の初めての観測は、2017~年のノーベル物理学賞になりました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([遅延ポテンシャルの形の解から、4~重極公式を導ける], [ステップ1・2、定理（4~重極公式）、定義（重力の4~重極放射）、式を読む（定義のあと）、確認問題7.1]),
  ([連星の重力波の振動数と振幅、放射の電力を計算し、軌道が縮む速さを見積もれる], [ステップ3・4、#study-ref("read-9")[解説例「合体の直前のブラックホール連星（見積もり）」]、図7.1、式を読む（ステップ4のあと）、確認問題7.2・7.3(1)(2)]),
  ([重力波干渉計のしくみを説明し、測る大きさを見積もれる], [ステップ5、定義（重力波干渉計）、図7.2、#study-ref("read-10")[解説例「干渉計で測る量」]、よくある誤解、確認問題7.3(3)]),
)

#nextsec([第8節　一様等方な宇宙])[
  ここからは、宇宙全体を1~つの時空として扱います。どこから見ても、どの向きを見ても同じという仮定から、膨張する宇宙の計量を作ります。
]
]
