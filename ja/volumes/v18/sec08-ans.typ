#import "/template/physics.typ": *

#ans-chapter([第8節　一様電場の中の導体球])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [表面の電荷の式と、生じる双極子モーメントの式に数値を入れ、大きさの見当をつけること。])[
  #strong[(1)]　面電荷密度は $sigma = 3 epsilon_0 E_0 cos theta$ で、いちばん大きいのは $theta = 0$ のときです。
  $ sigma_"max" = 3 epsilon_0 E_0 = 3 times 8.85 times 10^(-12) times 2.0 times 10^5 approx 5.3 times 10^(-6) space "C/m"^2 $
  です。

  #strong[(2)]　$4 pi epsilon_0 approx 4pi times 8.85 times 10^(-12) approx 1.11 times 10^(-10)$~C²/(N·m²) なので
  $ p = 4 pi epsilon_0 R^3 E_0 = 1.11 times 10^(-10) times (0.010)^3 times 2.0 times 10^5 approx 2.2 times 10^(-11) "C" dot "m" $
  です。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [球面の上の積分を、$theta$ の積分に直して計算すること。対称性から $z$ 成分だけが残ることを使うこと。像の組で極限をとる意味を説明すること。])[
  #strong[(1)]　半径 $R$ の球面で、$theta$ と $theta + dif theta$ のあいだの帯の面積は $2 pi R^2 sin theta dif theta$ です（方位角について積分して $2 pi$）。全電荷は
  $ integral.surf sigma dif S = integral_0^pi 3 epsilon_0 E_0 cos theta times 2 pi R^2 sin theta dif theta = 6 pi epsilon_0 E_0 R^2 [(sin^2 theta) / 2]_0^pi = 0 $
  です。

  双極子モーメントの $x$ 成分と $y$ 成分は、帯の上で、$z$ 軸について反対側にある点どうしが打ち消し合うので0です。

  $z$ 成分は、帯の上で $z = R cos theta$ なので
  $ p_z = integral_0^pi 3 epsilon_0 E_0 cos theta times R cos theta times 2 pi R^2 sin theta dif theta = 6 pi epsilon_0 E_0 R^3 [-(cos^3 theta) / 3]_0^pi $
  です。$[-(cos^3 theta) \/ 3]_0^pi = 1 \/ 3 + 1 \/ 3 = 2 \/ 3$ なので、$p_z = 4 pi epsilon_0 R^3 E_0$ で、ステップ6と一致します。

  #strong[(2)]　像の組の双極子モーメント $2 Q R^3 \/ D^2$ は、$Q = 2 pi epsilon_0 D^2 E_0$ を入れると $D$ によらず $4 pi epsilon_0 R^3 E_0$ です。極限が要るのは、$D$ が有限だと、遠くの2つの電荷の電場が球のところで一様ではない（$z$ 軸の上で原点を離れると $E_0$ より強い）ことと、2つの像が $2 R^2 \/ D$ 離れていて点の双極子ではないことのためです。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [表面にはたらく面積あたりの力 $sigma^2 \/ (2 epsilon_0)$ を、向きを考えて球面の上で足し合わせること。])[
  面積あたりの力は、外向きに
  $ f = sigma^2 / (2 epsilon_0) = (9 epsilon_0 E_0^2 cos^2 theta) / 2 $
  です。

  #strong[(1)]　球面の上の点と、中心について反対側の点では、$cos^2 theta$ が等しいので力の大きさが等しく、外向きの法線の向きは逆です。2つの力は打ち消し合い、球全体の力の合計は0です。

  #strong[(2)]　対称性から、半球にはたらく力は $z$ 成分だけが残ります。外向きの法線の $z$ 成分は $cos theta$ なので
  $ F_z = integral_0^(pi \/ 2) (9 epsilon_0 E_0^2 cos^2 theta) / 2 cos theta times 2 pi R^2 sin theta dif theta = 9 pi epsilon_0 E_0^2 R^2 [-(cos^4 theta) / 4]_0^(pi \/ 2) = 9 / 4 pi epsilon_0 R^2 E_0^2 $
  です。向きは $+z$ で、$z < 0$ の側の半球には同じ大きさの $-z$ の向きの力がはたらきます。球は、電場の向きに引きのばされます。
]
]

#block(breakable:false)[
#answer("s8.4", [8.4], aim: [境界値問題の条件を書き出し、条件を満たす解なら一意性から答えになることを、別の形の導体に使うこと。])[
  でっぱりの外（$z > 0$）の $phi$ は、ラプラス方程式を満たし、板（$theta = pi \/ 2$）とでっぱり（$r = R$）の上で0、遠くで $-E_0 r cos theta$ との差が0に近づく、という3つの条件で決まります。

  与えられた式は、ラプラシアンが0になる $r cos theta$ と $cos theta\/r^2$ の組み合わせです。$r=R$ では括弧が0になり、$theta = pi \/ 2$ で $cos theta = 0$ なので板の上でも0で、3つの条件をすべて満たします。ステップ2と同じ考え（板とでっぱりと大きな半球面で囲んだ領域で考える）から、これがただ1つの解です。

  頂上では $theta=0$ なので、$E_r=-partial phi\/partial r=E_0(1+2R^3\/r^3)$。$r$ を外から $R$ に近づけると $3E_0$ です。表面に沿う成分は0です。
]
]
