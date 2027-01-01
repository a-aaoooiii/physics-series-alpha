#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：回転の群の既約表現の指標 χ_j (α) = Σ_{m=−j}^{j} cos(mα)（0 ≤ α ≤ 2π）。
// j = 1/2（青）、1（橙）、3/2（緑）。α = 0 で 2j + 1、α = 2π で (−1)^{2j}(2j + 1)。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 0.42
  let P(x, y) = (x * sx, y * sy)
  let chif(j2, a) = range(0, j2 + 1).map(k => calc.cos((k - j2 / 2) * a)).sum()
  let n = 120
  let curve(j2) = range(0, n + 1).map(i => { let a = i * 2 * calc.pi / n; (a, chif(j2, a)) })
  line(P(0, 0), P(6.6, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -4.6), P(0, 4.8), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  for k in (1, 2) {
    line(P(k * calc.pi, -4.6), P(k * calc.pi, 4.4), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
  content(P(6.7, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$alpha$])
  content((0.1, 4.8 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$chi_j (alpha)$])
  for (k, t) in ((0, $0$), (1, $pi$), (2, $2 pi$)) {
    content((k * calc.pi * sx, -4.6 * sy - 0.08), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  for y in (-4, -2, 2, 4) {
    line(P(0, y), (-0.08, y * sy), stroke: 0.5pt + c.sub)
    content((-0.12, y * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#y])
  }
  line(..curve(1).map(((a, b)) => P(a, b)), stroke: 1.2pt + c.blue)
  line(..curve(2).map(((a, b)) => P(a, b)), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line(..curve(3).map(((a, b)) => P(a, b)), stroke: (paint: c.green, thickness: 1.2pt, dash: "dash-dotted"))
  line((7.3, 1.6), (7.8, 1.6), stroke: 1.2pt + c.blue)
  content((7.9, 1.6), anchor: "west", lab(size: 7.5pt, fill: c.blue)[$j = 1 slash 2$])
  line((7.3, 1.2), (7.8, 1.2), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((7.9, 1.2), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$j = 1$])
  line((7.3, 0.8), (7.8, 0.8), stroke: (paint: c.green, thickness: 1.2pt, dash: "dash-dotted"))
  content((7.9, 0.8), anchor: "west", lab(size: 7.5pt, fill: c.green)[$j = 3 slash 2$])
})

// 図6.2：l = 2 の準位（5つの状態）が、正三角形の群の対称性しかない場所で、Γ1（1つ）と Γ3（2つ）2組の3つの準位に分かれる。
// 準位の順番と間隔は対称性だけでは決まらない（ここでの並びは一例）。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((0, 0), (1.6, 0), stroke: 1.4pt + c.blue)
  content((0.8, -0.18), anchor: "north", lab(size: 7.5pt)[回転の対称性])
  content((0.8, 0.15), anchor: "south", lab(size: 8pt)[$l = 2$（5つ）])
  let lv = ((0.95, [$Gamma_3$（2つ）]), (0.2, [$Gamma_1$（1つ）]), (-0.75, [$Gamma_3$（2つ）]))
  for (y, t) in lv {
    line((1.6, 0), (3.0, y), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    line((3.0, y), (4.6, y), stroke: 1.4pt + c.orange)
    content((4.7, y), anchor: "west", lab(size: 8pt)[#t])
  }
  content((3.8, -1.05), anchor: "north", lab(size: 7.5pt)[正三角形の群の対称性])
})

#opener(no: 6, title: [回転群の既約表現], subtitle: [角運動量の固有状態の組は、回転の群の既約表現になる])

#goals(time: [80〜100分],
  [$2 j + 1$~個の状態$|j, m chevron.r$が#strong[回転群の既約表現]をつくることを説明できる],
  [既約表現の指標$chi_j (alpha)$を求め、角運動量の合成の規則を指標で確かめられる],
  [対称性が正三角形の群に下がったとき、準位がどう分かれるかを指標で数えられる],
)

#prereq[#box[第3節]（指標、指標の表）、#box[第5節]（SO(3)とSU(2)）、#box[第41巻]#sym.wj;#box[第3節]（角運動量の固有値）、#box[第41巻]#sym.wj;#box[第10節]（回転演算子）、#box[第42巻]#sym.wj;#box[第5節]（角運動量の合成）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第2節]で、既約表現の次元が縮退の数になることを見ました。回転対称なハミルトニアンの準位が$2 l + 1$重に縮退するのは（#box[第41巻]）、角運動量の固有状態の組が、回転の群の既約表現をつくるからです。

この節では、その既約表現と指標を求め、角運動量の合成を確かめます。さらに、原子が結晶の中に置かれてまわりの対称性が下がったとき、準位がいくつに分かれるかを数えます。

#recall(src: [#box[第3・5節]、#box[第41巻]#sym.wj;#box[第3・10節]、#box[第42巻]#sym.wj;#box[第5節]])[
  - 角運動量の固有値（#box[第41巻]#sym.wj;#box[第3節]）：$hat(J)^2$と$hat(J)_z$の同時固有状態$|j, m chevron.r$では、$j$は$0, 1 slash 2, 1, dots$のどれかで、$m$は$-j$から$j$まで1ずつ変わります。$hat(J)_plus.minus = hat(J)_x plus.minus ii hat(J)_y$は$|j, m chevron.r$を$|j, m plus.minus 1 chevron.r$の0でない数倍に移します（端から外へは0）。
  - 角運動量の合成（#box[第42巻]#sym.wj;#box[第5節]）：$j_1$と$j_2$を合成すると、全体の$J$は$abs(j_1 - j_2)$から$j_1 + j_2$までの値を1~つずつとります。
  - 指標（#box[第3節]）：指標$chi(g) = op("tr") D(g)$は同じ類の元で等しく、既約表現$Gamma_i$が含まれる数は$m_i = (1 slash abs(G)) sum_g chi_i (g)^* chi(g)$です。正三角形の群では、類$e$、$\{r, r^2\}$、$\{s_k\}$の順に、$Gamma_1$が$(1, 1, 1)$、$Gamma_2$が$(1, 1, -1)$、$Gamma_3$が$(2, -1, 0)$です。
  - 回転演算子（#box[第41巻]#sym.wj;#box[第10節]、#box[第5節]）：軸$bold(n)$のまわりの角$alpha$の回転は$ee^(-ii alpha bold(n) dot hat(bold(J)) slash ℏ)$で、スピン$1 slash 2$の状態は$2 pi$の回転で符号が変わります。
]

#part[回転の群の既約表現]

#step(1, [同じ$j$の状態は、回転で閉じる])[
  $j$を決め、$2 j + 1$~個の状態$|j, m chevron.r$の重ね合わせの集まりを考えます。回転演算子$ee^(-ii alpha bold(n) dot hat(bold(J)) slash ℏ)$は$hat(J)_x$、$hat(J)_y$、$hat(J)_z$でできていて、これらは$hat(J)^2$と交換するので$j$を変えず、$m$だけを変えます。したがって、回転はこの集まりを自分の中に移し、行列
  $ D^j (U)_(m' m) = chevron.l j, m'|ee^(-ii alpha bold(n) dot hat(bold(J)) slash ℏ)|j, m chevron.r $
  は表現になります（$U$は、同じ軸と角の#box[第5節]のSU(2)の元$U_(bold(n)) (alpha)$）。
]

#step(2, [分けられないことを示す])[
  この集まりの中に、すべての回転で自分の中に移る部分$W$（0だけではない）があるとします。小さな角の回転で移ることから、$W$は生成子$hat(J)_z$、$hat(J)_plus.minus$でも自分の中に移ります。

  $hat(J)_z$はエルミートなので、$W$の中に$hat(J)_z$の固有状態があります。この集まりでは$hat(J)_z$の固有値$m ℏ$は1~つずつしかないので、その固有状態は$|j, m chevron.r$のどれかです。

  それに$hat(J)_+$と$hat(J)_-$をくり返しかけると、すべての$|j, m chevron.r$が$W$に入ります。$W$は全体なので、表現は既約です。
]

#definition(title: [定義　回転群の既約表現])[
  $j = 0, 1 slash 2, 1, 3 slash 2, dots$のそれぞれについて、$2 j + 1$~個の状態$|j, m chevron.r$にはたらく行列$D^j$は、SU(2)の既約表現です。

  これを、半整数の$j$も含めて#strong[回転群の既約表現]（irreducible representations of the rotation group）と呼びます。

  $j$が整数のものは、SO(3)の既約表現でもあります。SU(2)の既約表現は、これですべてです（#box[第41巻]#sym.wj;#box[第3節]の、交換関係だけから固有値を決めた議論によります）。
]

#step(3, [指標を求める])[
  $bold(n)$を別の向き$bold(u)$に向ける回転を$S$とすると
  $ S R_(bold(n)) (alpha) S^(-1) = R_(bold(u)) (alpha) $
  です（$S^(-1)$で$bold(u)$を$bold(n)$に戻して回し、$S$で戻すからです）。軸が違っても、同じ角の回転はすべて同じ類です。

  指標は角$alpha$だけで決まるので、$z$#sym.wj;軸のまわりで計算できます。$ee^(-ii alpha hat(J)_z slash ℏ) |j, m chevron.r = ee^(-ii m alpha) |j, m chevron.r$なので、行列は対角で
  $ chi_j (alpha) = sum_(m = -j)^j ee^(-ii m alpha) = (sin((2 j + 1) alpha slash 2)) / (sin(alpha slash 2)) $
  です（等比級数の和。確認問題6.1）。分母が0のときは、中央の和を使います。$alpha = 0$では全項が1なので、指標は表現の次元$2 j + 1$です。たとえば$chi_(1 slash 2) (alpha) = 2 cos(alpha slash 2)$、$chi_1 (alpha) = 1 + 2 cos alpha$です。
]

#step(4, [$2 pi$の回転と半整数の$j$])[
  $alpha = 2 pi$では$ee^(-ii m 2 pi) = (-1)^(2 j)$が、どの$m$でも同じなので、$2 pi$の回転（SU(2)の$-I$）は$D^j (-I) = (-1)^(2 j) I$です。$j$が整数なら単位行列で、何もしない回転に$I$が対応します。

  $j$が半整数なら$-I$で、SO(3)の何もしない回転に$I$と$-I$が対応します。半整数の$j$はSU(2)の表現で、SO(3)の表現ではありません（図6.1）。
]

#readeq[
  - #strong[意味]：$chi_j (alpha)$は$D^j$のトレースで、軸によらず角だけで決まります。
  - #strong[符号]：半整数の$j$では、$chi_j (alpha + 2 pi) = -chi_j (alpha)$です。
  - #strong[確かめ]：$alpha -> 0$で$2 j + 1$（次元）、$j = 1 slash 2$で$2 cos(alpha slash 2)$です。
]

#zu("6.1", fig61, [回転の群の既約表現の指標$chi_j (alpha)$。$alpha = 0$で次元$2 j + 1$。$alpha = 2 pi$では、$j$が整数なら$2 j + 1$、半整数なら$-(2 j + 1)$になる。])

#step(5, [角運動量の合成を、指標で確かめる])[
  $j_1$と$j_2$の積の状態$|j_1, m_1 chevron.r |j_2, m_2 chevron.r$は、両方を同時に回すので、表現の指標は積$chi_(j_1) chi_(j_2)$です。
  $ chi_(j_1) (alpha) chi_(j_2) (alpha) = sum_(m_1, m_2) ee^(-ii (m_1 + m_2) alpha) $
  の指数の$M = m_1 + m_2$を数えると、#box[第42巻]#sym.wj;#box[第5節]で状態を$M$ごとに数えたのと同じく、$J = abs(j_1 - j_2), dots, j_1 + j_2$のそれぞれについて、$M = -J, dots, J$が1~回ずつ出てきます。したがって
  $ chi_(j_1) chi_(j_2) = sum_(J = abs(j_1 - j_2))^(j_1 + j_2) chi_J $
  です。たとえば2~つのスピン$1 slash 2$では、$(2 cos(alpha slash 2))^2 = 2 + 2 cos alpha = chi_0 + chi_1$で、1~重項と3~重項に分かれます。$chi_J$はいちばん大きな指数で見分けられ、合成の規則は、クレブシュ-ゴルダン係数を求めずに、指標だけで1~通りに決まります。
]

#part[対称性が下がると、準位が分かれる]

#step(6, [正三角形の群の中の回転])[
  自由な原子では、$l$の準位の$2 l + 1$~個の状態が縮退しています。この原子が結晶の中に置かれ、まわりの原子の配置が、#box[第1節]の正三角形の群の対称性（$z$#sym.wj;軸のまわりの$120 degree$、$240 degree$の回転と、面の中の3~本の軸のまわりの$180 degree$の回転）しかもたないとします。

  ハミルトニアンの対称性の群は正三角形の群に下がり、$D^l$をその6~つの元に限ったものは、正三角形の群の表現です。

  指標は、$e$で$2 l + 1$、$r$、$r^2$で$chi_l (120 degree)$、$s_k$で$chi_l (180 degree) = (-1)^l$です。

  $r^2$は逆向きの$120 degree$の回転と同じ角なので、指標は$r$と同じです。$l = 1$では$(3, 0, -1)$で、
  $ m_1 = (3 + 0 - 3) / 6 = 0, quad m_2 = (3 + 0 + 3) / 6 = 1, quad m_3 = (6 + 0 + 0) / 6 = 1 $
  から$Gamma_2 + Gamma_3$に分かれます。$l = 2$では
  $ chi_2 (120 degree) = 1 + 2 cos 120 degree + 2 cos 240 degree = -1, quad chi_2 (180 degree) = 1 $
  なので$(5, -1, 1)$で、
  $ m_1 = (5 - 2 + 3) / 6 = 1, quad m_2 = (5 - 2 - 3) / 6 = 0, quad m_3 = (10 + 2 + 0) / 6 = 2 $
  から$Gamma_1 + 2 Gamma_3$です。
]

#example("read-6",split:false,title: [d軌道の準位の分かれ方])[
  $l = 2$の5~つの状態（d軌道）は、正三角形の群の対称性しかない場所では、$Gamma_1$の1~つと、$Gamma_3$の2~つずつの組2~つに分かれます（図6.2）。

  準位は3~つになり、縮退の数は1、2、2です。$Gamma_1$にあたるのは、$3 z^2 - r^2$に比例する形（$z$#sym.wj;軸のまわりの回転で変わらず、$180 degree$の回転で$z -> -z$になっても$z^2$は変わらない）です。

  どの準位が高いか、間隔がいくらかは、まわりの原子の配置と電荷で決まり、対称性だけではわかりません。
]

#zu("6.2", fig62, [$l = 2$の準位が、正三角形の群の対称性の場所で3~つに分かれる。分かれ方の数と縮退の数は対称性で決まるが、準位の順番と間隔は決まらない（並びは一例）。])

#stuck[
  #qa(
    [半整数の$j$はSO(3)の表現ではないのに、なぜ物理に出てくるのですか。],
    [量子力学では、状態全体にかかる符号（位相）は測れません。回転を表す演算子が、符号の分だけあいまいでもかまわないので、SU(2)の表現も許されます。実際に、電子や陽子のスピンは$j = 1 slash 2$です。],
  )
]

#misread[
  「対称性が下がると、縮退はすべてとける」は誤りです。正三角形の群には2~次元の既約表現$Gamma_3$があるので、2~つずつの縮退が残ります。

  何個の準位に分かれ、それぞれ何重に縮退するかは、指標で分けた既約表現で決まります。
]

#summary[$2 j + 1$~個の状態$|j, m chevron.r$は回転の群の既約表現をつくります。\ 指標から、合成の規則と、対称性が下がったときの準位の分かれ方が決まります。]

#exercise("E6-0", [磁気量子数から組を取り出す],kind:[例題])[
区別できる2つのスピン$3 slash 2$を合成します。全体の磁気量子数$M$ごとに積の状態を数え、指標$chi_(3 slash 2)^2$を既約表現の指標の和に分けてください。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  回転の群の既約表現の指標を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　等比級数の和を使って、#h(1.2pt)$sum_(m = -j)^j ee^(-ii m alpha) = sin((2 j + 1) alpha slash 2) slash sin(alpha slash 2)$を導きなさい。],
    [(2)　$chi_1 (2 pi)$と$chi_(3 slash 2) (2 pi)$を求め、ちがいを#box[第5節]の#box[2対1]の対応で説明しなさい。],
    [(3)　$S = R_y (90 degree)$について、$S R_z (alpha) S^(-1) = R_x (alpha)$を確かめなさい（行列の積で）。],
  )
]

#exercise("s6.2", [6.2])[
  角運動量の合成を、指標で確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chi_1 chi_(1 slash 2) = chi_(3 slash 2) + chi_(1 slash 2)$を、三角関数の式で示しなさい。],
    [(2)　$chi_1^2 = chi_0 + chi_1 + chi_2$を示しなさい。],
    [(3)　どの回転でも自分の中に移る部分空間を探し、スピン$1 slash 2$を2~つ合わせた4~つの状態が、回転の群の既約表現をつくるかどうかを答えなさい。],
  )
]

#exercise("s6.3", [6.3])[
  三角形を空間に置き、裏返しは面内の軸のまわりの半回転として扱います。各類から代表を1つずつ選び、正三角形の群の回転角を$0,120 degree,180 degree$の順にとります。各類の元の数は1、2、3、既約指標は$Gamma_1:(1,1,1),Gamma_2:(1,1,-1),Gamma_3:(2,-1,0)$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$l = 3$（f軌道）の準位は、正三角形の群の対称性の場所で、どの既約表現に分かれますか。偶然の縮退がなければ準位はいくつになりますか。],
    [(2)　$l = 1$の3~つの状態のうち、$Gamma_2$にあたるものと、$Gamma_3$にあたるものを、$x$、$y$、$z$の形で答えなさい。],
    [(3)　$j = 1 slash 2$で同じ計算をすると、含まれる数$m_i$が整数にならないことを確かめ、その理由を説明しなさい。],
  )
]

#deepdive[
  半整数の$j$の状態が、結晶の対称性でどう分かれるかを調べるには、正三角形の群の各元に、SU(2)の2~つの元$plus.minus U$を対応させた、元の数が2~倍の群（二重群）を使います。

  例えば、半回転を2~回続けると空間では元に戻ります。ところがスピン$1 slash 2$では$(-ii sigma_x)^2=-I$です。二重群なら$I$と$-I$を区別したまま積の表を作れます。

  結晶の中のイオンの準位の分かれ方は、イオンの磁気モーメントの大きさ（#box[第54巻]#sym.wj;#box[第1節]「原子と電子の磁性」）や、宝石などの色を理解するのに使われます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([$2 j + 1$~個の状態が回転の群の既約表現をつくることを説明できる], [ステップ1・2、定義（回転群の既約表現）、手が止まりやすいところ、確認問題6.2(3)]),
  ([既約表現の指標を求め、合成の規則を指標で確かめられる], [ステップ3〜5、図6.1、確認問題6.1・6.2]),
  ([対称性が下がったときの準位の分かれ方を指標で数えられる], [ステップ6、#study-ref("read-6")[解説例「d軌道の準位の分かれ方」]、図6.2、よくある誤解、確認問題6.3]),
)

#nextsec([第7節　対称性と選択則])[
  回転で、角運動量の状態と同じように変わる演算子を「既約テンソル演算子」と呼びます。その行列要素が、クレブシュ-ゴルダン係数と、向きによらない1~つの数に分かれること（ウィグナー-エッカルトの定理）を導き、選択則を対称性から読みとります。
]
]
