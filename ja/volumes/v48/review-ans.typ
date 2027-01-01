#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[同じ加速度を光の落下と振動数のずれから求められますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs1.2")[確認問題1.2]])[
入射時に箱が静止して見える慣性系では、光が進む時間は$6 slash c=2.0 times 10^(-8)$~sです。この間に壁が上がる距離を$y$とすると、
$ a=frac(2 y,t^2)=frac(4.0 times 10^(-15),4.0 times 10^(-16)) space "m/s"^2=10 space "m/s"^2 $
です。

上向きの光が届くまでに天井は$a h slash c$だけ速くなり、光源から遠ざかります。振動数の変化率は$-a h slash c^2 approx -3.3 times 10^(-16)$です。等価原理によれば、下向きの一様な重力の中でも同じ結果になります。
]

#answer("TB", [B],kind:[初見問題],aim:[加速度を求めるとき、どの時計で微分しましたか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs4.2")[確認問題4.2]])[
放した瞬間は$dif x=0$です。未来向きに$dif tau=2 dif t$なので、$dot(t)=1 slash 2$です。点は固有時による微分です。

$Gamma^x_(t t)=-partial_x g_(t t) slash 2=k(1+k x)=2k$です。測地線方程式から
$ dot.double(x)=-2k dot(t)^2=-k slash 2 $
を得ます。放した瞬間は$dif x slash upright(d) t=0$なので、連鎖律で$dot.double(x)=(dif^2 x slash upright(d) t^2) dot(t)^2$です。座標時刻で測る加速度は$-2k$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[一様な重力を加えると、粒子の間隔の変化も変わりますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs5.3")[確認問題5.3]])[
ニュートン極限では加速度は$-partial_z Phi=-g-k z$なので、下では$-g$、上では$-g-k h$です。上の加速度から下の加速度を引くと$-k h$です。

下の粒子と一緒に落ちると、両方の加速度に$g$を足すことになります。上の粒子は下の粒子に向かって加速します。曲率成分は$k>0$で、間隔の加速度はこの成分に$-h$をかけた値です。一様な項の係数$g$を変えても潮汐力は変わりません。
]

#answer("TD", [D],kind:[初見問題],aim:[角運動量が同じ2つの円軌道でエネルギーは等しくなりますか。],back:[#sec-link(6, [#box[第6節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.1")[確認問題7.1]])[
有効ポテンシャル$V=-M slash r+L^2 slash (2r^2)-M L^2 slash r^3$を微分すると
$ r^4 V'=M(r-9 M slash 2)(r-9M) $
です。小さい半径から順に符号は正、負、正です。$r=9 M slash 2$は山の頂で不安定、$r=9 M$は谷底で安定です。

円では動径速度が0なので、規格化と保存量から$E^2=(1-2M slash r)(1+L^2 slash r^2)$です。内側では$E^2=(5 slash 9)(5 slash 3)=25 slash 27$、外側では$E^2=(7 slash 9)(7 slash 6)=49 slash 54$です。安定な外側のほうが$E$は小さくなります。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[同じ星を通して2つの光源を見ると、輪の大きさはどう変わりますか。],back:[#sec-link(8, [#box[第8節]])、#study-ref("qs8.3")[確認問題8.3]])[
$G=c=1$とし、光源までの距離を$S$とおきます。輪の角半径の2~乗は
$ theta_"E"^2=frac(4M,D)(1-D slash S) $
です。括弧の中は$S=2D$で$1 slash 2$、$S=4D$で$3 slash 4$、無限遠で1です。

角度の比は平方根をとって求めます。遠い光源では$0.80 sqrt(3 slash 2) approx 0.98$~秒角、極限では$0.80 sqrt(2) approx 1.13$~秒角です。光源をいくら遠ざけても、この角度を超えません。
]

#answer("TF", [F],kind:[初見問題],aim:[同じ高さで静止した時計と衛星の時計を比べると、何が残りますか。],back:[#sec-link(6, [#box[第6節]])、#sec-link(9, [#box[第9節]])、#study-ref("qs9.2")[確認問題9.2]])[
$x=M slash r$とおくと、座標時刻に対する進み方は静止した時計が$sqrt(1-2x) approx 1-x$、衛星は$sqrt(1-3x) approx 1-3x slash 2$です。

衛星の進み方を静止した時計の進み方で割ると
$ frac(1-3x slash 2,1-x) approx (1-3x slash 2)(1+x) approx 1-x slash 2 $
です。同じ高さなので重力の効果が消え、運動による遅れだけが残ります。遅れは$86400 times 4.43 times 10^(-3) slash (2 times 2.66 times 10^7) approx 7.19 times 10^(-6)$~sです。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[時計の進みが位置によって変われば、潮汐力も必ずありますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(3, [#box[第3節]])、#study-ref("qs3.3")[確認問題3.3]])[
静止した時計では$dif tau=(1+g x) dif t$です。天井の高さを$h$とすると、$1+g h=5 slash 4$より$h=1 slash (4g)$です。

放す瞬間に床が静止して見える慣性系を選びます。2つの粒子は同じ初速度で、その後も等速直線運動をするので、間隔は変わりません。床に対してはどちらも落ちますが、潮汐力は0です。時計の進み方に差があるだけでは、時空が曲がっているとはいえません。
]

#answer("TH", [H],kind:[初見問題],aim:[高さによる進みを運動による遅れで打ち消せますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(9, [#box[第9節]])、#study-ref("qs2.2")[確認問題2.2]])[
高さによる進みは$g h slash c^2$、運動による遅れは$v^2 slash (2c^2)$です。両者を等しくすると$v=sqrt(2g h)=100$~#box[m/s]です。水平に動く物体が円軌道を自由落下するという条件はありません。

速さが半分になると遅れは4分の1になります。したがって上の時計が
$ frac(3 g h,4 c^2) times 1000 "s" approx 4.17 times 10^(-11) "s" $
進みます。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[固有時を停留させる条件から、振動の周期を求められますか。],back:[#sec-link(4, [#box[第4節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs4.3")[確認問題4.3]])[
ここでは点を$t$による微分とします。固有時は
$ integral sqrt(1+k x^2-dot(x)^2) dif t approx integral (1+frac(k x^2,2)-frac(dot(x)^2,2)) dif t $
です。被積分関数を$F$とすると、#h(1.2pt)$partial F slash partial dot(x)=-dot(x)$、#h(1.2pt)$partial F slash partial x=k x$です。停留条件は$-dot.double(x)-k x=0$となります。

計量から$Phi=k x^2 slash 2$と読めるので、ニュートン極限でも$dot.double(x)=-partial_x Phi=-k x$です。角振動数は$sqrt(k)$、周期は$2 pi slash sqrt(k)$です。
]

#answer("TJ", [J],kind:[初見問題],aim:[光の往復時間から測る距離は、どの時計を使っても同じですか。],back:[#sec-link(6, [#box[第6節]])、#study-ref("qs6.3")[確認問題6.3]])[
光では$dif s^2=0$なので、片道の座標時間はどちら向きでも
$ integral_(4M)^(8M) frac(r,r-2M) dif r=integral_(4M)^(8M) (1+frac(2M,r-2M)) dif r=4M+2M ln 3 $
です。往復では$8M+4M ln 3$です。

片道の座標時間を$T$とすれば、測った往復時間の半分は$sqrt(f) T$です。内側で$T slash sqrt(2)$、外側で$sqrt(3) T slash 2$なので、外側の値が内側の$sqrt(3 slash 2)$~倍です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[光の曲がりと近日点移動の比から、離心率を求められますか。],back:[#sec-link(7, [#box[第7節]])、#sec-link(8, [#box[第8節]])、#study-ref("qs7.3")[確認問題7.3]])[
$G=c=1$とします。近日点移動は$6 pi M slash (a(1-e^2))$、光の曲がりは$4M slash b$です。同じ単位の角度で割り算をすると、共通の質量$M$が消えます。

$b=a$なので
$ frac(3 pi,2(1-e^2))=2 pi, quad 1-e^2=frac(3,4) $
です。$e$は正なので$e=1 slash 2$です。長半径が同じなら、離心率が大きいほど近日点が大きく進みます。
]

#answer("TL", [L],kind:[初見問題],aim:[衛星の時計から、惑星の表面重力を推定できますか。],back:[#sec-link(5, [#box[第5節]])、#sec-link(9, [#box[第9節]])、#study-ref("qs5.2")[確認問題5.2]])[
$U=G M slash R$とおきます。ニュートン極限の向心加速度と引力を等しくすると$v^2=G M slash (3R)=U slash 3$です。表面からのポテンシャル差は$2U slash 3$です。

時計の進みの差を経過時間で割ると
$ frac(1.0 times 10^(-6),3000)=frac(1,c^2)(frac(2U,3)-frac(U,6))=frac(U,2c^2) $
です。よって$U=6.0 times 10^7 space "m"^2"/s"^2$です。表面では$g=U slash R=10 space "m/s"^2$、衛星の速さは$sqrt(U slash 3) approx 4.47$~#box[km/s]です。
]