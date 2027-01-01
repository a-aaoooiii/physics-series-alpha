#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図9.1：調和振動子のエネルギーのはしご。ポテンシャルy²/2（灰色、y = x/ℓ）と、E/(ℏω) = n + 1/2（n = 0〜4）の準位。
// 準位は折り返し点y = ±√(2n + 1)まで引く。右側に â†（上向き、青）と â（下向き、橙）の矢印。
// 準位の名前は折り返し点から0.3離し（放物線に触れない）、ℏω の矢印は中央のn = 2と3のあいだに置く（名前に重ねない）。ℏω/2の名前は軸から離す。
#let fig91 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 0.62
  fplot(y => y * y / 2, -3.3, 3.3, sx: sx, sy: sy, n: 120, stroke: 1.0pt + c.sub)
  line((-3.5 * sx, 0), (3.6 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.65 * sx, 0), anchor: "west", lab(size: 8pt)[$x slash ell$])
  for n in range(5) {
    let e = n + 0.5
    let yt = calc.sqrt(2 * n + 1)
    line((-yt * sx, e * sy), (yt * sx, e * sy), stroke: 1.2pt + c.ink)
    content((-yt * sx - 0.3, e * sy), anchor: "east", lab(size: 8pt)[$n = #n$])
  }
  for n in range(4) {
    let e0 = n + 0.5
    line((3.9 * sx, (e0 + 0.1) * sy), (3.9 * sx, (e0 + 0.9) * sy), stroke: 1.0pt + c.blue, mark: (end: ">", fill: c.blue, scale: 0.4))
    line((4.6 * sx, (e0 + 0.9) * sy), (4.6 * sx, (e0 + 0.1) * sy), stroke: 1.0pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.4))
  }
  content((3.9 * sx, 4.75 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[$hat(a)^dagger$])
  content((4.6 * sx, 4.75 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[$hat(a)$])
  line((2.2 * sx, 0.5 * sy), (2.2 * sx, 0), stroke: 0.6pt + c.sub, mark: (start: ">", end: ">", fill: c.sub, scale: 0.35))
  content((2.3 * sx, 0.45 * sy), anchor: "west", lab(size: 8pt)[$ℏ omega slash 2$])
  line((0, 2.5 * sy), (0, 3.5 * sy), stroke: 0.6pt + c.sub, mark: (start: ">", end: ">", fill: c.sub, scale: 0.35))
  content((0.1, 3.0 * sy), anchor: "west", lab(size: 8pt)[$ℏ omega$])
})

// 図9.2：数の固有状態 |n⟩（n = 0〜4）での位置の行列 ⟨m|x̂|n⟩ を ℓ/√2を単位に書いたもの。
// 0でないのは対角のすぐ上（m = n − 1で √n）とすぐ下（m = n + 1で √(n + 1)）だけ。
#let fig92 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 0.72
  for m in range(5) {
    for n in range(5) {
      let x = n * w
      let y = -m * w
      let v = if m == n - 1 { calc.sqrt(n) } else if m == n + 1 { calc.sqrt(n + 1) } else { 0 }
      rect((x, y), (x + w, y - w), fill: if v > 0 { c.blue-l } else { white }, stroke: 0.5pt + c.line)
      if v > 0 {
        let t = if m == n - 1 { n } else { n + 1 }
        let lbls = ([$1$], [$sqrt(2)$], [$sqrt(3)$], [$2$], [$sqrt(5)$])
        content((x + w / 2, y - w / 2), lab(size: 8pt)[#lbls.at(t - 1)])
      } else {
        content((x + w / 2, y - w / 2), lab(size: 8pt, fill: c.sub)[$0$])
      }
    }
  }
  for k in range(5) {
    content((k * w + w / 2, 0.08), anchor: "south", lab(size: 8pt)[$#k$])
    content((-0.08, -k * w - w / 2), anchor: "east", lab(size: 8pt)[$#k$])
  }
  content((2.5 * w, 0.45), anchor: "south", lab(size: 8pt)[$n$（列）])
  content((-0.45, -2.5 * w), anchor: "east", lab(size: 8pt)[$m$（行）])
})

#opener(no: 9, title: [生成消滅演算子], subtitle: [交換関係だけで、調和振動子のエネルギーがすべて求まる])

#goals(time: [80〜100分],
  [#strong[生成消滅演算子]$hat(a)$、$hat(a)^dagger$を作り、$[hat(a), hat(a)^dagger] = 1$と$hat(H) = ℏ omega (hat(a)^dagger hat(a) + 1 slash 2)$を示せる],
  [#strong[数演算子]$hat(N) = hat(a)^dagger hat(a)$の固有値が$0, 1, 2, dots$になることを、交換関係と$chevron.l psi|hat(N)|psi chevron.r >= 0$から導ける],
  [$hat(a) |0 chevron.r = 0$から基底状態の波動関数を求め、$hat(a)$、$hat(a)^dagger$を使って行列要素や期待値を計算できる],
)

#prereq[第4節（エルミート共役）、第7節（正準交換関係）、第8節（ハイゼンベルク描像）、第39巻第5節（量子調和振動子）、第27巻第4節（エルミート多項式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第39巻第5節では、ばねのポテンシャルの中の粒子のエネルギーを、2階の微分方程式とエルミート多項式（第27巻第4節）を使って求めました。

この節では、微分方程式を解かずに、正準交換関係$[hat(x), hat(p)] = ii ℏ$という代数だけで、同じエネルギー$(n + 1 slash 2) ℏ omega$を導きます。

手がかりは、$a^2 + b^2 = (a - ii b)(a + ii b)$という、数の2乗の和の分け方です。演算子では順番を入れかえられないので、余りが出ます。

その余りが、零点エネルギー$ℏ omega slash 2$になります。ここで作る2~つの演算子を使うと、行列要素も、ほとんど積分なしで計算できます。

#recall(src: [第4節、第7節、第8節、第39巻第5節、第27巻第4節])[
  - エルミート共役（第4節）：$(c hat(A))^dagger = c^* hat(A)^dagger$、$(hat(A) hat(B))^dagger = hat(B)^dagger hat(A)^dagger$で、$hat(A) |psi chevron.r$のブラは$chevron.l psi|hat(A)^dagger$です。
  - 正準交換関係（第7節）：位置と運動量の交換子は$[hat(x), hat(p)] = ii ℏ$です。交換子の計算には、積の規則$[hat(A) hat(B), hat(C)] = hat(A) [hat(B), hat(C)] + [hat(A), hat(C)] hat(B)$が使えます。
  - ハイゼンベルク描像（第8節）：$upright(d) hat(A)_"H" slash upright(d) t = [hat(A)_"H", hat(H)] slash (ii ℏ)$です。
  - 量子調和振動子（第39巻第5節、第27巻第4節）：$V = m omega^2 x^2 slash 2$、$ell = sqrt(ℏ slash (m omega))$で、$E_n = (n + 1 slash 2) ℏ omega$、固有関数は$phi_n = (2^n n! sqrt(pi) ell)^(-1 slash 2) H_n (y) ee^(-y^2 slash 2)$（$y = x slash ell$、$H_0 = 1$、$H_1 = 2 y$、$H_2 = 4 y^2 - 2$）です。$phi_n$での$chevron.l x^2 chevron.r = (n + 1 slash 2) ell^2$でした。
]

#part[ハミルトニアンを積に分ける]

#step(1, [単位のない位置と運動量])[
  $hat(X) = hat(x) slash ell$、$hat(P) = ell hat(p) slash ℏ$とおくと（この$hat(P)$はパリティではなく、ここだけの記号です）、どちらも単位のないエルミート演算子で
  $ hat(H) = hat(p)^2 / (2 m) + (m omega^2) / 2 hat(x)^2 = (ℏ omega) / 2 (hat(P)^2 + hat(X)^2) $
  です（$ℏ^2 slash (m ell^2) = ℏ omega$、$m omega^2 ell^2 = ℏ omega$）。交換子は$[hat(X), hat(P)] = [hat(x), hat(p)] slash ℏ = ii$です。
]

#step(2, [2乗の和を、積に分ける])[
  次の2~つの演算子を考えます。
  $ hat(a) = (hat(X) + ii hat(P)) / sqrt(2), quad hat(a)^dagger = (hat(X) - ii hat(P)) / sqrt(2) $
  $hat(X)$、$hat(P)$はエルミートなので、2~つめは1~つめのエルミート共役です。積を展開すると
  $ hat(a)^dagger hat(a) = 1 / 2 (hat(X) - ii hat(P))(hat(X) + ii hat(P)) = 1 / 2 (hat(X)^2 + hat(P)^2 + ii [hat(X), hat(P)]) = 1 / 2 (hat(X)^2 + hat(P)^2 - 1) $
  です。数なら$ii [hat(X), hat(P)]$は0ですが、ここでは$ii dot ii = -1$が余ります。したがって
  $ hat(H) = ℏ omega (hat(a)^dagger hat(a) + 1 / 2) $
  です。同じように計算すると
  $ [hat(a), hat(a)^dagger] = 1 / 2 [hat(X) + ii hat(P), hat(X) - ii hat(P)] = 1 / 2 (-ii [hat(X), hat(P)] + ii [hat(P), hat(X)]) = 1 $
  です。
]

#definition(title: [定義　生成消滅演算子と数演算子])[
  調和振動子で
  $ hat(a) = 1 / sqrt(2) (hat(x) / ell + (ii ell) / ℏ hat(p)), quad hat(a)^dagger = 1 / sqrt(2) (hat(x) / ell - (ii ell) / ℏ hat(p)) $
  とおきます。$hat(a)$を#strong[消滅演算子]（annihilation operator）、$hat(a)^dagger$を#strong[生成演算子]（creation operator）、まとめて#strong[生成消滅演算子]と呼びます。

  $hat(N) = hat(a)^dagger hat(a)$を、#strong[数演算子]（number operator）と呼びます。$[hat(a), hat(a)^dagger] = 1$、$hat(H) = ℏ omega (hat(N) + 1 slash 2)$です。
]

#readeq[
  - #strong[意味]：$hat(a)$と$hat(a)^dagger$はエルミートではなく、観測量ではありません。エルミートな$hat(N)$が観測量で、$hat(H)$と同じ固有状態をもちます。
  - #strong[単位]：$hat(x) slash ell$も$ell hat(p) slash ℏ$も単位がないので、$hat(a)$、$hat(N)$にも単位はありません。
  - #strong[戻し方]：足し引きすると$hat(x) = ell (hat(a) + hat(a)^dagger) slash sqrt(2)$、$hat(p) = ii ℏ (hat(a)^dagger - hat(a)) slash (sqrt(2) ell)$です。
]

#part[はしごで固有値を求める]

#step(3, [数演算子との交換子])[
  積の規則と$[hat(a), hat(a)^dagger] = 1$から
  $ [hat(N), hat(a)] = [hat(a)^dagger, hat(a)] hat(a) = -hat(a), quad [hat(N), hat(a)^dagger] = hat(a)^dagger [hat(a), hat(a)^dagger] = hat(a)^dagger $
  です（$[hat(a), hat(a)] = 0$、$[hat(a)^dagger, hat(a)^dagger] = 0$の項は消えます）。
]

#step(4, [1~段下がる、1~段上がる])[
  $hat(N) |nu chevron.r = nu |nu chevron.r$とします。ステップ3から$hat(N) hat(a) = hat(a) hat(N) - hat(a)$なので
  $ hat(N) (hat(a) |nu chevron.r) = (hat(a) hat(N) - hat(a)) |nu chevron.r = (nu - 1) hat(a) |nu chevron.r $
  です。$hat(a) |nu chevron.r$は（0でなければ）固有値$nu - 1$の固有ケットです。同じように、$hat(a)^dagger |nu chevron.r$は固有値$nu + 1$の固有ケットです。

  $hat(a)$はエネルギーを$ℏ omega$だけ下げ、$hat(a)^dagger$は上げます（図9.1）。
]

#step(5, [はしごには、いちばん下がある])[
  $|nu chevron.r$を規格化すると、$hat(a) |nu chevron.r$のブラが$chevron.l nu|hat(a)^dagger$なので
  $ nu = chevron.l nu|hat(a)^dagger hat(a)|nu chevron.r = (hat(a) |nu chevron.r thin "の大きさ")^2 >= 0 $
  です。固有値は負になれません。ところが、$hat(a)$をくり返しかけると、固有値は1ずつ下がり続けます。

  $nu$が整数でなければ、いつか負の固有値の固有ケットができて、矛盾します。矛盾しないのは、下がる途中で$hat(a) |nu_0 chevron.r = 0$となるときで、そのとき大きさの2乗$nu_0$は0です。

  したがって、$nu$は$0, 1, 2, dots$のどれかで、いちばん下の状態（基底状態）$|0 chevron.r$は$hat(a) |0 chevron.r = 0$を満たします。
]

#theorem(title: [数演算子の固有値と調和振動子のエネルギー])[
  数演算子の固有値は$n = 0, 1, 2, dots$で、調和振動子のエネルギーは$E_n = (n + 1 slash 2) ℏ omega$です。固有状態$|n chevron.r$は
  $ hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r, quad hat(a)^dagger |n chevron.r = sqrt(n + 1) |n + 1 chevron.r, quad |n chevron.r = ((hat(a)^dagger)^n) / sqrt(n!) |0 chevron.r $
  を満たします（全体の位相は、係数が正の実数になるようにそろえます）。
]

#step(6, [係数$sqrt(n)$の出どころ])[
  $hat(a)^dagger |n chevron.r$は$|n + 1 chevron.r$の数倍で、その大きさの2乗は、$hat(a) hat(a)^dagger = hat(a)^dagger hat(a) + 1 = hat(N) + 1$を使って
  $ chevron.l n|hat(a) hat(a)^dagger|n chevron.r = chevron.l n|(hat(N) + 1)|n chevron.r = n + 1 $
  です。大きさ$sqrt(n + 1)$の係数を正の実数にそろえると$hat(a)^dagger |n chevron.r = sqrt(n + 1) |n + 1 chevron.r$です。同じく、$chevron.l n|hat(a)^dagger hat(a)|n chevron.r = n$から$hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r$です。$hat(a)^dagger$を$|0 chevron.r$に$n$~回かけると、係数$sqrt(1) sqrt(2) dots.c sqrt(n) = sqrt(n!)$がつきます。
]

#zu("9.1", fig91, [調和振動子のエネルギーのはしご（灰色はポテンシャル）。準位の間隔はどこでも$ℏ omega$で、$hat(a)^dagger$は1~段上げ、$hat(a)$は1~段下げる。いちばん下は$hat(a) |0 chevron.r = 0$で、エネルギーは$ℏ omega slash 2$。])

#part[波動関数と行列要素]

#step(7, [基底状態の波動関数])[
  位置表示では、$hat(p) = -ii ℏ upright(d) slash upright(d) x$なので、$hat(a) = (x slash ell + ell upright(d) slash upright(d) x) slash sqrt(2)$です。$hat(a) |0 chevron.r = 0$は
  $ x / ell phi_0 + ell (dif phi_0) / (dif x) = 0, quad (dif phi_0) / (dif x) = -x / ell^2 phi_0 $
  で、1階の微分方程式です。解は$phi_0 = C ee^(-x^2 slash (2 ell^2))$で、ガウス積分で$C = (sqrt(pi) ell)^(-1 slash 2)$です。第39巻第5節の$phi_0$と一致します。

  1階の方程式の解は定数倍をのぞいて1~つなので、いちばん下の状態は縮退していません。次の状態は、$hat(a)^dagger$をかけて
  $ phi_1 = hat(a)^dagger phi_0 = 1 / sqrt(2) (x / ell - ell (dif) / (dif x)) phi_0 = 1 / sqrt(2) (x / ell + x / ell) phi_0 = sqrt(2) x / ell phi_0 $
  で、$H_1 (y) = 2 y$（$y = x slash ell$）を使った第39巻の$phi_1$と同じです。
]

#step(8, [位置の行列要素])[
  $hat(x) = ell (hat(a) + hat(a)^dagger) slash sqrt(2)$と、ステップ6の式から
  $ chevron.l m|hat(x)|n chevron.r = ell / sqrt(2) (sqrt(n) delta_(m, n - 1) + sqrt(n + 1) delta_(m, n + 1)) $
  です。0でないのは、となりどうしの準位のあいだだけです（図9.2）。2乗の期待値は、$hat(a)^2$、$(hat(a)^dagger)^2$の項が$|n chevron.r$を$n plus.minus 2$に移して内積が0になるので
  $ chevron.l n|hat(x)^2|n chevron.r = ell^2 / 2 chevron.l n|(hat(a) hat(a)^dagger + hat(a)^dagger hat(a))|n chevron.r = ell^2 / 2 (n + 1 + n) = (n + 1 / 2) ell^2 $
  で、第39巻第5節の結果と一致します。積分を1~つも使っていません。
]

#zu("9.2", fig92, [数の固有状態$|n chevron.r$での位置の行列$chevron.l m|hat(x)|n chevron.r$（$ell slash sqrt(2)$を単位）。0でないのは、対角のすぐ上とすぐ下だけ。])

#example("read-10",split:false,title: [重ね合わせの状態の振動])[
  はじめの状態を$|psi chevron.r = (|0 chevron.r + |1 chevron.r) slash sqrt(2)$とします。ハイゼンベルク描像では、ステップ3から$[hat(a), hat(H)] = ℏ omega [hat(a), hat(N)] = ℏ omega hat(a)$なので
  $ (dif hat(a)_"H") / (dif t) = 1 / (ii ℏ) ℏ omega hat(a)_"H" = -ii omega hat(a)_"H", quad hat(a)_"H" (t) = hat(a) ee^(-ii omega t) $
  です。$chevron.l psi|hat(a)|psi chevron.r = (1 slash 2) chevron.l 0|hat(a)|1 chevron.r = 1 slash 2$なので、$hat(x)_"H" = ell (hat(a)_"H" + hat(a)_"H"^dagger) slash sqrt(2)$の期待値は
  $ chevron.l x chevron.r_t = ell / sqrt(2) (1 / 2 ee^(-ii omega t) + 1 / 2 ee^(ii omega t)) = ell / sqrt(2) cos omega t $
  です。位置の期待値は、古典的なばねと同じ角振動数$omega$で振動します。$E_1 - E_0 = ℏ omega$の2~つの準位の重ね合わせだからです。
]

#stuck[
  #qa(
    [「生成」「消滅」という名前は、何を生み出したり消したりするのですか。],
    [調和振動子では、エネルギーのまとまり$ℏ omega$を1~つ足したり引いたりします。$n$は「$ℏ omega$がいくつあるか」を数える数なので、$hat(N)$を数演算子と呼びます。基底状態のエネルギー$ℏ omega slash 2$は、この数に含めません。],
  )
]

#misread[
  「$hat(a) |n chevron.r = |n - 1 chevron.r$」は誤りで、係数$sqrt(n)$がつきます。また、$hat(a) |0 chevron.r = 0$の右辺は、状態$|0 chevron.r$ではなく、大きさ0のケット（何もない）です。いちばん下より下の状態はありません。
]

#summary[$hat(H) = ℏ omega (hat(a)^dagger hat(a) + 1 slash 2)$と$[hat(a), hat(a)^dagger] = 1$から、エネルギー$(n + 1 slash 2) ℏ omega$が出ます。\ $hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r$などを使うと、行列要素が積分なしで計算できます。]

#part[確認問題]

#exercise("s9.1", [9.1])[
  質量$m$、角振動数$omega$の調和振動子を考えます。$ell=sqrt(ℏ slash (m omega))$、$hat(a)=(hat(x) slash ell+ii ell hat(p) slash ℏ) slash sqrt(2)$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　定義の$hat(a)$、$hat(a)^dagger$と$[hat(x), hat(p)] = ii ℏ$から、$[hat(a), hat(a)^dagger] = 1$を直接示しなさい。],
    [(2)　$hat(x)$と$hat(p)$を、$hat(a)$と$hat(a)^dagger$で表しなさい。],
    [(3)　$hat(H) = ℏ omega (hat(a) hat(a)^dagger - 1 slash 2)$とも書けることを示し、$hat(a) hat(a)^dagger |n chevron.r$を求めなさい。],
    [(4)　$hat(N)$の固有値$nu$が負にならないことを、$hat(a) |nu chevron.r$の大きさから示しなさい。固有値$1 slash 2$の固有ケットがあったとすると、何が起こりますか。],
  )
]

#exercise("s9.2", [9.2])[
  $hat(a)$、$hat(a)^dagger$を使って、積分なしで計算します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l n|hat(p)^2|n chevron.r$を求め、運動エネルギーの期待値が$E_n slash 2$になることを示しなさい。],
    [(2)　$(hat(a) + hat(a)^dagger)^2 |0 chevron.r$を計算し、$chevron.l 0|hat(x)^4|0 chevron.r = 3 ell^4 slash 4$を示しなさい。],
    [(3)　$|n chevron.r$で$sigma_x sigma_p = (n + 1 slash 2) ℏ$を示しなさい。],
  )
]

#exercise("s9.3", [9.3])[
  固有関数と、重ね合わせの動きを調べます。$y=x slash ell$、$phi_0=(pi ell^2)^(-1 slash 4) ee^(-y^2 slash 2)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$phi_2 = (hat(a)^dagger)^2 phi_0 slash sqrt(2)$を計算し、$H_2 (y) = 4 y^2 - 2$を使った第39巻の$phi_2$と一致することを確かめなさい。],
    [(2)　窒素の分子の振動（$ell approx 4.5 times 10^(-12)$~m）で、$chevron.l 1|hat(x)|0 chevron.r$を求めなさい。],
    [(3)　はじめの状態$(|0 chevron.r + ii |1 chevron.r) slash sqrt(2)$で、$chevron.l x chevron.r_t$と$chevron.l p chevron.r_t$を求めなさい。],
  )
]

#deepdive[
  $hat(a)|0 chevron.r$は零ベクトルです。

  基底状態$|0 chevron.r$は大きさが1の状態です。記号が似ていても、零ベクトルとは区別します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([生成消滅演算子を作り、交換関係とハミルトニアンの形を示せる], [ステップ1・2、定義（生成消滅演算子と数演算子）、式を読む、確認問題9.1]),
  ([数演算子の固有値が$0, 1, 2, dots$になることを導ける], [ステップ3〜6、定理、図9.1、よくある誤解、確認問題9.1]),
  ([基底状態の波動関数を求め、行列要素や期待値を計算できる], [ステップ7・8、図9.2、#study-ref("read-10")[解説例「重ね合わせの状態の振動」]、手が止まりやすいところ、確認問題9.2・9.3]),
)

#nextsec([第10節　コヒーレント状態])[
  消滅演算子の固有状態を作ります。古典的なばねのように、形を崩さずに往復する波束になります。
]
]
