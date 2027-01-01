#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E1-0", [逆向きに流れるちり],kind:[例題],aim:[運動量の密度が消えると、運動量の流れも消えますか。],back:[#sec-link(1, [#box[第1節]ステップ2〜4])])[
どちらの流れも$gamma=1 slash sqrt(1-0.6^2)=5 slash 4$です。1組ごとに$T^(mu nu)=rho_0 u^mu u^nu$に$u^mu=gamma(1,plus.minus 0.6,0,0)$を入れます。

速度の符号が変わると$T^(0 x)$だけは符号が反転します。2組を足すと
$ T^(0 0)=frac(25,8) rho_0, quad T^(0 x)=0, quad T^(x x)=frac(9,8) rho_0 $
です。負の運動量が負の向きに運ばれても、積は正です。$T^(y y)=T^(z z)=0$なので、圧力は方向によって違います。
]

#answer("E3-0", [面積と時計から質量を測る],kind:[例題],aim:[球面の面積から計量の半径をどう読み取りますか。],back:[#sec-link(3, [#box[第3節]ステップ1・8])])[
球面の面積は$4 pi r^2$なので、$r^2=900 space "km"^2$、つまり$r=30$~kmです。

静止した時計の進み方を比べると
$ sqrt(1-r_"s" slash r)=frac(4,5), quad frac(r_"s",r)=1-frac(16,25)=frac(9,25) $
です。よって$r_"s"=10.8$~kmで、$G M slash c^2$はその半分の5.4~kmです。時計を置いた球面の半径は、求めたシュヴァルツシルト半径より大きくなっています。
]

#answer("E4-0", [同じ受信機に届く2つの光],kind:[例題],aim:[光源を地平線に近づけると、到着はどれだけ遅れますか。],back:[#sec-link(4, [#box[第4節]ステップ1・5])])[
内側の光が$2 r_"s"$まで進む時間だけ、到着が遅れます。その先の道のりは共通です。外向きの光では$dif t=upright(d) r slash (1-r_"s" slash r)$なので、
$ Delta t=integral_(1.1 r_"s")^(2 r_"s") (1+frac(r_"s",r-r_"s")) dif r=(0.9+ln 10) r_"s" $
です。座標時刻の差は約$3.20 r_"s"$です。

受信機は静止しているので、固有時の差は$Delta tau=sqrt(1-1 slash 10) Delta t approx 3.04 r_"s"$です。ここで使う半径は受信機の位置で決まります。
]

#answer("E5-0", [トレースを2回逆にする],kind:[例題],aim:[時間成分だけが残るのは、変換の前と後のどちらですか。],back:[#sec-link(5, [#box[第5節]ステップ4])])[
時間成分の符号に注意すると、$overline(h)=-6 epsilon$です。4~次元では$overline(h)=-h$なので、元に戻す式も
$ h_(mu nu)=overline(h)_(mu nu)-frac(1,2) eta_(mu nu) overline(h) $
です。時間成分は$(6-3) epsilon$、空間の対角成分はどれも$3 epsilon$になります。

元のトレースは$(-3+3+3+3) epsilon=6 epsilon$です。再びトレースを逆にすると、時間成分だけが$6 epsilon$になり、空間成分は消えます。
]

#answer("E6-0", [伸び縮みしない向き],kind:[例題],aim:[波が来ても長さが変わらない線はどの向きですか。],back:[#sec-link(6, [#box[第6節]ステップ5])])[
角度を$theta$とすると、長さの変化率は
$ frac(Delta L,L)=frac(h,2)(cos 2 theta+sin 2 theta)=frac(h,sqrt(2)) cos(2 theta-pi slash 4) $
です。余弦が0になるには、$2 theta-pi slash 4$が$pi slash 2$か$3 pi slash 2$になればよいので、答えは67.5~度と157.5~度です。

2つの向きは直交します。どちらでも2つの偏りによる長さの変化が打ち消し合います。
]

#answer("E9-0", [膨張率が半分になるまで],kind:[例題],aim:[同じ割合で膨張率が下がる間に、宇宙はどれだけ膨張しますか。],back:[#sec-link(9, [#box[第9節]ステップ5〜7])])[
どちらも$H^2$は密度$rho$に比例するので、密度は初めの$1 slash 4$になります。

スケール因子の倍率を$x$とします。物質の密度は体積に反比例するので$x^(-3)=1 slash 4$です。放射は波長が伸びて光子1つのエネルギーも減るので、$x^(-4)=1 slash 4$です。したがって
$ x_"m"=4^(1 slash 3) approx 1.59, quad x_"r"=4^(1 slash 4)=sqrt(2) approx 1.41 $
です。同じ割合だけ密度が下がるまでに、物質だけの宇宙のほうが大きく膨張します。
]