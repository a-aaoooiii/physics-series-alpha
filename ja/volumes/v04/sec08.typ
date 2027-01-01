#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.2：第6節の山の等高線（5 m ごと）と、いくつかの点での勾配 ∇h（長さは 1 あたり 3 cm）
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.02
  line((-160 * s, 0), (165 * s, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -112 * s), (0, 118 * s), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((165 * s, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$])
  content((0, 118 * s), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$y$])
  for hv in (95, 90, 85, 80) {
    let a = calc.sqrt(1000 * (100 - hv))
    let b = a / calc.sqrt(2)
    line(..range(0, 73).map(i => { let th = 360deg * i / 72; (a * calc.cos(th) * s, b * calc.sin(th) * s) }), stroke: (paint: c.blue, thickness: 0.7pt))
    content((-a * s, if hv in (85, 95) { 0.24 } else { -0.24 }), box(fill: white, inset: 0.6pt, lab(size: 8pt, fill: c.blue)[#hv]))
  }
  // 点 (60, 40) を通る高さ 93.2 m の等高線の一部（点線。角 −10° から 100° まで）
  let a2 = calc.sqrt(1000 * 6.8)
  line(..range(0, 23).map(i => { let th = -10deg + 5deg * i; (a2 * calc.cos(th) * s, a2 / calc.sqrt(2) * calc.sin(th) * s) }), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  let k = 3.0
  for (px, py) in ((60, 40), (100, -50), (0, -86.6), (-100, 0), (-60, 70)) {
    let gx = -0.002 * px
    let gy = -0.004 * py
    let P = (px * s, py * s)
    line(P, (P.at(0) + k * gx, P.at(1) + k * gy), stroke: (paint: c.red, thickness: 1.3pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
    circle(P, radius: 0.045, fill: c.ink, stroke: none)
  }
  // 点 (60, 40) では、等高線の接線（破線）も描く
  let Q = (60 * s, 40 * s)
  line((Q.at(0) - 0.8 * 0.55, Q.at(1) + 0.6 * 0.55), (Q.at(0) + 0.8 * 0.55, Q.at(1) - 0.6 * 0.55), stroke: (paint: c.ink, thickness: 0.7pt, dash: "dashed"))
  content((Q.at(0) + 0.1, Q.at(1) + 0.05), anchor: "south-west", box(fill: white, inset: 1pt, lab(size: 8pt)[$(60, 40)$]))
})

// 図8.1：方向微分。勾配 ∇f と単位ベクトル û のなす角 θ。û の向きの成分 |∇f| cos θ
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let O = (0, 0)
  let G = (2.4, 1.6)
  let th = calc.atan2(2.4, 1.6)
  let U = (1.0, 0.0)
  let L = 3.4
  line((-0.3, 0), (L, 0), stroke: (paint: c.line, thickness: 0.5pt))
  line(O, G, stroke: (paint: c.blue, thickness: 1.4pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  line(O, U, stroke: (paint: c.red, thickness: 1.6pt), mark: (end: "stealth", fill: c.red, scale: 0.6))
  line(G, (2.4, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((2.25, 0), (2.25, 0.15), (2.4, 0.15), stroke: (paint: c.sub, thickness: 0.5pt))
  arc(O, start: 0deg, stop: th, radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.72 * calc.cos(th / 2), 0.72 * calc.sin(th / 2)), anchor: "west", lab(size: 8.5pt)[$theta$])
  content((G.at(0) + 0.08, G.at(1)), anchor: "west", lab(size: 9pt, fill: c.blue)[$nabla f$])
  content((0.5, -0.12), anchor: "north", lab(size: 9pt, fill: c.red)[$hat(bold(u))$])
  line((0, -0.55), (2.4, -0.55), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "|", end: "|", scale: 0.4))
  content((1.2, -0.62), anchor: "north", lab(size: 8.5pt)[$|nabla f| cos theta = nabla f dot hat(bold(u))$])
  circle(O, radius: 0.045, fill: c.ink, stroke: none)
})

#opener(no: 8, title: [勾配], subtitle: [いちばん急に増える向きを指すベクトル])

#goals(time: [70〜90分],
  [偏微分を並べた#strong[勾配] $nabla f$ を計算し、全微分と連鎖律を、勾配との内積で書ける],
  [ある向きに進んだ距離あたりの変化の割合（#strong[方向微分]）を、勾配と単位ベクトルの内積で求められる],
  [勾配が $f$ のいちばん急に増える向きを指し、$f$ が一定の値をとる線や面に垂直であることを説明できる],
)

#prereq[第7節（全微分、多変数の連鎖律）、第6節（偏微分、確認問題6.3(1)）、第2節（内積となす角、ある向きの成分）、第1節（単位ベクトル、基本ベクトル）、第4節（速度ベクトルは軌道の接線の向き）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第7節の#study-ref("read-15")[解説例「山道を歩く」]と確認問題7.3(1) では、同じ点 $(60, 40)$ を同じ速さで通っても、歩く向きによって登る速さが変わりました。

速度 $(-0.3, -0.4)$~m/s なら毎秒 0.10 m 登り、速度 $(0.4, -0.3)$~m/s なら高さは変わりませんでした。

では、どの向きに歩けば、いちばん急に登れるでしょうか。高さが変わらない向きは、どう決まるのでしょうか。

物理では、ポテンシャルエネルギーが場所によってどう変わるかから、力の向きと大きさが決まります。

直線の上では $F = -upright(d) U \/ upright(d) x$ でした（第1巻第10節）。空間でこれに当たる式を作るには、「どの向きに、どれだけの割合で変わるか」を、1つのベクトルにまとめる必要があります。それが、この節の勾配です。

#recall(src: [第1・2・4・6・7節])[
  - 単位ベクトル（第1節）：大きさが1のベクトルです。零ベクトルでない $bold(A)$ を大きさで割った $hat(bold(A)) = bold(A) \/ abs(bold(A))$ は、$bold(A)$ と同じ向きの単位ベクトルです。
  - 内積（第2節）：$bold(A) dot bold(B) = A_x B_x + A_y B_y + A_z B_z = |bold(A)| |bold(B)| cos theta$（$theta$ はなす角）です。単位ベクトル $hat(bold(n))$ との内積 $bold(B) dot hat(bold(n)) = |bold(B)| cos theta$ は、$bold(B)$ の $hat(bold(n))$ の向きの成分です。
  - 偏微分（第6節）：$partial f \/ partial x$ は、ほかの変数を止めて $x$ だけで微分したものです。確認問題6.3(1) では、原点からの距離 $r = sqrt(x^2 + y^2 + z^2)$ について $partial r \/ partial x = x \/ r$ を示しました。
  - 速度ベクトル（第4節）：速度 $bold(v) = upright(d) bold(r) \/ upright(d) t$ は、軌道の接線の向きを向きます。
  - 全微分と連鎖律（第7節）：全微分と、動く点の上での変わる速さは、次の式でした。
    $ dif f = (partial f) / (partial x) dif x + (partial f) / (partial y) dif y + (partial f) / (partial z) dif z, quad upright(d) / (upright(d) t) f(x(t), y(t), z(t)) = (partial f) / (partial x) x' + (partial f) / (partial y) y' + (partial f) / (partial z) z' $
]

#part[勾配とナブラ]

#step(1, [全微分を内積で読む])[
  全微分 $dif f = (partial f \/ partial x) dif x + (partial f \/ partial y) dif y + (partial f \/ partial z) dif z$ は、2つのベクトル
  $ ((partial f) / (partial x), (partial f) / (partial y), (partial f) / (partial z)) quad "と" quad (dif x, dif y, dif z) $
  の成分どうしをかけて足したもの、つまり内積の形をしています。後ろのベクトルは、小さな変位 $dif bold(r) = (dif x, dif y, dif z)$ です。

  前のベクトルは $f$ だけで決まり、どちらへ動くかによりません。そこで、前のベクトルに名前をつけます。
]

#definition(title: [定義　勾配])[
  $f(x, y, z)$ の3つの偏微分を並べたベクトル
  $ nabla f = ((partial f) / (partial x), (partial f) / (partial y), (partial f) / (partial z)) $
  を、$f$ の#strong[勾配]（gradient）と呼び、$op("grad") f$ とも書きます。変数が $x$、$y$ の2つなら、勾配は $(partial f \/ partial x, partial f \/ partial y)$ です。

  勾配の各成分は、点 $(x, y, z)$ での偏微分の値なので、勾配も場所ごとに決まるベクトルです。
]

#definition(title: [定義　ナブラ])[
  偏微分をとる操作を3つ並べた記号
  $ nabla = (partial / (partial x), partial / (partial y), partial / (partial z)) $
  を、#strong[ナブラ]（nabla）と呼びます。関数 $f$ の左に置くと、成分ごとに $f$ の偏微分をとって、勾配 $nabla f$ になる、という約束の記号です。
]

勾配を使うと、第7節の2つの式は、内積で短く書けます。
$ dif f = nabla f dot dif bold(r), quad upright(d) / (upright(d) t) f(bold(r)(t)) = nabla f dot (dif bold(r)) / (dif t) = nabla f dot bold(v) $
右の式は、動く点の上での $f$ の変わる速さが、その点での勾配と速度の内積になることを表しています。

#example("read-16",title: [山の勾配])[
  第6節の山 $h(x, y) = 100 - 0.001 x^2 - 0.002 y^2$（単位は m）の勾配は
  $ nabla h = (-0.002 x, -0.004 y) $
  で、点 $(60, 40)$ では $nabla h = (-0.12, -0.16)$ です。この点を速度 $bold(v) = (-0.3, -0.4)$~m/s で通る人の登る速さは
  $ nabla h dot bold(v) = (-0.12) times (-0.3) + (-0.16) times (-0.4) = 0.10 "m/s" $
  で、第7節の#study-ref("read-15")[解説例「山道を歩く」]と同じ値になります。
]

#part[方向微分]

#step(2, [ある向きにまっすぐ進む])[
  点 $bold(r)_0$ から、単位ベクトル $hat(bold(u))$ の向きにまっすぐ進むとき、$f$ が進んだ距離あたりどれだけの割合で変わるかを調べます。

  距離 $s$ だけ進んだ点は $bold(r)(s) = bold(r)_0 + s hat(bold(u))$ です（$|hat(bold(u))| = 1$ なので、$s$ はちょうど進んだ距離です）。$s$ を時刻のように考えると、この点の「速度」は $dif bold(r) \/ upright(d) s = hat(bold(u))$ なので、$f$ の偏微分がなめらかに変わるなら、連鎖律から
  $ upright(d) / (upright(d) s) f(bold(r)_0 + s hat(bold(u))) = nabla f dot hat(bold(u)) $
  です。右辺の $nabla f$ は点 $bold(r)(s)$ での値で、出発点 $s = 0$ では点 $bold(r)_0$ での値になります。
]

#definition(title: [定義　方向微分])[
  単位ベクトル $hat(bold(u))$ の向きに進んだ距離あたりの $f$ の変化の割合
  $ D_(hat(bold(u))) f = lim_(s -> 0) (f(bold(r)_0 + s hat(bold(u))) - f(bold(r)_0)) / s = nabla f dot hat(bold(u)) $
  を、点 $bold(r)_0$ における $f$ の $hat(bold(u))$ の向きの#strong[方向微分]（directional derivative）と呼びます。右辺の $nabla f$ は点 $bold(r)_0$ での勾配です。

  $hat(bold(u)) = bold(e)_x$ なら、方向微分は偏微分 $partial f \/ partial x$ です。
]

#step(3, [いちばん急に増える向き])[
  $nabla f != bold(0)$ の点で、$nabla f$ と $hat(bold(u))$ のなす角を $theta$ とします（図8.1）。$|hat(bold(u))| = 1$ なので、第2節の内積の式から
  $ D_(hat(bold(u))) f = |nabla f| |hat(bold(u))| cos theta = |nabla f| cos theta $
  です。$cos theta$ は $theta = 0$ のとき最大の1、$theta = pi \/ 2$ のとき0、$theta = pi$ のとき最小の $-1$ です。したがって、方向微分は、$hat(bold(u))$ が $nabla f$ と同じ向きのときに最大の $|nabla f|$ になり、$nabla f$ と直交する向きでは0、反対の向きでは最小の $-|nabla f|$ になります。
]

#zu("8.1", fig81, [方向微分は、勾配 $nabla f$（青）の、単位ベクトル $hat(bold(u))$（赤）の向きの成分 $|nabla f| cos theta$。$hat(bold(u))$ が $nabla f$ と同じ向きのとき最大になる。])

#theorem(title: [勾配の向きと大きさ])[
  $f$ の偏微分がなめらかに変わるとき、$nabla f != bold(0)$ の点で
  - $f$ がいちばん急に増えるのは $nabla f$ の向きで、その向きの方向微分は $|nabla f|$ です。
  - いちばん急に減るのは $-nabla f$ の向きで、その向きの方向微分は $-|nabla f|$ です。
  - $nabla f$ と直交する向きでは、方向微分は0です。
]

#readeq[
  - #strong[意味]：$nabla f$ は、$f$ がいちばん急に増える向きを指し、その長さは、その向きに進んだ距離あたりの増え方です。
  - #strong[符号]：方向微分 $nabla f dot hat(bold(u))$ は、$hat(bold(u))$ が $nabla f$ と鋭い角をなすなら正（$f$ が増える）、鈍い角なら負（減る）です。
  - #strong[単位]：$nabla f$ の単位は（$f$ の単位）÷（長さの単位）です。山の高さ（m）の勾配は単位のない傾きで、温度（℃）の勾配なら ℃/m です。
  - #strong[確かめ]：$f$ が $x$ だけの関数なら $nabla f = (upright(d) f \/ upright(d) x, 0, 0)$ で、$x$ 軸の向きに進んだときの変化の割合は、ふつうの導関数に戻ります。
]

#example("read-17",title: [いちばん急な登り坂と、高さが変わらない向き])[
  山の点 $(60, 40)$ では $nabla h = (-0.12, -0.16)$ で、その大きさは
  $ |nabla h| = sqrt(0.0144 + 0.0256) = sqrt(0.04) = 0.20 $
  です。いちばん急に登れるのは、$nabla h$ の向きの単位ベクトル
  $ hat(bold(u)) = (nabla h) / (|nabla h|) = (-0.6, -0.8) $
  の向きで、その坂の傾きは 0.20 です（1 m 進むと、およそ 0.20 m 登ります）。

  高さが変わらないのは、$nabla h$ と直交する2つの向き $(0.8, -0.6)$ と $(-0.8, 0.6)$ です。第7節の#study-ref("read-15")[解説例「山道を歩く」]で山を登る人は、速さ 0.5 m/s で $(-0.6, -0.8)$ の向きに歩いていたので、いちばん急な向きに登っていて、登る速さは $0.5 times 0.20 = 0.10$~m/s でした。

  確認問題7.3(1) の人は $(0.8, -0.6)$ の向きに歩いていたので、高さが変わらなかったのです。
]

#part[勾配は、一定の線や面に垂直]

#step(4, [等高線と勾配])[
  平面の上で、$f$ が一定の値 $C$ をとる点を結んだ線（等高線）を考えます。この線の上を、点が止まらずに動くとき（$bold(v) != bold(0)$）、$f(bold(r)(t)) = C$ がいつも成り立つので、$t$ で微分すると
  $ upright(d) / (upright(d) t) f(bold(r)(t)) = nabla f dot bold(v) = 0 $
  です。速度 $bold(v)$ は線の接線の向きを向くので（第4節）、$nabla f != bold(0)$ の点では、$nabla f$ は等高線の接線と直交します。つまり、勾配は等高線に垂直です（図8.2）。

  3つの変数でも同じです。$f(x, y, z)$ が一定の値をとる点は、空間の中で面をつくります。その面の上のどんな曲線に沿って動いても、同じ計算で $nabla f dot bold(v) = 0$ です。

  面に接するどの向きにも、その向きに進む面の上の曲線があるので、$nabla f$ は、その点で面に接するあらゆる向きと直交します。

  つまり、$nabla f$ は $f$ が一定の値をとる面に垂直です。
]

#zu("8.2", fig82, [山の等高線（数は高さ、m）と、いくつかの点での勾配 $nabla h$（赤。長さは傾きの大きさに比例）。勾配はどれも等高線に垂直で、等高線の間隔がせまい（急な）ところほど長い。点 $(60, 40)$ の破線は、その点を通る高さ 93.2 m の等高線（一部を点線で示した）の接線。])

#example("read-18",title: [原点からの距離の勾配])[
  原点からの距離 $r = sqrt(x^2 + y^2 + z^2)$ の勾配を求めます。第6節の確認問題6.3(1) と同じ計算で $partial r \/ partial x = x \/ r$ で、$y$、$z$ も同じ形なので
  $ nabla r = (x / r, y / r, z / r) = bold(r) / r = hat(bold(r)) $
  です（$r != 0$）。$hat(bold(r))$ は、原点から点 $bold(r)$ へ向かう向きの単位ベクトルです。原点から遠ざかる向きに進むと、$r$ はいちばん急に増え、進んだ距離と同じだけ増えるので、方向微分は $|nabla r| = 1$ です。

  $r$ が一定の値をとる面は原点を中心とする球面で、$nabla r = hat(bold(r))$ はたしかに球面に垂直です。
]

#misread[
  「点 $(60, 40)$ からベクトル $(3, 4)$ の向きに進むときの坂の傾きは、$nabla h$ と $(3, 4)$ の内積 $-0.36 - 0.64 = -1.0$ である」は誤りです。

  方向微分の式 $nabla f dot hat(bold(u))$ は、$hat(bold(u))$ が単位ベクトルのときだけ「進んだ距離あたりの変化」になります。$(3, 4)$ の大きさは5なので、単位ベクトル $(0.6, 0.8)$ を使って、$nabla h dot (0.6, 0.8) = -0.072 - 0.128 = -0.20$ が正しい傾きです。
]

#stuck[
  #qa(
    [$f$ は場所ごとに1つの数なのに、なぜ勾配はベクトルになるのですか。],
    [$f$ の値は1つの数ですが、$f$ が場所によってどう変わるかは、向きによって違います。その変わり方を、$x$・$y$・$z$ の3つの向きの割合（偏微分）で表したのが $nabla f$ です。3つの偏微分がわかれば、どの向きの変わり方も $nabla f dot hat(bold(u))$ で計算できるので、向きをもつ1つのベクトルとしてまとめるのが自然なのです。],
  )
]

#summary[勾配 $nabla f$ は偏微分を並べたベクトルで、$dif f = nabla f dot dif bold(r)$、方向微分は $nabla f dot hat(bold(u))$ です。\ $nabla f$ は $f$ がいちばん急に増える向きを指し、$f$ が一定の値をとる線や面に垂直です。]

#exercise("E8-0", [坂の向きと歩く速さ],kind:[例題])[
水平位置 $(x,y)$ での高さ $h$ の勾配が $(0.3,0.4)$ です。距離はすべて m で測ります。最も急な上りの向きに、水平速度の大きさ 2 m/s で進むと、高さは毎秒どれだけ増えますか。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  $f(x, y, z) = x^2 y + y z^3$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$nabla f$ を求め、点 $(1, 2, 1)$ での値を答えなさい。],
    [(2)　点 $(1, 2, 1)$ で、ベクトル $(2, 1, -2)$ の向きの方向微分を求めなさい。],
    [(3)　点 $(1, 2, 1)$ で、$f$ がいちばん急に増える向きの単位ベクトルと、その向きの方向微分を求めなさい。],
  )
]

#exercise("s8.2", [8.2])[
  第6節の山 $h(x, y) = 100 - 0.001 x^2 - 0.002 y^2$（単位は m）の、点 $(-50, 50)$ について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$nabla h$ と、いちばん急な登り坂の傾き $|nabla h|$ を求めなさい。],
    [(2)　いちばん急に登れる向きと、高さが変わらない向きを、単位ベクトルで答えなさい。],
    [(3)　この点を速度 $(0.3, -0.4)$~m/s で通る人の、この瞬間の登る速さを、連鎖律を勾配と速度の内積で書いて求めなさい。],
  )
]

#exercise("s8.3", [8.3])[
  $bold(r) = (x, y, z)$、$r = |bold(r)|$（$r != 0$）とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$nabla (r^2) = 2 bold(r)$ を、成分で計算して示しなさい。],
    [(2)　合成関数の微分を使って、$nabla (1 \/ r) = -bold(r) \/ r^3$ を示しなさい。この勾配の大きさと向きを答えなさい。],
    [(3)　$f$ が $r$ だけの関数 $g(r)$ のとき、$nabla f = g'(r) hat(bold(r))$ となることを、$partial f \/ partial x = g'(r) (partial r \/ partial x)$（第1巻第3節の合成関数の微分）と、$r=sqrt(x^2+y^2+z^2)$ から示しなさい。],
  )
]

#exercise("s8.4", [8.4])[
  球面 $x^2 + y^2 + z^2 = 9$ の上の点 $(1, 2, 2)$ を考えます。$f(x, y, z) = x^2 + y^2 + z^2$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　点 $(1, 2, 2)$ での $nabla f$ を求め、それが位置ベクトル $(1, 2, 2)$ と同じ向きであることを確かめなさい。また、$nabla f$ がこの点で球面に垂直である理由を、ステップ4の考え方で説明しなさい。],
    [(2)　点 $(1, 2, 2)$ を通り、$nabla f$ に垂直な平面の上の点 $(x, y, z)$ では、$(x - 1, y - 2, z - 2)$ が $nabla f$ と直交します。このことから、平面の式を $a x + b y + c z = d$ の形で求めなさい。],
  )
]

#deepdive[
  鉛直上向きに $z$ 軸をとると、重力によるポテンシャルエネルギーは $m g z$ です。その勾配は $nabla (m g z) = (0, 0, m g)$ で、重力 $(0, 0, -m g)$ は、ちょうどその向きを反対にしたものです。

  どんな力がこの「勾配にマイナスをつけた形」で書けるかは、第10節「保存力とポテンシャル」で調べます。

  また、勾配の成分の形は、座標の取り方によって変わります。原点からの距離と角で位置を表すと、勾配の成分は偏微分をそのまま並べたものにはならず、補正の因子がつきます。

  これは第16巻第5節「曲線座標の勾配と発散」で扱います。ナブラは、内積や外積と組み合わせて、ベクトルで表される量の湧き出しや渦を表すのにも使われます（第15巻第3節「発散」、第16巻第2節「回転」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([勾配を計算し、全微分と連鎖律を勾配との内積で書ける], [ステップ1、勾配とナブラの定義、#study-ref("read-16")[解説例「山の勾配」]、確認問題8.1(1)・8.2(1)(3)・8.3]),
  ([方向微分を、勾配と単位ベクトルの内積で求められる], [ステップ2・3、方向微分の定義、図8.1、よくある誤解、確認問題8.1(2)]),
  ([勾配がいちばん急に増える向きを指し、一定の線や面に垂直なことを説明できる], [ステップ3・4、定理「勾配の向きと大きさ」、式を読む、#study-ref("read-17")[解説例「いちばん急な登り坂と、高さが変わらない向き」]、#study-ref("read-18")[解説例「原点からの距離の勾配」]、図8.2、確認問題8.1(3)・8.2(2)・8.4]),
)

#nextsec([第9節　線積分と仕事])[
  勾配を使うと、小さな変位 $dif bold(r)$ のあいだの $f$ の変化は $nabla f dot dif bold(r)$ でした。力 $bold(F)$ が小さな変位のあいだにする仕事も、内積 $bold(F) dot dif bold(r)$ です（第2節）。

  次の節では、曲がった道に沿って動くあいだに力がする仕事を、この小さな仕事を足し合わせて求める方法（線積分）を学びます。
]
]
