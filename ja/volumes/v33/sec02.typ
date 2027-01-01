#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：4つの関数U、F、H、Gと、それぞれの変数・全微分。横の矢印は −TS、縦の矢印は +PV。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let card(p, name, dif) = {
    rect((p.at(0) - 1.9, p.at(1) - 0.55), (p.at(0) + 1.9, p.at(1) + 0.55), stroke: 0.9pt + c.blue, fill: c.blue-l, radius: 0.08)
    content((p.at(0), p.at(1) + 0.22), lab(size: 8.5pt)[#name])
    content((p.at(0), p.at(1) - 0.24), lab(size: 8pt)[#dif])
  }
  card((0, 2.2), [$U(S, V)$], [$dif U = T dif S - P dif V$])
  card((5.4, 2.2), [$F(T, V) = U - T S$], [$dif F = -S dif T - P dif V$])
  card((0, 0), [$H(S, P) = U + P V$], [$dif H = T dif S + V dif P$])
  card((5.4, 0), [$G(T, P) = H - T S$], [$dif G = -S dif T + V dif P$])
  arr((1.95, 2.2), (3.45, 2.2), color: c.orange)
  content((2.7, 2.4), anchor: "south", lab(size: 8pt, fill: c.orange)[$- T S$])
  arr((1.95, 0), (3.45, 0), color: c.orange)
  content((2.7, 0.2), anchor: "south", lab(size: 8pt, fill: c.orange)[$- T S$])
  arr((0, 1.6), (0, 0.6), color: c.green)
  content((0.1, 1.1), anchor: "west", lab(size: 8pt, fill: c.green)[$+ P V$])
  arr((5.4, 1.6), (5.4, 0.6), color: c.green)
  content((5.5, 1.1), anchor: "west", lab(size: 8pt, fill: c.green)[$+ P V$])
})

#opener(no: 2, title: [自由エネルギー], subtitle: [温度や圧力を変数にした関数を、ルジャンドル変換で作る])

#goals(time: [80〜100分],
  [ルジャンドル変換で、#strong[ヘルムホルツの自由エネルギー] $F$、#strong[エンタルピー] $H$、#strong[ギブスの自由エネルギー] $G$を作り、それぞれの全微分を書ける],
  [$F$と$H$の意味（温度一定で取り出せる仕事の上限、圧力一定で入る熱）を説明できる],
  [$G = mu n$と#strong[ギブス-デュエムの関係式]を導き、理想気体の$mu(T, P)$を求められる],
)

#prereq[第1節（化学ポテンシャル、示強変数、$U = T S - P V + mu n$）、第14巻第1節（ルジャンドル変換）、第32巻第3・4・8・9節（第一法則、熱容量、等温膨張、$Delta S >= integral upright(d)' Q slash T_"e"$）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

$U(S, V, n)$や$S(U, V, n)$からは、系の性質がすべてわかります。けれども、実験でエントロピーを一定に保つことはまずありません。

大きな熱源に接触させれば温度を、大気に接するピストンを使えば圧力を一定に保てます。実験で一定に保つ量を変数に選ぶと、全微分のどの項が消えるかがすぐに分かります。

第14巻では、変数を傾きに取り替える方法（ルジャンドル変換）で、力学のラグランジアンからハミルトニアンを作りました。

この節では、同じ方法で、$U$の変数$S$を温度$T$に、$V$を圧力$P$に取り替えます。

#recall(src: [第1節、第14巻第1節、第32巻第3・4・8・9節])[
  - 外からされた仕事を$W$とすると、第一法則は$Delta U=Q+W$です。一定量の理想気体の等温変化では$Delta U=0$、$Delta S=n R ln(V_2 slash V_1)$です。
  - 基本関係式と化学ポテンシャル（第1節）：物質量$n$も変わる系では、次の関係が成り立ちます。
    $ dif U = T dif S - P dif V + mu dif n $
    係数は偏微分で、$T = (partial U slash partial S)_(V, n)$、$P = -(partial U slash partial V)_(S, n)$、$mu = (partial U slash partial n)_(S, V)$です。示量性から、$U = T S - P V + mu n$です。
  - ルジャンドル変換（第14巻第1節）：関数$f(x, y)$の変数$x$を、傾き$p = (partial f slash partial x)_y$に取り替えた$g(p, y) = p x - f$では、$(partial g slash partial p)_y = x$、$(partial g slash partial y)_p = -(partial f slash partial y)_x$です（$f$が$x$について狭義に下に凸なら、$p$から$x$がただ1つに決まります）。
  - エントロピーと熱（第32巻第9節）：系が温度$T_"e"$の熱源から熱$upright(d)' Q$を受け取るとき、$Delta S >= integral upright(d)' Q slash T_"e"$です（可逆なら等号）。
]

#part[変数を取り替える]

#step(1, [エントロピーを、温度に取り替える])[
  $U(S, V, n)$の$S$についての傾きは$T$です。温めると温度が上がる（$C_V > 0$）ので、傾き$T$は$S$とともに増え、$U$は$S$について下に凸です。

  そこで$F = U - T S$を作ります。全微分は、積の微分から$dif (T S) = T dif S + S dif T$なので
  $ dif F = upright(d) U - T dif S - S dif T = -S dif T - P dif V + mu dif n $
  です。$T dif S$の項が消えて、$F$は$T$、$V$、$n$の関数になりました。係数を比べると
  $ S = -((partial F) / (partial T))_(V, n), quad P = -((partial F) / (partial V))_(T, n), quad mu = ((partial F) / (partial n))_(T, V) $
  です。第14巻の形$g = p x - f$にあてはめると、$x = S$、$p = T$、$g = T S - U$で、$F$はその符号を変えた$-g$です。熱力学では、$F$の減少が取り出せる仕事の上限になる（ステップ2）ように、この符号で使います。
]

#definition(title: [定義　ヘルムホルツの自由エネルギー])[
  $ F = U - T S $
  を、#strong[ヘルムホルツの自由エネルギー]（Helmholtz free energy）と呼びます。

  $T$、$V$、$n$の関数で、$dif F = -S dif T - P dif V + mu dif n$です。
]

#step(2, [温度一定で取り出せる仕事の上限])[
  温度$T$の熱源に触れさせたまま、系の状態を、温度が$T$の状態Aから、温度が$T$の状態Bへ変えます（途中は不可逆でもかまいません）。

  熱源から入る熱を$Q$とすると、第32巻の不等式から$Delta S >= Q slash T$、つまり$Q <= T Delta S$です。系が外にする仕事を$W'$とすると、第一法則$Delta U = Q + W$と$W = -W'$から$W' = Q - Delta U$なので
  $ W' <= T Delta S - Delta U = -(Delta U - T Delta S) = -Delta F $
  です（始めと終わりの温度が$T$なので、$Delta F = Delta U - T Delta S$）。温度一定の熱源のもとで系から取り出せる仕事は、$F$の減少$-Delta F$までで、等号は可逆な過程です。

  内部エネルギーのうち、仕事として「自由に」取り出せる分という意味で、自由エネルギーと呼びます。
]

#step(3, [体積を、圧力に取り替える])[
  $U$の$V$についての傾きは$-P$で、断熱圧縮で圧力が上がるので、$U$は$V$についても下に凸です。

  $V$を$P$に取り替えるには、$H = U + P V$を作ります。
  $ dif H = upright(d) U + P dif V + V dif P = T dif S + V dif P + mu dif n $
  で、$H$は$S$、$P$、$n$の関数です。圧力一定（$dif P = 0$）で物質量も一定なら、$dif H = T dif S$で、可逆なら入る熱に等しくなります。

  不可逆でも、外の圧力$P$が一定で始めと終わりの圧力も$P$なら、$Q = Delta U + P Delta V = Delta H$です（ほかの仕事がないとき）。
]

#definition(title: [定義　エンタルピー])[
  $ H = U + P V $
  を、#strong[エンタルピー]（enthalpy）と呼びます。$H$は$S$、$P$、$n$の関数で、全微分は$dif H = T dif S + V dif P + mu dif n$です。

  圧力一定のとき、系に入る熱は$Delta H$に等しいので、定圧熱容量（第32巻第4節）は$C_P = (partial H slash partial T)_(P, n)$です。
]

#block(breakable:false)[
#step(4, [温度と圧力の両方を取り替える])[
  $F$の$V$を、さらに$P$に取り替えます。$G = F + P V = U - T S + P V$とすると
  $ dif G = -S dif T + V dif P + mu dif n $
  で、$G$は$T$、$P$、$n$の関数です。実験で決めやすい温度と圧力が変数なので、化学や物質の相を調べるときに、いちばんよく使います（図2.1）。
]
]

#definition(title: [定義　ギブスの自由エネルギー])[
  $ G = U - T S + P V = H - T S $
  を、#strong[ギブスの自由エネルギー]（Gibbs free energy）と呼びます。

  $T$、$P$、$n$の関数で、$dif G = -S dif T + V dif P + mu dif n$です。
]

#zu("2.1", fig21, [4つの関数と、自然変数と全微分（どれにも$mu dif n$を足す）。$-T S$を足すと$S$が$T$に、$+P V$を足すと$V$が$P$に入れ替わる。])

#part[ギブスの自由エネルギーと化学ポテンシャル]

#step(5, [$G = mu n$と、示強変数の関係])[
  第1節の$U = T S - P V + mu n$を$G$の定義に入れると
  $ G = U - T S + P V = mu n $
  です。化学ポテンシャルは、1~molあたりのギブスの自由エネルギーです。$G = mu n$の全微分$dif G = mu dif n + n dif mu$と、ステップ4の$dif G$を比べると、$mu dif n$が打ち消し合って
  $ S dif T - V dif P + n dif mu = 0 $
  です。3つの示強変数$T$、$P$、$mu$は、自由には変えられません。$n$で割ると、1~molあたりのエントロピー$s = S slash n$と体積$v = V slash n$を使って、$dif mu = -s dif T + v dif P$です。
]

#theorem(title: [ギブス-デュエムの関係式])[
  一様な物質の系では、示強変数の変化の間に
  $ S dif T - V dif P + n dif mu = 0 $
  が成り立ちます。これを、#strong[ギブス-デュエムの関係式]（Gibbs-Duhem relation）と呼びます。
]

#readeq[
  - #strong[意味]：温度と圧力を決めると、化学ポテンシャルも決まります。1種類の物質の系で自由に決められる示強変数は、2つまでです。
  - #strong[確かめ]：温度を一定にすると$dif mu = v dif P$で、圧力を上げると化学ポテンシャルは上がります（$v > 0$）。
  - #strong[単位]　$s dif T$の単位はJ/molです。$v dif P$の単位も、1~Pa·m³が1~JなのでJ/molです。
]

#example("read-3",split:false,title: [圧力から求める理想気体の化学ポテンシャル])[
  理想気体では$v = R T slash P$です。温度を一定にしてギブス-デュエムの関係式を積分すると
  $ mu(T, P) - mu(T, P_0) = integral_(P_0)^P (R T) / P' dif P' = R T ln (P / P_0) $
  です。たとえば300~Kで、圧力を$1.0 times 10^5$~Paから$1.0 times 10^6$~Paに上げると
  $ Delta mu = 8.314 times 300 times ln 10 "J/mol" approx 5.7 times 10^3 "J/mol" $
  だけ化学ポテンシャルが上がります。第1節で見た「濃いほど$mu$が高い」と同じことを、圧力で言いかえた式です。
]

#stuck[
  #qa(
    [第14巻のルジャンドル変換は$g = p x - f$でした。$F = U - T S$は符号が逆ではありませんか。],
    [そのとおりで、$F$は第14巻の$g$に負の符号をつけたものです。符号を変えても、変数が$S$から$T$に入れ替わることと、偏微分で元の変数が出てくること（$S = -(partial F slash partial T)_(V, n)$）は同じです。熱力学では、$F$の減少が取り出せる仕事の上限になり（ステップ2）、$T$を0に近づけると$F$が$U$に近づくように、この符号を使います。],
  )
  #qa(
    [4つの関数のうち、どれを使えばよいのですか。],
    [実験で一定に保つ変数で選びます。温度と体積を決めるなら$F$、温度と圧力を決めるなら$G$、断熱して圧力を決めるなら$H$です。どれを使っても、偏微分ですべての量が求まります。],
  )
]

#misread[
  「エンタルピーは、系がもっている熱の量」は誤りです。$H = U + P V$は状態量ですが、熱は状態量ではありません（第32巻第3節）。

  圧力一定で、外からされる仕事が$-P dif V$だけのときに限って、入る熱が$Delta H$に等しくなります。
]

#summary[$F = U - T S$、$H = U + P V$、$G = U - T S + P V$で、変数を$T$や$P$に取り替えます。\ $G = mu n$から、ギブス-デュエムの関係式$S dif T - V dif P + n dif mu = 0$が出ます。]

#exercise("E2-0", [圧力を上げるときの自由エネルギー],kind:[例題])[
純粋な液体2.0~molを一定温度で0.10~MPaから5.10~MPaまで加圧します。モル体積を一定の18~cm³/molとみなして、化学ポテンシャルとギブスの自由エネルギーの変化を求めてください。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$dif G = -S dif T + V dif P + mu dif n$から、$S$、$V$、$mu$を$G$の偏微分で書きなさい。],
    [(2)　$H = G + T S$を使って、$H = G - T (partial G slash partial T)_(P, n)$を示しなさい。],
  )
]

#exercise("s2.2", [2.2])[
  1~molあたりの定積熱容量$c$が一定の理想気体では、$U = n c T$、$P V = n R T$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$H$を$n$と$T$で表し、$C_P = (partial H slash partial T)_(P, n) = n (c + R)$を示しなさい。],
    [(2)　空気1.0~mol（$c = 5 R slash 2$）を、圧力一定で10~K温めるのに必要な熱を、$Delta H$から求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  理想気体1.0~molを、300~Kの熱源に触れさせたまま、体積を$1.0 times 10^(-2)$~m³から$2.0 times 10^(-2)$~m³まで変えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$Delta F$を求め、取り出せる仕事の上限を答えなさい。],
    [(2)　同じ始めと終わりの間を、真空へ広げて移ると、外にする仕事は0です。これが、ステップ2の不等式と矛盾しないことを確かめなさい。],
    [(3)　この変化での$Delta mu$を求め、$G = mu n$から求めた$Delta G$を(1)の$Delta F$と比べなさい。],
  )
]

#deepdive[
  統計力学では、系がとりうる状態について和をとった量（分配関数）から、$F$が直接求まります。それを第36巻第2節「分配関数」で示します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$F$、$H$、$G$を作り、それぞれの全微分を書ける], [ステップ1・3・4、定義、図2.1、手が止まりやすいところ、確認問題2.1]),
  ([$F$と$H$の意味を説明できる], [第32巻第4・8節、本節ステップ2・3、定義（エンタルピー）、よくある誤解、確認問題2.2・2.3]),
  ([$G = mu n$とギブス-デュエムの関係式を導き、理想気体の$mu(T, P)$を求められる], [ステップ5、定理、式を読む、#study-ref("read-3")[解説例「圧力から求める理想気体の化学ポテンシャル」]、確認問題2.3]),
)

#nextsec([第3節　マクスウェルの関係式])[
  自由エネルギーの2回の偏微分の順序を入れ替えて、測りやすい量と測りにくい量を結ぶ関係を作ります。
]
]
