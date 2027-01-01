#import "/template/physics.typ": *

#ans-chapter([第7節　波動方程式のグリーン関数])

#answer("s7.1", [7.1], aim: [3次元のフーリエ変換が、1次元の変換を3つかけたものであることと、ラプラシアンが $-k^2$ 倍に変わることを、具体的な関数で確かめること。])[
  #strong[(1)]　$ee^(-r^2 \/ (2 sigma^2)) = ee^(-x^2 \/ (2 sigma^2)) ee^(-y^2 \/ (2 sigma^2)) ee^(-z^2 \/ (2 sigma^2))$、$ee^(-ii bold(k) dot bold(r)) = ee^(-ii k_x x) ee^(-ii k_y y) ee^(-ii k_z z)$ なので、積分は3つの1次元の積分の積です。第10巻第7節から、それぞれ $sigma sqrt(2 pi) ee^(-sigma^2 k_x^2 \/ 2)$ などで
  $ tilde(f)(bold(k)) = (sigma sqrt(2 pi))^3 ee^(-sigma^2 (k_x^2 + k_y^2 + k_z^2) \/ 2) = (2 pi)^(3 \/ 2) sigma^3 ee^(-sigma^2 k^2 \/ 2) $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$x$ で2回微分すると
  $ (partial f) / (partial x) = -x / sigma^2 f, quad (partial^2 f) / (partial x^2) = (x^2 / sigma^4 - 1 / sigma^2) f $
  なので、3つの向きを足すと
  $ #h(1.5pt) nabla^2 f = (r^2 / sigma^4 - 3 / sigma^2) f $
  です。$E = ee^(-sigma^2 k^2 \/ 2)$ と書き、$bold(k) = (k, 0, 0)$ で各項を変換します。
  - $x^2 f$：$x$ の積分が与えられた式で、$y$ と $z$ の積分はそれぞれ $sigma sqrt(2 pi)$ です。変換は $(2 pi)^(3 \/ 2) sigma^5 (1 - sigma^2 k^2) E$ です。
  - $y^2 f$：$y$ の積分は、与えられた式で $k = 0$ とした $sigma^3 sqrt(2 pi)$、$x$ の積分は $sigma sqrt(2 pi) E$、$z$ の積分は $sigma sqrt(2 pi)$ です。変換は $(2 pi)^(3 \/ 2) sigma^5 E$ です。$z^2 f$ も同じです。
  合わせると
  $ 1 / sigma^4 (2 pi)^(3 \/ 2) sigma^5 (3 - sigma^2 k^2) E - 3 / sigma^2 (2 pi)^(3 \/ 2) sigma^3 E = -(2 pi)^(3 \/ 2) sigma^3 k^2 E = -k^2 tilde(f) $
  です。
  ]
]

#pagebreak(weak:true)
#answer("s7.2", [7.2], aim: [波数ごとの応答が、たたかれた振動子の動きと同じであることと、$k = 0$ の成分が空間の積分を表すことを、デルタ関数の計算で確かめ、極の置き方で、原因のあとに応答する解と先に応答する解が分かれることを、留数定理で確かめること。])[
  #strong[(1)]　$t -> +0$ では、$sin(c k t) -> 0$ なので $tilde(G) -> 0$ です。時刻で微分すると
  $ (partial tilde(G)) / (partial t) = c times (c k cos c k t) / k = c^2 cos c k t $
  で、$t -> +0$ で $c^2$ です。$t < 0$ では止まっていたので、速さにあたる $partial tilde(G) \/ partial t$ が、$t = 0$ で0から $c^2$ へ飛びます。

  質量 $1 \/ c^2$ の振動子が力積1を受けると、速さは $1 \/ (1 \/ c^2) = c^2$ だけ大きくなり、計算結果と一致します。位置にあたる $tilde(G)$ は、飛ばずにつながっています。

  #strong[(2)]　$k -> 0$ では $sin(c k t) approx c k t$ なので、$tilde(G) -> c times c k t \/ k = c^2 t$ です。一方、変換の式で $bold(k) = bold(0)$ とすると、$tilde(G)(bold(0), t) = integral G dif V$ です。球の殻に分けると $dif V = 4 pi r^2 dif r$ なので
  $ integral G dif V = integral_0^infinity (delta(t - r \/ c)) / (4 pi r) 4 pi r^2 dif r = integral_0^infinity r thin c delta(r - c t) dif r = c times c t = c^2 t $
  です（$delta(t - r \/ c) = c delta(r - c t)$、$t > 0$）。2つは一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　極は $plus.minus c k + ii epsilon$ で、上半分にあります。$t > 0$ では下の半円で閉じ、極がないので0です。$t < 0$ では上の半円で閉じます（反時計回り）。留数の和は、$epsilon -> 0$ で本文と同じ $ii c sin(c k t) \/ k$ なので、$2 pi ii \/ (2 pi) = ii$ をかけて $tilde(G) = ii times ii c sin(c k t) \/ k = -c sin(c k t) \/ k$ です。源の時刻より前に応答があり、源の時刻に消える解（手が止まりやすいところ）です。
  ]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [遅れた時刻の式を点の源に使い、波の殻の厚さが源の続いた時間で決まることを、身近な数値で確かめること。])[
  #strong[(1)]　ステップ5の式に $f = q delta^3 (bold(r)') g(t')$ を入れると、体積の積分は $bold(r)' = bold(0)$ の値を取り出すので
  $ psi(bold(r), t) = (q g(t - r \/ c)) / (4 pi r) $
  です。源の時間の変化の形が、そのまま時間 $r \/ c$ だけ遅れて、$1 \/ r$ の大きさで届きます。

  #strong[(2)]　$g(t - r \/ c)$ が1になるのは、$0 < t - r \/ c < tau$、つまり $r \/ c < t < r \/ c + tau$ のあいだです。それ以外の時刻では0です。

  #strong[(3)]　届き始めるのは $r \/ c = 34 \/ 340$~s $= 0.10$~s、終わるのは $0.10 "s" + 1.0 "ms" = 0.101$~s です。殻の厚さは $c tau = 340 times 1.0 times 10^(-3)$~m $= 0.34$~m です。
]
]
