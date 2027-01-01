#import "/template/physics.typ": *

#ans-chapter([第6節　ポテンシャルで書く])

#answer("s6.1", [6.1], aim: [ポテンシャルから電場と磁場を計算して2つの法則が自動的に満たされることを確かめ、ポテンシャルの方程式に代入して、$omega$ と $k$ の関係を導くこと。])[
  #strong[(1)]　$phi = 0$ なので
  $ bold(E) = -(partial bold(A)) / (partial t) = (0, A_0 omega cos (k x - omega t), 0) $
  です。$bold(A)$ は $y$ 成分だけで、それは $x$ と $t$ だけによるので、$op("rot") bold(A)$ は $z$ 成分 $partial A_y \/ partial x$ だけで
  $ bold(B) = (0, 0, A_0 k cos (k x - omega t)) $
  です。$bold(B)$ は $z$ 成分だけで、それは $z$ によらないので、$op("div") bold(B) = 0$ です。$op("rot") bold(E)$ は $z$ 成分 $partial E_y \/ partial x = -A_0 omega k sin (k x - omega t)$ だけで、$-partial bold(B) \/ partial t$ と等しく、ファラデーの法則も満たします。

  どちらも、ステップ3のとおり $phi$ と $bold(A)$ の選び方によりません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$op("div") bold(A) = partial A_y \/ partial y = 0$ で $phi = 0$ なので、1つめの式は $0 = 0$ です。2つめの式は
  $ nabla^2 bold(A) - mu_0 epsilon_0 (partial^2 bold(A)) / (partial t^2) = bold(0) $
  になり、その $y$ 成分は
  $ (-k^2 + mu_0 epsilon_0 omega^2) A_0 sin (k x - omega t) = 0 $
  なので、$omega^2 = k^2 \/ (mu_0 epsilon_0)$、つまり $omega \/ k = 1 \/ sqrt(mu_0 epsilon_0)$ です（$omega$ と $k$ を正とします）。(1) の場は、速さ $omega \/ k = 1 \/ sqrt(mu_0 epsilon_0)$ で $x$ の向きに進む波で、第23巻で調べる電磁波の例です。
  ]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [直線電流のベクトルポテンシャルから磁場を求め直すこと。電流が変わるときの電場を $-partial bold(A) \/ partial t$ で求め、2点の差がファラデーの法則と合うことに気づくこと。])[
  #strong[(1)]　$A_z = -(mu_0 I \/ (2 pi)) ln (s \/ s_0)$ なので
  $ -(partial A_z) / (partial s) = (mu_0 I) / (2 pi) times 1 / s $
  で、磁場は軸を囲む向きに $mu_0 I \/ (2 pi s)$ です。直線電流の磁場と一致します。

  #strong[(2)]　$bold(E) = -partial bold(A) \/ partial t$ の $z$ 成分は
  $ E_z = (mu_0) / (2 pi) (upright(d) I) / (upright(d) t) ln s / s_0 $
  なので
  $ E_z (s_2) - E_z (s_1) = (mu_0) / (2 pi) (upright(d) I) / (upright(d) t) ln s_2 / s_1 $
  です。差は $s_0$ によりません。軸を含む面の上で、$s_1$ と $s_2$ のあいだに長さ $ell$ の長方形をとると、それを通る磁束は $(mu_0 I ell \/ (2 pi)) ln (s_2 \/ s_1)$ で、ファラデーの法則から、長方形にそった電場の線積分 $(E_z (s_2) - E_z (s_1)) ell$ の大きさは、その変わる割合に等しくなります。

  上の結果と合っています。1つ1つの点の $E_z$ の値は $s_0$ で変わります。$s_0$ を変えても $bold(B)$ は同じですが、$phi = 0$ のままだと、$E_z$ に場所によらない値が足されるからです。

  どの $s_0$ をとるかは、電流がどこを通ってもどってくるかで決まり（半径 $R$ の筒を通ってもどるなら $s_0 = R$）、無限に長い1本の導線だけでは決まりません。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [ポテンシャルの2つの方程式を組み合わせて、電荷の保存を導くこと。])[
  1つめの式を $t$ で微分すると
  $ (partial) / (partial t) nabla^2 phi + (partial^2) / (partial t^2) op("div") bold(A) = -1 / epsilon_0 (partial rho) / (partial t) $
  です。2つめの式の発散をとると、$op("div") (nabla f) = nabla^2 f$ と、$op("div")$ と $nabla^2$、$partial \/ partial t$ の順序を入れかえられることから
  $ nabla^2 op("div") bold(A) - mu_0 epsilon_0 (partial^2) / (partial t^2) op("div") bold(A) - nabla^2 op("div") bold(A) - mu_0 epsilon_0 (partial) / (partial t) nabla^2 phi = -mu_0 op("div") bold(J) $
  で、$nabla^2 op("div") bold(A)$ の2つの項は打ち消し合います。両辺を $-mu_0 epsilon_0$ で割ると
  $ (partial^2) / (partial t^2) op("div") bold(A) + (partial) / (partial t) nabla^2 phi = 1 / epsilon_0 op("div") bold(J) $
  です。左辺は1つめの式の左辺と同じなので、$-(1 \/ epsilon_0) partial rho \/ partial t = (1 \/ epsilon_0) op("div") bold(J)$、つまり $partial rho \/ partial t + op("div") bold(J) = 0$ です。
]
]
