#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：斜めの座標（2本の軸のなす角 α = 60°）。基底 e1 = (1, 0)、e2 = (cos α, sin α)。
// ベクトル V（黒）の反変成分（軸に平行に分ける：V^1 e1 と V^2 e2、青）と、共変成分（軸への垂線の足：V_i = V·e_i、橙）。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.25
  let al = 60deg
  let e2 = (calc.cos(al), calc.sin(al))
  let V1 = 1.6
  let V2 = 1.2
  let V = (V1 + V2 * e2.at(0), V2 * e2.at(1))
  let S(p) = (p.at(0) * s, p.at(1) * s)
  // 軸
  line(S((-0.2, 0)), S((3.4, 0)), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(S((-0.1 * e2.at(0), -0.1 * e2.at(1))), S((2.3 * e2.at(0), 2.3 * e2.at(1))), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(S((3.45, 0)), anchor: "west", lab(size: 8pt, fill: c.sub)[$x^1$])
  content(S((2.35 * e2.at(0), 2.35 * e2.at(1))), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$x^2$])
  // 反変成分（平行四辺形）
  line(S((V1, 0)), S(V), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  line(S((V2 * e2.at(0), V2 * e2.at(1))), S(V), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  line(S((0, 0)), S((V1, 0)), stroke: 1.3pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.45))
  line(S((0, 0)), S((V2 * e2.at(0), V2 * e2.at(1))), stroke: 1.3pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.45))
  content(S((V1 / 2, -0.08)), anchor: "north", lab(size: 7.5pt, fill: c.blue)[$V^1 bold(e)_1$])
  content(S((V2 * e2.at(0) / 2 - 0.16, V2 * e2.at(1) / 2)), anchor: "east", lab(size: 7.5pt, fill: c.blue)[$V^2 bold(e)_2$])
  // 共変成分（垂線の足）
  let p1 = V.at(0) * 1 + V.at(1) * 0
  let p2 = V.at(0) * e2.at(0) + V.at(1) * e2.at(1)
  line(S(V), S((p1, 0)), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
  line(S(V), S((p2 * e2.at(0), p2 * e2.at(1))), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
  circle(S((p1, 0)), radius: 0.06, fill: c.orange, stroke: none)
  circle(S((p2 * e2.at(0), p2 * e2.at(1))), radius: 0.06, fill: c.orange, stroke: none)
  content(S((p1, -0.08)), anchor: "north", lab(size: 7.5pt, fill: c.orange)[$V_1$])
  content(S((p2 * e2.at(0) - 0.08, p2 * e2.at(1))), anchor: "east", lab(size: 7.5pt, fill: c.orange)[$V_2$])
  // V
  line(S((0, 0)), S(V), stroke: 1.5pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.5))
  content(S((V.at(0) + 0.08, V.at(1) + 0.05)), anchor: "south-west", lab(size: 8pt)[$bold(V)$])
})

// 図2.2：一定の角速度 Ω で回る座標で、止まっている点の g_tt / c² = −(1 − Ω²r²/c²)（横軸は Ωr/c）。
// Ωr/c = 1（光円柱）で 0 になり、その外では正。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 1.3
  let P(u, v) = (u * sx, v * sy)
  line(P(0, 0), P(1.65, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -1.2), P(0, 1.2), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(1.68, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Omega r slash c$])
  content((0.08, 1.2 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$g_(t t) slash c^2$])
  let pts = range(0, 61).map(i => { let u = i * 1.47 / 60; P(u, -(1 - u * u)) })
  line(..pts, stroke: 1.3pt + c.blue)
  line(P(1, -1.1), P(1, 1.1), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  content(P(0.97, 0.85), anchor: "east", lab(size: 7.5pt, fill: c.orange)[光円柱])
  for (u, t) in ((0.5, [0.5]), (1, [1]), (1.5, [1.5])) {
    line(P(u, 0), (u * sx, -0.07), stroke: 0.5pt + c.sub)
    if u == 1 { content((u * sx + 0.04, -0.05), anchor: "north-west", lab(size: 7.5pt, fill: c.sub)[#t]) } else { content((u * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#t]) }
  }
  line(P(0, -1), (-0.07, -1 * sy), stroke: 0.5pt + c.sub)
  content((-0.1, -1 * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$-1$])
  line(P(0, 1), (-0.07, 1 * sy), stroke: 0.5pt + c.sub)
  content((-0.1, 1 * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$1$])
})

#opener(no: 2, title: [計量テンソル], subtitle: [成分から長さと角度を測る道具])

#goals(time: [70〜90~分],
  [線要素から#strong[計量テンソル]を読みとり、$(0, 2)$#sym.wj;型のテンソルになることを示せる],
  [極座標・球座標・回る座標の計量を求め、ベクトルの長さと角度を計算できる],
  [計量とその逆行列で添字を上げ下げし、反変成分と共変成分を結べる],
)

#prereq[#box[第1節]（反変と共変、テンソル）、#box[第29巻]#sym.wj;#box[第6節]（ミンコフスキー計量、固有時）、#box[第16巻]#sym.wj;#box[第5節]（スケール因子）、#box[第5巻]#sym.wj;#box[第7節]（球座標）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]では、変位と勾配の成分の変わり方を決めましたが、成分から長さや角度を求める方法は、まだありません。

極座標の$V^phi = upright(d) phi slash upright(d) t$から速さを出すには、$r$をかける必要がありました。この節では、長さを測る規則を、どの座標でも使えるテンソル（計量テンソル）として入れます。

曲がった空間や重力のある時空は、この計量で表します。

#recall(src: [#box[第1節]、#box[第29巻]#sym.wj;#box[第6節]、#box[第16巻]#sym.wj;#box[第5節]、#box[第5巻]#sym.wj;#box[第7節]])[
  - 反変と共変（#box[第1節]）：反変ベクトルは$V'^i = (partial x'^i slash partial x^j) V^j$、共変ベクトルは$W'_i = (partial x^j slash partial x'^i) W_j$と変わり、$W_i V^i$は座標によりません。
  - ミンコフスキー計量（#box[第29巻]#sym.wj;#box[第6節]）：不変間隔は、$eta = op("diag")(-1, 1, 1, 1)$を使って$Delta s^2 = -(c Delta t)^2 + Delta x^2 + Delta y^2 + Delta z^2 = Delta bold(X)^upright(T) eta Delta bold(X)$です。物体の世界線の上では$dif s^2 < 0$で、その時計が測る固有時は$-(c dif tau)^2 = upright(d) s^2$から決まります。
  - スケール因子（#box[第16巻]#sym.wj;#box[第5節]）：直交曲線座標で$u_i$を少し変えたとき、点が動く距離は$h_i dif u_i$です。極座標では$h_r = 1$、$h_phi = r$、球座標では$h_r = 1$、$h_theta = r$、$h_phi = r sin theta$で、勾配の$u_i$の向きの成分は$(1 slash h_i) partial f slash partial u_i$です。
  - 球座標（#box[第5巻]#sym.wj;#box[第7節]）：$x = r sin theta cos phi$、$y = r sin theta sin phi$、$z = r cos theta$です。
]

#part[長さを測る規則]

#step(1, [長さの2~乗を成分で書く])[
  直交座標では、小さな変位の長さの2~乗は$dif s^2 = (dif x^1)^2 + dots.c + (dif x^n)^2 = delta_(i j) dif x^i dif x^j$です。別の座標$x'^k$に取りかえると、$dif x^i = (partial x^i slash partial x'^k) dif x'^k$なので
  $ dif s^2 = delta_(i j) (partial x^i) / (partial x'^k) (partial x^j) / (partial x'^l) dif x'^k dif x'^l = g'_(k l) dif x'^k dif x'^l $
  と書けます。平面の極座標では
  $ dif x = cos phi dif r - r sin phi dif phi, quad dif y = sin phi dif r + r cos phi dif phi $
  を2~乗して足すと
  $ dif s^2 = upright(d) r^2 + r^2 dif phi^2 $
  です。$g'_(r r) = 1$、$g'_(phi phi) = r^2$、$g'_(r phi) = 0$で、$phi$の目盛り1~つぶんの長さが$r$になることが、$g'_(phi phi) = r^2$に表れています。
]

#step(2, [計量はテンソル])[
  ある座標$x$で、線要素が$dif s^2 = g_(i j) dif x^i dif x^j$と書けているとします。$x'$に取りかえて$dif x^i = (partial x^i slash partial x'^k) dif x'^k$を入れると、同じ$dif s^2$が
  $ g'_(k l) = (partial x^i) / (partial x'^k) (partial x^j) / (partial x'^l) g_(i j) $
  で書けます。下の添字ごとに$partial x slash partial x'$が1~つずつかかるので、$g_(i j)$は$(0, 2)$#sym.wj;型のテンソルです。$dif x^i dif x^j$は$i$と$j$について対称なので、$g_(i j) = g_(j i)$としてかまいません。
]

#definition(title: [定義　計量テンソル])[
  線要素を$dif s^2 = g_(i j) dif x^i dif x^j$と表す、対称な$(0, 2)$#sym.wj;型のテンソル$g_(i j)$を、#strong[計量テンソル]（metric tensor）と呼びます。

  同じ点の反変ベクトル$U^i$、$V^i$の内積を$g_(i j) U^i V^j$、長さを$abs(V) = sqrt(g_(i j) V^i V^j)$とし、なす角$Theta$を$cos Theta = g_(i j) U^i V^j slash (abs(U) abs(V))$で決めます。
]

#readeq[
  - #strong[スケール因子とのつながり]：直交曲線座標では、計量は対角で$g_(i i) = h_i^2$です。球座標では$dif s^2 = upright(d) r^2 + r^2 dif theta^2 + r^2 sin^2 theta dif phi^2$です。
  - #strong[長さのある成分]：直交曲線座標では、#h(1.2pt)$sqrt(g_(i i)) V^i$（$i$について和をとらない）が、その向きの長さのある成分です。極座標の円運動では$sqrt(g_(phi phi)) V^phi = r omega$で、速さになります。
]

#step(3, [斜めの座標と、共変成分の意味])[
  2~本の軸が角$alpha$で交わる平面の座標$x = x^1 + x^2 cos alpha$、$y = x^2 sin alpha$を考えます。軸の向きの基底$bold(e)_1 = (1, 0)$、$bold(e)_2 = (cos alpha, sin alpha)$を使うと、$dif bold(r) = bold(e)_i dif x^i$なので、$g_(i j) = bold(e)_i dot bold(e)_j$で
  $ g_(1 1) = g_(2 2) = 1, quad g_(1 2) = cos alpha $
  です。ベクトル$bold(V) = V^i bold(e)_i$の反変成分$V^i$は、軸に平行に分けたときの係数です。一方、$g_(i j) V^j = bold(e)_i dot bold(V)$は、$bold(V)$を軸の上に垂直に落とした長さです（図2.1）。
]

#zu("2.1", fig21, [2~本の軸が$60 degree$で交わる座標。ベクトル$bold(V)$の反変成分（青）は軸に平行に分けた係数、共変成分$V_i = bold(e)_i dot bold(V)$（橙）は軸への垂線の足までの長さ。直交する軸では、2~つは一致する。])

#part[添字の上げ下げ]

#step(4, [計量で添字を下げる・上げる])[
  反変ベクトル$V^j$から、$V_i = g_(i j) V^j$を作ります。これは共変ベクトルとして変わります（確認問題2.2）。

  逆に戻すには、行列$g_(i j)$の逆行列の成分$g^(i j)$（$g^(i j) g_(j k) = delta^i_k$）を使って、$V^i = g^(i j) V_j$とします。$g^(i j)$は$(2, 0)$#sym.wj;型のテンソルです（$(partial x'^i slash partial x^k)(partial x'^j slash partial x^l) g^(k l)$に$g'_(j m)$をかけて$j$で足すと$delta^i_m$になるので、これが$g'^(i j)$です）。

  内積は$g_(i j) U^i V^j = U_j V^j$と書けます。斜めの座標では、図2.1のとおり、反変成分と共変成分が違う数になります。
]

#example("read-2",split:false,title: [極座標の勾配])[
  極座標では$g_(i j) = op("diag")(1, r^2)$、$g^(i j) = op("diag")(1, 1 slash r^2)$です。関数$f$の勾配の共変成分$partial_i f$の添字を上げると
  $ (nabla f)^r = (partial f) / (partial r), quad (nabla f)^phi = 1 / r^2 (partial f) / (partial phi) $
  です。長さのある成分は、#h(1.2pt)$sqrt(g_(phi phi)) (nabla f)^phi = (1 slash r) partial f slash partial phi$で、#box[第16巻]の曲線座標の勾配の式と一致します。添字の上げ下げと長さのある成分を区別すれば、どの直交曲線座標の勾配の式も、同じ規則から出てきます（発散は#box[第5節]で作ります）。
]

#step(5, [時空の計量と、回る座標])[
  時空の慣性系の座標では、$dif s^2 = eta_(mu nu) dif x^mu dif x^nu$で、計量は$eta$です。同じ時空を、$z$#sym.wj;軸のまわりに一定の角速度$Omega$で回る座標（円筒座標の角$phi' = phi - Omega t$）で表すと、$dif phi = upright(d) phi' + Omega dif t$から
  $ dif s^2 = -(c^2 - Omega^2 r^2) dif t^2 + 2 Omega r^2 dif phi' dif t + dif r^2 + r^2 dif phi'^2 + dif z^2 $
  です（$r$は$z$#sym.wj;軸からの距離）。計量は対角でなく、$g_(t t) = -(c^2 - Omega^2 r^2)$は場所によって変わります。回る座標で止まっている点（$dif r = upright(d) phi' = upright(d) z = 0$）の固有時は$dif tau = sqrt(1 - Omega^2 r^2 slash c^2) dif t$で、速さ$Omega r$で動く時計の遅れと一致します。

  $Omega r = c$の円柱を光円柱（light cylinder）と呼び、その外の$Omega r > c$では$dif s^2 > 0$になって、止まっていることはできません（図2.2）。
]

#zu("2.2", fig22, [回る座標で止まっている点の$g_(t t) slash c^2 = -(1 - Omega^2 r^2 slash c^2)$。$Omega r = c$（光円柱）で0になり、その外では止まっていられない。])

#stuck[
  #qa(
    [$g^(i j)$は、$g_(i j)$の成分の逆数ですか。],
    [計量が対角のときだけです（極座標の$g^(phi phi) = 1 slash r^2$など）。対角でないときは、行列としての逆行列です。斜めの座標では$g^(1 1) = 1 slash sin^2 alpha$、$g^(1 2) = -cos alpha slash sin^2 alpha$で、どれも成分の逆数ではありません。],
  )
]

#misread[
  「計量の成分が場所によって変われば、空間は曲がっている」は誤りです。極座標の平面では$g_(phi phi) = r^2$が変わりますが、平面は曲がっていません。

  回る座標の時空も、慣性系で見れば平らです。曲がっているかどうかは、座標を取りかえても消せない量（#box[第7節]の曲率）で決まります。
]

#summary[計量テンソル$g_(i j)$は、どの座標でも$dif s^2 = g_(i j) dif x^i dif x^j$で長さを決めます。\ $g_(i j)$と逆行列$g^(i j)$で、添字を下げたり上げたりします。]

#exercise("E2-0", [等高線と直角に進む],kind:[例題])[
平面の座標$(u,v)$で線要素は
$ dif s^2=5 dif u^2+4 dif u dif v+upright(d) v^2 $
です。$f=u$が最も速く増える向きの単位ベクトルを反変成分で求め、等高線の接線と直交することを確かめてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  計量を求めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　球座標の計量$dif s^2 = upright(d) r^2 + r^2 dif theta^2 + r^2 sin^2 theta dif phi^2$を、$dif x$、$dif y$、$dif z$から導きなさい。],
    [(2)　(1)を使って、半径$a$の球面の上の、$theta = theta_0$の円（緯線）の長さを求めなさい。],
    [(3)　斜めの座標$x=x^1+x^2 cos alpha,y=x^2 sin alpha$で、$0<alpha<pi$とします。$x^1$の向きの単位の変位と$x^2$の向きの単位の変位のなす角が$alpha$になることを、計量から確かめなさい。],
  )
]

#exercise("s2.2", [2.2])[
  添字の上げ下げを確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$V_i = g_(i j) V^j$が共変ベクトルとして変わることを、$g_(i j)$と$V^j$の変わり方から示しなさい。],
    [(2)　極座標の点$(r, phi)$で、$V^r = 3$、$V^phi = 4 slash r$のベクトルの長さと、共変成分$V_r$、$V_phi$を求めなさい。],
    [(3)　長さ1の基底が$60 degree$で交わる座標で、$V^1 = 1$、$V^2 = 1$のベクトルの共変成分と長さを求め、$g^(i j)$で共変成分を上げると反変成分に戻ることを確かめなさい。],
  )
]

#exercise("s2.3", [2.3])[
  回る座標の時計を調べます。$c = 3.00 times 10^8$~#box[m/s]とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　慣性系の線要素$dif s^2=-c^2 dif t^2+dif r^2+r^2 dif phi^2+dif z^2$に、$dif phi = upright(d) phi' + Omega dif t$を入れ、一定の角速度$Omega$で回る座標の計量を求めなさい。],
    [(2)　地球の赤道（半径$6.38 times 10^6$~m、角速度$7.29 times 10^(-5)$~#box[rad/s]）に止まっている時計が、地球の中心の軸の上の時計にくらべて、1~日（$8.64 times 10^4$~s）に遅れる時間を、回転の効果だけで見積もりなさい（重力による効果は考えません）。],
    [(3)　周期約0.034~sで回るパルサー（かに星雲の中心の星）とともに回る座標で、光円柱の半径を求めなさい。],
  )
]

#deepdive[
  どの点でも、計量は適当な1~次の取りかえで、対角に$plus.minus 1$が並ぶ形にできます。並ぶ$-1$と$+1$の数は、取りかえ方によらず決まっています（計量の符号）。

  空間の計量はすべて$+1$、時空の計量は$(-, +, +, +)$です。重力のある時空の計量は、#box[第48巻]#sym.wj;#box[第3節]「曲がった時空」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([計量テンソルを線要素から読みとり、テンソルになることを示せる], [ステップ1・2、定義（計量テンソル）、よくある誤解、確認問題2.1(1)]),
  ([いろいろな座標の計量を求め、長さと角度を計算できる], [ステップ3・5、式を読む、図2.1・2.2、確認問題2.1(2)(3)・2.3]),
  ([計量で添字を上げ下げし、反変成分と共変成分を結べる], [ステップ4、#study-ref("read-2")[解説例「極座標の勾配」]、手が止まりやすいところ、確認問題2.2]),
)

#nextsec([第3節　曲面の幾何])[
  空間の中の曲面の上に、計量を作ります。球面や円柱の上で長さと面積を測り、曲面の上に住む人が、自分の面が平らかどうかを測る方法を考えます。
]
]
