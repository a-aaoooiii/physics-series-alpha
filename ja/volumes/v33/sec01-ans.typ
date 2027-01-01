#import "/template/physics.typ": *

#ans-chapter([第1節　エントロピーを基本にする])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [系の大きさを変えたときのふるまいで、示量変数と示強変数を見分けられること。])[
  #strong[(1)]　示量変数は$U$、$V$、$n$、$S$、示強変数は$T$、$P$、$mu$です。

  #strong[(2)]　$U slash V$は示量変数どうしの比なので示強変数です。$P V$は示強変数と示量変数の積なので示量変数です。$C_V$は、系が大きいほど温めるのに多くの熱が必要なので示量変数、$C_V slash n$は示強変数です。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [理想気体の$S(U, V, n)$が示量性をもつことと、オイラーの関係式を確かめること。])[
  #strong[(1)]　$U$、$V$、$n$を$lambda$倍すると、$U slash n$と$V slash n$は変わらず、前の$n$だけが$lambda$倍になるので
  $ S(lambda U, lambda V, lambda n) = lambda n (c ln (U / n) + R ln (V / n) + s_0) = lambda S(U, V, n) $
  です。

  #strong[(2)]　$X = c ln(U slash n) + R ln(V slash n) + s_0$とおくと$S = n X$です。偏微分すると$1 slash T = n c slash U$、$P slash T = n R slash V$、$-mu slash T = X - c - R$です。
  $ T S - P V + mu n = n T X - n R T - n T (X - c - R) = n c T $
  で、$U = n c T$と一致します。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [化学ポテンシャルの差を求め、物質が移る向きをエントロピーの増加から判断できること。])[
  #strong[(1)]　温度が同じなので、#study-ref("read-1")[解説例「エントロピーから求める理想気体の化学ポテンシャル」]の式で違うのは$R ln(V slash n)$の項だけです。
  $ mu_1 - mu_2 = -R T ln (V_1 / n_1) + R T ln (V_2 / n_2) = R T ln ((n_1 slash V_1) / (n_2 slash V_2)) = R T ln 2 $
  数値は$8.314 times 300 times ln 2$~J/mol $approx 1.7 times 10^3$~J/molです。

  #strong[(2)]　ステップ3の式から$dif S = -(mu_1 - mu_2) dif n_1 slash T$で、$dif S >= 0$と$mu_1 > mu_2$から$dif n_1 < 0$です。気体は、濃い容器1から薄い容器2へ移ります。
]
]
