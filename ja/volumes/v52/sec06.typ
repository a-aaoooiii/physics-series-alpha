#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：N = 12 の輪の列。分散関係 ω/ωmax = |sin(ka/2)|（線）の上の、許される波数 k = 2πm/(12a)（m = −5, …, 6）の点。
// 点の上に積んだ小さな丸が、その波数のフォノンの数 n_k（例の状態。低い振動数ほど多い）。k = 0 は重心の運動なので点だけ。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let sy = 1.35
  xy-axes(x0: -1.1, x1: 1.1, y0: 0, y1: 1.3, sx: sx, sy: sy, xt: (), yt: (1,), xl: [$k$], yl: [$omega slash omega_"max"$])
  let f = t => calc.abs(calc.sin(t * calc.pi / 2))
  fplot(f, -1, 1, sx: sx, sy: sy, n: 120, stroke: 0.9pt + c.blue)
  let occ = (1, 1, 2, 3, 5, 0, 5, 3, 2, 1, 1, 1)
  for i in range(12) {
    let m = i - 5
    let t = m / 6
    let x = t * sx
    let y = f(t) * sy
    circle((x, y), radius: 0.045, fill: c.blue, stroke: none)
    if m != 0 {
      for j in range(occ.at(i)) {
        circle((x, y + 0.13 + j * 0.11), radius: 0.042, fill: none, stroke: 0.5pt + c.orange)
      }
    }
  }
  for (t, s) in ((-1, [$-pi slash a$]), (1, [$pi slash a$])) {
    line((t * sx, -0.06), (t * sx, 0.06), stroke: 0.5pt + c.sub)
    content((t * sx, -0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
})

// 図6.2：中性子の散乱で分散関係を測る。中性子の列の向きの波数の変化を −Δk = 1.3π/a、失ったエネルギーを ℏω とすると、
// 点 A（k = 1.3π/a、ゾーンの外の灰の線の上）。逆格子ベクトル G = −2π/a だけずらした B（q = −0.7π/a）がゾーンの中のフォノン。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 1.3
  rect((-sx, 0), (sx, 1.18 * sy), fill: c.blue.lighten(86%), stroke: none)
  xy-axes(x0: -1.15, x1: 2.2, y0: 0, y1: 1.25, sx: sx, sy: sy, xt: (), yt: (), xl: [$k$], yl: [$omega$])
  let f = t => calc.abs(calc.sin(t * calc.pi / 2))
  fplot(f, 1, 2, sx: sx, sy: sy, n: 60, stroke: 0.9pt + c.sub)
  fplot(f, -1, 1, sx: sx, sy: sy, n: 120, stroke: 1.1pt + c.blue)
  let yA = f(1.3) * sy
  let A = (1.3 * sx, yA)
  let B = (-0.7 * sx, yA)
  arr((A.at(0) - 0.08, yA + 0.02), (B.at(0) + 0.08, yA + 0.02), color: c.green, w: 0.9pt, s: 0.45)
  circle(A, radius: 0.06, fill: c.ink, stroke: none)
  circle(B, radius: 0.06, fill: c.orange, stroke: none)
  content((A.at(0) + 0.08, yA + 0.06), anchor: "south-west", lab(size: 7.5pt)[A])
  content((B.at(0) + 0.02, yA + 0.1), anchor: "south-west", lab(size: 7.5pt, fill: c.orange)[B])
  content(((A.at(0) + B.at(0)) / 2, yA + 0.14), anchor: "south", lab(size: 7.5pt, fill: c.green)[$G = -2 pi slash a$])
  for (t, s) in ((-1, [$-pi slash a$]), (1, [$pi slash a$]), (2, [$2 pi slash a$])) {
    line((t * sx, -0.06), (t * sx, 0.06), stroke: 0.5pt + c.sub)
    content((t * sx, -0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
})

#opener(no: 6, title: [フォノン], subtitle: [格子振動を量子化すると、エネルギー$ℏ omega$の粒が現れる])

#goals(time: [80〜100分],
  [原子の列のずれと運動量を、波数$k$ごとの基準座標に分け、ハミルトニアンが独立な調和振動子の和になることを示せる],
  [各振動子を生成消滅演算子で量子化してエネルギーが$sum_k ℏ omega_k (n_k + 1 slash 2)$になることを示し、#strong[フォノン]を、エネルギー$ℏ omega_k$の粒として説明できる],
  [フォノンの熱平衡の数がプランク分布に従うことと、散乱では$ℏ k$が逆格子ベクトルの分だけゆるく保存されることを示し、フォノンを#strong[準粒子]として説明できる],
)

#prereq[#box[第3節]（格子点の和）、#box[第4節]（輪の列の波数）、#box[第5節]（分散関係）、#box[第9巻]#sym.wj;#box[第8・9節]（基準座標、輪の列の直交性）、#box[第36巻]#sym.wj;#box[第1節]（カノニカル分布）、#box[第40巻]#sym.wj;#box[第7節]（正準交換関係）、#box[第40巻]#sym.wj;#box[第9節]（生成消滅演算子）、#box[第45巻]#sym.wj;#box[第8節]（プランク分布）、#box[第51巻]#sym.wj;#box[第3・4節]（場の量子化と粒子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第45巻]#sym.wj;#box[第11節]では、固体の$3 N$~個の振動を、それぞれ量子力学の調和振動子とみなして比熱を計算しました。

ところが、ばねでつながった原子は1つずつ独立には振動しません。#box[第5節]で調べた原子列の運動を独立な基準振動に分け、それぞれを量子化します。

#box[第51巻]で場を量子化して粒子が現れたのと同じように、格子振動からは、フォノンという粒が現れます。

固体の熱の伝わり方（#box[第7節]）も、フォノンの言葉で考えます。

#recall(src: [#box[第3節]、#box[第4節]、#box[第9巻]#sym.wj;#box[第8・9節]、#box[第36巻]#sym.wj;#box[第1節]、#box[第40巻]#sym.wj;#box[第7節]、#box[第40巻]#sym.wj;#box[第9節]、#box[第51巻]#sym.wj;#box[第3・4節]])[
  - 基準座標（#box[第9巻]#sym.wj;#box[第8節]）：ばねでつながったおもりのずれを、基準振動の大きさ（基準座標）で書きなおすと、運動エネルギーもポテンシャルエネルギーも、基準座標ごとの和に分かれます。輪の列（$N$~個、間隔$a$）の基準振動の波数は、ゾーンの中の$k = 2 pi m slash (N a)$の$N$~個で（#box[第4節]）、$k != k'$なら$sum_(n = 0)^(N - 1) ee^(ii (k - k') n a) = 0$です（#box[第9巻]#sym.wj;#box[第9節]の直交性）。
  - 正準交換関係と生成消滅演算子（#box[第40巻]#sym.wj;#box[第7節]、#box[第40巻]#sym.wj;#box[第9節]）：座標と運動量は$[hat(x)_i, hat(p)_j] = ii ℏ delta_(i j)$を満たします。質量$m$、角振動数$omega$の調和振動子で$ell = sqrt(ℏ slash (m omega))$、$hat(a) = (hat(x) slash ell + ii ell hat(p) slash ℏ) slash sqrt(2)$とおくと、$[hat(a), hat(a)^dagger] = 1$、$hat(H) = ℏ omega (hat(a)^dagger hat(a) + 1 slash 2)$で、固有値は$ℏ omega (n + 1 slash 2)$（$n = 0, 1, 2, dots$）です。$hat(a)^dagger$は$n$を1~つ上げ、$hat(a)$は1~つ下げます。
  - 場の量子化（#box[第51巻]#sym.wj;#box[第3・4節]）：場を基準振動に分け、複素振幅を生成消滅演算子$hat(a)_(bold(k))$、$hat(a)_(bold(k))^dagger$にかえると、ハミルトニアンは振動子の和$sum_(bold(k)) omega_(bold(k)) (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + 1 slash 2)$（$ℏ = 1$）になり、量子数$n_(bold(k))$を粒子の数と読みます。
  - カノニカル分布（#box[第36巻]#sym.wj;#box[第1節]）：温度$T$の熱浴に接した系が、エネルギー$E_i$の状態にある確率は$ee^(-E_i slash (k_"B" T)) slash Z$です。
  - 格子点の和（#box[第3節]）では、$q$が逆格子ベクトルなら$sum_n ee^(-ii q n a)=N$です。輪の列で許されるほかの波数では、位相因子が打ち消し合い、和は0です。
]

#part[格子振動を振動子に分ける]

#step(1, [原子の列の量子力学])[
  #box[第5節]の同じ原子の列（質量$M$、間隔$a$、ばね定数$C$）を、$N$~個の原子が輪につながったもの（$u_(n + N) = u_n$）とします。

  量子力学では、原子のずれ$hat(u)_n$と運動量$hat(p)_n$を演算子とし、$[hat(u)_n, hat(p)_m] = ii ℏ delta_(n m)$とします。ハミルトニアンは
  $ hat(H) = sum_(n = 0)^(N - 1) (hat(p)_n^2 / (2 M) + C / 2 (hat(u)_(n + 1) - hat(u)_n)^2) $
  です。ばねでつながっているので、原子ごとの和には分かれていません。
]

#step(2, [波数ごとの基準座標])[
  ゾーンの中の$N$~個の波数$k$について
  $ hat(Q)_k = 1 / sqrt(N) sum_n hat(u)_n ee^(-ii k n a), quad hat(P)_k = 1 / sqrt(N) sum_n hat(p)_n ee^(ii k n a) $
  とおきます。$hat(u)_n$と$hat(p)_n$はエルミートなので、$hat(Q)_k^dagger = hat(Q)_(-k)$、$hat(P)_k^dagger = hat(P)_(-k)$です（#h(1.2pt)$-k$がゾーンの外なら、$2 pi slash a$を足して中に戻します）。直交性を使うと、逆に
  $ hat(u)_n = 1 / sqrt(N) sum_k hat(Q)_k ee^(ii k n a), quad hat(p)_n = 1 / sqrt(N) sum_k hat(P)_k ee^(-ii k n a) $
  で、交換関係は次のとおりです。
  $ [hat(Q)_k, hat(P)_(k')] = (ii ℏ) / N sum_n ee^(-ii (k - k') n a) = ii ℏ delta_(k k') $
  $hat(Q)_k$と$hat(P)_k$は、1~つの粒子の座標と運動量と同じ交換関係を満たします。
]

#step(3, [ハミルトニアンを分ける])[
  ステップ2の式を入れて直交性を使うと
  $ sum_n hat(p)_n^2 = sum_k hat(P)_k hat(P)_k^dagger, quad sum_n (hat(u)_(n + 1) - hat(u)_n)^2 = sum_k 4 sin^2 (k a slash 2) hat(Q)_k hat(Q)_k^dagger $
  です（2~つめでは$(ee^(ii k a) - 1)(ee^(-ii k a) - 1) = 4 sin^2 (k a slash 2)$を使いました）。
  #box[第5節]の$omega_k = 2 sqrt(C slash M) abs(sin(k a slash 2))$を使うと
  $ hat(H) = sum_k ((hat(P)_k hat(P)_k^dagger) / (2 M) + 1 / 2 M omega_k^2 hat(Q)_k hat(Q)_k^dagger) $
  です。波数ごとの項の和に分かれ、それぞれが角振動数$omega_k$の調和振動子の形をしています。$k = 0$の項は$omega_0 = 0$で、結晶全体が一様に動く運動（重心の運動）なので、以下では除きます。
]

#part[生成消滅演算子とフォノン]

#step(4, [生成消滅演算子])[
  #box[第40巻]#sym.wj;#box[第9節]にならって、$ell_k = sqrt(ℏ slash (M omega_k))$とし
  $ hat(a)_k = 1 / sqrt(2) (hat(Q)_k / ell_k + (ii ell_k) / ℏ hat(P)_k^dagger) $
  とおきます。$[hat(Q)_k, hat(P)_(k')] = ii ℏ delta_(k k')$と$omega_(-k) = omega_k$から、$[hat(a)_k, hat(a)_(k')^dagger] = delta_(k k')$、$[hat(a)_k, hat(a)_(k')] = 0$です（確認問題6.1）。逆に解くと
  $ hat(Q)_k = ell_k / sqrt(2) (hat(a)_k + hat(a)_(-k)^dagger), quad hat(P)_k = (ii ℏ) / (sqrt(2) ell_k) (hat(a)_k^dagger - hat(a)_(-k)) $
  です。これをステップ3に入れると、$hat(P)_k hat(P)_k^dagger slash (2 M)$と$(1 slash 2) M omega_k^2 hat(Q)_k hat(Q)_k^dagger$の係数はどちらも$ℏ omega_k slash 4$になり、$hat(a)_k hat(a)_(-k)$と$hat(a)_k^dagger hat(a)_(-k)^dagger$の項は、符号が逆で打ち消し合います。

  $k$と$-k$の項をまとめると、次のようになります。
  $ hat(H) = sum_k (ℏ omega_k) / 2 (hat(a)_k^dagger hat(a)_k + hat(a)_k hat(a)_k^dagger) = sum_k ℏ omega_k (hat(a)_k^dagger hat(a)_k + 1 / 2) $
]

#theorem(title: [定理　格子振動のハミルトニアン])[
  輪の列の格子振動（重心の運動を除く）のハミルトニアンは
  $ hat(H) = sum_(k != 0) ℏ omega_k (hat(a)_k^dagger hat(a)_k + 1 / 2) $
  です。固有状態は、波数ごとの振動子の量子数$n_k = 0, 1, 2, dots$の組で決まり、エネルギーは$E = sum_k ℏ omega_k (n_k + 1 slash 2)$です。
]

#definition(title: [定義　フォノン])[
  格子振動の基準振動の、エネルギー$ℏ omega_k$のかたまりを、#strong[フォノン]（phonon）と呼びます。

  量子数が$n_k$の状態を、波数$k$のフォノンが$n_k$~個ある状態とみて、$hat(a)_k^dagger$をフォノンを1~つ作る演算子、$hat(a)_k$を1~つ消す演算子とみます。
]

#zu("6.1", fig61, [$N = 12$の輪の列の、許される波数（青の点）と分散関係（線）。点の上の丸の数が、その波数のフォノンの数$n_k$（低い振動数ほど多い状態の例）。格子振動の状態は、波数ごとのフォノンの数の組で決まる。])

#readeq[
  - #strong[#box[第51巻]との対応]：場の量子化と同じ形で、場が原子の列のずれに、場の粒子がフォノンにかわっただけです。ちがいは、波数がゾーンの中の$N$~個に限られることです。
  - #strong[零点振動]：フォノンが1~つもなくても、各振動子に$ℏ omega_k slash 2$が残り、原子のずれはゆらいでいます（零点振動）。
  - #strong[いくつでも入る]：同じ波数のフォノンは、いくつあってもかまいません。フォノンは、同じ状態にいくつでも入れるボース粒子のようにふるまいます。
  - #strong[3~次元]：単位胞に$p$~個の原子がある結晶では、ゾーンの中の波数$bold(k)$と、#box[第5節]の$3 p$~本の枝$s$ごとに振動子があり、$hat(H) = sum_(bold(k), s) ℏ omega_(bold(k) s) (hat(a)_(bold(k) s)^dagger hat(a)_(bold(k) s) + 1 slash 2)$です。
]

#part[準粒子としてのフォノン]

#step(5, [熱平衡のフォノンの数])[
  1~つの基準振動$k$は、温度$T$の熱浴の中の調和振動子です。カノニカル分布で、量子数$n$の確率は$ee^(-n x) slash Z$（$x = ℏ omega_k slash (k_"B" T)$。零点エネルギーは、どの$n$にも共通なので約分されます）で、$Z = sum_n ee^(-n x) = 1 slash (1 - ee^(-x))$です。平均の数は
  $ chevron.l n_k chevron.r = 1 / Z sum_(n = 0)^oo n ee^(-n x) = -(dif ln Z) / (dif x) = ee^(-x) / (1 - ee^(-x)) = 1 / (ee^(ℏ omega_k slash (k_"B" T)) - 1) $
  です。これは、光子のプランク分布（#box[第45巻]#sym.wj;#box[第8節]）と同じ形です。フォノンの数を一定に保つ条件はないので、光子と同じく、化学ポテンシャルが0のボース分布になります。
]

#step(6, [散乱で保存される量])[
  中性子が結晶に散乱されたとき、列の向きの波数の変化を$Delta k = k_"f" - k_"i"$とします（iは散乱の前、fは後）。

  #box[第3節]ステップ1の振幅で、中性子を散乱する原子核が$x_n = n a + u_n$にあるとすると、振幅は$sum_n ee^(-ii Delta k x_n)$に比例します。

  $u_n$が小さいとして$ee^(-ii Delta k u_n) approx 1 - ii Delta k u_n$と展開すると、$hat(u)_n$の中のフォノン$q$を1~つ作る項$hat(a)_q^dagger ee^(-ii q n a)$から、振幅に
  $ sum_n ee^(-ii (Delta k + q) n a) $
  が現れます。これが$N$になるのは、$Delta k + q$が逆格子ベクトル$G$のときだけで、そうでなければ、#box[第3節]と同じく$N$よりずっと小さくなります。エネルギーの保存と合わせると、次のようになります。
  $ E_"i" - E_"f" = ℏ omega_q, quad ℏ k_"i" - ℏ k_"f" = ℏ q - ℏ G $
  中性子が失ったエネルギーと運動量を、フォノンが受けとったように見えます。ただし、運動量の保存は$ℏ G$の分だけゆるみます。
]

#definition(title: [定義　準粒子])[
  たくさんの粒子が結びついた系の集団の運動を量子化して現れ、決まったエネルギーと、運動量のようにふるまう量をもって、粒子のようにふるまうものを、#strong[準粒子]（quasiparticle）と呼びます。フォノンは準粒子です。
]

#zu("6.2", fig62, [中性子の散乱で分散関係を測る。中性子の波数の変化から$-Delta k = 1.3 pi slash a$、失ったエネルギーから$ℏ omega$を求めると、点Aはゾーンの外にある。逆格子ベクトル$G = -2 pi slash a$だけずらした点B（$q = -0.7 pi slash a$）が、作られたフォノンで、ゾーンの中の分散関係の上にある。])

#example("read-6",split:false,title: [中性子でフォノンを見る])[
  波長$lambda = 0.10$~nmの中性子（質量$m_"n" = 1.675 times 10^(-27)$~kg）のエネルギーは
  $ E = h^2 / (2 m_"n" lambda^2) = (6.626 times 10^(-34))^2 / (2 times 1.675 times 10^(-27) times (1.0 times 10^(-10))^2) "J" med = 1.31 times 10^(-20) "J" med = 82 "meV" $
  です。#box[第5節]の#study-ref("read-5")[解説例「銅の振動の最大の振動数」]で求めた銅のいちばん高い振動数$f = 7.6 times 10^12$~Hzのフォノン1~つのエネルギーは$h f = 5.0 times 10^(-21)$~J $= 31$~meVなので、それを1~つ作った中性子は約50~meVになり、エネルギーが4#sym.wj;割近く変わります。

  同じ波長のX線のエネルギーは$h c slash lambda = 12.4$~keVで、変化の割合は$2.5 times 10^(-6)$しかありません。中性子の波数$2 pi slash lambda = 63 space "nm"^(-1)$は銅のゾーン（#box[第4節]の#study-ref("read-4")[解説例「面心立方格子のブリルアンゾーン」]で15〜17 $"nm"^(-1)$）より大きいので、ゾーン全体のフォノンを調べられます。
]

#stuck[
  #qa(
    [フォノンは、本当の粒子なのですか。],
    [電子や光子のように、結晶の外で単独に存在する粒子ではありません。結晶の中の集団の振動の量子で、決まったエネルギー$ℏ omega_k$を、まとまってやりとりします。衝突ではエネルギーと（$ℏ G$の分だけゆるい）運動量を保存する粒子のようにふるまうので、粒子として扱うと便利です。],
  )
  #qa(
    [なぜ、$k = 0$の項を除くのですか。],
    [$omega_0 = 0$で、振動子になっていないからです。$hat(P)_0 = (1 slash sqrt(N)) sum_n hat(p)_n$なので、この項は$hat(P)_0^2 slash (2 M) = (sum_n hat(p)_n)^2 slash (2 N M)$で、質量$N M$の結晶全体が自由に動く運動エネルギーです。],
  )
  #qa(
    [生成消滅演算子の式で、なぜ$hat(P)_k$ではなく$hat(P)_k^dagger$を使うのですか。],
    [$hat(Q)_k$と$hat(P)_k^dagger$は、どちらも$hat(u)_n$、$hat(p)_n$に同じ$ee^(-ii k n a)$をかけて足したものだからです。$hat(P)_k$で作ると、#h(1.2pt)$-k != k$の波数では$[hat(a)_k, hat(a)_k^dagger]$が0になり、振動子の段を上げ下げする演算子になりません。],
  )
]

#misread[
  「フォノンの$ℏ k$は、結晶の運動量」というのは誤りです。結晶全体の本当の運動量は$sum_n hat(p)_n = sqrt(N) hat(P)_0$で、$k != 0$の振動子とは交換するので、フォノンを作っても消しても変わりません（確認問題6.3(3)）。

  $ℏ k$は、散乱で、逆格子ベクトルの分だけゆるく保存される量です。
]

#summary[格子振動を量子化すると、エネルギー$ℏ omega_k$の粒（フォノン）が現れます。\ フォノンはプランク分布に従う準粒子で、散乱では$ℏ k$をゆるく保存します。]

#exercise("E6-0", [フォノンが1つもない確率],kind:[例題])[
熱平衡にある1つの振動モードで、フォノンの平均個数は2です。各状態のエネルギーを$E_n=ℏ omega(n+1 slash 2)$とします。

フォノンが1つもない確率と、ちょうど2~個ある確率を求めてください。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  基準座標と生成消滅演算子の性質を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$[hat(u)_n, hat(p)_m] = ii ℏ delta_(n m)$から、$[hat(Q)_k, hat(P)_(k')] = ii ℏ delta_(k k')$を示しなさい。],
    [(2)　ステップ2の$hat(p)_n$の式と直交性から、ステップ3の$sum_n hat(p)_n^2 = sum_k hat(P)_k hat(P)_k^dagger$を示しなさい。],
    [(3)　$[hat(a)_k, hat(a)_(k')^dagger] = delta_(k k')$と$[hat(a)_k, hat(a)_(k')] = 0$を示しなさい。],
  )
]

#exercise("s6.2", [6.2])[
  熱平衡のフォノンを調べます（$k_"B" T = 25.9$~meVは300~K）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　300~Kで、$ℏ omega = 31$~meVの振動子と、振動数1.0~THz（$ℏ omega = 4.1$~meV）の振動子の、フォノンの平均の数を求めなさい。],
    [(2)　$k_"B" T >> ℏ omega$では、振動子の平均のエネルギー$ℏ omega (chevron.l n chevron.r + 1 slash 2)$が$k_"B" T$に近づくことを示しなさい。],
    [(3)　$T -> 0$で、平均のエネルギーがいくらに近づくかを答え、$ℏ omega = 31$~meVの振動子で値を求めなさい。],
  )
]

#exercise("s6.3", [6.3])[
  散乱とフォノンの運動量を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　中性子（波長0.10~nm、82~meV）が31~meVのフォノンを1~つ作ったあとの、中性子の波長を求めなさい。],
    [(2)　中性子がフォノンを1~つ作り、列の向きの波数が$Delta k = 1.2 pi slash a$だけ変わりました。作られたフォノンの、ゾーンの中の波数$q$を求めなさい。また、中性子が失った運動量$ℏ k_"i" - ℏ k_"f"$と$ℏ q$の差を求めなさい（図6.2と同じように考えます）。],
    [(3)　結晶全体の運動量$sum_n hat(p)_n$が$sqrt(N) hat(P)_0$に等しいことを示し、$k != 0$のとき$[hat(P)_0, hat(a)_k^dagger] = 0$であることを確かめなさい。],
  )
]

#deepdive[
  ブロックハウスは、中性子の散乱でフォノンの分散関係を測る方法を作り、1994~年のノーベル物理学賞を受けました。

  この節では、ばねのエネルギーをずれの2#sym.wj;次まで（力は1#sym.wj;次まで）とったので、フォノンどうしは影響し合いません。

  実際の結晶では、ずれの3#sym.wj;次以上の項のために、フォノンどうしがぶつかって生まれたり消えたりし、それが熱の伝わりにくさを決めます（#box[第7節]）。

  ステップ6の$ℏ k$は、結晶の中の電子についても同じように現れ、結晶運動量と呼ばれます（#box[第53巻]#sym.wj;#box[第6節]「結晶中の電子の運動」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([原子の列を波数ごとの基準座標に分け、ハミルトニアンが独立な振動子の和になることを示せる], [ステップ1〜3、手が止まりやすいところ（2~つめ）、確認問題6.1(1)(2)]),
  ([生成消滅演算子で量子化し、フォノンをエネルギー$ℏ omega_k$の粒として説明できる], [ステップ4、定理、定義（フォノン）、図6.1、式を読む、手が止まりやすいところ（3~つめ）、確認問題6.1(3)]),
  ([熱平衡の数と散乱で保存される量を示し、フォノンを準粒子として説明できる], [ステップ5・6、定義（準粒子）、図6.2、#study-ref("read-6")[解説例「中性子でフォノンを見る」]、手が止まりやすいところ（1~つめ）、よくある誤解、確認問題6.2・6.3]),
)

#nextsec([第7節　格子比熱と熱伝導])[
  フォノンの気体として、固体の比熱を見直します。さらに、フォノンが熱を運ぶようすを、気体の分子運動論と同じ考えで調べ、熱伝導率を見積もります。
]
]
