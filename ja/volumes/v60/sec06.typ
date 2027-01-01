#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：力のない1~次元の運動の位置と速度の平面（相空間）。はじめ正方形（x ∈ [0, 1]、v ∈ [0.5, 1.5]）に
// ちらばった粒子は、速い粒子ほど遠くへ進むので、平行四辺形にずれる（x → x + v t、t = 1.2）。面積は変わらない。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (4.6 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 2.0 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.6 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.0 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$v$])
  let t = 1.2
  rect((0.2 * s, 0.5 * s), (1.2 * s, 1.5 * s), fill: rgb("#dce8f6"), stroke: (paint: c.blue, thickness: 0.9pt))
  line(((0.2 + 0.5 * t) * s, 0.5 * s), ((1.2 + 0.5 * t) * s, 0.5 * s), ((1.2 + 1.5 * t) * s, 1.5 * s), ((0.2 + 1.5 * t) * s, 1.5 * s), close: true, fill: rgb("#f9e3d2"), stroke: (paint: c.orange, thickness: 0.9pt))
  content((0.7 * s, 1.62 * s), anchor: "south", lab(size: 8pt, fill: c.blue)[時刻 0])
  content(((0.7 + 1.5 * t) * s, 1.62 * s), anchor: "south", lab(size: 8pt, fill: c.orange)[時刻$t$])
  line((1.25 * s, 1.0 * s), (2.0 * s, 1.0 * s), stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
})

// 図6.2：マクスウェル分布 F0(v)（v を熱運動の速さ v_t で測る）と、波の位相速度 u = ω/k（ここでは 2.5 v_t）。
// 共鳴する粒子（v ≈ u）は分布のすそにいて、そこでは F0 の傾きが負。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.9
  let sy = 5.0
  xy-axes(x0: -3.5, x1: 3.8, y0: 0, y1: 0.45, sx: sx, sy: sy, xt: (-2, 2), yt: (), xl: [$v slash v_"t"$], yl: [$F_0 (v)$])
  fplot(x => calc.exp(-x * x / 2) / calc.sqrt(2 * calc.pi), -3.5, 3.8, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  let u = 2.5
  line((u * sx, 0), (u * sx, 0.33 * sy), stroke: (paint: c.red, thickness: 0.8pt, dash: "dashed"))
  content((u * sx, 0.34 * sy), anchor: "south", lab(size: 8pt, fill: c.red)[$v = omega slash k$])
  let y0 = calc.exp(-u * u / 2) / calc.sqrt(2 * calc.pi)
  let sl = -u * y0
  line(((u - 0.8) * sx, (y0 - 0.8 * sl) * sy), ((u + 0.2) * sx, (y0 + 0.2 * sl) * sy), stroke: (paint: c.orange, thickness: 1pt))
  content(((u + 0.55) * sx, (y0 + 0.08) * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[傾きは負])
})

#opener(no: 6, title: [ブラソフ方程式], subtitle: [粒子の速度のばらつきまでふくめて、分布の変化を追う])

#goals(time: [90〜110分],
  [相空間で粒子数が保存され、ローレンツ力のもとで相空間の流れが縮まないことから、分布関数が従う#strong[ブラソフ方程式]を導ける],
  [エネルギーだけの関数がブラソフ方程式の定常な解になることを示し、#box[第1節]のボルツマン分布と、流体の連続の式が、ブラソフ方程式から出てくることを説明できる],
  [ブラソフ方程式とガウスの法則を1#sym.wj;次まで書いて、静電的な電子の波の分散関係を導き、冷たいプラズマの振動と、#box[第2節]の$gamma = 3$を確かめられる],
)

#prereq[#box[第1・2節]（デバイ遮蔽、プラズマ角振動数）、#box[第14巻第3・6節]（相空間、リウヴィルの定理）、#box[第36巻第1・7節]（カノニカル分布、マクスウェル分布）、#box[第59巻第1節]（流体の連続の式）、#box[第17巻第6節]（ガウスの法則の微分形）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第2節]と#box[第5節]では、プラズマを流体として扱い、各点の粒子の平均の速度と圧力だけを使いました。

けれども、プラズマの粒子の速度はばらついていて、#box[第2節]の熱運動の係数$gamma$のように、そのばらつきが結果に入ってくることがあります。

また、デバイ球の中の粒子の数がとても多いプラズマでは、1~つの粒子がほかの1~つの粒子と近づいてぶつかることはまれで、粒子はたくさんの粒子がつくるならした電場と磁場の中を動きます（#box[第1節]）。

この節では、粒子の位置と速度の分布そのものを未知の関数にして、衝突のないプラズマの基本の方程式を立てます。

次の#box[第7節]では、この方程式から、衝突がなくても波が弱まるしくみを導きます。

#recall(src: [#box[第1・2節]、#box[第14巻第3・6節]、#box[第36巻第1・7節]、#box[第59巻第1節]、#box[第17巻第6節]])[
  - 相空間とリウヴィルの定理（#box[第14巻第3・6節]）：位置と運動量をあわせた空間を相空間と呼びました。正準方程式に従う運動では、相空間の点の集まりは形を変えながら運ばれますが、その体積は変わりません。
  - カノニカル分布とマクスウェル分布（#box[第36巻第1・7節]）：温度$T$の熱平衡では、エネルギー$E$の状態の確率はボルツマン因子$ee^(-E slash (k_"B" T))$に比例します。質量$m$の粒子の速度の1~つの成分$v$の分布は、平均0、分散$k_"B" T slash m$のガウス分布$sqrt(m slash (2 pi k_"B" T)) ee^(-m v^2 slash (2 k_"B" T))$です。
  - 流体の連続の式（#box[第59巻第1節]）：流れの速度を$bold(u)$、粒子の数の密度を$n$とすると、粒子の数が保存されることから、#h(1.2pt)$partial n slash partial t + nabla dot (n bold(u)) = 0$が成り立ちます。
  - デバイ遮蔽とプラズマ角振動数（#box[第1・2節]）：デバイ球の中の粒子の数$N_"D"$が1よりずっと大きいとき、電離した気体はプラズマとしてふるまいます。電子のプラズマ角振動数は$omega_"p" = sqrt(n_0 e^2 slash (epsilon_0 m))$です（ステップ7からは、$m$は電子の質量です）。
  - ガウスの法則の微分形（#box[第17巻第6節]）：$nabla dot bold(E) = rho slash epsilon_0$。
]

#part[分布関数と、その方程式]

#step(1, [分布関数])[
  位置$bold(r)$と速度$bold(v)$をあわせた6~次元の空間を考えます（#box[第14巻]の相空間で、運動量の代わりに速度を使ったものです）。

  時刻$t$に、位置が$bold(r)$の近くの$dif^3 r$、速度が$bold(v)$の近くの$dif^3 v$にある粒子の数を
  $ f(bold(r), bold(v), t) thin dif^3 r thin dif^3 v $
  と書き、$f$を分布関数と呼びます。速度で積分すると、数密度と平均速度は
  $ n(bold(r), t) = integral f thin dif^3 v, quad bold(u)(bold(r), t) = 1 / n integral bold(v) f thin dif^3 v $
  です。たとえば、一様な温度$T$の熱平衡では、$f$は数の密度$n_0$とマクスウェル分布の積です。
]

#step(2, [相空間の中の連続の式])[
  1~つの粒子は、相空間の中を、位置の変わる速さ$dif bold(r) slash upright(d) t = bold(v)$と、速度の変わる速さ（加速度）$dif bold(v) slash upright(d) t = bold(a)$で動きます。

  電荷$q$、質量$m$の粒子では$bold(a) = (q slash m) (bold(E) + bold(v) times bold(B))$です。粒子は、衝突しなければ、相空間の中を消えたり現れたりせずに流れていくので、#box[第59巻]の流体の連続の式を6~次元に広げた
  $ (partial f) / (partial t) + nabla_(bold(r)) dot (f bold(v)) + nabla_(bold(v)) dot (f bold(a)) = 0 $
  が成り立ちます。#h(1.2pt)$nabla_(bold(r))$は位置での微分、#h(1.2pt)$nabla_(bold(v))$は速度での微分（#h(1.2pt)$partial slash partial v_x$など）です。
]

#step(3, [相空間の流れは縮まない])[
  ステップ2の式の微分を、積の微分で展開すると
  $ (partial f) / (partial t) + bold(v) dot nabla_(bold(r)) f + bold(a) dot nabla_(bold(v)) f + f (nabla_(bold(r)) dot bold(v) + nabla_(bold(v)) dot bold(a)) = 0 $
  です。かっこの中は、相空間の流れの「発散」です。1~つめの$nabla_(bold(r)) dot bold(v)$は、$bold(v)$が位置とは別の変数なので0です。

  2~つめは、$bold(E)$が速度によらず、$(bold(v) times bold(B))_x = v_y B_z - v_z B_y$が$v_x$をふくまない（$y$・$z$#sym.wj;成分も同じ）ので
  $ nabla_(bold(v)) dot bold(a) = q / m (partial (v_y B_z - v_z B_y)) / (partial v_x) + dots = 0 $
  です。相空間の流れは縮まず、点の集まりの体積は変わりません。#box[第14巻]のリウヴィルの定理と同じ性質です（図6.1）。
]

#zu("6.1", fig61, [力のない1~次元の運動の相空間。正方形にちらばった粒子は、速い粒子ほど遠くへ進むので、平行四辺形にゆがむ。面積は変わらない。])

#pagebreak(weak:true)
#step(4, [ブラソフ方程式])[
  かっこの中が0なので、残りは
  $ (partial f) / (partial t) + bold(v) dot nabla_(bold(r)) f + q / m (bold(E) + bold(v) times bold(B)) dot nabla_(bold(v)) f = 0 $
  です。左辺は、1~つの粒子の道すじについていったときの$f$の変化の割合（相空間の物質微分）なので、$f$は粒子の道すじに沿って変わりません。

  ここで、$bold(E)$と$bold(B)$は、1~つ1~つの粒子のまわりの細かい場ではなく、すべての粒子をならした電荷密度$rho = sum q integral f thin dif^3 v$と電流密度$bold(J) = sum q integral bold(v) f thin dif^3 v$（和は粒子の種類について）が、マクスウェル方程式を通してつくる場です。

  $N_"D" >> 1$のプラズマでは、近くの粒子との衝突の影響は小さく、このならした場だけを考えればよいのです。
]

#definition(title: [定義　ブラソフ方程式])[
  衝突の無視できるプラズマで、粒子の種類ごとの分布関数$f(bold(r), bold(v), t)$が従う方程式
  $ (partial f) / (partial t) + bold(v) dot nabla_(bold(r)) f + q / m (bold(E) + bold(v) times bold(B)) dot nabla_(bold(v)) f = 0 $
  を、#strong[ブラソフ方程式]（Vlasov equation）と呼びます。$bold(E)$と$bold(B)$は、すべての種類の粒子の分布関数から求めた電荷密度と電流密度が、マクスウェル方程式を通してつくる場です。
]

#readeq[
  - #strong[意味]：粒子は、たくさんの粒子がつくるならした場に動かされ、その粒子の分布がまた場をつくります。場と分布を同時に決める方程式です。
  - #strong[符号]：$f$は粒子の数を数えるので、いつも0以上です。道すじに沿って$f$が変わらないので、はじめに0以上なら、ずっと0以上です。
  - #strong[単位]：$f$の単位は$"m"^(-3) dot ("m/s")^(-3) = "s"^3 slash "m"^6$で、各項は$f$を時間でわった単位です。
  - #strong[確かめ]：場がなければ$partial f slash partial t + bold(v) dot nabla_(bold(r)) f = 0$で、解は$f = g(bold(r) - bold(v) t, bold(v))$です。各粒子がまっすぐ進むだけで、図6.1のずれ方になります。
]

#stuck[
  - Q：衝突を無視してよいのは、どんなときですか。
  - A：調べたい現象の時間のあいだに、衝突で粒子の向きがほとんど変わらないときです。$N_"D" >> 1$のプラズマでは、となりの粒子とのクーロンのエネルギーが熱運動よりずっと小さく（#box[第1節]）、大きく向きを変える衝突はまれで、遠くの粒子による小さな曲がりの積み重ねもゆっくり進みます。プラズマ角振動数ほどの速い現象では、衝突はふつう無視できます。
]

#part[平衡の分布と、流体の式]

#step(5, [エネルギーだけの関数は定常な解])[
  静電ポテンシャル$phi(bold(r))$だけがある（$bold(E) = -nabla phi$、$bold(B) = bold(0)$）とき、粒子のエネルギー$epsilon = m v^2 slash 2 + q phi$だけの関数$f = h(epsilon)$を考えます。

  $nabla_(bold(r)) f = h'(epsilon) q nabla phi$、#h(1.2pt)$nabla_(bold(v)) f = h'(epsilon) m bold(v)$なので
  $ bold(v) dot nabla_(bold(r)) f - q / m nabla phi dot nabla_(bold(v)) f = h'(epsilon) (q bold(v) dot nabla phi - q nabla phi dot bold(v)) = 0 $
  で、#h(1.2pt)$partial f slash partial t = 0$の解です。たとえば$h(epsilon) prop ee^(-epsilon slash (k_"B" T))$とすると、$f = n_0 F_"M" (bold(v)) ee^(-q phi slash (k_"B" T))$（$F_"M"$は1~つあたりのマクスウェル分布で、速度で積分すると1）で、速度で積分して
  $ n(bold(r)) = n_0 ee^(-q phi(bold(r)) slash (k_"B" T)) $
  です。#box[第1節]で電子の密度に使ったボルツマン分布が、ブラソフ方程式の定常な解として出てきます。
]

#step(6, [流体の式を取り出す])[
  ブラソフ方程式を速度で積分します。第1#sym.wj;項の積分は$partial n slash partial t$です。第2#sym.wj;項は、位置での微分を積分の外に出して
  $ integral bold(v) dot nabla_(bold(r)) f thin dif^3 v = nabla_(bold(r)) dot integral bold(v) f thin dif^3 v = nabla dot (n bold(u)) $
  です。第3#sym.wj;項は、部分積分で
  $ integral bold(a) dot nabla_(bold(v)) f thin dif^3 v = -integral f nabla_(bold(v)) dot bold(a) thin dif^3 v = 0 $
  です（速さが大きいところでは$f -> 0$なので、端の項は0。#h(1.2pt)$nabla_(bold(v)) dot bold(a) = 0$はステップ3）。よって
  $ (partial n) / (partial t) + nabla dot (n bold(u)) = 0 $
  で、流体の連続の式です。ブラソフ方程式に$m bold(v)$をかけて積分すると、同じようにして、圧力の勾配と電場・磁場の力をふくむ流体の運動方程式が出てきます（1~次元の場合は確認問題6.2）。

  流体の式は、ブラソフ方程式を速度で平均した式なのです。
]

#part[静電的な電子の波]

#step(7, [1#sym.wj;次まで書く])[
  #box[第2節]と同じく、イオンは動かない一様な背景とし、電子（電荷$-e$）の$x$の向きの1~次元の運動を考えます。

  平衡では、電場がなく、分布は一様な$f_0 = n_0 F_0 (v)$です（$F_0$は1~つあたりの速度の分布で、#h(1.2pt)$integral F_0 dif v = 1$）。小さなゆらぎ$f_1 ee^(ii (k x - omega t))$と電場$E_1 ee^(ii (k x - omega t))$を加え、1#sym.wj;次まで書くと、ブラソフ方程式は
  $ -ii omega f_1 + ii k v f_1 - e / m E_1 n_0 F'_0 (v) = 0, quad "つまり" quad f_1 = -(ii e n_0 E_1) / m (F'_0 (v)) / (k v - omega) $
  です。$F'_0 = upright(d) F_0 slash upright(d) v$です。電子の数密度の変化は$integral f_1 dif v$なので、ガウスの法則から
  $ ii k E_1 = -e / epsilon_0 integral f_1 dif v = (ii e^2 n_0 E_1) / (epsilon_0 m) integral (F'_0 (v)) / (k v - omega) dif v $
  です。$E_1 != 0$で両辺を$ii k E_1$でわり、$omega_"p"^2 = n_0 e^2 slash (epsilon_0 m)$を使うと
  $ 1 = omega_"p"^2 / k^2 integral (F'_0 (v)) / (v - omega slash k) dif v $
  です。これが、速度の分布まで考えた電子の波の分散関係です。
]

#step(8, [冷たいプラズマと、熱運動の補正])[
  部分積分すると、#h(1.2pt)$integral F'_0 slash (v - u) dif v = integral F_0 slash (v - u)^2 dif v$（$u = omega slash k$）です。すべての電子が止まっている冷たいプラズマでは、$F_0$は$v = 0$だけに集まっているので、積分は$1 slash u^2$で、分散関係は$1 = omega_"p"^2 slash omega^2$、つまり$omega = omega_"p"$です。#box[第2節]のプラズマ振動に戻ります。

  熱運動があっても、位相速度$u$が電子の熱運動の速さよりずっと大きいなら、$1 slash (v - u)^2 = (1 slash u^2) (1 - v slash u)^(-2) approx (1 slash u^2) (1 + 2 v slash u + 3 v^2 slash u^2)$と展開できます。

  マクスウェル分布では、$v$の平均は0、$v^2$の平均は$k_"B" T slash m$なので
  $ 1 approx omega_"p"^2 / omega^2 (1 + (3 k^2 k_"B" T) / (m omega^2)), quad omega^2 approx omega_"p"^2 + 3 (k_"B" T) / m k^2 $
  です（小さい補正の項では$omega^2 approx omega_"p"^2$とおきました）。#box[第2節]のステップ6で予告した$gamma = 3$が、速度の分布から出てきました。
]

#zu("6.2", fig62, [マクスウェル分布$F_0$（$v_"t" = sqrt(k_"B" T slash m)$）と、波の位相速度$omega slash k$。位相速度に近い速さの電子（共鳴する電子）は分布のすそにいて、そこでは$F_0$の傾きが負。])

#misread[
  「ステップ7の分散関係は、どんな$omega$と$k$でも、そのまま計算できる」というのは誤りです。

  $omega$が実数のとき、$v = omega slash k$で被積分関数の分母が0になります。積分路を決めないと、積分の値は定まりません。ステップ8の展開では、この点の近くで電子が波とやりとりするエネルギーを無視しました。

  位相速度とほぼ同じ速さで動く電子（図6.2の共鳴する電子）が、波とエネルギーをやりとりします。その扱い方が、次の#box[第7節]の主題です。
]

#summary[分布関数$f(bold(r), bold(v), t)$は粒子の道すじに沿って変わらず、ブラソフ方程式に従います。\ そこからボルツマン分布、流体の式、$omega^2 approx omega_"p"^2 + 3 k^2 k_"B" T slash m$が出てきます。]

#part[確認問題]

#exercise("s6.1", [6.1])[
  1~次元で、静電ポテンシャル$phi(x)$の中の電荷$q$の粒子を考えます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$f(x, v) = n_0 sqrt(m slash (2 pi k_"B" T)) exp(-(m v^2 slash 2 + q phi(x)) slash (k_"B" T))$が、定常なブラソフ方程式$v thin partial f slash partial x - (q slash m) phi'(x) thin partial f slash partial v = 0$を満たすことを確かめなさい。],
    [(2)　$f$を速度で積分して、数の密度$n(x)$を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  1~次元のブラソフ方程式$partial f slash partial t + v thin partial f slash partial x + (q E slash m) thin partial f slash partial v = 0$から、流体の式を取り出します。$n = integral f dif v$、$n u = integral v f dif v$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　速度で積分して、#h(1.2pt)$partial n slash partial t + partial (n u) slash partial x = 0$を示しなさい。],
    [(2)　部分積分で$integral v thin partial f slash partial v dif v = -n$を示しなさい。それを使い、方程式に$v$をかけて積分して、次の式を導きなさい。
    $ (partial (n u)) / (partial t) + (partial) / (partial x) integral v^2 f dif v = (q E n) / m $],
    [(3)　$p = m integral (v - u)^2 f dif v$とおくと、#h(1.2pt)$integral v^2 f dif v = n u^2 + p slash m$です。（1）と（2）から、$m n (partial u slash partial t + u thin partial u slash partial x) = -partial p slash partial x + q n E$を導きなさい。],
  )
]

#exercise("s6.3", [6.3])[
  数の密度$n_0 slash 2$ずつの冷たい電子のビームが、速さ$plus.minus u_0$で逆向きに進んでいます（イオンは動かない背景）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ8の部分積分の式$integral F'_0 slash (v - u) dif v = integral F_0 slash (v - u)^2 dif v$を使い、分散関係が次の形になることを示しなさい。
    $ 1 = omega_"p"^2 / 2 (1 / (omega - k u_0)^2 + 1 / (omega + k u_0)^2) $],
    [(2)　$k u_0 = omega_"p" slash sqrt(2)$のとき、$omega^2$を求め、$omega$が純虚数になって、ゆらぎが時間とともに大きくなることを示しなさい。ゆらぎが大きくなる割合（$omega$の虚部）を$omega_"p"$で表しなさい。],
  )
]

#exercise("s6.4", [6.4])[
  ステップ3とステップ8を、ほかの場合で確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　速さに比例する抵抗$-b bold(v)$（$b > 0$）だけを受ける粒子では、#h(1.2pt)$nabla_(bold(v)) dot bold(a)$はいくつですか。分布関数は、粒子の道すじに沿って変わらないといえますか。],
    [(2)　電子の速度が$-a < v < a$に一様に分布している（$F_0 = 1 slash (2 a)$）とき、ステップ8と同じ展開で$omega^2$を$k^2$の項まで求めなさい。$v^2$の平均で書くと、マクスウェル分布と同じ係数3になることを確かめなさい。],
  )
]

#deepdive[
  ブラソフ方程式は、衝突を無視した近似です。衝突の効果を加えると、分布が少しずつマクスウェル分布に近づく項が加わり、プラズマの電気抵抗や熱の伝わり方を計算できます。

  また、確認問題6.3のように、速度の分布の形によっては、ゆらぎが自然に大きくなります（不安定性）。

  衝突の効果と、どんな分布で不安定になるかを一般に調べる方法は、このシリーズでは扱いません。ブラソフ方程式から、衝突がなくても波が弱まることは、次の#box[第7節]で導きます。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([分布関数を導入し、相空間の連続の式と相空間の流れが縮まないことから、ブラソフ方程式を導ける], [ステップ1〜4、定義（ブラソフ方程式）、図6.1、式を読む、手が止まりやすいところ、確認問題6.4]),
  ([エネルギーだけの関数が定常な解になることを示し、ボルツマン分布と流体の式をブラソフ方程式から導ける], [ステップ5・6、確認問題6.1・6.2]),
  ([1#sym.wj;次まで書いた分散関係から、冷たいプラズマの振動と$gamma = 3$を確かめられる], [ステップ7・8、図6.2、よくある誤解、確認問題6.3・6.4]),
)

#nextsec([第7節　ランダウ減衰])[
  ステップ7の積分には、位相速度で分母が0になる点がありました。その点を、波を時刻0に立ち上げたときの因果律にしたがって扱うと、衝突がなくても波が弱まる（ランダウ減衰）ことが導かれます。複素関数の留数の考えを使います。
]
]
