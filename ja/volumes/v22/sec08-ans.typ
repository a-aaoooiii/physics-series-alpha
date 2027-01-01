#import "/template/physics.typ": *

#ans-chapter([第8節　物質中のマクスウェル方程式])

#answer("s8.1", [8.1], aim: [物質中のマクスウェル方程式から自由な電荷の保存を導き、$partial bold(D) \/ partial t$ のどれだけが分極電流かを求め、正負の電荷が両方動いても分極電流が $partial bold(P) \/ partial t$ になることを確かめること。])[
  #strong[(1)]　$op("rot") bold(H) = bold(J)_upright(f) + partial bold(D) \/ partial t$ の両辺の発散をとります。回転の発散はいつも0なので、左辺は0です。右辺は、時間の微分と発散の順番を入れかえて $op("div") bold(D) = rho_upright(f)$ を使うと
  $ 0 = op("div") bold(J)_upright(f) + partial / (partial t) op("div") bold(D) = op("div") bold(J)_upright(f) + (partial rho_upright(f)) / (partial t) $
  です。自由な電荷は保存します。

  #strong[(2)]　$bold(D) = epsilon bold(E) = epsilon_upright(r) epsilon_0 bold(E)$ なので、$bold(P) = bold(D) - epsilon_0 bold(E) = (1 - 1 \/ epsilon_upright(r)) bold(D)$ です。比誘電率は一定です。両辺を時間で微分すると
  $ (partial bold(P))/(partial t) = (1 - 1/epsilon_upright(r)) (partial bold(D))/(partial t) $
  です。分極電流が占める割合は、右辺の係数 $(epsilon_upright(r)-1) \/ epsilon_upright(r)$ です。たとえば比誘電率が5なら、変位電流の80%が分極電流で、残りの20%が $epsilon_0 partial bold(E) \/ partial t$ の分です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　電流の密度は $rho_0 bold(v)_+ + (-rho_0) bold(v)_- = rho_0 (bold(v)_+ - bold(v)_-)$ です。ずれ $bold(d)$ は2つの速度の差で変わるので、$partial bold(d) \/ partial t = bold(v)_+ - bold(v)_-$ で、電流の密度は $rho_0 partial bold(d) \/ partial t = partial bold(P) \/ partial t$ です。
  ]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [すき間のある鉄の輪の式を使い、すき間が磁場を大きく左右すること、$mu_upright(r)$ が大きい極限では磁場がすき間の幅で決まることを説明すること。])[
  #strong[(1)]　磁束は鉄の中でもすき間でも同じです。輪に沿って $bold(H)$ を1周積分すると、
  $ B/(mu_upright(r) mu_0) (2 pi R-g) + B/mu_0 g = N I $
  です。$B=mu_0 N I \/ (g+(2 pi R-g) \/ mu_upright(r))$ の分母を計算します。
  $ g + (2 pi R - g) / mu_upright(r) = 2.0 times 10^(-3) + (0.628 - 0.002) / 2000 approx 2.0 times 10^(-3) + 3.1 times 10^(-4) approx 2.3 times 10^(-3) "m" $
  です。$mu_0 N I = 4 pi times 10^(-7) times 250 approx 3.14 times 10^(-4)$~T·m なので
  $ B approx (3.14 times 10^(-4)) / (2.3 times 10^(-3)) approx 0.14 "T" $
  です。すき間が $1.0$~mm のときは同じ式で約 $0.24$~T ですから、すき間を2倍にすると磁場の大きさはもとの約6割になります。

  #strong[(2)]　分母の第2項が0に近づくので、$B$ は $mu_0 N I \/ g$ に近づきます。磁場は、巻き線の電流 $N I$ とすき間の幅 $g$ だけで決まり、鉄の性質にはよりません。鉄の中の $H = B \/ (mu_upright(r) mu_0)$ は0に近づき、$bold(H)$ の循環 $N I$ はすべて、すき間の $H g$ で使われるからです。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [境界条件（磁場）を使って、鉄の表面のすぐ外の磁場を求め、磁場が鉄の面からほぼ垂直に出ることを数で確かめること。])[
  #strong[(1)]　$bold(B)$ の法線成分はつながるので、外の法線成分は
  $ B_n = 1.5 times cos 60 degree = 0.75 "T" $
  です。$bold(H)$ の接線成分もつながります。中の $bold(H)$ の接線成分は $1.5 times sin 60 degree \/ (1500 mu_0)$ なので、外の $bold(B)$ の、表面に平行な成分は
  $ B_t = mu_0 times (1.5 times sin 60 degree) / (1500 mu_0) = (1.30) / 1500 approx 8.7 times 10^(-4) "T" $
  です。

  #strong[(2)]　大きさは
  $ sqrt(0.75^2 + (8.7 times 10^(-4))^2) approx 0.75 "T" $
  です。法線となす角 $theta$ は $tan theta = 8.7 times 10^(-4) \/ 0.75 approx 1.16 times 10^(-3)$ から、$theta approx 0.066 degree$ です。磁場は、鉄の面からほぼ垂直に出ていきます。
]
]
