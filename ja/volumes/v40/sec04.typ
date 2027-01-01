#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：2~つの井戸（外の壁 |x| = 1.5、まんなかの壁 |x| < 0.25の高さV0 = 40。ℏ²/(2m) = 1の単位）の状態。
// 偶関数 φ+ と奇関数 φ−（左で正）は、壁の外でsin(k(1.5 − |x|))、壁の中でC cosh κx、C sinh κx。
// 偶：k = 2.200920、κ = 5.929245、C = 0.164397、規格化0.833709。奇：k = 2.249056、κ = 5.911154、C = 0.156098、規格化0.845138。
// |L⟩ = (φ+ + φ−)/√2、|R⟩ = (φ+ − φ−)/√2。E0 = 4.951、Δ = 0.1071。checks/check_v40.pyで確かめる。
// 縦の位置と大きさは見やすくそろえた（ポテンシャルの高さは目盛りどおりではない）。
#let pe(x) = { let ax = calc.abs(x); 0.833709 * (if ax >= 0.25 { calc.sin(2.200920 * (1.5 - ax)) } else { 0.164397 * calc.cosh(5.929245 * x) }) }
#let po(x) = { 0.845138 * (if x <= -0.25 { calc.sin(2.249056 * (1.5 + x)) } else if x >= 0.25 { -calc.sin(2.249056 * (1.5 - x)) } else { -0.156098 * calc.sinh(5.911154 * x) }) }
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.4
  let well(ox) = {
    line((ox - 1.5 * sx, 2.5), (ox - 1.5 * sx, 0), (ox - 0.25 * sx, 0), (ox - 0.25 * sx, 2.0), (ox + 0.25 * sx, 2.0), (ox + 0.25 * sx, 0), (ox + 1.5 * sx, 0), (ox + 1.5 * sx, 2.5), stroke: 0.8pt + c.sub)
  }
  let curve-at(ox, y0, a, f, col) = line(..range(0, 241).map(i => { let x = -1.5 + 3.0 * i / 240; (ox + x * sx, y0 + a * f(x)) }), stroke: 1.3pt + col)
  well(0)
  curve-at(0, 0.75, 0.55, x => (pe(x) + po(x)) / calc.sqrt(2), c.blue)
  curve-at(0, 0.75, 0.55, x => (pe(x) - po(x)) / calc.sqrt(2), c.orange)
  content((-0.875 * sx, 1.5), anchor: "south", lab(size: 8pt, fill: c.blue)[$|"L" chevron.r$])
  content((0.875 * sx, 1.5), anchor: "south", lab(size: 8pt, fill: c.orange)[$|"R" chevron.r$])
  content((0, -0.12), anchor: "north", lab(size: 8pt)[1~つずつの井戸の状態])
  let ox = 5.4
  well(ox)
  line((ox - 1.5 * sx, 0.5), (ox + 1.5 * sx, 0.5), stroke: (paint: c.green, thickness: 0.5pt, dash: "dotted"))
  line((ox - 1.5 * sx, 1.45), (ox + 1.5 * sx, 1.45), stroke: (paint: c.purple, thickness: 0.5pt, dash: "dotted"))
  curve-at(ox, 0.5, 0.45, pe, c.green)
  curve-at(ox, 1.45, 0.45, po, c.purple)
  content((ox + 1.55 * sx, 0.5), anchor: "west", lab(size: 8pt, fill: c.green)[$lr(|+ chevron.r)$])
  content((ox + 1.55 * sx, 1.45), anchor: "west", lab(size: 8pt, fill: c.purple)[$lr(|- chevron.r)$])
  content((ox, -0.12), anchor: "north", lab(size: 8pt)[エネルギーの固有状態])
})

// 図4.2：エネルギー準位。左：トンネルを考えないと |L⟩ と |R⟩ はどちらもE0（重なった2~本の線）。
// 右：トンネルを考えるとE0 − Δ（|+⟩）とE0 + Δ（|−⟩）に分かれる。2Δ の矢印。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  line((0, 1.2), (1.6, 1.2), stroke: 1.4pt + c.ink)
  content((0.8, 1.3), anchor: "south", lab(size: 8pt)[$|"L" chevron.r$、$|"R" chevron.r$])
  content((-0.1, 1.2), anchor: "east", lab(size: 8pt)[$E_0$])
  line((3.4, 0.4), (5.0, 0.4), stroke: 1.4pt + c.green)
  line((3.4, 2.0), (5.0, 2.0), stroke: 1.4pt + c.purple)
  line((1.6, 1.2), (3.4, 0.4), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((1.6, 1.2), (3.4, 2.0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((5.1, 0.4), anchor: "west", lab(size: 8pt, fill: c.green)[$lr(|+ chevron.r)$：$E_0 - Delta$])
  content((5.1, 2.0), anchor: "west", lab(size: 8pt, fill: c.purple)[$lr(|- chevron.r)$：$E_0 + Delta$])
  line((4.2, 0.45), (4.2, 1.95), stroke: 0.7pt + c.sub, mark: (start: ">", end: ">", fill: c.sub, scale: 0.4))
  content((4.28, 1.2), anchor: "west", lab(size: 8pt)[$2 Delta$])
  content((0.8, 0.2), anchor: "north", lab(size: 8pt, fill: c.sub)[トンネルなし])
  content((4.2, 0.2), anchor: "north", lab(size: 8pt, fill: c.sub)[トンネルあり])
})

#opener(no: 4, title: [演算子と行列], subtitle: [基底を選ぶと、演算子は数の並んだ表になる])

#goals(time: [70〜90分],
  [正規直交基底で#strong[演算子の行列表示]$A_(m n) = chevron.l m|hat(A)|n chevron.r$を作り、演算子をかけることが行列とベクトルの積になることを示せる],
  [演算子のエルミート共役$hat(A)^dagger$を決め、観測量がどの正規直交基底でもエルミート行列で表されることを示せる],
  [2~つの状態だけで考える近似で、ハミルトニアンを2行2列の行列で書き、対角化してエネルギーと状態を求められる],
)

#prereq[第3節（ディラック記法）、第8巻第9節（エルミート共役）、第9巻第4節（エルミート行列）、第39巻第2節（トンネル効果）、第39巻第4節（節定理）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第3節では、状態$|psi chevron.r$を、正規直交基底の成分$chevron.l n|psi chevron.r$を縦に並べたベクトルで表せることを見ました。

状態がベクトルなら、状態を別の状態に変える演算子は、行列で表せるはずです。行列で表せれば、観測量の固有値を求める問題は、第9巻で学んだ行列の対角化になります。

基底の数は、ふつう限りなく多くあります。けれども、かかわる状態がいくつかに限られるときは、その状態だけを残した小さな行列で、よく近似できます。

後半では、2~つの井戸を行き来する粒子を、2行2列の行列で調べます。

#recall(src: [第3節、第8巻第9節、第9巻第4節、第39巻第2節、第39巻第4節])[
  - ディラック記法（第3節）：$|psi chevron.r = sum_n |n chevron.r chevron.l n|psi chevron.r$（$chevron.l m|n chevron.r = delta_(m n)$）で、$hat(A)$がエルミートなら$chevron.l phi|hat(A)|psi chevron.r = chevron.l psi|hat(A)|phi chevron.r^*$です。
  - エルミート共役（第8巻第9節）：行列$A$を転置して成分の共役をとったもの$A^dagger$（$(A^dagger)_(i j) = a_(j i)^*$）で、$chevron.l bold(z), A bold(w) chevron.r = chevron.l A^dagger bold(z), bold(w) chevron.r$、$(A B)^dagger = B^dagger A^dagger$です。
  - エルミート行列（第9巻第4節）：$H^dagger = H$の行列です。固有値は実数で、固有ベクトルを並べたユニタリ行列$U$で$U^dagger H U$と対角化できます。
  - トンネル効果と節定理（第39巻第2節、第39巻第4節）：粒子は、エネルギーより高い壁を小さな確率で通り抜けます。1~次元の束縛状態は、低いものから順に節が0~個、1~個、…です。
]

#part[演算子を行列で表す]

#step(1, [演算子をかけた結果を、成分で書く])[
  $|psi chevron.r = sum_n c_n |n chevron.r$（$c_n = chevron.l n|psi chevron.r$）に演算子$hat(A)$をかけたケット$hat(A) |psi chevron.r$の、$m$番目の成分を求めます。これまでの演算子は、どれも和と数倍をそのまま通す1次の操作なので、$hat(A) |psi chevron.r = sum_n c_n hat(A) |n chevron.r$です。左から$chevron.l m|$をかけると
  $ chevron.l m|hat(A)|psi chevron.r = sum_n chevron.l m|hat(A)|n chevron.r c_n $
  です。$A_(m n) = chevron.l m|hat(A)|n chevron.r$とおくと、結果の成分は$b_m = sum_n A_(m n) c_n$で、行列$A = (A_(m n))$を、成分の縦ベクトル$(c_n)$にかけたものです。
]

#definition(title: [定義　演算子の行列表示])[
  正規直交基底$|n chevron.r$について、$A_(m n) = chevron.l m|hat(A)|n chevron.r$を$(m, n)$成分とする行列を、基底$|n chevron.r$での演算子$hat(A)$の#strong[行列表示]（matrix representation）と呼びます。

  $A_(m n)$を、行列要素（matrix element）と呼びます。
]

#readeq[
  - #strong[意味]：$n$列目は、$hat(A) |n chevron.r$を基底で展開したときの成分です。演算子のはたらきは、基底のケットをどこへ移すかで、すべて決まります。
  - #strong[固有基底]：基底が$hat(A)$の固有ケット（$hat(A) |n chevron.r = a_n |n chevron.r$）なら、$A_(m n) = a_n delta_(m n)$で、対角に固有値が並ぶ対角行列です。
  - #strong[期待値]：$chevron.l psi|hat(A)|psi chevron.r = sum_m sum_n c_m^* A_(m n) c_n$で、成分の縦ベクトルを$bold(c)$とすると$bold(c)^dagger A bold(c)$です。
  - #strong[確かめ]：何もしない演算子（恒等演算子）$hat(1)$では、$chevron.l m|n chevron.r = delta_(m n)$なので、単位行列です。
]

#step(2, [演算子の積は、行列の積])[
  $hat(B) |n chevron.r$も1~つのケットなので、第3節ステップ3の展開が使えて
  $ hat(B) |n chevron.r = sum_k |k chevron.r chevron.l k|hat(B)|n chevron.r $
  です。$hat(A)$をかけてから、左から$chevron.l m|$をかけると
  $ chevron.l m|hat(A) hat(B)|n chevron.r = sum_k chevron.l m|hat(A)|k chevron.r chevron.l k|hat(B)|n chevron.r = sum_k A_(m k) B_(k n) $
  です。演算子の積$hat(A) hat(B)$の行列は、行列の積$A B$です。したがって、第2節の交換子$[hat(A), hat(B)] = hat(A) hat(B) - hat(B) hat(A)$の行列は$A B - B A$です。
]

#part[エルミート共役とエルミート行列]

#step(3, [演算子のエルミート共役])[
  第8巻第9節の行列の式にならって、どんな状態$phi$、$psi$でも
  $ chevron.l phi, hat(A) psi chevron.r = chevron.l hat(A)^dagger phi, psi chevron.r $
  となる演算子$hat(A)^dagger$を、$hat(A)$のエルミート共役と呼ぶことにします。ディラック記法では、右辺を入れかえて共役をとれば$chevron.l phi|hat(A)|psi chevron.r = chevron.l psi|hat(A)^dagger|phi chevron.r^*$です。

  $phi = n$、$psi = m$とおいて共役をとると
  $ (A^dagger)_(m n) = chevron.l m|hat(A)^dagger|n chevron.r = chevron.l n|hat(A)|m chevron.r^* = A_(n m)^* $
  で、$hat(A)^dagger$の行列は、$A$を転置して共役をとった行列$A^dagger$です。和と数倍については、行列と同じく$(hat(A) + hat(B))^dagger = hat(A)^dagger + hat(B)^dagger$、$(c hat(A))^dagger = c^* hat(A)^dagger$（$c$は数）です。

  数$c$を内積の左側へ移すと、共役$c^*$になるからです。
]

#step(4, [観測量は、エルミート行列で表される])[
  エルミート演算子は、どんな$phi$、$psi$でも$chevron.l phi, hat(A) psi chevron.r = chevron.l hat(A) phi, psi chevron.r$を満たすので、$hat(A)^dagger = hat(A)$です。ステップ3から、その行列は$A^dagger = A$を満たすエルミート行列です。

  どの正規直交基底を選んでも、観測量はエルミート行列で表され、固有値を求めることは、第9巻第4節のエルミート行列の対角化になります。

  また、ケット$hat(A) |psi chevron.r$に対応するブラは$chevron.l psi|hat(A)^dagger$です。どんな$|phi chevron.r$との内積も
  $ chevron.l hat(A) psi, phi chevron.r = chevron.l phi, hat(A) psi chevron.r^* = chevron.l psi|hat(A)^dagger|phi chevron.r $
  となるからです。
]

#part[2~つの状態で考える]

#step(5, [2~つの井戸の行列])[
  同じ形の2~つの井戸が、薄い壁をはさんで並んでいるとします（図4.1）。まんなかの壁が限りなく厚ければ、粒子は片方の井戸にとどまり、左の井戸のいちばん低い状態$|"L" chevron.r$と、右の井戸の同じ状態$|"R" chevron.r$は、同じエネルギー$E_0$をもちます。

  2~つの状態はほとんど重ならないので、$chevron.l "L"|"R" chevron.r = 0$とみなします。

  壁が薄いと、トンネル効果で粒子は2~つの井戸を行き来できます。ほかの状態はエネルギーが離れているので、状態を$|"L" chevron.r$と$|"R" chevron.r$の重ね合わせだけで考えます。

  この基底でのハミルトニアンの行列は、左右対称なので対角が等しく
  $ H = mat(E_0, -Delta; -Delta, E_0) $
  とおけます。$|"L" chevron.r$、$|"R" chevron.r$を実数の関数にとるので、非対角の2~つは等しい実数です。$Delta$はトンネル効果の強さで、$Delta > 0$はステップ6で確かめます。
]

#step(6, [対角化して、エネルギーを求める])[
  固有方程式は$(E_0 - E)^2 - Delta^2 = 0$で、$E = E_0 minus.plus Delta$です。固有ベクトルを長さ1にそろえると
  $ lr(|+ chevron.r) = 1 / sqrt(2) (|"L" chevron.r + |"R" chevron.r) quad (E_0 - Delta), quad lr(|- chevron.r) = 1 / sqrt(2) (|"L" chevron.r - |"R" chevron.r) quad (E_0 + Delta) $
  です。成分の縦ベクトルで
  $ H mat(1; 1) = (E_0 - Delta) mat(1; 1), quad H mat(1; -1) = (E_0 + Delta) mat(1; -1) $
  となることで確かめられます。$|"L" chevron.r$、$|"R" chevron.r$を正の値の関数にとると、$lr(|+ chevron.r)$は節のない偶関数、$lr(|- chevron.r)$はまんなかに節が1~つある奇関数です（図4.1の右）。

  第39巻第4節の節定理から、いちばん低い状態は節のない$lr(|+ chevron.r)$なので、$E_0 - Delta < E_0 + Delta$、つまり$Delta > 0$です。

  重なっていた2~つのエネルギーは、トンネル効果で$2 Delta$だけ分かれます（図4.2）。
]

#zu("4.1", fig41, [2~つの井戸（灰色の線がポテンシャル）。左：片方の井戸にいる状態$|"L" chevron.r$、$|"R" chevron.r$。右：エネルギーの固有状態$lr(|plus.minus chevron.r)$。$|"L" chevron.r = (lr(|+ chevron.r) + lr(|- chevron.r)) slash sqrt(2)$で、まんなかの壁には少ししみ出す。右の2~本の曲線の上下のずれは、目盛りどおりではない。])

#zu("4.2", fig42, [トンネル効果がないと同じエネルギー$E_0$の2~つの状態が、トンネル効果で$E_0 minus.plus Delta$に分かれる。])

#readeq[
  - #strong[基底の取りかえ]：固有ベクトルを並べた行列はユニタリ行列で
    $ U = 1 / sqrt(2) mat(1, 1; 1, -1), quad U^dagger H U = mat(E_0 - Delta, 0; 0, E_0 + Delta) $
    です。同じ$hat(H)$でも、基底を変えると行列は変わります。
  - #strong[単位]：$E_0$も$Delta$もエネルギー（JやeV）です。
  - #strong[確かめ]：$Delta = 0$（壁が限りなく厚い）なら2~つのエネルギーは$E_0$で重なり、どんな重ね合わせも固有状態です。図4.1の計算では、井戸の底から測った$E_0$を1とすると、$Delta$は約$0.022$で、トンネル効果は小さなずれです。
]

#example("read-4",split:false,title: [アンモニア分子の反転])[
  アンモニア分子$"NH"_3$では、窒素原子が、3~つの水素原子のつくる面の上側と下側の、どちらにもいられます。

  2~つの位置は、まんなかの壁をはさんだ2~つの井戸にあたります。窒素が上側にいる状態と下側にいる状態が混ざった2~つのエネルギー固有状態の、エネルギーの差は、測ると$2 Delta = 9.8 times 10^(-5)$~eVです。この差にあたる電磁波の振動数と波長は
  $ f = (2 Delta) / h = (9.8 times 10^(-5) times 1.60 times 10^(-19) "J") / (6.63 times 10^(-34) "J·s") approx 2.4 times 10^(10) "Hz", quad lambda = c / f approx 1.3 "cm" $
  で、マイクロ波です。アンモニアは、この波長のマイクロ波を強く吸収します。
]

#stuck[
  #qa(
    [ほかの状態を捨てて、2行2列だけで考えてよいのは、どんなときですか。],
    [捨てた状態とのエネルギーの差が、残した状態と捨てた状態をつなぐ行列要素の絶対値よりずっと大きいときです。2~つの井戸では、それぞれの井戸の2~番目の状態は$E_0$より大きく離れていて、$Delta$は小さいので、この近似がよく成り立ちます。],
  )
]

#misread[
  「行列表示は、演算子そのものだ」は、半分だけ正しい言い方です。行列は、選んだ正規直交基底での成分です。

  同じ$hat(H)$が、$|"L" chevron.r$、$|"R" chevron.r$の基底では対角でない行列に、$lr(|plus.minus chevron.r)$の基底では対角行列になります。行列が違っても、固有値（測って出る値）は同じです。
]

#summary[基底を選ぶと、演算子は行列$A_(m n)$で表され、観測量はエルミート行列になります。\ 2~つの井戸のエネルギーは、行列の対角化で$E_0 minus.plus Delta$に分かれます。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  幅$L$の無限井戸で、エネルギー固有状態$|1 chevron.r$、$|2 chevron.r$だけを使って、位置$hat(x)$を表します（$phi_n = sqrt(2 slash L) sin (n pi x slash L)$）。次の積分を使ってよいとします。
  $ integral_0^L x sin (pi x slash L) sin (2 pi x slash L) dif x = -(8 L^2) / (9 pi^2) $
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　行列要素$x_(11)$、$x_(22)$、$x_(12)$、$x_(21)$を求め、2行2列の行列を書きなさい。エルミート行列ですか。],
    [(2)　$|psi chevron.r = (|1 chevron.r + ee^(ii beta) |2 chevron.r) slash sqrt(2)$（$beta$は実数）で、$chevron.l x chevron.r$を$beta$で表しなさい。],
    [(3)　$beta$を変えたとき、$chevron.l x chevron.r$が動く範囲を求め、$beta = 0$の状態が井戸のどちら側に寄っているか答えなさい。],
  )
]

#exercise("s4.2", [4.2])[
  エルミート共役の規則を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　内積で演算子を左に移す定義から、$(hat(A) hat(B))^dagger = hat(B)^dagger hat(A)^dagger$を示しなさい。],
    [(2)　$hat(A)$、$hat(B)$がエルミートなら、$[hat(A), hat(B)]^dagger = -[hat(A), hat(B)]$で、$ii [hat(A), hat(B)]$はエルミートになることを示しなさい。],
    [(3)　$[hat(x), hat(p)] = ii ℏ$が、(2)の結果と矛盾しないことを確かめなさい。],
  )
]

#exercise("s4.3", [4.3])[
  2~つの井戸のうち、右の井戸を左より$2 epsilon$だけ低くします。$epsilon>0$、トンネル効果の強さは$Delta>0$です。対角成分の平均を$E_0$と書いて、基底$|"L" chevron.r$、$|"R" chevron.r$での行列を
  $ H = mat(E_0 + epsilon, -Delta; -Delta, E_0 - epsilon) $
  とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　エネルギー固有値が$E_0 plus.minus sqrt(epsilon^2 + Delta^2)$になることを示しなさい。],
    [(2)　$epsilon = Delta$のとき、いちばん低い状態で粒子が右の井戸に見つかる確率を求めなさい。],
    [(3)　$epsilon >> Delta$と$epsilon << Delta$で、いちばん低い状態がどんな状態に近づくかを説明しなさい。],
  )
]

#deepdive[
  2つの状態だけを残す近似では、ほかの準位とのエネルギー差が十分大きいと仮定しています。壁を低くしたときも、この仮定が成り立つかを確かめましょう。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([演算子の行列表示を作り、演算子をかけることや積が、行列の計算になることを示せる], [ステップ1・2、定義（演算子の行列表示）、式を読む、確認問題4.1]),
  ([エルミート共役を決め、観測量がエルミート行列で表されることを示せる], [ステップ3・4、よくある誤解、確認問題4.1・4.2]),
  ([2~つの状態の近似で、ハミルトニアンを対角化してエネルギーと状態を求められる], [ステップ5・6、図4.1・4.2、式を読む、#study-ref("read-4")[解説例「アンモニア分子の反転」]、手が止まりやすいところ、確認問題4.3]),
)

#nextsec([第5節　スペクトル分解])[
  観測量を、固有値と「その固有状態への射影」の和に分けて書きます。測定の公理も、この形で書き直します。
]
]
