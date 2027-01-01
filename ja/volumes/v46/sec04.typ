#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：平面の回転の群を、角 θ の円で表す。単位元 e = R(0) は右端、R(θ) は円の上の点。
// 単位元での接線の向きが生成子 G（R(ε) ≈ I + εG）。θ = 2π で単位元に戻る。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.4
  circle((0, 0), radius: r, stroke: 1pt + c.blue)
  circle((r, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((r + 0.12, -0.12), anchor: "north-west", lab(size: 8pt)[$e = R(0)$])
  let a = 70deg
  circle((r * calc.cos(a), r * calc.sin(a)), radius: 0.07, fill: c.ink, stroke: none)
  content((r * calc.cos(a) + 0.1, r * calc.sin(a) + 0.08), anchor: "south-west", lab(size: 8pt)[$R(theta) = ee^(theta G)$])
  line((0, 0), (r, 0), stroke: 0.5pt + c.sub)
  line((0, 0), (r * calc.cos(a), r * calc.sin(a)), stroke: 0.5pt + c.sub)
  arc((0.45, 0), start: 0deg, stop: 70deg, radius: 0.45, stroke: 0.6pt + c.sub)
  content((0.55 * calc.cos(35deg) + 0.05, 0.55 * calc.sin(35deg)), anchor: "west", lab(size: 8pt)[$theta$])
  line((r, 0), (r, 1.25), stroke: 1.2pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.45))
  content((r + 0.1, 1.05), anchor: "west", lab(size: 8pt, fill: c.orange)[生成子$G$（単位元での向き）])
})

// 図4.2：R_x (ε) R_y (ε) R_x (−ε) R_y (−ε) の回転角（度）。青：正確な値（3行3列の行列の積の、トレースから）、
// 橙の破線：ε² の近似（ε をラジアンにして2乗し、度に直す）。ε = 10° で 1.741° と 1.745°、60° で 57.9° と 62.8°。回転軸はほぼ z（ε = 10° で z 成分 0.992）。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ex = ((0, 0.000), (2, 0.070), (4, 0.279), (6, 0.628), (8, 1.115), (10, 1.741), (12, 2.504), (14, 3.404), (16, 4.439), (18, 5.609), (20, 6.912), (22, 8.346), (24, 9.910), (26, 11.602), (28, 13.421), (30, 15.364), (32, 17.429), (34, 19.615), (36, 21.918), (38, 24.338), (40, 26.871), (42, 29.515), (44, 32.268), (46, 35.127), (48, 38.090), (50, 41.154), (52, 44.318), (54, 47.577), (56, 50.931), (58, 54.376), (60, 57.910))
  let ap = ((0, 0.000), (2, 0.070), (4, 0.279), (6, 0.628), (8, 1.117), (10, 1.745), (12, 2.513), (14, 3.421), (16, 4.468), (18, 5.655), (20, 6.981), (22, 8.447), (24, 10.053), (26, 11.798), (28, 13.683), (30, 15.708), (32, 17.872), (34, 20.176), (36, 22.619), (38, 25.203), (40, 27.925), (42, 30.788), (44, 33.790), (46, 36.931), (48, 40.212), (50, 43.633), (52, 47.194), (54, 50.894), (56, 54.734), (58, 58.713), (60, 62.832))
  let sx = 0.1
  let sy = 0.06
  let P(x, y) = (x * sx, y * sy)
  line(..ap.map(((a, b)) => P(a, b)), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  line(..ex.map(((a, b)) => P(a, b)), stroke: 1.3pt + c.blue)
  line(P(0, 0), P(64, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, 0), P(0, 70), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(64.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$epsilon$（度）])
  content((0.1, 70 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[残る回転の角（度）])
  for x in (20, 40, 60) {
    line(P(x, 0), (x * sx, -0.08), stroke: 0.5pt + c.sub)
    content((x * sx, -0.12), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#x])
  }
  for y in (20, 40, 60) {
    line(P(0, y), (-0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#y])
  }
  line(P(6, 56), P(12, 56), stroke: 1.3pt + c.blue)
  content(P(13, 56), anchor: "west", lab(size: 7.5pt, fill: c.blue)[正確な値])
  line(P(6, 47), P(12, 47), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  content(P(13, 47), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$epsilon^2$（ラジアンで計算）])
})

#opener(no: 4, title: [リー群とリー代数], subtitle: [小さな変換の組み合わせを生成子と交換子で調べる])

#goals(time: [80〜100分],
  [平面と空間の回転を、生成子の行列の指数関数で書ける（#strong[リー群]）],
  [空間の回転の生成子の交換子を計算し、#strong[リー代数]の構造定数を求められる],
  [小さな回転を順番を変えて組み合わせたときのずれを求め、角運動量の交換関係と結びつけられる],
)

#prereq[#box[第8巻]#sym.wj;#box[第2節]（回転行列）、#box[第9巻]#sym.wj;#box[第6節]（行列の指数関数）、#box[第14巻]#sym.wj;#box[第9節]（生成子）、#box[第41巻]#sym.wj;#box[第2・10節]（角運動量の交換関係、回転演算子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1〜3節]の群は、元の数が有限でした。回転は、角を連続に変えられるので、元が無限にあります。

それでも、回転の群の性質の多くは、ごく小さな回転の性質で決まります。#box[第14巻]では、角運動量が回転を「生み出す」ことを見ました。

#box[第41巻]では、角運動量の演算子の交換関係を、量子力学の基本の関係として使いました。この節では、この2~つが、どちらも回転の群の性質から導けることを確かめます。

#recall(src: [#box[第8巻]#sym.wj;#box[第2節]、#box[第9巻]#sym.wj;#box[第6節]、#box[第14巻]#sym.wj;#box[第9節]、#box[第41巻]#sym.wj;#box[第2・10節]])[
  - 回転行列（#box[第8巻]#sym.wj;#box[第2節]）：平面の回転は、次の行列で、$R(theta_1) R(theta_2) = R(theta_1 + theta_2)$です。
    $ R(theta) = mat(cos theta, -sin theta; sin theta, cos theta) $
  - 行列の指数関数（#box[第9巻]#sym.wj;#box[第6節]）：$ee^M = I + M + M^2 slash 2! + M^3 slash 3! + dots.c$です。
  - 生成子（#box[第14巻]#sym.wj;#box[第9節]）：$L_z$は$z$#sym.wj;軸のまわりの角$epsilon$の回転$delta x = -epsilon y$、$delta y = epsilon x$を生み出します。角運動量のポアソン括弧は$\{L_x, L_y\} = L_z$などです。
  - 角運動量（#box[第41巻]#sym.wj;#box[第2・10節]）：$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$などで、状態を軸$bold(n)$のまわりに角$alpha$だけ回す演算子は$hat(R)_(bold(n)) (alpha) = ee^(-ii alpha bold(n) dot hat(bold(L)) slash ℏ)$です。
]

#part[平面の回転]

#step(1, [小さな回転と生成子])[
  角$epsilon$が小さいとき、$cos epsilon approx 1$、$sin epsilon approx epsilon$なので
  $ R(epsilon) approx I + epsilon G, quad G = mat(0, -1; 1, 0) $
  です。$G$は$R(theta)$を$theta$で微分して$theta = 0$とおいたものです。$R(epsilon)$を$(x, y)$にかけると$(x - epsilon y, y + epsilon x)$で、#box[第14巻]の$L_z$が生み出す変換と同じです。
]

#step(2, [指数関数で書く])[
  角$theta$の回転は、角$theta slash N$の回転を$N$~回続けたものです。$N$を増やすと
  $ R(theta) = R(theta slash N)^N approx (I + theta / N G)^N -> ee^(theta G) quad (N -> infinity) $
  になります（数の$(1 + x slash N)^N -> ee^x$と同じです）。級数で確かめます。$G^2 = -I$なので、$G^3 = -G$、$G^4 = I$、… と繰り返し、偶数乗と奇数乗に分けると
  $ ee^(theta G) = I (1 - theta^2 / 2! + theta^4 / 4! - dots.c) + G (theta - theta^3 / 3! + dots.c) = I cos theta + G sin theta $
  で、これは$R(theta)$そのものです（確認問題4.1）。
]

#zu("4.1", fig41, [平面の回転の群を、角$theta$の円で表す。単位元$e$での向き（接線）が生成子$G$で、元は$ee^(theta G)$と書ける。])

#definition(title: [定義　リー群])[
  元がいくつかの実数（パラメーター）でなめらかに表され、積と逆元もパラメーターのなめらかな関数になる群を、#strong[リー群]（Lie group）と呼びます。

  単位元のところでパラメーターで微分した行列を生成子と呼び、単位元の近くの元は、生成子の1~次結合$X$を使って$ee^X$と書けます。

  平面の回転はパラメーターが1~つ、空間の回転は3~つのリー群です。
]

#part[空間の回転]

#step(3, [3~つの軸のまわりの回転と生成子])[
  空間の回転のうち、$z$#sym.wj;軸のまわりの回転は、$x y$の成分を$R(alpha)$で回し、$z$#sym.wj;成分を変えません。$x$#sym.wj;軸のまわりは$(y, z)$を、$y$#sym.wj;軸のまわりは$(z, x)$を、この順に$R(alpha)$で回します（どれも軸の先から見て反時計回り）。$alpha = 0$で微分すると、3~つの生成子
  $ J_x = mat(0, 0, 0; 0, 0, -1; 0, 1, 0), quad J_y = mat(0, 0, 1; 0, 0, 0; -1, 0, 0), quad J_z = mat(0, -1, 0; 1, 0, 0; 0, 0, 0) $
  が得られます。たとえば$J_z (x, y, z) = (-y, x, 0)$で、これは外積$bold(e)_z times bold(r)$です。同じように、単位ベクトル$bold(n)$の向きの軸については$(bold(n) dot bold(J)) bold(v) = bold(n) times bold(v)$で、軸$bold(n)$のまわりの角$alpha$の回転は$R_(bold(n)) (alpha) = ee^(alpha bold(n) dot bold(J))$です（$bold(n) dot bold(J) = n_x J_x + n_y J_y + n_z J_z$）。
]

#step(4, [交換子を計算する])[
  生成子の交換子$[J_x, J_y] = J_x J_y - J_y J_x$を求めます。$J_a$をかけることは、外積$bold(e)_a times$をとることなので
  $ [J_x, J_y] bold(v) = bold(e)_x times (bold(e)_y times bold(v)) - bold(e)_y times (bold(e)_x times bold(v)) $
  です。外積の公式（#box[第4巻]#sym.wj;#box[第3節]）$bold(a) times (bold(b) times bold(v)) = bold(b) (bold(a) dot bold(v)) - bold(v) (bold(a) dot bold(b))$を2~つの項に使うと、$bold(v) (bold(a) dot bold(b))$の部分は打ち消し合い
  $ [J_x, J_y] bold(v) = bold(e)_y (bold(e)_x dot bold(v)) - bold(e)_x (bold(e)_y dot bold(v)) = (bold(e)_x times bold(e)_y) times bold(v) = bold(e)_z times bold(v) $
  です。最後の等号も、同じ公式から出ます。したがって
  $ [J_x, J_y] = J_z, quad [J_y, J_z] = J_x, quad [J_z, J_x] = J_y $
  です（あとの2~つも同じ計算です）。行列の積を直接計算しても確かめられます（確認問題4.2）。
]

#definition(title: [定義　リー代数])[
  生成子の1~次結合の集まりで、どの2~つの交換子も、またその集まりに入るものを、#strong[リー代数]（Lie algebra）と呼びます。基底の生成子$X_a$について
  $ [X_a, X_b] = sum_c f_(a b c) X_c $
  と書いたときの係数$f_(a b c)$を、構造定数と呼びます。空間の回転では$X_a = J_a$で、構造定数は$f_(a b c) = epsilon_(a b c)$です。

  $epsilon_(a b c)$は、$epsilon_(x y z) = epsilon_(y z x) = epsilon_(z x y) = 1$で、2~つの添字を入れかえると符号が変わり、同じ添字があると0になる記号です。
]

#readeq[
  - #strong[意味]：構造定数は、2~つの軸のまわりの小さな回転を、順番を変えて行ったときのずれが、どの軸のまわりの回転になるかを表します（ステップ5）。
  - #strong[確かめ]：平面の回転では、生成子が$G$だけで$[G, G] = 0$なので、構造定数は0で、群は可換です。
  - #strong[表現によらない]：同じ交換関係を満たす行列や演算子の組は、単位元の近くでは回転と同じかけ算をします（1~回転で元に戻るとは限りません。#box[第5・6節]）。
]

#part[交換関係の意味]

#step(5, [小さな回転を、順番を変えて組み合わせる])[
  $y$#sym.wj;軸のまわりに$-epsilon$、$x$#sym.wj;軸のまわりに$-epsilon$、$y$#sym.wj;軸のまわりに$epsilon$、$x$#sym.wj;軸のまわりに$epsilon$の順に回します（積では、#box[第1節]の約束どおり右の回転から先に行います）。

  順番を気にしなければ何もしない操作ですが、実際はどうでしょうか。$A = J_x$、$B = J_y$とし、$ee^(epsilon A) approx I + epsilon A + epsilon^2 A^2 slash 2$を$epsilon^2$の項まで使います。

  $ee^(epsilon A) ee^(epsilon B) ee^(-epsilon A) ee^(-epsilon B)$を展開すると、$epsilon$の項は$A + B - A - B = 0$です。$epsilon^2$の項は、それぞれの因子の2~乗の項$A^2 slash 2 + B^2 slash 2 + A^2 slash 2 + B^2 slash 2$と、2~つの因子から1~次ずつとった項
  $ A B - A^2 - A B - B A - B^2 + A B $
  を合わせたもので、$A B - B A$だけが残ります。したがって
  $ R_x (epsilon) R_y (epsilon) R_x (-epsilon) R_y (-epsilon) approx I + epsilon^2 [J_x, J_y] = I + epsilon^2 J_z approx R_z (epsilon^2) $
  です。$z$#sym.wj;軸のまわりに$epsilon^2$だけ回る操作が残ります。$epsilon = 10 degree$（0.175 rad）なら、残る回転は約$0.0305$~rad、つまり$1.75 degree$で、正確な計算の値$1.74 degree$とよく合います（図4.2）。
]

#zu("4.2", fig42, [$R_x (epsilon) R_y (epsilon) R_x (-epsilon) R_y (-epsilon)$で残る回転の角。小さな$epsilon$では、交換子から出した$epsilon^2$（橙の破線）と正確な値（青）が一致し、$epsilon$を増やすと少しずつずれる。])

#step(6, [角運動量の交換関係とのつながり])[
  #box[第41巻]の回転演算子$hat(R)_(bold(n)) (alpha) = ee^(-ii alpha bold(n) dot hat(bold(L)) slash ℏ)$を、$R_(bold(n)) (alpha) = ee^(alpha bold(n) dot bold(J))$とくらべると、$J_a$の役をしているのは$-ii hat(L)_a slash ℏ$です。状態を回す演算子の積は回転の積と同じ規則に従う（表現をつくる）ので、ステップ5の4~つの回転の積は、演算子でも$hat(R)_z (epsilon^2)$になります。両辺の$epsilon^2$の項をくらべると
  $ [-(ii hat(L)_x) / ℏ, -(ii hat(L)_y) / ℏ] = -1 / ℏ^2 [hat(L)_x, hat(L)_y] = -(ii hat(L)_z) / ℏ $
  で、$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$になります。#box[第14巻]のポアソン括弧$\{L_x, L_y\} = L_z$も、同じ構造定数$epsilon_(a b c)$をもちます。
]

#theorem(title: [回転のリー代数])[
  空間の回転の生成子は、何を回す表現でも、同じ構造定数$epsilon_(a b c)$の交換関係を満たします。量子力学で、回転を$ee^(-ii alpha bold(n) dot hat(bold(J)) slash ℏ)$と書くと
  $ [hat(J)_a, hat(J)_b] = ii ℏ sum_c epsilon_(a b c) hat(J)_c $
  です。角運動量の交換関係は、回転の群のかけ算の、単位元の近くの部分です。
]

#example("read-4",split:false,title: [平行移動は可換])[
  波動関数を$bold(a)$だけ平行移動する演算子は$ee^(-ii bold(a) dot hat(bold(p)) slash ℏ)$です（#box[第41巻]#sym.wj;#box[第10節]）。生成子$-ii hat(p)_a slash ℏ$どうしは交換する（$[hat(p)_x, hat(p)_y] = 0$）ので、構造定数はすべて0です。

  ステップ5と同じ計算で、ずれは0になり、東へ進んでから北へ進んでも、北へ進んでから東へ進んでも、同じ場所に着きます。

  ところが回転と平行移動は交換しません。$hat(L)_z = hat(x) hat(p)_y - hat(y) hat(p)_x$と$[hat(x), hat(p)_x] = ii ℏ$から
  $ [hat(L)_z, hat(p)_x] = [hat(x), hat(p)_x] hat(p)_y = ii ℏ hat(p)_y $
  で、回すと、平行移動の向きが変わることを表しています。
]

#stuck[
  #qa(
    [$ee^A ee^B$は、$A$と$B$が交換しないと、一般には$ee^(A + B)$と異なります。それでも、生成子と交換子から単位元の近くでの積が決まるのはなぜですか。],
    [$ee^A ee^B$を展開すると、$ee^(A + B + [A, B] slash 2 + dots.c)$の形に書け、指数の中の「$dots.c$」も、すべて交換子を重ねたもの（$[A, [A, B]]$など）になります（この巻では導きません。深追い注意）。$epsilon^2$の項までなら、両辺を展開して確かめられます。生成子と交換子がわかれば、単位元の近くの積はすべて決まります。],
  )
]

#misread[
  「角運動量の交換関係は、$bold(r) times bold(p)$から計算したときだけ成り立つ」は誤りです。交換関係は回転の群の性質なので、$bold(r) times bold(p)$では書けないスピン（#box[第42巻]）の演算子も、同じ交換関係を満たします。
]

#summary[連続な群の元は生成子の指数関数で書け、交換子がリー代数をつくります。\ 回転の生成子は、角運動量と同じ交換関係を満たします。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  $G$は平面で反時計回りに$90 degree$#sym.wj;回す行列、$J_z bold(v)=bold(e)_z times bold(v)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　平面の回転の式$ee^(theta G) = I cos theta + G sin theta$から$ee^(pi G)$と$ee^(2 pi G)$を求め、角$theta$を偏角とする単位円のどの点にあたるかを答えなさい。],
    [(2)　$J_z^3 = -J_z$を確かめ、$ee^(alpha J_z) = I + J_z sin alpha + J_z^2 (1 - cos alpha)$が$R_z (alpha)$になることを示しなさい。],
    [(3)　$A$と$B$が交換すれば$ee^A ee^B = ee^(A + B)$です。これを使って、$R(theta_1) R(theta_2) = R(theta_1 + theta_2)$を説明しなさい。],
  )
]

#exercise("s4.2", [4.2])[
  回転の生成子を$J_a bold(v)=bold(e)_a times bold(v)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　行列の積を直接計算して、$[J_x, J_y] = J_z$と$[J_y, J_z] = J_x$を確かめなさい。],
    [(2)　$(bold(n) dot bold(J)) bold(v) = bold(n) times bold(v)$を使い、2~つの単位ベクトル$bold(m)$、$bold(n)$について$[bold(m) dot bold(J), bold(n) dot bold(J)] = (bold(m) times bold(n)) dot bold(J)$を示しなさい。],
    [(3)　$[J_x, [J_y, J_z]] + [J_y, [J_z, J_x]] + [J_z, [J_x, J_y]] = 0$（#box[第14巻]#sym.wj;#box[第4節]のポアソン括弧と同じ形の、ヤコビの恒等式）を確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  小さな回転の組み合わせを、数と演算子で調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$epsilon = 5 degree$のとき、積$R_x (epsilon) R_y (epsilon) R_x (-epsilon) R_y (-epsilon)$に2~次まで残る$z$#sym.wj;軸のまわりの回転の角を、度で見積もりなさい。],
    [(2)　量子力学の回転演算子で、$hat(R)_x (epsilon) hat(R)_y (epsilon) hat(R)_x (-epsilon) hat(R)_y (-epsilon) approx 1 - ii epsilon^2 hat(L)_z slash ℏ$を、交換関係から示しなさい。],
    [(3)　平行移動の演算子を$hat(T)_x (a) = ee^(-ii a hat(p)_x slash ℏ)$、$hat(T)_y (b) = ee^(-ii b hat(p)_y slash ℏ)$とします。次の式が、近似なしで成り立つことを示しなさい。
    $ hat(T)_x (a) hat(T)_y (b) hat(T)_x (-a) hat(T)_y (-b) = 1 $],
  )
]

#deepdive[
  $ee^A ee^B$の指数を交換子で書く式は、ベイカー-キャンベル-ハウスドルフの公式と呼ばれます。特殊相対論のローレンツ変換の群でも、2~つの向きのブーストを順番を変えて組み合わせると、回転が残ります（トーマス歳差。#box[第50巻]#sym.wj;#box[第6節]「非相対論極限」）。

  リー代数は、素粒子の力を記述するゲージ理論の土台になります（#box[第57巻]#sym.wj;#box[第6節]「非可換ゲージ理論」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([平面と空間の回転を、生成子の指数関数で書ける], [ステップ1〜3、図4.1、定義（リー群）、確認問題4.1]),
  ([回転の生成子の交換子を計算し、構造定数を求められる], [ステップ4、定義（リー代数）、式を読む、確認問題4.2]),
  ([小さな回転のずれを求め、角運動量の交換関係と結びつけられる], [ステップ5・6、図4.2、定理（回転のリー代数）、#study-ref("read-4")[解説例「平行移動は可換」]、手が止まりやすいところ、よくある誤解、確認問題4.3]),
)

#nextsec([第5節　SO(3)とSU(2)])[
  空間の回転の群SO(3)と、2~行2~列のユニタリ行列の群SU(2)が、同じリー代数をもつことを見ます。SU(2)の元は、1~回転で$-1$になるスピンの回り方を表します。
]
]
