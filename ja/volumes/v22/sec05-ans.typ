#import "/template/physics.typ": *

#ans-chapter([第5節　誘電体とエネルギー])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [層を重ねたコンデンサーで、$bold(D)$ がどの層でも同じことを使い、電荷を少しずつ増やす仕事 $integral bold(E) dot delta bold(D) dif V$ を足し合わせてエネルギーを求め、静電容量から求めた $Q^2 \/ (2 C)$ と一致することを確かめること。])[
  #strong[(1)]　極板の電荷が $q$ のとき、自由な電荷は極板にだけあり、層の境目にはないので、$bold(D)$ は極板に垂直で、どの層でも $D = q \/ A$ です。電場は層 $k$ で $E_k = D \/ epsilon_k = q \/ (epsilon_k A)$ です。電荷を $delta q$ だけ増やすと、どの層でも $delta D = delta q \/ A$ なので、仕事は
  $ delta W = integral bold(E) dot delta bold(D) dif V = (E_1 A d_1 + E_2 A d_2) (delta q) / A = q / A (d_1 / epsilon_1 + d_2 / epsilon_2) delta q $
  です。$q$ を0から $Q$ まで足すと、$q$ の積分が $Q^2 \/ 2$ なので
  $ U = Q^2 / (2 A) (d_1 / epsilon_1 + d_2 / epsilon_2) $
  です。$D = Q \/ A$ として $(1 \/ 2) integral bold(D) dot bold(E) dif V = (1 \/ 2)(D E_1 A d_1 + D E_2 A d_2)$ を計算しても、同じ値になります。

  #strong[(2)]　ポテンシャルの差は $V = E_1 d_1 + E_2 d_2 = (Q \/ A)(d_1 \/ epsilon_1 + d_2 \/ epsilon_2)$ なので
  $ C = Q / V = A / (d_1 \/ epsilon_1 + d_2 \/ epsilon_2) $
  で、$Q^2 \/ (2 C)$ は (1) と同じです。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [電荷一定で誘電体を入れるとエネルギーが減ることを確かめ、引き出す仕事が正であることから、引きこむ向きの力を読み取ること。])[
  #strong[(1)]　入れる前は $Q^2 \/ (2 C_0)$、入れた後は静電容量が $epsilon_upright(r) C_0$ なので $Q^2 \/ (2 epsilon_upright(r) C_0)$ です。

  #strong[(2)]　電池から切り離しているので $Q$ は変わりません。誘電体の板をゆっくり引き出す仕事は、エネルギーの増加分
  $ Q^2 / (2 C_0) - Q^2 / (2 epsilon_upright(r) C_0) = Q^2 / (2 C_0) (1 - 1 / epsilon_upright(r)) $
  に等しくなります。$epsilon_upright(r) > 1$ なのでこれは正で、引き出すには外から正の仕事をしなければなりません。板は、中へ引きこまれる向きの力を受けています。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [誘電体の液体が極板のあいだに引き上げられる力を、ステップ4・5の力の式で求め、重さとのつり合いから上がる高さを求めること。])[
  #strong[(1)]　油の面が $h$ だけ上がると、極板のあいだの油の部分が高さ $h$ だけ増え、ステップ4の $x$ を $h$ にかえて、静電容量は $epsilon_0 (epsilon_upright(r) - 1) w h \/ d$ だけ増えます。ポテンシャルの差は一定なので、ステップ5から、油を引き上げる力は
  $ F = (epsilon_0 (epsilon_upright(r) - 1) w V^2) / (2 d) $
  です。上がった油の重さは $rho_upright(m) g h w d$ なので、つり合いから
  $ h = (epsilon_0 (epsilon_upright(r) - 1) V^2) / (2 rho_upright(m) g d^2) $
  です。

  #strong[(2)]　
  $ h = (8.85 times 10^(-12) times 1.2 times (1.0 times 10^3)^2) / (2 times 9.0 times 10^2 times 9.8 times (1.0 times 10^(-3))^2) approx 6.0 times 10^(-4) "m" $
  で、約 0.6 mm です。
]
]
