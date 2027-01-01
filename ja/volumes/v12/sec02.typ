#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：両端 A、B を止めたまま、関数 y（青）を y + εη にずらす（ε を変えた2本、破線）。η は両端で0
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.5
  let sy = 1.5
  let xa = 0.5
  let w = 3.6
  let y0(X) = 0.4 + 0.75 * (X - xa) - 0.19 * calc.pow(X - xa, 2)
  let et(X) = (X - xa) * (xa + w - X) * (1 - 0.22 * (X - xa)) * 0.45
  line((-0.2, 0), ((xa + w + 0.5) * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 2.1 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(((xa + w + 0.55) * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.15 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for (e, col) in ((0.4, c.orange), (-0.4, c.green)) {
    curve(X => (X * sx, (y0(X) + e * et(X)) * sy), xa, xa + w, n: 120, stroke: (paint: col, thickness: 0.8pt, dash: "dashed"))
  }
  curve(X => (X * sx, y0(X) * sy), xa, xa + w, n: 120, stroke: (paint: c.blue, thickness: 1.2pt))
  circle((xa * sx, y0(xa) * sy), radius: 0.07, fill: c.sub.darken(40%), stroke: none)
  circle(((xa + w) * sx, y0(xa + w) * sy), radius: 0.07, fill: c.sub.darken(40%), stroke: none)
  content((xa * sx - 0.08, y0(xa) * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[A])
  content(((xa + w) * sx + 0.1, y0(xa + w) * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[B])
  for (X0, tx) in ((xa, [$a$]), (xa + w, [$b$])) {
    line((X0 * sx, -0.05), (X0 * sx, 0.05), stroke: st)
    content((X0 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  // 凡例
  let lx = (xa + w + 0.3) * sx
  for (i, it) in ((c.orange, "dashed", [$y + epsilon eta$（$epsilon > 0$）]), (c.blue, none, [$y$]), (c.green, "dashed", [$y + epsilon eta$（$epsilon < 0$）])).enumerate() {
    let (col, d, tx) = it
    let ly = (1.95 - 0.28 * i) * sy
    line((lx, ly), (lx + 0.5, ly), stroke: (paint: col, thickness: if d == none { 1.2pt } else { 0.8pt }, dash: d))
    content((lx + 0.6, ly), anchor: "west", lab(size: 8pt, fill: col)[#tx])
  }
})

// 図2.2：A(0, 0) と B(2, 2) のあいだの折れ線。真ん中の点 (1, u) だけを上下に動かす
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let s = 1.25
  line((-0.2, 0), (2.6 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 2.6 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.65 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.65 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  line((0, 0), (2 * s, 2 * s), stroke: (paint: c.blue, thickness: 1.1pt))
  line((0, 0), (1 * s, 0.35 * s), (2 * s, 2 * s), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  line((1 * s, -0.05), (1 * s, 2.3 * s), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for p in ((0, 0), (2, 2)) {
    circle((p.at(0) * s, p.at(1) * s), radius: 0.07, fill: c.sub.darken(40%), stroke: none)
  }
  circle((1 * s, 1 * s), radius: 0.07, fill: c.blue, stroke: none)
  circle((1 * s, 0.35 * s), radius: 0.07, fill: c.orange, stroke: none)
  content((0.12, -0.05), anchor: "north-west", lab(size: 8pt, fill: c.sub)[A])
  content((2 * s + 0.1, 2 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[B])
  content((1 * s + 0.1, 0.35 * s - 0.05), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$(1, u)$])
  content((1 * s - 0.1, 1 * s + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$(1, 1)$])
  // 上下の矢印は、点線の左の、橙の破線と青の線のあいだに置く（右に置くと、橙の破線と交わる）
  line((1 * s - 0.12, 0.44 * s), (1 * s - 0.12, 0.8 * s), stroke: (paint: c.orange, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
})

#opener(no: 2, title: [汎関数と変分], subtitle: [関数全体に、1つの数を対応させる])

#goals(time: [70〜90分],
  [曲線の長さや、坂をすべり下りる時間のように、関数全体に1つの数を対応させる#strong[汎関数]を、積分で書ける],
  [両端を止めて関数を少しずらしたときの、汎関数の1次の変わり方（#strong[変分]）を計算できる],
  [どんなずらし方でも変分が0になること（#strong[停留]）の意味を、ふつうの関数の微分が0の点と比べて説明できる],
)

#prereq[第1巻第5節（定積分、微積分の基本定理）、第2巻第1節（1次の近似）、第4巻第6・7節（偏微分、多変数の1次の近似）、第4巻第11節（力学的エネルギー保存則）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

平面の上の2点を結ぶ道のうち、いちばん短いのはどれでしょうか。答えは線分ですが、それを「計算で」確かめるには、どうすればよいでしょうか。

ふつうの最小の問題では、関数 $f(x)$ を微分して0とおき、$x$ の値を求めました。ところがこの問題で探しているのは、1つの数 $x$ ではなく、道の形、つまり関数 $y(x)$ そのものです。

そして長さは、道の一部ではなく、道全体の形で決まります。

同じ形の問題は、物理のあちこちにあります。針金に沿ってビーズをすべらせるとき、いちばん早く下に着く針金の形は何か。

2つの輪のあいだに張ったシャボン膜は、どんな形になるか。そして第5節では、物体の運動そのものが、「動き方全体」で決まるある量（作用）を停留させるように起こることを見ます。

この節では、関数全体に1つの数を対応させる考え方と、関数を少しずらしたときのその数の変わり方を、ふつうの微分の考え方を広げて作ります。

#recall(src: [第1巻第5節、第2巻第1節、第4巻第6・7・11節])[
  - 微積分の基本定理（第1巻第5節）：$F(x)$ の導関数を $a$ から $b$ まで積分すると、$integral_a^b F'(x) dif x = F(b) - F(a)$ です。
  - 1次の近似（第2巻第1節）：$h$ が小さいとき、$f(u + h) approx f(u) + f'(u) h$ です。ずれは $h$ の2次の大きさです。
  - 多変数の1次の近似（第4巻第6・7節）：$f(y_1, dots, y_n)$ の変数を、それぞれ $h_1, dots, h_n$ だけ少し変えると、$f$ の変わり方は、偏微分を使って次のように近似できます。
    $ f(y_1 + h_1, dots, y_n + h_n) - f(y_1, dots, y_n) approx (partial f) / (partial y_1) h_1 + dots.c + (partial f) / (partial y_n) h_n $
  - 力学的エネルギー保存則（第4巻第11節）：保存力のほかには、速度と垂直な力（止まっている針金や面の垂直抗力など）しかはたらかなければ、運動エネルギーとポテンシャルエネルギーの和は一定です。
]

#part[関数に数を対応させる]

#step(1, [曲線の長さを、積分で書く])[
  平面の上で、点 $upright(A)(a, y_a)$ と点 $upright(B)(b, y_b)$ を結ぶ曲線 $y = y(x)$（$a <= x <= b$）の長さを求めます。この節から第4節までは、$y'$ は $x$ での微分 $upright(d) y \/ upright(d) x$ です（時刻での微分ではありません）。

  $x$ から $x + Delta x$ までの小さな部分では、1次の近似から、$y$ は $Delta y approx y'(x) Delta x$ だけ変わります。この部分はほぼ線分なので、三平方の定理から、長さは
  $ Delta s = sqrt((Delta x)^2 + (Delta y)^2) approx sqrt(1 + y'(x)^2) Delta x $
  です。これを $a$ から $b$ まで足し合わせ、$Delta x -> 0$ とすると、曲線の長さは
  $ J[y] = integral_a^b sqrt(1 + y'(x)^2) dif x $
  です。たとえば、点 $(0, 0)$ と点 $(1, 1)$ を結ぶ線分 $y = x$ では、どこでも $y' = 1$ なので、$J = integral_0^1 sqrt(2) dif x = sqrt(2)$ です。三平方の定理で求めた値と同じです。

  同じ2点を結んでも、曲がった道なら、もっと長くなります。
]

#step(2, [坂をすべり下りる時間])[
  鉛直な平面の中に、点 A から点 B まで、なめらかな針金を張ります。A で静かにはなしたビーズが、針金に沿って B まですべり下りる時間を求めます。

  この例では、A を原点とし、B の水平位置を $x=b>0$ とします。$y$ を鉛直#strong[下向き]にとります（下がった深さを $y$ とします）。

  針金の垂直抗力は、ビーズの速度といつも垂直なので仕事をせず、力学的エネルギーは保存されます。

  深さ $y$ まで下がると、重力のポテンシャルエネルギーが $m g y$ だけ減り、その分だけ運動エネルギーが増えるので、$(1 \/ 2) m v^2 = m g y$ から、速さは $v = sqrt(2 g y)$ です。

  長さ $Delta s$ の部分を通る時間は $Delta s \/ v$ なので、足し合わせると、かかる時間は
  $ J[y] = integral_0^b sqrt(1 + y'^2) / sqrt(2 g y) dif x $
  です。まっすぐな坂 $y = k x$（$k>0$、$0 <= x <= b$）なら、この積分は $sqrt(2 b (1 + k^2) \/ (g k))$ で、坂に沿った等加速度の運動の時間と同じです（A では $v = 0$ ですが、この積分は有限です）。

  針金の形 $y(x)$ を変えると、時間も変わります。第4節で、この時間がいちばん短くなる形を求めます。
]

#definition(title: [定義　汎関数])[
  関数 $y(x)$ を1つ決めるごとに、1つの数 $J[y]$ が決まる対応を、#strong[汎関数]（functional）と呼びます。

  関数をまるごと入れて数が出てくることを表すため、かっこ $[space]$ を使って $J[y]$ と書きます。この巻で扱う汎関数の多くは、3つの数 $y$、$y'$、$x$ のふつうの関数 $f(y, y', x)$ を使って
  $ J[y] = integral_a^b f(y(x), y'(x), x) dif x $
  と書ける形です。曲線の長さとすべり下りる時間は、それぞれ次の $f$ の場合です。
  $ f = sqrt(1 + y'^2), quad f = sqrt(1 + y'^2) / sqrt(2 g y) $
]

#misread[
  「$J[y]$ は $x$ の関数」は誤りです。$x$ は積分の変数で、$a$ から $b$ まで積分したあとには残りません。

  $J[y]$ は、関数 $y$ の形全体で決まる、ただ1つの数です。$x = 0.5$ での値 $y(0.5)$ のように、関数の1つの点の値を取り出すのとは違います。
]

#part[関数を少しずらす]

#step(3, [両端を止めて、関数をずらす])[
  ふつうの関数 $f(u)$ の最小を探すときは、$u$ を少し動かして、$f$ がどう変わるかを調べました。汎関数でも、関数 $y(x)$ を少しずらして、$J$ の変わり方を調べます。

  両端 A、B は止めておきます。そこで、$eta(a) = eta(b) = 0$ を満たすなめらかな関数 $eta(x)$ と、小さな数 $epsilon$ を使って、$y(x)$ を
  $ y(x) + epsilon eta(x) $
  にずらします（図2.1）。$eta$ は「どの場所をどちらへずらすか」という形を、$epsilon$ は「どれだけずらすか」という大きさを決めます。

  $eta$ を1つ決めると、$J[y + epsilon eta]$ は、ただ1つの数 $epsilon$ のふつうの関数になります。これで、汎関数の変わり方を、1つの変数の関数の変わり方として調べられます。
]

#zu("2.1", fig21, [両端 A、B を止めたまま、関数 $y$（青）を $y + epsilon eta$ にずらす。$eta$ は両端で0で、ずらす形を決める。$epsilon$ の正負と大きさで、ずらし方の向きと大きさが変わる（橙と緑の破線）。])

#step(4, [長さの、1次の変わり方])[
  曲線の長さ $J[y] = integral_a^b sqrt(1 + y'^2) dif x$ で、$y$ を $y + epsilon eta$ にずらすと、傾きは $y' + epsilon eta'$ になるので
  $ J[y + epsilon eta] = integral_a^b sqrt(1 + (y' + epsilon eta')^2) dif x $
  です。$sqrt(1 + u^2)$ を $u$ で微分すると $u \/ sqrt(1 + u^2)$ なので、$u = y'$ のまわりで、小さな変化 $epsilon eta'$ について1次の近似を使うと
  $ sqrt(1 + (y' + epsilon eta')^2) approx sqrt(1 + y'^2) + y' / sqrt(1 + y'^2) epsilon eta' $
  です。これを積分すると
  $ J[y + epsilon eta] approx J[y] + epsilon integral_a^b y' / sqrt(1 + y'^2) eta' dif x $
  となります。右辺の第2項が、ずらしたことによる、$epsilon$ の1次の変わり方です。
]

#definition(title: [定義　変分])[
  両端を止めたまま、関数 $y(x)$ を $y(x) + epsilon eta(x)$ にずらします（$eta(a) = eta(b) = 0$、$epsilon$ は小さな数）。$J[y + epsilon eta]$ を $epsilon$ の関数と見て、$epsilon = 0$ のまわりで1次の近似をしたときの変わり方
  $ delta J = epsilon lr(upright(d) / (upright(d) epsilon) J[y + epsilon eta] |)_(epsilon = 0) $
  を、$J$ の#strong[変分]（variation）と呼びます。ずらした分 $delta y = epsilon eta(x)$ を、$y$ の変分と呼びます。
]

#readeq[
  - #strong[意味]：$delta J$ は、関数を $delta y$ だけずらしたとき、$J$ が「ずらした大きさに比例して」変わる分です。ずらした大きさの2乗以上の分は含みません。
  - #strong[符号]：$eta$ を $-eta$ にすると（反対向きにずらすと）、$delta J$ の符号が変わります。
  - #strong[単位]：$delta J$ は $J$ と同じ単位です。曲線の長さなら m です。
  - #strong[確かめ]：ずらさなければ（$eta = 0$ なら）、$delta J = 0$ です。曲線の長さでは、ステップ4の結果から $delta J = epsilon integral_a^b (y' \/ sqrt(1 + y'^2)) eta' dif x$ です。
]

#part[停留]

#step(5, [線分では、変分が0になる])[
  A と B を結ぶ線分 $y = c x + d$（$c$、$d$ は定数）では、$y' = c$ がどこでも同じなので、ステップ4の積分の $y' \/ sqrt(1 + y'^2)$ は定数で、積分の外へ出せます。微積分の基本定理から
  $ delta J = epsilon c / sqrt(1 + c^2) integral_a^b eta'(x) dif x = epsilon c / sqrt(1 + c^2) (eta(b) - eta(a)) = 0 $
  です。両端で $eta = 0$ だからです。#strong[線分は、どんな形にずらしても、長さが1次では変わりません]。

  長さが変わるのは $epsilon$ の2次からです。曲がった曲線では、変分が0にならないずらし方が見つかります（第3節で一般に示します。別の汎関数の例が確認問題2.1です）。
]

#definition(title: [定義　停留])[
  両端で0になる、どんな $eta(x)$ に対しても $delta J = 0$ になるとき、汎関数 $J$ は関数 $y$ で#strong[停留]する（stationary）と言います。
]

ふつうの関数 $f(u)$ では、$f'(u_0) = 0$ の点 $u_0$ のまわりで、$f(u_0 + h) - f(u_0)$ に $h$ の1次の項がありません。このような点を#strong[停留点]（stationary point）と呼びます。

停留点は、そのまわりで最小の点（谷の底）のことも、最大の点（山の頂上）のことも、どちらでもない点のこともあります（$f(u) = u^3$ の $u = 0$）。

汎関数の停留も同じで、停留する関数は、$J$ を最小にするとは限りません。線分の長さは、ずらすと必ず長くなるので、最小の場合です（確認問題2.2で、別の汎関数で確かめます）。

#step(6, [折れ線で考える])[
  汎関数の停留と、ふつうの関数の停留点のつながりを、折れ線で見ます。A$(0, 0)$ と B$(2, 2)$ を結ぶ道を、真ん中の点 $(1, u)$ を通る折れ線で近似します（図2.2）。長さは、2本の線分の長さの和で
  $ J(u) = sqrt(1 + u^2) + sqrt(1 + (2 - u)^2) $
  です。今度は、ただ1つの数 $u$ の関数です。微分して0とおくと
  $ (dif J) / (dif u) = u / sqrt(1 + u^2) - (2 - u) / sqrt(1 + (2 - u)^2) = 0 $
  です。$s \/ sqrt(1 + s^2)$ を $s$ で微分すると $(1 + s^2)^(-3 \/ 2)$ でいつも正なので、これは $s$ とともに増えていく関数です。

  したがって、2つの項が等しくなるのは $u = 2 - u$、つまり $u = 1$ のときだけです。真ん中の点は線分の上 $(1, 1)$ に来ます。

  点を増やして、$x_k = 2 k \/ N$ に置いた $N - 1$ 個の点の高さ $y_k$ を動かすと、長さは $y_1, dots, y_(N - 1)$ の関数になり、停留の条件は、すべての偏微分が0（$partial J \/ partial y_k = 0$）です。

  関数を $epsilon eta$ だけずらすことは、各点の高さ $y_k$ を $epsilon eta(x_k)$ だけ動かすことにあたり、多変数の1次の近似から、変わり方は $epsilon sum_k (partial J \/ partial y_k) eta(x_k)$ です。

  偏微分がすべて0なら、これはどんな $eta$ でも0です。逆に、どんな $eta$ でも0なら、ほかの点では0で $x_k$ では0でない $eta$ を選ぶと、$partial J \/ partial y_k = 0$ とわかります。

  汎関数の停留は、点を限りなく増やした「たくさんの変数の関数」の停留点と考えられます。
]

#zu("2.2", fig22, [A$(0, 0)$ と B$(2, 2)$ を結ぶ折れ線。真ん中の点 $(1, u)$（橙）だけを上下に動かすと、長さは $u$ の関数になる。長さが停留するのは、点が線分の上 $(1, 1)$（青）に来るとき。])

#stuck[
  #qa(
    [ずらした分を、$delta y$ 1つでなく、$epsilon$ と $eta$ の積に分けるのはなぜですか。],
    [$eta$ を決めておけば、$J[y + epsilon eta]$ は1つの数 $epsilon$ の関数になり、第2巻の1次の近似や、ふつうの微分がそのまま使えるからです。「どんな形 $eta$ でずらしても、$epsilon$ の1次の変わり方が0」というのが停留の条件です。],
  )
]

#summary[関数 $y$ を $y + epsilon eta$ にずらしたときの、汎関数の $epsilon$ の1次の変わり方が変分です。\ どんな $eta$ でも変分が0なら、汎関数は停留します。]

#exercise("E2-0", [1通りのずらし方で十分か],kind:[例題])[
$y(0)=y(1)=0$ とし、$J[y]=integral_0^1 (2x-1)y(x) dif x$ とします。$y=0$ を $epsilon x(1-x)$ にずらしても $J$ は変わりません。これだけで停留と言えますか。別のずらし方を1つ作って確かめましょう。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  点 $(0, 0)$ と $(1, 1)$ を結ぶ関数 $y(x)$ に、汎関数 $K[y] = integral_0^1 y'^2 dif x$ を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$y = x$ と $y = x^2$ について、$K$ の値を求めなさい。],
    [(2)　$y = x^2$ を、$eta = x (1 - x)$ で $y + epsilon eta$ にずらしたときの $K[y + epsilon eta]$ を、$epsilon$ の式で正確に求めなさい。変分 $delta K$ を求め、$K$ が $y = x^2$ で停留するかどうかを答えなさい。],
  )
]

#exercise("s2.2", [2.2])[
  $y(0)=0$、$y(1)=1$ とし、$K[y]=integral_0^1 y'^2 dif x$ を考えます。$y = x$ を、両端で0になる任意のなめらかな $eta$ で $y + epsilon eta$ にずらします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$K[x + epsilon eta] = 1 + epsilon^2 integral_0^1 eta'^2 dif x$ であることを示しなさい。],
    [(2)　(1) から、$K$ が $y = x$ で停留すること、さらに $K$ の値が最小であることを、ふつうの関数の停留点と比べて説明しなさい。],
  )
]

#exercise("s2.3", [2.3])[
  曲線 $y = y(x)$（$a <= x <= b$、$y >= 0$）を、$x$ 軸のまわりに1回転させてできる曲面を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　曲線の長さ $Delta s$ の部分が作る細い帯は、半径 $y$ の円周の長さと $Delta s$ の積の面積をもつとして、曲面の面積 $A[y]$ を汎関数で書きなさい。],
    [(2)　$y = c x$（$0 <= x <= h$、$c > 0$）では、曲面は円錐の側面です。$A$ を計算し、底面の半径 $r$ と母線の長さ $s$ で書いた円錐の側面積 $pi r s$ に等しいことを確かめなさい。],
  )
]

#deepdive[
  光が進む道は、かかる時間が停留する道として決まる、という考え方があります（フェルマーの原理）。

  第24巻第1節「反射と屈折の法則」では、屈折の法則を、電磁波が境界で満たす条件から導きます。

  量子力学では、エネルギーの期待値を停留させる波動関数を探して、原子のエネルギーを近似で求めます（第43巻第7節「変分法」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([曲線の長さやすべり下りる時間を、汎関数として積分で書ける], [ステップ1・2、汎関数の定義、よくある誤解、確認問題2.3]),
  ([関数を両端を止めてずらし、変分を計算できる], [ステップ3・4、図2.1、変分の定義、式を読む、手が止まりやすいところ、確認問題2.1]),
  ([停留の意味を、ふつうの関数の停留点と比べて説明できる], [ステップ5・6、停留の定義、図2.2、確認問題2.2]),
)

#nextsec([第3節　オイラー-ラグランジュ方程式])[
  この節では、線分の長さについて、変分が0になることを確かめました。でも、停留する関数を「探す」には、どうすればよいでしょうか。

  次の節では、どんな $eta$ でも $delta J = 0$ という条件を、$y(x)$ が満たすべき1本の微分方程式に書き直します。

  それがオイラー-ラグランジュ方程式で、この巻のすべての計算の出発点になります。
]
]
