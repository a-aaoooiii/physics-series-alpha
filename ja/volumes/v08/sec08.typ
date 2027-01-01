#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：両側を壁につながれた2つのおもり（3本の同じばね）。上：同じ向きに同じだけずれる動き方、下：逆向きに同じだけずれる動き方
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let spring(x0, x1, y) = {
    let pts = ((x0, y), (x0 + 0.15, y))
    let n = 8
    for k in range(n) {
      let x = x0 + 0.15 + (x1 - x0 - 0.3) * (k + 0.5) / n
      pts.push((x, y + if calc.rem(k, 2) == 0 { 0.14 } else { -0.14 }))
    }
    pts.push((x1 - 0.15, y)); pts.push((x1, y))
    line(..pts, stroke: (paint: c.ink, thickness: 0.7pt))
  }
  let row(y, d1, d2, txt) = {
    // 壁
    line((0, y - 0.35), (0, y + 0.35), stroke: (paint: c.sub, thickness: 1.3pt))
    line((6.0, y - 0.35), (6.0, y + 0.35), stroke: (paint: c.sub, thickness: 1.3pt))
    let m1 = 1.6 + d1
    let m2 = 3.8 + d2
    spring(0, m1, y)
    spring(m1 + 0.6, m2, y)
    spring(m2 + 0.6, 6.0, y)
    rect((m1, y - 0.28), (m1 + 0.6, y + 0.28), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    rect((m2, y - 0.28), (m2 + 0.6, y + 0.28), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    content((m1 + 0.3, y), lab(size: 8.5pt, fill: c.blue)[$m$])
    content((m2 + 0.3, y), lab(size: 8.5pt, fill: c.blue)[$m$])
    let sg(v) = if v > 0 { 1 } else { -1 }
    arr((m1 + 0.3, y + 0.42), (m1 + 0.3 + 0.55 * sg(d1), y + 0.42), color: c.red, w: 1.1pt)
    arr((m2 + 0.3, y + 0.42), (m2 + 0.3 + 0.55 * sg(d2), y + 0.42), color: c.red, w: 1.1pt)
    content((6.25, y), anchor: "west", lab(size: 8.5pt)[#txt])
  }
  row(1.5, 0.2, 0.2, [$bold(f)_1 = (1, 1)$])
  row(0, 0.2, -0.2, [$bold(f)_2 = (1, -1)$])
})

// 図8.2：座標軸を角 θ = 30° 回す。同じベクトル r = (2.0, 2.5) の、もとの軸での成分と、回した軸 x′、y′ での成分
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.1
  let th = 30deg
  let P(x, y) = (s * x, s * y)
  let f1 = (calc.cos(th), calc.sin(th))
  let f2 = (-calc.sin(th), calc.cos(th))
  let r = (2.0, 2.5)
  let a = r.at(0) * f1.at(0) + r.at(1) * f1.at(1)
  let b = r.at(0) * f2.at(0) + r.at(1) * f2.at(1)
  // もとの軸
  arr(P(-0.3, 0), P(3.4, 0), color: c.sub, w: 0.6pt)
  arr(P(0, -0.3), P(0, 3.2), color: c.sub, w: 0.6pt)
  content(P(3.45, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content(P(0, 3.25), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  // 回した軸
  arr(P(-0.3 * f1.at(0), -0.3 * f1.at(1)), P(3.6 * f1.at(0), 3.6 * f1.at(1)), color: c.green, w: 0.8pt)
  arr(P(-0.3 * f2.at(0), -0.3 * f2.at(1)), P(2.4 * f2.at(0), 2.4 * f2.at(1)), color: c.green, w: 0.8pt)
  content(P(3.65 * f1.at(0), 3.65 * f1.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.green)[$x'$])
  content(P(2.45 * f2.at(0), 2.45 * f2.at(1)), anchor: "south", lab(size: 8.5pt, fill: c.green)[$y'$])
  // 成分を示す破線
  line(P(..r), P(r.at(0), 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(P(..r), P(0, r.at(1)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line(P(..r), P(a * f1.at(0), a * f1.at(1)), stroke: (paint: c.green, thickness: 0.5pt, dash: "dashed"))
  line(P(..r), P(b * f2.at(0), b * f2.at(1)), stroke: (paint: c.green, thickness: 0.5pt, dash: "dashed"))
  // ベクトル
  arr(P(0, 0), P(..r), color: c.red, w: 1.4pt)
  content(P(r.at(0) + 0.08, r.at(1) + 0.05), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$bold(r)$])
  // 角
  arc(P(0, 0), start: 0deg, stop: th, radius: 0.9 * s, anchor: "origin", stroke: (paint: c.green, thickness: 0.6pt))
  content(P(1.05 * calc.cos(th / 2), 1.05 * calc.sin(th / 2)), anchor: "west", lab(size: 8pt, fill: c.green)[$theta$])
})

#opener(no: 8, title: [基底の取り替え], subtitle: [同じベクトル、同じ操作を、別の基底で見る])

#goals(time: [80〜100分],
  [#strong[基底変換]の行列を作り、新しい基底での成分を求められる],
  [線形変換の行列が、基底を取りかえると $P^(-1) A P$ に変わることを導き、計算できる],
  [#strong[直交行列]の性質（転置が逆行列、内積を変えない）を説明し、正規直交基底どうしの取りかえに使える],
)

#prereq[第2節（回転行列、転置）、第4節（基底と成分）、第5節（行列式）、第6節（逆行列）、第7節（正規直交基底、成分は内積で求まる）、第3巻第5・6節（単振動、重ね合わせの原理）、第7巻第7節（回転座標系）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

物理では、問題に合わせて座標軸を選びます。斜面の問題では斜面に沿った軸を、回る円板の上の運動では円板といっしょに回る軸を選びました（第7巻第7節）。

同じベクトルでも、軸を変えれば成分が変わり、同じ操作（線形変換）でも、行列が変わります。

この節では、基底を取りかえたときに、成分と行列がどう変わるかを、行列で表します。うまい基底を選ぶと、行列が対角に数が並ぶだけの簡単な形になり、からみ合った運動がばらばらになることも見ます。

これが、うまい基底を選ぶことの、いちばんの利点です。

#recall(src: [第2節、第4節、第6節、第7節、第3巻第5節、第7巻第7節])[
  - 基底と成分（第4節）：基底 $bold(f)_1$、…、$bold(f)_n$ では、どのベクトルも $x'_1 bold(f)_1 + dots.c + x'_n bold(f)_n$ とただ1通りに書け、$(x'_1, dots, x'_n)$ がこの基底での成分です。
  - 行列の積（第2節）：$P bold(x)'$ は、$P$ の列を $bold(x)'$ の成分倍して足したものです。
  - 逆行列（第6節）：列が1次独立な $n$ 行 $n$ 列の行列 $P$ には逆行列 $P^(-1)$ があり、$P P^(-1) = P^(-1) P = I$ です。$(A B)^upright(T) = B^upright(T) A^upright(T)$ でした。
  - 正規直交基底（第7節）：$bold(f)_i dot bold(f)_j = delta_(i j)$ のとき、成分は $x'_i = bold(f)_i dot bold(x)$ です。
  - 単振動（第3巻第5節）：ばね定数 $k$ のばねにつけた質量 $m$ の物体は、角振動数 $sqrt(k \/ m)$ の単振動をします。
  - 回転座標系（第7巻第7節、確認問題2.4）：角 $omega t$ だけ回った座標系での位置は、慣性系での位置に $R(-omega t)$ をかけたものでした。
]

#part[基底変換]

#step(1, [新しい基底での成分])[
  $RR^n$ のベクトル $bold(x)$ を、ふつうの成分（標準基底での成分）で書いておきます。新しい基底 $bold(f)_1$、…、$bold(f)_n$ を、ふつうの成分で書いて列に並べた行列を $P$ とします。

  $bold(x)$ の新しい基底での成分を $bold(x)' = (x'_1, dots, x'_n)$ とすると
  $ bold(x) = x'_1 bold(f)_1 + dots.c + x'_n bold(f)_n = P bold(x)' $
  です。この節の「′」は、新しい基底での成分や行列の印で、時刻での微分ではありません。$bold(f)_1$、…、$bold(f)_n$ は基底なので、$P$ の列は1次独立で、逆行列があります（第5節、第6節）。したがって
  $ bold(x)' = P^(-1) bold(x) $
  で、新しい成分が求まります。
]

#definition(title: [定義　基底変換])[
  ある基底から別の基底へ取りかえることを、#strong[基底変換]（change of basis）と呼びます。

  新しい基底のベクトルを、もとの基底での成分で書いて列に並べた行列 $P$ を、基底変換の行列と呼びます。

  同じベクトルの、もとの成分 $bold(x)$ と新しい成分 $bold(x)'$ は、$bold(x) = P bold(x)'$、$bold(x)' = P^(-1) bold(x)$ の関係にあります。
]

#example("read-15",title: [第3節のベクトルを、新しい基底で])[
  $bold(f)_1 = (1, 1)$、$bold(f)_2 = (1, -1)$ を新しい基底にすると
  $ P = mat(1, 1; 1, -1), quad P^(-1) = 1 / (-2) mat(-1, -1; -1, 1) = 1 / 2 mat(1, 1; 1, -1) $
  です（第6節の公式で、$det P = -2$）。$bold(x) = (3, 1)$ の新しい成分は
  $ bold(x)' = P^(-1) bold(x) = 1 / 2 vec(3 + 1, 3 - 1) = vec(2, 1) $
  で、第4節の図4.2で見た成分 $(2, 1)$ と一致します。
]

#step(2, [線形変換の行列も変わる])[
  もとの基底で、行列 $A$ の線形変換が、$bold(x)$ を $bold(y) = A bold(x)$ に移すとします。同じ変換を新しい成分で書くと、$bold(x) = P bold(x)'$ と $bold(y)' = P^(-1) bold(y)$ から
  $ bold(y)' = P^(-1) A bold(x) = P^(-1) A P bold(x)' $
  です。したがって、新しい基底では、同じ線形変換の行列は次の形になります。
  $ A' = P^(-1) A P $
  右から読むと、「新しい成分を $P$ でもとの成分に直し、$A$ で移し、$P^(-1)$ で新しい成分に戻す」という3つの段階です。
]

#readeq[
  - #strong[意味]：$A$ と $A'$ は、同じ線形変換を、もとの成分と新しい成分で書いたものです。操作は同じで、書き方だけが違います。
  - #strong[順番]：$P$ と $P^(-1)$ を入れかえた $P A P^(-1)$ は、一般には別の行列です（手が止まりやすいところ）。
  - #strong[確かめ]：新しい基底がもとの基底と同じなら、$P = I$ で $A' = A$ に戻ります。何もしない操作 $A = I$ は、どの基底でも $A' = P^(-1) I P = I$ です。
]

#example("read-16",title: [2つのおもりの振動を、ばらばらにする])[
  同じ質量 $m$ の2つのおもりが、同じばね定数 $k$ の3本のばねで、両側の壁とたがいにつながれています（図8.1）。

  ここで「″」は時刻についての2階微分を表します。つり合いの位置からのずれを$x_1$、$x_2$とすると、真ん中のばねの伸びは$x_2 - x_1$なので、運動方程式は
  $ m x''_1 = -k x_1 + k (x_2 - x_1), quad m x''_2 = -k x_2 - k (x_2 - x_1) $
  です。$bold(x) = (x_1, x_2)$ として行列で書くと
  $ m bold(x)'' = -k K bold(x), quad K = mat(2, -1; -1, 2) $
  で、$x_1$ と $x_2$ がからみ合っています。ここで、$bold(f)_1 = (1, 1)$、$bold(f)_2 = (1, -1)$ を基底に選び、$bold(x) = P bold(q)$（$bold(q) = (q_1, q_2)$ は新しい成分）とおきます。

  $P$ は時間によらないので、$bold(x)'' = P bold(q)''$ で、両辺に左から $P^(-1)$ をかけると
  $ m bold(q)'' = -k P^(-1) K P bold(q), quad P^(-1) K P = 1 / 2 mat(1, 1; 1, -1) mat(2, -1; -1, 2) mat(1, 1; 1, -1) = mat(1, 0; 0, 3) $
  です。したがって
  $ m q''_1 = -k q_1, quad m q''_2 = -3 k q_2 $
  で、2つの式はばらばらになり、$q_1$ は角振動数 $sqrt(k \/ m)$、$q_2$ は角振動数 $sqrt(3 k \/ m)$ の単振動です。2つのおもりの複雑な動きは、「同じ向きに動く $bold(f)_1$」と「逆向きに動く $bold(f)_2$」の、2つの単振動の重ね合わせです。

  この例では、2つのおもりを入れかえても同じという対称性から、基底を言い当てました。
]

#zu("8.1", fig81, [3本の同じばねでつながれた2つのおもり。上は、2つが同じ向きに同じだけずれる動き方 $bold(f)_1$、下は、逆向きに同じだけずれる動き方 $bold(f)_2$。どちらの動き方も、それだけで単振動を続ける。])

#part[直交行列]

#step(3, [正規直交基底どうしの取りかえ])[
  新しい基底が正規直交基底のとき、$P^upright(T) P$ の $(i, j)$ 成分は、$P^upright(T)$ の $i$ 行目（$bold(f)_i$）と $P$ の $j$ 列目（$bold(f)_j$）の内積なので
  $ (P^upright(T) P)_(i j) = bold(f)_i dot bold(f)_j = delta_(i j), quad "つまり" quad P^upright(T) P = I $
  です。片方の順番の積が $I$ なら逆行列なので（第6節ステップ4）、$P^(-1) = P^upright(T)$ で、逆行列が転置で求まります。

  新しい成分は $bold(x)' = P^upright(T) bold(x)$ で、その $i$ 番目は $bold(f)_i dot bold(x)$ です。これは、第7節ステップ4の「成分は、内積1回で取り出せる」と同じことです。
]

#definition(title: [定義　直交行列])[
  $Q^upright(T) Q = I$ を満たす $n$ 行 $n$ 列の実数の行列 $Q$ を、#strong[直交行列]（orthogonal matrix）と呼びます。

  列が正規直交基底をなすことと同じで、$Q^(-1) = Q^upright(T)$ です。
]

#step(4, [直交行列は、内積を変えない])[
  直交行列 $Q$ には、次の性質があります。
  + $Q Q^upright(T) = I$ も成り立ちます（$Q^upright(T)$ が $Q$ の逆行列だからです）。したがって、行も正規直交です。
  + 内積を変えません。$bold(x) dot bold(y) = bold(x)^upright(T) bold(y)$ と書けるので
    $ (Q bold(x)) dot (Q bold(y)) = (Q bold(x))^upright(T) (Q bold(y)) = bold(x)^upright(T) Q^upright(T) Q bold(y) = bold(x)^upright(T) bold(y) = bold(x) dot bold(y) $
    です。とくに、長さと角を変えません。
  + $det Q = plus.minus 1$ です。$det Q^upright(T) = det Q$ と $det(A B) = det A det B$（第5節）から、$(det Q)^2 = det(Q^upright(T) Q) = det I = 1$ だからです。
  平面の直交行列の1列目は、大きさ1なので $(cos theta, sin theta)$ と書けます。2列目は、それに垂直で大きさ1の $plus.minus (-sin theta, cos theta)$ です。

  $det Q = 1$ なら $+$ で、$Q$ は回転行列 $R(theta)$ です。$det Q = -1$ なら $-$ で、$Q$ は、$x$ 軸と角 $theta \/ 2$ をなす直線について折り返す行列です（確認問題6.3 の行列は、$theta = 150 degree$ の例です）。
]

#step(5, [座標軸を回したときの成分])[
  平面の座標軸を、角 $theta$ だけ反時計回りに回します（図8.2）。新しい軸の向きの単位ベクトルは
  $ bold(f)_1 = (cos theta, sin theta), quad bold(f)_2 = (-sin theta, cos theta) $
  で、これを列に並べた $P$ は回転行列 $R(theta)$ そのものです。したがって、新しい成分は
  $ bold(x)' = R(theta)^upright(T) bold(x) = R(-theta) bold(x) $
  です。軸を $theta$ 回すと、成分は、ベクトルを $-theta$ 回したものになります。第7巻第7節で、回る円板の座標系での位置が $R(-omega t)$ をかけたものだったのは、このためです。

  線形変換の行列は、$A' = R(theta)^upright(T) A R(theta)$ と変わります。
]

#zu("8.2", fig82, [座標軸を角 $theta$ だけ回す。同じベクトル $bold(r)$（赤）の成分は、もとの軸 $x$、$y$（灰色）への破線の足と、回した軸 $x'$、$y'$（緑）への破線の足とで、違う値になる。])

#misread[
  「新しい成分は $bold(x)' = P bold(x)$」は誤りです。$P$ は新しい基底のベクトルを列に並べた行列で、$P bold(x)'$ が、新しい成分からもとの成分を作ります。

  新しい成分は $bold(x)' = P^(-1) bold(x)$ です。#study-ref("read-15")[解説例「第3節のベクトルを、新しい基底で」]の $P$ で $P bold(x)$ を計算すると $(4, 2)$ になり、正しい成分 $(2, 1)$ にはなりません。
]

#stuck[
  #qa(
    [新しい基底での行列は、$P^(-1) A P$ と $P A P^(-1)$ のどちらでしたか。],
    [式を覚えるより、右から順に「成分の通訳」をたどると確実です。新しい成分 $bold(x)'$ に、まず $P$ をかけて、もとの成分にします。次に $A$ で移し、最後に $P^(-1)$ をかけて新しい成分に戻します。右から $P$、$A$、$P^(-1)$ の順なので、$P^(-1) A P$ です。],
  )
]

#summary[新しい基底を列に並べた $P$ で、成分は $bold(x) = P bold(x)'$、行列は $A' = P^(-1) A P$ と変わります。正規直交基底どうしなら $P$ は直交行列で、$P^(-1) = P^upright(T)$ です。]

#exercise("E8-0", [座標が変わっても動かない点],kind:[例題])[
いつもの座標で $(5,1)$ と書く点を原点から見るとき、新しい基底 $bold(b)_1=(1,1)$、$bold(b)_2=(1,-1)$ では成分はいくつですか。新しい成分をいつもの成分に戻す行列も書きましょう。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  2つのベクトル $bold(f)_1 = (2, 1)$、$bold(f)_2 = (1, 1)$ を、新しい基底とします。基底変換の行列 $P$ と $P^(-1)$ を求め、$bold(x) = (5, 3)$ の新しい成分を求めなさい。

  また、求めた成分で $bold(f)_1$ と $bold(f)_2$ の線形結合を作り、$bold(x)$ に戻ることを確かめなさい。
]

#exercise("s8.2", [8.2])[
  次の行列 $A$ の線形変換を、基底 $bold(f)_1 = (1, 1)$、$bold(f)_2 = (1, -2)$ で表した行列 $A' = P^(-1) A P$ を求めなさい。また、その結果から、この線形変換が $bold(f)_1$ と $bold(f)_2$ をどう移すかを説明しなさい。
  $ A = mat(4, 1; 2, 3) $
]

#exercise("s8.3", [8.3])[
  次の行列 $Q$ が直交行列であることを確かめ、逆行列 $Q^(-1)$ と行列式 $det Q$ を求めなさい。また、$bold(x) = (1, 1, 1)$ について、$|Q bold(x)| = |bold(x)|$ を確かめなさい。
  $ Q = 1 / 3 mat(1, 2, 2; 2, 1, -2; 2, -2, 1) $
]

#exercise("s8.4", [8.4])[
  傾き $30 degree$ の斜面に沿った基底 $bold(e)_parallel = (cos 30 degree, sin 30 degree)$、$bold(e)_perp = (-sin 30 degree, cos 30 degree)$を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　基底変換の行列 $P$ を書き、直交行列であることを確かめなさい。],
    [(2)　水平に押す力 $bold(F) = (10, 0)$（単位は N）の、斜面に沿った成分と、斜面に垂直な成分を、$P^upright(T) bold(F)$ で求めなさい。],
  )
]

#deepdive[
  ステップ5で、もとの成分から新しい成分を作る行列を $R = P^upright(T) = R(-theta)$（$bold(x)' = R bold(x)$）と書くと、行列は $A' = R A R^upright(T)$ と変わります。

  座標軸を回したとき、このように変わる量を2階のテンソルと呼び、第13巻第7節「慣性テンソル」で、回る物体の慣性を表すのに使います。

  また、正規直交でない基底や、質量をかけた内積（第7節ステップ2）を使う場合は、基底変換の行列は直交行列になりません。

  質量の違うおもりの振動は、第9巻第8節「基準座標」で、この点に注意して扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([基底変換の行列を作り、新しい基底での成分を求められる], [ステップ1、基底変換の定義、#study-ref("read-15")[解説例「第3節のベクトルを、新しい基底で」]、よくある誤解、確認問題8.1]),
  ([線形変換の行列が、基底を取りかえると $P^(-1) A P$ に変わることを導き、計算できる], [ステップ2、#study-ref("read-16")[解説例「2つのおもりの振動を、ばらばらにする」]、図8.1、手が止まりやすいところ、確認問題8.2]),
  ([直交行列の性質を説明し、正規直交基底どうしの取りかえに使える], [ステップ3〜5、直交行列の定義、図8.2、確認問題8.3・8.4]),
)

#nextsec([第9節　複素ベクトルとユニタリ行列])[
  ここまでは、成分も数倍も実数でした。次の節では、成分が複素数のベクトルを考えます。複素数の内積では、片方の成分の複素共役をとる必要があり、直交行列にあたるものはユニタリ行列になります。量子力学の土台になる道具です。
]
]
