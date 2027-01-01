#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1(a)：磁気双極子（m は上向き）の流線。軸を含む平面で r = C sin²θ（x = r sin θ、z = r cos θ）。
// 中心の小さな円電流：右で紙面の表から裏（⊗）、左で裏から表（⊙）。真ん中の平面では、磁場は下向き。
#let fig101a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((0, -1.05), (0, 1.1), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  for C in (0.55, 0.95, 1.45, 2.05) {
    // 点の双極子の流線は中心を通る（小さな円電流では、その内側を通る）
    let t0 = 0.02
    for sgn in (1, -1) {
      curve(t => (sgn * C * calc.pow(calc.sin(t), 3), C * calc.pow(calc.sin(t), 2) * calc.cos(t)), t0, calc.pi - t0, n: 80, stroke: (paint: c.green, thickness: 0.6pt))
      arr((sgn * C, 0.05), (sgn * C, -0.05), color: c.green, w: 0.6pt, s: 0.5)
    }
  }
  for (x, sg) in ((-0.13, 1), (0.13, -1)) {
    circle((x, 0), radius: 0.06, fill: white, stroke: (paint: c.orange, thickness: 0.7pt))
    if sg > 0 { circle((x, 0), radius: 0.018, fill: c.orange, stroke: none) } else {
      line((x - 0.04, -0.04), (x + 0.04, 0.04), stroke: (paint: c.orange, thickness: 0.7pt))
      line((x - 0.04, 0.04), (x + 0.04, -0.04), stroke: (paint: c.orange, thickness: 0.7pt))
    }
  }
  arr((0, 0.08), (0, 0.5), color: c.red, w: 1.0pt)
  content((0.06, 0.56), anchor: "south-west", lab(size: 8pt, fill: c.red)[$bold(m)$])
})
// 図10.1(b)：一様な磁場（上向き）の中の磁気双極子。m は B から角 α だけ傾き、トルク m × B は m を B の向きへ回す。
#let fig101b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // B の矢印は、青の回転の矢印（半径 0.95）より下で止め、x = ±0.35 の線は m の文字と青の矢印を避ける
  for x in (-1.05, -0.35, 0.35, 1.05) {
    arr((x, -0.9), (x, 0.75), color: c.sub, w: 0.5pt)
  }
  content((1.1, 0.7), anchor: "west", lab(size: 8pt, fill: c.sub)[$bold(B)$])
  let al = 50deg
  let mv = (0.75 * calc.sin(al), 0.75 * calc.cos(al))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  arr((0, 0), mv, color: c.red, w: 1.2pt)
  content((mv.at(0) + 0.05, mv.at(1)), anchor: "west", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.red)[$bold(m)$]))
  line((0, 0), (0, 0.72), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  arc((0, 0), start: 90deg - al, stop: 90deg, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.15, 0.5), anchor: "south", box(fill: white, inset: 0.5pt, lab(size: 8pt)[$alpha$]))
  arc((0, 0), start: 90deg - al + 5deg, stop: 90deg - al + 32deg, radius: 0.95, anchor: "origin", stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
})

#opener(no: 10, title: [磁気双極子], subtitle: [小さな円電流は、遠くから見ると「磁石」になる])

#goals(time: [80〜100分],
  [小さな円電流の遠くのベクトルポテンシャルを近似で求め、#strong[磁気モーメント] $bold(m) = I S hat(bold(n))$ を使って、磁場が電気双極子と同じ形になることを導ける],
  [一様な磁場の中の磁気双極子のトルク $bold(m) times bold(B)$ とエネルギー $-bold(m) dot bold(B)$、場所によって違う磁場の中で受ける力を説明できる],
  [円運動する電荷の磁気モーメントが角運動量に比例すること（$bold(m) = (q \/ 2 M) bold(L)$）を導ける],
)

#prereq[第3・5・6・7・9節（コイルのトルク、円電流の遠くの磁場、軸の近くの磁場、外積の回転の公式、ベクトルポテンシャル）、第17巻第10節（電気双極子）、第16巻第3節（グリーンの定理）、第5巻第4節（角運動量）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

方位磁針や棒磁石は、磁場の中で向きをそろえ、ほかの磁石を引きつけたり押し返したりします。第3節では、磁場の中のコイルが、法線を磁場の向きへ回そうとするトルクを受けることを見ました。

第5節では、円電流の遠くの軸の上の磁場が、電気双極子の電場と同じ形になることを見ました。この節では、小さな円電流を遠くから見たときのベクトルポテンシャルと磁場を、軸の上だけでなく、どの向きでも求めます。

小さな円電流は、電気双極子と同じ形の場をつくり、同じ形のトルクとエネルギーをもつ「磁気双極子」です。

原子や電子がもつ磁気モーメントは、磁石の性質のもとになります。

#recall(src: [第3・9節、第17巻第10節、第16巻第3節、第5巻第4節])[
  - ベクトルポテンシャル（第9節）：細い導線の電流 $I$ では、$bold(J) dif V' = I dif bold(l)'$ なので
    $ bold(A)(bold(r)) = (mu_0 I) / (4 pi) integral.cont (dif bold(l)') / abs(bold(r) - bold(r)') $
    です。
  - 遠くの近似（第17巻第10節）：$bold(r)'$ が $bold(r)$ よりずっと小さいとき
    $ 1 / abs(bold(r) - bold(r)') approx 1 / r + (bold(r) dot bold(r)') / r^3 $
    です。
  - 電気双極子（第17巻第10節）：電場は $bold(E) = (1 \/ 4 pi epsilon_0)(3 (bold(p) dot hat(bold(r))) hat(bold(r)) - bold(p)) \/ r^3$ です。一様な電場の中では、トルクは $bold(p) times bold(E)$、エネルギーは $-bold(p) dot bold(E)$ でした。
  - グリーンの定理（第16巻第3節）：平面の閉じた曲線 $C$ を反時計回りにたどると、$integral.cont_C x dif y = -integral.cont_C y dif x = $（$C$ が囲む面積）です。
  - コイルのトルク（第3節）：面積 $S$ の長方形のコイルの電流 $I$ には、一様な磁場の中で $bold(N) = (I S hat(bold(n))) times bold(B)$ のトルクがはたらきます。
  - 角運動量（第5巻第4節）：質量 $M$ の粒子の、原点のまわりの角運動量は $bold(L) = bold(r) times M bold(v)$ です。
]

#part[遠くから見た小さな円電流]

#step(1, [ベクトルポテンシャルを近似する])[
  原点の近くの $x y$ 平面に、面積 $S$ の平らな閉じた導線を置き、$z$ 軸の正の側から見て反時計回りに電流 $I$ を流します。

  導線の大きさより十分遠い点 $bold(r)$ のベクトルポテンシャルを、遠くの近似で書くと
  $ bold(A) approx (mu_0 I) / (4 pi) (1 / r integral.cont dif bold(l)' + 1 / r^3 integral.cont thin (bold(r) dot bold(r)') dif bold(l)') $
  です。1つめの積分は、閉じた道の変位の和なので $bold(0)$ です。2つめを成分で計算します。導線の上の点は $bold(r)' = (x', y', 0)$、$dif bold(l)' = (dif x', dif y', 0)$ で、$bold(r) dot bold(r)' = x x' + y y'$ です。$x$ 成分は
  $ integral.cont thin (x x' + y y') dif x' = x integral.cont x' dif x' + y integral.cont y' dif x' = 0 + y (-S) = -S y $
  です。$integral.cont x' dif x'$ は $x'^2 \/ 2$ の変化を1周たどった和なので0で、$integral.cont y' dif x' = -S$ はグリーンの定理です。同じように $y$ 成分は $x integral.cont x' dif y' + y integral.cont y' dif y' = S x$ です。まとめると
  $ integral.cont thin (bold(r) dot bold(r)') dif bold(l)' = S (-y, x, 0) = S bold(e)_z times bold(r) $
  なので
  $ bold(A) approx mu_0 / (4 pi) (I S bold(e)_z times bold(r)) / r^3 $
  です。
]

#definition(title: [定義　磁気モーメント])[
  面積 $S$ の平らな閉じた導線を流れる電流 $I$ について、大きさ $I S$ で、面の法線のうち電流の回る向きと右手の関係にある向き $hat(bold(n))$ を向くベクトル
  $ bold(m) = I S hat(bold(n)) $
  を、この電流の#strong[磁気モーメント]（magnetic moment）と呼びます。

  単位は A·m² です。磁気モーメントで場を表すとき、小さな円電流を#strong[磁気双極子]（magnetic dipole）と呼びます。
]

ステップ1の結果は、$bold(m) = I S bold(e)_z$ を使って
$ bold(A) approx mu_0 / (4 pi) (bold(m) times hat(bold(r))) / r^2 $
と書けます。電気双極子のポテンシャル $(1 \/ 4 pi epsilon_0)(bold(p) dot hat(bold(r))) \/ r^2$ と、内積が外積に置きかわった形です。

#step(2, [磁場を求める])[
  $bold(A) = (mu_0 \/ 4 pi) bold(m) times bold(G)_0$（$bold(G)_0 = bold(r) \/ r^3$）の回転を求めます。第7節ステップ2の公式 $op("rot") (bold(F) times bold(G)) = (bold(G) dot nabla) bold(F) - bold(G) op("div") bold(F)$（この $bold(G)$ は第6節の場ではなく、定数のベクトル）で、$bold(F)$ を $bold(G)_0$ に、$bold(G)$ を $bold(m)$ に置きかえ、外積の順番を入れかえた符号をつけると
  $ op("rot") (bold(m) times bold(G)_0) = -op("rot") (bold(G)_0 times bold(m)) = bold(m) op("div") bold(G)_0 - (bold(m) dot nabla) bold(G)_0 $
  です。原点の外では $op("div") bold(G)_0 = 0$（逆2乗の場）です。2つめの項は、$(bold(m) dot nabla) bold(r) = bold(m)$ と $(bold(m) dot nabla) r^(-3) = bold(m) dot (-3 bold(r) \/ r^5)$ を使うと
  $ (bold(m) dot nabla) bold(r) / r^3 = bold(m) / r^3 - (3 (bold(m) dot bold(r)) bold(r)) / r^5 $
  です。したがって
  $ bold(B) = op("rot") bold(A) = mu_0 / (4 pi) (3 (bold(m) dot hat(bold(r))) hat(bold(r)) - bold(m)) / r^3 $
  です。
]

#theorem(title: [定理　磁気双極子の磁場])[
  磁気モーメント $bold(m)$ の小さな円電流は、その大きさより十分遠い点に
  $ bold(B) = mu_0 / (4 pi) (3 (bold(m) dot hat(bold(r))) hat(bold(r)) - bold(m)) / r^3 $
  の磁場をつくります。電気双極子の電場の $1 \/ epsilon_0$ を $mu_0$ に、$bold(p)$ を $bold(m)$ に置きかえた形です。
]

#readeq[
  - #strong[確かめ]：軸の上（$hat(bold(r)) = hat(bold(m))$）では $(mu_0 \/ 4 pi) 2 bold(m) \/ r^3$ で、第5節で求めた円電流の遠くの磁場 $mu_0 I R^2 \/ (2 abs(z)^3)$（$m = I pi R^2$）と一致します。
  - #strong[真ん中の平面]：$bold(m) dot hat(bold(r)) = 0$ なので $bold(B) = -(mu_0 \/ 4 pi) bold(m) \/ r^3$ で、$bold(m)$ と逆向き、軸の上の半分の大きさです。
  - #strong[単位]：$"N/A"^2 times "A" dot "m"^2\/"m"^3 = "N/(A" dot "m)" = "T"$ です。
  - #strong[一般の電流]：平らでない電流や、体積に広がった電流でも、遠くの場は同じ形になり、$bold(m) = (1 \/ 2) integral bold(r)' times bold(J)(bold(r)') dif V'$ で表せます（ここでは導きません）。平らな導線では、$(1 \/ 2) bold(r)' times dif bold(l)'$ が、原点と $dif bold(l)'$ がつくる細い三角形の面積ベクトルなので、足し合わせると $S hat(bold(n))$ になり、定義と一致します。
]

#zu("10.1", {
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
    fig101a, fig101b,
    [(a) 磁気双極子の流線], [(b) 一様な磁場の中の磁気双極子],
  )
}, [(a) 上向きの $bold(m)$ をもつ小さな円電流（中心の印）の磁場の流線。軸を含む平面での形は $r = C sin^2 theta$（$C$ は流線ごとの定数）で、真ん中の平面では下向き。流線は円電流の内側を通って閉じる。(b) $bold(m)$ が $bold(B)$ と角 $alpha$ をなすと、トルク $bold(m) times bold(B)$ が $bold(m)$ を $bold(B)$ の向きへ回そうとする（青の矢印）。])

#part[磁場の中の磁気双極子]

#step(3, [トルクとエネルギー])[
  第3節で、一様な磁場の中の閉じた導線にはたらく力の合計は0で、長方形のコイルのトルクは $(I S hat(bold(n))) times bold(B)$ でした。磁気モーメントで書くと
  $ bold(N) = bold(m) times bold(B) $
  で、電気双極子の $bold(p) times bold(E)$ と同じ形です。$bold(m)$ と $bold(B)$ のなす角を $alpha$ とすると、大きさは $m B sin alpha$ で、$alpha$ を小さくする向きにはたらきます（図10.1(b)）。

  $alpha$ が $dif alpha$ だけ増えるとき、トルクがする仕事は $-m B sin alpha dif alpha$ です。仕事の分だけ減る量を $U$ とすると、$dif U = m B sin alpha dif alpha$ で、積分して定数を0にとると
  $ U = -m B cos alpha = -bold(m) dot bold(B) $
  です。$bold(m)$ が $bold(B)$ と同じ向きのとき、$U$ がいちばん低くなります。方位磁針の針が磁場の向きを指すのは、このためです。

  第3節では長方形のコイルでしたが、どんな形でも同じです。囲む面を小さな長方形に分けて、どれにも同じ向きに $I$ を流すと、となりどうしが共有する辺の電流は打ち消し合い、縁の電流だけが残ります（第16巻第3節と同じ考え）。

  小さな長方形のトルク $(I Delta S hat(bold(n))) times bold(B)$ を足すと、$(I S hat(bold(n))) times bold(B)$ です。
]

#step(4, [場所によって違う磁場の中で受ける力])[
  一様でない磁場の中では、力の合計が0にならないことがあります。$z$ 軸のまわりに対称な磁場の中に、半径 $a$ の小さな円電流を、$z$ 軸を軸として置きます（$bold(m) = I pi a^2 bold(e)_z$）。

  第6節の#study-ref("read-11")[解説例「円電流の軸の近くの磁場」]から、軸の近くでは、軸から遠ざかる向きの成分が $B_s = -(a \/ 2) upright(d) B_z \/ upright(d) z$ です。導線の小さな部分 $dif bold(l) = a dif phi bold(e)_phi$ にはたらく力は
  $ I dif bold(l) times bold(B) = I a dif phi (B_s bold(e)_phi times bold(e)_s + B_z bold(e)_phi times bold(e)_z) = I a dif phi (-B_s bold(e)_z + B_z bold(e)_s) $
  です。$bold(e)_s$ の向きの力は、円の反対側どうしで打ち消し合います。$z$ の向きの力は、どこでも同じなので
  $ F_z = -I a B_s times 2 pi approx I pi a^2 (dif B_z) / (dif z) = m (dif B_z) / (dif z) $
  です。$bold(m)$ が磁場と同じ向きなら、磁場が強くなる向きへ引かれます。これは、$U = -m B_z$ を位置についてのポテンシャルエネルギーとみたときの力 $-upright(d) U \/ upright(d) z$ と同じです。

  一般の位置と向きでも、向きを保って動かすときの力は、$U = -bold(m) dot bold(B)$ が低くなる向きにはたらきます（深追い注意）。
]

#example("read-17",title: [地球の磁場])[
  地球の磁場は、遠くから見ると、地球の中心に置いた磁気双極子の磁場に近く、その磁気モーメントは約 $8.0 times 10^22$~A·m² です。

  向きはほぼ南向きで、北極の近くにあるのは、磁石の S 極にあたるものです（方位磁針の N 極が北を指すのは、そのためです）。

  地球の半径を $6.4 times 10^6$~m とすると、赤道の地表（真ん中の平面）の磁場は
  $ B = mu_0 / (4 pi) m / r^3 = 1.0 times 10^(-7) times (8.0 times 10^22) / (6.4 times 10^6)^3 approx 3.1 times 10^(-5) "T" $
  で、極の地表ではその2倍の $6.1 times 10^(-5)$~T です。実際の地磁気も、赤道付近で $3 times 10^(-5)$~T ほど、極付近で $6 times 10^(-5)$~T ほどです。
]

#part[磁気モーメントと角運動量]

#step(5, [円運動する電荷])[
  電荷 $q$、質量 $M$ の粒子が、半径 $r$ の円の上を速さ $v$ で回っているとします。1周の時間は $2 pi r \/ v$ なので、円の上のある点を単位時間に通る電荷、つまり電流は $I = q v \/ (2 pi r)$ です。磁気モーメントの大きさは
  $ m = I pi r^2 = (q v r) / 2 $
  です。角運動量の大きさは $L = M v r$ で、$q > 0$ なら向きも同じ（回る向きと右手の関係）なので
  $ bold(m) = q / (2 M) bold(L) $
  です。電子（$q = -e$）では、$bold(m)$ は $bold(L)$ と逆向きです。
]

#misread[
  「磁気双極子の磁場は、電気双極子の電場とどこまでも同じ」は誤りです。遠くでは同じ形ですが、双極子のすぐ近くは違います。

  円電流の内側では、磁場は $bold(m)$ と同じ向きで、流線は円電流の内側を通り抜けて閉じます（図10.1(a)）。

  電気双極子の2つの電荷のあいだでは、電場は $+q$ から $-q$ へ、$bold(p)$ と逆向きで、流線は電荷で始まり電荷で終わります。
]

#stuck[
  #qa(
    [ステップ3のエネルギー $U = -bold(m) dot bold(B)$ は、円電流のもつエネルギーそのものですか。],
    [ここでの $U$ は、電流を一定に保ったまま向きを変えるときに、磁場のトルクがする仕事から決めた、向き（とステップ4の位置）についてのポテンシャルエネルギーです。トルクや力を求めるには、これで十分です。電池まで含めたエネルギーの収支は、深追い注意に書きました。],
  )
]

#summary[小さな円電流は、遠くでは $bold(m) = I S hat(bold(n))$ の磁気双極子の磁場をつくります。\ 磁場の中ではトルク $bold(m) times bold(B)$、エネルギー $-bold(m) dot bold(B)$、回る電荷では $bold(m) = (q \/ 2 M) bold(L)$ です。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  半径 $R$ の球面に、電荷 $Q>0$ が一様に広がっていて、原点を中心に、球が角速度 $omega bold(e)_z$ で回っています（$omega>0$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　球面を、$z$ 軸に垂直な細い輪（$z$ 軸からの角が $theta$ から $theta + dif theta$ の部分）に分け、輪の電流と面積から、球全体の磁気モーメントを求めなさい。],
    [(2)　球面の質量を $M$（一様）とすると、慣性モーメントは $(2 \/ 3) M R^2$ です。$bold(m) = (Q \/ 2 M) bold(L)$ が成り立つことを確かめなさい。],
  )
]

#exercise("s10.2", [10.2])[
  大きさ $m_1$、$m_2$ の2つの磁気双極子が、距離 $d$ だけ離れています（$d$ は双極子の大きさより十分大きい）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2つの $bold(m)$ が、どちらも2つを結ぶ直線の向き（同じ向き）のとき、双極子2のエネルギー $-bold(m)_2 dot bold(B)_1$ を求め、引き合うか反発するかを答えなさい。],
    [(2)　2つの $bold(m)$ が、どちらも2つを結ぶ直線に垂直で、同じ向きのときはどうですか。],
  )
]

#exercise("s10.3", [10.3])[
  水素原子の電子を、半径 $5.3 times 10^(-11)$~m の円の上を速さ $2.2 times 10^6$~m/s で回る粒子とみる古い模型で考えます（実際の原子は量子力学で扱います）。

  電子の電荷を $-1.6 times 10^(-19)$~C、質量を $9.1 times 10^(-31)$~kg とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　磁気モーメントの大きさを求めなさい。],
    [(2)　角運動量の大きさを求め、磁気モーメントの大きさを角運動量の大きさで割ると、電荷の大きさを質量の2倍で割った値になることを確かめなさい。],
  )
]

#deepdive[
  一様でない磁場の中の小さな円電流にはたらく力は、一般には $bold(F) = nabla (bold(m) dot bold(B))$（$bold(m)$ を一定として微分）です。円電流の中心のまわりで $bold(B)$ を1次の近似で表し、ステップ1と同じくグリーンの定理を使うと導けます。

  ステップ3・4の $U$ は、円電流のもつエネルギーそのものではありません。導線を動かすと磁束が変わって起電力が生じ（第20巻第2節「ファラデーの法則」）、電流を一定に保つ電池がエネルギーを出し入れします。

  電子は、軌道の運動とは別に、自分自身の角運動量（スピン）と磁気モーメントをもちます。その比は、ステップ5の $q \/ (2 M)$ のほぼ2倍です。

  電荷と質量が同じように広がって回る物体では、比は $q \/ (2 M)$ になる（確認問題10.1）ので、この2倍は、そのような回転では説明できません。

  スピンは量子力学で扱います（第42巻第1節「スピン」。2倍になる理由は第50巻第5節「電磁場との結合」）。

  鉄の磁石の性質は、主にこの電子の磁気モーメントがそろうことから生まれます（第54巻第2節「強磁性」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([小さな円電流の遠くの $bold(A)$ と $bold(B)$ を、磁気モーメントで表せる], [ステップ1・2、定義、定理、式を読む、図10.1(a)、よくある誤解、確認問題10.1]),
  ([磁場の中の磁気双極子のトルク、エネルギー、力を説明できる], [ステップ3・4、図10.1(b)、#study-ref("read-17")[解説例「地球の磁場」]、手が止まりやすいところ、確認問題10.2]),
  ([磁気モーメントと角運動量の関係を導ける], [ステップ5、確認問題10.1(2)・10.3]),
)

#nextsec([第20巻　電磁誘導])[
  この巻では、定常電流がつくる磁場を、ビオ-サバールの法則で求め、静電場と同じ2つの問いで調べました。

  磁場には湧き出しがなく（$op("div") bold(B) = 0$）、渦の源は電流です（$op("rot") bold(B) = mu_0 bold(J)$）。第20巻では、磁場が時間とともに変わると、静電場では0だった電場の渦が生まれること（ファラデーの法則）を学び、インダクタンスと磁場のエネルギーへ進みます。
]
]
