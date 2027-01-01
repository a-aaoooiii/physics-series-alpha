#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：A から B へのサイクロイド（青）と線分（橙の破線）。y は下向き。転がる円（灰）の上の点がサイクロイドを描く
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let R = 1.35
  let P(th) = (R * (th - calc.sin(th)), -R * (1 - calc.cos(th)))
  line((-0.3, 0), (calc.pi * R + 1.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0.3), (0, -2.5 * R), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((calc.pi * R + 1.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0.1, -2.55 * R), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$y$（下向き）])
  // 転がる円（θ = 2.0 のとき）
  let th0 = 2.0
  circle((R * th0, -R), radius: R, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((R * th0, -R), P(th0), stroke: (paint: c.sub, thickness: 0.5pt))
  circle((R * th0, -R), radius: 0.04, fill: c.sub, stroke: none)
  curve(th => P(th), 0, calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(th => P(th), calc.pi, 3.7, n: 40, stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  line((0, 0), P(calc.pi), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  circle(P(th0), radius: 0.07, fill: c.blue, stroke: none)
  circle((0, 0), radius: 0.07, fill: c.sub.darken(40%), stroke: none)
  circle(P(calc.pi), radius: 0.07, fill: c.sub.darken(40%), stroke: none)
  content((-0.1, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[A])
  content((P(calc.pi).at(0) + 0.1, P(calc.pi).at(1) - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[B$(pi R, 2 R)$])
  content((R * th0 + 0.15, -R + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$R$])
  content((3.2, -1.72), anchor: "south-west", lab(size: 8pt, fill: c.orange)[線分])
  content((2.0, -2.85), anchor: "north", lab(size: 8pt, fill: c.blue)[サイクロイド])
})

// 図4.2：x = ±a に置いた半径 r0 の2つの輪のあいだの膜。断面は y = c cosh(x/c)（青）。点線は回転の軸
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let cc = 0.95
  let a = 1.0
  let s = 1.25
  let Y(X) = cc * (calc.exp(X / cc) + calc.exp(-X / cc)) / 2
  let r0 = Y(a)
  line((-a * s - 0.8, 0), (a * s + 1.1, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((a * s + 1.15, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（回転の軸）])
  curve(X => (X * s, Y(X) * s), -a, a, n: 80, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(X => (X * s, -Y(X) * s), -a, a, n: 80, stroke: (paint: c.blue, thickness: 1.2pt))
  for sg in (-1, 1) {
    let xr = sg * a * s
    circle((xr, 0), radius: (0.22, r0 * s), stroke: (paint: c.sub.darken(30%), thickness: 1.4pt))
  }
  line((0, 0), (0, cc * s), stroke: (paint: c.orange, thickness: 0.7pt), mark: (end: "stealth", fill: c.orange, scale: 0.35))
  content((0.08, cc * s * 0.5), anchor: "west", lab(size: 8pt, fill: c.orange)[$c$])
  line((a * s + 0.35, 0), (a * s + 0.35, r0 * s), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((a * s + 0.45, r0 * s * 0.55), anchor: "west", lab(size: 8pt, fill: c.sub)[$r_0$])
  content((-a * s, -r0 * s - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = -a$])
  content((a * s, -r0 * s - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$x = a$])
  content((-a * s - 0.32, r0 * s - 0.2), anchor: "east", lab(size: 8pt, fill: c.blue)[$y = c cosh (x \/ c)$])
})

#opener(no: 4, title: [変分法の例], subtitle: [第一積分を使って、針金と膜の形を求める])

#goals(time: [80〜100分],
  [$f$ が $x$ を含まないとき、#strong[第一積分] $y' (partial f \/ partial y') - f = thick "一定"$ を導き、方程式を1階に下げられる],
  [いちばん早くすべり下りる針金の形（#strong[最速降下線]）がサイクロイドであることを確かめ、線分の坂と時間を比べられる],
  [2つの輪のあいだに張った膜の形（#strong[最小回転面]）を、双曲線関数で求められる],
)

#prereq[第3節（オイラー-ラグランジュ方程式）、第2節（すべり下りる時間の汎関数）、確認問題2.3（回転面の面積）、第2巻第7節（双曲線関数）、第4巻第7節（多変数の連鎖律）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

1696年、ヨハン・ベルヌーイは、同じ時代の数学者たちに1つの問題を出しました。鉛直な平面の中の2点を針金で結び、上の点で静かにはなしたビーズを、下の点までいちばん早くすべり下ろすには、針金をどんな形にすればよいか。

線分がいちばん短い道なのに、答えは線分ではありません。はじめに急に下って速さをかせぐほうが、道は長くても早く着くのです。

針金の形も、2つの輪のあいだに張ったシャボン膜の形も、第3節のオイラー-ラグランジュ方程式で決まります。

ただし、方程式は2階の微分方程式で、そのままでは解きにくい形をしています。この節では、$f$ が $x$ を含まないときに使える道具（第一積分）で方程式を1階に下げ、2つの形を求めます。

$f$ がある変数を含まないと、ある量が一定になる、というこの考え方は、第7節で運動量や角運動量の保存として、もう1回現れます。

$x$ を含まないときの第一積分は、運動ではエネルギーにあたります（第7節の深追い注意）。

#recall(src: [第2・3節、第2巻第7節、第4巻第7節、高校の数学])[
  - オイラー-ラグランジュ方程式（第3節）：$J[y] = integral_a^b f(y, y', x) dif x$ が停留する条件は、次の式です。
    $ upright(d) / (upright(d) x) (partial f) / (partial y') - (partial f) / (partial y) = 0 $
  - 多変数の連鎖律（第4巻第7節）：$y$、$y'$ が $x$ の関数なら、$f(y, y')$ を $x$ で微分すると $(partial f \/ partial y) y' + (partial f \/ partial y') y''$ です。
  - すべり下りる時間（第2節ステップ2）：A を原点に $y$ を鉛直下向きにとると、A で静かにはなしたビーズが B に着く時間は $integral sqrt(1 + y'^2) \/ sqrt(2 g y) dif x$ です。
  - 回転面の面積（確認問題2.3）：曲線 $y(x) > 0$ を $x$ 軸のまわりに回してできる曲面の面積は、$2 pi integral y sqrt(1 + y'^2) dif x$ です。
  - 双曲線関数（第2巻第7節）：$cosh u = (upright(e)^u + upright(e)^(-u)) \/ 2$、$sinh u = (upright(e)^u - upright(e)^(-u)) \/ 2$ です。$cosh^2 u - sinh^2 u = 1$ で、$cosh u$ を微分すると $sinh u$、$sinh u$ を微分すると $cosh u$ です。
  - 半角の公式（高校の数学）：$1 - cos theta = 2 sin^2 (theta \/ 2)$ です。
]

#part[第一積分]

#step(1, [$f$ が $x$ を含まないとき])[
  $f$ が $x$ をあらわに含まず、$f(y, y')$ の形だとします。オイラー-ラグランジュ方程式の解 $y(x)$ に沿って、次の量
  $ H = y' (partial f) / (partial y') - f $
  を $x$ で微分します。1つ目の項は積の微分で、2つ目の項は、$y(x)$ と $y'(x)$ が $x$ の関数なので連鎖律で微分します（$f$ が $x$ を含まないので、$partial f \/ partial x$ の項はありません）。
  $ upright(d) / (upright(d) x) (y' (partial f) / (partial y')) = y'' (partial f) / (partial y') + y' upright(d) / (upright(d) x) (partial f) / (partial y'), quad (dif f) / (dif x) = (partial f) / (partial y) y' + (partial f) / (partial y') y'' $
  引き算すると、$y''$ の項が打ち消し合って
  $ (dif H) / (dif x) = y' (upright(d) / (upright(d) x) (partial f) / (partial y') - (partial f) / (partial y)) = 0 $
  です。かっこの中は、オイラー-ラグランジュ方程式の左辺なので0です。$H$ は、解の上でずっと一定です。
]

#definition(title: [定義　第一積分])[
  微分方程式の解の上で一定になる量を、その方程式の#strong[第一積分]（first integral）と呼びます。

  $f$ が $x$ を含まないとき、オイラー-ラグランジュ方程式は第一積分
  $ y' (partial f) / (partial y') - f = thick "一定" $
  をもちます（ベルトラミの公式とも呼ばれます）。2階の方程式が、1階の方程式に下がります。
]

#stuck[
  #qa(
    [第一積分が一定になる関数は、いつもオイラー-ラグランジュ方程式の解ですか。],
    [ほとんどの場合はそうですが、例外があります。ステップ1で、$H$ を微分したものは、$y'$ と方程式の左辺の積でした。$y'$ が0でないところでは、$H$ が一定なら、方程式の左辺は0です。ところが、$y$ が定数（$y' = 0$）の関数では、方程式を満たさなくても $H$ は一定です。第一積分から求めた答えが定数の関数のときは、もとの方程式に入れて確かめます。],
  )
]

#part[最速降下線]

#step(2, [すべり下りる時間の第一積分])[
  すべり下りる時間の $f = sqrt(1 + y'^2) \/ sqrt(2 g y)$ は、$x$ を含みません。偏微分は
  $ (partial f) / (partial y') = y' / (sqrt(1 + y'^2) sqrt(2 g y)) $
  なので、第一積分は
  $ H = y'^2 / (sqrt(1 + y'^2) sqrt(2 g y)) - sqrt(1 + y'^2) / sqrt(2 g y) $
  です。2つ目の項の分子と分母に $sqrt(1 + y'^2)$ をかけて分母をそろえると
  $ H = (y'^2 - (1 + y'^2)) / (sqrt(1 + y'^2) sqrt(2 g y)) = -1 / (sqrt(1 + y'^2) sqrt(2 g y)) $
  です。これが一定なので、$y (1 + y'^2)$ が一定です。正の定数を $2 R$ と書いて
  $ y (1 + y'^2) = 2 R $
  が、いちばん早い針金の形、#strong[最速降下線]（brachistochrone）の方程式です。
]

#step(3, [サイクロイドが、この方程式を満たす])[
  媒介変数 $theta$ で書いた曲線
  $ x = R (theta - sin theta), quad y = R (1 - cos theta) $
  を考えます。高校の数学で見た#strong[サイクロイド]（cycloid）で、半径 $R$ の円が直線に沿ってすべらずに転がるとき、円周の1点が描く曲線です（図4.1。この図では $y$ が下向きなので、円は $x$ 軸の下側を転がります）。$theta = 0$ で原点 A を通ります。

  曲線の傾きは、$y$ と $x$ をそれぞれ $theta$ で微分した値の比で
  $ y' = ((dif y) / (dif theta)) / ((dif x) / (dif theta)) = (sin theta) / (1 - cos theta) $
  です。$sin^2 theta = 1 - cos^2 theta = (1 - cos theta)(1 + cos theta)$ を使うと
  $ 1 + y'^2 = ((1 - cos theta)^2 + sin^2 theta) / (1 - cos theta)^2 = (2 (1 - cos theta)) / (1 - cos theta)^2 = 2 / (1 - cos theta) $
  なので、$y (1 + y'^2) = R (1 - cos theta) times 2 \/ (1 - cos theta) = 2 R$ です。サイクロイドは、ステップ2の方程式を満たします。$R$ は、曲線が終点 B を通るように決めます。
]

#zu("4.1", fig41, [A から B へのサイクロイド（青）と線分（橙の破線）。$y$ は鉛直下向き。半径 $R$ の円（点線）が $x$ 軸の下側をすべらずに転がるとき、円周の1点（青の点）がサイクロイドを描く。B は $theta = pi$ の最も低い点。])

#step(4, [線分の坂と、時間を比べる])[
  B を、サイクロイドの最も低い点 $theta = pi$、つまり $(pi R, 2 R)$ にとって、2つの道の時間を比べます。

  サイクロイドの小さな部分の長さは、$theta$ が $dif theta$ だけ変わるとき
  $ dif s = sqrt((dif x)^2 + (dif y)^2) = R sqrt((1 - cos theta)^2 + sin^2 theta) dif theta = R sqrt(2 (1 - cos theta)) dif theta $
  です。半角の公式から、根号の中は $2 (1 - cos theta) = 4 sin^2 (theta \/ 2)$ です。$0 <= theta <= pi$ では $sin (theta \/ 2) >= 0$ なので
  $ dif s = 2 R sin theta / 2 dif theta $
  です。速さは $v = sqrt(2 g y) = sqrt(2 g R (1 - cos theta)) = 2 sqrt(g R) sin (theta \/ 2)$ です。かかる時間は
  $ dif t = (dif s) / v = (2 R sin (theta \/ 2)) / (2 sqrt(g R) sin (theta \/ 2)) dif theta = sqrt(R / g) dif theta $
  で、$theta = 0$ から $pi$ まで足して、$t_"サ" = pi sqrt(R \/ g) approx 3.14 sqrt(R \/ g)$ です。

  線分の長さと、線分が水平となす角 $alpha$ は
  $ ell_"線" = R sqrt(pi^2 + 4), quad sin alpha = (2 R) / ell_"線" = 2 / sqrt(pi^2 + 4) $
  です。坂に沿った加速度は一定の $g sin alpha$ なので、静かにはなしてから時間 $t$ で進む距離は $(1 \/ 2) g sin alpha dot t^2$ です。これが $ell_"線"$ になる時間は
  $ t_"線" = sqrt((2 ell_"線") / (g sin alpha)) = sqrt(((pi^2 + 4) R) / g) approx 3.72 sqrt(R / g) $
  です。サイクロイドのほうが、約16%早く着きます。
]

#example("read-5",title: [半径 1 m のサイクロイド])[
  $R = 1.0$~m、$g = 9.8 space "m/s"^2$ とすると、$sqrt(R \/ g) approx 0.319$~s です。B$(3.1 "m", 2.0 "m")$ までの時間は、サイクロイドで $3.14 times 0.319$~s $approx 1.00$~s、線分で $3.72 times 0.319$~s $approx 1.19$~s です。

  B での速さは、どちらの道でも $sqrt(2 g times 2 R) approx 6.3$~m/s で同じです（力学的エネルギー保存則）。違うのは、途中でどれだけ早く速くなるかです。
]

#misread[
  「長さが最も短い線分が、最も早い道」は誤りです。かかる時間は、長さだけでなく、途中の速さで決まります。

  サイクロイドは、はじめに急に下って速さをかせぎ、そのあとの長い道のりを速く進みます。線分は短いかわりに、はじめの下りがゆるやかで、速くなるのに時間がかかります。
]

#part[最小回転面]

#step(5, [2つの輪のあいだの膜])[
  同じ半径 $r_0$ の2つの輪を、共通の軸（$x$ 軸）に垂直に、$x = -a$ と $x = a$ に置き、あいだにシャボン膜を張ります（図4.2）。

  膜は、面積を小さくしようとする性質（表面張力）をもち、膜のエネルギーは面積に比例します。形を少し変えてエネルギーが1次で減る向きがあれば、膜はそちらへ動き出すので、つり合う形では面積が停留します。

  膜は軸のまわりに回した形だとし、その断面を $y(x)$ とすると、面積は $A[y] = 2 pi integral_(-a)^a y sqrt(1 + y'^2) dif x$ です。

  $f = y sqrt(1 + y'^2)$ は $x$ を含まないので、第一積分を使います。$partial f \/ partial y' = y y' \/ sqrt(1 + y'^2)$ なので
  $ H = (y y'^2) / sqrt(1 + y'^2) - y sqrt(1 + y'^2) $
  です。2つ目の項の分母を $sqrt(1 + y'^2)$ にそろえると
  $ H = (y (y'^2 - 1 - y'^2)) / sqrt(1 + y'^2) = -y / sqrt(1 + y'^2) $
  です。これが一定なので、正の定数 $c$ を使って
  $ y = c sqrt(1 + y'^2) $
  と書けます。
]

#step(6, [cosh の形が、方程式を満たす])[
  定数 $x_0$ を使った $y = c cosh ((x - x_0) \/ c)$ を確かめます。

  微分すると $y' = sinh ((x - x_0) \/ c)$ なので、$cosh^2 - sinh^2 = 1$ から
  $ sqrt(1 + y'^2) = sqrt(1 + sinh^2 (x - x_0) / c) = cosh (x - x_0) / c $
  で、$c sqrt(1 + y'^2) = y$ を満たします。2つの輪は $x = 0$ について対称なので $x_0 = 0$ で、膜の形、#strong[最小回転面]（minimal surface of revolution）の断面は
  $ y = c cosh x / c $
  です。膜のいちばん細いところ（$x = 0$）の半径が $c$ です。$c$ は、輪の上で $y = r_0$ になる条件 $r_0 = c cosh (a \/ c)$ で決まります。$u = a \/ c$ とおくと、この条件は
  $ r_0 / a = (cosh u) / u $
  です。右辺は $u approx 1.20$ で最小値およそ 1.51 をとるので、$r_0 \/ a$ が 1.51 より大きければ、条件を満たす $c$ は2つです。

  膜になるのは $c$ の大きい（くびれの太い）ほうで、細いほうは、少しずらすと面積が減る形なので、膜はとどまれません。

  $y$ が一定の円筒（$y = r_0$）では、ステップ5の第一積分は一定です。ところが、円筒をもとの方程式
  $ upright(d) / (upright(d) x) (y y') / sqrt(1 + y'^2) - sqrt(1 + y'^2) = 0 $
  に入れると、左辺は $0 - 1 = -1$ で、方程式を満たしません（手が止まりやすいところ）。円筒の膜は、内側へくびれることで、面積を減らせるのです。
]

#zu("4.2", fig42, [$x = plus.minus a$ に置いた半径 $r_0$ の2つの輪（灰）のあいだに張った膜の断面（青）。断面は $y = c cosh (x \/ c)$ で、いちばん細いところ（$x = 0$）の半径が $c$。点線は回転の軸。])

#readeq[
  - #strong[意味]：$c$ は、膜のくびれの半径です。輪の上の条件 $r_0 = c cosh (a \/ c)$ で、輪の半径と間隔から決まります。
  - #strong[符号]：$cosh u >= 1$ なので、$y >= c$ です。膜はどこでも、くびれより太く、くびれは2つの輪のまん中にあります。
  - #strong[単位]：$x \/ c$ は長さを長さで割った数で、cosh の中に入れられます。$y$ は $c$ と同じ長さの単位です。
  - #strong[確かめ]：輪の間隔が半径よりずっと小さい（$a$ が $c$ よりずっと小さい）ときは、$cosh (x \/ c) approx 1$ で、$y approx c approx r_0$ です。膜は、ほとんど円筒になります。
]

輪を少しずつ離していくと、2つの $c$ は近づき、$a \/ r_0$ が $1 \/ 1.51 approx 0.66$ をこえたところでなくなります。そのとき膜は cosh の形を保てず、くびれが細くなって切れ、2つの輪のそれぞれに平らな膜が残ります。

#summary[$f$ が $x$ を含まないとき、$y' (partial f \/ partial y') - f$ は一定で、方程式が1階に下がります。\ 最速降下線はサイクロイド、2つの輪のあいだの膜の断面は $c cosh (x \/ c)$ です。]

#exercise("E4-0", [大きな坂を同じ形に作る],kind:[例題])[
重力の加速度は一定です。なめらかな曲線の坂を頂上から静かにすべり、有限の時間で下まで着きます。

坂の形を保って縦と横をそれぞれ4倍にすると、所要時間は何倍ですか。下向きの落差を $y$、曲線に沿う短い長さを $dif s$ として説明しましょう。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  両端 $y(0)=0$、$y(1)=sinh 1$ を固定し、$J[y] = integral_0^1 (y'^2 + y^2) dif x$ を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　オイラー-ラグランジュ方程式と、第一積分 $y' (partial f \/ partial y') - f$ を書きなさい。],
    [(2)　$y = sinh x$ が、方程式を満たし、第一積分が一定であることを確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  右向きを $x$、下向きを $y$ とします。A$(0,0)$ と B$(pi R,2R)$ を結ぶ2本のなめらかな針金の一方は線分、もう一方はサイクロイド
  $ x=R(theta-sin theta), quad y=R(1-cos theta), quad 0<=theta<=pi $
  です。$R=0.50$~m、$g = 9.8 space "m/s"^2$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　それぞれの針金で、A で静かにはなしたビーズが B に着くまでの時間を求めなさい。],
    [(2)　B での速さを、それぞれの針金について求めなさい。],
    [(3)　サイクロイドの $theta = pi \/ 2$ の点で、ステップ2の方程式 $y (1 + y'^2) = 2 R$ が成り立つことを、$y$ と $y'$ を $R$ で表して確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  同じ半径の2つの輪を結ぶ膜は、曲線 $y = c cosh (x \/ c)$（$c = 1.0$~m）を $x = -0.50$~m から $x = 0.50$~m の範囲で $x$ 軸のまわりに1回転させた面です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　輪の半径 $r_0$ を求めなさい（$cosh 0.5 approx 1.128$）。],
    [(2)　膜の面積を求めなさい（$cosh^2 u = (cosh 2 u + 1) \/ 2$、$sinh 1 approx 1.175$ を使いなさい）。],
    [(3)　同じ2つの輪のあいだに、半径 $r_0$ の円筒の膜を張ったとすると、面積はいくらですか。(2) と比べなさい。],
  )
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$f$ が $x$ を含まないとき、第一積分を導き、方程式を1階に下げられる], [ステップ1、第一積分の定義、手が止まりやすいところ、確認問題4.1]),
  ([最速降下線がサイクロイドであることを確かめ、線分の坂と時間を比べられる], [ステップ2・3・4、図4.1、#study-ref("read-5")[解説例「半径 1 m のサイクロイド」]、よくある誤解、確認問題4.2]),
  ([2つの輪のあいだの膜の形を、双曲線関数で求められる], [ステップ5・6、図4.2、式を読む、確認問題4.3]),
)

#nextsec([第5節　作用とラグランジアン])[
  ここまでは、針金や膜の「形」を、長さ・時間・面積の停留で決めてきました。次の節では、いよいよ物体の「運動」を同じ方法で決めます。

  変数 $x$ の代わりに時刻 $t$、関数 $y(x)$ の代わりに物体の位置 $x(t)$ をとり、運動エネルギーとポテンシャルエネルギーから作る量（作用）を停留させると、運動方程式が出てくることを見ます。
]
]
