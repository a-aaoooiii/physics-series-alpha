#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：0 でない関数 E(x)（青）に対して、ずらし方を (x − a)(b − x)E(x)（橙）に選ぶと、
// 2つの積はどこでも0以上になり、積分は正になる
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.7
  let sy = 1.0
  let E(X) = 0.9 * calc.sin(2.3 * X) + 0.35
  let q(X) = X * (3.6 - X) * E(X) * 0.32
  line((-0.2, 0), (3.95 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.0 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // 積の部分（灰の塗り）
  let pts = range(0, 121).map(i => {
    let X = 3.6 * i / 120
    (X * sx, E(X) * q(X) * sy * 0.55)
  })
  line(..pts, (3.6 * sx, 0), (0, 0), close: true, fill: c.sub.lighten(75%), stroke: none)
  curve(X => (X * sx, E(X) * sy), 0, 3.6, n: 160, stroke: (paint: c.blue, thickness: 1.0pt))
  curve(X => (X * sx, q(X) * sy), 0, 3.6, n: 160, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  for (X0, tx) in ((0, [$a$]), (3.6, [$b$])) {
    line((X0 * sx, -0.06), (X0 * sx, 0.06), stroke: st)
    content((X0 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  // 凡例
  let lx = 4.05 * sx
  for (i, it) in ((c.blue, none, [$E(x)$]), (c.orange, "dashed", [$eta = (x - a)(b - x) E(x)$]), (c.sub.lighten(40%), "fill", [$E eta$（0以上）])).enumerate() {
    let (col, d, tx) = it
    let ly = 1.1 - 0.42 * i
    if d == "fill" {
      rect((lx, ly - 0.1), (lx + 0.45, ly + 0.1), fill: c.sub.lighten(75%), stroke: none)
    } else {
      line((lx, ly), (lx + 0.45, ly), stroke: (paint: col, thickness: 0.9pt, dash: d))
    }
    content((lx + 0.55, ly), anchor: "west", lab(size: 8pt, fill: if d == "fill" { c.sub } else { col })[#tx])
  }
})

#opener(no: 3, title: [オイラー-ラグランジュ方程式], subtitle: [停留の条件を、1本の微分方程式にする])

#goals(time: [80〜100分],
  [部分積分を使って変分を書き直し、#strong[オイラー-ラグランジュ方程式]を導ける],
  [被積分関数 $f(y, y', x)$ を $y$ と $y'$ で偏微分してオイラー-ラグランジュ方程式を書き、その解で汎関数を停留させる関数を求められる],
  [関数がいくつもある汎関数では、関数ごとに1本ずつ方程式が立つことを説明できる],
)

#prereq[第2節（汎関数、変分、停留）、第1巻第6節（部分積分）、第4巻第6・7節（偏微分、多変数の1次の近似）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節では、線分の長さが、どうずらしても1次では変わらない（停留する）ことを確かめました。けれども、それは答えの線分を知っていて、あとから確かめただけです。

答えを知らない問題では、停留する関数を「探す」必要があります。

ふつうの関数なら、$f'(u) = 0$ という方程式を解けば、停留点が見つかりました。汎関数でも同じように、「どんな $eta$ でも $delta J = 0$」という条件を、$y(x)$ が満たすべき方程式に書き直せれば、それを解いて停留する関数を探せます。

この節で導くその方程式が、オイラー-ラグランジュ方程式です。第5節からは、この同じ方程式が、物体の運動方程式になります。

#recall(src: [第2節、第1巻第6節、第4巻第6・7節])[
  - 変分と停留（第2節）：両端を止めて $y$ を $y + epsilon eta$ にずらし（$eta(a) = eta(b) = 0$）、$J[y + epsilon eta]$ の $epsilon$ の1次の変わり方を $delta J$ と書きます。どんな $eta$ でも $delta J = 0$ なら、$J$ は $y$ で停留します。
  - 部分積分（第1巻第6節）：微分できる関数 $u(x)$、$v(x)$ について、次の式が成り立ちます。
    $ integral_a^b u v' dif x = [u v]_a^b - integral_a^b u' v dif x $
  - 偏微分（第4巻第6節）：いくつもの変数の関数を、ほかの変数を止めて1つの変数だけで微分したものです。
  - 多変数の1次の近似（第4巻第7節）：$f(y, p, x)$ の $y$ と $p$ を少しだけ $h$、$k$ 変えると、$f$ の変わり方は $(partial f \/ partial y) h + (partial f \/ partial p) k$ で近似できます。
]

#part[変分を書き直す]

#step(1, [$y$ と $y'$ を、別々の変数と見る])[
  汎関数 $J[y] = integral_a^b f(y, y', x) dif x$ の $f$ は、3つの数のふつうの関数です。2つ目の変数が $y'$ のふりをしていて紛らわしいので、しばらく $f(y, p, x)$ と書きます。

  $y$ と $p$ と $x$ は、たがいに関係のない3つの数です。

  #strong[$partial f \/ partial y'$ と書いたら、$f(y, p, x)$ を $p$ で偏微分し、そのあとで $p = y'(x)$ を入れたもの]とします。$partial f \/ partial y$ も同じく、$y$ で偏微分してから、曲線の値を入れたものです。たとえば、曲線の長さの $f = sqrt(1 + p^2)$ では
  $ (partial f) / (partial y) = 0, quad (partial f) / (partial y') = y' / sqrt(1 + y'^2) $
  です。曲面の面積（確認問題2.3）の $f = y sqrt(1 + p^2)$（定数 $2 pi$ は除きます）では、$partial f \/ partial y = sqrt(1 + y'^2)$、$partial f \/ partial y' = y y' \/ sqrt(1 + y'^2)$ です。
]

#step(2, [変分を、2つの項に分ける])[
  $y$ を $y + epsilon eta$ にずらすと、各点 $x$ で、$f$ の1つ目の変数は $epsilon eta(x)$ だけ、2つ目の変数は $epsilon eta'(x)$ だけ変わります。

  3つ目の $x$ は変わりません。多変数の1次の近似から
  $ f(y + epsilon eta, y' + epsilon eta', x) approx f(y, y', x) + (partial f) / (partial y) epsilon eta + (partial f) / (partial y') epsilon eta' $
  です。$a$ から $b$ まで積分すると、$epsilon$ の1次の変わり方は
  $ delta J = epsilon integral_a^b ((partial f) / (partial y) eta + (partial f) / (partial y') eta') dif x $
  です。$f = sqrt(1 + y'^2)$ なら $partial f \/ partial y = 0$ で、第2節ステップ4の結果と同じです。
]

#step(3, [部分積分で、$eta'$ を $eta$ に直す])[
  2つ目の項には、$eta$ ではなく $eta'$ が入っています。ずらし方 $eta$ だけで書けるように、部分積分を使います。

  $u = partial f \/ partial y'$、$v = eta$ とすると
  $ integral_a^b (partial f) / (partial y') eta' dif x = [(partial f) / (partial y') eta]_a^b - integral_a^b (upright(d) / (upright(d) x) (partial f) / (partial y')) eta dif x $
  です。両端で $eta(a) = eta(b) = 0$ なので、かっこ $[space]_a^b$ の項は0です。したがって
  $ delta J = epsilon integral_a^b ((partial f) / (partial y) - upright(d) / (upright(d) x) (partial f) / (partial y')) eta(x) dif x $
  です。

  ここで $upright(d) \/ upright(d) x$ は、$partial f \/ partial y'$ に曲線の $y(x)$、$y'(x)$ を入れて、$x$ だけの関数にしてから、$x$ で微分することです。

  たとえば $f = sqrt(1 + p^2)$ なら、$partial f \/ partial y' = y' \/ sqrt(1 + y'^2)$ を $x$ で微分して、商の微分から $y'' \/ (1 + y'^2)^(3 \/ 2)$ です。
]

#misread[
  「$upright(d) \/ upright(d) x (partial f \/ partial y')$ は、$partial f \/ partial y'$ を $x$ で偏微分したもの」は誤りです。$y$ と $y'$ を止めて $x$ だけで偏微分すると、$f = sqrt(1 + p^2)$ の $partial f \/ partial y' = p \/ sqrt(1 + p^2)$ は $x$ を含まないので0になってしまいます。

  ここでの微分は、曲線に沿って $x$ が動くと、$y(x)$ も $y'(x)$ も動くことを含めた微分で、多変数の連鎖律から、ふつうは $y''$ を含みます。
]

#step(4, [どんな $eta$ でも0なら、かっこの中が0])[
  かっこの中を $E(x) = partial f \/ partial y - upright(d) \/ upright(d) x (partial f \/ partial y')$ と書きます（$f$ も $y$ も十分なめらかで、$E$ も微分できるとします。下で $E$ からずらし方を作るためです）。

  両端で0のどんな $eta$ でも $integral_a^b E eta dif x = 0$ なら、$E(x)$ そのものが0であることを示します。

  ずらし方として、$E$ を使って
  $ eta(x) = (x - a)(b - x) E(x) $
  を選びます。両端で0で、$eta'$ もあるので、許されるずらし方です。すると
  $ 0 = integral_a^b E eta dif x = integral_a^b (x - a)(b - x) E(x)^2 dif x $
  です。$a < x < b$ では $(x - a)(b - x) > 0$ なので、被積分関数はどこでも0以上です。もし $E$ がどこかで0でなければ、$E$ は微分できるので連続で、その近くでも0でなく、被積分関数が正の部分ができて、積分は正になってしまいます（図3.1）。

  したがって、$a < x < b$ のすべての点で $E(x) = 0$ です。
]

#zu("3.1", fig31, [$E(x)$（青）が0でないところがあるとき、ずらし方を $eta = (x - a)(b - x) E(x)$（橙の破線）に選ぶと、$E$ と $eta$ は同じ符号になり、積 $E eta$（灰。縦は縮めて描いた）はどこでも0以上になる。積分は正なので、$delta J$ は0にならない。])

#theorem(title: [定理　オイラー-ラグランジュ方程式])[
  両端 $y(a)$、$y(b)$ を決めた関数 $y(x)$ で、汎関数 $J[y] = integral_a^b f(y, y', x) dif x$ が停留するための条件は、$y$ が
  $ upright(d) / (upright(d) x) (partial f) / (partial y') - (partial f) / (partial y) = 0 $
  を満たすことです。
]

#definition(title: [定義　オイラー-ラグランジュ方程式])[
  定理の微分方程式を、#strong[オイラー-ラグランジュ方程式]（Euler--Lagrange equation）と呼びます。
]

定理の「条件」は、両向きに成り立ちます。停留するなら、ステップ4から方程式が成り立ちます。逆に、方程式が成り立てば、ステップ3の積分のかっこの中が0なので、どんな $eta$ でも $delta J = 0$ です。

#readeq[
  - #strong[意味]：傾きを変えたときの $f$ の変わり方（$partial f \/ partial y'$）が曲線に沿って変わる速さと、$y$ の値そのものを変えたときの $f$ の変わり方（$partial f \/ partial y$）が、つり合う条件です。
  - #strong[符号]：両辺に $-1$ をかけた $partial f \/ partial y - upright(d) \/ upright(d) x (partial f \/ partial y') = 0$ と書いても同じです。この巻では定理の形で書きます。
  - #strong[単位]：2つの項は、どちらも「$f$ の単位 ÷ $y$ の単位」です（$y'$ の単位は「$y$ の単位 ÷ $x$ の単位」なので、それで割ってから $x$ で微分すると、同じになります）。
  - #strong[確かめ]：$f = sqrt(1 + y'^2)$ では、次のステップ5のとおり、線分が出てきます。第2節で確かめた答えと同じです。
]

#part[方程式を解く]

#step(5, [曲線の長さから、線分を出す])[
  $f = sqrt(1 + y'^2)$ では $partial f \/ partial y = 0$ なので、オイラー-ラグランジュ方程式は
  $ upright(d) / (upright(d) x) y' / sqrt(1 + y'^2) = 0 $
  です。微分して0なので、$y' \/ sqrt(1 + y'^2) = C$（定数）です。関数 $s \/ sqrt(1 + s^2)$ は増えていく関数なので（第2節ステップ6）、1つの値 $C$ には、1つの傾き $s$ しか対応しません。

  したがって $y'$ は定数で、$y = c x + d$、つまり線分です。定数 $c$、$d$ は、両端 A、B を通る条件で決まります。
]

#example("read-4",title: [2階微分が1の方程式])[
  汎関数 $J[y] = integral_0^1 (y'^2 \/ 2 + y) dif x$ を、$y(0) = 0$、$y(1) = 0$ の関数の中で停留させます。$f = p^2 \/ 2 + y$ なので
  $ (partial f) / (partial y') = y', quad (partial f) / (partial y) = 1 $
  です。オイラー-ラグランジュ方程式は、$y'$ を $x$ で微分した $y''$ から1を引いて、$y'' - 1 = 0$ です。

  これを2回積分すると、$C_1$、$C_2$ を定数として $y = x^2 \/ 2 + C_1 x + C_2$ です。$y(0) = 0$ から $C_2 = 0$、$y(1) = 1 \/ 2 + C_1 = 0$ から $C_1 = -1 \/ 2$ なので
  $ y = (x^2 - x) / 2 $
  です。下に垂れた放物線で、張った糸に一様な重さがかかってわずかにたわむ形と、同じ形をしています。
]

#stuck[
  #qa(
    [$y'$ は $y$ から決まるのに、$f$ を $y$ と $y'$ で別々に偏微分してよいのですか。],
    [偏微分するのは、曲線を入れる前の、3つの数の関数 $f(y, p, x)$ です。この関数では、$y$ と $p$ は勝手に選べる別々の数なので、片方を止めて偏微分できます。$y'$ が $y$ から決まるというつながりは、ずらしたときに $y$ が $epsilon eta$、傾きが $epsilon eta'$ と変わる（$eta$ と $eta'$ がつながっている）ことに入っていて、ステップ3の部分積分で使っています。],
  )
]

#part[関数がいくつもあるとき]

#step(6, [関数ごとに、1本ずつ])[
  空間の曲線 $(x, y(x), z(x))$ の長さのように、汎関数が2つの関数 $y(x)$、$z(x)$ によることがあります。
  $ J[y, z] = integral_a^b f(y, z, y', z', x) dif x $
  2つの関数は、別々にずらせます。$z$ は止めて、$y$ だけを $y + epsilon eta$ にずらすと、ステップ2〜4とまったく同じ計算で、$y$ についてのオイラー-ラグランジュ方程式が出ます。

  $y$ を止めて $z$ だけをずらすと、$z$ について同じ形の方程式が出ます。両方を同時にずらしても、1次の変わり方は2つの和なので、新しい条件は出ません。したがって
  $ upright(d) / (upright(d) x) (partial f) / (partial y') - (partial f) / (partial y) = 0, quad upright(d) / (upright(d) x) (partial f) / (partial z') - (partial f) / (partial z) = 0 $
  の2本が停留の条件です。関数が $n$ 個なら、方程式は $n$ 本です。第5節からは、一般化座標 $q_1, dots, q_n$ が時刻 $t$ の関数として、この形で現れます。
]

#summary[汎関数 $integral f(y, y', x) dif x$ が停留する条件は、$upright(d) \/ upright(d) x (partial f \/ partial y') - partial f \/ partial y = 0$ です。\ 関数がいくつもあれば、関数ごとに1本ずつ方程式が立ちます。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  $y(0) = 0$、$y(1) = 0$ を満たす関数の中で、汎関数 $J[y] = integral_0^1 (y'^2 \/ 2 - x y) dif x$ を停留させる関数を求めなさい。
]

#exercise("s3.2", [3.2])[
  $y(1) = 0$、$y(2) = 1$ を満たす関数の中で、汎関数 $J[y] = integral_1^2 x y'^2 dif x$ を停留させる関数を求めなさい。
]

#exercise("s3.3", [3.3])[
  空間の2点 $(0, 0, 0)$ と $(1, 2, 2)$ を、曲線 $(x, y(x), z(x))$ で結びます。曲線の長さは、次の汎関数です。
  $ J[y, z] = integral_0^1 sqrt(1 + y'^2 + z'^2) dif x $
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$z$ を止めて $y$ だけをずらしたときの $delta J$ を部分積分で書き直し、$y$ のオイラー-ラグランジュ方程式を導きなさい。$z$ の方程式も書き、どちらも傾きが一定であることを示しなさい。],
    [(2)　停留させる曲線と、その長さを求めなさい。],
  )
]

#deepdive[
  オイラー-ラグランジュ方程式は、停留の条件で、最小の条件ではありません。最小になるかどうかを確かめるには、ずらしたときの $epsilon$ の2次の変わり方を調べます（確認問題2.2）。

  第5節ステップ4で、運動の場合にこの違いが実際に現れる例を見ます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([部分積分を使って、変分からオイラー-ラグランジュ方程式を導ける], [ステップ2・3・4、図3.1、定理と定義、式を読む、確認問題3.3(1)]),
  ([$f$ を $y$ と $y'$ で偏微分して方程式を書き、停留させる関数を求められる], [ステップ1・5、#study-ref("read-4")[解説例「2階微分が1の方程式」]、よくある誤解、手が止まりやすいところ、確認問題3.1・3.2]),
  ([関数がいくつもあるとき、関数ごとに方程式が立つことを説明できる], [ステップ6、確認問題3.3]),
)

#nextsec([第4節　変分法の例])[
  オイラー-ラグランジュ方程式は2階の微分方程式で、いつも簡単に解けるとは限りません。けれども、$f$ が $x$ を含まないときには、1階の式に下げる便利な道具があります。

  次の節では、その道具を使って、いちばん早くすべり下りる針金の形と、2つの輪のあいだに張ったシャボン膜の形を求めます。
]
]
