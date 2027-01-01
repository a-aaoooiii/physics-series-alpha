#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：平面のばねの振動子の軌道（x と y の平面）。(a) 等方（k1 = k2、ω_y/ω_x = 1）：x = cos t、y = 0.6 sin t で、同じ楕円をくり返す。
// (b) 等方でない（ω_y/ω_x = 1.3）：x = cos t、y = 0.6 sin(1.3t + 0.3) を t = 0〜30 で描くと、楕円の向きと形が変わっていく。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.45
  let st = (paint: c.sub, thickness: 0.5pt)
  for (ox, title) in ((0, [(a) 等方（$k_1 = k_2$）]), (4.2, [(b) 等方でない（$k_1 != k_2$）])) {
    line((ox - 1.25 * s, 0), (ox + 1.3 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.0 * s), (ox, 1.05 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.33 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 1.08 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    content((ox, -1.15 * s), anchor: "north", lab(size: 8.5pt, title))
  }
  curve(u => (calc.cos(u) * s, 0.6 * calc.sin(u) * s), 0, 2 * calc.pi, n: 100, stroke: (paint: c.blue, thickness: 1.1pt))
  arr((0.05, 0.6 * s), (-0.12, 0.6 * s), color: c.blue, w: 1.1pt, s: 0.5)
  curve(u => (4.2 + calc.cos(u) * s, 0.6 * calc.sin(1.3 * u + 0.3) * s), 0, 30, n: 900, stroke: (paint: c.orange, thickness: 0.6pt))
})

#opener(no: 4, title: [ポアソン括弧], subtitle: [どんな量の変わり方も、ハミルトニアンとの括弧で書く])

#goals(time: [80〜100分],
  [2つの関数の#strong[ポアソン括弧] ${f, g}$ を計算でき、基本の括弧 ${q_i, p_j} = delta_(i j)$ を確かめられる],
  [どんな量の時間変化も $upright(d) f \/ upright(d) t = {f, H} + partial f \/ partial t$ と書き、${f, H} = 0$ から保存量を見つけられる],
  [括弧の反対称性・積の規則・ヤコビの恒等式を示し、2つの保存量の括弧もまた保存量になることを説明できる],
)

#prereq[第2節（正準方程式）、第4巻第6・7節（偏微分、多変数の連鎖律）、第8巻第7節（クロネッカーのデルタ）、第13巻第2節（確認問題2.2）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

正準方程式は、$q$ と $p$ そのものの変わり方を決める式でした。ところが、知りたいのは $q$ や $p$ だけではありません。

エネルギー、角運動量、$q p$ のような組み合わせが、時間とともにどう変わるのか、とくに一定に保たれるのかを知りたいことがよくあります。

運動を解いてから代入すれば調べられますが、運動が解けない問題も多くあります。

この節では、相空間の上のどんな量 $f(q, p, t)$ についても、その変わり方を、運動を解かずに $H$ だけから計算する方法を作ります。

その計算に出てくる「括弧」を、#strong[ポアソン括弧]と呼びます。括弧には、計算を楽にする規則があり、2つの保存量から新しい保存量を作り出すこともできます。

量子力学では、この括弧が、演算子の「交換子」に形を変えて受け継がれます。

#recall(src: [第2節、第4巻第6・7節、第8巻第7節、第13巻第2節])[
  - 正準方程式（第2節）：$dot(q)_j = partial H \/ partial p_j$、$dot(p)_j = -partial H \/ partial q_j$ です。
  - 多変数の連鎖律（第4巻第7節）：$q_j (t)$、$p_j (t)$ が時刻とともに変わるとき、$f(q, p, t)$ の時間微分は次の式です。
    $ (dif f) / (dif t) = sum_(j = 1)^n ((partial f) / (partial q_j) dot(q)_j + (partial f) / (partial p_j) dot(p)_j) + (partial f) / (partial t) $
  - 偏微分の順序（第4巻第6節）：なめらかな関数では、$partial^2 f \/ partial x partial y = partial^2 f \/ partial y partial x$ です。
  - クロネッカーのデルタ（第8巻第7節）：$delta_(i j)$ は、$i = j$ なら1、$i != j$ なら0です。
  - 等方でない振動子（第13巻第2節確認問題2.2）：次のラグランジアンで、$k_1 != k_2$ のとき、$m (x dot(y) - y dot(x))$ は $(k_1 - k_2) x y$ の割合で変わります。
    $ L = 1 / 2 m (dot(x)^2 + dot(y)^2) - 1 / 2 k_1 x^2 - 1 / 2 k_2 y^2 $
]

#part[ポアソン括弧]

#step(1, [どんな量の変わり方も、同じ形に書ける])[
  相空間の上の量 $f(q, p, t)$ の、運動のあいだの変わり方を計算します。多変数の連鎖律の $dot(q)_j$ と $dot(p)_j$ に、正準方程式を入れると
  $ (dif f) / (dif t) = sum_(j = 1)^n ((partial f) / (partial q_j) (partial H) / (partial p_j) - (partial f) / (partial p_j) (partial H) / (partial q_j)) + (partial f) / (partial t) $
  です。右辺の和は、$f$ と $H$ の偏微分だけで決まり、運動を解かなくても計算できます。この和の形に、名前をつけます。
]

#definition(title: [定義　ポアソン括弧])[
  相空間の上の2つの関数 $f(q, p)$、$g(q, p)$ について
  $ {f, g} = sum_(j = 1)^n ((partial f) / (partial q_j) (partial g) / (partial p_j) - (partial f) / (partial p_j) (partial g) / (partial q_j)) $
  を、$f$ と $g$ の#strong[ポアソン括弧]（Poisson bracket）と呼びます。$f$ や $g$ が時刻を含むときも、時刻を止めて同じ式で計算します。
]

#theorem(title: [量の時間変化])[
  相空間の上の量 $f(q, p, t)$ は、運動のあいだ
  $ (dif f) / (dif t) = {f, H} + (partial f) / (partial t) $
  に従って変わります。$f$ が時刻をじかに含まなければ、$f$ が保存されることと、${f, H} = 0$ は同じです。
]

#step(2, [基本の括弧])[
  $f$ に座標 $q_i$ そのものを入れます。$q_i$ を $q_j$ で偏微分すると $delta_(i j)$、$p_j$ で偏微分すると0です。運動量 $p_i$ についても同じように計算すると
  $ {q_i, H} = (partial H) / (partial p_i), quad {p_i, H} = -(partial H) / (partial q_i) $
  で、定理は正準方程式そのものを含んでいます。

  座標と運動量どうしの括弧は、次のとおりです。
  $ {q_i, q_j} = 0, quad {p_i, p_j} = 0, quad {q_i, p_j} = delta_(i j) $
  ${q_i, p_j}$ では、和の番号を $k$ とすると、1つめの項の $(partial q_i \/ partial q_k)(partial p_j \/ partial p_k)$ が $k = i = j$ のときだけ1で、2つめの項は0です。これを#strong[基本の括弧]と呼びます。
]

#example("read-6",title: [1自由度の括弧の計算])[
  1自由度では、${f, g} = f_q g_p - f_p g_q$ です（$f_q = partial f \/ partial q$ などと書きます）。
  $ {q^2, p} = 2 q dot 1 - 0 = 2 q, quad {q, p^2} = 1 dot 2 p = 2 p, quad {q p, p} = p dot 1 - q dot 0 = p $
  単振動 $H = p^2 \/ (2 m) + (1 \/ 2) k q^2$ では
  $ {q p, H} = p dot p / m - q dot k q = p^2 / m - k q^2 $
  で、$q p$ は、運動エネルギーの2倍からポテンシャルエネルギーの2倍を引いた割合で変わります。
]

#readeq[
  - #strong[意味]：${f, H}$ は、$f$ の値が運動にそってどれだけの割合で変わるかを表します。
  - #strong[符号]：${f, g}$ は、「$q$ の微分と $p$ の微分の積」から「$p$ の微分と $q$ の微分の積」を引いたもので、$f$ と $g$ を入れかえると符号が変わります。
  - #strong[単位]：${f, g}$ の単位は、（$f$ の単位）×（$g$ の単位）÷（作用の単位 J·s）です。${q, p} = 1$ は単位のない数です。
  - #strong[確かめ]：$f = H$ なら、${H, H} = 0$ で、$upright(d) H \/ upright(d) t = partial H \/ partial t$ です（第2節ステップ4）。
]

#part[括弧で保存量を探す]

#step(3, [平面の振動子の角運動量])[
  平面のばねの振動子 $H = (p_x^2 + p_y^2) \/ (2 m) + (1 \/ 2) k_1 x^2 + (1 \/ 2) k_2 y^2$ で、角運動量 $ell_z = x p_y - y p_x$ が保存されるかを調べます。偏微分は
  $ (partial ell_z) / (partial x) = p_y, quad (partial ell_z) / (partial y) = -p_x, quad (partial ell_z) / (partial p_x) = -y, quad (partial ell_z) / (partial p_y) = x $
  で、$H$ の偏微分は $partial H \/ partial x = k_1 x$、$partial H \/ partial y = k_2 y$、$partial H \/ partial p_x = p_x \/ m$、$partial H \/ partial p_y = p_y \/ m$ です。定義に入れると
  $ {ell_z, H} = p_y p_x / m + (-p_x) p_y / m - (-y) k_1 x - x k_2 y = (k_1 - k_2) x y $
  です。$k_1 = k_2$（等方）なら0で、$ell_z$ は保存されます。$k_1 != k_2$ なら保存されず、第13巻第2節の確認問題2.2と同じ結果です（図4.1）。運動を解かずに、括弧の計算だけで答えが出ました。
]

#zu("4.1", fig41, [平面のばねの振動子の軌道。(a) 等方（$k_1 = k_2$）では、同じ楕円をくり返し、角運動量が一定。(b) 等方でない（$k_2 = 1.69 k_1$）と、軌道の形と回る向きが変わっていき、角運動量は一定でない。])

#part[括弧の規則]

#step(4, [反対称性と、1次の性質])[
  定義で $f$ と $g$ を入れかえると、2つの項が入れかわって符号が変わるので
  $ {g, f} = -{f, g} $
  です（反対称性）。とくに ${f, f} = 0$ です。また、偏微分は1次の操作なので、定数 $a$、$b$ について次の式が成り立ちます（1次の性質）。
  $ {a f + b g, h} = a {f, h} + b {g, h} $
]

#step(5, [積の規則])[
  積 $f g$ の偏微分は、積の微分から $partial (f g) \/ partial q_j = (partial f \/ partial q_j) g + f (partial g \/ partial q_j)$ です（$p_j$ でも同じ）。定義に入れて、$g$ がかかった項と $f$ がかかった項に分けると
  $ {f g, h} = {f, h} g + f {g, h} $
  です。たとえば ${q^2, p} = {q, p} q + q {q, p} = 2 q$ で、#study-ref("read-6")[解説例「1自由度の括弧の計算」]と一致します。同じようにくり返すと、${q^n, p} = n q^(n - 1)$ で、もっと一般に、${F(q), p} = F'(q)$、${q, G(p)} = G'(p)$ です。
]

#step(6, [ヤコビの恒等式])[
  3つの関数 $f$、$g$、$h$ について、次の式が成り立ちます。
  $ {f, {g, h}} + {g, {h, f}} + {h, {f, g}} = 0 $
  これを#strong[ヤコビの恒等式]（Jacobi identity）と呼びます。1自由度で確かめます（$h_(q p) = partial^2 h \/ partial p partial q$ などと書きます）。

  左辺を展開した項は、どれも2階の偏微分をちょうど1つ含みます。$h$ の2階の偏微分を含む項だけを集めます。

  1つめの項 ${f, {g, h}} = f_q (g_q h_p - g_p h_q)_p - f_p (g_q h_p - g_p h_q)_q$ からは
  $ f_q g_q h_(p p) - f_q g_p h_(q p) - f_p g_q h_(p q) + f_p g_p h_(q q) $
  が、2つめの項 ${g, {h, f}} = g_q (h_q f_p - h_p f_q)_p - g_p (h_q f_p - h_p f_q)_q$ からは
  $ g_q f_p h_(q p) - g_q f_q h_(p p) - g_p f_p h_(q q) + g_p f_q h_(p q) $
  が出ます。3つめの項 ${h, {f, g}}$ は、$h$ を1回しか微分しません。$h_(q p) = h_(p q)$ なので、2つの式は1項ずつ打ち消し合い、和は0です。

  $f$ と $g$ の2階の偏微分を含む項も、同じように打ち消し合います。自由度が $n$ なら、外と内の括弧の和の番号 $j$、$k$ がつき、$j$ と $k$ を入れかえた項どうしが同じように打ち消し合います。
]

#theorem(title: [ポアソン括弧の規則])[
  ポアソン括弧は、次の規則を満たします（$a$、$b$ は定数）。
  - 反対称性：${g, f} = -{f, g}$
  - 1次の性質：${a f + b g, h} = a {f, h} + b {g, h}$
  - 積の規則：${f g, h} = {f, h} g + f {g, h}$
  - ヤコビの恒等式：${f, {g, h}} + {g, {h, f}} + {h, {f, g}} = 0$
]

#step(7, [保存量の括弧も、保存量])[
  $f$ と $g$ が時刻をじかに含まない保存量で、${f, H} = 0$、${g, H} = 0$ とします。ヤコビの恒等式で $h = H$ とすると
  $ {f, {g, H}} + {g, {H, f}} + {H, {f, g}} = 0 $
  です。1つめと2つめの項は、内側の括弧が0なので0です（${H, f} = -{f, H} = 0$）。したがって ${H, {f, g}} = 0$、反対称性から ${{f, g}, H} = 0$ で、${f, g}$ も保存量です。

  これを#strong[ポアソンの定理]（Poisson's theorem）と呼びます。2つの保存量から、括弧で新しい保存量が作れることがあります（確認問題4.3）。
]

#misread[
  「${f, g}$ と ${g, f}$ は同じ」は誤りです。順番を入れかえると符号が変わります。${q, p} = 1$ ですが、${p, q} = -1$ です。

  また、${f, H} = 0$ で保存がわかるのは、$f$ が時刻をじかに含まないときだけです。時刻を含むなら、$partial f \/ partial t$ も足します。
]

#stuck[
  #qa(
    [ヤコビの恒等式は、何の役に立つのですか。],
    [ステップ7のように、保存量どうしの括弧が保存量になることを示すのに使います。保存量の集まりが、括弧の計算について「閉じて」いることを保証するのが、ヤコビの恒等式です。第9節では、角運動量の $x$ 成分と $y$ 成分が保存されれば、$z$ 成分も保存されることを、これで確かめます。],
  )
]

#summary[量の変わり方は $upright(d) f \/ upright(d) t = {f, H} + partial f \/ partial t$ で、運動を解かずに計算できます。\ 括弧は反対称で、ヤコビの恒等式から、保存量の括弧も保存量です。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  1自由度で、次のポアソン括弧を計算しなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　${q^2, p^2}$],
    [(2)　$H = p^2 \/ (2 m) + U(q)$ のとき、${q, H}$ と ${p, H}$],
    [(3)　(2) の $H$ で ${q p, H}$。また、周期運動で $q p$ の時間微分を1周期にわたって平均すると0であることから、$U = (1 \/ 2) k q^2$ では、運動エネルギーとポテンシャルエネルギーの1周期の平均が等しいことを示しなさい。],
  )
]

#exercise("s4.2", [4.2])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　積の規則を、偏微分の定義から示しなさい（1自由度でよい）。],
    [(2)　積の規則をくり返し使って、${q^3, p} = 3 q^2$ を示しなさい。],
    [(3)　${p, q^2 p}$ を計算しなさい。],
    [(4)　$f = q^2$、$g = p^2$、$h = q p$ で、ヤコビの恒等式が成り立つことを確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  等方な平面の振動子 $H = (p_x^2 + p_y^2) \/ (2 m) + (1 \/ 2) k (x^2 + y^2)$ を考えます。
  $ ell_z = x p_y - y p_x, quad A = (p_x^2 - p_y^2) / (2 m) + 1 / 2 k (x^2 - y^2) $
  とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　${ell_z, H} = 0$ と ${A, H} = 0$ を確かめなさい。],
    [(2)　${ell_z, A} = 2 B$ となる $B$ を求め、${B, H} = 0$ を確かめなさい（ポアソンの定理のとおりです）。],
  )
]

#deepdive[
  量子力学では、位置と運動量が演算子 $hat(x)$、$hat(p)$ になり、ポアソン括弧 ${x, p} = 1$ の代わりに、交換子 $[hat(x), hat(p)] = hat(x) hat(p) - hat(p) hat(x) = ii planck$ が成り立ちます（第40巻第7節「交換関係」）。

  量の時間変化も、${f, H}$ を $[hat(f), hat(H)] \/ (ii planck)$ に置きかえた形になります（第40巻第8節「時間発展の描像」）。

  反対称性・積の規則・ヤコビの恒等式は、交換子でもそのまま成り立ちます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ポアソン括弧を計算し、基本の括弧を確かめられる], [ステップ1・2、ポアソン括弧の定義、#study-ref("read-6")[解説例「1自由度の括弧の計算」]、確認問題4.1(1)・4.2(3)]),
  ([$upright(d) f \/ upright(d) t = {f, H} + partial f \/ partial t$ を使って、保存量かどうかを調べられる], [ステップ1〜3、定理「量の時間変化」、図4.1、確認問題4.1(2)(3)・4.3(1)]),
  ([括弧の規則を示し、保存量の括弧が保存量になることを説明できる], [ステップ4〜7、定理「ポアソン括弧の規則」、よくある誤解、確認問題4.2・4.3(2)]),
)

#nextsec([第5節　正準変換])[
  ポアソン括弧は、$q$ と $p$ の組で計算しました。次の節では、$q$ と $p$ を混ぜ合わせた新しい変数 $(Q, P)$ に取りかえても正準方程式の形が保たれる変換（正準変換）を作ります。

  基本の括弧 ${Q, P} = 1$ が、その目印になります。
]
]
