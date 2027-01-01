#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[実験室の密度と電荷の静止系での密度を区別しましたか。],back:[#sec-link(1, [第1節])ステップ1、#study-ref("qE1-0")[例題「電荷密度が消える速さ」]])[
$J_x=rho V$、$J^0=c rho$なので、速度は$+x$向きに$frac(5,13)c$です。電荷の静止系では空間成分が0です。内積を比べると
$ c rho_0=sqrt(13^2-5^2) space "A/m"^2=12 space "A/m"^2 $
です。したがって$rho_0=4.0 times 10^(-8)$~C/m³です。$gamma=13/12$をかけると実験室の密度に戻ります。
]

#answer("TB", [B],kind:[初見問題],aim:[時間微分と空間微分の両方を取りましたか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])ステップ2、#study-ref("qs3.1")[確認問題3.1]])[
$A^0$は$t$によらず、$A^2$も$y$によらないので$partial_mu A^mu=0$です。時間微分では添字を上げたときの負号に注意すると
$ F^(0 2)=-frac(a z,c)+frac(d,c), quad F^(2 3)=-a t $
です。$F^(2 3)=B_x$なので$bold(E)=(0,d-a z,0)$、$bold(B)=(-a t,0,0)$です。電場の回転の$x$成分は$a$で、$-partial_t B_x$と一致します。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[電流密度を求めるときに変位電流も含めましたか。],back:[#sec-link(4, [第4節])ステップ1・4、#study-ref("read-6")[解説例「充電しているコンデンサーの極板のあいだ」]])[
$F^(3 0)=-frac(a t,c)$と$F^(3 1)=b x$は$mu=3$の行にあります。第2添字について微分して足すと
$ mu_0 J^3=-frac(a,c^2)+b, quad J^0=J^1=J^2=0 $
です。双対では$tilde(F)^(0 2)=b x$、$tilde(F)^(1 2)=-frac(a t,c)$とその反対称成分だけが残ります。前者は$t,y$に、後者は$x,y$によらないので、各項の微分が0です。
]

#answer("TD", [D],kind:[初見問題],aim:[電荷の静止系に戻すと磁場はどうなりますか。],back:[#sec-link(5, [第5節])、#sec-link(6, [第6節])ステップ1、#study-ref("qE6-0")[例題「2つの検出器で速さを測る」]])[
真横では$B_z=frac(V E_y,c^2)$です。したがって$beta=4/5$、速さは$0.80c$です。$gamma=5/3$で変換すると
$ E'_y=frac(5,3)(5-0.80 times 4)E_0=3E_0, quad c B'_z=frac(5,3)(4-0.80 times 5)E_0=0 $
です。ほかの成分も0です。静止系ではクーロンの電場だけが残り、その大きさは$frac(E_y,gamma)$と一致します。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[ゲージを変えたときの一般化運動量の差を求めましたか。],back:[#sec-link(7, [第7節])ステップ3、#study-ref("qE7-0")[例題「電場があるのに一定の運動量」]])[
$phi'=-a x-partial_t chi=0$、$bold(A)'=(-a t,0,0)$です。変換後から変換前を引くと
$ Delta L=-q a(t dot(x)+x)=q frac(dif chi,dif t), quad Delta p_x=-q a t $
です。質量を$m$とすると、変換前は$m dot.double(x)=q a$です。変換後は$m dot(x)-q a t$が一定です。時間で微分すれば同じ加速度$frac(q a,m)$が得られます。
]

#answer("TF", [F],kind:[初見問題],aim:[電場を2乗すると負号はどうなりますか。],back:[#sec-link(8, [第8節])、#sec-link(9, [第9節])ステップ1・3、#study-ref("qs8.3")[確認問題8.3]])[
$E_y=-u_t$、$B_z=u_x$だけが残るので
$ cal(L)=frac(epsilon_0,2)u_t^2-frac(1,2mu_0)u_x^2 $
です。$u$自体は現れません。$u_t,u_x$で偏微分した結果をそれぞれ$t,x$で微分して足すと
$ epsilon_0 u_(t t)-frac(1,mu_0)u_(x x)=0 $
です。速さは$1/sqrt(epsilon_0 mu_0)=c$です。実際、任意の滑らかな関数$f(x-c t)$がこの式を満たします。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[電荷密度の時間変化と電流密度の発散を比べましたか。],back:[#sec-link(1, [第1節])、#sec-link(4, [第4節])ステップ1、#study-ref("qs1.2")[確認問題1.2]])[
$partial_x F^(0 1)=a t$、$partial_0 F^(1 0)=-frac(a x,c)$から
$ J^mu=frac(a,mu_0)(t,-x/c,0,0) $
です。$partial_t rho=frac(a,mu_0 c)$、$partial_x J_x=-frac(a,mu_0 c)$で和は0です。電流は$-x$向きで、右に行くほど大きくなります。小区間の右端から入る電荷が左端から出る電荷を上回ります。
]

#answer("TH", [H],kind:[初見問題],aim:[場が0でもゲージ条件を調べましたか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])ステップ1、#study-ref("qs2.1")[確認問題2.1]])[
各成分は自分の添字に対応する座標だけの関数です。異なる添字で微分すると0で、対角成分は反対称性から0なので、$F^(mu nu)=0$です。$chi=a t^2+b x^2$なら$partial^mu chi=A^mu$です。ただし
$ partial_mu A^mu=-frac(2a,c^2)+2b $
なので、条件は$b=a/c^2$です。場が消えるだけではこの条件は決まりません。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[磁場の変換で速度の項にどの符号をつけましたか。],back:[#sec-link(5, [第5節])ステップ1・3、#study-ref("qE5-0")[例題「どちらの場も消えない理由」]])[
$B'_y=gamma b(-3+5 beta)$なので、$+x$向きに$0.60c$で動けばよく、$gamma=5/4$です。残るのは
$ E'_z=gamma(E_z+V B_y)=frac(5,4)(5-0.60 times 3)c b=4c b $
です。$B^2-E^2/c^2$は変換の前後でともに$-16b^2$です。
]

#answer("TJ", [J],kind:[初見問題],aim:[光が出た位置と今の位置を分けましたか。],back:[#sec-link(6, [第6節])ステップ3・4、#study-ref("qs6.4")[確認問題6.4]])[
光が進んだ時間を$tau>0$とします。左へ進む光と電荷の間隔が$d$になるので
$ d=(c+0.60c)tau, quad t_"発"=-frac(5d,8c), quad x_"発"=-frac(3d,8) $
です。$R=frac(5d,8)$で、変位は速度と逆向きです。分母の長さは$(1+0.60)R=d$で、軸上では電荷の今の位置からの距離と一致します。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[一般化運動量にローレンツ因子を入れましたか。],back:[#sec-link(7, [第7節])ステップ5、#study-ref("read-11")[解説例「一様な磁場の中の陽子」]])[
$y$は循環座標で、磁場は仕事をしないので$gamma=5/3$も一定です。
$ p_y=gamma m v_y+q B x=frac(4m c,3) $
に$v_y=0$を入れると$x=frac(4m c,3q B)$です。初めの力は$+x$向きで、$v_y$が正の間は$x$方向の運動量が増えます。速さは一定で$v_z=0$なので、$v_x=+0.80c$です。
]

#answer("TL", [L],kind:[初見問題],aim:[外部電流の項をどの変数で偏微分しましたか。],back:[#sec-link(8, [第8節])、#sec-link(9, [第9節])ステップ1・3、#study-ref("qs9.1")[確認問題9.1]])[
$E_z=-u_t$、$B_y=-u_x$です。相互作用項を含めると
$ cal(L)=frac(epsilon_0,2)u_t^2-frac(1,2mu_0)u_x^2+j u $
です。$frac(partial cal(L),partial u)=j$なので、場の方程式は
$ epsilon_0 u_(t t)-frac(1,mu_0)u_(x x)=j $
です。静的なら$partial_x B_y=-u_(x x)=mu_0 j$で、$B_y (x)=B_y (0)+mu_0 j x$です。磁場の回転の$z$成分も$mu_0 j$になります。
]