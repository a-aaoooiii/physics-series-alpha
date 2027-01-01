#import "/template/physics.typ": *

#ans-chapter([第2節　フレネルの式])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [垂直に当たる光の反射の振幅の比と反射率を計算し、逆向きに当たるときは、反射率は同じで、振幅の比の符号（電場の向きが逆になるかどうか）だけが変わることを確かめること。])[
  #strong[(1)]　水では
  $ r = (1.00 - 1.33) / (1.00 + 1.33) approx -0.142, quad R = r^2 approx 0.020 $
  で、約 2% です。ダイヤモンドでは
  $ r = (1.00 - 2.42) / (1.00 + 2.42) approx -0.415, quad R = r^2 approx 0.172 $
  で、約 17% です。屈折率が大きいほど、よく反射します。

  #strong[(2)]　$n_1 = 2.42$、$n_2 = 1.00$ なので
  $ r = (2.42 - 1.00) / (2.42 + 1.00) approx +0.415, quad R approx 0.172 $
  です。反射率は (1) と同じですが、振幅の比の符号が逆です。空気の側から当たると反射波の電場は逆向きになり、ダイヤモンドの側から当たると、電場の向きは変わりません。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [p 偏光の境界条件を電場の振幅で書いて解くことと、p 偏光の透過率に、強度の比 $prop 1 \/ n$ と照らす面積の比 $cos theta_2 \/ cos theta_1$ を正しく入れ、反射率との和が1になることを確かめること。])[
  #strong[(1)]　問題で決めた正の向きでは、電場の $x$ 成分は $E_1 cos theta_1$、$-E'_1 cos theta_1$、$E_2 cos theta_2$、磁場の強さの $y$ 成分は $E_1 \/ Z_1$、$E'_1 \/ Z_1$、$E_2 \/ Z_2$ なので
  $ (E_1 - E'_1) cos theta_1 = E_2 cos theta_2, quad E_1 + E'_1 = Z_1 / Z_2 E_2 $
  です。2つ目の式に $cos theta_1$ をかけて1つ目の式に足し、$Z_1 \/ Z_2 = n_2 \/ n_1$ を入れると
  $ E_2 / E_1 = (2 n_1 cos theta_1) / (n_2 cos theta_1 + n_1 cos theta_2) = n_1 / n_2 t_"p" $
  です。多くの本で $t_"p"$ と書くのは、この電場の比です。

  #strong[(2)]　$a = n_2 cos theta_1$、$b = n_1 cos theta_2$ とおくと
  $ r_"p" = (a - b) / (a + b), quad t_"p" = (2 a) / (a + b) $
  です。透過率の前の係数は $(n_1 cos theta_2) \/ (n_2 cos theta_1) = b \/ a$ なので
  $ R_"p" = ((a - b) / (a + b))^2, quad T_"p" = b / a ((2 a) / (a + b))^2 = (4 a b) / (a + b)^2 $
  で、和は $R_"p" + T_"p" = ((a - b)^2 + 4 a b) \/ (a + b)^2 = 1$ です。
]
]

#pagebreak(weak:true)
#answer("s2.3", [2.3], aim: [スネルの法則で屈折率を消すと、フレネルの式が角だけで書けることを示し、それを使って $45 degree$ での関係を導くこと。])[
  #strong[(1)]　スネルの法則から $n_2 = n_1 sin theta_1 \/ sin theta_2$ です。$r_"s"$ の分子と分母に $sin theta_2 \/ n_1$ をかけると
  $ r_"s" = (sin theta_2 cos theta_1 - sin theta_1 cos theta_2) / (sin theta_2 cos theta_1 + sin theta_1 cos theta_2) = sin(theta_2 - theta_1) / sin(theta_1 + theta_2) = -sin(theta_1 - theta_2) / sin(theta_1 + theta_2) $
  です（加法定理）。$r_"p"$ にも同じものをかけると
  $ r_"p" = (sin theta_1 cos theta_1 - sin theta_2 cos theta_2) / (sin theta_1 cos theta_1 + sin theta_2 cos theta_2) = (sin 2 theta_1 - sin 2 theta_2) / (sin 2 theta_1 + sin 2 theta_2) $
  です。和を積に直す公式
  $ sin A - sin B = 2 cos (A + B) / 2 sin (A - B) / 2, quad sin A + sin B = 2 sin (A + B) / 2 cos (A - B) / 2 $
  を $A = 2 theta_1$、$B = 2 theta_2$ で使うと
  $ r_"p" = (cos(theta_1 + theta_2) sin(theta_1 - theta_2)) / (sin(theta_1 + theta_2) cos(theta_1 - theta_2)) = tan(theta_1 - theta_2) / tan(theta_1 + theta_2) $
  です。角の和が90°のときは、その直前の正弦と余弦の式で分子が0になります。正接の比の極限も0です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$theta_1 = 45 degree$ のとき、$x = 45 degree - theta_2$ とおくと
  $ theta_1 - theta_2 = x, quad theta_1 + theta_2 = 90 degree - x $
  です。$sin(90 degree - x) = cos x$、$tan(90 degree - x) = 1 \/ tan x$ なので
  $ r_"s" = -(sin x) / (cos x) = -tan x, quad r_"p" = (tan x) / (1 \/ tan x) = tan^2 x $
  で、$r_"p" = r_"s"^2$ です。$n_1=1.00$、$n_2=1.50$ では $r_"s" approx -0.303$ で、$r_"s"^2 approx 0.092$ は $r_"p" approx 0.092$ と一致します。
  ]
]
