#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：一様な重力（m = 1、g = 1）で、E = 2、p_x = 1 の物体の、上がっていく途中の軌道（青。x = x0 + √3 − √(3 − 2z)）と、
// W(x, z) = x + (1/3)(3^(3/2) − (3 − 2z)^(3/2)) が一定の曲線（橙の破線。x = c + (1/3)(3 − 2z)^(3/2) − √3）。
// 2つの曲線の傾き dx/dz の積は −1 で、たがいに垂直。z = 1.5 が最高点。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (4.6 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.85 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.65 * s, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.9 * s), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  line((0, 1.5 * s), (4.45 * s, 1.5 * s), stroke: (paint: c.line, thickness: 0.5pt, dash: "dotted"))
  content((4.5 * s, 1.5 * s), anchor: "west", lab(size: 8pt, fill: c.sub)[最高点])
  let r3 = calc.sqrt(3)
  for x0 in (0.2, 0.8, 1.4, 2.0, 2.6) {
    curve(z => ((x0 + r3 - calc.sqrt(3 - 2 * z)) * s, z * s), 0, 1.5, n: 60, stroke: (paint: c.blue, thickness: 1pt))
  }
  for cc in (1.9, 2.7, 3.5, 4.3) {
    curve(z => ((cc + calc.pow(3 - 2 * z, 1.5) / 3 - r3) * s, z * s), 0, 1.5, n: 60, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  }
  // 運動量の矢印（x0 = 1.4 の軌道の z = 0.6 の点）
  let z0 = 0.6
  let P = ((1.4 + r3 - calc.sqrt(3 - 2 * z0)) * s, z0 * s)
  let pz = calc.sqrt(3 - 2 * z0)
  let n = calc.sqrt(1 + pz * pz)
  circle(P, radius: 0.05, fill: c.red, stroke: none)
  arr(P, (P.at(0) + 0.55 * s / n, P.at(1) + 0.55 * s * pz / n), color: c.red, w: 1.1pt)
  content((4.3 * s, 0.35 * s), anchor: "west", lab(size: 8pt, fill: c.orange)[$W$ 一定])
})

#opener(no: 7, title: [ハミルトン-ヤコビ方程式], subtitle: [すべての変数が一定になる正準変換を探す])

#goals(time: [80〜100分],
  [新しいハミルトニアンが0になる正準変換を探す方針から、#strong[ハミルトン-ヤコビ方程式] $H(q, partial S \/ partial q, t) + partial S \/ partial t = 0$ を導ける],
  [$H$ が時刻を含まないとき $S = W - E t$ と分け、自由な物体・一様な重力・単振動で、$W$ の $E$ での微分から運動を求められる],
  [$S$ の時間変化がラグランジアンであること（$S$ は作用）を示し、運動量 $bold(p) = nabla W$ が $W$ 一定の面に垂直であることを説明できる],
)

#prereq[第5節（正準変換、母関数 $F_2$）、第12巻第5節（作用）、第10巻第6節（積分記号下の微分）、第4巻第8節（勾配）、第2巻第3節（逆三角関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第5節では、単振動に上手な正準変換を使うと、新しい運動量が一定、新しい座標が一定の速さで進むだけになり、運動がすぐに解けました。

では、もっと徹底して、新しい変数が#strong[すべて一定]になる変換を探したらどうでしょうか。

新しいハミルトニアンが0なら、正準方程式から新しい変数は動きません。その変換が見つかれば、運動は「変換を逆にたどる」だけで求まります。

この節では、その変換の母関数が満たす方程式（#strong[ハミルトン-ヤコビ方程式]）を導きます。

母関数は、実は第12巻の作用そのものです。そして、作用が一定の面と運動の向きの関係は、光の「波面」と「光線」の関係とそっくりです。

この関係は、量子力学で物体の運動を波で表すときの手がかりにもなります（深追い注意）。

#recall(src: [第5節、第12巻第5節、第10巻第6節、第4巻第8節、第2巻第3節])[
  - 母関数 $F_2$（第5節）：古い座標 $q$、新しい運動量 $P$、時刻 $t$ の関数 $F_2$ から、次の式で正準変換が作れます。
    $ p_j = (partial F_2) / (partial q_j), quad Q_j = (partial F_2) / (partial P_j), quad K = H + (partial F_2) / (partial t) $
  - 作用（第12巻第5節）：$S = integral L dif t$ です。
  - 積分記号下の微分（第10巻第6節）：積分の中の関数がパラメータ $a$ になめらかに依存するとき、$upright(d) \/ upright(d) a integral f(x, a) dif x = integral partial f \/ partial a dif x$ です（積分の範囲は $a$ によらないとします）。
  - 勾配（第4巻第8節）：$nabla W = (partial W \/ partial x, partial W \/ partial y, partial W \/ partial z)$ は、$W$ が一定の値をとる面（等高面）に垂直です。
  - 逆三角関数（第2巻第3節）：$a > 0$ のとき、$integral dif q \/ sqrt(a^2 - q^2) = arcsin(q \/ a) + C$ です。
]

#part[ハミルトン-ヤコビ方程式]

#step(1, [新しいハミルトニアンを0にする])[
  第5節の母関数 $F_2$ を、$S$ と書きます。新しいハミルトニアン
  $ K = H + (partial S) / (partial t) $
  が0になるとすると、正準方程式から $dot(Q)_j = partial K \/ partial P_j = 0$、$dot(P)_j = -partial K \/ partial Q_j = 0$ で、新しい変数はすべて一定です。$H$ の中の $p_j$ を $p_j = partial S \/ partial q_j$ で書きかえると、$K = 0$ は $S$ についての次の偏微分方程式です。
]

#definition(title: [定義　ハミルトン-ヤコビ方程式])[
  関数 $S(q_1, dots, q_n, t)$ についての偏微分方程式
  $ H (q_1, dots, q_n, (partial S) / (partial q_1), dots, (partial S) / (partial q_n), t) + (partial S) / (partial t) = 0 $
  を、#strong[ハミルトン-ヤコビ方程式]（Hamilton-Jacobi equation）と呼びます。

  $S$ を、#strong[ハミルトンの主関数]（Hamilton's principal function）と呼びます。
]

#step(2, [解から運動を取り出す])[
  ハミルトン-ヤコビ方程式の解 $S$ が、$n$ 個の定数 $alpha_1, dots, alpha_n$ を含むように求まったとします（$S$ に足すだけの定数は、微分すると消えて運動を決めないので、数えません）。

  これを新しい運動量 $P_j = alpha_j$ に選ぶと、新しい座標
  $ Q_j = (partial S) / (partial alpha_j) = beta_j $
  も一定です（$beta_j$ は定数）。この $n$ 本の式が $q_j$ について解けるように定数がとれていれば、$q_j$ が時刻 $t$ と $2 n$~個の定数 $alpha_j$、$beta_j$ で書けます（たとえば $alpha_1$ と $alpha_2$ が和 $alpha_1 + alpha_2$ の形でしか入っていないと、2本の式が同じになって解けません）。

  これが運動です。運動量は $p_j = partial S \/ partial q_j$ で求まります。
]

#step(3, [時刻を含まない $H$ では、$S = W - E t$])[
  $H$ が時刻を含まなければ、$S = W(q) - E t$ とおきます（$E$ は定数）。$partial S \/ partial t = -E$ なので、ハミルトン-ヤコビ方程式は
  $ H (q, (partial W) / (partial q)) = E $
  になり、時刻が消えます。$E$ は $H$ の値、つまりエネルギーです。$E$ を定数 $alpha_1$ に選ぶと、ステップ2の1つめの式は
  $ (partial W) / (partial E) - t = beta_1 $
  です。
]

#example("read-10",title: [自由な物体])[
  $H = p^2 \/ (2 m)$ では、$W' = partial W \/ partial q$ と書くと $(1 \/ (2 m)) (W')^2 = E$ なので、$W = sqrt(2 m E) thin q$ で、$S = sqrt(2 m E) thin q - E t$ です。ステップ3の式は
  $ (partial W) / (partial E) - t = q sqrt(m / (2 E)) - t = beta $
  で、$q = sqrt(2 E \/ m) (t + beta)$ です。運動量は $p = partial S \/ partial q = sqrt(2 m E)$ で一定です。速さ $sqrt(2 E \/ m)$ の等速運動が得られました。
]

#step(4, [単振動：$W$ そのものは求めなくてよい])[
  $H = p^2 \/ (2 m) + (1 \/ 2) m omega^2 q^2$ では、$W' = sqrt(2 m (E - (1 \/ 2) m omega^2 q^2))$ なので、$W$ はこれを $q$ で積分したものです。ステップ3の式で要るのは $partial W \/ partial E$ だけなので、積分記号下の微分を使って、先に $E$ で微分します。

  $a^2 = 2 E \/ (m omega^2)$ とおくと、$2 m (E - (1 \/ 2) m omega^2 q^2) = m^2 omega^2 (a^2 - q^2)$ なので
  $ (partial W) / (partial E) = integral m / sqrt(2 m (E - 1 / 2 m omega^2 q^2)) dif q = 1 / omega integral (dif q) / sqrt(a^2 - q^2) = 1 / omega arcsin(q / a) $
  です（積分の定数は $beta$ に含めます）。ステップ3の式から $arcsin(q \/ a) = omega (t + beta)$ なので
  $ q = sqrt((2 E) / (m omega^2)) sin(omega (t + beta)) $
  です。運動方程式を立てずに、単振動の解が得られました。
]

#readeq[
  - #strong[意味]：$partial W \/ partial E - t = beta$ は、「エネルギーを少し変えたときの $W$ の変わり方」が、時刻とともに一定の速さで増えることを表します。
  - #strong[符号]：$p = partial W \/ partial q$ の根号の符号は、運動の向きで選びます。上の例は $p > 0$ の向きです。$p < 0$ の向きでは、ステップ4の $q$ の式の右辺に負の符号がつきます。$sin$ の中の $beta$ を $pi \/ omega$ ずらせばもとの形に戻るので、ステップ4の式1つで往復の全体を表せます。
  - #strong[単位]：$S$ と $W$ の単位は作用の単位（J·s）で、$partial W \/ partial E$ の単位は時間（s）です。
  - #strong[確かめ]：単振動の結果で、振幅 $sqrt(2 E \/ (m omega^2))$ は、第3節の楕円の横の半径と同じです。
]

#part[主関数の意味]

#step(5, [$S$ は作用])[
  実際の運動にそって、$S(q(t), t)$ の時間変化を、多変数の連鎖律で計算します。$partial S \/ partial q_j = p_j$、$partial S \/ partial t = -H$ なので
  $ (dif S) / (dif t) = sum_j (partial S) / (partial q_j) dot(q)_j + (partial S) / (partial t) = sum_j p_j dot(q)_j - H = L $
  です。したがって、実際の運動にそって、$S$ の増え方は $integral L dif t$ で、$S$ は第12巻の作用を、終わりの位置と時刻の関数として書いたものです。
]

#step(6, [運動量は、$W$ 一定の面に垂直])[
  空間を動く1つの物体（座標 $x$、$y$、$z$）では、$bold(p) = (partial W \/ partial x, partial W \/ partial y, partial W \/ partial z) = nabla W$ です。勾配は等高面に垂直なので、運動量は、$W$ が一定の面に垂直です。

  速度 $bold(p) \/ m$ も同じ向きなので、物体の軌道は、$W$ 一定の面をいつも垂直に横切ります（図7.1）。

  これは、光が進む向き（光線）が、波の山がそろった面（波面）にいつも垂直なのと同じ形です。$W$ 一定の面を「波面」、物体の軌道を「光線」とみると、力学の運動が、波の進み方と同じ言葉で書けます。

  量子力学では、この見方を手がかりに、物体の運動を波で表します（深追い注意）。
]

#zu("7.1", fig71, [一様な重力のもとで、同じエネルギーと同じ水平な運動量をもつ物体の、上がっていく途中の軌道（青）と、$W$ が一定の曲線（橙の破線）。$m = 1$、$g = 1$、$E = 2$、$p_x = 1$ の単位。軌道は、$W$ 一定の曲線を垂直に横切り、運動量（赤）は $nabla W$ の向き。])

#step(7, [変数が分かれる場合])[
  $H$ が、$q_1$ と $p_1$ だけの部分と、$q_2$ と $p_2$ だけの部分の和 $H = H_1 (q_1, p_1) + H_2 (q_2, p_2)$ なら、$W = W_1 (q_1) + W_2 (q_2)$ とおくと
  $ H_1 (q_1, W'_1) + H_2 (q_2, W'_2) = E $
  です。左辺の1つめの項は $q_1$ だけ、2つめは $q_2$ だけの関数なので、和がいつも一定になるには、それぞれが一定でなければなりません。

  $H_1 = E_1$、$H_2 = E_2$（$E_1 + E_2 = E$）として、1自由度の問題2つに分かれます。これを#strong[変数分離]と呼びます。

  ここでは $W$ を和に分けます。積に分ける方法（第11巻第6節）は未習でもかまいません。

  一様な重力の放物運動では、$H = (p_x^2 + p_z^2) \/ (2 m) + m g z$ が、$x$ の部分と $z$ の部分に分かれます。
]

#misread[
  「ハミルトン-ヤコビ方程式を解くには、$W$ を最後まで積分しなければならない」は誤りです。運動を求めるのに要るのは、$W$ を定数 $E$（など）で微分したものだけです。

  ステップ4のように、積分記号下の微分で先に $E$ で微分すると、計算がずっと楽になります。
]

#stuck[
  #qa(
    [ハミルトン-ヤコビ方程式は偏微分方程式で、正準方程式（常微分方程式）より難しく見えます。何がうれしいのですか。],
    [変数分離ができる問題では、偏微分方程式が1変数の積分の組に分かれ、運動の全体が一度に求まります。また、ステップ5・6のように、作用と波面の見方が得られることが大切です。この見方は、作用変数（第8節）や、量子力学の近似（深追い注意）に受け継がれます。],
  )
]

#summary[$K = 0$ にする母関数 $S$ は、ハミルトン-ヤコビ方程式を満たします。\ $S$ は作用で、運動量 $nabla W$ は $W$ 一定の面に垂直です。]

#exercise("E7-0", [同じ高さへ戻るとき],kind:[例題])[
鉛直上向きを $q$ とし、$H=p^2 \/ (2m)+m g q$（$g>0$）とします。高さ0で速さ $v>0$ の球を上に投げ、再び高さ0で受けました。

$S=W(q)-E t$ と書くとき、行きと帰りを同じ $W'(q)$ で表せますか。最高点の高さも求めてください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  一様な重力のもとで、鉛直な向き（上向きに $q$）だけに動く物体 $H = p^2 \/ (2 m) + m g q$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$H(q, W') = E$ から $W'$ を求めなさい（$p > 0$ とします）。],
    [(2)　$partial W \/ partial E$ を、積分記号下の微分で計算しなさい。],
    [(3)　$partial W \/ partial E - t = beta$ から $q(t)$ を求め、鉛直に投げ上げた運動の式になることを確かめなさい。],
  )
]

#exercise("s7.2", [7.2])[
  力を受けずに動く質量 $m$、エネルギー $E>0$ の物体を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　直線の上を動く物体の主関数 $S = sqrt(2 m E) thin q - E t$ について、実際の運動 $q = q_0 + v t$（$v = sqrt(2 E \/ m)$）にそって、時刻0から $t$ までの $S$ の増えた量が $integral_0^t L dif t$ に等しいことを確かめなさい。],
    [(2)　平面の上を動く物体 $H = (p_x^2 + p_y^2) \/ (2 m)$ で、$S = W - E t$、$W = c_x x + c_y y$（$c_x$、$c_y$ は定数）が#box[ハミルトン-ヤコビ]方程式の解になる条件を求めなさい。$W$ が一定の線と物体の軌道は、どんな向きに交わりますか。],
  )
]

#exercise("s7.3", [7.3])[
  平面の等方な振動子 $H = (p_x^2 + p_y^2) \/ (2 m) + (1 \/ 2) m omega^2 (x^2 + y^2)$ を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$W = W_x (x) + W_y (y)$ とおいて、$H(x, y, partial W \/ partial x, partial W \/ partial y) = E$ が、$x$ だけの式と $y$ だけの式に分かれ、それぞれの値が定数 $E_x$、$E_y$（$E_x + E_y = E$）になることを示しなさい。],
    [(2)　各方向の運動を単振動とみて、$x(t)$ と $y(t)$ をエネルギーと位相の定数で書きなさい。$E_x$、$E_y$ はそれぞれ何を表しますか。],
  )
]

#deepdive[
  量子力学の波動関数を $psi = A upright(e)^(ii S \/ planck)$ と書き、$planck$ が小さいとして近似すると、$S$ がハミルトン-ヤコビ方程式を満たすことが示せます。

  この近似（WKB 近似）では、古典力学の作用 $S$ が、波の位相を決めます（第43巻第9節「WKB近似と接続公式」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([新しいハミルトニアンを0にする方針から、ハミルトン-ヤコビ方程式を導ける], [ステップ1・2、ハミルトン-ヤコビ方程式の定義、確認問題7.2(2)]),
  ([$S = W - E t$ と分け、$partial W \/ partial E$ から運動を求められる], [ステップ3・4・7、#study-ref("read-10")[解説例「自由な物体」]、式を読む、よくある誤解、確認問題7.1・7.3]),
  ([$S$ が作用であることと、運動量が $W$ 一定の面に垂直であることを説明できる], [ステップ5・6、図7.1、手が止まりやすいところ、確認問題7.2]),
)

#nextsec([第8節　作用変数と断熱不変量])[
  1自由度の周期運動では、相空間の軌道が囲む面積が、運動の周期を決めます。次の節では、この面積を作用変数と呼び、パラメータをゆっくり変えても作用変数がほとんど変わらないこと（断熱不変量）を導きます。
]
]
