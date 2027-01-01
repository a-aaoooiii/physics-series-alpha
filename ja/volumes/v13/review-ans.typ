#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[変換でラグランジアンが変わっても、一定になる量を作れたか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])])[
速度と $x-y$ は不変です。$delta L=F epsilon=epsilon upright(d)(F t) \/ upright(d)t$ なので、定理の時間微分の項に使う関数は $Lambda=F t$。両方の座標を同じだけずらしたので
$ Q=p_x+p_y-F t=m(dot(x)+dot(y))-F t $
が一定です。実際、$m dot.double(x)=-k(x-y)+F$ と $m dot.double(y)=k(x-y)$ を足せば $dot(Q)=0$。運動量の和そのものは毎秒一定の割合で増えます。
]

#answer("TB", [B],kind:[初見問題],aim:[動くばねの中心で測ったエネルギーを、地面の座標を使っても追えたか。],back:[#sec-link(3, [第3節])])[
$p=m dot(x)$、$h=m dot(x)^2 \/ 2+k(x-v t)^2 \/ 2$ です。運動方程式と $dot(h)=-partial L \/ partial t$ から
$ dot(p)=-k(x-v t), quad dot(h)=-k v(x-v t). $
したがって $c=-v$ です。$dot(x)=dot(q)+v$ を入れ、2乗をまとめると
$ h-v p=m/2 dot(q)^2+k/2 q^2-m/2 v^2. $
最後の定数を除けば、ばねの中心とともに動いて見た力学的エネルギーです。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[同じ角振動数でも、1つの形では書けない動きを見分けたか。],back:[#sec-link(4, [第4節])、#sec-link(5, [第5節])])[
$y$ が0のときは $z$ も0でなければなりません。$omega t=pi \/ 2$ とおくと $z=-B sin alpha$ なので、$sin alpha=0$ が必要です。

逆に $alpha$ が $pi$ の整数倍なら、$z=plus.minus(B \/ A)y$ で直線になります。例えば $alpha=pi \/ 2$ なら
$ y^2/A^2 + z^2/B^2=1. $
この動きは原点を通りません。振動数が1つでも、形を固定して1つの正弦や余弦をかけた動きとは限りません。
]

#answer("TD", [D],kind:[初見問題],aim:[軸の向きの測定だけでは決まらない回転と、その運動エネルギーを説明できたか。],back:[#sec-link(6, [第6節])、#sec-link(7, [第7節])])[
$dot(theta)=0$ なので、軸3に垂直な成分の2乗の和は $Omega^2 sin^2 theta=3 Omega^2 \/ 4$。軸に沿う成分は $omega_3=dot(psi)+Omega \/ 2$ です。よって
$ T=(3 I Omega^2)/8+J/2 (dot(psi)+Omega/2)^2. $
軸の向きだけでは $dot(psi)$ はわからず、$T$ は決まりません。第2項を0にする $dot(psi)=-Omega \/ 2$ で最小値 $3 I Omega^2 \/ 8$ です。$dot(psi)=0$ でも、軸方向の角速度は残ります。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[回転の速さを変えないトルクでも、角運動量の向きを変えられるか考えたか。],back:[#sec-link(7, [第7節])、#sec-link(8, [第8節])])[
角運動量は主軸で $(2 I_0 w,3 I_0 w,0)$ と一定です。慣性系での変化は軸自体の回転から生まれます。成分を主軸で書けば
$ bold(N)=bold(omega) times bold(L)=(0,0,(3-2) I_0 w^2). $
これは角速度に垂直なので、仕事率 $bold(N) dot bold(omega)$ は0です。運動エネルギーも $5 I_0 w^2 \/ 2$ のままです。角運動量の向きを変えるには、それでもトルクが必要です。
]

#answer("TF", [F],kind:[初見問題],aim:[歳差の速さと傾きの変化を分けて、軸の先が止まる条件を判断したか。],back:[#sec-link(6, [第6節])、#sec-link(9, [第9節])])[
$dot(phi)=(p_phi-p_psi cos theta) \/ (I_1 sin^2 theta)$ で、分母は正です。$cos theta=1 \/ 2$、つまり $theta=60 degree$ で0になります。これより浅い傾きでは負、深い傾きでは正です。

このときは傾きの折り返し点ではなく、$dot(theta) != 0$ です。軸の先は鉛直軸をめぐる向きを切り替えますが、傾きが変わる方向には動いています。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[ある決まった角だけの対称性と、微小な回転での対称性を区別したか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])])[
$90 degree$ の回転は $(x,y)$ を $(-y,x)$ にするので、$U$ は同じです。一方、微小な回転 $delta x=-epsilon y$、$delta y=epsilon x$ では
$ delta U=4k epsilon x y(y^2-x^2). $
一般に0になりません。実際 $F_x=-4k x^3$、$F_y=-4k y^3$ から、$(x,y)=(2a,a)$、$a>0$ でのトルクは $x F_y-y F_x=24k a^4$ です。連続的に回しても変わらないという条件が足りません。
]

#answer("TH", [H],kind:[初見問題],aim:[時刻を含む座標で、エネルギー関数と地面から見た力学的エネルギーを区別したか。],back:[#sec-link(3, [第3節])])[
$dot(x)=dot(q)+a t$ なので、$L=m(dot(q)+a t)^2 \/ 2$ です。$p=m(dot(q)+a t)=m v$ に対して
$ h &= p dot(q)-L = m v(v-a t)-m v^2/2 \
&=m v^2/2-m v a t. $
$dot(h)=-m v a$ は $-partial L \/ partial t$ と一致し、$v != 0$ なら一定の割合で $h$ が変わります。地面での力学的エネルギーは $m v^2 \/ 2$ のままです。動く目盛りが力を加えたわけではありません。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[角振動数の測定から質量比が決まる理由と、質量自体が決まらない理由を示せたか。],back:[#sec-link(4, [第4節])、#sec-link(5, [第5節])])[
遅い振動では $omega_"遅"^2=k \/ m$ です。速い振動の形と $(1,0,-1)$ は質量行列をはさんだ内積が0なので、両端の変位が同じです。形を $(1,b,1)$ とすると、重心が動かないことから $2m+M b=0$。左端の方程式から
$ omega_"速"^2 = k/m (1-b) = k/m (1+ (2m)/M). $
角振動数の比を2乗すると $4=1+2m \/ M$ なので $M \/ m=2 \/ 3$ です。すべての質量と $k$ を同じ正の数倍にしても、2つの角振動数は変わりません。
]

#answer("TJ", [J],kind:[初見問題],aim:[角速度の軸方向成分の符号と、角運動量の向きの関係を示せたか。],back:[#sec-link(6, [第6節])、#sec-link(7, [第7節])])[
$theta=pi$ が続くので $dot(theta)=0$。軸3は下向きで、鉛直上向きの回転と反対向きです。
$ omega_3=dot(psi)+dot(phi) cos pi=dot(psi)-dot(phi). $
どちらも $omega_3=2$~rad/s で、垂直な2成分は0です。軸3の向きとそのまわりの回転が同じで、初めの向きも同じなので、同じ運動です。鉛直上向きの角運動量成分は $-I_3 omega_3=-(2 thin "rad/s") I_3$ です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[不安定な回転でも、初めは小さくなるずれがあることを方程式から説明できたか。],back:[#sec-link(8, [第8節])])[
$dot.double(u)=-3 b dot(v)=3 b^2 u$ なので、$lambda=sqrt(3)b$ として
$ u=C upright(e)^(lambda t)+D upright(e)^(-lambda t). $
減る成分だけにするには $C=0$、つまり $dot(u)(0)=-lambda u(0)$ が必要です。最初の式より $v(0)=u(0) \/ sqrt(3)$。このとき $v$ も同じ割合で減ります。

この比を少しでも変えると $C != 0$ となり、増える成分が現れます。どんなに小さいずれの中にも大きくなるものがあるので、不安定です。
]

#answer("TL", [L],kind:[初見問題],aim:[2つの歳差の測定から、別の傾きで一定の歳差運動ができるかを判断できたか。],back:[#sec-link(9, [第9節])])[
鉛直軸まわりの角速度を $u$ とします。$P=I_3 omega_3 \/ I_1$、$Q=M g d \/ I_1$ とおけば、$u^2 cos theta_0-P u+Q=0$ です。秒を単位にとると、$60 degree$ では左辺が
$ 1/2 u^2-P u+Q=1/2 (u-2)(u-6) $
です。係数を比べると $P=4$、$Q=6$。次の傾きで必要な式は $(3 \/ 4) u^2-4u+6=0$ です。判別式は $16-18=-2$ で、実数の解がありません。したがって同じ $omega_3$ ではその傾きを保てません。
]