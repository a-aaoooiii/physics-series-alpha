#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  値の計算には関数電卓を使ってかまいません。$ℏ = 1.055 times 10^(-34)$~J·sとします。
]

#exercise("out1", [1], kind: [到達テスト])[
  幅$L$の無限井戸（$0 < x < L$）にある質量$m$の粒子の状態が$psi(x) = A sin (pi x slash L) (1 + cos (pi x slash L))$（$A > 0$）だとします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$psi$をエネルギー固有関数$phi_n = sqrt(2 slash L) sin (n pi x slash L)$で展開し、規格化して係数を求めなさい。],
    [(2)　エネルギーを測ったとき、出る値とその確率、および$chevron.l E chevron.r$を$E_1$で表しなさい。],
    [(3)　井戸の中のハミルトニアン$-(ℏ^2 slash (2 m)) upright(d)^2 slash upright(d) x^2$が、両端で0になる関数について#box[エルミート]だと示し、$chevron.l E chevron.r$がいつも実数になる理由を説明しなさい。],
    [(4)　はじめの状態と、エネルギーを測って$E_2$が出た直後の状態とで、粒子が$0 < x < L slash 2$に見つかる確率をそれぞれ求めなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  2~つの観測量$hat(A)$、$hat(B)$を考えます。正規直交基底での行列は、$A$が1~行目$(1, 0)$・2~行目$(0, -1)$、$B$が1~行目$(0, 1)$・2~行目$(1, 0)$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　交換子$[A, B]$を求め、$A$と$B$に共通の固有ベクトルの組がないことを確かめなさい。],
    [(2)　状態$(1, 0)$で$B$を測り、続けて$A$を測ります。$A$で$+1$が出る確率を求め、$B$を測らずに$A$を測った場合とくらべなさい。],
    [(3)　任意の2つの観測量について、一般の不確定性関係を導きなさい。また、状態$(1, ii) slash sqrt(2)$で、$sigma_A$、$sigma_B$、$chevron.l [A, B] chevron.r$を求め、等号が成り立つことを確かめなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  2~つの井戸の状態$|"L" chevron.r$、$|"R" chevron.r$（正規直交）で考えます。粒子が右の井戸にいれば$+1$、左の井戸にいれば$-1$が出る観測量を$hat(D) = |"R" chevron.r chevron.l "R"| - |"L" chevron.r chevron.l "L"|$とし、ハミルトニアンを次のようにします（$Delta > 0$）。
  $ hat(H) = E_0 (|"L" chevron.r chevron.l "L"| + |"R" chevron.r chevron.l "R"|) - Delta (|"L" chevron.r chevron.l "R"| + |"R" chevron.r chevron.l "L"|) $
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　基底$|"L" chevron.r$、$|"R" chevron.r$での$hat(D)$と$hat(H)$の行列を書きなさい。また、$(|"L" chevron.r chevron.l "R"|)^dagger = |"R" chevron.r chevron.l "L"|$を、#box[エルミート共役]の定義から示しなさい。],
    [(2)　エネルギーの固有ケット$lr(|plus.minus chevron.r) = (|"L" chevron.r plus.minus |"R" chevron.r) slash sqrt(2)$を基底にして、$hat(D)$と$hat(H)$の行列を求めなさい。],
    [(3)　状態$|psi chevron.r = (sqrt(3) |"L" chevron.r + |"R" chevron.r) slash 2$で、$chevron.l D chevron.r$と$chevron.l E chevron.r$を2~つの基底のそれぞれで計算し、一致することを確かめなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  同じ形の3~つの井戸が輪に並び、となりどうしをトンネル効果で行き来できる粒子を、それぞれの井戸にいる状態$|1 chevron.r$、$|2 chevron.r$、$|3 chevron.r$（正規直交）だけで考えます。

  ハミルトニアンの行列は、対角が0、対角でない成分がすべて$-Delta$（$Delta > 0$）です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　この行列がエルミートだと確かめ、$|s chevron.r = (|1 chevron.r + |2 chevron.r + |3 chevron.r) slash sqrt(3)$が固有値$-2 Delta$の固有ケットだと示しなさい。],
    [(2)　$hat(H) = Delta hat(1) - 3 Delta |s chevron.r chevron.l s|$と書けることを示し、スペクトル分解と、固有値$Delta$が縮退していることを説明しなさい。],
    [(3)　粒子がはじめ井戸1にいるとき、エネルギーを測って出る値と確率、$Delta$が出た直後の状態を求めなさい。],
    [(4)　測らずにおくと、時刻$t$に粒子が井戸1に見つかる確率が$(5 + 4 cos (3 Delta t slash ℏ)) slash 9$になることを、時間発展演算子で示しなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  規格化された波動関数$psi(x) = sqrt(kappa) ee^(-kappa |x|)$（$kappa > 0$）の状態を考えます。デルタ関数の形をした井戸に束縛された粒子の状態です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　運動量表示$chevron.l p|psi chevron.r$を求め、$|chevron.l p|psi chevron.r|^2 = 2 kappa^3 ℏ^3 slash (pi (ℏ^2 kappa^2 + p^2)^2)$を示しなさい。],
    [(2)　$integral |chevron.l p|psi chevron.r|^2 dif p = 1$を確かめなさい。],
    [(3)　$chevron.l p^2 chevron.r$を、運動量表示と位置表示の両方で求め、一致することを確かめなさい。],
    [(4)　運動量の固有状態を$chevron.l p|p' chevron.r = delta(p - p')$とそろえる理由を、$chevron.l x|p chevron.r$の形から説明しなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  一定の力$F != 0$を受ける質量$m$の粒子（$hat(H) = hat(p)^2 slash (2 m) - F hat(x)$）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　正準交換関係から、$[hat(x), hat(p)^3] = 3 ii ℏ hat(p)^2$と$[hat(p), hat(H)] = ii ℏ F$を示しなさい。],
    [(2)　ハイゼンベルクの運動方程式を書いて解き、$hat(x)_"H" (t)$と$hat(p)_"H" (t)$を求めなさい。],
    [(3)　はじめの状態が、中心が原点で幅$sigma$のガウス型の波束$psi = f(x) ee^(ii p_0 x slash ℏ)$（$f$は実数の偶関数、$sigma_p = ℏ slash (2 sigma)$）のとき、$chevron.l x chevron.r_t$と位置の標準偏差$sigma_t$を求め、力がないときとくらべなさい。],
    [(4)　$hat(H)$は保存され、$hat(p)$は保存されないことを交換子で示しなさい。$F = 0$なら、$hat(p)$と$hat(H)$の同時固有状態は何ですか。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  調和振動子（$hat(H) = ℏ omega (hat(N) + 1 slash 2)$、$ell = sqrt(ℏ slash (m omega))$）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l 2|hat(x)^2|0 chevron.r = ell^2 slash sqrt(2)$を、生成消滅演算子で示しなさい。],
    [(2)　一様な力$F$を加えたハミルトニアン$hat(H)' = hat(H) - F hat(x)$を考えます。実数の定数$c$を選んで$hat(b) = hat(a) - c$とおくと、$hat(H)'$は$ℏ omega (hat(b)^dagger hat(b) + 1 slash 2) - ℏ omega c^2$と書けます。その$c$を求め、エネルギーが$(n + 1 slash 2) ℏ omega - F^2 slash (2 m omega^2)$になることを示しなさい。],
    [(3)　$hat(H)'$のいちばん低い状態は、もとの振動子のどんな状態ですか。その状態での$chevron.l x chevron.r$を求め、古典的なつり合いの位置とくらべなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  調和振動子のコヒーレント状態$|alpha chevron.r$（$alpha = 2 ii$）を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$chevron.l N chevron.r$、$sigma_n$、エネルギーの期待値を求めなさい。],
    [(2)　$chevron.l x chevron.r_t$と$chevron.l p chevron.r_t$を求め、$t = 0$の波束の中心がどこにあり、どちら向きに動くかを答えなさい。],
    [(3)　$sigma_x$、$sigma_p$を求め、時間によらないことと、不確定性関係の等号を確かめなさい。],
    [(4)　質量1.0~kgのおもりが$omega = 1.0$~rad/s、振幅1.0~cmで振動している状態を#box[コヒーレント状態]とみなすと、$|alpha|$と$sigma_x$はどれほどですか。量子力学の広がりが見えない理由を説明しなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([観測量], [物理量を表すエルミート演算子。固有関数の組は完全とする], [第1節]),
  ([測定の公理], [固有関数での係数を$c_n$として、測ると固有値のどれかが確率$|c_n|^2$（縮退は和）で出て、直後の状態はその項を取り出して規格化したもの], [第2節]),
  ([交換子$[hat(A), hat(B)]$], [$hat(A) hat(B) - hat(B) hat(A)$。固有関数の完全な組が共通なら0], [第2節]),
  ([ケット$|psi chevron.r$], [状態を、成分の選び方によらないベクトルとして書いたもの], [第3節]),
  ([ブラ$chevron.l phi|$、ディラック記法], [$|phi chevron.r$との内積をとる操作。内積を$chevron.l phi|psi chevron.r$と書く], [第3節]),
  ([演算子の行列表示], [$A_(m n) = chevron.l m|hat(A)|n chevron.r$。観測量はエルミート行列になる], [第4節]),
  ([演算子の\ エルミート共役$hat(A)^dagger$], [どんな$phi$、$psi$でも$chevron.l phi, hat(A) psi chevron.r = chevron.l hat(A)^dagger phi, psi chevron.r$となる演算子。行列（第8巻第9節）の場合を広げたもの], [第4節]),
  ([射影演算子], [$hat(P)_n = |n chevron.r chevron.l n|$。$hat(P)_n^2 = hat(P)_n$、$sum_n hat(P)_n = hat(1)$], [第5節]),
  ([スペクトル分解], [$hat(A) = sum_n a_n |n chevron.r chevron.l n|$。関数は$f(hat(A)) = sum_n f(a_n) |n chevron.r chevron.l n|$], [第5節]),
  ([連続固有値の規格化], [$chevron.l p|p' chevron.r = delta(p - p')$とそろえ、完全性は$integral |p chevron.r chevron.l p| dif p = hat(1)$], [第6節]),
  ([位置表示], [位置の固有ケットの成分で表すこと。$psi(x) = chevron.l x|psi chevron.r$、$chevron.l x|p chevron.r = ee^(ii p x slash ℏ) slash sqrt(2 pi ℏ)$], [第6節]),
  ([正準交換関係], [$[hat(x)_i, hat(p)_j] = ii ℏ delta_(i j)$、$[hat(x)_i, hat(x)_j] = [hat(p)_i, hat(p)_j] = 0$], [第7節]),
  ([同時固有状態], [2~つの観測量の両方の固有状態。交換する観測量は、その完全な組をもつ], [第7節]),
  ([一般の不確定性関係], [$sigma_A sigma_B >= |chevron.l [hat(A), hat(B)] chevron.r| slash 2$], [第7節]),
  ([時間発展演算子$hat(U)(t)$], [$|psi(t) chevron.r = hat(U) |psi(0) chevron.r$。ユニタリで、$hat(H)$が時刻によらなければ$hat(U) = ee^(-ii hat(H) t slash ℏ)$], [第8節]),
  ([シュレディンガー\ 描像、ハイゼンベルク\ 描像], [状態が動く見方と、演算子$hat(A)_"H" = hat(U)^dagger hat(A) hat(U)$が動く見方。$hat(H)$が時刻によらず、$hat(A)$が時刻をじかに含まなければ$upright(d) hat(A)_"H" slash upright(d) t = [hat(A)_"H", hat(H)] slash (ii ℏ)$], [第8節]),
  ([生成消滅演算子$hat(a)^dagger$、$hat(a)$], [$hat(a) = (hat(x) slash ell + ii ell hat(p) slash ℏ) slash sqrt(2)$（$ell = sqrt(ℏ slash (m omega))$）。$[hat(a), hat(a)^dagger] = 1$、$hat(a) |n chevron.r = sqrt(n) |n - 1 chevron.r$], [第9節]),
  ([数演算子$hat(N)$], [$hat(a)^dagger hat(a)$。固有値は$0, 1, 2, dots$で、$hat(H) = ℏ omega (hat(N) + 1 slash 2)$], [第9節]),
  ([コヒーレント状態$|alpha chevron.r$], [$hat(a) |alpha chevron.r = alpha |alpha chevron.r$。$n$はポアソン分布で、ガウス型のまま古典と同じに往復する], [第10節]),
)
