#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 波線（ゲージ粒子）を a から b へ描く。
#let wavy(a, b, n: 6, amp: 0.09, col: c.orange) = {
  let (x0, y0) = a
  let (x1, y1) = b
  let L = calc.sqrt((x1 - x0) * (x1 - x0) + (y1 - y0) * (y1 - y0))
  let (ux, uy) = ((x1 - x0) / L, (y1 - y0) / L)
  let pts = range(0, n * 12 + 1).map(i => {
    let s = i / (n * 12)
    let w = amp * calc.sin(2 * calc.pi * n * s)
    (x0 + ux * L * s - uy * w, y0 + uy * L * s + ux * w)
  })
  cetz.draw.line(..pts, stroke: (paint: col, thickness: 0.8pt))
}

// 図6.2：結合のかたち。(a) 電磁気：粒子と光子の結合だけ。(b) 非可換ゲージ理論：粒子とゲージ粒子の結合に加え、ゲージ粒子3つ・4つの結合がある。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // (a)
  let o = (0.9, 0)
  arr((-0.1, -0.9), o, color: c.blue, w: 0.8pt)
  arr(o, (-0.1, 0.9), color: c.blue, w: 0.8pt)
  wavy(o, (2.1, 0), n: 4, col: c.green)
  circle(o, radius: 0.05, fill: c.ink, stroke: none)
  content((1.6, 0.25), anchor: "south", lab(size: 8pt, fill: c.green)[光子])
  content((0.3, 0), anchor: "east", lab(size: 8pt, fill: c.blue)[電荷をもつ粒子])
  content((0.9, -1.45), lab(size: 7.5pt, fill: c.ink)[(a) 電磁気：この1~種類だけ])
  // (b)
  let p = (4.2, 0)
  arr((3.2, -0.9), p, color: c.blue, w: 0.8pt)
  arr(p, (3.2, 0.9), color: c.blue, w: 0.8pt)
  wavy(p, (5.3, 0), n: 4)
  circle(p, radius: 0.05, fill: c.ink, stroke: none)
  let q = (6.9, 0)
  wavy((5.9, 0.75), q, n: 3)
  wavy((5.9, -0.75), q, n: 3)
  wavy(q, (8.0, 0), n: 3)
  circle(q, radius: 0.05, fill: c.ink, stroke: none)
  let r = (9.6, 0)
  wavy((8.8, 0.75), r, n: 3)
  wavy((8.8, -0.75), r, n: 3)
  wavy(r, (10.4, 0.75), n: 3)
  wavy(r, (10.4, -0.75), n: 3)
  circle(r, radius: 0.05, fill: c.ink, stroke: none)
  content((4.3, -1.05), lab(size: 8pt, fill: c.sub)[強さ$g$])
  content((6.9, -1.05), lab(size: 8pt, fill: c.sub)[強さ$g$])
  content((9.6, -1.05), lab(size: 8pt, fill: c.sub)[強さ$g^2$])
  content((6.9, -1.45), lab(size: 7.5pt, fill: c.ink)[(b) 非可換ゲージ理論：ゲージ粒子どうしの結合もある])
})

// 図6.1：ゲージ場の「向き」（A¹, A²）が、第3の軸のまわりの小さな変換で回る。
#let fig61 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  axes2(r: 1.5, xl: [$A^1$], yl: [$A^2$])
  arr((0, 0), (1.3, 0), color: c.blue, w: 1.0pt)
  arr((0, 0), (1.3 * calc.cos(-25deg), 1.3 * calc.sin(-25deg)), color: c.orange, w: 1.0pt)
  arc((0.95, 0), start: 0deg, stop: -25deg, radius: 0.95, stroke: (paint: c.sub, thickness: 0.5pt))
  content((1.08, -0.25), anchor: "west", lab(size: 8pt, fill: c.sub)[$g alpha^3$])
  content((1.35, 0.1), anchor: "south", lab(size: 7pt, fill: c.blue)[変換の前])
  content((1.25, -0.7), anchor: "west", lab(size: 7pt, fill: c.orange)[変換のあと（$alpha^3 > 0$）])
})

#opener(no: 6, title: [非可換ゲージ理論], subtitle: [位相の変換を行列の変換に広げると、力を伝える粒子どうしにも力がはたらく])

#goals(time: [90〜110分],
  [粒子の種類を混ぜるSU（2）の局所的な変換で法則が変わらないことを求め、行列のゲージ場とその変換の式を導ける],
  [場の強さを共変微分の交換子から求め、$F_(mu nu)^a$にゲージ場の2#sym.wj;次の項が加わることと、場の強さが$U F U^dagger$と変わることを示せる],
  [#strong[非可換ゲージ理論]のゲージ粒子が、生成子の数だけあり、質量0で、互いに力をおよぼし合うことを説明できる],
)

#prereq[#box[第5節]（ゲージ原理）、#box[第46巻第4・5・8節]のリー代数と構造定数、SU（2）、SU（3）、#box[第42巻第2節]（パウリ行列）、#box[第4節]（アイソスピン）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第5節]では、位相の変換$ee^(ii q Lambda(x))$を場所ごとに変えても法則が変わらないことを求めると、電磁場が出てきました。

1954~年、ヤンとミルズは、同じことをアイソスピン（#box[第4節]）でできないかと考えました。陽子と中性子を混ぜるSU（2）の回転は強い力の対称性なので、「どちらを陽子と呼ぶか」を場所ごとに勝手に決めてよい、と要求してみるのです。

位相は数ですが、SU（2）の変換は行列で、かける順番を変えると結果が変わります（非可換）。

この節では、この違いのために、力を伝える粒子どうしにも力がはたらくことを見ます。この理論は、のちに強い力（#box[第9節]）と弱い力（#box[第10節]）の土台になりました。

#recall(src: [#box[第5節]、#box[第46巻第4・5・8節]、#box[第42巻第2節]])[
  - ゲージ原理（#box[第5節]）：$psi -> ee^(ii q Lambda) psi$、$A_mu -> A_mu + partial_mu Lambda$で、共変微分$D_mu = partial_mu - ii q A_mu$は$D_mu psi -> ee^(ii q Lambda) D_mu psi$と変わります。$[D_mu, D_nu] psi = -ii q F_(mu nu) psi$で、ラグランジアン密度は$-(1 slash 4) F_(mu nu) F^(mu nu)$、質量の項は入れられません。
  - リー代数と構造定数（#box[第46巻第4節]）：生成子の交換子は、また生成子の1#sym.wj;次結合になり、その係数を構造定数と呼びます。構造定数が0でなければ、群は可換ではありません。
  - SU（2）とパウリ行列（#box[第46巻第5節]、#box[第42巻第2節]）：SU（2）の元は$U = ee^(ii theta^a T^a)$（$a$について和）と書け、生成子は$T^a = sigma_a slash 2$です。パウリ行列は$sigma_a sigma_b = delta_(a b) + ii epsilon_(a b c) sigma_c$を満たすので
    $ [T^a, T^b] = ii epsilon_(a b c) T^c, quad op("tr")(T^a T^b) = 1 / 2 delta_(a b) $
    です（くり返す添字は足します）。
  - SU（3）（#box[第46巻第8節]）：生成子は8~つの$T^a = lambda_a slash 2$（$lambda_a$はゲルマン行列）です。
]

#part[行列のゲージ場]

#step(1, [粒子の種類を、場所ごとに混ぜる])[
  2~つの成分$psi_1$、$psi_2$（たとえば、陽子と中性子）をたてに並べた場$psi$を考えます。全体で同じSU（2）の変換$psi -> U psi$では、$U$は微分の外に出せるので、2~つの成分の質量が等しければ、自由な粒子の方程式は変わりません。

  変換を場所ごとに変える$U(x) = ee^(ii g alpha^a (x) T^a)$（$g$は定数）にすると、積の微分から
  $ partial_mu (U psi) = U partial_mu psi + (partial_mu U) psi $
  で、余分な項$(partial_mu U) psi$が出ます。#box[第5節]と同じく、これを打ち消すゲージ場が必要です。ただし今度の余分な項は、$psi_1$と$psi_2$を混ぜる行列です。
]

#step(2, [ゲージ場の変換])[
  共変微分を、エルミートな行列のゲージ場$A_mu = A_mu^a T^a$（$A_mu^1$、$A_mu^2$、$A_mu^3$の3~つの場）で
  $ D_mu = partial_mu - ii g A_mu $
  とします。変換のあとも$D'_mu (U psi) = U D_mu psi$となるように、$A_mu$の変わり方$A'_mu$を決めます。左辺は
  $ (partial_mu - ii g A'_mu)(U psi) = U partial_mu psi + (partial_mu U) psi - ii g A'_mu U psi $
  で、右辺は$U partial_mu psi - ii g U A_mu psi$です。$U partial_mu psi$は両辺で同じなので
  $ (partial_mu U) - ii g A'_mu U = -ii g U A_mu $
  です。右から$U^dagger$をかける（$U U^dagger = 1$）と
  $ A'_mu = U A_mu U^dagger - ii / g (partial_mu U) U^dagger $
  です。$U = ee^(ii g Lambda)$（数）とすると、$U A_mu U^dagger = A_mu$、#h(1.2pt)$-(ii slash g)(partial_mu U) U^dagger = partial_mu Lambda$で、#box[第5節]の式に戻ります。

  小さな変換$U approx 1 + ii g alpha^a T^a$では
  $ U A_mu U^dagger approx A_mu + ii g [alpha^a T^a, A_mu^b T^b], quad -ii / g (partial_mu U) U^dagger approx (partial_mu alpha^a) T^a $
  で、交換関係$[T^a, T^b] = ii epsilon_(a b c) T^c$から
  $ A_mu^(prime c) = A_mu^c + partial_mu alpha^c - g epsilon_(a b c) alpha^a A_mu^b $
  です。最後の項は、ゲージ場の3~つの成分が、変換で互いに混ざることを表しています。
]

#example("read-6",split:false,title: [ゲージ場がアイソスピンをもつ])[
  一様なゲージ場が、成分$A_mu^1$だけをもつとします。第3の軸のまわりの、場所によらない小さな変換（$alpha^3$だけ）をすると、#h(1.2pt)$partial_mu alpha = 0$なので
  $ A_mu^(prime 2) = -g epsilon_(3 1 2) alpha^3 A_mu^1 = -g alpha^3 A_mu^1, quad A_mu^(prime 1) = A_mu^1 $
  で（$epsilon_(3 1 2) = 1$）、1#sym.wj;次の近さで$A_mu^2$の成分が現れます（図6.1）。場所によらない位相の変換では、電磁場は変わりませんでしたが、非可換なゲージ場は、場所によらない変換でも、粒子と同じように「回され」ます。

  ゲージ場そのものが、アイソスピン（電荷にあたるもの）をもっています。
]

#zu("6.1", fig61, [ゲージ場の3~つの成分を、アイソスピンの空間のベクトルとみたもの。第3の軸のまわりの小さな変換で、$A^1$の向きのゲージ場は、$A^2$の成分（$alpha^3 > 0$なら負）をもつように、角度$g alpha^3$だけ回る。電磁場では、こうしたことは起こらない。])

#part[場の強さと、ゲージ粒子どうしの力]

#step(3, [場の強さ])[
  #box[第5節]と同じく、共変微分の交換子を計算します。$D_mu D_nu = (partial_mu - ii g A_mu)(partial_nu - ii g A_nu)$で、$mu$と$nu$を入れかえて引くと、微分だけの項と、微分が$psi$にかかる項は打ち消し
  $ [D_mu, D_nu] psi = -ii g (partial_mu A_nu - partial_nu A_mu) psi + (-ii g)^2 (A_mu A_nu - A_nu A_mu) psi $
  が残ります。行列$A_mu$と$A_nu$は交換するとは限らないので、第2#sym.wj;項は0になりません。まとめると、$[D_mu, D_nu] psi = -ii g F_(mu nu) psi$で
  $ F_(mu nu) = partial_mu A_nu - partial_nu A_mu - ii g [A_mu, A_nu] $
  です。成分で書くと、#h(1.2pt)$-ii g [A_mu^a T^a, A_nu^b T^b] = -ii g A_mu^a A_nu^b (ii epsilon_(a b c) T^c) = g epsilon_(a b c) A_mu^a A_nu^b T^c$なので
  $ F_(mu nu)^c = partial_mu A_nu^c - partial_nu A_mu^c + g epsilon_(a b c) A_mu^a A_nu^b $
  です。電磁場にはなかった、ゲージ場の2#sym.wj;次の項が加わりました。
]

#step(4, [場の強さの変わり方と、ラグランジアン])[
  ステップ2の関係$D'_mu psi' = U D_mu psi$をくり返し使うと、$D'_mu D'_nu psi' = U D_mu D_nu psi$です。$mu$と$nu$を入れかえて引くと$[D'_mu, D'_nu] U psi = U [D_mu, D_nu] psi$、つまり
  $ F'_(mu nu) U psi = U F_(mu nu) psi, quad F'_(mu nu) = U F_(mu nu) U^dagger $
  です。電磁場の$F_(mu nu)$は変わりませんでしたが、非可換なゲージ場では、$U$ではさまれて変わります。

  それでも、対角和は$op("tr")(U F U^dagger U F U^dagger) = op("tr")(F F)$で変わらないので
  $ cal(L) = -1 / 2 op("tr")(F_(mu nu) F^(mu nu)) = -1 / 4 F_(mu nu)^a F^(a mu nu) $
  はゲージ不変です（2~つめの等号は$op("tr")(T^a T^b) = delta_(a b) slash 2$から）。これをヤン-ミルズのラグランジアン密度と呼びます。

  質量の項$op("tr")(A_mu A^mu)$は、#box[第5節]と同じく、ゲージ変換で変わってしまうので入れられず、ゲージ粒子は質量0です。
]

#definition(title: [定義　非可換ゲージ理論])[
  かける順番で結果の変わる（非可換な）群の変換を、場所と時刻ごとに行っても法則が変わらないことを求めて作る、ゲージ場の理論を、#strong[非可換ゲージ理論]（non-abelian gauge theory）またはヤン-ミルズ理論と呼びます。

  ゲージ場は群の生成子の数だけあり、場の強さは$F_(mu nu) = partial_mu A_nu - partial_nu A_mu - ii g [A_mu, A_nu]$です。
]

#step(5, [ゲージ粒子どうしの力])[
  ラグランジアン密度に$F_(mu nu)^a$を入れて展開すると、$(partial A)^2$の項のほかに、$g (partial A) A A$のようなゲージ場の3#sym.wj;次の項と、$g^2 A A A A$のような4#sym.wj;次の項が出てきます。

  2#sym.wj;次の項は、電磁場と同じ、質量0の粒子が自由に進むことを表し、3#sym.wj;次と4#sym.wj;次の項は、ゲージ粒子が3~つ、4~つで出会う結合を表します（図6.2）。

  電磁気では、光子は電荷をもたないので、光子どうしが直接はたらき合う項はありません。非可換ゲージ理論では、ゲージ粒子自身が電荷（アイソスピンや色）をもつので、ゲージ粒子どうしにも力がはたらきます。

  ゲージ粒子の数は、群の生成子の数です。SU（$N$）の生成子は、エルミートで対角和が0の$N times N$#sym.wj;行列の基底です（#box[第46巻第5・8節]）。

  電磁気の位相変換の群U（1）には生成子が1~つあり、光子も1~種類です。生成子の数はSU（2）は3~つ、SU（3）は8~つです。

  強い力では、色のSU（3）の8~種類のゲージ粒子が、グルーオンです（#box[第9節]）。
]

#zu("6.2", fig62, [結合のかたち（実線は電荷をもつ粒子、波線はゲージ粒子）。電磁気には粒子と光子の結合しかないが、非可換ゲージ理論では、ゲージ粒子3~つ（強さ$g$）、4~つ（強さ$g^2$）の結合もある。])

#readeq[
  - #strong[同じ$g$]：粒子とゲージ粒子の結合も、ゲージ粒子どうしの結合も、同じ1~つの定数$g$で決まります。いちばん簡単なラグランジアン密度では、局所的な対称性が、結合のしかたをすべて決めています。
  - #strong[質量の問題]：ゲージ粒子が質量0なら、力は遠くまで届くはずです。強い力と弱い力は短い距離でしかはたらかないので、ヤン-ミルズ理論がそのまま使えるかは、長いあいだ問題でした。答えは、強い力では閉じ込め（#box[第9節]）、弱い力ではヒッグス機構（#box[第11節]）です。
]

#stuck[
  #qa(
    [なぜ、ゲージ場を$A_mu^a T^a$と、生成子との積で書くのですか。],
    [小さな変換で$D_mu$の余分な項$(partial_mu U) psi$は$ii g (partial_mu alpha^a) T^a psi$になり、生成子の1#sym.wj;次結合です。これを打ち消すには、ゲージ場も生成子の1#sym.wj;次結合である必要があります。生成子が3~つなら、ゲージ場も3~つです。],
  )
  #qa(
    [$F_(mu nu)$が変わってしまうなら、電場や磁場にあたるものは、測れないのですか。],
    [$F_(mu nu)^a$の値そのものは、ゲージの選び方で回されます。測れるのは、対角和$op("tr")(F F)$のような、ゲージ変換で変わらない組み合わせです。],
  )
]

#misread[
  「非可換ゲージ理論は、電磁気学をそのまま3~つ並べたもの」は誤りです。$g -> 0$で$cal(L)$の2#sym.wj;次の項だけを残せば、3~つの独立な電磁場のように見えますが、$g epsilon_(a b c) A^a A^b$の項のため、3~つのゲージ場は互いに結びつき、自分自身にも力をおよぼします。方程式は、ゲージ場について1#sym.wj;次式ではなくなります。
]

#summary[行列の変換を場所ごとに行うと、生成子の数だけゲージ場が要ります。\ 場の強さに$-ii g [A_mu, A_nu]$が加わり、ゲージ粒子どうしにも力がはたらきます。]

#exercise("E6-0", [一定のゲージ場を重ねる],kind:[例題])[
SU（2）のゲージ場で$A_x=a T^1$、$A_y=b (T^1+2 T^2)$とします。$a,b$は定数です。$F_(x y)$を求め、$A_y$のうちどの項を取り除けば場の強さが消えるか答えてください。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  ゲージ場の変換を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$D'_mu (U psi) = U D_mu psi$となる$A'_mu$を導き、さらに$U U^dagger = 1$の微分から、#h(1.2pt)$-(ii slash g)(partial_mu U) U^dagger$がエルミートであることを示しなさい。],
    [(2)　$A_mu = 0$から変換$U(x)$で得られる$A'_mu = -(ii slash g)(partial_mu U) U^dagger$の場の強さ$F'_(mu nu)$が0であることを、ステップ4の変わり方から説明しなさい。],
    [(3)　小さな変換の式$A_mu^(prime c) = A_mu^c + partial_mu alpha^c - g epsilon_(a b c) alpha^a A_mu^b$で、$alpha^a$が場所によらないとき、#h(1.2pt)$sum_c A_mu^c A_nu^c$が1#sym.wj;次の近さで変わらないことを示しなさい。],
  )
]

#exercise("s6.2", [6.2])[
  場の強さを計算します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$[T^a, T^b] = ii epsilon_(a b c) T^c$を、$T^a = sigma_a slash 2$の$a = 1$、$b = 2$で、行列の計算で確かめなさい。],
    [(2)　ゲージ場が第1・第2の成分だけをもつとき、$F_(mu nu)^3$に加わる2#sym.wj;次の項を書きなさい。また、第3の成分だけ（$A_mu = A_mu^3 T^3$）なら、$F_(mu nu)$は電磁場と同じ形$(partial_mu A_nu^3 - partial_nu A_mu^3) T^3$になることを示しなさい。],
    [(3)　$op("tr")(T^a T^b) = delta_(a b) slash 2$を使って、#h(1.2pt)$-(1 slash 2) op("tr")(F_(mu nu) F^(mu nu)) = -(1 slash 4) F_(mu nu)^a F^(a mu nu)$を示しなさい。],
  )
]

#exercise("s6.3", [6.3])[
  ゲージ粒子の数と結合を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$N times N$のエルミートで対角和0の行列の、独立な実数のパラメーターの数が$N^2 - 1$であることを示し、SU（2）、SU（3）のゲージ粒子の数を求めなさい。],
    [(2)　$cal(L) = -(1 slash 4) F^a F^a$を、$F^a = f^a + g epsilon_(a b c) A^b A^c$（$f^a = partial A^a - partial A^a$）と書いて展開すると、$g$の何乗の項が出るかと、それぞれの意味を答えなさい（$mu$、$nu$は省きます）。],
    [(3)　電磁気のU（1）で、（2）の3#sym.wj;次と4#sym.wj;次にあたる項がない理由を述べなさい。また、質量の項$op("tr")(A_mu A^mu)$を入れられない理由を説明しなさい。],
  )
]

#deepdive[
  ヤンとミルズの論文（1954~年）に対しては、ゲージ粒子が質量0なら、なぜ見つからないのかという疑問が出され、20~年近く、現実の力の理論とは考えられませんでした。

  ゲージ場は、数学では「接続」と呼ばれ、場の強さはその「曲率」にあたります。#box[第5節]の位相の場合と同じく、閉じた経路にそってゲージ場をつないだ量（ウィルソンループ）は、ゲージ変換で変わらず、空間を格子に区切って強い力を計算機で調べる方法（格子ゲージ理論）の土台になっています。

  場を量子化して、ゲージ粒子のやりとりから力を計算する方法の入口は、#box[第7節]「粒子の交換と伝搬関数」と#box[第8節]「ファインマン図」で学びます（非可換ゲージ理論の量子化そのものは、この巻では扱いません）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([局所的なSU（2）の変換から、行列のゲージ場とその変換の式を導ける], [ステップ1・2、#study-ref("read-6")[解説例「ゲージ場がアイソスピンをもつ」]、図6.1、確認問題6.1]),
  ([場の強さを交換子から求め、その変わり方を示せる], [ステップ3・4、確認問題6.2]),
  ([ゲージ粒子の数、質量0であること、ゲージ粒子どうしの力を説明できる], [ステップ4・5、定義（非可換ゲージ理論）、図6.2、よくある誤解、確認問題6.3]),
)

#nextsec([第7節　粒子の交換と伝搬関数])[
  場の量子論の2#sym.wj;次の摂動で、粒子をやりとりすることから力が生まれることを示し、伝搬関数と仮想粒子の考えを学びます。
]
]
