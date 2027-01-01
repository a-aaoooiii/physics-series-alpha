#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：2~次元の結晶。格子点（小さな黒点）ごとに、大きな青の原子と小さな橙の原子を同じ向きに置く。
// 基本並進ベクトル a1 = (1.0, 0)、a2 = (0.35, 0.9)（オレンジ・緑の矢印）と、その平行四辺形（単位胞、薄い青）。
// 別の選び方 a1' = a1、a2' = a1 + a2 の平行四辺形（破線）も同じ面積。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a1 = (1.05, 0.0)
  let a2 = (0.38, 0.92)
  let P(i, j) = (i * a1.at(0) + j * a2.at(0), i * a1.at(1) + j * a2.at(1))
  line(P(1, 1), P(2, 1), P(2, 2), P(1, 2), close: true, fill: c.blue-l.lighten(30%), stroke: 0.6pt + c.blue)
  line(P(3, 1), P(4, 1), P(5, 2), P(4, 2), close: true, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  for i in range(-2, 8) {
    for j in range(0, 4) {
      let p = P(i, j)
      if p.at(0) > -0.1 and p.at(0) < 6.6 {
        circle(p, radius: 0.14, fill: c.blue.lighten(25%), stroke: none)
        circle((p.at(0) + 0.42, p.at(1) + 0.24), radius: 0.075, fill: c.orange, stroke: none)
        circle(p, radius: 0.035, fill: c.ink, stroke: none)
      }
    }
  }
  arr(P(1, 1), P(2, 1), color: c.orange, w: 1.2pt, s: 0.5)
  arr(P(1, 1), P(1, 2), color: c.green, w: 1.2pt, s: 0.5)
  content((P(1.5, 1).at(0), P(1.5, 1).at(1) - 0.1), anchor: "north", lab(size: 8pt, fill: c.orange)[$bold(a)_1$])
  content((P(1, 1.5).at(0) - 0.12, P(1, 1.5).at(1)), anchor: "east", lab(size: 8pt, fill: c.green)[$bold(a)_2$])
  content((P(5, 2).at(0) + 0.25, P(5, 2).at(1) - 0.22), anchor: "west", lab(size: 7.5pt, fill: c.sub)[別の選び方])
})

// 図1.2：立方格子の慣用の単位胞（斜めから見た立方体）。(a) 単純立方、(b) 体心立方、(c) 面心立方。
// 頂点の格子点（青）、体心（橙）、面心（緑）。
#let cube(ox, kind) = {
  import cetz.draw: *
  let a = 1.5
  let dx = 0.55
  let dy = 0.4
  let P(x, y, z) = (ox + x * a + z * dx, y * a + z * dy)
  let edges = (
    ((0,0,0),(1,0,0)), ((0,0,0),(0,1,0)), ((1,0,0),(1,1,0)), ((0,1,0),(1,1,0)),
    ((0,0,1),(1,0,1)), ((0,0,1),(0,1,1)), ((1,0,1),(1,1,1)), ((0,1,1),(1,1,1)),
    ((0,0,0),(0,0,1)), ((1,0,0),(1,0,1)), ((0,1,0),(0,1,1)), ((1,1,0),(1,1,1)),
  )
  for (p, q) in edges {
    let back = (p == (0, 0, 1) or q == (0, 0, 1))
    line(P(..p), P(..q), stroke: if back { (paint: c.sub, thickness: 0.5pt, dash: "dashed") } else { 0.6pt + c.sub })
  }
  for x in (0, 1) { for y in (0, 1) { for z in (0, 1) {
    circle(P(x, y, z), radius: 0.09, fill: c.blue, stroke: none)
  } } }
  if kind == "bcc" {
    circle(P(0.5, 0.5, 0.5), radius: 0.09, fill: c.orange, stroke: none)
  }
  if kind == "fcc" {
    for f in ((0.5, 0.5, 0), (0.5, 0.5, 1), (0.5, 0, 0.5), (0.5, 1, 0.5), (0, 0.5, 0.5), (1, 0.5, 0.5)) {
      circle(P(..f), radius: 0.09, fill: c.green, stroke: none)
    }
  }
}
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  cube(0, "sc")
  cube(3.4, "bcc")
  cube(6.8, "fcc")
  content((1.0, -0.25), anchor: "north", lab(size: 8.5pt)[(a) 単純立方])
  content((4.4, -0.25), anchor: "north", lab(size: 8.5pt)[(b) 体心立方])
  content((7.8, -0.25), anchor: "north", lab(size: 8.5pt)[(c) 面心立方])
})

// 図1.3：(a) 正方形の格子（90°の回転で重なる）、(b) 正三角形の格子（60°の回転で重なる）、
// (c) 正五角形を1つの点のまわりに3つ置くと、36°のすき間が残る（108° × 3 = 324°）。
#let fig13 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sq = 0.62
  for i in range(0, 4) { for j in range(0, 4) {
    circle((i * sq, j * sq), radius: 0.06, fill: c.blue, stroke: none)
  } }
  arc((1.5 * sq + 0.5, 1.5 * sq), start: 0deg, stop: 90deg, radius: 0.5, stroke: 0.8pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.4))
  circle((1.5 * sq, 1.5 * sq), radius: 0.04, fill: c.orange, stroke: none)
  content((0.93, -0.3), anchor: "north", lab(size: 8.5pt)[(a) 90°])
  let ox = 3.4
  let hx = 0.62
  for j in range(0, 4) { for i in range(0, 4) {
    let x = ox + i * hx + calc.rem(j, 2) * hx / 2
    circle((x, j * hx * 0.866), radius: 0.06, fill: c.blue, stroke: none)
  } }
  let cx = ox + 1 * hx + hx / 2
  let cy = 1 * hx * 0.866
  arc((cx + 0.45, cy), start: 0deg, stop: 60deg, radius: 0.45, stroke: 0.8pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.4))
  circle((cx, cy), radius: 0.04, fill: c.orange, stroke: none)
  content((ox + 1.1, -0.3), anchor: "north", lab(size: 8.5pt)[(b) 60°])
  let px = 7.6
  let py = 0.9
  let r5 = 0.62
  for k in range(0, 3) {
    let th0 = 90deg + k * 108deg
    // 頂点 (px, py) を共有する正五角形：中心は頂点から角 th0 の向きに、外接円の半径 r5 だけ離れた点
    let ccx = px + r5 * calc.cos(th0)
    let ccy = py + r5 * calc.sin(th0)
    let start = th0 + 180deg
    let verts = range(0, 5).map(i => (ccx + r5 * calc.cos(start + i * 72deg), ccy + r5 * calc.sin(start + i * 72deg)))
    line(..verts, close: true, fill: c.blue-l.lighten(20%), stroke: 0.6pt + c.blue)
  }
  circle((px, py), radius: 0.04, fill: c.red, stroke: none)
  content((px + 0.72, py + 0.22), anchor: "west", lab(size: 7.5pt, fill: c.red)[すき間 36°])
  content((px + 0.1, -0.3), anchor: "north", lab(size: 8.5pt)[(c) 正五角形])
})

#opener(no: 1, title: [結晶と格子], subtitle: [原子の並びを、くり返しの点と、そこに置く原子の組に分ける])

#goals(time: [70〜90分],
  [結晶を、#strong[ブラベ格子] $bold(R) = n_1 bold(a)_1 + n_2 bold(a)_2 + n_3 bold(a)_3$と、各格子点に置く原子の組に分けて書ける],
  [#strong[単位胞]の体積をスカラー三重積で求め、単純立方・体心立方・面心立方の格子の、いちばん近い格子点の数と距離、球の詰まり具合を求められる],
  [格子を自分自身に重ねる回転が、1・2・3・4・6~回の回転に限られることを、回転行列のトレースから示せる],
)

#prereq[#box[第4巻]#sym.wj;#box[第3節]（スカラー三重積）、#box[第8巻]#sym.wj;#box[第2・4・5・8節]（回転行列、基底、行列式、基底の取り替え）、#box[第9巻]#sym.wj;#box[第2節]（トレース）、#box[第46巻]#sym.wj;#box[第1節]（群）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

固体の多くは、原子が規則正しく並んだ結晶です。1~cm³の中の原子は$10^23$~個ほどもありますが、並び方には周期があるので、くり返しの単位を1~つ調べれば、全体がわかります。

この巻では、この周期を手がかりに、結晶の構造（#box[第1〜4節]）、原子の振動（#box[第5〜7節]）、結晶をまとめる力（#box[第8節]）を順に調べます。

まず、結晶をどの向きにどれだけずらすと元の並びに重なるかを、ベクトルで表します。

#recall(src: [#box[第4巻]#sym.wj;#box[第3節]、#box[第8巻]#sym.wj;#box[第2・4・5・8節]、#box[第9巻]#sym.wj;#box[第2節]、#box[第46巻]#sym.wj;#box[第1節]])[
  - 基底（#box[第8巻]#sym.wj;#box[第4節]）：3~次元の空間では、1#sym.wj;次独立な3~つのベクトルが基底になり、どのベクトルも、その1#sym.wj;次結合（線形結合）でただ1~通りに書けます。
  - スカラー三重積（#box[第4巻]#sym.wj;#box[第3節]）：$bold(a) dot (bold(b) times bold(c))$の大きさは、$bold(a)$、$bold(b)$、$bold(c)$の作る平行六面体の体積です。
  - 行列式（#box[第8巻]#sym.wj;#box[第5節]）：スカラー三重積は、3~つのベクトルの成分を並べた行列の行列式です。$det(A B) = det A det B$で、成分が整数の行列の行列式は整数です。
  - 回転行列とトレース（#box[第8巻]#sym.wj;#box[第2・8節]、#box[第9巻]#sym.wj;#box[第2節]）：$z$#sym.wj;軸のまわりの角$theta$の回転の行列と、そのトレース（対角成分の和）は次のとおりです。トレースは、基底を取り替えても変わりません。
    $ mat(cos theta, -sin theta, 0; sin theta, cos theta, 0; 0, 0, 1), quad "tr" med = 1 + 2 cos theta $
  - 群（#box[第46巻]#sym.wj;#box[第1節]）：かけ算について閉じていて、結合法則が成り立ち、単位元と逆元をもつ集まりを群と呼びます。図形を自分自身に重ねる操作の集まりは、群です。
]

#part[格子と原子の組]

#step(1, [くり返しを表す点の集まり])[
  結晶の中の1#sym.wj;点を選び、結晶全体をずらしてぴったり重なるずらし方（並進）をすべて集めます。ずらす向きと長さを表すベクトルは、1#sym.wj;次独立な3~つのベクトル$bold(a)_1$、$bold(a)_2$、$bold(a)_3$の、整数の係数の1#sym.wj;次結合で書けます。

  これらのベクトルの先の点の集まりを、格子と呼びます（1#sym.wj;次結合で書けることは、この巻では証明しません）。
]

#definition(title: [定義　ブラベ格子])[
  1#sym.wj;次独立な3~つのベクトル$bold(a)_1$、$bold(a)_2$、$bold(a)_3$と整数$n_1$、$n_2$、$n_3$で
  $ bold(R) = n_1 bold(a)_1 + n_2 bold(a)_2 + n_3 bold(a)_3 $
  と書ける点の集まりを、#strong[ブラベ格子]（Bravais lattice）と呼び、その点を格子点、$bold(a)_1$、$bold(a)_2$、$bold(a)_3$を基本並進ベクトルと呼びます。

  どの格子点から見ても、まわりの格子点の並びは同じです。
]

#step(2, [格子点に原子の組を置く])[
  結晶は、ブラベ格子の各格子点$bold(R)$に、同じ原子の組を同じ向きに置いたものです。組の中の原子の位置を$bold(R) + bold(d)_j$（$j = 1, 2, dots$）と書き、この原子の組を基本構造（basis）と呼びます（図1.1）。

  たとえば食塩NaClの結晶は、後で見る面心立方格子の各格子点に、Naを$bold(d)_1 = bold(0)$、Clを$bold(d)_2 = (a slash 2)(1, 0, 0)$に置いたものです（$a$はステップ5の立方体の1辺）。
]

#zu("1.1", fig11, [2~次元の結晶。格子点（黒い点）ごとに、大きな原子と小さな原子の組（基本構造）を同じ向きに置く。$bold(a)_1$、$bold(a)_2$の平行四辺形（薄い青）が単位胞。破線は別の基本並進ベクトル$bold(a)_1$、$bold(a)_1 + bold(a)_2$の平行四辺形で、面積は同じ。])

#part[単位胞]

#step(3, [くり返しの単位の体積])[
  $bold(a)_1$、$bold(a)_2$、$bold(a)_3$の作る平行六面体を、すべての格子点$bold(R)$の分だけずらすと、空間を重なりもすき間もなく埋めます。

  8~つの頂点の格子点は、それぞれ8~つの平行六面体で分け合うので、1~つの平行六面体に格子点はちょうど$8 times 1 slash 8 = 1$~個です。その体積は、スカラー三重積で
  $ V_"c" = abs(bold(a)_1 dot (bold(a)_2 times bold(a)_3)) $
  です。
]

#definition(title: [定義　単位胞])[
  格子の並進（その一部だけでもよい）で重ねると、結晶全体を重なりもすき間もなく埋める、くり返しの単位の領域を、#strong[単位胞]（unit cell）と呼びます。

  $bold(a)_1$、$bold(a)_2$、$bold(a)_3$の作る平行六面体は、すべての並進で重ねて埋める単位胞で、格子点を1~つだけ含みます。
]

#step(4, [基本並進ベクトルの選び方])[
  同じ格子に、基本並進ベクトルの選び方はたくさんあります（図1.1の破線）。別の組を$bold(a)'_i = sum_j M_(i j) bold(a)_j$とすると、$bold(a)'_i$は格子点なので$M_(i j)$は整数で、逆に$bold(a)_j$も$bold(a)'_i$の整数の係数の1#sym.wj;次結合なので、逆行列$M^(-1)$の成分も整数です。

  $det M$と$det M^(-1) = 1 slash det M$がどちらも整数なので、$det M = plus.minus 1$です。スカラー三重積は$det M$~倍になるので、体積は変わりません。
]

#theorem(title: [定理　単位胞の体積])[
  基本並進ベクトルの作る単位胞の体積$V_"c" = abs(bold(a)_1 dot (bold(a)_2 times bold(a)_3))$は、基本並進ベクトルの選び方によらず、格子点1~つあたりの体積に等しくなります。

  格子点の数密度は$1 slash V_"c"$です。
]

#step(5, [立方体の格子])[
  よく現れる3~つの格子を、1辺$a$の立方体で表します（図1.2）。この立方体は、辺の向きの並進$a (n_1, n_2, n_3)$だけで重ねて空間を埋める単位胞で、慣用の単位胞（conventional unit cell）と呼びます。

  #strong[単純立方格子]（simple cubic）は立方体の頂点だけ、#strong[体心立方格子]（body-centered cubic）は頂点と立方体の中心、#strong[面心立方格子]（face-centered cubic）は頂点と6~つの面の中心に格子点があります。

  面の中心は2~つの立方体で分け合うので、立方体1~つあたりの格子点の数は、それぞれ$1$、$1 + 1 = 2$、$1 + 6 slash 2 = 4$です。基本並進ベクトルは、たとえば
  $ "体心立方" : quad a / 2 (-1, 1, 1), quad a / 2 (1, -1, 1), quad a / 2 (1, 1, -1) $
  $ "面心立方" : quad a / 2 (0, 1, 1), quad a / 2 (1, 0, 1), quad a / 2 (1, 1, 0) $
  で、単位胞の体積は$a^3 slash 2$と$a^3 slash 4$です（確認問題1.1）。
]

#zu("1.2", fig12, [立方体の格子の慣用の単位胞。(a)単純立方（頂点だけ）、(b)体心立方（立方体の中心にも）、(c)面心立方（6~つの面の中心にも）。立方体1~つあたりの格子点は1、2、4~個。])

#example("read-1",split:false,title: [銅の密度])[
  銅の結晶は、1辺$a = 0.361$~nmの面心立方格子の各格子点に、銅の原子を1~つずつ置いたものです。原子の数密度は
  $ n = 4 / a^3 = 4 / (0.361 times 10^(-9) "m")^3 approx 8.50 times 10^28 space "m"^(-3) $
  です。原子1~つの質量は、銅の原子量63.55に原子質量単位$1.6605 times 10^(-27)$~kgをかけて$1.055 times 10^(-25)$~kgなので、密度は$n$との積で
  $ rho = 8.50 times 10^28 space "m"^(-3) med times 1.055 times 10^(-25) "kg" med approx 8.97 times 10^3 space "kg/m"^3 $
  です。測られた値$8.96 times 10^3$~#box[kg/m³]とよく合います。いちばん近い原子までの距離は、面の対角線の半分$a slash sqrt(2) approx 0.255$~nmです。
]

#part[格子の回転の対称性]

#step(6, [格子を重ねる回転は、整数の行列])[
  ある軸のまわりの角$theta$の回転で、格子が自分自身に重なるとします。回転は格子点を格子点に移すので、$bold(a)_1$、$bold(a)_2$、$bold(a)_3$の行き先も、それらの整数の係数の1#sym.wj;次結合です。

  したがって、基底$bold(a)_1$、$bold(a)_2$、$bold(a)_3$で書いた回転の行列の成分は整数で、トレースも整数です。トレースは基底を取り替えても変わらないので、$z$#sym.wj;軸を回転の軸にとった思い出そうの行列のトレースと同じで
  $ 1 + 2 cos theta = med "整数", quad "つまり" quad 2 cos theta in {-2, -1, 0, 1, 2} $
  です。$theta$は$180 degree$、$120 degree$、$90 degree$、$60 degree$、$0 degree$のどれかに限られます。
]

#theorem(title: [定理　結晶の回転の対称性])[
  格子を自分自身に重ねる回転は、1~回・2~回・3~回・4~回・6~回の回転（$360 degree$、$180 degree$、$120 degree$、$90 degree$、$60 degree$の回転）に限られます。

  5~回の回転や、7~回以上の回転で重なる格子はありません。
]

#zu("1.3", fig13, [(a)正方形の格子は$90 degree$の回転で、(b)正三角形の格子は$60 degree$の回転で重なる。(c)正五角形を1~つの点のまわりに3~つ並べると、内角は$108 degree times 3 = 324 degree$で$36 degree$のすき間が残り、平面を埋められない。])

#readeq[
  - #strong[群]：1~つの点を止めて格子を自分自身に重ねる回転・鏡映・反転は、#box[第46巻]#sym.wj;#box[第1節]の意味で群をなし、格子の点群と呼びます。並進もあわせた群を空間群と呼び、3~次元の結晶の空間群は230~個あります。
  - #strong[ブラベ格子の種類]：点群に並進もあわせた対称性で分けると、3~次元のブラベ格子は14~種類です（点群だけで分けた7~つの組は、結晶系と呼ばれます）。この節の3~つの立方体の格子は、点群は同じですが、14~種類のうちの別々の3~つです。
]

#stuck[
  #qa(
    [格子点に、原子がなくてもよいのですか。],
    [かまいません。格子点は、くり返しを表す数学の点で、原点をどこに選ぶかは自由です。原子はいつも$bold(R) + bold(d)_j$にあり、格子点に原子が重なるかどうかは、$bold(d)_j$の選び方しだいです。],
  )
]

#misread[
  「どんな結晶でも、原子の位置そのものがブラベ格子になる」というのは誤りです。ダイヤモンドの炭素の位置は、面心立方格子の各格子点に、2~つの原子$bold(0)$と$(a slash 4)(1, 1, 1)$を置いたもので、原子の位置だけを集めても、どの点から見ても同じ並びになるブラベ格子にはなりません。

  2~つの原子のまわりでは、結合の向きが反対だからです。
]

#summary[結晶は、ブラベ格子の各点に、同じ原子の組を置いたものです。\ 単位胞の体積は選び方によらず、回転の対称性は1・2・3・4・6~回だけです。]

#exercise("E1-0", [1つおきに原子を替えた列],kind:[例題])[
直線上の位置$n a$に、整数$n$が偶数なら原子Aを、奇数なら原子Bを置きます。$a>0$です。最短の正の並進距離と、原点を左端とする基本の単位胞に入る原子の位置を求めてください。

BをすべてAに替えるとどうなりますか。右端の原子は次の胞に含めます。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  立方体の格子を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　体心立方格子と面心立方格子の、ステップ5の基本並進ベクトルの作る単位胞の体積が$a^3 slash 2$と$a^3 slash 4$であることを、スカラー三重積で確かめなさい。],
    [(2)　単純立方・体心立方・面心立方の格子で、いちばん近い格子点の数と、そこまでの距離を求めなさい。],
    [(3)　面心立方格子の格子点$a (1, 0, 0)$を、ステップ5の基本並進ベクトルの整数の係数の1#sym.wj;次結合で書きなさい。また、食塩のClの位置$(a slash 2)(1, 0, 0)$（ステップ2）は格子点ではないことを示し、食塩の基本構造に原子が2~つ要る理由を説明しなさい。],
  )
]

#exercise("s1.2", [1.2])[
  球の詰まり具合と密度を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　いちばん近い格子点どうしが接する同じ球を格子点に置くとき、球の体積の合計が空間に占める割合（充填率）を、単純立方・体心立方・面心立方の格子について求めなさい。],
    [(2)　アルミニウムは、1辺0.405~nmの面心立方格子に原子を1~つずつ置いた結晶です。モル質量26.98~#box[g/mol]として、密度を求めなさい（アボガドロ定数$6.022 times 10^23$/mol）。],
    [(3)　2~次元の格子$bold(a)_1 = (1, 0)$、$bold(a)_2 = (1 slash 2, sqrt(3) slash 2)$について、$bold(a)'_1 = bold(a)_1$、$bold(a)'_2 = bold(a)_1 + bold(a)_2$も同じ格子の基本並進ベクトルであることを、行列$M$と$det M$で確かめなさい。],
  )
]

#exercise("s1.3", [1.3])[
  格子の回転の対称性を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　2~次元の正方形の格子$bold(a)_1 = (1, 0)$、$bold(a)_2 = (0, 1)$で、$90 degree$の回転を基底$bold(a)_1$、$bold(a)_2$で書いた行列を求め、成分が整数であることを確かめなさい。],
    [(2)　2~次元の正三角形の格子$bold(a)_1 = (1, 0)$、$bold(a)_2 = (1 slash 2, sqrt(3) slash 2)$で、$60 degree$の回転の行列を、基底$bold(a)_1$、$bold(a)_2$で求めなさい。トレースが$2 cos 60 degree$になることも確かめなさい。],
    [(3)　2~次元の格子では、回転の行列のトレースは$2 cos theta$です。これを使って、平面の格子にも5~回の回転の対称性がないことを示しなさい。],
  )
]

#deepdive[
  1982~年、シェヒトマンは、急に冷やしたアルミニウムとマンガンの合金の電子線の回折の像に、5~回の回転の対称性を見つけました（1984~年に発表）。

  この節の定理から、周期のある結晶ではありえない対称性です。この物質は、原子が規則正しく並ぶのに周期をもたない「準結晶」で、平面を2~種類のひし形で周期なしに埋めるペンローズのタイル張りが、その2~次元の模型になります。

  シェヒトマンは、2011~年のノーベル化学賞を受けました。回折の像が並び方の何を映すかは、#box[第3節]「X線回折」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([結晶を、ブラベ格子と、各格子点に置く原子の組に分けて書ける], [ステップ1・2、定義（ブラベ格子）、図1.1、手が止まりやすいところ、よくある誤解、確認問題1.1(3)]),
  ([単位胞の体積を求め、立方体の格子のいちばん近い格子点と、球の詰まり具合を求められる], [ステップ3〜5、定義（単位胞）、定理（単位胞の体積）、図1.2、#study-ref("read-1")[解説例「銅の密度」]、確認問題1.1・1.2]),
  ([格子を重ねる回転が、1・2・3・4・6~回に限られることを示せる], [ステップ6、定理（結晶の回転の対称性）、図1.3、式を読む、確認問題1.3]),
)

#nextsec([第2節　逆格子])[
  周期をもつ関数は、格子の周期に合った平面波の重ね合わせで書けます。その平面波の波数ベクトルの集まり（逆格子）が、回折や振動を調べるときの舞台になります。
]
]
