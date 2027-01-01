#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E1-0", [2種類の原子を混ぜる],kind:[例題],aim:[分極を求めるとき、原子1個の双極子モーメントを何個分足したか。],back:[#sec-link(1, [第1節])])[
原子1個の双極子モーメントは、A なら $alpha bold(E)$、B なら $3alpha bold(E)$ です。単位体積にある分を足すと
$ bold(P) = 2n alpha bold(E) + n (3alpha bold(E)) = 5n alpha bold(E) $
です。残るのは A の分だけなので、もとの $2/5$ 倍です。取り除いたのは個数では全体の $1/3$ ですが、分極のうち取り除いた原子が占める割合は $3/5$ でした。
]

#answer("E2-0", [表面に電荷がない板],kind:[例題],aim:[内部に正負の電荷があるのに、全体が中性になることを説明できたか。],back:[#sec-link(2, [第2節])])[
両面とも $P_x=0$ なので、表面の分極電荷は0です。内部では
$ rho_upright(b)=- (dif P_x)/(dif x) = - (4P_0)/d (1- (2x)/d) $
です。左半分について積分すると $P_x (0) - P_x (d \/ 2) = -P_0$、右半分では $P_x (d \/ 2) - P_x (d) = P_0$ です。2つを足すと0になります。中央は物質の境目ではないので、そこに面電荷は加えません。
]

#answer("E4-0", [境目の電荷を電場から測る],kind:[例題],aim:[法線の向きを決め、電束密度の差をとったか。],back:[#sec-link(4, [第4節])])[
満たします。境目に平行な $x,y$ 成分が上下で同じだからです。上向きを正にとると、自由な電荷の面密度は
$ sigma_upright(f) = D_(z,"上") - D_(z,"下") = 3 epsilon_0 E_(z,"上") - epsilon_0 E_(z,"下") $
です。測定値と $epsilon_0 approx 8.85 times 10^(-12)$~F/m を代入すると、$8.85 times 10^(-12) times (3 times 1 - 6) approx -2.7 times 10^(-11)$~C/m² です。電場の差だけで計算すると、分極電荷まで数えてしまいます。
]

#answer("E5-0", [電池から来た仕事はどこへ行くか],kind:[例題],aim:[電池のした仕事と、電場に残るエネルギーの増加を別々に数えたか。],back:[#sec-link(5, [第5節])])[
電圧が一定なので、電荷の増加は $Delta Q=V Delta C=3.0 times 10^(-8)$~C です。電池がした仕事は $V Delta Q=3.0 times 10^(-7)$~J です。一方、場に残るエネルギーの増加は
$ Delta U=1/2 V^2 Delta C=1.5 times 10^(-7) " J" $
です。差の $1.5 times 10^(-7)$~J が、板を引きこむ力のした仕事です。
]

#answer("E6-0", [磁石の上面と下面を流れる電流],kind:[例題],aim:[面ごとに外向きの法線をとり直したか。],back:[#sec-link(6, [第6節])])[
外向きの単位法線を $hat(bold(n))$ とすると、面密度は $bold(K)_upright(b)=bold(M) times hat(bold(n))$ です。$bold(e)_x times bold(e)_z=-bold(e)_y$ なので、上面では $-M bold(e)_y$、下面では $+M bold(e)_y$ です。
法線が $plus.minus bold(e)_x$ の2面では、磁化と法線の外積が0です。法線が $plus.minus bold(e)_y$ の2面には $plus.minus M bold(e)_z$ が流れます。向きをたどると、電流は1周してもとに戻ります。
]

#answer("E8-0", [極板に来た電流を2つに分ける],kind:[例題],aim:[分極電流がすでに電束密度の時間変化に含まれることを確かめたか。],back:[#sec-link(8, [第8節])])[
$bold(D)=4 epsilon_0 bold(E)$ です。正の極板にたまる自由な電荷が毎秒 12 mC 増えるので、$partial bold(D) \/ partial t$ の面積分は 12 mA です。よって $epsilon_0 partial bold(E) \/ partial t$ の面積分はその $1/4$ の 3 mA です。
$bold(P)=bold(D)-epsilon_0 bold(E)=3 epsilon_0 bold(E)$ なので、分極電流は $3 times 3=9$~mA です。合計は $3+9=12$~mA。ここにさらに 9 mA を足すと同じ電流を2回数えてしまいます。
]