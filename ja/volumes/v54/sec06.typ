#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：一様なときの自由エネルギー f_s − f_n = α|ψ|² + (β/2)|ψ|⁴ を、ψ の実部に沿って描いた（β = 1）。
// 青：α > 0（T > T_c）で、最小は ψ = 0。橙：α < 0（T < T_c）で、最小は |ψ| = |ψ_0| = √(−α/β)。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 2.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.75 * sx, 0), (1.85 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.62 * sy), (0, 0.95 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.85 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$op("Re") psi$])
  content((0.06, 0.95 * sy), anchor: "south-west", lab(size: 7.5pt, fill: c.sub)[$f_"s" - f_"n"$])
  let fa(x, al) = al * x * x + 0.5 * x * x * x * x
  line(..range(0, 81).map(i => { let x = -0.96 + 1.92 * i / 80; (x * sx, fa(x, 0.5) * sy) }), stroke: 1.0pt + c.blue)
  line(..range(0, 81).map(i => { let x = -1.63 + 3.26 * i / 80; (x * sx, fa(x, -1.0) * sy) }), stroke: 1.0pt + c.orange)
  for sg in (-1, 1) {
    line((sg * sx, -0.5 * sy), (sg * sx, 0), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dashed"))
  }
  content((sx, 0.06), anchor: "south", lab(size: 7pt, fill: c.orange)[$abs(psi_0)$])
  content((-sx, 0.06), anchor: "south", lab(size: 7pt, fill: c.orange)[$-abs(psi_0)$])
  line((-0.12, -0.5 * sy), (0.12, -0.5 * sy), stroke: (paint: c.orange, thickness: 0.5pt))
  content((-0.16, -0.5 * sy), anchor: "east", lab(size: 7pt, fill: c.orange)[$-alpha^2 slash (2 beta)$])
  content((0.98 * sx, fa(0.96, 0.5) * sy), anchor: "west", lab(size: 7pt, fill: c.blue)[$alpha > 0$])
  content((1.65 * sx, fa(1.63, -1.0) * sy), anchor: "west", lab(size: 7pt, fill: c.orange)[$alpha < 0$])
})

// 図6.2：常伝導の部分（x < 0）と超伝導の部分（x > 0）の境目。橙：ψ/ψ_0 = tanh(x/(√2 ξ))、青：B/B_c = e^(−x/λ)。
// (a) ξ > λ（ξ = 1、λ = 0.3）：秩序変数が小さい層が厚い。(b) λ > ξ（ξ = 0.3、λ = 1）：磁場の入る層が厚い。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 1.5
  let st = (paint: c.sub, thickness: 0.5pt)
  for (k, X0, xi, la, tl) in ((0, 0, 1.0, 0.3, [(a) $xi > lambda$]), (1, 5.4, 0.3, 1.0, [(b) $lambda > xi$])) {
    rect((X0, 0), (X0 + 3.6 * sx, 1.1 * sy), fill: c.blue-l, stroke: none)
    line((X0 - 1.3 * sx, 0), (X0 + 3.9 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((X0, 0), (X0, 1.25 * sy), stroke: st)
    content((X0 + 3.9 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$x$])
    line((X0 - 1.2 * sx, sy), (X0, sy), stroke: 1.0pt + c.blue)
    line(..range(0, 61).map(i => { let x = 3.6 * i / 60; (X0 + x * sx, calc.exp(-x / la) * sy) }), stroke: 1.0pt + c.blue)
    line(..range(0, 61).map(i => { let x = 3.6 * i / 60; (X0 + x * sx, calc.tanh(x / (calc.sqrt(2) * xi)) * sy) }), stroke: 1.0pt + c.orange)
    line((X0 - 1.2 * sx, 0.012), (X0, 0.012), stroke: 1.0pt + c.orange)
    content((X0 + 1.8 * sx, -0.12), anchor: "north", lab(size: 7.5pt, tl))
    content((X0 - 0.6 * sx, 1.1 * sy), anchor: "south", lab(size: 7pt, fill: c.sub)[常伝導])
    content((X0 + 2.6 * sx, 1.1 * sy), anchor: "south", lab(size: 7pt, fill: c.blue)[超伝導])
  }
  content((5.4 + 2.2 * sx, 0.9 * sy), anchor: "north", lab(size: 7pt, fill: c.orange)[$psi slash psi_0$])
  content((5.4 + 2.0 * sx, calc.exp(-2.0) * sy + 0.1), anchor: "south-west", lab(size: 7pt, fill: c.blue)[$B slash B_"c"$])
})

// 図6.3：第2種の超伝導体の、温度と磁場の強さの相図（模式図）。下部臨界磁場 H_c1 より下はマイスナー状態、
// H_c1 と上部臨界磁場 H_c2 のあいだは、磁場が渦糸の形で入る混合状態、H_c2 より上は常伝導。
#let fig63 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.6
  let sy = 2.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (1.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.15 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$T$])
  content((0, 1.15 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$H$])
  line(..range(0, 61).map(i => { let t = i / 60; (t * sx, (1 - t * t) * sy) }), stroke: 1.0pt + c.blue)
  line(..range(0, 61).map(i => { let t = i / 60; (t * sx, 0.28 * (1 - t * t) * sy) }), stroke: 1.0pt + c.orange)
  line((sx, -0.05), (sx, 0.05), stroke: st)
  content((sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[$T_"c"$])
  content((0, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[0])
  content((0.5 * sx, 0.9 * sy), anchor: "west", lab(size: 7pt, fill: c.blue)[$H_"c2" (T)$])
  content((0.08 * sx, 0.31 * sy), anchor: "south-west", lab(size: 7pt, fill: c.orange)[$H_"c1" (T)$])
  content((0.22 * sx, 0.1 * sy), anchor: "center", lab(size: 7pt, fill: c.sub)[マイスナー状態])
  content((0.4 * sx, 0.52 * sy), anchor: "center", lab(size: 7pt, fill: c.sub)[混合状態（渦糸）])
  content((0.85 * sx, 0.85 * sy), anchor: "center", lab(size: 7pt, fill: c.sub)[常伝導])
})

#opener(no: 6, title: [ギンツブルグ-ランダウ理論], subtitle: [巨視的な波動関数を秩序変数にする])

#goals(time: [90〜110分],
  [超伝導の秩序変数を複素数の波動関数とし、ランダウ理論を磁場のあるときに広げた#strong[ギンツブルグ-ランダウ理論]の自由エネルギーを書いて、一様な状態の秩序変数と凝縮エネルギーを求め、臨界磁場と結びつけられる],
  [電流の式からロンドン方程式を導き、2~つめの長さ（コヒーレンス長）を、秩序変数がもどる長さとして導ける],
  [2~つの長さの比で、第1種と第2種の超伝導体を区別し、上部臨界磁場をランダウ準位から求められる],
)

#prereq[#box[第37巻第7節]（ランダウ理論）、#box[第41巻第9節]（最小結合、ゲージ変換と位相、ランダウ準位）、#box[第38巻第5節]（確率流）、#box[第4・5節]（凝縮エネルギー、ロンドン方程式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ロンドン方程式は、超伝導に加わる電子の数密度$n_"s"$が場所によらず一定だと考えた式でした。けれども、磁場を強くしたり温度を上げたりすると、超伝導は弱まり、$n_"s"$は場所によって変わります。

常伝導と超伝導が接する境目では、$n_"s"$は0からある値へ変わるはずです。ギンツブルグとランダウ（1950~年）は、#box[第37巻]のランダウ理論の秩序変数を、#box[第5節]で見た「かたい」波動関数におきかえ、磁場を最小結合で入れることで、場所によって変わる超伝導を扱う理論を作りました。

この節では、その理論から、超伝導の2~つめの長さと、超伝導体の2~つの種類を導きます。

#recall(src: [#box[第37巻第7節]、#box[第41巻第9節]、#box[第38巻第5節]、#box[第4・5節]])[
  - ランダウ理論（#box[第37巻第7節]）：秩序変数$m$が小さいとき、自由エネルギーを$f = f_0 + a_0 (T - T_"c") m^2 + b m^4$（$a_0 > 0$、$b > 0$）と展開し、その最小から秩序変数を求めました。$T < T_"c"$では$m = 0$でない値が最小になります。
  - 最小結合とゲージ変換（#box[第41巻第9節]）：電荷$q$、質量$m$の粒子では、運動量$-ii ℏ nabla$を$-ii ℏ nabla - q bold(A)$におきかえます。$m bold(v)$にあたる演算子は$hat(bold(p)) - q bold(A)$です。$bold(A) -> bold(A) + nabla chi$、$psi -> ee^(ii q chi slash ℏ) psi$とすると、$(-ii ℏ nabla - q bold(A)) psi$は$ee^(ii q chi slash ℏ)$がかかるだけです。
  - ランダウ準位（#box[第41巻第9節]）：一様な磁場$B$の中で、磁場に垂直な面の中の運動のエネルギーは$(n + 1 slash 2) ℏ omega_"c"$、$omega_"c" = abs(q) B slash m$（$n = 0, 1, 2, dots$）です。
  - 確率流（#box[第38巻第5節]）：$bold(j) = (ℏ slash m) op("Im")(psi^* nabla psi)$で、#h(1.2pt)$partial abs(psi)^2 slash partial t + nabla dot bold(j) = 0$を満たします。
  - 凝縮エネルギーとロンドン方程式（#box[第4・5節]）：磁場のないときの体積あたりのギブスの自由エネルギー（$G = U - T S$）の差は、$f_"n" - f_"s" = mu_0 H_"c"^2 slash 2$でした（この節では$f$と書きます）。また、$bold(J)_"s" = -(n_"s" e^2 slash m) bold(A)$から、侵入長$lambda = sqrt(m slash (mu_0 n_"s" e^2))$が出てきました。
]

#part[秩序変数と自由エネルギー]

#step(1, [秩序変数を、複素数の波動関数にする])[
  超伝導の秩序変数として、場所によって変わる複素数の関数$psi(bold(r)) = abs(psi) ee^(ii theta)$を考えます。#h(1.2pt)$abs(psi)^2$は超伝導に加わる「粒子」の数密度で、$psi$はほかに位相$theta$をもちます。

  この粒子の電荷を$q^*$、質量を$m^*$とします。実験と、#box[第7節]の理論から、この粒子は電子2~つの対で、$q^* = -2 e$です。

  対なので、$m^* = 2 m$、#h(1.2pt)$abs(psi)^2 = n_"s" slash 2$とします。一様なとき、超伝導の自由エネルギー密度を、ランダウ理論と同じく展開して
  $ f_"s" = f_"n" + alpha abs(psi)^2 + beta / 2 abs(psi)^4 $
  と書きます（$f_"n"$は常伝導の値、$beta > 0$）。全体の位相$theta$を変えても物理は変わらないので、$f_"s"$には$abs(psi)$だけが入ります。

  $T_"c"$の近くで$alpha = alpha_0 (T - T_"c")$（$alpha_0 > 0$）とします。
]

#step(2, [一様な状態と凝縮エネルギー])[
  $abs(psi)^2 = u$とおくと$f_"s" - f_"n" = alpha u + beta u^2 slash 2$で、$u$で微分して0とおくと$alpha + beta u = 0$です。$T < T_"c"$では$alpha < 0$なので
  $ abs(psi_0)^2 = -alpha / beta, quad f_"n" - f_"s" = -alpha abs(psi_0)^2 - beta / 2 abs(psi_0)^4 = alpha^2 / beta - alpha^2 / (2 beta) = alpha^2 / (2 beta) $
  です（図6.1）。$T > T_"c"$では$alpha > 0$で、最小は$psi = 0$（常伝導）です。#box[第4節]の定理と合わせると
  $ (mu_0 H_"c"^2) / 2 = alpha^2 / (2 beta) $
  で、$alpha prop T_"c" - T$なので、$T_"c"$の近くで$H_"c" prop T_"c" - T$です。これは、#box[第4節]の放物線の$T_"c"$の近くの形（直線）と合います。
]

#zu("6.1", fig61, [一様なときの自由エネルギー$f_"s" - f_"n" = alpha abs(psi)^2 + (beta slash 2) abs(psi)^4$を、$psi$の実部に沿って描いたもの。$alpha > 0$（$T > T_"c"$）では最小は$psi = 0$、$alpha < 0$（$T < T_"c"$）では最小は$abs(psi) = abs(psi_0)$で、そこでは常伝導より$alpha^2 slash (2 beta)$だけ低い。])

#step(3, [場所によって変わる秩序変数と、磁場])[
  $psi$が場所によって変わると、その分のエネルギーが加わります。量子力学の運動エネルギーにならい、磁場は最小結合で入れて
  $ 1 / (2 m^*) abs((-ii ℏ nabla - q^* bold(A)) psi)^2 $
  とします。ゲージ変換$bold(A) -> bold(A) + nabla chi$、$psi -> ee^(ii q^* chi slash ℏ) psi$で、かっこの中は$ee^(ii q^* chi slash ℏ)$がかかるだけなので、この項は変わりません。

  磁場そのもののエネルギー$B^2 slash (2 mu_0)$も加えて、全体の自由エネルギーは
  $ F = integral [f_"n" + alpha abs(psi)^2 + beta / 2 abs(psi)^4 + 1 / (2 m^*) abs((-ii ℏ nabla - q^* bold(A)) psi)^2 + B^2 / (2 mu_0)] dif V $
  です。
]

#definition(title: [定義　ギンツブルグ-ランダウ理論])[
  超伝導の秩序変数を複素数の関数$psi(bold(r))$とし、自由エネルギーを
  $ F = integral [f_"n" + alpha abs(psi)^2 + beta / 2 abs(psi)^4 + 1 / (2 m^*) abs((-ii ℏ nabla - q^* bold(A)) psi)^2 + B^2 / (2 mu_0)] dif V $
  と書き、その最小から$psi$と磁場を決める理論を、#strong[ギンツブルグ-ランダウ理論]（Ginzburg-Landau theory）と呼びます。GL理論とも略します。
]

#part[電流と、2~つの長さ]

#step(4, [電流の式から、ロンドン方程式が出る])[
  確率流は$bold(j) = (ℏ slash m) op("Im")(psi^* nabla psi)$でした。$op("Re")(psi^* (-ii ℏ nabla psi)) = ℏ op("Im")(psi^* nabla psi)$なので、これは$bold(j) = op("Re")(psi^* hat(bold(p)) psi) slash m$とも書け、「速度の演算子を$psi^*$と$psi$ではさんだもの」です。

  磁場の中では速度の演算子が$(hat(bold(p)) - q^* bold(A)) slash m^*$になるので、電流密度は
  $ bold(J)_"s" = q^* / m^* op("Re")(psi^* (-ii ℏ nabla - q^* bold(A)) psi) $
  です（磁場の中で確率の連続の式を導き直しても、この形になります）。$psi = abs(psi) ee^(ii theta)$を入れると、$psi^* nabla psi = abs(psi) nabla abs(psi) + ii abs(psi)^2 nabla theta$なので
  $ bold(J)_"s" = (q^* abs(psi)^2) / m^* (ℏ nabla theta - q^* bold(A)) $
  です。#h(1.2pt)$abs(psi) = abs(psi_0)$が一様で、位相$theta$も一様なら
  $ bold(J)_"s" = -(q^(*2) abs(psi_0)^2) / m^* bold(A) $
  で、ロンドン方程式の形です。侵入長は
  $ lambda = sqrt(m^* / (mu_0 q^(*2) abs(psi_0)^2)) $
  で、$q^* = -2 e$、$m^* = 2 m$、#h(1.2pt)$abs(psi_0)^2 = n_"s" slash 2$を入れると、#box[第5節]の$sqrt(m slash (mu_0 n_"s" e^2))$にもどります。
]

#step(5, [秩序変数の方程式])[
  磁場のない1~次元で、$psi$が実数の場合を考えます。#h(1.2pt)$abs((-ii ℏ dif slash upright(d) x) psi)^2 = ℏ^2 psi'^2$なので、面積あたりの自由エネルギーの、$f_"n"$を除いた部分は
  $ integral [ℏ^2 / (2 m^*) psi'^2 + alpha psi^2 + beta / 2 psi^4] dif x $
  です。$psi$を少し$delta psi$だけ変えたときの変化は、両端で$delta psi = 0$として、部分積分で$psi' delta psi'$の項を$-psi'' delta psi$にかえると
  $ integral [-ℏ^2 / m^* psi'' + 2 alpha psi + 2 beta psi^3] delta psi dif x $
  です。最小では、どんな$delta psi$でもこれが0なので、かっこの中が0です。
  $ -ℏ^2 / (2 m^*) psi'' + alpha psi + beta psi^3 = 0 $
  これが、秩序変数の満たす方程式（ギンツブルグ-ランダウ方程式）です。複素数の$psi$と磁場のある3~次元で同じ計算をすると、#h(1.2pt)$-ii ℏ nabla$を$-ii ℏ nabla - q^* bold(A)$にかえた
  $ 1 / (2 m^*) (-ii ℏ nabla - q^* bold(A))^2 psi + alpha psi + beta abs(psi)^2 psi = 0 $
  になります。
]

#step(6, [秩序変数がもどる長さ（コヒーレンス長）])[
  $T < T_"c"$（$alpha < 0$）で、$psi = psi_0 g(x)$（$psi_0 = sqrt(-alpha slash beta)$）とおくと、ステップ5の式は、$alpha psi_0 = -abs(alpha) psi_0$で割って
  $ xi^2 g'' + g - g^3 = 0, quad xi = ℏ / sqrt(2 m^* abs(alpha)) $
  になります。$x = 0$で$g = 0$（たとえば常伝導との境目）、奥で$g -> 1$となる解は
  $ g(x) = tanh(x / (sqrt(2) xi)) $
  です（確認問題6.2）。秩序変数は、長さ$xi$ほどで、0から一様な値へもどります。この$xi$を、#strong[コヒーレンス長]（coherence length）と呼びます。

  超伝導は、$xi$より短い距離では、大きく変われません。
]

#readeq[
  - #strong[2~つの長さ]：侵入長$lambda$は磁場が変わる長さ、コヒーレンス長$xi$は秩序変数が変わる長さです。
  - #strong[温度]：$abs(psi_0)^2 prop abs(alpha) prop T_"c" - T$なので、$lambda prop (T_"c" - T)^(-1 slash 2)$、$xi prop (T_"c" - T)^(-1 slash 2)$で、どちらも$T_"c"$で限りなく長くなります。比$kappa = lambda slash xi$（ギンツブルグ-ランダウ・パラメーター）は、$T_"c"$の近くで温度によりません。
  - #strong[$T_"c"$の近くの理論]：$abs(psi)$が小さいとして展開したので、GL理論が正しいのは$T_"c"$の近くです。
]

#part[第1種と第2種の超伝導体]

#step(7, [境目のエネルギーの符号])[
  臨界磁場$H_"c"$の中で、常伝導の部分と超伝導の部分が平らな境目で接しているとします（図6.2）。

  超伝導の側の、境目から$xi$ほどの層では、秩序変数が小さいので、凝縮エネルギー$mu_0 H_"c"^2 slash 2$を、面積あたりおよそ$(mu_0 H_"c"^2 slash 2) xi$損します。

  一方、境目から$lambda$ほどの層には磁場が入るので、磁場を押し出すためのエネルギーが、面積あたりおよそ$(mu_0 H_"c"^2 slash 2) lambda$少なくてすみます。境目の面積あたりのエネルギーは、おおよそ
  $ sigma approx (mu_0 H_"c"^2) / 2 (xi - lambda) $
  です。$xi > lambda$なら$sigma > 0$で、境目はできるだけ少ない方がよく、磁場は全部入るか全部押し出されるかです。

  $lambda > xi$なら$sigma < 0$で、境目が多いほど得をするので、磁場は細い糸のように分かれて中に入ります。GL方程式を正確に解くと、境目は$kappa = lambda slash xi = 1 slash sqrt(2)$にあります。

  $kappa < 1 slash sqrt(2)$を第1種、$kappa > 1 slash sqrt(2)$を第2種の超伝導体（type I、type II superconductor）と呼びます。
]

#zu("6.2", fig62, [常伝導の部分（$x < 0$）と超伝導の部分（$x > 0$）の境目。橙は秩序変数$psi slash psi_0 = tanh(x slash (sqrt(2) xi))$、青は磁場$B slash B_"c" = ee^(-x slash lambda)$（$B_"c" = mu_0 H_"c"$は外の磁場）。(a) $xi > lambda$では、秩序変数の小さい層が、磁場の入る層より厚い。(b) $lambda > xi$では逆になる。])

#step(8, [上部臨界磁場は、ランダウ準位で決まる])[
  第2種の超伝導体で、強い磁場から磁場を弱めていくと、ある磁場$H_"c2"$で超伝導が現れ始めます。現れ始めは$psi$が小さいので、GL方程式の$beta abs(psi)^2 psi$を落とせて
  $ 1 / (2 m^*) (-ii ℏ nabla - q^* bold(A))^2 psi = abs(alpha) psi $
  です。これは、電荷$q^*$、質量$m^*$の粒子の、一様な磁場の中のシュレディンガー方程式で、エネルギーが$abs(alpha)$のものです。

  いちばん低いエネルギーは、ランダウ準位の$n = 0$（磁場の向きの運動なし）の$ℏ abs(q^*) B slash (2 m^*)$です。0でない$psi$があるには$abs(alpha) >= ℏ abs(q^*) B slash (2 m^*)$が必要なので、超伝導が現れ始める磁場は
  $ B_"c2" = mu_0 H_"c2" = (2 m^* abs(alpha)) / (ℏ abs(q^*)) = ℏ / (abs(q^*) xi^2) = ℏ / (2 e xi^2) $
  です（$2 m^* abs(alpha) = ℏ^2 slash xi^2$を使いました）。このとき、ランダウ準位の広がり$sqrt(ℏ slash (abs(q^*) B))$がちょうど$xi$です。磁場が入り始める下部臨界磁場$H_"c1"$と$H_"c2"$のあいだでは、磁場が細い糸（渦糸）の形で入った混合状態になります（図6.3）。
]

#example("read-8",split:false,title: [上部臨界磁場からコヒーレンス長を求める])[
  MRIの磁石の線に使うニオブ・チタン合金では、4~Kの上部臨界磁場は約10~Tです。ステップ8の式から
  $ xi = sqrt(ℏ / (2 e B_"c2")) = sqrt((1.055 times 10^(-34)) / (2 times 1.602 times 10^(-19) times 10)) "m" med approx 5.7 times 10^(-9) "m" $
  で、約6~nmです。GL理論は$T_"c"$の近くの理論なので、これは目安の値です。
]

#zu("6.3", fig63, [第2種の超伝導体の、温度と磁場の強さの相図（模式図）。下部臨界磁場$H_"c1"$より下はマイスナー状態、$H_"c1"$と上部臨界磁場$H_"c2"$のあいだは、磁場が渦糸の形で入る混合状態、$H_"c2"$より上は常伝導。])

#theorem(title: [定理　2~つの長さと超伝導体の種類])[
  ギンツブルグ-ランダウ理論では、超伝導体に2~つの長さがあります。
  $ lambda = sqrt(m^* / (mu_0 q^(*2) abs(psi_0)^2)), quad xi = ℏ / sqrt(2 m^* abs(alpha)) $
  比$kappa = lambda slash xi$が$1 slash sqrt(2)$より小さいと第1種、大きいと第2種の超伝導体です。第2種の上部臨界磁場は$mu_0 H_"c2" = ℏ slash (abs(q^*) xi^2)$です。
]

#stuck[
  #qa(
    [$psi$は、1~つの電子の波動関数とは違うのですか。],
    [違います。$psi$は、たくさんの超伝導の粒子（電子の対）が、そろって同じ状態にあることを表す、巨視的な波動関数です。#h(1.2pt)$abs(psi)^2$は1~つの粒子が見つかる確率ではなく、粒子の数密度です。それでも、最小結合やゲージ変換は、1~つの粒子の波動関数と同じ形で入ります（ステップ3）。],
  )
  #qa(
    [ステップ7の見積もりでは境目が$kappa = 1$なのに、なぜ$1 slash sqrt(2)$なのですか。],
    [ステップ7では、秩序変数と磁場が、それぞれ$xi$と$lambda$の厚さで急に変わるとして、大まかに見積もりました。実際は2~つがたがいに影響し合うので、GL方程式で2~つを一緒に解いて積分すると、境目が$1 slash sqrt(2)$になります（この巻では導きません。$tanh$と指数関数をそのまま積分しても、$1 slash sqrt(2)$にはなりません）。符号の変わり方の理由は、見積もりのとおりです。],
  )
]

#misread[
  「第2種の超伝導体では、磁場が中に入るので、もう超伝導ではない」というのは誤りです。混合状態では、磁場は細い渦糸の中だけに入り、そのまわりは超伝導のままで、電気抵抗も（渦糸が動かなければ）0です。

  第2種の超伝導体は、強い磁場の中でも超伝導を保てるので、強い電磁石に使われます。
]

#summary[GL理論では、秩序変数$psi$の大きさと位相が場所によってどう変わるかを調べます。\ $kappa = lambda slash xi$が$1 slash sqrt(2)$より小さければ第1種、大きければ第2種です。]

#exercise("E6-0", [転移温度に近づけたときの2つの長さ],kind:[例題])[
転移温度のすぐ下でGL理論が成り立ちます。係数は$alpha=alpha_0 (T-T_"c")$で、$alpha_0>0$とほかの係数は一定です。ある温度で侵入長は120~nm、コヒーレンス長は30~nmです。

$T_"c"-T$を元の4分の1にすると、2つの長さと上部臨界磁場はどう変わりますか。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  一様な状態を調べます。$alpha = alpha_0 (T - T_"c")$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$lambda$、$xi$が、$T_"c"$の近くでどちらも$(T_"c" - T)^(-1 slash 2)$に比例し、$kappa$が温度によらないことを示しなさい。],
    [(2)　$psi$が一様で磁場がないとき、GL理論の自由エネルギーの体積あたりの値を書きなさい。また、$alpha$と$beta$を、$H_"c"$と$lambda$で表しなさい。],
    [(3)　ステップ2の$H_"c"^2 = alpha^2 slash (mu_0 beta)$と、$lambda$、$xi$の式から、$mu_0 H_"c2" = sqrt(2) kappa mu_0 H_"c"$を示しなさい。],
  )
]

#exercise("s6.2", [6.2])[
  コヒーレンス長と、2~つの種類を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$g = tanh(x slash (sqrt(2) xi))$が$xi^2 g'' + g - g^3 = 0$を満たし、$x = 0$で0、$x -> infinity$で1になることを確かめなさい。],
    [(2)　$x = xi$、$2 xi$、$3 xi$での$g$の値を求めなさい。],
    [(3)　目安の値として、鉛は$lambda = 37$~nm・$xi = 83$~nm、スズは34~nm・230~nm、ニオブは39~nm・38~nmです。それぞれの$kappa$を求め、第1種か第2種かを答えなさい。],
  )
]

#exercise("s6.3", [6.3])[
  臨界磁場を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$T_"c"$の近くで、$H_"c2"$が$T_"c" - T$に比例することを示しなさい。],
    [(2)　鉛（$kappa approx 0.45$）では、$H_"c2"$は$H_"c"$の何倍ですか。磁場を弱めていくとき、超伝導はどちらの磁場で現れますか。],
    [(3)　上部臨界磁場が30~Tの超伝導体のコヒーレンス長を求めなさい。],
  )
]

#deepdive[
  ギンツブルグとランダウは1950~年にこの理論を作り、アブリコソフは1957~年に、第2種の超伝導体の混合状態で、渦糸が規則正しい格子に並ぶことを導きました（いちばん安定なのが三角形の格子であることは、1964~年に示されました。3人のうち、ギンツブルグとアブリコソフは2003~年のノーベル賞を受けています）。

  1959~年には、ゴリコフが、#box[第7節]で述べる微視的な理論からGL理論を導き、$q^* = -2 e$を示しました。

  渦糸は、表面にまいた細かい磁性の粉や、走査型の顕微鏡で、実際に三角形の格子として見えます。渦糸1~本が運ぶ磁束は、#box[第7節]の磁束量子です。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([GL理論の自由エネルギーを書き、一様な状態の秩序変数と凝縮エネルギーを求めて、臨界磁場と結びつけられる], [ステップ1〜3、図6.1、定義、手が止まりやすいところ、確認問題6.1(2)]),
  ([電流からロンドン方程式を導き、コヒーレンス長を導ける], [ステップ4〜6、式を読む、確認問題6.1(1)・6.2(1)(2)]),
  ([2~つの長さの比で超伝導体を区別し、上部臨界磁場を求められる], [ステップ7・8、図6.2・6.3、定理、#study-ref("read-8")[解説例「上部臨界磁場からコヒーレンス長を求める」]、よくある誤解、確認問題6.1(3)・6.2(3)・6.3]),
)

#nextsec([第7節　クーパー対と磁束の量子化])[
  フェルミ面の近くの2~つの電子が、格子振動を通して弱く引き合うと対を作ることを導き、輪を通る磁束が$h slash (2 e)$ごとに決まることを示します。
]
]
