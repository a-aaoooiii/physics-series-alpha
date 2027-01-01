#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：f = x² + y² の等高線（円、灰）と、条件 x + 2y = 5 の直線（青）。直線が等高線に接する点 (1, 2) で、
// ∇f（赤）と ∇h（緑）は平行になる
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let s = 1.0
  line((-0.4, 0), (5.6 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.4), (0, 3.4 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.65 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.45 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  for rad in (1.2, 1.7, calc.sqrt(5), 2.8, 3.3) {
    let th = if rad == calc.sqrt(5) { 1.0pt } else { 0.5pt }
    arc((0, 0), start: 0deg, stop: 90deg, radius: rad * s, anchor: "origin", stroke: (paint: c.sub.lighten(20%), thickness: th, dash: if rad == calc.sqrt(5) { none } else { "dotted" }))
  }
  // 直線 x + 2y = 5
  line((-0.2 * s, 2.6 * s), (5.4 * s, -0.2 * s), stroke: (paint: c.blue, thickness: 1.1pt))
  content((4.3 * s, 0.35 * s + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$h = x + 2 y - 5 = 0$])
  circle((1 * s, 2 * s), radius: 0.07, fill: c.red, stroke: none)
  // ∇f = (2, 4) と ∇h = (1, 2)（長さを縮めて描く）
  line((1 * s, 2 * s), ((1 + 0.36) * s, (2 + 0.72) * s), stroke: (paint: c.red, thickness: 1.0pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  line((1 * s, 2 * s), ((1 - 0.25) * s, (2 - 0.5) * s), stroke: (paint: c.green, thickness: 1.0pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content(((1 + 0.36) * s + 0.08, (2 + 0.72) * s), anchor: "west", lab(size: 8pt, fill: c.red)[$nabla f$])
  content(((1 - 0.25) * s, (2 - 0.5) * s - 0.08), anchor: "north", lab(size: 8pt, fill: c.green)[$-nabla h$])
  content((1 * s + 0.2, 2 * s - 0.02), anchor: "south-west", lab(size: 8pt, fill: c.red)[$(1, 2)$])
  content((3.05 * s, 1.45 * s), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$f$ の等高線])
})

// 図8.2：x = ±a につるした長さの決まった鎖。懸垂線 y = λ + c cosh(x/c)（青）と、同じ両端と最下点を通る放物線（橙の破線）
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let cc = 0.55
  let a = 1.0
  let s = 1.9
  let ch(u) = (calc.exp(u) + calc.exp(-u)) / 2
  let top = cc * ch(a / cc)
  let Y(X) = cc * ch(X / cc) - top
  let sag = top - cc
  line((-a * s - 0.3, 0), (a * s + 0.3, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  for sg in (-1, 1) {
    rect((sg * a * s - 0.1, 0), (sg * a * s + 0.1, 0.25), fill: c.sub.lighten(50%), stroke: none)
  }
  curve(X => (X * s, (-sag * (1 - X * X / (a * a))) * s), -a, a, n: 80, stroke: (paint: c.orange, thickness: 0.8pt, dash: "dashed"))
  curve(X => (X * s, Y(X) * s), -a, a, n: 120, stroke: (paint: c.blue, thickness: 1.3pt))
  for i in range(0, 21) {
    let u = (-1 + 2 * i / 20) * (calc.exp(a / cc) - calc.exp(-a / cc)) / 2
    let X = cc * calc.ln(u + calc.sqrt(u * u + 1))
    circle((X * s, Y(X) * s), radius: 0.035, fill: c.blue.darken(20%), stroke: none)
  }
  line((0, 0), (0, -sag * s), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
  content((0.08, -sag * s * 0.5), anchor: "west", lab(size: 8pt, fill: c.sub)[たるみ])
  content((-a * s, 0.3), anchor: "south", lab(size: 8pt, fill: c.sub)[$x = -a$])
  content((a * s, 0.3), anchor: "south", lab(size: 8pt, fill: c.sub)[$x = a$])
  content((0.62 * a * s, Y(0.62 * a) * s - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.blue)[懸垂線])
  content((-0.63 * a * s, -0.38 * sag * s), anchor: "west", lab(size: 8pt, fill: c.orange)[放物線])
})

#opener(no: 8, title: [拘束と未定乗数], subtitle: [拘束の条件に乗数をかけて足し、拘束の力まで求める])

#goals(time: [80〜100分],
  [条件つきで関数を停留させる問題を、#strong[ラグランジュの未定乗数法]（$nabla f = lambda nabla h$）で解き、その意味を等高線で説明できる],
  [拘束の条件に未定乗数をかけてラグランジアンに足し、運動と一緒に#strong[拘束力]（振り子の張力など）を求められる],
  [長さの決まった鎖が垂れ下がる形（#strong[懸垂線]）を、積分の形の拘束がある変分の問題として求められる],
)

#prereq[第6節（ラグランジュ方程式、拘束の力）、第4節（第一積分、最小回転面）、第4巻第8節（勾配、等高線）、第2巻第7節（双曲線関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第6節では、拘束の条件を一般化座標の中にしまい込み、張力や垂直抗力を式から消しました。運動を求めるだけならそれで十分ですが、張力そのものを知りたいこともあります。

糸が切れないか、物体が面から離れないかを調べるには、拘束の力の大きさが必要です。

また、拘束の条件が、座標の中にうまくしまい込めない形のこともあります。両端をつるした鎖の形を求める問題では、「鎖の長さが決まっている」という条件は、曲線全体の長さ（積分）についての条件で、ある1点の座標の式ではありません。

この節では、拘束の条件をしまい込むかわりに、未定の数（乗数）をかけて足しておく方法を学びます。その乗数から、拘束の力も求まります。

#recall(src: [第6節、第4節、第4巻第8節、第2巻第7節])[
  - 拘束の力（第6節ステップ5）：張力のような拘束の力は、拘束が許すずらし方での仕事の和が0です（物体が1つなら、動ける向きと垂直）。
  - 第一積分（第4節）：$f(y, y')$ が $x$ を含まないとき、$y' (partial f \/ partial y') - f$ は一定です。$f = y sqrt(1 + y'^2)$ では、解は $y = c cosh ((x - x_0) \/ c)$ でした。
  - 勾配と等高線（第4巻第8節）：$f(x, y)$ の勾配 $nabla f = (partial f \/ partial x, partial f \/ partial y)$ は、$f$ が最も急に増える向きを向き、$f$ の等高線に垂直です。
  - 双曲線関数（第2巻第7節）：$cosh u = (upright(e)^u + upright(e)^(-u)) \/ 2$、$sinh u = (upright(e)^u - upright(e)^(-u)) \/ 2$ で、$cosh u$ を微分すると $sinh u$、$sinh u$ を微分すると $cosh u$ です。
]

#part[条件つきの停留]

#step(1, [条件の線が、等高線に接するところ])[
  条件 $h(x, y) = 0$ を満たす点の中で、関数 $f(x, y)$ が停留する点を探します（この節では、重力加速度の $g$ と区別するため、条件の関数を $h$ と書きます）。

  たとえば、直線 $x + 2 y = 5$ の上で、原点に最も近い点を探す問題は、$f = x^2 + y^2$ を、$h = x + 2 y - 5 = 0$ の上で最小にする問題です。

  条件の線 $h = 0$ に沿って点を動かします。動く向きを $bold(t)$（線の接線の向き）とすると、線の上では $h$ が0のまま変わらないので、$nabla h dot bold(t) = 0$ です。

  $f$ が、この向きに動いても1次で変わらない（停留する）ためには、$nabla f dot bold(t) = 0$ が必要です。平面の中で、$nabla f$ と $nabla h$ がどちらも $bold(t)$ と垂直なら、2つは平行です。

  したがって、$nabla h != bold(0)$ なら、ある数 $lambda$ で
  $ nabla f = lambda nabla h $
  と書けます。図で見ると、条件の線が $f$ の等高線に接する点です（図8.1）。接していなければ、線に沿って進むと、等高線を横切って $f$ が変わります。
]

#zu("8.1", fig81, [$f = x^2 + y^2$ の等高線（灰の円）と、条件の直線 $h = x + 2 y - 5 = 0$（青）。直線が等高線に接する点 $(1, 2)$ では、$nabla f$（赤）と $nabla h$（緑は $-nabla h$）が平行になる。])

#theorem(title: [定理　ラグランジュの未定乗数法])[
  条件 $h(x, y) = 0$ のもとで $f(x, y)$ が停留する点（$nabla h != bold(0)$ とします）では、ある数 $lambda$ について
  $ (partial f) / (partial x) = lambda (partial h) / (partial x), quad (partial f) / (partial y) = lambda (partial h) / (partial y) $
  が成り立ちます。この2本と $h = 0$ の3本から、$x$、$y$、$lambda$ を求めます。変数が3つ以上でも、条件がいくつあっても（条件の勾配が1次独立なら）同じで、条件ごとに1つずつ $lambda$ を使います。
]

#definition(title: [定義　ラグランジュの未定乗数法])[
  定理の方法を、#strong[ラグランジュの未定乗数法]（method of Lagrange multipliers）と呼び、$lambda$ を未定乗数と呼びます。

  $F = f - lambda h$ を作り、$F$ のふつうの停留点の条件（偏微分が0）と $h = 0$ を連立させる、と覚えてもかまいません。
]

#example("read-11",title: [まわりの長さが決まった長方形])[
  まわりの長さが $P$ の長方形の面積を、最も大きくします。縦と横を $x$、$y$ とすると、$f = x y$ を、$h = 2 x + 2 y - P = 0$ のもとで停留させます。

  $nabla f = (y, x)$、$nabla h = (2, 2)$ なので、$y = 2 lambda$、$x = 2 lambda$ です。$x = y$ で、条件から $x = y = P \/ 4$（正方形）、$lambda = P \/ 8$ です。
]

#readeq[
  - #strong[意味]：$lambda$ は、条件をゆるめたときの停留値の変わり方です。長方形の例では、面積の最大値は $(P \/ 4)^2$ で、これを $P$ で微分すると $P \/ 8$ で、$lambda$ と一致します。まわりの長さを少し（$Delta P$）増やすと、面積の最大値はおよそ $lambda Delta P$ 増えます。
  - #strong[符号]：$h$ を $-h$ に書きかえると、$lambda$ の符号も変わります。$lambda$ の符号は、条件の書き方で決まります。
  - #strong[単位]：$lambda$ の単位は、$f$ の単位を $h$ の単位で割ったものです。長方形では $"m"^2"/m" = "m"$ です。
  - #strong[確かめ]：直線と円の例（図8.1）では、$(2 x, 2 y) = lambda (1, 2)$ と $x + 2 y = 5$ から、$lambda = 2$、点 $(1, 2)$、距離 $sqrt(5)$ です。原点から直線までの距離の公式 $5 \/ sqrt(1^2 + 2^2) = sqrt(5)$ と一致します。
]

#part[拘束力を求める]

#step(2, [拘束の条件を、乗数をかけて足す])[
  振り子を、一般化座標 $theta$ ではなく、2つの座標 $(x, y)$ のまま扱います（$y$ は鉛直上向き、支点が原点）。

  ラグランジアンは $L = (1 \/ 2) m (dot(x)^2 + dot(y)^2) - m g y$ で、拘束の条件は $h(x, y) = sqrt(x^2 + y^2) - ell = 0$ です。

  作用を、拘束を満たす動き方の中で停留させます。第2節ステップ6のように、作用は各時刻の位置 $x(t)$、$y(t)$ をたくさんの変数とする関数と見られ、拘束の条件は各時刻に1本ずつあります。

  そこで、ステップ1にならって時刻ごとに1つずつの乗数 $lambda(t)$ を使い、ラグランジアンに $lambda(t) h(x, y)$ を足した
  $ L' = 1 / 2 m (dot(x)^2 + dot(y)^2) - m g y + lambda(t) h(x, y) $
  を、$x$ と $y$ の勝手な動き方の中で停留させます（$lambda h$ を足すか引くかは、$lambda$ の符号の決め方の違いだけです。$L'$ の「′」は微分の印ではありません）。$x$ と $y$ のラグランジュ方程式は
  $ m dot.double(x) = lambda (partial h) / (partial x) = lambda x / ell, quad m dot.double(y) = -m g + lambda (partial h) / (partial y) = -m g + lambda y / ell $
  です（拘束の上では $sqrt(x^2 + y^2) = ell$）。重力のほかに、力 $lambda (x \/ ell, y \/ ell)$ が現れました。$(x \/ ell, y \/ ell)$ は、支点からおもりへ向かう単位ベクトルなので、この力は糸に沿っています。

  $lambda < 0$ なら支点を向き、張力の大きさは $-lambda$ です。
]

#definition(title: [定義　拘束力])[
  拘束の条件 $h = 0$ を保つためにはたらく力を、#strong[拘束力]（constraint force）と呼びます。

  未定乗数を使うと、拘束力は $lambda nabla h$ で、拘束の面（線）に垂直です。
]

#step(3, [張力の大きさを決める])[
  $lambda$ を求めます。$x$ の式に $x$ を、$y$ の式に $y$ をかけて足すと
  $ m (x dot.double(x) + y dot.double(y)) = lambda (x^2 + y^2) / ell - m g y = lambda ell - m g y $
  です。拘束の条件 $x^2 + y^2 = ell^2$ を時刻で微分すると $x dot(x) + y dot(y) = 0$、もう1回微分すると
  $ dot(x)^2 + dot(y)^2 + x dot.double(x) + y dot.double(y) = 0 $
  です。おもりの速さを $v$ とすると、$x dot.double(x) + y dot.double(y) = -v^2$ なので、$-m v^2 = lambda ell - m g y$ です。$y = -ell cos theta$ を入れると
  $ -lambda = (m v^2) / ell + m g cos theta $
  です。張力の大きさは、円運動に必要な中心向きの力 $m v^2 \/ ell$ と、重力の糸の向きの成分 $m g cos theta$ の和です。

  第6節の「手が止まりやすいところ」で、運動方程式から求めた値と同じです。
]

#misread[
  「未定乗数 $lambda$ は、計算のための仮の数で、物理的な意味はない」は誤りです。ステップ2・3のように、$lambda nabla h$ は拘束力そのもので、$lambda$ を求めれば、張力や垂直抗力の大きさがわかります。

  ステップ1の関数の問題でも、$lambda$ は「条件をゆるめたときの停留値の変わり方」という意味をもちます。
]

#part[懸垂線]

#step(4, [長さの決まった鎖の形])[
  線密度 $rho$ の、長さ $ell_upright(c)$ の鎖の両端を、同じ高さの2点 $x = -a$ と $x = a$ につるします。鎖は、重力のポテンシャルエネルギーが停留する形でつり合います（1次で減る形の変え方があれば、そちらへ動くからです）。

  鎖の形を $y(x)$（$y$ は鉛直上向き、$y' = upright(d) y \/ upright(d) x$）とすると、長さ $dif s = sqrt(1 + y'^2) dif x$ の部分の質量は $rho dif s$ なので
  $ U[y] = rho g integral_(-a)^a y sqrt(1 + y'^2) dif x $
  です。ただし、鎖の長さは決まっていて
  $ ell[y] = integral_(-a)^a sqrt(1 + y'^2) dif x = ell_upright(c) $
  という条件があります。この条件は、関数全体についての1本の式なので、未定乗数は1つの定数で足ります。

  乗数を $rho g lambda$ と書いて、$U - rho g lambda (ell - ell_upright(c))$ を停留させると、定数の項は停留条件を変えないので
  $ U - rho g lambda ell = rho g integral_(-a)^a (y - lambda) sqrt(1 + y'^2) dif x $
  を停留させればよいことになります（$lambda$ は長さの単位の定数です）。
]

#step(5, [第一積分で解く])[
  被積分関数 $f = (y - lambda) sqrt(1 + y'^2)$ は $x$ を含みません。$Y = y - lambda$ とおくと、$Y' = y'$ なので、$f = Y sqrt(1 + Y'^2)$ は、第4節の最小回転面の $f$ とまったく同じ形です。

  第4節と同じ計算で、第一積分から $Y = c sqrt(1 + Y'^2)$、その解は $Y = c cosh ((x - x_0) \/ c)$ です。両端が同じ高さなので、左右対称で $x_0 = 0$ です。鎖の形は
  $ y = lambda + c cosh x / c $
  です。$c$ は、鎖の長さの条件
  $ ell_upright(c) = integral_(-a)^a sqrt(1 + sinh^2 x / c) dif x = integral_(-a)^a cosh x / c dif x = 2 c sinh a / c $
  で決まり、$lambda$ は、両端の高さで決まります。この曲線を#strong[懸垂線]と呼びます。
]

#definition(title: [定義　懸垂線])[
  重さが一様で、伸び縮みしないひもや鎖が、両端をつるされて自分の重さで垂れ下がる形 $y = lambda + c cosh ((x - x_0) \/ c)$（両端が同じ高さなら $x_0 = 0$）を、#strong[懸垂線]（catenary）と呼びます。

  $c$ は鎖の長さと両端の間隔で決まる定数で、第4節の2つの輪のあいだの膜の断面と同じ形の曲線です。
]

#zu("8.2", fig82, [$x = plus.minus a$ につるした鎖（点は鎖の輪）がつくる懸垂線（青）と、同じ両端と最下点を通る放物線（橙の破線）。2つはよく似ているが、懸垂線のほうが底が平たく、両端の近くで急になる。])

#example("read-12",title: [鎖のたるみ])[
  $a = 1.0$~m、$c = 1.0$~m の懸垂線を考えます。$sinh 1 approx 1.175$、$cosh 1 approx 1.543$ を使うと、鎖の長さと、両端と最下点の高さの差（たるみ）は
  $ 2 c sinh a / c = (2 sinh 1) "m" approx 2.35 "m", quad c cosh a / c - c = (cosh 1 - 1) "m" approx 0.54 "m" $
  です。両端の間隔 2.0 m より 0.35 m 長い鎖が、0.54 m たるみます。
]

#misread[
  「垂れ下がった鎖の形は放物線」は誤りです（ガリレイは、放物線に近い形だと書きました）。$cosh u approx 1 + u^2 \/ 2$ なので、たるみが小さい（$a$ が $c$ よりずっと小さい）ときは、懸垂線は放物線に近くなります。

  けれども、たるみが大きくなると違いがはっきりします（図8.2）。放物線になるのは、つり橋の道路のように、重さが水平方向に一様にかかるときです。
]

#summary[条件つきの停留は $nabla f = lambda nabla h$ で、乗数から拘束力 $lambda nabla h$ も求まります。\ 長さの決まった鎖は、懸垂線 $y = lambda + c cosh (x \/ c)$ の形に垂れ下がります。]

#exercise("E8-0", [拘束の式を2倍にする],kind:[例題])[
水平な針金に質量 $m$ のビーズを通します。鉛直上向きを $y$、重力加速度を $g$ とします。拘束を $y=0$ と書いて $L$ に $lambda y$ を足す場合と、$2y=0$ と書いて $mu (2y)$ を足す場合で、2つの乗数と針金から受ける力を比べてください。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  条件 $x^2 + y^2 = 1$（半径1の円）のもとで、$f = x + y$ が停留する点を、未定乗数法で求めなさい。最大と最小の値を答え、図で、条件の円が $f$ の等高線（直線）に接していることを確かめなさい。
]

#exercise("s8.2", [8.2])[
  水平から右上がりに角 $alpha$（$0<alpha<pi \/ 2$）をなす、なめらかでまっすぐな針金に、質量 $m$ のビーズが通してあります。針金は原点を通り、拘束の条件は $h(x, y) = y - x tan alpha = 0$ です（$y$ は鉛直上向き）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　未定乗数を使ったラグランジアンを書き、$x$ と $y$ のラグランジュ方程式を書きなさい。],
    [(2)　拘束の条件を2回微分した式と組み合わせて $lambda$ を求め、垂直抗力の大きさが $m g cos alpha$ であること、針金に沿った加速度の大きさが $g sin alpha$ であることを示しなさい。],
  )
]

#exercise("s8.3", [8.3])[
  両端を同じ高さの $x=plus.minus a$（$a=1.0$~m）に留めた鎖で、$c = 0.50$~m の懸垂線 $y = lambda + c cosh (x \/ c)$ を考えます（$sinh 2 approx 3.627$、$cosh 2 approx 3.762$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　鎖の長さと、たるみを求めなさい。],
    [(2)　$cosh u approx 1 + u^2 \/ 2$ を使って、放物線で近似したときのたるみを求め、(1) と比べなさい。],
  )
]

#exercise("s8.4", [8.4])[
  長さ $ell_upright(c)$ のひもの両端を、点 $(-a, 0)$ と $(a, 0)$ に留めます（$2 a < ell_upright(c) < pi a$）。ひもの形を $y(x)$（$y >= 0$）とし、ひもと $x$ 軸のあいだの面積 $A[y] = integral_(-a)^a y dif x$ を、ひもの長さが $ell_upright(c)$ という条件のもとで停留させます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　長さ $ell[y]=integral_(-a)^a sqrt(1+y'^2) dif x$ と乗数 $lambda$ を使い、$A - lambda (ell - ell_upright(c))$ の被積分関数を書きなさい。乗数が1つの定数で足りる理由も答えなさい。],
    [(2)　第一積分から $y - C = lambda \/ sqrt(1 + y'^2)$（$C$ は定数）を導き、正の $lambda$ に対し、円 $x^2 + (y - C)^2 = lambda^2$ の上側の弧（$y>C$）がこれを満たすことを確かめなさい。],
  )
]

#deepdive[
  未定乗数法は、量子力学でも使います。波動関数の大きさ（規格化）を1に保つという条件のもとで、エネルギーの期待値を停留させると、乗数がエネルギーの値になります（第43巻第7節「変分法」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([条件つきの停留を未定乗数法で解き、等高線で意味を説明できる], [ステップ1、図8.1、定理と定義（未定乗数法）、#study-ref("read-11")[解説例「まわりの長さが決まった長方形」]、式を読む、確認問題8.1]),
  ([拘束をラグランジアンに足し、拘束力を求められる], [ステップ2・3、拘束力の定義、よくある誤解（乗数の意味）、確認問題8.2]),
  ([長さの決まった鎖の形を、積分の拘束つきの変分で求められる], [ステップ4・5、懸垂線の定義、図8.2、#study-ref("read-12")[解説例「鎖のたるみ」]、よくある誤解（放物線）、確認問題8.3・8.4]),
)

#nextsec([第9節　回転座標系のラグランジアン])[
  第1節の回る棒のビーズのように、拘束が時刻とともに動く問題も、ラグランジアンで扱えました。次の節では、回る座標系から見た物体の運動を、ラグランジアンで書きます。

  第7巻で、ベクトルの微分を丁寧に計算して導いた遠心力とコリオリ力が、運動エネルギーを回る座標で書くだけで、自然に出てくることを見ます。
]
]
