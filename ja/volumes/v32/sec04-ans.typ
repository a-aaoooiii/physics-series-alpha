#import "/template/physics.typ": *

#ans-chapter([第4節　熱容量と断熱過程])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [体積一定と圧力一定で必要な熱を比べ、差が外にする仕事であることを、ジュールの法則と第一法則で確かめること。])[
  #strong[(1)]　$Q = C_V Delta T = 3 slash 2 times 2.0 times 8.314 times 20$~J $approx 5.0 times 10^2$~Jです。

  #strong[(2)]　マイヤーの関係式から$C_P = C_V + n R = (5 slash 2) n R$なので
  $ Q = C_P Delta T = 5 / 2 times 2.0 times 8.314 times 20 "J" approx 8.3 times 10^2 "J" $
  です。圧力一定なので、気体が外にする仕事は$P Delta V$で、$P V = n R T$から$P Delta V = n R Delta T$です。
  $ P Delta V = 2.0 times 8.314 times 20 "J" approx 3.3 times 10^2 "J" $
  です。

  #strong[(3)]　ジュールの法則から、$U$は温度だけで決まります。温度の上がりが(1)と同じなので、$Delta U$も同じ$C_V Delta T approx 4.99 times 10^2$~Jです。外から気体にした仕事は$W = -P Delta V approx -3.33 times 10^2$~Jなので
  $ Q + W approx 8.31 times 10^2 "J" - 3.33 times 10^2 "J" = 4.98 times 10^2 "J" $
  で、丸めの範囲で$Delta U$と一致します。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [断熱過程の関係を、温度と圧力の組に書きかえて使えること。])[
  #strong[(1)]　$P V^gamma$が一定で、$V = n R T slash P$なので
  $ P V^gamma = P ((n R T) / P)^gamma = (n R)^gamma T^gamma P^(1 - gamma) $
  です。$(n R)^gamma$は変わらないので、$T^gamma P^(1 - gamma)$が一定です。

  #strong[(2)]　(1)の両辺を$1 slash gamma$乗すると、$T P^((1 - gamma) slash gamma)$が一定です。したがって
  $ T_2 = T_1 (P_2 / P_1)^((gamma - 1) slash gamma) = 290 times 0.80^(0.4 slash 1.4) "K" approx 290 times 0.938 "K" approx 272 "K" $
  です。約18~K下がります。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [断熱過程の仕事を積分で直接求め、第一法則から出る$C_V Delta T$と一致することを確かめること。], back: [第1巻第5節の定積分と第3節ステップ2の仕事])[
  #strong[(1)]　$P = P_1 V_1^gamma V^(-gamma)$を入れて
  $ W = -P_1 V_1^gamma integral_(V_1)^(V_2) V^(-gamma) dif V = frac(P_1 V_1^gamma (V_2^(1 - gamma) - V_1^(1 - gamma)),gamma - 1) = (P_1 V_1^gamma V_2^(1 - gamma) - P_1 V_1) / (gamma - 1) $
  です。$P_1 V_1^gamma = P_2 V_2^gamma$なので、$P_1 V_1^gamma V_2^(1 - gamma) = P_2 V_2^gamma V_2^(1 - gamma) = P_2 V_2$です。したがって
  $ W = (P_2 V_2 - P_1 V_1) / (gamma - 1) $
  です。

  #strong[(2)]　$P V = n R T$から
  $ W = (n R (T_2 - T_1)) / (gamma - 1) $
  です。マイヤーの関係式から$gamma - 1 = (C_P - C_V) slash C_V = n R slash C_V$なので、$n R slash (gamma - 1) = C_V$で、$W = C_V (T_2 - T_1)$です。熱の出入りがないので、第一法則$W = Delta U = C_V Delta T$と一致します。
]
]
