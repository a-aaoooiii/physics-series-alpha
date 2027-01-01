#import "/template/physics.typ": *

#ans-chapter([第2節　振動子の集まりとしての場])

#answer("s2.1", [2.1], aim: [箱の中の平面波の直交性を示して各成分の振動子の方程式を導き、実数の場の成分の関係を確かめ、成分の角振動数を数値で求められること。], back: [#box[第50巻]#sym.wj;#box[第1節]の長さとエネルギーの換算])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　積分は$x$、$y$、$z$の積に分かれます。$x$の部分は、$k_x - k'_x = 2 pi (n_x - n'_x) slash L$なので、$n_x = n'_x$なら$L$、そうでなければ
  $ integral_0^L ee^(ii (k_x - k'_x) x) dif x = (ee^(2 pi ii (n_x - n'_x)) - 1) / (ii (k_x - k'_x)) = 0 $
  です。各方向の積分を掛け合わせると、$bold(k) = bold(k)'$のときだけ$L^3 = V$で、ほかは0です。
  ステップ1の展開をクライン-ゴルドン方程式に入れると、#h(1.2pt)$nabla^2$は$-k^2$をかけるだけなので
  $ 1 / sqrt(V) sum_(bold(k)) (dot.double(q)_(bold(k)) + (k^2 + m^2) q_(bold(k))) ee^(ii bold(k) dot bold(x)) = 0 $
  です。$ee^(-ii bold(k)' dot bold(x))$をかけて箱で積分すると、直交性から$bold(k) = bold(k)'$の項だけが残ります。残った波数を$bold(l)$と書けば、$dot.double(q)_(bold(l)) + omega_(bold(l))^2 q_(bold(l)) = 0$、$omega_(bold(l)) = sqrt(abs(bold(l))^2 + m^2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$phi^* = (1 slash sqrt(V)) sum_(bold(k)) q_(bold(k))^* ee^(-ii bold(k) dot bold(x))$の和で、$bold(k)$を$-bold(k)$と付けかえると$(1 slash sqrt(V)) sum_(bold(k)) q_(-bold(k))^* ee^(ii bold(k) dot bold(x))$です。$phi^* = phi$と(1)の直交性から、係数をくらべて$q_(bold(k)) = q_(-bold(k))^*$、つまり$q_(-bold(k)) = q_(bold(k))^*$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$k = 2 pi slash L = 6.28 space "nm"^(-1) = 6.28 times 10^(-6) space "fm"^(-1)$で、エネルギーの単位に直すと
  $ ℏ c k = 197.3 times 6.28 times 10^(-6) "MeV" approx 1.24 times 10^(-3) "MeV" $
  です。
  $ omega_(bold(k)) = sqrt(0.511^2 + (1.24 times 10^(-3))^2) "MeV" approx 0.511 "MeV" $
  で、$m$との差は$k^2 slash (2 m) approx 1.5 times 10^(-6)$~MeV（約1.5~eV）しかありません。
  ]
]

#answer("s2.2", [2.2], aim: [場のエネルギーを成分で書き、複素振幅を使った形$sum omega_(bold(k)) abs(alpha_(bold(k)))^2$を導き、1~つの成分のエネルギーの密度を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$nabla phi = (1 slash sqrt(V)) sum ii bold(k) q_(bold(k)) ee^(ii bold(k) dot bold(x))$で、$(nabla phi)^2 = (nabla phi)^* dot nabla phi$なので
  $ integral (nabla phi)^2 dif^3 x = 1 / V sum_(bold(k), bold(l)) bold(k) dot bold(l) q_(bold(k))^* q_(bold(l)) integral ee^(ii (bold(l) - bold(k)) dot bold(x)) dif^3 x = sum_(bold(k)) k^2 abs(q_(bold(k)))^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$abs(dot(q)_(bold(k)))^2 + omega_(bold(k))^2 abs(q_(bold(k)))^2 = (omega_(bold(k)) slash 2)(abs(alpha_(bold(k)) - alpha_(-bold(k))^*)^2 + abs(alpha_(bold(k)) + alpha_(-bold(k))^*)^2)$で、交差する項が打ち消し合うので、$omega_(bold(k)) (abs(alpha_(bold(k)))^2 + abs(alpha_(-bold(k)))^2)$です。$bold(k)$について足すと、2~つの和は同じなので
  $ H = 1 / 2 sum_(bold(k)) omega_(bold(k)) (abs(alpha_(bold(k)))^2 + abs(alpha_(-bold(k)))^2) = sum_(bold(k)) omega_(bold(k)) abs(alpha_(bold(k)))^2 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$theta = bold(k) dot bold(x) - omega t$とすると、$dot(phi)$、#h(1.2pt)$nabla phi$、$phi$は$ee^(plus.minus ii theta)$の和で、2#sym.wj;乗の$ee^(plus.minus 2 ii theta)$の項は、$bold(k) != 0$なら箱で平均すると0です（$bold(k) = 0$では、この項が$dot(phi)^2 slash 2$と$m^2 phi^2 slash 2$のあいだで打ち消し合うので、エネルギーの密度は同じになります）。残る項から
  $ chevron.l dot(phi)^2 chevron.r = (omega abs(alpha)^2) / V, quad chevron.l (nabla phi)^2 chevron.r = (k^2 abs(alpha)^2) / (omega V), quad chevron.l phi^2 chevron.r = abs(alpha)^2 / (omega V) $
  なので、エネルギーの密度の平均は$(1 slash 2)(omega + (k^2 + m^2) slash omega) abs(alpha)^2 slash V = omega abs(alpha)^2 slash V$です。全体では$omega abs(alpha)^2$で、定理と合います。
  ]
]

#answer("s2.3", [2.3], aim: [床にもつないだおもりの列の分散関係を導き、連続の極限とくらべ、自由度の数のちがいを説明し、場の基準振動の数を見積もれること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u_j = A ee^(ii (k a j - omega t))$を入れて$ee^(ii (k a j - omega t))$で割ると
  $ -M omega^2 = K (ee^(ii k a) - 2 + ee^(-ii k a)) - M omega_0^2 = -4 K sin^2 (k a) / 2 - M omega_0^2 $
  なので、$omega^2 = omega_0^2 + (4 K slash M) sin^2(k a slash 2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$k a = 0.1$では
  $ "おもりの列" : sqrt(1 + 4 sin^2 0.05) approx 1.004983, quad "連続の極限" : sqrt(1 + 0.01) approx 1.004988 $
  で、ほとんど同じです。いっぽう$k a = pi$では、おもりの列が$sqrt(5) approx 2.24$なのに対して、連続の極限は$sqrt(1 + pi^2) approx 3.30$で、大きくちがいます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$N$~個のおもりの輪では、許される$k a$は$2 pi n slash N$（$n = 0, 1, dots, N - 1$）なので、基準振動は$N$~個です。場では$k$に上限がないので、無限に多くあります。場の$k$は間隔$2 pi slash (N a)$で並ぶので、#h(1.2pt)$abs(k) < pi slash a$の幅$2 pi slash a$の中には、およそ$(2 pi slash a) slash (2 pi slash (N a)) = N$~個あります。列の基準振動の数と同じで、列は、場の基準振動を$abs(k) < pi slash a$で打ち切ったものにあたります（角振動数が一致するのは、$k a$が小さいところだけです）。
  ]
]
