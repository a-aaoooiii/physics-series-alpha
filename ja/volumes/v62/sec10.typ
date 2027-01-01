#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"
#import "qcirc.typ": *

// ── 図 ──────────────────────────────────────────────
// 図10.1：(a) 1個ごとに角 ε = 0.2 の弱いもつれを N 個重ねたときの非対角成分の倍率。cos^N ε（点）と e^{−Nε²/2}（線）はほぼ重なる。
// (b) ブロッホ球の中の変化。位相が乱れるだけなら、z 成分を保ったまま z 軸へ縮む（青の破線：|+i⟩ から中心へ、
// (0, sin60°, cos60°) から (0, 0, 0.5) へ）。エネルギーを失う変化では、|+⟩ は (e^{−s/2}, 0, 1 − e^{−s})（s = t/T_1）をたどって北極 |0⟩ へ（赤）。
#let fig101 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  group({
    let sx = 0.026
    let sy = 1.8
    xy-axes(x0: 0, x1: 150, y0: 0, y1: 1, sx: sx, sy: sy, xt: (0, 50, 100, 150), yt: (0.5, 1), xl: [$N$], yl: [倍率])
    fplot(N => calc.exp(-0.02 * N), 0, 150, sx: sx, sy: sy, n: 120, stroke: 0.9pt + c.blue)
    for k in range(0, 16) {
      let N = k * 10
      circle((N * sx, calc.pow(calc.cos(0.2), N) * sy), radius: 0.045, fill: c.red, stroke: none)
    }
    content((1.55, 1.45), anchor: "west", lab(size: 7.5pt, fill: c.red)[$cos^N epsilon$（点）])
    content((1.55, 1.0), anchor: "west", lab(size: 7.5pt, fill: c.blue)[$ee^(-N epsilon^2 slash 2)$（線）])
    content((2.0, -0.75), lab(size: 8.5pt)[(a)])
  })
  group({
    translate((7.3, 0.85))
    let R = 1.4
    bsphere(R: R)
    let dash = (paint: c.blue, thickness: 1pt, dash: "dashed")
    line(bP((0, 1, 0), R: R), bP((0, 0.08, 0), R: R), stroke: dash, mark: (end: ">", fill: c.blue, scale: 0.4))
    line(bP((0, 0.866, 0.5), R: R), bP((0, 0.08, 0.5), R: R), stroke: dash, mark: (end: ">", fill: c.blue, scale: 0.4))
    bdot((0, 1, 0), R: R, col: c.blue)
    bdot((0, 0.866, 0.5), R: R, col: c.blue)
    bdot((0, 0, 0.5), R: R, col: c.ink, r: 0.035)
    bdot((1, 0, 0), R: R, col: c.red)
    let pts = range(0, 41).map(i => {
      let s = 5.0 * i / 40
      bP((calc.exp(-s / 2), 0, 1 - calc.exp(-s)), R: R)
    })
    line(..pts, stroke: 1.1pt + c.red, mark: (end: ">", fill: c.red, scale: 0.45))
    content(bP((1, 0, 0), R: R), anchor: "north-west", padding: 0.1, lab(size: 7.5pt, fill: c.red)[$ket(+)$])
    content(bP((0, 1, 0), R: R), anchor: "south-east", padding: 0.2, lab(size: 7.5pt, fill: c.blue)[$ket(+ii)$])
    content(bP((0, 0, 1), R: R), anchor: "south-east", padding: 0.1, lab(size: 7.5pt)[$ket(0)$])
    content((0, -1.6), lab(size: 8.5pt)[(b)])
  })
})

#opener(no: 10, title: [デコヒーレンス], subtitle: [環境とのもつれが、重ね合わせの位相を消していく])

#goals(time: [80〜100分],
  [量子ビットが環境ともつれると、縮約密度行列の非対角成分が環境の状態の内積の分だけ小さくなることを導き、#strong[デコヒーレンス]を説明できる],
  [個々の相互作用は弱くても、たくさん重なると非対角成分が指数関数的に減ることを示し、時間$T_2$の意味を説明できる],
  [位相がでたらめにずれる場合と、エネルギーを失う場合を式で表し、$T_2 <= 2 T_1$を導ける],
)

#prereq[#box[第42巻第4節]（テンソル積）、#box[第62巻第2節]〜#box[第5節]（位相のゲート、CNOTゲート、密度行列、縮約密度行列）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

量子アルゴリズムは、確率振幅の位相を干渉させて答えを出しました。ところが、本物の量子ビットは、まわりの原子や電磁場、結晶の振動などと、わずかでも相互作用しています。

誰も測っていないのに、その相互作用だけで、重ね合わせが混合状態のようにふるまうようになります。

これがデコヒーレンスで、量子計算を難しくしているいちばんの原因です。この節では、そのしくみを縮約密度行列で表し、どれくらいの時間で進むかを見積もります。

#recall(src: [#box[第42巻第4節]、#box[第62巻第2節]〜#box[第5節]])[
  - 密度行列（#box[第4節]）：$alpha ket(0) + beta ket(1)$の密度行列は、対角に$|alpha|^2$、#h(1.2pt)$|beta|^2$、非対角に$rho_(0 1) = alpha beta^*$、$rho_(1 0) = alpha^* beta$が並びます。$rho = (I + bold(r) dot bold(sigma)) slash 2$と書くと$r_x - ii r_y = 2 rho_(0 1)$、$op("tr") rho^2 = (1 + |bold(r)|^2) slash 2$です。
  - 縮約密度行列（#box[第5節]）とテンソル積（#box[第42巻第4節]）：全体の状態$sum c_(i j) ket(i j)$の係数を、行がA、列がBの行列$C$に並べると、$rho_"A" = C C^dagger$です。積の状態どうしの内積は$braket(a times.o b, c times.o d) = braket(a, c) braket(b, d)$です。
  - CNOT（#box[第3節]）と位相のゲート（#box[第2節]）：CNOTは$ket(a) ket(b) -> ket(a) ket(a plus.o b)$で、対角に$1$と$ee^(ii delta)$が並ぶゲートは、$ket(1)$の成分だけに$ee^(ii delta)$をかけます。
]

#part[環境とのもつれ]

#step(1, [環境が、0か1かを覚える])[
  量子ビットAの状態を$alpha ket(0) + beta ket(1)$とし、まわりの環境として、もう1~つの量子ビットBを考えます。

  Bははじめ$ket(0)$で、AとBが相互作用して、CNOT（Aが制御、Bが標的）と同じ変化が起きたとします。全体の状態は
  $ (alpha ket(0) + beta ket(1)) ket(0) -> alpha ket(00) + beta ket(11) $
  です。係数の行列は対角に$alpha$、$beta$が並ぶ$C$なので、Aの縮約密度行列は
  $ rho_"A" = C C^dagger = mat(|alpha|^2, 0; 0, |beta|^2) $
  です。非対角成分が消え、0と1を確率$|alpha|^2$、#h(1.2pt)$|beta|^2$で混ぜた混合状態と同じになりました。誰も測っていませんが、BがAの0・1を「覚えた」ので、#box[第4節]の、結果を記録しない0・1の測定と同じになっています。
]

#step(2, [ふつうの環境])[
  環境は、ふつうは量子ビットよりずっと大きな系です。Aが$ket(0)$なら環境が$ket(E_0)$に、$ket(1)$なら$ket(E_1)$になる相互作用を考えます（どちらも大きさ1）。全体の状態は
  $ alpha ket(0) ket(E_0) + beta ket(1) ket(E_1) $
  です。環境の正規直交な基底$ket(e_j)$を使って
  $ ket(E_0) = sum_j c_j ket(e_j), quad ket(E_1) = sum_j d_j ket(e_j) $
  と書くと、係数の行列$C$の1#sym.wj;行目は$alpha c_j$、2#sym.wj;行目は$beta d_j$です。$rho_"A" = C C^dagger$の成分は
  $ (rho_"A")_(0 0) = |alpha|^2 sum_j |c_j|^2 = |alpha|^2, quad (rho_"A")_(0 1) = alpha beta^* sum_j c_j d_j^* = alpha beta^* braket(E_1, E_0) $
  などです。
]

#theorem(title: [定理　環境ともつれた量子ビット])[
  量子ビットの$ket(0)$、$ket(1)$に応じて、環境が$ket(E_0)$、$ket(E_1)$になると、量子ビットの縮約密度行列は次のようになります。
  $ rho_"A" = mat(|alpha|^2, alpha beta^* braket(E_1, E_0); alpha^* beta braket(E_0, E_1), |beta|^2) $
]

#definition(title: [定義　デコヒーレンス])[
  量子ビットが環境ともつれることで、縮約密度行列の非対角成分が小さくなり、重ね合わせが混合状態に近づくことを、#strong[デコヒーレンス]（decoherence）と呼びます。
]

#readeq[
  - #strong[変わるもの、変わらないもの]：0・1の確率（対角成分）は変わらず、重ね合わせの位相の情報（非対角成分）だけが$braket(E_1, E_0)$~倍になります。ブロッホ球では、$r_z$を保ったまま、$z$#sym.wj;軸からの距離が$abs(braket(E_1, E_0))$~倍に縮みます（図10.1 (b)の青。$braket(E_1, E_0)$が複素数なら、$z$#sym.wj;軸のまわりにも回ります）。
  - #strong[両はし]：環境の2~つの状態が同じなら、環境は何も覚えておらず、何も変わりません。2~つが直交するなら、環境の状態を見れば0か1かが確実にわかり、0・1の混合状態になります（ステップ1）。
]

#part[たくさんの弱い相互作用]

#step(3, [1~個の粒子との、弱いもつれ])[
  相互作用が弱く、環境の1~個の粒子が、Aが$ket(1)$のときだけ、$ket(0)$から$ket(1)$の側へ小さな角$epsilon$だけ回されるとします（ブロッホ球の上では、角$2 epsilon$の回転です）。

  $ket(E_0) = ket(0)$、$ket(E_1) = cos epsilon ket(0) + sin epsilon ket(1)$で、$braket(E_1, E_0) = cos epsilon approx 1 - epsilon^2 slash 2$です。1~個だけなら、非対角成分はほとんど変わりません。
]

#step(4, [たくさん重なると、指数関数的に減る])[
  環境には粒子がたくさんあり、それぞれが同じようにAと弱く相互作用するとします。$N$~個と相互作用したあとの環境の状態は1~個ずつの状態の積なので、内積も、1~個ずつの内積の積です。

  $ln cos epsilon approx ln (1 - epsilon^2 slash 2) approx -epsilon^2 slash 2$を使うと
  $ braket(E_1, E_0) = cos^N epsilon approx ee^(-N epsilon^2 slash 2) $
  です（図10.1 (a)）。1~個1~個の影響は小さくても、$N epsilon^2 slash 2$が1をこえるころには、非対角成分は大きく減ります。

  単位時間に$Gamma$~個の粒子と相互作用するなら$N = Gamma t$で、非対角成分は
  $ |rho_(0 1)(t)| = |rho_(0 1)(0)| ee^(-t slash T_2), quad 1 / T_2 = (Gamma epsilon^2) / 2 $
  と、時間とともに指数関数的に減ります。$T_2$を、位相緩和時間（dephasing time）と呼びます。時刻$t=T_2$には、非対角成分の絶対値は初めの$1 slash ee$~倍になります。粒子が来る頻度を変えずに角$epsilon$を半分にすると、減衰率は4分の1になり、$T_2$は4倍に延びます。
]

#zu("10.1", fig101, [(a) 1~個ごとに角$epsilon = 0.2$の弱いもつれを$N$~個重ねたときの、非対角成分の倍率。$cos^N epsilon$（赤の点）と$ee^(-N epsilon^2 slash 2)$（青の線）は、ほぼ重なる。(b)ブロッホ球の中の変化。位相が乱れるだけなら、$r_z$を保って$z$#sym.wj;軸へ縮む（青の破線。$ket(+ii)$と、$r_z = 0.5$の状態）。エネルギーを失う変化では、$ket(+)$は北極の$ket(0)$へ向かう（赤）。])

#example("read-10",split:false,title: [待つと、干渉が見えにくくなる])[
  $T_2 = 100 thin "μs"$の量子ビットを$ket(+)$にし、$50 thin "μs"$待ってから$H$をかけて0・1で測ります（$x$の向きの測定）。

  非対角成分は$gamma = ee^(-50 slash 100) approx 0.61$~倍なので、$rho_"A"$は対角が$1 slash 2$、非対角が$gamma slash 2$です。0が出る確率は
  $ mel(+, rho_"A", +) = 1 / 2 (1 / 2 + gamma / 2 + gamma / 2 + 1 / 2) = (1 + gamma) / 2 approx 0.80 $
  です。すぐに測れば確率1で0が出ますが、待つほど$1 slash 2$に近づきます。干渉で答えを出す量子アルゴリズムは、$T_2$よりずっと短い時間で終える必要があります。
]

#part[でたらめな位相と、エネルギーを失う変化]

#step(5, [でたらめな位相でも、同じ減り方])[
  環境をもつれの相手と考えなくても、同じ減り方が出ます。まわりの磁場のゆらぎなどで、$ket(1)$の成分に、そのたびにちがう位相$phi$がついたとします（対角に$1$と$ee^(ii phi)$が並ぶゲート）。

  何度もくり返した実験の集まりでは、非対角成分は$alpha beta^* ee^(-ii phi)$を平均したものになります。1~回の小さなずれが$+delta$か$-delta$を確率$1 slash 2$ずつでとるなら、平均は$(ee^(-ii delta) + ee^(ii delta)) slash 2 = cos delta$です。

  ずれが$N$~回、独立に重なると、積の平均は平均の積なので、$cos^N delta approx ee^(-N delta^2 slash 2)$と、ステップ4と同じ形になります。

  独立な$plus.minus delta$の和では、かけあわせた項の平均が0になるので、$phi^2$の平均$chevron.l phi^2 chevron.r$は$N delta^2$で、倍率は$ee^(-chevron.l phi^2 chevron.r slash 2)$とも書けます。
]

#step(6, [エネルギーを失う変化])[
  $ket(1)$のエネルギーが$ket(0)$より高いと、量子ビットは環境にエネルギーを渡して、$ket(1)$から$ket(0)$に移ることがあります。環境B（はじめ$ket(0)$）とのあいだで
  $ ket(0) ket(0) -> ket(0) ket(0), quad ket(1) ket(0) -> sqrt(1 - p) ket(1) ket(0) + sqrt(p) ket(0) ket(1) $
  と変わるとします（$p$は移る確率）。$alpha ket(0) + beta ket(1)$では、全体は
  $ alpha ket(00) + beta sqrt(p) ket(01) + beta sqrt(1 - p) ket(10) $
  なので、$C$の1#sym.wj;行目は$(alpha, beta sqrt(p))$、2#sym.wj;行目は$(beta sqrt(1 - p), 0)$で
  $ rho_"A" = C C^dagger = mat(|alpha|^2 + p |beta|^2, alpha beta^* sqrt(1 - p); alpha^* beta sqrt(1 - p), (1 - p) |beta|^2) $
  です。$ket(1)$の確率が$1 - p$~倍に減り、非対角成分は$sqrt(1 - p)$~倍になります。時間$t$の間に移る確率を$p = 1 - ee^(-t slash T_1)$と書き、$T_1$をエネルギー緩和時間（energy relaxation time）と呼びます。

  このとき、非対角成分は$ee^(-t slash (2 T_1))$で減ります（図10.1 (b)）。ほかに位相を乱す原因があれば、さらに速く減るので、$T_2 <= 2 T_1$です。
]

#stuck[
  #qa(
    [でたらめな位相と、環境とのもつれは、同じものなのですか。],
    [集まりの密度行列は同じで、量子ビットを測っても区別できません（#box[第4節]）。ちがいは、戻し方です。でたらめな位相は、1~個ごとのずれ$phi$がわかれば、逆の位相をかけて戻せます。ずれの進み方が一定なら、わからなくても、途中で$X$をかけて0と1を入れかえると、後半のずれが前半のずれを打ち消します（スピンエコー）。環境とのもつれは、やりとりが終わったあとでは、量子ビットだけにどんなゲートをかけても戻せません。],
  )
]

#misread[
  「デコヒーレンスで、重ね合わせは0か1のどちらか一方に本当に決まる」は誤りです。量子ビットと環境を合わせた全体は、$alpha ket(0) ket(E_0) + beta ket(1) ket(E_1)$のままの重ね合わせです。

  量子ビットだけを見ると、混合状態と同じようにふるまうだけで、どちらの結果になるかは、デコヒーレンスだけでは決まりません。
]

#summary[環境とのもつれで、縮約密度行列の非対角成分が$braket(E_1, E_0)$~倍になります。\ 弱い相互作用も重なれば$ee^(-t slash T_2)$で減り、エネルギーを失う変化では$T_2 <= 2 T_1$です。]

#part[確認問題]

#exercise("s10.1", [10.1])[
  環境が1~個の量子ビットBの場合を調べます。Aの状態は$alpha ket(0) + beta ket(1)$で、CNOT（Aが制御）がはたらくとします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　Bがはじめ$ket(+)$のとき、Aの縮約密度行列を求め、デコヒーレンスが起きないことを示しなさい。その理由を、Bが何を覚えたかで説明しなさい。],
    [(2)　Bがはじめ$cos chi ket(0) + sin chi ket(1)$のとき、$braket(E_1, E_0)$を$chi$で表しなさい。],
    [(3)　$alpha = beta = 1 slash sqrt(2)$で、非対角成分が$gamma$~倍（$gamma$は0以上1以下の実数）になったとき、$op("tr") rho_"A"^2$とブロッホベクトルの長さを$gamma$で表しなさい。],
  )
]

#exercise("s10.2", [10.2])[
  弱い相互作用が重なる場合を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$epsilon = 0.01$のとき、非対角成分がはじめの$1 slash ee$になるのは、何個の粒子と相互作用したあとですか。],
    [(2)　$ln cos epsilon = -epsilon^2 slash 2 - epsilon^4 slash 12 - dots.c$を使って、$epsilon = 0.1$、$N = 100$のときの$cos^N epsilon$と$ee^(-N epsilon^2 slash 2)$の比を見積もりなさい。],
    [(3)　でたらめな位相のずれが、1~回ごとに$+delta$、$0$、#h(1.2pt)$-delta$を確率$1 slash 4$、$1 slash 2$、$1 slash 4$でとるとき、$N$~回のあとの倍率がほぼ$ee^(-N delta^2 slash 4)$になることを示し、$ee^(-chevron.l phi^2 chevron.r slash 2)$と一致することを確かめなさい。],
  )
]

#exercise("s10.3", [10.3])[
  エネルギーを失う変化（$p = 1 - ee^(-t slash T_1)$）を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　はじめ$ket(1)$の量子ビットが、時間$t$のあと$ket(1)$に見つかる確率を求めなさい。十分に時間がたつと、量子ビットはどんな状態になり、$op("tr") rho_"A"^2$はいくらになりますか。],
    [(2)　はじめ$ket(+)$の量子ビットの、ブロッホベクトルの$x$#sym.wj;成分と$z$#sym.wj;成分を時間$t$の関数で求め、$x$#sym.wj;成分の減り方から$T_2 <= 2 T_1$となる理由を説明しなさい。],
    [(3)　$T_1 = 100 thin "μs"$、1~回のゲートにかかる時間が$50 thin "ns"$のとき、この変化だけで非対角成分が$1 slash ee$になるまでに、ゲートを何回かけられますか。],
  )
]

#deepdive[
  デコヒーレンスが進んでいくようすは、1996~年にアロシュらが、空洞の中のマイクロ波の場の重ね合わせ（シュレディンガーの猫にたとえられる状態）で、時間を追って観測しました。

  アロシュは、1~つ1~つの量子系を測って操作する実験の方法を開いた業績で、2012~年のノーベル物理学賞をワインランドとともに受けています。

  量子ビットのデコヒーレンスの時間は年々のびていて、超伝導の量子ビットでは、2025~年に1ミリ秒をこえるものが報告されました。

  1~回のゲートは数十ナノ秒なので、デコヒーレンスまでに数万回のゲートをかけられる計算になります。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([環境ともつれると非対角成分が内積の分だけ小さくなることを導き、デコヒーレンスを説明できる], [ステップ1・2、定理、定義（デコヒーレンス）、式を読む、よくある誤解、確認問題10.1]),
  ([弱い相互作用が重なると指数関数的に減ることを示し、$T_2$の意味を説明できる], [ステップ3・4、図10.1 (a)、#study-ref("read-10")[解説例「待つと、干渉が見えにくくなる」]、確認問題10.2]),
  ([でたらめな位相とエネルギーを失う場合を式で表し、$T_2 <= 2 T_1$を導ける], [ステップ5・6、図10.1 (b)、手が止まりやすいところ、確認問題10.2(3)・10.3]),
)

#nextsec([第11節　量子誤り訂正])[
  デコヒーレンスは、完全には避けられません。次の節では、1~つの量子ビットの情報を何個かの量子ビットに広げておき、誤りの種類だけを測って、もとの状態に戻す方法を組み立てます。
]
]
