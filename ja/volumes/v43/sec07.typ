#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：水素原子に、ガウス型の試しの関数 e^{−βr²/a_0²} を使ったときのエネルギーの平均 E(β)/E_R = 3β − 4√(2β/π)。
// β = 8/(9π) ≈ 0.283 で最小値 −8/(3π) ≈ −0.849。本当の基底状態のエネルギー −1（破線）より上にある。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 4.2
  let sy = 2.8
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (1.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.15 * sy), (0, 0.45 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.3 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$beta$])
  content((0, 0.48 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$E slash E_"R"$])
  for v in (0.5, 1.0) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[#str(v)])
  }
  for (v, t) in ((-1, [$-1$]), (-0.5, [$-0.5$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  line((0, -1 * sy), (1.25 * sx, -1 * sy), stroke: (paint: c.green, thickness: 1pt, dash: "dashed"))
  content((1.25 * sx + 0.08, -1 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[本当の$E_0$])
  curve(b => (b * sx, (3 * b - 4 * calc.sqrt(2 * b / calc.pi)) * sy), 0, 1.2, n: 120, stroke: 1.3pt + c.blue)
  let bm = 8 / (9 * calc.pi)
  circle((bm * sx, -8 / (3 * calc.pi) * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((bm * sx + 0.1, -8 / (3 * calc.pi) * sy - 0.08), anchor: "north-west", lab(size: 8pt, fill: c.orange)[最小$-0.849$])
})

// 図7.2：水素原子の基底状態の動径の確率密度 P(r) = 4πr²|ψ|²（r は a_0 を単位）。本当の 4r²e^{−2r}（青）と、
// 図7.1の最小を与えるガウス型（β = 8/(9π)、オレンジの破線）。ガウス型は原子核の近くと遠くの裾を正しく表せない。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.15
  let sy = 3.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (5.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 0.78 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.3 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r slash a_0$])
  content((0, 0.8 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$P(r)$])
  for v in (1, 2, 3, 4, 5) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  let bm = 8 / (9 * calc.pi)
  curve(r => (r * sx, 4 * r * r * calc.exp(-2 * r) * sy), 0, 5, n: 120, stroke: 1.3pt + c.blue)
  curve(r => (r * sx, 4 * calc.pi * r * r * calc.pow(2 * bm / calc.pi, 1.5) * calc.exp(-2 * bm * r * r) * sy), 0, 5, n: 120, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((2.6 * sx, 0.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[本当の基底状態])
  content((2.6 * sx, 0.38 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[ガウス型（最良）])
})

#opener(no: 7, title: [変分法], subtitle: [試しの関数でエネルギーの平均を計算し、いちばん低くなるように選ぶ])

#goals(time: [70〜90分],
  [どんな試しの関数でも、エネルギーの平均が基底状態のエネルギー以上になることを示せる],
  [パラメータを含む試しの関数で平均を最小にして、基底状態を近似できる（#strong[量子力学の変分法]）],
  [規格化の条件をラグランジュの未定乗数で入れると、平均の停留が固有値の式になることを説明できる],
)

#prereq[#box[第40巻]#box[第5節]（スペクトル分解）、#box[第12巻]#box[第2・8節]（変分、ラグランジュの未定乗数法）、#box[第41巻]#box[第6・7節]（水素原子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

摂動論は、解ける問題のすぐ近くの問題にしか使えません。ヘリウム原子の2~つの電子の反発のように、ずれが小さくない問題では、級数の最初の項がよい近似になるとは限りません。

この節の変分法は、波動関数の形についての見当（どこに広がり、どこで0になるか）を試しの関数に込めて、基底状態のエネルギーを近似します。

得られる値はいつも本当の値以上なので、近似のよしあしを比べられるのも長所です。

#recall(src: [#box[第40巻]#box[第5節]、#box[第12巻]#box[第2・8節]、#box[第41巻]#box[第6・7節]])[
  - スペクトル分解（#box[第40巻]#box[第5節]）：エネルギーの固有状態$|n chevron.r$で$hat(H) = sum_n E_n |n chevron.r chevron.l n|$と書け、どの状態も$sum_n c_n |n chevron.r$（$c_n = chevron.l n|psi chevron.r$）と展開できます。
  - 変分（#box[第12巻]#box[第2節]）：関数$y$を決めると値が決まる量（汎関数）が、$y$を少しずらしても1~次では変わらないとき、停留するといいます。
  - ラグランジュの未定乗数法（#box[第12巻]#box[第8節]）：$K = thick "一定"$の条件のもとで$J$を停留させるには、$J - lambda K$を条件なしで停留させます。
  - 水素原子（#box[第41巻]#box[第6・7節]）：$E_"R" = ℏ^2 slash (2 m_e a_0^2) = e^2 slash (8 pi epsilon_0 a_0)$として、基底状態は$psi prop ee^(-r slash a_0)$、エネルギーは$E_0 = -E_"R"$です。
]

#part[変分原理]

#step(1, [エネルギーの平均])[
  規格化していない状態$|psi chevron.r$でのエネルギーの平均を
  $ E[psi] = (chevron.l psi|hat(H)|psi chevron.r) / (chevron.l psi|psi chevron.r) $
  と書きます。$|psi chevron.r$で決まる汎関数で、定数倍しても変わりません。
]

#theorem(title: [変分原理])[
  基底状態のエネルギーを$E_0$とすると、どんな状態$|psi chevron.r$でも
  $ E[psi] >= E_0 $
  で、等号が成り立つのは$|psi chevron.r$が基底状態のときだけです。
]

#step(2, [証明])[
  $|psi chevron.r = sum_n c_n |n chevron.r$と展開すると、$chevron.l psi|hat(H)|psi chevron.r = sum_n E_n |c_n|^2$、$chevron.l psi|psi chevron.r = sum_n |c_n|^2$です。どの$n$でも$E_n >= E_0$なので
  $ sum_n E_n |c_n|^2 >= E_0 sum_n |c_n|^2 $
  で、両辺を$sum_n |c_n|^2$で割れば$E[psi] >= E_0$です。等号は、$E_n > E_0$の$c_n$がすべて0のとき、つまり$E_0$の固有状態（基底状態）のときだけです。
]

#definition(title: [定義　量子力学の変分法])[
  パラメータ$a, b, dots$を含む試しの関数$psi(x; a, b, dots)$を選んでエネルギーの平均$E(a, b, dots)$を計算し、それがいちばん小さくなるようにパラメータを決めて、基底状態のエネルギーと波動関数を近似する方法を、#strong[量子力学の変分法]（variational method）と呼びます。
]

#readeq[
  - #strong[上からの近似]：変分原理から、得られる最小値はいつも$E_0$以上です。2~つの試しの関数を比べるときは、低い値を与えるほうがよい近似です。
  - #strong[エネルギーはよく、波動関数はそれほどでない]：$|psi chevron.r = |0 chevron.r + epsilon |chi chevron.r$（$|0 chevron.r$は基底状態、$|chi chevron.r$はそれに直交）と書くと、$E[psi] - E_0$は$epsilon^2$に比例し（確認問題7.3）、$epsilon$を半分にすると4~分の1になります。係数$chevron.l chi|hat(H)|chi chevron.r - E_0$は、ずれの部分が高いエネルギーの状態を含むほど大きくなります。
]

#part[例で確かめる]

#step(3, [パラメータのない試しの関数])[
  幅$L$の無限井戸の基底状態を、両端で0になるいちばん簡単な多項式$psi = x (L - x)$で近似します。部分積分で$chevron.l psi|hat(H)|psi chevron.r = (ℏ^2 slash (2 m)) integral_0^L psi'^2 dif x$なので
  $ E[psi] = ℏ^2 / (2 m) (integral_0^L (L - 2 x)^2 dif x) / (integral_0^L x^2 (L - x)^2 dif x) = ℏ^2 / (2 m) (L^3 slash 3) / (L^5 slash 30) = (5 ℏ^2) / (m L^2) $
  です。本当の値は$E_1 = pi^2 ℏ^2 slash (2 m L^2) approx 4.93 ℏ^2 slash (m L^2)$（#box[第38巻]#box[第7節]。$n$番目の準位は$E_n = n^2 E_1$）で、約1.3%高いだけです。
]

#example("read-6",split:false,title: [水素原子をガウス型で近似する])[
  本当の形（$ee^(-r slash a_0)$）を知らないふりをして、試しの関数を$psi = ee^(-b r^2)$とします。$beta = b a_0^2$と書くと、運動エネルギーの平均は$3 ℏ^2 b slash (2 m_e) = 3 beta E_"R"$（$x$、$y$、$z$のガウス関数の積で、1~つの向きの分は#box[第39巻]#box[第5節]の$chevron.l p^2 chevron.r = ℏ^2 slash (4 sigma^2)$で$1 slash (4 sigma^2) = b$としたもの）、$chevron.l 1 slash r chevron.r = 2 sqrt(2 b slash pi)$からポテンシャルエネルギーの平均は$-4 E_"R" sqrt(2 beta slash pi)$で（確認問題7.2）
  $ E(beta) = E_"R" (3 beta - 4 sqrt((2 beta) / pi)) $
  です。$dif E slash upright(d) beta = 0$から$sqrt(beta) = (2 slash 3) sqrt(2 slash pi)$、つまり$beta = 8 slash (9 pi) approx 0.283$で、最小値は
  $ E_"min" = -8 / (3 pi) E_"R" approx -0.849 E_"R" $
  です（図7.1）。本当の$-E_"R"$より15%高い値です。ガウス型は、原子核のそばのとがった形と、遠くの裾を表せないからです（図7.2）。
]

#zu("7.1", fig71, [水素原子に、ガウス型の試しの関数を使ったときのエネルギーの平均（$beta = b a_0^2$）。最小値$-8 E_"R" slash (3 pi)$は、本当の基底状態のエネルギーより上にある。])

#zu("7.2", fig72, [水素原子の基底状態の動径の確率密度。本当の形と、図7.1の最小を与えるガウス型。エネルギーの誤りは15%でも、形の違いははっきりしている。])

#part[停留の条件と、組み合わせの試しの関数]

#step(4, [規格化の条件を未定乗数で入れる])[
  規格化$chevron.l psi|psi chevron.r = 1$の条件のもとで$chevron.l psi|hat(H)|psi chevron.r$を停留させます。ラグランジュの未定乗数法で、$chevron.l psi|hat(H)|psi chevron.r - E chevron.l psi|psi chevron.r$を停留させます。

  $hat(H)$はエルミート、$E$は実数なので、$|psi chevron.r$を$|psi chevron.r + |delta psi chevron.r$にずらしたときの1~次の変化は、$chevron.l delta psi|(hat(H) - E)|psi chevron.r$とその複素共役の和、つまり実部の2~倍です。

  $|delta psi chevron.r$を$ii |delta psi chevron.r$にかえると虚部の2~倍になるので、停留の条件は
  $ chevron.l delta psi|(hat(H) - E)|psi chevron.r = 0 $
  です。どんな$|delta psi chevron.r$でも0なので、$hat(H) |psi chevron.r = E |psi chevron.r$です。エネルギーの平均が停留する状態は、固有状態です。未定乗数$E$が、固有値になっています。
]

#step(5, [組み合わせの試しの関数])[
  正規直交な関数$phi_1, dots, phi_N$の組み合わせ$psi = sum_i c_i phi_i$を試しの関数にすると、ステップ4と同じ計算で、$c_i$についての条件は
  $ sum_j H_(i j) c_j = E c_i, quad H_(i j) = chevron.l phi_i|hat(H)|phi_j chevron.r $
  です。$N$行$N$列の行列$H_(i j)$を対角化すれば、いちばん小さい固有値が$E_0$の上からの近似になります。

  #box[第2節]の図2.2の「数値の値」は、振動子の120~個の固有関数の組み合わせで、この方法で求めたものです。

  $N$を増やすと試せる関数が広がるだけなので、いちばん小さい固有値が上がることはなく、完全な組なら本当の値に近づきます。
]

#stuck[
  #qa(
    [変分法で、基底状態でない準位も求められますか。],
    [試しの関数を、基底状態にかならず直交するように選べば求められます。左右対称なポテンシャルでは、奇関数の試しの関数は偶関数の基底状態と直交するので、奇関数の状態のうちいちばん低い準位の上からの近似が得られます（確認問題7.1）。ステップ5の行列の2~番目以降の固有値も、それぞれの準位の上からの近似です。下から$k$~個の固有ベクトルの組み合わせのうち、本当の下から$k - 1$~個の固有状態に直交するものは、エネルギーの平均が本当の$k$番目以上、行列の$k$番目以下だからです。],
  )
]

#misread[
  「変分法で得た波動関数は、エネルギーが本当の値に近ければ、どの量を計算しても本当の値に近い」は誤りです。

  エネルギーは波動関数の誤りの2乗でしかずれませんが、ほかの量は1乗でずれます。#study-ref("read-6")[解説例「水素原子をガウス型で近似する」]では、原子核の位置の確率密度$|psi(0)|^2$が、本当の値の4~分の1ほどしかありません。
]

#summary[どんな試しの関数でも、エネルギーの平均は$E_0$以上です（変分原理）。\ パラメータで平均を最小にすると、$E_0$を上から近似できます。]

#exercise("E7-0", [試しの状態から確率を絞る],kind:[例題])[
基底状態は1つで、エネルギーは$-6$~eVです。第一励起状態は$-2$~eVで、それより高い準位もあります。

規格化した試しの状態のエネルギーの平均は$-5.8$~eVでした。基底状態を測定で得る確率の下限を求め、等号が成り立つ条件を説明してください。
]

#part[確認問題]

#exercise("s7.1", [7.1])[
  幅$L$の無限井戸で調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ3の積分$integral_0^L x^2 (L - x)^2 dif x = L^5 slash 30$を確かめなさい。],
    [(2)　中央について奇関数の試しの関数$psi = x (L - x)(L slash 2 - x)$で$E[psi] = 21 ℏ^2 slash (m L^2)$になることを示し、2~番目の準位の本当の値と比べなさい。],
    [(3)　(2)の値が2~番目の準位の上からの近似になる理由を説明しなさい。],
  )
]

#exercise("s7.2", [7.2])[
  水素原子の基底状態を2つの試しの関数で近似します。$a,b>0$とします（$k = e^2 slash (4 pi epsilon_0)$）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$psi = ee^(-b r^2)$で、$chevron.l 1 slash r chevron.r = 2 sqrt(2 b slash pi)$を示しなさい（$integral_0^infinity r^n ee^(-2 b r^2) dif r$は$n = 1$で$1 slash (4 b)$、$n = 2$で$sqrt(pi slash (2 b)) slash (8 b)$）。],
    [(2)　試しの関数を$psi = ee^(-r slash a)$とすると$E(a) = ℏ^2 slash (2 m_e a^2) - k slash a$です。最小値と、そのときの$a$を求めなさい。],
    [(3)　(2)の結果が、本当の基底状態と完全に一致する理由を答えなさい。],
  )
]

#exercise("s7.3", [7.3])[
  変分原理の性質を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　調和振動子で$psi = 1 slash (x^2 + a^2)$を試しの関数にすると、エネルギーの平均は次の式になります。最小値を求め、$ℏ omega slash 2$と比べなさい。
      $ E(a) = ℏ^2 / (4 m a^2) + (m omega^2 a^2) / 2 $],
    [(2)　$|0 chevron.r$を規格化した基底状態、$|chi chevron.r$をそれに直交する規格化された状態、$epsilon$を実数として、$|psi chevron.r = |0 chevron.r + epsilon |chi chevron.r$で次の式を示し、右辺が0以上であることを説明しなさい。
      $ E[psi] - E_0 = (epsilon^2 (chevron.l chi|hat(H)|chi chevron.r - E_0)) / (1 + epsilon^2) $],
    [(3)　エネルギー$E_1<E_2$の2準位だけをもつ系に、非対角成分だけが$v$の実対称な摂動を加えます。2~つの状態の組み合わせを試しの関数にすると、ステップ5の方法が厳密な答えを与える理由を説明しなさい。],
  )
]

#deepdive[
  変分法は、多くの電子をもつ原子や分子の計算の土台です。1~つずつの電子の波動関数の組み合わせで全体の試しの関数を作り、エネルギーの平均が停留する条件から、1~つの電子が感じる平均の場の方程式を導くハートリー-フォック法などが、その代表です（分子への使い方は#box[第55巻]#box[第4節]「分子の結合」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([どんな試しの関数でも、エネルギーの平均が基底状態のエネルギー以上になることを示せる], [ステップ1・2、定理、式を読む、確認問題7.3]),
  ([パラメータを含む試しの関数で平均を最小にして、基底状態を近似できる], [定義、ステップ3、#study-ref("read-6")[解説例「水素原子をガウス型で近似する」]、図7.1・7.2、よくある誤解、確認問題7.1・7.2]),
  ([規格化の条件をラグランジュの未定乗数で入れると、平均の停留が固有値の式になることを説明できる], [ステップ4・5、手が止まりやすいところ、確認問題7.3]),
)

#nextsec([第8節　ヘリウム原子])[
  2~つの電子が反発しあうヘリウム原子の基底状態のエネルギーを、変分法で求めます。それぞれの電子が感じる原子核の電荷を、もう1~つの電子がさえぎって小さく見せる効果を、試しの関数のパラメータとして取り入れます。
]
]
