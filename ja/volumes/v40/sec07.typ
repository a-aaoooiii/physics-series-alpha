#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：リングのエネルギーE1の固有ケットの線形結合でできる平面。運動量の固有ケット |1⟩（横）と |−1⟩（縦）の組と、
// 45° 回したパリティの固有ケット(|1⟩ + |−1⟩)/√2（P = +1、cos）と(|1⟩ − |−1⟩)/√2（P = −1、sin）の組。どちらも正規直交基底。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 2.1
  line((-r - 0.3, 0), (r + 0.5, 0), stroke: 0.5pt + c.line)
  line((0, -r - 0.3), (0, r + 0.5), stroke: 0.5pt + c.line)
  line((0, 0), (r, 0), stroke: 1.4pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.55))
  line((0, 0), (0, r), stroke: 1.4pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.55))
  content((r + 0.05, -0.15), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$|1 chevron.r$])
  content((0.12, r + 0.05), anchor: "west", lab(size: 8pt, fill: c.blue)[$lr(|-1 chevron.r)$])
  let d = r / calc.sqrt(2)
  line((0, 0), (d, d), stroke: 1.4pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.55))
  line((0, 0), (d, -d), stroke: 1.4pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.55))
  content((d + 0.08, d + 0.02), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$hat(P) = +1$（$cos$）])
  content((d + 0.08, -d - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$hat(P) = -1$（$sin$）])
  arc((0, 0), start: 0deg, stop: 45deg, radius: 0.7, anchor: "origin", stroke: 0.6pt + c.sub)
  content((0.82, 0.3), anchor: "west", lab(size: 8pt)[$45 degree$])
  content((-1.6, 1.8), anchor: "center", lab(size: 8pt, fill: c.blue)[$hat(p)$の固有ケット])
  content((-1.6, -1.5), anchor: "center", lab(size: 8pt, fill: c.orange)[$hat(P)$の固有ケット])
})

// 図7.2：I(λ) = σ_A² − λ⟨C⟩ + λ²σ_B²は λ のどんな値でも負にならない2次式。σ_B = 1、⟨C⟩ = 1として、
// σ_A² = 0.5（緑、最小値0.25 > 0）と σ_A² = 0.25（橙、最小値0で等号）。最小は λ = ⟨C⟩/(2σ_B²) = 0.5。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 2.4
  line((-0.6 * sx, 0), (1.75 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((1.78 * sx, 0), anchor: "west", lab(size: 8pt)[$lambda$])
  line((0, -0.1), (0, 1.25 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 1.27 * sy), anchor: "south", lab(size: 8pt)[$I(lambda)$])
  fplot(l => 0.5 - l + l * l, -0.5, 1.5, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.green)
  fplot(l => 0.25 - l + l * l, -0.5, 1.5, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.orange)
  line((0.5 * sx, 0), (0.5 * sx, 0.25 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  circle((0.5 * sx, 0), radius: 0.06, fill: c.orange, stroke: none)
  content((0.5 * sx, -0.1), anchor: "north", lab(size: 8pt)[$chevron.l C chevron.r slash (2 sigma_B^2)$])
  content((1.56 * sx, 1.25 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[等号でない（0より上）])
  content((1.56 * sx, 0.95 * sy), anchor: "north-west", lab(size: 8pt, fill: c.orange)[等号（0にふれる）])
})

#opener(no: 7, title: [交換関係], subtitle: [位置と運動量の交換子$ii ℏ$から、計算の規則と不確定性が出てくる])

#goals(time: [80〜100分],
  [#strong[正準交換関係]$[hat(x), hat(p)] = ii ℏ$と交換子の規則で、いろいろな交換子を計算できる],
  [交換する観測量が#strong[同時固有状態]の完全な組をもつことを示し、縮退があるときの選び方を説明できる],
  [#strong[一般の不確定性関係]$sigma_A sigma_B >= abs(chevron.l [hat(A), hat(B)] chevron.r) slash 2$を導き、位置と運動量の場合に戻ることを確かめられる],
)

#prereq[第2節（交換子）、第4節（エルミート共役）、第14巻第4節（ポアソン括弧）、第39巻第8節（不確定性関係）、第9巻第3・4節（縮退、エルミート行列）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第2節では、$[hat(x), hat(p)] = ii ℏ$を確かめました。解析力学のポアソン括弧では${x, p} = 1$でした（第14巻第4節）。

古典の数は順番を入れかえても同じですが、量子力学の位置と運動量は、入れかえると$ii ℏ$だけずれます。

この節では、この交換子から計算の規則を整えます。そして、交換する観測量は固有状態の組を共有できること、交換しない観測量の広がりには下限があること（第39巻第8節の不確定性関係の一般の形）を導きます。

#recall(src: [第2節、第4節、第14巻第4節、第39巻第8節、第9巻第3・4節])[
  - 交換子（第2節）：$[hat(A), hat(B)] = hat(A) hat(B) - hat(B) hat(A)$で、共通の固有関数の組があれば交換します。
  - エルミート共役（第4節）：$hat(A)$、$hat(B)$がエルミートなら、$ii [hat(A), hat(B)]$もエルミートです。
  - ポアソン括弧（第14巻第4節）：${q, p} = 1$、${q, H} = partial H slash partial p$、${p, H} = -partial H slash partial q$で、反対称性・1次の性質・積の規則・ヤコビの恒等式を満たします。
  - 不確定性関係（第39巻第8節）：$integral |x psi + lambda psi'|^2 dif x >= 0$の判別式から、$sigma_x sigma_p >= ℏ slash 2$を導きました。
  - 縮退とエルミート行列（第9巻第3・4節）：同じ固有値の固有ベクトルどうしの組み合わせも固有ベクトルで、エルミート行列は、縮退していても対角化できます。
]

#part[正準交換関係]

#step(1, [位置と運動量の交換子])[
  位置表示では、どんな$psi$でも$[hat(x), hat(p)] psi = -ii ℏ x psi' + ii ℏ (x psi)' = ii ℏ psi$でした。運動量表示（第6節）では$hat(x) = ii ℏ upright(d) slash upright(d) p$、$hat(p)$は$p$をかけることなので、$phi(p) = chevron.l p|psi chevron.r$にかけると
  $ [hat(x), hat(p)] phi = ii ℏ (dif) / (dif p) (p phi) - p ii ℏ (dif phi) / (dif p) = ii ℏ phi $
  で、同じ結果です。表し方によらない関係です。3~次元では、向きの違う位置と運動量は交換します（$x$をかけることと、$y$で微分することは、順番によりません）。
]

#definition(title: [定義　正準交換関係])[
  位置と運動量の演算子の交換子
  $ [hat(x)_i, hat(p)_j] = ii ℏ delta_(i j), quad [hat(x)_i, hat(x)_j] = 0, quad [hat(p)_i, hat(p)_j] = 0 $
  を、#strong[正準交換関係]（canonical commutation relations）と呼びます（$i$、$j$は$x$、$y$、$z$の向きの番号）。
]

#readeq[
  - #strong[意味]：ポアソン括弧${x_i, p_j} = delta_(i j)$を、$[hat(x)_i, hat(p)_j] slash (ii ℏ)$に置きかえた形です。
  - #strong[単位]：左辺は位置と運動量の積の単位J·sで、$ℏ$と同じです。
  - #strong[確かめ]：$n$行$n$列の行列では、対角の和（トレース、第9巻第2節）について$op("tr")(X P) = op("tr")(P X)$なので、$[X, P]$のトレースは0です。一方、$ii ℏ$~倍の単位行列のトレースは$ii ℏ n != 0$です。位置と運動量は、有限の大きさの行列では表せません。
]

#step(2, [交換子の計算の規則])[
  定義から、次の規則が成り立ちます（$a$、$b$は数）。
  - 反対称性：$[hat(B), hat(A)] = -[hat(A), hat(B)]$
  - 1次の性質：$[a hat(A) + b hat(B), hat(C)] = a [hat(A), hat(C)] + b [hat(B), hat(C)]$
  - 積の規則：$[hat(A) hat(B), hat(C)] = hat(A) [hat(B), hat(C)] + [hat(A), hat(C)] hat(B)$、$[hat(A), hat(B) hat(C)] = [hat(A), hat(B)] hat(C) + hat(B) [hat(A), hat(C)]$
  積の規則の1~つめは、$hat(A) hat(B) hat(C) - hat(C) hat(A) hat(B)$に$-hat(A) hat(C) hat(B) + hat(A) hat(C) hat(B)$を足して2~つに分けると出ます。2~つめも同じです。ポアソン括弧の規則と同じ形ですが、演算子の順番（$hat(A)$は左、$hat(B)$は右）を変えてはいけません。
]

#step(3, [交換子を計算する])[
  積の規則を使うと
  $ [hat(x), hat(p)^2] = hat(p) [hat(x), hat(p)] + [hat(x), hat(p)] hat(p) = 2 ii ℏ hat(p), quad [hat(x)^2, hat(p)] = hat(x) [hat(x), hat(p)] + [hat(x), hat(p)] hat(x) = 2 ii ℏ hat(x) $
  です。くり返すと$[hat(x)^n, hat(p)] = ii ℏ n hat(x)^(n - 1)$で、べき級数で書ける関数では、項ごとに足して
  $ [f(hat(x)), hat(p)] = ii ℏ f'(hat(x)), quad [hat(x), g(hat(p))] = ii ℏ g'(hat(p)) $
  です。ハミルトニアン$hat(H) = hat(p)^2 slash (2 m) + V(hat(x))$では
  $ [hat(x), hat(H)] = ii ℏ hat(p) / m, quad [hat(p), hat(H)] = -ii ℏ V'(hat(x)) $
  です。ポアソン括弧では${x, H} = p slash m$、${p, H} = -V'(x)$で、ここでも$ii ℏ$~倍の対応になっています。
]

#part[同時固有状態]

#step(4, [交換すれば、固有状態を共有できる])[
  エルミートな$hat(A)$、$hat(B)$が交換するとします。$hat(A) |a chevron.r = a |a chevron.r$なら
  $ hat(A) (hat(B) |a chevron.r) = hat(B) hat(A) |a chevron.r = a (hat(B) |a chevron.r) $
  なので、$hat(B) |a chevron.r$も、固有値$a$の$hat(A)$の固有ケット（または0）です。

  - #strong[縮退がないとき]：固有値$a$の固有ケットは$|a chevron.r$の数倍だけなので、$hat(B) |a chevron.r = b |a chevron.r$です。$|a chevron.r$は$hat(B)$の固有ケットでもあります。
  - #strong[縮退があるとき]：固有値$a$の固有ケットの線形結合でできる状態全体（第9巻第3節）を、$hat(B)$は自分自身に移します。その部分の正規直交基底での$hat(B)$の行列はエルミート行列なので、第9巻第4節のとおり対角化でき、その部分の中で$hat(B)$の固有ケットを選び直せます。

  これを$hat(A)$の固有値ごとに行うと、$hat(A)$と$hat(B)$の両方の固有ケットからなる完全な組ができます。

  第2節ステップ6と合わせると、2~つの観測量が交換することと、共通の固有ケットの完全な組があることは、同じです。
]

#definition(title: [定義　同時固有状態])[
  2~つの観測量$hat(A)$、$hat(B)$の両方の固有状態になっている状態$|a, b chevron.r$（$hat(A) |a, b chevron.r = a |a, b chevron.r$、$hat(B) |a, b chevron.r = b |a, b chevron.r$）を、$hat(A)$と$hat(B)$の#strong[同時固有状態]（simultaneous eigenstate）と呼びます。
]

#example("read-7",split:false,title: [リングの上で、エネルギーの縮退をほどく])[
  リングの上の自由な粒子のエネルギー$E_1 = p_1^2 slash (2 m)$には、$|1 chevron.r$と$lr(|-1 chevron.r)$の2~つの固有ケットがあります（縮退）。

  $hat(H)$は$hat(p)$とも、パリティ$hat(P)$とも交換するので（第2節）、どちらとの同時固有状態も作れます。

  - $hat(p)$との同時固有状態は、$|1 chevron.r$（運動量$p_1$）と$lr(|-1 chevron.r)$（運動量$-p_1$）です。
  - $hat(P)$は$ee^(ii theta)$を$ee^(-ii theta)$に移すので（$theta = 2 pi x slash L$）、$hat(P) |1 chevron.r = lr(|-1 chevron.r)$、$hat(P) lr(|-1 chevron.r) = |1 chevron.r$です。この2#sym.wj;つの基底での$hat(P)$の行列は、対角が0、対角でない成分が1です。これを対角化すると、固有値$plus.minus 1$の固有ケット$(|1 chevron.r plus.minus lr(|-1 chevron.r)) slash sqrt(2)$が出ます。位置表示では、$sqrt(2 slash L) cos theta$と$ii sqrt(2 slash L) sin theta$です。

  2~つの組は、同じ平面の中で45° 回った基底です（図7.1）。$hat(p)$と$hat(P)$は交換しないので、両方を同時に決める組はありません。
]

#zu("7.1", fig71, [リングのエネルギー$E_1$の固有ケットの線形結合でできる平面。$hat(p)$との同時固有状態（青）と、$hat(P)$との同時固有状態（橙）は、同じ平面の、45° 回った2~つの基底になる。])

#part[一般の不確定性関係]

#step(5, [平均からのずれの演算子])[
  規格化された状態$|psi chevron.r$で、$hat(A)' = hat(A) - chevron.l A chevron.r$、$hat(B)' = hat(B) - chevron.l B chevron.r$とおきます（数をかけるだけの演算子を引きます）。どちらもエルミートで、標準偏差の2乗は$sigma_A^2 = chevron.l psi|hat(A)'^2|psi chevron.r$、$sigma_B^2 = chevron.l psi|hat(B)'^2|psi chevron.r$です。

  数はどの演算子とも交換するので、$[hat(A)', hat(B)'] = [hat(A), hat(B)]$です。確認問題4.2から、$[hat(A), hat(B)] = ii hat(C)$と書くと、$hat(C) = -ii [hat(A), hat(B)]$はエルミートで、その期待値$chevron.l C chevron.r$は実数です。
]

#step(6, [大きさの2乗は、負にならない])[
  実数$lambda$について、ケット$(hat(A)' + ii lambda hat(B)') |psi chevron.r$の大きさの2乗を$I(lambda)$とします。このケットのブラは$chevron.l psi|(hat(A)' - ii lambda hat(B)')$なので（第4節ステップ4）
  $ I(lambda) = chevron.l psi|(hat(A)' - ii lambda hat(B)')(hat(A)' + ii lambda hat(B)')|psi chevron.r = sigma_A^2 + ii lambda chevron.l [hat(A), hat(B)] chevron.r + lambda^2 sigma_B^2 = sigma_A^2 - lambda chevron.l C chevron.r + lambda^2 sigma_B^2 $
  です（まんなかは$ii lambda (hat(A)' hat(B)' - hat(B)' hat(A)')$で、$ii dot ii hat(C) = -hat(C)$）。$I(lambda)$はどんな$lambda$でも0以上です。$sigma_B>0$なら、この2次式の判別式は0以下です。$sigma_B=0$なら1次の係数も0になるので、次の不等式はこの場合にも成り立ちます。
  $ chevron.l C chevron.r^2 - 4 sigma_A^2 sigma_B^2 <= 0 $
  平方根をとると$abs(chevron.l C chevron.r) <= 2 sigma_A sigma_B$で、$abs(chevron.l C chevron.r) = abs(chevron.l [hat(A), hat(B)] chevron.r)$なので、次の定理になります。
]

#zu("7.2", fig72, [$I(lambda) = sigma_A^2 - lambda chevron.l C chevron.r + lambda^2 sigma_B^2$は、どの$lambda$でも0以上の2次式。最小値が0にふれるとき（橙）、不確定性関係の等号が成り立つ。])

#theorem(title: [一般の不確定性関係])[
  2~つの観測量$hat(A)$、$hat(B)$の標準偏差は、演算子を内積の左右に移せる（ステップ6）どんな状態でも
  $ sigma_A sigma_B >= 1 / 2 abs(chevron.l [hat(A), hat(B)] chevron.r) $
  を満たします。これを、#strong[一般の不確定性関係]（general uncertainty relation）と呼びます。
]

#readeq[
  - #strong[確かめ]：$hat(A) = hat(x)$、$hat(B) = hat(p)$では$[hat(x), hat(p)] = ii ℏ$なので、$sigma_x sigma_p >= ℏ slash 2$で、第39巻第8節の結果に戻ります。第39巻の$I(lambda)$は、$chevron.l x chevron.r = chevron.l p chevron.r = 0$にそろえてから作ったので、$psi' = (ii slash ℏ) hat(p) psi$を使うと、ステップ6の$I(lambda slash ℏ)$と同じものです。
  - #strong[交換するとき]：右辺は0です。この式から正の下限は得られません。同時固有状態では、2~つの標準偏差がどちらも0になります。
  - #strong[状態による]：右辺は期待値なので、状態によって変わります。交換しない量でも、$chevron.l [hat(A), hat(B)] chevron.r = 0$の状態では、下限は0です。
  - #strong[使える条件]：直線の上で、遠くで十分速く0に近づく波動関数なら、$hat(x)$と$hat(p)$に使えます。リングの上では使えません。$x psi$が$x = 0$と$L$でつながらず、$hat(p)$を左へ移すと端の項が残るからです（運動量の固有状態では$sigma_x sigma_p = 0$）。
]

#stuck[
  #qa(
    [正準交換関係の右辺に、なぜ$ii$がつくのですか。],
    [エルミートな2~つの演算子の交換子は、エルミート共役をとると符号が変わります（確認問題4.2）。数をかけるだけの演算子でそうなるのは、純虚数のときだけです。$ii$で割った$[hat(x), hat(p)] slash ii = ℏ$は、左辺がエルミートな演算子、右辺が実数で、つじつまが合います。],
  )
]

#misread[
  「$[hat(A), hat(B)] = 0$なら、$hat(A)$のどの固有状態も、$hat(B)$の固有状態になる」は誤りです。縮退があると、そうなりません。

  #study-ref("read-7")[解説例「リングの上で、エネルギーの縮退をほどく」]で$|1 chevron.r$は、$hat(P)$と交換する$hat(H)$の固有状態ですが、$hat(P)$の固有状態ではありません。言えるのは、両方の固有状態からなる組を「選べる」ことです。
]

#summary[正準交換関係$[hat(x), hat(p)] = ii ℏ$と積の規則で、交換子が計算できます。\ 交換する量は同時固有状態をもち、交換しない量の広がりには下限があります。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  正準交換関係と積の規則だけを使って計算します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$[hat(x)^2, hat(p)^2] = 2 ii ℏ (hat(x) hat(p) + hat(p) hat(x))$を示しなさい。],
    [(2)　$hat(H) = hat(p)^2 slash (2 m) + m omega^2 hat(x)^2 slash 2$について、$[hat(x), hat(H)]$と$[hat(p), hat(H)]$を求めなさい。],
    [(3)　(2)を、ポアソン括弧${x, H}$、${p, H}$とくらべなさい。],
  )
]

#exercise("s7.2", [7.2])[
  正規直交基底での行列が、次の$A$、$B$の観測量を考えます。
  $ A = mat(1, 0, 0; 0, 2, 0; 0, 0, 2), quad B = mat(1, 0, 0; 0, 0, 1; 0, 1, 0) $
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$A B = B A$を確かめなさい。基底のケットのうち、$B$の固有ケットでないものはどれですか。],
    [(2)　$A$の固有値2の固有ケットの線形結合だけを考えて$B$を対角化し、同時固有状態を3~つ求めなさい。],
    [(3)　3~つの同時固有状態を$(a, b)$の組で区別できることを確かめなさい。],
  )
]

#exercise("s7.3", [7.3])[
  自由な粒子（$hat(H) = hat(p)^2 slash (2 m)$）の位置とエネルギーの広がりを調べ、導き方も確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　一般の不確定性関係から、$sigma_x sigma_E >= ℏ abs(chevron.l p chevron.r) slash (2 m)$を導きなさい。],
    [(2)　平均速度$1.0 times 10^6$~m/sの電子の波束で、$sigma_x = 1.0$~nmのとき、$sigma_E$の下限をeVで求めなさい（$ℏ = 1.055 times 10^(-34)$~J·s、1~eV $=1.60 times 10^(-19)$~J）。],
    [(3)　運動量の分布が平均$p_0$、標準偏差$sigma_p << p_0$のガウス型なら、$sigma_E approx p_0 sigma_p slash m$です。最小の波束（$sigma_x sigma_p = ℏ slash 2$）で、(1)の等号がほぼ成り立つことを確かめなさい。],
    [(4)　$sigma_B > 0$として、実数の変数$lambda$について$I(lambda)=sigma_A^2-lambda chevron.l C chevron.r+lambda^2 sigma_B^2$を平方完成しなさい。$hat(C)=-ii [hat(A),hat(B)]$です。ここで$I(lambda)$の最小値が0以上になることから、判別式を使わずに一般の不確定性関係を導きなさい。],
  )
]

#deepdive[
  交換子の期待値が0でも、交換子そのものが0とは限りません。不確定性関係の右辺が0というだけでは、同時固有状態があるとは言えません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([正準交換関係と交換子の規則で、交換子を計算できる], [ステップ1〜3、定義（正準交換関係）、式を読む、手が止まりやすいところ、確認問題7.1]),
  ([交換する観測量が同時固有状態の組をもつことを示し、縮退があるときの選び方を説明できる], [ステップ4、定義（同時固有状態）、#study-ref("read-7")[解説例「リングの上で、エネルギーの縮退をほどく」]、図7.1、よくある誤解、確認問題7.2]),
  ([一般の不確定性関係を導き、位置と運動量の場合に戻ることを確かめられる], [ステップ5・6、定理（一般の不確定性関係）、図7.2、式を読む、確認問題7.3]),
)

#nextsec([第8節　時間発展の描像])[
  時間発展を1~つの演算子$hat(U)(t)$で書き、状態を動かす見方と、演算子を動かす見方の2~つを比べます。
]
]
