#import "/template/companion.typ": *
// 本編との違い：到達テスト8 と確認問題10.1〜10.3 は、1つのコヒーレント状態の期待値・広がり・n の分布。第2節の図2.2 は、リングの上でパリティを測る例。ここは、反対側にある2つのコヒーレント状態の重ね合わせ1つで、規格化・パリティ・2ω の振動・4分の1周期後の縞・測ったあとの状態・行列・でたらめな集まりとの違いまでを、全節の道具で通す。
#problem([1], level: "sogo", title: [右にも左にもいる振動], fuda: "40", secs: "40-1, 40-2, 40-3, 40-4, 40-5, 40-6, 40-7, 40-8, 40-9, 40-10", time: [120分], types: ([作図], [説明]))[
  質量 $m$、角振動数 $omega$ の調和振動子を考えます。$ell = sqrt(ℏ \/ (m omega))$、周期を $T = 2 pi \/ omega$ とします。$alpha$ を正の実数として、コヒーレント状態 $lr(|plus.minus alpha chevron.r)$（$hat(a) lr(|plus.minus alpha chevron.r) = plus.minus alpha lr(|plus.minus alpha chevron.r)$）を重ね合わせた状態
  $ |C chevron.r = cal(N) (|alpha chevron.r + lr(|-alpha chevron.r)), quad lr(|plus.minus alpha chevron.r) = ee^(-alpha^2 \/ 2) sum_(n = 0)^infinity (plus.minus alpha)^n / sqrt(n!) |n chevron.r $
  を、時刻0に用意します（$cal(N)$ は正の実数）。$lr(|plus.minus alpha chevron.r)$ の波動関数は $(sqrt(pi) ell)^(-1 \/ 2) ee^(-(x minus.plus A)^2 \/ (2 ell^2))$、$A = sqrt(2) alpha ell$ で、粒子は「右にも左にもいる」状態です。図と数値では、$alpha = 2$（$A approx 2.8 ell$）とします。$ee^(-8) approx 3.4 times 10^(-4)$ です。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$chevron.l -alpha|alpha chevron.r = ee^(-2 alpha^2)$ と、$cal(N)^2 = 1 \/ (2 (1 + ee^(-2 alpha^2)))$ を示しなさい。],
    [(2)　$hat(P)$ は左右を入れかえる演算子で、$hat(P) psi(x) = psi(-x)$ です。$hat(P)$ がエルミートであることと、$hat(P) |alpha chevron.r = lr(|-alpha chevron.r)$ を示し、$|C chevron.r$ でパリティを測ると必ず $+1$ が出ることを説明しなさい。また、$ℏ omega$ がいくつあるか（$n$）を測ると偶数だけが出ることを示し、$alpha = 2$ で $n = 0$、2、4、6 の確率を求めなさい（$ee^(-4) approx 0.0183$）。],
    [(3)　時間がたっても、パリティが必ず $+1$ のままであることを、交換子で示しなさい。また、$chevron.l x chevron.r_t$ はいつも0なのに、$chevron.l x^2 chevron.r_t = (ell^2 \/ 2)(1 + 2 alpha^2 tanh alpha^2 + 2 alpha^2 cos 2 omega t)$ と変わることを示しなさい。],
    [(4)　時刻 $T \/ 4$ の位置の確率密度が、次の式になることを示しなさい。
      $ ee^(-x^2 \/ ell^2) / (sqrt(pi) ell) dot (1 + cos(2 A x \/ ell^2)) / (1 + ee^(-2 alpha^2)) $
      縞の間隔を求め、時刻 $0$、$T \/ 8$（だいたいの形でよい）、$T \/ 4$ の確率密度のグラフを描きなさい。],
    [(5)　時刻0に、「右（$x > 0$）か左（$x < 0$）か」だけを一瞬で測ったら、右でした。右が出る確率と、直後の状態を、射影演算子で書きなさい。$lr(|-alpha chevron.r)$ の粒子が $x > 0$ に見つかる確率は、$alpha = 2$ で $3 times 10^(-5)$ です。これを使って、直後の状態を $|alpha chevron.r$ とみてよいことを述べなさい。このあと、$T \/ 4$ 後の位置の分布と、パリティを測った結果は、測らなかった場合とどう違いますか。],
    [(6)　$|C' chevron.r = cal(N)' (|alpha chevron.r - lr(|-alpha chevron.r))$（$cal(N)'$ は正の実数で、$|C' chevron.r$ は規格化してある）とします。$|C chevron.r$ と $|C' chevron.r$ の2つを基底にして、$hat(x)$ と $hat(P)$ の行列を書きなさい。$ee^(-2 alpha^2)$ は1にくらべて無視します。2つの行列が交換しないことから、(5) の結果を説明しなさい。],
    [(7)　粒子を1個用意するたびに、でたらめに半々の割合で $|alpha chevron.r$ か $lr(|-alpha chevron.r)$ にした集まりがあります。これを、どの粒子も $|C chevron.r$ にした集まりと比べます。時刻0の位置、時刻 $T \/ 4$ の位置、$n$ の3つの測定のうち、2つの集まりを見分けられるのはどれですか。それぞれ、分布がどう違うかも答えなさい。],
    [(8)　質量 1.0 g のおもりが、振動数 1.0 Hz、振幅 $A = 1.0$~cm で「右にも左にもいる」状態にあるとします。(4) の縞の間隔を求めなさい（$ℏ = 1.055 times 10^(-34)$~J·s）。日常のおもりで「右にも左にもいる」ことを確かめられない理由を、縞の間隔と、(5) の結果の両方から説明しなさい。],
  )
]
