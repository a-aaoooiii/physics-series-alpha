#import "/template/physics.typ": *

#ans-chapter([第3節　相空間で数える])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [相空間での状態数を微分して殻の中の状態数を求め、状態数が小さいときは古典的な数え方が使えないことに気づけること。], back: [第30巻第6節のプランク定数])[
  #strong[(1)]　$Omega(E) = 2 L sqrt(2 m) E^(1 slash 2) slash h$を$E$で微分すると
  $ Omega'(E) = (2 L sqrt(2 m)) / h times 1 / (2 sqrt(E)) = L / h sqrt((2 m) / E) $
  なので、$W approx (L slash h) sqrt(2 m slash E) thin delta E$です。

  #strong[(2)]　まず
  $ sqrt(2 m E) = sqrt(2 times 9.11 times 10^(-31) times 1.6 times 10^(-19)) "kg·m/s" approx 5.4 times 10^(-25) "kg·m/s" $
  なので
  $ Omega = (2 times 1.0 times 10^(-9) times 5.4 times 10^(-25)) / (6.63 times 10^(-34)) approx 1.6 $
  です。これは面積比の見積もりで、実際の状態が1.6~個あるという意味ではありません。区画が少なすぎて面積で近似できません。

  小さな箱の中の軽い電子のように、状態数が1の程度になるところでは、量子力学で考える必要があります。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [拡大の考えで状態数のべきを求め、1~つずつの状態数を組み合わせて、2~つの系の状態数を積分で求められること。])[
  #strong[(1)]　すべての座標$(q_1, q_2, p_1, p_2)$を$sqrt(lambda)$~倍すると、エネルギーは$lambda$~倍になるので、エネルギーが$E$以下の領域は、エネルギーが$lambda E$以下の領域に移ります。4~つの向きのそれぞれに$sqrt(lambda)$~倍なので、体積は$lambda^2$~倍です。$Omega(lambda E) = lambda^2 Omega(E)$がどの$lambda$でも成り立つので、$Omega(E)$は$E^2$に比例します。

  #strong[(2)]　$k = 2 pi slash (h omega)$とおくと
  $ Omega(E) = integral_0^E k dot k (E - E_1) dif E_1 = k^2 [E E_1 - E_1^2 / 2]_0^E = k^2 E^2 / 2 = 1 / 2 ((2 pi E) / (h omega))^2 $
  で、確かに$E^2$に比例します。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [力を受けない粒子の運動で、相空間の点の集まりの面積が変わらないこと（リウヴィルの定理）を、具体的に確かめること。])[
  #strong[(1)]　どの点も、$p$は変わらず、$q$は$p t slash m$だけ増えます。4~つの頂点は
  $ ((p_0 t) / m, p_0), quad (a + (p_0 t) / m, p_0), quad (a + ((p_0 + b) t) / m, p_0 + b), quad (((p_0 + b) t) / m, p_0 + b) $
  です。

  #strong[(2)]　下の辺と上の辺は、どちらも長さ$a$で、$p$の軸に垂直です。2~つの辺の$p$の差は$b$なので、この平行四辺形の面積は、底辺$a$ × 高さ$b$ = $a b$で、時刻0の長方形と同じです。
]
]
