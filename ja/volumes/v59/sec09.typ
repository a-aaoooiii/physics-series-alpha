#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：円い管の中のポアズイユ流（軸を含む断面）。速さは放物線 w = w_max (1 − s²/a²)。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.0
  let L = 5.6
  line((0, a), (L, a), stroke: (paint: c.ink, thickness: 1.4pt))
  line((0, -a), (L, -a), stroke: (paint: c.ink, thickness: 1.4pt))
  line((-0.3, 0), (L + 0.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dash-dotted"))
  let x0 = 2.0
  let wm = 2.2
  line((x0, -a), (x0, a), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for k in range(-4, 5) {
    let s = k * 0.22
    if calc.abs(s) < a - 0.05 {
      arr((x0, s), (x0 + wm * (1 - s * s / (a * a)), s), color: c.blue, w: 0.8pt, s: 0.4)
    }
  }
  line(..range(0, 41).map(i => { let s = -a + 2 * a * i / 40; (x0 + wm * (1 - s * s / (a * a)), s) }), stroke: (paint: c.blue, thickness: 0.7pt))
  content((x0 + wm + 0.15, 0.3), anchor: "west", lab(size: 8pt, fill: c.blue)[$w_"max"$])
  content((0.05, 0.12), anchor: "south-west", lab(size: 8pt)[$p_1$])
  content((L - 0.05, 0.12), anchor: "south-east", lab(size: 8pt)[$p_2$])
  content((L / 2 + 1.2, a + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[管の壁（$s = a$）])
  arr((L + 0.5, 0.55), (L + 0.5, 0.05), color: c.sub, w: 0.5pt, s: 0.35)
  content((L + 0.6, 0.55), anchor: "west", lab(size: 7.5pt, fill: c.sub)[軸])
})

// 図9.2：平らな板の上の境界層（厚さを大きくかいた）。厚さは δ ∝ √x。x₁ と 4x₁ での速さの分布（形は u/U = 2η − η²、η = y/δ で描いた）。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 6.2
  let k = 0.42
  line((0, 0), (L, 0), stroke: (paint: c.ink, thickness: 1.8pt))
  // 一様な流れ
  for y in (0.45, 0.95, 1.45) {
    arr((-1.1, y), (-0.35, y), color: c.blue, w: 0.8pt, s: 0.4)
  }
  content((-0.72, 1.62), anchor: "south", lab(size: 8pt, fill: c.blue)[$U$])
  // 境界層のふち δ(x) = k √x
  line(..range(0, 61).map(i => { let x = L * i / 60; (x, k * calc.sqrt(x)) }), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  content((3.3, k * calc.sqrt(3.3) + 0.22), anchor: "south", lab(size: 8pt, fill: c.orange)[$delta(x) prop sqrt(x)$])
  // 速さの分布
  let us = 0.75
  for x in (1.2, 4.8) {
    let d = k * calc.sqrt(x)
    line((x, 0), (x, 1.7), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line(..range(0, 31).map(i => { let e = i / 30; (x + us * (2 * e - e * e), e * d) }), stroke: (paint: c.blue, thickness: 1pt))
    line((x + us, d), (x + us, 1.7), stroke: (paint: c.blue, thickness: 1pt))
    for e in (0.3, 0.65) {
      arr((x, e * d), (x + us * (2 * e - e * e), e * d), color: c.blue, w: 0.6pt, s: 0.3)
    }
  }
  content((1.2, -0.12), anchor: "north", lab(size: 7.5pt, fill: c.sub)[$x_1$])
  content((4.8, -0.12), anchor: "north", lab(size: 7.5pt, fill: c.sub)[$4 x_1$])
  content((0, -0.12), anchor: "north", lab(size: 7.5pt, fill: c.sub)[板の前の縁])
})

#opener(no: 9, title: [粘性流の解], subtitle: [管の流れ、ゆっくり動く球、表面の薄い層])

#goals(time: [100〜120分],
  [円い管の中の定常な流れ（#strong[ポアズイユ流]）の速さの分布と流量を、ナビエ-ストークス方程式から導ける],
  [レイノルズ数が小さいときの球のまわりの流れを確かめ、抵抗力$6 pi eta a U$（#strong[ストークスの抵抗法則]）を導ける],
  [レイノルズ数が大きいとき、粘性を無視できない#strong[境界層]の厚さを見積もり、流れが表面からはがれるしくみを説明できる],
)

#prereq[#box[第7節]（ナビエ-ストークス方程式）、#box[第8節]（レイノルズ数）、#box[第15巻第7・8節]（逆2#sym.wj;乗の場、ラプラシアン）、#box[第16巻第6節]（曲線座標のラプラシアン）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ナビエ-ストークス方程式は、2#sym.wj;次の項$(bold(v) dot nabla) bold(v)$のために、一般には手で解けません。けれども、この項が消える流れや、レイノルズ数が小さくて無視できる流れ、逆に大きくて粘性が薄い層だけに閉じこめられる流れでは、解を求めたり、大きさを見積もったりできます。

この節では、管の中の流れ、ゆっくり動く球のまわりの流れ、物体の表面の薄い層の3~つを扱います。

#recall(src: [#box[第7・8節]、#box[第15巻第7・8節]、#box[第16巻第6節]])[
  - ナビエ-ストークス方程式（#box[第7節]）：$rho (partial bold(v) slash partial t + (bold(v) dot nabla) bold(v)) = -nabla p + eta nabla^2 bold(v)$（重力$rho bold(g)$は静水圧の勾配とつり合うので、$p$を静水圧からのずれとして消した）、#h(1.2pt)$nabla dot bold(v) = 0$です。壁では、流体は壁と同じ速度になります（滑らない条件）。粘性の応力は$eta (partial v_i slash partial x_j + partial v_j slash partial x_i)$です。
  - レイノルズ数（#box[第8節]）：$"Re" med = U L slash nu$は、運ばれる項と粘性の項の大きさの比です。抵抗力は$F = C_D (1 slash 2) rho U^2 A$と書け、$"Re" << 1$では$F prop eta U d$でした。
  - 逆2#sym.wj;乗の場とラプラシアン（#box[第15巻第7・8節]）：$r != 0$では$nabla dot (bold(r) slash r^3) = 0$、#h(1.2pt)$nabla^2 (1 slash r) = 0$です。
  - 曲線座標のラプラシアン（#box[第16巻第6節]）：円筒座標$(s, phi, z)$で、$phi$と$z$によらない関数では$nabla^2 f = (1 slash s) (dif slash upright(d) s) (s thin dif f slash upright(d) s)$です。
]

#part[管の中の流れ]

#step(1, [管の中の定常な流れ])[
  半径$a$の長い円い管の中を、流体が定常に流れています（図9.1）。管の軸を$z$#sym.wj;軸にとり、軸からの距離を$s$とします。

  速度は軸の向きで、$s$だけで決まるとします（$bold(v) = w(s) bold(e)_z$）。#h(1.2pt)$nabla dot bold(v) = partial w slash partial z = 0$で、$(bold(v) dot nabla) bold(v) = w thin partial bold(v) slash partial z = bold(0)$なので、2#sym.wj;次の項は消えます。$x$、$y$#sym.wj;成分から、圧力は断面の中で一定です。$z$#sym.wj;成分は
  $ (dif p) / (dif z) = eta nabla^2 w = eta / s (dif) / (dif s) (s (dif w) / (dif s)) $
  で、左辺は$z$だけ、右辺は$s$だけの関数なので、両辺は定数です。長さ$L$の管の両端の圧力を$p_1$、$p_2$とし、$G = (p_1 - p_2) slash L$とおくと、$dif p slash upright(d) z = -G$です。
]

#step(2, [速さの分布と流量])[
  $s slash eta$をかけて積分すると、$s thin dif w slash upright(d) s = -G s^2 slash (2 eta) + C_1$です。軸（$s = 0$）で速さがなめらかなので$C_1 = 0$で、もう1回積分すると
  $ w = -G / (4 eta) s^2 + C_2 $
  です。壁で滑らない条件$w(a) = 0$から$C_2 = G a^2 slash (4 eta)$です。流量（毎秒、断面を通る体積）は、幅$dif s$の輪の面積$2 pi s dif s$をかけて足すと
  $ Q = integral_0^a w(s) thin 2 pi s dif s = (pi G a^4) / (8 eta) $
  です（確認問題9.1）。
]

#definition(title: [定義　ポアズイユ流])[
  円い管の中で、圧力の勾配$G$に押されて流れる、速さの分布が
  $ w(s) = G / (4 eta) (a^2 - s^2) $
  の定常な流れを、#strong[ポアズイユ流]（Poiseuille flow）と呼びます。流量は$Q = pi G a^4 slash (8 eta)$です。
]

#zu("9.1", fig91, [円い管の中のポアズイユ流（軸を含む断面）。速さは軸で最大の放物線の形で、壁で0になる。])

#readeq[
  - #strong[意味]：同じ圧力の差なら、流量は半径の4#sym.wj;乗に比例します。半径が半分になると、流量は16#sym.wj;分の1です。血管が少し細くなるだけで、血液を流すのに大きな圧力が要ります。
  - #strong[単位]：$G$は#box[Pa/m]、$a^4 slash eta$は$"m⁴/(Pa·s)"$なので、$Q$は$"m³/s"$です。
  - #strong[平均の速さ]：$Q slash (pi a^2) = G a^2 slash (8 eta)$で、軸での速さ$w_"max" = G a^2 slash (4 eta)$の半分です。
  - #strong[使える範囲]：平均の速さと内径で作ったレイノルズ数が、およそ2000より小さいときです。それより大きいと、流れが乱れます（#box[第10節]）。
]

#example("read-10",split:false,title: [注射針の圧力])[
  内径0.50~mm、長さ3.0~cmの注射針で、水（$eta = 1.0 times 10^(-3)$~#box[Pa·s]）を毎秒0.10~mL押し出すのに必要な圧力の差は
  $ p_1 - p_2 = (8 eta L Q) / (pi a^4) = (8 times 1.0 times 10^(-3) times 0.030 times 1.0 times 10^(-7)) / (pi times (2.5 times 10^(-4))^4) "Pa" med approx 2.0 times 10^3 "Pa" $
  です。平均の速さは$Q slash (pi a^2) approx 0.51$~#box[m/s]で、内径で作ったレイノルズ数は約$2.5 times 10^2$なので、ポアズイユ流として扱えます。
]

#part[ゆっくり動く球]

#step(3, [ストークス方程式])[
  $"Re" << 1$の定常な流れでは、運ばれる項$(bold(v) dot nabla) bold(v)$を粘性の項にくらべて無視できます。残る式
  $ eta nabla^2 bold(v) = nabla p, quad nabla dot bold(v) = 0 $
  をストークス方程式と呼びます。$bold(v)$について線形なので、解を足し合わせても解です。

  止まっている半径$a$の球のまわりを、遠くで$U bold(e)_z$の流れが流れるとします（球が$-U bold(e)_z$で動くのと同じです）。

  球の中心を原点にとり、$hat(bold(n)) = bold(r) slash r$と書きます。次の速度と圧力が、この問題の解です。
  $ bold(v) = U bold(e)_z - (3 a U) / 4 (bold(e)_z + (bold(e)_z dot hat(bold(n))) hat(bold(n))) / r - (a^3 U) / 4 (bold(e)_z - 3 (bold(e)_z dot hat(bold(n))) hat(bold(n))) / r^3, quad p = p_infinity - 3 / 2 eta a U z / r^3 $
  $r -> infinity$では$bold(v) -> U bold(e)_z$、$p -> p_infinity$です。$r = a$では、$bold(e)_z$の係数が$1 - 3 slash 4 - 1 slash 4 = 0$、$(bold(e)_z dot hat(bold(n))) hat(bold(n))$の係数が$-3 slash 4 + 3 slash 4 = 0$なので$bold(v) = bold(0)$で、滑らない条件を満たします。
]

#step(4, [ストークス方程式を満たすことを確かめる])[
  ここで、2~つめの項の$bold(S) = bold(e)_z slash r + z bold(r) slash r^3$と、3~つめの項の$bold(D) = bold(e)_z slash r^3 - 3 z bold(r) slash r^5$を調べます（$z = r (bold(e)_z dot hat(bold(n)))$。偏微分を$partial_i = partial slash partial x_i$と略して書きます）。

  $nabla r^(-3) = -3 bold(r) slash r^5$を使うと、$bold(D)$は勾配の形
  $ bold(D) = nabla (z / r^3) $
  です。#h(1.2pt)$nabla^2 (1 slash r) = 0$で、$z slash r^3$は$1 slash r$を$z$で微分して符号を変えたものなので、#h(1.2pt)$nabla^2 (z slash r^3) = 0$です。したがって$nabla dot bold(D) = 0$で、#h(1.2pt)$nabla^2 bold(D) = nabla (nabla^2 (z slash r^3)) = bold(0)$です。

  $bold(S)$の発散は
  $ nabla dot (bold(e)_z / r) = -z / r^3, quad nabla dot ((z bold(r)) / r^3) = (bold(e)_z dot bold(r)) / r^3 + z nabla dot (bold(r) / r^3) = z / r^3 $
  で、足して0です。ラプラシアンは、#h(1.2pt)$nabla^2 (bold(e)_z slash r) = bold(0)$です。$z x_i slash r^3 = -z thin partial_i (1 slash r)$には積の微分を2~回使い、#h(1.2pt)$nabla^2 z = 0$、#h(1.2pt)$nabla^2 partial_i (1 slash r) = 0$から
  $ nabla^2 (z thin partial_i (1 / r)) = 2 thin partial_z partial_i (1 / r) = -2 thin partial_i (z / r^3) $
  なので、#h(1.2pt)$nabla^2 bold(S) = 2 nabla (z slash r^3)$です。合わせると
  $ eta nabla^2 bold(v) = -(3 a U) / 4 eta times 2 nabla (z / r^3) = nabla (-3 / 2 eta a U z / r^3) = nabla p $
  で、ストークス方程式を満たします。#h(1.2pt)$nabla dot bold(v) = 0$も成り立ちます。
]

#step(5, [球が受ける力])[
  球の表面では、どこでも$bold(v) = bold(0)$なので、表面に沿った向きの微分は0で、速度の勾配は半径の向きの微分$partial bold(v) slash partial r$だけです。

  そのため、粘性の応力が表面に及ぼす力（単位面積あたり）は、#h(1.2pt)$nabla dot bold(v) = hat(bold(n)) dot partial bold(v) slash partial r = 0$を使って$eta thin partial bold(v) slash partial r$になります。$r = a$で
  $ eta (partial bold(v)) / (partial r) = (3 eta U) / (4 a) (bold(e)_z + (bold(e)_z dot hat(bold(n))) hat(bold(n))) + (3 eta U) / (4 a) (bold(e)_z - 3 (bold(e)_z dot hat(bold(n))) hat(bold(n))) = (3 eta U) / (2 a) (bold(e)_z - (bold(e)_z dot hat(bold(n))) hat(bold(n))) $
  です。圧力が表面を押す力は$-p hat(bold(n)) = -p_infinity hat(bold(n)) + (3 eta U slash (2 a)) (bold(e)_z dot hat(bold(n))) hat(bold(n))$です。足すと、表面のどこでも
  $ bold(t) = -p_infinity hat(bold(n)) + (3 eta U) / (2 a) bold(e)_z $
  で、2~つめは一様です。#h(1.2pt)$-p_infinity hat(bold(n))$を球全体で足すと0なので、球が受ける力は$(3 eta U slash (2 a)) times 4 pi a^2 = 6 pi eta a U$で、流れの向きです。
]

#definition(title: [定義　ストークスの抵抗法則])[
  レイノルズ数が小さい（$"Re" << 1$）とき、粘性率$eta$の流体の中を速さ$U$で動く半径$a$の球は、動きと逆向きに
  $ F = 6 pi eta a U $
  の抵抗力を受けます。これを#strong[ストークスの抵抗法則]（Stokes#"'" law）と呼びます。
]

#readeq[
  - #strong[意味]：抵抗力は速さに比例し、流体の密度によりません。そのうち3#sym.wj;分の1（$2 pi eta a U$）は圧力の差から、3#sym.wj;分の2（$4 pi eta a U$）は表面をこする粘性の応力から来ます（確認問題9.2）。
  - #strong[確かめ]：直径$d = 2 a$で書くと$F = 3 pi eta U d$で、#box[第8節]の$C_D = 24 slash "Re"$になります。
  - #strong[終端速度]：密度$rho_s$の球が密度$rho$の流体の中を沈むとき、重さから浮力を引いた$(4 pi a^3 slash 3) (rho_s - rho) g$と抵抗力がつり合う速さは$U = 2 (rho_s - rho) g a^2 slash (9 eta)$です。
]

#example("read-11",split:false,title: [霧の粒が落ちる速さ])[
  半径$a = 10$~μmの水滴（$rho_s = 1.0 times 10^3 "kg/m³"$）が、空気（$eta = 1.8 times 10^(-5)$~#box[Pa·s]）の中を落ちる終端速度は、空気の密度を無視して
  $ U = (2 rho_s g a^2) / (9 eta) = (2 times 1.0 times 10^3 times 9.81 times (1.0 times 10^(-5))^2) / (9 times 1.8 times 10^(-5)) "m/s" med approx 1.2 times 10^(-2) "m/s" $
  です。$"Re" med = 1.2 times 10^(-2) times 2.0 times 10^(-5) slash (1.5 times 10^(-5)) approx 1.6 times 10^(-2)$で、ストークスの抵抗法則が使えます。霧がなかなか落ちないのは、このためです。
]

#part[表面の薄い層]

#step(6, [境界層の厚さ])[
  $"Re" >> 1$の流れでも、壁で滑らない条件のために、壁のすぐ近くでは速さが0から外の流れの速さ$U$まで変わります。

  速さ$U$の一様な流れの中に、流れに平行な平らな板を置きます（図9.2）。板の前の縁から$x$だけ下流の点に流体が来るまでの時間は$x slash U$ほどです。

  そのあいだに、壁で生まれた速さのずれ（渦度）は、#box[第7節]の拡散で$sqrt(nu t)$の厚さに広がるので、粘性の影響が及ぶ層の厚さは
  $ delta tilde sqrt((nu x) / U) = x / sqrt("Re"_x), quad "Re"_x = (U x) / nu $
  です。板からの高さを$y$、層内の速さを$u$とします。運ばれる項と粘性の項
  $ u (partial u) / (partial x) tilde U^2 / x, quad nu (partial^2 u) / (partial y^2) tilde (nu U) / delta^2 $
  が同じ大きさになる条件からも出ます。詳しい計算では、層の中が層流のとき、速さが$U$の99%になる高さは$delta approx 5.0 sqrt(nu x slash U)$です（この巻では導きません）。
]

#definition(title: [定義　境界層])[
  レイノルズ数が大きい流れで、物体の表面のごく近くにある、粘性によって速さが0から外の流れの速さまで変わる薄い層を、#strong[境界層]（boundary layer）と呼びます。

  平らな板の上の境界層の厚さは$delta tilde sqrt(nu x slash U)$です。
]

#zu("9.2", fig92, [平らな板の上の境界層（厚さは大きくかいた）。速さは板の表面で0で、層のふちで外の流れの速さ$U$になる。下流へ4~倍進むと、厚さは2~倍になる。])

#step(7, [層の外は完全流体、層がはがれると渦])[
  境界層は薄いので、層を横切る向きの圧力の変化は小さく、層の中の圧力は、外の流れの圧力とほぼ同じです。

  層の外では粘性を無視できるので、外の流れは#box[第6節]のポテンシャル流で求められ、その圧力が層の中の流れを押します。

  円柱の後ろ半分のように、下流へ進むほど外の流れが遅くなり圧力が高くなるところでは、層の中の遅い流体が押し戻されます。

  壁の近くで流れが逆向きになると、境界層は表面からはがれて、物体の後ろに渦の多い領域ができます。

  後ろの圧力が前より低いまま回復しないので、物体は抵抗を受けます。#box[第6節]のダランベールのパラドックスは、こうして解けます。
]

#example("read-12",split:false,title: [模型の板の境界層])[
  長さ0.30~mの平らな板を、空気の中で5.0~#box[m/s]の流れに平行に置きます。後ろの縁では$"Re"_x = 5.0 times 0.30 slash (1.5 times 10^(-5)) = 1.0 times 10^5$で、境界層の厚さは
  $ delta approx 5.0 sqrt((1.5 times 10^(-5) times 0.30) / 5.0) "m" med approx 4.7 times 10^(-3) "m" $
  です。板の長さの1.6%ほどの、薄い層です。
]

#stuck[
  #qa(
    [ストークス方程式の解は、どうやって見つけたのですか。],
    [線形な式なので、基本の解を組み合わせます。$bold(S)$は、流体の中の1#sym.wj;点に力を加えたときの流れで、遠くで$1 slash r$で弱まります。$bold(D)$は、湧き出しと吸いこみを近づけて置いたポテンシャル流で、$1 slash r^3$で弱まります。滑らない条件を満たすように、2~つの係数を選びました。],
  )
  #qa(
    [球のまわりの流れでは、遠くで$1 slash r$ほどしか弱まらないのに、運ばれる項を無視してよいのですか。],
    [球の近くではよい近似ですが、$r$が$a slash "Re"$ほどより遠くでは、運ばれる項が粘性の項と同じ大きさになり、ストークス方程式は使えなくなります。ただ、球が受ける力は球の近くの流れで決まるので、$"Re" << 1$ならストークスの抵抗法則はよく成り立ちます。],
  )
]

#misread[
  「粘性率がとても小さい流体なら、境界層は無視できる」は誤りです。粘性率が小さいと境界層は薄くなりますが、なくなりはしません。

  薄くなるほど層の中の速度の勾配は大きくなり、壁をこする力も、流れが表面からはがれるかどうかも、この層で決まります。
]

#summary[管の流れは$w = G (a^2 - s^2) slash (4 eta)$、$"Re" << 1$の球の抵抗力は$6 pi eta a U$です。\ $"Re" >> 1$では粘性は厚さ$sqrt(nu x slash U)$の境界層で流速を変え、層がはがれて抵抗が生まれます。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  ポアズイユ流を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　流量の積分$Q = integral_0^a w thin 2 pi s dif s$を計算して、$Q = pi G a^4 slash (8 eta)$を確かめなさい。],
    [(2)　壁が流体をこする応力$eta |dif w slash upright(d) s|$（$s = a$）を求め、長さ$L$の管で、両端の圧力の差の力$pi a^2 (p_1 - p_2)$と、壁がこする力がつり合っていることを確かめなさい。],
    [(3)　血管の半径が10%小さくなると、同じ流量を流すのに必要な圧力の差は何倍になりますか。],
  )
]

#exercise("s9.2", [9.2])[
  ストークスの解を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　球面全体での積分$integral.surf n_i n_j dif S = (4 pi a^2 slash 3) delta_(i j)$（$delta_(i j)$は$i = j$なら1、ちがえば0で、境界層の厚さ$delta$とは別）を、#h(1.2pt)$sum_i n_i n_i = 1$と対称性から説明しなさい。],
    [(2)　（1）を使って、球が受ける力のうち、圧力によるものが$2 pi eta a U$、粘性の応力によるものが$4 pi eta a U$であることを示しなさい。],
    [(3)　直径40~μmの砂粒（密度$2.6 times 10^3 "kg/m³"$）が、水（$eta = 1.0 times 10^(-3)$~#box[Pa·s]）の中を沈む終端速度と、そのときのレイノルズ数を求めなさい。],
  )
]

#exercise("s9.3", [9.3])[
  境界層を調べます（厚さは$delta approx 5.0 sqrt(nu x slash U)$を使います。平らな板の境界層は、$"Re"_x$がおよそ$5 times 10^5$をこえるまで層流とします）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$delta slash x$がレイノルズ数$"Re"_x$でどう書けるかを示しなさい。],
    [(2)　長さ0.30~mの平らな板を水の流れに平行に置きます。流速が5.0~#box[m/s]のとき、前の縁から5.0~cmのところの境界層の厚さはいくらですか。],
    [(3)　流れの速さを4~倍にすると、同じ場所の境界層の厚さは何倍になりますか。],
    [(4)　円柱のまわりの流れで、境界層が前半分でははがれず、後ろ半分ではがれやすいのはなぜですか。外の流れの速さと圧力の変わり方から説明しなさい。],
  )
]

#deepdive[
  管の中の流れの法則は、1839~年にハーゲンが、1840~年代に医師のポアズイユが血管を調べるために細い管で実験して見つけました。

  球の抵抗法則は、1851~年にストークスが、空気の中で揺れる振り子が減衰するしくみを調べて導きました。

  ミリカンは、油滴が空気の中を落ちる速さにこの法則を使って、電気素量を測りました。境界層の考え方は、1904~年にプラントルが示し、流体力学を、完全流体の理論と実験の両方につなぎました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ポアズイユ流の速さの分布と流量を導ける], [ステップ1・2、定義（ポアズイユ流）、図9.1、式を読む（1~つめ）、#study-ref("read-10")[解説例「注射針の圧力」]、確認問題9.1]),
  ([ストークスの解を確かめ、抵抗力$6 pi eta a U$を導ける], [ステップ3〜5、定義（ストークスの抵抗法則）、式を読む（2~つめ）、#study-ref("read-11")[解説例「霧の粒が落ちる速さ」]、手が止まりやすいところ、確認問題9.2]),
  ([境界層の厚さを見積もり、流れがはがれるしくみを説明できる], [ステップ6・7、定義（境界層）、図9.2、#study-ref("read-12")[解説例「模型の板の境界層」]、よくある誤解、確認問題9.3]),
)

#nextsec([第10節　乱流])[
  レイノルズ数がさらに大きくなると、流れは時間とともに不規則にゆらぐようになります。大きな渦が小さな渦に分かれていく流れのエネルギーの流れを、次元解析で調べます。
]
]
