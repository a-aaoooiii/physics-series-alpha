#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：位相を矢印の向きで表す。上は全体を同じ角度だけ回す（大域的）、下は場所ごとにちがう角度だけ回す（局所的）。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let n = 9
  let dx = 0.95
  let base(i) = 20deg + i * 35deg
  for (row, y, rot, title) in ((0, 1.9, i => 40deg, [大域的：どこでも同じ角度$alpha$だけ回す]), (1, 0.0, i => 70deg * calc.sin(i * 0.7), [局所的：場所ごとにちがう角度$alpha(x)$だけ回す])) {
    content((0, y + 0.72), anchor: "west", lab(size: 7pt, fill: c.ink, title))
    line((-0.2, y), (n * dx, y), stroke: (paint: c.line, thickness: 0.5pt))
    for i in range(n) {
      let x = i * dx + 0.3
      let a0 = base(i)
      let a1 = a0 + rot(i)
      line((x, y), (x + 0.38 * calc.cos(a0), y + 0.38 * calc.sin(a0)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
      arr((x, y), (x + 0.42 * calc.cos(a1), y + 0.42 * calc.sin(a1)), color: if row == 0 { c.blue } else { c.orange }, w: 0.8pt, s: 0.4)
      circle((x, y), radius: 0.025, fill: c.ink, stroke: none)
    }
  }
  content((n * dx + 0.05, 0), anchor: "west", lab(size: 7pt, fill: c.sub)[$x$])
  content((n * dx + 0.05, 1.9), anchor: "west", lab(size: 7pt, fill: c.sub)[$x$])
})

// 図5.2：ゲージ原理の流れ。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let bx(p, w, body, col, fillc) = {
    rect((p.at(0) - w / 2, p.at(1) - 0.45), (p.at(0) + w / 2, p.at(1) + 0.45), fill: fillc, stroke: (paint: col, thickness: 0.6pt), radius: 0.08)
    content(p, lab(size: 7pt, fill: c.ink, body))
  }
  bx((0, 0), 3.4, [位相を場所ごとに変える\ $psi -> ee^(ii q Lambda(x)) psi$], c.blue, c.blue-l)
  bx((4.3, 0), 3.4, [微分に余分な項\ $ii q (partial_mu Lambda) psi$], c.red, c.red-l)
  bx((8.6, 0), 3.4, [補う場$A_mu$を入れる\ $A_mu -> A_mu + partial_mu Lambda$], c.orange, c.orange-l)
  bx((8.6, -1.6), 3.4, [共変微分\ $D_mu = partial_mu - ii q A_mu$], c.orange, c.orange-l)
  bx((4.3, -1.6), 3.4, [最小結合の方程式\ （第41巻・第50巻）], c.green, c.green-l)
  bx((0, -1.6), 3.4, [不変な$F_(mu nu)$、質量の項なし\ $=>$質量0の光子], c.purple, c.purple-l)
  arr((1.75, 0), (2.55, 0), color: c.sub, w: 0.7pt, s: 0.4)
  arr((6.05, 0), (6.85, 0), color: c.sub, w: 0.7pt, s: 0.4)
  arr((8.6, -0.47), (8.6, -1.13), color: c.sub, w: 0.7pt, s: 0.4)
  arr((6.85, -1.6), (6.05, -1.6), color: c.sub, w: 0.7pt, s: 0.4)
  arr((2.55, -1.6), (1.75, -1.6), color: c.sub, w: 0.7pt, s: 0.4)
})

#opener(no: 5, title: [ゲージ原理], subtitle: [位相を場所ごとに変えても法則が変わらないことを求めると、電磁場とその結合が決まる])

#goals(time: [80〜100分],
  [波動関数の位相を全体で同じだけ変える変換で方程式が変わらないことと、確率（電荷）の保存の関係を説明できる],
  [位相を場所と時刻ごとに変えても変わらないこと（#strong[局所ゲージ不変性]）を求めると、共変微分$D_mu = partial_mu - ii q A_mu$とゲージ変換が必要になることを導ける（#strong[ゲージ原理]）],
  [電磁場テンソルが共変微分の交換子になることを示し、光子の質量の項がゲージ不変性で許されないことを説明できる],
)

#prereq[#box[第21巻第7節]（ゲージ変換）、#box[第41巻第9節]（最小結合）、#box[第31巻第1〜3・9節]（4#sym.wj;元勾配、4#sym.wj;元ポテンシャル、電磁場テンソル、電磁場のラグランジアン密度）、#box[第50巻第5節]（電磁場との結合）、#box[第51巻第1節]（複素スカラー場）、#box[第38巻第5節]（確率流）、#box[第13巻第2節]（ネーターの定理）、#box[第16巻第3節]（ストークスの定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第21巻第7節]では、ゲージ変換は、同じ電場と磁場を表すポテンシャルの選び方の自由度で、計算を楽にするための道具でした。

#box[第41巻第9節]では、量子力学でゲージ変換をするとき、波動関数の位相も場所ごとに変える必要があることを見ました。

この節では、順番を逆にします。「波動関数の位相を、場所と時刻ごとに勝手に変えても、法則は変わらない」ことを出発点にすると、電磁場が存在しなければならず、その電荷との結合のしかたも決まってしまうことを示します。

この考え（ゲージ原理）は、#box[第6節]で、強い力と弱い力の形を決める原理に広がります。

#recall(src: [#box[第21巻第7節]、#box[第41巻第9節]、#box[第31巻第1〜3・9節]、#box[第50巻第5節]、#box[第51巻第1節]、#box[第38巻第5節]、#box[第13巻第2節]、#box[第16巻第3節]])[
  - ゲージ変換（#box[第21巻第7節]）：$bold(A)' = bold(A) + nabla chi$、$phi' = phi - partial chi slash partial t$としても、電場と磁場は変わりません。この巻では、ゲージ変換の関数を$Lambda$、$phi$を$A^0$と書きます（#box[第50巻]と同じです）。
  - 最小結合（#box[第41巻第9節]）：電磁場の中の荷電粒子のハミルトニアンは、$hat(bold(p))$を$hat(bold(p)) - q bold(A)$にかえ、$q phi$を足したものです。ポテンシャルをゲージ変換するとき、$psi' = ee^(ii q chi slash ℏ) psi$とすれば、方程式は同じ形のままです。
  - 4#sym.wj;元勾配と4#sym.wj;元ポテンシャル（#box[第31巻第1・2節]）：自然単位系で、計量$eta = op("diag")(-1, 1, 1, 1)$を使うと
    $ partial_mu = (partial_t, nabla), quad A^mu = (A^0, bold(A)), quad A_mu = (-A^0, bold(A)) $
    です（$A^0$はスカラーポテンシャル）。
  - 電磁場テンソルとラグランジアン密度（#box[第31巻第3・9節]）：$F_(mu nu) = partial_mu A_nu - partial_nu A_mu$の成分が電場と磁場です。$epsilon_0 = mu_0 = 1$では、電磁場のラグランジアン密度は$cal(L) = -(1 slash 4) F_(mu nu) F^(mu nu) + J^mu A_mu$です（$J^mu = (rho, bold(J))$は4#sym.wj;元電流、#box[第31巻第1節]）。
  - 電磁場との結合（#box[第50巻第5節]）：電磁場の中のディラック方程式は
    $ ii partial_t psi = (bold(alpha) dot bold(pi) + beta m + q A^0) psi, quad bold(pi) = -ii nabla - q bold(A) $
    で、ここから電子のg因子が2であることが出ました。
  - 複素スカラー場$phi$（#box[第51巻第1節]）：ラグランジアン密度は$-partial_mu phi^* partial^mu phi - m^2 phi^* phi$です。これは位相の変換$phi -> ee^(ii alpha) phi$で変わらないので、ネーターの定理（#box[第13巻第2節]）から、保存する電流$j^mu$があります。
  - 確率流（#box[第38巻第5節]）：確率密度と確率流
    $ rho = abs(psi)^2, quad bold(j) = 1 / m op("Im")(psi^* nabla psi) $
    は、連続の式$partial_t rho + nabla dot bold(j) = 0$を満たします。
  - ストークスの定理（#box[第16巻第3節]）：$integral.cont bold(A) dot dif bold(l) = integral (nabla times bold(A)) dot hat(bold(n)) dif S$です。
]

#part[位相の変換]

#step(1, [位相を全体で同じだけ変える])[
  波動関数の位相を、どこでも同じ角度$alpha$だけ変える変換$psi -> ee^(ii alpha) psi$（$alpha$は定数）を考えます（図5.1の上）。

  $ee^(ii alpha)$は微分の外に出せるので、シュレディンガー方程式もディラック方程式も、両辺が$ee^(ii alpha)$~倍されるだけで、同じ形のままです。

  確率$abs(psi)^2$も、確率流$bold(j)$も変わりません。

  この連続的な変換の対称性に、ネーターの定理で対応する保存量は、確率（荷電粒子なら電荷）です（思い出そうの複素スカラー場の電流と同じです）。

  確率の保存は、連続の式$partial_t rho + nabla dot bold(j) = 0$が表しています。
]

#step(2, [位相を場所ごとに変えると])[
  次に、角度を場所と時刻ごとに変える変換$psi -> ee^(ii alpha(x)) psi$を考えます（図5.1の下。$x$は4~つの座標をまとめたものです）。微分には、積の微分で余分な項が出ます。
  $ partial_mu (ee^(ii alpha) psi) = ee^(ii alpha) (partial_mu psi + ii (partial_mu alpha) psi) $
  たとえば、自由な粒子の平面波$ee^(ii p x)$に$alpha = k x$の変換をすると$ee^(ii (p + k) x)$になり、運動量が変わってしまいます。このままでは、方程式は同じ形を保てません。
]

#zu("5.1", fig51, [波動関数の位相を矢印の向きで表したもの（点線がもとの向き）。上は全体を同じ角度だけ回す大域的な変換、下は場所ごとにちがう角度だけ回す局所的な変換。])

#step(3, [補う場と共変微分])[
  余分な項を打ち消すために、新しい場$A_mu (x)$を用意し、変換のときに
  $ A_mu -> A_mu + 1 / q partial_mu alpha $
  と変わるとします（$q$は粒子ごとの定数）。そして、微分$partial_mu$のかわりに
  $ D_mu = partial_mu - ii q A_mu $
  を、共変微分（covariant derivative）と名づけて使います。変換のあとの$D_mu psi$は
  $ (partial_mu - ii q A_mu - ii partial_mu alpha)(ee^(ii alpha) psi) = ee^(ii alpha) (partial_mu psi + ii (partial_mu alpha) psi - ii q A_mu psi - ii (partial_mu alpha) psi) = ee^(ii alpha) D_mu psi $
  となり、余分な項がちょうど打ち消し合います。$D_mu psi$は$psi$と同じように、位相の因子がかかるだけで変わります。

  $alpha = q Lambda$とおくと、ゲージ場の変換は、成分で書いて（$A_0 = -A^0$）
  $ A_mu -> A_mu + partial_mu Lambda, quad bold(A) -> bold(A) + nabla Lambda, quad A^0 -> A^0 - partial_t Lambda $
  です。これは、#box[第21巻第7節]のゲージ変換そのものです。シュレディンガー方程式の$partial_mu$を$D_mu$にかえると、$ii D_0 = ii partial_t - q A^0$、#h(1.2pt)$-ii D_j = -ii partial_j - q A_j$なので
  $ ii D_0 psi = -1 / (2 m) D_j D_j psi quad <=> quad ii partial_t psi = [(-ii nabla - q bold(A))^2 / (2 m) + q A^0] psi $
  で、#box[第41巻第9節]の最小結合の式になります。位相を場所ごとに変えても法則が変わらないことを求めると、ゲージ場$A_mu$が必要になり、その電荷との結合のしかたも決まりました。
]

#definition(title: [定義　局所ゲージ不変性])[
  場所と時刻の関数$Lambda(x)$を使って、場とゲージ場を同時に
  $ psi -> ee^(ii q Lambda(x)) psi, quad A_mu -> A_mu + partial_mu Lambda $
  と変えても、方程式（ラグランジアン密度）が変わらないことを、#strong[局所ゲージ不変性]（local gauge invariance）と呼びます。
]

#definition(title: [定義　ゲージ原理])[
  局所ゲージ不変性を求めることで、力を伝える場（ゲージ場）が存在しなければならないことと、その場と粒子の結合のしかた（微分$partial_mu$を共変微分$D_mu$にかえる）が決まるという考えを、#strong[ゲージ原理]（gauge principle）と呼びます。
]

#example("read-5",split:false,title: [ディラック方程式とg因子])[
  自由な粒子のディラック方程式$ii partial_t psi = (bold(alpha) dot (-ii nabla) + beta m) psi$に、ゲージ原理をあてはめます（$bold(alpha)$、$beta$は#box[第50巻]の行列で、位相の$alpha$とは別）。

  $partial_mu$を$D_mu$にかえると
  $ ii (partial_t + ii q A^0) psi = (bold(alpha) dot (-ii nabla - q bold(A)) + beta m) psi $
  で、整理すると
  $ ii partial_t psi = (bold(alpha) dot bold(pi) + beta m + q A^0) psi, quad bold(pi) = -ii nabla - q bold(A) $
  です。これは、#box[第50巻第5節]で電磁場を入れた式と同じで、そこから電子のg因子が2であることが導かれました。

  いちばん簡単なこの結合で、電子の磁気モーメントの大きさまで決まります（実際の値2.0023との差は、場の量子論の補正です）。
]

#part[ゲージ場の性質]

#step(4, [ゲージ不変な場の強さ])[
  ゲージ場$A_mu$そのものは、ゲージ変換で変わります。変わらない組み合わせとして
  $ F_(mu nu) = partial_mu A_nu - partial_nu A_mu -> F_(mu nu) + partial_mu partial_nu Lambda - partial_nu partial_mu Lambda = F_(mu nu) $
  があります。これが#box[第31巻第3節]の電磁場テンソルで、成分は電場と磁場です。

  $F_(mu nu)$は、共変微分の順番を入れかえた差（交換子）からも出てきます。
  $ D_mu D_nu psi = partial_mu partial_nu psi - ii q (partial_mu A_nu) psi - ii q A_nu partial_mu psi - ii q A_mu partial_nu psi - q^2 A_mu A_nu psi $
  で、$mu$と$nu$を入れかえて引くと、#h(1.2pt)$partial_mu partial_nu psi$、$A partial psi$の2~つの項、$A_mu A_nu$の項は打ち消し
  $ [D_mu, D_nu] psi = -ii q (partial_mu A_nu - partial_nu A_mu) psi = -ii q F_(mu nu) psi $
  です。場の強さは、共変微分がどれだけ交換しないかを表しています。この形は、#box[第6節]でそのまま使います。
]

#step(5, [ゲージ場のラグランジアンと、光子の質量])[
  ゲージ場自身のふるまいを決めるラグランジアン密度も、ゲージ不変でなければなりません。$F_(mu nu)$から作るいちばん簡単なものが
  $ cal(L) = -1 / 4 F_(mu nu) F^(mu nu) $
  で、#box[第31巻第9節]の電磁場のラグランジアン密度です。ここに、質量$m_gamma$の粒子を表す項$-(1 slash 2) m_gamma^2 A_mu A^mu$を加えると、ゲージ変換で
  $ A_mu A^mu -> A_mu A^mu + 2 A^mu partial_mu Lambda + partial_mu Lambda partial^mu Lambda $
  と変わってしまいます。局所ゲージ不変性を守るには、この項を入れられません。ゲージ場の粒子（光子）は質量0で、電磁気の力はどこまでも届きます（#box[第1節]）。

  実験でも、光子の質量は$10^(-18)$~eVより小さいことがわかっています。

  粒子との結合の項$J^mu A_mu$は、ゲージ変換で$J^mu partial_mu Lambda = partial_mu (J^mu Lambda) - Lambda partial_mu J^mu$だけ変わります。第1#sym.wj;項は全体の発散で、作用は境界の項しか変わりません（#box[第31巻第9節]）。

  第2#sym.wj;項が消えるには$partial_mu J^mu = 0$、つまり電荷が保存しなければなりません。局所ゲージ不変性と電荷の保存は、表と裏の関係にあります。
]

#zu("5.2", fig52, [ゲージ原理の流れ。位相を場所ごとに変えても法則が変わらないことを求めると、ゲージ場とその結合（共変微分）が決まり、ゲージ場は質量0になる。])

#readeq[
  - #strong[ゲージ場は「つなぎ」]：離れた2#sym.wj;点の位相をくらべるには、そのあいだの$A_mu$の積分で、位相の基準をつないでおく必要があります。ゲージ場は、場所ごとに勝手に選んだ位相の基準を、つなぐ役目をしています。
  - #strong[電荷の値は決まらない]：この節の議論では、$q$は粒子ごとに自由に選べます。電子と陽子の電荷の大きさがぴったり等しい理由は、ゲージ原理だけからは出てきません。
  - #strong[いちばん簡単な結合]：ゲージ不変な項はほかにも作れます（磁気モーメントを変える項など）。ゲージ原理が選ぶのは、その中でいちばん簡単な結合です。
]

#stuck[
  #qa(
    [#box[第21巻]では、ゲージ変換は計算を楽にする道具でした。なぜ、それが「原理」になるのですか。],
    [古典電磁気学では、同じ電磁場を表すポテンシャルを選ぶ自由がありました。量子力学では、波動関数の位相を場所ごとに変えるときに、ポテンシャルも同時に変えます（#box[第41巻第9節]）。逆に、位相を自由に選べるという条件から、どんな場が必要で、その場が粒子とどう結合するかを導けます。こうして理論の形を決めるので、原理と呼びます。],
  )
  #qa(
    [位相はもともと観測できないのに、それを場所ごとに変えることに意味があるのですか。],
    [位相そのものは観測できませんが、2~つの経路を通った波の位相の差は、干渉として観測できます。その差には、経路にそった$A_mu$の積分が入ります（確認問題5.3、深追い注意）。],
  )
]

#misread[
  「ゲージ場$A_mu$そのものが、測れる量」は誤りです。$A_mu$はゲージ変換で変わるので、ある1#sym.wj;点での値には意味がありません。

  測れるのは、$F_(mu nu)$（電場と磁場）や、閉じた経路にそった$A_mu$の積分（その中を通る磁束）のような、ゲージ変換で変わらない量だけです。
]

#summary[局所ゲージ不変性を求めると、共変微分$D_mu = partial_mu - ii q A_mu$が必要になります。\ このゲージ場が電磁場で、質量の項は許されず、光子は質量0です。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  位相の変換と確率流を調べます（$bold(j) = (1 slash m) op("Im")(psi^* nabla psi)$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$psi -> ee^(ii alpha(x)) psi$で、確率流が$bold(j) -> bold(j) + (nabla alpha slash m) abs(psi)^2$と変わることを示しなさい。また、$alpha$が定数のときに$rho$と$bold(j)$が変わらないことと、確率の保存の関係を説明しなさい。],
    [(2)　ゲージ場があるときの確率流$bold(j) = (1 slash m) op("Im")(psi^* nabla psi) - (q bold(A) slash m) abs(psi)^2$は、$alpha = q Lambda$、$bold(A) -> bold(A) + nabla Lambda$の変換で変わらないことを示しなさい。],
    [(3)　$psi -> ee^(ii q Lambda) psi$のとき、$D_mu psi = (partial_mu - ii q A_mu) psi$も$ee^(ii q Lambda)$~倍されるだけで変わるには、$A_mu$がどう変わればよいかを導きなさい。また、そのとき$D_mu D_nu psi$も$ee^(ii q Lambda)$~倍されるだけであることを示しなさい。],
  )
]

#exercise("s5.2", [5.2])[
  ゲージ場の性質を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$D_mu D_nu psi$を展開して$[D_mu, D_nu] psi = -ii q F_(mu nu) psi$を示しなさい。また、$A_mu$が一様な定数なら$F_(mu nu) = 0$で、ゲージ変換で$A_mu$を0にできることを示しなさい。],
    [(2)　質量の項$A_mu A^mu$が、$Lambda = lambda t$（$lambda$は定数）のゲージ変換でどう変わるかを、$A^0$と$bold(A)$で書きなさい。],
    [(3)　$cal(L) = -(1 slash 4) F_(mu nu) F^(mu nu)$を、電場と磁場で書くと$(bold(E)^2 - bold(B)^2) slash 2$になることを、$F_(0 j)$と$F_(i j)$の成分から確かめなさい（$bold(E) = -nabla A^0 - partial_t bold(A)$、$bold(B) = nabla times bold(A)$）。],
  )
]

#exercise("s5.3", [5.3])[
  ゲージの選び方と位相の差を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　一様な磁場$B$（$z$の向き）を表す$bold(A) = (B slash 2)(-y, x, 0)$と$bold(A)' = (-B y, 0, 0)$が、どちらも$nabla times bold(A) = B bold(e)_z$を満たし、$Lambda = -B x y slash 2$のゲージ変換で移り合うことを示しなさい（$bold(e)_z$は$z$の向きの単位ベクトル）。],
    [(2)　電荷$q$の粒子が、2~つの経路を通って同じ点に着くとき、位相の差に$q integral.cont bold(A) dot dif bold(l)$が加わります。これが、2~つの経路で囲む面を通る磁束$Phi$を使って$q Phi$になることを示し、ゲージ変換で変わらないことを確かめなさい。],
    [(3)　複素スカラー場のラグランジアン密度$-(D_mu phi)^* (D^mu phi) - m^2 phi^* phi$が、局所ゲージ変換で変わらないことを示しなさい。],
  )
]

#deepdive[
  磁場がまったくない場所を通る電子でも、2~つの経路で囲む面の中に磁束があれば、干渉の縞がずれます（アハラノフ-ボーム効果、1959~年に予言、外村彰らが1986~年に、磁場が外にもれない状態で確かめました）。

  また、一般相対論も、場所ごとに座標を変えても法則が変わらないことを求める理論で、重力場は、場所ごとの基準をつなぐ「ゲージ場」に似た役目をしています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([大域的な位相の変換と確率（電荷）の保存の関係を説明できる], [ステップ1・2、図5.1、確認問題5.1(1)]),
  ([局所ゲージ不変性から、共変微分とゲージ変換を導ける], [ステップ3、定義（局所ゲージ不変性・ゲージ原理）、#study-ref("read-5")[解説例「ディラック方程式とg因子」]、図5.2、確認問題5.1(2)(3)・5.3]),
  ([場の強さが共変微分の交換子になることと、光子の質量が0であることを説明できる], [ステップ4・5、よくある誤解、確認問題5.2]),
)

#nextsec([第6節　非可換ゲージ理論])[
  位相の変換を、粒子の種類を混ぜる行列の変換に広げ、力を伝える粒子どうしにも力がはたらく、ヤン-ミルズの理論を学びます。
]
]
