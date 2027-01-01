#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図11.1：同じ位相で振動する2つの点波源 S1、S2（間隔 d = 2.5λ）。山の球面（青の円弧）と、
// 強め合う場所 r1 − r2 = mλ（赤の曲線、m = 0, ±1, ±2）
#let fig111 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let lam = 0.5
  let d = 2.5 * lam
  let Ylim = 2.5
  let Xm = 2.9
  for sy in (d / 2, -d / 2) {
    for n in range(1, 6) {
      arc((0, sy), start: -90deg, stop: 90deg, radius: n * lam, anchor: "origin", stroke: (paint: c.blue.lighten(35%), thickness: 0.45pt))
    }
  }
  // 強め合う場所（双曲線 r2 − r1 = mλ、x ≥ 0 の側）。|y| ≤ Ylim の部分だけを描く
  let ends = (:)
  for m in (-2, -1, 1, 2) {
    let aa = calc.abs(m) * lam / 2
    let cc = d / 2
    let bb = calc.sqrt(cc * cc - aa * aa)
    let sg = if m > 0 { 1 } else { -1 }
    let xe = calc.min(Xm, bb * calc.sqrt(calc.pow(Ylim / aa, 2) - 1))
    curve(X => (X, sg * aa * calc.sqrt(1 + X * X / (bb * bb))), 0, xe, n: 100, stroke: (paint: c.red, thickness: 0.9pt))
    if m > 0 { ends.insert(str(m), (xe, aa * calc.sqrt(1 + xe * xe / (bb * bb)))) }
  }
  line((0, 0), (Xm, 0), stroke: (paint: c.red, thickness: 0.9pt))
  for sy in (d / 2, -d / 2) {
    circle((0, sy), radius: 0.08, fill: c.sub.darken(40%), stroke: none)
  }
  content((-0.15, d / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$upright(S)_1$])
  content((-0.15, -d / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[$upright(S)_2$])
  line((-0.6, -d / 2), (-0.6, d / 2), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((-0.68, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$d$])
  content((Xm + 0.1, 0), anchor: "west", lab(size: 8pt, fill: c.red)[$m = 0$])
  let e1 = ends.at("1")
  let e2 = ends.at("2")
  content((e1.at(0) + 0.1, e1.at(1)), anchor: "west", lab(size: 8pt, fill: c.red)[$m = 1$])
  content((e2.at(0) + 0.1, e2.at(1)), anchor: "west", lab(size: 8pt, fill: c.red)[$m = 2$])
})

// 図11.2：遠くでの強さ I(θ) = 4 I0 cos²(π d sinθ / λ)（d = 2.5λ）。横軸は sin θ
#let fig112 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 3.2
  let sy = 0.55
  let dl = 2.5
  line((-1.08 * sx, 0), (1.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 4.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.18 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$sin theta$])
  content((0, 4.55 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$I$])
  curve(q => (sx * q, sy * 4 * calc.pow(calc.cos(calc.pi * dl * q), 2)), -1, 1, n: 400, stroke: (paint: c.blue, thickness: 1.0pt))
  line((-sx, 2 * sy), (sx, 2 * sy), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  content((sx * 1.02, 2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$I_1 + I_2$])
  for (q, l) in ((-1, [$-1$]), (-0.4, [$-0.4$]), (0.4, [$0.4$]), (1, [$1$])) {
    line((sx * q, -0.05), (sx * q, 0.05), stroke: st)
    content((sx * q, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  line((-0.05, 4 * sy), (0.05, 4 * sy), stroke: st)
  content((-0.1, 4 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$4 I_0$])
})

#opener(no: 11, title: [干渉], subtitle: [同じ振動数の波が重なると、強め合う場所と弱め合う場所が並ぶ])

#goals(time: [80〜100分],
  [同じ角振動数の2つの波が重なったときの強さを、複素表示の時間平均で求め、#strong[干渉]の項 $2 sqrt(I_1 I_2) cos Delta phi$ を説明できる],
  [2つの点波源からの波が強め合う条件と弱め合う条件を、道のりの差と波長で書き、遠くで強め合う向き（$d sin theta = m lambda$）を求められる],
  [交わる2つの平面波の縞の間隔を求め、角振動数の違う波では、干渉の項が時間平均で消えることを説明できる],
)

#prereq[第10節（平面波、球面波）、第4節（複素振幅）、第3巻第6節（重ね合わせの原理）、第3巻第10節（複素表示の時間平均）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

2つのスピーカーから同じ高さの音を出し、そのあいだの前を歩くと、音が大きく聞こえる場所と、ほとんど聞こえない場所が交互に現れます。

池に2つの石を同時に落とすと、水面の波が重なって、揺れの大きい筋と、ほとんど揺れない筋ができます。

波は重ね合わせられます。同じ振動数の2つの波が重なると、山と山が出会う場所では強め合い、山と谷が出会う場所では打ち消し合います。

この現象を干渉と呼びます。光が波であることは、干渉で確かめられました。重力波の観測装置も、光の干渉で、原子1個の大きさよりずっと小さな長さの変化を読み取ります。

この節では、干渉の強さを、第4節の複素表示で計算します。

#recall(src: [第10節、第4節、第3巻第6・10節])[
  - 平面波と球面波（第10節）：$a cos(bold(k) dot bold(r) - omega t)$ と $(A \/ r) cos(k r - omega t)$ です（$omega = v k$）。波が運ぶエネルギー（強さ）は、振幅の2乗に比例します。
  - 複素振幅（第4節）：同じ角振動数の振動 $op("Re")[A_1 upright(e)^(-ii omega t)]$ と $op("Re")[A_2 upright(e)^(-ii omega t)]$ の和は $op("Re")[(A_1 + A_2) upright(e)^(-ii omega t)]$ です。
  - 重ね合わせの原理（第3巻第6節）：線形同次の方程式では、解の和も解です。波動方程式もそうです。
  - 複素表示の時間平均（第3巻第10節）：同じ角振動数の2つの振動の積の時間平均は、$chevron.l op("Re")[A upright(e)^(-ii omega t)] op("Re")[B upright(e)^(-ii omega t)] chevron.r = (1 \/ 2) op("Re")[A overline(B)]$ です。
]

#part[重なった波の強さ]

#step(1, [和の振幅の2乗を、時間平均する])[
  同じ角振動数 $omega$ の2つの波が、ある点で重なるとします。その点での振動を、複素振幅 $A_1 = a_1 upright(e)^(ii phi_1)$、$A_2 = a_2 upright(e)^(ii phi_2)$ を使って $op("Re")[A_1 upright(e)^(-ii omega t)]$、$op("Re")[A_2 upright(e)^(-ii omega t)]$ と書きます（$phi_1$、$phi_2$ には、波源からそこまで進むあいだの位相の変化も入っています）。

  和は $op("Re")[(A_1 + A_2) upright(e)^(-ii omega t)]$ です。

  強さ（運ばれるエネルギー）は振幅の2乗に比例するので、ずれの2乗の時間平均 $I = chevron.l u^2 chevron.r$ で比べます。複素表示の時間平均から
  $ I = 1 / 2 |A_1 + A_2|^2 = 1 / 2 (|A_1|^2 + |A_2|^2 + 2 op("Re")[A_1 overline(A_2)]) $
  です。それぞれの波だけのときの強さと、位相の差を
  $ I_1 = a_1^2 / 2, quad I_2 = a_2^2 / 2, quad Delta phi = phi_1 - phi_2 $
  とします。$op("Re")[A_1 overline(A_2)] = a_1 a_2 cos Delta phi$ なので
  $ I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi $
  です。
]

#definition(title: [定義　干渉])[
  同じ角振動数の波が重なるとき、強さが、それぞれの強さの和 $I_1 + I_2$ から、$2 sqrt(I_1 I_2) cos Delta phi$ だけずれる現象を、#strong[干渉]（interference）と呼びます。

  $Delta phi$ が $2 pi$ の整数倍の場所では強め合い（$I = (sqrt(I_1) + sqrt(I_2))^2$）、$pi$ の奇数倍の場所では弱め合います（$I = (sqrt(I_1) - sqrt(I_2))^2$）。
]

#readeq[
  - #strong[意味]：強さは、単純な和 $I_1 + I_2$ にはなりません。最後の項（干渉の項）が、位相の差によって、強さを増やしたり減らしたりします。
  - #strong[符号]：$cos Delta phi > 0$ なら強め合い、$< 0$ なら弱め合います。
  - #strong[単位]：3つの項はどれも $u$ の単位の2乗です。$I$ は、W/m² の強さに比例する、比べるための量です。
  - #strong[確かめ]：同じ強さ $I_0$ の2つの波では、$I = 2 I_0 (1 + cos Delta phi) = 4 I_0 cos^2 (Delta phi \/ 2)$ で、0から $4 I_0$ までの値をとります。$Delta phi$ について平均すると $2 I_0 = I_1 + I_2$ です。
]

#misread[
  「弱め合う場所では、エネルギーが消えてしまう」は誤りです。弱め合う場所で減った分だけ、強め合う場所で増えています。

  同じ強さの2つの波なら、強め合う場所の強さは $4 I_0$ で、和の $2 I_0$ の2倍です。場所について平均すると $2 I_0$ で、エネルギーは並べかえられているだけです。
]

#part[2つの点波源]

#step(2, [道のりの差が、強め合いと弱め合いを決める])[
  2つの点波源 $upright(S)_1$、$upright(S)_2$ が、同じ角振動数、同じ位相で振動し、球面波 $(A \/ r) cos(k r - omega t)$ を出しているとします。

  点 P までの距離を $r_1$、$r_2$ とすると、P での2つの波の位相の差は
  $ Delta phi = k r_1 - k r_2 = (2 pi) / lambda (r_1 - r_2) $
  です。P が波源から十分遠ければ、2つの振幅 $A \/ r_1$、$A \/ r_2$ はほぼ等しいので、式を読むの「確かめ」から
  - #strong[強め合う]：$r_2 - r_1 = m lambda$（$m$ は整数）
  - #strong[弱め合う]：$r_2 - r_1 = (m + 1 \/ 2) lambda$
  です。道のりの差が一定の点の集まりは、2つの波源を焦点とする双曲線（を回した面）で、強め合う場所と弱め合う場所が、交互に並びます（図11.1）。
]

#zu("11.1", fig111, [同じ位相で振動する2つの点波源 $upright(S)_1$、$upright(S)_2$（間隔 $d = 2.5 lambda$）。青の円弧は、それぞれの波の山。2つの山が重なる場所をつなぐと、強め合う曲線（赤、$r_2 - r_1 = m lambda$）になる。])

#step(3, [遠くでは、強め合う向きが決まる])[
  波源の間隔 $d$ より十分遠い点 P を、2つの波源の中点から見た向きで表します。中点を通り、$upright(S)_1 upright(S)_2$ に垂直な向きから測った角を $theta$ とすると、2つの波源から P への向きはほぼ平行で、道のりの差は
  $ r_2 - r_1 approx d sin theta $
  です（$upright(S)_1$ が P の側にあるとき）。強め合う向きと弱め合う向きは
  $ d sin theta = m lambda quad "（強め合う）", quad d sin theta = (m + 1 / 2) lambda quad "（弱め合う）" $
  です。遠くでの強さは、$Delta phi = -2 pi d sin theta \/ lambda$ として
  $ I(theta) = 4 I_0 cos^2 ((pi d sin theta) / lambda) $
  で、$sin theta$ について、周期 $lambda \/ d$ の縞になります（図11.2）。
]

#zu("11.2", fig112, [2つの点波源（間隔 $d = 2.5 lambda$）から遠い点での強さ。横軸は $sin theta$。強め合う向きは $sin theta = 0$、$plus.minus 0.4$、$plus.minus 0.8$ で、そのときの強さは $4 I_0$。平均は $I_1 + I_2 = 2 I_0$（橙の破線）。])

#example("read-17",title: [2つのスピーカー])[
  間隔 $d = 1.0$~m の2つのスピーカーから、同じ位相で、振動数 680~Hz の音を出します。音の速さを 340~m/s とすると、波長は $lambda = 340 \/ 680 = 0.50$~m です。

  遠くで強め合う向きは $sin theta = m lambda \/ d = 0$、$0.50$、$1.0$ で、$theta = 0 degree$、$30 degree$、$90 degree$ です。弱め合う向きは $sin theta = 0.25$、$0.75$ で、$theta approx 14 degree$、$49 degree$ です。

  正面から少し横へ歩くだけで、音が小さくなる場所があります。
]

#stuck[
  #qa(
    [強め合う条件は、なぜ道のりの差だけで決まるのですか。],
    [2つの波源は同じ位相で振動しているので、出たときの位相は同じです。波は、距離 $r$ 進むと位相が $k r$ だけ進むので、P での位相の差は、道のりの差に $k$ をかけたものだけになります。波源の位相がずれていれば、そのずれも $Delta phi$ に加わります（確認問題11.4）。],
  )
]

#part[平面波の干渉と、振動数の違う波]

#step(4, [交わる2つの平面波は、平らな縞を作る])[
  同じ角振動数、同じ振幅の2つの平面波
  $ a cos(bold(k)_1 dot bold(r) - omega t), quad a cos(bold(k)_2 dot bold(r) - omega t) quad (|bold(k)_1| = |bold(k)_2| = k) $
  が、角 $alpha$ で交わっているとします。位相の差は $Delta phi = (bold(k)_1 - bold(k)_2) dot bold(r)$ なので、強め合う場所は、$bold(k)_1 - bold(k)_2$ に垂直な平面の並びで、その間隔は
  $ (2 pi) / (|bold(k)_1 - bold(k)_2|) = (2 pi) / (2 k sin(alpha \/ 2)) = lambda / (2 sin(alpha \/ 2)) $
  です（$|bold(k)_1 - bold(k)_2|$ は、2辺が $k$ で、あいだの角が $alpha$ の二等辺三角形の底辺）。向かい合って進む2つの波（$alpha = 180 degree$）では、間隔は $lambda \/ 2$ で、第5節の定在波の腹（や節）の間隔と一致します。
]

#step(5, [角振動数が違うと、干渉は平均で消える])[
  角振動数が $omega_1 != omega_2$ の2つの波では、和の2乗を数周期で平均した干渉の項が $cos((omega_1 - omega_2) t + dots.c)$ の形で、ゆっくり振動します（第9節のうなり）。

  この項は、$2 pi \/ abs(omega_1 - omega_2)$ より十分長い時間で平均すると0になり、強さは $I_1 + I_2$ です。

  干渉の縞が見えるには、2つの波の角振動数が同じで、位相の差が時間とともに変わらないことが必要です。

  別々の電球から出た光が縞を作らないのは、それぞれの光の位相が、短い時間でばらばらに変わるからです。

  そのため、光の干渉では、1つの光源からの光を2つに分けて重ねます。
]

#summary[同じ角振動数の波の和の強さは、$I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi$ です。同じ位相の2つの点波源からの波は、道のりの差が波長の整数倍の場所で強め合います。]

#exercise("E11-0", [消え残る音],kind:[例題])[
同じ振動数の音が同じ方向から重なります。片方ずつ鳴らしたとき、観測点での強さは $I$ と $9I$ です。位相差だけを変えて音を消せますか。最小の強さは最大の何倍ですか。
]

#part[確認問題]

#exercise("s11.1", [11.1])[
  間隔 $d = 2.0$~m の2つのスピーカーから、同じ位相で、波長 0.50~m の音を出します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　遠くで強め合う向きは、$-90 degree < theta < 90 degree$ に、いくつありますか。],
    [(2)　正面（$theta = 0$）にいちばん近い、弱め合う向きの角を求めなさい。],
  )
]

#exercise("s11.2", [11.2])[
  ある点で、強さ $I_0$ の波と、強さ $4 I_0$ の波が、同じ角振動数で重なります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　強さのいちばん大きい値と、いちばん小さい値を求めなさい。],
    [(2)　位相の差について平均した強さを求め、エネルギーが増えも減りもしないことを確かめなさい。],
  )
]

#exercise("s11.3", [11.3])[
  空気中で、波長 0.68~m の2つの音の平面波が、角 $90 degree$ で交わっています。強め合う場所の縞の間隔を求めなさい。
]

#exercise("s11.4", [11.4])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　横に並べた2つのスピーカーから、同じ振動数で位相が $pi$ ずれた音を出します。正面は2つのスピーカーから等距離の向きです。正面（$theta = 0$）の遠くの点は、強め合いますか、弱め合いますか。],
    [(2)　振動数 440~Hz と 441~Hz の音を出す2つのスピーカーの前の1点で、音の大きさは、どのように変わって聞こえますか。長い時間で平均した強さはいくらですか（それぞれだけのときの強さを $I_1$、$I_2$ とします）。],
  )
]

#deepdive[
  光の干渉は、第24巻第4節「光の干渉」で、薄い膜の色や、反射を減らす膜のしくみとして調べます。

  波が、すき間や障害物のふちを回りこむ回折も、たくさんの点波源からの波の干渉として計算できます（第24巻第5節「回折」）。

  結晶にX線を当てたときに現れる強め合いの条件も、同じ考え方です（第52巻第3節「X線回折」）。

  重力波の観測装置は、直角に分けた2つの光の干渉で、長さのわずかな変化を測ります（第49巻第7節「重力波の放射と検出」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([重なった波の強さを複素表示の時間平均で求め、干渉の項を説明できる], [ステップ1、干渉の定義、式を読む、よくある誤解、確認問題11.2]),
  ([2つの点波源の強め合いと弱め合いの条件を書き、遠くで強め合う向きを求められる], [ステップ2・3、図11.1・11.2、#study-ref("read-17")[解説例「2つのスピーカー」]、手が止まりやすいところ、確認問題11.1・11.4]),
  ([交わる平面波の縞の間隔を求め、角振動数の違う波では干渉が平均で消えることを説明できる], [ステップ4・5、確認問題11.3・11.4]),
)

#nextsec([第12巻　解析力学Ⅰ：変分法と最小作用の原理])[
  この巻では、おもりの列の運動方程式から、波を表す場の方程式を作りました。次の巻では、運動方程式そのものを、別の見方で書き直します。

  出発と到着の時刻と位置を固定し、途中の道筋を少し変えます。実際の運動では、「作用」という量の変化のうち、道筋のずれに比例する部分が0になります。これを「作用が停留する」といいます。作用が最小になるとは限りません。この見方は、座標の選び方によらず使え、第31巻では、弦や電磁場のような場の方程式も、同じ原理から導きます。
]
]
