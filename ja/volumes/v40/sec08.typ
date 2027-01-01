#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：2~つの井戸で、はじめ左にいた粒子の確率。P_L = cos²(Δt/ℏ)（青）、P_R = sin²(Δt/ℏ)（橙）。横は Δt/ℏ（0〜2π）。
// Δt/ℏ = π/2で右に移りきり、π で左に戻る。
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.05
  let sy = 2.0
  line((0, 0), (6.7 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((6.75 * sx, 0), anchor: "west", lab(size: 8pt)[$Delta t slash ℏ$])
  line((0, 0), (0, 1.25 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 1.27 * sy), anchor: "south", lab(size: 8pt)[確率])
  for (v, t) in ((0.5, [$1 slash 2$]), (1, [$1$])) {
    line((-0.08, v * sy), (0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  for (v, t) in ((calc.pi / 2, [$pi slash 2$]), (calc.pi, [$pi$]), (3 * calc.pi / 2, [$3 pi slash 2$]), (2 * calc.pi, [$2 pi$])) {
    line((v * sx, -0.08), (v * sx, 0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  fplot(t => calc.pow(calc.cos(t), 2), 0, 2 * calc.pi, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  fplot(t => calc.pow(calc.sin(t), 2), 0, 2 * calc.pi, sx: sx, sy: sy, n: 200, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  content((0.3 * sx, 1.05 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[左$P_"L"$])
  content((1.75 * sx, 1.05 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[右$P_"R"$])
})

// 図8.2：2~つの描像の模式図（係数が実数の場合のたとえ）。左（シュレディンガー描像）：基底（観測量の固有ケット、灰色）は止まり、
// 状態が50° から20° へ回る。右（ハイゼンベルク描像）：状態は50° のまま止まり、基底が逆向きに30° 回る。状態と基底のあいだの角はどちらも20°。
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.9
  let pol(a, rr) = (rr * calc.cos(a), rr * calc.sin(a))
  let panel(ox, base, st0, st1, moving-state) = {
    let o = (ox, 0)
    let add(p) = (ox + p.at(0), p.at(1))
    line(o, add(pol(base, r)), stroke: 1.1pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    line(o, add(pol(base + 90deg, r)), stroke: 1.1pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    if moving-state {
      line(o, add(pol(st0, r)), stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"), mark: (end: ">", fill: c.blue, scale: 0.45))
    }
    line(o, add(pol(st1, r)), stroke: 1.5pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.55))
  }
  panel(0, 0deg, 50deg, 20deg, true)
  arc((0, 0), start: 50deg, stop: 20deg, radius: 1.35, anchor: "origin", stroke: 0.7pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.4))
  content((r * calc.cos(20deg) + 0.08, r * calc.sin(20deg)), anchor: "west", lab(size: 8pt, fill: c.blue)[$|psi(t) chevron.r$])
  content((r * calc.cos(50deg), r * calc.sin(50deg) + 0.05), anchor: "south", lab(size: 8pt, fill: c.blue)[$|psi(0) chevron.r$])
  content((1.0, -0.45), anchor: "north", lab(size: 8pt)[シュレディンガー描像])
  let ox = 5.0
  line((ox, 0), (ox + r * calc.cos(0deg), 0), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  line((ox, 0), (ox, r), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  panel(ox, 30deg, 50deg, 50deg, false)
  arc((ox, 0), start: 0deg, stop: 30deg, radius: 1.35, anchor: "origin", stroke: 0.7pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.4))
  content((ox + r * calc.cos(50deg), r * calc.sin(50deg) + 0.05), anchor: "south", lab(size: 8pt, fill: c.blue)[$|psi(0) chevron.r$])
  content((ox + r * calc.cos(30deg) + 0.08, r * calc.sin(30deg) - 0.05), anchor: "west", lab(size: 8pt, fill: c.sub)[基底が回る])
  content((ox + 1.0, -0.45), anchor: "north", lab(size: 8pt)[ハイゼンベルク描像])
})

#opener(no: 8, title: [時間発展の描像], subtitle: [状態を動かしても、演算子を動かしても、測って出る値は同じ])

#goals(time: [80〜100分],
  [#strong[時間発展演算子]$hat(U)(t) = ee^(-ii hat(H) t slash ℏ)$をスペクトル分解で表し、ユニタリだと示せる],
  [状態が動く#strong[シュレディンガー描像]と、演算子が動く#strong[ハイゼンベルク描像]で期待値が同じになることを示し、ハイゼンベルクの運動方程式を導ける],
  [2~つの井戸の行き来や、自由な粒子の波束の広がりを、時間発展演算子やハイゼンベルクの運動方程式で計算できる],
)

#prereq[第4・5・7節、第38巻第8〜10節（時間発展）、第8巻第9節（ユニタリ行列）、第9巻第6節（行列の指数関数）、第14巻第4節（量の時間変化）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第38巻第8節では、エネルギー固有関数で展開して、それぞれに$ee^(-ii E_n t slash ℏ)$をかけ、時間発展を求めました。

この手順を、はじめの状態に1~つの演算子をかける形にまとめると、時間発展が「長さを変えない回転」だとわかります。

また、解析力学では、量の時間変化を$upright(d) f slash upright(d) t = {f, H}$と書きました。演算子のほうを時間とともに動かす見方をとると、第7節の$ii ℏ$~倍の対応どおり、古典とそっくりな運動方程式が出ます。

#recall(src: [第5節、第38巻第8〜10節、第8巻第9節、第9巻第6節、第14巻第4節])[
  - スペクトル分解（第5節）：$hat(A) = sum_n a_n |n chevron.r chevron.l n|$、$f(hat(A)) = sum_n f(a_n) |n chevron.r chevron.l n|$です。
  - 時間発展（第38巻第8〜10節）：シュレディンガー方程式$ii ℏ partial psi slash partial t = hat(H) psi$の解は、$psi = sum_n c_n phi_n ee^(-ii E_n t slash ℏ)$です。自由な粒子のガウス型の波束（はじめの幅$sigma$）は、幅$sigma_t = sigma sqrt(1 + (t slash t_0)^2)$（$t_0 = 2 m sigma^2 slash ℏ$）で広がります。
  - ユニタリ行列と指数関数（第8巻第9節、第9巻第6節）：$U^dagger U = I$の行列は内積を変えません。$ee^M = sum_k M^k slash k!$で、$dot(bold(x)) = A bold(x)$の解は$bold(x)(t) = ee^(A t) bold(x)(0)$です。
  - 量の時間変化（第14巻第4節）：時刻をじかに含まない量は$upright(d) f slash upright(d) t = {f, H}$で変わります。
]

#part[時間発展演算子]

#step(1, [展開の手順を、1~つの演算子にまとめる])[
  エネルギー固有ケット$|n chevron.r$（$hat(H) |n chevron.r = E_n |n chevron.r$）で、はじめの状態を展開します。第38巻第8節の手順をケットで書くと
  $ |psi(t) chevron.r = sum_n ee^(-ii E_n t slash ℏ) |n chevron.r chevron.l n|psi(0) chevron.r $
  です。$|psi(0) chevron.r$にかかっている$sum_n ee^(-ii E_n t slash ℏ) |n chevron.r chevron.l n|$は、第5節ステップ5の$f(hat(H))$で、$f(E) = ee^(-ii E t slash ℏ)$としたものです。したがって
  $ |psi(t) chevron.r = ee^(-ii hat(H) t slash ℏ) |psi(0) chevron.r $
  と書けます。指数関数は、第9巻第6節と同じ級数$sum_k (-ii hat(H) t slash ℏ)^k slash k!$と考えても同じものです。
]

#step(2, [シュレディンガー方程式を満たす])[
  $hat(U)(t) = ee^(-ii hat(H) t slash ℏ)$を時刻で微分すると、各項の$ee^(-ii E_n t slash ℏ)$が$-ii E_n slash ℏ$~倍になるので
  $ ii ℏ (dif hat(U)) / (dif t) = sum_n E_n ee^(-ii E_n t slash ℏ) |n chevron.r chevron.l n| = hat(H) hat(U)(t) $
  です（$hat(H) |n chevron.r = E_n |n chevron.r$を使いました）。$t = 0$では$hat(U)(0) = sum_n |n chevron.r chevron.l n| = hat(1)$です。両辺を$|psi(0) chevron.r$にかけると、$ii ℏ (upright(d) slash upright(d) t) |psi(t) chevron.r = hat(H) |psi(t) chevron.r$で、ケットで書いたシュレディンガー方程式です。
]

#definition(title: [定義　時間発展演算子])[
  はじめの状態を時刻$t$の状態に移す演算子$hat(U)(t)$（$|psi(t) chevron.r = hat(U)(t) |psi(0) chevron.r$）を、#strong[時間発展演算子]（time-evolution operator）と呼びます。

  $hat(U)$は$ii ℏ upright(d) hat(U) slash upright(d) t = hat(H) hat(U)$、$hat(U)(0) = hat(1)$を満たし、$hat(H)$が時刻によらなければ$hat(U)(t) = ee^(-ii hat(H) t slash ℏ)$です。
]

#step(3, [時間発展は、ユニタリ])[
  スペクトル分解の各項$c |n chevron.r chevron.l n|$のエルミート共役は、数を共役にした$c^* |n chevron.r chevron.l n|$です。したがって
  $ hat(U)^dagger hat(U) = sum_m sum_n ee^(ii E_m t slash ℏ) ee^(-ii E_n t slash ℏ) |m chevron.r chevron.l m|n chevron.r chevron.l n| = sum_n |n chevron.r chevron.l n| = hat(1) $
  です。$hat(U)$はユニタリで（第8巻第9節の行列の場合と同じ）、内積を変えません。とくに$chevron.l psi(t)|psi(t) chevron.r = chevron.l psi(0)|psi(0) chevron.r = 1$で、規格化は保たれます（第38巻第5節）。

  また、指数関数なので$hat(U)(t_1) hat(U)(t_2) = hat(U)(t_1 + t_2)$です。
]

#readeq[
  - #strong[意味]：時間発展は、エネルギー固有ケットの向きの成分の位相を、それぞれ$E_n t slash ℏ$だけ回す操作です。成分の大きさ$|chevron.l n|psi chevron.r|$は変わりません。
  - #strong[単位]：指数の$E t slash ℏ$は、$"J" times "s" div ("J·s")$で、単位のない数です。
  - #strong[確かめ]：$|psi(0) chevron.r$がエネルギー固有ケット$|n chevron.r$なら、$hat(U) |n chevron.r = ee^(-ii E_n t slash ℏ) |n chevron.r$で、全体の位相が回るだけです。定常状態（第38巻第6節）で、確率が変わらないことと合っています。
]

#example("read-8",split:false,title: [2~つの井戸を行き来する粒子])[
  第4節の2~つの井戸で、はじめ粒子が左の井戸にいる（$|psi(0) chevron.r = |"L" chevron.r$）とします。$lr(|plus.minus chevron.r) = (|"L" chevron.r plus.minus |"R" chevron.r) slash sqrt(2)$のエネルギーは$E_0 minus.plus Delta$で、足すと$|"L" chevron.r = (lr(|+ chevron.r) + lr(|- chevron.r)) slash sqrt(2)$です。時間発展演算子をかけると
  $ |psi(t) chevron.r = ee^(-ii E_0 t slash ℏ) 1 / sqrt(2) (ee^(ii Delta t slash ℏ) lr(|+ chevron.r) + ee^(-ii Delta t slash ℏ) lr(|- chevron.r)) $
  です。$phi=Delta t slash ℏ$とおき、井戸の基底に戻すと
  $ |psi(t) chevron.r = ee^(-ii E_0 t slash ℏ) (cos phi |"L" chevron.r + ii sin phi |"R" chevron.r) $
  です。右の井戸に見つかる確率は$P_"R"=sin^2 phi$です。確率は$phi$が$pi$増えるたびに元に戻るので、周期は$pi ℏ slash Delta$です（図8.1）。

  アンモニア分子（$2 Delta = 9.8 times 10^(-5)$~eV）では、窒素が反対側へ移りきる時間$pi ℏ slash (2 Delta)$は約$2 times 10^(-11)$~sです。
]

#zu("8.1", fig81, [はじめ左の井戸にいた粒子が、左（青）と右（橙の破線）に見つかる確率。$Delta t slash ℏ = pi slash 2$で右に移りきり、$pi$で左に戻る。])

#part[2~つの描像]

#step(4, [期待値を、2~通りに読む])[
  時刻$t$の期待値は
  $ chevron.l A chevron.r_t = chevron.l psi(t)|hat(A)|psi(t) chevron.r = chevron.l psi(0)|hat(U)^dagger hat(A) hat(U)|psi(0) chevron.r $
  です（$hat(U) |psi(0) chevron.r$のブラは$chevron.l psi(0)|hat(U)^dagger$）。この式は2~通りに読めます。1~つは、状態が$hat(U)$で動き、演算子$hat(A)$は止まっている、という読み方です。

  もう1~つは、状態は$|psi(0) chevron.r$に止まり、演算子が$hat(A)_"H" (t) = hat(U)^dagger hat(A) hat(U)$と動く、という読み方です。どちらの読み方でも、測って出る値と確率は同じです（図8.2）。
]

#zu("8.2", fig82, [2~つの描像の模式図（係数が実数の場合のたとえ）。左：観測量の固有ケット（灰色）は止まり、状態が回る。右：状態は止まり、固有ケットが逆向きに回る。状態と固有ケットのあいだの角（確率を決める）は同じ。])

#definition(title: [定義　シュレディンガー描像とハイゼンベルク描像])[
  状態が$|psi(t) chevron.r = hat(U) |psi(0) chevron.r$と動き、演算子は止まっているとする見方を、#strong[シュレディンガー描像]（Schrödinger picture）と呼びます。

  状態は$|psi(0) chevron.r$に止まり、演算子が$hat(A)_"H" (t) = hat(U)(t)^dagger hat(A) hat(U)(t)$と動くとする見方を、#strong[ハイゼンベルク描像]（Heisenberg picture）と呼びます。
]

#step(5, [ハイゼンベルクの運動方程式])[
  $hat(A)_"H"$を時刻で微分します。ステップ2から$upright(d) hat(U) slash upright(d) t = -(ii slash ℏ) hat(H) hat(U)$で、エルミート共役をとると$upright(d) hat(U)^dagger slash upright(d) t = (ii slash ℏ) hat(U)^dagger hat(H)$です（$hat(H)^dagger = hat(H)$）。積の微分で
  $ (dif hat(A)_"H") / (dif t) = ii / ℏ hat(U)^dagger hat(H) hat(A) hat(U) - ii / ℏ hat(U)^dagger hat(A) hat(H) hat(U) = 1 / (ii ℏ) hat(U)^dagger [hat(A), hat(H)] hat(U) $
  です。$hat(U)$は$hat(H)$の関数なので$hat(H)$と交換し、$hat(U)^dagger hat(H) hat(U) = hat(H)$です。あいだに$hat(U) hat(U)^dagger = hat(1)$をはさむと、$hat(U)^dagger hat(A) hat(H) hat(U) = hat(A)_"H" hat(H)$なので、右辺は$[hat(A)_"H", hat(H)] slash (ii ℏ)$と書けます。
]

#theorem(title: [ハイゼンベルクの運動方程式])[
  $hat(H)$が時刻によらないとき、時刻をじかに含まない演算子$hat(A)$のハイゼンベルク描像の演算子は
  $ (dif hat(A)_"H") / (dif t) = 1 / (ii ℏ) [hat(A)_"H", hat(H)] $
  にしたがって変わります。$hat(A)$が$hat(H)$と交換すれば、$hat(A)_"H"$は時間がたっても変わらず、$A$は保存されます。
]

#step(6, [位置と運動量の動き])[
  第7節ステップ3の$[hat(x), hat(H)] = ii ℏ hat(p) slash m$、$[hat(p), hat(H)] = -ii ℏ V'(hat(x))$の両辺を、$hat(U)^dagger$と$hat(U)$ではさむと（$V'(hat(x))$のべきのあいだには$hat(U) hat(U)^dagger = hat(1)$を入れます）、ハイゼンベルク描像の演算子どうしの同じ式になります。運動方程式に入れると
  $ (dif hat(x)_"H") / (dif t) = (hat(p)_"H") / m, quad (dif hat(p)_"H") / (dif t) = -V'(hat(x)_"H") $
  です。古典の正準方程式と同じ形です。両辺の期待値をとると、第38巻第10節のエーレンフェストの定理$upright(d) chevron.l x chevron.r slash upright(d) t = chevron.l p chevron.r slash m$、$upright(d) chevron.l p chevron.r slash upright(d) t = -chevron.l V'(x) chevron.r$に戻ります。
]

#readeq[
  - #strong[対応]：古典の$upright(d) f slash upright(d) t = {f, H}$のポアソン括弧を、$[hat(f), hat(H)] slash (ii ℏ)$に置きかえた形です。
  - #strong[保存量]：$hat(H)$自身は$hat(H)$と交換するので、エネルギーは保存されます。自由な粒子では$hat(p)$も$hat(H)$と交換し、運動量が保存されます。
  - #strong[確かめ]：エネルギー固有状態$|n chevron.r$で期待値をとると
    $ chevron.l n|[hat(A), hat(H)]|n chevron.r = E_n chevron.l n|hat(A)|n chevron.r - E_n chevron.l n|hat(A)|n chevron.r = 0 $
    なので、どの量の期待値も変わりません。定常状態と合っています。
]

#example("read-9",split:false,title: [自由な粒子の波束の広がりを、演算子で求める])[
  $V = 0$では、ステップ6から$hat(p)_"H"$は一定で、$hat(x)_"H" (t) = hat(x) + hat(p) t slash m$です（$t = 0$で$hat(x)$）。はじめの状態を、第38巻第10節の、中心が原点のガウス型の波束$psi = f(x) ee^(ii p_0 x slash ℏ)$（$f$は幅$sigma$の実数の偶関数、$sigma_p = ℏ slash (2 sigma)$）とします。

  $chevron.l x chevron.r = 0$で、$integral x f f' dif x = -1 slash 2$（部分積分）から
  $ chevron.l hat(x) hat(p) chevron.r = integral f x (-ii ℏ f' + p_0 f) dif x = (ii ℏ) / 2, quad chevron.l hat(p) hat(x) chevron.r = chevron.l hat(x) hat(p) chevron.r^* = -(ii ℏ) / 2 $
  です（$(hat(x) hat(p))^dagger = hat(p) hat(x)$）。$hat(x)_"H"^2$を展開して期待値をとると
  $ chevron.l hat(x)_"H"^2 chevron.r = chevron.l hat(x)^2 chevron.r + t / m chevron.l hat(x) hat(p) + hat(p) hat(x) chevron.r + t^2 / m^2 chevron.l hat(p)^2 chevron.r = sigma^2 + t^2 / m^2 (sigma_p^2 + p_0^2) $
  で、$chevron.l x chevron.r_t^2 = (p_0 t slash m)^2$を引くと
  $ sigma_t^2 = sigma^2 + (sigma_p^2 t^2) / m^2 = sigma^2 (1 + ((ℏ t) / (2 m sigma^2))^2) $
  です。第38巻第10節で、拡散方程式と同じ計算から求めた$sigma_t = sigma sqrt(1 + (t slash t_0)^2)$と一致します。シュレディンガー方程式を解かずに、演算子の式だけで出ました。
]

#analogy[
  図8.2は、係数が実数の2~つの成分だけの平面を描いたものです。実際の状態空間は、成分が複素数で、次元も多いので、時間発展は「平面の中の回転」そのものではありません。

  正しく言えるのは、時間発展がユニタリで内積（重なりの大きさ）を変えないので、状態を動かしても基底を逆に動かしても、確率が同じになることです。
]

#misread[
  「ハイゼンベルク描像では、粒子の状態が止まっているので、何も起こらない」は誤りです。動いているのは演算子のほうで、$hat(x)_"H" (t)$が変わるので、位置の期待値や確率の分布は、シュレディンガー描像とまったく同じように変わります。2~つの描像は、同じ計算の2~つの読み方です。
]

#summary[時間発展は、ユニタリな演算子$hat(U)(t) = ee^(-ii hat(H) t slash ℏ)$で表されます。\ 演算子を$hat(U)^dagger hat(A) hat(U)$と動かすと、古典の式と同じ形の運動方程式が出ます。]

#exercise("E8-0", [井戸に戻る最初の時刻],kind:[例題])[
時間によらないハミルトニアンの互いに直交する規格化済みの固有状態を$|u chevron.r, |v chevron.r$とし、エネルギー差は$E_v-E_u=0.40$~eVです。

粒子を左の井戸にいる状態$|"L" chevron.r=(|u chevron.r+|v chevron.r) slash sqrt(2)$に用意します。途中で測らずに待つと、左に見つかる確率が初めて0になる時刻と、そこから初めて1に戻る時刻はいくらですか。

$2 pi ℏ=4.14 times 10^(-15)$~eV·sとします。
]

#part[確認問題]

#exercise("s8.1", [8.1])[
  2つの井戸の時間発展を調べます。正規直交基底$|"L" chevron.r$、$|"R" chevron.r$で、ハミルトニアンの対角成分は$E_0$、非対角成分は$-Delta$です。$Delta>0$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(U)(t)$の行列が、$ee^(-ii E_0 t slash ℏ)$に、対角が$cos (Delta t slash ℏ)$、対角でない成分が$ii sin (Delta t slash ℏ)$の行列をかけたものだと示し、ユニタリだと確かめなさい。],
    [(2)　はじめ左にいた粒子が、右に確率$1 slash 2$で見つかる最初の時刻を、$ℏ slash Delta$を使って答えなさい。],
    [(3)　アンモニア分子（$2 Delta = 9.8 times 10^(-5)$~eV）で、窒素が反対側へ移りきる時間を求めなさい（$ℏ = 1.055 times 10^(-34)$~J·s、1~eV $=1.60 times 10^(-19)$~J）。],
  )
]

#exercise("s8.2", [8.2])[
  ばねのポテンシャル$V = m omega^2 x^2 slash 2$で、ハイゼンベルクの運動方程式を解きます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(x)_"H"$と$hat(p)_"H"$が満たす連立の方程式を書きなさい。],
    [(2)　$hat(x)_"H" (t) = hat(x) cos omega t + (hat(p) slash (m omega)) sin omega t$が解だと確かめ、$hat(p)_"H" (t)$を求めなさい。],
    [(3)　エネルギー固有状態では、$chevron.l x chevron.r$も$chevron.l p chevron.r$も0になることを、(2)と、期待値が時間で変わらないことから示しなさい。],
    [(4)　はじめ$chevron.l x chevron.r = chevron.l p chevron.r = chevron.l hat(x) hat(p) + hat(p) hat(x) chevron.r = 0$の状態で、位置の標準偏差$sigma_x (t)$を、はじめの$sigma_x$、$sigma_p$で表し、$omega -> 0$で自由粒子について直接求めた広がりと一致することを確かめなさい。],
  )
]

#exercise("s8.3", [8.3])[
  時間を陽に含まない観測量$hat(A)$について、エネルギーの広がりと期待値の変化率の関係を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ハイゼンベルクの運動方程式から$upright(d) chevron.l A chevron.r slash upright(d) t = chevron.l [hat(A), hat(H)] chevron.r slash (ii ℏ)$を示し、一般の不確定性関係と合わせて$sigma_A sigma_E >= (ℏ slash 2) abs(upright(d) chevron.l A chevron.r slash upright(d) t)$を導きなさい。],
    [(2)　正規直交基底$|"L" chevron.r$、$|"R" chevron.r$で、ハミルトニアンの対角成分はともに$E_0$、非対角成分はともに$-Delta$です。$Delta>0$とします。初期状態$|"L" chevron.r$でのエネルギーの標準偏差$sigma_E$を求めなさい。],
    [(3)　(2)の$sigma_E$と、右へ移りきる時間$tau = pi ℏ slash (2 Delta)$の積を求め、$ℏ slash 2$とくらべなさい。],
  )
]

#deepdive[
  この節で指数関数の形を使えたのは、ハミルトニアンが時刻によらないからです。時刻によって変わる場合は、異なる時刻のハミルトニアンが交換するとは限りません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([時間発展演算子をスペクトル分解で表し、ユニタリだと示せる], [ステップ1〜3、定義（時間発展演算子）、式を読む、確認問題8.1]),
  ([2~つの描像で期待値が同じになることを示し、ハイゼンベルクの運動方程式を導ける], [ステップ4・5、定義（シュレディンガー描像とハイゼンベルク描像）、定理、図8.2、たとえの限界、よくある誤解、確認問題8.2・8.3]),
  ([2~つの井戸の行き来や自由な粒子の波束の広がりを計算できる], [ステップ6、#study-ref("read-8")[解説例「2~つの井戸を行き来する粒子」]と#study-ref("read-9")[解説例「自由な粒子の波束の広がりを、演算子で求める」]、図8.1、式を読む、確認問題8.1〜8.3]),
)

#nextsec([第9節　生成消滅演算子])[
  調和振動子のハミルトニアンを、2~つの演算子の積に分けます。正準交換関係だけから、すべてのエネルギーが求まります。
]
]
