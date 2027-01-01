#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[速度を運動量に取りかえるとき、時刻を含む項を保ち、加速度まで戻れたか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])])[
$p=m dot(q)+F t$ なので、$dot(q)=(p-F t) \/ m$。これを使うと
$ H &= (p-F t)dot(q)-m dot(q)^2/2=(p-F t)^2/(2m), \
dot(p) &= 0, quad dot(q)=(p-F t)/m. $
一定なのは $p$ です。$m dot(q)$ は1秒あたり $F$ の割合で減り、加速度は $-F \/ m$ です。初期条件から $p=0$。速度 $-F t \/ m$ を積分して $q=-F t^2 \/ (2m)$ となります。
]

#answer("TB", [B],kind:[初見問題],aim:[同じ状態を別々の時刻に通ることと、同じ時刻から一斉に追う写像を区別できたか。],back:[#sec-link(3, [第3節])、#sec-link(6, [第6節])])[
$dot(q)=p \/ m$、$dot(p)=F t \/ T$ です。横に $q$、縦に $p$ をとると、物体1は右へ、物体2は右上へ進みます。時刻が違うので、同じ状態でも進む向きは違います。

一方、同じ時刻から時間 $s$ だけ進めると、2点の運動量の差は一定で
$ Delta p'=Delta p, quad Delta q'=Delta q+(s/m) Delta p. $
この写像のヤコビアンは $1 times 1-(s \/ m) times 0=1$。面積は保たれます。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[回転の中心を変えると、保存される角運動量の式も変わることを示せたか。],back:[#sec-link(4, [第4節])、#sec-link(9, [第9節])])[
$dot(p)_x=-k(x-a)$、$dot(p)_y=-k y$ です。$dot(x)p_y-dot(y)p_x=0$ なので
$ dot(L)=-k x y+k y(x-a)=-k a y. $
$dot(L)+c dot(p)_y=-k(a+c)y$ より $c=-a$。$G=(x-a)p_y-y p_x$ とおくと
$ delta x=epsilon {x,G}=-epsilon y, quad delta y=epsilon {y,G}=epsilon (x-a). $
これは点 $(a,0)$ を中心とする回転です。
]

#answer("TD", [D],kind:[初見問題],aim:[体積だけで、2つの座標と運動量の組の対応を保証できるか考えたか。],back:[#sec-link(5, [第5節])、#sec-link(6, [第6節])])[
もとの変換のヤコビアンは $2 times 1 times (1 \/ 2) times 1=1$。ところが ${Q_1,P_1}=2$、${Q_2,P_2}=1 \/ 2$ で、どちらも1ではありません。体積は同じでも正準変換ではありません。

$P_1=b p_1$、$P_2=c p_2$ とすると、必要な条件は $2b=1$、$c \/ 2=1$。したがって $P_1=p_1 \/ 2$、$P_2=2p_2$ です。異なる組の間の括弧と、座標どうし、運動量どうしの括弧はすべて0です。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[方程式を満たす主関数が、どの初期条件を含むかを調べたか。],back:[#sec-link(7, [第7節])])[
$partial S \/ partial t=-m q^2 \/ (2t^2)$、$partial S \/ partial q=m q \/ t$ より
$ (partial S)/(partial t) + 1/(2m) ((partial S)/(partial q))^2 = 0. $
たしかに解です。一方 $p$ は一定なので、$p=m q \/ t$ から $q=(p \/ m)t$。速度は自由に選べても、$t$ を0に近づけると必ず $q$ は0に近づきます。原点以外から出発する運動は含まれていません。
]

#answer("TF", [F],kind:[初見問題],aim:[積分を最後まで計算せずに、作用変数と周期が何倍になるかを求められたか。],back:[#sec-link(8, [第8節])])[
振幅は $A=(E \/ k)^(1 \/ 4)$。$q=A u$ とすると、軌道の上下と左右の対称性から
$ J=4 A sqrt(2m E) integral_0^1 sqrt(1-u^4) dif u=C E^(3 \/ 4) k^(-1 \/ 4). $
$C$ は $E,k$ によらない定数です。$J$ がほぼ一定なので、$J^4$ に比例する $E^3 \/ k$ もほぼ一定です。$k$ が8倍なら $E$ は約2倍です。$k$ を固定して微分すると $T=upright(d) J \/ upright(d) E=3J \/ (4E)$ なので、周期は約半分です。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[場所によって変わる係数を、座標と運動量を組にして取り除けたか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])、#sec-link(5, [第5節])])[
$p=m dot(q) \/ f(q)^2$ より、$dot(q)=f(q)^2 p \/ m$ です。$H=p dot(q)-L=f(q)^2 p^2 \/ (2m)$ です。
$ {Q,P}=Q'(q) f(q)=1, quad Q(q)=integral_0^q 1/(f(s)) dif s. $
$f>0$ なので $Q$ は単調に増え、対応する範囲で逆に戻せます。$K=P^2 \/ (2m)$ より $P$ は一定で $dot(Q)=P \/ m$。一方 $dot(q)=f(q)P \/ m$ で、静止していない限り場所とともに速さが変わります。
]

#answer("TH", [H],kind:[初見問題],aim:[位置だけの広がりと相空間での面積の違いを、動く点の集まりで説明できたか。],back:[#sec-link(3, [第3節])、#sec-link(6, [第6節])])[
$u=q(0)+p T \/ m$ と書けば $|u|<=a$ で、$u$ と $p$ は独立に選べます。$q(t)=u+p(t-T) \/ m$ なので、両端の値の差は
$ 2a+(2b)/m |t-T|. $
時刻 $T$ に最小の $2a$ となります。どの時刻も、同じ $p$ の点だけを横に切って見れば幅は $2a$。高さ $2b$ の平行四辺形が長方形に変わるだけで、面積は $4a b$ のままです。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[保存量の2乗も同じ変換を生み出すかを、向きと大きさから判定できたか。],back:[#sec-link(4, [第4節])、#sec-link(9, [第9節])])[
積の規則によって ${G,H}=(L \/ L_0){L,H}=0$ なので保存されます。一方 ${f,G}=(L \/ L_0){f,L}$ なので
$ delta x=-epsilon (L \/ L_0)y, quad delta y=epsilon (L \/ L_0)x. $
運動量も同様に回ります。回る角は $epsilon L \/ L_0$ なので、$L$ の符号が逆なら向きも逆、$L=0$ なら変わりません。どの状態にも同じ角を与える変換ではありません。
]

#answer("TJ", [J],kind:[初見問題],aim:[正準変換になることと、変換後の変数が一定になることを区別できたか。],back:[#sec-link(5, [第5節])、#sec-link(7, [第7節])])[
$p=partial F_2 \/ partial q=P$、$Q=partial F_2 \/ partial P=q+P t \/ m$ より ${Q,P}=1$。正準変換です。しかし
$ K=H+(partial F_2)/(partial t)=P^2/(2m)+P^2/(2m)=P^2/m. $
これは一般には0でないので、主関数に必要な方程式は満たしません。$dot(P)=0$、$dot(Q)=2P \/ m$ なので、どんな運動でも一定なのは $P$ だけです。$P=0$ の場合には $Q$ も一定です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[変化の時間を、出発時だけでなく途中の周期とも比べたか。],back:[#sec-link(3, [第3節])、#sec-link(8, [第8節])])[
最下点のポテンシャルエネルギーを $-m g ell$ とすると、境目のエネルギーは $m g ell$ です。$theta=pi-u$ とすると、$cos u approx 1-u^2 \/ 2$ から
$ m ell^2 dot(u)^2/2=m g ell (1-cos u) approx m g ell u^2/2. $
したがって $|dot(u)| approx sqrt(g \/ ell) u$。真上に達するまでの時間には $integral_0^(u_0) (dif u) / u$ が現れ、無限に延びます。境目に近い往復では周期がいくらでも長くなります。途中の周期に比べて十分ゆっくりかどうかは、出発時の周期だけでは保証できません。
]

#answer("TL", [L],kind:[初見問題],aim:[面積の保存とつり合いの安定性が、それぞれどの条件で決まるか調べたか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])、#sec-link(6, [第6節])])[
$dot(q)$ の $q$ による偏微分は $b$、$dot(p)$ の $p$ による偏微分は $-b$。和が0で面積は保たれます。実際
$ H=p^2/(2m)+b q p+k q^2/2 $
が両方の式を与えます。$dot(q)$ の式を微分して $p=m(dot(q)-b q)$ を使うと
$ dot.double(q)=-k q/m-b p/m+b dot(q)=(b^2-k/m)q. $
$0<b<sqrt(k \/ m)$ なら単振動で、$p$ のずれも小さく安定です。$b>sqrt(k \/ m)$ なら増える解があります。等号でも、初速度がわずかにあれば $q$ は時間に比例してずれていくので不安定です。
]