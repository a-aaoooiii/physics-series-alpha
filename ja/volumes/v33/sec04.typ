#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：低い温度での熱容量とエントロピー。熱容量がT³に比例するとき（C = aT³）、S = aT³/3はT → 0で0に近づく。
// 熱容量が一定（理想気体のC_V）なら、Sは −∞ に向かう（第三法則に反する）。a = 1、横軸0〜1.2。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.2
  let sy = 2.2
  xy-axes(x0: 0, x1: 1.3, y0: -0.75, y1: 1.15, sx: sx, sy: sy, xt: (0.5, 1.0), yt: (0.5, 1.0), xl: [$T$], yl: [])
  fplot(t => calc.pow(t, 3), 0, 1.0, sx: sx, sy: sy, stroke: 1.3pt + c.blue)
  fplot(t => calc.pow(t, 3) / 3, 0, 1.2, sx: sx, sy: sy, stroke: 1.3pt + c.green)
  fplot(t => 0.25 * calc.ln(t) + 0.35, 0.075, 1.2, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  line((0.15, 2.35), (0.55, 2.35), stroke: 1.3pt + c.blue)
  content((0.65, 2.35), anchor: "west", lab(size: 8pt, fill: c.blue)[熱容量$C = a T^3$])
  line((0.15, 1.95), (0.55, 1.95), stroke: 1.3pt + c.green)
  content((0.65, 1.95), anchor: "west", lab(size: 8pt, fill: c.green)[エントロピー$S = a T^3 slash 3$])
  line((0.15, 1.55), (0.55, 1.55), stroke: (paint: c.red, thickness: 1.1pt, dash: "dashed"))
  content((0.65, 1.55), anchor: "west", lab(size: 8pt, fill: c.red)[$C$が一定のときの$S$])
})

#opener(no: 4, title: [応答係数], subtitle: [熱容量・膨張率・圧縮率で、ほかの偏微分を書く])

#goals(time: [80〜100分],
  [熱容量・体膨張率・圧縮率などの#strong[応答係数]を定義し、測り方の違いを説明できる],
  [#strong[ヤコビアンを使った変数変換]で、偏微分の変数を取り替え、$C_P - C_V = T V alpha^2 slash kappa_T$を導ける],
  [#strong[熱力学第三法則]を述べ、低温で熱容量や体膨張率が0に近づくことを説明できる],
)

#prereq[第2・3節（エンタルピー、マクスウェルの関係式）、第5巻第7節（ヤコビアン）、第4巻#sym.wj;第7節（多変数の連鎖律）、第8巻第5節（積の行列式）、第32巻第2・4・10節（理想気体、断熱圧縮、熱容量）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

気体の圧力を同じだけ上げても、温度を一定に保つ場合と熱の出入りを断つ場合では、体積の変化が異なります。

この違いを、熱容量や体膨張率など、実験で測れる量から予測できるでしょうか。

第5巻で積分の変数変換に使ったヤコビアンを使います。偏微分で何を一定に保つかを変えると、2つの圧縮率の比と熱容量の比が結びつきます。

最後に、熱力学第三法則を使って、絶対零度に近づくときの熱容量を調べます。

#recall(src: [第2・3節、第5巻第7節、第4巻第7節、第8巻第5節、第32巻第2・4・10#sym.wj;節])[
  - 理想気体では$P V=n R T$、$C_P-C_V=n R$です。可逆断熱圧縮では、外からされた仕事の分だけ内部エネルギーが増えます。
  - マクスウェルの関係式（第3節）：たとえば、次の2つです。
    $ ((partial S) / (partial P))_T = -((partial V) / (partial T))_P, quad ((partial S) / (partial V))_T = ((partial P) / (partial T))_V $
  - ヤコビアン（第5巻第7節）：変数の取り替え$x(u, v)$、$y(u, v)$のヤコビアンは$J = (partial x slash partial u)(partial y slash partial v) - (partial x slash partial v)(partial y slash partial u)$で、偏微分を並べた2行2列の行列の行列式です。
  - 多変数の連鎖律（第4巻第7節）：$f(x, y)$で、$x$と$y$が$s$と$t$の関数なら、$t$を固定して$s$で偏微分すると、次の式を得ます。
    $ (partial f) / (partial s) = (partial f) / (partial x) (partial x) / (partial s) + (partial f) / (partial y) (partial y) / (partial s) $
  - 積の行列式（第8巻第5節）：2行2列の行列$A$、$B$で、$det(A B) = det A det B$です。
  - 熱容量（第32巻第4・10節）：$C_V = (partial U slash partial T)_V$、$C_P = (partial H slash partial T)_P$（第2節）です。基本関係式から、$C_V = T (partial S slash partial T)_V$、$C_P = T (partial S slash partial T)_P$とも書けます。
]

#part[応答係数とヤコビアン]

#step(1, [外からの変化に対する応え])[
  物質量は一定とします。系に外から変化を与えたときの応えを表す量として、次のものがよく測られます。
  - 熱容量：微小な温度上昇に対する、可逆的に加えた熱の比。体積一定なら$C_V = T (partial S slash partial T)_V$、圧力一定なら$C_P = T (partial S slash partial T)_P$です。
  - 体膨張率$alpha = (1 slash V)(partial V slash partial T)_P$：圧力一定での温度の上昇幅に対する、体積の相対変化の比です。
  - 等温圧縮率$kappa_T = -(1 slash V)(partial V slash partial P)_T$：温度一定での圧力の上昇幅に対する、体積の相対減少量の比です。
  - 断熱圧縮率$kappa_S = -(1 slash V)(partial V slash partial P)_S$は、可逆的に断熱圧縮するときの、圧力の増加に対する体積の減少率です。このときエントロピーは一定です。
]

#definition(title: [定義　応答係数])[
  系に外から変化（温度や圧力の変化）を与えたときの、系の量の応え方を表す、熱容量$C_V$、$C_P$、体膨張率$alpha$、等温圧縮率$kappa_T$、断熱圧縮率$kappa_S$のような量を、#strong[応答係数]（response function）と呼びます。
]

#step(2, [偏微分をヤコビアンで書く])[
  $u$、$v$を$x$、$y$の関数と見て、そのヤコビアンを
  $ (partial(u, v)) / (partial(x, y)) = ((partial u) / (partial x))_y ((partial v) / (partial y))_x - ((partial u) / (partial y))_x ((partial v) / (partial x))_y $
  と書きます（思い出そうの$J$は、この書き方では$partial(x, y) slash partial(u, v)$です）。$v = y$とおくと、$(partial y slash partial y)_x = 1$、$(partial y slash partial x)_y = 0$なので
  $ (partial(u, y)) / (partial(x, y)) = ((partial u) / (partial x))_y $
  です。固定した変数$y$を分子と分母の両方で2番目に置くと、行列式の第2行は$(0,1)$になり、求める偏微分だけが残ります。
]

#step(3, [ヤコビアンの計算の規則])[
  ヤコビアンは行列式なので、次の規則が成り立ちます。
  - 入れ替え：上の組か下の組の2つの変数を入れ替えると、符号が変わります。たとえば$partial(v, u) slash partial(x, y) = -partial(u, v) slash partial(x, y)$です。
  - 連鎖：変数を$(x, y) -> (s, t) -> (u, v)$と2回取り替えると、多変数の連鎖律から、たとえば
  $ ((partial u) / (partial x))_y = ((partial u) / (partial s))_t ((partial s) / (partial x))_y + ((partial u) / (partial t))_s ((partial t) / (partial x))_y $
  です。右辺は、$u$、$v$を$s$、$t$で偏微分して並べた行列と、$s$、$t$を$x$、$y$で偏微分して並べた行列の積の、左上の成分です。

  ほかの成分も同じなので、偏微分を並べた行列は2つの行列の積になります。積の行列式は行列式の積なので
  $ (partial(u, v)) / (partial(x, y)) = (partial(u, v)) / (partial(s, t)) (partial(s, t)) / (partial(x, y)) $
  です。
  #block(breakable:false)[
  - 逆数：連鎖の式で、最後の組$(u, v)$を最初の組$(x, y)$と同じにすると、左辺は$partial(x, y) slash partial(x, y) = 1$です。したがって、間の組$(s, t)$について
  $ frac(partial(s,t),partial(x,y)) = (frac(partial(x,y),partial(s,t)))^(-1) $
  です。
  逆数を取れるのは、元のヤコビアンが0でないときです。
  ]
]

#definition(title: [定義　ヤコビアンを使った変数変換])[
  偏微分を$(partial u slash partial x)_y = partial(u, y) slash partial(x, y)$とヤコビアンで書き、入れ替え・連鎖・逆数の規則で、固定する変数や微分する変数を取り替えることを、#strong[ヤコビアンを使った変数変換]と呼びます。
]

#part[熱容量と圧縮率の関係]

#step(4, [$C_V$を$T$と$P$の偏微分で書く])[
  $C_V = T (partial S slash partial T)_V = T partial(S, V) slash partial(T, V)$を、測りやすい$(T, P)$の偏微分で書き直します。連鎖の規則で、$(T, P)$を間にはさむと
  $ (partial(S, V)) / (partial(T, V)) = (partial(S, V)) / (partial(T, P)) (partial(T, P)) / (partial(T, V)) $
  です。2つ目の因子は、逆数の規則と、上下両方の入れ替え（符号は戻る）から
  $ (partial(T, P)) / (partial(T, V)) = 1 / (partial(T, V) slash partial(T, P)) = 1 / (partial V slash partial P)_T $
  です。1つ目の因子は、ヤコビアンの定義から
  $ (partial(S, V)) / (partial(T, P)) = ((partial S) / (partial T))_P ((partial V) / (partial P))_T - ((partial S) / (partial P))_T ((partial V) / (partial T))_P $
  です。マクスウェルの関係式$(partial S slash partial P)_T = -(partial V slash partial T)_P$を入れて、$(partial V slash partial P)_T$で割ると
  $ ((partial S) / (partial T))_V = ((partial S) / (partial T))_P + (((partial V) / (partial T))_P^2) / (((partial V) / (partial P))_T) $
  です。両辺に$T$をかけます。さらに、$(partial V slash partial T)_P = V alpha$と$(partial V slash partial P)_T = -V kappa_T$を入れると、$C_V = C_P - T V alpha^2 slash kappa_T$です。
]

#theorem(title: [定圧熱容量と定積熱容量の差])[
  どんな物質でも
  $ C_P - C_V = (T V alpha^2) / kappa_T $
  です。押すと縮む（$kappa_T > 0$）物質では、$C_P >= C_V$です。
]

#readeq[
  - #strong[確かめ]：理想気体では、$V = n R T slash P$を微分して、$alpha = 1 slash T$、$kappa_T = 1 slash P$です。このとき右辺は、$T V P slash T^2 = P V slash T = n R$になり、第32巻のマイヤーの関係式$C_P - C_V = n R$に戻ります。
  - #strong[意味]　$alpha$は2乗で現れます。加熱すると縮む物質でも$C_P>=C_V$です。水のように体膨張率が0になる温度では、2つの熱容量が一致します。
  - #strong[単位]：$alpha$の単位は$"K"^(-1)$、$kappa_T$は$"Pa"^(-1)$なので、$T V alpha^2 slash kappa_T$の単位はPa·m³/K、つまりJ/Kで、熱容量と同じです。
]

#example("read-8",split:false,title: [水の$C_P - C_V$])[
  20~°Cの水1~molの体積は$1.8 times 10^(-5)$~m³です。体膨張率は$alpha = 2.1 times 10^(-4) space "K"^(-1)$、等温圧縮率は$kappa_T = 4.6 times 10^(-10) space "Pa"^(-1)$なので
  $ C_P - C_V = (293 times 1.8 times 10^(-5) times (2.1 times 10^(-4))^2) / (4.6 times 10^(-10)) "J/K" approx 0.51 "J/K" $
  です。水の$C_P$はおよそ75~J/Kなので、差は1%足らずです。水では膨張率が小さいためです。液体でも、ベンゼンでは$C_P$は$C_V$の約1.4倍です。
]

#block(breakable:false)[
#step(5, [断熱圧縮率と等温圧縮率])[
  今度はエントロピーを一定に保ちます。$(partial V slash partial P)_S = partial(V, S) slash partial(P, S)$を書き直します。$(V, T)$と$(P, T)$を間にはさむと
  $ (partial(V, S)) / (partial(P, S)) = (partial(V, S)) / (partial(V, T)) (partial(V, T)) / (partial(P, T)) (partial(P, T)) / (partial(P, S)) = ((partial S) / (partial T))_V ((partial V) / (partial P))_T slash ((partial S) / (partial T))_P $
  です。熱容量で書くと$(partial V slash partial P)_S = (C_V slash C_P)(partial V slash partial P)_T$で、$kappa_S = kappa_T slash gamma$（$gamma = C_P slash C_V$）です。温めると膨らむ物質では、熱の出入りがないと押されて温度が上がり、その分だけ縮みにくくなります。

  理想気体では$kappa_T = 1 slash P$なので$kappa_S = 1 slash (gamma P)$で、第32巻の$P V^gamma = thick "一定"$から出る$dif V slash V = -upright(d) P slash (gamma P)$と一致します。
]
]

#part[熱力学第三法則]

#step(6, [温度を0に近づける])[
  とても低い温度での実験から、次のことが知られています。温度を0に近づけると、圧力を変えたり、結晶の形を変えたりする等温の過程でのエントロピーの変化は、0に近づきます。

  つまり、エントロピーは、温度0の極限で、物質の状態によらない一定の値に近づきます。その値を0と決めます。

  この性質から、熱容量について次のことがわかります。体積一定で温度を0から$T$まで上げると、エントロピーは
  $ S(T) = integral_0^T (C_V (T')) / T' dif T' $
  です。$S(T)$が有限の値なので、この積分が有限でなければなりません。$C_V$が0でない一定の値に近づくと、積分は$ln T'$のように発散するので、$C_V$は$T -> 0$で0に近づく必要があります（図4.1）。

  また、マクスウェルの関係式$(partial V slash partial T)_P = -(partial S slash partial P)_T$の右辺は、0に近づくので、体膨張率も0に近づきます。
]

#definition(title: [法則　熱力学第三法則])[
  温度を0に近づけると、平衡にあるどんな系でも、等温の過程でのエントロピーの変化は0に近づきます。

  エントロピーは、温度0の極限で、物質の状態によらない一定の値（0とします）に近づきます。これを、#strong[熱力学第三法則]（third law of thermodynamics）と呼びます。
]

#zu("4.1", fig41, [低い温度での熱容量とエントロピー。熱容量が$T^3$に比例すると、$S = a T^3 slash 3$は$T -> 0$で0に近づく。熱容量が一定なら、$S$は$ln T$のように限りなく小さくなり、第三法則と合わない（縦軸の目盛りは$a = 1$の場合）。])

#readeq[
  - #strong[理想気体]：$C_V$が一定の理想気体では$S = C_V ln T + dots$で、$T -> 0$で限りなく小さくなります。理想気体の式は、とても低い温度では成り立たないモデルです。
  - #strong[絶対零度]：第32巻第7節では、低い温度ほど熱を取り出すのに大きな仕事が要ることを見ました。第三法則では、温度0のエントロピーはどの状態でも同じで、温度が0より高いとそれより大きいので、エントロピーが減らない断熱の操作で温度0には移れません。有限の回数の操作では、温度0に届かないのです。
]

#stuck[
  #qa(
    [ヤコビアンの「約分」は、本当にしてよいのですか。],
    [ステップ3の連鎖の規則が成り立つので、してかまいません。ただし、約分できるのは2つの変数の組どうしで、1つの変数だけは消せません（$partial(u, y) slash partial(x, y)$の$y$は、固定する変数として残ります）。],
  )
  #qa(
    [第三法則は、第一法則や第二法則のように、熱機関から導けないのですか。],
    [導けません。とても低い温度での測定から得られた、独立した経験の法則です。],
  )
]

#misread[
  「$C_P$と$C_V$の差は、気体が外にする仕事の分なので、液体や固体ではいつも0」は誤りです。差は$T V alpha^2 slash kappa_T$で、温めると膨らむ物質なら、液体や固体でも0ではありません（水では1%足らず、液体のベンゼンでは$C_P$の約3割）。

  気体で差が大きいのは、$alpha$と体積$V$が大きいからです（$kappa_T$が大きいことは、差を小さくするほうにはたらきます）。
]

#summary[応答係数$C_V$、$C_P$、$alpha$、$kappa_T$、$kappa_S$で、ほかの偏微分はヤコビアンを使って書けます。\ $C_P - C_V = T V alpha^2 slash kappa_T$。第三法則から、$T -> 0$で熱容量も$alpha$も0に近づきます。]

#exercise("E4-0", [2つの圧縮率から熱容量を求める],kind:[例題])[
ある試料の等温圧縮率は$6.0 times 10^(-10) space "Pa"^(-1)$、断熱圧縮率は$5.0 times 10^(-10) space "Pa"^(-1)$です。同じ状態で$C_P-C_V=8.0$~J/Kと分かっています。試料の定積熱容量と定圧熱容量を求めてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ヤコビアンの規則を使って、$(partial x slash partial y)_z (partial y slash partial z)_x (partial z slash partial x)_y = -1$を示しなさい。],
    [(2)　(1)を、理想気体の$P$、$V$、$T$で確かめなさい（第32巻の確認問題2.2と同じ関係です）。],
  )
]

#exercise("s4.2", [4.2])[
  1~molあたりの定積熱容量$c$が一定の理想気体について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$alpha$、$kappa_T$を$T$、$P$で表し、$C_P - C_V = n R$を確かめなさい。],
    [(2)　$kappa_S$を求め、$kappa_T$より小さくなる理由を、熱の出入りに注目して説明しなさい。],
  )
]

#exercise("s4.3", [4.3])[
  ある固体の、低い温度での定積熱容量が$C_V = a T^3$（$a = 1.9 times 10^(-3)$~J/K⁴）です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　温度0から$T$まで温めたときのエントロピーの変化を求め、$T = 10$~Kでの値を計算しなさい。],
    [(2)　もし低い温度でも$C_V$が一定の値$C_0$だったら、$S(T) - S(T_0)$は$T_0 -> 0$でどうなりますか。第三法則と比べなさい。],
    [(3)　温度を0に近づけると、体積一定で温めたときの圧力の上がり方$(partial P slash partial T)_V$はどうなりますか。第三法則とマクスウェルの関係式から答えなさい。],
  )
]

#deepdive[
  第三法則が成り立つ理由は、量子力学で、とても低い温度の系がほとんど1つの状態（いちばんエネルギーの低い状態）にいることから説明されます。

  固体の熱容量が低温で$T^3$に比例することも含め、第45巻第11節「固体の比熱」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([応答係数を定義し、測り方の違いを説明できる], [第32巻第4節、本節ステップ1・5、定義（応答係数）、確認問題4.2]),
  ([ヤコビアンで変数を取り替え、$C_P - C_V = T V alpha^2 slash kappa_T$を導ける], [第32巻第2節、本節ステップ2〜5、#study-ref("read-8")[解説例「水の$C_P - C_V$」]、確認問題4.1]),
  ([第三法則を述べ、低温で熱容量や体膨張率が0に近づくことを説明できる], [第3節ステップ1、本節ステップ6、法則、図4.1、確認問題4.3]),
)

#nextsec([第5節　平衡の条件と安定性])[
  温度や圧力を一定に保った系では、何が最小になる状態が平衡かを調べ、平衡が安定であるための条件を求めます。
]
]
