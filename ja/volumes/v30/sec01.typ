#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：4元ベクトルA = (5, 3, 0, 0)をSの時空図に矢印でかく。β = 0.6のS′の軸（ct′軸x = 0.6 ct、x′軸ct = 0.6 x）と、
// 双曲線(ct)² − x² = 16。矢印はct′軸の上にあり、S′での成分は(4, 0)。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.3, 0), (6.4 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 6.6 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.45 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 6.65 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  for k in (1, 2, 3, 4, 5, 6) {
    line((k * s, -0.06), (k * s, 0.06), stroke: st)
    content((k * s, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#k])
    line((-0.06, k * s), (0.06, k * s), stroke: st)
    content((-0.12, k * s), anchor: "east", lab(size: 8pt, fill: c.sub)[#k])
  }
  // S′の軸
  line((0, 0), (3.84 * s, 6.4 * s), stroke: (paint: c.green, thickness: 0.9pt))
  content((3.84 * s + 0.05, 6.4 * s), anchor: "south-west", lab(size: 8pt, fill: c.green)[$c t'$])
  line((0, 0), (6.4 * s, 3.84 * s), stroke: (paint: c.green, thickness: 0.9pt))
  content((6.4 * s + 0.05, 3.84 * s), anchor: "west", lab(size: 8pt, fill: c.green)[$x'$])
  // 双曲線(ct)² − x² = 16
  curve(q => (q * s, calc.sqrt(16 + q * q) * s), 0, 4.75, stroke: (paint: c.purple, thickness: 0.9pt, dash: "dashed"))
  content((4.75 * s + 0.1, calc.sqrt(16 + 4.75 * 4.75) * s - 0.05), anchor: "west", lab(size: 8pt, fill: c.purple)[$(c t)^2 - x^2 = 16$])
  // 成分の点線
  line((3 * s, 5 * s), (0, 5 * s), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((3 * s, 5 * s), (3 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  // 矢印A
  arr((0, 0), (3 * s, 5 * s), color: c.orange, w: 1.6pt, s: 0.6)
  content((3 * s + 0.08, 5 * s - 0.1), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$A$])
  content((3.4 * s, 4.0 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[S′では$(4, 0)$])
})

#opener(no: 1, title: [4元ベクトル], subtitle: [ローレンツ変換で、時空の変位と同じように変わる4つの量])

#goals(time: [80〜100分],
  [ローレンツ変換で時空の変位と同じように変わる量として#strong[4元ベクトル]を定義し、その成分を変換できる],
  [ミンコフスキー計量で#strong[添字の上げ下げ]をし、#strong[和の規約]を使って、内積$A_mu B^mu$がどの慣性系でも同じであることを示せる],
  [2つの添字をもつ#strong[4元テンソル]の変わり方を、第13巻の2階のテンソルと比べて説明できる],
)

#prereq[第29巻第3・5・6節（ローレンツ変換、時空図、不変間隔、ミンコフスキー計量）、第8巻第5・6節（行列式と逆行列）、第13巻第7節（2階のテンソル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

座標軸を回すと、加速度と力の成分は同じ規則で変わります。そのため、運動方程式$m bold(a) = bold(F)$は回転後も同じ形で書けます。

慣性系を変えたときにも、物理法則の形は変わらないはずです。これが第29巻で学んだ特殊相対性原理です。

では、どのような量を組み合わせれば、ローレンツ変換をしても同じ形の式が書けるでしょうか。

#recall(src: [第29巻第3・5・6節、第8巻第5・6節、第13巻第7節])[
  - 積の行列式は行列式の積です。行列式が0でない行列には逆行列があり、積の逆行列は逆の順にかけます。
  - ローレンツ変換（第29巻第3節）：S′がSに対して$x$軸の向きに速さ$V$で動くとき、$beta = V \/ c$、$gamma = 1 \/ sqrt(1 - beta^2)$として、変換は次の式です。
    $ c Delta t' = gamma (c Delta t - beta Delta x), quad Delta x' = gamma (Delta x - beta c Delta t), quad Delta y' = Delta y, quad Delta z' = Delta z $
  - 時空図（第29巻第5節）：S′の$c t'$軸は直線$x = beta c t$、$x'$軸は直線$c t = beta x$で、$c t'$軸の目盛り$a$は、双曲線$(c t)^2 - x^2 = a^2$との交点です。
  - 不変間隔とミンコフスキー計量（第29巻第6節）：座標の差を並べたたてベクトルを$Delta bold(X)$とすると
    $ Delta s^2 = -(c Delta t)^2 + Delta x^2 + Delta y^2 + Delta z^2 = Delta bold(X)^upright(T) eta Delta bold(X), quad eta = op("diag")(-1, 1, 1, 1) $
    はどの慣性系でも同じで、ローレンツ変換$Lambda$は$Lambda^upright(T) eta Lambda = eta$を満たします。
  - 2階のテンソル（第13巻第7節）：座標軸の回転でベクトルの成分が$bold(a)' = R bold(a)$と変わるとき、$T'_(i j) = sum_(k, l) R_(i k) R_(j l) T_(k l)$（行列で$T' = R T R^upright(T)$）と変わる、9つの成分をもつ量です。
]

#part[4元ベクトル]

#step(1, [成分に番号をつける])[
  できごとの座標の差を、番号をつけて$Delta x^0 = c Delta t$、$Delta x^1 = Delta x$、$Delta x^2 = Delta y$、$Delta x^3 = Delta z$と書き、まとめて$Delta x^mu$と表します。右上の$mu$は#emph[添字]で、べき乗ではありません。

  ギリシャ文字の添字は0〜3、ローマ文字の添字は1〜3を動きます。ローレンツ変換は、4行4列の行列$Lambda$の成分を$Lambda^mu""_nu$（$mu$行$nu$列）と書いて
  $ Delta x'^mu = sum_(nu = 0)^3 Lambda^mu""_nu Delta x^nu, quad (Lambda^mu""_nu) = mat(gamma, -gamma beta, 0, 0; -gamma beta, gamma, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1) $
  です。空間の座標軸を回すと、運動の向きを$x$軸にそろえられます。この巻では、軸の回転も、回転と上の変換を組み合わせたものもローレンツ変換に含めます。

  どれも$Lambda^upright(T) eta Lambda = eta$を満たします。回転は、左上が1、右下が回転の行列$R$の$Lambda = op("diag")(1, R)$です。$R^upright(T) R$が単位行列なので、$Lambda^upright(T) eta Lambda = op("diag")(-1, R^upright(T) R) = eta$です。

  2つの変換を続けて行っても計量が変わらないことは、積を転置すると行列の順序が逆になることからわかります。
  $ (Lambda_1 Lambda_2)^upright(T) eta Lambda_1 Lambda_2 = Lambda_2^upright(T) (Lambda_1^upright(T) eta Lambda_1) Lambda_2 = Lambda_2^upright(T) eta Lambda_2 = eta $
]

#definition(title: [定義　4元ベクトル])[
  慣性系ごとに4つの成分$A^mu$（$mu = 0, 1, 2, 3$）をもち、慣性系を変えると、変位$Delta x^mu$と同じ式
  $ A'^mu = sum_(nu = 0)^3 Lambda^mu""_nu A^nu $
  で変わる量を、#strong[4元ベクトル]（four-vector）と呼びます。$A^0$を時間成分、$A^1$、$A^2$、$A^3$を空間成分と呼びます。
]

#readeq[
  - #strong[意味]：3次元のベクトルが「回転で座標と同じように変わる3つの数」だったように、4元ベクトルは「ローレンツ変換で時空の変位と同じように変わる4~つの数」です。
  - #strong[足し算]：変わり方が1次式なので、和や不変な数倍も4元ベクトルです。
  - #strong[単位]：$Lambda$の成分は単位のない数なので、4つの成分は同じ単位をもちます。
  - #strong[時空図]：4元ベクトルは、時空図の矢印として、どの慣性系にもよらずにかけます。慣性系によって変わるのは、矢印の成分の読み方です（図1.1）。
]

#zu("1.1", fig11, [4元ベクトル$A^mu = (5, 3, 0, 0)$を、Sの時空図に矢印でかいたもの（$c t$と$x$の成分だけをかく）。Sでの成分は$(5, 3)$だが、$beta = 0.6$のS′（緑の軸）では、矢印は$c t'$軸にそっていて、成分は$(4, 0)$になる。矢印の先は、どちらの系で見ても双曲線$(c t)^2 - x^2 = 16$（紫の破線）の上にある。])

#step(2, [不変な内積])[
  2つの4元ベクトル$A^mu$、$B^mu$から、不変間隔と同じ形の数
  $ A dot B = -A^0 B^0 + A^1 B^1 + A^2 B^2 + A^3 B^3 = bold(A)^upright(T) eta bold(B) $
  を作ります。$bold(A)$と$bold(B)$は成分を縦に並べた列ベクトルです。別の慣性系での内積に$bold(A)' = Lambda bold(A)$と$bold(B)' = Lambda bold(B)$を代入すると
  $ bold(A)'^upright(T) eta bold(B)' = bold(A)^upright(T) (Lambda^upright(T) eta Lambda) bold(B) = bold(A)^upright(T) eta bold(B) $
  となり、$A dot B$は変わりません。$A^mu = B^mu = Delta x^mu$なら、この内積は不変間隔$Delta s^2$です。零ベクトルを除き、$A dot A$が負なら時間的、正なら空間的、0なら光的と呼びます。
]

#part[添字の上げ下げと和の規約]

#step(3, [添字を下げる])[
  $eta$の成分を$eta_(mu nu)$（$eta_(0 0) = -1$、$eta_(1 1) = eta_(2 2) = eta_(3 3) = 1$、ほかは0）と書きます。4元ベクトル$A^mu$から
  $ A_mu = sum_(nu = 0)^3 eta_(mu nu) A^nu, quad "つまり" quad A_0 = -A^0, quad A_i = A^i $
  を作ります。すると、内積は$A dot B = sum_mu A_mu B^mu$と、マイナスを書かずに表せます。逆に戻すときは、$eta$の逆行列の成分$eta^(mu nu)$を使って$A^mu = sum_nu eta^(mu nu) A_nu$です。

  $eta$の逆行列は$eta$自身なので、$eta^(mu nu)$も対角に$-1, 1, 1, 1$が並びます。
]

#definition(title: [定義　添字の上げ下げ])[
  上つき添字の成分$A^mu$から$A_mu = sum_nu eta_(mu nu) A^nu$を作ることを#strong[添字を下げる]、下つき添字の成分から$A^mu = sum_nu eta^(mu nu) A_nu$に戻すことを#strong[添字を上げる]と呼び、合わせて#strong[添字の上げ下げ]（raising and lowering indices）と呼びます。

  計量の符号が$(-, +, +, +)$なので、下げると時間成分だけ符号が変わります。
]

#step(4, [和の記号を省く])[
  これまで和をとった添字は、同じ項の上と下に1回ずつ現れました。たとえば$Lambda^mu""_nu A^nu$では$nu$がその添字です。これを目印に、和の記号を省きます。
  - 1つの項の中で、同じ添字が上と下に1回ずつ現れたら、その添字について0から3まで足すものとし、$sum$を書きません（和をとる添字）。
  - 和をとらない添字（自由な添字）は、等号の両辺と、足し合わせる各項に、同じ文字が同じ位置（上つきか下つきか）で現れなければなりません。
  - 1つの項の中に、同じ添字が3回以上現れてはいけません。和をとる添字の名前は、自由にかえてかまいません。

  この約束で、変換、添字を下げる式、内積は
  $ A'^mu = Lambda^mu""_nu A^nu, quad A_mu = eta_(mu nu) A^nu, quad A dot B = A_mu B^mu = eta_(mu nu) A^mu B^nu $
  と書けます。
]

#definition(title: [定義　和の規約])[
  同じ項の上と下に1回ずつ現れた添字について、和の記号を省く約束を#strong[和の規約]（summation convention）と呼びます。ギリシャ文字なら0〜3、空間を表すローマ文字なら1〜3の範囲で足します。
]

#example("read-1",split:false,title: [内積が変わらないことを数で確かめる])[
  $A^mu = (5, 3, 0, 0)$、$B^mu = (2, 1, 1, 0)$とします。$A_mu = (-5, 3, 0, 0)$なので
  $ A_mu B^mu = (-5) times 2 + 3 times 1 + 0 times 1 + 0 = -7 $
  です。$beta = 0.60$（$gamma = 1.25$）のS′では
  $ A'^mu = (1.25 (5 - 0.60 times 3), thin 1.25 (3 - 0.60 times 5), 0, 0) = (4, 0, 0, 0) $
  $ B'^mu = (1.25 (2 - 0.60 times 1), thin 1.25 (1 - 0.60 times 2), 1, 0) = (1.75, -0.25, 1, 0) $
  で、$A'_mu B'^mu = -4 times 1.75 + 0 = -7$です。成分は変わっても、内積は変わりません。
]

#part[4元テンソル]

#step(5, [2つの添字をもつ量])[
  第13巻の2階のテンソルは、添字ごとに回転の行列が1つずつかかる量でした。同じように、16個の成分$T^(mu nu)$をもち、添字ごとに$Lambda$が1つずつかかって
  $ T'^(mu nu) = Lambda^mu""_rho Lambda^nu""_sigma T^(rho sigma) quad (" 行列で " T' = Lambda T Lambda^upright(T)) $
  と変わる量を考えます。たとえば、2つの4元ベクトルの成分の積$T^(mu nu) = A^mu B^nu$は、$A'^mu B'^nu = Lambda^mu""_rho A^rho Lambda^nu""_sigma B^sigma$なので、この形で変わります。

  添字は、ベクトルと同じように$eta$で上げ下げできます（$T^mu""_nu = T^(mu alpha) eta_(alpha nu)$など）。
]

#definition(title: [定義　4元テンソル])[
  16個の成分$T^(mu nu)$をもち、慣性系を変えると$T'^(mu nu) = Lambda^mu""_rho Lambda^nu""_sigma T^(rho sigma)$と変わる量を、（2~階の）#strong[4元テンソル]（four-tensor）と呼びます。
]

#readeq[
  - #strong[和の規約で読む]：右辺では$rho$と$sigma$がそれぞれ上と下に1回ずつ現れるので、どちらも0から3まで足します。自由な添字$mu$、$nu$は、両辺で同じです。
  - #strong[内積に戻す]：$T^(mu nu) = A^mu B^nu$の添字2つを$eta_(mu nu)$で組み合わせると、$eta_(mu nu) T^(mu nu) = A_nu B^nu$で、不変な数になります。添字を組み合わせて消すと、変わらない量が作れます。
]

#stuck[
  #qa(
    [上つき添字と下つき添字は、時間成分の符号のほかに何が違うのですか。],
    [変わり方が違います。$A_0 = -A^0$、$A_1 = A^1$を使うと
    $ A'_0 = -A'^0 = -gamma (A^0 - beta A^1) = gamma (A_0 + beta A_1), quad A'_1 = gamma (A_1 + beta A_0) $
    なので、下つき添字の成分は、$beta$の符号を逆にした行列で変わります。上と下の変わり方が打ち消し合うので、$A_mu B^mu$が変わらないのです。],
  )
  #qa(
    [$A^2$と書くと、2乗と区別がつきません。],
    [添字が出てくる式では、2乗は$(A^2)^2$のように、かっこをつけて書きます。$mu$などの文字の添字なら、混乱は起きません。],
  )
]

#misread[
  「$A^mu B^mu$と書いても和をとってよい」は誤りです。上つき添字どうしの和$sum_mu A^mu B^mu$は、慣性系によって値が変わります。

  #study-ref("read-1")[解説例「内積が変わらないことを数で確かめる」]の$A$、$B$では、Sで$5 times 2 + 3 times 1 = 13$、S′で$4 times 1.75 + 0 = 7$です。和は、上と下の組にだけとります。
]

#summary[4元ベクトルは、ローレンツ変換で時空の変位と同じように変わる量です。\ 添字を下げて$A_mu B^mu$と組むと、どの慣性系でも同じ値になります。]

#exercise("E1-0", [直交する矢印を別の系で見る],kind:[例題])[
慣性系$S$で、4元ベクトル$A^mu=(5,4,0,0)$と$B^mu=(b,5,2,0)$が直交しています。計量は$op("diag")(-1,1,1,1)$です。$b$を求め、$S$に対して$+x$向きに$0.80c$で動く慣性系$S'$で両者の成分を求めてください。直交することはどの成分からわかりますか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  4元ベクトル$A^mu = (3, 1, 0, 2)$があります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$A_mu$と$A_mu A^mu$を求めなさい。],
    [(2)　$x$軸の向きに$beta = 0.80$で動くS′での成分$A'^mu$を求め、$A'_mu A'^mu$が(1)と同じであることを確かめなさい。],
  )
]

#exercise("s1.2", [1.2])[
  和の規約で読みます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$eta_(mu nu) A^mu B^nu$を、和の記号を使わずに成分で書き出しなさい。],
    [(2)　$delta^mu""_nu$を、$mu = nu$なら1、ほかは0の数とします。$delta^mu""_nu A^nu$は何に等しいですか。],
    [(3)　次の式のうち、和の規約として正しくないものをすべて選び、理由を答えなさい。(a) $A^mu B_mu C_mu$　(b) $A_mu = B^mu$　(c) $T^(mu nu) A_nu = B^mu$　(d) $A_mu B^mu = C^nu D_nu$　(e) $A^mu + B_mu$],
  )
]

#exercise("s1.3", [1.3])[
  第13巻で扱った回転行列は$R R^upright(T) = I$を満たすため、単位行列を回転しても$R I R^upright(T) = I$です。

  $eta^(mu nu)$の16個の数（対角に$-1, 1, 1, 1$）を、上つき添字2つの4元テンソルとみて、同じことを確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x$軸の向きのローレンツ変換で、$c t$と$x$の部分の行列の積$Lambda eta Lambda^upright(T)$を計算し、成分が変わらないことを確かめなさい。],
    [(2)　$Lambda^upright(T) eta Lambda = eta$から、一般に$Lambda eta Lambda^upright(T) = eta$を導きなさい（$eta^(-1) = eta$を使いなさい）。],
  )
]

#deepdive[
  上つき添字と下つき添字の成分の変わり方の違いは、第47巻で、一般の座標変換に広げて「反変」「共変」として整理します。

  また、時空の座標の微分$partial \/ partial x^mu$が下つき添字の成分として変わることは、第31巻第1節「4元電流」で、電荷と電流を4元ベクトルにまとめるときに示します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([4元ベクトルを定義し、成分を変換できる], [ステップ1、定義（4元ベクトル）、式を読む、図1.1、確認問題1.1]),
  ([添字の上げ下げと和の規約を使い、内積が変わらないことを示せる], [ステップ2〜4、定義（添字の上げ下げ、和の規約）、#study-ref("read-1")[解説例「内積が変わらないことを数で確かめる」]、手が止まりやすいところ、よくある誤解、確認問題1.1・1.2]),
  ([4元テンソルの変わり方を説明できる], [ステップ5、定義（4元テンソル）、式を読む、確認問題1.3、第8巻第5・6節]),
)

#nextsec([第2節　4元速度と4元運動量])[
  時空の変位を、どの慣性系でも同じ固有時で割ると、物体の動きを表す4元ベクトルができます。そこから、相対論の運動量を作ります。
]
]
