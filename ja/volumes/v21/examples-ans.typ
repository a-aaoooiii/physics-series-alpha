#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E1-0", [筒を太くすると、電荷の減り方はどうなるか],kind:[例題],aim:[側面を通り抜ける電流と、体積あたりの電荷の減り方を区別できたか。],back:[#sec-link(1, [第1節])])[
両端の面を電流は通りません。側面の面積は $2 pi a L$、そこを外向きに流れる電流密度は $k a$ です。円柱の中の電荷を $Q$ とすると
$ - (dif Q)/(dif t)=2 pi a L dot k a=2 pi k a^2 L. $
半径を2倍にすると、電流は4倍、体積も4倍です。どちらの円柱でも、体積で割った減り方は $2k$ です。
]

#answer("E2-0", [極板の半分を通る変位電流],kind:[例題],aim:[長さと面積のどちらに比例するかを、式の左右で見分けたか。],back:[#sec-link(2, [第2節])])[
円の内側を通る変位電流は、1周積分を $mu_0$ で割った 3 mA です。変位電流の密度は一様です。最初の円は極板の面積の半分を囲むので、全体では 6 mA です。
次の円が囲む面積は極板の $1\/4$。したがって1周積分は $mu_0 times 1.5$~mA です。
]

#answer("E3-0", [磁場から電場の変化を読む],kind:[例題],aim:[回転の符号を成分で調べ、残りの3つの法則も確かめたか。],back:[#sec-link(3, [第3節])])[
磁場の回転の $z$ 成分は $partial B_y\/partial x-partial B_x\/partial y=-b$ です。電流がないので
$ -b=mu_0 epsilon_0 f'(t), quad f(t)=- (b t)/(mu_0 epsilon_0). $
積分定数は $f(0)=0$ から0です。電場は $-z$ 向き。電場と磁場の発散はどちらも0で、電場の回転も磁場の時間微分も0です。
]

#answer("E4-0", [導線のどこで熱が出るか],kind:[例題],aim:[半径を変えたとき、側面積とエネルギーの流れの両方が変わることを追えたか。],back:[#sec-link(4, [第4節])])[
$bold(e)_z times bold(e)_phi$ は軸へ向かいます。半径 $s$ の側面では、内向きの流れの大きさは $E B_phi\/mu_0=E J s\/2$。両端の面を通る流れはないので
$ P(s)=2 pi s L dot (E J s)/2=pi s^2 L E J. $
導線全体の発熱は毎秒 $pi a^2 L E J$。したがって $P(a\/2)$ はその $1\/4$ です。
]

#answer("E5-0", [電場が逆向きの2つのすき間],kind:[例題],aim:[運動量を足す前に、2つの外積の向きを確かめたか。],back:[#sec-link(5, [第5節])])[
1つ目の運動量は $epsilon_0 E B V bold(e)_y$ です。2つ目は電場が逆で、体積は2倍。和は
$ (1-2) epsilon_0 E B V bold(e)_y=-epsilon_0 E B V bold(e)_y. $
2つ目の磁場も逆にすると、外積の向きが1つ目とそろい、和は $3 epsilon_0 E B V bold(e)_y$ です。場のエネルギーはどちらの場合も同じです。
]

#answer("E7-0", [電場を残して書き方を変える],kind:[例題],aim:[ベクトルポテンシャルを消したあと、電場をどの項が表すかを追えたか。],back:[#sec-link(7, [第7節])])[
$bold(A)$ は $k t x y$ の勾配です。そこで $chi=-k t x y$ とすれば
$ bold(A)'=bold(A)+nabla chi=bold(0), quad phi'=phi-(partial chi)/(partial t)=k x y. $
変換前は $-partial bold(A)\/partial t$、変換後は $-nabla phi'$ が電場を表します。どちらも $-k (y,x,0)$ です。磁場はどちらも0です。
]