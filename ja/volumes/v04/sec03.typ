#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
#let P3(x, y, z) = (x + 0.45 * y, z + 0.32 * y)

// 図3.1：右手系。x から y へ回す向きに右ねじを回すと、ねじは z の向きに進む
#let fig31 = cetz.canvas(length: 1.4cm, {
  import cetz.draw: *
  let axis(q, l, an, col) = {
    line(P3(0, 0, 0), P3(..q), stroke: (paint: col, thickness: 1.1pt), mark: (end: "stealth", fill: col, scale: 0.5))
    content(P3(..q), anchor: an, lab(size: 9pt, fill: col, l))
  }
  axis((2.0, 0, 0), [$x$], "west", c.blue)
  axis((0, 2.4, 0), [$y$], "south-west", c.orange)
  axis((0, 0, 1.9), [$z$], "south", c.red)
  let pts = range(0, 21).map(i => { let a = 90deg * i / 20; P3(1.0 * calc.cos(a), 1.0 * calc.sin(a), 0) })
  line(..pts, stroke: (paint: c.green, thickness: 1.0pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((P3(0.707, 0.707, 0).at(0) + 0.1, P3(0.707, 0.707, 0).at(1) + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.green)[$x$ から $y$ へ回す])
  content(P3(0, 0, 1.2), anchor: "east", lab(size: 8pt, fill: c.red)[ねじが進む向き#h(3pt)])
})

// 図3.2：外積の大きさは、平行四辺形の面積。向きは両方に垂直で、右ねじの進む向き
#let Q3(x, y, z) = (x + 0.6 * y, z + 0.5 * y)
#let fig32 = cetz.canvas(length: 1.4cm, {
  import cetz.draw: *
  let A = (2.8, 0, 0)
  let B = (1.0, 2.2, 0)
  let S = (A.at(0) + B.at(0), A.at(1) + B.at(1), 0)
  line(Q3(0, 0, 0), Q3(..A), Q3(..S), Q3(..B), close: true, fill: c.blue-l, stroke: none)
  line(Q3(..A), Q3(..S), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(Q3(..B), Q3(..S), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(Q3(0, 0, 0), Q3(..A), stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  line(Q3(0, 0, 0), Q3(..B), stroke: (paint: c.orange, thickness: 1.3pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  line(Q3(0, 0, 0), Q3(0, 0, 2.0), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  line(Q3(..B), Q3(B.at(0), 0, 0), stroke: (paint: c.green, thickness: 0.8pt, dash: "dashed"))
  // θ：A から B へ回す向きの弧（面の中の弧を、斜めから見た形で描く）
  let thB = calc.atan2(B.at(0), B.at(1))
  let arcp = range(0, 25).map(i => { let a = thB * i / 24; Q3(0.55 * calc.cos(a), 0.55 * calc.sin(a), 0) })
  line(..arcp, stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content(Q3(0.72 * calc.cos(thB / 2), 0.72 * calc.sin(thB / 2), 0), anchor: "west", lab(size: 8.5pt)[$theta$])
  content(Q3(1.6, 0, 0), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$bold(A)$])
  content(Q3(0.5, 1.1, 0), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[$bold(B)$#h(2pt)])
  content(Q3(0, 0, 2.0), anchor: "west", lab(size: 8.5pt, fill: c.red)[#h(3pt)$bold(A) times bold(B)$])
  content((Q3(1.0, 1.4, 0).at(0) + 0.12, Q3(1.0, 1.4, 0).at(1)), anchor: "west", lab(size: 8pt, fill: c.green)[$|bold(B)| sin theta$])
  content((3.9, 0.8), anchor: "center", lab(size: 8pt, fill: c.sub)[面積])
})

// 図3.3：スカラー三重積は、平行六面体の体積
#let fig33 = cetz.canvas(length: 1.4cm, {
  import cetz.draw: *
  let B = (2.4, 0, 0)
  let C = (0.3, 2.0, 0)
  let A = (0.5, 0.4, 1.6)
  let add(p, q) = (p.at(0) + q.at(0), p.at(1) + q.at(1), p.at(2) + q.at(2))
  let O = (0, 0, 0)
  let BC = add(B, C)
  let ds = (paint: c.sub, thickness: 0.5pt)
  line(Q3(..O), Q3(..B), Q3(..BC), Q3(..C), close: true, fill: c.blue-l, stroke: ds)
  for p in (O, B, BC, C) { line(Q3(..p), Q3(..add(p, A)), stroke: ds) }
  line(Q3(..A), Q3(..add(A, B)), Q3(..add(A, BC)), Q3(..add(A, C)), close: true, stroke: ds)
  line(Q3(..O), Q3(..B), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  line(Q3(..O), Q3(..C), stroke: (paint: c.orange, thickness: 1.2pt), mark: (end: "stealth", fill: c.orange, scale: 0.5))
  line(Q3(..O), Q3(..A), stroke: (paint: c.green, thickness: 1.2pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  // 高さ：A の先から底面へ下ろした垂線（足は底面の平行四辺形の中にある）
  line(Q3(..A), Q3(A.at(0), A.at(1), 0), stroke: (paint: c.red, thickness: 1.0pt, dash: "dashed"))
  circle(Q3(A.at(0), A.at(1), 0), radius: 0.03, fill: c.red, stroke: none)
  content(Q3(1.2, 0, 0), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$bold(B)$])
  content((Q3(0.21, 1.4, 0).at(0) + 0.05, Q3(0.21, 1.4, 0).at(1) - 0.04), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$bold(C)$])
  content((Q3(0.25, 0.2, 0.8).at(0) - 0.06, Q3(0.25, 0.2, 0.8).at(1)), anchor: "east", lab(size: 8.5pt, fill: c.green)[$bold(A)$])
  content((Q3(..A).at(0) + 0.06, Q3(..A).at(1) - 0.55), anchor: "west", lab(size: 8pt, fill: c.red)[高さ])
})

#opener(no: 3, title: [外積], subtitle: [2つのベクトルに垂直で、平行四辺形の面積を表すベクトル])

#goals(time: [70〜90分],
  [座標軸の向きの決まり（#strong[右手系]）を説明し、#strong[外積]を成分で計算できる],
  [外積が2つのベクトルに直交し、大きさが平行四辺形の面積 $|bold(A)| |bold(B)| sin theta$ になることを示せる],
  [#strong[スカラー三重積]で平行六面体の体積を求め、#strong[ベクトル三重積]の公式を使える],
)

#prereq[第1節（成分、基本ベクトル、単位ベクトル）、第2節（内積、直交、なす角、ある向きの成分）、高校の数学「三角形の面積」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ドアを開けるとき、取っ手を押す力が同じでも、ちょうつがいから遠いところを、ドアの面に垂直に押すほど、楽に回せます。

回すはたらきは、力の大きさと、ちょうつがいの軸から押す点までの距離と、力の向きが「軸から押す点への向き」とどれだけずれているかで決まります。

そして、ドアは、力の向きにも「軸から押す点への向き」にも垂直な軸（ちょうつがいの軸）のまわりに回ります。

また、空間の中の小さな面は、面積と「どちらを向いているか」の両方で表したくなります。

どちらの場面でも、2つのベクトルから、両方に垂直なベクトルを作る必要があります。それが外積です。この節では、外積を成分で定義し、その向きと大きさの意味を確かめます。

#recall(src: [第1・2節、高校の数学])[
  - 成分と基本ベクトル（第1節）：$bold(A) = (A_x, A_y, A_z) = A_x bold(e)_x + A_y bold(e)_y + A_z bold(e)_z$。
  - 内積（第2節）：$bold(A) dot bold(B) = A_x B_x + A_y B_y + A_z B_z = |bold(A)| |bold(B)| cos theta$ です（$theta$ は $bold(A)$ と $bold(B)$ のなす角で、$0 <= theta <= pi$）。内積が0なら直交します。
  - ある向きの成分（第1・2節）：$bold(B)$ の、単位ベクトル $hat(bold(n))$ の向きの成分は $bold(B) dot hat(bold(n))$ です。零ベクトルでない $bold(N)$ を大きさで割った $bold(N) \/ abs(bold(N))$ は、$bold(N)$ と同じ向きの単位ベクトルです。
  - 三角形の面積（高校の数学）：2辺の長さが $a$、$b$、そのあいだの角が $theta$ の三角形の面積は $(1 \/ 2) a b sin theta$ です。
]

#part[座標軸の向きと、外積の定義]

#step(1, [座標軸の向きを決める])[
  $x$ 軸と $y$ 軸を互いに垂直に決めても、その両方に垂直な $z$ 軸の正の向きは、「上」と「下」の2通りにとれます。そこで、どちらにとるかの決まりを1つ決めておきます。
]

#definition(title: [定義　右手系])[
  $x$ 軸の正の向きから $y$ 軸の正の向きへ、$90 degree$ 回す向きに右ねじを回したとき、ねじが進む向きを $z$ 軸の正の向きにとる座標軸を、#strong[右手系]（right-handed system）と呼びます（図3.1）。

  右手の親指を $x$、人さし指を $y$ に向けると、中指が $z$ の向きになります。このシリーズの座標軸は、いつも右手系です。
]

#zu("3.1", fig31, [右手系。$x$ 軸（青）から $y$ 軸（橙）へ回す向き（緑）に右ねじを回すと、ねじは $z$ 軸（赤）の向きに進む。])

#step(2, [両方に垂直なベクトルを作る])[
  $bold(A)$、$bold(B)$ の両方に垂直なベクトル $bold(C)$ を探します。次の3つの数を成分とするベクトルを考えます。
  $ bold(C) = (A_y B_z - A_z B_y, quad A_z B_x - A_x B_z, quad A_x B_y - A_y B_x) $
  $bold(A)$ との内積を計算すると
  $ bold(A) dot bold(C) = A_x A_y B_z - A_x A_z B_y + A_y A_z B_x - A_y A_x B_z + A_z A_x B_y - A_z A_y B_x = 0 $
  で、6つの項が2つずつ打ち消し合います。同じように $bold(B) dot bold(C) = 0$ です。$bold(C)$ は、$bold(A)$ にも $bold(B)$ にも直交しています。
]

#definition(title: [定義　外積])[
  2つのベクトル $bold(A)$、$bold(B)$ に対して
  $ bold(A) times bold(B) = (A_y B_z - A_z B_y, quad A_z B_x - A_x B_z, quad A_x B_y - A_y B_x) $
  で決まるベクトルを、$bold(A)$ と $bold(B)$ の#strong[外積]（cross product、vector product）と呼びます。内積と違って、外積はベクトルです。
]

成分の式は、$x arrow y arrow z arrow x$ の順にまわして覚えます。$x$ 成分は「$y$ と $z$」から $A_y B_z - A_z B_y$、$y$ 成分は「$z$ と $x$」から $A_z B_x - A_x B_z$、$z$ 成分は「$x$ と $y$」から $A_x B_y - A_y B_x$ です。

#part[外積の大きさと向き]

#step(3, [大きさは、平行四辺形の面積])[
  $|bold(A) times bold(B)|^2$ は、外積の3つの成分の2乗の和です。展開すると
  $ |bold(A) times bold(B)|^2 = &A_y^2 B_z^2 + A_z^2 B_y^2 + A_z^2 B_x^2 + A_x^2 B_z^2 + A_x^2 B_y^2 + A_y^2 B_x^2 \
    &- 2 (A_y A_z B_y B_z + A_z A_x B_z B_x + A_x A_y B_x B_y) $
  です。いっぽう、$|bold(A)|^2 |bold(B)|^2$ を展開した9つの項から $(bold(A) dot bold(B))^2$ を引くと、$A_x^2 B_x^2$ のように添字がそろった3つの項は消し合い、上と同じ6つの項と、$(bold(A) dot bold(B))^2$ から出る $-2 A_x A_y B_x B_y$ のような3つの項が残ります。したがって
  $ |bold(A) times bold(B)|^2 = |bold(A)|^2 |bold(B)|^2 - (bold(A) dot bold(B))^2 $
  第2節の定理から $bold(A) dot bold(B) = |bold(A)| |bold(B)| cos theta$ なので、右辺は
  $ |bold(A)|^2 |bold(B)|^2 (1 - cos^2 theta) = |bold(A)|^2 |bold(B)|^2 sin^2 theta $
  です。$0 <= theta <= pi$ では $sin theta >= 0$ なので
  $ |bold(A) times bold(B)| = |bold(A)| |bold(B)| sin theta $
  です。これは、$bold(A)$ を底辺、$|bold(B)| sin theta$ を高さとする平行四辺形の面積で（図3.2）、「思い出そう」の三角形の面積 $(1 \/ 2) |bold(A)| |bold(B)| sin theta$ の2倍です。
]

#step(4, [向きは、右ねじの進む向き])[
  基本ベクトルで計算すると
  $ bold(e)_x times bold(e)_y = (0 dot 0 - 0 dot 1, quad 0 dot 0 - 1 dot 0, quad 1 dot 1 - 0 dot 0) = (0, 0, 1) = bold(e)_z $
  です。右手系では、$bold(e)_x$ を $bold(e)_y$ のほうへ回す向きに右ねじを回すと、ねじは $bold(e)_z$ の向きに進みます。

  一般の $bold(A)$、$bold(B)$ でも、$bold(A)$ を $bold(B)$ のほうへ（角 $theta$ だけ）回す向きに右ねじを回したとき、ねじの進む向きが $bold(A) times bold(B)$ の向きです。

  外積も右ねじの進む向きも、$bold(A)$ と $bold(B)$ が作る面に垂直な2つの向きのどちらかです。$bold(A)$ と $bold(B)$ を $bold(e)_x$、$bold(e)_y$ から、平行にならないように少しずつ動かしていっても、どちらの向きも急に反対へ飛ぶことはありません。

  だから、はじめに一致していた2つの向きは、ずっと一致したままです。
]

#zu("3.2", fig32, [$bold(A)$（青）と $bold(B)$（橙）が作る平行四辺形。底辺 $|bold(A)|$、高さ $|bold(B)| sin theta$（緑）で、面積が $|bold(A) times bold(B)|$。$bold(A) times bold(B)$（赤）は面に垂直で、$bold(A)$ から $bold(B)$ へ回す右ねじの進む向き。])

#readeq[
  - #strong[意味]：大きさは、2つのベクトルが作る平行四辺形の面積で、向きは、その面に垂直な向きのうち右ねじの進む向きです。
  - #strong[符号]：入れかえると向きが逆になり、$bold(B) times bold(A) = -bold(A) times bold(B)$ です（成分の式の2つの項が入れかわります）。とくに $bold(A) times bold(A) = bold(0)$ です。
  - #strong[単位]：2つのベクトルの単位の積です。2つの変位（m）の外積なら $"m"^2$ で、面積の単位です。
  - #strong[確かめ]：$bold(A)$ と $bold(B)$ が平行（$theta = 0$ か $pi$）なら $sin theta = 0$ で、外積は $bold(0)$ です。平行四辺形がつぶれて、面積が0になることと合います。
]

外積も、分配の決まりと、実数倍の決まりを満たします（$k$ は実数）。
$ bold(A) times (bold(B) + bold(C)) = bold(A) times bold(B) + bold(A) times bold(C), quad (bold(A) + bold(B)) times bold(C) = bold(A) times bold(C) + bold(B) times bold(C) $
$ (k bold(A)) times bold(B) = bold(A) times (k bold(B)) = k (bold(A) times bold(B)) $
成分の式が、$bold(A)$ の成分についても、$bold(B)$ の成分についても1次だからです。基本ベクトルどうしの外積は、次のとおりです。
$ bold(e)_x times bold(e)_y = bold(e)_z, quad bold(e)_y times bold(e)_z = bold(e)_x, quad bold(e)_z times bold(e)_x = bold(e)_y $
順序を入れかえると、$bold(e)_y times bold(e)_x = -bold(e)_z$ のように符号が変わります。

#example("read-6",title: [空間の三角形の面積と、面に垂直な向き])[
  3点 P$(1, 0, 0)$、Q$(0, 2, 0)$、R$(0, 0, 3)$ を頂点とする三角形の面積を求めます。P から Q、P から R への矢印は、$bold(a) = (-1, 2, 0)$、$bold(b) = (-1, 0, 3)$ です。外積は
  $ bold(a) times bold(b) = (2 times 3 - 0 times 0, quad 0 times (-1) - (-1) times 3, quad (-1) times 0 - 2 times (-1)) = (6, 3, 2) $
  で、大きさは $sqrt(36 + 9 + 4) = 7$ です。三角形は平行四辺形の半分なので、面積は $7 \/ 2 = 3.5$ です。面に垂直な単位ベクトルは、$bold(a) times bold(b)$ の向きの $(6, 3, 2) \/ 7$ と、その逆向きの $-(6, 3, 2) \/ 7$ の2つです。
]

#part[三重積]

#step(5, [平行六面体の体積])[
  3つのベクトル $bold(A)$、$bold(B)$、$bold(C)$ を3辺とする平行六面体を考えます（図3.3）。$bold(B)$ と $bold(C)$ が作る平行四辺形を底面とすると、その面積は $|bold(B) times bold(C)|$ です。

  底面がつぶれていないとき、$bold(B) times bold(C)$ は底面に垂直です。この向きの単位ベクトルを $hat(bold(n)) = (bold(B) times bold(C)) \/ abs(bold(B) times bold(C))$ とします。第2節のステップ3から、$bold(A)$ のこの向きの成分は $bold(A) dot hat(bold(n))$ です。成分は負にもなりますが、高さはその絶対値 $|bold(A) dot hat(bold(n))|$ なので
  $ ("体積") = |bold(B) times bold(C)| times (|bold(A) dot (bold(B) times bold(C))|) / (|bold(B) times bold(C)|) = |bold(A) dot (bold(B) times bold(C))| $
  です。
]

#zu("3.3", fig33, [$bold(A)$（緑）、$bold(B)$（青）、$bold(C)$（橙）を3辺とする平行六面体。底面の面積が $|bold(B) times bold(C)|$、高さ（赤の破線。$bold(A)$ の先から底面へ下ろした垂線）が、$bold(A)$ の底面に垂直な向きの成分。])

#definition(title: [定義　スカラー三重積とベクトル三重積])[
  向きをもたない量をスカラーと呼びます。3つのベクトルから作る数 $bold(A) dot (bold(B) times bold(C))$ を、#strong[スカラー三重積]（scalar triple product）と呼びます。

  その絶対値は、3つのベクトルが作る平行六面体の体積です。また、ベクトル $bold(A) times (bold(B) times bold(C))$ を、#strong[ベクトル三重積]（vector triple product）と呼びます。
]

スカラー三重積を成分で書くと、次の6つの項の和です。
$ bold(A) dot (bold(B) times bold(C)) = A_x B_y C_z - A_x B_z C_y + A_y B_z C_x - A_y B_x C_z + A_z B_x C_y - A_z B_y C_x $
$bold(A)$ を $bold(B)$ に、$bold(B)$ を $bold(C)$ に、$bold(C)$ を $bold(A)$ に置きかえても（3つのベクトルを順にまわしても）、6つの項は並ぶ順が変わるだけなので、値は変わりません。
$ bold(A) dot (bold(B) times bold(C)) = bold(B) dot (bold(C) times bold(A)) = bold(C) dot (bold(A) times bold(B)) $
どれも、同じ平行六面体の体積に同じ符号をつけたものです。3つのベクトルが同じ平面の上にあれば、平行六面体はつぶれて、スカラー三重積は0です。

#step(6, [ベクトル三重積の公式])[
  ベクトル三重積は、次の形に書きかえられます。
  $ bold(A) times (bold(B) times bold(C)) = bold(B) (bold(A) dot bold(C)) - bold(C) (bold(A) dot bold(B)) $
  $x$ 成分で確かめます。$bold(B) times bold(C)$ の $y$ 成分は $B_z C_x - B_x C_z$、$z$ 成分は $B_x C_y - B_y C_x$ なので、左辺の $x$ 成分は
  $ A_y (B_x C_y - B_y C_x) - A_z (B_z C_x - B_x C_z) = B_x (A_y C_y + A_z C_z) - C_x (A_y B_y + A_z B_z) $
  です。この式の右辺に $A_x B_x C_x - A_x B_x C_x$（$= 0$）を足すと、$B_x (bold(A) dot bold(C)) - C_x (bold(A) dot bold(B))$ になり、公式の $x$ 成分と一致します。$y$、$z$ 成分も、文字を順にまわせば同じです。
]

#example("read-7",title: [平行六面体の体積])[
  $bold(A) = (1, 0, 0)$、$bold(B) = (1, 2, 0)$、$bold(C) = (1, 1, 3)$ を3辺とする平行六面体の体積を求めます。外積は
  $ bold(B) times bold(C) = (2 times 3 - 0 times 1, quad 0 times 1 - 1 times 3, quad 1 times 1 - 2 times 1) = (6, -3, -1) $
  なので、$bold(A) dot (bold(B) times bold(C)) = 6$ で、体積は6です。
]

#misread[
  「外積も内積と同じく、順番を入れかえても同じ」は誤りです。$bold(B) times bold(A) = -bold(A) times bold(B)$ で、向きが逆になります。また、$(bold(A) times bold(B)) times bold(C)$ と $bold(A) times (bold(B) times bold(C))$ は、ふつう違うベクトルです。外積を続けるときは、かっこの位置を必ず書きます。
]

#stuck[
  #qa(
    [外積の成分の式が、なかなか覚えられません。],
    [覚えておくのは、$bold(e)_x times bold(e)_y = bold(e)_z$ とそれを順にまわした2つの式、$bold(e)_x times bold(e)_x = bold(0)$ のような同じものどうしの式、入れかえると符号が変わること、の3つで十分です。$bold(A) = A_x bold(e)_x + A_y bold(e)_y + A_z bold(e)_z$ と、同じように書いた $bold(B)$ の外積を、分配の決まりで展開すると、成分の式が出てきます。],
  )
]

#summary[$bold(A) times bold(B)$ は $bold(A)$ にも $bold(B)$ にも垂直で、大きさは平行四辺形の面積です。\ 向きは右ねじの進む向きで、スカラー三重積の絶対値は平行六面体の体積です。]

#exercise("E3-0", [表と裏の決め方],kind:[例題])[
右手系で、三角形の頂点は $upright(O)(0,0,0)$、$upright(A)(1,1,0)$、$upright(B)(0,1,1)$ です。長さの単位は m です。$upright(O)$ から $upright(A)$ へ向かうベクトルと、$upright(O)$ から $upright(B)$ へ向かうベクトルの外積をこの順にとり、三角形の面積を求めてください。順序を逆にすると何が変わりますか。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  $bold(A) = (1, 2, 0)$、$bold(B) = (0, 1, 3)$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A) times bold(B)$ と $bold(B) times bold(A)$ を求めなさい。],
    [(2)　$bold(A) times bold(B)$ が $bold(A)$ と $bold(B)$ の両方に直交することを、内積で確かめなさい。],
    [(3)　$bold(A)$ と $bold(B)$ が作る平行四辺形の面積と、その面に垂直な単位ベクトルを求めなさい。],
  )
]

#exercise("s3.2", [3.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　基本ベクトルの外積の式と、分配の決まりを使って、$(2 bold(e)_x + bold(e)_y) times (bold(e)_x - 3 bold(e)_z)$ を計算しなさい。また、成分の式で計算した結果と一致することを確かめなさい。],
    [(2)　$x y$ 平面の上の $bold(A) = (1, 3, 0)$ を $bold(B) = (2, 1, 0)$ のほうへ回す向きに右ねじを回すと、ねじは $z$ 軸の正と負のどちらの向きに進みますか。$z$ 軸の正の側から $x y$ 平面を見下ろした図をかいて答え、成分の式で求めた $bold(A) times bold(B)$ の向きと一致することを確かめなさい。],
  )
]

#exercise("s3.3", [3.3])[
  原点 O と、3点 A$(2, 0, 0)$、B$(1, 3, 0)$、C$(1, 1, 2)$ があります。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　O から A、B、C への3つの矢印を3辺とする平行六面体の体積を求めなさい。],
    [(2)　四面体 OABC の体積は、(1) の平行六面体の体積の $1 \/ 6$ です。その理由を、三角すいの体積（底面積 $times$ 高さ $div 3$）を使って説明し、値を求めなさい。],
  )
]

#exercise("s3.4", [3.4])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A) = bold(e)_x$、$bold(B) = bold(e)_y$、$bold(C) = bold(e)_x$ のとき、$bold(A) times (bold(B) times bold(C))$ を直接計算し、ベクトル三重積の公式の右辺と一致することを確かめなさい。],
    [(2)　$(bold(e)_x times bold(e)_x) times bold(e)_y$ と $bold(e)_x times (bold(e)_x times bold(e)_y)$ を計算し、外積ではかっこの位置で結果が変わることを確かめなさい。],
  )
]

#deepdive[
  物体を回すはたらき（トルク）と、回る運動の勢い（角運動量）は、外積で表します。それは第5巻第4節「角運動量とトルク」で扱います。

  磁場の中を動く電荷が受ける力も、速度と磁場の外積で書けます（第19巻第2節「ローレンツ力」）。

  また、スカラー三重積は、3つのベクトルの成分を並べた行列式と同じものです。それは第8巻第5節「行列式」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([右手系を説明し、外積を成分で計算できる], [ステップ1、右手系の定義、図3.1、外積の定義、確認問題3.1(1)・3.2]),
  ([外積が2つのベクトルに直交することを示せる], [ステップ2、確認問題3.1(2)]),
  ([外積の大きさと向きを、平行四辺形の面積と右ねじで説明できる], [ステップ3・4、図3.2、式を読む、#study-ref("read-6")[解説例「空間の三角形の面積と、面に垂直な向き」]、確認問題3.1(3)・3.2(2)]),
  ([スカラー三重積で体積を求め、ベクトル三重積の公式を使える], [ステップ5・6、図3.3、三重積の定義、#study-ref("read-7")[解説例「平行六面体の体積」]、確認問題3.3・3.4]),
)

#nextsec([第4節　位置・速度・加速度のベクトル])[
  ここまでで、ベクトルの足し算・実数倍・内積・外積がそろいました。次の節では、時刻とともに動く点の位置をベクトルで表し、それを時刻で微分して、速度と加速度をベクトルとして求めます。

  円の上を回る運動で、速さが一定でも加速度が0にならないことがわかります。
]
]
