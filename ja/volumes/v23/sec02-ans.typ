#import "/template/physics.typ": *

#ans-chapter([第2節　平面電磁波])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [$z + c t$ の関数の波が $-z$ の向きに進むことを読み取り、ファラデーの法則から磁場を求めて、逆向きに進む波では磁場の向きが逆になることを確かめること。])[
  #strong[(1)]　$cos(k z + omega t) = cos(k (z + c t))$ は $z + c t$ の関数なので、$-z$ の向きに速さ $c$ で進みます。

  #strong[(2)]　ファラデーの法則の $y$ 成分は
  $ (partial B_y) / (partial t) = -(partial E_x) / (partial z) = k E_0 sin(k z + omega t) $
  です。時刻で積分して（時間によらない部分は0）
  $ bold(B) = -k / omega E_0 cos(k z + omega t) bold(e)_y = -E_0 / c cos(k z + omega t) bold(e)_y $
  です。定理を、進む向き $hat(bold(k)) = -bold(e)_z$ で使うと
  $ bold(B) = 1 / c (-bold(e)_z) times bold(E) = -E_0 / c cos(k z + omega t) (bold(e)_z times bold(e)_x) = -E_0 / c cos(k z + omega t) bold(e)_y $
  で、一致します。$+z$ の向きに進む波と比べて、磁場の向きが逆です。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [斜めに進む平面電磁波の磁場を、外積で成分ごとに求めること。電場の振動の向きは、進む向きに垂直でなければならないこと（横波）を使うこと。])[
  #strong[(1)]　$bold(e)_x times bold(e)_z = -bold(e)_y$、$bold(e)_y times bold(e)_z = bold(e)_x$ なので
  $ bold(B) = 1 / c hat(bold(k)) times bold(E) = E_0 / (sqrt(2) c) cos(bold(k) dot bold(r) - omega t) (1, -1, 0) $
  です。$bold(E)$ は $z$ 成分だけ、$bold(B)$ は $z$ 成分が0なので、$bold(E) dot bold(B) = 0$ です。$abs((1, -1, 0)) = sqrt(2)$ なので、$abs(bold(B)) = (E_0 \/ c) abs(cos(bold(k) dot bold(r) - omega t)) = abs(bold(E)) \/ c$ です。

  #strong[(2)]　前者はとれますが、後者はとれません。電場は進む向きに垂直です。$(bold(e)_x-bold(e)_y) \/ sqrt(2)$ と $hat(bold(k))$ の内積は $(1-1) \/ 2=0$ です。一方、$(bold(e)_x+bold(e)_y) \/ sqrt(2)$ は進む向きそのものです。
]
]

#answer("s2.3", [2.3], aim: [逆向きに進む2つの平面電磁波を重ねた定在波で、電場と磁場が、場所でも時刻でも位相が90度ずれることを確かめ、進む波との違いを説明すること。磁場から電場を求め直せることも確かめること。])[
  #strong[(1)]　$cos(alpha - beta) - cos(alpha + beta) = 2 sin alpha sin beta$ を $alpha = k z$、$beta = omega t$ で使うと
  $ bold(E) = 2 E_0 sin(k z) sin(omega t) bold(e)_x $
  です。$z = 0$ ではいつも $bold(E) = bold(0)$ です。

  #strong[(2)]　$bold(E)_1$ は $+z$ の向き、$bold(E)_2$ は $-z$ の向きに進むので
  $ bold(B)_1 = 1 / c bold(e)_z times bold(E)_1 = E_0 / c cos(k z - omega t) bold(e)_y, quad bold(B)_2 = 1 / c (-bold(e)_z) times bold(E)_2 = E_0 / c cos(k z + omega t) bold(e)_y $
  です。$cos(alpha - beta) + cos(alpha + beta) = 2 cos alpha cos beta$ から
  $ bold(B) = (2 E_0) / c cos(k z) cos(omega t) bold(e)_y $
  です。

  #strong[(3)]　どちらの振幅も0でない場所では、電場は $sin(omega t)$、磁場は $cos(omega t)$ で振動するので、時刻の位相が90度ずれています。電場が最大の時刻に磁場は0で、その逆も成り立ちます。場所についても、電場が0になる点（$sin k z = 0$）で磁場の振幅が最大です。進む平面電磁波では、電場と磁場はいつも同じ位相で、同時に最大になります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$bold(E)_2$ は $-z$ の向きに進むので $hat(bold(k)) = -bold(e)_z$ で
  $ bold(E) = -c (-bold(e)_z) times bold(B)_2 = E_0 cos(k z + omega t) (bold(e)_z times bold(e)_y) = -E_0 cos(k z + omega t) bold(e)_x $
  となり、$bold(E)_2$ に戻ります。重ねた $bold(E)$ と $bold(B)$ のあいだには、(3) のとおり位相がずれるので、この関係は成り立ちません。
  ]
]
