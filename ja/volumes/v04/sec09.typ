#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：曲線 C を小さく区切る。点 r(t) での接線ベクトル r'(t)、小さな変位 Δr と、そこでの力 F
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let rr(t) = (1.3 * t, 0.9 * calc.sin(0.9 * t * 1rad) + 0.25 * t)
  let rp(t) = (1.3, 0.81 * calc.cos(0.9 * t * 1rad) + 0.25)
  line(..range(0, 81).map(i => rr(4.0 * i / 80)), stroke: (paint: c.blue, thickness: 1.3pt))
  for k in range(0, 9) {
    circle(rr(0.5 * k), radius: 0.04, fill: c.blue, stroke: none)
  }
  let t0 = 0.6
  let P = rr(t0)
  let Q = rr(t0 + 0.7)
  let d = rp(t0)
  let L = 1.5 / calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
  let T = (P.at(0) + d.at(0) * L, P.at(1) + d.at(1) * L)
  line(P, T, stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line(P, Q, stroke: (paint: c.red, thickness: 1.4pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  let Fv = (P.at(0) + 0.75, P.at(1) - 0.95)
  line(P, Fv, stroke: (paint: c.green, thickness: 1.3pt), mark: (end: "stealth", fill: c.green, scale: 0.55))
  circle(P, radius: 0.055, fill: c.ink, stroke: none)
  content((P.at(0) - 0.1, P.at(1) + 0.02), anchor: "east", lab(size: 8pt)[$bold(r)(t)$])
  content((T.at(0) - 0.05, T.at(1) + 0.05), anchor: "south-east", lab(size: 8pt)[接線の向き $bold(r)'(t)$])
  content((Q.at(0) + 0.12, Q.at(1) - 0.12), anchor: "north-west", lab(size: 8pt, fill: c.red)[$Delta bold(r) approx bold(r)'(t) Delta t$])
  content((Fv.at(0) + 0.06, Fv.at(1)), anchor: "west", lab(size: 8pt, fill: c.green)[$bold(F)(bold(r)(t))$])
  let A = rr(0)
  let B = rr(4.0)
  circle(A, radius: 0.05, fill: c.ink, stroke: none)
  circle(B, radius: 0.05, fill: c.ink, stroke: none)
  content((A.at(0) - 0.1, A.at(1)), anchor: "east", lab(size: 8pt)[A（$t = a$）])
  content((B.at(0) + 0.1, B.at(1)), anchor: "west", lab(size: 8pt)[B（$t = b$）])
  content((rr(3.0).at(0), rr(3.0).at(1) + 0.12), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$C$])
})

// 図9.2：回る力 F = (−y, x, 0)（矢印）と、A(R, 0) から B(0, R) への2つの道（円弧と線分）。R = 1
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.2
  line((-0.15, 0), (1.45 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.45 * s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.45 * s, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 1.45 * s), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  for i in range(1, 6) {
    for j in range(1, 6) {
      let x = 0.25 * i
      let y = 0.25 * j
      let k = 0.16
      line((x * s, y * s), ((x - k * y) * s, (y + k * x) * s), stroke: (paint: c.line, thickness: 0.7pt), mark: (end: "stealth", fill: c.line, scale: 0.35))
    }
  }
  arc((0, 0), start: 0deg, stop: 90deg, radius: s, anchor: "origin", stroke: (paint: c.blue, thickness: 1.4pt))
  line((s, 0), (0, s), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  circle((s, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((0, s), radius: 0.06, fill: c.ink, stroke: none)
  content((s, -0.1), anchor: "north", lab(size: 8pt)[A $(R, 0)$])
  content((-0.1, s), anchor: "east", lab(size: 8pt)[B $(0, R)$])
  // 進む向き（A から B）の印
  line((s * calc.cos(43deg), s * calc.sin(43deg)), (s * calc.cos(47deg), s * calc.sin(47deg)), stroke: (paint: c.blue, thickness: 1.4pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  line((0.53 * s, 0.47 * s), (0.47 * s, 0.53 * s), stroke: (paint: c.orange, thickness: 1.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  content((0.76 * s, 0.76 * s), anchor: "south-west", box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.blue)[円弧：$W = (pi \/ 2) R^2$]))
  content((-0.1, 0.5 * s), anchor: "east", lab(size: 8pt, fill: c.orange)[線分：$W = R^2$])
})

#opener(no: 9, title: [線積分と仕事], subtitle: [曲がった道に沿って、力がする仕事を足し合わせる])

#goals(time: [70〜90分],
  [曲線を#strong[パラメータ表示]し、接線の向きのベクトル $dif bold(r) \/ upright(d) t$ を求められる],
  [曲線に沿って力がする仕事を#strong[線積分]で表し、パラメータ表示を使って計算できる],
  [線積分の値が曲線の向きで符号を変え、パラメータの取り方にはよらないこと、そして一般には道によって変わることを説明できる],
)

#prereq[第2節（内積、一定の力の仕事 $bold(F) dot Delta bold(r)$）、第4節（位置ベクトル、速度ベクトル）、第1巻第3節（合成関数の微分）、第1巻第5節（定積分、基本定理）、第1巻第6節（置換積分）、第1巻第9節（仕事）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

直線の上の運動では、力 $F(x)$ がする仕事を $W = integral F dif x$ で求めました（第1巻第9節）。空間では、一定の力 $bold(F)$ がまっすぐな変位 $Delta bold(r)$ のあいだにする仕事は、内積 $bold(F) dot Delta bold(r)$ でした（第2節）。

けれども実際には、物体は曲がった道を動き、力も場所によって変わります。振り子のおもりは円弧を描き、すべり台をすべる子どもは曲がった面を下ります。

このとき力がする仕事は、道を小さな部分に分け、それぞれの部分では「力は一定、変位はまっすぐ」とみて、$bold(F) dot Delta bold(r)$ を足し合わせれば求められるはずです。

この足し合わせを、積分として正確に表したものが線積分です。

#recall(src: [第1巻第3・5・6・9節、第2・4節])[
  - 合成関数の微分（第1巻第3節）：$f(g(s))$ を $s$ で微分すると $f'(g(s)) g'(s)$ です。
  - 定積分（第1巻第5節）：区間を小さく分けて「高さ $times$ 幅」を足し、幅を0に近づけた極限です。基本定理から $integral_a^b g'(t) dif t = g(b) - g(a)$ です。
  - 置換積分（第1巻第6節）：$integral_alpha^beta f(g(s)) g'(s) dif s = integral_(g(alpha))^(g(beta)) f(u) dif u$ です。
  - 仕事（第1巻第9節、第2節）：直線の上では $W = integral_(x_1)^(x_2) F(x) dif x$、一定の力とまっすぐな変位では内積 $W = bold(F) dot Delta bold(r) = F_x Delta x + F_y Delta y + F_z Delta z$ です。単位は J です。
  - 速度ベクトル（第4節）：位置ベクトル $bold(r)(t)$ を成分ごとに微分した $dif bold(r) \/ upright(d) t$ は、軌道の接線の向きを向きます。
]

#part[曲線をパラメータで表す]

#step(1, [1つの数で曲線の上の点を指す])[
  曲線の上の点を、1つの数 $t$ で指し示します。たとえば、原点を中心とする半径 $R$ の円は
  $ bold(r)(t) = (R cos t, R sin t, 0) quad (0 <= t <= 2 pi) $
  と表せます。$t$ を0から $2 pi$ まで増やすと、点は $(R, 0, 0)$ から反時計回りに1周します。点 A、B の位置ベクトルを $bold(A)$、$bold(B)$ とすると、A から B への線分は
  $ bold(r)(t) = bold(A) + t (bold(B) - bold(A)) quad (0 <= t <= 1) $
  で、$t = 0$ で $bold(A)$、$t = 1$ で $bold(B)$ です。$t$ は時刻でなくてもかまいません。
]

#definition(title: [定義　パラメータ表示])[
  曲線の上の点を、1つの変数 $t$ の関数として $bold(r)(t) = (x(t), y(t), z(t))$（$a <= t <= b$）と表すことを、曲線の#strong[パラメータ表示]（parametric representation）と呼び、$t$ をパラメータと呼びます。

  $t$ を $a$ から $b$ まで増やす向きを、曲線の向きとします。
]

$t$ を時刻とみると、$bold(r)(t)$ は曲線の上を動く点の位置で、$dif bold(r) \/ upright(d) t = (x'(t), y'(t), z'(t))$ はその点の速度です。第4節と同じ理由で、$dif bold(r) \/ upright(d) t$ は曲線の接線の向きを向きます。

このベクトルを接線ベクトルとも呼び、$bold(r)'(t)$ とも書きます。円なら $dif bold(r) \/ upright(d) t = (-R sin t, R cos t, 0)$ で、位置ベクトルとの内積は $-R^2 sin t cos t + R^2 sin t cos t = 0$ なので、たしかに半径と直交しています。

#part[線積分]

#step(2, [小さな仕事を足し合わせる])[
  曲線 $C$ が $bold(r)(t)$（$a <= t <= b$）で表され、その上で力 $bold(F)$ がはたらくとします。$a$ から $b$ を $n$ 個の小さな区間に分け、区間の幅を $Delta t$ とします。

  パラメータが $t$ から $t + Delta t$ までの小さな部分では、力はほぼ一定の $bold(F)(bold(r)(t))$ で、変位はほぼまっすぐな
  $ Delta bold(r) = bold(r)(t + Delta t) - bold(r)(t) approx (dif bold(r)) / (dif t) Delta t $
  です（図9.1）。この部分で力がする仕事は、第2節の式から
  $ bold(F) dot Delta bold(r) approx bold(F)(bold(r)(t)) dot (dif bold(r)) / (dif t) Delta t $
  です。これを全部の区間について足し、$Delta t -> 0$ とすると、和は定積分になります（第1巻第5節）。
]

#zu("9.1", fig91, [曲線 $C$（青）を、パラメータ $t$ で小さく区切る。点 $bold(r)(t)$ からの小さな変位 $Delta bold(r)$（赤）は、接線の向きのベクトル $bold(r)'(t)$ に $Delta t$ をかけたものに近い。この部分で力 $bold(F)$（緑）がする仕事は $bold(F) dot Delta bold(r)$。])

#definition(title: [定義　線積分])[
  曲線 $C$ を $bold(r)(t)$（$a <= t <= b$）と表すとき
  $ integral_C bold(F) dot dif bold(r) = integral_a^b bold(F)(bold(r)(t)) dot (dif bold(r)) / (dif t) dif t $
  を、$bold(F)$ の $C$ に沿った#strong[線積分]（line integral）と呼びます。成分で書くと
  $ integral_C (F_x dif x + F_y dif y + F_z dif z) = integral_a^b (F_x x'(t) + F_y y'(t) + F_z z'(t)) dif t $
  です。$bold(F)$ が力なら、線積分は、物体が $C$ に沿って動くあいだに力がする仕事です。曲線が閉じていて、1周する線積分のときは、$integral.cont_C$ と書くこともあります。
]

#readeq[
  - #strong[意味]：道の各部分で「力の、進む向きの成分 $times$ 進んだ距離」を求め、道全体で足し合わせたものです。
  - #strong[符号]：力が進む向きと鋭い角をなす部分では正、鈍い角をなす部分では負の仕事をします。進む向きと直交する力は、仕事をしません。
  - #strong[単位]：力（N）と距離（m）の積で、J です。
  - #strong[確かめ]：$x$ 軸の上を $x = t$ と進み、力が $bold(F) = (F(x), 0, 0)$ なら、$dif bold(r) \/ upright(d) t = (1, 0, 0)$ で、線積分は $integral F(x) dif x$ になり、第1巻の仕事に戻ります。
]

#example("read-20",title: [回る力がする仕事は、道で変わる])[
  $x y$ 平面の上で、力 $bold(F) = (-y, x, 0)$（単位は N、位置の単位は m）を受けて、物体が点 A$(R, 0, 0)$ から点 B$(0, R, 0)$ まで動きます。

  この力は、原点のまわりを反時計回りに回る向きを向いています（図9.2）。

  1つ目の道は、原点を中心とする円弧 $bold(r)(t) = (R cos t, R sin t, 0)$（$0 <= t <= pi \/ 2$）です。$bold(F)(bold(r)(t)) = (-R sin t, R cos t, 0)$、$dif bold(r) \/ upright(d) t = (-R sin t, R cos t, 0)$ なので
  $ W_1 = integral_0^(pi \/ 2) (R^2 sin^2 t + R^2 cos^2 t) dif t = integral_0^(pi \/ 2) R^2 dif t = pi / 2 R^2 $
  です。力がいつも進む向きを向いているので、仕事は正です。

  2つ目の道は、A から B へまっすぐ進む線分 $bold(r)(t) = (R (1 - t), R t, 0)$（$0 <= t <= 1$）です。$bold(F)(bold(r)(t)) = (-R t, R (1 - t), 0)$、$dif bold(r) \/ upright(d) t = (-R, R, 0)$ なので
  $ W_2 = integral_0^1 (R^2 t + R^2 (1 - t)) dif t = integral_0^1 R^2 dif t = R^2 $
  です。始点と終点が同じでも、$W_1 = (pi\/2) R^2 approx 1.57 R^2$ と $W_2 = R^2$ は違います。この力のする仕事は、道によって変わります。
]

#zu("9.2", fig92, [回る力 $bold(F) = (-y, x, 0)$（灰色の矢印）のもとで、A から B へ動く2つの道。円弧（青）では力がいつも進む向きを向き、仕事は $(pi \/ 2) R^2$。線分（橙の破線）では $R^2$ で、道によって違う。])

#example("read-21",title: [重力がする仕事は、高さの差だけで決まる])[
  一様な重力 $bold(F) = (0, 0, -m g)$（$z$ は鉛直上向き）がする仕事を、どんな曲線 $C$（$bold(r)(t)$、$a <= t <= b$）についても求めます。

  $bold(F) dot (dif bold(r) \/ upright(d) t) = -m g z'(t)$ なので
  $ W = integral_a^b (-m g) z'(t) dif t = -m g (z(b) - z(a)) $
  です（第1巻第5節の基本定理）。道の形によらず、始点と終点の高さの差だけで決まります。たとえば、質量 20 kg の子どもが、どんな形のすべり台でも高さ 2.0 m だけすべり下りると、重力がする仕事は $20 times 9.8 times 2.0 approx 3.9 times 10^2$~J です。
]

#part[線積分の性質]

#step(3, [パラメータの取り方と、曲線の向き])[
  同じ曲線を、別のパラメータで表すこともできます。$t = phi(s)$（$alpha <= s <= beta$、$phi$ はなめらかに増加する関数で、$phi(alpha) = a$、$phi(beta) = b$）と取りかえると、点は $bold(r)(phi(s))$ と表されます。

  これを $s$ で微分すると、合成関数の微分（第1巻第3節）を成分ごとに使って $bold(r)'(phi(s)) phi'(s)$ です。そこで、新しいパラメータでの線積分は
  $ integral_alpha^beta bold(F)(bold(r)(phi(s))) dot bold(r)'(phi(s)) phi'(s) dif s = integral_a^b bold(F)(bold(r)(t)) dot bold(r)'(t) dif t $
  となり、もとの値と同じです（置換積分で $t = phi(s)$ とおきました）。いっぽう、同じ曲線を逆向きにたどると、各部分の変位 $Delta bold(r)$ がすべて逆向きになるので、線積分の符号が変わります。
]

#theorem(title: [線積分は、曲線と向きだけで決まる])[
  線積分 $integral_C bold(F) dot dif bold(r)$ の値は、曲線 $C$ とその向きだけで決まり、パラメータの取り方にはよりません。$C$ を逆向きにたどった曲線を $-C$ と書くと
  $ integral_(-C) bold(F) dot dif bold(r) = -integral_C bold(F) dot dif bold(r) $
  です。
]

たとえば、#study-ref("read-20")[解説例「回る力がする仕事は、道で変わる」]の円弧を $bold(r)(s) = (R cos 2 s, R sin 2 s, 0)$（$0 <= s <= pi \/ 4$）と表しても、$dif bold(r) \/ upright(d) s$ が2倍になり、区間の長さが半分になるので、仕事は同じ $(pi \/ 2) R^2$ です。

また、道を小さな部分に分けて足すのが線積分なので、曲線 $C_1$ のあとに $C_2$ をつないだ道での線積分は、2つの線積分の和です。

#misread[
  「力がする仕事は、始点と終点だけで決まる」は、いつも正しいわけではありません。重力のする仕事は高さの差だけで決まりましたが、#study-ref("read-20")[解説例「回る力がする仕事は、道で変わる」]の力では、道によって値が変わりました。

  動く向きと逆向きにはたらく摩擦力も、道が長いほど大きな負の仕事をするので、道によります（確認問題9.4）。仕事が道によらないのは、特別な力のときだけです。
]

#stuck[
  #qa(
    [パラメータ $t$ が時刻でないときも、$dif bold(r) \/ upright(d) t$ を「速度」のように扱ってよいのですか。],
    [計算のうえでは、かまいません。$t$ を時刻とみて点を動かすと、$dif bold(r) \/ upright(d) t$ はその点の速度になり、接線の向きを向きます。線積分の値はパラメータの取り方によらない（ステップ3）ので、本当の時刻の進み方と違っていても、同じ曲線を同じ向きにたどる限り、結果は変わりません。],
  )
]

#summary[線積分 $integral_C bold(F) dot dif bold(r) = integral_a^b bold(F) dot bold(r)'(t) dif t$ は、道に沿った「力 $dot$ 小さな変位」の和です。\ パラメータによらず、逆向きでは符号が変わり、一般には道によって変わります。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　点 $(1, 0, 2)$ から点 $(3, 4, 0)$ への線分をパラメータ表示し（$0 <= t <= 1$）、$dif bold(r) \/ upright(d) t$ を求めなさい。],
    [(2)　$x y$ 平面の上で、原点を中心とする半径 3 の円を、点 $(3, 0, 0)$ から反時計回りにたどるパラメータ表示を書き、$dif bold(r) \/ upright(d) t$ が位置ベクトルと直交することを確かめなさい。],
  )
]

#exercise("s9.2", [9.2])[
  力 $bold(F) = (2 x y, x^2, 0)$ が、点 $(0, 0, 0)$ から点 $(1, 1, 0)$ まで物体を動かすときの仕事を、次の2つの道について求めなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　線分 $bold(r)(t) = (t, t, 0)$（$0 <= t <= 1$）],
    [(2)　放物線 $bold(r)(t) = (t, t^2, 0)$（$0 <= t <= 1$）],
    [(3)　(1) の線分を、別のパラメータ $s$ で $bold(r)(s) = (s^2, s^2, 0)$（$0 <= s <= 1$）と表して仕事を計算し、(1) と同じ値になることを確かめなさい。],
  )
]

#exercise("s9.3", [9.3])[
  $x y$ 平面の上で、原点を中心とする半径 2 の円 $C$ を、反時計回りに1周します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$bold(F) = (-y, x, 0)$ について、$integral.cont_C bold(F) dot dif bold(r)$ を求めなさい。],
    [(2)　$bold(G) = (x, y, 0)$ について、$integral.cont_C bold(G) dot dif bold(r)$ を求め、(1) と違う結果になる理由を、力の向きと進む向きの関係から説明しなさい。],
    [(3)　(1) の円を時計回りに1周すると、線積分はいくらになりますか。],
  )
]

#exercise("s9.4", [9.4])[
  水平な床の上で、物体を点 A$(0, 0)$ から点 B$(4.0, 3.0)$ まで押して動かします（単位は m）。動摩擦力は、いつも動く向きと逆向きで、大きさは 10 N です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　摩擦力を $-10 (dif bold(r) \/ upright(d) t) \/ abs(upright(d) bold(r) \/ upright(d) t)$ と書くと、摩擦力がする仕事が $-10 integral_a^b thin abs(upright(d) bold(r) \/ upright(d) t) dif t$、つまり $-10 times$（道の長さ）になることを説明しなさい。],
    [(2)　線分 AB に沿って動かすときと、$(0, 0)$→$(4.0, 0)$→$(4.0, 3.0)$ と2本の線分に沿って動かすときの、摩擦力がする仕事をそれぞれ求めなさい。],
  )
]

#deepdive[
  閉じた曲線を1周する線積分は、ベクトルで表される量が「どれだけ回っているか」を測る量として、第16巻第1節「循環」で使います。

  #study-ref("read-20")[解説例「回る力がする仕事は、道で変わる」]の回る力 $(-y, x, 0)$ では、1周する線積分が0になりません（確認問題9.3）。曲線のかわりに曲がった面の上で足し合わせる方法は、第15巻第5節「曲がった面の面積分」で、面を2つのパラメータで表して扱います。

  また、複素数の関数を平面の曲線に沿って積分する方法も、この節の線積分をもとにしています（第25巻第6節「複素積分」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([曲線をパラメータ表示し、接線の向きのベクトルを求められる], [ステップ1、パラメータ表示の定義とそのあとの段落、確認問題9.1]),
  ([曲線に沿って力がする仕事を、線積分で計算できる], [ステップ2、線積分の定義、式を読む、図9.1、#study-ref("read-20")[解説例「回る力がする仕事は、道で変わる」]、#study-ref("read-21")[解説例「重力がする仕事は、高さの差だけで決まる」]、確認問題9.2・9.3]),
  ([線積分が向きで符号を変え、パラメータによらず、一般には道によることを説明できる], [ステップ3、定理「線積分は、曲線と向きだけで決まる」、図9.2、よくある誤解、確認問題9.2(3)・9.3(3)・9.4]),
)

#nextsec([第10節　保存力とポテンシャル])[
  重力がする仕事は道によらず、回る力 $(-y, x, 0)$ や摩擦力がする仕事は道によりました。確認問題9.2の力 $(2 x y, x^2, 0)$ も、2つの道で同じ仕事をしました。

  次の節では、仕事が道によらない力を保存力と呼び、そのような力が、ポテンシャルエネルギーの勾配を使って $bold(F) = -nabla U$ と書けることを示します。
]
]
