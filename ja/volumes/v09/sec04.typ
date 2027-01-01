#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：平面を角 θ だけ回す。左：x の向きの往復（青）は、別の向きの往復（赤の破線）になる。
// 中：反時計回りの円運動は同じ円運動のままで、出発点が θ だけ先へ進む。右：時計回りでは、出発点が θ だけ後ろへ戻る
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 0.85
  let th = 50
  let pt(ox, a) = (ox + r * calc.cos(a * 1deg), r * calc.sin(a * 1deg))
  let axes(ox) = {
    line((ox - 1.15, 0), (ox + 1.15, 0), stroke: (paint: c.line, thickness: 0.5pt))
    line((ox, -1.15), (ox, 1.15), stroke: (paint: c.line, thickness: 0.5pt))
  }
  // 左：直線の往復
  axes(0)
  line(pt(0, 180), pt(0, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  line(pt(0, 180 + th), pt(0, th), stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  arc((0, 0), start: 0deg, stop: th * 1deg, radius: 0.45, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content((0.62 * calc.cos(25deg), 0.62 * calc.sin(25deg)), lab(size: 8pt)[$theta$])
  content((0, -1.3), anchor: "north", lab(size: 8pt)[$x$ の向きの往復])
  // 中：反時計回り
  let ox = 3.0
  axes(ox)
  circle((ox, 0), radius: r, stroke: (paint: c.blue, thickness: 1.1pt))
  arc((ox, 0), start: 115deg, stop: 150deg, radius: r, anchor: "origin", stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.6))
  arc((ox, 0), start: 0deg, stop: th * 1deg, radius: r + 0.16, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  circle(pt(ox, 0), radius: 0.07, fill: c.blue, stroke: none)
  circle(pt(ox, th), radius: 0.07, fill: c.red, stroke: none)
  content((ox, -1.3), anchor: "north", lab(size: 8pt)[反時計回り $(1, ii)$])
  // 右：時計回り
  let ox2 = 6.0
  axes(ox2)
  circle((ox2, 0), radius: r, stroke: (paint: c.orange, thickness: 1.1pt))
  arc((ox2, 0), start: 150deg, stop: 115deg, radius: r, anchor: "origin", stroke: (paint: c.orange, thickness: 1.1pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  arc((ox2, 0), start: 0deg, stop: th * 1deg, radius: r + 0.16, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  circle(pt(ox2, 0), radius: 0.07, fill: c.orange, stroke: none)
  circle(pt(ox2, th), radius: 0.07, fill: c.red, stroke: none)
  content((ox2, -1.3), anchor: "north", lab(size: 8pt)[時計回り $(1, -ii)$])
})

#opener(no: 4, title: [エルミート行列], subtitle: [転置して共役をとっても変わらない行列は、固有値が実数で、\ ユニタリ行列で対角化できる])

#goals(time: [70〜90分],
  [#strong[エルミート行列]を見分け、$chevron.l bold(z), H bold(z) chevron.r$ と固有値が実数であることを示せる],
  [違う固有値の固有ベクトルがエルミート内積で直交することを示し、ユニタリ行列 $U$ で $U^dagger H U$ と対角化できる],
  [平面の回転が、円運動の基底では対角になることを、エルミート行列を使って説明できる],
)

#prereq[第3節（実対称行列の対角化）、第8巻第9節（エルミート内積、エルミート共役、ユニタリ行列）、第3巻第7節（複素表示）、第2巻第7節（オイラーの公式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

振動を複素振幅で表すと（第3巻第7節）、いくつもの振動をまとめたものは、成分が複素数のベクトルになります。

第8巻第9節では、平面の上の円運動が、複素振幅の組 $(1, ii)$ と $(1, -ii)$ で表せることを見ました。量子力学では、状態そのものが、成分が複素数のベクトルです。

このようなベクトルにかける行列で、第3節の実対称行列と同じように、固有値が実数で、直交する固有ベクトルで対角化できるのは、どんな行列でしょうか。

答えは、転置して共役をとっても変わらない行列（エルミート行列）です。量子力学では、エネルギーや角運動量のような測れる量が、エルミート行列で表され、測って得られる値はその固有値です。

測った値が実数になるのは、この節で示す性質のおかげです。また、第1節で固有値が複素数になった回転行列が、円運動の基底では対角になることも、エルミート行列を通して見えてきます。

#recall(src: [第3節、第8巻第9節、第3巻第7節、第2巻第7節])[
  - エルミート内積（第8巻第9節）：$chevron.l bold(z), bold(w) chevron.r = overline(z_1) w_1 + dots.c + overline(z_n) w_n$ で、左のベクトルの成分の共役をとります。$chevron.l bold(z), bold(z) chevron.r = |z_1|^2 + dots.c + |z_n|^2$ は、$bold(z) != bold(0)$ なら正の実数です。入れかえると共役になり（$chevron.l bold(w), bold(z) chevron.r = overline(chevron.l bold(z)\, bold(w) chevron.r)$）、左のベクトルの数倍は共役になって出ます（$chevron.l c bold(z), bold(w) chevron.r = overline(c) chevron.l bold(z), bold(w) chevron.r$）。
  - エルミート共役（第8巻第9節）：$A$ を転置して成分の共役をとった行列が $A^dagger$ で、$chevron.l bold(z), A bold(w) chevron.r = chevron.l A^dagger bold(z), bold(w) chevron.r$、$(A B)^dagger = B^dagger A^dagger$ です。
  - ユニタリ行列（第8巻第9節）：$U^dagger U = I$ を満たす行列で、列がエルミート内積の正規直交基底をなすことと同じです。$U^(-1) = U^dagger$ です。
  - 実対称行列の対角化（第3節）：実対称行列 $A$ は、たがいに直交する長さ1の固有ベクトルを並べた直交行列 $Q$ で、$Q^upright(T) A Q$ と対角化できます。固有値が縮退していても成り立ちます。
  - オイラーの公式（第2巻第7節）：$upright(e)^(ii theta) = cos theta + ii sin theta$ です。
  - 複素表示（第3巻第7節）：振動を $x(t) = op("Re") [A upright(e)^(-ii omega t)]$ と書き、$A$ を複素振幅と呼びます。
]

#part[エルミート行列]

#definition(title: [定義　エルミート行列])[
  エルミート共役をとっても変わらない（$H^dagger = H$、つまり $h_(i j) = overline(h_(j i))$）$n$ 行 $n$ 列の複素数の行列 $H$ を、#strong[エルミート行列]（Hermitian matrix）と呼びます。
]

#readeq[
  - #strong[意味]：対角線について折り返した位置に、共役な複素数が並ぶ行列です。
  - #strong[対角]：$i = j$ とおくと $h_(i i) = overline(h_(i i))$ なので、対角の成分は実数です。
  - #strong[実数なら]：成分がすべて実数なら、$H^dagger = H^upright(T)$ なので、エルミート行列は実対称行列です。第3節の行列は、すべてエルミート行列の仲間です。
  - #strong[確かめ]：1行目が $(0, -ii)$、2行目が $(ii, 0)$ の行列 $H$ を転置すると、1行目が $(0, ii)$、2行目が $(-ii, 0)$ で、共役をとると $H$ に戻ります。
]

#step(1, [内積の中では、どちらにかけても同じ])[
  エルミート行列 $H$ では、エルミート共役の性質 $chevron.l bold(z), A bold(w) chevron.r = chevron.l A^dagger bold(z), bold(w) chevron.r$ で $A^dagger = H$ となるので
  $ chevron.l bold(z), H bold(w) chevron.r = chevron.l H bold(z), bold(w) chevron.r $
  です。第3節ステップ1の、実対称行列の式と同じ形です。とくに $bold(w) = bold(z)$ とすると、右辺は入れかえの性質で $overline(chevron.l bold(z)\, H bold(z) chevron.r)$ に等しいので
  $ chevron.l bold(z), H bold(z) chevron.r = overline(chevron.l bold(z)\, H bold(z) chevron.r) $
  で、#strong[$chevron.l bold(z), H bold(z) chevron.r$ はどんな $bold(z)$ でも実数]です。たとえば、確かめの $H$ と $bold(z) = (1, 1 + ii)$ では、$H bold(z) = (-ii (1 + ii), space ii) = (1 - ii, space ii)$ で
  $ chevron.l bold(z), H bold(z) chevron.r = overline(1) (1 - ii) + overline((1 + ii)) ii = 1 - ii + (1 - ii) ii = 1 - ii + ii + 1 = 2 $
  と、たしかに実数です。
]

#step(2, [固有値は実数])[
  $H bold(v) = lambda bold(v)$（$bold(v) != bold(0)$）とすると、右のベクトルの数倍はそのまま外に出るので
  $ chevron.l bold(v), H bold(v) chevron.r = lambda chevron.l bold(v), bold(v) chevron.r $
  です。左辺はステップ1から実数で、$chevron.l bold(v), bold(v) chevron.r$ は正の実数なので、$lambda = chevron.l bold(v), H bold(v) chevron.r \/ chevron.l bold(v), bold(v) chevron.r$ は実数です。#strong[エルミート行列の固有値は、すべて実数です]。成分が複素数でも、固有値は実数になります。
]

#step(3, [違う固有値の固有ベクトルは、直交する])[
  $H bold(v)_1 = lambda_1 bold(v)_1$、$H bold(v)_2 = lambda_2 bold(v)_2$ で、$lambda_1 != lambda_2$ とします。ステップ1の式に $bold(z) = bold(v)_1$、$bold(w) = bold(v)_2$ を入れます。左辺は $lambda_2 chevron.l bold(v)_1, bold(v)_2 chevron.r$ です。右辺は、左のベクトルの数倍が共役になって出るので $overline(lambda_1) chevron.l bold(v)_1, bold(v)_2 chevron.r$ ですが、ステップ2から $lambda_1$ は実数なので $overline(lambda_1) = lambda_1$ です。したがって
  $ (lambda_1 - lambda_2) chevron.l bold(v)_1, bold(v)_2 chevron.r = 0 $
  で、$chevron.l bold(v)_1, bold(v)_2 chevron.r = 0$ です。#strong[違う固有値の固有ベクトルは、エルミート内積で直交します]。ここでは、固有値が実数なので共役をとっても値が変わらないことを使いました。
]

#part[ユニタリ行列で対角化する]

#step(4, [固有ベクトルを長さ1にそろえて並べる])[
  固有値がすべて違えば、固有ベクトルをそれぞれ長さ1（$chevron.l bold(u)_i, bold(u)_i chevron.r = 1$）にそろえたもの $bold(u)_i$ は、エルミート内積の正規直交基底です。

  これを列に並べた $U$ はユニタリ行列で、$U^(-1) = U^dagger$ です。第2節の対角化の $P$ として $U$ を使うと
  $ U^dagger H U = D $
  です。$U^dagger H U$ の $(i, j)$ 成分は、$U^dagger$ の $i$ 行目（$bold(u)_i$ の成分の共役）と $H bold(u)_j = lambda_j bold(u)_j$ の積なので、$chevron.l bold(u)_i, H bold(u)_j chevron.r = lambda_j chevron.l bold(u)_i, bold(u)_j chevron.r$ で、$i = j$ なら $lambda_j$、違えば0です。
]

#example("read-5",title: [確かめの行列を、ユニタリ行列で対角化する])[
  $ H = mat(0, -ii; ii, 0) $
  の固有方程式は
  $ det mat(-lambda, -ii; ii, -lambda) = lambda^2 - (-ii)(ii) = lambda^2 - 1 = 0 $
  で、固有値は $1$ と $-1$ です。$lambda = 1$ では、$H - I$ の1行目 $(-1, -ii)$ から $-v_1 - ii v_2 = 0$ で、$v_2 = 1$ とすると $v_1 = -ii$ です。

  全体に $ii$ をかけて $(1, ii)$ とします。$lambda = -1$ では、$H + I$ の1行目 $(1, -ii)$ から $v_1 = ii v_2$ で、同じように $(1, -ii)$ です。

  どちらも長さの2乗が $1 + 1 = 2$ なので
  $ bold(u)_1 = 1 / sqrt(2) (1, ii), quad bold(u)_2 = 1 / sqrt(2) (1, -ii), quad U = 1 / sqrt(2) mat(1, 1; ii, -ii), quad U^dagger = 1 / sqrt(2) mat(1, -ii; 1, ii) $
  です。これは、第8巻第9節の、反時計回りと時計回りの円運動の基底 $bold(e)_+$、$bold(e)_-$ そのものです。$H U$ の列は $H (1, ii) = (1, ii)$ と $H (1, -ii) = (-1, ii)$ を $sqrt(2)$ で割ったものなので
  $ U^dagger H U = 1 / 2 mat(1, -ii; 1, ii) mat(1, -1; ii, ii) = 1 / 2 mat(1 - ii dot ii, -1 - ii dot ii; 1 + ii dot ii, -1 + ii dot ii) = mat(1, 0; 0, -1) $
  です。
]

#step(5, [固有値が重なっても、対角化できる])[
  第3節ステップ6と同じ手順が、そのまま使えます。転置を $dagger$ に、直交行列をユニタリ行列に、内積をエルミート内積に置きかえたものです。

  - $H$ には固有値 $lambda_1$（実数）と、長さ1の固有ベクトル $bold(u)_1$ があります。$bold(u)_1$ を1本目として、グラム-シュミットの直交化（エルミート内積で、それまでのベクトルの向きの部分 $chevron.l bold(u)_1, bold(w) chevron.r bold(u)_1$ を引く）で正規直交基底を作り、列に並べたユニタリ行列を $U_1$ とします。
  - 1列目：$U_1^dagger H U_1$ の1列目は、$H bold(u)_1 = lambda_1 bold(u)_1$ に左から $U_1^dagger$ をかけたものです。$U_1$ の列と $bold(u)_1$ のエルミート内積は1、0、…、0なので、1列目は $(lambda_1, 0, dots, 0)$ です。
  - 1行目：$(U_1^dagger H U_1)^dagger = U_1^dagger H^dagger U_1 = U_1^dagger H U_1$ なので、これもエルミート行列です。1行目は、1列目の成分の共役を並べたものなので、$lambda_1$ が実数であることから $(lambda_1, 0, dots, 0)$ です。
  - くり返し：残りの右下の部分もエルミート行列なので、同じことをくり返せます。ユニタリ行列の積もユニタリ行列です（$(U_1 U_2)^dagger U_1 U_2 = U_2^dagger U_1^dagger U_1 U_2 = I$）。

  こうして、#strong[エルミート行列は、固有値が縮退していても、ユニタリ行列 $U$ で $U^dagger H U = D$ と対角化でき、$D$ の対角には実数の固有値が並びます]。
]

#part[回転と円運動]

#step(6, [回転は、円運動の基底で対角になる])[
  第1節の回転行列 $R(theta)$（ステップ5、確認問題1.4）は、対称でもエルミート行列でもなく、固有値は複素数でした。

  $H bold(u) = plus.minus bold(u)$ のとき $(a I + b H) bold(u) = (a plus.minus b) bold(u)$ なので、$H$ の固有ベクトルは、単位行列と $H$ を組み合わせた $a I + b H$ の固有ベクトルでもあります。

  そこで、$R(theta)$ をこの形に書きなおします。
  $ cos theta I - ii sin theta H = mat(cos theta, -ii (-ii) sin theta; -ii dot ii sin theta, cos theta) = mat(cos theta, -sin theta; sin theta, cos theta) = R(theta) $
  です。$H bold(u)_1 = bold(u)_1$、$H bold(u)_2 = -bold(u)_2$ なので、オイラーの公式を使って
  $ R(theta) bold(u)_1 = (cos theta - ii sin theta) bold(u)_1 = upright(e)^(-ii theta) bold(u)_1, quad R(theta) bold(u)_2 = (cos theta + ii sin theta) bold(u)_2 = upright(e)^(ii theta) bold(u)_2 $
  です。#strong[$R(theta)$ の固有ベクトルは、$H$ と同じ円運動の基底で]、固有値は $upright(e)^(minus.plus ii theta)$ です。

  $U^dagger R(theta) U$ は、対角に $upright(e)^(-ii theta)$、$upright(e)^(ii theta)$ が並ぶ対角行列になります。$theta = 90 degree$ では、$(1, -ii)$ の固有値は $upright(e)^(ii pi \/ 2) = ii$ で、第1節の結果と一致します。

  この固有値の意味を、図4.1で見ます。$x$ の向きの往復を回すと別の向きの往復になり、もとの動きの数倍ではありません。一方、反時計回りの円運動
  $ bold(r)(t) = op("Re")[(1, ii) upright(e)^(-ii omega t)] = (cos omega t, sin omega t) $
  を回しても、同じ円の上を同じ向きに回る動きで、出発点が $theta$ だけ先へ進む（時間を $theta \/ omega$ だけ進めた）だけです。

  時間を進めると、$upright(e)^(-ii omega (t + theta \/ omega)) = upright(e)^(-ii theta) upright(e)^(-ii omega t)$ なので、複素振幅は $upright(e)^(-ii theta)$ 倍になります。これが固有値 $upright(e)^(-ii theta)$ の意味です。時計回りの円運動では、回すと出発点が後ろへ戻るので、$upright(e)^(ii theta)$ 倍です。
]

#zu("4.1", fig41, [平面を角 $theta$ だけ回す（$R(theta)$）。左：$x$ の向きの往復（青）は、回すと別の向きの往復（赤の破線）になり、もとの動きの数倍ではない。中：反時計回りの円運動は、回しても同じ円運動で、$t = 0$ の位置（青の点）が $theta$ だけ先の位置（赤の点）に移るだけ。複素振幅は $upright(e)^(-ii theta)$ 倍になる。右：時計回りの円運動では、$t = 0$ の位置が動きと逆の向きに $theta$ だけ移り、複素振幅は $upright(e)^(ii theta)$ 倍になる。])

#misread[
  「エルミート行列は、転置しても変わらない」は誤りです。転置して、さらに共役をとって、はじめて元に戻ります。

  確かめの $H$ を転置すると、1行目が $(0, ii)$、2行目が $(-ii, 0)$ で、$-H$ になってしまいます。転置しても変わらないのは、成分がすべて実数のときだけです（そのときは実対称行列です）。

  また、エルミート行列の成分は複素数でもかまいませんが、対角の成分だけは必ず実数です。
]

#stuck[
  #qa(
    [$U^dagger H U$ を計算するとき、$U^dagger$ はどう作りますか。],
    [$U$ の $i$ 列目 $bold(u)_i$ の成分の共役をとって、$i$ 行目に横に並べます。転置だけで共役を忘れると、$(i, j)$ 成分が $chevron.l bold(u)_i, H bold(u)_j chevron.r$ にならず、対角行列になりません。#study-ref("read-5")[解説例「確かめの行列を、ユニタリ行列で対角化する」]で $U^upright(T)$ を使うと、1行1列は $(1 dot 1 + ii dot ii) \/ 2 = 0$ になってしまいます。],
  )
]

#summary[$H^dagger = H$ のエルミート行列は、$chevron.l bold(z), H bold(z) chevron.r$ と固有値が実数で、固有ベクトルを正規直交に選べます。ユニタリ行列 $U$ で $U^dagger H U$ と対角化できます。]

#exercise("E4-0", [固有ベクトルに複素数をかける],kind:[例題])[
次の行列$H$の固有値$1,-1$に対応する長さ1の固有ベクトルを、それぞれ$bold(u)_1,bold(u)_2$とします。
$ H=mat(0,-ii;ii,0) $
$W=(c bold(u)_1, bold(u)_2)$ と列を並べます。$c=ii$ と $c=2$ のそれぞれで、$W$ はユニタリ行列でしょうか。さらに $W^(-1) H W$ と $W^dagger H W$ は一致するでしょうか。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  次の行列のうち、エルミート行列はどれですか。理由もつけて答えなさい。
  $ "(a)" quad mat(1, ii; ii, 1) quad quad "(b)" quad mat(1, ii; -ii, 1) quad quad "(c)" quad mat(2, 3; 3, -1) quad quad "(d)" quad mat(ii, 0; 0, 1) $
]

#exercise("s4.2", [4.2])[
  エルミート行列
  $ H = mat(2, 1 - ii; 1 + ii, 3) $
  について、次の問いに答えなさい。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　固有値を求めなさい。また、$bold(z) = (1, ii)$ で $chevron.l bold(z), H bold(z) chevron.r$ を計算し、実数になることを確かめなさい。],
    [(2)　それぞれの固有値の固有ベクトルを求め、エルミート内積で直交していることを確かめなさい。],
    [(3)　長さ1にそろえて、ユニタリ行列 $U$ を作りなさい。],
  )
]

#exercise("s4.3", [4.3])[
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2行2列のエルミート行列は、実数 $a$、$b$、$c$、$d$ を使って、1行目が $(a + d, space b - ii c)$、2行目が $(b + ii c, space a - d)$ と書けることを示しなさい。],
    [(2)　この行列の固有値が $a plus.minus sqrt(b^2 + c^2 + d^2)$ であることを示しなさい。],
  )
]

#exercise("s4.4", [4.4])[
  $U$ がユニタリ行列で、$U bold(v) = mu bold(v)$（$bold(v) != bold(0)$）とします。$chevron.l U bold(v), U bold(v) chevron.r = chevron.l bold(v), bold(v) chevron.r$ を使って $|mu| = 1$ を示しなさい。

  次に、$H$ と回転行列 $R(theta)$ を次のように定めます。
  $ H=mat(0,-ii;ii,0), quad R(theta)=cos theta I-ii sin theta H $
  $H$ の固有ベクトルから $R(theta)$ の固有値を求めて、これを確かめなさい。
]

#deepdive[
  量子力学（第40巻「量子力学Ⅲ：状態ベクトルと演算子」）では、状態は複素数のベクトルで、測れる量はエルミート行列で表され、測って得られる値はその固有値です。

  固有ベクトルが正規直交基底になることから、どの状態も、測った値がはっきり決まった状態の重ね合わせとして書けます。

  この節の $H$ は、第42巻のスピンを表すパウリ行列の1つと同じ形です。また、ステップ6の $R(theta) = cos theta I - ii sin theta H$ のように、エルミート行列は回転を作り出す役目をもち、量子力学では、これが角運動量と結びつきます。
]

#pagebreak(weak:true)#part[要点・関連節]

#clear-check(
  ([エルミート行列を見分け、$chevron.l bold(z), H bold(z) chevron.r$ と固有値が実数であることを示せる], [エルミート行列の定義、式を読む、ステップ1・2、よくある誤解、確認問題4.1〜4.3]),
  ([違う固有値の固有ベクトルが直交することを示し、ユニタリ行列で対角化できる], [ステップ3〜5、#study-ref("read-5")[解説例「確かめの行列を、ユニタリ行列で対角化する」]、手が止まりやすいところ、確認問題4.2]),
  ([平面の回転が、円運動の基底では対角になることを説明できる], [ステップ6、図4.1、確認問題4.4]),
)

#nextsec([第5節　2次形式])[
  ここまでで、実対称行列とエルミート行列が、直交する固有ベクトルで必ず対角化できることを見ました。

  次の節では、ばねのポテンシャルエネルギーのように、変数の2次の式で書ける量（2次形式）を実対称行列で表し、対角化で座標軸を回して、2乗の和に直します。
]
