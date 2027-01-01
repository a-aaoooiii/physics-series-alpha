#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：軸 n のまわりに、小さな角 ε だけ回す。点 r は、n と r の両方に垂直な向きに ε n × r だけ動く。
// 動く量の大きさは ε × (軸からの距離)
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 斜めから見た図：軸 n は上向き、点 r の描く円は横長の楕円
  let k = 0.3
  let R = 2.3
  let h = 1.2
  let P(a) = (R * calc.cos(a), h + k * R * calc.sin(a))
  // 軸
  line((0, -0.3), (0, 2.35), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arr((0, 2.2), (0, 2.85), color: c.green, w: 1.1pt)
  content((0.1, 2.75), anchor: "west", lab(size: 8.5pt, fill: c.green)[$bold(n)$])
  // 点の描く円
  line(..range(0, 73).map(i => P(360deg * i / 72)), stroke: (paint: c.line, thickness: 0.7pt))
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.1, -0.05), anchor: "east", lab(size: 8pt)[O])
  // 位置ベクトル r（O から P(a0)）
  let a0 = -40deg
  let p0 = P(a0)
  arr((0, 0), p0, color: c.blue, w: 1.1pt)
  content((p0.at(0) * 0.6 + 0.1, p0.at(1) * 0.6 - 0.08), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$bold(r)$])
  // ずれ ε n × r（円の接線の向き）
  let tx = -R * calc.sin(a0)
  let ty = k * R * calc.cos(a0)
  let tn = calc.sqrt(tx * tx + ty * ty)
  arr(p0, (p0.at(0) + 0.8 * tx / tn, p0.at(1) + 0.8 * ty / tn), color: c.red, w: 1.1pt)
  content((p0.at(0) + 0.82 * tx / tn + 0.08, p0.at(1) + 0.82 * ty / tn - 0.02), anchor: "west", lab(size: 8.5pt, fill: c.red)[$epsilon bold(n) times bold(r)$])
  // 軸からの距離
  line((0, h), p0, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((0.12, h + 0.03), anchor: "south-west", lab(size: 8pt, fill: c.sub)[軸からの距離])
})

// 図2.2：時刻とともにずらす量が増える変換 x → x + εt。横軸が時刻 t、縦軸が位置 x。
// もとの重心の動き（青）と、変換したあとの動き（橙の破線）。2本の差は εt で、時刻に比例して開く
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  xy-axes(x0: 0, x1: 4.4, y0: 0, y1: 3.0, xl: [$t$], yl: [$x$])
  let f(t) = 0.6 + 0.35 * t
  let g(t) = f(t) + 0.28 * t
  fplot(f, 0, 4.2, stroke: (paint: c.blue, thickness: 1.1pt))
  fplot(g, 0, 4.2, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  let tt = 3.4
  line((tt, f(tt)), (tt, g(tt)), stroke: (paint: c.red, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((tt + 0.1, (f(tt) + g(tt)) / 2), anchor: "west", lab(size: 8pt, fill: c.red)[$epsilon t$])
  content((4.25, f(4.2)), anchor: "west", lab(size: 8pt, fill: c.blue)[$X(t)$])
  content((4.25, g(4.2)), anchor: "west", lab(size: 8pt, fill: c.orange)[$X(t) + epsilon t$])
})

#opener(no: 2, title: [ネーターの定理], subtitle: [変換をほんの少し行ったときの変わり方から、保存量の式を作る])

#goals(time: [80〜100分],
  [座標をほんの少しだけずらす変換（#strong[微小変換]）で、ラグランジアンの1次の変わり方を計算できる],
  [対称性から保存量 $Q = sum_j p_j xi_j$ が出ること（#strong[ネーターの定理]）を導き、運動量と角運動量の保存に使える],
  [ラグランジアンが時間微分の形の量だけ変わる場合に定理を広げ、重心が一定の速度で動くことを導ける],
)

#prereq[第1節（対称性）、第12巻第2・6・7節（変分、ラグランジュ方程式、一般化運動量）、第4巻第3・7節（スカラー三重積、多変数の1次の近似）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節では、対称性の変換が1つの座標のずれになるように、座標をそのつど選び直しました。2つの物体なら重心と相対位置、中心力なら極座標です。

けれども、物体が3つ以上あったり、平行移動と回転を組み合わせた変換だったりすると、そのような座標を探すのは大変です。

じつは、座標を選び直す必要はありません。変換をほんの少しだけ行ったとき、ラグランジアンがどう変わるかを1次の近似で計算すれば、保存される量の式が、もとの座標のまま、機械的に作れます。

これが、数学者エミー・ネーターが1918年に示した#strong[ネーターの定理]（Noether#"'"s theorem）です。

第12巻第2節で、関数を少しずらしたときの汎関数の変わり方（変分）を計算しました。この節の計算は、それとよく似ています。

#recall(src: [第1節、第12巻第2・6・7節、第4巻第3・7節])[
  - 対称性（第1節）：一般化座標を、連続的に変えられる数を含む規則で取りかえても、どんな $q_j$、$dot(q)_j$ に対してもラグランジアンの値が変わらないとき、その変換を対称性と呼びます。
  - 変分（第12巻第2節）：関数 $y(x)$ を $y + epsilon eta$ にずらし、$epsilon$ の1次の近似でとった変わり方を変分と呼びました。
  - 多変数の1次の近似（第4巻第7節）：変数を少しずつ変えたときの関数の変わり方は、各変数の偏微分に、その変数の変わった量をかけて足したものです（$Delta f approx (partial f \/ partial x) Delta x + (partial f \/ partial y) Delta y$）。
  - ラグランジュ方程式（第12巻第6・7節）：一般化運動量 $p_j = partial L \/ partial dot(q)_j$ を使うと、運動は $dot(p)_j = partial L \/ partial q_j$ を満たします。
  - スカラー三重積（第4巻第3節）：$bold(a) dot (bold(b) times bold(c)) = bold(b) dot (bold(c) times bold(a)) = bold(c) dot (bold(a) times bold(b))$ です。
]

#part[微小変換]

#step(1, [変換を、ほんの少しだけ行う])[
  第1節の変換は、ずらす量や回す角のような、連続的に変えられる数を1つ含んでいました。この数を小さな $epsilon$ にとると、各座標の変わる量は、$epsilon$ の1次の近似で、$epsilon$ に比例します。
  - 2つの物体を $epsilon$ ずらす：$x_1 -> x_1 + epsilon$、$x_2 -> x_2 + epsilon$ で、どちらの座標も $epsilon$ の1~倍だけ変わります。
  - 平面の点を角 $epsilon$ だけ回す：$cos epsilon approx 1$、$sin epsilon approx epsilon$ なので、第1節ステップ4の回転は
    $ x -> x cos epsilon - y sin epsilon approx x - epsilon y, quad y -> x sin epsilon + y cos epsilon approx y + epsilon x $
    で、$x$ は $epsilon$ の $(-y)$ 倍、$y$ は $epsilon$ の $x$ 倍だけ変わります。
  一般に、座標 $q_j$ の変わる量を $epsilon xi_j$ と書きます。$xi_j$（グザイ）は、変換で決まる、座標（と時刻）の関数です。

  上の回転では $xi_x = -y$、$xi_y = x$ です。
]

#definition(title: [定義　微小変換])[
  小さな数 $epsilon$ を使って一般化座標を次のように取りかえ、$epsilon$ の1次の項だけを残す変換を、#strong[微小変換]（infinitesimal transformation）と呼びます。
  $ q_j -> q_j + epsilon xi_j quad (j = 1, dots, n) $
  $xi_j$ は座標と時刻の関数で、変換の向きを表します。座標の変わる量 $epsilon xi_j$ を $delta q_j$ と書きます。
]

#step(2, [ラグランジアンの1次の変わり方])[
  物体の動き $q_j (t)$ に微小変換を行うと、新しい動きは $q_j (t) + epsilon xi_j$ です。$xi_j$ は動きに沿って時刻とともに変わるので、時刻で微分すると、速度は
  $ dot(q)_j -> dot(q)_j + epsilon dot(xi)_j $
  に変わります。ここで $dot(xi)_j$ は、$xi_j$ に動き $q_j (t)$ を入れて、時刻で微分したものです。回転の例では $dot(xi)_x = -dot(y)$、$dot(xi)_y = dot(x)$ です。

  座標と速度がこれだけ変わると、ラグランジアンは、多変数の1次の近似で
  $ delta L = epsilon sum_(j = 1)^n ((partial L) / (partial q_j) xi_j + (partial L) / (partial dot(q)_j) dot(xi)_j) $
  だけ変わります。第12巻第2節の変分と同じ計算ですが、ここでは $xi_j$ が両端で0である必要はなく、決まった変換の向きを表します。

  対称性の変換なら、どんな $q_j$、$dot(q)_j$ に対しても $delta L = 0$ です。
]

#part[ネーターの定理]

#step(3, [変わり方を、時間微分の形にする])[
  ここで初めて、$q_j (t)$ が実際の運動である（ラグランジュ方程式を満たす）ことを使います。$partial L \/ partial q_j = dot(p)_j$、$partial L \/ partial dot(q)_j = p_j$ を入れると
  $ delta L = epsilon sum_(j = 1)^n (dot(p)_j xi_j + p_j dot(xi)_j) = epsilon upright(d) / (upright(d) t) sum_(j = 1)^n p_j xi_j $
  です。最後は、積の微分 $upright(d)(p_j xi_j) \/ upright(d) t = dot(p)_j xi_j + p_j dot(xi)_j$ を逆に使いました。この計算は、$xi_j$ が速度を含んでいても、そのまま成り立ちます（第3節で使います）。

  実際の運動の上では、ラグランジアンの1次の変わり方は、量 $sum_j p_j xi_j$ の時間微分に $epsilon$ をかけたものです。

  変換が対称性なら、左辺は0なので、この量の時間微分は0です。
]

#theorem(title: [ネーターの定理])[
  微小変換 $q_j -> q_j + epsilon xi_j$ で、ラグランジアンの1次の変わり方 $delta L$ が、どんな $q_j$、$dot(q)_j$ に対しても0なら、
  $ Q = sum_(j = 1)^n p_j xi_j = sum_(j = 1)^n (partial L) / (partial dot(q)_j) xi_j $
  は運動のあいだ一定です。この $Q$ を、変換に対応する保存量と呼びます。
]

#readeq[
  - #strong[意味]：$Q$ は、一般化運動量を、変換の向き $xi_j$ で重みをつけて足したものです。「変換の向きの運動量」と読めます。
  - #strong[符号]：変換を逆向きにとる（$xi_j$ を $-xi_j$ にする）と、$Q$ の符号が変わるだけで、一定であることは変わりません。
  - #strong[単位]：$epsilon xi_j$ は $q_j$ と同じ単位です。平行移動で $epsilon$ を長さにとると、$xi_j$ は単位のない数で、$Q$ は運動量の単位 kg·m/s です。回転で $epsilon$ を角（単位のない数）にとると、$xi_j$ は長さで、$Q$ は角運動量の単位 kg·m²/s です。
  - #strong[確かめ]：変換が1つの座標 $q_k$ だけをずらすなら（$xi_k = 1$、ほかの $xi_j = 0$）、$Q = p_k$ で、第1節の循環座標の保存量に戻ります。
]

#misread[
  「$delta L = 0$ を確かめるには、運動方程式の解を入れる必要がある」は誤りです。対称性かどうかは、どんな $q_j$、$dot(q)_j$ に対しても $delta L = 0$ かどうかで、運動を解く前に決まります。

  運動方程式を使うのは、$delta L$ を $Q$ の時間微分の形に直すステップ3だけです。
]

#step(4, [平行移動：運動量の保存])[
  $N$ 個の物体（質量 $m_i$、位置 $bold(r)_i$）が、たがいの位置の差 $bold(r)_i - bold(r)_k$ だけで決まるポテンシャルエネルギーをもつとします。ラグランジアンは
  $ L = sum_(i = 1)^N 1 / 2 m_i |dot(bold(r))_i|^2 - U(bold(r)_1, dots, bold(r)_N) $
  です。すべての物体を、ある単位ベクトル $bold(n)$ の向きに $epsilon$ だけずらします。$delta bold(r)_i = epsilon bold(n)$ で、各物体の3つの座標の $xi$ は $bold(n)$ の成分です。

  $bold(n)$ は一定なので速度は変わらず、位置の差も変わらないので、$delta L = 0$ です。座標 $x_i$、$y_i$、$z_i$ に対応する一般化運動量は $m_i dot(x)_i$、$m_i dot(y)_i$、$m_i dot(z)_i$ なので
  $ Q = sum_(i = 1)^N m_i dot(bold(r))_i dot bold(n) = bold(P) dot bold(n) $
  です（$bold(P) = sum_i m_i dot(bold(r))_i$ は運動量の和）。どの向き $bold(n)$ でも一定なので、運動量の和 $bold(P)$ は保存されます。座標を重心と相対位置に選び直さずに、第1節ステップ3と同じ結論が出ました。
]

#step(5, [回転：角運動量の保存])[
  同じ物体の集まりを、原点を通り、単位ベクトル $bold(n)$ の向きの軸のまわりに、小さな角 $epsilon$ だけ回します（図2.1）。

  点 $bold(r)$ は、軸からの距離を半径とする円の上を、角 $epsilon$ だけ進みます。動く量の大きさは、$epsilon$ に軸からの距離 $|bold(n) times bold(r)|$ をかけたもので、向きは $bold(n)$ と $bold(r)$ の両方に垂直で、$bold(n)$ の先から見て反時計回りです。したがって
  $ delta bold(r)_i = epsilon bold(n) times bold(r)_i, quad delta dot(bold(r))_i = epsilon bold(n) times dot(bold(r))_i $
  です。$bold(n) = bold(e)_z$ なら $bold(n) times bold(r) = (-y, x, 0)$ で、ステップ1の平面の回転と同じです。

  - 運動エネルギー：$delta (|dot(bold(r))_i|^2) = 2 dot(bold(r))_i dot (epsilon bold(n) times dot(bold(r))_i) = 0$ です。$bold(n) times dot(bold(r))_i$ は $dot(bold(r))_i$ に垂直だからです。
  - ポテンシャルエネルギー：$U$ が物体どうしの距離だけで決まるとします。2つの物体の位置の差 $bold(d) = bold(r)_i - bold(r)_k$ について、同じように
    $ delta(|bold(d)|^2) = 2 bold(d) dot (epsilon bold(n) times bold(d)) = 0 $
    なので、距離は変わらず、$U$ も変わりません。

  したがって $delta L = 0$ で、スカラー三重積の入れかえを使うと
  $ Q = sum_(i = 1)^N m_i dot(bold(r))_i dot (bold(n) times bold(r)_i) = bold(n) dot sum_(i = 1)^N bold(r)_i times m_i dot(bold(r))_i $
  です。右辺は、角運動量の和の $bold(n)$ の向きの成分です。どの軸のまわりに回しても変わらない系では、角運動量の和が保存されます。
]

#zu("2.1", fig21, [原点 O を通る軸 $bold(n)$（緑）のまわりに、小さな角 $epsilon$ だけ回す。点 $bold(r)$（青）は、軸のまわりの円（灰）に沿って、$bold(n)$ と $bold(r)$ の両方に垂直な向きに $epsilon bold(n) times bold(r)$（赤）だけ動く。その大きさは、$epsilon$ に軸からの距離をかけたもの。])

#part[時間微分だけ変わるとき]

#step(6, [時刻とともにずらす変換])[
  ステップ4の物体の集まりに、すべての物体を $x$ の向きに $epsilon t$ だけずらす変換を行います（$delta x_i = epsilon t$）。

  ずらす量が時刻に比例して増えるので、全体に一定の速度 $epsilon$ を加えることにあたります（図2.2）。

  $xi_i = t$ で、$dot(xi)_i = 1$ です。位置の差は変わらないので $U$ は変わりませんが、運動エネルギーは
  $ delta (sum_i 1 / 2 m_i dot(x)_i^2) = sum_i m_i dot(x)_i epsilon = epsilon upright(d) / (upright(d) t) sum_i m_i x_i $
  だけ変わります。$delta L$ は0ではありませんが、ある量 $Lambda = sum_i m_i x_i$ の時間微分に $epsilon$ をかけた形です。

  このときも、保存量が作れます。ステップ3の計算は、変換が何であっても、実際の運動の上で $delta L = epsilon upright(d)(sum_j p_j xi_j) \/ upright(d) t$ でした。

  これと $delta L = epsilon upright(d) Lambda \/ upright(d) t$ を比べると、$sum_j p_j xi_j - Lambda$ の時間微分は0です。いまの例では
  $ Q = sum_i m_i dot(x)_i t - sum_i m_i x_i = P_x t - M X $
  が一定です（$P_x$ は運動量の和の $x$ 成分、$M$ は全質量、$X$ は重心の $x$ 座標）。$P_x$ も一定なので、$X = (P_x t - Q) \/ M$ で、#strong[重心は一定の速度 $P_x \/ M$ で動きます]。
]

#zu("2.2", fig22, [時刻とともにずらす量が増える変換。重心のもとの動き $X(t)$（青）と、変換したあとの動き（橙の破線）の差は $epsilon t$ で、時刻に比例して開く。全体に一定の速度 $epsilon$ を加えたことにあたる。])

#theorem(title: [ネーターの定理（時間微分の項があるとき）])[
  微小変換 $q_j -> q_j + epsilon xi_j$ で、どんな動きに対しても、ラグランジアンの1次の変わり方が、ある座標・速度・時刻の関数 $Lambda$ の時間微分に $epsilon$ をかけた形 $delta L = epsilon upright(d) Lambda \/ upright(d) t$ になるなら、$Q = sum_j p_j xi_j - Lambda$ は運動のあいだ一定です。
]

#stuck[
  #qa(
    [$Q = P_x t - M X$ は時刻 $t$ を含むのに、一定なのですか。],
    [$Q$ は、座標・速度・時刻の関数で、運動に沿って入れた値が変わらない、という意味で一定です。式の形に $t$ が入っていても、$X$ が $t$ に比例して増える分と打ち消し合います。$t = 0$ では $Q = -M X(0)$ なので、$Q$ は、はじめの重心の位置を表しています。],
  )
  #qa(
    [$epsilon$ の1次だけで、本当によいのですか。],
    [有限の大きさの対称性の変換は、小さな変換をくり返したものです。どの大きさの変換でも $L$ が変わらないなら、とくに1次の変わり方 $delta L$ も0です。保存量を作るのに必要なのは、この1次の変わり方だけです。],
  )
]

#summary[微小変換 $q_j -> q_j + epsilon xi_j$ で $L$ が変わらないなら、$Q = sum_j p_j xi_j$ は一定です。\ $L$ が $epsilon upright(d) Lambda \/ upright(d) t$ だけ変わるなら、$sum_j p_j xi_j - Lambda$ が一定です。]

#part[確認問題]

#exercise("s2.1", [2.1])[
  ねじのようにらせん状に巻いた針金のまわりを動く、質量 $m$ の物体を考えます。円筒座標 $(s, phi, z)$ で、ポテンシャルエネルギーが $s$ と $phi - z \/ b$ だけの関数 $U(s, phi - z \/ b)$（第2変数について周期 $2 pi$）のとき、ラグランジアンは次の式です（$b$ は正の定数で、長さの単位をもちます）。
  $ L = 1 / 2 m (dot(s)^2 + s^2 dot(phi)^2 + dot(z)^2) - U(s, phi - z \/ b) $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　微小変換 $phi -> phi + epsilon$、$z -> z + epsilon b$ で、$delta L = 0$ であることを示しなさい。],
    [(2)　この対称性に対応する保存量を求めなさい。],
    [(3)　$U$ を2つめの変数で微分したものを $U_2$ と書きます。$p_phi$ と $p_z$ の時間微分をそれぞれ求め、どちらも一定とは限らないが、(2) の組み合わせは一定であることを確かめなさい。],
  )
]

#exercise("s2.2", [2.2])[
  平面のばねの振動子で、ばね定数が向きによって違う場合を考えます。
  $ L = 1 / 2 m (dot(x)^2 + dot(y)^2) - 1 / 2 k_1 x^2 - 1 / 2 k_2 y^2 $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　原点のまわりの微小な回転 $delta x = -epsilon y$、$delta y = epsilon x$ で、$delta L$ を求めなさい。],
    [(2)　この回転が対称性になるのは、$k_1$ と $k_2$ がどんな関係のときですか。そのときの保存量を答えなさい。],
    [(3)　$k_1 != k_2$ のとき、運動方程式を使って $upright(d) \/ upright(d) t [m (x dot(y) - y dot(x))]$ を求め、(1) の $delta L$ と $epsilon$ を除いて一致することを確かめなさい。],
  )
]

#exercise("s2.3", [2.3])[
  一様な重力のもとで、鉛直な向き（上向きに $z$）にだけ動く質量 $m$ の物体のラグランジアンは $L = (1 \/ 2) m dot(z)^2 - m g z$ です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　小さな速度 $epsilon$ を使う変換 $z -> z + epsilon t$ で、$epsilon$ の1次まで考えます。$delta L = epsilon upright(d) Lambda \/ upright(d) t$ となる関数 $Lambda(z, t)$ を、$Lambda(0,0)=0$ として求めなさい。],
    [(2)　対応する保存量 $Q$ を求めなさい。],
    [(3)　解 $z = z_0 + v_0 t - (1 \/ 2) g t^2$ を入れて、$Q$ が時刻によらないことを確かめ、その値を答えなさい。],
    [(4)　重力がない（$g = 0$）とき、$Q$ と $p_z$ が一定であることから、物体が一定の速度で動くことを導きなさい。],
  )
]

#deepdive[
  時刻を少しずらす変換に、この節の定理を使うとエネルギーの保存が出てきます（第3節「エネルギーの保存」）。

  ハミルトン形式では、保存量 $Q$ そのものが、変換を生み出すもの（生成子）としてはたらきます（第14巻第9節「回転の生成子」）。

  場の理論では、同じ定理が、場のエネルギーと運動量の流れ（エネルギー運動量テンソル）を、時刻と場所をずらす対称性から導きます（第31巻第8節「場のラグランジアン密度」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([微小変換で、ラグランジアンの1次の変わり方を計算できる], [ステップ1・2、微小変換の定義、確認問題2.2]),
  ([ネーターの定理を導き、平行移動と回転から運動量と角運動量の保存を導ける], [ステップ3〜5、図2.1、定理「ネーターの定理」、式を読む、よくある誤解、確認問題2.1・2.2]),
  ([$L$ が時間微分の形だけ変わる場合に定理を広げ、重心の等速運動を導ける], [ステップ6、図2.2、定理（時間微分の項があるとき）、手が止まりやすいところ、確認問題2.3]),
)

#nextsec([第3節　エネルギーの保存])[
  この節では、座標をずらしたり回したりする変換を考えました。けれども、もう1つ大切な変換があります。

  時刻そのものをずらす変換です。物理の法則が「いつ実験しても同じ」なら、何が保存されるのでしょうか。

  次の節では、第12巻の第一積分と同じ形の量（エネルギー関数）を作り、それがいつ力学的エネルギーと一致するかを調べます。
]
]
