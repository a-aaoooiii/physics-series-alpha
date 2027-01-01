#import "/template/physics.typ": *

#ans-chapter([第5節　曲線座標の勾配と発散])

#answer("s5.1", [5.1], aim: [位置の偏微分の大きさと向きから、スケール因子と単位ベクトルを読み取ること。球座標の単位ベクトルが直交する単位ベクトルであることを、成分で確かめること。曲線座標の勾配の式を使い、直交座標の結果と比べること。])[
  #strong[(1)]　$u_i$ だけを $dif u_i$ 変えたときの変位は $(partial bold(r) \/ partial u_i) dif u_i$ なので、その大きさが $h_i dif u_i$、向きが $bold(e)_i$ です。偏微分は、第5巻第7節の解説例「球座標のヤコビアン」と同じで
  $ (partial bold(r)) / (partial r) &= (sin theta cos phi, sin theta sin phi, cos theta) \
  (partial bold(r)) / (partial theta) &= r (cos theta cos phi, cos theta sin phi, -sin theta) \
  (partial bold(r)) / (partial phi) &= r sin theta (-sin phi, cos phi, 0) $
  です。かっこの中のベクトルは、下で確かめるとおり大きさが1なので、スケール因子は $(1, r, r sin theta)$ で、かっこの中がそれぞれ $hat(bold(r))$、$hat(bold(theta))$、$hat(bold(phi))$ です。

  $hat(bold(phi))$ は円筒座標と同じ $(-sin phi, cos phi, 0)$ です。大きさは
  $ |hat(bold(r))|^2 = sin^2 theta (cos^2 phi + sin^2 phi) + cos^2 theta = 1 $
  で、$|hat(bold(theta))|^2 = cos^2 theta + sin^2 theta = 1$、$|hat(bold(phi))|^2 = 1$ も同じように確かめられます。内積は
  $ hat(bold(r)) dot hat(bold(theta)) = sin theta cos theta (cos^2 phi + sin^2 phi) - cos theta sin theta = 0 $
  で、ほかの2つの内積も
  $ hat(bold(r)) dot hat(bold(phi)) &= sin theta (-cos phi sin phi + sin phi cos phi) = 0 \
  hat(bold(theta)) dot hat(bold(phi)) &= cos theta (-cos phi sin phi + sin phi cos phi) = 0 $
  です。

  #strong[(2)]　$bold(e)_z = (0, 0, 1)$ との内積は、それぞれの $z$ 成分なので、$cos theta$ と $-sin theta$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$partial f \/ partial r = cos theta$、$(1 \/ r) partial f \/ partial theta = -sin theta$、$phi$ の項は0なので、$nabla f = cos theta hat(bold(r)) - sin theta hat(bold(theta))$ です。成分で書くと
  $ cos theta (sin theta cos phi, sin theta sin phi, cos theta) - sin theta (cos theta cos phi, cos theta sin phi, -sin theta) = (0, 0, 1) $
  で、$bold(e)_z$ に等しくなります。
  ]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [曲線座標の発散の式を、動径の向きの場に使うこと。発散が0になるのが、逆2乗の場と、軸からの距離に反比例する場であることを確かめること。])[
  #strong[(1)]　$E_r = r^n$、$E_theta = E_phi = 0$ なので
  $ op("div") bold(E) = 1 / r^2 (dif (r^(n + 2))) / (dif r) = (n + 2) r^(n - 1) $
  です。$n = -2$ では、原点の外で0になります（逆2乗の場。第15巻第7節）。

  #strong[(2)]　$E_s = s^n$ なので
  $ op("div") bold(E) = 1 / s (dif (s^(n + 1))) / (dif s) = (n + 1) s^(n - 1) $
  です。$n = -1$ のとき、$z$ 軸の外で0になります。第15巻第6節で、どの円筒の側面を通る流束も同じになると確かめた $hat(bold(s)) \/ s$ の場です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [円筒座標で書いた場を直交座標に直し、発散を2つの座標で計算して一致を確かめること。円筒座標の勾配の式を使い、直交座標の結果と比べること。])[
  #strong[(1)]　$s hat(bold(phi)) = s (-sin phi, cos phi, 0) = (-s sin phi, s cos phi, 0) = (-y, x, 0)$ です。第1節の回る場（$a = 1$）です。

  #strong[(2)]　$E_s = E_z = 0$、$E_phi = s$ は $phi$ によらないので、$op("div") bold(E) = (1 \/ s) partial E_phi \/ partial phi = 0$ です。直交座標でも、$partial (-y) \/ partial x + partial x \/ partial y = 0$ で、一致します。

  #strong[(3)]　$partial f \/ partial s = 2 s sin 2 phi$、$(1 \/ s) partial f \/ partial phi = 2 s cos 2 phi$、$partial f \/ partial z = 0$ なので
  $ nabla f = 2 s sin 2 phi thin hat(bold(s)) + 2 s cos 2 phi thin hat(bold(phi)) $
  です。$hat(bold(s))$ と $hat(bold(phi))$ の成分を入れて、加法定理を使うと
  $ nabla f &= 2 s (sin 2 phi cos phi - cos 2 phi sin phi, thin sin 2 phi sin phi + cos 2 phi cos phi, thin 0) \
  &= (2 s sin phi, thin 2 s cos phi, thin 0) = (2 y, 2 x, 0) $
  です。$f = 2 (s cos phi)(s sin phi) = 2 x y$ を直交座標で微分した $(2 y, 2 x, 0)$ と一致します。
]
]
