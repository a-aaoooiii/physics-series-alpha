#import "/template/physics.typ": *

#ans-chapter([第7節　ナビエ-ストークス方程式])

#answer("s7.1", [7.1], aim: [速度の勾配をひずみ速度と回転の部分に分け、粘性の応力を生むのがひずみ速度だけであることを、具体的な流れで確かめ、ずれる流れを回転と変形に分けて説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　0でない勾配は$partial v_x slash partial y = gamma$だけなので、$e_(x y) = gamma slash 2$、$r_(y x) = (0 - gamma) slash 2 = -gamma slash 2$です。渦度は$omega_z = partial v_y slash partial x - partial v_x slash partial y = -gamma$なので、$r_(y x) = omega_z slash 2$です。粘性の応力は$sigma'_(x y) = 2 eta e_(x y) = eta gamma$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$Omega = -gamma slash 2$にとると、$(gamma y, 0, 0) = (-Omega y, Omega x, 0) + (gamma y slash 2, gamma x slash 2, 0)$です。剛体回転の部分は、$e_(i j)$がすべて0なので（ステップ2）、応力を生みません。残りの$(gamma y slash 2, gamma x slash 2, 0)$は$partial v_x slash partial y = partial v_y slash partial x = gamma slash 2$なので、$r_(i j)$はすべて0、$e_(x y) = gamma slash 2$で、粘性の応力$sigma'_(x y) = eta gamma$は、すべてこの部分から生じます。ずれる流れの粒子は、角速度$-gamma slash 2$で回りながら変形していて、応力を生むのは変形の部分だけです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　ひずみ速度は
  $ e_(x x) = k, quad e_(y y) = -k, quad e_(x y) = 0 $
  なので、粘性の応力は$sigma'_(x x) = 2 eta k$と$sigma'_(y y) = -2 eta k$です。#h(1.2pt)$partial v_y slash partial x = partial v_x slash partial y = 0$なので、渦度は0です。$x$の向きに引きのばされ、$y$の向きに縮められる変形が、応力を生んでいます。
  ]
]

#answer("s7.2", [7.2], aim: [粘性の応力から粘性の力$eta nabla^2 bold(v)$を導き、応力と力のちがいを区別し、滑らない条件から板のあいだの速さと力を求められること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sigma_(x x) = -p + 2 eta thin partial v_x slash partial x$、$sigma_(x y) = eta (partial v_x slash partial y + partial v_y slash partial x)$、$sigma_(x z) = eta (partial v_x slash partial z + partial v_z slash partial x)$なので
  $ f_x = -(partial p) / (partial x) + eta ((partial^2 v_x) / (partial x^2) + (partial^2 v_x) / (partial y^2) + (partial^2 v_x) / (partial z^2)) + eta (partial) / (partial x) ((partial v_x) / (partial x) + (partial v_y) / (partial y) + (partial v_z) / (partial z)) $
  です。$2 thin partial^2 v_x slash partial x^2$のうち1~つを2~つめのかっこに、1~つを3~つめのかっこに分けました。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$v_x = k x$、$v_y = -k y$は1#sym.wj;次式なので、2~回微分すると0で、$eta nabla^2 bold(v) = bold(0)$です。一方、粘性の応力は$sigma'_(x x) = 2 eta k$、$sigma'_(y y) = -2 eta k$で0ではありません。応力がどこでも同じなので、向かい合う面の力が打ち消し合います。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　下の板を$y = 0$、上の板を$y = h$（$h = 0.50$~mm）とします。ステップ5と同じく、$u$は$y$の1#sym.wj;次式です。滑らない条件$u(0) = -U$、$u(h) = U$（$U = 0.10$~#box[m/s]）から、$u = U (2 y slash h - 1)$です。応力はどの高さでも同じで
  $ sigma_(x y) = eta (upright(d) u) / (upright(d) y) = (2 eta U) / h = (2 times 1.4 times 0.10) / (5.0 times 10^(-4)) "Pa" med = 5.6 times 10^2 "Pa" $
  です。板の面積は$0.20^2 space "m"^2 med = 0.040 space "m"^2$なので、上の板には$+x$の向きに、下の板には$-x$の向きに、それぞれ$5.6 times 10^2 times 0.040$~N $approx 22$~Nの力が要ります。
  ]
]

#answer("s7.3", [7.3], aim: [平面の流れの渦度の式を導き、粘性による広がりの厚さと時間を見積もれること。], back: [#box[第4巻第7節]の連鎖律と#box[第5節]ステップ1の渦度])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$y$#sym.wj;成分を$x$で微分した項から、$x$#sym.wj;成分を$y$で微分した項を引くと、運ばれる項は
  $ v_x (partial omega_z) / (partial x) + v_y (partial omega_z) / (partial y) + (partial v_x) / (partial x) (partial v_y) / (partial x) + (partial v_y) / (partial x) (partial v_y) / (partial y) - (partial v_x) / (partial y) (partial v_x) / (partial x) - (partial v_y) / (partial y) (partial v_x) / (partial y) $
  です。最後の4~つの項をまとめると
  $ ((partial v_x) / (partial x) + (partial v_y) / (partial y)) ((partial v_y) / (partial x) - (partial v_x) / (partial y)) = (nabla dot bold(v)) omega_z $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$partial s slash partial t = -s slash (2 t)$、#h(1.2pt)$partial s slash partial y = 1 slash sqrt(nu t)$なので
  $ (partial u) / (partial t) = -U s / (2 t) F'(s), quad (partial^2 u) / (partial y^2) = U / (nu t) F''(s) $
  です。拡散方程式に入れて$U slash t$でわると、$F'' + (s slash 2) F' = 0$です（条件は$F(0) = 1$、$s -> infinity$で$F -> 0$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$L^2 = 1.0 times 10^(-4) space "m"^2$なので、水では$1.0 times 10^(-4) slash (1.0 times 10^(-6))$~s $= 1.0 times 10^2$~s、空気では$1.0 times 10^(-4) slash (1.5 times 10^(-5))$~s $approx 6.7$~sです。粘性だけでは、運動量はゆっくりとしか伝わりません。
  ]
]
