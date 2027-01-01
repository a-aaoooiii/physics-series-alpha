#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：ばねの強さを (1 + ε) 倍にした調和振動子の基底状態のエネルギー。厳密な値 (ℏω/2)√(1+ε)（青）と、
// 1次の摂動 (ℏω/2)(1 + ε/2)（オレンジの破線）。ε が小さいところでは接線として一致し、離れると差が開く。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.2
  let sy = 2.6
  let x0 = -0.8
  let x1 = 1.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((x0 * sx - 0.2, 0), (x1 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x1 * sx + 0.42, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$epsilon$])
  content((0, 1.48 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$E_0 slash (ℏ omega)$])
  for (v, t) in ((-0.5, [$-0.5$]), (0.5, [$0.5$]), (1, [$1$]), (1.5, [$1.5$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  for v in (0.5, 1) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
  }
  content((-0.12, 1 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  // 0.5 の札は、ε = 0 の近くで曲線がちょうどこの高さを通るので、目盛りの右下（曲線の下のあいた所）に置く
  content((0.12, 0.5 * sy - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0.5$])
  curve(e => (e * sx, 0.5 * calc.sqrt(1 + e) * sy), x0, x1, n: 120, stroke: 1.2pt + c.blue)
  line((x0 * sx, 0.5 * (1 + x0 / 2) * sy), (x1 * sx, 0.5 * (1 + x1 / 2) * sy), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  circle((0, 0.5 * sy), radius: 0.06, fill: c.ink, stroke: none)
  content((1.62 * sx, 0.5 * calc.sqrt(2.6) * sy - 0.1), anchor: "west", lab(size: 8pt, fill: c.blue)[厳密な値])
  content((1.62 * sx, 0.5 * (1 + 0.8) * sy + 0.1), anchor: "west", lab(size: 8pt, fill: c.orange)[1次の摂動])
})

// 図1.2：幅 L の無限井戸の底を傾けた摂動 V' = F(x − L/2)（F > 0、右ほど高い）。基底状態 φ_1（灰色の破線）は、
// 1次の補正 c_2 φ_2（c_2 = 0.25 で描く）を足すと、ポテンシャルの低い左へ寄る（青）。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 5.0
  let h = 1.6
  line((0, -0.52), (0, 2.2), stroke: 1.2pt + c.ink)
  line((w, -0.52), (w, 2.2), stroke: 1.2pt + c.ink)
  line((0, -0.3), (w, -0.3), stroke: 0.5pt + c.sub)
  // 傾けた底は x = L/2 でもとの底（灰色）と交わる。両端は壁の中に収める
  line((0, -0.5), (w, -0.1), stroke: (paint: c.orange, thickness: 1pt))
  content((w + 0.1, -0.1), anchor: "west", lab(size: 8pt, fill: c.orange)[$V' = F(x - L slash 2)$])
  let s2 = calc.sqrt(2)
  curve(u => (u * w, h * s2 * calc.sin(calc.pi * u) / s2), 0, 1, n: 100, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  let nrm = calc.sqrt(1 + 0.25 * 0.25)
  curve(u => (u * w, h * (calc.sin(calc.pi * u) + 0.25 * calc.sin(2 * calc.pi * u)) / nrm), 0, 1, n: 100, stroke: 1.3pt + c.blue)
  content((0.5 * w, -0.64), anchor: "north", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, -0.64), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content((w, -0.64), anchor: "north", lab(size: 8pt, fill: c.sub)[$L$])
  content((0.73 * w, 1.55), anchor: "west", lab(size: 8pt, fill: c.sub)[$phi_1$])
  content((0.05 * w, 1.98), anchor: "west", lab(size: 8pt, fill: c.blue)[$phi_1 + c_2 phi_2$])
})

#opener(no: 1, title: [摂動論], subtitle: [解ける問題に小さな項を加えたときのずれを、少しずつ足していく])

#goals(time: [70〜90分],
  [摂動論では、解ける問題$hat(H)_0$に小さな項$hat(H)'$を加えたときのずれを、どのようにべき級数で求めるかを説明できる],
  [#strong[1~次の摂動]で、エネルギーの補正$chevron.l n|hat(H)'|n chevron.r$と状態の補正を導ける],
  [無限井戸や調和振動子に小さな項を加えた例で、1~次の摂動を計算し、厳密な値と比べられる],
)

#prereq[#box[第38巻]#box[第7・9節]（無限井戸、ハミルトニアン演算子）、#box[第40巻]#box[第5・9節]（スペクトル分解と完全性、生成消滅演算子）、#box[第2巻]#box[第4節]（テイラー展開）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

シュレディンガー方程式を厳密に解けるのは、無限井戸、調和振動子、水素原子など、ごく限られた問題だけです。

実際の問題には、電場や磁場、ばねのわずかな非線形、ほかの電子との相互作用など、解ける問題からの小さなずれが加わっています。

この節では、解ける問題の固有値と固有状態を出発点にして、ずれの効果を、1~次、2~次、…と順に足していく方法を作ります。量子力学でいちばんよく使われる近似の方法です。

#recall(src: [#box[第38巻]#box[第7・9節]、#box[第40巻]#box[第5・9節]、#box[第2巻]#box[第4節]])[
  - 無限井戸（#box[第38巻]#box[第7節]）：幅$L$の井戸の固有関数は$phi_n = sqrt(2 slash L) sin (n pi x slash L)$、エネルギーは$E_n = n^2 E_1$で、$E_1 = pi^2 ℏ^2 slash (2 m L^2)$です。
  - 完全性（#box[第40巻]#box[第5節]）：正規直交な固有状態の組$|n chevron.r$では$sum_n |n chevron.r chevron.l n| = hat(1)$で、どの状態も$sum_n |n chevron.r chevron.l n|psi chevron.r$と展開できます。
  - 生成消滅演算子（#box[第40巻]#box[第9節]）：$ell = sqrt(ℏ slash (m omega))$として$hat(x) = ell (hat(a) + hat(a)^dagger) slash sqrt(2)$で、$hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r$、$hat(a)^dagger |n chevron.r = sqrt(n + 1) |n + 1 chevron.r$、$E_n = (n + 1 slash 2) ℏ omega$です。
  - テイラー展開（#box[第2巻]#box[第4節]）：$f(lambda) = f(0) + f'(0) lambda + f''(0) lambda^2 slash 2 + dots$です。
]

#part[べき級数で近似する]

#step(1, [問題の設定])[
  固有値と固有状態がわかっている$hat(H)_0$があり、$hat(H)_0 |n chevron.r = E_n^((0)) |n chevron.r$とします。この節では、$E_n^((0))$はどれも縮退していないとします。

  これに小さな$hat(H)'$を加えた$hat(H) = hat(H)_0 + lambda hat(H)'$の固有値$E_n$と固有状態$|psi_n chevron.r$を求めます。$lambda$は小ささの次数を数えるための目印で、最後に$lambda = 1$とします。
]

#definition(title: [定義　摂動論])[
  ハミルトニアン演算子を$hat(H) = hat(H)_0 + lambda hat(H)'$と分け、固有値と固有状態を
  $ E_n = E_n^((0)) + lambda E_n^((1)) + lambda^2 E_n^((2)) + dots, quad |psi_n chevron.r = |n chevron.r + lambda |psi_n^((1)) chevron.r + lambda^2 |psi_n^((2)) chevron.r + dots $
  と$lambda$のべき級数で表して、低い次数から順に求める方法を、#strong[摂動論]（perturbation theory）と呼びます。

  $hat(H)'$を#strong[摂動]と呼びます。
]

#readeq[
  - #strong[テイラー展開]：$E_n$を$lambda$の関数とみて、$lambda = 0$のまわりでテイラー展開したものです。$E_n^((1))$は$lambda = 0$での傾きです。
  - #strong[規格化の約束]：$|psi_n^((1)) chevron.r$に$|n chevron.r$の$c$~倍を足すことは、$|psi_n chevron.r$全体を$(1 + lambda c)$~倍することと$lambda$の1~次で同じで、長さと全体の位相を変えるだけです。そこで、補正は$|n chevron.r$に直交するように選びます（$chevron.l n|psi_n^((1)) chevron.r = 0$）。このとき$|psi_n chevron.r$の長さは、$lambda$の1~次まで1です。
]

#step(2, [次数ごとに分ける])[
  $(hat(H)_0 + lambda hat(H)') |psi_n chevron.r = E_n |psi_n chevron.r$に級数を代入し、$lambda$の同じ次数の項を両辺で比べます。$lambda^0$の項は$hat(H)_0 |n chevron.r = E_n^((0)) |n chevron.r$で、もとの問題です。$lambda^1$の項は
  $ hat(H)_0 |psi_n^((1)) chevron.r + hat(H)' |n chevron.r = E_n^((0)) |psi_n^((1)) chevron.r + E_n^((1)) |n chevron.r $
  で、移項すると$(hat(H)_0 - E_n^((0))) |psi_n^((1)) chevron.r = (E_n^((1)) - hat(H)') |n chevron.r$です。
]

#step(3, [エネルギーの補正])[
  この式に左から$chevron.l n|$をかけます。$hat(H)_0$はエルミートなので$chevron.l n|hat(H)_0 = E_n^((0)) chevron.l n|$で、左辺は0です。右辺は$E_n^((1)) - chevron.l n|hat(H)'|n chevron.r$なので
  $ E_n^((1)) = chevron.l n|hat(H)'|n chevron.r $
  です。
]

#step(4, [状態の補正])[
  今度は$chevron.l m|$（$m != n$）をかけると、$(E_m^((0)) - E_n^((0))) chevron.l m|psi_n^((1)) chevron.r = -chevron.l m|hat(H)'|n chevron.r$です。縮退がないので割れて、完全性で展開すると
  $ |psi_n^((1)) chevron.r = sum_(m != n) |m chevron.r chevron.l m|psi_n^((1)) chevron.r = sum_(m != n) (chevron.l m|hat(H)'|n chevron.r) / (E_n^((0)) - E_m^((0))) |m chevron.r $
  です（$m = n$の成分は、規格化の約束で0）。
]

#definition(title: [定義　1~次の摂動])[
  摂動論で$lambda$の1~次までをとる近似を、#strong[1次の摂動]（first-order perturbation）と呼びます。$lambda = 1$として
  $ E_n approx E_n^((0)) + chevron.l n|hat(H)'|n chevron.r, quad |psi_n chevron.r approx |n chevron.r + sum_(m != n) (chevron.l m|hat(H)'|n chevron.r) / (E_n^((0)) - E_m^((0))) |m chevron.r $
  です。
]

#readeq[
  - #strong[エネルギー]：1~次の補正は、摂動$hat(H)'$を、もとの状態$|n chevron.r$で平均した値です。状態の形が変わる効果は、2~次から入ります。
  - #strong[状態]：$|m chevron.r$が混ざる量は、つなぐ行列要素$chevron.l m|hat(H)'|n chevron.r$に比例し、エネルギーの差に反比例します。近い準位ほど強く混ざります。
  - #strong[使える条件]：混ざる量が小さいこと、つまり$abs(chevron.l m|hat(H)'|n chevron.r) << abs(E_n^((0)) - E_m^((0)))$が目安です。
]

#zu("1.1", fig11, [ばねの強さを$(1 + epsilon)$~倍にした調和振動子（ステップ5）の基底状態のエネルギー。厳密な値$(ℏ omega slash 2) sqrt(1 + epsilon)$と、1~次の摂動$(ℏ omega slash 2)(1 + epsilon slash 2)$。$epsilon = 0$で接していて、離れると差が開く。])

#part[例で確かめる]

#step(5, [ばねを少し強くした調和振動子])[
  調和振動子（質量$m$、角振動数$omega$）のばねの強さを$(1 + epsilon)$~倍にすると、加わるポテンシャルは$hat(H)' = epsilon m omega^2 hat(x)^2 slash 2$です。

  $hat(x)^2 = ell^2 (hat(a) + hat(a)^dagger)^2 slash 2$を$|n chevron.r$で平均すると、$hat(a)^2$と$(hat(a)^dagger)^2$の項は直交する状態に移るので0で、$hat(a) hat(a)^dagger + hat(a)^dagger hat(a)$の項から$chevron.l n|hat(x)^2|n chevron.r = ell^2 (2 n + 1) slash 2$です。よって
  $ E_n^((1)) = (epsilon m omega^2) / 2 dot (ℏ (2 n + 1)) / (2 m omega) = epsilon / 2 (n + 1 / 2) ℏ omega $
  です。厳密には角振動数が$omega sqrt(1 + epsilon)$になるので$E_n = (n + 1 slash 2) ℏ omega sqrt(1 + epsilon)$で、これを$epsilon$でテイラー展開した1~次の項と一致します（図1.1）。
]

#example("read-1",split:false,title: [底を傾けた無限井戸])[
  幅$L$の無限井戸の中の電子に、井戸の向きの一様な電場をかけ、ポテンシャルが$hat(H)' = F (x - L slash 2)$（$F > 0$）だけ加わったとします。

  基底状態のエネルギーの1~次の補正は、$|phi_1|^2$が井戸の中央について対称なので
  $ E_1^((1)) = F integral_0^L (x - L / 2) |phi_1|^2 dif x = 0 $
  です。状態の補正では、$phi_3$、$phi_5$などは$phi_1$と同じく中央について対称なので行列要素が0で、いちばん大きいのは$phi_2$の項です。

  $-F L slash 2$の項は$phi_1$と$phi_2$が直交するので消え、$chevron.l 2|hat(H)'|1 chevron.r = F integral_0^L phi_2 thin x thin phi_1 dif x$です。この積分$-16 L slash (9 pi^2)$（確認問題1.3）と、もとのエネルギーの差$E_1^((0)) - E_2^((0)) = -3 E_1^((0))$から
  $ c_2 = (chevron.l 2|hat(H)'|1 chevron.r) / (E_1^((0)) - E_2^((0))) = (-16 F L slash (9 pi^2)) / (-3 E_1^((0))) = (16 F L) / (27 pi^2 E_1^((0))) $
  です。$c_2 > 0$で、$phi_2$は左半分で正なので、電子はポテンシャルの低い左へ寄ります（図1.2）。
]

#zu("1.2", fig12, [底を傾けた無限井戸。基底状態$phi_1$に、1~次の補正$c_2 phi_2$（図は$c_2 = 0.25$）を足すと、ポテンシャルの低い左へ寄る。エネルギーの1~次の補正は0。])

#stuck[
  #qa(
    [エネルギーの1~次の補正が0なら、摂動の効果はないということですか。],
    [効果がないのではなく、1~次では見えないということです。#study-ref("read-1")[解説例「底を傾けた無限井戸」]では、状態は左へ寄り、ポテンシャルの低いところで見つかりやすくなるので、エネルギーは下がります。この効果は$lambda^2$に比例し、次の節の2~次の摂動で計算します。],
  )
]

#misread[
  「1~次の摂動では、エネルギーの補正を、摂動で形の変わった状態で平均して求める」は誤りです。平均に使うのは、摂動を加える前の状態$|n chevron.r$です。

  状態の変化は$lambda$の1~次なので、それを使った平均の変化は$lambda^2$の次数になり、1~次の補正には入りません。
]

#summary[1~次のエネルギーの補正は、摂動のもとの状態での平均$chevron.l n|hat(H)'|n chevron.r$です。\ 状態には$|m chevron.r$が、行列要素に比例しエネルギーの差に反比例して混ざります。]

#exercise("E1-0", [左右で符号の違う摂動],kind:[例題])[
無限井戸$0<x<L$の基底状態を考えます。左半分のポテンシャルを$v$だけ上げ、右半分を$v$だけ下げます。$0<v<<E_1$で、もとの固有関数は$phi_n=sqrt(2 slash L) sin(n pi x slash L)$、エネルギーは$n^2 E_1$です。

エネルギーの補正と、状態に混じる$phi_2$の係数をともに1~次まで求めてください。$phi_1$の係数は1とします。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  幅$L$の無限井戸に、小さな一定のポテンシャル$V_0$を一部の場所だけ加えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　左半分$0 < x < L slash 2$だけに$V_0$を加えたとき、どの$n$でも$E_n^((1)) = V_0 slash 2$になることを示しなさい。],
    [(2)　中央$L slash 4 < x < 3 L slash 4$だけに$V_0$を加えたときの、$E_1^((1))$と$E_2^((1))$を求めなさい。],
    [(3)　(2)で、$n = 1$のほうが補正が大きい理由を、$|phi_n|^2$の形から説明しなさい。],
  )
]

#exercise("s1.2", [1.2])[
  角振動数$omega$の調和振動子に、一様な力のポテンシャル$hat(H)' = F hat(x)$を加えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　どの$n$でも$E_n^((1)) = 0$であることを示しなさい。],
    [(2)　基底状態の1~次の補正$|psi_0^((1)) chevron.r$を求めなさい。],
    [(3)　(2)の状態で$chevron.l x chevron.r$を$F$の1~次まで求め、ばねの力と一様な力$-F$がつりあう位置$-F slash (m omega^2)$と一致することを確かめなさい。],
  )
]

#exercise("s1.3", [1.3])[
  2~つの準位だけの系で、$hat(H)_0$が対角に$E_1 < E_2$（摂動を加える前のエネルギー）を並べた行列、$hat(H)'$が1~行目$(0, v)$、2~行目$(v, 0)$の行列（$v$は実数）とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　1~次の摂動で、エネルギーの補正と、$|1 chevron.r$の状態の補正を求めなさい。],
    [(2)　$hat(H)$を厳密に対角化し、固有ベクトルを$v$の1~次まで展開すると、(1)と一致することを確かめなさい。],
    [(3)　別の系として幅$L$の無限井戸を考えます。$phi_n=sqrt(2 slash L) sin(n pi x slash L)$として、$integral_0^L phi_2 thin x thin phi_1 dif x = -16 L slash (9 pi^2)$を、積を和に直す公式と部分積分で確かめなさい。],
  )
]

#deepdive[
  級数がいつも収束するとは限りません。たとえば$x^4$の項を加えた振動子では、$lambda < 0$にすると遠くでポテンシャルが下がり続けて、束縛状態がなくなります。

  べき級数は、ある$lambda > 0$で収束すれば、絶対値がそれより小さい負の$lambda$でも収束して、ないはずの束縛状態のエネルギーを与えてしまいます。

  そのため、$lambda = 0$のまわりの級数は、どんな小さな$lambda$でも収束しません。それでも、はじめのいくつかの項は、$lambda$が小さいときによい近似になります。

  このような級数を漸近級数（asymptotic series）と呼びます。縮退した準位では、ステップ4の割り算ができないので、別の扱いが要ります（#box[第3節]）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([解ける問題に小さな項を加えた問題を、べき級数で近似する摂動論の考え方を説明できる], [ステップ1・2、定義（摂動論）、式を読む（最初）、深追い注意、確認問題1.3(2)]),
  ([1~次の摂動で、エネルギーの補正と状態の補正を導ける], [ステップ3・4、定義（1~次の摂動）、式を読む（2~つめ）、よくある誤解、確認問題1.3]),
  ([無限井戸や調和振動子に小さな項を加えた例で、1~次の摂動を計算し、厳密な値と比べられる], [ステップ5、図1.1、#study-ref("read-1")[解説例「底を傾けた無限井戸」]、図1.2、手が止まりやすいところ、確認問題1.1・1.2]),
)

#nextsec([第2節　2次の摂動])[
  エネルギーの補正を$lambda^2$まで求めます。1~次では0だった#study-ref("read-1")[解説例「底を傾けた無限井戸」]や一様な力の振動子で、エネルギーが下がる量を計算し、$x^4$の項を加えた非調和振動子に当てはめます。
]
]
