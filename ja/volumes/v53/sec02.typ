#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図2.1：1~次元のブロッホ関数。上から、周期 a の関数 u(x) = 1 + 0.6 cos(2πx/a)（緑）、ψ = e^{ikx} u(x) の実部（青、k = 2π/(6a)）、
// |ψ|² = u²（橙）。Re ψ は周期 a をもたないが、|ψ|² はどのくり返しの単位でも同じ。下の灰の点は格子点。
#let fig21 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.62
  let L = 12
  let u = x => 1 + 0.6 * calc.cos(2 * calc.pi * x)
  let k = 2 * calc.pi / 6
  let W = L * a
  // 上：u(x)
  let y1 = 3.0
  line((0, y1), (W, y1), stroke: 0.4pt + c.sub)
  curve(t => (t * a, y1 + 0.38 * u(t)), 0, L, n: 300, stroke: 1.0pt + c.green)
  content((W + 0.2, y1 + 0.38), anchor: "west", lab(size: 7.5pt, fill: c.green)[$u(x)$])
  // 中：Re ψ
  let y2 = 1.75
  line((0, y2), (W, y2), stroke: 0.4pt + c.sub)
  curve(t => (t * a, y2 + 0.38 * u(t) * calc.cos(k * t)), 0, L, n: 400, stroke: 1.0pt + c.blue)
  content((W + 0.2, y2), anchor: "west", lab(size: 7.5pt, fill: c.blue)[$op("Re") psi$])
  // 下：|ψ|²
  let y3 = 0.25
  line((0, y3), (W, y3), stroke: 0.4pt + c.sub)
  curve(t => (t * a, y3 + 0.25 * u(t) * u(t)), 0, L, n: 300, stroke: 1.0pt + c.orange)
  content((W + 0.2, y3 + 0.3), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$abs(psi)^2$])
  for i in range(L + 1) {
    circle((i * a, -0.2), radius: 0.05, fill: c.sub, stroke: none)
  }
  line((0, -0.42), (a, -0.42), stroke: 0.5pt + c.ink)
  line((0, -0.36), (0, -0.48), stroke: 0.5pt + c.ink)
  line((a, -0.36), (a, -0.48), stroke: 0.5pt + c.ink)
  content((a / 2, -0.5), anchor: "north", lab(size: 7.5pt)[$a$])
})

// 図2.2：1~次元の空の格子（ポテンシャル0）のエネルギー E = ℏ²(k + G)²/(2m) を、ゾーン |k| ≤ π/a に描いたもの。
// G = 0（青）, ±2π/a（橙）, ±4π/a（緑）。単位 E1 = ℏ²(π/a)²/(2m)。境目 k = ±π/a と中心 k = 0 で、2つの放物線が同じエネルギーになる（縮退）。
// t = k/(π/a)、G = 2m'(π/a) のとき E/E1 = (t + 2m')²。m' = -1（G = -2π/a）は t = -1 で 9、t = 1 で 1。
#let fig22 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 0.3
  xy-axes(x0: -1.15, x1: 1.15, y0: 0, y1: 10.6, sx: sx, sy: sy, xt: (), yt: (), xl: [$k$], yl: [$E slash E_1$])
  // 目盛りの字は、k = 0 で交わる橙の2本にかからないよう、軸から少し離す
  for v in (1, 4, 9) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: 0.5pt + c.sub)
    content((-0.28, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  fplot(t => t * t, -1, 1, sx: sx, sy: sy, n: 120, stroke: 1.0pt + c.blue)
  fplot(t => calc.pow(t + 2, 2), -1, 1, sx: sx, sy: sy, n: 120, stroke: 1.0pt + c.orange)
  fplot(t => calc.pow(t - 2, 2), -1, 1, sx: sx, sy: sy, n: 120, stroke: 1.0pt + c.orange)
  fplot(t => calc.pow(t + 4, 2), -1, -0.8, sx: sx, sy: sy, n: 30, stroke: 1.0pt + c.green)
  fplot(t => calc.pow(t - 4, 2), 0.8, 1, sx: sx, sy: sy, n: 30, stroke: 1.0pt + c.green)
  for x in (-1, 1) { line((x * sx, 0), (x * sx, 10.4 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
  for (t, s) in ((-1, [$-pi slash a$]), (1, [$pi slash a$])) {
    line((t * sx, -0.06), (t * sx, 0.06), stroke: 0.5pt + c.sub)
    content((t * sx, -0.14), anchor: "north", lab(size: 7.5pt, fill: c.sub, s))
  }
  content((0.1 * sx, 1.15 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$G = 0$])
  content((-1.06 * sx, 7.6 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$G = -2 pi slash a$])
  content((1.06 * sx, 7.6 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$G = 2 pi slash a$])
})

#opener(no: 2, title: [ブロッホの定理], subtitle: [周期的なポテンシャルの中の波は、平面波と周期関数の積になる])

#goals(time: [80〜100分],
  [格子の並進の演算子がハミルトニアンと交換することから、#strong[ブロッホの定理] $psi_(bold(k)) (bold(r) + bold(R)) = ee^(ii bold(k) dot bold(R)) psi_(bold(k)) (bold(r))$を導き、平面波と周期関数の積の形と同じであることを示せる],
  [波数$bold(k)$をブリルアンゾーンの中にとり、同じ$bold(k)$にたくさんの解があることから、エネルギーの帯$E_n (bold(k))$を説明できる],
  [波動関数を平面波$ee^(ii (bold(k) + bold(G)) dot bold(r))$で展開し、周期的なポテンシャルが逆格子ベクトルだけちがう平面波どうしだけを混ぜることを示し、空の格子の帯を描ける],
)

#prereq[#box[第39巻]#sym.wj;#box[第7節]（クローニッヒ-ペニー模型）、#box[第40巻]#sym.wj;#box[第7節]（同時固有状態）、#box[第52巻]#sym.wj;#box[第2節]（逆格子、周期的な関数のフーリエ級数）、#box[第52巻]#sym.wj;#box[第4節]（ブリルアンゾーン、周期的な境界条件）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1節]では、銅の電子が原子の間隔の150~倍も進んでから散乱されることを見ました。電子はイオンからの強い力を受けているのに、なぜイオンにぶつからないのでしょうか。

#box[第39巻]#sym.wj;#box[第7節]では、1~次元で等間隔に並んだ壁の中の波が、区間を1~つ進むごとに$ee^(ii K a)$~倍になることを、転送行列で確かめました。

この節では、どんな形の周期的なポテンシャルでも、3~次元でも、同じことが成り立つことを示します。

結晶の中の電子の状態を調べるときの、いちばんの土台です。

#recall(src: [#box[第39巻]#sym.wj;#box[第7節]、#box[第40巻]#sym.wj;#box[第7節]、#box[第52巻]#sym.wj;#box[第2節]、#box[第52巻]#sym.wj;#box[第4節]])[
  - クローニッヒ-ペニー模型（#box[第39巻]#sym.wj;#box[第7節]）：間隔$a$で並んだデルタ関数の壁の中の波は、転送行列の固有ベクトルにとると、区間を1~つ進むごとに$ee^(plus.minus ii K a)$~倍になります。エネルギーは、$cos K a = cos q a + P sin(q a) slash (q a)$（$q = sqrt(2 m E) slash ℏ$、$P = m lambda a slash ℏ^2$、$lambda$は壁の強さ。#box[第39巻]では$q$を$k$と書いた）の右辺が$-1$と$1$のあいだにある帯（許容帯）だけにあります。
  - 同時固有状態（#box[第40巻]#sym.wj;#box[第7節]）：交換するエルミートな演算子$hat(A)$、$hat(B)$（$[hat(A), hat(B)] = 0$）は、共通の固有状態の完全な組をもちます。
  - 逆格子とフーリエ級数（#box[第52巻]#sym.wj;#box[第2節]）：基本並進ベクトル$bold(a)_i$に対して$bold(a)_i dot bold(b)_j = 2 pi delta_(i j)$となる$bold(b)_i$の整数倍の和が逆格子ベクトル$bold(G)$で、すべての格子点$bold(R)$で$ee^(ii bold(G) dot bold(R)) = 1$を満たします。格子の周期をもつ関数は$V(bold(r)) = sum_(bold(G)) V_(bold(G)) ee^(ii bold(G) dot bold(r))$と展開できます。
  - ブリルアンゾーン（#box[第52巻]#sym.wj;#box[第4節]）：$bold(a)_i$の向きに$N_i$~個の単位胞を並べて周期的な境界条件をおくと、許される波数は$bold(k) = sum_i (m_i slash N_i) bold(b)_i$（$m_i$は整数）です。$bold(k)$と$bold(k) + bold(G)$は格子点の上で同じ値をとり、ゾーンの中に$N$~個（単位胞の数）の波数があります。
]

#part[並進の対称性]

#step(1, [格子の並進の演算子])[
  格子点$bold(R)$について、波動関数を$bold(R)$だけずらす演算子を
  $ hat(T)_(bold(R)) psi(bold(r)) = psi(bold(r) + bold(R)) $
  とします。結晶の中の電子のハミルトニアン$hat(H) = -(ℏ^2 slash (2 m)) nabla^2 + V(bold(r))$のポテンシャルは格子の周期をもち、$V(bold(r) + bold(R)) = V(bold(r))$です。#h(1.2pt)$nabla^2$も場所をずらしても形が変わらないので
  $ hat(T)_(bold(R)) (hat(H) psi)(bold(r)) = -ℏ^2 / (2 m) nabla^2 psi(bold(r) + bold(R)) + V(bold(r)) psi(bold(r) + bold(R)) = hat(H) (hat(T)_(bold(R)) psi)(bold(r)) $
  で、$[hat(H), hat(T)_(bold(R))] = 0$です。並進どうしも$hat(T)_(bold(R)) hat(T)_(bold(R')) = hat(T)_(bold(R) + bold(R'))$で、たがいに交換します。
]

#step(2, [並進の固有値])[
  $hat(T)_(bold(R))$はエルミートではありません（エルミート共役は$hat(T)_(-bold(R))$）が、$hat(T)_(bold(R)) + hat(T)_(-bold(R))$と$ii (hat(T)_(bold(R)) - hat(T)_(-bold(R)))$はエルミートで、$hat(H)$とも、たがいにも交換します。

  #box[第40巻]#sym.wj;#box[第7節]から、これらと$hat(H)$の同時固有状態をとれ、それは2~つから作れる$hat(T)_(bold(R))$の固有状態でもあります。

  その固有値を$hat(T)_(bold(R)) psi = c(bold(R)) psi$と書くと、並進を2~回続けることから
  $ c(bold(R) + bold(R')) = c(bold(R)) c(bold(R')) $
  です。周期的な境界条件$psi(bold(r) + N_i bold(a)_i) = psi(bold(r))$から$c(bold(a)_i)^(N_i) = 1$、つまり$c(bold(a)_i) = ee^(2 pi ii m_i slash N_i)$（$m_i$は整数）です。$bold(k) = sum_i (m_i slash N_i) bold(b)_i$とおくと、$bold(a)_i dot bold(b)_j = 2 pi delta_(i j)$から$ee^(ii bold(k) dot bold(a)_i) = ee^(2 pi ii m_i slash N_i)$なので、$bold(R) = sum n_i bold(a)_i$について
  $ c(bold(R)) = product_i c(bold(a)_i)^(n_i) = ee^(ii bold(k) dot bold(R)) $
  です。
]

#theorem(title: [定理　ブロッホの定理])[
  周期的なポテンシャルの中の電子のエネルギーの固有状態は、ブリルアンゾーンの中の波数$bold(k)$を使って
  $ psi_(bold(k)) (bold(r) + bold(R)) = ee^(ii bold(k) dot bold(R)) psi_(bold(k)) (bold(r)) $
  を満たすようにとれます。これは、格子の周期をもつ関数$u_(bold(k)) (bold(r))$（$u_(bold(k)) (bold(r) + bold(R)) = u_(bold(k)) (bold(r))$）を使って
  $ psi_(bold(k)) (bold(r)) = ee^(ii bold(k) dot bold(r)) u_(bold(k)) (bold(r)) $
  と書けることと同じです。この定理をブロッホの定理（Bloch theorem）、この形の波動関数をブロッホ関数（Bloch function）と呼びます。
]

#step(3, [2~つの形が同じであること])[
  $psi_(bold(k))$が定理の1~つ目の式を満たすとき、$u_(bold(k)) (bold(r)) = ee^(-ii bold(k) dot bold(r)) psi_(bold(k)) (bold(r))$とおくと
  $ u_(bold(k)) (bold(r) + bold(R)) = ee^(-ii bold(k) dot (bold(r) + bold(R))) ee^(ii bold(k) dot bold(R)) psi_(bold(k)) (bold(r)) = u_(bold(k)) (bold(r)) $
  で、周期をもちます。逆に$psi = ee^(ii bold(k) dot bold(r)) u$（$u$は周期的）なら、$psi(bold(r) + bold(R)) = ee^(ii bold(k) dot bold(R)) psi(bold(r))$です（図2.1）。
]

#zu("2.1", fig21, [1~次元のブロッホ関数。上から、周期$a$の関数$u(x)$（緑）、$psi = ee^(ii k x) u(x)$の実部（青、$k = 2 pi slash (6 a)$）、確率密度$abs(psi)^2 = abs(u)^2$（橙）。灰の点は格子点。$op("Re") psi$は周期$a$をもたないが、#h(1.2pt)$abs(psi)^2$はどのくり返しの単位でも同じ形をしている。])

#readeq[
  - #strong[どこでも同じ]：$abs(psi_(bold(k)))^2 = abs(u_(bold(k)))^2$は格子の周期をもち、電子は、どの単位胞にも同じ確率でいます。どれかのイオンに捕まることも、散乱されて向きを変えることもない、時間によらない状態です。
  - #strong[$ℏ bold(k)$は運動量ではない]：ポテンシャルが一定でなければ、$psi_(bold(k))$は運動量の演算子$-ii ℏ nabla$の固有状態ではありません（1~つの平面波だけでは書けないため）。$ℏ bold(k)$の意味は、#box[第6節]で調べます。
  - #strong[#box[第39巻]との対応]：#box[第39巻]#sym.wj;#box[第7節]の$K$が、この節の$k$です。
]

#part[エネルギーの帯]

#step(4, [波数はゾーンの中、同じ波数にたくさんの解])[
  $bold(k)$を$bold(k) + bold(G)$にかえても、$ee^(ii (bold(k) + bold(G)) dot bold(R)) = ee^(ii bold(k) dot bold(R))$なので、同じ並進の固有値です。そこで、$bold(k)$はブリルアンゾーンの中にとります。

  1~つの$bold(k)$について、$u_(bold(k))$は、単位胞の中で周期的な境界条件をもつ方程式
  $ (-ℏ^2 / (2 m) (nabla + ii bold(k))^2 + V(bold(r))) u_(bold(k)) = E u_(bold(k)) $
  の解です（$ee^(ii bold(k) dot bold(r)) u$を$hat(H)$に入れて$ee^(ii bold(k) dot bold(r))$で割ったもの）。限られた領域の固有値の問題なので、解はとびとびです。

  低い順に番号$n = 1, 2, dots$をつけて$E_n (bold(k))$と書き、$n$を帯の番号と呼びます。$bold(k)$を動かすと$E_n (bold(k))$は連続に変わり、エネルギーの帯（バンド）になります。

  1~つの帯には、ゾーンの中の$N$~個の波数の状態があります。
]

#step(5, [平面波で展開する])[
  周期的な$u_(bold(k))$を#box[第52巻]#sym.wj;#box[第2節]のフーリエ級数$u_(bold(k)) = sum_(bold(G)) c_(bold(G)) ee^(ii bold(G) dot bold(r))$で書くと
  $ psi_(bold(k)) (bold(r)) = sum_(bold(G)) c_(bold(G)) ee^(ii (bold(k) + bold(G)) dot bold(r)) $
  です。$V = sum_(bold(G)) V_(bold(G)) ee^(ii bold(G) dot bold(r))$といっしょにシュレディンガー方程式に入れます。$V psi_(bold(k))$は$V_(bold(G'')) c_(bold(G')) ee^(ii (bold(k) + bold(G') + bold(G'')) dot bold(r))$の和なので、$ee^(ii (bold(k) + bold(G)) dot bold(r))$の係数には$bold(G'') = bold(G) - bold(G')$の項が集まります。

  係数をくらべると、すべての$bold(G)$について
  $ ((ℏ^2 abs(bold(k) + bold(G))^2) / (2 m) - E) c_(bold(G)) + sum_(bold(G')) V_(bold(G) - bold(G')) c_(bold(G')) = 0 $
  です。#strong[周期的なポテンシャルが混ぜるのは、波数が逆格子ベクトルだけちがう平面波どうしだけ]です。
]

#example("read-3",split:false,title: [空の格子])[
  ポテンシャルを0に近づけた極限を、空の格子（empty lattice）と呼びます。このとき、ステップ5の式から$V$の和が消えるので、1~つの$bold(G)$だけで$c_(bold(G)) != 0$の解
  $ E = (ℏ^2 abs(bold(k) + bold(G))^2) / (2 m) $
  が出ます。自由な電子の放物線を、逆格子ベクトルだけずらしてゾーンの中に集めたものです。1~次元（$G$は$2 pi slash a$の整数倍）で$E_1 = ℏ^2 (pi slash a)^2 slash (2 m)$を単位にすると、ゾーンの境目$k = pi slash a$では、$G = 0$と$G = -2 pi slash a$の2~つの放物線が同じ$E = E_1$になり、$k = 0$では$G = plus.minus 2 pi slash a$の2~つが$4 E_1$で重なります（図2.2）。

  ポテンシャルがあると、この重なり（縮退）がとけて、エネルギーにすき間ができます（#box[第3節]）。
]

#zu("2.2", fig22, [1~次元の空の格子のエネルギー$E = ℏ^2 (k + G)^2 slash (2 m)$を、ゾーン$abs(k) <= pi slash a$に描いたもの（$E_1 = ℏ^2 (pi slash a)^2 slash (2 m)$）。青は$G = 0$、橙は$G = plus.minus 2 pi slash a$、緑は$G = plus.minus 4 pi slash a$。境目と中心で、ちがう$G$の放物線が同じエネルギーになる。])

#stuck[
  #qa(
    [イオンは電子に強い力をおよぼすのに、ブロッホ関数の電子が散乱されないのはなぜですか。],
    [ブロッホ関数は、周期的に並んだイオンの力をすべて入れたハミルトニアンの、エネルギーの固有状態だからです。イオンの力の効果は、周期関数$u_(bold(k))$の形に、すでに入っています。固有状態は時間がたっても位相が変わるだけで、別の$bold(k)$の状態には移りません。状態を移すのは、ハミルトニアンに入っていない、周期からのずれ（原子の振動や不純物）だけです。],
  )
]

#misread[
  「ブロッホの定理は、ポテンシャルが弱いときの近似」というのは誤りです。定理は、ポテンシャルが格子の周期をもつことだけから導いたので、ポテンシャルがどんなに強くても成り立ちます。

  ポテンシャルが強いと、$u_(bold(k))$は単位胞の中で大きく変わる関数になります（#box[第4節]）。弱いときの近似は、ステップ5の式を少ない平面波で解く#box[第3節]の方法のほうです。
]

#summary[周期的なポテンシャルの中の固有状態は$psi_(bold(k)) = ee^(ii bold(k) dot bold(r)) u_(bold(k))$の形で、$bold(k)$はゾーンの中です。\ 1~つの$bold(k)$にとびとびの解があり、$bold(k)$を動かすとエネルギーの帯$E_n (bold(k))$になります。]

#exercise("E2-0", [1周したときの位相],kind:[例題])[
間隔$a>0$の格子で、波動関数が$psi(x+a)=-ii psi(x)$を満たします。#h(1.2pt)$-pi slash a < k <= pi slash a$の範囲でブロッホ波数を求めてください。この状態を周期境界条件の下で実現するには、単位胞が最少でいくつ必要ですか。
]

#part[確認問題]

#exercise("s2.1", [2.1])[
  ブロッホの定理を確かめます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1~次元で$V(x + a) = V(x)$のとき、$hat(T)_a psi(x) = psi(x + a)$と$hat(H)$が交換することを示しなさい。],
    [(2)　6~個の単位胞の輪（周期的な境界条件）で、並進の固有値$c(a)$としてとれる値と、それにあたるゾーンの中の$k$をすべて求めなさい。また、$hat(T)_a psi = ee^(ii k a) psi$なら$u(x) = ee^(-ii k x) psi(x)$が周期$a$をもつことを示しなさい。],
    [(3)　波数$bold(k)$と$bold(k')$のブロッホ関数で、$bold(k') - bold(k)$が逆格子ベクトルでなければ、内積が0になることを、$hat(T)_(bold(R))$が内積を変えないことを使って示しなさい。],
  )
]

#exercise("s2.2", [2.2])[
  空の格子の帯を調べます（$E_1 = ℏ^2 (pi slash a)^2 slash (2 m)$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1~次元の空の格子で、$k = 0$と$k = pi slash a$での、低いほうから3~つのエネルギーを$E_1$を単位として求めなさい。],
    [(2)　$V(x) = 2 V_1 cos(2 pi x slash a)$のとき、0でない$V_G$を求め、ステップ5の式で$c_G$と結びつく$c_(G')$と、その係数を答えなさい。],
    [(3)　単純立方格子（1辺$a$）の空の格子で、$bold(k) = 0$の、0の次に低いエネルギーと、その縮退の数を求めなさい。],
  )
]

#exercise("s2.3", [2.3])[
  帯の性質を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ポテンシャルが実数のとき、$psi_(bold(k))$の複素共役が同じエネルギーの固有状態で、波数が$-bold(k)$のブロッホ関数であることを示し、$E_n (-bold(k)) = E_n (bold(k))$を導きなさい。],
    [(2)　#box[第39巻]#sym.wj;#box[第7節]の式で$P = 0$とすると$cos K a = cos q a$です。これが、空の格子の帯$E = ℏ^2 (K + G)^2 slash (2 m)$と同じであることを示しなさい。],
    [(3)　ステップ4の$u_(bold(k))$の方程式を、$psi = ee^(ii bold(k) dot bold(r)) u$をシュレディンガー方程式に入れて導きなさい。],
  )
]

#deepdive[
  ブロッホは1928~年の学位論文で、この定理を結晶の電子に使いました。1~次元の周期的な係数の微分方程式の同じ性質は、数学ではフロケの定理（1883~年）として知られていました。

  同じ考えは、電子だけでなく、周期的な構造の中を進むすべての波に使えます。屈折率が光の波長ほどの周期で変わる物質（フォトニック結晶）では、光のエネルギーにも帯とすき間ができ、ある色の光が中を進めなくなります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([並進の演算子からブロッホの定理を導き、2~つの形が同じことを示せる], [ステップ1〜3、定理、図2.1、式を読む、手が止まりやすいところ、確認問題2.1]),
  ([波数をゾーンにとり、エネルギーの帯を説明できる], [ステップ4、よくある誤解、確認問題2.3]),
  ([平面波の展開で、ポテンシャルが混ぜる平面波を示し、空の格子の帯を描ける], [ステップ5、#study-ref("read-3")[解説例「空の格子」]、図2.2、確認問題2.2]),
)

#nextsec([第3節　バンドギャップ])[
  ポテンシャルが弱いとき、ゾーンの境目で縮退した2~つの平面波を、縮退のある摂動論で混ぜます。エネルギーにすき間（バンドギャップ）が開き、その大きさはポテンシャルのフーリエ係数で決まります。
]
]
