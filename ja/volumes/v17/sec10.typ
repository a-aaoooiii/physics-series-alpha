#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "fieldlines.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：z 軸の上の電荷 ±q（あいだ d）と、点 P（原点から r、z 軸からの角 θ）。r₊、r₋ は P までの距離。
#let fig101 = cetz.canvas(length: 1.9cm, {
  import cetz.draw: *
  line((0, -0.85), (0, 1.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.03, 1.8), anchor: "south", lab(fill: c.sub)[$z$])
  let Pp = (2.1, 1.25)
  let qp = (0, 0.3)
  let qm = (0, -0.3)
  line((0, 0), Pp, stroke: (paint: c.sub, thickness: 0.6pt))
  line(qp, Pp, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  line(qm, Pp, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  circle(Pp, radius: 0.03, fill: c.ink, stroke: none)
  content((Pp.at(0) + 0.06, Pp.at(1) + 0.02), anchor: "west", lab[P])
  let tP = calc.atan2(Pp.at(0), Pp.at(1))
  arc((0, 0), start: tP, stop: 90deg, radius: 0.5, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.62 * calc.cos(75deg), 0.62 * calc.sin(75deg)), anchor: "center", lab[$theta$])
  content((0.62, 0.31), anchor: "north-west", lab[$r$])
  content((1.0, 0.86), anchor: "south-east", lab(fill: c.blue)[$r_+$])
  content((1.25, 0.32), anchor: "north-west", lab(fill: c.blue)[$r_-$])
  arr((-0.32, -0.25), (-0.32, 0.25), color: c.green, w: 1.1pt)
  content((-0.38, 0.0), anchor: "east", lab(fill: c.green)[$bold(p)$])
  charge(qp, 1, r: 0.08)
  charge(qm, -1, r: 0.08)
  content((-0.12, 0.36), anchor: "south-east", lab[$q$])
  content((-0.12, -0.36), anchor: "north-east", lab[$-q$])
  line((0.16, 0.3), (0.16, -0.3), stroke: (paint: c.sub, thickness: 0.4pt), mark: (start: "|", end: "|", scale: 0.35))
  content((0.2, -0.27), anchor: "west", lab(size: 8pt)[$d$])
})
// 図10.2：電気双極子の電場の流線（橙）と等ポテンシャル線（青の破線）。電荷は (0, ±0.35)。
#let fig102 = cetz.canvas(length: 1.7cm, {
  import cetz.draw: *
  let ch = ((0, 0.35, 1), (0, -0.35, -1))
  let (bx, by) = (1.55, 1.45)
  for y0 in (0.46, 0.6, 0.82, 1.15) {
    for sgn in (1, -1) {
      let pts = trace(ch, (0, sgn * y0), h: 0.015, n: 1600, bx: bx, by: by, perp: true, stop: 0.03)
      line(..pts, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
    }
  }
  line((-bx, 0), (bx, 0), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  for p0 in starts(0, 0.35, 12, r0: 0.08, a0: 15deg) {
    fline(trace(ch, p0, bx: bx, by: by, stop: 0.06), at: 0.35)
  }
  for p0 in starts(0, -0.35, 12, r0: 0.08, a0: 15deg) {
    let pts = trace(ch, p0, bx: bx, by: by, sgn: -1, stop: 0.06)
    if leaves(pts, bx, by) { fline(pts.rev(), at: 0.6) }
  }
  for (cx, cy, q) in ch { charge((cx, cy), q, r: 0.07) }
})

#opener(no: 10, title: [電気双極子], subtitle: [正と負の電荷が並んだときの、遠くのポテンシャル])

#goals(time: [80〜100分],
  [#strong[電気双極子]のポテンシャルを、遠くの近似として導き、#strong[双極子モーメント]で表せる],
  [双極子の電場の $r$ 成分と $theta$ 成分を求め、遠くで $1 \/ r^3$ で弱まることを説明できる],
  [一様な電場の中の双極子にはたらく力・トルク・エネルギーを求められる],
)

#prereq[第7・8節（ポテンシャルエネルギー、電子ボルト、ポテンシャルの重ね合わせ）、第2巻第1節（1次の近似）、第4巻第7・8節（多変数の1次の近似、勾配）、第5巻第4節（トルク）、第16巻第5節（球座標の勾配）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

身のまわりの物質は、全体としては電荷をもちません。けれども、水の分子のように、正の電荷の中心と負の電荷の中心が少しずれている分子がたくさんあります。

全電荷が0でも、少し離れたところには電場ができます。正と負の電荷のつくる電場が、ぴったりは打ち消し合わないからです。

正と負の電荷が近くに並んだものを、電気双極子と呼びます。電気双極子は、物質が電場の中でどうふるまうかを考える出発点になり、アンテナから電波が出るしくみも、双極子で説明されます。

この節では、双極子のポテンシャルと電場を、遠くの近似で求めます。

#recall(src: [第2巻第1節、第4巻第7・8節、第5巻第4節、第16巻第5節])[
  - 1次の近似（第2巻第1節）：$|x|$ が1よりずっと小さいとき、$(1 + x)^n approx 1 + n x$ です。
  - 多変数の1次の近似（第4巻第7・8節）：位置を小さなベクトル $bold(a)$ だけずらすと、関数の値は $f(bold(r) + bold(a)) approx f(bold(r)) + bold(a) dot nabla f(bold(r))$ です。
  - トルク（第5巻第4節）：点 $bold(r)$ にはたらく力 $bold(F)$ の、原点のまわりのトルクは $bold(N) = bold(r) times bold(F)$ です。
  - 球座標の勾配（第16巻第5節）：$f$ が方位角によらないときは、次の式です。$hat(bold(r))$ は中心から遠ざかる向き、$hat(bold(theta))$ は $theta$ が増える向きの単位ベクトルです。
    $ nabla f = (partial f) / (partial r) hat(bold(r)) + 1 / r (partial f) / (partial theta) hat(bold(theta)) $
]

#part[双極子のポテンシャル]

#step(1, [2つの電荷のポテンシャル])[
  $z$ 軸の上の点 $(0, 0, d \/ 2)$ に電荷 $q$（$q > 0$）、$(0, 0, -d \/ 2)$ に電荷 $-q$ を置きます。原点から距離 $r$、$z$ 軸からの角 $theta$ の点 P のポテンシャルは、ポテンシャルの重ね合わせから
  $ phi = q / (4 pi epsilon_0) (1 / r_+ - 1 / r_-) $
  です。$r_+$、$r_-$ は、2つの電荷から P までの距離で、余弦定理から
  $ r_(plus.minus)^2 = r^2 minus.plus r d cos theta + d^2 / 4 $
  です（図10.1）。
]

#zu("10.1", fig101, [$z$ 軸の上の電荷 $q$ と $-q$（あいだ $d$）と、点 P。双極子モーメント $bold(p)$（緑）は $-q$ から $q$ へ向かう。])

#step(2, [遠くの近似])[
  P が十分遠く、$r$ が $d$ よりずっと大きいとします。$r_+$ の式を $r^2$ でくくると
  $ 1 / r_+ = 1 / r (1 - d / r cos theta + d^2 / (4 r^2))^(-1\/2) $
  です。かっこの中の $-(d \/ r) cos theta + d^2 \/ (4 r^2)$ は1よりずっと小さいので、1次の近似（$n = -1 \/ 2$）が使えます。$d^2 \/ (4 r^2)$ は $d \/ r$ の2乗の程度でさらに小さいので落とすと
  $ 1 / r_+ approx 1 / r (1 + d / (2 r) cos theta), quad 1 / r_- approx 1 / r (1 - d / (2 r) cos theta) $
  です（$r_-$ は $d$ を $-d$ にしたもの）。引き算すると、$1 \/ r$ の項が打ち消し合って
  $ 1 / r_+ - 1 / r_- approx (d cos theta) / r^2 $
  が残ります。したがって
  $ phi approx (q d cos theta) / (4 pi epsilon_0 r^2) $
  です。
]

#definition(title: [定義　電気双極子と双極子モーメント])[
  大きさの等しい正と負の電荷 $plus.minus q$ が、小さな距離 $d$ だけ離れて並んだものを#strong[電気双極子]（electric dipole）と呼びます。

  $-q$ から $q$ へ向かう、大きさ $p = q d$ のベクトル $bold(p)$ を#strong[双極子モーメント]（dipole moment）と呼びます。単位は C·m です。ステップ2の結果は
  $ phi = (p cos theta) / (4 pi epsilon_0 r^2) = (bold(p) dot hat(bold(r))) / (4 pi epsilon_0 r^2) $
  と書けます。遠くでの近似の式ですが、これを双極子のポテンシャルと呼び、以下では等号で書きます。
]

#readeq[
  - #strong[意味]：双極子のポテンシャルは、距離の2乗に反比例して弱まります。点電荷（$1 \/ r$）より速く弱まるのは、遠くから見ると $q$ と $-q$ がほとんど同じ場所にあり、2つのポテンシャルがほとんど打ち消し合うからです。
  - #strong[符号]：$q$ の側（$theta < pi \/ 2$）では正、$-q$ の側（$theta > pi \/ 2$）では負です。
  - #strong[単位]：$"C" dot "m" \/ ("C"^2"/(N" dot "m"^2")" times "m"^2) = "N" dot "m/C" = "V"$ です。
  - #strong[確かめ]：真ん中の平面（$theta = pi \/ 2$）では、2つの電荷から等しい距離にあるので、近似なしで $phi = 0$ で、式とも合います。$z$ 軸の上（$theta = 0$）では、近似なしの値は $q \/ (4 pi epsilon_0) (1 \/ (r - d \/ 2) - 1 \/ (r + d \/ 2)) = q d \/ (4 pi epsilon_0 (r^2 - d^2 \/ 4))$ で、$r$ が $d$ よりずっと大きければ $p \/ (4 pi epsilon_0 r^2)$ になります。
]

#part[双極子の電場]

#step(3, [球座標の勾配で電場を求める])[
  ポテンシャルは方位角によらないので、球座標の勾配の式から
  $ E_r = -(partial phi) / (partial r) = (2 p cos theta) / (4 pi epsilon_0 r^3), quad E_theta = -1 / r (partial phi) / (partial theta) = (p sin theta) / (4 pi epsilon_0 r^3) $
  です。方位角の向きの成分は0です。電場の大きさは、距離の3乗に反比例します。

  $bold(p) = p bold(e)_z$ を、球座標の単位ベクトルで書きます。$bold(e)_z dot hat(bold(r)) = cos theta$、$bold(e)_z dot hat(bold(theta)) = -sin theta$（第16巻第5節）から $bold(e)_z = cos theta hat(bold(r)) - sin theta hat(bold(theta))$ なので
  $ 3 (bold(p) dot hat(bold(r))) hat(bold(r)) - bold(p) = 3 p cos theta hat(bold(r)) - (p cos theta hat(bold(r)) - p sin theta hat(bold(theta))) = 2 p cos theta hat(bold(r)) + p sin theta hat(bold(theta)) $
  です。電場は、座標によらない形で
  $ bold(E) = (3 (bold(p) dot hat(bold(r))) hat(bold(r)) - bold(p)) / (4 pi epsilon_0 r^3) $
  と書けます。
]

図10.2は、双極子の電場の流線と等ポテンシャル線です。流線は $q$ から出て $-q$ に入り、等ポテンシャル線はどこでも流線と直交しています。

真ん中の平面の上では、電場は $bold(p)$ と逆向き（$-q$ の側を向く）です。$z$ 軸の上の電場は、2つの電荷の外側では $bold(p)$ と同じ向き、あいだでは逆向きです。

#zu("10.2", fig102, [電気双極子の電場の流線（橙）と等ポテンシャル線（青の破線）。電荷を含む平面の中で描いた。等ポテンシャル線は流線と直交し、真ん中の平面（横の直線）の上ではポテンシャルが0になる。])

#example("read-22",title: [水分子の双極子がつくる電場])[
  水分子は、酸素の側がわずかに負、水素の側がわずかに正に帯電していて、双極子モーメントは約 $6.2 times 10^(-30)$~C·m です。

  分子から 1.0 nm（$1.0 times 10^(-9)$~m）離れた、双極子の軸の上の電場の大きさは、$theta = 0$ の $E_r$ で
  $ E = (2 p) / (4 pi epsilon_0 r^3) = (2 times 8.99 times 10^9 times 6.2 times 10^(-30)) / (1.0 times 10^(-9))^3 approx 1.1 times 10^8 "V/m" $
  です。分子の大きさに近い距離では、とても強い電場です。距離が10倍になると、電場は $1 \/ 1000$ になります。
]

#step(4, [たくさんの電荷の集まりでは])[
  原点の近くに、電荷 $q_1, dots, q_N$ が位置 $bold(r)_1, dots, bold(r)_N$ に集まっているとします。遠くの点 $bold(r)$ では、多変数の1次の近似で、$1 \/ abs(bold(r) - bold(r)_i)$ を $1 \/ r$ と $-bold(r)_i dot nabla (1 \/ r)$ の和で近似できます。

  $nabla (1 \/ r) = -bold(r) \/ r^3$ なので
  $ 1 / abs(bold(r) - bold(r)_i) approx 1 / r + (bold(r)_i dot bold(r)) / r^3 $
  です。これをポテンシャルの重ね合わせに入れると
  $ phi approx Q / (4 pi epsilon_0 r) + (bold(p) dot hat(bold(r))) / (4 pi epsilon_0 r^2), quad Q = sum_i q_i, quad bold(p) = sum_i q_i bold(r)_i $
  です。$bold(p)$ を、電荷の集まりの双極子モーメントと呼びます。$plus.minus q$ の場合は
  $ bold(p) = q d / 2 bold(e)_z + (-q)(-d / 2) bold(e)_z = q d bold(e)_z $
  で、定義と一致します。全電荷 $Q$ が0のときは、原点を $bold(a)$ だけずらしても
  $ sum_i q_i (bold(r)_i - bold(a)) = bold(p) - Q bold(a) = bold(p) $
  なので、$bold(p)$ は原点の選び方によりません。
]

#part[一様な電場の中の双極子]

#step(5, [力の合計、トルク、エネルギー])[
  一様な電場 $bold(E)$ の中に、双極子を置きます。電荷 $q$ の位置ベクトルを $bold(r)_+$、$-q$ の位置ベクトルを $bold(r)_-$ とすると（ステップ1の距離 $r_plus.minus$ とは別の量です。$bold(r)_+ - bold(r)_- = bold(d)$、$q bold(d) = bold(p)$）
  - #strong[力の合計]：$q bold(E) + (-q) bold(E) = bold(0)$ です。一様な電場の中では、双極子は全体として押されません。
  - #strong[トルク]：$bold(N) = bold(r)_+ times q bold(E) + bold(r)_- times (-q bold(E)) = q (bold(r)_+ - bold(r)_-) times bold(E) = bold(p) times bold(E)$ です。原点のとり方によりません。
  - #strong[エネルギー]：一様な電場のポテンシャルは、$-bold(E) dot bold(r)$ に定数を足したもの（$-nabla$ をとると $bold(E)$ に戻ります）なので、ポテンシャルエネルギーは
  $ U = q phi(bold(r)_+) - q phi(bold(r)_-) = -q bold(E) dot (bold(r)_+ - bold(r)_-) = -bold(p) dot bold(E) $
  です。
]

$bold(p)$ と $bold(E)$ のなす角を $alpha$ とすると、トルクの大きさ $N$ とエネルギー $U$ は次のとおりです。
$ N = p E sin alpha, quad U = -p E cos alpha $

$bold(p)$ が $bold(E)$ と同じ向き（$alpha = 0$）のとき、エネルギーがいちばん低くなります。トルクは、$bold(p)$ を $bold(E)$ の向きにそろえるようにはたらきます。

#misread[
  「全電荷が0なら、遠くの電場は0」は誤りです。双極子は全電荷が0ですが、電場は距離の3乗に反比例して弱まりながら、どこまでも0ではありません。

  全電荷が0になると、遠くのポテンシャルの $1 \/ r$ の項が消え、次の $1 \/ r^2$ の項（双極子の項）がいちばん大きくなるのです。

  双極子モーメントも0なら、さらに速く弱まります（確認問題10.1）。
]

#stuck[
  #qa(
    [ステップ2で、$d^2 \/ (4 r^2)$ を落としてよいのはなぜですか。],
    [求めたいのは、$d \/ r$ の1次の項までです。$d^2 \/ (4 r^2)$ は $d \/ r$ の2乗の程度なので、1次の項にくらべて $d \/ r$ 倍小さく、遠くでは無視できます。1次の近似 $(1 + x)^(-1\/2) approx 1 - x \/ 2$ の $x^2$ の項も、同じ程度なので落としています。],
  )
]

#summary[双極子のポテンシャルは $bold(p) dot hat(bold(r)) \/ (4 pi epsilon_0 r^2)$ で、電場は距離の3乗に反比例します。\ 一様な電場の中では、力の合計は0で、トルクは $bold(p) times bold(E)$、エネルギーは $-bold(p) dot bold(E)$ です。]

#exercise("E10-0", [同じトルクで違うエネルギー],kind:[例題])[
一様な電場の大きさを $E>0$ とします。大きさ $p>0$ の双極子モーメントと電場の角が $30 degree$ のときと $150 degree$ のときで、トルクの大きさを比べてください。

前者から後者までゆっくり回すときに外からする仕事も求めてください。摩擦はありません。
]

#part[確認問題]

#exercise("s10.1", [10.1])[
  原点に電荷 $-2 q$、点 $(0, 0, d)$ と $(0, 0, -d)$ に電荷 $q$ を1つずつ置きます（$q>0,d>0$）。無限遠でポテンシャルを0とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　全電荷と双極子モーメントを求めなさい。],
    [(2)　$z$ 軸の上の点 $z$（$z > d$）のポテンシャルを、近似なしで求めなさい。$z$ が $d$ よりずっと大きいとき、$z$ の何乗に反比例しますか。],
  )
]

#exercise("s10.2", [10.2])[
  点 $(0, 0, plus.minus d \/ 2)$ に電荷 $plus.minus q$ がある双極子の電場を考えます。上側が正で、$q>0,d>0,p=q d$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$z$ 軸の上の点 $z$（$z > d \/ 2$）の電場を近似なしで求め、$z$ が $d$ よりずっと大きいとき $2 p \/ (4 pi epsilon_0 z^3)$ になることを確かめなさい。],
    [(2)　$z = 5 d$ では、近似の値は、近似なしの値を基準にして#box[#set text(cjk-latin-spacing: none);何%] ずれますか。],
    [(3)　真ん中の平面（$z = 0$）の上で、原点から距離 $r$ の点の電場を近似なしで求め、$r$ が $d$ よりずっと大きいとき、双極子の近似式 $bold(E)=-p bold(e)_z\/(4pi epsilon_0 r^3)$と向きも大きさも一致することを確かめなさい。],
  )
]

#exercise("s10.3", [10.3])[
  双極子モーメント $6.2 times 10^(-30)$~C·m の分子を、大きさ $1.0 times 10^6$~V/m の一様な電場の中に置きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　分子にはたらくトルクの大きさの、いちばん大きい値を求めなさい。],
    [(2)　$bold(p)$ が $bold(E)$ と同じ向きの状態から、逆向きの状態まで、ゆっくり回すのに要る仕事を求めなさい。電子ボルトでも答えなさい。$1 "eV"=1.60 times 10^(-19) "J"$ とします。],
  )
]

#deepdive[
  ステップ4の近似をもう1段進めると、双極子の次の項（4重極）が現れ、遠くのポテンシャルを電荷の分布の「形」で整理できます（第18巻第7節「多重極展開」）。

  物質の分子が電場の中で双極子になるようすは、第22巻第1節「分極」で扱います。双極子モーメントが時間とともに振動すると、電磁波が出ます（第28巻第3節「双極子放射の場」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([双極子のポテンシャルを遠くの近似で導き、双極子モーメントで表せる], [ステップ1・2、定義、式を読む、図10.1、確認問題10.2]),
  ([双極子の電場の成分を求め、$1 \/ r^3$ で弱まることを説明できる], [ステップ3、図10.2、#study-ref("read-22")[解説例「水分子の双極子がつくる電場」]、確認問題10.2]),
  ([電荷の集まりの双極子モーメントを求め、全電荷が0なら原点によらないことを説明できる], [ステップ4、よくある誤解、確認問題10.1]),
  ([一様な電場の中の双極子の力・トルク・エネルギーを求められる], [ステップ5、確認問題10.3]),
)

#nextsec([第18巻　静電場Ⅱ])[
  この巻では、電荷の配置がわかっているときの電場とポテンシャルを調べ、ポアソン方程式と解の一意性にたどりつきました。

  第18巻では、電荷が自由に動く導体を入れ、境界の条件のもとでポテンシャルを探す問題を解きます。

  電場のもつエネルギーや、ステップ4の展開の続き（多重極展開）も扱います。
]
]
