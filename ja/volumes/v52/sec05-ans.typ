#import "/template/physics.typ": *

#ans-chapter([第5節　格子振動])

#answer("s5.1", [5.1], aim: [同じ原子の列の分散関係を描き、群速度と位相速度をグラフの傾きとして求め、ばね定数と質量から音速と最大の振動数を計算できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k > 0$で$omega = 2 sqrt(C slash M) sin(k a slash 2)$なので
  $ v_"g" = (dif omega) / (dif k) = a sqrt(C / M) cos(k a slash 2) $
  です。正の側から$k$を0に近づけると$cos(k a slash 2)$は1に近づくので、$v_"g" -> a sqrt(C slash M)=v$です。負の側では傾きの符号が逆です。$k=pi slash a$では$cos(pi slash 2)=0$なので$v_"g"=0$です。図5.1の青い線で確かめられます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$k a slash 2 = pi slash 6$なので、$omega = 2 sqrt(C slash M) sin(pi slash 6) = sqrt(C slash M)$です。
  $ omega / k = (sqrt(C slash M)) / (pi slash (3 a)) = 3 / pi v approx 0.955 v, quad v_"g" = v cos(pi / 6) approx 0.866 v $
  で、位相速度は原点とグラフの点を結ぶ直線の傾き、群速度はその点の接線の傾きです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$sqrt(C slash M) = sqrt(20 slash (1.0 times 10^(-25))) = 1.41 times 10^13 space "s"^(-1)$なので
  $ v = a sqrt(C / M) = 0.30 times 10^(-9) times 1.41 times 10^13 approx 4.2 times 10^3 "m/s" $
  です。最大の角振動数と振動数は、次のとおりです。
  $ omega_"max" = 2 sqrt(C / M) approx 2.8 times 10^13 "rad/s", quad omega_"max" / (2 pi) approx 4.5 times 10^12 "Hz" $
  ]
]

#answer("s5.2", [5.2], aim: [2~種類の原子の列の分散関係を行列式から導き、特別な波数での角振動数とすき間を求め、同じ質量の場合を同じ原子の列と結びつけられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　係数の行列式は
  $ (2 C - M_1 omega^2)(2 C - M_2 omega^2) - C^2 (1 + ee^(-ii k a))(1 + ee^(ii k a)) $
  です。$(1 + ee^(-ii k a))(1 + ee^(ii k a)) = 2 + 2 cos k a = 4 cos^2 (k a slash 2)$なので、展開すると
  $ M_1 M_2 omega^4 - 2 C (M_1 + M_2) omega^2 + 4 C^2 (1 - cos^2 (k a slash 2)) $
  で、$1 - cos^2 = sin^2$から、これを0とおいた式が分散関係です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ステップ5の値に$M_1 = 2 m$、$M_2 = m$を入れます。$k = 0$では、音響モードが0、光学モードが$sqrt(2 C (1 slash (2 m) + 1 slash m)) = sqrt(3) sqrt(C slash m) approx 1.73 sqrt(C slash m)$です。$k = pi slash a$では、音響モードが$sqrt(2 C slash (2 m)) = sqrt(C slash m)$、光学モードが$sqrt(2 C slash m) approx 1.41 sqrt(C slash m)$です。すき間は$sqrt(C slash m) < omega < sqrt(2) sqrt(C slash m)$で、幅は$(sqrt(2) - 1) sqrt(C slash m) approx 0.41 sqrt(C slash m)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$M_1 = M_2 = M$では、根号の中が$4 M^2 (1 - sin^2 (k a slash 2)) = 4 M^2 cos^2 (k a slash 2)$で、#h(1.2pt)$abs(k) <= pi slash a$では$cos(k a slash 2) >= 0$なので
  $ omega^2 = (2 C) / M (1 plus.minus cos(k a slash 2)) $
  です。$1 + cos x = 2 cos^2 (x slash 2)$、$1 - cos x = 2 sin^2 (x slash 2)$から、$omega = 2 sqrt(C slash M) cos(k a slash 4)$と$2 sqrt(C slash M) abs(sin(k a slash 4))$です。$k = pi slash a$では、どちらも$sqrt(2) sqrt(C slash M)$で、すき間はありません。

  間隔$a slash 2$の同じ原子の列の分散関係$2 sqrt(C slash M) abs(sin(k a slash 4))$（ゾーンは$abs(k) <= 2 pi slash a$）の、#h(1.2pt)$abs(k) > pi slash a$の部分を$2 pi slash a$だけずらすと、$k' = k - 2 pi slash a$として$sin(k a slash 4) = cos(k' a slash 4)$で、上の枝になります。同じ振動を、2~倍の単位胞で数え直しただけです。
  ]
]

#answer("s5.3", [5.3], aim: [音響モードの音速を、分散関係と列の硬さの両方から求め、境目での原子の動き方と、3~次元の枝の数を説明できること。], back: [#box[第2巻]#sym.wj;#box[第4節]のテイラー展開と#box[第1節]ステップ2の食塩の基本構造])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$k$が小さいと$sin^2 (k a slash 2) approx k^2 a^2 slash 4$で、2#sym.wj;次方程式の小さいほうの解は、$omega^4$の項を無視して
  $ omega^2 approx (4 C^2 dot k^2 a^2 slash 4) / (2 C (M_1 + M_2)) = (C a^2) / (2 (M_1 + M_2)) k^2 $
  です。$omega = v k$とおくと$v = a sqrt(C slash (2 (M_1 + M_2)))$です。単位胞の中の2~本のばね（ばね定数$C$）をつなぐと、ばね定数$C slash 2$の1~本のばねと同じなので、列の硬さは$(C slash 2) a$、線密度は$(M_1 + M_2) slash a$で、#h(1.2pt)$sqrt(((C slash 2) a) slash ((M_1 + M_2) slash a))$は、この$v$と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$k = pi slash a$では$1 + ee^(minus.plus ii pi) = 0$なので、ステップ4の2~つの式は、次の2~つに分かれます。
  $ (2 C - M_1 omega^2) A = 0, quad (2 C - M_2 omega^2) B = 0 $
  下の枝$omega^2 = 2 C slash M_1$では、$2 C - M_2 omega^2 = 2 C (1 - M_2 slash M_1) != 0$なので$B = 0$で、原子1だけが動きます。上の枝$omega^2 = 2 C slash M_2$では、同じく$A = 0$で、原子2だけが動きます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　食塩の単位胞には、NaとClの2~つの原子があるので（$p = 2$）、基準振動は$3 times 2 times N = 6 N$~個です。枝は6~本で、音響モードが3~本、光学モードが3~本です。銅は$p = 1$なので、基準振動は$3 N$~個、枝は3~本で、すべて音響モードです。
  ]
]
