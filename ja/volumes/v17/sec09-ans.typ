#import "/template/physics.typ": *

#ans-chapter([第9節　ポアソン方程式])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [平面対称なポテンシャルでポアソン方程式とラプラス方程式を確かめ、電荷のない境界で、ポテンシャルと電場がつながる条件から、外の解を決めること。])[
  #strong[(1)]　$phi$ は $z$ だけで決まるので、ラプラシアンは $upright(d)^2 phi \/ upright(d) z^2$ だけです。
  $ (dif^2 phi) / (dif z^2) = upright(d)^2 / (dif z^2) (-(rho z^2) / (2 epsilon_0)) = -rho / epsilon_0, quad E_z = -(dif phi) / (dif z) = (rho z) / epsilon_0 $
  で、ポアソン方程式を満たします。電場 $E_z$ は、第5節の確認問題5.3の結果と同じです。

  #strong[(2)]　板は $x$・$y$ の向きに一様に広がっているので、外でも $phi$ は $z$ だけで決まります。板の外には電荷がないので、$upright(d)^2 phi \/ upright(d) z^2 = 0$ です。2回積分すると、$phi$ は $z$ の1次式です。$z = d \/ 2$ の面には面電荷がないので、電場は跳ばずにつながり、板の外の電場は $E_z = rho d \/ (2 epsilon_0)$ で一定です。ポテンシャルの傾きは $-rho d \/ (2 epsilon_0)$ で、$z = d \/ 2$ では中の値 $phi(d \/ 2) = -rho d^2 \/ (8 epsilon_0)$ とつながるので
  $ phi = -(rho d^2) / (8 epsilon_0) - (rho d) / (2 epsilon_0) (z - d / 2) = (rho d^2) / (8 epsilon_0) - (rho d z) / (2 epsilon_0) quad (z >= d / 2) $
  です。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [球対称なラプラス方程式の解 $A + B \/ r$ の定数を、2つの球面での値から決めること。ガウスの法則で、内側の電荷を電場から求めること。値と法線成分を混ぜて決めても解がただ1つに決まることを、グリーンの恒等式で示すこと。])[
  #strong[(1)]　$phi = A + B \/ r$ とおくと、条件は
  $ A + B / a = V_1, quad A + B / b = V_2 $
  です。引き算すると $B (1 \/ a - 1 \/ b) = V_1 - V_2$ なので
  $ B = ((V_1 - V_2) a b) / (b - a), quad A = V_2 - B / b = (V_2 b - V_1 a) / (b - a) $
  です。したがって
  $ phi(r) = (V_2 b - V_1 a) / (b - a) + ((V_1 - V_2) a b) / ((b - a) r), quad E(r) = -(dif phi) / (dif r) = ((V_1 - V_2) a b) / ((b - a) r^2) $
  です。$V_2 = 0$、$V_1 = V_0$ とおくと、#study-ref("read-20")[解説例「同心の2つの球面のあいだ」]の結果に戻ります。

  #strong[(2)]　半径 $r$ の球面から出ていく流束は $E(r) times 4 pi r^2$ で、ガウスの法則から、中の電荷 $Q$ は
  $ Q = 4 pi epsilon_0 r^2 E(r) = (4 pi epsilon_0 (V_1 - V_2) a b) / (b - a) $
  です。$r$ によらないのは、2つの球面のあいだに電荷がないからです。

  #strong[(3)]　解が2つあるとして、差を $u$ とします。あいだでは $nabla^2 u = 0$、外側の球面の上では $u = 0$、内側の球面の上では $nabla u dot hat(bold(n)) = 0$ です（$hat(bold(n))$ は、あいだの領域から見た外向きで、内側の球面の上では中心を向きます）。グリーンの恒等式で $v = u$ とおくと、左辺の面積分は、2つの球面のどちらの上でも0なので、$integral_V |nabla u|^2 dif V = 0$ で、$u$ は一定です。外側の球面の上で $u = 0$ なので $u = 0$ で、解はただ1つです（定数の差も残りません）。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [球対称なポアソン方程式を、2回積分して解くこと。積分で出る2つの定数を、中心でなめらかである条件と、表面で外の解につながる条件で決めること。])[
  球対称なラプラシアンの式で、ポアソン方程式は
  $ 1 / r^2 dif / (dif r) (r^2 (dif phi) / (dif r)) = -(rho_0 r) / (epsilon_0 R) $
  です。両辺に $r^2$ をかけて積分すると
  $ r^2 (dif phi) / (dif r) = -(rho_0 r^4) / (4 epsilon_0 R) + C_1 $
  です。$r -> 0$ で左辺は0に近づくので（中心で $dif phi \/ upright(d) r$ が有限）、$C_1 = 0$ です。$r^2$ で割って、もう1回積分すると
  $ phi = -(rho_0 r^3) / (12 epsilon_0 R) + C_2 $
  です。表面 $r = R$ で外のポテンシャル $Q \/ (4 pi epsilon_0 R) = pi rho_0 R^3 \/ (4 pi epsilon_0 R) = rho_0 R^2 \/ (4 epsilon_0)$ とつながるので、$C_2 = rho_0 R^2 \/ (4 epsilon_0) + rho_0 R^2 \/ (12 epsilon_0) = rho_0 R^2 \/ (3 epsilon_0)$ です。まとめると
  $ phi = rho_0 / (12 epsilon_0 R) (4 R^3 - r^3) $
  です。中心の値 $rho_0 R^2 \/ (3 epsilon_0)$ は第8節の確認問題8.3(2)と、電場 $-upright(d) phi \/ upright(d) r = rho_0 r^2 \/ (4 epsilon_0 R)$ は第5節の確認問題5.1と一致します。
]
]
