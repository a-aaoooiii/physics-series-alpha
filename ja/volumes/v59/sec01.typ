#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：よどみ点の流れ v = (−k x, k y)（k = 1）。格子点の速度の矢印（オイラー表示）と、
// 1つの粒子の道すじ x y = 1（ラグランジュ表示）。点は時刻 0.2 ごと（x = 2 e^(−t)、y = 0.5 e^(t)）。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.6
  line((0, 0), (2.45 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 2.45 * s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.45 * s + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.45 * s + 0.08), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // 速度の矢印（長さは速さに比例、0.13 倍）
  for i in range(1, 5) {
    for j in range(1, 5) {
      let x = 0.5 * i
      let y = 0.5 * j
      let vx = -x * 0.13
      let vy = y * 0.13
      if calc.abs(vx) + calc.abs(vy) > 0.01 {
        line((x * s, y * s), ((x + vx) * s, (y + vy) * s), stroke: (paint: c.blue, thickness: 0.7pt), mark: (end: "stealth", fill: c.blue, scale: 0.35))
      }
    }
  }
  // 粒子の道すじ
  line(..range(0, 61).map(k => { let t = k * 1.45 / 60; (2 * calc.exp(-t) * s, 0.5 * calc.exp(t) * s) }), stroke: (paint: c.red, thickness: 1pt))
  for k in range(0, 8) {
    let t = 0.2 * k
    let x = 2 * calc.exp(-t)
    let y = 0.5 * calc.exp(t)
    if y < 2.4 { circle((x * s, y * s), radius: 0.055, fill: c.red, stroke: none) }
  }
  content((2.0 * s + 0.12, 0.5 * s - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.red)[時刻 0 の粒子])
  content((2.3 * s, 0.98 * s), anchor: "west", lab(size: 8pt, fill: c.red)[粒子の道すじ（$x y = 1$）])
  content((2.3 * s, 1.55 * s), anchor: "west", lab(size: 8pt, fill: c.blue)[速度の場])
})

// 図1.2：縮まない流れの流管。断面積 A1 から A2 へ細くなり、速さは v1 から v2 へ大きくなる。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let up(x) = 1.0 + 0.55 * (1 - calc.tanh((x - 3.0) / 0.9))
  let lo(x) = -up(x)
  let xs = range(0, 61).map(k => 0.1 * k)
  line(..xs.map(x => (x, up(x) * 0.7)), stroke: (paint: c.ink, thickness: 0.9pt))
  line(..xs.map(x => (x, lo(x) * 0.7)), stroke: (paint: c.ink, thickness: 0.9pt))
  // 断面
  line((0.9, lo(0.9) * 0.7), (0.9, up(0.9) * 0.7), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  line((5.1, lo(5.1) * 0.7), (5.1, up(5.1) * 0.7), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  content((0.9, up(0.9) * 0.7 + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$A_1$])
  content((5.1, up(5.1) * 0.7 + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$A_2$])
  // 速さの矢印
  line((0.65, 0), (1.15, 0), stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((1.0, -0.18), anchor: "north-west", lab(size: 8pt, fill: c.red)[$v_1$])
  line((3.8, 0), (5.95, 0), stroke: (paint: c.red, thickness: 1.1pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((5.2, -0.18), anchor: "north-west", lab(size: 8pt, fill: c.red)[$v_2$])
  content((3.0, -1.72), anchor: "north", lab(size: 8pt, fill: c.ink)[$rho A_1 v_1 = rho A_2 v_2$（同じ時間に同じ質量が通る）])
})

#opener(no: 1, title: [連続体の記述と質量保存], subtitle: [流れを、場所ごとの速度の場として見る])

#goals(time: [70〜90分],
  [流体を連続体とみなせる条件を説明し、場所ごとの速度の場で流れを書く#strong[オイラー表示]を、粒子を追う見方とくらべて説明できる],
  [流体の粒子とともに見た変化の割合（#strong[物質微分]）を多変数の連鎖律から導き、定常な流れの中の粒子の加速度を計算できる],
  [#strong[流体の連続の式]を導き、縮まない流れでは$nabla dot bold(v) = 0$となることを使って、流れの速さと断面積の関係を求められる],
)

#prereq[#box[第4巻第7節]（多変数の連鎖律）、#box[第15巻第1・3・4・9節]（ベクトル場、発散、ガウスの定理、連続の式）、#box[第36巻第8節]（平均自由行程）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

水や空気は、数えきれない分子でできています。けれども、川の流れや翼のまわりの空気を調べるのに、分子を1~つずつ追う必要はありません。

場所ごとに、まわりの分子をならした速度・密度・圧力を決めれば、流れはそれらの「場」で書けます。

この巻では、流体と弾性体を、#box[第15・16巻]のベクトル解析で扱える場として書きます。この節では、その出発点として、流れの書き方と、質量が保存することを表す式を学びます。

#recall(src: [#box[第4巻第7節]、#box[第15巻第1・3・4・9節]、#box[第36巻第8節]])[
  - 多変数の連鎖律（#box[第4巻第7節]）：$f(x, y, z, t)$の4~つの変数に$x(t)$、$y(t)$、$z(t)$、$t$を入れると、4~つめの変数の変わる速さは$dif t slash upright(d) t = 1$なので、次の式になります。
    $ upright(d) / (upright(d) t) f = (partial f) / (partial t) + (partial f) / (partial x) (dif x) / (dif t) + (partial f) / (partial y) (dif y) / (dif t) + (partial f) / (partial z) (dif z) / (dif t) $
  - ベクトル場と発散（#box[第15巻第1・3節]）：空間の各点にベクトルを決めたものがベクトル場です。発散は$op("div") bold(A) = nabla dot bold(A) = partial A_x slash partial x + partial A_y slash partial y + partial A_z slash partial z$で、その点から湧き出す割合を表します。
  - 連続の式とガウスの定理（#box[第15巻第4・9節]）：保存する量の密度を$rho$、流れの密度を$bold(j)$とすると$partial rho slash partial t + nabla dot bold(j) = 0$です。固定した領域$V$の中の量の変化を、表面$S$から出ていく流束で表し、ガウスの定理$integral.surf_S bold(A) dot hat(bold(n)) dif S = integral_V nabla dot bold(A) dif V$（$hat(bold(n))$は外向きの単位法線）を使って導きました。
  - 平均自由行程（#box[第36巻第8節]）：300~K、1気圧の空気では、分子は平均$ell approx 6.7 times 10^(-8)$~m進むごとにぶつかり、数の密度は$n approx 2.45 times 10^25 space "m"^(-3)$です。
]

#part[流れの書き方]

#step(1, [連続体とみなす])[
  1気圧の空気で、1辺1~μmの立方体を考えます。その中の分子の数は
  $ 2.45 times 10^25 space "m"^(-3) med times 10^(-18) space "m"^3 med approx 2.5 times 10^7 $
  で、立方体の1辺は平均自由行程の約15~倍です。分子の数が多く、この中で何度もぶつかり合うので、立方体の中の平均の速度や密度は、ゆらぎの小さい、はっきりした値になります。

  一方、ふつうの流れが変わる長さ（管の太さや翼の大きさ）は、1~μmよりずっと大きいので、この立方体は流れから見れば「点」です。

  このように、分子の間隔や平均自由行程よりは十分大きく、流れの変わる長さよりは十分小さい体積で平均した量を、位置$bold(r)$と時刻$t$の関数とみなします。

  こうして扱う物質を連続体（continuum）と呼び、その小さな部分を流体の粒子（流体の要素）と呼びます。
]

#step(2, [2~つの見方])[
  流れを書くには2~つの見方があります。1~つは、流体の粒子に名前（時刻0の位置$bold(r)_0$）をつけて、その位置$bold(r)(bold(r)_0, t)$を追う見方で、ラグランジュ表示（Lagrangian description）と呼びます。質点の力学と同じ見方です。

  もう1~つは、空間に固定した点$bold(r)$で、時刻$t$にそこを通る粒子の速度を測り、速度の場$bold(v)(bold(r), t)$を書く見方です。

  川の橋の上から、足もとを流れる水の速さを測るのに当たります。流体力学では、ふつうこちらを使います（図1.1）。
]

#definition(title: [定義　オイラー表示])[
  流体の速度・密度・圧力などを、空間に固定した位置$bold(r)$と時刻$t$の関数（場）$bold(v)(bold(r), t)$、$rho(bold(r), t)$、$p(bold(r), t)$として書く見方を、#strong[オイラー表示]（Eulerian description）と呼びます。

  $bold(v)(bold(r), t)$は、時刻$t$に点$bold(r)$にいる流体の粒子の速度です。
]

#zu("1.1", fig11, [よどみ点の流れ$bold(v) = (-k x, k y)$（原点は流れが止まる点で、よどみ点と呼ぶ）。青の矢印は各点の速度（オイラー表示）。赤は1~つの粒子の道すじ（ラグランジュ表示）で、点は同じ時間ごとの位置。流れは時間によらないが、粒子は原点に近づくと遅く、遠ざかると速くなる。])

#part[物質微分]

#step(3, [粒子とともに見た変化])[
  ある量$f(bold(r), t)$（温度や速度の成分など）が、1~つの流体の粒子にとってどう変わるかを考えます。粒子の位置を$bold(r)(t)$とすると、その速度は$dif bold(r) slash upright(d) t = bold(v)(bold(r)(t), t)$です。多変数の連鎖律から
  $ upright(d) / (upright(d) t) f(bold(r)(t), t) = (partial f) / (partial t) + v_x (partial f) / (partial x) + v_y (partial f) / (partial y) + v_z (partial f) / (partial z) = (partial f) / (partial t) + (bold(v) dot nabla) f $
  です。1~つめの項は、その場所での時間による変化、2~つめの項は、粒子が$f$のちがう場所へ動くことによる変化です。
]

#definition(title: [定義　物質微分])[
  流体の粒子とともに動きながら見た、量$f$の変化の割合
  $ (upright(D) f) / (upright(D) t) = (partial f) / (partial t) + (bold(v) dot nabla) f $
  を、#strong[物質微分]（material derivative）と呼びます。$(bold(v) dot nabla) = v_x partial slash partial x + v_y partial slash partial y + v_z partial slash partial z$です。
]

#step(4, [流体の粒子の加速度])[
  粒子の加速度は、速度の物質微分です。速度の各成分に定義を当てはめると
  $ bold(a) = (upright(D) bold(v)) / (upright(D) t) = (partial bold(v)) / (partial t) + (bold(v) dot nabla) bold(v) $
  です。流れが時間によらない（定常な）とき、1~つめの項は0ですが、2~つめの項は0とはかぎりません。図1.1のよどみ点の流れ$bold(v) = (-k x, k y, 0)$では
  $ a_x = v_x (partial v_x) / (partial x) + v_y (partial v_x) / (partial y) = (-k x)(-k) = k^2 x, quad a_y = (k y)(k) = k^2 y $
  で、加速度は外向きで、原点から遠いほど大きくなります。速度が$bold(v)$の2#sym.wj;次の形で入る$(bold(v) dot nabla) bold(v)$が、流体力学の式を難しくする（非線形にする）項です。
]

#example("read-1",split:false,title: [細くなる管の中の加速度])[
  水が、管の軸の向き（$x$）に、時間によらない速さ$v(x) = v_0 (1 + x slash L)$で流れています（$v_0 = 2.0$~#box[m/s]、$L = 0.50$~m）。$x = 0.25$~mでは$v = 3.0$~#box[m/s]、$dif v slash upright(d) x = v_0 slash L = 4.0 space "s"^(-1)$なので、粒子の加速度は
  $ a = v (dif v) / (dif x) = 3.0 times 4.0 "m/s²" med = 12 "m/s²" $
  です。どの点でも速さは変わらないのに、そこを通る粒子は、重力の加速度より大きな加速度で速くなっています。
]

#part[質量の保存]

#step(5, [流体の連続の式])[
  流体の質量は保存します。質量の密度は$rho$、質量の流れの密度は、単位時間に単位面積を通る質量なので$rho bold(v)$です。

  #box[第15巻]の連続の式で$bold(j) = rho bold(v)$とおくと
  $ (partial rho) / (partial t) + nabla dot (rho bold(v)) = 0 $
  です。#h(1.2pt)$nabla dot (rho bold(v)) = bold(v) dot nabla rho + rho nabla dot bold(v)$（積の微分を成分ごとに）を使うと、物質微分で
  $ (upright(D) rho) / (upright(D) t) + rho nabla dot bold(v) = 0 $
  とも書けます。

  流体の粒子の体積を$V$とすると、質量$rho V$は変わらないので
  $ (upright(D) rho) / (upright(D) t) V + rho (upright(D) V) / (upright(D) t) = 0 $
  です。上の式とくらべると
  $ 1 / V (upright(D) V) / (upright(D) t) = nabla dot bold(v) $
  で、速度の場の発散は、流体の粒子の体積がふくらむ割合を表します。
]

#definition(title: [定義　流体の連続の式])[
  流体の質量の保存を表す式
  $ (partial rho) / (partial t) + nabla dot (rho bold(v)) = 0 $
  を、#strong[流体の連続の式]（continuity equation of fluid）と呼びます。

  流体の粒子の密度が変わらない（$upright(D) rho slash upright(D) t = 0$）縮まない流れでは、#h(1.2pt)$nabla dot bold(v) = 0$です。
]

#readeq[
  - #strong[意味]：ある点から流れが湧き出している（#h(1.2pt)$nabla dot (rho bold(v)) > 0$）と、その点の密度は減ります。
  - #strong[単位]：密度$rho$の単位は#box[kg/m³]、質量の流束$rho bold(v)$の単位は#box[kg/(m²·s)]です。連続の式の各項は#box[kg/(m³·s)]で表せます。
  - #strong[確かめ]：太さの変わる管の中の定常な流れでは、断面を通る質量の流量$rho A v$が、どの断面でも同じになります（図1.2）。縮まない流れなら$A v$が一定で、細いところほど速く流れます。
]

#zu("1.2", fig12, [縮まない流れの管。同じ時間に、太いところと細いところを同じ質量が通るので、細いところほど速く流れる。])

#stuck[
  #qa(
    [時間によらない定常な流れなのに、粒子に加速度があるのはなぜですか。],
    [定常なのは、決まった場所での速度です。粒子は、速度のちがう場所へ次々に動いていくので、粒子の速度は変わります。その分が$(bold(v) dot nabla) bold(v)$です。],
  )
  #qa(
    [$nabla dot bold(v) = 0$なら、密度はどこでも同じですか。],
    [そうとはかぎりません。$upright(D) rho slash upright(D) t = 0$は、1~つの粒子の密度が変わらないという意味です。海の水のように、塩分のちがいで密度のちがう粒子が混ざらずに流れていれば、場所によって密度はちがってもかまいません。],
  )
]

#misread[
  「オイラー表示の$bold(v)(bold(r), t)$は、ある決まった粒子の速度」は誤りです。$bold(v)(bold(r), t)$は、時刻$t$に点$bold(r)$を通っている粒子の速度で、少しあとの同じ点には、別の粒子がいます。1~つの粒子の速度の変わり方は、物質微分で見ます。
]

#summary[流れは場所ごとの場で書き、粒子とともに見た変化は$upright(D) slash upright(D) t = partial_t + (bold(v) dot nabla)$です。\ 質量の保存は$partial_t rho + nabla dot (rho bold(v)) = 0$で、縮まない流れでは$nabla dot bold(v) = 0$です。]

#part[確認問題]

#exercise("s1.1", [1.1])[
  よどみ点の流れ$bold(v) = (-k x, k y, 0)$（$k = 2.0 space "s"^(-1)$）を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$nabla dot bold(v) = 0$を確かめなさい。また、時刻0に点$(x_0, y_0)$にいた粒子の位置を求め、粒子が$x y = x_0 y_0$の曲線の上を動くことを示しなさい。],
    [(2)　点$(1.0 "m", 0.50 "m")$にいる粒子の加速度を、物質微分から求めなさい。また、（1）の位置を時間で2~回微分して、同じになることを確かめなさい。],
    [(3)　温度の分布が$T = T_0 + beta y$（$beta = 3.0$~K/m）で時間によらないとき、点$(1.0 "m", 0.50 "m")$にいる粒子の温度が変わる割合を求めなさい。],
  )
]

#exercise("s1.2", [1.2])[
  流体の連続の式を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　空間に固定した領域$V$の中の質量の変化を、表面から出ていく質量の流れで表し、ガウスの定理を使って、流体の連続の式を導きなさい。],
    [(2)　$nabla dot (rho bold(v)) = bold(v) dot nabla rho + rho nabla dot bold(v)$を、$x$#sym.wj;成分の項を書いて確かめなさい。],
    [(3)　気体を、$bold(v) = -bold(r) slash tau$（$tau = 10$~s）のように一様に押し縮めます。#h(1.2pt)$nabla dot bold(v)$と、流体の粒子の密度がふえる割合$(1 slash rho)(upright(D) rho slash upright(D) t)$を求めなさい。],
  )
]

#exercise("s1.3", [1.3])[
  蛇口から真下に出る水の流れを調べます（$g = 9.81 "m/s²"$。水は縮まないとします）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　半径5.0~mmの口から、速さ1.0~#box[m/s]で水が出ています。1~秒あたりに出る水の体積を求めなさい。],
    [(2)　水の粒子は自由落下するとして、口から10~cm下での水の速さと、水の流れの半径を求めなさい。],
    [(3)　水の流れが下ほど細くなる理由を、流体の連続の式を使って説明しなさい。],
    [(4)　水の分子の間隔は約0.3~nmです。1辺1~μmの立方体の中の分子の数を見積もり、この水の流れを連続体として扱ってよい理由を説明しなさい。],
  )
]

#deepdive[
  連続体とみなせるかどうかは、平均自由行程$ell$と流れの長さ$L$の比（クヌーセン数、Knudsen number）$ell slash L$で決まります。

  地上の空気では、流れの長さが1~mならこの比は$10^(-7)$ほどです。一方、高度100~kmでの平均自由行程は約10~cmです。人工衛星や大気に入る宇宙船のまわりでは、機体の大きさによっては分子の運動を個別に扱う必要があります。こうした流れを扱う気体分子運動論のボルツマン方程式は、このシリーズの範囲を超えます。

  逆に、連続体の式は、分子の性質を密度・圧力・粘性率などの少数の量にまとめて、分子の数によらない形で流れを予言できるところに強みがあります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([流体を連続体とみなせる条件を説明し、オイラー表示を粒子を追う見方とくらべて説明できる], [ステップ1・2、定義（オイラー表示）、図1.1、よくある誤解、確認問題1.1（1）（2）・1.3（4）]),
  ([物質微分を導き、定常な流れの中の粒子の加速度を計算できる], [ステップ3・4、定義（物質微分）、#study-ref("read-1")[解説例「細くなる管の中の加速度」]、手が止まりやすいところ（1~つめ）、確認問題1.1]),
  ([流体の連続の式を導き、縮まない流れで速さと断面積の関係を求められる], [ステップ5、定義（流体の連続の式）、式を読む、図1.2、確認問題1.2・1.3]),
)

#nextsec([第2節　応力テンソル])[
  流れを変えるのは力です。流体や弾性体の中の、面を通してはたらく力を、面の向きと力の向きをもつ「応力テンソル」で表します。
]
]
