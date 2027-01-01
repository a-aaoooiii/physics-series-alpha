#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：g因子の、ディラック方程式の予言（灰の点）と実験の値（棒）。電子 2.0023、ミュー粒子 2.0023、
// 陽子 5.586、中性子 −3.826（陽子と中性子は、陽子の質量による e/(2m_p) を単位にした値）。ディラック方程式の予言は、
// 電荷をもつ点の粒子で 2、電荷のない中性子で 0。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.62
  let w = 0.8
  let x0 = 1.3
  let dx = 2.1
  line((0.2, 0), (x0 + 3 * dx + 1.0, 0), stroke: 0.6pt + c.sub)
  line((0.2, -4.3 * sy), (0.2, 6.4 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.2, 6.5 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$g$])
  for v in (-4, -2, 2, 4, 6) {
    line((0.12, v * sy), (0.28, v * sy), stroke: 0.5pt + c.sub)
    content((0.08, v * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$#v$])
  }
  content((0.08, 0), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$0$])
  let data = (([電子], 2.0023, 2), ([ミュー粒子], 2.0023, 2), ([陽子], 5.586, 2), ([中性子], -3.826, 0))
  for (k, (nm, gv, gd)) in data.enumerate() {
    let xc = x0 + k * dx
    rect((xc - w / 2, 0), (xc + w / 2, gv * sy), fill: c.blue-l, stroke: 0.8pt + c.blue)
    line((xc - w / 2 - 0.15, gd * sy), (xc + w / 2 + 0.15, gd * sy), stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
    let ly = if gv > 0 { gv * sy + 0.12 } else { gv * sy - 0.12 }
    content((xc, ly), anchor: if gv > 0 { "south" } else { "north" }, lab(size: 8pt, fill: c.blue)[#gv])
    content((xc, if gv > 0 { -0.15 } else { 0.15 }), anchor: if gv > 0 { "north" } else { "south" }, lab(size: 8pt)[#nm])
  }
  line((x0 + 2.6 * dx, 5.4 * sy), (x0 + 2.85 * dx, 5.4 * sy), stroke: (paint: c.red, thickness: 1.2pt, dash: "dashed"))
  content((x0 + 2.9 * dx, 5.4 * sy), anchor: "west", lab(size: 7.5pt)[ディラック方程式])
  rect((x0 + 2.65 * dx, 4.55 * sy), (x0 + 2.8 * dx, 4.85 * sy), fill: c.blue-l, stroke: 0.8pt + c.blue)
  content((x0 + 2.9 * dx, 4.7 * sy), anchor: "west", lab(size: 7.5pt)[実験の値])
})

// 図5.2：一様な磁場の中の電子のランダウ準位と、スピン（g = 2）。軌道のエネルギー (n + 1/2)ω_c に
// スピンのエネルギー ±ω_c/2 が足され、E = N ω_c（N = 0, 1, 2, …）にそろう。N ≥ 1 では、
// (n = N, 下向き) と (n = N − 1, 上向き) が同じエネルギー。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.9
  line((0, -0.2), (0, 4.0 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 4.05 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$E - m$])
  // 左：スピンなし (n + 1/2)ω_c
  for n in range(0, 4) {
    let yv = (n + 0.5) * sy
    line((0.4, yv), (1.8, yv), stroke: 1.0pt + c.sub)
    content((1.85, yv), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$n = #n$])
  }
  content((1.1, -0.15), anchor: "north", lab(size: 7.5pt, fill: c.sub)[スピンなし])
  // 右：E = N ω_c
  for nn in range(0, 4) {
    let yv = nn * sy
    line((3.6, yv), (6.0, yv), stroke: 1.2pt + c.blue)
    let tk = if nn == 0 { $0$ } else if nn == 1 { $omega_"c"$ } else { $#nn omega_"c"$ }
    content((-0.1, yv), anchor: "east", lab(size: 7.5pt)[#tk])
    line((-0.06, yv), (0.06, yv), stroke: 0.5pt + c.sub)
    arr((3.95, yv + 0.32), (3.95, yv - 0.02), color: c.red, w: 1.0pt, s: 0.45)
    content((4.05, yv + 0.17), anchor: "west", lab(size: 7.5pt, fill: c.red)[$n = #nn$])
    if nn >= 1 {
      arr((5.05, yv - 0.02), (5.05, yv + 0.32), color: c.green, w: 1.0pt, s: 0.45)
      content((5.15, yv + 0.17), anchor: "west", lab(size: 7.5pt, fill: c.green)[$n = #(nn - 1)$])
    }
  }
  for n in range(0, 4) {
    line((2.65, (n + 0.5) * sy), (3.6, n * sy), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
    if n <= 2 {
      line((2.65, (n + 0.5) * sy), (3.6, (n + 1) * sy), stroke: (paint: c.green, thickness: 0.5pt, dash: "dotted"))
    }
  }
  content((4.8, -0.15), anchor: "north", lab(size: 7.5pt)[スピンあり（$g = 2$）])
})

#opener(no: 5, title: [電磁場との結合], subtitle: [スピンの磁気モーメントが、方程式から出てくる])

#goals(time: [80〜100#sym.wj;分],
  [最小結合で、電磁場の中のディラック方程式を書ける],
  [$(bold(sigma) dot bold(pi))^2 = pi^2 - q bold(sigma) dot bold(B)$を導き、非相対論の極限で、スピンの磁気モーメントの項が出ることを示せる],
  [ディラック方程式がg因子を2と予言すること（#strong[ディラック方程式のg=2]）を説明し、実験の値とのちがいの意味を述べられる],
)

#prereq[#box[第3・4節]（ディラック方程式、ディラックスピノル）、#box[第41巻]#sym.wj;#box[第9節]（最小結合、ランダウ準位）、#box[第42巻]#sym.wj;#box[第1・2節]（ボーア磁子、g因子、パウリ行列の積）、#box[第31巻]#sym.wj;#box[第2節]（4#sym.wj;元ポテンシャル）、#box[第19巻]#sym.wj;#box[第9節]（ベクトルポテンシャル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第42巻]では、電子のスピンの磁気モーメントを、実験から決まるg因子$g approx 2$を使って表しました。

軌道のg因子は1です。なぜスピンでは2になるのでしょうか。ディラック方程式に電磁場を加え、遅い粒子の運動を調べてみます。

スピンと磁場の相互作用を表す項を取り出すと、係数から$g=2$とわかります。これはディラック方程式が最初に収めた大きな成功の1つです。

#recall(src: [#box[第3・4節]、#box[第41巻]#sym.wj;#box[第9節]、#box[第42巻]#sym.wj;#box[第1・2節]、#box[第31巻]#sym.wj;#box[第2節]、#box[第19巻]#sym.wj;#box[第9節]])[
  - ディラック方程式（#box[第3・4節]）：自然単位系で$ii partial_t psi = (bold(alpha) dot bold(p) + beta m) psi$です。エネルギー$E$の解を上の2~成分$phi$と下の2~成分$chi$に分けると、$(E - m) phi = bold(sigma) dot bold(p) thin chi$、$(E + m) chi = bold(sigma) dot bold(p) thin phi$でした。
  - 最小結合（#box[第41巻]#sym.wj;#box[第9節]）：電磁場の中の荷電粒子（電荷$q$）の方程式は、$bold(p)$を$bold(p) - q bold(A)$に置きかえ、スカラーポテンシャルによるエネルギーを足して作りました。ポテンシャルを変えるゲージ変換のもとで、波動関数には位相がかかるだけです。一様な磁場$B$の中のエネルギーはランダウ準位$(n + 1 slash 2) omega_"c"$、$omega_"c" = abs(q) B slash m$でした（$ℏ = 1$）。
  - 4#sym.wj;元ポテンシャルとベクトルポテンシャル（#box[第31巻]#sym.wj;#box[第2節]、#box[第19巻]#sym.wj;#box[第9節]）#sym.wj：$A^mu = (A^0, bold(A))$（$A^0$はスカラーポテンシャル）で、磁場は$bold(B) = op("rot") bold(A)$です。
  - ボーア磁子とg因子（#box[第42巻]#sym.wj;#box[第1節]）：電子のスピンの磁気モーメントは$bold(mu) = -g (e slash (2 m_e)) hat(bold(S))$と書け、実験では$g approx 2.002$です。磁場の中のエネルギーは$-bold(mu) dot bold(B)$で、$mu_"B" = e ℏ slash (2 m_e) = 5.79 times 10^(-5) "eV/T"$です。
  - パウリ行列の積（#box[第42巻]#sym.wj;#box[第2節]）：$sigma_i sigma_j = delta_(i j) I + ii epsilon_(i j k) sigma_k$です。
]

#part[電磁場の中のディラック方程式]

#step(1, [最小結合])[
  シュレディンガー方程式と同じように、$bold(p)$を$bold(pi) = bold(p) - q bold(A)$に置きかえ、スカラーポテンシャル$A^0$によるエネルギー$q A^0$を足します。

  上の2~成分$phi$と区別するため、この節ではスカラーポテンシャルを$A^0$と書きます。
  $ ii (partial psi) / (partial t) = (bold(alpha) dot bold(pi) + beta m + q A^0) psi, quad bold(pi) = -ii nabla - q bold(A) $
  です。ゲージ変換$bold(A) -> bold(A) + nabla Lambda$、$A^0 -> A^0 - partial_t Lambda$のもとで、$psi -> ee^(ii q Lambda) psi$とすれば、方程式の形は変わりません（確認問題5.1）。

  #box[第41巻]では、ゲージ変換の関数を$chi$と書きましたが、この節では下の2~成分$chi$と区別するため$Lambda$と書きます。
]

#step(2, [上の2~成分の式])[
  時間によらない磁場だけがあるとし（$A^0 = 0$）、エネルギー$E$の解を考えます。#box[第4節]と同じく、上と下の2~成分で書くと
  $ (E - m) phi = bold(sigma) dot bold(pi) thin chi, quad (E + m) chi = bold(sigma) dot bold(pi) thin phi $
  です。第1式の両辺に$E+m$を掛けてから、第2式を使って$(E+m)chi$を消します。$bold(pi)$の成分どうしは一般に交換しないので、積の順序を保つと
  $ (E^2 - m^2) phi = (bold(sigma) dot bold(pi))^2 phi $
  です。
]

#step(3, [$(bold(sigma) dot bold(pi))^2$を計算する])[
  パウリ行列の積の公式から、成分がパウリ行列と交換する演算子$bold(a)$、$bold(b)$について
  $ (bold(sigma) dot bold(a))(bold(sigma) dot bold(b)) = sum_(i, j) sigma_i sigma_j a_i b_j = bold(a) dot bold(b) + ii bold(sigma) dot (bold(a) times bold(b)) $
  です（$(bold(a) times bold(b))_k = epsilon_(i j k) a_i b_j$で、$a_i$と$b_j$の順番はそのまま）。$bold(a) = bold(b) = bold(pi)$とすると、普通のベクトルなら$bold(pi) times bold(pi) = 0$ですが、演算子では0になりません。

  $[p_i, A_j] = -ii partial_i A_j$から
  $ [pi_i, pi_j] = -q [p_i, A_j] - q [A_i, p_j] = ii q (partial_i A_j - partial_j A_i) $
  となります。外積では$i$と$j$を入れ替えると符号が変わるので、積のうち交換子の部分だけが残ります。したがって
  $ (bold(pi) times bold(pi))_k = 1 / 2 epsilon_(i j k) [pi_i, pi_j] = ii q epsilon_(i j k) partial_i A_j = ii q B_k $
  です。これをパウリ行列の積の公式に戻すと
  $ (bold(sigma) dot bold(pi))^2 = pi^2 + ii bold(sigma) dot (ii q bold(B)) = pi^2 - q bold(sigma) dot bold(B) $
  です。
]

#step(4, [非相対論の極限])[
  正のエネルギーで、$E = m + epsilon$（$epsilon << m$）とすると、$E^2 - m^2 = (E - m)(E + m) approx 2 m epsilon$です。ステップ2・3から
  $ epsilon phi = (pi^2 / (2 m) - q / (2 m) bold(sigma) dot bold(B)) phi $
  です。第1#sym.wj;項は、#box[第41巻]の磁場の中のシュレディンガー方程式の運動エネルギーです。第2#sym.wj;項は、磁場とスピンの相互作用で、#h(1.2pt)$-bold(mu) dot bold(B)$の形をしています。
]

#theorem(title: [定理　ディラック方程式のg=2])[
  電荷$q$、質量$m$の粒子のディラック方程式に、最小結合で電磁場を入れると、非相対論の極限で、スピン$hat(bold(S)) = bold(sigma) slash 2$の磁気モーメント
  $ bold(mu) = g q / (2 m) hat(bold(S)), quad g = 2 $
  と磁場との相互作用を表す項$-bold(mu) dot bold(B)$が現れます。このようにディラック方程式からスピンのg因子が求まります。
]

#readeq[
  - #strong[意味]：$-(q slash (2 m)) bold(sigma) dot bold(B) = -(q slash (2 m)) dot 2 hat(bold(S)) dot bold(B)$なので、$g = 2$です。軌道の磁気モーメントは$(q slash (2 m)) hat(bold(L))$（$g = 1$）でした。スピンのg因子が軌道の2~倍であることは、手で入れたのではなく、方程式から出てきました。
  - #strong[符号]：電子は$q = -e$なので、$bold(mu) = -2 (e slash (2 m_e)) hat(bold(S))$で、#box[第42巻]の式で$g = 2$としたものです。磁気モーメントの$z$#sym.wj;成分は$plus.minus mu_"B"$です。
  - #strong[確かめ]：$bold(A) = 0$なら、自由な粒子のシュレディンガー方程式$epsilon phi = p^2 phi slash (2 m)$に戻ります。$A^0$があれば$q A^0 phi$が加わります。
]

#example("read-4",split:false,title: [電子のスピン共鳴])[
  磁場$B = 1.0$~Tの中の電子では、スピンの向きによるエネルギーの差は、$g = 2$として$2 mu_"B" B = 2 times 5.79 times 10^(-5) times 1.0 approx 1.16 times 10^(-4)$~eVです。この差にあたる光の振動数は
  $ f = (2 mu_"B" B) / h = (1.16 times 10^(-4) "eV") / (4.14 times 10^(-15) "eV" dot "s") approx 2.8 times 10^10 "Hz" $
  となり、28~GHzのマイクロ波にあたります。この振動数の電磁波を当てるとスピンの向きが変わります。この現象を電子スピン共鳴といい、物質中の電子の状態を調べるのに使います。

  自由な電子の実際の共鳴の振動数がわずかに大きいのは、このあとの「式を読む」で見る、gのわずかなずれのためです。
]

#readeq[
  - #strong[実験とのちがい]：電子のg因子の実験の値は$2.0023$で、2から0.1%ほど大きくなっています（図5.1）。このずれは、電子と光（電磁場）を場の理論で扱うと計算でき、$g - 2$はおよそ$alpha slash pi$です（深追い注意）。ディラック方程式は、ずれのない部分の2を説明します。
  - #strong[陽子と中性子]：陽子のg因子は$5.59$、電荷のない中性子の磁気モーメントも0ではなく、ディラック方程式の予言（2と0）から大きくはずれます。陽子と中性子が点の粒子ではなく、内部に構造をもつためです（深追い注意）。
]

#zu("5.1", fig51, [g因子の実験の値（棒）と、ディラック方程式の予言（赤の破線。電荷のない中性子では0）。電子とミュー粒子はほぼ2で、予言とよく合う。陽子と中性子（陽子の質量$m_p$による$e slash (2 m_p)$を単位にした値）は大きくはずれ、点の粒子ではないことを示す。])

#part[ランダウ準位とスピン]

#step(5, [一様な磁場の中の電子])[
  $z$の向きの一様な磁場$B$の中の電子（$q = -e$）では、ステップ4のハミルトニアンは
  $ pi^2 / (2 m) - q / (2 m) B sigma_z = pi^2 / (2 m) + omega_"c" / 2 sigma_z, quad omega_"c" = (e B) / m $
  です。$pi^2 slash (2 m)$の、磁場に垂直な面の運動のエネルギーは、#box[第41巻]のランダウ準位$(n + 1 slash 2) omega_"c"$です。スピンが下向き（$sigma_z = -1$）なら$n omega_"c"$、上向き（$sigma_z = +1$）なら$(n + 1) omega_"c"$になり、エネルギーは$N omega_"c"$（$N = 0, 1, 2, dots$）にそろいます（図5.2）。

  $N >= 1$では、下向きで$n=N$の状態と、上向きで$n=N-1$の状態が同じエネルギーをもちます。$N=0$では上向きに必要な$n=-1$が許されないため、下向きの状態だけが残ります。

  g因子がちょうど2だから起こる、ぴったりの重なりです。
]

#zu("5.2", fig52, [一様な磁場の中の電子のランダウ準位とスピン（$g = 2$、$z$の向きの運動は除く）。左はスピンを考えないときの$(n + 1 slash 2) omega_"c"$。スピンのエネルギー$plus.minus omega_"c" slash 2$が足されて、$N omega_"c"$にそろう（赤は下向き、緑は上向き）。])

#stuck[
  #qa(
    [ステップ3で、$bold(pi) times bold(pi)$が0にならないのは、なぜですか。],
    [$pi_x pi_y$と$pi_y pi_x$は、$bold(A)$が場所によるので同じではなく、差$[pi_x, pi_y] = ii q B_z$が残るからです。$bold(pi)$は$bold(p)$ではなく、$m bold(v)$にあたる演算子でした（#box[第41巻]#sym.wj;#box[第9節]）。磁場があると速度の$x$#sym.wj;成分と$y$#sym.wj;成分を同時に決められず、ランダウ準位がとびとびになるのも、この交換関係のためです。],
  )
  #qa(
    [g = 2は、相対論の効果なのですか。],
    [ディラック方程式から出てきましたが、相対論がなければ出ない、というわけではありません。非相対論のシュレディンガー方程式でも、運動エネルギーを$pi^2 slash (2 m)$ではなく、$bold(B) = 0$ではそれと同じになる$(bold(sigma) dot bold(pi))^2 slash (2 m)$と書けば、ステップ3の計算で同じg = 2が出ます。ディラック方程式は、2~つの書き方のうち$(bold(sigma) dot bold(pi))^2$の方を、方程式の形から決めてくれるのです。],
  )
]

#misread[
  「スピンのg因子が2なのは、電子が回っている小さな球だからだ」というのは誤りです。質量と電荷が同じように分布した球が回るなら、磁気モーメントと角運動量の比は軌道と同じ$q slash (2 m)$で、g因子は1になります。

  古典的な回転の絵では、gは分布の仮定しだいで決まり、ちょうど2になる理由はありません。g = 2は、ディラック方程式の$bold(sigma) dot bold(pi)$の構造から出てきたものです。
]

#summary[遅い粒子では、ディラック方程式に$-(q slash (2 m)) bold(sigma) dot bold(B)$の項が現れます。\ g因子は2と予言され、実験の2.0023とのずれは場の理論が説明します。]

#exercise("E5-0", [磁場を反転したときの最低準位],kind:[例題])[
自然単位系で、電荷$-e$の電子を一様な磁場$bold(B)=(0,0,-B_0)$に置きます。$e,B_0>0$、$p_z=0$とします。軌道の最低準位で$pi_x^2+pi_y^2=e B_0$です。

$sigma_z$の固有値ごとに正のエネルギーを求め、弱い磁場での差を求めてください。
]

#part[確認問題]

#exercise("s5.1", [5.1])[
  最小結合を調べます（自然単位系）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$[pi_x, pi_y] = ii q B_z$を示しなさい（$B_z = partial_x A_y - partial_y A_x$）。],
    [(2)　電磁場の中のディラック方程式を書き、$bold(A) -> bold(A) + nabla Lambda$、$A^0 -> A^0 - partial_t Lambda$、$psi -> ee^(ii q Lambda) psi$で形が変わらないことを示しなさい。],
    [(3)　$bold(A) = (-B y slash 2, B x slash 2, 0)$が$z$の向きの一様な磁場$B$を表すことを確かめ、$[pi_x, pi_y]$をじかに計算しなさい。],
  )
]

#exercise("s5.2", [5.2])[
  g因子が2になることを確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　パウリ行列の積の公式から、$(bold(sigma) dot bold(a))(bold(sigma) dot bold(b)) = bold(a) dot bold(b) + ii bold(sigma) dot (bold(a) times bold(b))$を導きなさい（$bold(a)$、$bold(b)$の成分は、パウリ行列と交換する演算子）。],
    [(2)　(1)と$[pi_i, pi_j] = ii q (partial_i A_j - partial_j A_i)$から、$(bold(sigma) dot bold(pi))^2 = pi^2 - q bold(sigma) dot bold(B)$を導きなさい。],
    [(3)　電子スピン共鳴では、9.8~GHzのマイクロ波がよく使われます。$g = 2$のとき、共鳴する磁場の大きさを求めなさい（$mu_"B" = 5.79 times 10^(-5)$~#box[eV/T]、$h = 4.14 times 10^(-15)$~#box[eV·s]）。実際の電子の$g = 2.0023$が2からずれることは、何を意味しますか。],
  )
]

#exercise("s5.3", [5.3])[
  自然単位系で、電荷$q=-e$の電子を$z$軸の正の向きの一様な磁場に置きます。相対論の式を使ってエネルギーを求めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　磁場に垂直な面の運動の$pi_perp^2 = pi_x^2 + pi_y^2$の固有値は$(2 n + 1) e B$です（#box[第41巻]のランダウ準位を$2 m$~倍したもの）。ステップ2・3の式から、$E^2 = m^2 + p_z^2 + 2 N e B$（$N = 0, 1, 2, dots$）を導きなさい。],
    [(2)　$e B << m^2$、$p_z << m$のとき、$E - m approx N omega_"c" + p_z^2 slash (2 m)$となることを示しなさい。],
    [(3)　$B = 10$~Tでは$e B$は$m^2$の何倍ですか（$omega_"c" = e B slash m$は、10~Tで$1.16 times 10^(-3)$~eV、$m = 0.511$~MeV）。相対論の効果は大きいですか。],
  )
]

#deepdive[
  1948年、シュウィンガーは、電子と電磁場を場の理論（量子電磁力学）で扱い、g因子のずれ$(g - 2) slash 2$の最初の部分が$alpha slash (2 pi) approx 0.00116$であることを計算しました。

  今では、ずれの実験の値は$0.00115965218 dots$で、g因子そのものでは、実験と計算が10~桁を超えて一致しています。

  物理学でもっとも精密に確かめられた予言の1~つです。ミュー粒子のg因子のずれも精密に測られています。

  陽子や中性子をつくるクォークは、#box[第57巻]#sym.wj;#box[第1節]「素粒子と相互作用」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([最小結合で、電磁場の中のディラック方程式を書ける], [ステップ1、確認問題5.1]),
  ([$(bold(sigma) dot bold(pi))^2 = pi^2 - q bold(sigma) dot bold(B)$を導き、非相対論の極限でスピンの磁気モーメントの項を出せる], [ステップ2〜4、手が止まりやすいところ、確認問題5.2(1)(2)・5.3]),
  ([$g=2$の導き方と、実験値が2からずれる理由を説明できる], [ステップ4の定理、式を読む、#study-ref("read-4")[解説例「電子のスピン共鳴」]、図5.1、ステップ5、図5.2、よくある誤解、確認問題5.2(3)]),
)

#nextsec([第6節　非相対論極限])[
  ディラック方程式を、速さの2#sym.wj;乗の次まで近似して、電子のハミルトニアンに相対論から加わる補正を導きます。

  #box[第43巻]で結果だけを使ったスピン軌道相互作用の因子$1 slash 2$も、ここで自然に出てきます。
]
]
