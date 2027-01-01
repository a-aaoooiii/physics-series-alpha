#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：点 P の値に影響する条件。(a) 波動方程式、(b) 拡散方程式、(c) ラプラス方程式。
#let fig11panel(kind) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 2.4
  let H = 2.1
  let st = (paint: c.sub, thickness: 0.5pt)
  let P = (1.2, 0.95)
  // 影響する部分
  if kind == "wave" {
    line((P.at(0) - P.at(1), 0), P, (P.at(0) + P.at(1), 0), close: true, fill: c.orange-l, stroke: none)
  } else if kind == "heat" {
    rect((0, 0), (W, P.at(1)), fill: c.orange-l, stroke: none)
  } else {
    rect((0, 0), (W, H), fill: c.orange-l, stroke: none)
  }
  // 座標軸
  line((-0.15, 0), (W + 0.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, H + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, H + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub, if kind == "lap" [$y$] else [$t$]))
  // 条件を与える場所
  let tb = (paint: c.blue, thickness: 2pt)
  if kind == "lap" {
    rect((0, 0), (W, H), stroke: tb)
    content((W / 2, H + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[$u$ か $partial u \/ partial n$])
  } else {
    line((0, 0), (0, H), stroke: tb)
    line((W, 0), (W, H), stroke: tb)
    line((0, H), (0, H + 0.25), stroke: (paint: c.blue, thickness: 2pt, dash: "dotted"))
    line((W, H), (W, H + 0.25), stroke: (paint: c.blue, thickness: 2pt, dash: "dotted"))
    line((0, 0), (W, 0), stroke: (paint: c.orange, thickness: 2.4pt))
    content((W + 0.08, H * 0.62), anchor: "west", lab(size: 8pt, fill: c.blue)[境界])
    content((W / 2, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange, if kind == "wave" [$u$ と $partial u \/ partial t$] else [$u$ だけ]))
  }
  if kind == "wave" {
    let ds = (paint: c.ink, thickness: 0.6pt, dash: "dashed")
    line(P, (P.at(0) - P.at(1), 0), stroke: ds)
    line(P, (P.at(0) + P.at(1), 0), stroke: ds)
  }
  circle(P, radius: 0.06, fill: c.red, stroke: none)
  content((P.at(0), P.at(1) + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[P])
})

#let fig11 = grid(columns: (1fr, 1fr, 1fr), column-gutter: 4pt, row-gutter: 6pt, align: center,
  fig11panel("wave"), fig11panel("heat"), fig11panel("lap"),
  lab(size: 8pt)[(a) 波動方程式], lab(size: 8pt)[(b) 拡散方程式], lab(size: 8pt)[(c) ラプラス方程式],
)

#opener(no: 1, title: [物理の偏微分方程式], subtitle: [3つの方程式の性格と、解を決める条件])

#goals(time: [70〜90分],
  [波動方程式・拡散方程式・ラプラス方程式を、2階の項の係数から双曲型・放物型・楕円型に分け、分け方の意味を、1つの組み合わせ $alpha x + beta y$ だけの関数を入れて説明できる],
  [3つの型で、解を1つに決めるために与える条件（初めの条件と境界の条件）の違いを説明できる],
  [#strong[ディリクレ条件]と#strong[ノイマン条件]を、温度や静電ポテンシャルの場面で式に書ける],
)

#prereq[第11巻第1・3節（波動方程式、ダランベールの解）、第15巻第4・9節（ガウスの定理、拡散方程式）、第17巻第9節（ラプラス方程式、解の一意性）、第2巻第7節（双曲線関数）、第25巻第4節（正則関数と調和関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

これまでに、3つの偏微分方程式に出会いました。弦の波動方程式（第11巻）、熱の拡散方程式（第15巻）、静電ポテンシャルのラプラス方程式（第17巻）です。

どれも場所についての2階微分を含み、見た目はよく似ています。けれども、解のふるまいはまるで違います。

弦の波は形を保って進み、温度の凹凸はならされて消え、ポテンシャルにはそもそも時刻がありません。

この巻では、これらの方程式を、変数分離（第11巻第6節）で常微分方程式の組に分けて解きます。

その前にこの節で、3つの方程式の性格の違いが式のどこに表れているかと、解を1つに決めるにはどんな条件を与えればよいかを整理します。

条件の与え方を間違えると、解がなかったり、少しの違いで解が大きく変わったりするからです。

#recall(src: [第11巻第1・3節、第15巻第4・9節、第17巻第9節、第2巻第7節、第25巻第4節])[
  - 波動方程式（第11巻第1節）：弦の変位 $u(x, t)$ は、波の速さを $v$ として $partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$ を満たします。
  - ダランベールの解（第11巻第3節）：波動方程式のどんな解も、右へ進む形と左へ進む形の和
    $ u = f(x - v t) + g(x + v t) $
    に書けます。初めの形 $u_0 (x)$ と初めの速度 $w_0 (x)$ からは
    $ u(x, t) = (u_0 (x - v t) + u_0 (x + v t)) / 2 + 1 / (2 v) integral_(x - v t)^(x + v t) w_0 (s) dif s $
    です。
  - 拡散方程式（第15巻第9節）：温度 $T$ は $partial T \/ partial t = D nabla^2 T$ を満たします。$D = kappa \/ C$ は熱拡散率（単位 m²/s）で、$kappa$ は熱伝導率、$C$ は 1 m³ あたりの熱容量です。熱の流れの密度は、フーリエの法則 $bold(j) = -kappa nabla T$ で決まります。
  - ラプラス方程式と解の一意性（第17巻第9節）：電荷のない領域で、静電ポテンシャルは $nabla^2 phi = 0$ を満たします。領域 $V$ の表面 $S$ の上で $phi$ の値を決めると、解はただ1つに決まります。値の代わりに、表面で電場の法線成分を決めても、解は定数の差を除いて1つに決まります。
  - ガウスの定理（第15巻第4節）：閉じた面 $S$ が囲む立体 $V$ で、$hat(bold(n))$ を外向きの単位法線とすると
    $ integral_V op("div") bold(A) dif V = integral.surf_S bold(A) dot hat(bold(n)) dif S $
    です。
  - 双曲線関数（第2巻第7節）：$sinh y = (ee^y - ee^(-y)) \/ 2$、$cosh y = (ee^y + ee^(-y)) \/ 2$ で、$(sinh y)' = cosh y$、$(cosh y)' = sinh y$、$sinh 0 = 0$、$cosh 0 = 1$ です。
  - 正則関数と調和関数（第25巻第4節）：正則関数 $f(x + ii y)$ の実部と虚部は、平面のラプラス方程式 $partial^2 u \/ partial x^2 + partial^2 u \/ partial y^2 = 0$ を満たします（調和関数）。
]

#part[3つの方程式を並べる]

未知の関数を、どの方程式でも $u$ と書きます。$u$ は弦の変位でも、温度でも、静電ポテンシャルでもかまいません。1次元（ラプラス方程式は2次元）で並べると、次のとおりです。
$ (partial^2 u)/(partial t^2) = v^2 (partial^2 u)/(partial x^2), quad quad (partial u)/(partial t) = D (partial^2 u)/(partial x^2), quad quad (partial^2 u)/(partial x^2) + (partial^2 u)/(partial y^2) = 0 $

3つとも、$u$ とその導関数について1次の式で、$u^2$ や $u thin partial u \/ partial x$ のような項がありません。このような方程式は線形です。

線形なら、2つの解 $u_1$、$u_2$ と定数 $a$、$b$ について、$a u_1 + b u_2$ も解です（重ね合わせ）。この巻の解き方は、すべてこの性質を使います。

3つを一度に扱うため、2つの変数 $x$、$y$ の関数 $u$ についての、2階の線形な方程式
$ A (partial^2 u)/(partial x^2) + 2 B (partial^2 u)/(partial x partial y) + C (partial^2 u)/(partial y^2) + (#text[1階以下の項]) = 0 $
を考えます。$A$、$B$、$C$ は定数で、少なくとも1つは0でないとします。波動方程式と拡散方程式では、$y$ の役を時刻 $t$ が務めます。

#step(1, [1つの組み合わせだけの関数を入れる])[
  ダランベールの解の $f(x - v t)$ は、$x - v t$ という1つの組み合わせだけの関数でした。そこで、2階の項だけを残した式
  $ A (partial^2 u)/(partial x^2) + 2 B (partial^2 u)/(partial x partial y) + C (partial^2 u)/(partial y^2) = 0 $
  に、定数 $alpha$、$beta$ を使った $u = F(alpha x + beta y)$ を入れてみます。$F$ は2回微分できる関数で、$F''$ は $s = alpha x + beta y$ での2回微分です。合成関数の微分で
  $ (partial^2 u)/(partial x^2) = alpha^2 F'', quad (partial^2 u)/(partial x partial y) = alpha beta F'', quad (partial^2 u)/(partial y^2) = beta^2 F'' $
  なので、入れると
  $ (A alpha^2 + 2 B alpha beta + C beta^2) F''(alpha x + beta y) = 0 $
  です。どんな $F$ でも成り立つには、かっこの中が0でなければなりません。
  $ A alpha^2 + 2 B alpha beta + C beta^2 = 0 $
]

#pagebreak(weak:true)
#step(2, [判別式で3つに分かれる])[
  $A != 0$ とします。$A=0$ で $C != 0$ なら $x$ と $y$ を入れかえます。$A=C=0$ なら $B != 0$ で、$alpha=0$ と $beta=0$ の2つの向きがあります。

  すると $beta != 0$ で（$beta = 0$ なら $A alpha^2 = 0$ から $alpha = 0$ になってしまいます）、両辺を $beta^2$ で割ると、比 $alpha \/ beta$ の2次方程式
  $ A (alpha / beta)^2 + 2 B (alpha / beta) + C = 0 $
  になります。判別式は $4 (B^2 - A C)$ です。

  - $B^2 - A C > 0$ なら、実数の比が2つあります。2階の項だけの式には、2組の直線 $alpha x + beta y = thick "一定"$ の上で値が変わらない解 $F(alpha x + beta y)$ があります。形が、この直線にそって運ばれるのです。
  - $B^2 - A C = 0$ なら、実数の比は1つ（重解）で、形を運ぶ直線は1組です。
  - $B^2 - A C < 0$ なら、比は複素数で、形を運ぶ実数の向きの直線はありません。

  ここからこの節の中だけ、偏微分を添字で略して書きます。添字は成分ではなく、微分する変数の印です。
  $ u_(x x) = (partial^2 u)/(partial x^2), quad u_(x y) = (partial^2 u)/(partial x partial y), quad u_t = (partial u)/(partial t) $
]

#definition(title: [定義　偏微分方程式の分類])[
  2つの変数の2階の線形な方程式 $A u_(x x) + 2 B u_(x y) + C u_(y y) + (#text[1階以下の項]) = 0$（$A$、$B$、$C$ は定数）を、$B^2 - A C > 0$ のとき#strong[双曲型]（hyperbolic）、$B^2 - A C = 0$ のとき#strong[放物型]（parabolic）、$B^2 - A C < 0$ のとき#strong[楕円型]（elliptic）と呼びます。

  これを#strong[偏微分方程式の分類]と呼びます。
]

名前は、高校で学んだ2次曲線からとられています。式の中の $partial \/ partial x$ を $alpha$ に、$partial \/ partial y$ を $beta$ におきかえ、右辺の0を定数にかえると、拡散方程式からは放物線 $D alpha^2 - beta = thick "一定"$、ラプラス方程式からは円 $alpha^2 + beta^2 = thick "一定"$、波動方程式からは双曲線 $v^2 alpha^2 - beta^2 = thick "一定"$ が出てきます。

#readeq[
  - #strong[意味]：双曲型では、形を運ぶ直線が2組あります。放物型では1組で、楕円型では実数の向きの直線がありません。
  - #strong[符号]：$x$ と $y$ を入れかえても（$A$ と $C$ が入れかわる）、式全体に $-1$ をかけても、$B^2 - A C$ は変わりません。型は、式の書き方によりません。
  - #strong[単位]：$x$ を m から cm に変えると、$A$、$B$、$C$ にはそれぞれ $10^4$、$10^2$、1 がかかりますが、$B^2 - A C$ の符号は変わりません。型は、単位の選び方にもよりません。
  - #strong[確かめ]：波動方程式 $v^2 u_(x x) - u_(t t) = 0$ では $A = v^2$、$C = -1$ で、$v^2 (alpha \/ beta)^2 - 1 = 0$ から $alpha \/ beta = plus.minus 1 \/ v$ です。$(alpha, beta) = (1, minus.plus v)$ とすれば $u = F(x minus.plus v t)$ で、ダランベールの解に戻ります。
]

#example("read-1",split:false,title: [3つの方程式を分類する])[
  2階の項だけを見て、係数を読み取ります。拡散方程式の $partial u \/ partial t$ は1階の項なので、$C$ には入りません。
  #align(center, table(columns: 5, stroke: 0.4pt + c.line, inset: 5pt, align: center + horizon,
    [方程式], [$(A, B, C)$], [$B^2 - A C$], [型], [形を運ぶ直線],
    [$v^2 u_(x x) - u_(t t) = 0$], [$(v^2, 0, -1)$], [$v^2 > 0$], [双曲型], [$x minus.plus v t = thick "一定"$],
    [$D u_(x x) - u_t = 0$], [$(D, 0, 0)$], [$0$], [放物型], [$t = thick "一定"$],
    [$u_(x x) + u_(y y) = 0$], [$(1, 0, 1)$], [$-1 < 0$], [楕円型], [なし],
  ))
  拡散方程式では $D (alpha \/ beta)^2 = 0$ から $alpha = 0$ で、$F(beta t)$ の形、つまり直線 $t = thick "一定"$ だけが出ます。ラプラス方程式では $(alpha \/ beta)^2 + 1 = 0$ から $alpha \/ beta = plus.minus ii$ です。

  実数の直線はありませんが、複素数の組み合わせ $x plus.minus ii y$ の関数としては、正則関数の実部がラプラス方程式を満たすこと（第25巻第4節）に対応しています。
]

#stuck[
  #qa(
    [拡散方程式の1階の項 $partial u \/ partial t$ を無視して型を決めてよいのですか。],
    [はい。型は2階の項だけで決めます。特性方向を決めるのは2階の項です。拡散方程式では時間微分と拡散項は等しく、時間微分を無視したわけではありません。1階の項は、時間の向きを決めたり、ならされる速さを決めたりします。],
  )
  #qa(
    [3次元の方程式にも型がありますか。],
    [あります。変数が3つ以上でも、同じ考えで分類できます。3次元の波動方程式（第11巻第10節）は双曲型、3次元の拡散方程式は放物型、3次元のラプラス方程式は楕円型です。],
  )
]

#part[解を決める条件]

#step(3, [時間について何回微分するか])[
  波動方程式は、時刻について2階です。運動方程式で位置と速度を決めるのと同じように、初めの形 $u(x, 0)$ と初めの速度 $(partial u \/ partial t)(x, 0)$ の両方を与えます（第11巻第6節のモード展開でも、両方を使いました）。

  拡散方程式は、時刻について1階です。与えるのは初めの温度 $u(x, 0)$ だけです。初めの $partial u \/ partial t$ は、方程式から $D partial^2 u \/ partial x^2$ と決まってしまうので、自由には選べません。

  ラプラス方程式には時刻がありません。初めの条件はなく、領域の境界の全体で条件を与えます。図1.1 は、点 P の値がどこの条件で決まるかを比べたものです。
]

#zu("1.1", fig11, [橙の部分の条件が点Pの値を決めます。太線は初めの条件を与える場所が橙、境界条件を与える場所が青です。(a) 波動方程式では、点Pから傾き $plus.minus 1 \/ v$ の破線をたどると、必要な初めの区間がわかります。(b) 拡散方程式では点Pより前の時刻のすべての条件が、(c) ラプラス方程式では境界全体の条件が関係します。])

(a) の2本の破線は、ステップ2の形を運ぶ直線 $x minus.plus v t = thick "一定"$ です。思い出そうのダランベールの解の式で、P $= (x, t)$ の値に入るのは、区間 $x - v t <= s <= x + v t$ の $u_0$ と $w_0$ だけです。(b) では、第3節で見るように、初めの温度のどこか1点の違いが、少しでも時間がたてば全体に及びます。

#step(4, [境界で与える条件の2つの形])[
  棒の端の温度を決める方法は2通りあります。端を氷水につけておけば、端の温度が 0 ℃ に決まります。

  端を断熱材でおおえば、端を通る熱の流れが0に決まります。フーリエの法則で、熱の流れは温度の勾配に比例するので、後のほうは、温度の傾きを決める条件です。
]

#definition(title: [定義　ディリクレ条件とノイマン条件])[
  領域の境界の上で、未知の関数 $u$ の値を決める条件を#strong[ディリクレ条件]（Dirichlet condition）、境界の外向きの単位法線 $hat(bold(n))$ の向きの微分
  $ (partial u)/(partial n) = nabla u dot hat(bold(n)) $
  の値を決める条件を#strong[ノイマン条件]（Neumann condition）と呼びます。
]

#readeq[
  - #strong[意味]：$partial u \/ partial n$ は、境界から外へ出る向きに進んだときの、$u$ の変わる割合です。温度なら、ノイマン条件は、境界を通る熱の流れ $bold(j) dot hat(bold(n)) = -kappa partial u \/ partial n$ を決める条件です。静電ポテンシャルなら、電場の法線成分 $-partial phi \/ partial n$ を決めます。
  - #strong[符号]：$partial u \/ partial n > 0$ なら、外ほど温度が高く、熱は外から中へ流れ込みます。
  - #strong[単位]：$u$ の単位 $div$ m です（温度なら K/m）。
  - #strong[確かめ]：棒 $0 <= x <= L$ の右端 $x = L$ では $hat(bold(n)) = bold(e)_x$ で $partial u \/ partial n = partial u \/ partial x$、左端 $x = 0$ では $hat(bold(n)) = -bold(e)_x$ で $partial u \/ partial n = -partial u \/ partial x$ です。向きを毎回確かめましょう。
]

#example("read-2",split:false,title: [断熱した棒の熱は減らない])[
  長さ $L$、断面積 $S_0$ の棒の側面と両端を断熱材でおおうと、両端でノイマン条件
  $ (partial u)/(partial x)(0, t) = (partial u)/(partial x)(L, t) = 0 $
  が成り立ちます。棒の中の熱の量は、温度を基準の温度から測り、1 m³ あたりの熱容量 $C$（分類の式の係数とは別です）を使うと $Q(t) = C S_0 integral_0^L u dif x$ です。時刻で微分し、拡散方程式を使うと
  $ (dif Q)/(dif t) = C S_0 integral_0^L (partial u)/(partial t) dif x = C S_0 D integral_0^L (partial^2 u)/(partial x^2) dif x = C S_0 D [(partial u)/(partial x)]_0^L = 0 $
  です。熱の量は変わりません。温度の凹凸はならされても、平均の温度は初めと同じに保たれます。一方、両端を氷水につけると（ディリクレ条件）、端の $partial u \/ partial x$ は一般に0でなく、熱は端から出ていきます。

  $C D = kappa$ なので、$C S_0 D [dots]$ は、両端から入る熱の流れ $S_0 (j_x (0) - j_x (L))$ そのものです。
]

#example("read-3",split:false,title: [ラプラス方程式に初めの条件を与えると])[
  楕円型の方程式に、双曲型のような条件を与えるとどうなるかを見ます。半平面 $y >= 0$ で、辺 $y = 0$ の上の値と傾きを、自然数 $n$ を使って
  $ u(x, 0) = 0, quad (partial u)/(partial y)(x, 0) = 1 / n sin n x $
  と決めます。$n$ を大きくすると、傾きはいくらでも小さくなります。この条件を満たすラプラス方程式の解は
  $ u = 1 / n^2 sin n x sinh n y $
  です。2回微分すると
  $ u_(x x) = -n^2 u, quad u_(y y) = n^2 u, quad u_y = 1 / n sin n x cosh n y $
  で、はじめの2つの和は0です。$y = 0$ では $sinh 0 = 0$ と $cosh 0 = 1$ から、条件も満たします。ところが $y = 1$ での振幅 $sinh n \/ n^2$ は、$n = 10$ で約 110、$n = 20$ で約 $6 times 10^5$ です。

  辺の上の条件をほんの少し変えただけで、少し離れたところの解が限りなく大きく変わってしまいます。

  波動方程式に同じ形の条件 $u(x, 0) = 0$、$(partial u \/ partial t)(x, 0) = (1 \/ n) sin n x$ を与えると、解は $u = sin n x sin(n v t) \/ (n^2 v)$ で、振幅は $1 \/ (n^2 v)$ 以下の小さいままです。

  条件の与え方は、方程式の型に合わせなければなりません。
]

#misread[
  「条件は多く与えるほど、解がしっかり決まる」は誤りです。ラプラス方程式では、閉じた境界の全体で値を決めれば解はただ1つに決まり、境界での傾き $partial u \/ partial n$ もそれで決まってしまいます。

  そのうえ傾きまで決めると、たいてい2つの条件が食い違い、解がなくなります。境界の一部に値と傾きの両方を与えると、#study-ref("read-3")[解説例「ラプラス方程式に初めの条件を与えると」]のように、解がわずかな違いで大きく変わります。
]

#stuck[
  #qa(
    [今の温度に測定誤差があるとき、拡散方程式で過去の温度を安定して求められますか。],
    [測定誤差があると、過去の温度を安定して求めることはできません。時刻を逆にたどると、$sin k x$ の形の成分は $ee^(+D k^2 abs(t))$ のように大きくなります。今の温度のわずかな測り違いのうち、細かい形の成分ほど急に大きくなり、ラプラス方程式の場合と同じことが起きます。拡散方程式は、未来に向かって解く方程式です。],
  )
]

#summary[2階の項の係数で、方程式は双曲型・放物型・楕円型に分かれます。\ 型ごとに、解を決める条件（初めの条件と境界の条件）の与え方が違います。]

#exercise("E1-0", [両端から熱を入れる棒],kind:[例題])[
一様な棒 $0 <= x <= L$ の側面を断熱し、両端から同じ熱を入れます。熱伝導率は $kappa>0$ で、両端とも単位面積あたり毎秒 $J>0$ の熱が入ります。

内部で発熱も吸熱もありません。温度 $u$ の境界条件はディリクレ条件とノイマン条件のどちらですか。

両端での $partial u \/ partial x$ を求め、時刻によらない温度分布があるか答えてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  次の方程式の型を答えなさい。$u_(x x)$ などは偏微分の略記です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$u_(x x) + 4 u_(x y) + 3 u_(y y) = 0$],
    [(2)　$u_(x x) - 2 u_(x y) + u_(y y) + u_x = 0$],
    [(3)　$2 u_(x x) + 2 u_(x y) + u_(y y) = 0$],
    [(4)　(1) の方程式について、$u = F(alpha x + beta y)$ が任意の2回微分できる $F$ について解となる向き $(alpha, beta)$ をすべて求め、2回微分できるどんな関数 $F$、$G$ についても $u = F(x - y) + G(3 x - y)$ が解であることを確かめなさい。],
  )
]

#exercise("s1.2", [1.2])[
  長さ $L$、熱伝導率 $kappa$ の棒が $0 <= x <= L$ にあります。側面を断熱し、内部で発熱しない一様な棒とします。温度 $u(x,t)$ を ℃ で測り、熱の流れを $j_x=-kappa partial u \/ partial x$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　左端を 0 ℃ の氷水につけておく条件を式で書き、ディリクレ条件かノイマン条件かを答えなさい。],
    [(2)　右端を断熱材でおおう条件を式で書き、どちらの条件かを答えなさい。],
    [(3)　右端にヒーターをあて、1 m² あたり $J_0$（単位 W/m²、正の定数）の熱を、右端から棒の中へ送り込み続けます。この条件を式で書きなさい。],
    [(4)　(1) と (3) の条件のもとで、時刻によらない温度の分布を求めなさい。],
    [(5)　時刻とともに変わる温度を1つに決めるには、(1)・(3) の条件のほかに何を与えますか。弦の振動を決めるときと比べて答えなさい。],
  )
]

#exercise("s1.3", [1.3])[
  閉じた面 $S$ が囲む領域 $V$ で、$u$ がラプラス方程式 $nabla^2 u = 0$ を満たし、$S$ の上でノイマン条件 $partial u \/ partial n = g$ が与えられているとします。$n$ は外向きの法線方向です。熱伝導率は一定とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　解があるためには、$integral.surf_S g dif S = 0$ でなければならないことを示しなさい。],
    [(2)　$u$ が時刻によらない温度のとき、(1) の条件の意味を言葉で説明しなさい。],
    [(3)　$u$ が解なら、定数 $c$ について $u + c$ も解であることを示しなさい。],
  )
]

#deepdive[
  ステップ2で形を運ぶ直線を#strong[特性線]（characteristics）と呼びます。

  双曲型の方程式では、影響は特性線より速く伝わりません。相対論では、光の速さで決まるこの線が、時空の中の光円錐になります（第29巻第5節「時空図」）。

  係数が場所によって変わる方程式では、型が場所ごとに変わることもあります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([2階の項の係数から方程式を3つの型に分け、$F(alpha x + beta y)$ を入れて分け方の意味を説明できる], [ステップ1・2、定義、式を読む、#study-ref("read-1")[解説例「3つの方程式を分類する」]、確認問題1.1]),
  ([3つの型で、解を決める条件の与え方の違いを説明できる], [ステップ3、図1.1、#study-ref("read-3")[解説例「ラプラス方程式に初めの条件を与えると」]、よくある誤解、手が止まりやすいところ、確認問題1.2(5)]),
  ([ディリクレ条件とノイマン条件を、温度や静電ポテンシャルの場面で式に書ける], [ステップ4、定義、式を読む、#study-ref("read-2")[解説例「断熱した棒の熱は減らない」]、確認問題1.2・1.3]),
)

#nextsec([第2節　拡散方程式を解く])[
  条件の与え方がわかったので、次の節では、両端の温度を決めた棒の温度を変数分離とフーリエ級数で求め、細かい形ほど速く消えることを式で見ます。
]
]
