#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：うなり（第7節）のときのエネルギー。振り子1・2のエネルギー（ばねの分を除く）は行き来するが、基準座標ごとのエネルギーは一定
// 単位：mℓ² = 1、ω1 = 1、ω2 = 1.2、θ0 = 1
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.19
  let sy = 4.2
  let T = 32
  let d = 0.1
  let w = 1.1
  let th1(t) = calc.cos(d * t) * calc.cos(w * t)
  let th2(t) = calc.sin(d * t) * calc.sin(w * t)
  let dth1(t) = -d * calc.sin(d * t) * calc.cos(w * t) - w * calc.cos(d * t) * calc.sin(w * t)
  let dth2(t) = d * calc.cos(d * t) * calc.sin(w * t) + w * calc.sin(d * t) * calc.cos(w * t)
  let E1(t) = 0.5 * dth1(t) * dth1(t) + 0.5 * th1(t) * th1(t)
  let E2(t) = 0.5 * dth2(t) * dth2(t) + 0.5 * th2(t) * th2(t)
  xy-axes(x0: 0, x1: T, y0: 0, y1: 0.62, sx: sx, sy: sy, xt: (), yt: (), xl: [$t$], yl: [エネルギー])
  line((0, 0.25 * sy), (T * sx, 0.25 * sy), stroke: (paint: c.green, thickness: 1.0pt, dash: "dashed"))
  line((0, 0.36 * sy), (T * sx, 0.36 * sy), stroke: (paint: c.purple, thickness: 1.0pt, dash: "dashed"))
  fplot(E1, 0, T, sx: sx, sy: sy, n: 400, stroke: (paint: c.blue, thickness: 1.0pt))
  fplot(E2, 0, T, sx: sx, sy: sy, n: 400, stroke: (paint: c.orange, thickness: 1.0pt))
  content((T * sx + 0.1, 0.25 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$q_1$ の分])
  content((T * sx + 0.1, 0.36 * sy), anchor: "west", lab(size: 8pt, fill: c.purple)[$q_2$ の分])
  content((T * sx + 0.1, 0.54 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[振り子1])
  content((T * sx + 0.1, 0.12 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[振り子2])
})

// #study-ref("fig-8.2")[図8.2]：ばねでつながれた2つの原子（質量 m1 < m2）。上：そろって動く（ω = 0）。下：逆向きに、質量に反比例した大きさで動く。重心（×）は動かない
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let spring(x0, x1, y) = {
    let pts = ((x0, y), (x0 + 0.1, y))
    let n = 8
    for j in range(n) {
      let x = x0 + 0.1 + (x1 - x0 - 0.2) * (j + 0.5) / n
      pts.push((x, y + if calc.rem(j, 2) == 0 { 0.11 } else { -0.11 }))
    }
    pts.push((x1 - 0.1, y)); pts.push((x1, y))
    line(..pts, stroke: (paint: c.ink, thickness: 0.6pt))
  }
  let r1 = 0.28
  let r2 = 0.36
  let row(y, d1, d2, ttl) = {
    let a = 0.6
    let b = 3.0
    spring(a + r1, b - r2, y)
    circle((a, y), radius: r1, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    circle((b, y), radius: r2, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
    content((a, y), lab(size: 8pt, fill: c.blue)[$m_1$])
    content((b, y), lab(size: 8pt, fill: c.blue)[$m_2$])
    arr((a, y + 0.42), (a + d1, y + 0.42), color: c.red, w: 1.2pt)
    arr((b, y + 0.48), (b + d2, y + 0.48), color: c.red, w: 1.2pt)
    content((4.0, y), anchor: "west", lab(size: 8pt)[#ttl])
  }
  // 重心：m1 = 1、m2 = 2 として a + (b − a)·2/3
  let xg = 0.6 + 2.4 * 2 / 3
  row(1.3, 0.5, 0.5, [$(1, 1)$：そろって動く（$omega = 0$）])
  row(0, 0.6, -0.3, [$(m_2, -m_1)$：逆向きに動く（$omega = sqrt(k \/ mu)$）])
  for y in (0,) {
    line((xg - 0.07, y - 0.33), (xg + 0.07, y - 0.19), stroke: (paint: c.ink, thickness: 0.7pt))
    line((xg - 0.07, y - 0.19), (xg + 0.07, y - 0.33), stroke: (paint: c.ink, thickness: 0.7pt))
  }
  content((xg, -0.43), anchor: "north", lab(size: 8pt, fill: c.sub)[重心])
})

#opener(no: 8, title: [基準座標], subtitle: [基準振動の大きさを座標にすると、運動もエネルギーも分かれる])

#goals(time: [80〜100分],
  [基準振動の大きさを表す#strong[基準座標]を作り、運動方程式がばらばらの単振動になることを示せる],
  [エネルギーが、基準座標ごとの単振動のエネルギーの和になることを示し、うなりのときのエネルギーの流れを説明できる],
  [質量の違うおもりで、基準振動が質量をかけた内積で直交することを示し、基準座標を求められる],
)

#prereq[第3節（実対称行列の対角化）、第7節（基準振動）、第8巻第7節（質量をかけた内積）、第6巻第3節（換算質量）、第5巻第3節（重心）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第7節では、連成振動のどんな動きも、基準振動の重ね合わせで書けることを見ました。重ね合わせの係数（それぞれの基準振動がどれだけ含まれるかを表す、第7節の $a_i cos omega_i t + b_i sin omega_i t$）は、単振動します。

それなら、はじめからこの係数を変数にとれば、からみ合った問題が、つながりのない単振動の集まりとして書けるはずです。

この節では、この変数（基準座標）を作り、運動方程式もエネルギーも、基準座標ごとの単振動の和に分かれることを確かめます。

うなりで振り子のエネルギーが行き来しても、基準座標ごとのエネルギーは変わらないことも見ます。

最後に、質量の違うおもりに広げます。そのときは、ふつうの内積ではなく、第8巻第7節の質量をかけた内積が主役になり、分子の振動では、重心と換算質量（第6巻）が自然に現れます。

#recall(src: [第3・7節、第8巻第7節、第6巻第3節])[
  - 実対称行列の対角化（第3節）：実対称行列 $B$ は、長さ1の固有ベクトルを列に並べた直交行列 $Q$ で $Q^upright(T) B Q = D$（対角に固有値が並ぶ）と対角化できます。直交行列は長さを変えません（$|Q bold(q)| = |bold(q)|$）。
  - 基準振動（第7節）：$bold(x)'' = -B bold(x)$ の $B$ の固有ベクトルが基準振動の形、固有値が角振動数の2乗です。どんな動きも、基準振動の重ね合わせです。
  - 質量をかけた内積（第8巻第7節）：$chevron.l bold(u), bold(w) chevron.r_m = m_1 u_1 w_1 + dots.c + m_n u_n w_n$ は内積の決まりを満たし、運動エネルギーは $chevron.l bold(x)', bold(x)' chevron.r_m \/ 2$ です。対角に質量が並ぶ行列 $M$ を使うと、$chevron.l bold(u), bold(w) chevron.r_m = bold(u)^upright(T) M bold(w)$ と書けます（成分で計算すると確かめられます）。
  - 換算質量（第6巻第3節）：2つの物体の相対運動は、質量 $mu = m_1 m_2 \/ (m_1 + m_2)$ の1つの物体の運動と同じです。
]

#part[基準座標]

#step(1, [基準振動の大きさを、座標にする])[
  同じ質量 $m$ のおもりの運動方程式を $bold(x)'' = -B bold(x)$（$B = K \/ m$）とします。$B$ を対角化する直交行列 $Q$ の列は、長さ1にそろえた基準振動の形 $bold(u)_1$、…、$bold(u)_n$ です。変位を、この基底で
  $ bold(x) = q_1 bold(u)_1 + dots.c + q_n bold(u)_n = Q mat(q_1; dots.v; q_n) $
  と表し、成分 $q_i$ を新しい変数にします。$Q^(-1) = Q^upright(T)$ なので、$q_i = bold(u)_i dot bold(x)$ です。運動方程式に入れて左から $Q^upright(T)$ をかけると、$Q$ は時刻によらないので
  $ mat(q_1; dots.v; q_n)'' = -Q^upright(T) B Q mat(q_1; dots.v; q_n) = -D mat(q_1; dots.v; q_n), quad "つまり" quad q''_i = -omega_i^2 q_i $
  です。#strong[$q_i$ は、ほかの変数とつながりのない単振動をします]。

  たとえば、第8巻第8節の、3本の同じばねでつながれた2つのおもりでは
  $ q_1 = (x_1 + x_2) / sqrt(2), quad q_2 = (x_1 - x_2) / sqrt(2) $
  です。運動方程式
  $ x''_1 = -k / m (2 x_1 - x_2), quad x''_2 = -k / m (2 x_2 - x_1) $
  を足したり引いたりすると
  $ (x_1 + x_2)'' = -k / m (x_1 + x_2), quad (x_1 - x_2)'' = -(3 k) / m (x_1 - x_2) $
  で、たしかにばらばらの単振動です。
]

#definition(title: [定義　基準座標])[
  連成振動の変位を、基準振動の形を基底にして表したときの成分 $q_1$、…、$q_n$ を、#strong[基準座標]（normal coordinates）と呼びます。

  基準座標で書くと、運動方程式は $q''_i = -omega_i^2 q_i$ と、ばらばらの単振動になります。
]

#step(2, [エネルギーも、ばらばらの和になる])[
  運動エネルギーを $T$ と書きます（この巻では $K$ をばねの行列に使うので、第1巻の $K$ とは別の文字にします）。

  $T = m |bold(x)'|^2 \/ 2$ です。$bold(x)' = Q bold(q)'$（$bold(q) = (q_1, dots, q_n)$）で、$Q$ は長さを変えないので、$|bold(x)'|^2 = q'^2_1 + dots.c + q'^2_n$ です。ポテンシャルエネルギーは $U = bold(x)^upright(T) K bold(x) \/ 2$ で、$Q^upright(T) K Q = m D$ なので
  $ U = 1 / 2 bold(q)^upright(T) Q^upright(T) K Q bold(q) = m / 2 (omega_1^2 q_1^2 + dots.c + omega_n^2 q_n^2) $
  です。合わせると
  $ E = T + U = sum_(i = 1)^n E_i, quad E_i = m / 2 (q'^2_i + omega_i^2 q_i^2) $
  で、全体のエネルギーは、基準座標ごとの単振動のエネルギーの和です。それぞれの $E_i$ は、$q''_i = -omega_i^2 q_i$ から
  $ E'_i = m (q'_i q''_i + omega_i^2 q_i q'_i) = m q'_i (q''_i + omega_i^2 q_i) = 0 $
  で、一定です。#strong[基準座標の間では、エネルギーは行き来しません]。
]

#readeq[
  - #strong[意味]：全体のエネルギーは、基準座標ごとの単振動のエネルギーの和で、それぞれが一定です。エネルギーが行き来して見えるのは、おもりのあいだのことで、基準座標のあいだではありません。
  - #strong[単位]：$Q$ の成分は単位のない数なので、$q_i$ は $bold(x)$ と同じ長さの単位（m）をもち、$E_i$ はエネルギーの単位（J）です。
  - #strong[確かめ]：3本の同じばねの2つのおもりで、ポテンシャルエネルギーを基準座標で書くと
    $ U = k / 2 (x_1^2 + (x_1 - x_2)^2 + x_2^2) = k / 2 (q_1^2 + 3 q_2^2) $
    です。ステップ1の $q_1$、$q_2$ を入れて確かめられます。$m \/ 2$ でくくると、係数は $omega_1^2 = k \/ m$、$omega_2^2 = 3 k \/ m$ と一致します。
]

#example("read-8",title: [うなりのとき、エネルギーはどこを流れるか])[
  第7節ステップ4の振り子では、基準座標は $q_1 = (theta_1 + theta_2) \/ sqrt(2)$、$q_2 = (theta_1 - theta_2) \/ sqrt(2)$ です。振り子1だけを $theta_0$ 傾けてはなしたので
  $ q_1 = theta_0 / sqrt(2) cos omega_1 t, quad q_2 = theta_0 / sqrt(2) cos omega_2 t $
  です（$theta_1 = theta_0 (cos omega_1 t + cos omega_2 t) \/ 2$、$theta_2 = theta_0 (cos omega_1 t - cos omega_2 t) \/ 2$ から計算しました）。この振り子の運動エネルギーは $m ell^2 (theta'^2_1 + theta'^2_2) \/ 2$、ポテンシャルエネルギーは $m ell^2 bold(theta)^upright(T) B bold(theta) \/ 2$（第5節確認問題5.4）なので、ステップ2の $m$ を $m ell^2$ に読みかえて
  $ E_1 = (m ell^2) / 2 (q'^2_1 + omega_1^2 q_1^2) = (m ell^2 omega_1^2 theta_0^2) / 4, quad E_2 = (m ell^2 omega_2^2 theta_0^2) / 4 $
  で、どちらも一定です。一方、それぞれの振り子のエネルギーは、ゆっくり行き来します（図8.1）。

  #strong[エネルギーが流れているのは振り子どうしの間で、基準座標どうしの間ではありません]。

  振り子1と2を見ると行き来して見えるのは、2つの基準振動の位相の差がゆっくり変わり、強め合う振り子が入れかわるからです。
]

#zu("8.1", fig81, [第7節のうなりのときのエネルギー（$m ell^2 = 1$、$omega_1 = 1$、$omega_2 = 1.2$、$theta_0 = 1$ の例）。振り子1（青）と振り子2（橙）のエネルギー（ばねの分を除く）はゆっくり行き来するが、基準座標 $q_1$（緑の破線）と $q_2$（紫の破線）のエネルギーは、どちらも一定。])

#part[質量の違うおもり]

#step(3, [質量が違うと、何が変わるか])[
  おもりの質量が $m_1$、…、$m_n$ と違うとき、運動方程式は、対角に質量が並ぶ行列 $M$ を使って
  $ M bold(x)'' = -K bold(x) $
  です。第7節と同じように $bold(x) = bold(v) cos(omega t - phi)$ を入れると
  $ K bold(v) = omega^2 M bold(v), quad "つまり" quad (K - omega^2 M) bold(v) = bold(0) $
  です。$bold(v) != bold(0)$ の解があるのは、$det(K - omega^2 M) = 0$ のときで、これが $omega^2$ を決める式です。

  2つの基準振動 $K bold(v)_i = omega_i^2 M bold(v)_i$、$K bold(v)_j = omega_j^2 M bold(v)_j$ を比べます。1つ目に左から $bold(v)_j^upright(T)$、2つ目に左から $bold(v)_i^upright(T)$ をかけると
  $ bold(v)_j^upright(T) K bold(v)_i = omega_i^2 bold(v)_j^upright(T) M bold(v)_i, quad bold(v)_i^upright(T) K bold(v)_j = omega_j^2 bold(v)_i^upright(T) M bold(v)_j $
  です。$K$ と $M$ は対称なので、1つの数を転置しても同じことから、2つの式の左辺は等しく、$bold(v)_j^upright(T) M bold(v)_i = bold(v)_i^upright(T) M bold(v)_j$ です。引くと
  $ (omega_i^2 - omega_j^2) chevron.l bold(v)_i, bold(v)_j chevron.r_m = 0 $
  で、#strong[角振動数の違う基準振動は、質量をかけた内積で直交します]。ふつうの内積で直交するとは限りません。

  $n$ 個の基準振動がそろうことは、$bold(w) = M^(1 \/ 2) bold(v)$ とおくと、$K bold(v) = omega^2 M bold(v)$ が、対称な行列 $M^(-1 \/ 2) K M^(-1 \/ 2)$ の固有値の問題 $M^(-1 \/ 2) K M^(-1 \/ 2) bold(w) = omega^2 bold(w)$ になること（$M^(plus.minus 1 \/ 2)$ は対角に $sqrt(m_i)$、$1 \/ sqrt(m_i)$ が並ぶ行列）と、第3節の結果からわかります。
]

#example("read-9",title: [ばねでつながれた2つの原子])[
  質量 $m_1$、$m_2$ の2つの原子が、ばね定数 $k$ のばねでつながれ、一直線の上だけを動くとします（壁にはつながっていません）。

  運動方程式は $m_1 x''_1 = k (x_2 - x_1)$、$m_2 x''_2 = -k (x_2 - x_1)$ なので
  $ K = k mat(1, -1; -1, 1), quad M = mat(m_1, 0; 0, m_2) $
  です。
  $ det(K - omega^2 M) = (k - m_1 omega^2)(k - m_2 omega^2) - k^2 = omega^2 (m_1 m_2 omega^2 - k (m_1 + m_2)) $
  なので、$omega^2$ は0と
  $ omega^2 = (k (m_1 + m_2)) / (m_1 m_2) = k / mu, quad mu = (m_1 m_2) / (m_1 + m_2) quad "（換算質量）" $
  です。$(K - omega^2 M) bold(v) = bold(0)$ の1行目から、基準振動の形は

  - $omega = 0$：$(1, 1)$。2つがそろって動き、ばねは伸びないので、振動しません。
  - $omega = sqrt(k \/ mu)$：$(m_2, -m_1)$。逆向きに、質量に反比例した大きさで動きます。

  です（#study-ref("fig-8.2")[図8.2]）。質量をかけた内積は $m_1 dot 1 dot m_2 + m_2 dot 1 dot (-m_1) = 0$ で直交しますが、ふつうの内積は $m_2 - m_1$ で、$m_1 != m_2$ なら直交しません。
]

#zu("8.2", fig82, [ばねでつながれた2つの原子（図は $m_2 = 2 m_1$）の基準振動。上：$(1, 1)$ は、2つがそろって動く動きで、ばねは伸びず、戻す力がない（$omega = 0$）。下：$(m_2, -m_1)$ は、逆向きに、軽いほうが大きく動く振動で、重心（×）は動かない。])

#step(4, [質量が違うときの基準座標])[
  基準振動の形 $bold(v)_1$、…、$bold(v)_n$ を基底にして、$bold(x) = q_1 bold(v)_1 + dots.c + q_n bold(v)_n$ と表します。$bold(v)_i$ は質量をかけた内積で直交するので、両辺と $bold(v)_i$ の質量をかけた内積をとると
  $ q_i = (chevron.l bold(v)_i, bold(x) chevron.r_m) / (chevron.l bold(v)_i, bold(v)_i chevron.r_m) $
  です。これが基準座標です。運動方程式に入れると、$K bold(v)_j = omega_j^2 M bold(v)_j$ から
  $ M sum_j q''_j bold(v)_j = -sum_j q_j K bold(v)_j = -sum_j omega_j^2 q_j M bold(v)_j $
  で、左から $bold(v)_i^upright(T)$ をかけると、直交からほかの項が消えて $q''_i = -omega_i^2 q_i$ です。エネルギーも、$M_i = chevron.l bold(v)_i, bold(v)_i chevron.r_m$ とおくと
  $ E = sum_(i = 1)^n M_i / 2 (q'^2_i + omega_i^2 q_i^2) $
  と、ばらばらの和になります（運動エネルギー $chevron.l bold(x)', bold(x)' chevron.r_m \/ 2$ と、ポテンシャルエネルギー $bold(x)^upright(T) K bold(x) \/ 2$ に入れ、$K bold(v)_j = omega_j^2 M bold(v)_j$ と直交を使います）。

  #study-ref("read-9")[解説例「ばねでつながれた2つの原子」]では、$(1, 1)$ の基準座標は
  $ q_1 = (m_1 x_1 + m_2 x_2) / (m_1 + m_2) $
  で、#strong[重心の位置そのもの]です。$q_1$ は $q''_1 = 0$ で、重心は等速で動きます。$(m_2, -m_1)$ の基準座標は $q_2 = (x_1 - x_2) \/ (m_1 + m_2)$ で、2つの原子の間の距離の変わり方を表します。

  $M_2 = m_1 m_2^2 + m_2 m_1^2 = m_1 m_2 (m_1 + m_2)$ なので、そのエネルギーの運動の部分は
  $ M_2 / 2 q'^2_2 = (m_1 m_2 (m_1 + m_2)) / 2 dot ((x_1 - x_2)')^2 / (m_1 + m_2)^2 = mu / 2 ((x_1 - x_2)')^2 $
  で、第6巻の「換算質量 $mu$ の1つの物体の運動」が、基準座標から自然に出てきます。
]

#misread[
  「基準振動の形は、いつもふつうの内積で直交する」は誤りです。質量がすべて等しいときは $B = K \/ m$ が対称なので、ふつうの内積で直交するように選べます。

  #study-ref("read-9")[解説例「ばねでつながれた2つの原子」]では、$(1, 1)$ と $(m_2, -m_1)$ のふつうの内積は $m_2 - m_1$ です。質量が違うときに直交するのは、質量をかけた内積です。

  基準座標を取り出すときも、質量をかけた内積を使います。ふつうの内積で $q_1 = (x_1 + x_2) \/ 2$ としてしまうと、重心にならず、運動方程式もばらばらになりません。
]

#stuck[
  #qa(
    [基準座標 $q_i$ は、長さの単位をもつのですか。],
    [基準振動の形 $bold(v)_i$ の大きさの決め方しだいです。ステップ1のように $bold(v)_i$ を大きさ1にそろえると、$q_i$ は変位と同じ長さの単位をもちます。#study-ref("read-9")[解説例「ばねでつながれた2つの原子」]の $(m_2, -m_1)$ のように質量の単位をもつ形を使うと、$q_2$ の単位は長さ÷質量になり、そのかわり $M_2$ の単位が質量の3乗になって、エネルギーの単位はちゃんとそろいます。$bold(v)_i$ の選び方を変えても、$q_i bold(v)_i$（その基準振動の分の変位）は変わりません。],
  )
]

#summary[基準座標で書くと、運動方程式もエネルギーも、ばらばらの単振動の和になります。質量が違うときは、質量をかけた内積で直交する形を基底にします。]

#exercise("E8-0", [振れ幅から質量を測る],kind:[例題])[
水平面で、質量 1.0~kg の物体と質量のわからない物体が、ばね1本でつながれています。水平方向の外力はありません。

2つの変位を自然長のときの各位置から同じ向きに測ると、次のようになりました。$t$ は秒、$d>0$ は長さです。
$ x_1(t)=2d cos(6t), quad x_2(t)=-d cos(6t) $
未知の質量とばね定数を求めましょう。2つが逆向きに動くと分かるだけでも、質量は決まるでしょうか。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  第7節確認問題7.1の2つのおもり（壁とのばね $k$、おもりどうしのばね $k_"c"$）について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　基準座標 $q_1$、$q_2$ を、$x_1$、$x_2$ で表しなさい（形は長さ1にそろえなさい）。],
    [(2)　運動方程式から、$q_1$、$q_2$ がばらばらの単振動をすることを確かめなさい。],
    [(3)　全体のエネルギーを $q_1$、$q_2$ で書き、基準座標ごとの和になることを確かめなさい。],
  )
]

#exercise("s8.2", [8.2])[
  第7節ステップ4のうなりでは、$delta = (omega_2 - omega_1) \/ 2$、$overline(omega) = (omega_1 + omega_2) \/ 2$ として
  $ theta_1 = theta_0 cos delta t space cos overline(omega) t, quad theta_2 = theta_0 sin delta t space sin overline(omega) t $
  でした。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$t = 0$ と $t = pi \/ (omega_2 - omega_1)$ で、振り子1・2の振れ幅 $theta_0 abs(cos delta t)$、$theta_0 abs(sin delta t)$ を求めなさい。],
    [(2)　同じ2つの時刻で、基準座標 $q_1$、$q_2$ の振れ幅（単振動の振幅）を求めなさい。],
    [(3)　(1)・(2) から、エネルギーの流れについて言えることを答えなさい。],
  )
]

#exercise("s8.3", [8.3])[
  質量 $m$ と $2m$ の原子がばね定数 $k$ のばね1本でつながれ、外力を受けず直線上を動きます。自然長の位置から同じ向きに測った変位を $x_1,x_2$ とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　振動する基準振動の角振動数と形を求めなさい。],
    [(2)　2つの基準振動の形が、質量をかけた内積で直交し、ふつうの内積では直交しないことを確かめなさい。],
    [(3)　平行移動の形を $(1,1)$、振動の形を第2成分が $-1$ になるように選びます。この順に基準座標 $q_1,q_2$ を $x_1,x_2$ で表しなさい。],
  )
]

#exercise("s8.4", [8.4])[
  質量 $m$ と $2 m$ の2つのおもりを、3本の同じばね（ばね定数 $k$）で、両側の壁とたがいにつなぎます。

  運動方程式は $M bold(x)'' = -K bold(x)$（$K$ は1行目が $(2 k, -k)$、2行目が $(-k, 2 k)$、$M$ は対角に $m$、$2 m$）です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$u = m omega^2 \/ k$ とおいて、$det(K - omega^2 M) = 0$ を $u$ の2次方程式にし、2つの角振動数を求めなさい。],
    [(2)　基準振動の形を求め、質量をかけた内積で直交することを確かめなさい。],
  )
]

#deepdive[
  一般のポテンシャルエネルギーの、安定なつり合いのまわりの小さな振動も、運動エネルギーとポテンシャルエネルギーを2次形式で近似し、運動エネルギーの行列（質量行列）を使った内積で直交する基準振動に分けられます（第13巻第4節「微小振動の一般論」）。

  結晶の中の原子の振動も、基準座標に分けると、たがいに独立な単振動の集まりになり、量子力学ではそれぞれの単振動のエネルギーが飛び飛びの値をとります。

  これが、固体の熱や音を説明するときの出発点です（第52巻第6節「フォノン」）。
]

#part[要点・関連節]

#clear-check(
  ([基準座標を作り、運動方程式がばらばらの単振動になることを示せる], [ステップ1、基準座標の定義、確認問題8.1]),
  ([エネルギーが基準座標ごとの和になることを示し、うなりのときのエネルギーの流れを説明できる], [ステップ2、#study-ref("read-8")[解説例「うなりのとき、エネルギーはどこを流れるか」]、図8.1、確認問題8.1・8.2]),
  ([質量の違うおもりで、基準振動が質量をかけた内積で直交することを示し、基準座標を求められる], [ステップ3・4、#study-ref("read-9")[解説例「ばねでつながれた2つの原子」]、#study-ref("fig-8.2")[図8.2]、よくある誤解、手が止まりやすいところ、確認問題8.3・8.4]),
)

#nextsec([第9節　たくさんの質点の振動])[
  ここまでは、おもりの数が2つか3つの場合を調べました。次の節では、同じおもりがたくさん並んだ列の基準振動を、行列の固有ベクトルとして正弦関数の形で求め、角振動数が波長によって決まる関係（分散関係）を導きます。
]
