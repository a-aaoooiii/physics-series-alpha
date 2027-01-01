#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：(a) 1つの基準振動のエネルギーの段（間隔 ω_k、いちばん下は零点エネルギー ω_k/2）。
// a_k† は1段上げ、a_k は1段下げる。(b) ちがう基準振動の段（ω1:ω2:ω3 = 1:1.6:2.3）。零点は赤の破線。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sy = 0.8
  // (a)
  line((0, 0), (0, 4.7 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 4.75 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((-0.06, 0), (0.06, 0), stroke: 0.5pt + c.sub)
  content((-0.12, 0), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$0$])
  for n in range(0, 4) {
    let yv = (n + 0.5) * sy
    line((0.5, yv), (2.6, yv), stroke: if n == 0 { (paint: c.red, thickness: 1.3pt, dash: "dashed") } else { 1.3pt + c.blue })
    content((2.7, yv), anchor: "west", lab(size: 7.5pt)[$n_(bold(k)) = #n$])
    content((-0.12, yv), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#if n == 0 [$omega_(bold(k)) slash 2$] else [$(#n + 1 slash 2) omega_(bold(k))$]])
    line((-0.06, yv), (0.06, yv), stroke: 0.5pt + c.sub)
  }
  arr((1.1, 1.5 * sy + 0.06), (1.1, 2.5 * sy - 0.06), color: c.orange, w: 1.1pt, s: 0.5)
  content((1.0, 2.0 * sy), anchor: "east", lab(size: 7.5pt, fill: c.orange)[$hat(a)_(bold(k))^dagger$])
  arr((1.9, 2.5 * sy - 0.06), (1.9, 1.5 * sy + 0.06), color: c.green, w: 1.1pt, s: 0.5)
  content((2.0, 2.0 * sy), anchor: "west", lab(size: 7.5pt, fill: c.green)[$hat(a)_(bold(k))$])
  line((3.85, 2.5 * sy), (3.85, 3.5 * sy), stroke: 0.6pt + c.ink)
  line((3.77, 2.5 * sy), (3.93, 2.5 * sy), stroke: 0.6pt + c.ink)
  line((3.77, 3.5 * sy), (3.93, 3.5 * sy), stroke: 0.6pt + c.ink)
  content((3.98, 3.0 * sy), anchor: "west", lab(size: 7.5pt)[$omega_(bold(k))$])
  content((1.9, -0.45), anchor: "north", lab(size: 8.5pt)[(a)])
  // (b)
  let ox = 5.7
  let ws = (1.0, 1.6, 2.3)
  let names = ([$bold(k)_1$], [$bold(k)_2$], [$bold(k)_3$])
  line((ox, 0), (ox, 4.7 * sy), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox, 4.75 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  line((ox - 0.06, 0), (ox + 0.06, 0), stroke: 0.5pt + c.sub)
  content((ox - 0.12, 0), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$0$])
  for (i, w) in ws.enumerate() {
    let x0 = ox + 0.4 + i * 1.45
    let n = 0
    while (n + 0.5) * w <= 4.5 {
      let yv = (n + 0.5) * w * sy
      line((x0, yv), (x0 + 1.05, yv), stroke: if n == 0 { (paint: c.red, thickness: 1.3pt, dash: "dashed") } else { 1.3pt + c.blue })
      n += 1
    }
    content((x0 + 0.52, -0.08), anchor: "north", lab(size: 8pt)[#names.at(i)])
  }
  content((ox + 4.45, 0.5 * 2.3 * sy), anchor: "west", lab(size: 7.5pt, fill: c.red)[零点エネルギー])
  content((ox + 2.6, -0.45), anchor: "north", lab(size: 8.5pt)[(b)])
})

// 図3.2：零点エネルギーの密度 E0/V = k_max^4/(16π²)（ħc k_max を eV で、E0/V を #box[eV/m³] で、両対数）。
// 傾き4の直線。1 eV、1 MeV（確認問題3.3）、プランクエネルギー 1.2×10^28 eV の点と、
// 観測される暗黒エネルギーの密度約3.3×10^9 #box[eV/m³]（破線）。交点は約 8×10^-3 eV、プランクでは約10^120倍。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.28
  let sy = 0.04
  let X(l) = (l + 7.5) * sx
  let Y(l) = l * sy
  let f(l) = 4 * l + 17.916
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (X(29) + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, Y(135) + 0.3), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(29) + 0.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$ℏ c k_"max"$ \ (eV)])
  content((0, Y(135) + 0.35), anchor: "south", lab(size: 8pt, fill: c.sub)[$E_0 slash V$ (#box[eV/m³])])
  for l in (0, 10, 20) {
    line((X(l), -0.06), (X(l), 0.06), stroke: st)
    content((X(l), -0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub)[$10^#l$])
  }
  for l in (0, 40, 80, 120) {
    line((-0.06, Y(l)), (0.06, Y(l)), stroke: st)
    content((-0.12, Y(l)), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$10^#l$])
  }
  line((X(-3), Y(f(-3))), (X(29), Y(f(29))), stroke: 1.2pt + c.blue)
  line((0, Y(9.52)), (X(29), Y(9.52)), stroke: (paint: c.orange, thickness: 1pt, dash: "dashed"))
  content((X(15), Y(9.52) + 0.1), anchor: "south", align(center, lab(size: 7.5pt, fill: c.orange)[観測される暗黒エネルギーの密度 \ （約$3 times 10^9$~#box[eV/m³]）]))
  for (l, t, an) in ((0, [1 eV], "nw"), (6, [1 MeV（確認問題3.3）], "se"), (28.09, [プランクエネルギー], "w")) {
    circle((X(l), Y(f(l))), radius: 0.07, fill: c.blue, stroke: none)
    if an == "se" {
      content((X(l) + 0.15, Y(f(l)) - 0.05), anchor: "north-west", lab(size: 7.5pt)[#t])
    } else if an == "nw" {
      content((X(l) - 0.1, Y(f(l)) + 0.1), anchor: "south-east", lab(size: 7.5pt)[#t])
    } else {
      content((X(l) - 0.12, Y(f(l)) + 0.1), anchor: "south-east", lab(size: 7.5pt)[#t])
    }
  }
  circle((X(-2.1), Y(9.52)), radius: 0.07, fill: c.orange, stroke: none)
  arr((X(28.09) + 0.25, Y(9.52) + 0.05), (X(28.09) + 0.25, Y(f(28.09)) - 0.05), color: c.red, w: 0.9pt, s: 0.45)
  arr((X(28.09) + 0.25, Y(f(28.09)) - 0.05), (X(28.09) + 0.25, Y(9.52) + 0.05), color: c.red, w: 0.9pt, s: 0.45)
  content((X(28.09) + 0.35, Y(70)), anchor: "west", lab(size: 7.5pt, fill: c.red)[約$10^120$~倍])
})

#opener(no: 3, title: [スカラー場の量子化], subtitle: [基準振動を量子力学の振動子にすると、場が演算子になる])

#goals(time: [80〜100#sym.wj;分],
  [場と正準運動量に交換関係$[hat(phi)(bold(x)), hat(pi)(bold(y))] = ii delta^3 (bold(x) - bold(y))$を課し（#strong[場の量子化]）、複素振幅を生成消滅演算子に置きかえられる],
  [$[hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = delta_(bold(k) bold(k)')$から場の交換関係を導き、ハミルトニアンが$sum_(bold(k)) omega_(bold(k)) (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + 1 slash 2)$になることを示せる],
  [場の演算子の時間発展を求め、負の振動数の部分の意味と、零点エネルギーが無限大になる問題を説明できる],
)

#prereq[#box[第2節]（場の基準振動と複素振幅）、#box[第40巻]#sym.wj;#box[第7〜9節]（正準交換関係、ハイゼンベルク描像、生成消滅演算子）、#box[第10巻]#sym.wj;#box[第3・8節]（複素フーリエ級数、デルタ関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第2節]で、場は独立な調和振動子の集まりだとわかりました。量子力学では、調和振動子のエネルギーは間隔$omega$の段に分かれ、段を上げ下げする生成消滅演算子があります。

この節では、場の基準振動を1つずつ量子化します。各点での場の値は演算子になり、場のエネルギーは各振動子のとびとびのエネルギーの和になります。

次の節で、この「とびとびの量」が粒子そのものであることを見ます。

#recall(src: [#box[第2節]、#box[第40巻]#sym.wj;#box[第7〜9節]、#box[第10巻]#sym.wj;#box[第3・8節]])[
  - 場の基準振動（#box[第2節]）：箱の中の場は、複素振幅$alpha_(bold(k))$（時刻0の値）を使って
    $ phi(bold(x), t) = sum_(bold(k)) 1 / sqrt(2 omega_(bold(k)) V) (alpha_(bold(k)) ee^(ii (bold(k) dot bold(x) - omega_(bold(k)) t)) + alpha_(bold(k))^* ee^(-ii (bold(k) dot bold(x) - omega_(bold(k)) t))) $
    と書け、エネルギーは$H = sum_(bold(k)) omega_(bold(k)) abs(alpha_(bold(k)))^2$でした（$omega_(bold(k)) = sqrt(k^2 + m^2)$）。
  - 正準交換関係（#box[第40巻]#sym.wj;#box[第7節]）：$ℏ = 1$で、座標と運動量は次を満たします。
    $ [hat(q)_i, hat(p)_j] = ii delta_(i j), quad [hat(q)_i, hat(q)_j] = [hat(p)_i, hat(p)_j] = 0 $
  - ハイゼンベルク描像（#box[第40巻]#sym.wj;#box[第8節]）：演算子は$dif hat(A) slash upright(d) t = ii [hat(H), hat(A)]$にしたがって時間とともに変わります。
  - 生成消滅演算子（#box[第40巻]#sym.wj;#box[第9節]）：$m = ℏ = 1$で$hat(a) = (omega hat(q) + ii hat(p)) slash sqrt(2 omega)$とおくと、$[hat(a), hat(a)^dagger] = 1$、$hat(H) = omega (hat(a)^dagger hat(a) + 1 slash 2)$で、$hat(a)^dagger$はエネルギーを$omega$上げ、$hat(a)$は下げます。
  - デルタ関数（#box[第10巻]#sym.wj;#box[第8節]）：$integral f(y) delta(x - y) dif y = f(x)$となるものです。周期$L$の関数の複素フーリエ級数（#box[第10巻]#sym.wj;#box[第3節]）に係数の積分を入れると、$f(x)$が左の式の左辺と$f(y)$の積の積分になるので、1~周期の中で左の式が成り立ちます。$delta^3$は3~つの向きのデルタ関数の積で、3~次元の箱では右の式です。
    $ 1 / L sum_n ee^(2 pi ii n (x - y) slash L) = delta(x - y), quad 1 / V sum_(bold(k)) ee^(ii bold(k) dot (bold(x) - bold(y))) = delta^3 (bold(x) - bold(y)) $
]

#part[場の交換関係]

#step(1, [振動子の番号から空間の座標へ])[
  思い出その式の番号$i$、$j$を、振動子の番号と読みます（#box[第40巻]では$x$、$y$、$z$の向き）。

  場では、番号$j$が場所$bold(x)$になり、和$sum_j$が積分$integral dif^3 x$になります。そこで、場$hat(phi)(bold(x))$と、その正準運動量$hat(pi)(bold(x))$（古典的には$pi = dot(phi)$）の交換関係を、同じ時刻で
  $ [hat(phi)(bold(x)), hat(pi)(bold(y))] = ii delta^3 (bold(x) - bold(y)), quad [hat(phi)(bold(x)), hat(phi)(bold(y))] = [hat(pi)(bold(x)), hat(pi)(bold(y))] = 0 $
  とします。$delta_(i j)$が$delta^3 (bold(x) - bold(y))$にかわったのは、#h(1.2pt)$sum_j delta_(i j) = 1$が$integral delta^3 (bold(x) - bold(y)) dif^3 y = 1$にかわるからです。
]

#definition(title: [定義　場の量子化])[
  場$phi$とその正準運動量$pi$を演算子とし、同じ時刻でステップ1の交換関係を課すことを、#strong[場の量子化]（field quantization）と呼びます。
]

#step(2, [複素振幅を生成消滅演算子にする])[
  #box[第2節]の展開で$t = 0$とおき、複素振幅$alpha_(bold(k))$を演算子$hat(a)_(bold(k))$に、$alpha_(bold(k))^*$を$hat(a)_(bold(k))^dagger$にかえて
  $ hat(phi)(bold(x)) = sum_(bold(k)) 1 / sqrt(2 omega_(bold(k)) V) (hat(a)_(bold(k)) ee^(ii bold(k) dot bold(x)) + hat(a)_(bold(k))^dagger ee^(-ii bold(k) dot bold(x))), quad hat(pi)(bold(x)) = sum_(bold(k)) (-ii) sqrt(omega_(bold(k)) / (2 V)) (hat(a)_(bold(k)) ee^(ii bold(k) dot bold(x)) - hat(a)_(bold(k))^dagger ee^(-ii bold(k) dot bold(x))) $
  とします（$hat(pi)$は#box[第2節]の$dot(phi)$の$t = 0$の値）。基準振動ごとに独立な振動子なので
  $ [hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = delta_(bold(k) bold(k)'), quad [hat(a)_(bold(k)), hat(a)_(bold(k)')] = [hat(a)_(bold(k))^dagger, hat(a)_(bold(k)')^dagger] = 0 $
  と置きます。逆に、$hat(a)_(bold(k))$を$hat(phi)$と$hat(pi)$で書くと（確認問題3.2(3)）、ステップ1の交換関係からこの式が出ます。
]

#step(3, [場と正準運動量の交換子を求める])[
  $[hat(phi)(bold(x)), hat(pi)(bold(y))]$を計算します。0でないのは$hat(a)_(bold(k))$と$hat(a)_(bold(k))^dagger$の組だけで、$[hat(a)_(bold(k)), hat(a)_(bold(k))^dagger] = 1$、$[hat(a)_(bold(k))^dagger, hat(a)_(bold(k))] = -1$なので
  $ [hat(phi)(bold(x)), hat(pi)(bold(y))] = sum_(bold(k)) (-ii) / (2 V) (-ee^(ii bold(k) dot (bold(x) - bold(y))) - ee^(-ii bold(k) dot (bold(x) - bold(y)))) = ii / V sum_(bold(k)) ee^(ii bold(k) dot (bold(x) - bold(y))) $
  です（#h(1.2pt)$sqrt(omega_(bold(k))) slash sqrt(omega_(bold(k))) = 1$。2~つめの項は、和の$bold(k)$を$-bold(k)$と付けかえると1~つめと同じ）。思い出そうの式から、これは$ii delta^3 (bold(x) - bold(y))$です。

  $[hat(phi), hat(phi)]$と$[hat(pi), hat(pi)]$が0になることも、同じように確かめられます（$[hat(phi), hat(phi)]$は確認問題3.2(2)）。
]

#part[ハミルトニアンと時間発展]

#step(4, [ハミルトニアン])[
  古典的なエネルギー$H = sum_(bold(k)) omega_(bold(k)) alpha_(bold(k))^* alpha_(bold(k))$では、$alpha_(bold(k))^* alpha_(bold(k))$と$alpha_(bold(k)) alpha_(bold(k))^*$は同じものでした。生成消滅演算子では、積の順序を逆にすると値が変わります。場で書いたエネルギーの積分にステップ2の展開を入れ、演算子のまま計算すると、2通りの積が同じ係数で現れます。確認問題3.3(1)で計算するように、
  $ hat(H) = sum_(bold(k)) omega_(bold(k)) / 2 (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + hat(a)_(bold(k)) hat(a)_(bold(k))^dagger) = sum_(bold(k)) omega_(bold(k)) (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + 1 / 2) $
  です。2~つめの等号では$hat(a)_(bold(k)) hat(a)_(bold(k))^dagger = hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + 1$を使いました。
]

#theorem(title: [定理　スカラー場のハミルトニアン])[
  量子化したスカラー場のハミルトニアンは
  $ hat(H) = sum_(bold(k)) omega_(bold(k)) (hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + 1 / 2) $
  で、生成消滅演算子との交換関係は
  $ [hat(H), hat(a)_(bold(k))^dagger] = omega_(bold(k)) hat(a)_(bold(k))^dagger, quad [hat(H), hat(a)_(bold(k))] = -omega_(bold(k)) hat(a)_(bold(k)) $
  です。各基準振動のエネルギーは、$(n_(bold(k)) + 1 slash 2) omega_(bold(k))$（$n_(bold(k)) = 0, 1, 2, dots$）の段に分かれます（図3.1）。
]


#zu("3.1", fig31, [(a) 1~つの基準振動$bold(k)$のエネルギーの段。間隔は$omega_(bold(k))$で、いちばん下は零点エネルギー$omega_(bold(k)) slash 2$（赤の破線）。$hat(a)_(bold(k))^dagger$は1段上げ、$hat(a)_(bold(k))$は1段下げる。(b)ちがう基準振動の段（$omega_1 : omega_2 : omega_3 = 1 : 1.6 : 2.3$）。場の状態は、各基準振動の段の位置$n_(bold(k))$の組で決まり、エネルギーは足し算になる。])

#step(5, [場の演算子の時間発展])[
  ハイゼンベルク描像で、$dif hat(a)_(bold(k)) slash upright(d) t = ii [hat(H), hat(a)_(bold(k))] = -ii omega_(bold(k)) hat(a)_(bold(k))$なので、$hat(a)_(bold(k)) (t) = hat(a)_(bold(k)) ee^(-ii omega_(bold(k)) t)$、$hat(a)_(bold(k))^dagger (t) = hat(a)_(bold(k))^dagger ee^(ii omega_(bold(k)) t)$です。したがって
  $ hat(phi)(bold(x), t) = sum_(bold(k)) 1 / sqrt(2 omega_(bold(k)) V) (hat(a)_(bold(k)) ee^(ii (bold(k) dot bold(x) - omega_(bold(k)) t)) + hat(a)_(bold(k))^dagger ee^(-ii (bold(k) dot bold(x) - omega_(bold(k)) t))) $
  で、各項はクライン-ゴルドン方程式の平面波の解です。
]

#readeq[
  - #strong[負の振動数の部分]：$ee^(ii omega_(bold(k)) t)$の項には生成演算子$hat(a)_(bold(k))^dagger$がつき、エネルギーを$omega_(bold(k))$上げます。#box[第50巻]で困った「負のエネルギーの解」は、場の量子論では、正のエネルギーの量子を作る部分として現れます。
  - #strong[確かめ]：$hat(phi)$はエルミートです（$hat(a)_(bold(k))$の項のエルミート共役が$hat(a)_(bold(k))^dagger$の項）。実数の古典的な場に対応する演算子として、ふさわしい性質です。
]


#part[零点エネルギー]

#step(6, [真空のエネルギーを基準に取る])[
  すべての$n_(bold(k))$が0の状態のエネルギーは$E_0 = sum_(bold(k)) omega_(bold(k)) slash 2$です。基準振動は無限に多く、$omega_(bold(k))$は$k$とともに大きくなるので、和は無限大です。

  ただし、重力を考えないかぎり、実験で測れるのはエネルギーの差だけなので、定数$E_0$を差し引いて
  $ hat(H) = sum_(bold(k)) omega_(bold(k)) hat(a)_(bold(k))^dagger hat(a)_(bold(k)) $
  と書きなおします。これは、演算子の積を、生成演算子が消滅演算子の左に来る順に並べることにあたります。
]

#example("read-3",split:false,title: [零点エネルギーの密度の見積もり])[
  質量のない場（$omega_(bold(k)) = k$）で、$k$が$k_"max"$より小さい基準振動だけを足すと、波数の小さな範囲$dif^3 k$の中の基準振動の数は$V dif^3 k slash (2 pi)^3$なので（#box[第2節]の#study-ref("read-2")[解説例「箱の中の基準振動の数」]）
  $ E_0 / V = integral_(k < k_"max") (dif^3 k) / (2 pi)^3 k / 2 = 1 / (2 pi)^3 integral_0^(k_"max") 4 pi k^2 dif k thin k / 2 = k_"max"^4 / (16 pi^2) $
  です。$ℏ c k_"max" = 1$~eVなら、SIに戻して
  $ E_0 / V = (1 "eV")^4 / (16 pi^2 (ℏ c)^3) = 1 / (158 times (1.973 times 10^(-7) "m")^3) "eV" approx 8.2 times 10^17 space "eV/m"^3 $
  です（約0.13~#box[J/m³]）。$k_"max"$を大きくすると、4#sym.wj;乗で大きくなります（図3.2）。
]

#zu("3.2", fig32, [零点エネルギーの密度$E_0 slash V = k_"max"^4 slash (16 pi^2)$（両対数）。$k_"max"$を10~倍にすると、$10^4$~倍になる。破線と交わるのは$ℏ c k_"max" approx 0.008$~eVのところ。$ℏ c k_"max"$をプランクエネルギー（約$1.2 times 10^28$~eV）までとると、観測される暗黒エネルギーの密度の約$10^120$~倍になる（どちらも深追い注意で説明する）。])

#stuck[
  #qa(
    [ステップ3で、和の2~つめの項を、$bold(k)$を$-bold(k)$と付けかえて1~つめにそろえてよいのは、なぜですか。],
    [和は許されるすべての$bold(k)$についてとり、その集まりは$bold(k)$を$-bold(k)$にかえても同じだからです。$omega_(bold(k))$も$k = abs(bold(k))$だけで決まるので、付けかえても変わりません。],
  )
]

#misread[
  「場を量子化すると、場の値$phi(bold(x))$がとびとびになる」というのは誤りです。とびとびになるのは、各基準振動のエネルギー、つまり段の位置$n_(bold(k))$です。

  1~つの振動子でも、エネルギーはとびとびですが、位置$q$はとびとびではありませんでした。場の値は、この$q$にあたります。
]

#summary[場と正準運動量に交換関係を課すと、複素振幅が生成消滅演算子になります。\ ハミルトニアンは$sum omega_(bold(k)) (hat(a)^dagger hat(a) + 1 slash 2)$で、零点エネルギーは差し引きます。]

#exercise("E3-0", [箱全体で平均した場],kind:[例題])[
$ℏ=c=1$とし、周期境界条件を課した体積$V=L^3$の箱で、質量$m>0$の自由な実スカラー場を考えます。時刻0で$F=V^(-1) integral_V hat(phi) dif^3 x$とします。

真空での$F$の分散を求め、1辺を2~倍にしたときの変化を答えてください。
]

#part[確認問題]

#exercise("s3.1", [3.1])[
  1~つの振動子に戻って確かめます（$m = ℏ = 1$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$hat(a) = (omega hat(q) + ii hat(p)) slash sqrt(2 omega)$と$[hat(q), hat(p)] = ii$から、$[hat(a), hat(a)^dagger] = 1$を示しなさい。],
    [(2)　$hat(H) = omega (hat(a)^dagger hat(a) + 1 slash 2)$について、$[hat(H), hat(a)^dagger] = omega hat(a)^dagger$を示し、$hat(a)^dagger$がエネルギーを$omega$上げることを説明しなさい。],
    [(3)　ハイゼンベルク描像で$hat(a)(t) = hat(a) ee^(-ii omega t)$となることを示しなさい。また、$hat(a)^dagger (t)$を書き、負の振動数$ee^(ii omega t)$で変わる演算子がエネルギーを上げるか下げるかを答えなさい。],
  )
]

#exercise("s3.2", [3.2])[
  場の交換関係を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ3の計算を、$[hat(a)_(bold(k)), hat(a)_(bold(k)')^dagger] = delta_(bold(k) bold(k)')$から1#sym.wj;行ずつたどりなさい。],
    [(2)　$[hat(phi)(bold(x)), hat(phi)(bold(y))] = 0$を示しなさい。],
    [(3)　$hat(a)_(bold(k)) = (1 slash sqrt(V)) integral ee^(-ii bold(k) dot bold(x)) (sqrt(omega_(bold(k)) slash 2) thin hat(phi)(bold(x)) + ii hat(pi)(bold(x)) slash sqrt(2 omega_(bold(k)))) dif^3 x$となることを、ステップ2の展開を入れて確かめなさい。],
  )
]

#exercise("s3.3", [3.3])[
  ハミルトニアンと零点エネルギーを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ2の$hat(phi)$、$hat(pi)$を$integral ((1 slash 2) hat(pi)^2 + (1 slash 2) (nabla hat(phi))^2 + (1 slash 2) m^2 hat(phi)^2) dif^3 x$に入れると、$hat(a)_(bold(k)) hat(a)_(-bold(k))$と$hat(a)_(bold(k))^dagger hat(a)_(-bold(k))^dagger$の項は打ち消し合い、$sum (omega_(bold(k)) slash 2)(hat(a)_(bold(k))^dagger hat(a)_(bold(k)) + hat(a)_(bold(k)) hat(a)_(bold(k))^dagger)$が残ることを示しなさい。],
    [(2)　$ℏ c k_"max" = 1$~MeVのとき、零点エネルギーの密度を#box[eV/m³]で求めなさい。自然単位系では$E_0 slash V = k_"max"^4 slash (16 pi^2)$です。],
    [(3)　1辺1.0~cmの箱で、$ℏ c k_"max" = 1.0$~eVまでの零点エネルギーの合計を求め、この箱の基準振動の数$2.2 times 10^12$に、平均の$omega_(bold(k)) slash 2$をかけたものとくらべなさい（$k < k_"max"$の球の中で、$k$の平均は$(3 slash 4) k_"max"$）。],
  )
]

#deepdive[
  零点エネルギーそのものは差し引けますが、その「差」は測れます。1948年、カシミールは、向かい合った2枚の金属板のあいだでは許される電磁場の基準振動が変わり、零点エネルギーの差から、板が引き合う力が生まれることを示しました（カシミール効果）。

  単位面積あたりの力は$pi^2 ℏ c slash (240 d^4)$（$d$は板の間隔）で、1990年代の終わりから、実験で確かめられています。

  また、零点エネルギーが重力にどう影響するかは未解決です。$ℏ c k_"max"$を重力の量子効果が無視できなくなるプランクエネルギー（#h(1.2pt)$sqrt(ℏ c^5 slash G) approx 1.2 times 10^28$~eV）までとると、宇宙の膨張を加速させている暗黒エネルギーの、観測から見積もった密度（約$3 times 10^9$~#box[eV/m³]）の約$10^120$~倍になります（図3.2、#box[第58巻]#sym.wj;#box[第12節]「暗黒物質と暗黒エネルギー」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([場と正準運動量に交換関係を課し、複素振幅を生成消滅演算子に置きかえられる], [ステップ1・2、定義（場の量子化）、確認問題3.1(1)(2)]),
  ([場の交換関係を導き、ハミルトニアンが$sum omega_(bold(k)) (hat(a)^dagger hat(a) + 1 slash 2)$になることを示せる], [ステップ3・4、定理、図3.1、手が止まりやすいところ、確認問題3.2・3.3(1)]),
  ([場の演算子の時間発展と、負の振動数の部分の意味と、零点エネルギーの問題を説明できる], [ステップ5・6、式を読む、#study-ref("read-3")[解説例「零点エネルギーの密度の見積もり」]、図3.2、よくある誤解、確認問題3.1(3)・3.3(2)(3)]),
)

#nextsec([第4節　フォック空間])[
  何も励起されていない状態（真空）に生成演算子をかけていくと、運動量とエネルギーの決まった量子が1~つずつ増えていきます。この量子が、粒子そのものです。
]
]
