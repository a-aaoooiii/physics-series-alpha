#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：A、B と A − B が作る三角形（余弦定理）
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let O = (0, 0)
  let A = (3.6, 0.6)
  let B = (1.3, 2.2)
  line(O, A, stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  line(O, B, stroke: (paint: c.orange, thickness: 1.3pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  line(B, A, stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"), mark: (end: "stealth", fill: c.red, scale: 0.5))
  let a1 = calc.atan2(A.at(0), A.at(1))
  let a2 = calc.atan2(B.at(0), B.at(1))
  arc(O, start: a1, stop: a2, radius: 0.55, stroke: (paint: c.ink, thickness: 0.6pt), anchor: "origin")
  content((0.62, 0.48), anchor: "south-west", lab(size: 8.5pt)[$theta$])
  content(O, anchor: "east", lab(size: 8.5pt)[O#h(2pt)])
  content((1.9, 0.25), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$bold(A)$])
  content((0.55, 1.25), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$bold(B)$])
  content((2.55, 1.5), anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$bold(A) - bold(B)$])
})

// 図2.2：B の、単位ベクトル n の向きの成分 |B| cos θ（正射影）
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let O = (0, 0)
  let n = (1, 0)
  let B = (2.4, 1.6)
  line((-0.2, 0), (4.0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(O, (1, 0), stroke: (paint: c.green, thickness: 1.6pt), mark: (end: "stealth", fill: c.green, scale: 0.55))
  line(O, B, stroke: (paint: c.orange, thickness: 1.3pt), mark: (end: "stealth", fill: c.orange, scale: 0.55))
  line(B, (2.4, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  rect((2.25, 0), (2.4, 0.15), stroke: (paint: c.sub, thickness: 0.4pt))
  line((0, -0.6), (2.4, -0.6), stroke: (paint: c.red, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((1.2, -0.67), anchor: "north", lab(size: 8.5pt, fill: c.red)[$|bold(B)| cos theta = bold(B) dot hat(bold(n))$])
  content((0.5, -0.07), anchor: "north", lab(size: 8.5pt, fill: c.green)[$hat(bold(n))$])
  content((1.25, 0.95), anchor: "south-east", lab(size: 8.5pt, fill: c.orange)[$bold(B)$])
  arc(O, start: 0deg, stop: calc.atan2(2.4, 1.6), radius: 0.75, stroke: (paint: c.ink, thickness: 0.6pt), anchor: "origin")
  content((0.85, 0.22), anchor: "west", lab(size: 8.5pt)[$theta$])
})

// 図2.3：斜めに引いて台車を動かす
#let fig23 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((-0.3, 0), (5.2, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  rect((0.3, 0.12), (1.7, 0.85), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.0pt))
  circle((0.6, 0.12), radius: 0.12, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  circle((1.4, 0.12), radius: 0.12, fill: white, stroke: (paint: c.ink, thickness: 0.7pt))
  let P = (1.7, 0.5)
  let F = (P.at(0) + 1.6, P.at(1) + 1.6 * calc.tan(40deg))
  line(P, F, stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  line(P, (F.at(0), P.at(1)), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
  content(F, anchor: "south-west", lab(size: 8.5pt, fill: c.red)[$bold(F)$])
  arc(P, start: 0deg, stop: 40deg, radius: 0.6, stroke: (paint: c.ink, thickness: 0.6pt), anchor: "origin")
  content((P.at(0) + 0.65, P.at(1) + 0.08), anchor: "south-west", lab(size: 8pt)[$theta$])
  content(((P.at(0) + F.at(0)) / 2 + 0.35, P.at(1) - 0.1), anchor: "north", box(fill: white, inset: 1pt, lab(size: 8pt, fill: c.red)[$|bold(F)| cos theta$]))
  line((0.3, -0.35), (3.5, -0.35), stroke: (paint: c.blue, thickness: 1.2pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((3.55, -0.35), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$Delta bold(r)$（変位）])
})

#opener(no: 2, title: [内積], subtitle: [向きのずれまで含めて、2つのベクトルから1つの数を作る])

#goals(time: [60〜80分],
  [#strong[内積]を成分で計算し、それが $|bold(A)| |bold(B)| cos theta$ と等しいことを、余弦定理から導ける],
  [内積を使って、2つのベクトルのなす角と、ある向きの成分を求め、ベクトルを#strong[直交]する2つに分けられる],
  [一定の力が斜めにはたらくときの仕事を、内積で書ける],
)

#prereq[第1節（ベクトルの成分、大きさ、基本ベクトル、単位ベクトル）、第1巻第9節（仕事）、高校の数学「余弦定理」（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

台車にひもをつけ、斜め上に引いて、水平な床の上を動かすことを考えます。第1巻では、直線の上で、一定の力 $F$ がはたらいて物体が $Delta x$ 動くときの仕事を $F Delta x$ としました。

けれども、斜めに引く力のうち、上向きの部分は、台車を前へ進める役に立っていません。仕事をするのは、動く向きの力の部分だけです。

空間では、力も変位もベクトルです。そこで、2つのベクトルから、「一方の大きさ」$times$「もう一方の、その向きの成分」にあたる1つの数を作る方法が欲しくなります。

それが内積です。この節では、内積を成分で定義し、それが角度を使った式と一致することを示して、仕事を空間の言葉で書く準備をします。

#recall(src: [第1節、第1巻第9節、高校の数学])[
  - 成分と大きさ（第1節）：$bold(A) = (A_x, A_y, A_z)$ の大きさは $|bold(A)| = sqrt(A_x^2 + A_y^2 + A_z^2)$ です。$hat(bold(A)) = bold(A) \/ abs(bold(A))$ は、$bold(A)$ と同じ向きの単位ベクトル（大きさ1）です。
  - 基本ベクトル（第1節）：$bold(e)_x = (1, 0, 0)$、$bold(e)_y = (0, 1, 0)$、$bold(e)_z = (0, 0, 1)$ で、どのベクトルも $bold(A) = A_x bold(e)_x + A_y bold(e)_y + A_z bold(e)_z$ と書けます。
  - 仕事（第1巻第9節）：直線の上で、一定の力 $F$ がはたらいて物体が $Delta x$ 動くとき、力がする仕事は $W = F Delta x$ です。力と動く向きが逆なら負になります。
  - 余弦定理（高校の数学）：三角形の2辺の長さを $a$、$b$、そのあいだの角を $theta$ とすると、残りの辺の長さ $c$ は $c^2 = a^2 + b^2 - 2 a b cos theta$ を満たします。
]

#part[内積の定義と、角との関係]

#definition(title: [定義　内積])[
  2つのベクトル $bold(A) = (A_x, A_y, A_z)$、$bold(B) = (B_x, B_y, B_z)$ に対して、成分どうしの積の和
  $ bold(A) dot bold(B) = A_x B_x + A_y B_y + A_z B_z $
  を、$bold(A)$ と $bold(B)$ の#strong[内積]（inner product、dot product）と呼びます。内積はベクトルではなく、1つの数です。
]

#step(1, [内積の計算の決まり])[
  定義から、内積は次の性質をもちます。どれも、成分で書けば確かめられます。
  - 入れかえ：$bold(A) dot bold(B) = bold(B) dot bold(A)$（$A_x B_x = B_x A_x$ などから）
  - 分配：$bold(A) dot (bold(B) + bold(C)) = bold(A) dot bold(B) + bold(A) dot bold(C)$（$A_x (B_x + C_x) = A_x B_x + A_x C_x$ などから）
  - 実数倍：$k$ を実数とすると、$(k A_x) B_x = k (A_x B_x)$ などから $(k bold(A)) dot bold(B) = k (bold(A) dot bold(B))$ です。
  - 大きさ：$bold(A) dot bold(A) = A_x^2 + A_y^2 + A_z^2 = |bold(A)|^2$
  基本ベクトルどうしでは、$bold(e)_x dot bold(e)_x = 1$、$bold(e)_x dot bold(e)_y = 0$ のように、同じものなら1、違うものなら0です。
]

#step(2, [余弦定理と比べる])[
  零ベクトルでない $bold(A)$ と $bold(B)$ の始点をそろえて描き、2つの矢印のなす角を $theta$ とします（$0 <= theta <= pi$、図2.1）。

  $bold(B)$ の終点から $bold(A)$ の終点へ向かう矢印は $bold(A) - bold(B)$ です。この矢印を $bold(B)$ のあとにつなぐと $bold(B) + (bold(A) - bold(B)) = bold(A)$ になるからです。3つの矢印が作る三角形に余弦定理を使うと
  $ |bold(A) - bold(B)|^2 = |bold(A)|^2 + |bold(B)|^2 - 2 |bold(A)| |bold(B)| cos theta $
  です。いっぽう、左辺をステップ1の決まりで展開します。$-bold(B) = (-1) bold(B)$ とみて、分配と実数倍の決まりでかっこを外し、入れかえの決まりで $bold(B) dot bold(A) = bold(A) dot bold(B)$ とまとめると
  $ |bold(A) - bold(B)|^2 &= (bold(A) - bold(B)) dot (bold(A) - bold(B)) \
    &= bold(A) dot bold(A) - bold(A) dot bold(B) - bold(B) dot bold(A) + bold(B) dot bold(B) \
    &= |bold(A)|^2 + |bold(B)|^2 - 2 bold(A) dot bold(B) $
  です。2つの式を比べると、$bold(A) dot bold(B) = |bold(A)| |bold(B)| cos theta$ が得られます。$bold(A)$ と $bold(B)$ が同じ向きや逆向きで三角形がつぶれるときも、$|bold(A) - bold(B)|$ が2つの長さの差や和になるだけで、余弦定理の式はそのまま成り立つので、同じ結果になります。
]

#zu("2.1", fig21, [始点をそろえた $bold(A)$（青）と $bold(B)$（橙）。$bold(B)$ の終点から $bold(A)$ の終点への矢印（赤の破線）が $bold(A) - bold(B)$ で、3つで三角形を作る。この三角形に余弦定理を使う。])

#theorem(title: [内積と、なす角])[
  零ベクトルでない $bold(A)$、$bold(B)$ のなす角を $theta$（$0 <= theta <= pi$）とすると
  $ bold(A) dot bold(B) = |bold(A)| |bold(B)| cos theta $
  です。
]

#readeq[
  - #strong[意味]：$bold(A)$ の大きさと、$bold(B)$ のうち $bold(A)$ の向きの部分の長さ $|bold(B)| cos theta$ の積です。
  - #strong[符号]：$theta < pi \/ 2$（鋭角）なら正、$theta = pi \/ 2$（直角）なら0、$theta > pi \/ 2$（鈍角）なら負です。
  - #strong[単位]：2つのベクトルの単位の積です。力（N）と変位（m）の内積なら N·m = J です。
  - #strong[確かめ]：$bold(B) = bold(A)$ なら $theta = 0$ で、$|bold(A)|^2$ になり、ステップ1の $bold(A) dot bold(A) = |bold(A)|^2$ と一致します。
]

#example("read-4",title: [2つのベクトルのなす角])[
  $bold(A) = (1, 1, 0)$ と $bold(B) = (1, 0, 1)$ のなす角を求めます。内積は $bold(A) dot bold(B) = 1 + 0 + 0 = 1$、大きさは $|bold(A)| = |bold(B)| = sqrt(2)$ なので
  $ cos theta = (bold(A) dot bold(B)) / (|bold(A)| |bold(B)|) = 1 / 2 $
  で、$theta = pi \/ 3$（$60 degree$）です。1辺の長さが1の立方体を、1つの角を原点に、3本の辺を $x$ 軸・$y$ 軸・$z$ 軸に重ねて置くと、$bold(A)$ と $bold(B)$ は、原点から出る2つの面の対角線です。

  この2本の対角線は $60 degree$ をなします。
]

#part[直交と、向きの成分]

#definition(title: [定義　直交])[
  零ベクトルでない2つのベクトル $bold(A)$、$bold(B)$ の内積が0のとき（なす角が $pi \/ 2$ のとき）、$bold(A)$ と $bold(B)$ は#strong[直交]する（orthogonal）と言います。
]

たとえば $(1, 2, 2) dot (2, -2, 1) = 2 - 4 + 2 = 0$ なので、この2つのベクトルは直交しています。成分の計算だけで、図を描かなくても、垂直かどうかがわかります。

#step(3, [ある向きの成分を取り出す])[
  単位ベクトル $hat(bold(n))$ と、ベクトル $bold(B)$ のなす角を $theta$ とします。$|hat(bold(n))| = 1$ なので、定理から
  $ bold(B) dot hat(bold(n)) = |bold(B)| cos theta $
  で、これは $bold(B)$ の矢印を $hat(bold(n))$ の向きの直線に映した影の長さ（向きが逆なら負）です（図2.2）。

  これを、$bold(B)$ の $hat(bold(n))$ の向きの成分と呼びます。$hat(bold(n)) = bold(e)_x$ なら $bold(B) dot bold(e)_x = B_x$ で、$x$ 成分そのものです。

  さらに、$bold(B)_parallel = (bold(B) dot hat(bold(n))) hat(bold(n))$、$bold(B)_perp = bold(B) - bold(B)_parallel$ とおきます。$hat(bold(n))$ は単位ベクトルなので、$hat(bold(n)) dot hat(bold(n)) = |hat(bold(n))|^2 = 1$ です。これを使うと
  $ bold(B)_perp dot hat(bold(n)) = bold(B) dot hat(bold(n)) - (bold(B) dot hat(bold(n))) (hat(bold(n)) dot hat(bold(n))) = bold(B) dot hat(bold(n)) - (bold(B) dot hat(bold(n))) times 1 = 0 $
  となります。したがって、$bold(B)$ は、$hat(bold(n))$ に平行な $bold(B)_parallel$ と、$hat(bold(n))$ に直交する $bold(B)_perp$ の和に分けられます。斜面の上の物体にかかる重力を、斜面に沿った部分と、斜面に垂直な部分に分けるのは、この分け方です。
]

#zu("2.2", fig22, [単位ベクトル $hat(bold(n))$（緑）の向きの直線に、$bold(B)$（橙）の矢印を映した影の長さが $bold(B) dot hat(bold(n)) = |bold(B)| cos theta$（赤）。])

#part[仕事を内積で書く]

#step(4, [一定の力がする仕事])[
  一定の力 $bold(F)$ がはたらいて、物体がまっすぐ $Delta bold(r)$ だけ動くとします（図2.3）。仕事をするのは、動く向きの力の成分 $|bold(F)| cos theta$ だけなので、仕事は（動く向きの力）$times$（動いた距離）で
  $ W = |bold(F)| cos theta times |Delta bold(r)| = bold(F) dot Delta bold(r) $
  です。成分で書くと $W = F_x Delta x + F_y Delta y + F_z Delta z$ で、各軸の向きについての、第1巻の「力 $times$ 変位」の和になっています。
]

#zu("2.3", fig23, [台車を斜め上に引く力 $bold(F)$（赤）。変位 $Delta bold(r)$（青）の向きの成分 $|bold(F)| cos theta$ だけが仕事をする。])

#readeq[
  - #strong[意味]：動く向きの力の成分 $|bold(F)| cos theta$ と、動いた距離 $|Delta bold(r)|$ の積です。
  - #strong[符号]：力と変位のなす角が鋭角なら正、直角なら0、鈍角なら負です。
  - #strong[単位]：N と m の積の N·m で、第1巻の仕事と同じ J です。
  - #strong[確かめ]：力も変位も $x$ 軸の向きなら、$bold(F) = (F, 0, 0)$、$Delta bold(r) = (Delta x, 0, 0)$ で、$W = F Delta x$ と第1巻の仕事に戻ります。
]

#example("read-5",title: [斜めに引く力と、重力のする仕事])[
  水平な床の上の台車を、大きさ 20 N の力で、水平から $60 degree$ 上向きに引いて、3.0 m 動かします。動く向きに $x$ 軸、鉛直上向きに $z$ 軸をとると、力と変位は
  $ bold(F) = (20 cos 60 degree, 0, 20 sin 60 degree) approx (10, 0, 17) "N", quad Delta bold(r) = (3.0, 0, 0) "m" $
  です。仕事は
  $ W = bold(F) dot Delta bold(r) = 10 times 3.0 + 0 + 17 times 0 = 30 "J" $
  です。台車の質量を $m$、床が台車を押す力の大きさを $N$ とすると、重力 $(0, 0, -m g)$ と床が押す力 $(0, 0, N)$ は、変位と直交するので、このあいだに仕事をしません。

  次に、質量 $m$ の物体が、斜面に沿って $Delta bold(r) = (4.0, 0, 3.0)$~m だけ動くとき、重力がする仕事は
  $ W = (0, 0, -m g) dot (4.0, 0, 3.0) = -3.0 m g $
  です。斜面の長さや傾きによらず、上がった高さ 3.0 m だけで決まります。
]

#misread[
  「内積は、2つのベクトルをかけたベクトル」は誤りです。内積は1つの数で、向きをもちません。また、「内積が負なら計算の間違い」も誤りです。

  なす角が鈍角なら内積は負で、仕事なら、力が動きを妨げていること（ブレーキの力など）を表します。
]

#stuck[
  #qa(
    [なす角 $theta$ は、どちらからどちらへ測るのですか。],
    [2つの矢印の始点をそろえたときの、開いた角の大きさで、0から $pi$ のあいだにとります。どちらから測っても同じ大きさになり、$cos theta$ の値も同じなので、向きは気にしなくてかまいません。],
  )
]

#summary[内積は $bold(A) dot bold(B) = A_x B_x + A_y B_y + A_z B_z = |bold(A)| |bold(B)| cos theta$ で、1つの数です。\ 内積が0なら直交し、一定の力がまっすぐな変位にする仕事は $W = bold(F) dot Delta bold(r)$ です。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  $bold(A) = (2, -1, 2)$、$bold(B) = (1, 2, 2)$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(A) dot bold(B)$ を求めなさい。],
    [(2)　$bold(A)$ と $bold(B)$ のなす角 $theta$ の $cos theta$ を求めなさい。],
    [(3)　$bold(B)$ の、$bold(A)$ の向きの成分を求め、$bold(B)$ を、$bold(A)$ に平行なベクトルと $bold(A)$ に直交するベクトルの和に分けなさい。直交することも、内積で確かめなさい。],
  )
]

#exercise("s2.2", [2.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(1, k, 2)$ と $(3, -1, k)$ が直交するような数 $k$ を求めなさい。],
    [(2)　$(1, 0, 0)$ と $(0, 1, 1)$ の両方に直交する単位ベクトルを、$(a, b, c)$ とおいて、内積の条件から求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  水平な床の上の箱を、力 $bold(F) = (30, 0, 40)$~N で引いて、$x$ の向きに 5.0 m 動かします（$z$ 軸は鉛直上向き）。

  床は箱に、摩擦力 $(-25, 0, 0)$~N をおよぼします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(F)$ と摩擦力が、それぞれする仕事を求めなさい。],
    [(2)　重力と、床が箱を押し上げる力は、仕事をしません。その理由を、内積を使って説明しなさい。],
  )
]

#exercise("s2.4", [2.4])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ステップ1の内積の決まりだけを使って、$|bold(A) + bold(B)|^2 = |bold(A)|^2 + |bold(B)|^2 + 2 bold(A) dot bold(B)$ を示しなさい。また、このことから、$bold(A)$ と $bold(B)$ が直交するとき、空間でも三平方の定理が成り立つことを説明しなさい。],
    [(2)　平行でない $bold(A)$、$bold(B)$ のなす角を $theta$ とします。$bold(A)$ の終点に $bold(B)$ の始点をつなぐと、$bold(A)$、$bold(B)$、$bold(A) + bold(B)$ は三角形を作り、$bold(A)$ と $bold(B)$ の矢印がはさむ角は $pi - theta$ です。この三角形に余弦定理を使って (1) と比べ、ステップ2とは別の道で、$bold(A) dot bold(B) = |bold(A)| |bold(B)| cos theta$ を導きなさい。],
  )
]

#deepdive[
  内積は、ベクトルの長さと角を決める道具です。矢印でないもの、たとえば関数どうしにも内積を定義でき、それが、関数を「直交する関数」の和に分けるフーリエ級数の土台になります。

  この考え方は、第8巻第7節「内積空間と直交基底」と、第8巻第10節「関数のベクトル空間」で扱います。

  また、相対論では、時間と空間をまとめた4元ベクトルに、符号の一部が違う内積を使います。それは第30巻第1節「4元ベクトル」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([内積を成分で計算し、その決まりを使える], [内積の定義、ステップ1、確認問題2.1(1)・2.4(1)]),
  ([内積が $|bold(A)| |bold(B)| cos theta$ と等しいことを、余弦定理から導ける], [ステップ2、図2.1、定理、式を読む、確認問題2.4(2)]),
  ([なす角と、ある向きの成分を求め、ベクトルを直交する2つに分けられる], [#study-ref("read-4")[解説例「2つのベクトルのなす角」]、直交の定義、ステップ3、図2.2、確認問題2.1(2)(3)・2.2]),
  ([一定の力がする仕事を、内積で書ける], [ステップ4、図2.3、#study-ref("read-5")[解説例「斜めに引く力と、重力のする仕事」]、確認問題2.3]),
)

#nextsec([第3節　外積])[
  内積は、2つのベクトルから1つの数を作りました。次の節では、2つのベクトルから、その両方に垂直なベクトルを作る外積を導入します。

  外積は、2つのベクトルが作る平行四辺形の面積と、その面の向きを表し、回転を扱うときの道具になります。
]
]
