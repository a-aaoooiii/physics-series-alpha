#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：行列 A = (2 1; 0.5 1.5) による線形変換。正方形（e_x と e_y が作る）は、A e_x と A e_y（A の列）が作る平行四辺形に移る
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.2
  let a1 = (2.0 * s, 0.5 * s)
  let a2 = (1.0 * s, 1.5 * s)
  // 軸
  arr((-0.3, 0), (3.9 * s, 0), color: c.sub, w: 0.6pt)
  arr((0, -0.3), (0, 2.4 * s), color: c.sub, w: 0.6pt)
  content((3.95 * s, 0), anchor: "west", lab(size: 8pt)[$x$])
  content((0, 2.45 * s), anchor: "south", lab(size: 8pt)[$y$])
  // 正方形と平行四辺形
  rect((0, 0), (s, s), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), a1, (a1.at(0) + a2.at(0), a1.at(1) + a2.at(1)), a2, close: true, fill: c.blue.transparentize(85%), stroke: (paint: c.blue, thickness: 0.8pt))
  // 基本ベクトルと行き先
  arr((0, 0), (s, 0), color: c.ink, w: 1.1pt)
  arr((0, 0), (0, s), color: c.ink, w: 1.1pt)
  content((s / 2, -0.08), anchor: "north", lab(size: 8.5pt)[$bold(e)_x$])
  content((-0.08, s / 2), anchor: "east", lab(size: 8.5pt)[$bold(e)_y$])
  arr((0, 0), a1, color: c.blue, w: 1.2pt)
  arr((0, 0), a2, color: c.blue, w: 1.2pt)
  content((a1.at(0) + 0.08, a1.at(1) - 0.05), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$A bold(e)_x = (2, 0.5)$])
  content((a2.at(0), a2.at(1) + 0.3), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$A bold(e)_y = (1, 1.5)$])
})

// 図2.2：角 θ の回転。e_x は (cos θ, sin θ) へ、e_y は (−sin θ, cos θ) へ移る
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 2.0
  let th = 35deg
  arr((-r - 0.3, 0), (r + 0.5, 0), color: c.sub, w: 0.6pt)
  arr((0, -0.3), (0, r + 0.5), color: c.sub, w: 0.6pt)
  arc((0, 0), start: 0deg, stop: 90deg, radius: r, anchor: "origin", stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  arr((0, 0), (r, 0), color: c.ink, w: 1.1pt)
  arr((0, 0), (0, r), color: c.ink, w: 1.1pt)
  content((r, -0.1), anchor: "north", lab(size: 8.5pt)[$bold(e)_x$])
  content((-0.1, r), anchor: "east", lab(size: 8.5pt)[$bold(e)_y$])
  let p = (r * calc.cos(th), r * calc.sin(th))
  let q = (-r * calc.sin(th), r * calc.cos(th))
  arr((0, 0), p, color: c.blue, w: 1.2pt)
  arr((0, 0), q, color: c.blue, w: 1.2pt)
  content((p.at(0) + 0.1, p.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$(cos theta, sin theta)$])
  content((q.at(0) - 0.1, q.at(1)), anchor: "east", lab(size: 8.5pt, fill: c.blue)[$(-sin theta, cos theta)$])
  arc((0, 0), start: 0deg, stop: th, radius: 0.75, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((0.9 * calc.cos(th / 2), 0.9 * calc.sin(th / 2)), anchor: "west", lab(size: 8.5pt, fill: c.red)[$theta$])
  arc((0, 0), start: 90deg, stop: 90deg + th, radius: 0.6, anchor: "origin", stroke: (paint: c.red, thickness: 0.7pt))
  content((0.75 * calc.cos(90deg + th / 2), 0.75 * calc.sin(90deg + th / 2)), anchor: "south-east", lab(size: 8.5pt, fill: c.red)[$theta$])
})

#opener(no: 2, title: [行列の積と線形変換], subtitle: [行列を、ベクトルを動かす操作として読む])

#goals(time: [80〜100分],
  [行列が、ベクトルを別のベクトルに移す#strong[線形変換]を表すことを説明し、基本ベクトルの行き先から行列を作れる],
  [2つの線形変換を続けて行うことが#strong[行列の積]になることを導き、積を計算できる],
  [平面の#strong[回転行列]を導き、#strong[転置]で回転を逆にたどれる],
)

#prereq[第1節（行列、$A bold(x)$ の決め方）、第4巻第1・2節（成分、基本ベクトル、内積）、第2巻第6節（複素数のかけ算と回転）、第7巻第7節（回転座標系）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節では、$A bold(x)$ を、連立方程式の係数を未知数に順にかけて足したものとして決めました。この $A bold(x)$ は、ベクトル $bold(x)$ を入れると、別のベクトルが出てくる「操作」とも読めます。

平面の図形を回す、引きのばす、鏡に映すといった操作は、どれもこの形で書けます。

第7巻第7節では、座標軸を回したときのベクトルの成分を考えました。回す操作を続けて行うと、何が起こるでしょうか。

この節では、行列を「ベクトルを動かす操作」として読み直し、操作を続けて行うことが、行列どうしのかけ算（行列の積）になることを導きます。

#recall(src: [第1節、第4巻第1・2節、第2巻第6節、第7巻第7節])[
  - $A bold(x)$（第1節）：$m times n$ 行列 $A$ とベクトル $bold(x)$ に対して、$A bold(x)$ の $i$ 番目の成分は $a_(i 1) x_1 + a_(i 2) x_2 + dots.c + a_(i n) x_n$ です。
  - 基本ベクトル（第4巻第1節）：平面では $bold(e)_x = (1, 0)$、$bold(e)_y = (0, 1)$ で、どのベクトルも $(x, y) = x bold(e)_x + y bold(e)_y$ と書けます。この巻では、ベクトルの成分を縦に並べて書くこともあります（どちらも同じベクトルです）。
  - 内積（第4巻第2節）：$bold(A) dot bold(B) = A_x B_x + A_y B_y + A_z B_z$ で、1つの数です。
  - 複素数と回転（第2巻第6節）：$x + ii y$ に $cos theta + ii sin theta$ をかけると、点 $(x, y)$ は原点のまわりに角 $theta$ 回って $(x cos theta - y sin theta, space x sin theta + y cos theta)$ に移ります。
  - 回転座標系（第7巻第7節）：座標軸が回る座標系では、止まっているベクトルの成分が、時間とともに変わって見えます。
]

#part[線形変換]

#step(1, [行列はベクトルを移す])[
  2行2列の行列 $A$ を決めると、平面のどのベクトル $bold(x)$ にも、ベクトル $A bold(x)$ が1つ決まります。たとえば
  $ A = mat(2, 0; 0, 1 \/ 2), quad A vec(x, y) = vec(2 x, y \/ 2) $
  は、$x$ 成分を2倍に引きのばし、$y$ 成分を半分に縮める操作です。この操作には、2つの大事な性質があります。

  $A bold(x)$ の成分は、$bold(x)$ の成分に数をかけて足したものなので、2つのベクトルの和や、ベクトルの数倍に対して
  $ A (bold(x) + bold(y)) = A bold(x) + A bold(y), quad A (c bold(x)) = c A bold(x) $
  が成り立ちます（成分ごとに、分配法則と、かけ算の順番を入れかえられることを使っています）。
]

#definition(title: [定義　線形変換])[
  ベクトルをベクトルに移す操作 $f$ が、どんなベクトル $bold(x)$、$bold(y)$ と数 $c$ についても
  $ f(bold(x) + bold(y)) = f(bold(x)) + f(bold(y)), quad f(c bold(x)) = c f(bold(x)) $
  を満たすとき、$f$ を#strong[線形変換]（linear transformation）と呼びます。

  行列 $A$ による操作 $bold(x) |-> A bold(x)$（$bold(x)$ を $A bold(x)$ に移す操作）は、線形変換です。
]

#step(2, [基本ベクトルの行き先が、行列の列になる])[
  逆に、平面の線形変換 $f$ は、基本ベクトルの行き先 $f(bold(e)_x)$、$f(bold(e)_y)$ だけで決まります。どのベクトルも $bold(x) = x bold(e)_x + y bold(e)_y$ と書けるので、線形変換の2つの性質から
  $ f(bold(x)) = x f(bold(e)_x) + y f(bold(e)_y) $
  だからです。基本ベクトルの行き先を、成分を縦に並べて
  $ f(bold(e)_x) = vec(a_(11), a_(21)), quad f(bold(e)_y) = vec(a_(12), a_(22)) $
  とおくと、右辺は
  $ x vec(a_(11), a_(21)) + y vec(a_(12), a_(22)) = vec(a_(11) x + a_(12) y, a_(21) x + a_(22) y) = mat(a_(11), a_(12); a_(21), a_(22)) vec(x, y) $
  で、行列を $bold(x)$ にかけたものです。#strong[行列の1列目は $bold(e)_x$ の行き先、2列目は $bold(e)_y$ の行き先です]。たとえば
  $ A = mat(2, 1; 0.5, 1.5) $
  は、$bold(e)_x$ を $(2, 0.5)$ に、$bold(e)_y$ を $(1, 1.5)$ に移し、2つが作る正方形を、$A$ の2つの列が作る平行四辺形に移します（図2.1）。
]

#zu("2.1", fig21, [ステップ2の行列 $A$ による線形変換。基本ベクトル $bold(e)_x$、$bold(e)_y$（黒）は、$A$ の1列目と2列目（青）に移り、2つが作る正方形（灰色）は、平行四辺形（青）に移る。])

#part[回転行列]

#step(3, [平面の回転を行列で書く])[
  平面のベクトルを、原点のまわりに角 $theta$ だけ反時計回りに回す操作を考えます。2つのベクトルの和を回すことは、それぞれを回してから足すことと同じで（2つのベクトルが作る平行四辺形が、形を保ったまま回ります）、数倍してから回すことは、回してから数倍することと同じです。したがって、回転は線形変換です。

  ステップ2から、基本ベクトルの行き先を調べれば、行列が決まります。$bold(e)_x = (1, 0)$ は角 $theta$ の向きの $(cos theta, sin theta)$ に、$bold(e)_y = (0, 1)$ は角 $90 degree + theta$ の向きの $(-sin theta, cos theta)$ に移ります（図2.2）。

  この2つを列に並べると、回転の行列は次のようになります。
]

#definition(title: [定義　回転行列])[
  平面のベクトルを、原点のまわりに角 $theta$ だけ反時計回りに回す線形変換の行列
  $ R(theta) = mat(cos theta, -sin theta; sin theta, cos theta) $
  を、#strong[回転行列]（rotation matrix）と呼びます。成分で書くと、次のとおりです。
  $ R(theta) vec(x, y) = vec(x cos theta - y sin theta, x sin theta + y cos theta) $
]

#zu("2.2", fig22, [角 $theta$ の回転で、基本ベクトル $bold(e)_x$、$bold(e)_y$（黒）は、$(cos theta, sin theta)$ と $(-sin theta, cos theta)$（青）に移る。この2つが回転行列の列になる。])

#readeq[
  - #strong[意味]：回転行列の列は、回したあとの基本ベクトルです。2つの列は、どちらも大きさ1で、たがいに垂直です。
  - #strong[符号]：右上の $-sin theta$ の負の符号は、$bold(e)_y$ を反時計回りに回すと、左（$x$ が負の側）へ傾くことを表します。$theta$ を負にすると、時計回りの回転です。
  - #strong[単位]：$cos theta$ と $sin theta$ は単位のない数なので、回しても単位は変わりません。
  - #strong[確かめ]：複素数で $x + ii y$ に $cos theta + ii sin theta$ をかけた結果（思い出そう）と、成分が一致します。$theta = 0$ では $cos 0 = 1$、$sin 0 = 0$ なので、$R(0)$ はどのベクトルも動かしません。
]

#part[行列の積]

#step(4, [2つの操作を続けて行う])[
  ベクトル $bold(x)$ に、まず行列 $B$ の操作を、次に行列 $A$ の操作をすると、結果は $A (B bold(x))$ です。この「続けて行う操作」も線形変換で、その行列を求めます。

  $A$ を $l times m$ 行列、$B$ を $m times n$ 行列とします。$B bold(x)$ の $k$ 番目の成分 $(B bold(x))_k$ は $sum_j b_(k j) x_j$ なので、これを入れ、最後の等号で和をとる順番を入れかえると
  $ (A (B bold(x)))_i = sum_k a_(i k) (B bold(x))_k = sum_k a_(i k) sum_j b_(k j) x_j = sum_j (sum_k a_(i k) b_(k j)) x_j $
  です。最後の式は、$(i, j)$ 成分が $sum_k a_(i k) b_(k j)$ の行列を $bold(x)$ にかけた形をしています。
]

#definition(title: [定義　行列の積])[
  $l times m$ 行列 $A$ と $m times n$ 行列 $B$ の#strong[行列の積]（matrix product）$A B$ を、$(i, j)$ 成分が
  $ (A B)_(i j) = a_(i 1) b_(1 j) + a_(i 2) b_(2 j) + dots.c + a_(i m) b_(m j) $
  の $l times n$ 行列と決めます。$A$ の $i$ 行目と $B$ の $j$ 列目を、順にかけて足したものです。このとき、$A (B bold(x)) = (A B) bold(x)$ です。

  積が決まるのは、$A$ の列の数と $B$ の行の数が等しいときだけです。
]

#example("read-4",title: [回転を2回続ける])[
  角 $beta$ の回転のあとに角 $alpha$ の回転をすると、全体は角 $alpha + beta$ の回転です。行列の積で計算すると
  $ R(alpha) R(beta) &= mat(cos alpha, -sin alpha; sin alpha, cos alpha) mat(cos beta, -sin beta; sin beta, cos beta) \
  &= mat(cos alpha cos beta - sin alpha sin beta, -cos alpha sin beta - sin alpha cos beta; sin alpha cos beta + cos alpha sin beta, -sin alpha sin beta + cos alpha cos beta) $
  です。これが $R(alpha + beta)$ に等しいので、成分を比べると
  $ cos(alpha + beta) = cos alpha cos beta - sin alpha sin beta, quad sin(alpha + beta) = sin alpha cos beta + cos alpha sin beta $
  です。三角関数の加法定理が、「回転を2回続けると、角が足される」ことから出てきました。
]

#step(5, [積の順番は入れかえられない])[
  数のかけ算と違って、行列の積は、一般に $A B != B A$ です。たとえば、$x$ の向きに2倍に引きのばす $S$ と、$90 degree$ の回転 $R$ を
  $ S = mat(2, 0; 0, 1), quad R = mat(0, -1; 1, 0) $
  とします。積を計算すると
  $ S R = mat(0, -2; 1, 0), quad R S = mat(0, -1; 2, 0) $
  で、違います。$S R$ は「回してから引きのばす」、$R S$ は「引きのばしてから回す」操作で、$bold(e)_x$ の行き先（1列目）が $(0, 1)$ と $(0, 2)$ のように違うからです。

  なお、左上から右下への対角に1が並び、ほかが0の行列
  $ I = mat(1, 0; 0, 1) $
  は、何も動かさない操作で、どんな2行2列の行列 $A$ とも $A I = I A = A$ です。$I$ を単位行列（identity matrix）と呼びます。

  $n$ 行 $n$ 列でも、対角に1が並び、ほかが0の行列を単位行列と呼び、$I$ と書きます。
]

#part[転置]

#step(6, [行と列を入れかえる])[
  行列の行と列を入れかえる操作を考えます。$R(theta)$ の行と列を入れかえると
  $ mat(cos theta, sin theta; -sin theta, cos theta) = R(-theta) $
  で、逆向きの回転になります（$cos(-theta) = cos theta$、$sin(-theta) = -sin theta$）。実際、行列の積を計算すると
  $ R(-theta) R(theta) = mat(cos^2 theta + sin^2 theta, -cos theta sin theta + sin theta cos theta; -sin theta cos theta + cos theta sin theta, sin^2 theta + cos^2 theta) = I $
  で、回してから逆に回すと、もとに戻ります。
]

#definition(title: [定義　転置])[
  $m times n$ 行列 $A$ の行と列を入れかえた $n times m$ 行列を、$A$ の#strong[転置]（transpose）と呼び、$A^upright(T)$ と書きます。

  $(A^upright(T))_(i j) = a_(j i)$ です。回転行列では $R(theta)^upright(T) = R(-theta)$ で、$R(theta)^upright(T) R(theta) = I$ です。積の転置は、順番が逆の積 $(A B)^upright(T) = B^upright(T) A^upright(T)$ になります（$(i, j)$ 成分は、どちらも $sum_k a_(j k) b_(k i)$ です）。
]

#readeq[
  - #strong[意味]：成分を縦に並べたベクトル $bold(x)$（$n times 1$ 行列）の転置 $bold(x)^upright(T)$ は、成分を横に並べた $1 times n$ 行列です。$bold(x)^upright(T) bold(y) = x_1 y_1 + x_2 y_2 + dots.c$ は、第4巻第2節の内積 $bold(x) dot bold(y)$ です。
  - #strong[符号]：$R(theta)^upright(T)$ では、$sin theta$ の項の符号だけが入れかわります。
  - #strong[単位]：転置は並べかえるだけなので、成分の単位は変わりません。
  - #strong[確かめ]：転置を2回すると、もとに戻ります（$(A^upright(T))^upright(T) = A$）。
]

#misread[
  「行列の積は、同じ位置の成分どうしをかければよい」は誤りです。$(A B)_(i j)$ は、$A$ の $i$ 行目と $B$ の $j$ 列目を順にかけて足したものです。

  成分どうしをかけた行列は、2つの操作を続けて行うことを表しません。たとえば $R(90 degree)$ を2回続けると $180 degree$ の回転になりますが、正しい積と、成分どうしをかけた行列は
  $ R(90 degree) R(90 degree) = mat(-1, 0; 0, -1), quad mat(0 dot 0, (-1) dot (-1); 1 dot 1, 0 dot 0) = mat(0, 1; 1, 0) $
  で、まったく違います。
]

#stuck[
  #qa(
    [$A B bold(x)$ では、$A$ と $B$ のどちらの操作が先ですか。],
    [ベクトルに近い $B$ が先です。$A B bold(x) = A (B bold(x))$ は、「$bold(x)$ に $B$ をかけてから、その結果に $A$ をかける」という意味です。左から順に読むと逆に感じますが、関数を続けて使うときの $f(g(x))$ で $g$ が先なのと同じです。],
  )
]

#summary[行列は線形変換を表し、列は基本ベクトルの行き先です。続けて行う操作は行列の積で、順番は入れかえられません。回転行列の転置は、逆向きの回転です。]

#exercise("E2-0", [回す前に伸ばすか、後で伸ばすか],kind:[例題])[
平面で $S$ は $x$ 成分だけを2倍にし、$R$ は原点を中心に反時計回りに $90 degree$ 回します。列ベクトル $bold(v)=(1,1)^upright(T)$ に対する $R S bold(v)$ と $S R bold(v)$ を求めましょう。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  次の2つの行列を考えます。
  $ A = mat(1, 2; 3, 4), quad B = mat(0, 1; -1, 2) $
  $A B$ と $B A$ を計算し、等しくないことを確かめなさい。また、$(A B)^upright(T) = B^upright(T) A^upright(T)$ が成り立つことを確かめなさい。
]

#exercise("s2.2", [2.2])[
  平面の線形変換を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x$ 軸について折り返す（鏡に映す）操作の行列 $F$ と、直線 $y = x$ について折り返す操作の行列 $G$ を、基本ベクトルの行き先から求めなさい。],
    [(2)　まず $x$ 軸について折り返し、次に直線 $y = x$ について折り返すと、全体はどんな操作になりますか。行列の積で求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ベクトル $(2, 0)$ を $30 degree$ だけ反時計回りに回したベクトルを、回転行列で求めなさい。],
    [(2)　$R(theta) R(theta) R(theta)$ を計算し、次の3倍角の公式を導きなさい。
      $ cos 3 theta = cos^3 theta - 3 cos theta sin^2 theta, quad sin 3 theta = 3 cos^2 theta sin theta - sin^3 theta $],
  )
]

#exercise("s2.4", [2.4])[
  中心が原点の円板が、角速度 $omega>0$ で反時計回りに回ります。時刻 $t=0$ に円板の座標軸は慣性系の軸と重なります。慣性系で物体の位置が $(u t, 0)$（$u>0$）のとき、円板とともに回る軸で見た成分を求めなさい。成分を変換する行列は $R(omega t)$ と $R(-omega t)$ のどちらでしょうか。$R(theta)$ はベクトルを反時計回りに角 $theta$ だけ回す行列です。選んだ理由を述べ、2つの行列が互いの転置になっていることを確かめなさい。

  
]

#deepdive[
  この節では、平面（2行2列）の行列を中心に扱いました。空間の回転は3行3列の行列で、たとえば $z$ 軸のまわりの回転は、左上に $R(theta)$ を置き、$z$ 成分を動かさない
  $ mat(cos theta, -sin theta, 0; sin theta, cos theta, 0; 0, 0, 1) $
  です。異なる軸のまわりに続けて回転するときは、行列をかける順序によって結果が変わることがあります。第7巻第3節「角速度ベクトル」の深追い注意でも見ました。

  座標軸そのものを取りかえたときに成分がどう変わるかは、第8節「基底の取り替え」で、回転行列を使って調べます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([行列が線形変換を表すことを説明し、基本ベクトルの行き先から行列を作れる], [ステップ1・2、線形変換の定義、図2.1、確認問題2.2(1)]),
  ([2つの線形変換を続けて行うことが行列の積になることを導き、積を計算できる], [ステップ4・5、行列の積の定義、#study-ref("read-4")[解説例「回転を2回続ける」]、よくある誤解、手が止まりやすいところ、確認問題2.1・2.2(2)]),
  ([平面の回転行列を導き、転置で回転を逆にたどれる], [ステップ3・6、回転行列と転置の定義、図2.2、式を読む、確認問題2.3・2.4]),
)

#nextsec([第3節　ベクトル空間])[
  この節では、平面や空間の矢印を、行列で動かしました。次の節では、「足し算と数倍ができる」という性質だけに注目して、ベクトルの考え方を、矢印でないもの（関数や、成分がたくさんある量）にまで広げます。
]
]
