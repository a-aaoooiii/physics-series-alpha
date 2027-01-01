#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図10.1：A から B への2つの道 C1・C2。C1 で行き、C2 を逆向きにたどって戻ると、閉じた道になる
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let A = (0, 0)
  let B = (4.4, 0.4)
  let c1(t) = (4.4 * t, 0.4 * t + 1.3 * calc.sin(180deg * t))
  let c2(t) = (4.4 * t, 0.4 * t - 0.9 * calc.sin(180deg * t) + 0.25 * calc.sin(360deg * t))
  line(..range(0, 61).map(i => c1(i / 60)), stroke: (paint: c.blue, thickness: 1.3pt))
  line(..range(0, 61).map(i => c2(i / 60)), stroke: (paint: c.orange, thickness: 1.3pt))
  line(c1(0.47), c1(0.53), stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  line(c2(0.47), c2(0.53), stroke: (paint: c.orange, thickness: 1.3pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  circle(A, radius: 0.06, fill: c.ink, stroke: none)
  circle(B, radius: 0.06, fill: c.ink, stroke: none)
  content((A.at(0) - 0.1, A.at(1)), anchor: "east", lab(size: 8.5pt)[A])
  content((B.at(0) + 0.1, B.at(1)), anchor: "west", lab(size: 8.5pt)[B])
  content((c1(0.5).at(0), c1(0.5).at(1) + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$C_1$])
  content((c2(0.5).at(0), c2(0.5).at(1) - 0.12), anchor: "north", lab(size: 8.5pt, fill: c.orange)[$C_2$])
})

// 図10.2：U = (x² + 2y²)/2 の、U が一定の線（楕円）と、力 F = −∇U（U が下がる向きで、線に垂直）
#let fig102 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.0
  line((-2.6 * s, 0), (2.8 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.9 * s), (0, 2.0 * s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.8 * s, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 2.0 * s), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  for uv in (0.5, 1.5, 2.5) {
    let a = calc.sqrt(2 * uv)
    let b = calc.sqrt(uv)
    line(..range(0, 73).map(i => { let th = 360deg * i / 72; (a * calc.cos(th) * s, b * calc.sin(th) * s) }), stroke: (paint: c.blue, thickness: 0.7pt))
  }
  let k = 0.32
  for (px, py) in ((1.73, 0), (1.22, 0.866), (0, 1.22), (-1.22, 0.866), (-1.73, 0), (-1.22, -0.866), (0, -1.22), (1.22, -0.866)) {
    let P = (px * s, py * s)
    line(P, ((px - k * px) * s, (py - k * 2 * py) * s), stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
    circle(P, radius: 0.04, fill: c.ink, stroke: none)
  }
})

#opener(no: 10, title: [保存力とポテンシャル], subtitle: [仕事が道によらない力と、ポテンシャルエネルギーの勾配])

#goals(time: [70〜90分],
  [仕事が道によらない力（#strong[保存力]）を定義し、どんな閉じた道でも1周の仕事が0になることと同じだと説明できる],
  [保存力から、線積分で#strong[ポテンシャル]エネルギー $U$ を作り、$bold(F) = -nabla U$ を導ける],
  [偏微分の順序交換から出る条件で、力が保存力でないことを判定し、保存力ならポテンシャルエネルギーを求められる],
)

#prereq[第9節（線積分、向きと符号、道をつないだ線積分）、第8節（勾配、$upright(d) U \/ upright(d) t = nabla U dot bold(v)$）、第6節（偏微分の順序交換）、第1巻第5節（微積分の基本定理）、第1巻第10節（ポテンシャルエネルギー）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

直線の上では、位置だけで決まる力 $F(x)$ から、次の式でポテンシャルエネルギーを作り、力をその微分で表しました（第1巻第10節）。
$ U(x) = -integral_(x_0)^x F(s) dif s, quad F = -(dif U) / (dif x) $
直線の上では、基準の点 $x_0$ から $x$ へ行く途中で行ったり来たりしても、戻る分の積分が行く分を打ち消すので（第1巻第9節）、この積分は1つの値に決まります。

空間では、2点を結ぶ道がいくらでもあります。第9節で見たように、重力のする仕事は道によりませんが、回る力 $(-y, x, 0)$ のする仕事は道によって変わりました。

仕事が道によって変わる力では、「基準の点から動かすときの仕事」でポテンシャルエネルギーを決めようとしても、値が1つに決まりません。

この節では、仕事が道によらない力を取り出し、その力が、ポテンシャルエネルギーの勾配で書けることを示します。

#recall(src: [第1巻第5・10節、第6・8・9節])[
  - ポテンシャルエネルギー（第1巻第10節）：上の式で作った $U$ を使うと、$x_1$ から $x_2$ までに力がする仕事は $U(x_1) - U(x_2)$ でした。
  - 微積分の基本定理（第1巻第5節）：$integral_a^b g'(t) dif t = g(b) - g(a)$。また、$f$ がなめらかに変わるなら、$integral_x^(x + h) f(u) dif u$ を $h$ で割って $h -> 0$ とすると $f(x)$ です。
  - 線積分（第9節）：$integral_C bold(F) dot dif bold(r) = integral_a^b bold(F)(bold(r)(t)) dot bold(r)'(t) dif t$ です。逆向きにたどると符号が変わり、道をつなぐと線積分は足し算になります。
  - 勾配（第8節）：$nabla U$ は $U$ の3つの偏微分を並べたベクトルです。点が $bold(r)(t)$ と動くとき、$U(bold(r)(t))$ の変わる速さは $nabla U dot bold(r)'(t)$ です。
  - 偏微分の順序交換（第6節）：$U$ の2回の偏微分がなめらかなら、偏微分の順番を入れかえても同じです。
]

#part[保存力]

#step(1, [道によらないことと、1周の仕事が0であること])[
  位置だけで決まる力 $bold(F)(bold(r))$ について、点 A から点 B への2つの道 $C_1$、$C_2$ を考えます（図10.1）。

  $C_1$ で A から B へ行き、$C_2$ を逆向きにたどって B から A へ戻ると、閉じた道になります。この閉じた道での仕事は、第9節の性質から
  $ integral.cont bold(F) dot dif bold(r) = integral_(C_1) bold(F) dot dif bold(r) - integral_(C_2) bold(F) dot dif bold(r) $
  です。どんな閉じた道も、途中の2点を A、B とすれば、このように A から B への2つの道で作れます。

  したがって、どんな2つの道でも仕事が等しいことと、どんな閉じた道でも1周の仕事が0であることは、同じことです。
]

#zu("10.1", fig101, [点 A から B への2つの道 $C_1$（青）と $C_2$（橙）。$C_1$ で行き、$C_2$ を逆向きにたどって戻ると閉じた道になり、1周の仕事は2つの仕事の差になる。])

#definition(title: [定義　保存力])[
  位置だけで決まる力 $bold(F)(bold(r))$ で、どの2点 A、B についても、A から B へ動くあいだにする仕事 $integral_C bold(F) dot dif bold(r)$ が道 $C$ によらないものを、#strong[保存力]（conservative force）と呼びます。

  ステップ1から、どんな閉じた道でも $integral.cont bold(F) dot dif bold(r) = 0$ となる力、と言っても同じです。
]

一様な重力は保存力です（第9節の#study-ref("read-21")[解説例「重力がする仕事は、高さの差だけで決まる」]）。回る力 $(-y, x, 0)$ は、第9節の#study-ref("read-20")[解説例「回る力がする仕事は、道で変わる」]で2つの道の仕事が違ったので、保存力ではありません。

摩擦力は、そもそも位置だけでは決まらない（動く向きで変わる）力です。

#part[ポテンシャルエネルギー]

#step(2, [線積分でポテンシャルエネルギーを作る])[
  $bold(F)$ を保存力とし、基準の点 $bold(r)_0$ を決めます。点 $bold(r)$ での値を
  $ U(bold(r)) = -integral_(bold(r)_0)^(bold(r)) bold(F) dot dif bold(r)' $
  と決めます。右辺は $bold(r)_0$ から $bold(r)$ へ行く線積分で、上端の $bold(r)$ と区別するため積分の途中の点を $bold(r)'$ と書きました。なお、この「′」は $bold(r)'(t)$ のような微分の印ではありません。

  保存力なので、どの道でとっても同じ値です。そのため、$U$ は位置だけで決まる1つの関数になります。

  点 A、B での $U$ の値を $U(upright(A))$、$U(upright(B))$ と書きます。A から B へ動くあいだの仕事は、A から基準の点 $bold(r)_0$ を通って B へ行く道で計算すると
  $ integral_upright(A)^upright(B) bold(F) dot dif bold(r) = integral_upright(A)^(bold(r)_0) bold(F) dot dif bold(r) + integral_(bold(r)_0)^upright(B) bold(F) dot dif bold(r) = U(upright(A)) - U(upright(B)) $
  です。1つ目の積分は、基準の点から A への線積分を逆向きにしたものなので、符号が変わって $U(upright(A))$ です。

  2つ目は、定義の式のとおり $-U(upright(B))$ です。
]

#definition(title: [定義　ポテンシャル（3次元）])[
  保存力 $bold(F)$ に対して、基準の点 $bold(r)_0$ から測った
  $ U(bold(r)) = -integral_(bold(r)_0)^(bold(r)) bold(F) dot dif bold(r)' $
  を、$bold(F)$ の（3次元の）#strong[ポテンシャル]エネルギー（potential energy）、または短くポテンシャルと呼びます。

  基準の点を取りかえると、$U$ は全体に同じ定数だけ変わります。
]

#step(3, [ポテンシャルエネルギーを偏微分すると、力に戻る])[
  点 $bold(r) = (x, y, z)$ から、$x$ の向きに $h$ だけ離れた点 $(x + h, y, z)$ を考えます。基準の点から $bold(r)$ を経て $x$ 軸に平行にまっすぐ $(x + h, y, z)$ へ進む道をとると、基準の点から $bold(r)$ までの積分は引き算で打ち消し合い
  $ U(x + h, y, z) - U(x, y, z) = -integral_x^(x + h) F_x (u, y, z) dif u $
  となります。まっすぐ進む区間では $dif bold(r) = (dif u, 0, 0)$ なので、内積には $F_x dif u$ だけが残ります。両辺を $h$ で割って $h -> 0$ とすると、基本定理から $partial U \/ partial x = -F_x$ です。

  $y$、$z$ についても同じなので、$bold(F) = -nabla U$ です。

  逆に、なめらかな関数 $U$ を使って $bold(F) = -nabla U$ と書ける力を考えます。どんな道 $bold(r)(t)$（$a <= t <= b$）でも、第8節の連鎖律と基本定理から
  $ integral_C bold(F) dot dif bold(r) = -integral_a^b nabla U dot bold(r)'(t) dif t = -integral_a^b upright(d) / (upright(d) t) U(bold(r)(t)) dif t = U(bold(r)(a)) - U(bold(r)(b)) $
  で、仕事は始点と終点だけで決まります。
]

#theorem(title: [保存力とポテンシャルエネルギー])[
  保存力 $bold(F)$ には、$bold(F) = -nabla U$ となるポテンシャルエネルギー $U$ があります。逆に、$bold(F) = -nabla U$ と書ける力は保存力で、A から B へ動くあいだにする仕事は $U(upright(A)) - U(upright(B))$ です。
]

#readeq[
  - #strong[意味]：力は、ポテンシャルエネルギーがいちばん急に下がる向き（$-nabla U$ の向き）を向き、その大きさは、その向きの下がり方の割合です。
  - #strong[符号]：マイナスがあるので、力は $U$ が小さくなる向きを向きます。物体が力の向きに動けば、仕事は正で、$U$ は減ります。
  - #strong[単位]：$U$（J）を長さ（m）で微分するので、J/m = N で、力の単位になります。
  - #strong[確かめ]：$U$ が $x$ だけの関数なら $bold(F) = (-upright(d) U \/ upright(d) x, 0, 0)$ で、第1巻の $F = -upright(d) U \/ upright(d) x$ に戻ります。$U$ が一定の値をとる面に、力は垂直です（第8節）。
]

図10.2は、平面の上の $U = (x^2 + 2 y^2) \/ 2$ の例です。力 $bold(F) = -nabla U = (-x, -2 y)$ は、$U$ が一定の線（楕円）に垂直で、$U$ が下がる内側を向いています。

#zu("10.2", fig102, [$U = (x^2 + 2 y^2) \/ 2$ の、$U$ が一定の線（青。内側から $U = 0.5$、1.5、2.5）と、$U = 1.5$ の線の上の点での力 $bold(F) = -nabla U = (-x, -2 y)$（赤）。力は $U$ が下がる向きを向き、一定の線に垂直。])

#example("read-22",title: [重力、ばね、逆2乗の力のポテンシャルエネルギー])[
  (1) 一様な重力 $bold(F) = (0, 0, -m g)$ を考えます（$z$ は鉛直上向き）。$U = m g z$ とすると、$-nabla U = (0, 0, -m g)$ で、たしかに $bold(F) = -nabla U$ です。高校で学んだ重力によるエネルギーの式です。

  (2) 原点からのずれに比例して原点に引き戻す力 $bold(F) = -k bold(r)$（$k > 0$）は、$U = (1 \/ 2) k r^2$ とすると、第8節の確認問題8.3(1) から $-nabla U = -(1 \/ 2) k times 2 bold(r) = -k bold(r)$ です。第1巻第10節のばねのポテンシャルエネルギー $(1 \/ 2) k x^2$ を、3次元に広げたものです。

  (3) $k > 0$ とし、原点に向かう力 $bold(F) = -k bold(r) \/ r^3$ を考えます。力の大きさ $k \/ r^2$ は距離の2乗に反比例します。$r -> infinity$ で $U$ が0に近づくように $U = -k \/ r$ とおくと、確認問題8.3(2) から $-nabla U = k nabla (1 \/ r) = -k bold(r) \/ r^3$ です。万有引力定数を $G$、2つの物体の質量を $M$、$m$ とすると、$k = G M m$ の場合が万有引力です。そのポテンシャルエネルギー $-G M m \/ r$ は、高校の物理でいう万有引力によるポテンシャルエネルギーです。
]

#part[保存力かどうかを見分ける]

#step(4, [偏微分の順序交換から出る条件])[
  保存力 $bold(F)$ は、定理「保存力とポテンシャルエネルギー」から $bold(F) = -nabla U$ と書けます。$U$ の2回の偏微分は、$bold(F)$ の成分の偏微分にマイナスをつけたものです。

  そこで、$bold(F)$ の成分の偏微分がなめらかなら、偏微分の順序交換（第6節）から
  $ (partial F_x) / (partial y) = -(partial^2 U) / (partial y partial x) = -(partial^2 U) / (partial x partial y) = (partial F_y) / (partial x) $
  です。同じように、$partial F_y \/ partial z = partial F_z \/ partial y$、$partial F_z \/ partial x = partial F_x \/ partial z$ です。
]

#theorem(title: [保存力であるための必要条件])[
  力 $bold(F)$ の成分の偏微分がどれもなめらかなとき、$bold(F)$ が保存力なら
  $ (partial F_x) / (partial y) = (partial F_y) / (partial x), quad (partial F_y) / (partial z) = (partial F_z) / (partial y), quad (partial F_z) / (partial x) = (partial F_x) / (partial z) $
  が成り立ちます。したがって、1つでも成り立たなければ、その力は保存力ではありません。
]

回る力 $(-y, x, 0)$ では、$partial F_x \/ partial y = -1$、$partial F_y \/ partial x = 1$ で、等しくありません。偏微分を計算するだけで、第9節で見たとおり保存力でないことがわかります。

#example("read-23",title: [ポテンシャルエネルギーを見つける])[
  第9節の確認問題9.2の力 $bold(F) = (2 x y, x^2, 0)$ では、$partial F_x \/ partial y = 2 x = partial F_y \/ partial x$ で、ほかの2つの条件も $0 = 0$ で成り立ちます。そこで、$-partial U \/ partial x = 2 x y$ を満たす $U$ を探します。$y$、$z$ を止めて $x$ で積分すると
  $ U = -x^2 y + g(y, z) $
  です。ここで $g(y, z)$ は $y$ と $z$ だけで決まる関数で、$x$ で偏微分すると0になるので、$x$ での積分では決まらずに残る部分です。

  次に、$-partial U \/ partial y = x^2 - partial g \/ partial y$ が $F_y = x^2$ に等しいので、$partial g \/ partial y = 0$ です。同じように $-partial U \/ partial z = -partial g \/ partial z = F_z = 0$ なので、$g$ は定数です。原点を基準（$U = 0$）にすると、$U = -x^2 y$ です。

  $-nabla U = (2 x y, x^2, 0) = bold(F)$ なので、この力は保存力です（定理「保存力とポテンシャルエネルギー」）。原点から $(1, 1, 0)$ への仕事は $U(0, 0, 0) - U(1, 1, 0) = 0 - (-1) = 1$ で、確認問題9.2で2つの道について求めた値と一致します。
]

#misread[
  「位置だけで決まる力なら、いつでもポテンシャルエネルギーが作れる」は、空間では誤りです。直線の上ではいつでも作れましたが（第1巻第10節）、空間では、回る力 $(-y, x, 0)$ のように、位置だけで決まっても仕事が道によって変わる力があります。

  そのような力では、$U$ の値が1つに決まりません。まず、ステップ4の条件を満たすか確かめます。
]

#stuck[
  #qa(
    [$bold(F) = -nabla U$ のマイナスは、なぜつくのですか。],
    [ポテンシャルエネルギーを「基準の点から動かすときに、力がする仕事にマイナスをつけたもの」と決めたからです。力の向きに動くと、力は正の仕事をして、その分だけ $U$ が減ります。そのため、力は $U$ が増える向き $nabla U$ と反対の向きを向きます。坂の上のボールが、高さ（重力によるポテンシャルエネルギー）の下がる向きに転がるのと同じです。],
  )
]

#summary[保存力（仕事が道によらない力）は $bold(F) = -nabla U$ と書け、仕事は $U(upright(A)) - U(upright(B))$ です。\ 保存力なら $partial F_x \/ partial y = partial F_y \/ partial x$ などが成り立ちます。]

#exercise("E10-0", [定数を選び直す],kind:[例題])[
平面で $U(x,y)=a x y+C$ とします。$a>0$ と $C$ は定数です。力を求め、原点から $(b,b)$ までにその力がする仕事を計算してください。$C$ だけ変えるとどうなりますか。
]

#part[確認問題]

#exercise("s10.1", [10.1])[
  次の力が、保存力であるための必要条件（3つの等式）を満たすかどうかを調べなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(F) = (y z, x z, x y)$],
    [(2)　$bold(F) = (x, x, 0)$],
    [(3)　$bold(F) = (2 x y + z, x^2, x)$],
  )
]

#exercise("s10.2", [10.2])[
  確認問題10.1の (1) と (3) の力について、原点を基準（$U = 0$）にしたポテンシャルエネルギー $U$ を求めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　力 $(y z, x z, x y)$ の $U$ を、原点から点 $(x, y, z)$ への線分 $bold(r)(t) = (t x, t y, t z)$（$0 <= t <= 1$）に沿った線積分（ステップ2）で求めなさい。],
    [(2)　力 $(2 x y + z, x^2, x)$ の $U$ を、各成分を順に積分して求めなさい。],
    [(3)　(1)(2) の $U$ について、$-nabla U$ がもとの力になることを確かめなさい。また、それぞれの力が、物体を原点から点 $(1, 2, 3)$ まで動かすあいだにする仕事を求めなさい。],
  )
]

#exercise("s10.3", [10.3])[
  原点に向かい、大きさが距離の2乗に反比例する力 $bold(F) = -k bold(r) \/ r^3$（$k > 0$）を受けて、物体が原点から距離 $2 R$ の点から、距離 $R$ の点まで動きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　うんと遠く（$r -> infinity$）を基準とする $U = -k \/ r$ を使って、このあいだに力がする仕事を求めなさい。道の形によらないのはなぜですか。],
    [(2)　(1) の仕事が正であることを、力の向きと動く向きから説明しなさい。],
  )
]

#exercise("s10.4", [10.4])[
  $x y$ 平面の上で、4点 $(0, 0)$、$(1, 0)$、$(1, 1)$、$(0, 1)$ を頂点とする正方形の周を、この順に反時計回りに1周します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$bold(F) = (2 x y, x^2, 0)$ について、4つの辺ごとに線積分を求めて足し、1周の仕事が0になることを確かめなさい。],
    [(2)　$bold(F) = (-y, x, 0)$ について、同じように1周の仕事を求めなさい。また、その結果から、この力が保存力でないと言える理由を、ステップ1を使って説明しなさい。],
  )
]

#deepdive[
  ステップ4の3つの等式は、保存力であるための必要条件です。等式がどこでも成り立っても、力を考える場所に穴があると、保存力にならないことがあります。

  たとえば、原点を除いた平面で $bold(F) = (-y, x, 0) \/ (x^2 + y^2)$ は、原点以外のどこでも $partial F_x \/ partial y = partial F_y \/ partial x$ を満たしますが、原点のまわりを反時計回りに1周する仕事は $2 pi$ で、0になりません。

  場所に穴がないこと（単連結）を加えると、等式は十分な条件にもなります。これは第16巻第4節「渦なしの場と湧き出しなしの場」で扱います。

  万有引力のポテンシャルエネルギーは、第6巻第2節「重力ポテンシャル」で、地球の外での運動に使います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([保存力を定義し、1周の仕事が0になることと同じだと説明できる], [ステップ1、保存力の定義とそのあとの段落、図10.1、よくある誤解、確認問題10.4]),
  ([保存力からポテンシャルエネルギーを作り、$bold(F) = -nabla U$ を導ける], [ステップ2・3、ポテンシャルの定義、定理「保存力とポテンシャルエネルギー」、式を読む、図10.2、#study-ref("read-22")[解説例「重力、ばね、逆2乗の力のポテンシャルエネルギー」]、確認問題10.2(1)・10.3]),
  ([偏微分の条件で保存力でないことを判定し、保存力ならポテンシャルエネルギーを求められる], [ステップ4、定理「保存力であるための必要条件」、#study-ref("read-23")[解説例「ポテンシャルエネルギーを見つける」]、確認問題10.1・10.2]),
)

#nextsec([第11節　3次元の力学的エネルギー保存])[
  保存力は $bold(F) = -nabla U$ と書け、A から B への仕事は $U(upright(A)) - U(upright(B))$ でした。いっぽう、第1巻では、合力がする仕事は運動エネルギーの変化に等しいことを示しました。

  次の節では、この2つを3次元で組み合わせ、保存力だけを受けて動く物体では、運動エネルギーとポテンシャルエネルギーの和が変わらないことを示します。
]
]
