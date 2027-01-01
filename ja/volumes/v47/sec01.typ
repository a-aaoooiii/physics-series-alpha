#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：平面の極座標。r = 1 と r = 2 の点（φ = 30°）で、座標を同じだけ（Δr = Δφ = 0.4）変えたときの変位。
// r を変えた変位（青）はどこでも同じ長さ、φ を変えた変位（橙）は r に比例して長い。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.55
  for rr in (1, 2) {
    arc((0, 0), start: 0deg, stop: 90deg, radius: rr * s, anchor: "origin", stroke: 0.4pt + c.line)
  }
  for ang in (0deg, 30deg, 60deg, 90deg) {
    line((0, 0), (3.4 * calc.cos(ang), 3.4 * calc.sin(ang)), stroke: 0.4pt + c.line)
  }
  line((-0.2, 0), (3.6, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 3.5), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.55), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let d = 0.4
  for rr in (1, 2) {
    let ph = 30deg
    let P = (rr * s * calc.cos(ph), rr * s * calc.sin(ph))
    circle(P, radius: 0.05, fill: c.ink, stroke: none)
    // r を Δr 変えた変位
    line(P, (P.at(0) + d * s * calc.cos(ph), P.at(1) + d * s * calc.sin(ph)), stroke: 1.2pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.45))
    // φ を Δφ 変えた変位（接線の向き、長さ r Δφ）
    line(P, (P.at(0) - rr * d * s * calc.sin(ph), P.at(1) + rr * d * s * calc.cos(ph)), stroke: 1.2pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.45))
  }
  content((1 * s * calc.cos(30deg) + 0.3, 1 * s * calc.sin(30deg) - 0.15), anchor: "north-west", lab(size: 7.5pt)[$r = 1$])
  content((2 * s * calc.cos(30deg) + 0.3, 2 * s * calc.sin(30deg) - 0.15), anchor: "north-west", lab(size: 7.5pt)[$r = 2$])
  line((4.2, 2.6), (4.6, 2.6), stroke: 1.2pt + c.blue)
  content((4.7, 2.6), anchor: "west", lab(size: 7.5pt, fill: c.blue)[$r$を$0.4$増やす])
  line((4.2, 2.2), (4.6, 2.2), stroke: 1.2pt + c.orange)
  content((4.7, 2.2), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$phi$を$0.4$増やす])
})

// 図1.2：目盛りを細かくした座標 x' = 2x（1~次元）。変位（青の矢印、長さ 2）の成分は x で 2、x' で 4（2倍）。
// 関数 f = x の等高線（緑の縦線、f が 1 ずつ）を横切る数は、x の1目盛りで 1、x' の1目盛りで 1/2（半分）。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.2
  for k in range(0, 5) {
    line((k * u, 1.25), (k * u, 1.95), stroke: 0.9pt + c.green)
    content((k * u, 2.02), anchor: "south", lab(size: 7.5pt, fill: c.green)[$f = #k$])
  }
  line((0.5 * u, 1.0), (2.5 * u, 1.0), stroke: 1.4pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.5))
  content((2.6 * u, 1.0), anchor: "west", lab(size: 7.5pt, fill: c.blue)[変位（長さ2）])
  line((-0.2, 0.7), (4.9 * u, 0.7), stroke: 0.5pt + c.sub)
  for k in range(0, 5) {
    line((k * u, 0.7), (k * u, 0.82), stroke: 0.6pt + c.ink)
    content((k * u, 0.62), anchor: "north", lab(size: 7.5pt)[#k])
  }
  content((4.95 * u, 0.7), anchor: "west", lab(size: 8pt)[$x$])
  line((-0.2, 0.0), (4.9 * u, 0.0), stroke: 0.5pt + c.sub)
  for k in range(0, 9) {
    line((k * u / 2, 0.0), (k * u / 2, 0.12), stroke: 0.6pt + c.ink)
    content((k * u / 2, -0.08), anchor: "north", lab(size: 7.5pt)[#k])
  }
  content((4.95 * u, 0.0), anchor: "west", lab(size: 8pt)[$x' = 2 x$])
})

#opener(no: 1, title: [テンソル], subtitle: [成分の変わり方で、量の種類を決める])

#goals(time: [70〜90~分],
  [一般の座標の取りかえで、#strong[反変]ベクトルと#strong[共変]ベクトルの成分の変わり方を導ける],
  [#strong[一般の座標変換のテンソル]を定義し、添字を組み合わせて変わらない量を作れる],
  [#box[第13巻]の2~階のテンソルと#box[第30巻]の4~元テンソルが、その特別な場合にあたると説明できる],
)

#prereq[#box[第13巻]#sym.wj;#box[第7節]（2~階のテンソル）、#box[第30巻]#sym.wj;#box[第1節]（4~元テンソル、添字の上げ下げ、和の規約）、#box[第31巻]#sym.wj;#box[第3節]（電磁場テンソル）、#box[第4巻]#sym.wj;#box[第7節]（多変数の連鎖律）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

一般相対論では、重力のある時空を、どんな座標で書いても同じ形になる式で表します。そのためには、直交座標の回転やローレンツ変換だけでなく、極座標のような曲がった座標への取りかえで、量の成分がどう変わるかを決めておく必要があります。

この節では、成分の変わり方で量の種類（反変・共変・テンソル）を定義し直し、どの座標でも成り立つ式の作り方を見ます。

#recall(src: [#box[第13巻]#sym.wj;#box[第7節]、#box[第30巻]#sym.wj;#box[第1節]、#box[第31巻]#sym.wj;#box[第3節]、#box[第4巻]#sym.wj;#box[第7節]])[
  - 2~階のテンソル（#box[第13巻]#sym.wj;#box[第7節]）：座標軸を回すと、ベクトルの成分は直交行列$R$で$bold(a)' = R bold(a)$と変わり、2~階のテンソルは$T' = R T R^upright(T)$と変わります。
  - 4~元テンソル（#box[第30巻]#sym.wj;#box[第1節]）：$A'^mu = Lambda^mu""_nu A^nu$と変わる量が4~元ベクトルで、4~元テンソルは添字ごとに$Lambda$が1~つずつかかります。和の規約では、上と下に1~回ずつ出た添字について和をとります。$A_mu = eta_(mu nu) A^nu$で下げると、$A_mu B^mu$はどの慣性系でも同じ値です（$Lambda^upright(T) eta Lambda = eta$だから）。
  - 電磁場テンソル（#box[第31巻]#sym.wj;#box[第3節]）：$F^(mu nu) = partial^mu A^nu - partial^nu A^mu$は4~元テンソルで、$F^(0 i) = E_i slash c$、$F^(1 2) = B_z$、$F^(2 3) = B_x$、$F^(3 1) = B_y$です。
  - 多変数の連鎖律（#box[第4巻]#sym.wj;#box[第7節]）：$f(x, y)$の$x$、$y$が$u$、$v$の関数なら、$v$を止めて$u$で偏微分すると$partial f slash partial u = (partial f slash partial x)(partial x slash partial u) + (partial f slash partial y)(partial y slash partial u)$です。
]

#part[座標の取りかえ]

#step(1, [一般の座標の取りかえ])[
  $n$~次元の空間の点を、座標$x^1, dots, x^n$で表します。この巻では、ローマ文字の添字$i, j, k, l, m$は1から$n$まで動き、和の規約も、上と下に1~回ずつ出たローマ文字の添字について1から$n$まで足す約束に広げます（時空の0〜3はギリシャ文字です）。

  別の座標$x'^i$（「′」は新しい座標の印で、微分ではありません）を、もとの座標の関数$x'^i = x'^i (x^1, dots, x^n)$で決めます。

  たとえば平面の極座標は$x'^1 = r$、$x'^2 = phi$で、$x = r cos phi$、$y = r sin phi$です。小さな変位は、偏微分の連鎖律から
  $ dif x'^i = (partial x'^i) / (partial x^j) dif x^j $
  と変わります。逆の取りかえの偏微分と合わせると、連鎖律から
  $ (partial x'^i) / (partial x^k) (partial x^k) / (partial x'^j) = (partial x'^i) / (partial x'^j) = delta^i_j $
  です（$delta^i_j$は$i = j$で1、ほかで0）。2~つの偏微分の行列は、互いに逆行列です。回転やローレンツ変換と違い、この行列は点ごとに変わります。
]

#zu("1.1", fig11, [平面の極座標で、$r$と$phi$をそれぞれ0.4だけ増やしたときの変位（1~次の近似。$phi$を変えた変位は円の接線の向き）。$r$を変えた変位は、どこでも同じ長さだが、$phi$を変えた変位は$r$に比例して長くなる。])

#step(2, [変位と同じように変わる量])[
  時間$t$とともに動く点の座標の変化の割合$V^i = upright(d) x^i slash upright(d) t$は、$dif x'^i$の式を$dif t$で割ると
  $ V'^i = (partial x'^i) / (partial x^j) V^j $
  と変わります。極座標では$V'^1 = upright(d) r slash upright(d) t$、$V'^2 = upright(d) phi slash upright(d) t$です。2~つめは角速度で、$phi$の向きの速さ$r dif phi slash upright(d) t$ではありません（図1.1）。
]

#step(3, [勾配と同じように変わる量])[
  関数$f$の偏微分は、$f$を$x'^i$の関数とみて、連鎖律から
  $ (partial f) / (partial x'^i) = (partial x^j) / (partial x'^i) (partial f) / (partial x^j) $
  と変わります。勾配の成分にかける行列は、ステップ2の行列の逆行列を転置したものです。目盛りを半分の幅にすると、変位の成分は2~倍に、勾配の成分は半分になります（図1.2）。

  偏微分を$partial_i = partial slash partial x^i$と書き、添字を下につけます。
]

#zu("1.2", fig12, [目盛りを2~倍細かくした座標$x' = 2 x$。長さ2の変位の成分は、$x$では2、$x'$では4（2~倍）になる。$f = x$の等高線を横切る数（勾配の成分）は、$x$の1~目盛りあたり1、$x'$の1~目盛りあたり$1 slash 2$（半分）になる。])

#step(4, [組み合わせると変わらない])[
  変位と同じように変わる$V^i$と、勾配と同じように変わる$W_i$を、添字をそろえて足し合わせると
  $ W'_i V'^i = (partial x^j) / (partial x'^i) (partial x'^i) / (partial x^k) W_j V^k = delta^j_k W_j V^k = W_j V^j $
  で、どの座標でも同じ値です。たとえば$V^i partial_i f = upright(d) f slash upright(d) t$は、動く点で見た$f$の変化の割合で、座標の選び方によりません。
]

#definition(title: [定義　反変ベクトルと共変ベクトル])[
  座標を取りかえると、成分が
  $ V'^i = (partial x'^i) / (partial x^j) V^j $
  と変わる量を#strong[反変]ベクトル（contravariant vector）、成分が
  $ W'_i = (partial x^j) / (partial x'^i) W_j $
  と変わる量を#strong[共変]ベクトル（covariant vector）と呼びます。反変の成分は添字を上に、共変の成分は添字を下に書きます。
]

#part[テンソル]

#step(5, [添字が2~つ以上の量])[
  反変ベクトルの成分の積$V^i U^j$は、添字ごとに$partial x' slash partial x$が1~つずつかかって変わります。同じように、上の添字ごとに$partial x' slash partial x$、下の添字ごとに$partial x slash partial x'$が1~つずつかかる量を考えます。たとえば
  $ T'^i""_j = (partial x'^i) / (partial x^k) (partial x^l) / (partial x'^j) T^k""_l $
  です。$delta^i_j$をこの式に入れると$(partial x'^i slash partial x^k)(partial x^k slash partial x'^j) = delta^i_j$なので、$delta^i_j$はどの座標でも同じ成分をもつ量です。また、上と下の添字をそろえて足す（縮約する。contraction）$T^i""_i$は、ステップ4と同じ計算で、座標によらない数（スカラー）になります。
]

#definition(title: [定義　一般の座標変換のテンソル])[
  上の添字を$p$~個、下の添字を$q$~個もち、座標を取りかえると、上の添字ごとに$partial x'^i slash partial x^k$、下の添字ごとに$partial x^l slash partial x'^j$が1~つずつかかって変わる量を、$(p, q)$#sym.wj;型の#strong[一般の座標変換のテンソル]（tensor under general coordinate transformations）と呼びます。

  スカラーは$(0, 0)$#sym.wj;型、反変ベクトルは$(1, 0)$#sym.wj;型、共変ベクトルは$(0, 1)$#sym.wj;型です。
]

#readeq[
  - #strong[どの座標でも成り立つ式]：テンソルの成分がすべて0なら、変わり方の式から、ほかのどの座標でも0です。テンソルどうしの等式$A = B$は$A - B = 0$なので、1~つの座標で成り立てば、すべての座標で成り立ちます。一般相対論の式は、この形で書きます。
  - #strong[添字の数え方]：和をとる添字は上と下に1~回ずつ、自由な添字は両辺で同じ位置に現れます。この規則を守ってテンソルどうしを組み合わせれば、式の両辺は同じ種類のテンソルです（#h(1.2pt)$partial_j V^i$はテンソルではありません）。
]

#step(6, [これまでのテンソルとの関係])[
  座標軸の回転$x'^i = R_(i j) x^j$（$R$は一定の直交行列）では、#h(1.2pt)$partial x'^i slash partial x^j = R_(i j)$です。逆行列は転置なので、#h(1.2pt)$partial x^j slash partial x'^i = R_(i j)$も同じ行列になり、反変と共変の区別がなくなります。

  #box[第13巻]で添字を上下に分けなかったのは、このためです。ローレンツ変換$x'^mu = Lambda^mu""_nu x^nu$では、#h(1.2pt)$partial x'^mu slash partial x^nu = Lambda^mu""_nu$で、$A^mu$は反変、#h(1.2pt)$partial_mu f$や$A_mu = eta_(mu nu) A^nu$は共変です。

  4~元テンソルは、変わり方の行列を定数の$Lambda$に限った場合です。
]

#example("read-1",split:false,title: [一様なベクトルを極座標で表す])[
  直交座標の成分が$V^x = 1$、$V^y = 0$で、どこでも同じベクトルを、極座標で表します。$r = sqrt(x^2 + y^2)$、$phi = arctan(y slash x)$から
  $ (partial r) / (partial x) = cos phi, quad (partial r) / (partial y) = sin phi, quad (partial phi) / (partial x) = -(sin phi) / r, quad (partial phi) / (partial y) = (cos phi) / r $
  なので、反変成分は
  $ V^r = cos phi, quad V^phi = -(sin phi) / r $
  です。$f = x = r cos phi$の勾配の共変成分は、#h(1.2pt)$partial_r f = cos phi$、#h(1.2pt)$partial_phi f = -r sin phi$です。組み合わせると
  $ V^r partial_r f + V^phi partial_phi f = cos^2 phi + sin^2 phi = 1 $
  で、直交座標の$V^x partial_x f = 1$と同じです。一様なベクトルでも、極座標の成分は場所によって変わります。
]

#stuck[
  #qa(
    [なぜ、添字を上と下に分けて書くのですか。],
    [成分の変わり方が違うからです。上と下を1~つずつ組にして足すと、かかる行列が打ち消し合って、座標によらない数ができます（ステップ4）。テンソルどうしなら、添字の位置を見るだけで、どの組が座標によらないかがわかります。],
  )
]

#misread[
  「極座標の反変成分$V^phi$は、$phi$の向きの速さ」は誤りです。$V^phi = upright(d) phi slash upright(d) t$は角速度で、単位も速さと違います。

  $phi$の向きの速さは$r V^phi$です。成分の大きさと長さの関係は、#box[第2節]の計量テンソルで決まります。
]

#summary[反変ベクトルは変位と同じように、共変ベクトルは勾配と同じように変わります。\ 上と下の添字を組にして足すと、座標によらない量になります。]

#exercise("E1-0", [変位の一方の成分が消える座標],kind:[例題])[
直交座標で変位の成分を$(1,-2)$とし、$f=3x+y$とします。座標を$u=2x+y,v=y$に取りかえると、変位の反変成分と勾配の共変成分はそれぞれどうなりますか。

変位に沿った$f$の変化を、両方の座標で比べてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  直交座標$(x,y)$から極座標$(r,phi)$に取りかえます。$r>0$とし、もとの座標を$x^i$、新しい座標を$x'^i$と書きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$x = r cos phi$、$y = r sin phi$の偏微分$partial x^i slash partial x'^j$と逆向きの偏微分$partial x'^i slash partial x^j$を求め、2つの行列の積が単位行列になることを確かめなさい。],
    [(2)　半径$a$の円の上を角速度$omega$で回る点の速度の反変成分を、極座標と直交座標で求め、取りかえの式で結びつけなさい。],
    [(3)　$f = x^2 + y^2$の勾配の共変成分を極座標で求め、(2)の速度と組み合わせた値が0になることを確かめなさい。それは何を表していますか。],
  )
]

#exercise("s1.2", [1.2])[
  テンソルの性質を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$(1, 1)$#sym.wj;型のテンソルの$T^i""_i$が、座標によらないことを示しなさい。],
    [(2)　$(0, 2)$#sym.wj;型のテンソルが1~つの座標で$T_(i j) = T_(j i)$を満たせば、どの座標でも満たすことを示しなさい。],
    [(3)　直交座標で$(V^x,V^y)=(1,0)$の一様なベクトル場について、直交座標では$partial_j V^i$がすべて0なのに、極座標では一般に$partial_phi V^r != 0$となることを確かめなさい。このことから、#h(1.2pt)$partial_j V^i$がテンソルでないことを説明しなさい。],
  )
]

#exercise("s1.3", [1.3])[
  回転と4~元テンソルで確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　回転$x'^i = R_(i j) x^j$（$R$は一定の直交行列）では、$(0, 2)$#sym.wj;型のテンソルの変わり方が#box[第13巻]の$T' = R T R^upright(T)$になることを示しなさい。ローレンツ変換では、#h(1.2pt)$partial x^nu slash partial x'^mu$が$Lambda$の逆行列の成分$(Lambda^(-1))^nu""_mu$になることを示し、$A_mu$が共変ベクトルになることを確かめなさい。],
    [(2)　電磁場テンソルについて、$F_(mu nu) F^(mu nu) = 2 (B^2 - E^2 slash c^2)$を示しなさい。この量が慣性系によらない理由を答えなさい。],
    [(3)　$x$#sym.wj;軸の向きのローレンツ変換で、$F^(0 1) = E_x slash c$が変わらないことを、次の式から確かめなさい。
    $ F'^(0 1) = Lambda^0""_rho Lambda^1""_sigma F^(rho sigma) $],
  )
]

#deepdive[
  数学では、反変ベクトルを接ベクトル、共変ベクトルを1~形式（余接ベクトル）と呼び、座標によらない書き方$V = V^i partial_i$、$W = W_i dif x^i$を使います。

  $partial_i$と$dif x^i$が、それぞれの基底です。成分の変わり方は、基底の変わり方と打ち消し合うように決まっています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([反変ベクトルと共変ベクトルの成分の変わり方を導ける], [ステップ1〜4、図1.1・1.2、定義（反変ベクトルと共変ベクトル）、よくある誤解、確認問題1.1]),
  ([一般の座標変換のテンソルを定義し、変わらない量を作れる], [ステップ5、定義（一般の座標変換のテンソル）、式を読む、#study-ref("read-1")[解説例「一様なベクトルを極座標で表す」]、確認問題1.2]),
  ([2~階のテンソルと4~元テンソルが特別な場合にあたると説明できる], [ステップ6、手が止まりやすいところ、確認問題1.3]),
)

#nextsec([第2節　計量テンソル])[
  成分から長さと角度を求めるための量として、計量テンソルを入れます。極座標や球座標の線要素を計量で書き、添字の上げ下げを、一般の座標に広げます。
]
]
