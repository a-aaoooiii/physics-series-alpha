#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：場の変分。時空（x, ct）の領域の中だけでuを η だけずらし、領域の境界では η = 0とする。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((0, 0), (5.4, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub))
  line((0, 0), (0, 3.3), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub))
  content((5.5, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0, 3.4), anchor: "south", lab(size: 8pt)[$c t$])
  rect((0.8, 0.5), (4.6, 2.7), stroke: 1.0pt + c.blue, fill: c.blue-l)
  for (r, op) in ((0.95, 20%), (0.65, 45%), (0.35, 75%)) {
    circle((2.7, 1.6), radius: (r * 1.5, r), fill: c.orange.transparentize(100% - op * 0.6), stroke: 0.5pt + c.orange)
  }
  content((2.7, 1.6), lab(size: 8pt, fill: c.ink)[$eta != 0$])
  content((4.7, 2.85), anchor: "south-west", lab(size: 8pt, fill: c.blue)[境界で$eta = 0$])
  line((0.8, 0.5), (0.8, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((4.6, 0.5), (4.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.8, -0.1), anchor: "north", lab(size: 8pt)[$a$])
  content((4.6, -0.1), anchor: "north", lab(size: 8pt)[$b$])
  line((0.8, 0.5), (0, 0.5), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0.8, 2.7), (0, 2.7), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((-0.1, 0.5), anchor: "east", lab(size: 8pt)[$c t_1$])
  content((-0.1, 2.7), anchor: "east", lab(size: 8pt)[$c t_2$])
})

#opener(no: 8, title: [場のラグランジアン密度], subtitle: [弦を例に、場の運動を作用の原理で書く])

#goals(time: [80〜100分],
  [弦の運動を#strong[ラグランジアン密度]で書き、#strong[場のオイラー-ラグランジュ方程式]を導いて、弦の運動方程式を出せる],
  [ラグランジアン密度に項を足したとき、運動方程式とエネルギー密度がどう変わるかを求められる],
  [時間と空間の平行移動から#strong[エネルギー運動量テンソル]を作り、その成分が波のエネルギー密度とエネルギーの流れであることを確かめられる],
)

#prereq[第1・2節（4元勾配、連続の式、ダランベール演算子）、第11巻第2・7・9節（弦の運動方程式、波のエネルギー、群速度）、第12巻第3・5節（オイラー-ラグランジュ方程式、最小作用の原理）、第13巻第2・3節（ネーターの定理、エネルギー関数）、第4巻第6節（偏微分の順序交換）]

#part[なぜこれが必要？]

粒子が1つなら、各時刻で3つの座標を指定すれば位置が決まります。

弦の形を指定するには、弦に沿う位置$x$ごとに変位$u(x,t)$が必要です。各点に値を割り当てる量を#emph[場]と呼びます。

弦を短い区間に分け、各区間の運動エネルギーとポテンシャルエネルギーの差を足し合わせます。区間を限りなく細かくすると、この和は空間積分になります。

弦の変位を少し変えて運動方程式を導きます。第9節では同じ手順で電磁場を扱います。

#recall(src: [第1・2節、第11巻第2・7・9節、第12巻第3・5節、第13巻第2・3節、第4巻第6節])[
  - 弦の運動方程式（第11巻第2節）：張力$S$、線密度$rho$の弦の横のずれ$u(x, t)$は、$rho partial^2 u \/ partial t^2 = S partial^2 u \/ partial x^2$を満たします。波の速さは$v = sqrt(S \/ rho)$です。
  - 波のエネルギー（第11巻第7節）：長さ1あたりのエネルギー$e$と、点$x$を右へ通るエネルギーの流れ$P$は
    $ e = 1 / 2 rho ((partial u) / (partial t))^2 + 1 / 2 S ((partial u) / (partial x))^2, quad P = -S (partial u) / (partial x) (partial u) / (partial t) $
    で、$partial e \/ partial t + partial P \/ partial x = 0$が成り立ちます。
  - 群速度（第11巻第9節）：角振動数$omega$と波数$k$の関係（分散関係）があるとき、波の集まりは$upright(d) omega \/ upright(d) k$の速さで進みます。
  - オイラー-ラグランジュ方程式（第12巻第3節）：$integral_a^b f(y, y', x) dif x$が停留する条件は$(upright(d) \/ upright(d) x)(partial f \/ partial y') - partial f \/ partial y = 0$です。$y$を$y + epsilon eta$（両端で$eta = 0$）にずらし、部分積分で$eta'$を$eta$に直して導きました。
  - 最小作用の原理とネーターの定理（第12巻第5節、第13巻第2・3節）：実際の運動は作用$integral L dif t$を停留させます。ずらしてもラグランジアンが変わらない変換（対称性）には、保存する量が1つずつ対応し、時刻をずらしても変わらないときは、エネルギー関数$h = sum_j dot(q)_j partial L \/ partial dot(q)_j - L$が保存します。
  - 4元勾配と連続の式（第1節）：$x^0 = c t$として$partial_mu = ((1 \/ c) partial \/ partial t, nabla)$です（第2節のダランベール演算子は$square = partial_mu partial^mu$）。$partial_mu J^mu = 0$は、電荷が「その場で」保存すること（増えるのは流れこむときだけ）を表します。
  - 偏微分の順序交換（第4巻第6節）：なめらかな$u$では$partial_x partial_t u = partial_t partial_x u$です。
]

#part[弦のラグランジアン密度]

#step(1, [ラグランジアンを積分で書く])[
  弦の運動エネルギーとポテンシャルエネルギーは、第11巻の$e$の2つの項を積分したものです。そこで、ラグランジアンを
  $ L = integral (1 / 2 rho ((partial u) / (partial t))^2 - 1 / 2 S ((partial u) / (partial x))^2) dif x $
  とします。積分の中身を$cal(L)$と書くと、作用は
  $ integral L dif t = integral.double cal(L) dif x dif t, quad cal(L) = 1 / 2 rho ((partial u) / (partial t))^2 - 1 / 2 S ((partial u) / (partial x))^2 $
  で、$x$と$t$の両方についての積分になります。
]

#step(2, [場をずらして停留の条件を求める])[
  時刻$t_1$から$t_2$、場所$a$から$b$の範囲（図8.1）で、$u$を$u + epsilon eta(x, t)$にずらします。範囲の境界では$eta = 0$とします。

  $cal(L)$は$u_t = partial u \/ partial t$と$u_x = partial u \/ partial x$（この節では、添字で微分を表します）を通して変わるので、$epsilon$の1次で
  $ delta integral.double cal(L) dif x dif t = epsilon integral.double thin ((partial cal(L)) / (partial u_t) (partial eta) / (partial t) + (partial cal(L)) / (partial u_x) (partial eta) / (partial x)) dif x dif t $
  です。第1項を$t$で、第2項を$x$で部分積分します。境界で$eta=0$としたので、境界項は消えます。残るのは
  $ delta integral.double cal(L) dif x dif t = -epsilon integral.double thin ((partial) / (partial t) (partial cal(L)) / (partial u_t) + (partial) / (partial x) (partial cal(L)) / (partial u_x)) eta dif x dif t $
  です。領域の内部で$eta$を自由に選べるので、括弧の中は各点で0です。$cal(L)$が$u$にも直接依存するときは、部分積分の前に$frac(partial cal(L),partial u)eta$を加えます。
]

#zu("8.1", fig81, [場の変分。時刻$t_1$から$t_2$、場所$a$から$b$の範囲（青）の中だけで、$u$を$epsilon eta$だけずらす（橙）。範囲の境界では$eta = 0$なので、部分積分で出る境界の項が消える。])

#definition(title: [定義　ラグランジアン密度と場のオイラー-ラグランジュ方程式])[
  場$u$の作用を、時間と空間の積分$integral.double cal(L) dif x dif t$で書くときの$cal(L)(u, u_t, u_x)$を、#strong[ラグランジアン密度]（Lagrangian density）と呼びます。作用が停留する条件
  $ (partial) / (partial t) (partial cal(L)) / (partial u_t) + (partial) / (partial x) (partial cal(L)) / (partial u_x) - (partial cal(L)) / (partial u) = 0 $
  を、#strong[場のオイラー-ラグランジュ方程式]と呼びます。$x^0 = c t$と4元勾配で書くと、$partial_mu (partial cal(L) \/ partial (partial_mu u)) - partial cal(L) \/ partial u = 0$です（3次元の場では$mu$を0〜3で足します）。
]

#readeq[
  - #strong[弦では]：微分は
    $ (partial cal(L)) / (partial u_t) = rho u_t, quad (partial cal(L)) / (partial u_x) = -S u_x, quad (partial cal(L)) / (partial u) = 0 $
    です。最初の式を$t$で、次の式を$x$で微分して足すと
    $ rho u_(t t) - S u_(x x)=0 $
    となります。これは弦の運動方程式です。変位の曲率が大きいところほど、張力による加速度も大きくなります。
  - #strong[粒子との対応]：粒子の座標$q_j$の番号$j$が、場では場所$x$になります。$partial L \/ partial dot(q)_j$にあたる$partial cal(L) \/ partial u_t$のほかに、となりの点とのつながりを表す$partial cal(L) \/ partial u_x$の項が加わります。
  - #strong[4元勾配の形]：$partial_0 = (1 \/ c) partial \/ partial t$と$partial cal(L) \/ partial (partial_0 u) = c thin partial cal(L) \/ partial u_t$（$u_t = c partial_0 u$なので）の$c$が打ち消しあい、$partial_0 (partial cal(L) \/ partial (partial_0 u))$は1つ目の項と同じです。$c$は、ここでは時間の座標の単位を長さにそろえるための定数です。
]

#example("read-13",split:false,title: [ばねの床に乗った弦])[
  弦の各点が、ばねで$u = 0$に引き戻されるとします。長さ1あたりのばねの定数を$kappa$とすると、ポテンシャルエネルギーの密度に$(1 \/ 2) kappa u^2$が加わり
  $ cal(L) = 1 / 2 rho u_t^2 - 1 / 2 S u_x^2 - 1 / 2 kappa u^2 $
  です。$partial cal(L) \/ partial u = -kappa u$なので、場のオイラー-ラグランジュ方程式は
  $ rho (partial^2 u) / (partial t^2) = S (partial^2 u) / (partial x^2) - kappa u $
  です。振幅$A$の正弦波$u = A cos(k x - omega t)$を入れると、$-rho omega^2 = -S k^2 - kappa$なので
  $ omega^2 = (S k^2 + kappa) / rho $
  です。たとえば$rho = 1.0 times 10^(-2)$~kg/m、$kappa = 1.0 times 10^2 space "N/m"^2$とすると、$k -> 0$でも
  $ omega >= sqrt(kappa / rho) = 1.0 times 10^2 "rad/s" $
  で、これより低い角振動数の正弦波は進めません。第11巻第9節の分散関係（$omega_"c"^2 = kappa \/ rho$）が、ラグランジアン密度に項を1つ足すだけで出てきました。
]

#part[エネルギー運動量テンソル]

#step(3, [時刻をずらす対称性からエネルギーの保存を作る])[
  $cal(L)$が$t$をじかに含まないとき、第13巻のエネルギー関数にならって、密度
  $ cal(E) = u_t (partial cal(L)) / (partial u_t) - cal(L) $
  を作ります。$cal(L)$に$u(x, t)$を入れたものを$t$で微分すると、連鎖律で
  $ (partial cal(L)) / (partial t) = (partial cal(L)) / (partial u) u_t + (partial cal(L)) / (partial u_t) u_(t t) + (partial cal(L)) / (partial u_x) u_(x t) $
  です（$u_(t t) = partial u_t \/ partial t$、$u_(x t) = partial u_x \/ partial t$）。$cal(E)$の微分$u_(t t) partial cal(L) \/ partial u_t + u_t (partial \/ partial t)(partial cal(L) \/ partial u_t) - partial cal(L) \/ partial t$では、$u_(t t)$の項が打ち消しあい
  $ (partial cal(E)) / (partial t) = u_t ((partial) / (partial t) (partial cal(L)) / (partial u_t) - (partial cal(L)) / (partial u)) - (partial cal(L)) / (partial u_x) u_(x t) $
  です。場のオイラー-ラグランジュ方程式で、かっこの中は$-(partial \/ partial x)(partial cal(L) \/ partial u_x)$なので、$u_(x t) = partial u_t \/ partial x$（偏微分の順序交換）を使い、積の微分を逆に読んで
  $ (partial cal(E)) / (partial t) + (partial) / (partial x) (u_t (partial cal(L)) / (partial u_x)) = 0 $
  です。弦では、$cal(E) = rho u_t^2 - cal(L) = e$、$u_t partial cal(L) \/ partial u_x = -S u_t u_x = P$で、第11巻のエネルギーの保存の式が、ラグランジアン密度から出てきました。
]

#step(4, [時間と空間をまとめる])[
  時刻をずらす対称性からエネルギーが出たのと同じように、場所をずらす対称性からも保存則が出ます。両方をまとめて、4元勾配で
  $ T^(mu nu) = -(partial cal(L)) / (partial (partial_mu u)) partial^nu u + eta^(mu nu) cal(L) $
  とおくと、場のオイラー-ラグランジュ方程式と偏微分の順序交換から、$nu$ごとに$partial_mu T^(mu nu) = 0$が成り立ちます（確認問題8.3）。

  $nu = 0$では、$partial^0 = -(1 \/ c) partial \/ partial t$、$eta^(0 0) = -1$から
  $ T^(0 0) = cal(E), quad T^(1 0) = 1 / c u_t (partial cal(L)) / (partial u_x) $
  で、$partial_mu T^(mu 0) = 0$はステップ3の式を$c$で割ったものです。
]

#definition(title: [定義　エネルギー運動量テンソル])[
  ラグランジアン密度$cal(L)$から作った
  $ T^(mu nu) = -(partial cal(L)) / (partial (partial_mu u)) partial^nu u + eta^(mu nu) cal(L) $
  を、#strong[エネルギー運動量テンソル]（energy-momentum tensor）と呼びます。

  $cal(L)$が時刻と場所をじかに含まなければ、場のオイラー-ラグランジュ方程式を満たす$u$について$partial_mu T^(mu nu) = 0$です。
]

#readeq[
  - #strong[成分の意味]：$T^(0 0)$はエネルギー密度、$c T^(i 0)$は$i$の向きのエネルギーの流れ、$T^(0 i) \/ c$は$i$の向きの運動量の密度、$T^(i j)$は運動量の流れです。$partial_mu T^(mu nu) = 0$は、$partial_mu J^mu = 0$と同じ形で、エネルギーと運動量が「その場で」保存することを表します。
  - #strong[弦では]：$T^(0 0) = e$、$c T^(1 0) = P$で、第11巻の波のエネルギー密度とエネルギーの流れです。
]

#stuck[
  #qa(
    [$T^(mu nu)$の先頭にマイナスがあるのはなぜですか。],
    [計量の$eta^(0 0) = -1$のためです。エネルギー関数にならって$(partial cal(L) \/ partial (partial_mu u)) partial^nu u - eta^(mu nu) cal(L)$とすると、$partial^0 u = -(1 \/ c) u_t$と$eta^(0 0) = -1$のため、$(0, 0)$成分は$-(u_t partial cal(L) \/ partial u_t - cal(L))$と、エネルギーにマイナスがついたものになります。そこで全体にマイナスをつけ、$T^(0 0)$がエネルギー$cal(E)$になるようにしています。],
  )
  #qa(
    [弦の$T^(0 1) \/ c$は、何の運動量ですか。],
    [弦の各部分は、横に動くだけです。それでも、波の形は$x$の向きに進みます。$T^(0 1) \/ c = -rho u_t u_x$は、場所をずらす対称性から出た量で、波の形が運ぶ運動量の密度です。右へ進む波では正になります（確認問題8.1）。],
  )
]

#misread[
  「場は座標が無数にあるので、粒子の作用の原理は使えない」は誤りです。空間について積分したラグランジアン$L = integral cal(L) dif x$を使えば、作用は$x$と$t$についての積分になり、停留の条件は、粒子のときと同じ部分積分の手順で求まります。
]

#summary[場の作用は、ラグランジアン密度を時間と空間で積分したものです。\ 停留の条件から運動方程式が、平行移動からエネルギー運動量テンソルが出ます。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  弦を右へ進む波$u = f(x - v t)$（$v = sqrt(S \/ rho)$）について、$f'$を使って答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$T^(0 0) = e$と$c T^(1 0) = P$を求め、$P = v e$を示しなさい。],
    [(2)　$T^(0 1) \/ c = -rho u_t u_x$を求め、$e \/ v$に等しいことを示しなさい。],
  )
]

#exercise("s8.2", [8.2])[
  線密度$rho$、張力$S$の弦に、単位長さあたり$-kappa u$の復元力もはたらきます。$rho,S,kappa$は正の定数で、$u = A cos(k x - omega t)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　エネルギー密度$cal(E)$とエネルギーの流れ$P = u_t partial cal(L) \/ partial u_x$の、時間平均を求めなさい。],
    [(2)　2つの比が、群速度$upright(d) omega \/ upright(d) k$に等しいことを示しなさい。],
  )
]

#exercise("s8.3", [8.3])[
  3次元の場$u(x^mu)$のラグランジアン密度を$cal(L) = -(1 \/ 2) partial_mu u partial^mu u$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　場のオイラー-ラグランジュ方程式が$square u = 0$になることを示しなさい。],
    [(2)　$T^(0 0)$を求め、負にならないことを確かめなさい。],
    [(3)　時刻や位置を直接含まない$cal(L)(u, partial_mu u)$について、場の方程式を満たすとき$partial_mu T^(mu nu) = 0$となることを示しなさい。],
  )
]

#deepdive[
  弦の$T^(0 1) \/ c$は、弦をつくる物質そのものの運動量ではなく、波の形が運ぶ量で、擬運動量と呼ばれることがあります。

  また、この節の作り方の$T^(mu nu)$は、$mu$と$nu$について対称とはかぎらず、電磁場にそのまま使うと、ゲージ変換で変わってしまいます。

  第9節では、電磁場のエネルギー運動量テンソルを、マクスウェル方程式から直接作ります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ラグランジアン密度から場のオイラー-ラグランジュ方程式を導き、弦の運動方程式を出せる], [ステップ1・2、図8.1、定義、式を読む、よくある誤解、確認問題8.3]),
  ([ラグランジアン密度に項を足したときの運動方程式とエネルギーを求められる], [#study-ref("read-13")[解説例「ばねの床に乗った弦」]、ステップ3、確認問題8.2、第11巻第7・9節]),
  ([エネルギー運動量テンソルを作り、弦のエネルギー密度と流れになることを確かめられる], [ステップ3・4、定義、式を読む、手が止まりやすいところ、確認問題8.1・8.3]),
)

#nextsec([第9節　電磁場のラグランジアン])[
  電磁場のラグランジアン密度からマクスウェル方程式を導き、電磁場のエネルギーと運動量をテンソルにまとめます。
]
]
