#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：波数kの1~つの成分e^(ikx)の係数c(t)の時間変化。シュレディンガー方程式ではc = e^(−iωt)（ω = ℏk²/(2m)）で、
// 実部cos ωt（青）と虚部 −sin ωt（青の破線）が振動し、絶対値 |c| = 1（緑）は変わらない。拡散方程式でD = ℏ/(2m)と
// 同じ大きさの係数にするとc = e^(−Dk²t) = e^(−ωt)（橙）で、減っていく。横は ωt（0〜4π）。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 1.0
  line((0, 0), (13.4 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((13.4 * sx, -0.12), anchor: "north", lab(size: 8pt)[$omega t$])
  line((0, -1.25 * sy), (0, 1.45 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  for (v, t) in ((1, [$1$]), (-1, [$-1$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  // 目盛りの文字は、虚部の破線が横軸を横切る側を避けて置く（π・3π は右下、2π は左下）
  for (v, t, anc, dx) in ((calc.pi, [$pi$], "north-west", 0.05), (2 * calc.pi, [$2 pi$], "north-east", -0.05), (3 * calc.pi, [$3 pi$], "north-west", 0.05), (4 * calc.pi, [$4 pi$], "north", 0)) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx + dx, -0.12), anchor: anc, lab(size: 8pt)[#t])
  }
  line((0, 1 * sy), (4 * calc.pi * sx, 1 * sy), stroke: 1.2pt + c.green)
  fplot(t => calc.cos(t), 0, 4 * calc.pi, sx: sx, sy: sy, n: 200, stroke: 1.1pt + c.blue)
  fplot(t => -calc.sin(t), 0, 4 * calc.pi, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  fplot(t => calc.exp(-t), 0, 4 * calc.pi, sx: sx, sy: sy, n: 200, stroke: 1.2pt + c.orange)
  let lx = 4 * calc.pi * sx + 0.55
  for (k, col, txt, dsh) in ((0, c.green, [$|c| = 1$], false), (1, c.blue, [$op("Re") c = cos omega t$], false), (2, c.blue, [$op("Im") c = -sin omega t$], true), (3, c.orange, [拡散：$ee^(-omega t)$], false)) {
    let y = 1.4 - k * 0.38
    line((lx, y), (lx + 0.45, y), stroke: if dsh { (paint: col, thickness: 0.9pt, dash: "dashed") } else { 1.2pt + col })
    content((lx + 0.55, y), anchor: "west", lab(size: 8pt, fill: col, txt))
  }
})

#opener(no: 4, title: [シュレディンガー方程式], subtitle: [平面波の微分から、波動関数の時間変化を決める方程式を作る])

#goals(time: [70〜90分],
  [平面波を時刻と場所で微分すると、エネルギーと運動量が取り出せることを確かめ、自由な粒子の波が満たす方程式を導ける],
  [ポテンシャルエネルギーを加えた#strong[シュレディンガー方程式]を書き、各項の意味と、方程式が線形で時刻について1~階の式になる理由を説明できる],
  [一定のポテンシャルの中で、エネルギーの決まった粒子の波長を求め、$E < V_0$の場所では波が指数関数で減ることを確かめられる],
)

#prereq[第3節（ド・ブロイの関係）、第11巻第1・#box[4節]（波動方程式、複素表示）、第15巻第9節（拡散方程式）、第3巻第6節（重ね合わせの原理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節で、運動量とエネルギーの決まった自由な粒子の波動関数は、平面波$ee^(ii (k x - omega t))$で表せることを学びました。

けれども、原子核に引かれる電子のように、多くの粒子は力を受けて運動します。また、波束のように、たくさんの平面波を重ねた状態もあります。

そのような波動関数が時間とともにどう変わるかを決めるには、弦の波動方程式にあたる方程式が要ります。

この節では、平面波の性質から、その方程式を組み立てます。量子力学で、ニュートンの運動方程式の役をする方程式です。

#recall(src: [第3節、第11巻第1・#box[4節]、第15巻第9節、第3巻第6節])[
  - ド・ブロイの関係（第3節）：$p = ℏ k$、$E = ℏ omega$です。自由な粒子の分散関係は$omega = ℏ k^2 slash (2 m)$でした。
  - 波動方程式（第11巻第1・#box[4節]）：弦の波は$partial^2 u slash partial t^2 = v^2 partial^2 u slash partial x^2$に従います。$ee^(ii (k x - omega t))$を入れると、時刻での微分は$-ii omega$の、場所での微分は$ii k$のかけ算になり、分散関係$omega^2 = v^2 k^2$が出ます。
  - 拡散方程式（第15巻第9節）：$partial T slash partial t = D partial^2 T slash partial x^2$（$D > 0$）では、波打つ形$sin k x$の山と谷が、$ee^(-D k^2 t)$の割合で小さくなり、ならされていきました。
  - 重ね合わせの原理（第3巻第6節）：線形同次の微分方程式では、解の定数倍や、解どうしの和も、また解になります。
]

#part[平面波が満たす方程式]

#step(1, [微分が、エネルギーと運動量を取り出す])[
  平面波$psi = A ee^(ii (k x - omega t))$を微分すると
  $ (partial psi) / (partial t) = -ii omega psi, quad (partial psi) / (partial x) = ii k psi, quad (partial^2 psi) / (partial x^2) = -k^2 psi $
  です。それぞれに定数をかけて、ド・ブロイの関係を使うと
  $ ii ℏ (partial psi) / (partial t) = ℏ omega psi = E psi, quad -ii ℏ (partial psi) / (partial x) = ℏ k psi = p psi, quad -ℏ^2 (partial^2 psi) / (partial x^2) = (ℏ k)^2 psi = p^2 psi $
  です。平面波では、時刻での微分がエネルギーの値を、場所での微分が運動量の値を取り出します。
]

#step(2, [自由な粒子の方程式])[
  自由な粒子では$E = p^2 slash (2 m)$です。ステップ1を使うと、この関係は
  $ ii ℏ (partial psi) / (partial t) = -ℏ^2 / (2 m) (partial^2 psi) / (partial x^2) $
  という方程式になります。実際、平面波を入れると、左辺と右辺はそれぞれ
  $ ii ℏ (-ii omega) psi = ℏ omega psi, quad -ℏ^2 / (2 m) (-k^2) psi = (ℏ^2 k^2) / (2 m) psi $
  で、$omega = ℏ k^2 slash (2 m)$なので等しくなります。どんな$k$の平面波も、この方程式を満たします。方程式は$psi$について線形なので、重ね合わせの原理から、平面波をいくつ重ねた波束も、やはりこの方程式を満たします。
]

#step(3, [時刻について1~階で、$ii$がつく])[
  この方程式は、弦の波動方程式とちがい、時刻については1~階です。そのため、ある時刻の$psi(x)$を決めれば、その後の$psi$がすべて決まります（第26巻第1節）。

  波動関数が粒子の状態をすべて表しているなら、そうなっているはずです。

  1~階という点では、拡散方程式と同じ形です。両辺を$ii ℏ$で割ると
  $ (partial psi) / (partial t) = (ii ℏ) / (2 m) (partial^2 psi) / (partial x^2) $
  で、拡散方程式の$D$を虚数$ii ℏ slash (2 m)$に変えたものです。波数$k$の成分$c(t) ee^(ii k x)$を入れると、拡散方程式では$c = ee^(-D k^2 t)$で減っていきますが、この方程式では$c = ee^(-ii omega t)$で、絶対値は1のまま、位相だけが回ります（図4.1）。$ii$があるので、波は減らずに伝わるのです。
]

#zu("4.1", fig41, [1~つの波数の成分の係数$c(t)$。シュレディンガー方程式では$c = ee^(-ii omega t)$の実部（青）と虚部（青の破線）が振動し、絶対値は1（緑）のまま。拡散方程式で同じ大きさの係数にすると（橙）、減っていく。])

#part[ポテンシャルを入れる]

#step(4, [力を受ける粒子])[
  力を受ける粒子では、ポテンシャルエネルギーを$V(x)$として、力学的エネルギー
  $ E = p^2 / (2 m) + V(x) $
  が保存されます。ステップ1と同じように、$E$を$ii ℏ partial slash partial t$に、$p^2$を$-ℏ^2 partial^2 slash partial x^2$におきかえ、$V(x)$はそのまま$psi$にかけると
  $ ii ℏ (partial psi) / (partial t) = -ℏ^2 / (2 m) (partial^2 psi) / (partial x^2) + V(x) psi $
  です。シュレディンガーは1926~年にこの方程式を提案し、水素原子のエネルギーが実験と合うことを示しました。

  この方程式は、より基本的な法則から導いたものではありません。量子力学の出発点になる、基本の法則です。
]

#definition(title: [定義　シュレディンガー方程式])[
  ポテンシャルエネルギー$V(x, t)$の中を動く質量$m$の粒子の波動関数$psi(x, t)$が従う方程式
  $ ii ℏ (partial psi) / (partial t) = -ℏ^2 / (2 m) (partial^2 psi) / (partial x^2) + V(x, t) psi $
  を、#strong[シュレディンガー方程式]（Schrödinger equation）と呼びます。

  3~次元では、$partial^2 slash partial x^2$をラプラシアン$nabla^2 = partial^2 slash partial x^2 + partial^2 slash partial y^2 + partial^2 slash partial z^2$（第15巻第8節）にした$ii ℏ partial psi slash partial t = -(ℏ^2 slash (2 m)) nabla^2 psi + V(bold(r), t) psi$です。$V$が時刻によって変わるとき（力学的エネルギーが保存されないとき）も、同じ形の方程式を使います。
]

#readeq[
  - #strong[項の意味]：右辺の第1項は運動エネルギーの項で、$psi$の曲がり方（2~階微分）が大きいほど大きくなります。第2項はポテンシャルエネルギーの項です。
  - #strong[単位]：どの項も、エネルギー（J）× $psi$の単位です。
  - #strong[線形]：$psi_1$、$psi_2$が解なら、定数$a$、$b$を使った$a psi_1 + b psi_2$も解です。この性質は第8節で使います。
  - #strong[1~階]：時刻$t = 0$の$psi(x, 0)$を決めれば、その後の$psi(x, t)$がすべて決まります。
]

#part[一定のポテンシャルの中の波]

#step(5, [ポテンシャルが一定なら、波長が変わる])[
  $V = V_0$（定数）の場所では、平面波$psi = A ee^(ii (k x - omega t))$を入れると
  $ ℏ omega = (ℏ^2 k^2) / (2 m) + V_0 $
  のとき方程式を満たします。エネルギー$E = ℏ omega$が決まった粒子では
  $ k = sqrt(2 m (E - V_0)) / ℏ, quad lambda = (2 pi) / k = h / sqrt(2 m (E - V_0)) $
  です。$sqrt(2 m (E - V_0))$は、運動エネルギー$E - V_0$をもつ粒子の運動量なので、これはド・ブロイ波長そのものです。

  ポテンシャルが高い場所ほど運動エネルギーが小さく、波長が長くなります。
]

#step(6, [$E < V_0$の場所では、波は減っていく])[
  古典的な粒子は、$E < V_0$の場所には入れません。運動エネルギーが負になってしまうからです。このとき$k^2 < 0$なので、$kappa = sqrt(2 m (V_0 - E)) slash ℏ$として$k = ii kappa$とおくと、$ee^(ii k x) = ee^(-kappa x)$で
  $ psi = A ee^(-kappa x) ee^(-ii omega t) $
  が方程式を満たします（$-ℏ^2 kappa^2 slash (2 m) + V_0 = E$を使います）。波動関数は振動せず、$x$とともに指数関数で減ります。

  確率密度$|psi|^2 = |A|^2 ee^(-2 kappa x)$は$1 slash (2 kappa)$ごとに$1 slash ee$になり、粒子は古典的に入れない場所にも、少しだけしみ出して見つかります。

  $ee^(kappa x)$も式の上では解ですが、どこまでも続く場所では限りなく大きくなるので使えません。
]

#example("read-4",split:false,title: [電子の波長としみ出し])[
  エネルギー$E = 5.0$~eVの電子を考えます。$V_0 = 0$の場所では
  $ lambda = h / sqrt(2 m E) = (6.63 times 10^(-34)) / sqrt(2 times 9.11 times 10^(-31) times 5.0 times 1.60 times 10^(-19)) "m" approx 0.55 "nm" $
  です。$V_0 = 3.0$~eVの場所では、運動エネルギーが2.0~eVになるので、波長は0.87~nmに伸びます。

  $V_0 = 8.0$~eVの場所では$V_0 - E = 3.0$~eVなので
  $ kappa = sqrt(2 m (V_0 - E)) / ℏ = sqrt(2 times 9.11 times 10^(-31) times 3.0 times 1.60 times 10^(-19)) / (1.055 times 10^(-34)) space "m"^(-1) approx 8.9 times 10^9 space "m"^(-1) $
  で、確率密度が$1 slash ee$になる距離は$1 slash (2 kappa) approx 0.056$~nmです。原子の大きさより小さな距離ですが、0ではありません。
]

#stuck[
  #qa(
    [シュレディンガー方程式は、何から導かれたのですか。],
    [この節の組み立ては、ド・ブロイの関係に合うこと、重ね合わせが成り立つことなどから、方程式の形を絞りこんだもので、証明ではありません。正しさは、解から出てくる予言（水素原子が出す光の波長など）が実験と合うことで確かめられています。ニュートンの運動方程式と同じ立場の、基本の法則です。],
  )
]

#misread[
  「波動関数は、$cos$や$sin$のような実数の関数だけで書ける」は誤りです。方程式に$ii$が入っているので、$t = 0$で$psi$が実数でも、$partial psi slash partial t = (1 slash (ii ℏ)) (dots.c)$は虚数になり、$psi$はすぐに複素数になります。

  実数の$cos(k x - omega t)$は、方程式を満たしません（確認問題4.1）。
]

#summary[平面波の微分と$E = p^2 slash (2 m) + V$から、シュレディンガー方程式ができます。\ 時刻について1~階の線形の方程式で、$ii$があるので、波は減らずに伝わります。]

#exercise("E4-0", [振幅と確率密度の減り方],kind:[例題])[
電子のエネルギーを$E$とします。$x>0$でポテンシャルは一定で、$V-E=0.152$~eVです。遠くで波動関数が0に近づく定常解を考えます。

$x=0$での確率密度が正のとき、その値の$1 slash ee$になる位置を求めてください。$ℏ^2 slash (2 m)=0.0380$~eV·nm²とします。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  自由な粒子（$V = 0$）のシュレディンガー方程式について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$psi = A ee^(ii (k x - omega t))$が方程式を満たすための、$omega$と$k$の関係を求めなさい。],
    [(2)　$psi = A cos(k x - omega t)$（$A != 0$、$k != 0$）は、$omega$をどう選んでも方程式を満たさないことを示しなさい。],
    [(3)　$psi = A cos(k x) ee^(-ii omega t)$が方程式を満たす条件を求め、その確率密度を求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  電子のエネルギーを$E = 4.0$~eV（1~eV $= 1.60 times 10^(-19)$~J）とします。電子の質量は$m = 9.11 times 10^(-31)$~kg、$h = 6.63 times 10^(-34)$~J·s、$ℏ = 1.055 times 10^(-34)$~J·sを使いなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$V_0 = 0$の場所と、$V_0 = 3.0$~eVの場所での波長を求めなさい。],
    [(2)　$V_0 = 5.0$~eVの場所で、確率密度が$1 slash ee$になる距離$1 slash (2 kappa)$を求めなさい。],
    [(3)　(2)と同じ$V_0 - E$で、電子の代わりに陽子（質量は電子の1836~倍）なら、$1 slash (2 kappa)$はどうなりますか。],
  )
]

#exercise("s4.3", [4.3])[
  シュレディンガー方程式の性質を確かめます。$V(x)$は実数で、時刻によらないとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$psi_1$、$psi_2$が解なら、$a psi_1 + b psi_2$（$a$、$b$は複素数の定数）も解になることを示しなさい。],
    [(2)　$V$を$V + C$（$C$は実数の定数）に変えると、$psi ee^(-ii C t slash ℏ)$が新しい方程式の解になることを示し、確率密度が変わらないことを確かめなさい。],
    [(3)　$psi(x, t)$が解なら、$phi(x, t) = psi^*(x, -t)$も解になることを示しなさい。],
  )
]

#deepdive[
  相対論のエネルギー$E^2 = p^2 c^2 + m^2 c^4$から同じように方程式を作ると、時刻について2~階の方程式になり、負のエネルギーの解が現れます（第50巻第1・#box[2節]「クライン-ゴルドン方程式」「負のエネルギーの問題」）。

  時刻について1~階にしたのが第50巻第3節「ディラック方程式」で、負のエネルギーの解も残ります。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([平面波の微分でエネルギーと運動量を取り出し、自由な粒子の方程式を導ける], [ステップ1・2、確認問題4.1]),
  ([シュレディンガー方程式を書き、各項の意味と、方程式の線形性と時間微分の階数を説明できる], [ステップ3・4、図4.1、定義（シュレディンガー方程式）、式を読む、手が止まりやすいところ、よくある誤解、確認問題4.3]),
  ([一定のポテンシャルの中の波長と、$E < V_0$でのしみ出しを求められる], [ステップ5・6、#study-ref("read-4")[解説例「電子の波長としみ出し」]、確認問題4.2]),
)

#nextsec([第5節　確率の保存])[
  シュレディンガー方程式に従って波動関数が変わっても、全体の確率が1に保たれることを確かめ、確率の流れを考えます。
]
]
