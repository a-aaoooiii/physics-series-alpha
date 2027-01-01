#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：z軸に垂直な小さな電流の輪（中心）が出す磁気双極子放射。xz平面の断面（右 = x、上 = z、紙面の表から裏 = y）。
// 青い曲線は強さ（∝ sin²θ）を原点からの距離で表したもの。右側の矢印は、ある時刻（m̈ > 0）の磁場の向き（θ̂ の向き）、
// 左側の ⊗ は同じ時刻の電場（−φ̂ の向き：紙面に入る）。図3.1と電場と磁場の役割が入れかわり、電場の符号が逆（E × Bは外向き）。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let S = 1.55
  let pts = range(0, 181).map(i => {
    let t = i * calc.pi / 180
    let rr = S * calc.pow(calc.sin(t), 2)
    (rr * calc.sin(t), rr * calc.cos(t))
  })
  line(..pts, fill: c.blue-l, stroke: 0.8pt + c.blue)
  line(..pts.map(p => (-p.at(0), p.at(1))), fill: c.blue-l, stroke: 0.8pt + c.blue)
  line((0, -1.9), (0, 1.9), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.08, 1.85), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  // 電流の輪（斜めから見た楕円）と磁気モーメント
  circle((0, 0), radius: (0.32, 0.1), stroke: 1pt + c.orange)
  arr((0.05, -0.1), (0.16, -0.095), color: c.orange, w: 1pt, s: 0.45)
  arr((0, 0.05), (0, 0.5), color: c.orange, w: 1.1pt)
  content((0.06, 0.5), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$bold(m)$])
  let R0 = 2.05
  for deg in (30, 60, 90, 120, 150) {
    let t = deg * calc.pi / 180
    let base = (R0 * calc.sin(t), R0 * calc.cos(t))
    let et = (calc.cos(t), -calc.sin(t))
    let L = 0.42 * calc.sin(t)
    arr((base.at(0) - et.at(0) * L / 2, base.at(1) - et.at(1) * L / 2), (base.at(0) + et.at(0) * L / 2, base.at(1) + et.at(1) * L / 2), color: c.green, w: 1pt)
    circle((-base.at(0), base.at(1)), radius: 0.07, stroke: 0.7pt + c.blue)
    line((-base.at(0) - 0.048, base.at(1) - 0.048), (-base.at(0) + 0.048, base.at(1) + 0.048), stroke: 0.7pt + c.blue)
    line((-base.at(0) - 0.048, base.at(1) + 0.048), (-base.at(0) + 0.048, base.at(1) - 0.048), stroke: 0.7pt + c.blue)
  }
  content((R0 + 0.15, 0.35), anchor: "west", lab(size: 8pt, fill: c.green)[$bold(B)$])
  content((-R0 - 0.15, 0.35), anchor: "east", lab(size: 8pt, fill: c.blue)[$bold(E)$])
})

#opener(no: 7, title: [磁気双極子放射とアンテナ], subtitle: [電流の輪の放射と、アンテナが電力を出す能力])

#goals(time: [80〜100分],
  [振動する小さな電流の輪のベクトルポテンシャルを遅延ポテンシャルから求め、遠くの場（#strong[磁気双極子放射]）が、電気双極子放射の電場と磁場を入れかえた形になることを示せる],
  [磁気双極子放射の電力を求め、同じ大きさの電気双極子の放射より弱いこと（大きさと波長の比の2乗の程度）を説明できる],
  [アンテナの#strong[放射抵抗]を定義し、短い直線のアンテナと小さな輪のアンテナで計算できる],
)

#prereq[第1・3・4節（遅延ポテンシャル、双極子放射の場と電力）、第19巻第10節（磁気双極子）、第4巻第3節（ベクトル三重積）、第3巻第10節（時間平均）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2〜4節の双極子は、電荷が2つの球のあいだを行き来するものでした。電流が輪を回るだけで、どこにも電荷がたまらない場合はどうでしょうか。

磁石の性質をもつ電流の輪も、電流が変われば放射します。この節では、その放射を求め、アンテナが電力を出す能力を、回路の抵抗と同じ形で表します。

#recall(src: [第1・3・4節、第19巻第10節、第3巻第10節、第4巻第3節])[
  - 遅延ポテンシャル（第1節）：導線を流れる電流$I$では、$R = abs(bold(r) - bold(r)')$として
    $ bold(A)(bold(r), t) = mu_0 / (4 pi) integral.cont (I(t - R \/ c)) / R dif bold(l)' $
    です。
  - 磁気双極子（第19巻第10節）：面積$S$の小さな輪を電流$I$が回るとき、磁気モーメントは$bold(m) = I S hat(bold(n))$で、遠くでは$bold(A) approx (mu_0 \/ 4 pi)(bold(m) times hat(bold(r))) \/ r^2$です。
  - 双極子放射（第3・4節）：$bold(E) = (mu_0 dot.double(p) sin theta \/ (4 pi r)) hat(bold(theta))$、$bold(B) = hat(bold(r)) times bold(E) \/ c$、$P = mu_0 dot.double(p)^2 \/ (6 pi c)$です。長さ$d$の短いアンテナを振れ幅$I_0$、角振動数$omega$の電流が流れるとき、$chevron.l P chevron.r = mu_0 I_0^2 d^2 omega^2 \/ (12 pi c)$でした。
  - 時間平均（第3巻第10節）：$chevron.l cos^2 omega t chevron.r = 1 \/ 2$です。
  - ベクトル三重積（第4巻第3節）：$bold(a) times (bold(b) times bold(c)) = bold(b)(bold(a) dot bold(c)) - bold(c)(bold(a) dot bold(b))$です。
]

#part[電流の輪の放射]

#step(1, [輪の遅延ポテンシャルを展開する])[
  半径$b$の円形の導線を$x y$平面に置き、中心を原点とします。電流$I(t)$は輪のどこでも同じで（$b$は波長よりずっと小さいとします）、電荷はどこにもたまらないので、スカラーポテンシャルは0です。

  遠くの点（$r >> b$）で、$bold(r)'$について1次まで展開します。
  $ R approx r - hat(bold(r)) dot bold(r)', quad 1 / R approx 1 / r (1 + (hat(bold(r)) dot bold(r)') / r), quad I(t - R / c) approx I(t_"r") + dot(I)(t_"r") (hat(bold(r)) dot bold(r)') / c $
  です（$t_"r" = t - r \/ c$）。積をとり、$bold(r)'$の2次の項を捨てると、0次の項は$integral.cont dif bold(l)' = bold(0)$（閉じた輪）で消え
  $ bold(A) approx mu_0 / (4 pi r) ((I(t_"r")) / r + (dot(I)(t_"r")) / c) integral.cont thin (hat(bold(r)) dot bold(r)') dif bold(l)' $
  が残ります。
]

#block(breakable:false)[
#step(2, [輪にそった積分])[
  対称性から、観測する点を$x z$平面にとれば十分です。観測する向きと、輪の上の点と、輪にそった小さなベクトルは
  $ hat(bold(r)) = (sin theta, 0, cos theta), quad bold(r)' = b(cos phi', sin phi', 0), quad dif bold(l)' = b(-sin phi', cos phi', 0) dif phi' $
  です。$hat(bold(r)) dot bold(r)' = b sin theta cos phi'$なので
  $ integral.cont thin (hat(bold(r)) dot bold(r)') dif bold(l)' = b^2 sin theta integral_0^(2 pi) (-cos phi' sin phi', cos^2 phi', 0) dif phi' = pi b^2 sin theta thin bold(e)_y $
  です。$x z$平面（$phi = 0$）では$bold(e)_y = hat(bold(phi))$です。磁気モーメント$m(t) = I(t) pi b^2$を使うと
  $ bold(A) = (mu_0 sin theta) / (4 pi) ((m(t_"r")) / r^2 + (dot(m)(t_"r")) / (r c)) hat(bold(phi)) $
  です。$dot(m) = 0$なら$(mu_0 \/ 4 pi) m sin theta \/ r^2 thin hat(bold(phi)) = (mu_0 \/ 4 pi)(bold(m) times hat(bold(r))) \/ r^2$で、第19巻の静的な磁気双極子に戻ります。
]
]

#step(3, [遠くの場])[
  遠くの領域では、$dot(m) \/ (r c)$の項が主です。スカラーポテンシャルが0なので
  $ bold(E) = -(partial bold(A)) / (partial t) = -(mu_0 dot.double(m) sin theta) / (4 pi r c) hat(bold(phi)) $
  です。磁場は、第5節と同じく遠くの領域で$op("rot")$を$-(1 \/ c) hat(bold(r)) times partial \/ partial t$に置きかえて（$hat(bold(phi))$を微分した項は$1 \/ r^2$で小さい）、$bold(B) = (1 \/ c) hat(bold(r)) times bold(E)$です。

  $hat(bold(r)) times hat(bold(phi)) = -hat(bold(theta))$なので
  $ bold(B) = (mu_0 dot.double(m) sin theta) / (4 pi r c^2) hat(bold(theta)) $
  です。
]

#definition(title: [定義　磁気双極子放射])[
  磁気モーメント$m(t)$が変わる小さな電流の輪が、遠くに出す場
  $ bold(E) = -(mu_0 dot.double(m) sin theta) / (4 pi r c) hat(bold(phi)), quad bold(B) = (mu_0 dot.double(m) sin theta) / (4 pi r c^2) hat(bold(theta)) $
  を、#strong[磁気双極子放射]（magnetic dipole radiation）と呼びます。

  $dot.double(m)$は遅れた時刻$t - r \/ c$の値で、$theta$は$bold(m)$の向きからの角です。
]

#readeq[
  - #strong[意味]：電気双極子放射の$dot.double(p)$を$dot.double(m) \/ c$に置きかえ、$bold(E)$を$c bold(B)$に、$c bold(B)$を$-bold(E)$に入れかえた形です（下の表）。向きの分布は同じ$sin^2 theta$ですが、電場の向き（偏光）が$90 degree$回っています（図7.1）。
  - #strong[符号]：$dot.double(m) > 0$のとき、$bold(E)$は$-hat(bold(phi))$、$bold(B)$は$hat(bold(theta))$の向きで、$hat(bold(phi)) times hat(bold(theta)) = -hat(bold(r))$から$bold(E) times bold(B)$は外向きです。$-bold(E)$の$-$がないと、エネルギーが内向きに流れてしまいます。
  - #strong[確かめ]：$bold(E)$と$bold(B)$は互いに垂直で、どちらも進む向き$hat(bold(r))$に垂直です。$abs(bold(B)) = abs(bold(E)) \/ c$で、平面電磁波と同じ関係です。
  - #strong[単位]：$mu_0 dot.double(m) \/ (r c)$の単位は、$"N" = "V·A·s/m"$を使うと
    $ ("N/A"^2 times "A·m"^2"/s"^2) / ("m" times "m/s") = "N" / ("A·s") = "V/m" $
    です。
]

#table(columns: (auto, 1fr, 1fr), align: center + horizon, inset: (x: 6pt, y: 5pt), stroke: 0.5pt + c.line,
  [], [電気双極子放射（第3節）], [磁気双極子放射],
  [電場], [$ (mu_0 dot.double(p) sin theta) / (4 pi r) hat(bold(theta)) $], [$ -(mu_0 dot.double(m) sin theta) / (4 pi r c) hat(bold(phi)) $],
  [磁場], [$ (mu_0 dot.double(p) sin theta) / (4 pi r c) hat(bold(phi)) $], [$ (mu_0 dot.double(m) sin theta) / (4 pi r c^2) hat(bold(theta)) $],
  [放射電力], [$ (mu_0 dot.double(p)^2) / (6 pi c) $], [$ (mu_0 dot.double(m)^2) / (6 pi c^3) $],
)

#zu("7.1", fig71, [$z$軸に垂直な小さな電流の輪（中心）が出す磁気双極子放射（$x z$平面の断面）。強さの分布（青）は電気双極子と同じ$sin^2 theta$だが、右側の矢印はある時刻の磁場（$hat(bold(theta))$の向き）、左側の×は同じ時刻の電場（$-hat(bold(phi))$の向きで、紙面に入る）。図3.1と役割が入れかわり、電場の符号が逆。])

#block(breakable:false)[
#step(4, [放射電力])[
  ポインティングベクトルは、$hat(bold(phi)) times hat(bold(theta)) = -hat(bold(r))$を使って
  $ bold(S) = 1 / mu_0 bold(E) times bold(B) = (mu_0 dot.double(m)^2 sin^2 theta) / (16 pi^2 c^3 r^2) hat(bold(r)) $
  です。第4節と同じく$integral sin^2 theta dif Omega = 8 pi \/ 3$なので、放射電力は
  $ P = (mu_0 dot.double(m)^2) / (6 pi c^3) $
  です。$m = m_0 cos omega t$なら、時間平均は$chevron.l P chevron.r = mu_0 m_0^2 omega^4 \/ (12 pi c^3)$です。
]
]

#step(5, [電気双極子と比べる])[
  同じ振れ幅$I_0$の電流で、半径$b$の輪と、長さ$d$の短いアンテナを比べます。それぞれの放射電力の時間平均を$P_"m"$、$P_"e"$と書きます。

  輪では$m_0 = I_0 pi b^2$なので
  $ P_"m" / P_"e" = (mu_0 I_0^2 pi^2 b^4 omega^4 \/ (12 pi c^3)) / (mu_0 I_0^2 d^2 omega^2 \/ (12 pi c)) = ((pi b^2 omega) / (c d))^2 $
  です。$d = 2 b$（同じ大きさ）とすると、$(pi b omega \/ (2 c))^2 = (pi^2 \/ 4)(2 pi b \/ lambda)^2$で、波長$lambda$に比べて輪が小さいほど、磁気双極子放射は弱くなります。
]

#part[放射抵抗]

アンテナに振れ幅$I_0$の電流を流すと、放射の分だけエネルギーが出ていきます。抵抗$R$に同じ電流を流したときのジュール熱の時間平均は、$chevron.l R I_0^2 cos^2 omega t chevron.r = R I_0^2 \/ 2$です。そこで、放射電力を抵抗の形で表します。

#definition(title: [定義　放射抵抗])[
  アンテナに振れ幅$I_0$の正弦波の電流を流したときの放射電力の時間平均を
  $ chevron.l P chevron.r = 1 / 2 R_"rad" I_0^2 $
  と書くとき、$R_"rad"$を#strong[放射抵抗]（radiation resistance）と呼びます。
]

#example("read-11",split:false,title: [短いアンテナと小さな輪の放射抵抗])[
  #strong[短いアンテナ]（第2節と同じく両端に球があり、電流はどこでも同じ）　$chevron.l P chevron.r = mu_0 I_0^2 d^2 omega^2 \/ (12 pi c)$と$omega = 2 pi c \/ lambda$から
  $ R_"rad" = (mu_0 d^2 omega^2) / (6 pi c) = (2 pi) / 3 mu_0 c (d / lambda)^2 approx 789 (d / lambda)^2 space Omega $
  です（$mu_0 c approx 376.7$~$Omega$）。第4節の#study-ref("read-7")[解説例「短いアンテナが出す電力」]のアンテナは、$d = 0.50$~m、10~MHz（$lambda = 30$~m）、$I_0 = 2.0$~Aでした。
  $ R_"rad" approx 789 times (0.50 / 30)^2 space Omega approx 0.22 space Omega, quad chevron.l P chevron.r = 1 / 2 R_"rad" I_0^2 approx 0.44 "W" $
  で、第4節の値と一致します。

  #strong[小さな輪]　$chevron.l P chevron.r = mu_0 (I_0 pi b^2)^2 omega^4 \/ (12 pi c^3)$から
  $ R_"rad" = (mu_0 pi b^4 omega^4) / (6 c^3) = (8 pi^5) / 3 mu_0 c (b / lambda)^4 approx 3.07 times 10^5 (b / lambda)^4 space Omega $
  です。$b \/ lambda$の4乗なので、波長より小さな輪では、放射抵抗はとても小さくなります。
]

#stuck[
  #qa(
    [電気双極子ではスカラーポテンシャルを考えたのに、輪ではなぜ0なのですか。],
    [スカラーポテンシャルのもとは電荷密度です。第2節の双極子では、電流が球に電荷を運んでためました。輪では、電流がどこでも同じなので、どこにも電荷がたまりません。],
  )
  #qa(
    [ステップ1で、なぜ$bold(r)'$の1次まで残すのですか。],
    [0次の項は$integral.cont dif bold(l)' = bold(0)$で消えるからです。輪の放射は、輪の両側の電流が逆向きに流れていて、わずかな距離の差（遅れの差）の分だけ打ち消し合わずに残るものです。そのため、大きさ$b$と波長の比が1つ余分にかかって弱くなります。],
  )
]

#misread[
  「電流の輪は磁石と同じで、電場はつくらない」は、電流が変わるときには誤りです。磁気モーメントが変わると、$bold(E) = -partial bold(A) \/ partial t$の電場が生まれ、その電場と磁場がいっしょに遠くまで伝わります。

  静的な磁気双極子の磁場は$1 \/ r^3$で小さくなりますが、放射場は$1 \/ r$でしか小さくなりません。
]

#summary[変わる磁気モーメントは、$P = mu_0 dot.double(m)^2 \/ (6 pi c^3)$の磁気双極子放射を出します。\ アンテナの放射電力は、放射抵抗で$chevron.l P chevron.r = R_"rad" I_0^2 \/ 2$と表せます。]

#exercise("E7-0", [輪の半径と放射抵抗],kind:[例題])[
真空中の$x y$平面に半径$a$の円い導線を1巻き置きます。波長$lambda >> 2 pi a$の正弦波の電流を流すと、放射抵抗は0.020~$Omega$でした。

波長を変えずに半径を2倍にしても同じ近似が使えます。新しい放射抵抗と、時間平均で0.16~Wを放射するのに必要な電流の振れ幅を求めてください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  磁気双極子放射の場を、ベクトルの形で書きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(bold(r)) times bold(e)_z = -sin theta thin hat(bold(phi))$を示しなさい。また、$bold(m) = m bold(e)_z$のとき、ステップ3の電場が次のように書けることを確かめなさい。
    $ bold(E) = mu_0 / (4 pi r c) hat(bold(r)) times dot.double(bold(m)) $],
    [(2)　$bold(B) = (1 \/ c) hat(bold(r)) times bold(E)$を、ベクトル三重積で$(mu_0 \/ (4 pi r c^2))(hat(bold(r))(hat(bold(r)) dot dot.double(bold(m))) - dot.double(bold(m)))$と書きなさい。第3節の電気双極子の電場の式と比べなさい。],
  )
]

#exercise("s7.2", [7.2])[
  AMラジオの振動数1.0~MHzで、長さ1.0~mの短いアンテナを使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　放射抵抗を求めなさい。],
    [(2)　導線そのものの抵抗が1.0~$Omega$のとき、アンテナに送りこんだ電力のうち、放射になる割合を求めなさい。],
  )
]

#exercise("s7.3", [7.3])[
  半径5.0~cmの輪のアンテナを、1.0~MHzで使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　1巻きの輪の放射抵抗を求めなさい。],
    [(2)　導線を100回巻いた輪（巻いた部分の大きさは$b$と同じとします）では、放射抵抗は何倍になりますか。],
    [(3)　同じ電流の振れ幅で、長さ10~cm（$d = 2 b$）の短いアンテナと比べると、1巻きの輪の放射電力は何倍ですか。ステップ5の比の式でも確かめなさい。],
  )
]

#deepdive[
  ステップ1の展開で$bold(r)'$の1次の項には、磁気双極子のほかに、電荷の分布の形による#emph[電気4重極]の放射も入ります（輪では電荷がないので0でした）。

  どちらも、電気双極子放射より$("大きさ" \/ "波長")^2$程度弱く、原子では電気双極子放射が許されないときに、はるかにゆっくり起こる光の放出として現れます（第44巻第3節「光の吸収と放出」）。

  また、長さが波長の半分ほどの実際のアンテナ（半波長アンテナ）では、電流が場所によって変わるので、この節の$789 (d \/ lambda)^2$は使えず、放射抵抗は約73~$Omega$になることが知られています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([輪の遅延ポテンシャルを展開して、磁気双極子放射の場を導ける], [ステップ1〜3、定義（磁気双極子放射）、式を読む、表、図7.1、手が止まりやすいところ、よくある誤解、確認問題7.1]),
  ([磁気双極子放射の電力を求め、電気双極子の放射と比べられる], [ステップ4・5、確認問題7.3(3)]),
  ([放射抵抗を定義し、短いアンテナと輪で計算できる], [定義（放射抵抗）、#study-ref("read-11")[解説例「短いアンテナと小さな輪の放射抵抗」]、確認問題7.2・7.3]),
)

#nextsec([第8節　放射の反作用])[
  放射でエネルギーを失う電荷には、そのぶん、動きを妨げる力がはたらくはずです。その力が、振動する電子をどれだけの時間で止めるかを求めます。
]
]
