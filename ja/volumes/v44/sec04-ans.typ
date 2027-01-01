#import "/template/physics.typ": *

#ans-chapter([第4節　同種粒子])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [入れかえの演算子がハミルトニアンと交換することを確かめ、対称・反対称な状態の規格化を計算できること。])[
  #strong[(1)]　$hat(P)$をほどこしてから$hat(H)$をほどこしても、逆の順でも、$hat(H)$の中の粒子1と粒子2の役割が入れかわるだけです。$hat(H)$の式は1と2を入れかえても同じ形（運動エネルギーの和、$V(x_1) + V(x_2)$、#h(1.2pt)$abs(x_1 - x_2) = abs(x_2 - x_1)$#h(1.2pt)）なので、どんな$psi$でも$hat(P) hat(H) psi = hat(H) hat(P) psi$です。

  #strong[(2)]　$abs(psi_plus.minus)^2$を積分すると、2~つの積の項からそれぞれ$1 slash 2$が出ます。まじった項は
  $ plus.minus 1 / 2 integral phi_a^* (x_1) phi_b (x_1) dif x_1 integral phi_b^* (x_2) phi_a (x_2) dif x_2 + med "複素共役" $
  で、$phi_a$と$phi_b$が直交するので0です。合わせて1です。

  #strong[(3)]　$psi_+$で$a = b$とおくと$(2 slash sqrt(2)) phi_a (x_1) phi_a (x_2) = sqrt(2) phi_a phi_a$で、大きさの2~乗の積分は2になります。規格化した状態は$phi_a (x_1) phi_a (x_2)$で、係数$1 slash sqrt(2)$のかわりに$1 slash 2$をかけたものです。2~つの項が同じなので、$a != b$のときとは規格化の係数が違います。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [空間の部分とスピンの部分の対称性を組み合わせて、2~つの電子の状態を数えられること。ボース粒子・区別できる粒子と比べられること。], back: [#study-ref("qin3")[入口テスト3]のスピンの合成])[
  #strong[(1)]　どちらも$n = 1$なので、空間の部分は$phi_1 (x_1) phi_1 (x_2)$で対称です。全体を反対称にするには、スピンは1~重項です。状態は1~つです。

  #strong[(2)]　空間の部分は、対称な$psi_+$か反対称な$psi_-$です。$psi_+$には1~重項（1~つ）、$psi_-$には3~重項（3~つ）を組み合わせるので、合わせて4~つです。

  #strong[(3)]　スピン0のボース粒子では、空間の部分が対称なものだけで、$2 E_1$は$phi_1 phi_1$の1~つ、$5 E_1$は$psi_+$の1~つです。区別できる粒子では、$2 E_1$は$phi_1 (x_1) phi_1 (x_2)$の1~つ、$5 E_1$は$phi_1 (x_1) phi_2 (x_2)$と$phi_2 (x_1) phi_1 (x_2)$の2~つです。
]
]

#answer("s4.3", [4.3], aim: [入れかえの対称性が2~つの粒子の距離を変えることを、期待値で計算し、重なりがないと効果が消えることを説明できること。])[
  #strong[(1)]　$(x_1 - x_2)^2 = x_1^2 + x_2^2 - 2 x_1 x_2$と分けます。$x_1^2$の期待値は、2~つの積の項から$(chevron.l x^2 chevron.r_a + chevron.l x^2 chevron.r_b) slash 2$が出て、まじった項は直交性から0です。$x_2^2$も同じなので
  $ chevron.l x_1^2 + x_2^2 chevron.r = chevron.l x^2 chevron.r_a + chevron.l x^2 chevron.r_b, quad chevron.l x_1 x_2 chevron.r = chevron.l x chevron.r_a chevron.l x chevron.r_b plus.minus chevron.l x chevron.r_(a b)^2 $
  です（$x_1 x_2$のまじった項が$plus.minus chevron.l x chevron.r_(a b)^2$）。合わせて問題の式になります。

  #strong[(2)]　$chevron.l x^2 chevron.r_1 approx 0.2827 L^2$、$chevron.l x^2 chevron.r_2 approx 0.3207 L^2$、$chevron.l x chevron.r_n = L slash 2$、$chevron.l x chevron.r_(1 2)^2 approx 0.0324 L^2$なので
  $ 0.2827 + 0.3207 - 0.5 approx 0.103, quad 0.103 - 0.065 approx 0.038, quad 0.103 + 0.065 approx 0.168 $
  で、順に区別できる粒子・ボース粒子・フェルミ粒子の値です（$L^2$を単位）。距離の2~乗の平均は、区別できる粒子に比べてボース粒子では減り、フェルミ粒子では増えます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$chevron.l x chevron.r_(a b) = integral phi_a (x) x phi_b (x) dif x$の中身は、$phi_a phi_b = 0$ならどこでも0なので、積分も0です。最後の項が消えて、区別できる粒子と同じ値になります。
  ]
]
