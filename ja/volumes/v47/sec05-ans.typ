#import "/template/physics.typ": *

#ans-chapter([第5節　曲がった空間の体積と発散])

#answer("s5.1", [5.1], aim: [計量の行列式の変わり方と不変体積要素を確かめ、体積と、回る座標の体積要素を計算できること。], back: [#study-ref("qin1")[入口テスト1]のヤコビアン、#box[第2節]ステップ5の回る座標])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#study-ref("read-1")[解説例「一様なベクトルを極座標で表す」]の行列から
  $ J = det mat(cos phi, sin phi; -(sin phi) / r, (cos phi) / r) = (cos^2 phi) / r + (sin^2 phi) / r = 1 / r $
  です。$g' = g slash J^2 = 1 slash (1 slash r)^2 = r^2$で、$g_(r r) g_(phi phi) = 1 times r^2$と一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$sqrt(g) = r^2 sin theta$なので
  $ V = integral_0^(2 pi) integral_0^pi integral_0^R r^2 sin theta dif r dif theta dif phi = R^3 / 3 times 2 times 2 pi = 4 / 3 pi R^3 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$r$と$z$の成分は対角で1なので、$t$と$phi'$の$2 times 2$の部分の行列式だけを計算します。
  $ det mat(-(c^2 - Omega^2 r^2), Omega r^2; Omega r^2, r^2) = -(c^2 - Omega^2 r^2) r^2 - Omega^2 r^4 = -c^2 r^2 $
  したがって$g = -c^2 r^2$で、#h(1.2pt)$sqrt(-g) = c r$です。慣性系の円筒座標$op("diag")(-c^2, 1, r^2, 1)$でも$sqrt(-g) = c r$で、同じです。回る座標に取りかえても、時空の体積要素は変わりません。
  ]
]

#answer("s5.2", [5.2], aim: [縮約したクリストッフェル記号と$ln sqrt(g)$の微分の関係を確かめ、共変発散と境界を通る量を計算できること。], back: [#study-ref("qs4.1")[確認問題4.1]の極座標、#box[第5節]ステップ4のガウスの定理])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$Gamma^r_(r r) = 0$、$Gamma^phi_(phi r) = 1 slash r$なので、和は$1 slash r$です。#h(1.2pt)$sqrt(g) = r$なので、#h(1.2pt)$partial_r ln r = 1 slash r$で一致します。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$nabla_i V^i = (1 slash r) partial_r (r times 1 slash r) = (1 slash r) partial_r 1 = 0$です。半径$R$の円を通って出ていく量は、円の上で$sqrt(g) V^r = R times 1 slash R = 1$を$phi$について積分して$2 pi$です。$R$によらないのは、$r > 0$で湧き出しがないからで、出ていく量は原点の湧き出しの強さです（長さのある成分は$1 slash r$で、円周$2 pi R$をかけても$2 pi$）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$nabla_i V^i = (1 slash r) partial_r (r times 0) + partial_phi 1 = 0$です。回る流れには湧き出しも吸いこみもありません。共変微分の成分を並べて確かめましょう。行を微分する方向、列をベクトルの成分の順にとると
  $ (nabla_j V^i)=mat(0,1 slash r;-r,0) $
  です。対角成分の和は0です。対角線の外には、半径に沿って進むと速さが変わり、円に沿って進むと向きが変わる様子が表れています。どちらも発散を求める和には入りません。
  ]
]

#answer("s5.3", [5.3], aim: [計量からラプラシアンを作り、球面の上の関数が固有値$-l (l + 1) slash a^2$の固有関数になることを確かめられること。], back: [#box[第5節]ステップ5の勾配の発散、#study-ref("read-5")[解説例「球面の上のラプラシアン」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$sqrt(g) = r$、$g^(i j) = op("diag")(1, 1 slash r^2)$なので
  $ #h(1.5pt) nabla^2 f = 1 / r partial_r (r partial_r f) + 1 / r partial_phi (r times 1 / r^2 partial_phi f) = 1 / r partial_r (r partial_r f) + 1 / r^2 partial_phi^2 f $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$partial_theta f = -6 cos theta sin theta$なので、$sin theta partial_theta f = -6 cos theta sin^2 theta$です。これを$theta$で微分すると
  $ partial_theta (-6 cos theta sin^2 theta) = -6 (-sin^3 theta + 2 sin theta cos^2 theta) $
  で、$a^2 sin theta$で割ると
  $ nabla^2 f = -6 / a^2 (2 cos^2 theta - sin^2 theta) = -6 / a^2 (3 cos^2 theta - 1) $
  です。固有値は$-6 slash a^2 = -2 times 3 slash a^2$で、$l = 2$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$theta$の項と$phi$の項は、それぞれ
  $ 1 / (a^2 sin theta) partial_theta (sin theta cos theta) cos phi = (cos 2 theta cos phi) / (a^2 sin theta), quad 1 / (a^2 sin^2 theta) (-sin theta cos phi) = -(cos phi) / (a^2 sin theta) $
  です。$cos 2 theta - 1 = -2 sin^2 theta$なので、合計は
  $ nabla^2 f = (-2 sin^2 theta) / (a^2 sin theta) cos phi = -2 / a^2 sin theta cos phi $
  で、固有値$-2 slash a^2$（$l = 1$）の固有関数です。
  ]
]
