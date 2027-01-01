#import "/template/physics.typ": *

#ans-chapter([第4節　共変微分])

#answer("s4.1", [4.1], aim: [極座標のクリストッフェル記号を計量の式から求め、回る流れの共変微分と計量の共変微分を計算し、成分が一定でも共変微分が0でない理由を、基底の変わり方で説明できること。], back: [#study-ref("fig-4.1")[図4.1]の基底、#box[第4節]ステップ5の計量の微分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　微分が0でないのは$partial_r g_(phi phi) = 2 r$だけです。$g^(r r) = 1$、$g^(phi phi) = 1 slash r^2$なので
  $ Gamma^r_(phi phi) = 1 / 2 g^(r r) (-partial_r g_(phi phi)) = -r, quad Gamma^phi_(r phi) = Gamma^phi_(phi r) = 1 / 2 g^(phi phi) partial_r g_(phi phi) = 1 / r $
  です。ほかの組み合わせは、#h(1.2pt)$partial_r g_(phi phi)$を含まないので0です。基底の微分から求めたステップ2の値と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　成分は一定なので、偏微分はすべて0で、$Gamma$の項だけが残ります。
  $ nabla_r V^r = 0, quad nabla_r V^phi = Gamma^phi_(r phi) V^phi = 1 / r, quad nabla_phi V^r = Gamma^r_(phi phi) V^phi = -r, quad nabla_phi V^phi = Gamma^phi_(phi r) V^r = 0 $
  です。成分は一定でも、基底$bold(e)_r$の向きと、$bold(e)_phi$の向きと長さが場所によって変わるので、流れ$bold(V) = bold(e)_phi$（直交座標では$(-y, x)$）は、場所によって向きも大きさも変わります。

  $Gamma$の項が、その基底の変わり方です。添字を下げると$nabla_r V_phi = r^2 times 1 slash r = r$、#h(1.2pt)$nabla_phi V_r = -r$で、入れかえると符号が変わります。

  速度の場$(-y, x)$を直交座標で微分した行列も、同じように反対称です。回る流れは、ずれ（ひずみ）のない、そのままの回転です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$partial_r g_(phi phi) = 2 r$、$2 Gamma^phi_(r phi) g_(phi phi) = 2 times (1 slash r) times r^2 = 2 r$なので、差は0です。
  ]
]

#answer("s4.2", [4.2], aim: [球面のクリストッフェル記号を使って、曲線の加速度の成分を計算し、赤道と緯線のちがいを説明できること。], back: [#study-ref("read-4")[解説例「極座標の加速度」]、#box[第4節]ステップ6の球面])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$g_(theta theta)=a^2,g_(phi phi)=a^2 sin^2 theta$です。$Gamma^theta_(phi phi)=-g^(theta theta) partial_theta g_(phi phi) slash 2=-sin theta cos theta$なので、$a^theta = dot.double(theta) - sin theta cos theta thin dot(phi)^2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$theta = pi slash 2$で一定なので$dot.double(theta)=0$です。また$dot(phi)=omega$です。(1)に入れると
  $ a^theta=0-sin(pi slash 2) cos(pi slash 2) thin omega^2=0 $
  です。ここで測る加速度は球面に沿った成分です。空間の中では円運動なので、球の中心に向かう加速度$a omega^2$があります。赤道ではこの向きが球面に垂直です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$a^theta = -sin theta_0 cos theta_0 thin omega^2$で、$0 < theta_0 < pi slash 2$では負です。$theta$が減る向き、つまり北極の向きの加速度が要ります。例えば$theta_0=pi slash 4$なら
  $ a^theta=-frac(sqrt(2),2) frac(sqrt(2),2) omega^2=-frac(omega^2,2) $
  です。南向きの単位ベクトルに沿った成分に直すと、基底の長さ$a$をかけて$-a omega^2 slash 2$です。緯線に沿って進むには、面の上で北極のほうへ曲がり続ける必要があり、緯線は球面の上の「まっすぐな線」ではありません（#box[第6節]の測地線）。
  ]
]

#answer("s4.3", [4.3], aim: [共変ベクトルの共変微分の符号を導き、球座標のクリストッフェル記号と、勾配の共変微分を計算できること。], back: [#box[第1節]ステップ4のスカラー、#box[第4節]の定義「共変微分とクリストッフェル記号」])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$W_i V^i$はスカラーなので、共変微分は偏微分で、$(partial_j W_i) V^i + W_i partial_j V^i$です。一方、積の微分の規則で書くと$(nabla_j W_i) V^i + W_i (partial_j V^i + Gamma^i_(j k) V^k)$です。2~つを等しいとおき、$W_i Gamma^i_(j k) V^k$の和をとる文字を入れかえて$W_k Gamma^k_(j i) V^i$とすると、どんな$V^i$でも成り立つことから
  $ nabla_j W_i = partial_j W_i - Gamma^k_(j i) W_k $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$g_(r r) = 1$、$g_(theta theta) = r^2$、$g_(phi phi) = r^2 sin^2 theta$です。
  $ Gamma^r_(theta theta) = -1 / 2 partial_r g_(theta theta) = -r, quad Gamma^r_(phi phi) = -1 / 2 partial_r g_(phi phi) = -r sin^2 theta, quad Gamma^theta_(r theta) = 1 / (2 r^2) partial_r g_(theta theta) = 1 / r $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$partial_r f = 2 r$、#h(1.2pt)$partial_phi f = 0$です。#h(1.2pt)$nabla_j partial_i f = partial_j partial_i f - Gamma^k_(j i) partial_k f$なので
  $ nabla_r partial_r f = 2, quad nabla_phi partial_phi f = 0 - Gamma^r_(phi phi) times 2 r = 2 r^2 $
  で、$r phi$の成分は0です。まとめると$nabla_j partial_i f = 2 g_(i j)$で、直交座標の$partial_j partial_i (x^2 + y^2) = 2 delta_(i j)$と同じテンソルです。
  ]
]
