#import "/template/physics.typ": *

#ans-chapter([第8節　場のラグランジアン密度])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [右へ進む波で、エネルギー運動量テンソルの成分を計算し、エネルギーが波の速さで運ばれることを確かめること。])[
  #strong[(1)]　$u_t = -v f'$、$u_x = f'$です。$S = rho v^2$なので
  $ T^(0 0) = e = 1 / 2 rho v^2 f'^2 + 1 / 2 S f'^2 = rho v^2 f'^2 $
  $ c T^(1 0) = P = -S u_x u_t = -S f' (-v f') = S v f'^2 = rho v^3 f'^2 $
  で、$P = v e$です。エネルギーは、波と一緒に速さ$v$で右へ運ばれます。

  #strong[(2)]　$T^(0 1) \/ c = -rho u_t u_x = -rho (-v f') f' = rho v f'^2$で、(1)の$e = rho v^2 f'^2$を$v$で割ったものに等しくなります。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [ラグランジアン密度から求めたエネルギーの流れが、群速度で進むことを確かめること。], back: [第11巻第7・9節の時間平均と群速度])[
  #strong[(1)]　$u_t = A omega sin(k x - omega t)$、$u_x = -A k sin(k x - omega t)$です。
  $ cal(E) = u_t (partial cal(L)) / (partial u_t) - cal(L) = 1 / 2 rho u_t^2 + 1 / 2 S u_x^2 + 1 / 2 kappa u^2 $
  に入れ、$sin^2$と$cos^2$の時間平均がどちらも$1 \/ 2$であることを使うと
  $ chevron.l cal(E) chevron.r = A^2 / 4 (rho omega^2 + S k^2 + kappa) = A^2 / 2 rho omega^2 $
  です（分散関係$S k^2 + kappa = rho omega^2$を使いました）。流れは
  $ P = u_t (partial cal(L)) / (partial u_x) = -S u_t u_x = S A^2 k omega sin^2(k x - omega t) $
  です。1周期で平均すると
  $ chevron.l P chevron.r = frac(S A^2 k omega,2) $
  となります。$k$の符号を逆にすると、平均エネルギー密度は同じまま、流れの向きだけが逆になります。

  #strong[(2)]　2つの比は$chevron.l P chevron.r \/ chevron.l cal(E) chevron.r = S k \/ (rho omega)$です。分散関係$rho omega^2 = S k^2 + kappa$を$k$で微分すると、$2 rho omega (upright(d) omega \/ upright(d) k) = 2 S k$なので、$upright(d) omega \/ upright(d) k = S k \/ (rho omega)$で、比と等しくなります。エネルギーは群速度で運ばれます。
]
]

#pagebreak(weak:true)
#answer("s8.3", [8.3], aim: [3次元の場のラグランジアン密度から波動方程式とエネルギー密度を求め、エネルギー運動量テンソルの保存を一般に示せること。])[
  #strong[(1)]　$cal(L) = -(1 \/ 2) eta^(alpha lambda) partial_alpha u partial_lambda u$を$partial_mu u$で微分すると、$alpha = mu$と$lambda = mu$の2か所から同じ項が出て、$partial cal(L) \/ partial (partial_mu u) = -eta^(mu lambda) partial_lambda u = -partial^mu u$です。$partial cal(L) \/ partial u = 0$なので、方程式は$partial_mu (-partial^mu u) = 0$、つまり$square u = 0$です。

  #strong[(2)]　$partial^0 u = -(1 \/ c) u_t$なので
  $ T^(0 0) = partial^0 u partial^0 u - cal(L) = 1 / c^2 u_t^2 + 1 / 2 (-1 / c^2 u_t^2 + abs(nabla u)^2) = 1 / (2 c^2) u_t^2 + 1 / 2 abs(nabla u)^2 $
  で、2乗の和なので負になりません。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$partial^nu cal(L) = (partial cal(L) \/ partial u) partial^nu u + (partial cal(L) \/ partial (partial_mu u)) partial^nu partial_mu u$です（$cal(L)$は場所と時刻をじかに含みません）。積の微分から
  $ partial_mu T^(mu nu) = -partial_mu ((partial cal(L)) / (partial (partial_mu u))) partial^nu u - (partial cal(L)) / (partial (partial_mu u)) partial_mu partial^nu u + partial^nu cal(L) $
  です。場のオイラー-ラグランジュ方程式で1つ目の項は$-(partial cal(L) \/ partial u) partial^nu u$になり、$partial^nu cal(L)$の1つ目の項と打ち消しあいます。

  2つ目の項は、偏微分の順序交換で$partial^nu cal(L)$の2つ目の項と打ち消しあいます。したがって$partial_mu T^(mu nu) = 0$です。
  ]
]
