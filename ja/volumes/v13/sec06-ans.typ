#import "/template/physics.typ": *

#ans-chapter([第6節　オイラー角])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [回転行列の成分の数から $R^upright(T) R = I$ の条件の数を引いて、向きの自由度を数えること。オイラー角から回転行列を計算し、物体の軸の向きを読むこと。])[
  #strong[(1)]　$R$ の成分は4つです。2つの列を $bold(e)_1$、$bold(e)_2$ とすると、$R^upright(T) R = I$ は $bold(e)_1 dot bold(e)_1 = 1$、$bold(e)_2 dot bold(e)_2 = 1$、$bold(e)_1 dot bold(e)_2 = 0$ の3つの条件です（$R^upright(T) R$ の1行2列と2行1列は同じ式です）。したがって、向きの自由度は $4 - 3 = 1$ で、$det R = 1$ の $R$ は、本文の思い出そうの角 $alpha$ の回転行列です。

  #strong[(2)]　$R_z (0)$ は単位行列なので、$R = R_z (90 degree) R_x (90 degree)$ です。
  $ R_z (90 degree) = mat(0, -1, 0; 1, 0, 0; 0, 0, 1), quad R_x (90 degree) = mat(1, 0, 0; 0, 0, -1; 0, 1, 0), quad R = mat(0, 0, 1; 1, 0, 0; 0, 1, 0) $
  です。列を読むと、$bold(e)_1 = (0, 1, 0)$ は $y$ の向き、$bold(e)_2 = (0, 0, 1)$ は $z$ の向き、$bold(e)_3 = (1, 0, 0)$ は $x$ の向きです。

  #strong[(3)]　3列目は $R bold(e)_z$ です。右から順に作用させると、$R_z (psi)$ は $bold(e)_z$ を変えず、$R_x (theta)$ で $(0,-sin theta,cos theta)$ になります。最後に $R_z (phi)$ で回すと
  $ bold(e)_3=(sin phi sin theta,-cos phi sin theta,cos theta). $
  $phi=theta=90 degree$ を入れると、次のようになり、(2) と一致します。
  $ bold(e)_3 = (sin 90 degree sin 90 degree, -cos 90 degree sin 90 degree, cos 90 degree) = (1, 0, 0) $
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [傾きが一定の歳差運動で、角速度の物体の軸の成分を求め、その大きさが一定であることを確かめること。])[
  #strong[(1)]　$dot(theta) = 0$、$dot(phi) = Omega$、$dot(psi) = s$、$theta = theta_0$ を定理の式に入れて
  $ omega_1 = Omega sin theta_0 sin psi, quad omega_2 = Omega sin theta_0 cos psi, quad omega_3 = Omega cos theta_0 + s $
  です（$psi$ は時刻とともに増えます）。

  #strong[(2)]　$sin^2 psi + cos^2 psi = 1$ を使うと
  $ |bold(omega)|^2 = Omega^2 sin^2 theta_0 + (Omega cos theta_0 + s)^2 = Omega^2 + 2 Omega s cos theta_0 + s^2 $
  で、時刻（$psi$）によりません。$bold(omega) = Omega bold(e)_z + s bold(e)_3$ で、$bold(e)_z$ と $bold(e)_3$ のなす角がいつも $theta_0$ であることからも、同じ結果になります。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [$theta = 0$ でオイラー角の2つの角が区別できなくなることを、回転行列と角速度の両方から確かめること。])[
  #strong[(1)]　$R_z (phi) R_z (psi)$ の左上の2行2列の部分は
  $ mat(cos phi cos psi - sin phi sin psi, -cos phi sin psi - sin phi cos psi; sin phi cos psi + cos phi sin psi, -sin phi sin psi + cos phi cos psi) = mat(cos(phi + psi), -sin(phi + psi); sin(phi + psi), cos(phi + psi)) $
  で、3行3列めは1、ほかは0なので、$R_z (phi + psi)$ です。

  #strong[(2)]　$sin theta = 0$、$cos theta = 1$ なので
  $ omega_1 = dot(theta) cos psi, quad omega_2 = -dot(theta) sin psi, quad omega_3 = dot(phi) + dot(psi) $
  です。$dot(phi)$ と $dot(psi)$ は、和 $dot(phi) + dot(psi)$ としてしか現れません。$theta = 0$ では、角速度からも、$dot(phi)$ と $dot(psi)$ を別々には決められません。
]
]
