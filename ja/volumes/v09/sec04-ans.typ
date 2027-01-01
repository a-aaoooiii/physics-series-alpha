#import "/template/physics.typ": *

#ans-chapter([第4節　エルミート行列])

#answer("s4.1", [4.1], aim: [転置して共役をとった行列が、もとの行列と同じかどうかで、エルミート行列を見分けること。対角の成分が実数でなければならないことも使うこと。])[
  それぞれ、転置して共役をとった行列（エルミート共役）を作り、もとの行列と比べます。
  - #strong[(a)]　転置しても同じですが、共役をとると1行目が $(1, -ii)$、2行目が $(-ii, 1)$ になり、もとと違います。エルミート行列ではありません。対称でも、成分が複素数なら、エルミート行列とは限りません。
  - #strong[(b)]　転置すると1行目が $(1, -ii)$、2行目が $(ii, 1)$ で、共役をとると1行目が $(1, ii)$、2行目が $(-ii, 1)$ に戻ります。エルミート行列です。
  - #strong[(c)]　成分がすべて実数で対称なので、エルミート共役は転置と同じで、もとに戻ります。エルミート行列です（実対称行列）。
  - #strong[(d)]　対角の成分 $ii$ が実数ではありません。共役をとると $-ii$ になるので、エルミート行列ではありません。
  エルミート行列は (b) と (c) です。
]

#answer("s4.2", [4.2], aim: [複素数の成分をもつエルミート行列でも、$chevron.l bold(z), H bold(z) chevron.r$ と固有値が実数になることを計算で確かめること。固有ベクトルの直交を、左のベクトルの共役をとるエルミート内積で確かめ、ユニタリ行列を作ること。])[
  #strong[(1)]　$(1 - ii)(1 + ii) = 1 - ii^2 = 2$ なので、固有方程式は
  $ (2 - lambda)(3 - lambda) - 2 = lambda^2 - 5 lambda + 4 = (lambda - 1)(lambda - 4) = 0 $
  で、固有値は1と4です。どちらも実数です。また、$H bold(z) = (3 + ii, space 1 + 4 ii)$ なので、$chevron.l bold(z), H bold(z) chevron.r$ は $(3 + ii) - ii (1 + 4 ii) = 7$ で、これも実数です。

  #strong[(2)]　$lambda = 1$ では、$H - I$ の1行目 $(1, space 1 - ii)$ から $v_1 + (1 - ii) v_2 = 0$ です。$v_2 = -1$ とすると $v_1 = 1 - ii$ で、固有ベクトルは $(1 - ii, -1)$ です。$lambda = 4$ では、$H - 4 I$ の1行目 $(-2, space 1 - ii)$ から $-2 v_1 + (1 - ii) v_2 = 0$ で、$v_2 = 2$ とすると $v_1 = 1 - ii$、固有ベクトルは $(1 - ii, 2)$ です。エルミート内積は、左の成分の共役をとって
  $ chevron.l (1 - ii, -1), (1 - ii, 2) chevron.r = overline((1 - ii)) (1 - ii) + overline((-1)) dot 2 = (1 + ii)(1 - ii) - 2 = 2 - 2 = 0 $
  で、直交しています。

  #strong[(3)]　長さの2乗は、$|1 - ii|^2 + 1 = 2 + 1 = 3$ と $|1 - ii|^2 + 4 = 6$ なので
  $ bold(u)_1 = 1 / sqrt(3) (1 - ii, -1), quad bold(u)_2 = 1 / sqrt(6) (1 - ii, 2) $
  を列に並べた $U$ がユニタリ行列です。$U^dagger H U$ は、対角に $1$、$4$ が並ぶ対角行列になります。
]

#answer("s4.3", [4.3], aim: [エルミート行列の条件（対角は実数、折り返した位置は共役）を、成分の形で表すこと。固有方程式を解いて、固有値がいつも実数になることを確かめること。])[
  #strong[(1)]　2行2列のエルミート行列では、対角の成分 $h_(11)$、$h_(22)$ は実数で、$h_(21) = overline(h_(12))$ です。$h_(12)$ を実部と虚部に分けて $b - ii c$（$b$、$c$ は実数）と書くと、$h_(21) = b + ii c$ です。さらに、$a = (h_(11) + h_(22)) \/ 2$、$d = (h_(11) - h_(22)) \/ 2$ とおくと、$h_(11) = a + d$、$h_(22) = a - d$ です。したがって、1行目が $(a + d, space b - ii c)$、2行目が $(b + ii c, space a - d)$ と書けます。

  #strong[(2)]　$(b - ii c)(b + ii c) = b^2 + c^2$ なので、固有方程式は
  $ (a + d - lambda)(a - d - lambda) - (b^2 + c^2) = (a - lambda)^2 - d^2 - b^2 - c^2 = 0 $
  です。$(a - lambda)^2 = b^2 + c^2 + d^2$ から、$lambda = a plus.minus sqrt(b^2 + c^2 + d^2)$ です。根号の中は0以上なので、固有値はいつも実数です。
]

#pagebreak(weak:true)
#answer("s4.4", [4.4], aim: [ユニタリ行列が大きさを変えないことから、固有値の絶対値が1であることを導くこと。回転行列が円運動の基底で対角になることを、$H$ を使って確かめること。])[
  左のベクトルの数倍は共役になって出るので
  $ chevron.l U bold(v), U bold(v) chevron.r = chevron.l mu bold(v), mu bold(v) chevron.r = overline(mu) mu chevron.l bold(v), bold(v) chevron.r = |mu|^2 chevron.l bold(v), bold(v) chevron.r $
  です。ユニタリ行列は大きさを変えないので、これは $chevron.l bold(v), bold(v) chevron.r$ に等しく、$chevron.l bold(v), bold(v) chevron.r > 0$ で割って $|mu|^2 = 1$、つまり $|mu| = 1$ です。

  $R(theta)$ は実数の直交行列なので、ユニタリ行列です（$R(theta)^dagger = R(theta)^upright(T)$ で、$R(theta)^upright(T) R(theta) = I$）。$H bold(u)_1 = bold(u)_1$、$H bold(u)_2 = -bold(u)_2$ から $R(theta) bold(u)_1 = upright(e)^(-ii theta) bold(u)_1$、$R(theta) bold(u)_2 = upright(e)^(ii theta) bold(u)_2$ で、円運動の基底が固有ベクトルです。

  固有値の絶対値の2乗は $cos^2 theta + sin^2 theta = 1$ です。
]
