#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：L_z が生み出す変換（ε を見やすく 0.6 rad にした）。位置 r = (1.8, 0.4)（青）と運動量 p = (0.5, 0.6)（青の矢印、r から描く）が、
// どちらも z 軸のまわりに角 ε だけ回って r′、p′（橙）になる。灰色の破線は原点を中心とする円弧。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.35
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.3, 0), (2.7 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 2.45 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.75 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.5 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let a = 0.6
  let rot(v) = (v.at(0) * calc.cos(a) - v.at(1) * calc.sin(a), v.at(0) * calc.sin(a) + v.at(1) * calc.cos(a))
  let r = (1.8, 0.4)
  let pv = (0.5, 0.6)
  let r2 = rot(r)
  let p2 = rot(pv)
  let rr = calc.sqrt(r.at(0) * r.at(0) + r.at(1) * r.at(1))
  let a0 = calc.atan2(r.at(0), r.at(1)) / 1rad
  curve(u => (rr * calc.cos(u) * s, rr * calc.sin(u) * s), a0, a0 + a, n: 30, stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  curve(u => (0.45 * calc.cos(u) * s, 0.45 * calc.sin(u) * s), a0, a0 + a, n: 20, stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.6 * calc.cos(a0 + a / 2) * s, 0.6 * calc.sin(a0 + a / 2) * s), anchor: "center", lab(size: 8pt, fill: c.sub)[$epsilon$])
  arr((0, 0), (r.at(0) * s, r.at(1) * s), color: c.blue, w: 1pt)
  arr((0, 0), (r2.at(0) * s, r2.at(1) * s), color: c.orange, w: 1pt)
  arr((r.at(0) * s, r.at(1) * s), ((r.at(0) + pv.at(0)) * s, (r.at(1) + pv.at(1)) * s), color: c.blue, w: 1.1pt)
  arr((r2.at(0) * s, r2.at(1) * s), ((r2.at(0) + p2.at(0)) * s, (r2.at(1) + p2.at(1)) * s), color: c.orange, w: 1.1pt)
  content((0.95 * s, 0.17 * s), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$bold(r)$])
  content(((r.at(0) + pv.at(0)) * s + 0.06, (r.at(1) + pv.at(1)) * s), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(p)$])
  content((0.6 * s, 0.72 * s), anchor: "south-east", lab(size: 8pt, fill: c.orange)[$bold(r)'$])
  content(((r2.at(0) + p2.at(0)) * s - 0.06, (r2.at(1) + p2.at(1)) * s), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(p)'$])
})

#opener(no: 9, title: [回転の生成子], subtitle: [保存される量は、対称性の変換を生み出す量でもある])

#goals(time: [80〜100分],
  [関数 $G$ が生み出す微小変換 $delta q = epsilon partial G \/ partial p$、$delta p = -epsilon partial G \/ partial q$ を $delta f = epsilon {f, G}$ と書き、運動量が平行移動を、角運動量が回転を生み出すことを確かめられる],
  [$H$ が $G$ の変換で変わらないことと、$G$ が保存されること（${G, H} = 0$）が同じであることを示せる],
  [#strong[角運動量のポアソン括弧] ${L_x, L_y} = L_z$ を計算し、中心力のもとで角運動量が保存されることを、括弧で確かめられる],
)

#prereq[第4・5節（ポアソン括弧とその規則、母関数 $F_2$）、第13巻第2・6節（ネーターの定理と小さな回転、回す順序で結果が変わること）、第4巻第3節（外積）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第13巻では、ネーターの定理で、ラグランジアンの対称性から保存量を導きました。系をずらす対称性からは運動量が、回す対称性からは角運動量が出てきました。

対称性と保存量は、どちらが先というより、表と裏の関係にあるように見えます。

ハミルトン形式では、この関係がもっとはっきりします。保存量そのものが、ポアソン括弧を通して、対称性の変換を「生み出す」のです。

運動量は平行移動を、角運動量は回転を、ハミルトニアンは時間の進みを生み出します。この節では、この見方を作り、角運動量の成分どうしの括弧が、回転の性質（回す順番で結果が変わること）をそのまま映していることを見ます。

量子力学の角運動量も、この括弧の関係を出発点にします（深追い注意）。

#recall(src: [第4・5節、第13巻第2・6節、第4巻第3節])[
  - ポアソン括弧（第4節）：$upright(d) f \/ upright(d) t = {f, H} + partial f \/ partial t$ です。括弧は反対称で、積の規則 ${f g, h} = {f, h} g + f {g, h}$ と、基本の括弧 ${q_i, p_j} = delta_(i j)$ を満たします。
  - 母関数 $F_2$（第5節）：$p_j = partial F_2 \/ partial q_j$、$Q_j = partial F_2 \/ partial P_j$ で正準変換が作れます。たとえば $F_2 = sum_j q_j P_j$ は、何も変えない変換です。
  - ネーターの定理（第13巻第2節）：微小変換 $q_j -> q_j + epsilon xi_j$ でラグランジアンが変わらなければ、$sum_j p_j xi_j$ は一定です。
  - 回す順序（第13巻第6節）：違う軸のまわりの回転は、順番を入れかえると結果が変わります。
  - 小さな回転（第13巻第2節）：軸 $bold(n)$ のまわりに角 $epsilon$ だけ回すと、$bold(r)$ は $epsilon bold(n) times bold(r)$ だけ動きます。外積（第4巻第3節）で $bold(e)_z times (x, y, z) = (-y, x, 0)$ です。
]

#part[変換を生み出す関数]

#step(1, [何も変えない変換を、少しだけ変える])[
  第5節の母関数 $F_2 = sum_j q_j P_j$ は、何も変えない変換でした。これに、小さな数 $epsilon$ と、ある関数 $G(q, P)$ をかけた項を足した
  $ F_2 = sum_j q_j P_j + epsilon G(q, P) $
  を考えます。第5節の式から
  $ p_j = P_j + epsilon (partial G) / (partial q_j), quad Q_j = q_j + epsilon (partial G) / (partial P_j) $
  です。$epsilon$ の1次までは、$G$ の偏微分の中の $P_j$ を $p_j$ に置きかえてかまわないので、変数の変わる量は
  $ delta q_j = Q_j - q_j = epsilon (partial G) / (partial p_j), quad delta p_j = P_j - p_j = -epsilon (partial G) / (partial q_j) $
  です。これは、ハミルトニアンの代わりに $G$ を使った正準方程式に、短い時間 $epsilon$ をかけた形です。
]

#step(2, [どんな量の変わり方も、$G$ との括弧])[
  相空間の上の量 $f(q, p)$ は、この変換で
  $ delta f = sum_j ((partial f) / (partial q_j) delta q_j + (partial f) / (partial p_j) delta p_j) = epsilon sum_j ((partial f) / (partial q_j) (partial G) / (partial p_j) - (partial f) / (partial p_j) (partial G) / (partial q_j)) = epsilon {f, G} $
  だけ変わります。
]

#definition(title: [定義　生成子])[
  微小な正準変換 $delta q_j = epsilon partial G \/ partial p_j$、$delta p_j = -epsilon partial G \/ partial q_j$ を、関数 $G$ が#strong[生み出す]変換と呼び、$G$ をその変換の#strong[生成子]（generator）と呼びます。

  量 $f$ は、この変換で $delta f = epsilon {f, G}$ だけ変わります。
]

#step(3, [運動量は平行移動を、ハミルトニアンは時間の進みを生み出す])[
  $G = p_x$（物体の $x$ の向きの運動量）とすると、$partial G \/ partial p_x = 1$ で、ほかの偏微分は0です。したがって $delta x = epsilon$ で、ほかは変わりません。運動量は、$x$ の向きの平行移動を生み出します。

  $G = H$ とすると、$delta q_j = epsilon partial H \/ partial p_j = epsilon dot(q)_j$、$delta p_j = epsilon dot(p)_j$ で、状態を時間 $epsilon$ だけ進める変換です。ハミルトニアンは、時間の進みを生み出します。

  $delta f = epsilon {f, H}$ は、第4節の $upright(d) f \/ upright(d) t = {f, H}$ と同じことです。$epsilon G$ は $F_2$ と同じ作用の単位をもつので、$epsilon$ の単位は $G$ で決まります（$G = p_x$ なら長さ、$G = H$ なら時間）。
]

#step(4, [角運動量は回転を生み出す])[
  この節の $L_x$、$L_y$、$L_z$ は、角運動量 $bold(L) = bold(r) times bold(p)$ の成分で、ラグランジアンではありません。1つの物体の $z$ 成分 $L_z = x p_y - y p_x$（第4節の $ell_z$）を生成子にすると
  $ delta x & = epsilon (partial L_z) / (partial p_x) = -epsilon y, quad & delta y & = epsilon (partial L_z) / (partial p_y) = epsilon x, \
  delta p_x & = -epsilon (partial L_z) / (partial x) = -epsilon p_y, quad & delta p_y & = -epsilon (partial L_z) / (partial y) = epsilon p_x $
  で、$z$ と $p_z$ は変わりません。$delta bold(r) = epsilon bold(e)_z times bold(r)$、$delta bold(p) = epsilon bold(e)_z times bold(p)$ で、位置も運動量も、$z$ 軸のまわりに角 $epsilon$ だけ回ります（図9.1）。

  $L_z$ は、$z$ 軸のまわりの#strong[回転の生成子]です。
]

#zu("9.1", fig91, [$L_z$ が生み出す変換（角 $epsilon$ を見やすく大きく描いた）。位置 $bold(r)$ と運動量 $bold(p)$（青）が、どちらも $z$ 軸（紙面の手前向き）のまわりに角 $epsilon$ だけ回って、$bold(r)'$ と $bold(p)'$（橙）になる。])

#part[対称性と保存量]

#step(5, [$H$ が変わらないことと、$G$ の保存は同じ])[
  $G$ が生み出す変換で、ハミルトニアンは $delta H = epsilon {H, G}$ だけ変わります。反対称性から ${H, G} = -{G, H}$ で、$G$ が時刻をじかに含まなければ、${G, H} = upright(d) G \/ upright(d) t$ なので
  $ delta H = -epsilon (dif G) / (dif t) $
  です。したがって、$delta H = 0$ と $upright(d) G \/ upright(d) t = 0$ は、同じことです。
]

#theorem(title: [生成子と保存量])[
  時刻をじかに含まない関数 $G$ について、次の3つは同じことです。
  - $G$ が生み出す変換で、ハミルトニアンが変わらない（$delta H = 0$）。
  - ${G, H} = 0$ です。
  - $G$ は運動のあいだ一定です。
  保存量は、その保存を生む対称性の変換の生成子です。
]

#step(6, [ネーターの定理との関係])[
  第13巻のネーターの定理では、微小変換 $delta q_j = epsilon xi_j (q)$ でラグランジアンが変わらないとき、$sum_j p_j xi_j$ が保存されました。

  これを生成子 $G$ とみると、$partial G \/ partial p_j = xi_j$ なので、$G$ が生み出す変換は $delta q_j = epsilon xi_j$ で、もとの変換そのものです。

  ネーターの保存量は、対称性の変換の生成子になっていたのです。回転では、$bold(xi) = bold(e)_z times bold(r)$ から $G = bold(p) dot (bold(e)_z times bold(r)) = L_z$ で、ステップ4と一致します。
]

#part[角運動量のポアソン括弧]

#step(7, [成分どうしの括弧])[
  $L_x = y p_z - z p_y$、$L_y = z p_x - x p_z$ の括弧を、1次の性質と積の規則（反対称性と合わせて ${f, g h} = {f, g} h + g {f, h}$ も）で、4つの組に分けて計算します。

  基本の括弧で0でないのは、${x, p_x} = {y, p_y} = {z, p_z} = 1$ だけです。
  - ${y p_z, z p_x} = y p_x {p_z, z} = -y p_x$（$y$ と $p_x$ は、残りのどちらとも括弧が0）
  - ${y p_z, x p_z} = 0$、${z p_y, z p_x} = 0$（0でない組がない）
  - ${z p_y, x p_z} = x p_y {z, p_z} = x p_y$
  したがって
  $ {L_x, L_y} = {y p_z, z p_x} - {y p_z, x p_z} - {z p_y, z p_x} + {z p_y, x p_z} = -y p_x + x p_y = L_z $
  です。名前を $x$ から $y$、$y$ から $z$、$z$ から $x$ へと順に回しても同じ計算になるので、${L_y, L_z} = L_x$、${L_z, L_x} = L_y$ です。
]

#theorem(title: [角運動量のポアソン括弧])[
  1つの物体の角運動量の成分は
  $ {L_x, L_y} = L_z, quad {L_y, L_z} = L_x, quad {L_z, L_x} = L_y $
  を満たします。これを#strong[角運動量のポアソン括弧]と呼びます。物体がいくつあっても、違う物体どうしの括弧は0なので、全角運動量で同じ関係が成り立ちます。
]

#readeq[
  - #strong[意味]：2つの軸のまわりの回転の生成子の括弧が、3つめの軸のまわりの回転の生成子になります。
  - #strong[符号]：入れかえると ${L_y, L_x} = -L_z$ です。$x -> y -> z -> x$ の順に並べた組だけが、正の符号になります。
  - #strong[単位]：左辺は（J·s）×（J·s）÷（J·s）で、右辺の角運動量の単位 J·s と同じです。
  - #strong[確かめ]：3つの関係を使うと、ヤコビの恒等式の3つの項は、どれも ${L_x, L_x} = 0$ のような同じものどうしの括弧になり、恒等式と合います。
]

#step(8, [括弧は、回す順番の違いを表す])[
  $x$ 軸のまわりの回転と $y$ 軸のまわりの回転は、順番を入れかえると結果が変わります（第13巻第6節）。

  小さな角 $epsilon$、$epsilon'$ では、その違いは $epsilon epsilon'$ の項だけでした。あとの回転は、先の回転で動いた点を回すので、点 $bold(r)$ を $x$ のまわり→$y$ のまわりの順に回したときと、逆の順のときにつく $epsilon epsilon'$ の項は
  $ epsilon epsilon' bold(e)_y times (bold(e)_x times bold(r)) = epsilon epsilon' (y, 0, 0), quad epsilon epsilon' bold(e)_x times (bold(e)_y times bold(r)) = epsilon epsilon' (0, x, 0) $
  で、後者から前者を引いた違い $epsilon epsilon' (-y, x, 0) = epsilon epsilon' bold(e)_z times bold(r)$ は、$z$ 軸のまわりに角 $epsilon epsilon'$ だけ回したときの動きです。生成子の括弧 ${L_x, L_y} = L_z$ は、この違いが $z$ 軸のまわりの回転であることを表しています。
]

#step(9, [中心力のもとでは、角運動量の3つの成分がすべて保存される])[
  回転は長さを変えないので、$r^2 = x^2 + y^2 + z^2$ と $p^2 = p_x^2 + p_y^2 + p_z^2$ は、$L_z$ が生み出す変換で変わりません。実際、積の規則から
  $ {L_z, x^2 + y^2} = 2 x {L_z, x} + 2 y {L_z, y} = 2 x y + 2 y (-x) = 0 $
  です（${L_z, x} = -partial L_z \/ partial p_x = y$、${L_z, y} = -x$）。${L_z, z^2} = 0$ で、運動量でも同じなので、${L_z, r^2} = 0$、${L_z, p^2} = 0$ です。

  中心力のハミルトニアン $H = p^2 \/ (2 m) + U(r)$ では、$U$ は $r^2$ だけで決まり、括弧の定義と連鎖律から ${L_z, U} = (upright(d) U \/ upright(d) (r^2)) {L_z, r^2} = 0$ です。

  したがって ${L_z, H} = 0$ で、$L_z$ は保存されます。$x$ 成分、$y$ 成分も同じで、角運動量のすべての成分が保存されます。

  中心力が「どの向きに回しても変わらない」対称性をもつことの、ハミルトン形式での表れです。
]

#misread[
  「${L_x, L_y} = L_z$ なので、$L_x$ と $L_y$ が保存されても、$L_z$ は保存されないことがある」は誤りです。第4節のポアソンの定理から、$L_x$ と $L_y$ が保存されるなら、その括弧 $L_z$ も保存されます。

  2つの軸のまわりの回転の対称性があれば、3つめの軸のまわりの対称性も自動的についてきます。
]

#stuck[
  #qa(
    [ステップ1で、$G$ の偏微分の中の $P_j$ を $p_j$ に置きかえてよいのはなぜですか。],
    [$P_j$ と $p_j$ の差は $epsilon$ の1次の量です。$epsilon partial G \/ partial q_j$ の中で $P_j$ を $p_j$ に置きかえると、その差は $epsilon$ に $epsilon$ の1次の量をかけたもので、$epsilon^2$ の程度です。$epsilon$ の1次だけを考えるので、無視できます。],
  )
]

#summary[$G$ が生み出す変換では $delta f = epsilon {f, G}$ で、$H$ を変えない $G$ は保存されます。\ 角運動量は回転を生み出し、${L_x, L_y} = L_z$ を満たします。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  角運動量の成分を $L_x=y p_z-z p_y$、$L_y=z p_x-x p_z$、$L_z=x p_y-y p_x$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ポアソン括弧の定義から、${L_y, L_z} = L_x$ を計算しなさい。],
    [(2)　$L_x$ が生み出す変換で、$y$、$z$、$p_y$、$p_z$ が変わる量を求め、位置も運動量も、$x$ 軸のまわりに角 $epsilon$ だけ回ることを確かめなさい。],
  )
]

#exercise("s9.2", [9.2])[
  鉛直上向きを $z$ とし、$H=(p_x^2+p_y^2+p_z^2) \/ (2m)+m g z$ とします。角運動量は $L_z=x p_y-y p_x$、$L_x=y p_z-z p_y$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　${L_z, H} = 0$ を示し、その理由を対称性で説明しなさい。],
    [(2)　${L_x, H}$ を計算し、$L_x$ が保存されないことを示しなさい。その値は、何の $x$ 成分ですか。],
  )
]

#exercise("s9.3", [9.3])[
  直線の上を動く自由な物体 $H = p^2 \/ (2 m)$ について、時刻を含む関数 $G = p t - m x$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$G$ が生み出す変換 $delta x$、$delta p$ を求め、どんな変換かを答えなさい。],
    [(2)　$upright(d) G \/ upright(d) t = {G, H} + partial G \/ partial t$ を計算し、$G$ が保存されることを示しなさい。],
    [(3)　$G$ が一定であることから、物体の運動について何がわかりますか。],
  )
]

#deepdive[
  生成子どうしのポアソン括弧が、また生成子の組み合わせになるという性質は、「リー代数」と呼ばれる構造で、回転のような連続的な対称性をまとめて扱う道具になります（第46巻第4節「リー群とリー代数」）。

  量子力学では、角運動量の成分が演算子になり、${L_x, L_y} = L_z$ が交換関係 $[hat(L)_x, hat(L)_y] = ii planck hat(L)_z$ に変わります（第41巻第2節「角運動量演算子」）。

  回転そのものも、生成子 $hat(L)_z$ から作る演算子で表されます（第41巻第10節「回転と角運動量」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([生成子が生み出す変換を $delta f = epsilon {f, G}$ と書き、運動量が平行移動を、角運動量が回転を生み出すことを確かめられる], [ステップ1〜4、生成子の定義、図9.1、手が止まりやすいところ、確認問題9.1(2)・9.3(1)]),
  ([$H$ が変わらないことと $G$ の保存が同じであることを示せる], [ステップ5・6、定理「生成子と保存量」、確認問題9.2・9.3(2)(3)]),
  ([${L_x, L_y} = L_z$ を計算し、中心力で角運動量が保存されることを括弧で確かめられる], [ステップ7〜9、定理「角運動量のポアソン括弧」、式を読む、よくある誤解、確認問題9.1(1)・9.2]),
)

#nextsec([第15巻　ベクトル解析Ⅰ：流束と発散、ガウスの定理])[
  この巻では、一般化座標と一般化運動量を対等な変数として並べ、運動を相空間の流れとして表しました。ポアソン括弧・正準変換・作用変数の使い方も学びました。

  次の巻からは第3部「電場と磁場」に入ります。まず、空間に広がった量（場）を扱う数学として、ベクトル場の流束と発散、ガウスの定理を学びます。

  作用とラグランジアンの書き方は、場の理論（第31巻）で、場についても主役になります。
]
]
