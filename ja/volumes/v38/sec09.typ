#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：無限井戸の基底状態の確率密度 |φ₁|² = (2/L)sin²(πx/L)（青）。期待値 ⟨x⟩ = L/2（縦の破線）と、
// ⟨x⟩ ± σ_x（σ_x = L√(1/12 − 1/(2π²)) ≈ 0.181L）の範囲を薄く塗る。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 6.0
  let sy = 1.0
  let sg = calc.sqrt(1 / 12 - 1 / (2 * calc.pi * calc.pi))
  rect(((0.5 - sg) * sx, 0), ((0.5 + sg) * sx, 2.15 * sy), fill: c.blue-l, stroke: none)
  line((0, 0), (1.1 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.12 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((0, 0), (0, 2.45 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 2.5 * sy), anchor: "south", lab(size: 8pt)[$|phi_1|^2$])
  for (v, t) in ((1, [$1 slash L$]), (2, [$2 slash L$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((1 * sx, 0), (1 * sx, -0.08), stroke: 0.5pt + c.sub)
  content((1 * sx, -0.12), anchor: "north", lab(size: 8pt)[$L$])
  fplot(x => 2 * calc.pow(calc.sin(calc.pi * x), 2), 0, 1, sx: sx, sy: sy, n: 200, stroke: 1.4pt + c.blue)
  line((0.5 * sx, 0), (0.5 * sx, 2.3 * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((0.5 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[$chevron.l x chevron.r = L slash 2$])
  line(((0.5 - sg) * sx, 2.25 * sy), ((0.5 + sg) * sx, 2.25 * sy), stroke: 0.8pt + c.blue, mark: (start: ">", end: ">", fill: c.blue, scale: 0.35))
  content(((0.5 + sg) * sx + 0.1, 2.25 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$2 sigma_x$])
})

// 図9.2：無限井戸で ψ = (φ₁e^(−iE₁t/ℏ) + φ₂e^(−iE₂t/ℏ))/√2のときの位置の期待値 ⟨x⟩ = L/2 − (16L/(9π²))cos ωt（上、青）と、
// 運動量の期待値 ⟨p⟩ = (8ℏ/(3L)) sin ωt（下、橙）。横は ωt（0〜4π）、ω = (E₂ − E₁)/ℏ。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.6
  let a = 16 / (9 * calc.pi * calc.pi)
  // 上：⟨x⟩/Lを0〜1で描く（縦2.0~cm）
  let y0 = 2.6
  let sy1 = 2.0
  line((0, y0), (13.3 * sx, y0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((13.4 * sx, y0), anchor: "west", lab(size: 8pt)[$omega t$])
  line((0, y0), (0, y0 + 1.15 * sy1), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0.1, y0 + 1.15 * sy1), anchor: "west", lab(size: 8pt, fill: c.blue)[$chevron.l x chevron.r$])
  for (v, t) in ((0.5, [$L slash 2$]), (1, [$L$])) {
    line((0, y0 + v * sy1), (-0.08, y0 + v * sy1), stroke: 0.5pt + c.sub)
    content((-0.12, y0 + v * sy1), anchor: "east", lab(size: 8pt)[#t])
  }
  line((0, y0 + 0.5 * sy1), (4 * calc.pi * sx, y0 + 0.5 * sy1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(..range(0, 201).map(i => { let t = 4 * calc.pi * i / 200; (t * sx, y0 + (0.5 - a * calc.cos(t)) * sy1) }), stroke: 1.3pt + c.blue)
  // 下：⟨p⟩ を ℏ/L単位で、−3〜3（縦 ±1.05~cm）
  let sy2 = 0.35
  line((0, 0), (13.3 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((13.4 * sx, 0), anchor: "west", lab(size: 8pt)[$omega t$])
  line((0, -3.1 * sy2), (0, 3.4 * sy2), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0.1, 3.4 * sy2), anchor: "west", lab(size: 8pt, fill: c.orange)[$chevron.l p chevron.r$])
  for (v, t) in ((8 / 3, [$8 ℏ slash (3 L)$]), (-8 / 3, [$-8 ℏ slash (3 L)$])) {
    line((0, v * sy2), (-0.08, v * sy2), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy2), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(t => 8 / 3 * calc.sin(t), 0, 4 * calc.pi, sx: sx, sy: sy2, n: 200, stroke: 1.3pt + c.orange)
  for (v, t) in ((calc.pi, [$pi$]), (2 * calc.pi, [$2 pi$]), (3 * calc.pi, [$3 pi$]), (4 * calc.pi, [$4 pi$])) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, y0 - 0.12), anchor: "north", lab(size: 8pt)[#t])
    line((v * sx, y0), (v * sx, y0 - 0.08), stroke: 0.5pt + c.sub)
  }
})

#opener(no: 9, title: [演算子と期待値], subtitle: [波動関数から、位置・運動量・エネルギーの平均を取り出す])

#goals(time: [80〜100分],
  [位置の#strong[量子力学の期待値] $chevron.l x chevron.r = integral psi^* x psi dif x$を確率解釈から導き、広がり（標準偏差）を計算できる],
  [運動量を微分の#strong[演算子] $hat(p) = -ii ℏ partial slash partial x$で表す理由を説明し、運動量の期待値を計算できる],
  [#strong[ハミルトニアン演算子]でシュレディンガー方程式を書き、エネルギーの期待値を、定常状態と重ね合わせで求められる],
)

#prereq[第34巻第3節（期待値と分散）、第14巻第2節（ハミルトニアン）、第5節（確率流）、第7節（無限井戸）、第8節（重ね合わせ）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

波動関数は、粒子がどこに見つかるかを確率で教えてくれます。けれども、実験でくらべたいのは、位置の平均や、運動量、エネルギーの値です。

古典力学では、位置と運動量が分かれば、エネルギーも決まりました。量子力学では、それぞれの量を、波動関数からどう取り出せばよいのでしょうか。

この節では、確率の期待値から出発して、位置・運動量・エネルギーを波動関数から取り出す道具（演算子）を作ります。

エネルギーを取り出す演算子は、解析力学のハミルトニアンそのものの形をしていて、シュレディンガー方程式を短く書けるようにします。

#recall(src: [第34巻第3節、第14巻第2節、第5節、第7・#box[8節]])[
  - 期待値と分散（第34巻第3節）：確率変数$X$の確率密度関数を$p(x)$とすると、期待値は$chevron.l X chevron.r = integral x p(x) dif x$、関数の期待値は$chevron.l g(X) chevron.r = integral g(x) p(x) dif x$です。分散は$sigma^2 = chevron.l X^2 chevron.r - chevron.l X chevron.r^2$です（$p(x)$は運動量ではありません）。
  - ハミルトニアン（第14巻第2節）：運動量と座標で書いたエネルギーで、ポテンシャル$V(x)$の中の粒子では$H = p^2 slash (2 m) + V(x)$です。
  - 確率流（第5節）：$j = (ℏ slash m) op("Im")(psi^* partial psi slash partial x)$で、$partial |psi|^2 slash partial t = -partial j slash partial x$です。
  - 無限井戸と重ね合わせ（第7・#box[8節]）：$phi_n = sqrt(2 slash L) sin(n pi x slash L)$は直交して規格化されていて、$E_n = n^2 pi^2 ℏ^2 slash (2 m L^2)$です。$psi = sum c_n phi_n ee^(-ii E_n t slash ℏ)$、$sum |c_n|^2 = 1$です。
]

#part[位置と運動量の期待値]

#step(1, [位置の期待値])[
  位置の確率密度は$|psi|^2$なので、位置の期待値と、位置の関数$f(x)$の期待値は
  $ chevron.l x chevron.r = integral x |psi|^2 dif x = integral psi^* x psi dif x, quad chevron.l f(x) chevron.r = integral psi^* f(x) psi dif x $
  です。広がりは、標準偏差$sigma_x = sqrt(chevron.l x^2 chevron.r - chevron.l x chevron.r^2)$で表します。期待値は、1~つの粒子を長い時間見た平均ではありません。

  同じように準備した粒子の位置をたくさん測ったときの、測った値の平均です。
]

#step(2, [運動量の期待値を作る])[
  古典力学では、運動量は$m upright(d) x slash upright(d) t$です。そこで、位置の期待値の変わり方を調べます。確率の連続の式$partial |psi|^2 slash partial t = -partial j slash partial x$を使い、部分積分すると（遠くでは$psi$も$j$も0）
  $ (dif chevron.l x chevron.r) / (dif t) = integral x (partial |psi|^2) / (partial t) dif x = -integral x (partial j) / (partial x) dif x = integral j dif x $
  です。$m$をかけて、$j = (ℏ slash m) op("Im")(psi^* partial psi slash partial x)$を入れると
  $ m (dif chevron.l x chevron.r) / (dif t) = ℏ op("Im") integral psi^* (partial psi) / (partial x) dif x $
  です。ここで、$integral (psi^* psi' + psi (psi^*)') dif x = integral (|psi|^2)' dif x = 0$なので、$integral psi^* psi' dif x$の実部は0です。純虚数$ii b$の虚部は$b = -ii (ii b)$なので
  $ m (dif chevron.l x chevron.r) / (dif t) = integral psi^* (-ii ℏ (partial psi) / (partial x)) dif x $
  と書けます。右辺を、運動量の期待値$chevron.l p chevron.r$と決めます。
]

#step(3, [演算子])[
  ステップ2の右辺は、$psi$に「$-ii ℏ$をかけて$x$で微分する」という操作をしてから、$psi^*$をかけて積分したものです。

  このように、関数に作用して別の関数を作る操作を、演算子と呼びます。位置の演算子$hat(x)$は「$x$をかける」、運動量の演算子$hat(p)$は「$-ii ℏ partial slash partial x$をほどこす」です。

  平面波では$hat(p) ee^(ii k x) = ℏ k ee^(ii k x)$で、第4節の「微分が運動量を取り出す」が、演算子の言葉になっています。
]

#definition(title: [定義　演算子と量子力学の期待値])[
  関数に作用して別の関数を作る操作を、#strong[演算子]（operator）と呼び、$hat(p)$のように上に山の印をつけて書きます。

  位置の演算子は$hat(x) psi = x psi$、運動量の演算子は
  $ hat(p) psi = -ii ℏ (partial psi) / (partial x) $
  です。規格化された波動関数$psi$での、演算子$hat(A)$で表される量の期待値
  $ chevron.l A chevron.r = integral psi^* hat(A) psi dif x $
  を、#strong[量子力学の期待値]（expectation value）と呼びます。
]

#readeq[
  - #strong[順番]：演算子は右の$psi$に作用させ、そのあとで左から$psi^*$をかけます。$psi^* hat(p) psi$と$hat(p)(psi^* psi)$は別物です。
  - #strong[実数]：ステップ2から、$chevron.l p chevron.r$は実数です（$-ii$が、純虚数の積分を実数にします）。
  - #strong[実数の波動関数]：$psi$が実数の関数（に場所によらない位相をかけたもの）なら、$integral psi^* psi' dif x = [abs(psi)^2 slash 2] = 0$で、$chevron.l p chevron.r = 0$です。井戸の定常状態がこの例です。
  - #strong[単位]：$psi^* psi dif x$は単位のない数なので、$chevron.l A chevron.r$は$A$と同じ単位です。$ℏ partial slash partial x$の単位はkg·m/sで、運動量と同じです。
]

#zu("9.1", fig91, [無限井戸の基底状態の確率密度（青）。位置の期待値は$L slash 2$（橙の破線）、標準偏差は$sigma_x approx 0.18 L$（塗った範囲が$chevron.l x chevron.r plus.minus sigma_x$）。])

#part[エネルギーの演算子]

#step(4, [ハミルトニアン演算子])[
  古典的なハミルトニアン$H = p^2 slash (2 m) + V(x)$の$p$を、演算子$hat(p)$におきかえます。$hat(p)$を2~回ほどこすと$hat(p)^2 = (-ii ℏ)^2 partial^2 slash partial x^2 = -ℏ^2 partial^2 slash partial x^2$なので
  $ hat(H) = hat(p)^2 / (2 m) + V(x) = -ℏ^2 / (2 m) (partial^2) / (partial x^2) + V(x) $
  です。これは、シュレディンガー方程式の右辺の操作そのものです。したがって、シュレディンガー方程式は$ii ℏ partial psi slash partial t = hat(H) psi$、時間に依存しない方程式は$hat(H) phi = E phi$と書けます。

  $hat(H)$をほどこすと定数倍$E$になる関数が、エネルギー固有関数です。
]

#definition(title: [定義　ハミルトニアン演算子])[
  ポテンシャルエネルギー$V(x)$の中の粒子で、ハミルトニアンの$p$を$hat(p)$にした
  $ hat(H) = hat(p)^2 / (2 m) + V(x) = -ℏ^2 / (2 m) (partial^2) / (partial x^2) + V(x) $
  を、#strong[ハミルトニアン演算子]（Hamiltonian operator）と呼びます。

  シュレディンガー方程式は$ii ℏ partial psi slash partial t = hat(H) psi$です。
]

#step(5, [エネルギーの期待値])[
  定常状態$phi_n ee^(-ii E_n t slash ℏ)$では、$hat(H) phi_n = E_n phi_n$なので$chevron.l H chevron.r = E_n integral |phi_n|^2 dif x = E_n$です。重ね合わせ$psi = sum c_n phi_n ee^(-ii E_n t slash ℏ)$では、$hat(H) psi = sum c_n E_n phi_n ee^(-ii E_n t slash ℏ)$と直交性から
  $ chevron.l H chevron.r = sum_n |c_n|^2 E_n $
  です。位相$ee^(-ii E_n t slash ℏ)$は絶対値の2乗で消えるので、エネルギーの期待値は時刻によりません。エネルギーの保存が、期待値の形で成り立っています。
]

#example("read-9",split:false,title: [無限井戸の基底状態の広がり])[
  幅$L$の無限井戸の基底状態$phi_1 = sqrt(2 slash L) sin(pi x slash L)$で、位置と運動量の期待値と広がりを求めます。確率密度は$x = L slash 2$について左右対称なので$chevron.l x chevron.r = L slash 2$です。

  $x^2$をかけた積分は、$sin^2 theta = (1 - cos 2 theta) slash 2$と書きかえ、$cos$の項を2~回部分積分すると
  $ chevron.l x^2 chevron.r = 2 / L integral_0^L x^2 sin^2(pi x slash L) dif x = L^2 (1 / 3 - 1 / (2 pi^2)) $
  です。したがって$sigma_x = L sqrt(1 slash 12 - 1 slash (2 pi^2)) approx 0.181 L$です（図9.1）。$phi_1$は実数なので$chevron.l p chevron.r = 0$です。$hat(p)^2 phi_1 = -ℏ^2 phi''_1 = (pi ℏ slash L)^2 phi_1$なので、$chevron.l p^2 chevron.r = (pi ℏ slash L)^2$、$sigma_p = pi ℏ slash L$です。積は
  $ sigma_x sigma_p approx 0.181 L dot (pi ℏ) / L approx 0.57 ℏ $
  です。井戸をせまくすると、位置の広がりは小さくなり、運動量の広がりは大きくなって、積は変わりません。
]

#step(6, [位置と運動量の期待値は、古典と同じ関係で結ばれる])[
  第8節の、$phi_1$と$phi_2$を同じ割合で重ね合わせた状態では、位置の期待値は
  $ chevron.l x chevron.r = L / 2 - (16 L) / (9 pi^2) cos omega t, quad omega = (E_2 - E_1) / ℏ $
  で、井戸の中を往復します（確認問題9.2）。運動量の期待値は、ステップ2から$chevron.l p chevron.r = m upright(d) chevron.l x chevron.r slash upright(d) t$で、$chevron.l x chevron.r$が中央を通るとき大きさが最大、折り返すとき0です（図9.2）。

  期待値どうしが、古典的な粒子と同じ関係で結ばれているのです。
]

#zu("9.2", fig92, [$phi_1$と$phi_2$を同じ割合で重ね合わせた状態の、位置の期待値（上）と運動量の期待値（下）。$chevron.l p chevron.r$は$m upright(d) chevron.l x chevron.r slash upright(d) t$に等しく、$chevron.l x chevron.r$が中央を通るとき大きさが最大になる。])

#stuck[
  #qa(
    [$chevron.l p^2 chevron.r$を計算するとき、$chevron.l p chevron.r^2$とは何が違うのですか。],
    [$chevron.l p^2 chevron.r$は、$hat(p)$を2~回ほどこした$hat(p)^2 psi = -ℏ^2 psi''$の期待値で、運動量の2乗の平均です。$chevron.l p chevron.r^2$は平均の2乗です。その差が分散$sigma_p^2$で、#study-ref("read-9")[解説例「無限井戸の基底状態の広がり」]の基底状態では、平均は0でも、2乗の平均は0ではありません。],
  )
]

#misread[
  「期待値は、最も確率の高い値だ」は誤りです。期待値は、たくさん測った値の平均です。

  第7節の$phi_2$のように確率密度に2~つの山があると、期待値$L slash 2$が、粒子がけっして見つからない点（$phi_2 = 0$）にきます。
]

#summary[量の期待値は$chevron.l A chevron.r = integral psi^* hat(A) psi dif x$で、運動量の演算子は$hat(p) = -ii ℏ partial slash partial x$です。\ ハミルトニアン演算子で、シュレディンガー方程式は$ii ℏ partial psi slash partial t = hat(H) psi$と書けます。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  $sigma$、$k_0$を正の定数として、次の波動関数を考えます。
  $ psi = (2 pi sigma^2)^(-1 slash 4) ee^(-x^2 slash (4 sigma^2)) ee^(ii k_0 x) $
  $integral_(-infinity)^infinity ee^(-x^2 slash (2 sigma^2)) dif x = sqrt(2 pi) sigma$、$integral_(-infinity)^infinity x^2 ee^(-x^2 slash (2 sigma^2)) dif x = sqrt(2 pi) sigma^3$を使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$psi$が規格化されていることと、$chevron.l x chevron.r = 0$、$sigma_x = sigma$を示しなさい。],
    [(2)　$chevron.l p chevron.r = ℏ k_0$を示しなさい。],
    [(3)　$chevron.l p^2 chevron.r = ℏ^2 k_0^2 + ℏ^2 slash (4 sigma^2)$を示し、$sigma_x sigma_p$を求めなさい。],
  )
]

#exercise("s9.2", [9.2])[
  幅$L$の無限井戸で、次の重ね合わせを考えます。
  $ psi = 1 / sqrt(2) (phi_1 ee^(-ii E_1 t slash ℏ) + phi_2 ee^(-ii E_2 t slash ℏ)) $
  $integral_0^L phi_1 x phi_2 dif x = -16 L slash (9 pi^2)$、$integral_0^L phi_1 phi'_2 dif x = -8 slash (3 L)$、$integral_0^L phi_2 phi'_1 dif x = 8 slash (3 L)$を使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　エネルギーの期待値を、$E_1$で表しなさい。],
    [(2)　$chevron.l x chevron.r = L slash 2 - (16 L slash (9 pi^2)) cos omega t$（$omega = (E_2 - E_1) slash ℏ$）を示しなさい。],
    [(3)　$chevron.l p chevron.r$を演算子で計算し、$m upright(d) chevron.l x chevron.r slash upright(d) t$と等しいことを確かめなさい。],
  )
]

#exercise("s9.3", [9.3])[
  $psi$は数直線上で規格化され、必要な微分と積分ができるとします。無限遠では$psi$と$psi'$が十分速く0に近づきます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$hat(p)(x psi) - x (hat(p) psi) = -ii ℏ psi$を示しなさい。],
    [(2)　部分積分で$chevron.l p^2 chevron.r = ℏ^2 integral |psi'|^2 dif x$を示し、$chevron.l p^2 chevron.r$が負にならないことを確かめなさい。],
    [(3)　定常状態では、どんな量の期待値（演算子が時刻を含まないもの）も時刻によらないことを示しなさい。],
  )
]

#deepdive[
  確認問題9.3(1)の関係は、位置と運動量の交換関係と呼ばれ、第40巻第7節「交換関係」の出発点になります。

  位置と運動量の広がりの積に下限があることは、第39巻第8節「不確定性関係」でまとめます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([位置の期待値と広がりを計算できる], [ステップ1、図9.1、#study-ref("read-9")[解説例「無限井戸の基底状態の広がり」]、よくある誤解、確認問題9.1]),
  ([運動量の演算子の理由を説明し、運動量の期待値を計算できる], [ステップ2・3・6、定義（演算子と量子力学の期待値）、式を読む、図9.2、確認問題9.1〜9.3]),
  ([ハミルトニアン演算子で方程式を書き、エネルギーの期待値を求められる], [ステップ4・5、定義（ハミルトニアン演算子）、手が止まりやすいところ、確認問題9.2・9.3(3)]),
)

#nextsec([第10節　運動量表示と波束])[
  波動関数を波数（運動量）の成分に分け、運動量の確率分布と、波束が広がっていくようすを計算します。
]
]
