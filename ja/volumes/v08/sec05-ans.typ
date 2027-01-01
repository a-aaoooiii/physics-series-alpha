#import "/template/physics.typ": *

#ans-chapter([第5節　行列式])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [2行2列の行列式を、定義の式で計算すること。行列式が0になることを、列が平行で平行四辺形がつぶれることと結びつけること。])[
  #strong[(1)]　定義の式で計算すると、次のとおりです。
  $ det mat(3, 1; 2, 4) = 3 times 4 - 1 times 2 = 10 $

  #strong[(2)]　同じように計算すると
  $ det mat(2, -4; -1, 2) = 2 times 2 - (-4) times (-1) = 4 - 4 = 0 $
  です。2列目の $(-4, 2)$ は1列目の $(2, -1)$ の $-2$ 倍で、2つの列は平行です。平行な2つのベクトルが作る平行四辺形はつぶれていて、面積は0です。2つの列は1次従属です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [3行3列の行列式を、6つの項の式と掃き出し法で計算すること。行列式が0かどうかと1次独立かどうかが一致し、0なら平行六面体がつぶれることを確かめること。])[
  #strong[(1)]　6つの項を順に計算します。
  $ 1 dot 1 dot 5 + 0 dot 1 dot 2 + 2 dot 0 dot 1 - 2 dot 1 dot 2 - 0 dot 0 dot 5 - 1 dot 1 dot 1 = 5 + 0 + 0 - 4 - 0 - 1 = 0 $
  行列式は0で、列は1次従属です。確認問題4.1(1) で、$(2, 1, 5) = 2 (1, 0, 2) + (0, 1, 1)$ と書けたことと合っています。3つの列は同じ平面の上にあり、体積は0です。

  #strong[(2)]　同じように
  $ 1 dot 2 dot 6 + 1 dot 3 dot 1 + 1 dot 1 dot 3 - 1 dot 2 dot 1 - 1 dot 1 dot 6 - 1 dot 3 dot 3 = 12 + 3 + 3 - 2 - 6 - 9 = 1 $
  です。掃き出し法でも、2行目と3行目から1行目を引き、3行目から2行目の2倍を引くと、対角の成分が $1$、$1$、$1$ の上三角の形になり、行列式は $1 times 1 times 1 = 1$ です（どの操作も行列式を変えません）。

  行列式は0でないので、列は1次独立です。確認問題4.1(2) の結果と合っています。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [2つのベクトルの外積の $z$ 成分が、それらを列に並べた行列の行列式であることを使って、面積速度を求めること。行列式の符号から、回る向きを読むこと。])[
  $bold(r)$ と $bold(v)$ を列に並べた行列の行列式は
  $ det mat(3.0, 2.0; 4.0, 1.0) = 3.0 times 1.0 - 2.0 times 4.0 = -5.0 $
  です（単位は m²/s）。これは $bold(r) times bold(v)$ の $z$ 成分 $x v_y - y v_x$ なので、面積速度は
  $ 1 / 2 |bold(r) times bold(v)| = 1 / 2 times abs(-5.0) = 2.5 space "m"^2"/s" $
  です。行列式が負なので、$bold(r)$ から $bold(v)$ へは時計回りです。少しあとの位置 $bold(r) + bold(v) Delta t$ は $bold(r)$ から時計回りの側にずれるので、質点は O のまわりを時計回りに回っています（$x$ 軸を右、$y$ 軸を上に描いた図で見たとき）。
]
]

#block(breakable:false)[
#answer("s5.4", [5.4], aim: [行列の積を計算し、積の行列式が行列式の積になることを、数の例と、一般の2行2列の計算で確かめること。])[
  #strong[(1)]　$det A = 1 times 4 - 2 times 3 = -2$、$det B = 0 times 2 - 1 times (-1) = 1$ です。確認問題2.1 の答えから
  $ det(A B) = det mat(-2, 5; -4, 11) = -22 + 20 = -2, quad det(B A) = det mat(3, 4; 5, 6) = 18 - 20 = -2 $
  で、どちらも $det A det B = -2 times 1 = -2$ に等しくなります。$A B != B A$ でも、行列式は等しくなります。

  #strong[(2)]　積は
  $ P Q = mat(a e + b g, a f + b h; c e + d g, c f + d h) $
  です。その行列式の2つの積を展開すると
  $ (a e + b g)(c f + d h) &= a c e f + a d e h + b c f g + b d g h \
  (a f + b h)(c e + d g) &= a c e f + a d f g + b c e h + b d g h $
  です。引き算すると、$a c e f$ と $b d g h$ が消えて
  $ det(P Q) &= a d e h + b c f g - a d f g - b c e h \
  &= a d (e h - f g) - b c (e h - f g) = (a d - b c)(e h - f g) $
  で、$det P det Q$ に等しくなります。
]
]
