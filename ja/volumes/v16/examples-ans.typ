#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E1-0", [行きと帰りで道を変える],kind:[例題],aim:[同じ向きに計算した2つの線積分を、帰りだけ逆向きにできたか。],back:[#sec-link(1, [第1節])])[
行きの最初の辺は $y=0$ なので0、次の辺は $x=2$ なので $integral_0^1 4 dif y=4$ です。帰りは $x=2t,y=t$ とおき、$t$ を1から0へ減らします。
$ integral_1^0 (2t+4t) dif t=3[t^2]_1^0=-3. $
循環は $4-3=1$。向きを逆にすると、各辺で進む向きが逆になり、合計は $-1$ です。
]

#answer("E2-0", [斜めに傾けた小さな輪],kind:[例題],aim:[どの面の循環を測ると回転のどの成分がわかるか、法線との内積で確かめたか。],back:[#sec-link(2, [第2節])])[
回転の $x$ 成分は $partial(2y)\/partial y-partial x\/partial z=2$、$y$ 成分は0、$z$ 成分は $partial x\/partial x=1$ です。法線に沿う成分を取ると
$ frac((2,0,1) dot (1,0,-1),sqrt(2))=(2-1)/sqrt(2)=1/sqrt(2). $
これが求める極限です。逆にたどれば法線も逆になり、$-1\/sqrt(2)$ です。
]

#answer("E3-0", [三角形を下から見る],kind:[例題],aim:[曲面を選ぶときに、縁の向きから法線を決められたか。],back:[#sec-link(3, [第3節])])[
上から見て時計回りなので法線は下向きです。回転は $(0,0,2x)$ です。三角形の高さは $1-x\/2$ なので
$ integral_0^2 (-2x)(1-x/2) dif x=[-x^2+x^3/3]_0^2=-4/3. $
$bold(E) dot dif bold(r)=x^2 dif y$ です。縦の辺は $x=0$、横の辺は $dif y=0$ なので、どちらの辺でも線積分は0です。斜辺で $dif y=-upright(d) x\/2$ より $integral_0^2 -x^2\/2 dif x=-4\/3$ と一致します。
]

#answer("E4-0", [2つの測定値は両立するか],kind:[例題],aim:[回転の検査と、積分で残る関数の決め方を両方使ったか。],back:[#sec-link(4, [第4節])])[
回転の $z$ 成分は $b-1$ なので、$b=1$ が必要です。$partial phi\/partial x=-2x-y$ を積分すると $phi=-x^2-x y+g(y,z)$。残る成分と比べると
$ -x+partial g/(partial y)=-x-3y, quad partial g/(partial z)=0. $
$g=-3y^2\/2+C$ です。原点での値から $C=5$ なので
$ phi=-x^2-x y-3/2 y^2+5. $
この式の勾配の符号を変えると、もとの3つの成分に戻ります。
]

#answer("E5-0", [数値が一定でも向きが変わる],kind:[例題],aim:[円筒の外側と内側の面積の違いから、発散の符号を説明できたか。],back:[#sec-link(5, [第5節])])[
$op("div") bold(E)=(1\/s) dif(3s)\/upright(d)s=3\/s$ です。上下の面で流束は0です。外側と内側で法線は逆なので、正味は $3(4pi-2pi)=6pi$。一方、
$ integral_1^2 (3/s) 2pi s dif s=6pi. $
外側のほうが広いので、場の大きさが同じでも出る量が多くなります。
]

#answer("E6-0", [軸で式が使えないとき],kind:[例題],aim:[座標の式で割れない点を、直交座標に戻して判定できたか。],back:[#sec-link(6, [第6節])])[
$partial f\/partial s=2s sin(2phi)$ なので、半径方向の項は $(1\/s) partial (2s^2 sin(2phi))\/partial s=4sin(2phi)$ です。角度の項は
$ 1/s^2 (partial^2 f)/(partial phi^2)=-4sin(2phi). $
和は0です。軸上で $s^2$ で割ることはできませんが、$f=2x y$ は軸上でも成り立ち、直交座標の各変数で2回ずつ微分すると、いずれも0です。
]