#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [状態を固有関数で展開して、測って出る値と確率、期待値を求め、測ったあとの状態で確率が変わることを計算できること。ハミルトニアンがエルミートになる理由を、部分積分で説明できること。], back: [第1節（期待値が実数になる条件、運動量とハミルトニアンはエルミート）、第2節（測定の公理、#study-ref("read-2")[解説例「無限井戸の粒子のエネルギーを測る」]）])[
  #strong[(1)]　$sin (pi x slash L) cos (pi x slash L) = sin (2 pi x slash L) slash 2$なので
  $ psi = A (sin (pi x slash L) + 1 / 2 sin (2 pi x slash L)) = A sqrt(L / 2) (phi_1 + 1 / 2 phi_2) $
  です。$phi_1$と$phi_2$は正規直交なので、規格化は$A^2 (L slash 2)(1 + 1 slash 4) = 1$で、$A = sqrt(8 slash (5 L))$です。したがって
  $ psi = (2 phi_1 + phi_2) / sqrt(5), quad c_1 = 2 / sqrt(5), quad c_2 = 1 / sqrt(5) $
  で、ほかの係数は0です。

  #strong[(2)]　$E_1$が確率$4 slash 5$、$E_2 = 4 E_1$が確率$1 slash 5$で出ます。期待値は
  $ chevron.l E chevron.r = 4 / 5 E_1 + 1 / 5 times 4 E_1 = 8 / 5 E_1 $
  です。

  #strong[(3)]　両端で0になる関数$f$、$g$について、部分積分を2~回くり返すと
  $ integral_0^L f^* g'' dif x = [f^* g' - f^(* prime) g]_0^L + integral_0^L f^(* prime prime) g dif x = integral_0^L (f'')^* g dif x $
  です。$x = 0$と$x = L$では$f = g = 0$なので、端の項は0になります。両辺に$-ℏ^2 slash (2 m)$をかけると、$chevron.l f, hat(H) g chevron.r = chevron.l hat(H) f, g chevron.r$となり、$hat(H)$はエルミートです。$f = g = psi$とおくと
  $ chevron.l E chevron.r = chevron.l psi, hat(H) psi chevron.r = chevron.l hat(H) psi, psi chevron.r = chevron.l psi, hat(H) psi chevron.r^* $
  なので、$chevron.l E chevron.r$はどんな状態でも実数です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[到達テスト1　解答の続き]

  #strong[(4)]　重ね合わせの確率密度を求めるときは、振幅を足してから絶対値を2乗します。

  はじめの状態では、$|psi|^2 = (4 phi_1^2 + 4 phi_1 phi_2 + phi_2^2) slash 5$です。$phi_1^2$と$phi_2^2$は$x = L slash 2$について左右対称なので、半分の区間での積分はどちらも$1 slash 2$です。残りは、$u = pi x slash L$とおいて
  $ integral_0^(L slash 2) phi_1 phi_2 dif x = 2 / pi integral_0^(pi slash 2) sin u sin 2 u dif u = 4 / pi integral_0^(pi slash 2) sin^2 u cos u dif u = 4 / pi [(sin^3 u) / 3]_0^(pi slash 2) = 4 / (3 pi) $
  です。したがって
  $ P = 1 / 5 (2 + 16 / (3 pi) + 1 / 2) = 1 / 2 + 16 / (15 pi) approx 0.84 $
  です。$E_2$が出た直後の状態は$phi_2$なので、確率は$1 slash 2$になります。エネルギーを測ると、$phi_1$と$phi_2$の重なりの項$4 phi_1 phi_2$が消え、粒子のいる場所の確率も変わります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [交換しない2~つの観測量で、交換子と共通の固有ベクトルの有無を調べ、続けて測ると確率が変わることを計算できること。一般の不確定性関係を導き、等号が成り立つ場合を確かめられること。], back: [第2節（交換しない2~つの量、交換子）、第7節（ステップ5・6、一般の不確定性関係）])[
  #show math.equation.where(block: true): set block(spacing: 0.82em)
  #strong[(1)]　積を計算すると
  $ A B = mat(0, 1; -1, 0), quad B A = -A B, quad [A, B] = mat(0, 2; -2, 0) $
  です。$A$の固有ベクトルの向きは2つの座標軸に限られます。$B$はこの2つを#box[入れ替える]ので、共通の固有ベクトルはありません。

  #strong[(2)]　$B$の固有ベクトル$(1,plus.minus 1) slash sqrt(2)$と初期状態との重なりはともに$1 slash sqrt(2)$です。どちらの結果のあとでも$A$の値が$+1$になる確率は$1 slash 2$なので
  $ P(A = +1) = 1 / 2 times 1 / 2 + 1 / 2 times 1 / 2 = 1 / 2 $
  です。$B$を測らなければ、$(1, 0)$は$A$の固有値$+1$の固有ベクトルなので、確率は1です。あいだに$B$を測ると、状態が変わってしまいます。

  #strong[(3)]　一般の観測量から期待値を引いた演算子を$hat(A)'$、$hat(B)'$とします。交換子は変わりません。$hat(C)=-ii [hat(A),hat(B)]$はエルミートです。任意の実数$lambda$について、規格化した状態に$hat(A)'+ii lambda hat(B)'$をかけ、大きさを2乗すると
  $ I(lambda) = sigma_A^2 + ii lambda chevron.l [hat(A), hat(B)] chevron.r + lambda^2 sigma_B^2 = sigma_A^2 - lambda chevron.l C chevron.r + lambda^2 sigma_B^2 >= 0 $
  です。$sigma_B>0$なら判別式が0以下、$sigma_B=0$なら1次の係数が0です。どちらでも$chevron.l C chevron.r^2 <= 4 sigma_A^2 sigma_B^2$なので、$sigma_A sigma_B >= abs(chevron.l [hat(A),hat(B)] chevron.r) slash 2$です。

  次に、$psi = (1, ii) slash sqrt(2)$とします。$A psi = (1, -ii) slash sqrt(2)$、$B psi = (ii, 1) slash sqrt(2)$なので
  $ chevron.l A chevron.r = 1 / 2 (1 + (-ii)(-ii)) = 0, quad chevron.l B chevron.r = 1 / 2 (ii + (-ii)) = 0 $
  です。$A^2=B^2=I$より、$sigma_A=sigma_B=1$です。

  交換子は$[A, B] psi = (2 ii, -2) slash sqrt(2)$なので
  $ chevron.l [A, B] chevron.r = 1 / 2 (2 ii + (-ii)(-2)) = 2 ii $
  です。$|chevron.l [A, B] chevron.r| slash 2 = 1 = sigma_A sigma_B$で、等号が成り立ちます。
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [ケットとブラの積で書いた演算子の行列を2~つの基底で求め、エルミート共役をディラック記法で計算できること。どちらの基底で計算しても、期待値が同じになることを確かめられること。], back: [第3節（ケット、ブラとディラック記法）、第4節（演算子の行列表示、エルミート共役、2~つの状態で考える）])[
  #strong[(1)]　行列要素$chevron.l m|hat(A)|n chevron.r$を、$|"L" chevron.r$、$|"R" chevron.r$の順に並べます。$chevron.l "L"|"R" chevron.r = 0$、$chevron.l "L"|"L" chevron.r = chevron.l "R"|"R" chevron.r = 1$なので
  $ D = mat(-1, 0; 0, 1), quad H = mat(E_0, -Delta; -Delta, E_0) $
  です。エルミート共役は、どんな$|phi chevron.r$、$|psi chevron.r$でも$chevron.l phi|hat(A)|psi chevron.r = chevron.l psi|hat(A)^dagger|phi chevron.r^*$となる演算子です。$hat(A) = |"L" chevron.r chevron.l "R"|$とすると、左辺は$chevron.l phi|"L" chevron.r chevron.l "R"|psi chevron.r$です。

  一方、$hat(B) = |"R" chevron.r chevron.l "L"|$について、$chevron.l a|b chevron.r^* = chevron.l b|a chevron.r$を使うと
  $ chevron.l psi|hat(B)|phi chevron.r^* = (chevron.l psi|"R" chevron.r chevron.l "L"|phi chevron.r)^* = chevron.l "R"|psi chevron.r chevron.l phi|"L" chevron.r $
  で、左辺と同じです。したがって、$hat(A)^dagger = hat(B)$です。

  #strong[(2)]　$hat(D) |"L" chevron.r = -|"L" chevron.r$、$hat(D) |"R" chevron.r = |"R" chevron.r$なので
  $ hat(D) lr(|plus.minus chevron.r) = (-|"L" chevron.r plus.minus |"R" chevron.r) / sqrt(2) = -lr(|minus.plus chevron.r) $
  です。つまり、$hat(D)$は$lr(|+ chevron.r)$と$lr(|- chevron.r)$を入れかえて、符号を変えます。行列要素は、$chevron.l + |hat(D)|- chevron.r$と$chevron.l - |hat(D)|+ chevron.r$がどちらも$-1$で、対角成分は0です。$hat(H)$については
  $ hat(H) |"L" chevron.r = E_0 |"L" chevron.r - Delta |"R" chevron.r, quad hat(H) |"R" chevron.r = E_0 |"R" chevron.r - Delta |"L" chevron.r $
  を足し引きして、$hat(H) lr(|plus.minus chevron.r) = (E_0 minus.plus Delta) lr(|plus.minus chevron.r)$です。$lr(|+ chevron.r)$、$lr(|- chevron.r)$の順に並べると
  $ D' = mat(0, -1; -1, 0), quad H' = mat(E_0 - Delta, 0; 0, E_0 + Delta) $
  です。同じ演算子でも、基底を変えると行列が変わります。エネルギーの基底では$hat(D)$の対角成分が0なので、エネルギーの固有状態の粒子は、左右の井戸に半分ずついます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[到達テスト3　解答の続き]

  #strong[(3)]　まず井戸の位置を指定する基底を使います。$hat(D)$は対角行列ですが、$hat(H)$では#box[非対角成分]も期待値に入ります。

  基底$|"L" chevron.r$、$|"R" chevron.r$での成分は$(sqrt(3), 1) slash 2$なので
  $ chevron.l D chevron.r = 1 / 4 (-3 + 1) = -1 / 2, quad chevron.l E chevron.r = 1 / 4 (3 E_0 + E_0) - 2 times (sqrt(3) / 2 times 1 / 2) Delta = E_0 - sqrt(3) / 2 Delta $
  です。基底$lr(|plus.minus chevron.r)$での成分は
  $ c_plus.minus = chevron.l plus.minus|psi chevron.r = (sqrt(3) plus.minus 1) / (2 sqrt(2)) $
  です。$c_+ c_- = (3 - 1) slash 8 = 1 slash 4$、$c_+^2 - c_-^2 = 4 sqrt(3) slash 8 = sqrt(3) slash 2$なので
  $ chevron.l D chevron.r = -2 c_+ c_- = -1 / 2, quad chevron.l E chevron.r = (E_0 - Delta) c_+^2 + (E_0 + Delta) c_-^2 = E_0 - sqrt(3) / 2 Delta $
  で、どちらの基底でも同じ値です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [縮退のあるハミルトニアンを射影演算子でスペクトル分解し、縮退した値を測ったあとの状態と、時間発展演算子による確率の変化を求められること。], back: [第5節（射影演算子、スペクトル分解、縮退したエネルギーを測る）、第8節（時間発展演算子、2~つの井戸を行き来する粒子）])[
  #strong[(1)]　成分はすべて実数で、$(i, j)$成分と$(j, i)$成分が等しいので、共役をとって転置してももとの行列です。$(1, 1, 1)$にかけると、どの行も$0 - Delta - Delta = -2 Delta$なので、$hat(H) |s chevron.r = -2 Delta |s chevron.r$です。

  #strong[(2)]　$|s chevron.r chevron.l s|$の行列は、すべての成分が$1 slash 3$です。$Delta hat(1) - 3 Delta |s chevron.r chevron.l s|$の対角成分は$Delta - Delta = 0$、対角でない成分は$0 - Delta = -Delta$で、$hat(H)$と一致します。$hat(P)_perp = hat(1) - |s chevron.r chevron.l s|$とおくと、これは$|s chevron.r$に直交する平面への射影演算子で、
  $ hat(H) = (-2 Delta) |s chevron.r chevron.l s| + Delta hat(P)_perp $
  がスペクトル分解です。$|s chevron.r$に直交するケットは、すべて固有値$Delta$の固有ケットです。たとえば$(|1 chevron.r - |2 chevron.r) slash sqrt(2)$と$(|1 chevron.r + |2 chevron.r - 2 |3 chevron.r) slash sqrt(6)$の2~つは直交していて、$Delta$は2重に縮退しています。

  #strong[(3)]　$chevron.l s|1 chevron.r = 1 slash sqrt(3)$なので、$-2 Delta$が確率$1 slash 3$、$Delta$が確率$chevron.l 1|hat(P)_perp|1 chevron.r = 1 - 1 slash 3 = 2 slash 3$で出ます。$Delta$が出た直後の状態は、$hat(P)_perp$で取り出して規格化したものです。
  $ hat(P)_perp |1 chevron.r = |1 chevron.r - 1 / 3 (|1 chevron.r + |2 chevron.r + |3 chevron.r) = 1 / 3 (2 |1 chevron.r - |2 chevron.r - |3 chevron.r) $
  の大きさの2乗は$6 slash 9$なので、状態は$(2 |1 chevron.r - |2 chevron.r - |3 chevron.r) slash sqrt(6)$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　スペクトル分解から
  $ hat(U)(t) = ee^(-ii hat(H) t slash ℏ) = ee^(2 ii Delta t slash ℏ) |s chevron.r chevron.l s| + ee^(-ii Delta t slash ℏ) hat(P)_perp $
  です。$chevron.l 1|s chevron.r chevron.l s|1 chevron.r = 1 slash 3$、$chevron.l 1|hat(P)_perp|1 chevron.r = 2 slash 3$なので
  $ chevron.l 1|hat(U)|1 chevron.r = 1 / 3 ee^(2 ii Delta t slash ℏ) + 2 / 3 ee^(-ii Delta t slash ℏ) = 1 / 3 ee^(-ii Delta t slash ℏ) (2 + ee^(ii theta)), quad theta = (3 Delta t) / ℏ $
  です。$|2 + ee^(ii theta)|^2 = (2 + cos theta)^2 + sin^2 theta = 5 + 4 cos theta$なので、確率は$(5 + 4 cos (3 Delta t slash ℏ)) slash 9$です。いちばん小さくても$1 slash 9$で、井戸が2~つのときとちがい、粒子は井戸1から離れきることはありません。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [位置表示の波動関数から運動量表示を求め、両方の表示で同じ期待値が出ることを確かめられること。とがった点のある関数で、$hat(p)^2$の期待値を正しく計算できること。連続固有値をデルタ関数でそろえる理由を説明できること。], back: [第6節（運動量の固有状態、連続固有値の規格化、位置表示、運動量表示）、第39巻第6節（デルタ関数ポテンシャル）])[
  #strong[(1)]　$chevron.l p|x chevron.r = ee^(-ii p x slash ℏ) slash sqrt(2 pi ℏ)$をかけて積分します。$x > 0$と$x < 0$に分けます。正の側では$|x|=x$、負の側では$|x|=-x$です。どちらの側でも$kappa>0$なので、遠くで指数関数は0になります。

  共通因子$sqrt(kappa) slash sqrt(2 pi ℏ)$を外して積分すると
  $ integral_0^infinity ee^(-(kappa + ii p slash ℏ) x) dif x = 1 / (kappa + ii p slash ℏ), quad integral_(-infinity)^0 ee^((kappa - ii p slash ℏ) x) dif x = 1 / (kappa - ii p slash ℏ) $
  で、和は$2 kappa slash (kappa^2 + p^2 slash ℏ^2) = 2 kappa ℏ^2 slash (ℏ^2 kappa^2 + p^2)$です。したがって
  $ chevron.l p|psi chevron.r = sqrt(kappa) / sqrt(2 pi ℏ) (2 kappa ℏ^2) / (ℏ^2 kappa^2 + p^2) $
  です。得られた振幅は実数の偶関数です。絶対値を2乗すると
  $ |chevron.l p|psi chevron.r|^2 = kappa / (2 pi ℏ) (4 kappa^2 ℏ^4) / (ℏ^2 kappa^2 + p^2)^2 = (2 kappa^3 ℏ^3) / (pi (ℏ^2 kappa^2 + p^2)^2) $
  です。

  #strong[(2)]　$a = ℏ kappa$とおき、$p = a tan theta$と置きかえます。$dif p = a dif theta slash cos^2 theta$、$a^2 + p^2 = a^2 slash cos^2 theta$です。$p$が実数全体を動くとき、$theta$は$-pi slash 2$から$pi slash 2$まで動きます。分母と微分に現れる余弦のべきを整理すると、置き換えたあとの式は
  $ frac(dif p,(a^2+p^2)^2)=frac(a dif theta,cos^2 theta) frac(cos^4 theta,a^4)=frac(cos^2 theta,a^3) dif theta $
  です。$cos^2 theta=(1+cos(2 theta)) slash 2$を使うと
  $ integral_(-infinity)^infinity (dif p) / (a^2 + p^2)^2 = 1 / a^3 integral_(-pi slash 2)^(pi slash 2) cos^2 theta dif theta = pi / (2 a^3) $
  です。$2 a^3 slash pi$をかけると1になります。運動量の確率密度は運動量の逆数の次元をもち、積分した結果には単位が残りません。

  #block(breakable:false)[
  #strong[到達テスト5　解答の続き]

  #strong[(3)]　運動量表示では、同じ置きかえで$integral p^2 slash (a^2 + p^2)^2 dif p = (1 slash a) integral sin^2 theta dif theta = pi slash (2 a)$なので
  $ chevron.l p^2 chevron.r = (2 a^3) / pi times pi / (2 a) = a^2 = ℏ^2 kappa^2 $
  です。位置表示では、$psi$が$x = 0$でとがっているので、2~回微分にはデルタ関数が出ます。$hat(p)$がエルミートなので、$chevron.l p^2 chevron.r = chevron.l hat(p) psi, hat(p) psi chevron.r = ℏ^2 integral |psi'|^2 dif x$と1~回微分だけで計算します。

  $|psi'|^2 = kappa^3 ee^(-2 kappa |x|)$なので
  $ chevron.l p^2 chevron.r = ℏ^2 kappa^3 times 1 / kappa = ℏ^2 kappa^2 $
  で、運動量表示と一致します。$psi'' = kappa^2 psi$とだけ書いてデルタ関数を落とすと、$-ℏ^2 kappa^2$という負の値になってしまいます。

  $psi'' = kappa^2 psi - 2 kappa delta(x) psi$と、とがった点のデルタ関数を入れれば、こちらの計算でも$ℏ^2 kappa^2$になります。
  ]

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$chevron.l x|p chevron.r = ee^(ii p x slash ℏ) slash sqrt(2 pi ℏ)$は絶対値が一定で、全空間で積分した大きさは無限大になります。長さ1にはそろえられないので、かわりに
  $ chevron.l p|p' chevron.r = 1 / (2 pi ℏ) integral ee^(-ii (p - p') x slash ℏ) dif x = delta(p - p') $
  となるように定数を選びます。こうしておくと、$integral |p chevron.r chevron.l p| dif p = hat(1)$が成り立ち、$|chevron.l p|psi chevron.r|^2$がそのまま運動量の確率密度になります。(2)で和が1になったのは、そのためです。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [正準交換関係から交換子を計算し、ハイゼンベルクの運動方程式を解いて、期待値と広がりの変化、保存量を求められること。], back: [第7節（正準交換関係、同時固有状態）、第8節（ハイゼンベルクの運動方程式、自由な粒子の波束の広がりを、演算子で求める）])[
  #strong[(1)]　$[hat(A), hat(B) hat(C)] = [hat(A), hat(B)] hat(C) + hat(B) [hat(A), hat(C)]$を2~回使うと
  $ [hat(x), hat(p)^3] = [hat(x), hat(p)] hat(p)^2 + hat(p) [hat(x), hat(p)] hat(p) + hat(p)^2 [hat(x), hat(p)] = 3 ii ℏ hat(p)^2 $
  です。$[hat(p), hat(p)^2] = 0$、$[hat(p), hat(x)] = -ii ℏ$なので、$[hat(p), hat(H)] = -F [hat(p), hat(x)] = ii ℏ F$です。

  #strong[(2)]　$[hat(p), hat(H)] = ii ℏ F$は数なので、$upright(d) hat(p)_"H" slash upright(d) t = ii ℏ F slash (ii ℏ) = F$で、$hat(p)_"H" (t) = hat(p) + F t$です。また、$[hat(x), hat(H)] = [hat(x), hat(p)^2] slash (2 m) = ii ℏ hat(p) slash m$なので
  $ (dif hat(x)_"H") / (dif t) = (hat(p)_"H") / m = (hat(p) + F t) / m, quad hat(x)_"H" (t) = hat(x) + (hat(p) t) / m + (F t^2) / (2 m) $
  です。古典的な等加速度運動と同じ形です。

  #strong[(3)]　$chevron.l hat(x) chevron.r = 0$、$chevron.l hat(p) chevron.r = p_0$なので、$chevron.l x chevron.r_t = p_0 t slash m + F t^2 slash (2 m)$です。$F t^2 slash (2 m)$は数で、ずらしても標準偏差は変わらないので、$sigma_t^2$は$hat(x) + hat(p) t slash m$の分散です。$f$は実数の偶関数なので、部分積分で$integral x f f' dif x = -1 slash 2$となり
  $ chevron.l hat(x) hat(p) chevron.r = integral x f ee^(-ii p_0 x slash ℏ) (-ii ℏ) (f ee^(ii p_0 x slash ℏ))' dif x = -ii ℏ integral x f f' dif x + p_0 integral x f^2 dif x = (ii ℏ) / 2 $
  です。2~つ目の積分は、$x f^2$が奇関数なので0です。$hat(p) hat(x)$は$hat(x) hat(p)$のエルミート共役なので、その期待値は複素共役の$-ii ℏ slash 2$で、足すと$chevron.l hat(x) hat(p) + hat(p) hat(x) chevron.r = 0$です。

  $chevron.l hat(p)^2 chevron.r = sigma_p^2 + p_0^2$を使うと
  $ sigma_t^2 = sigma^2 + t^2 / m^2 (sigma_p^2 + p_0^2) - ((p_0 t) / m)^2 = sigma^2 (1 + ((ℏ t) / (2 m sigma^2))^2) $
  です。力がないときと同じ広がり方で、力は波束の中心を古典の粒子と同じに動かすだけです。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$[hat(H), hat(H)] = 0$なので$upright(d) hat(H)_"H" slash upright(d) t = 0$で、エネルギーは保存されます。$[hat(p), hat(H)] = ii ℏ F != 0$なので、運動量は保存されません（$upright(d) chevron.l p chevron.r slash upright(d) t = F$）。$F = 0$なら$hat(p)$と$hat(H) = hat(p)^2 slash (2 m)$は交換し、同時固有状態は運動量の固有状態$|p chevron.r$（平面波$ee^(ii p x slash ℏ) slash sqrt(2 pi ℏ)$）です。エネルギー$p^2 slash (2 m)$は$|p chevron.r$と$lr(|-p chevron.r)$で縮退していて、$hat(p)$の値がその2~つを区別します。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [生成消滅演算子で行列要素を求め、ずらした消滅演算子でハミルトニアンを書き直して、一様な力を加えた振動子のエネルギーと基底状態を求められること。], back: [第9節（生成消滅演算子と数演算子、はしごで固有値を求める、波動関数と行列要素）、第10節（コヒーレント状態）])[
  #strong[(1)]　$hat(x)=ell (hat(a)+hat(a)^dagger) slash sqrt(2)$です。$|0 chevron.r$を$|2 chevron.r$に移すのは生成演算子を2回かける項だけです。係数は$sqrt(1) sqrt(2)$なので
  $ chevron.l 2|hat(x)^2|0 chevron.r = ell^2 / 2 times sqrt(2) = ell^2 / sqrt(2) $
  です。

  #strong[(2)]　$c$は実数なので$hat(b)^dagger = hat(a)^dagger - c$で
  $ hat(b)^dagger hat(b) = hat(a)^dagger hat(a) - c (hat(a) + hat(a)^dagger) + c^2 $
  です。したがって
  $ ℏ omega (hat(b)^dagger hat(b) + 1 / 2) - ℏ omega c^2 = hat(H) - ℏ omega c (hat(a) + hat(a)^dagger) $
  です。$-F hat(x)$と係数を比べると$c=F ell slash (sqrt(2) ℏ omega)$です。定数を引いても$[hat(b),hat(b)^dagger]=1$です。$hat(b)$が消す状態は(3)で求まり、第9節と同じ手順で$hat(b)^dagger hat(b)$の固有値は$0,1,2,dots$とわかります。

  $ell^2 = ℏ slash (m omega)$から
  $ ℏ omega c^2 = (F^2 ell^2) / (2 ℏ omega) = F^2 / (2 m omega^2), quad E'_n = (n + 1 / 2) ℏ omega - F^2 / (2 m omega^2) $
  です。準位の間隔は変わりません。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　いちばん低い状態は$hat(b) |0' chevron.r = 0$、つまり$hat(a) |0' chevron.r = c |0' chevron.r$を満たすので、もとの振動子のコヒーレント状態$|alpha = c chevron.r$です。$chevron.l x chevron.r = sqrt(2) ell "Re" alpha$なので
  $ chevron.l x chevron.r = sqrt(2) ell times (F ell) / (sqrt(2) ℏ omega) = (F ell^2) / (ℏ omega) = F / (m omega^2) $
  で、ばねの力と$F$がつり合う位置$m omega^2 x = F$と一致します。基底状態のガウス型の山が、つり合いの位置までずれたものです。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [コヒーレント状態で、数の分布、位置と運動量の期待値と広がりを求め、日常の振動で量子力学の広がりが見えない理由を見積もりで説明できること。], back: [第10節（消滅演算子の固有状態、古典と同じに往復する、ばねにつけたおもり）])[
  #strong[(1)]　$|alpha| = 2$なので、$chevron.l N chevron.r = |alpha|^2 = 4$、ポアソン分布の分散は平均と等しいので$sigma_n = 2$です。エネルギーの期待値は$ℏ omega (4 + 1 slash 2) = 9 ℏ omega slash 2$です。

  #strong[(2)]　$alpha(t) = 2 ii ee^(-ii omega t) = 2 sin omega t + 2 ii cos omega t$です。$hat(a) = (hat(x) slash ell + ii ell hat(p) slash ℏ) slash sqrt(2)$の期待値が$alpha(t)$なので、$chevron.l x chevron.r = sqrt(2) ell "Re" alpha$、$chevron.l p chevron.r = sqrt(2) (ℏ slash ell) "Im" alpha$で
  $ chevron.l x chevron.r_t = 2 sqrt(2) ell sin omega t, quad chevron.l p chevron.r_t = (2 sqrt(2) ℏ) / ell cos omega t $
  です。$t = 0$では、粒子はつり合いの位置$x = 0$にいて、$+x$の向きにいちばん速く動いています。

  #strong[(3)]　$chevron.l hat(a)^2 chevron.r = alpha^2$、$chevron.l hat(a)^dagger hat(a) chevron.r = |alpha|^2$と$hat(a) hat(a)^dagger = hat(a)^dagger hat(a) + 1$から
  $ chevron.l hat(x)^2 chevron.r = ell^2 / 2 (alpha^2 + alpha^(*2) + 2 |alpha|^2 + 1) = ell^2 / 2 ((alpha + alpha^*)^2 + 1) $
  で、$chevron.l x chevron.r^2 = (ell^2 slash 2)(alpha + alpha^*)^2$を引くと$sigma_x = ell slash sqrt(2)$です。同じ計算で$sigma_p = ℏ slash (sqrt(2) ell)$です。どちらも$alpha$によらないので、$alpha(t)$の位相が回っても変わりません。

  積は$sigma_x sigma_p = ℏ slash 2$で、等号です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$ell = sqrt(ℏ slash (m omega)) = sqrt(1.055 times 10^(-34))$~m $approx 1.03 times 10^(-17)$~mです。振幅は$sqrt(2) ell |alpha|$なので
  $ |alpha| = (1.0 times 10^(-2)) / (sqrt(2) times 1.03 times 10^(-17)) approx 6.9 times 10^14, quad sigma_x = ell / sqrt(2) approx 7.3 times 10^(-18) "m" $
  です。広がりは振幅の約$10^(-15)$~倍で、原子核の大きさよりはるかに小さく、ふつうの測り方では見分けられません。

  エネルギーの相対的なばらつき$1 slash abs(alpha) approx 1.5 times 10^(-15)$も同じように小さく、おもりは古典の点として振動しているように見えます。
  ]
]
