#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[棒の加速度と、棒に沿う加速度の符号を結びつけたか。],back:[#sec-link(1, [第1節])、#sec-link(6, [第6節])])[
目印から棒に沿って右上へ $q$ とすると、$x=A t^2 \/ 2+q cos alpha$、$y=q sin alpha$ です。
$ L=m/2 (A^2 t^2 +2 A t dot(q) cos alpha + dot(q)^2) - m g q sin alpha. $
$partial L \/ partial dot(q)=m(A t cos alpha+dot(q))$。したがって $dot.double(q)=-g sin alpha-A cos alpha$ です。

初めに $q=dot(q)=0$ なので、$A=-g tan alpha$ ならそのままです。棒は左向きに加速し、棒から見ると右向きの慣性力の棒に沿う成分が、重力の棒に沿う成分を打ち消します。
]

#answer("TB", [B],kind:[初見問題],aim:[角をもつ曲線で、区間を分けたときの端の項に気づいたか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])、#sec-link(4, [第4節])])[
$f=y'^2$ から $y''=0$、第一積分は $y'^2=1$ です。角の1点を除けば条件は合います。しかし $eta=1-x^2$ とすると、1次の項は
$ delta J &= 2 epsilon (-integral_(-1)^0 eta' dif x + integral_0^1 eta' dif x) \
&=2 epsilon (-1-1)=-4 epsilon . $
よって停留しません。左右の傾きが逆なので、分けて積分すると $x=0$ での $eta(0)$ が両側から同じ符号で残ります。両端だけを見て消すことはできません。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[作用の値・運動方程式・一般化運動量を区別したか。],back:[#sec-link(5, [第5節])、#sec-link(7, [第7節])])[
$b x dot(x)$ は $b x^2 \/ 2$ の時間微分です。よって $S_2-S_1=b D^2 \/ 2$ は一定で、両端を固定した変分は同じです。

一般化運動量は $p_1=m dot(x)$、$p_2=m dot(x)+b x$ で式が違います。ところが $L_2$ では
$ (dif p_2)/(dif t)=m dot.double(x)+b dot(x)=(partial L_2)/(partial x)=b dot(x). $
両方とも $m dot.double(x)=0$ です。一般化運動量の違いだけで、物体にはたらく力を決めてはいけません。
]

#answer("TD", [D],kind:[初見問題],aim:[拘束力が角運動量を変えずに仕事をする例を説明できたか。],back:[#sec-link(6, [第6節])、#sec-link(7, [第7節])、#sec-link(8, [第8節])])[
$L=m(dot(r)^2+r^2 dot(phi)^2) \/ 2$ に $lambda(r-R+u t)$ を足しても $phi$ は循環座標です。$p_phi=m r^2 dot(phi)$ は一定なので、半径が半分になると角速度は4倍です。
$ T_"円周"=p_phi^2/(2m r^2) $
も4倍です。半径方向の速さは $u$ のまま。増えたエネルギーは糸がした正の仕事です。力は穴へ向かい、実際の速度にも穴へ向かう成分があります。角運動量が一定でも仕事が0とは限りません。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[1次の項が消えたとき、残る項から安定性を判断したか。],back:[#sec-link(9, [第9節])])[
$sin^2 theta=1-cos^2 theta$ を使うと
$ U(theta)-U(0) = (m g R)/2 (1-cos theta)^2. $
小さなずれでも0以外なら正で、最下点は谷です。さらに $-upright(d) U \/ upright(d) theta=-m g R(1-cos theta)sin theta$ は、小さな正の角では負、負の角では正です。

ずらして放すと戻り始めます。戻す項は $theta$ の3乗から始まるので、1次までの近似では見えません。
]

#answer("TF", [F],kind:[初見問題],aim:[2つの基準振動の速度を重ね、同じ位置から始まる運動を分けたか。],back:[#sec-link(10, [第10節])])[
時刻0で両方の角が0なので、2つの基準振動をそれぞれ正弦で表せます。時刻0で上の棒の角速度を2つの基準振動に分け、遅いほうを $a$、速いほうを $b$ とすると
$ a+b=w, quad sqrt(2)(a-b)=0. $
よって $a=b=w \/ 2$ です。正弦を微分すると角振動数がかかるので
$ theta_1(t)=w/(2 omega_-) sin(omega_- t) + w/(2 omega_+) sin(omega_+ t). $
2つの基準振動で時刻0の角速度が等しくても、角の振幅は遅いほうが大きくなります。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[角速度を外から指定する場合と、角運動量が保存される場合を比べたか。],back:[#sec-link(1, [第1節])、#sec-link(7, [第7節])、#sec-link(9, [第9節])])[
甲では棒が角速度を $Omega$ に保ちます。乙は角運動量が一定なので $r^2 dot(phi)=R^2 Omega$、従って $2R$ では $dot(phi)=Omega \/ 4$ です。

どちらも半径方向に力を受けないので $dot.double(r)=r dot(phi)^2$。よって
$ dot.double(r)_"甲"=2R Omega^2, quad dot.double(r)_"乙"= R Omega^2/8. $
乙の加速度ベクトルは0です。まっすぐ等速で動いても、原点からの距離は一定の割合では増えません。
]

#answer("TH", [H],kind:[初見問題],aim:[1つの試し方で決めた係数を、任意のずらし方に対して確かめたか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])、#sec-link(5, [第5節])])[
$dot(x)=c(tau-2t)$ です。$0$ から $tau$ まで $(tau-2t)^2$ と $t(tau-t)$ を積分すると、それぞれ $tau^3 \/ 3$ と $tau^3 \/ 6$。よって
$ S=m tau^3/6 (c^2-g c), quad (dif S)/(dif c)=m tau^3/6 (2c-g). $
$c=g \/ 2$ で停留します。これだけでは試した形の中での話です。得た動きは $dot.double(x)=-2 c=-g$ で、オイラー-ラグランジュ方程式を満たすため、任意のずらし方でも1次の項が消えます。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[坂の途中から静かに放した場合に、落差をどこから測るか決めたか。],back:[#sec-link(4, [第4節])、#sec-link(6, [第6節])])[
最下点からの高さでなく、出発点から落ちた高さを使います。速さは $sqrt(g \/ (4 R)) sqrt(s_0^2-s^2)$ です。下ると $s$ が減るので積分の順を入れ替えます。
$ T=2 sqrt(R/g) integral_0^(s_0) (dif s)/sqrt(s_0^2-s^2). $
$s=s_0 sin u$ とおくと積分は $0$ から $pi \/ 2$ までの $dif u$ になり、$T=pi sqrt(R \/ g)$。距離も速さも縮まり、時間は1倍です。$s_0=0$ なら初めから最下点なので、この計算の対象外です。
]

#answer("TJ", [J],kind:[初見問題],aim:[接触し続けると仮定して出た力が、本当に出せる向きかを調べたか。],back:[#sec-link(6, [第6節])、#sec-link(8, [第8節])])[
$L=m dot(y)^2 \/ 2-m g y$ に $lambda (y+a t^2 \/ 2)$ を足すと $m dot.double(y)=-m g+lambda$。接触していれば $dot.double(y)=-a$ なので $lambda=m(g-a)$ です。

$a<g$ なら上向きに押します。$a=g$ なら力は0でも小球と床は同じように落ち、隙間は開きません。$a>g$ で負になるのは接触の仮定が破れたしるしです。実際の力は0で、隙間は $(a-g)t^2 \/ 2$ になります。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[2つの記録から速さとエネルギーを求めたあと、力を決めるのに足りない情報を示せたか。],back:[#sec-link(5, [第5節])、#sec-link(7, [第7節])])[
距離が最小・最大の点では $dot(r)=0$。角運動量の大きさは $m a v$ なので、遠い点の速さは $v \/ 2$ です。エネルギー保存から
$ U(2a)-U(a)=m/2 (v^2-(v/2)^2)=(3 m v^2)/8. $
力には $r=a$ での $U$ の傾きが必要です。2点での値の差は、その間の平均の傾きしか教えてくれません。例えば区間内で $U$ に $c(r-a)(r-2a)$（$c>0$）を加えれば、途中の値を下げて通り道を保ったまま、両端の値を変えずに傾きを変えられます。
]

#answer("TL", [L],kind:[初見問題],aim:[測定した振れ方から質量の比と、決まらない量を見分けたか。],back:[#sec-link(10, [第10節])])[
2本目から $3(w-z)=z$、よって $z=3w \/ 4$。1本目は $(M+m)w \/ 4=9m w \/ 4$ となるので $M=8m$ です。

2つの質量をともに $c$ 倍（$c>0$）にしても、1本目は両辺が $c$ 倍になり、2本目は変わりません。もう一方の角振動数も同じです。振動の測定だけでは質量そのものは決まりません。
]