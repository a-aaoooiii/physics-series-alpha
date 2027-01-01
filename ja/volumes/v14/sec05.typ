#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：単振動（m = 1、ω = 1.25、E = 1.5）を、正準変換 q = √(2P/(mω)) sin Q、p = √(2mωP) cos Q で見る。
// (a) (q, p) の平面：楕円（横の半径 √(2E)/ω ≈ 1.386、縦の半径 √(2E) ≈ 1.732）の上に、時刻を 1/12 周期ずつ進めた点。
// (b) (Q, P) の平面：P = E/ω = 1.2 の水平な線の上に、同じ点が Q = π/6 ずつ等間隔に並ぶ。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.85
  let st = (paint: c.sub, thickness: 0.5pt)
  let a = calc.sqrt(3.0) / 1.25
  let b = calc.sqrt(3.0)
  // (a)
  line((-1.75 * s, 0), (2.05 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.05 * s), (0, 2.25 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.1 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, 2.3 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  curve(u => (a * calc.sin(u) * s, b * calc.cos(u) * s), 0, 2 * calc.pi, n: 120, stroke: (paint: c.blue, thickness: 1pt))
  for k in range(12) {
    let u = k * calc.pi / 6
    circle((a * calc.sin(u) * s, b * calc.cos(u) * s), radius: 0.055, fill: c.orange, stroke: none)
  }
  arr((0.12 * s, b * s + 0.15), (0.5 * s, b * s + 0.1), color: c.blue, w: 1pt, s: 0.5)
  content((0, -2.45 * s), anchor: "north", lab(size: 8.5pt)[(a) $(q, p)$ の平面])
  // (b)
  let ox = 3.4
  let sq = 0.55
  line((ox - 0.2, 0), (ox + 2 * calc.pi * sq + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.25), (ox, 2.25 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 2 * calc.pi * sq + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Q$])
  content((ox, 2.3 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$P$])
  line((ox, 1.2 * s), (ox + 2 * calc.pi * sq, 1.2 * s), stroke: (paint: c.blue, thickness: 1pt))
  for k in range(13) {
    circle((ox + k * calc.pi / 6 * sq, 1.2 * s), radius: 0.055, fill: c.orange, stroke: none)
  }
  arr((ox + 1.6 * sq, 1.2 * s + 0.22), (ox + 2.4 * sq, 1.2 * s + 0.22), color: c.blue, w: 0.9pt, s: 0.5)
  line((ox + 2 * calc.pi * sq, -0.06), (ox + 2 * calc.pi * sq, 0.06), stroke: st)
  content((ox + 2 * calc.pi * sq, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 pi$])
  content((ox - 0.15, 1.2 * s), anchor: "east", lab(size: 8pt, fill: c.sub)[$E \/ omega$])
  content((ox + calc.pi * sq, -2.45 * s), anchor: "north", lab(size: 8.5pt)[(b) $(Q, P)$ の平面])
})

#opener(no: 5, title: [正準変換], subtitle: [座標と運動量を混ぜ合わせて、問題を解きやすい変数に取りかえる])

#goals(time: [80〜100分],
  [相空間の作用 $integral (sum_j p_j dot(q)_j - H) dif t$ を、$q$ と $p$ を別々にずらして停留させると、正準方程式が出ることを示せる],
  [新しい変数 $(Q, P)$ でも正準方程式の形が保たれる#strong[正準変換]を#strong[母関数]から作り、$K = H + partial F \/ partial t$ を導ける],
  [1自由度の変換が正準であることを、${Q, P} = 1$（ヤコビアンが1）で確かめられる],
)

#prereq[第1〜4節（ルジャンドル変換、正準方程式、相空間、ポアソン括弧）、第12巻第3・5節（変分の基本の議論、作用）、第5巻第7節（ヤコビアン）、第8巻第5節（行列式の積）、第4巻第7・10節（多変数の連鎖律、偏微分の順序交換の条件）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ラグランジアンでは、一般化座標を自由に選べました。中心力なら極座標を選ぶと、角が循環座標になり、問題がやさしくなりました。

ハミルトン形式では、変数は座標と運動量の $2 n$ 個あり、それらを混ぜ合わせた取りかえも考えられます。

たとえば単振動では、相空間の軌道は楕円でした（第3節）。楕円の「大きさ」と「楕円の上の位置」を新しい変数に選べば、大きさは一定で、位置は一定の速さで進むだけになりそうです。

ただし、どんな取りかえでもよいわけではありません。新しい変数でも正準方程式の形がそのまま使えるものでないと、ハミルトン形式の道具（ポアソン括弧、相空間の性質）が使えなくなります。

この節では、そのような取りかえ（#strong[正準変換]）を、1つの関数（#strong[母関数]）から作る方法と、変換が正準かどうかを確かめる方法を作ります。

次の第6節以降の道具は、すべてこの節の上に立っています。

#recall(src: [第1・2・4節、第12巻第3・5節、第5巻第7節、第8巻第5節、第4巻第10節])[
  - ルジャンドル変換（第1節）：$g = p x - f$ では $partial g \/ partial p = x$ です。
  - 変分の基本の議論（第12巻第3節）：両端で0のどんな関数 $eta(t)$ についても $integral_(t_1)^(t_2) A(t) eta(t) dif t = 0$ なら、$A(t) = 0$ です。
  - 作用（第12巻第5節）：$S = integral_(t_1)^(t_2) L dif t$ で、実際の運動では、両端を止めたずらし方に対して $S$ が停留します。
  - ヤコビアン（第5巻第7節）：変数 $(u, v)$ から $(x, y)$ への変換のヤコビアンは
    $ (partial (x, y)) / (partial (u, v)) = (partial x) / (partial u) (partial y) / (partial v) - (partial x) / (partial v) (partial y) / (partial u) $
    です。変換を2つ続けると、偏微分を並べた行列は、多変数の連鎖律（第4巻第7節）から2つの行列の積になります。行列式の積の性質（第8巻第5節）から、そのヤコビアンは、それぞれのヤコビアンの積です。
  - 偏微分の順序交換の条件（第4巻第10節）：$A dif x + B dif y$ がある関数の全微分なら $partial A \/ partial y = partial B \/ partial x$ です。考える範囲に穴がなければ、この条件から、$x$ と $y$ で順に積分してその関数を作れます（第4巻第10節の解説例「ポテンシャルエネルギーを見つける」と深追い注意）。
]

#part[相空間の作用]

#step(1, [$q$ と $p$ を別々にずらす])[
  第12巻の作用 $S = integral L dif t$ を、ハミルトニアン $H = sum_j p_j dot(q)_j - L$ で書き直すと
  $ S = integral_(t_1)^(t_2) (sum_(j = 1)^n p_j dot(q)_j - H(q, p, t)) dif t $
  です。この式では、$q_j (t)$ と $p_j (t)$ を、たがいに関係のない別々の関数とみます。これを#strong[相空間の作用]（phase-space action）と呼びます。

  両端の時刻で0になる関数 $eta_j (t)$、$zeta_j (t)$ を使って、$q_j -> q_j + epsilon eta_j$、$p_j -> p_j + epsilon zeta_j$ とずらし、$epsilon$ の1次の変わり方を計算すると
  $ delta S = epsilon integral_(t_1)^(t_2) sum_j (zeta_j dot(q)_j + p_j dot(eta)_j - (partial H) / (partial q_j) eta_j - (partial H) / (partial p_j) zeta_j) dif t $
  です。$p_j dot(eta)_j$ の項を部分積分すると、$eta_j$ が両端で0なので $-integral dot(p)_j eta_j dif t$ になり
  $ delta S = epsilon integral_(t_1)^(t_2) sum_j (zeta_j (dot(q)_j - (partial H) / (partial p_j)) - eta_j (dot(p)_j + (partial H) / (partial q_j))) dif t $
  です。どんな $eta_j$、$zeta_j$ でも0になるのは、変分の基本の議論から、2つのかっこの中がどちらも0のとき、つまり正準方程式が成り立つときです。

  $zeta_j$ には時間微分がつかず部分積分をしないので、$p$ のずれは両端で0でなくても同じ結論です。
]

#step(2, [時間微分の項を足しても、運動は変わらない])[
  相空間の作用の中身に、ある関数 $F(q, p, t)$ の時間微分 $upright(d) F \/ upright(d) t$ を足しても、作用は
  $ integral_(t_1)^(t_2) (dif F) / (dif t) dif t = F(t_2) - F(t_1) $
  だけ変わります。両端の $q$ と $p$ をどちらも止めてずらすので（ステップ1の結論は、このずらし方でも同じです）、この差は変わらず、停留の条件は同じです。

  つまり、作用の中身が時間微分の項だけ違っても、同じ運動を表します。
]

#part[正準変換と母関数]

#step(3, [新しい変数でも正準方程式が成り立つ条件])[
  新しい変数 $Q_j (q, p, t)$、$P_j (q, p, t)$ への取りかえを考えます。ある関数 $K(Q, P, t)$ と $F$ があって、どんな動き方についても
  $ sum_j p_j dot(q)_j - H = sum_j P_j dot(Q)_j - K + (dif F) / (dif t) $
  が成り立つとします。両端で $q$、$p$ を止めると、$Q$、$P$ も止まります。ステップ2から、左辺の作用の停留と、$sum_j P_j dot(Q)_j - K$ の作用の停留は同じ運動を表し、ステップ1を新しい変数に使うと、その運動は $dot(Q)_j = partial K \/ partial P_j$、$dot(P)_j = -partial K \/ partial Q_j$ に従います。
]

#definition(title: [定義　正準変換と母関数])[
  変数の取りかえ $(q, p) -> (Q, P)$ で、ステップ3の式が成り立つ関数 $K(Q, P, t)$ と $F$ があるとき、この取りかえを#strong[正準変換]（canonical transformation）と呼びます。

  新しい変数は、$K$ をハミルトニアンとする正準方程式に従います。この $F$ を#strong[母関数]（generating function）と呼びます。

  $Q$、$P$ は、新しい座標と運動量です（第13巻のネーターの保存量 $Q$ や基準座標とは別のものです）。
]

#step(4, [母関数 $F(q, Q, t)$ から変換を作る])[
  $F$ を、古い座標 $q$ と新しい座標 $Q$ と時刻の関数 $F(q, Q, t)$ とします。多変数の連鎖律から
  $ (dif F) / (dif t) = sum_j ((partial F) / (partial q_j) dot(q)_j + (partial F) / (partial Q_j) dot(Q)_j) + (partial F) / (partial t) $
  です。これをステップ3の式に入れ、$q$ と $Q$ を独立な変数とみて、$dot(q)_j$ の係数、$dot(Q)_j$ の係数、残りの項をそれぞれ比べると
  $ p_j = (partial F) / (partial q_j), quad P_j = -(partial F) / (partial Q_j), quad K = H + (partial F) / (partial t) $
  です。1つめの式を $Q$ について解き、2つめの式に入れると、$Q$ と $P$ が $q$ と $p$ で書けます。

  $F$ が時刻を含まなければ、$K$ は $H$ を新しい変数で書いたものです。
]

#example("read-7",title: [座標と運動量の入れかえ])[
  $F = q Q$（1自由度）では、$p = partial F \/ partial q = Q$、$P = -partial F \/ partial Q = -q$ です。新しい座標は古い運動量で、新しい運動量は、古い座標の符号を変えたものです。

  単振動 $H = p^2 \/ (2 m) + (1 \/ 2) k q^2$ は
  $ K = Q^2 / (2 m) + 1 / 2 k P^2 $
  で、同じ形のまま、座標と運動量の役目が入れかわります。ハミルトン形式では、どちらを「座標」と呼ぶかは、呼び方の問題にすぎません。
]

#step(5, [母関数 $F_2(q, P, t)$：ルジャンドル変換で取りかえる])[
  $Q = q$ のような変換は、$q$ と $Q$ を独立な変数に選べないので、$F(q, Q, t)$ では作れません。そこで、$F$ の変数 $Q$ を、第1節のルジャンドル変換で $P$ に取りかえます。

  傾きが $partial F \/ partial Q_j = -P_j$ なので、$g = p x - f$ の符号を変えた $F_2 = F + sum_j Q_j P_j$ とすると、$upright(d) F \/ upright(d) t = upright(d) F_2 \/ upright(d) t - sum_j (dot(Q)_j P_j + Q_j dot(P)_j)$ なので、ステップ3の式は
  $ sum_j p_j dot(q)_j - H = -sum_j Q_j dot(P)_j - K + (dif F_2) / (dif t) $
  です。$F_2$ を $q$、$P$、$t$ の関数とみて、ステップ4と同じように係数を比べると
  $ p_j = (partial F_2) / (partial q_j), quad Q_j = (partial F_2) / (partial P_j), quad K = H + (partial F_2) / (partial t) $
  です。たとえば $F_2 = sum_j q_j P_j$ では $p_j = P_j$、$Q_j = q_j$ で、何も変えない変換です。
]

#example("read-8",title: [単振動を解く変換])[
  単振動 $H = p^2 \/ (2 m) + (1 \/ 2) m omega^2 q^2$ に、母関数 $F = (1 \/ 2) m omega q^2 cot Q$ を使います。ステップ4から
  $ p = (partial F) / (partial q) = m omega q cot Q, quad P = -(partial F) / (partial Q) = (m omega q^2) / (2 sin^2 Q) $
  です（$upright(d) cot Q \/ upright(d) Q = -1 \/ sin^2 Q$）。2つめの式から $q = sqrt(2 P \/ (m omega)) sin Q$ で、1つめの式に入れると $p = sqrt(2 m omega P) cos Q$ です。$H$ に入れると
  $ K = H = (2 m omega P cos^2 Q) / (2 m) + 1 / 2 m omega^2 (2 P) / (m omega) sin^2 Q = omega P $
  です。正準方程式は $dot(Q) = partial K \/ partial P = omega$、$dot(P) = -partial K \/ partial Q = 0$ なので、$P$ は一定で、その値は $P = H \/ omega = E \/ omega$、$Q = omega t + Q_0$ です。したがって
  $ q = sqrt((2 E) / (m omega^2)) sin(omega t + Q_0) $
  で、運動方程式を解かずに、単振動の解が得られました。新しい変数では、$P$ が楕円の大きさ、$Q$ が楕円の上の位置を表し、$Q$ は一定の速さで進みます（図5.1）。
]

#zu("5.1", fig51, [単振動（$m = 1$、$omega = 1.25$、$E = 1.5$）を、#study-ref("read-8")[解説例「単振動を解く変換」]で見る。(a) $(q, p)$ の平面の楕円の上に、時刻を $1 \/ 12$ 周期ずつ進めた点（橙）。(b) $(Q, P)$ の平面では、同じ点が $P = E \/ omega$ の水平な線の上に、等しい間隔で並ぶ。])

#part[正準かどうかを確かめる]

#step(6, [1自由度では、ヤコビアンが1])[
  時刻を含まない母関数 $F(q, Q)$ で作った1自由度の変換で、$(q, Q)$ を変数とするヤコビアンを2つ計算します。

  $p = F_q$、$P = -F_Q$ です（$F_q = partial F \/ partial q$ などと書きます）。
  $ (partial (Q, P)) / (partial (q, Q)) = 0 dot (-F_(Q Q)) - 1 dot (-F_(Q q)) = F_(Q q), quad (partial (q, p)) / (partial (q, Q)) = 1 dot F_(q Q) - 0 dot F_(q q) = F_(q Q) $
  変数を $(q, Q) -> (q, p) -> (Q, P)$ と2回取りかえたヤコビアンは、それぞれのヤコビアンの積で、偏微分の順序交換から $F_(Q q) = F_(q Q)$ なので
  $ (partial (Q, P)) / (partial (q, p)) = (partial (Q, P)) / (partial (q, Q)) div (partial (q, p)) / (partial (q, Q)) = F_(Q q) / F_(q Q) = 1 $
  です。左辺は、$q$ と $p$ を変数として計算する ${Q, P}$ そのものです。

  逆に、${Q, P} = 1$ なら、同じ計算から $partial p \/ partial Q$（$q$ を止める）$= -partial P \/ partial q$（$Q$ を止める）です。これは、$p dif q - P dif Q$ がある関数 $F(q, Q)$ の全微分であるための条件（第4巻第10節）で、その $F$ が母関数になります。

  $q$ と $Q$ を独立に選べない変換でも、$p dif q - P dif Q$ を $q$ と $p$ で書けば、全微分であるための条件は同じく ${Q, P} = 1$ です。
]

#theorem(title: [1自由度の正準変換の判定])[
  時刻を含まない1自由度の変数の取りかえ $(q, p) -> (Q, P)$ が、$K = H$ の正準変換であるための条件は
  $ {Q, P} = (partial Q) / (partial q) (partial P) / (partial p) - (partial Q) / (partial p) (partial P) / (partial q) = 1 $
  です。これは、変換のヤコビアン $partial (Q, P) \/ partial (q, p)$ が1であることと同じです。自由度が $n$ なら、条件は ${Q_i, P_j} = delta_(i j)$、${Q_i, Q_j} = 0$、${P_i, P_j} = 0$ です。
]

#step(7, [正準変換は、ポアソン括弧を変えない])[
  1自由度で、2つの関数 $f$、$g$ のポアソン括弧は、ヤコビアン ${f, g} = partial (f, g) \/ partial (q, p)$ と同じ形です。ステップ6と同じく、ヤコビアンの積の性質から
  $ (partial (f, g)) / (partial (q, p)) = (partial (f, g)) / (partial (Q, P)) times (partial (Q, P)) / (partial (q, p)) $
  で、正準変換では最後のヤコビアンが1なので、$(q, p)$ で計算した括弧と $(Q, P)$ で計算した括弧は等しくなります。

  第4節の結果（$upright(d) f \/ upright(d) t = {f, H}$ など）は、どの正準変数で計算しても同じです。
]

#readeq[
  - #strong[意味]：${Q, P} = 1$ は、$(q, p)$ の平面を $(Q, P)$ の平面に移しても、小さな領域の面積が変わらないことです。
  - #strong[符号]：$Q = p$、$P = q$ では ${Q, P} = -1$ で、面積の大きさは同じでも向きが逆になり、正準変換ではありません。
  - #strong[単位]：${Q, P}$ は単位のない数で、$Q P$ は $q p$ と同じ単位（J·s）です。#study-ref("read-8")[解説例「単振動を解く変換」]の $Q$ は角、$P = E \/ omega$ は J·s です。
  - #strong[確かめ]：何も変えない $Q = q$、$P = p$ では ${Q, P} = 1$ で、#study-ref("read-7")[解説例「座標と運動量の入れかえ」]の入れかえ $Q = p$、$P = -q$ でも1です。
]

#misread[
  「どんな変数の取りかえでも、$H$ を新しい変数で書けば正準方程式が成り立つ」は誤りです。たとえば $Q = 2 q$、$P = p$ では、${Q, P} = 2$ で、正準変換ではありません。

  実際、$dot(Q) = 2 dot(q) = 2 partial H \/ partial p = 2 partial H \/ partial P$ で、正準方程式とは2倍だけ違います。$K = 2 H$ とすれば形はそろいますが、作用の中身 $P dot(Q) - K$ が2倍になり、ステップ3の式は成り立ちません。

  一方、$Q = 2 q$、$P = p \/ 2$ なら ${Q, P} = 1$ で、正準変換です。
]

#stuck[
  #qa(
    [母関数は、正準変換ごとに1つに決まるのですか。],
    [決まりません。時刻だけの関数を足しても、変換は同じです。また、同じ変換を、$F(q, Q)$ と $F_2(q, P)$ のように違う種類の母関数で作れることもあります（ステップ5は、その2つをルジャンドル変換でつないだものでした）。大切なのは、母関数から変換が作れることと、${Q, P} = 1$ で確かめられることです。],
  )
]

#summary[正準変換は、相空間の作用の中身を時間微分の項だけ変える変数の取りかえです。\ 母関数から作れ、1自由度では ${Q, P} = 1$ で判定できます。]

#exercise("E5-0", [目盛りを変え続ける],kind:[例題])[
自由な物体 $H=p^2 \/ (2m)$ に対し、母関数 $F_2(q,P,t)=upright(e)^(a t) q P$（$a>0$、単位は秒の逆数）を使います。新しい座標 $Q$、運動量 $P$ とハミルトニアン $K$ を求めてください。

$q=q_0>0$ に静止した物体の $Q$ は、正準方程式に従っていますか。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  1自由度の変換 $Q = q$、$P = p + q^2$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　${Q, P} = 1$ を確かめなさい。],
    [(2)　母関数 $F_2(q, P) = q P - q^3 \/ 3$ から、$p=partial F_2 \/ partial q$、$Q=partial F_2 \/ partial P$ でこの変換が作られることを確かめなさい。],
    [(3)　自由な物体 $H = p^2 \/ (2 m)$ を、新しい変数のハミルトニアン $K$ で書きなさい。],
  )
]

#exercise("s5.2", [5.2])[
  次の変換は正準変換ですか。${Q, P}$ を計算して答えなさい（(1)(2) では $q > 0$ とします）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$Q = q^2$、$P = p \/ (2 q)$],
    [(2)　$Q = q^2$、$P = p \/ q$],
    [(3)　$Q = p$、$P = -q$],
  )
]

#exercise("s5.3", [5.3])[
  一定の速度 $v$ で動く人から見た変数に取りかえる、時刻を含む次の母関数を考えます（物体の質量は $m$）。
  $ F_2 (q, P, t) = (q - v t)(P + m v) $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　母関数を $q$ と $P$ でそれぞれ偏微分して $p$ と $Q$ を求め、$P$ を $p$ で書きなさい。],
    [(2)　自由な物体 $H = p^2 \/ (2 m)$ について、$K = H + partial F_2 \/ partial t$ を $P$ で書きなさい。],
    [(3)　$K$ から正準方程式を書き、$Q$ と $P$ の動きの意味を答えなさい。],
  )
]

#exercise("s5.4", [5.4])[
  ばねの振動 $H = p^2 \/ (2 m) + (1 \/ 2) k q^2$ の作用 $integral_(t_1)^(t_2)(p dot(q)-H) dif t$ で、$q$ と $p$ を別々に $epsilon$ に比例する分だけずらします。$q$ は両端の時刻で固定します。作用が $epsilon$ の1次で変わらない条件から正準方程式を書き、$p$ のずれに両端の条件が要らない理由を答えなさい。
]

#deepdive[
  ステップ6の判定は、自由度が $n$ でも、変換のヤコビ行列 $M$（$2 n$ 行 $2 n$ 列）が $M^upright(T) Omega M = Omega$ を満たすこととまとめられます。

  $Omega$ は、$q$ と $p$ の組を入れかえて片方に $-1$ をかける行列です。この条件を満たす行列を「シンプレクティック行列」と呼び、その行列式は1です。

  時間を進める操作そのものも正準変換で、相空間の数値計算でこの性質を守る方法を、シンプレクティック積分と呼びます（第63巻第7節「常微分方程式の数値解法」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([相空間の作用の停留から、正準方程式を導ける], [ステップ1・2、確認問題5.4]),
  ([母関数から正準変換を作り、$K = H + partial F \/ partial t$ を導ける], [ステップ3〜5、正準変換と母関数の定義、#study-ref("read-7")[解説例「座標と運動量の入れかえ」]、#study-ref("read-8")[解説例「単振動を解く変換」]、図5.1、確認問題5.1(2)(3)・5.3]),
  ([1自由度の変換が正準かどうかを、${Q, P} = 1$ で確かめられる], [ステップ6・7、定理「1自由度の正準変換の判定」、よくある誤解、確認問題5.1(1)・5.2]),
)

#nextsec([第6節　リウヴィルの定理])[
  正準変換のヤコビアンは1でした。時間を少し進める操作も正準変換になっていて、相空間の点の集まりが運動とともに動くとき、その面積（体積）が変わりません。

  次の節では、このリウヴィルの定理を、短い時間の写像のヤコビアンから導きます。
]
]
