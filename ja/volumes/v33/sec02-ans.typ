#import "/template/physics.typ": *

#ans-chapter([第2節　自由エネルギー])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [ギブスの自由エネルギーの全微分から、ほかの量を偏微分で取り出せること。])[
  #strong[(1)]　$dif G$の係数を比べて
  $ S = -((partial G) / (partial T))_(P, n), quad V = ((partial G) / (partial P))_(T, n), quad mu = ((partial G) / (partial n))_(T, P) $
  です。

  #strong[(2)]　$G = H - T S$から$H = G + T S$で、(1)の$S$を入れると$H = G - T (partial G slash partial T)_(P, n)$です。$G$を温度の関数として知れば、$H$も求まります。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [理想気体のエンタルピーを求め、圧力一定で入る熱が$Delta H$であることを使えること。])[
  #strong[(1)]　$H = U + P V = n c T + n R T = n (c + R) T$で、圧力によりません。$T$で微分して$C_P = n (c + R)$です。これは、第32巻のマイヤーの関係式$C_P - C_V = n R$と同じです。

  #strong[(2)]　$Delta H = n (c + R) Delta T = 7 slash 2 times 8.314 times 10$~J $approx 2.9 times 10^2$~Jです。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [温度一定で取り出せる仕事の上限を$-Delta F$で求め、不可逆な過程では等号にならないことを確かめること。理想気体の$mu(T, P)$と$G = mu n$を使えること。], back: [第32巻第4・8節のジュールの法則と等温膨張])[
  #strong[(1)]　温度が同じなので、ジュールの法則から$Delta U = 0$です。エントロピーの変化は$Delta S = n R ln 2$なので
  $ Delta F = Delta U - T Delta S = -8.314 times 300 times ln 2 "J" approx -1.73 times 10^3 "J" $
  です。取り出せる仕事の上限は$1.73 times 10^3$~Jで、可逆な等温膨張の仕事と同じです。

  #strong[(2)]　$F$は状態量なので、真空へ広げても$Delta F$は同じ$-1.73 times 10^3$~Jです。仕事は$W' = 0$で、$0 < 1.73 times 10^3$~Jなので$W' <= -Delta F$を満たし、不可逆なので等号にはなりません。

  #strong[(3)]　圧力は半分なので$Delta mu = R T ln(1 slash 2) approx -1.73 times 10^3$~J/molです。$Delta G = n Delta mu$は、$P V$が変わらないので(1)の$Delta F$に等しくなります。
]
]
