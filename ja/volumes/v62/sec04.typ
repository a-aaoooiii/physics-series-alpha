#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"
#import "qcirc.typ": *

// ── 図 ──────────────────────────────────────────────
// 図4.1：ブロッホ球の中の点としての密度行列。
// (a) 向き n1（|0⟩）と n2（|+⟩）の状態を、確率 2/3・1/3 で混ぜた集まりは、2点を結ぶ弦の上の点 r = (1/3, 0, 2/3) になる。
//     中心（緑）は I/2 で、|0⟩・|1⟩ の半々の集まりでも、|+⟩・|−⟩ の半々の集まりでも、同じ点になる（破線の2本の直径）。
// (b) 結果を記録しない 0・1 の測定で、r は z 軸の上に垂直に落とした点 (0, 0, r_z) に移る。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.45
  group({
    bsphere(R: R)
    for (u, v) in (((0, 0, 1), (0, 0, -1)), ((1, 0, 0), (-1, 0, 0))) {
      line(bP(u, R: R), bP(v, R: R), stroke: (paint: c.green, thickness: 0.7pt, dash: "dashed"))
    }
    line(bP((0, 0, 1), R: R), bP((1, 0, 0), R: R), stroke: 0.8pt + c.blue)
    let r = (1 / 3, 0, 2 / 3)
    bvec(r, R: R)
    bdot((0, 0, 1), R: R)
    bdot((1, 0, 0), R: R)
    bdot((0, 0, -1), R: R)
    bdot((-1, 0, 0), R: R)
    circle(bP((0, 0, 0), R: R), radius: 0.06, fill: c.green, stroke: none)
    // 札は線にかからない場所に置く：|0⟩・|1⟩ は極の右（球の内側）、r は弦の左、I/2 は y 軸の下
    let (pz, pr) = (bP((0, 0, 1), R: R), bP(r, R: R))
    content((0.1, pz.at(1) - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$ket(0)$])
    content(bP((1, 0, 0), R: R), anchor: "north-west", padding: 0.12, lab(size: 8pt, fill: c.blue)[$ket(+)$])
    content((0.1, -pz.at(1) + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$ket(1)$])
    content(bP((-1, 0, 0), R: R), anchor: "south-west", padding: 0.06, lab(size: 8pt, fill: c.blue)[$ket(-)$])
    content((pr.at(0) - 0.15, pr.at(1)), anchor: "east", lab(size: 8pt, fill: c.orange)[$bold(r)$])
    content((0.06, -0.15), anchor: "north-west", lab(size: 7.5pt, fill: c.green)[$I slash 2$])
    content((0, -R - 0.6), lab(size: 8.5pt)[(a)])
  })
  group({
    translate((4.4, 0))
    bsphere(R: R)
    let r = (0.2, 0.75, 0.6)
    let rz = (0, 0, 0.6)
    bvec(r, R: R)
    line(bP(r, R: R), bP(rz, R: R), stroke: (paint: c.red, thickness: 0.8pt, dash: "dotted"), mark: (end: ">", fill: c.red, scale: 0.4))
    line((0, 0), bP(rz, R: R), stroke: 1.3pt + c.red, mark: (end: ">", fill: c.red, scale: 0.5))
    content(bP(r, R: R), anchor: "west", padding: 0.08, lab(size: 8pt, fill: c.orange)[$bold(r)$])
    // (0, 0, r_z) は、赤い矢の先の左（球の輪郭と奥の赤道のあいだ）に置く
    content((-0.09, bP(rz, R: R).at(1) - 0.24), anchor: "south-east", lab(size: 8pt, fill: c.red)[$(0, 0, r_z)$])
    content((0, -R - 0.6), lab(size: 8.5pt)[(b)])
  })
})

#opener(no: 4, title: [密度行列], subtitle: [確率で混ざった状態の集まりを、1~つの行列で表す])

#goals(time: [70〜90分],
  [状態が確率で混ざった集まりを#strong[密度行列]で表し、期待値と測定の確率をトレースで計算できる],
  [1~つの状態ベクトルで表せる状態と#strong[混合状態]を$op("tr") rho^2$で見分け、同じ密度行列の集まりは区別できないことを説明できる],
  [1~量子ビットの密度行列を$(I + bold(r) dot bold(sigma)) slash 2$と書いてブロッホ球の中の点として描き、ゲートや測定での変化を求められる],
)

#prereq[#box[第38巻第9節]（量子力学の期待値）、#box[第40巻第5節]（射影演算子）、#box[第9巻第2節]・#box[第4節]（トレース、エルミート行列）、#box[第62巻第1節]〜#box[第3節]（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ここまでは、量子ビットの状態が1~つの状態ベクトルで決まっている場合を考えてきました。けれども、熱い炉から出てくる原子のスピンは、ばらばらの向きを向いています。

装置が、$ket(0)$と$ket(1)$のどちらかを、確率$1 slash 2$ずつでつくることもあります。このように、どの状態にあるかが確率でしかわからない集まりは、1~つの状態ベクトルでは表せません。

#box[第3節]のよくある誤解で見た「00か11が半分ずつ」の集まりも、その例です。この節では、こうした集まりを1~つの行列で表し、測定の結果を計算する方法を組み立てます。

#recall(src: [#box[第38巻第9節]、#box[第40巻第5節]、#box[第9巻第2節]・#box[第4節]、#box[第62巻第1節]])[
  - 量子力学の期待値（#box[第38巻第9節]）：規格化された状態での、演算子$hat(A)$で表される量の期待値は$chevron.l A chevron.r = integral psi^* hat(A) psi dif x$で、ディラック記法では$mel(psi, hat(A), psi)$です。
  - 射影演算子（#box[第40巻第5節]）：正規直交なケット$ket(n)$について$hat(P)_n = ketbra(n, n)$で、$hat(P)_n^2 = hat(P)_n$、エルミートです。すべての$n$について足すと$sum_n ketbra(n, n) = hat(1)$です。
  - トレースとエルミート行列（#box[第9巻第2節]・#box[第4節]）：$op("tr") A$は対角の成分の和で、$op("tr")(A B) = op("tr")(B A)$です。エルミート行列（$A^dagger = A$）は、固有値が実数で、固有ベクトルを正規直交に選べます。
  - ブロッホ球（#box[第1節]）：状態の向き$bold(n)$は$chevron.l bold(sigma) chevron.r$で、向き$bold(m)$で測ると$ket(psi_(bold(m)))$が確率$(1 + bold(m) dot bold(n)) slash 2$で出ます。パウリ行列のトレースは0です。
]

#part[確率で混ざった集まり]

#step(1, [集まりの平均])[
  装置が、状態$ket(psi_k)$を確率$p_k$でつくるとします（#h(1.2pt)$sum_k p_k = 1$）。つくられた量子ビットを1つずつ測ってたくさん集めると、量$A$の平均は、$ket(psi_k)$ごとの期待値を、確率$p_k$で重みをつけて足したものです。
  $ chevron.l A chevron.r = sum_k p_k mel(psi_k, A, psi_k) $
  ここで、$p_k$は「どの状態がつくられたかを知らない」ことによる、ふつうの確率です。各状態の中での量子力学の確率とは、出どころがちがいます。
]

#step(2, [期待値を、トレースで書く])[
  基底$ket(n)$を使って、$op("tr")(A ketbra(psi, psi))$を計算します。対角の成分$mel(n, A, psi) braket(psi, n)$を足し、数の順番を入れかえて、#h(1.2pt)$sum_n ketbra(n, n) = hat(1)$（行列では単位行列$I$）を使うと
  $ op("tr")(A ketbra(psi, psi)) = sum_n braket(psi, n) mel(n, A, psi) = mel(psi, A, psi) $
  です。これをステップ1の式に入れ、和とトレースの順番を入れかえると
  $ chevron.l A chevron.r = op("tr")(A sum_k p_k ketbra(psi_k, psi_k)) = op("tr")(A rho) = op("tr")(rho A) $
  と、1~つの行列$rho = sum_k p_k ketbra(psi_k, psi_k)$だけで書けます。
]

#definition(title: [定義　密度行列])[
  状態$ket(psi_k)$が確率$p_k$で混ざった集まりに対して
  $ rho = sum_k p_k ketbra(psi_k, psi_k) $
  を、#strong[密度行列]（density matrix）と呼びます。量$A$の期待値は$chevron.l A chevron.r = op("tr")(rho A)$で、正規直交な基底$ket(n)$で測って$n$が出る確率は$mel(n, rho, n) = op("tr")(rho hat(P)_n)$です。
]

#readeq[
  - #strong[性質]：$rho$はエルミートで、$op("tr") rho = sum_k p_k braket(psi_k, psi_k) = 1$です。どの$ket(phi)$についても$mel(phi, rho, phi) = sum_k p_k |braket(phi, psi_k)|^2 >= 0$なので、固有値は0以上です。
  - #strong[成分]：対角の成分$mel(n, rho, n)$は、$ket(n)$が見つかる確率です。対角でない成分は、2~つの基底の状態のあいだの干渉を表します（#study-ref("read-4")[解説例「$ket(+)$と、$ket(0)$・$ket(1)$の半々の集まり」]で見ます）。
  - #strong[1~つの状態なら]：$ket(psi)$だけなら$rho = ketbra(psi, psi)$で、$op("tr")(rho A) = mel(psi, A, psi)$に戻ります。
]

#part[1~つの状態ベクトルで表せるか]

#step(3, [$op("tr") rho^2$で見分ける])[
  $rho = ketbra(psi, psi)$なら、$braket(psi, psi) = 1$から$rho^2 = rho$で、$op("tr") rho^2 = 1$です。一般の$rho$は、エルミートなので、正規直交な固有ベクトル$ket(i)$と固有値$lambda_i$で$rho = sum_i lambda_i ketbra(i, i)$と書けます（#box[第40巻第5節]のスペクトル分解）。

  定義の式を読むで見たように$lambda_i >= 0$で、#h(1.2pt)$sum_i lambda_i = op("tr") rho = 1$なので
  $ op("tr") rho^2 = sum_i lambda_i^2 <= (sum_i lambda_i)^2 = 1 $
  です。右辺を展開すると、左辺に$i < j$の0以上の項$2 lambda_i lambda_j$が加わるからです。等号が成り立つのは、どれか1~つの$lambda_i$だけが1で残りが0のとき、つまり$rho = ketbra(i, i)$のときだけです。
]

#definition(title: [定義　混合状態])[
  1~つの状態ベクトル$ket(psi)$を使って$rho = ketbra(psi, psi)$と書けない密度行列が表す状態を、#strong[混合状態]（mixed state）と呼びます。

  書けるときは、純粋な状態（pure state）と呼びます。純粋な状態では$op("tr") rho^2 = 1$、混合状態では$op("tr") rho^2 < 1$です。
]

#example("read-4",split:false,title: [$ket(+)$と、$ket(0)$・$ket(1)$の半々の集まり])[
  $ket(0)$と$ket(1)$を確率$1 slash 2$ずつ混ぜた集まりの密度行列を$rho_1$、状態$ket(+)$の密度行列を$rho_2$とすると
  $ rho_1 = 1 / 2 (ketbra(0, 0) + ketbra(1, 1)) = 1 / 2 mat(1, 0; 0, 1), quad rho_2 = ketbra(+, +) = 1 / 2 mat(1, 1; 1, 1) $
  です。対角の成分は同じなので、0・1で測ると、どちらも0と1が半分ずつです。けれども$ket(plus.minus)$で測ると、$ket(+)$の確率$mel(+, rho, +)$は、$rho_1$では$1 slash 2$、$rho_2$では1です。

  ちがいは対角でない成分にあります。$op("tr") rho_1^2 = 1 slash 2$なので$rho_1$は混合状態、$op("tr") rho_2^2 = 1$です。
]

#step(4, [同じ密度行列の集まりは、区別できない])[
  $ket(+)$と$ket(-)$を半分ずつ混ぜた集まりの密度行列は
  $ 1 / 2 (ketbra(+, +) + ketbra(-, -)) = 1 / 4 mat(1, 1; 1, 1) + 1 / 4 mat(1, -1; -1, 1) = 1 / 2 mat(1, 0; 0, 1) $
  で、$ket(0)$・$ket(1)$の半々の集まりと同じです。どんな量の期待値も、どんな測定の確率も$rho$だけで決まるので、この2~つの集まりは、どう測っても区別できません。

  つくり方がちがっても、密度行列が同じなら、物理的には同じ状態です。
]

#part[ブロッホ球の中の点]

#step(5, [1~量子ビットの密度行列])[
  2#sym.wj;行2#sym.wj;列のエルミート行列は、$I$、$sigma_x$、$sigma_y$、$sigma_z$に実数をかけて足した形にちょうど書けます（対角の2~つの実数と、右上の複素数の実部・虚部の、合わせて4~つの実数を、4~つの行列に割りふります）。

  $op("tr") rho = 1$で、パウリ行列のトレースは0なので、$I$の係数は$1 slash 2$です。
  $ rho = 1 / 2 (I + bold(r) dot bold(sigma)) = 1 / 2 mat(1 + r_z, r_x - ii r_y; r_x + ii r_y, 1 - r_z) $
  と書くと、$op("tr")(rho sigma_x) = r_x$などから$bold(r) = chevron.l bold(sigma) chevron.r$です。$(bold(r) dot bold(sigma))^2 = |bold(r)|^2 I$（#box[第2節]ステップ5）なので、$bold(r) dot bold(sigma)$の固有値は$plus.minus |bold(r)|$、$rho$の固有値は$(1 plus.minus |bold(r)|) slash 2$です。

  固有値がすべて0以上になるには$|bold(r)| <= 1$が必要で、トレースを計算すると
  $ op("tr") rho^2 = 1 / 4 op("tr")(I + 2 bold(r) dot bold(sigma) + |bold(r)|^2 I) = 1 / 2 (1 + |bold(r)|^2) $
  です。
]

#theorem(title: [定理　量子ビットの密度行列])[
  1~量子ビットの密度行列は、つねに$rho = (I + bold(r) dot bold(sigma)) slash 2$の形に書けます。ここで$bold(r) = chevron.l bold(sigma) chevron.r$は、長さが1以下の実数のベクトルです。

  $|bold(r)| = 1$（ブロッホ球の表面）なら純粋な状態、#h(1.2pt)$|bold(r)| < 1$（球の内側）なら混合状態です。
]

#readeq[
  - #strong[混ぜると、弦の上の点]：$bold(r) = op("tr")(rho bold(sigma))$は$rho$について1#sym.wj;次なので、向き$bold(n)_1$、$bold(n)_2$の状態を確率$p$、$1 - p$で混ぜると、$bold(r) = p bold(n)_1 + (1 - p) bold(n)_2$です。図4.1 (a)で、この点は球面上の2点を結ぶ弦の上にあります。
  - #strong[中心]：$bold(r) = bold(0)$は$rho = I slash 2$で、どの向きで測っても半分ずつの、完全に混ざった状態です。反対の向きの2~つの状態を半分ずつ混ぜれば、どの組でもこの点になります。
  - #strong[確率]：向き$bold(m)$で測って$ket(psi_(bold(m)))$が出る確率は、#box[第1節]と同じ形の$(1 + bold(m) dot bold(r)) slash 2$です。
]

#zu("4.1", fig41, [ブロッホ球の中の点としての密度行列。(a) $ket(0)$と$ket(+)$を確率$2 slash 3$、$1 slash 3$で混ぜた集まりは、2#sym.wj;点を結ぶ弦（青）の上の点$bold(r) = (1 slash 3, 0, 2 slash 3)$（橙）。中心（緑）は$I slash 2$で、$ket(0)$・$ket(1)$の半々でも、$ket(plus.minus)$の半々でも同じ点になる。(b)結果を記録しない0・1の測定で、$bold(r)$は$z$#sym.wj;軸の上の点$(0, 0, r_z)$（赤）に移る。])

#part[ゲートと測定での変化]

#step(6, [ゲートと測定で、密度行列はどう変わるか])[
  ゲート$U$をかけると、集まりの中の状態がそれぞれ$U ket(psi_k)$になるので、$rho$は$U rho U^dagger$に変わります。

  ブロッホ球では、$bold(r)$が#box[第2節]と同じ回転を受け、長さ$|bold(r)|$は変わりません。次に、0・1で測ります。

  0が出る確率は$mel(0, rho, 0)$で、出た直後の状態は$ketbra(0, 0)$です。1も同じです。結果を記録せずに集まりの全体を見ると、確率$mel(0, rho, 0)$で$ketbra(0, 0)$、確率$mel(1, rho, 1)$で$ketbra(1, 1)$の混ざりなので
  $ rho -> mel(0, rho, 0) ketbra(0, 0) + mel(1, rho, 1) ketbra(1, 1) $
  です。対角の成分は残り、対角でない成分$(r_x minus.plus ii r_y) slash 2$が0になります。$r_x$と$r_y$が0になり、$bold(r)$は$z$#sym.wj;軸の上に落ちます（図4.1 (b)）。
]

#stuck[
  #qa(
    [$ket(+)$も「0と1が半分ずつ」の状態なのに、なぜ混合状態ではないのですか。],
    [$ket(+)$は、$x$の向きで測ると必ず$ket(+)$が出る、1~つに決まった状態です（ブロッホ球の表面の点）。0・1で測ったときに半分ずつになるのは、測る向きと状態の向きが直交しているからです。混合状態の$I slash 2$は、どの向きで測っても半分ずつです。],
  )
]

#misread[
  「密度行列$rho = sum_k p_k ketbra(psi_k, psi_k)$から、集まりの中身（どの$ket(psi_k)$が、どの確率で入っているか）がわかる」は誤りです。

  ステップ4で見たように、ちがう集まりから同じ$rho$ができ、どう測っても区別できません。$rho$が決めるのは測定の結果の確率だけで、それが物理的な状態のすべてです。
]

#summary[状態が確率$p_k$で混ざった集まりは$rho = sum p_k ketbra(psi_k, psi_k)$で表され、$chevron.l A chevron.r = op("tr")(rho A)$です。\ 1~量子ビットでは$rho = (I + bold(r) dot bold(sigma)) slash 2$で、球の表面が純粋な状態、内側が混合状態です。]

#exercise("E4-0", [準備の記録をなくしたら],kind:[例題])[
確率$2 slash 3$で$ket(0)$を、残りの確率で$(ket(0)-ket(1)) slash sqrt(2)$を用意します。どちらを選んだかは分かりません。計算基底で密度行列を書き、純粋さ$op("tr") rho^2$を求めてください。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  装置が、$ket(0)$を確率$3 slash 4$、$ket(+)$を確率$1 slash 4$でつくります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　密度行列$rho$を求め、$op("tr") rho = 1$を確かめなさい。$op("tr") rho^2$を求め、混合状態かどうかを判定しなさい。],
    [(2)　$bold(r)$を、$rho$の成分と、弦の上の点の式の両方から求めなさい。$ket(plus.minus)$で測って$ket(+)$が出る確率はいくらですか。],
    [(3)　$rho$の固有値を求め、同じ$rho$をつくる、直交する2~つの状態の集まりをブロッホ球の向きで答え、もとの集まりと区別できない理由を説明しなさい。],
  )
]

#exercise("s4.2", [4.2])[
  ゲートと測定による変化を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$rho = ketbra(+, +)$を0・1で測り、結果を記録しないと、$rho$は何になりますか。],
    [(2)　$rho = (I + bold(r) dot bold(sigma)) slash 2$にアダマールゲートをかけた$H rho H$の$bold(r)$を求めなさい（#box[第2節]の$H X H = Z$、$H Z H = X$、$H Y H = -Y$を使いなさい）。],
    [(3)　どんなゲート$U$でも、$U rho U^dagger$の2#sym.wj;乗のトレースが$op("tr") rho^2$と等しいことを示し、ゲートだけで混合状態を1~つの状態ベクトルで表せる状態に変えられない理由を答えなさい。],
  )
]

#exercise("s4.3", [4.3])[
  2~量子ビットの集まりを比べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ベル状態$ket(Phi^+)$の密度行列$rho_1$と、$ket(00)$・$ket(11)$を半分ずつ混ぜた集まりの密度行列$rho_2$を、4#sym.wj;行4#sym.wj;列の行列で書きなさい。],
    [(2)　2~つの量子ビットを両方$ket(plus.minus)$で測って結果がそろう確率を、$rho_1$と$rho_2$で求めなさい（$ket(++)$と$ket(--)$の確率の和です）。],
    [(3)　$op("tr") rho_1^2$と$op("tr") rho_2^2$を求めなさい。],
  )
]

#deepdive[
  密度行列の時間の変化は、シュレディンガー方程式$ii ℏ (dif slash upright(d) t) ket(psi_k) = hat(H) ket(psi_k)$を各$ket(psi_k)$に使って、$ii ℏ (dif rho slash upright(d) t) = [hat(H), rho]$と書けます（フォン・ノイマン方程式）。

  $rho$が時刻とともに$hat(U) rho hat(U)^dagger$と変わることと同じ内容です。熱平衡の集まりも、統計力学で学ぶとおり、エネルギー固有状態をボルツマン因子の確率で混ぜた密度行列で表せます。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([確率で混ざった集まりを密度行列で表し、期待値と確率をトレースで計算できる], [ステップ1・2、定義（密度行列）、確認問題4.1・4.3]),
  ([$op("tr") rho^2$で混合状態を見分け、同じ密度行列の集まりは区別できないことを説明できる], [ステップ3・4、定義（混合状態）、#study-ref("read-4")[解説例「$ket(+)$と、$ket(0)$・$ket(1)$の半々の集まり」]、手が止まりやすいところ、よくある誤解、確認問題4.1・4.3]),
  ([1~量子ビットの密度行列をブロッホ球の中の点として描き、ゲートや測定での変化を求められる], [ステップ5・6、定理、図4.1、確認問題4.2]),
)

#nextsec([第5節　部分系の状態とエントロピー])[
  ベル状態の片方の量子ビットだけを見ると、どの向きで測っても結果は半分ずつでした。これは、ブロッホ球の中心の$I slash 2$と同じふるまいです。

  次の節では、全体の状態から一部分の密度行列を取り出す方法と、混ざり具合をはかるエントロピーを導入します。
]
]
