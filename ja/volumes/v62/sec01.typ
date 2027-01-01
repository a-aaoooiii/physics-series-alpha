#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"
#import "qcirc.typ": *

// ── 図 ──────────────────────────────────────────────
// 図1.1：ブロッホ球。(a) 状態 cos(θ/2)|0⟩ + e^{iφ} sin(θ/2)|1⟩ を表す向き n と、角 θ・φ。
// (b) 6つの代表的な状態の位置（z 軸に |0⟩・|1⟩、x 軸に |+⟩・|−⟩、y 軸に |+i⟩・|−i⟩）。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.45
  // (a)
  group({
    bsphere(R: R)
    let th = 0.9
    let ph = 1.15
    let n = (calc.sin(th) * calc.cos(ph), calc.sin(th) * calc.sin(ph), calc.cos(th))
    let np = (n.at(0), n.at(1), 0)
    line(bP(n, R: R), bP(np, R: R), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((0, 0), bP(np, R: R), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    bvec(n, R: R)
    content(bP((n.at(0) * 1.1, n.at(1) * 1.1, n.at(2) * 1.1), R: R), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$bold(n)$])
    curve(t => bP((0.32 * calc.sin(t) * calc.cos(ph), 0.32 * calc.sin(t) * calc.sin(ph), 0.32 * calc.cos(t)), R: R), 0.04, th, n: 30, stroke: 0.6pt + c.ink)
    content(bP((0.62 * calc.sin(th / 2) * calc.cos(ph), 0.62 * calc.sin(th / 2) * calc.sin(ph), 0.62 * calc.cos(th / 2)), R: R), lab(size: 8pt)[$theta$])
    curve(t => bP((0.32 * calc.cos(t), 0.32 * calc.sin(t), 0), R: R), 0.0, ph, n: 30, stroke: 0.6pt + c.ink)
    content(bP((0.66 * calc.cos(ph / 2), 0.66 * calc.sin(ph / 2), 0), R: R), lab(size: 8pt)[$phi$])
    bdot((0, 0, 1), R: R)
    bdot((0, 0, -1), R: R)
    content((-0.1, R + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$ket(0)$])
    content((-0.1, -R - 0.05), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$ket(1)$])
    content((0, -R - 0.62), lab(size: 8.5pt)[(a)])
  })
  // (b)
  group({
    translate((4.3, 0))
    bsphere(R: R, axis-labels: false)
    for v in ((0, 0, 1), (0, 0, -1), (1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0)) { bdot(v, R: R) }
    for (p, t, a) in (((-0.1, R + 0.05), [$ket(0)$], "south-east"), ((-0.1, -R - 0.05), [$ket(1)$], "north-east"),
                      (bP((1, 0, 0), R: R), [$ket(+)$], "north-west"), (bP((-1, 0, 0), R: R), [$ket(-)$], "south-west"),
                      ((R + 0.04, -0.14), [$ket(+ii)$], "south-west"), ((-R - 0.04, bP((0, -1, 0), R: R).at(1)), [$ket(-ii)$], "east")) {
      content(p, anchor: a, padding: if a == "north-west" { 0.12 } else { 0.06 }, lab(size: 8pt, fill: c.blue, t))
    }
    content((0, -R - 0.62), lab(size: 8.5pt)[(b)])
  })
})

// 図1.2：向き n の状態を向き m で測るとき、+ が出る確率 cos²(Θ/2)（Θ は n と m のなす角）。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.024
  let sy = 2.0
  xy-axes(x0: 0, x1: 180, y0: 0, y1: 1, sx: sx, sy: sy, xt: (45, 90, 135, 180), yt: (0.5, 1), xl: [$Theta$（度）], yl: [$P_+$])
  fplot(t => calc.pow(calc.cos(t * calc.pi / 360), 2), 0, 180, sx: sx, sy: sy, stroke: 1.2pt + c.blue)
  for (t, nm, a) in ((0, [$bold(m) = bold(n)$], "south-west"), (90, [直交する向き], "south-west"), (180, [反対の向き], "south")) {
    let p = calc.pow(calc.cos(t * calc.pi / 360), 2)
    circle((t * sx, p * sy), radius: 0.05, fill: c.red, stroke: none)
    content((t * sx, p * sy), anchor: a, padding: if t == 180 { 0.22 } else { 0.08 }, lab(size: 7.5pt, fill: c.red, nm))
  }
  line((0, 0.5 * sy), (90 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

#opener(no: 1, title: [量子ビット], subtitle: [0と1の重ね合わせを、球の上の1#sym.wj;点として描く])

#goals(time: [70〜90分],
  [0か1のどちらかをとるビットと、0と1の重ね合わせをとれる#strong[量子ビット]のちがいを説明し、測定で0と1が出る確率を求められる],
  [量子ビットの状態を2~つの角で表し、#strong[ブロッホ球]の上の点として描ける],
  [ブロッホ球の上の向きから、別の向きで測ったときの確率を求め、1回の測定でわかることの限界を説明できる],
)

#prereq[#box[第42巻第2節]（スピン状態、パウリ行列）、#box[第40巻第2節]（測定の公理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

コンピュータの中の情報は、0か1のどちらかをとるビットの並びで、電圧の高低や磁石の向きのような、古典的な2~つの状態が運んでいます。

一方、#box[第42巻]で学んだ電子のスピンは、上向きと下向きの重ね合わせをとれます。情報を運ぶものを量子力学の2~つの状態に取りかえると、何ができるようになり、何ができなくなるのでしょうか。

この巻では、量子力学の状態・もつれ・測定を、情報を運ぶ道具として使い直します。この節では、その出発点として、1~つの量子ビットの状態と測定を調べます。

#recall(src: [#box[第42巻第2節]、#box[第40巻第2節]])[
  - スピン状態（#box[第42巻第2節]）：$chi = a lr(|arrow.t chevron.r) + b lr(|arrow.b chevron.r)$（#h(1.2pt)$|a|^2 + |b|^2 = 1$）で、$S_z$を測ると$+ℏ slash 2$が確率$|a|^2$、#h(1.2pt)$-ℏ slash 2$が確率$|b|^2$で出ます。どのスピン状態も、全体にかかる位相を除けば、ある向き$bold(n)$をそろえた状態で、向き$bold(m)$で測ると$+ℏ slash 2$が確率$(1 + bold(m) dot bold(n)) slash 2$で出ました。
  - パウリ行列（#box[第42巻第2節]）：スピンの演算子は$(ℏ slash 2) bold(sigma)$で
    $ sigma_x = mat(0, 1; 1, 0), quad sigma_y = mat(0, -ii; ii, 0), quad sigma_z = mat(1, 0; 0, -1) $
    でした。向き$bold(n)$をそろえた状態では、$chevron.l bold(sigma) chevron.r = bold(n)$です。
  - 測定の公理（#box[第40巻第2節]）：得られる値は観測量の固有値のどれかで、状態を固有状態で展開した係数の絶対値の2#sym.wj;乗が、その値の出る確率です。測った直後の状態は、その値の固有状態になります。
]

#part[ビットと量子ビット]

#step(1, [2~つの状態に、0と1の名前をつける])[
  ふつうのビットは、0か1のどちらかの値をとります。$n$~個のビットは、$2^n$~通りの並びのうちの、どれか1~つです。

  これに対して、スピンの上向きと下向き、光子の水平と垂直の偏光、原子の基底状態と1~つの励起状態のように、量子力学で、直交する2~つの状態を選び出せる系を考えます。その2~つの状態を
  $ ket(0) = mat(1; 0), quad ket(1) = mat(0; 1) $
  と書き、0と1の名前をつけます。スピンなら$ket(0) = lr(|arrow.t chevron.r)$、$ket(1) = lr(|arrow.b chevron.r)$です。$ket(0)$と$ket(1)$は正規直交で（$braket(0, 0) = braket(1, 1) = 1$、$braket(0, 1) = 0$）、この組を計算基底（computational basis）と呼びます。
]

#definition(title: [定義　量子ビット])[
  直交する2~つの状態$ket(0)$、$ket(1)$をもつ量子力学の系で、状態が
  $ ket(psi) = alpha ket(0) + beta ket(1) quad (|alpha|^2 + |beta|^2 = 1) $
  と表されるものを、#strong[量子ビット]（qubit）と呼びます。計算基底で測ると、0が確率$|alpha|^2$、1が確率$|beta|^2$で出て、測った直後の状態は、出た値の$ket(0)$か$ket(1)$になります。
]

#readeq[
  - #strong[意味]：$alpha$と$beta$は複素数で、確率振幅（probability amplitude）と呼びます。量子ビットは、0か1のどちらかに決まっていて、それがわからないだけ、という状態とはちがいます。たとえば下の$ket(+)$は、$ket(+)$と$ket(-)$のどちらにあるかを測ると必ず$ket(+)$が出る、はっきり決まった状態です（ステップ4）。
  - #strong[成分]：$ket(psi)$の成分は、$alpha$と$beta$を縦に並べたものです。規格化$braket(psi, psi) = |alpha|^2 + |beta|^2 = 1$は、2つの確率の和が1になるという意味です。
  - #strong[確かめ]：$ket(+) = (ket(0) + ket(1)) slash sqrt(2)$では、$alpha = beta = 1 slash sqrt(2)$なので、0と1が確率$1 slash 2$ずつ出ます。
]

#step(2, [全体の位相と、相対的な位相])[
  状態$ket(psi)$に、全体として$ee^(ii gamma)$（$gamma$は実数）をかけても、どんな状態$ket(chi)$への確率$|braket(chi, psi)|^2$も変わりません。

  $|ee^(ii gamma)| = 1$だからです。どう測っても区別できないので、$ket(psi)$と$ee^(ii gamma) ket(psi)$は同じ状態を表します。一方、$alpha$と$beta$の位相の差（相対的な位相）は意味をもちます。たとえば
  $ ket(+) = 1 / sqrt(2) (ket(0) + ket(1)), quad ket(-) = 1 / sqrt(2) (ket(0) - ket(1)) $
  は、どちらも0と1が半分ずつ出ますが、内積は$braket(+, -) = (1 - 1) slash 2 = 0$で、直交する別の状態です。$ket(+)$と$ket(-)$のどちらにあるかを測れば、2~つは必ず見分けられます（ステップ4）。
]

#part[ブロッホ球]

#step(3, [2~つの角で表す])[
  $|alpha|^2 + |beta|^2 = 1$なので、$0 <= theta <= pi$の角$theta$を使って$|alpha| = cos (theta slash 2)$、#h(1.2pt)$|beta| = sin (theta slash 2)$と書けます（$theta slash 2$は0から$pi slash 2$まで動き、cosとsinはどちらも0以上です）。

  さらに全体の位相を選んで$alpha$を0以上の実数にすると、$beta$の位相$phi$が、相対的な位相として残ります。こうして、どの状態も
  $ ket(psi) = cos theta / 2 ket(0) + ee^(ii phi) sin theta / 2 ket(1) quad (0 <= theta <= pi, 0 <= phi < 2 pi) $
  と書けます。これは、#box[第42巻]のスピン状態の向きの式とまったく同じ形です。
]

#definition(title: [定義　ブロッホ球])[
  量子ビットの状態$cos (theta slash 2) ket(0) + ee^(ii phi) sin (theta slash 2) ket(1)$を、半径1の球の上の点
  $ bold(n) = (sin theta cos phi, sin theta sin phi, cos theta) $
  で表した図を、#strong[ブロッホ球]（Bloch sphere）と呼びます（図1.1）。

  $bold(n)$を状態のブロッホベクトル（Bloch vector）と呼び、$bold(n) = chevron.l bold(sigma) chevron.r$です。
]

#zu("1.1", fig11, [ブロッホ球。(a)状態$cos (theta slash 2) ket(0) + ee^(ii phi) sin (theta slash 2) ket(1)$を表す向き$bold(n)$（橙）。$theta$は$z$#sym.wj;軸からの角、$phi$は、$bold(n)$を赤道の面に落とした向きの、$x$#sym.wj;軸からの角。(b) 6~つの状態の位置。$ket(plus.minus ii) = (ket(0) plus.minus ii ket(1)) slash sqrt(2)$。])

#readeq[
  - #strong[極と赤道]：$theta = 0$の北極が$ket(0)$、$theta = pi$の南極が$ket(1)$です。赤道（$theta = pi slash 2$）の上の状態は、0と1が半分ずつ出る状態で、$phi = 0$が$ket(+)$、$phi = pi$が$ket(-)$、$phi = pi slash 2$が$ket(+ii)$、$phi = 3 pi slash 2$が$ket(-ii)$です（図1.1 (b)）。
  - #strong[半分の角]：状態には角が$theta slash 2$で入るので、球の上で反対の向き（なす角が$pi$）の2~つの状態が、直交する状態です。$ket(0)$と$ket(1)$、$ket(+)$と$ket(-)$がその例です。
  - #strong[確かめ]：$chevron.l sigma_z chevron.r = |alpha|^2 - |beta|^2 = cos^2 (theta slash 2) - sin^2 (theta slash 2) = cos theta$で、$bold(n)$の$z$#sym.wj;成分と同じです。
]

#example("read-1",split:false,title: [状態から、ブロッホ球の上の点を求める])[
  次の状態を考えます。
  $ ket(psi) = 1 / 2 (sqrt(3) ket(0) + ket(1)) $
  $alpha = sqrt(3) slash 2$は0以上の実数なので、$cos (theta slash 2) = sqrt(3) slash 2$から、$theta slash 2 = 30 degree$、$theta = 60 degree$です。$beta = 1 slash 2$は正の実数なので$phi = 0$で、点は
  $ bold(n) = (sin 60 degree, 0, cos 60 degree) = (sqrt(3) / 2, 0, 1 / 2) $
  です。$x z$#sym.wj;面の中で、北極から$x$#sym.wj;軸の側へ$60 degree$倒れた点です。0と1を測ると、0が確率$3 slash 4$、1が確率$1 slash 4$で出ます。

  $(1 + n_z) slash 2 = 3 slash 4$とも合っています。
]

#part[別の向きで測る]

#step(4, [ブロッホ球の向きで測る])[
  シュテルン-ゲルラッハの装置の向きを変えるように、量子ビットは、ブロッホ球のどの向き$bold(m)$でも測れます。

  向き$bold(m)$の状態$ket(psi_(bold(m)))$と、その反対の向きの状態$ket(psi_(-bold(m)))$は直交するので、この2~つを基底にとって、どちらにあるかを測ります。

  $ket(psi_(bold(m)))$への射影演算子$ketbra(psi_(bold(m)), psi_(bold(m)))$（#box[第40巻第5節]）は$(I + bold(m) dot bold(sigma)) slash 2$でした（#box[第42巻第2節]。$bold(m) dot bold(sigma)$の固有値$1$の状態はそのまま残し、固有値$-1$の状態は0にします）。

  したがって、向き$bold(n)$の状態で$ket(psi_(bold(m)))$が出る確率は
  $ P_+ = |braket(psi_(bold(m)), psi_(bold(n)))|^2 = mel(psi_(bold(n)), (I + bold(m) dot bold(sigma)) / 2, psi_(bold(n))) = 1 / 2 (1 + bold(m) dot chevron.l bold(sigma) chevron.r) = 1 / 2 (1 + bold(m) dot bold(n)) $
  です。$bold(n)$と$bold(m)$のなす角を$Theta$とすると、$bold(m) dot bold(n) = cos Theta$なので
  $ P_+ = (1 + cos Theta) / 2 = cos^2 Theta / 2 $
  です（図1.2）。
]

#theorem(title: [別の向きで測る確率])[
  ブロッホ球の向き$bold(n)$の状態を向き$bold(m)$で測ると、$ket(psi_(bold(m)))$と$ket(psi_(-bold(m)))$が、それぞれ次の確率で出ます（$Theta$は$bold(n)$と$bold(m)$のなす角）。
  $ P_+ = (1 + bold(m) dot bold(n)) / 2 = cos^2 Theta / 2, quad P_- = (1 - bold(m) dot bold(n)) / 2 $
  測った直後の状態は、出た方の状態です。
]

#zu("1.2", fig12, [向き$bold(n)$の状態を向き$bold(m)$で測るとき、$ket(psi_(bold(m)))$が出る確率$P_+ = cos^2 (Theta slash 2)$。$Theta$は$bold(n)$と$bold(m)$のなす角。直交する向きでは半分ずつ、反対の向きでは確率0。])

#readeq[
  - #strong[$x$の向きで測る]：$bold(m) = (1, 0, 0)$のとき、$ket(+)$と$ket(-)$のどちらにあるかを測ることになり、$ket(+)$が確率$(1 + n_x) slash 2$で出ます。$ket(+)$を測れば確率1、$ket(-)$なら確率0なので、ステップ2の2~つの状態は見分けられます。
  - #strong[$z$の向きで測る]：$bold(m) = (0, 0, 1)$なら$P_+ = (1 + cos theta) slash 2 = cos^2 (theta slash 2) = |alpha|^2$で、定義の確率に戻ります。
]

#step(5, [1回の測定でわかること])[
  量子ビットを1~回測って得られるのは、0か1か（$ket(psi_(bold(m)))$か$ket(psi_(-bold(m)))$か）という1ビットの答えだけです。

  しかも、測った直後の状態は、出た方の状態に変わってしまいます。1~つしかない量子ビットから、$theta$と$phi$を読み取ることはできません。

  同じ状態のコピーがたくさんあれば、$x$、$y$、$z$の向きで分けて測り、それぞれ$+$が出る割合$P_+$から$n_x$、$n_y$、$n_z$を$2 P_+ - 1$と見積もれます。

  割合のゆらぎは、測った数を$N$として$1 slash sqrt(N)$ほどです（確認問題1.3）。
]

#step(6, [たくさんの量子ビット])[
  2~つの量子ビットの状態は、$ket(0) times.o ket(0)$など4~つの状態の重ね合わせで（#box[第3節]）、$n$~個なら$2^n$~個の複素数の確率振幅が必要です。

  $n = 300$では$2^300 approx 2 times 10^90$~個で、観測できる宇宙にある原子の数（$10^80$ほどと見積もられています）より多くなります。

  けれども、$n$~個の量子ビットを測って得られるのは、$n$~ビットの答えだけです。量子計算では、測る前に確率振幅を干渉させて、ほしい答えの確率を大きくしておくことが鍵になります（#box[第8節]・#box[第9節]）。
]

#stuck[
  #qa(
    [$ket(0)$と$ket(1)$はベクトルとして直交しているのに、ブロッホ球では反対の向きです。どう対応しているのですか。],
    [状態のベクトルは、2~つの複素数の成分をもつベクトルで、ブロッホ球はそれを角$theta slash 2$を使って描き直した図です。ステップ3の式で、状態の中の角$theta slash 2$が$0$から$pi slash 2$まで動くあいだに、球の上の角$theta$は$0$から$pi$まで動きます。状態のベクトルどうしの「直角」が、球の上では「反対の向き」になるのです。],
  )
]

#misread[
  「量子ビットは0と1を同時にとるので、1~つの量子ビットに、$theta$と$phi$という連続な値の情報を書きこんで、そのまま読み出せる」は誤りです。

  書きこむことはできても、1回の測定で読み出せるのは1ビットだけで、測ると状態が変わってしまいます（ステップ5）。
]

#summary[量子ビットは$alpha ket(0) + beta ket(1)$で、0と1が確率$|alpha|^2$、#h(1.2pt)$|beta|^2$で出ます。\ 状態はブロッホ球の点$bold(n)$で、向き$bold(m)$で測ると$ket(psi_(bold(m)))$が確率$(1 + bold(m) dot bold(n)) slash 2$で出ます。]

#exercise("E1-0", [2つの振幅の位相差],kind:[例題])[
状態$(3 ket(0)-4 ii ket(1)) slash 5$を毎回用意します。計算基底で1が出る確率と、別の試行で$y$#sym.wj;軸の正の向きに対応する状態$(ket(0)+ii ket(1)) slash sqrt(2)$が出る確率を求めてください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  状態から、ブロッホ球の上の点を求めます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　（i） $(ket(0) - ii ket(1)) slash sqrt(2)$、（ii） $(sqrt(3) ket(0) - ket(1)) slash 2$、（iii） $(ii ket(0) + ket(1)) slash sqrt(2)$の$theta$、$phi$と、ブロッホベクトル$bold(n)$を求めなさい。],
    [(2)　（ii）の状態で、$chevron.l sigma_x chevron.r$、$chevron.l sigma_y chevron.r$、$chevron.l sigma_z chevron.r$を行列の計算で求め、（1）の$bold(n)$と一致することを確かめなさい。],
    [(3)　（i）と（iii）の結果を比べ、わかることを答えなさい。],
  )
]

#exercise("s1.2", [1.2])[
  状態$ket(psi) = cos (pi slash 8) ket(0) + sin (pi slash 8) ket(1)$を測ります。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$ket(0)$と$ket(1)$のどちらにあるかを測るとき、0が出る確率を求めなさい。],
    [(2)　$ket(+)$と$ket(-)$のどちらにあるかを測るとき、$ket(+)$が出る確率を、#h(1.2pt)$|braket(+, psi)|^2$から求め、ブロッホ球の式$(1 + n_x) slash 2$とも一致することを確かめなさい。],
    [(3)　（1）と（2）の確率が等しくなる理由を、ブロッホ球の図で説明しなさい。],
  )
]

#exercise("s1.3", [1.3])[
  同じ状態に用意した量子ビットが900~個あります。300~個ずつ、$z$、$x$、$y$の向きで測ったところ、それぞれの向きで$ket(psi_(bold(m)))$が出た回数は、270~回、240~回、150~回でした。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$n_x$、$n_y$、$n_z$を見積もり、#h(1.2pt)$|bold(n)|$を求めなさい。],
    [(2)　$theta$と$phi$を求め、状態を$alpha ket(0) + beta ket(1)$の形に書きなさい（$alpha$、$beta$は根号で表しなさい）。],
    [(3)　$z$の向きの割合のゆらぎ$sqrt(P_+ (1 - P_+) slash N)$を求め、$n_z$の見積もりがどれくらいずれうるかを答えなさい。],
    [(4)　1回の測定では$theta$と$phi$がわからない理由を説明しなさい。],
  )
]

#deepdive[
  $n$~個の量子ビットに書きこんだ状態から、その系だけを測定して取り出せる古典情報は平均で$n$~ビットを超えません。これをホレボの限界と呼びます。証明は省きます。

  一方で、量子ビットを実際につくる方法は、原子やイオンの2~つの準位、超伝導の回路の2~つのエネルギー準位、光子の偏光、半導体の中の電子のスピンなど、いろいろあります。

  どれも、ほかの状態と離れた2~つの状態を選び出し、その重ね合わせを長く保てるようにくふうしたものです。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ビットと量子ビットのちがいを説明し、測定で0と1が出る確率を求められる], [ステップ1・2、定義（量子ビット）、よくある誤解、確認問題1.2・1.3(4)]),
  ([量子ビットの状態を2~つの角で表し、ブロッホ球の上の点として描ける], [ステップ3、定義（ブロッホ球）、図1.1、#study-ref("read-1")[解説例「状態から、ブロッホ球の上の点を求める」]、手が止まりやすいところ、確認問題1.1]),
  ([別の向きで測る確率を求め、1回の測定でわかることの限界を説明できる], [ステップ4〜6、定理、図1.2、確認問題1.2・1.3]),
)

#nextsec([第2節　量子ゲート])[
  量子ビットの状態を、ブロッホ球の上で、ある点から別の点へ動かすにはどうすればよいでしょうか。

  次の節では、量子ビットにはたらかせる操作が、ユニタリ行列で表されることを見て、計算の部品になる量子ゲートを組み立てます。
]
]
