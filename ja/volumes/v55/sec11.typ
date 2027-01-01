#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図11.1：光子の数の平均 ⟨n⟩ = 4 のときの、光子の数の分布。コヒーレント状態（ポアソン分布、青）と熱の光（橙）。n = 0〜14。
#let fig111 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.5
  let sy = 14.0
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.3, 0), (15.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((-0.3, 0), (-0.3, 0.235 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((15.3 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$n$])
  content((-0.3, 0.235 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$P(n)$])
  for (v, l) in ((0.1, [0.1]), (0.2, [0.2])) {
    line((-0.35, v * sy), (-0.25, v * sy), stroke: st)
    content((-0.4, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, l))
  }
  let m = 4.0
  let fact(n) = { let f = 1.0; for i in range(1, n + 1) { f = f * i }; f }
  for n in range(0, 15) {
    let pc = calc.exp(-m) * calc.pow(m, n) / fact(n)
    let pt = calc.pow(m, n) / calc.pow(1 + m, n + 1)
    rect(((n - 0.36) * sx, 0), ((n - 0.02) * sx, pc * sy), fill: c.blue, stroke: none)
    rect(((n + 0.02) * sx, 0), ((n + 0.36) * sx, pt * sy), fill: c.orange, stroke: none)
    if calc.rem(n, 2) == 0 {
      content((n * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[#n])
    }
  }
  rect((9.0 * sx, 0.19 * sy), (9.5 * sx, 0.205 * sy), fill: c.blue, stroke: none)
  content((9.7 * sx, 0.1975 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[コヒーレント状態（ポアソン分布）])
  rect((9.0 * sx, 0.155 * sy), (9.5 * sx, 0.17 * sy), fill: c.orange, stroke: none)
  content((9.7 * sx, 0.1625 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[熱の光])
})

// 図11.2：光子が検出器に届く時刻の例（同じ平均の数）。上から、熱の光（かたまって来る）、コヒーレント状態（でたらめ）、1つずつ出る光（間があく）。乱数で作った例。
#let fig112 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.36
  let th = (2.82, 2.85, 3.17, 4.3, 4.37, 4.5, 4.97, 7.08, 12.59, 15.9, 16.56, 17.3, 17.7, 18.04, 18.44, 18.47, 18.68, 19.0, 19.49, 22.8, 22.9, 23.04, 23.12, 23.15, 23.21, 23.96, 24.27, 24.3, 24.81, 25.48, 26.56,)
  let coh = (0.92, 2.13, 2.86, 4.09, 6.61, 6.75, 9.03, 9.23, 10.36, 11.21, 11.35, 11.49, 13.72, 16.03, 17.09, 17.57, 18.7, 19.33, 19.53, 20.85, 21.88, 22.3, 22.66, 22.78, 22.86, 24.35, 26.65, 27.52, 27.67, 28.21, 29.16,)
  let ab = (0.81, 2.42, 3.54, 4.17, 4.77, 5.69, 6.4, 6.95, 8.15, 8.92, 9.41, 9.95, 12.02, 12.51, 13.5, 14.35, 15.37, 16.59, 17.72, 18.44, 19.59, 20.81, 21.6, 22.36, 22.77, 23.97, 24.99, 26.15, 27.71, 28.14,)
  for (k, ev, col, name) in ((0, th, c.orange, [熱の光]), (1, coh, c.blue, [コヒーレント状態]), (2, ab, c.green, [1つずつ出る光])) {
    let y = -k * 0.75
    line((0, y), (30 * sx, y), stroke: (paint: c.sub, thickness: 0.5pt))
    for t in ev {
      line((t * sx, y), (t * sx, y + 0.42), stroke: 1.0pt + col)
    }
    content((30 * sx + 0.15, y + 0.15), anchor: "west", lab(size: 8pt, fill: col, name))
  }
  line((0, -1.85), (30 * sx, -1.85), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((30 * sx + 0.15, -1.85), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻])
})

#opener(no: 11, title: [光の量子性], subtitle: [光子の数の分布で、レーザーの光と熱の光を見分ける])

#goals(time: [80〜100分],
  [共振器の光の1~つのモードが調和振動子であることを示し、その量子を光子として数えられる],
  [レーザーの光（コヒーレント状態）と熱の光で、光子の数の分布とゆらぎを求め、くらべられる],
  [#strong[光子統計]を2~つの光子が同時に来る割合$g^((2))$で表し、光の種類を見分けられる],
)

#prereq[#box[第39巻第5節]（量子調和振動子）、#box[第40巻第9・10節]（生成消滅演算子、コヒーレント状態）、#box[第45巻第2・8節]（占有数のゆらぎ、プランク分布）、#box[第23巻第1・4節]（電磁波）、#box[第34巻第5節]（ポアソン分布）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

この巻では、原子は量子力学で扱いましたが、光は古典的な電磁波として扱ってきました。それでも、吸収や誘導放出の速さは正しく求まりました。

けれども、光にも量子の性質があります。光のエネルギーは$ℏ omega$ずつの光子からなり、光子の数は、光の種類によって決まった分布でゆらぎます。

同じ明るさ・同じ色の光でも、レーザーの光と電球や太陽の光（熱の光）では、光子の来かたがまったくちがいます。

この節では、光の1~つのモードを調和振動子として量子化し、光子の数の分布を求めて、光の種類を見分ける方法を調べます。

#recall(src: [#box[第39巻第5節]、#box[第40巻第9・10節]、#box[第45巻第2・8節]、#box[第23巻第1・4節]、#box[第34巻第5節]])[
  - 生成消滅演算子（#box[第39巻第5節]、#box[第40巻第9節]）：質量$m$の調和振動子では$hat(a) = sqrt(m omega slash (2 ℏ)) (hat(x) + ii hat(p) slash (m omega))$、$[hat(a), hat(a)^dagger] = 1$、$hat(H) = ℏ omega (hat(N) + 1 slash 2)$（$hat(N) = hat(a)^dagger hat(a)$）で、固有状態$|n chevron.r$のエネルギーは$(n + 1 slash 2) ℏ omega$です。$hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r$です。
  - コヒーレント状態（#box[第40巻第10節]）：$hat(a) |alpha chevron.r = alpha |alpha chevron.r$を満たす状態で、$n$を見つける確率は、平均$abs(alpha)^2$のポアソン分布$P(n) = ee^(-abs(alpha)^2) abs(alpha)^(2 n) slash n!$でした（#box[第34巻第5節]：ポアソン分布では、分散も平均と同じ値）。
  - 占有数（#box[第45巻第2・8節]）：温度$T$の熱平衡の光の1~つの状態の光子の数の平均は$chevron.l n chevron.r = 1 slash (ee^x - 1)$（$x = ℏ omega slash (k_"B" T)$）で、そのゆらぎ（標準偏差。この節では$Delta n$と書きます）は$(Delta n)^2 = chevron.l n chevron.r (1 + chevron.l n chevron.r)$でした。
  - 電磁波（#box[第23巻第1・4節]）：真空では$partial bold(E) slash partial t = c^2 nabla times bold(B)$、#h(1.2pt)$partial bold(B) slash partial t = -nabla times bold(E)$で、エネルギー密度は$(epsilon_0 slash 2)(E^2 + c^2 B^2)$です。
]

#part[光の1~つのモードは振動子]

#step(1, [共振器の中の1~つのモード])[
  鏡のあいだ（長さ$L$、断面積$S$、体積$V = S L$）の、電場が$x$の向き、磁場が$y$の向きの定在波（鏡の位置$z = 0$、$L$で電場が0。#box[第8節]ステップ6）を考えます。
  $ E_x = E(t) sin k z, quad B_y = B(t) cos k z, quad k L = pi, 2 pi, 3 pi, dots $
  とおきます。思い出そうの1~つめの式の$x$#sym.wj;成分と、2~つめの式の$y$#sym.wj;成分は
  $ (partial E_x) / (partial t) = -c^2 (partial B_y) / (partial z), quad (partial B_y) / (partial t) = -(partial E_x) / (partial z) $
  なので
  $ dot(E) = c^2 k B = omega c B, quad dot(B) = -k E = -omega E / c quad (omega = c k) $
  です。2~つをまとめると$dot.double(E) = -omega^2 E$で、1~つのモードの電場は単振動します。エネルギーは、$sin^2$と$cos^2$の長さ$L$の平均がどちらも$1 slash 2$なので
  $ U = integral epsilon_0 / 2 (E_x^2 + c^2 B_y^2) dif V = (epsilon_0 V) / 4 (E^2 + c^2 B^2) $
  です。
]

#step(2, [振動子の座標と運動量])[
  $q = sqrt(epsilon_0 V slash 2) thin c B slash omega$、$p = -sqrt(epsilon_0 V slash 2) thin E$とおくと、ステップ1の式から$dot(q) = p$、$dot(p) = -omega^2 q$で、エネルギーは
  $ U = 1 / 2 (p^2 + omega^2 q^2) $
  です。質量1の調和振動子と同じ形です。量子力学では$[hat(q), hat(p)] = ii ℏ$として、思い出そうの$m = 1$の式$hat(a) = (omega hat(q) + ii hat(p)) slash sqrt(2 ℏ omega)$を使うと
  $ hat(H) = ℏ omega (hat(N) + 1 / 2) $
  です。#h(1.2pt)$|n chevron.r$は、エネルギー$ℏ omega$の光子が$n$~個ある状態で、$hat(N)$は光子の数を数える演算子です。
]

#readeq[
  - #strong[光子の数]：$hat(a)^dagger$はモードに光子を1~つ足し、$hat(a)$は1~つ取ります。光の吸収と放出は、原子の遷移と、光子の数の変化の組です。
  - #strong[光子がなくても]：$|0 chevron.r$でも、エネルギーは$ℏ omega slash 2$で、電場の2#sym.wj;乗の平均は0ではありません（確認問題11.1）。#box[第7節]で、放出の速さが$chevron.l n chevron.r + 1$に比例したときの「1」（自然放出）は、このゆらぎが誘う放出と考えられます。
  - #strong[ほかのモード]：共振器には、$k$と偏りのちがうモードがたくさんあり、それぞれが独立な振動子です。
]

#part[光子の数の分布]

#step(3, [レーザーの光：コヒーレント状態])[
  しきいより十分強く発振しているレーザーの1~つのモードは、コヒーレント状態$|alpha chevron.r$でよく表されます。

  電場の期待値は、古典的な波と同じように一定の振幅で振動し、光子の数はポアソン分布にしたがいます。

  平均を$chevron.l n chevron.r = abs(alpha)^2$とすると、ゆらぎは
  $ Delta n = sqrt(chevron.l n chevron.r), quad (Delta n) / (chevron.l n chevron.r) = 1 / sqrt(chevron.l n chevron.r) $
  で、光子が多いほど、割合としてのゆらぎは小さくなります。
]

#step(4, [熱の光：幾何分布])[
  温度$T$の熱平衡では、1~つのモードに光子が$n$~個ある確率は、ボルツマン因子（#box[第36巻第1節]）$ee^(-(n + 1 slash 2) x)$、つまり$ee^(-n x)$（$x = ℏ omega slash (k_"B" T)$）に比例します。

  規格化すると$P(n) = (1 - ee^(-x)) ee^(-n x)$で、$chevron.l n chevron.r = 1 slash (ee^x - 1)$から$ee^(-x) = chevron.l n chevron.r slash (1 + chevron.l n chevron.r)$なので
  $ P(n) = (chevron.l n chevron.r^n) / (1 + chevron.l n chevron.r)^(n + 1) $
  です。$n = 0$がいちばん起こりやすく、$n$がふえるほど一定の割合で減ります。ゆらぎは$(Delta n)^2 = chevron.l n chevron.r + chevron.l n chevron.r^2$で、ポアソン分布より大きくなります（図11.1）。

  このように一定の割合で減る分布を、幾何分布（geometric distribution）と呼びます。
]

#zu("11.1", fig111, [光子の数の平均$chevron.l n chevron.r = 4$のときの、光子の数の分布。コヒーレント状態（青）は平均のまわりに集まり、熱の光（橙）は$n = 0$がいちばん多く、すそが長い。])

#part[光子の来かたで光を見分ける]

#step(5, [2~つの光子が同時に来る割合])[
  光を半透明の鏡で2~つに分け、2~つの検出器で同時に（光の角振動数の幅の逆数より短い時間のうちに）光子を数えると、2~つの光子がそろって来る割合がわかります。

  光子が$n$~個あれば、2~つを順に選ぶ組は$n (n - 1)$~通りなので、この割合は$chevron.l n (n - 1) chevron.r$に比例します。2~つの光子が独立に来るとしたときの$chevron.l n chevron.r^2$で割った
  $ g^((2)) = (chevron.l hat(N) (hat(N) - 1) chevron.r) / (chevron.l hat(N) chevron.r^2) = (chevron.l hat(a)^dagger hat(a)^dagger hat(a) hat(a) chevron.r) / (chevron.l hat(a)^dagger hat(a) chevron.r^2) $
  で、光子の来かたを表します。値は次のとおりです（確認問題11.2・11.3）。
  - コヒーレント状態：$hat(a) |alpha chevron.r = alpha |alpha chevron.r$から$g^((2)) = abs(alpha)^4 slash abs(alpha)^4 = 1$。
  - 熱の光：$chevron.l n (n - 1) chevron.r = 2 chevron.l n chevron.r^2$から$g^((2)) = 2$。
  - 光子がちょうど$N$~個の状態$|N chevron.r$：$g^((2)) = 1 - 1 slash N$。
]

#definition(title: [定義　光子統計])[
  光の状態によって決まる、光子の数の分布と、そのゆらぎや来かたの性質を、#strong[光子統計]（photon statistics）と呼びます。

  $g^((2)) = 1$の光（コヒーレント状態）では光子はでたらめに来て、$g^((2)) > 1$の光（熱の光）ではかたまって来て、$g^((2)) < 1$の光では間をあけて来ます。
]

#zu("11.2", fig112, [光子が検出器に届く時刻の例（平均の数は同じ）。熱の光はかたまって来て、コヒーレント状態はでたらめに来て、光子を1~つずつ出す光源の光は間をあけて来る。乱数で作った例。])

#readeq[
  - #strong[$g^((2)) < 1$は量子だけ]：古典的な波の強度$I(t)$では、2~つ同時の割合は$chevron.l I^2 chevron.r slash chevron.l I chevron.r^2 >= 1$です（$I$の分散$>= 0$）。$g^((2)) < 1$の光は、古典的な波では説明できません。
  - #strong[1~つの光子]：$|1 chevron.r$では$g^((2)) = 0$です。光子は半透明の鏡で2~つに分かれず、どちらか一方の検出器だけが鳴ります。
  - #strong[ゆらぎとの関係]：$(Delta n)^2 = chevron.l n chevron.r + (g^((2)) - 1) chevron.l n chevron.r^2$です。$g^((2))$が1より大きいか小さいかで、ゆらぎがポアソン分布より大きいか小さいかが決まります。
]

#example("read-15",split:false,title: [レーザーポインターの光子])[
  出力1.0~mW、波長532~nmの緑のレーザーポインターでは、光子1~つのエネルギーは$h c slash lambda = 6.626 times 10^(-34) times 2.998 times 10^8 slash (532 times 10^(-9))$~J#h(3pt)$approx 3.73 times 10^(-19)$~Jなので、1~秒に$1.0 times 10^(-3) slash (3.73 times 10^(-19)) approx 2.7 times 10^(15)$~個の光子が出ます。

  1~nsに来る光子は平均$2.7 times 10^6$~個で、割合としてのゆらぎは$1 slash sqrt(2.7 times 10^6) approx 6 times 10^(-4)$です。一方、熱の光は1~つのモードに入る光子がとても少なく、太陽の表面の温度5800~Kでも、589~nmの1~つのモードに平均0.015~個ほどです（#box[第7節]）。
]

#stuck[
  #qa(
    [レーザーの光子と太陽の光子は、ちがう種類の粒子なのですか。],
    [どちらも同じ光子です。ちがうのは、光子の入ったモードの量子状態です。同じ1~つのモードでも、#h(1.2pt)$|n chevron.r$の重ね合わせのコヒーレント状態にあるか、どの$|n chevron.r$にいるかが確率$P(n)$でしか決まらない熱平衡にあるかで、光子の数の分布が変わります。],
  )
  #qa(
    [コヒーレント状態で光子の数がばらつくのは、数え方が下手だからですか。],
    [いいえ。コヒーレント状態は、光子の数が決まった状態$|n chevron.r$の重ね合わせなので、数を測るたびに、ポアソン分布にしたがってちがう値が出ます。どんなに完全な検出器でも、このゆらぎは残ります。],
  )
]

#misread[
  「光子は1~つずつばらばらに飛んでくるので、どんな光でも、光子はでたらめな時刻に来る」というのは誤りです。

  でたらめに来るのはコヒーレント状態のような$g^((2)) = 1$の光で、熱の光の光子はかたまって来ます（$g^((2)) = 2$）。

  1~つの原子の出す光のように、光子が間をあけて来る光（$g^((2)) < 1$）もあります。
]

#summary[光の1~つのモードは調和振動子で、その量子が光子です。\ 理想的なレーザーの光は$g^((2)) = 1$、単一モードの熱の光は$g^((2)) = 2$の光子統計にしたがいます。]

#exercise("E11-0", [光子が来ない確率],kind:[例題])[
1つのモードの光子数の平均は3です。コヒーレント状態と熱の光で、光子が来ない確率$P(0)$を求めてください。

次に、1~個だけ来る確率はその何倍かを求めてください。光子が来ない回が多いのはどちらですか。検出効率は1です。
]

#part[確認問題]

#exercise("s11.1", [11.1])[
  光のモードを量子化します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ2の$q$、$p$が$dot(q) = p$、$dot(p) = -omega^2 q$を満たし、$U = (p^2 + omega^2 q^2) slash 2$になることを確かめなさい。],
    [(2)　$|0 chevron.r$で、電場$hat(E)_x = -sqrt(2 slash (epsilon_0 V)) hat(p) sin k z$の2#sym.wj;乗の期待値を、$z$について平均すると$ℏ omega slash (2 epsilon_0 V)$になることを示し、$V = 1.0$~cm#super[3]、波長589~nmでの値とその平方根を求めなさい（$chevron.l 0|hat(p)^2|0 chevron.r = ℏ omega slash 2$）。],
    [(3)　振動数10~GHzのマイクロ波の共振器のモードの光子の数の平均を、300~Kと20 mKで求めなさい。],
  )
]

#exercise("s11.2", [11.2])[
  光子の数の分布をくらべます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$chevron.l n chevron.r = 4$のとき、コヒーレント状態と熱の光で、光子が0~個の確率と4~個の確率をそれぞれ求めなさい。],
    [(2)　ステップ4の$P(n)$から$chevron.l n (n - 1) chevron.r = 2 chevron.l n chevron.r^2$を示し、$(Delta n)^2 = chevron.l n chevron.r + chevron.l n chevron.r^2$を確かめなさい（$0 < r < 1$で$sum_n n (n - 1) r^n = 2 r^2 slash (1 - r)^3$）。],
    [(3)　出力1.0~mW、波長532~nmのレーザーポインターの光を、1~psずつ区切って数えると、1~つの区切りの光子の数の平均と、割合としてのゆらぎはいくらですか。],
  )
]

#exercise("s11.3", [11.3])[
  $g^((2))$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$|N chevron.r$で$g^((2)) = 1 - 1 slash N$を示し、光子がどう来る光かを答えなさい。],
    [(2)　$(Delta n)^2 = chevron.l n chevron.r + (g^((2)) - 1) chevron.l n chevron.r^2$を示しなさい。],
    [(3)　光子を1~つずつ出す光源の代わりに、レーザーの光を弱めて、1~回の光のパルスの光子の平均を$chevron.l n chevron.r = 0.10$にします（弱めても、光子の数はポアソン分布のままです）。光子が1~個以上あるパルスのうち、2~個以上あるものの割合を求めなさい。],
  )
]

#set par(leading:1.14em)
#deepdive[
  1956~年、ハンベリー・ブラウンとトウィスは、2~つの検出器で星の光の強さのゆらぎがそろうことを使って、星の見かけの大きさ（星を見こむ角度）を測りました。

  熱の光で光子がかたまって来ることの表れです。1977~年には、1~つの原子が出す光で、光子が間をあけて来ることが確かめられ、光が量子であることの直接の証拠になりました。

  光のコヒーレンス（波のそろい方）の量子論をつくったグラウバーは、2005~年のノーベル物理学賞を受けています。

  電磁場のすべてのモードをまとめて量子化する方法は、#box[第51巻第5節]「光子」で扱います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([光の1~つのモードが調和振動子であることを示し、光子として数えられる], [ステップ1・2、式を読む（1~つめ）、確認問題11.1]),
  ([レーザーの光と熱の光で、光子の数の分布とゆらぎを求められる], [ステップ3・4、図11.1、#study-ref("read-15")[解説例「レーザーポインターの光子」]、手が止まりやすいところ、確認問題11.2]),
  ([光子統計を$g^((2))$で表し、光の種類を見分けられる], [ステップ5、定義（光子統計）、図11.2、式を読む（2~つめ）、よくある誤解、確認問題11.3]),
)

#nextsec([第56巻　原子核物理])[
  この巻では、原子と分子の準位の細かい構造と、光との相互作用を量子力学で調べ、レーザーとレーザー冷却、光子統計まで見ました。

  次の巻では、原子の中心にある原子核を、陽子と中性子の量子力学の系として扱い、結合エネルギー・殻構造・3~種類の崩壊を、これまでの道具で説明します。
]
]
