#import "/template/physics.typ": *

#ans-chapter([第3節　ディラック記法])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [ブラを作るときに数を共役にし、ブラとケットの内積で規格化・直交・確率を計算できること。], back: [#study-ref("qin1")[入口テスト1]の共役、第3節ステップ2・4])[
  #strong[(1)]　数を共役にして
  $ chevron.l psi| = 1 / sqrt(3) (chevron.l 1| + (1 - ii) chevron.l 2|), quad chevron.l chi_+| = 1 / sqrt(2) (chevron.l 1| + chevron.l 2|) $
  です。$chevron.l 1|1 chevron.r = chevron.l 2|2 chevron.r = 1$、$chevron.l 1|2 chevron.r = 0$なので
  $ chevron.l psi|psi chevron.r = 1 / 3 (1 + (1 - ii)(1 + ii)) = 1 / 3 (1 + 2) = 1, quad chevron.l chi_+|chi_- chevron.r = 1 / 2 (1 - 1) = 0 $
  です。

  #strong[(2)]
  $ chevron.l chi_+|psi chevron.r = 1 / sqrt(6) (1 + (1 + ii)) = (2 + ii) / sqrt(6), quad chevron.l psi|chi_+ chevron.r = 1 / sqrt(6) (1 + (1 - ii)) = (2 - ii) / sqrt(6) $
  で、たがいに共役です。

  #strong[(3)]　$chevron.l chi_-| = (chevron.l 1| - chevron.l 2|) slash sqrt(2)$なので、$chevron.l chi_-|psi chevron.r = (1 - (1 + ii)) slash sqrt(6) = -ii slash sqrt(6)$です。確率は
  $ |chevron.l chi_+|psi chevron.r|^2 = (4 + 1) / 6 = 5 / 6, quad |chevron.l chi_-|psi chevron.r|^2 = 1 / 6 $
  で、和は1です。
]
]

#answer("s3.2", [3.2], aim: [直交する部分に分ける方法で、コーシー-シュワルツの不等式を導き、重なりの2乗が確率として読める理由を説明できること。])[
  #strong[(1)]　$chevron.l chi|$をかけると
  $ chevron.l chi|u chevron.r = chevron.l chi|psi chevron.r - lambda chevron.l chi|chi chevron.r = chevron.l chi|psi chevron.r - chevron.l chi|psi chevron.r = 0 $
  で、直交します。

  #strong[(2)]　入れかえると共役なので$chevron.l u|chi chevron.r = 0$です。これを使うと
  $ chevron.l u|u chevron.r = chevron.l u|psi chevron.r - lambda chevron.l u|chi chevron.r = chevron.l u|psi chevron.r = chevron.l psi|psi chevron.r - lambda^* chevron.l chi|psi chevron.r $
  です（$chevron.l u| = chevron.l psi| - lambda^* chevron.l chi|$）。$lambda^* chevron.l chi|psi chevron.r = |chevron.l chi|psi chevron.r|^2 slash chevron.l chi|chi chevron.r$なので
  $ 0 <= chevron.l u|u chevron.r = chevron.l psi|psi chevron.r - (|chevron.l chi|psi chevron.r|^2) / (chevron.l chi|chi chevron.r) $
  で、$chevron.l chi|chi chevron.r > 0$をかけると、$|chevron.l chi|psi chevron.r|^2 <= chevron.l chi|chi chevron.r chevron.l psi|psi chevron.r$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　規格化されていれば右辺は1なので、$|chevron.l chi|psi chevron.r|^2 <= 1$です。絶対値の2乗なので0以上です。0から1のあいだにあるので、確率として読めます。$|chi chevron.r$を固有状態の1~つにもつ観測量（その固有値に縮退はないとします）を測ると、$|psi chevron.r$をその固有状態で展開したときの$|chi chevron.r$の係数が$chevron.l chi|psi chevron.r$なので、測定の公理から、その固有値が出る確率が$|chevron.l chi|psi chevron.r|^2$です。1になるのは$|u chevron.r = 0$、つまり$|psi chevron.r$が$|chi chevron.r$の数倍のときだけです。
  ]
]

#answer("s3.3", [3.3], aim: [ケットで書いた状態を波動関数に戻し、全体の位相と、重ね合わせの中の位相の差の違いを、確率密度で確かめられること。], back: [#study-ref("read-3")[解説例「無限井戸の2~つの状態の重なり」]の重ね合わせ])[
  #strong[(1)]
  $ psi(x) = 1 / sqrt(2) (phi_1 + phi_2) = 1 / sqrt(L) (sin (pi x slash L) + sin (2 pi x slash L)) $
  です。$x = L slash 4$では$sin (pi slash 4) + sin (pi slash 2) approx 0.707 + 1 = 1.707$で、$|psi|^2 approx 2.91 slash L$です。$x = 3 L slash 4$では$0.707 - 1 = -0.293$で、$|psi|^2 approx 0.086 slash L$です。左側に見つかりやすい状態です。

  #strong[(2)]　$hat(H) |n chevron.r = E_n |n chevron.r$なので
  $ chevron.l psi|hat(H)|psi chevron.r = 1 / 2 (chevron.l 1| + chevron.l 2|)(E_1 |1 chevron.r + E_2 |2 chevron.r) = 1 / 2 (E_1 + 4 E_1) = 5 / 2 E_1 $
  です。比較する2つの状態では$|2 chevron.r$の係数が$ii slash sqrt(2)$か$1 slash sqrt(2)$かが違うだけで、$|c_n|^2$はどちらも$1 slash 2$ずつです。

  期待値は固有値を$|c_n|^2$で平均したものなので、同じ値になります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$ee^(ii alpha) |psi chevron.r$の波動関数は$ee^(ii alpha) psi(x)$で、$|ee^(ii alpha) psi|^2 = |psi|^2$はどこでも同じです。ほかの量を測るときも$|chevron.l n|psi chevron.r|^2$は変わらないので、同じ状態です。$(|1 chevron.r - |2 chevron.r) slash sqrt(2)$の波動関数は$(sin (pi x slash L) - sin (2 pi x slash L)) slash sqrt(L)$で、$x = L slash 4$で$|psi|^2 approx 0.086 slash L$、$x = 3 L slash 4$で$2.91 slash L$と、左右が入れかわります。エネルギーの確率は$1 slash 2$ずつで同じですが、位置の分布が違うので、別の状態です。
  ]
]
