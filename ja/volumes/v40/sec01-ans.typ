#import "/template/physics.typ": *

#ans-chapter([第1節　観測量とエルミート演算子])

#answer("s1.1", [1.1], aim: [期待値が実数になるかどうかと、内積の中で演算子を左へ移す計算で、エルミートかどうかを判定し、2~つの演算子の積では順番に気をつけられること。], back: [第1節ステップ1・2、#study-ref("qin1")[入口テスト1]の内積])[
  #strong[(1)]　どんな$psi$でも$chevron.l psi, hat(A) psi chevron.r = 0$だとしてみます。本文ステップ2と同じく$psi = f + c g$とおくと、$f$だけの項と$g$だけの項は0なので、$c chevron.l f, hat(A) g chevron.r + c^* chevron.l g, hat(A) f chevron.r = 0$です。

  $c = 1$と$c = ii$の2~つの式を合わせると、どんな$f$、$g$でも$chevron.l f, hat(A) g chevron.r = 0$です。$f = hat(A) g$とおくと$chevron.l hat(A) g, hat(A) g chevron.r = 0$で、$hat(A) g = 0$がどんな$g$でも成り立ち、$hat(A) = 0$になります。

  したがって、$hat(A) != 0$なら、$chevron.l psi, hat(A) psi chevron.r != 0$となる$psi$があります。$hat(A)$はエルミートなので、この値は実数で、$ii hat(A)$の期待値$ii chevron.l psi, hat(A) psi chevron.r slash chevron.l psi, psi chevron.r$は0でない純虚数です。期待値が実数にならない状態があるので、定理（期待値が実数になる条件）から、$ii hat(A)$はエルミートではありません。

  $hat(p) = -ii ℏ upright(d) slash upright(d) x$なので、$upright(d) slash upright(d) x = (ii slash ℏ) hat(p)$です。$hat(p)$はエルミートで0ではないので、これに$ii slash ℏ$をかけた$upright(d) slash upright(d) x$はエルミートではありません。

  #strong[(2)]　$hat(A) hat(B)$を左へ移すには、まず$hat(A)$、次に$hat(B)$を移します。
  $ chevron.l f, hat(A) hat(B) g chevron.r = chevron.l hat(A) f, hat(B) g chevron.r = chevron.l hat(B) hat(A) f, g chevron.r $
  です。$hat(B) hat(A) = hat(A) hat(B)$なら、右辺は$chevron.l hat(A) hat(B) f, g chevron.r$で、$hat(A) hat(B)$はエルミートです。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　(2)と同じように移すと、$chevron.l f, hat(x) hat(p) g chevron.r = chevron.l hat(p) hat(x) f, g chevron.r$、$chevron.l f, hat(p) hat(x) g chevron.r = chevron.l hat(x) hat(p) f, g chevron.r$です。足すと
  $ chevron.l f, (hat(x) hat(p) + hat(p) hat(x)) g chevron.r = chevron.l (hat(p) hat(x) + hat(x) hat(p)) f, g chevron.r $
  で、右辺の演算子は左辺と同じなので、エルミートです。
  ]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [周期の条件の運動量の固有関数で状態を展開し、期待値を重みつきの平均と積分の両方で求めて、一致を確かめられること。], back: [#study-ref("read-1")[解説例「リングの上の粒子の運動量」]の周期境界条件])[
  #strong[(1)]　$cos theta = (ee^(ii theta) + ee^(-ii theta)) slash 2$なので
  $ psi = sqrt(2 / L) dot (ee^(2 pi ii x slash L) + ee^(-2 pi ii x slash L)) / 2 = 1 / sqrt(2) (phi_1 + phi_(-1)) $
  です。$c_1 = c_(-1) = 1 slash sqrt(2)$で、ほかの$c_n$は0です。

  #strong[(2)]　$|c_(plus.minus 1)|^2 = 1 slash 2$なので
  $ chevron.l p chevron.r = p_1 times 1 / 2 + (-p_1) times 1 / 2 = 0, quad chevron.l p^2 chevron.r = p_1^2 times 1 / 2 + (-p_1)^2 times 1 / 2 = p_1^2 $
  です（$hat(p)^2 phi_n = p_n^2 phi_n$なので、$p^2$の期待値は$p_n^2$の重みつきの平均です）。$p_1 = 2 pi ℏ slash L$です。

  #strong[(3)]　$psi' = -sqrt(2 slash L) (2 pi slash L) sin (2 pi x slash L)$なので
  $ integral_0^L psi^* (-ii ℏ psi') dif x = ii ℏ (2 / L) (2 pi) / L integral_0^L cos (2 pi x slash L) sin (2 pi x slash L) dif x = 0 $
  です（$cos theta sin theta = sin 2 theta slash 2$は1周期で積分すると0）。(2)と一致します。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [エネルギーの期待値を、波動関数の積分と、固有値の重みつきの平均の2~通りで求め、一致を確かめられること。], back: [#study-ref("qin4")[入口テスト4]の直交性、第1節ステップ6])[
  #strong[(1)]　井戸の中では$V = 0$なので、$hat(H) psi = -(ℏ^2 slash (2 m)) psi''$です。部分積分で、$psi(0) = psi(L) = 0$から端の項が消え
  $ chevron.l E chevron.r = -ℏ^2 / (2 m) integral_0^L psi^* psi'' dif x = ℏ^2 / (2 m) integral_0^L |psi'|^2 dif x $
  です。$psi' = sqrt(30 slash L^5) (L - 2 x)$で、$integral_0^L (L - 2 x)^2 dif x = L^3 slash 3$なので
  $ chevron.l E chevron.r = ℏ^2 / (2 m) dot 30 / L^5 dot L^3 / 3 = (5 ℏ^2) / (m L^2) $
  です。

  #strong[(2)]　$E_n = n^2 pi^2 ℏ^2 slash (2 m L^2)$、奇数の$n$で$|c_n|^2 = 960 slash (n pi)^6$なので
  $ sum_n E_n |c_n|^2 = sum_(n : "奇数") (n^2 pi^2 ℏ^2) / (2 m L^2) dot 960 / (n^6 pi^6) = (480 ℏ^2) / (pi^4 m L^2) sum_(n : "奇数") 1 / n^4 = (480 ℏ^2) / (pi^4 m L^2) dot pi^4 / 96 = (5 ℏ^2) / (m L^2) $
  で、(1)と一致します。

  #strong[(3)]　$E_1 = pi^2 ℏ^2 slash (2 m L^2)$なので、$chevron.l E chevron.r slash E_1 = 10 slash pi^2 approx 1.013$です。$|c_1|^2 = 960 slash pi^6 approx 0.9986$で、重みのほとんどが$n = 1$にあるからです。$x (L - x)$の形は、$sin (pi x slash L)$によく似ています。
]
]
