#import "/template/physics.typ": *

#ans-chapter([第4節　境界条件（電場）])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [流線の折れ曲がりの式を使って角を求め、接線成分がつながる条件から、電場の大きさの比を求めること。])[
  #strong[(1)]　$tan theta_2 = (epsilon_2 \/ epsilon_1) tan theta_1 = 80 times tan 10 degree approx 80 times 0.176 approx 14.1$ なので、$theta_2 approx 86 degree$ です。水の中では、電場はほとんど境目にそった向きになります。

  #strong[(2)]　接線成分 $E sin theta$ がつながるので、$E_2 \/ E_1 = sin 10 degree \/ sin 86 degree approx 0.17$ です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [誘電体の球の中の電場と分極、表面の分極電荷を、定理の式から求めること。$bold(D)$ の法線成分がつながることを数値で、導体球の極限を式で確かめること。])[
  #strong[(1)]　$bold(E)_upright(i n) = 3 bold(E)_0 \/ (4 + 2) = bold(E)_0 \/ 2$、分極は $bold(P) = epsilon_0 (4 - 1) bold(E)_upright(i n) = (3 \/ 2) epsilon_0 bold(E)_0$ です。

  #strong[(2)]　分極は一様なので、表面だけに $sigma_upright(b) = bold(P) dot hat(bold(n)) = (3 \/ 2) epsilon_0 E_0 cos theta$ の分極電荷があります。

  #strong[(3)]　外のポテンシャルは $-E_0 r cos theta + K cos theta \/ r^2$、$K = (3 \/ 6) E_0 R^3 = E_0 R^3 \/ 2$ なので、表面のすぐ外の法線成分は
  $ E_(r) = -(partial phi_upright(o u t)) / (partial r) = (E_0 + (2 K) / R^3) cos theta = 2 E_0 cos theta $
  で、$theta = 0$ では $2 E_0$ です。$bold(D)$ の法線成分は、外で $epsilon_0 times 2 E_0$、中で $4 epsilon_0 times E_0 \/ 2 = 2 epsilon_0 E_0$ で、つながっています。$bold(E)$ の法線成分の跳びに $epsilon_0$ をかけると、(2) の分極電荷になります。

  #strong[(4)]　$sigma_upright(b) = 3 epsilon_0 E_0 cos theta times (epsilon_upright(r) - 1) \/ (epsilon_upright(r) + 2)$ は、$epsilon_upright(r) -> infinity$ で分数が1に近づき、導体球の表面電荷 $3 epsilon_0 E_0 cos theta$ になります。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [すき間の形によって、$bold(D)$ の法線成分と $bold(E)$ の接線成分のどちらの条件を使うかを見分け、すき間の中の電場を求めること。])[
  #strong[(1)]　円板の面は電場に垂直なので、面をはさんで $bold(D)$ の法線成分（いまは $bold(D)$ そのもの）がつながります。すき間の中の $D$ も誘電体の中と同じ $epsilon_upright(r) epsilon_0 E_0$ なので、電場は $E = D \/ epsilon_0 = epsilon_upright(r) E_0$ で、外より $epsilon_upright(r)$ 倍強くなります。

  #strong[(2)]　細い針のすき間では、長い側面が電場に平行なので、$bold(E)$ の接線成分（いまは $bold(E)$ そのもの）がつながり、中の電場は $E_0$ です。
]
]
