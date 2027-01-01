#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：ブラッグ反射。間隔 d の2枚の格子面（横線）の上の原子（点）。面と角 θ（30°）で入る X線が、上の面の原子と
// 下の面の原子で散乱される。2つの道すじの差は、下の面の手前と奥の d sin θ の2つの区間（橙）の和 2d sin θ。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 1.1
  let th = 30deg
  for yv in (0, -d) {
    line((-3.2, yv), (3.2, yv), stroke: 0.6pt + c.sub)
    for i in range(-3, 4) { circle((i * 1.0, yv), radius: 0.07, fill: c.blue, stroke: none) }
  }
  let L = 2.6
  // 上の面の原子 (0,0) での散乱
  let u = (calc.cos(th), calc.sin(th))
  line((-L * u.at(0), L * u.at(1)), (0, 0), stroke: 1.0pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((0, 0), (L * u.at(0), L * u.at(1)), stroke: 1.0pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  // 下の面の原子 (0, -d) での散乱
  line((-L * u.at(0), L * u.at(1) - d), (0, -d), stroke: 1.0pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((0, -d), (L * u.at(0), L * u.at(1) - d), stroke: 1.0pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  // 道すじの差：(0,0) から入射線・出射線に下ろした垂線の足
  let s = d * calc.sin(th)
  let f1 = (-s * u.at(0), -d + s * u.at(1))
  let f2 = (s * u.at(0), -d + s * u.at(1))
  line((0, 0), f1, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), f2, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(f1, (0, -d), stroke: 2.2pt + c.orange)
  line((0, -d), f2, stroke: 2.2pt + c.orange)
  content((0.8, -d + 0.26), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$d sin theta$])
  content((-0.8, -d + 0.26), anchor: "east", lab(size: 7.5pt, fill: c.orange)[$d sin theta$])
  line((3.45, 0), (3.45, -d), stroke: 0.6pt + c.ink)
  line((3.37, 0), (3.53, 0), stroke: 0.6pt + c.ink)
  line((3.37, -d), (3.53, -d), stroke: 0.6pt + c.ink)
  content((3.58, -d / 2), anchor: "west", lab(size: 8pt)[$d$])
  arc((0, 0), start: 150deg, stop: 180deg, radius: 0.9, anchor: "origin", stroke: 0.6pt + c.green)
  content((-1.0, 0.15), anchor: "south-east", lab(size: 8pt, fill: c.green)[$theta$])
  arc((0, 0), start: 0deg, stop: 30deg, radius: 0.9, anchor: "origin", stroke: 0.6pt + c.green)
  content((1.0, 0.15), anchor: "south-west", lab(size: 8pt, fill: c.green)[$theta$])
})

// 図3.2：エヴァルトの作図（2~次元）。正方形の逆格子（点）。入射の波数 k を、始点 C から逆格子の原点 O に向けて描き、
// C を中心に半径 |k| の円を描く。円の上に別の逆格子点 P があれば、k' = CP、G = OP で、k' = k + G（ラウエ条件）。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  for i in range(-4, 3) { for j in range(-1, 5) {
    circle((i * s, j * s), radius: 0.045, fill: c.purple, stroke: none)
  } }
  // O = (0,0)、P = (s, s)。C は OP の垂直二等分線の上（ほかの逆格子点が円に乗らない位置）
  let O = (0, 0)
  let P = (s, s)
  let C = (-1.025, 1.645)
  let r = calc.sqrt(calc.pow(C.at(0), 2) + calc.pow(C.at(1), 2))
  circle(C, radius: r, stroke: (paint: c.blue, thickness: 0.7pt, dash: "dashed"))
  arr(C, O, color: c.ink, w: 1.1pt, s: 0.45)
  arr(C, P, color: c.orange, w: 1.1pt, s: 0.45)
  arr(O, P, color: c.green, w: 1.1pt, s: 0.45)
  circle(C, radius: 0.05, fill: c.ink, stroke: none)
  content((C.at(0) - 0.1, C.at(1)), anchor: "east", lab(size: 8pt)[C])
  content((O.at(0) + 0.08, O.at(1) - 0.08), anchor: "north-west", lab(size: 8pt)[O])
  content((P.at(0) + 0.1, P.at(1)), anchor: "west", lab(size: 8pt)[P])
  content(((C.at(0) + O.at(0)) / 2 - 0.12, (C.at(1) + O.at(1)) / 2), anchor: "east", lab(size: 8pt)[$bold(k)$])
  content(((C.at(0) + P.at(0)) / 2 + 0.05, (C.at(1) + P.at(1)) / 2 + 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[$bold(k)'$])
  content((0.18, 0.46), lab(size: 8pt, fill: c.green)[$bold(G)$])
})

#opener(no: 3, title: [X線回折], subtitle: [逆格子からX線が強め合う向きを求める])

#goals(time: [80〜100分],
  [結晶からの散乱の振幅が、格子点についての和をふくむことを示し、波数の変化が逆格子ベクトルのときだけ強め合うこと（#strong[ラウエ条件]）を導ける],
  [ラウエ条件と、波数の大きさが変わらないことから、#strong[ブラッグ条件] $2 d sin theta = n lambda$を導き、回折の角から格子面の間隔を求められる],
  [単位胞の中の原子の並びで反射の強さが決まること（構造因子）を使い、体心立方と面心立方の格子で消える反射を求められる],
)

#prereq[#box[第1節]（立方体の格子）、#box[第2節]（逆格子、格子面、周期的な関数のフーリエ級数）、#box[第24巻]#sym.wj;#box[第6節]（回折格子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

結晶の原子の間隔は0.1~nmほどで、目で見ることはできません。ところが、同じくらいの波長のX線を当てると、散乱された波が特別な向きだけで強め合い、写真の上に斑点を作ります。

斑点の位置は格子の形を、強さは単位胞の中の原子の並びを反映します。#box[第2節]で作った逆格子を使って、どの向きで波が強め合うかを求めましょう。

#recall(src: [#box[第1節]、#box[第2節]、#box[第24巻]#sym.wj;#box[第6節]])[
  - 立方体の格子（#box[第1節]）：1辺$a$の立方体（慣用の単位胞）の頂点と中心に格子点があるのが体心立方格子、頂点と面の中心にあるのが面心立方格子です。
  - 回折格子（#box[第24巻]#sym.wj;#box[第6節]）：間隔$d$で$N$#sym.wj;本のすき間が並ぶとき、角$theta$の向きの波は、となりどうしの位相の差$phi = (2 pi slash lambda) d sin theta$の波の和で、$d sin theta = m lambda$（$m$は整数）の向きで強め合います。山の高さは$N^2$に、幅は$1 slash N$に比例します。
  - 逆格子と格子面（#box[第2節]）：逆格子ベクトル$bold(G)$は、すべての格子点$bold(R)$で$ee^(ii bold(G) dot bold(R)) = 1$を満たします。$(h k l)$の格子面は$bold(G)$に垂直で、間隔は$d = 2 pi slash abs(bold(G))$です。
  - 周期的な関数のフーリエ級数（#box[第2節]）：格子の周期をもつ関数は、次のように展開できます。
    $ n(bold(r)) = sum_(bold(G)) n_(bold(G)) ee^(ii bold(G) dot bold(r)), quad n_(bold(G)) = 1 / V_"c" integral_"単位胞" n(bold(r)) ee^(-ii bold(G) dot bold(r)) dif^3 r $
]

#part[ラウエ条件]

#step(1, [散乱の振幅])[
  波数ベクトル$bold(k)$のX線が結晶に入り、結晶の中の電子に散乱されて、遠くの検出器へ、波数ベクトル$bold(k)'$の向きに出ていくとします。

  X線のエネルギーは変わらないので$abs(bold(k)') = abs(bold(k)) = 2 pi slash lambda$です。位置$bold(r)$の小さな体積で散乱された波は、原点で散乱された波にくらべて、入る道で位相が$bold(k) dot bold(r)$多く進み、出ていく道で$bold(k)' dot bold(r)$少なく進みます。

  電子の数密度を$n(bold(r))$とすると、散乱された波の振幅は、波数の変化$Delta bold(k) = bold(k)' - bold(k)$を使って
  $ F(Delta bold(k)) = integral n(bold(r)) ee^(-ii Delta bold(k) dot bold(r)) dif^3 r $
  に比例します。$n(bold(r))$の3~次元のフーリエ変換です。
]

#step(2, [格子点についての和])[
  単位胞1~つの中の電子の数密度を$rho_"c" (bold(r))$として、$n(bold(r)) = sum_(bold(R)) rho_"c" (bold(r) - bold(R))$と書きます。$bold(r) = bold(R) + bold(r)'$とおくと
  $ F(Delta bold(k)) = (sum_(bold(R)) ee^(-ii Delta bold(k) dot bold(R))) integral rho_"c" (bold(r)') ee^(-ii Delta bold(k) dot bold(r)') dif^3 r' $
  です。かっこの中の和は、格子点が$N$~個あると、$Delta bold(k)$が逆格子ベクトルなら、すべての項が1なので$N$です。

  逆格子点からのずれを一定に保って結晶を大きくすると、位相の異なる項が打ち消し合い、和の大きさは$N$に比べて小さくなります。有限の結晶では、逆格子点のすぐ近くでも強め合うので、回折の斑点には幅があります。
]

#definition(title: [定義　ラウエ条件])[
  散乱による波数の変化が逆格子ベクトルに等しいこと
  $ Delta bold(k) = bold(k)' - bold(k) = bold(G) $
  を、#strong[ラウエ条件]（Laue condition）と呼びます。散乱されたX線は、この条件を満たす向きだけで強め合います。
]

#step(3, [ブラッグ条件を導く])[
  $bold(k)' = bold(k) + bold(G)$と$abs(bold(k)') = abs(bold(k))$から、#h(1.2pt)$abs(bold(k) + bold(G))^2 = k^2$、つまり
  $ 2 bold(k) dot bold(G) + G^2 = 0 $
  です。上の式から$bold(k) dot bold(G) = -G^2 slash 2 < 0$です。$bold(G)$に垂直な格子面と、入るX線のなす角を$theta$とすると、$bold(k)$と$bold(G)$のなす角は$90 degree + theta$なので、$bold(k) dot bold(G) = -k G sin theta$、つまり$2 k sin theta = G$です。

  面の間隔が$d$の格子面の組では、その向きの逆格子ベクトルは$G = 2 pi n slash d$（$n$は整数）で、$k = 2 pi slash lambda$を入れると、次の条件になります（図3.1）。
]

#definition(title: [定義　ブラッグ条件])[
  間隔$d$の格子面と角$theta$をなして入った波長$lambda$のX線が、面で鏡のように反射する向きに強め合う条件
  $ 2 d sin theta = n lambda quad (n = 1, 2, dots) $
  を、#strong[ブラッグ条件]（Bragg condition）と呼びます。
]

#zu("3.1", fig31, [ブラッグ反射。間隔$d$の2#sym.wj;枚の格子面の原子で散乱されたX線の道すじの差は、下の面の手前と奥の区間（橙）の和$2 d sin theta$で、これが波長の整数倍のとき強め合う。])

#readeq[
  - #strong[2~つの見方は同じ]：ブラッグ条件は、ラウエ条件を、格子面の言葉で言いかえたものです。図3.1の道すじの差$2 d sin theta$からも、同じ条件が出ます。
  - #strong[波長の条件]：$sin theta <= 1$なので、反射が起きるには$lambda <= 2 d$が必要です。可視光（数百nm）は原子の間隔（0.1~nmほど）よりずっと長く、結晶で回折しません。
  - #strong[作図]：ラウエ条件は、$bold(k)$の始点Cを中心とする半径$k$の球の上に、逆格子点が乗ることと同じです（図3.2、エヴァルトの作図）。向きと波長を決めると、ふつうどの点も球に乗らないので、粉末（いろいろな向きの小さな結晶）などを使います。
]

#zu("3.2", fig32, [エヴァルトの作図（2~次元）。入射波の$bold(k)$の終点を逆格子の原点Oに置く。始点Cを中心とする半径$abs(bold(k))$の円上に逆格子点Pがあれば、$bold(k)' = arrow("CP")$、$bold(G) = arrow("OP")$で、$bold(k)' = bold(k) + bold(G)$が成り立つ。])

#part[構造因子]

#step(4, [単位胞の中の原子の並び])[
  単位胞の中の原子$j$の位置を$bold(d)_j$、その電子の数密度を$rho_j (bold(r) - bold(d)_j)$とします。ステップ2の積分を原子ごとに分けると、$Delta bold(k) = bold(G)$のとき
  $ S_(bold(G)) = sum_j f_j ee^(-ii bold(G) dot bold(d)_j), quad f_j = integral rho_j (bold(r)) ee^(-ii bold(G) dot bold(r)) dif^3 r $
  になります（$f_j$を原子散乱因子と呼びます）。$S_(bold(G))$を構造因子（structure factor）と呼び、反射の強さは$abs(S_(bold(G)))^2$に比例します。

  ラウエ条件を満たしても、$S_(bold(G)) = 0$なら反射は消えます。$S_(bold(G))$は、思い出そうの$n_(bold(G))$を使うと$V_"c" n_(bold(G))$で（単位胞の中で$n = rho_"c"$）、強さから$abs(n_(bold(G)))$がわかります。
]

#step(5, [消える反射])[
  体心立方格子を、1辺$a$の立方体の格子（逆格子ベクトル$bold(G) = (2 pi slash a)(h, k, l)$）の各点に、2~つの原子$bold(0)$と$(a slash 2)(1, 1, 1)$を置いたものとみます。同じ原子なら
  $ S = f (1 + ee^(-ii pi (h + k + l))) = cases(2 f quad & (h + k + l "が偶数"), 0 & (h + k + l "が奇数")) $
  です（この$k$は格子面の指数で、波数ではありません）。面心立方格子では、4~つの原子$bold(0)$、$(a slash 2)(0, 1, 1)$、$(a slash 2)(1, 0, 1)$、$(a slash 2)(1, 1, 0)$から
  $ S = f (1 + ee^(-ii pi (k + l)) + ee^(-ii pi (h + l)) + ee^(-ii pi (h + k))) $
  です。$h$、$k$、$l$がすべて偶数かすべて奇数なら$4 f$で、偶数と奇数がまざっていれば0になります（確認問題3.2）。
]

#theorem(title: [定理　立方体の格子で現れる反射])[
  格子点ごとに同じ原子1~つの結晶を、慣用の単位胞の指数$(h k l)$で書くと、単純立方格子ではすべての反射が、体心立方格子では$h + k + l$が偶数の反射だけが、面心立方格子では$h$、$k$、$l$がすべて偶数かすべて奇数の反射だけが現れます。
]

#example("read-3",split:false,title: [銅の回折の角])[
  銅（面心立方、$a = 0.361$~nm）の粉末に、波長$lambda = 0.154$~nmのX線を当てます。定理から、角の小さい順に$(1 1 1)$、$(2 0 0)$の反射が現れます。

  $(1 1 1)$の面の間隔は$d = a slash sqrt(3) = 0.208$~nmなので
  $ sin theta = lambda / (2 d) = 0.154 / (2 times 0.208) = 0.370, quad theta = 21.7 degree $
  なので、X線は入る向きから$2 theta = 43.4 degree$曲がった向きに強め合います。$(2 0 0)$では$d = a slash 2 = 0.1805$~nm、$sin theta = 0.4266$、$2 theta = 50.5 degree$です。

  $(2 0 0)$は、間隔$a$の面での2#sym.wj;次の反射を、間隔$a slash 2$の面での1#sym.wj;次と見た指数です。測られた回折の角は$43.3 degree$と$50.4 degree$で、よく合います。

  $(1 0 0)$や$(1 1 0)$の反射は、現れません。
]

#stuck[
  #qa(
    [ブラッグ条件では、なぜ鏡のような反射（入る角と出る角が等しい）になるのですか。],
    [$bold(k)' - bold(k) = bold(G)$は格子面に垂直で、#h(1.2pt)$abs(bold(k)') = abs(bold(k))$なので、面に平行な成分は変わらず、垂直な成分だけが向きを変えます。鏡の反射と同じ形です。ただし、強め合うのは$2 d sin theta = n lambda$を満たす角だけで、どの角でも反射するのではありません。],
  )
]

#misread[
  「X線は、格子面という鏡で反射されている」というのは誤りです。X線を散乱しているのは結晶の中のすべての電子で、面という実体はありません。

  多くの電子からの散乱波の干渉の条件が「面で鏡のように反射する」という形に書けるのです。
]

#summary[散乱波は、ラウエ条件（$2 d sin theta = n lambda$と同じ）を満たす向きで強め合います。\ 反射の強さは、単位胞の中の原子の並び（構造因子）で決まります。]

#exercise("E3-0", [原点を移すと反射は変わるか],kind:[例題])[
1辺$a$の単純立方格子の各点を基準に、位置$bold(0)$と$(a slash 4,0,0)$に同じ原子を置きます。散乱因子は実数$f>0$とし、位相因子には$ee^(-ii bold(G) dot bold(r))$を使います。

$(1 0 0)$の構造因子を求めてください。原点を$x$#sym.wj;方向に$a slash 4$移したとき、構造因子とその絶対値の2#sym.wj;乗はどうなりますか。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  強め合いの条件を調べます。$q$は1~次元の波数の変化です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1~次元の$N$~個の格子点の和$sum_(n = 0)^(N - 1) ee^(-ii q n a)$の絶対値の2#sym.wj;乗が$sin^2 (N q a slash 2) slash sin^2 (q a slash 2)$になることを示し、$q = 2 pi m slash a$で$N^2$になることを確かめなさい。],
    [(2)　ラウエ条件$bold(k)' = bold(k) + bold(G)$と$abs(bold(k)') = abs(bold(k))$から、$bold(G)$が$bold(k)$と$bold(k)'$の作る角を2等分する向きに垂直であることを示しなさい。また、$bold(G)$に垂直な格子面と$bold(k)$のなす角を$theta$として、ブラッグ条件$2 d sin theta = n lambda$を導きなさい。],
    [(3)　食塩（NaCl）の$(2 0 0)$の格子面の間隔は0.282~nmです。波長0.154~nmのX線の回折の角$2 theta$を求めなさい。],
  )
]

#exercise("s3.2", [3.2])[
  構造因子を計算します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　体心立方格子の$(1 0 0)$、$(1 1 0)$、$(1 1 1)$、$(2 0 0)$の構造因子を求めなさい。],
    [(2)　面心立方格子の$(1 0 0)$、$(1 1 0)$、$(1 1 1)$、$(2 0 0)$、$(2 2 0)$の構造因子を求めなさい。],
    [(3)　食塩は、面心立方の各格子点に、Naを$bold(0)$、Clを$(a slash 2)(1, 0, 0)$に置いたものです。原子散乱因子を$f_"Na"$、$f_"Cl"$として、$(1 1 1)$と$(2 0 0)$の構造因子を求めなさい。],
  )
]

#exercise("s3.3", [3.3])[
  回折の角を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1辺0.361~nmの面心立方格子をもつ銅の粉末に波長0.154~nmのX線を当てます。$(2 2 0)$の反射の角$2 theta$を求めなさい。],
    [(2)　アルミニウム（面心立方）の粉末に波長0.154~nmのX線を当てると、いちばん角の小さい反射が$2 theta = 38.5 degree$でした。その指数と面の間隔$d$、1辺$a$を求めなさい。],
    [(3)　波長500~nmの光が、間隔0.2~nmの格子面で反射しないわけを説明しなさい。],
  )
]

#deepdive[
  1912~年、ラウエの提案で、フリードリッヒとクニッピングは硫酸銅の結晶にX線を当て、回折の斑点を写真に撮りました。

  X線が波であることと、結晶の原子が周期的に並んでいることが、一度に確かめられた実験です。翌1913~年、ブラッグ父子は、この節のブラッグ条件を使って食塩などの結晶の構造を決めました（ラウエは1914~年、ブラッグ父子は1915~年のノーベル物理学賞）。

  同じ考えは、電子や中性子の回折にも使えます。中性子は原子核に散乱されるので軽い水素の位置が、中性子自身の磁気モーメントで原子の磁気モーメントの並びもわかります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([散乱の振幅が格子点の和をふくむことを示し、ラウエ条件を導ける], [ステップ1・2、定義（ラウエ条件）、図3.2、確認問題3.1(1)(2)]),
  ([ブラッグ条件を導き、回折の角から格子面の間隔を求められる], [ステップ3、定義（ブラッグ条件）、図3.1、式を読む、手が止まりやすいところ、よくある誤解、確認問題3.1(3)・3.3]),
  ([構造因子を使い、体心立方と面心立方の格子で消える反射を求められる], [ステップ4・5、定理、#study-ref("read-3")[解説例「銅の回折の角」]、確認問題3.2]),
)

#nextsec([第4節　ブリルアンゾーン])[
  逆格子の原点にいちばん近い領域（ブリルアンゾーン）の境目は、ちょうどブラッグ反射が起きる波数です。格子の中の波を調べるときの、基本の領域になります。
]
]
