#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[座標の目盛りが場所で変わるときも、勾配の長さは同じですか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs2.2")[確認問題2.2]])[
$x=ee^u$なので、$f=v ee^u$を偏微分すると共変成分は$(v ee^u,ee^u)=(2,2)$です。

$dif x=ee^u dif u$より計量の対角成分はこの点で4と1、ほかは0です。逆行列で添字を上げると$(1 slash 2,2)$です。上と下の成分を組み合わせた長さの2~乗は$2 times (1 slash 2)+2 times 2=5$です。

直交座標では勾配が$(y,x)=(1,2)$なので、長さはどちらも$sqrt(5)$です。
]

#answer("TB", [B],kind:[初見問題],aim:[球面を同じ高さで切り分けると、面積も等しくなりますか。],back:[#sec-link(3, [#box[第3節]])、#study-ref("qs3.2")[確認問題3.2]])[
北極からの角を$theta$とすると$z=3 cos theta$です。面積要素は$9 sin theta dif theta dif phi$で、上から下へ測った高さの幅は$-upright(d) z=3 sin theta dif theta$です。経度を1周分積分すると高さの幅1あたりの面積は$6 pi$です。両方とも面積は$6 pi$です。

経線に沿った距離は赤道側で$3 arcsin(1 slash 3)$、北極側で$3 arccos(2 slash 3)$です。前者は約1.02、後者は約2.52です。北極に近いほど緯線が短く、同じ面積を囲むには経線に沿って長く進みます。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[成分が一定の流れにも、湧き出しはありますか。],back:[#sec-link(4, [#box[第4節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs5.2")[確認問題5.2]])[
成分の偏微分は0です。$Gamma^u_(u u)=0$、$Gamma^v_(v u)=ee^(-2u) partial_u (ee^(2u)) slash 2=1$なので、#h(1.2pt)$nabla_u V^u=0$、#h(1.2pt)$nabla_v V^v=1$です。発散は1です。

面積要素は$ee^u dif u dif v$なので積分は
$ 2 integral_0^(ln 3) ee^u dif u=2(3-1)=4 $
です。$v$が一定の辺に沿って流れるので、そこを横切る量は0です。入口と出口では流れが辺に垂直で速さは1です。辺の長さの差がそのまま正味の流量$6-2=4$になります。
]

#answer("TD", [D],kind:[初見問題],aim:[同じ道をたどっても、測地線の方程式を満たさない場合がありますか。],back:[#sec-link(6, [#box[第6節]])、#study-ref("qs6.1")[確認問題6.1]])[
$x$が一定なら$Gamma^x_(y y)=0$なので$x$の式は満たされます。$Gamma^y_(y y)=-1 slash y$より、残る式は
$ dot.double(y)-dot(y)^2 slash y=0 $
です。$y=t$では左辺は$-1 slash t$です。$y=ee^t$なら$ee^t-ee^(2t) slash ee^t=0$です。

速さは$abs(dot(y)) slash y$なので、順に$1 slash t$と1です。道の形は同じでも、前者では進むにつれて速さが落ちます。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[小さな輪を1周したときの回転から、曲率の符号を読めますか。],back:[#sec-link(7, [#box[第7節]])、#study-ref("qs7.2")[確認問題7.2]])[
反時計回りを正とすると、回転角は$-0.006$です。面積で割ると$K approx -0.006 slash 0.002=-3$です。計量の行列式は$2 times 3-1^2=5$なので
$ R_(1 2 1 2)=K g approx -15 $
です。道を逆にたどると平行移動も逆になり、回転角は$+0.006$#sym.wj;ラジアンです。面の曲率と、同じ座標で書いた曲率テンソルの成分は変わりません。
]

#answer("TF", [F],kind:[初見問題],aim:[長さを一様に変えたとき、縮約に使う逆行列はどう変わりますか。],back:[#sec-link(8, [#box[第8節]])、#study-ref("qs8.1")[確認問題8.1]])[
逆行列はもとの$1 slash 9$~倍です。クリストッフェル記号では、計量の偏微分にかかる9と逆行列の$1 slash 9$が打ち消し合います。

したがって記号とその偏微分で作る$R^i""_(j k l)$は変わりません。$R_(j l)=R^i""_(j i l)$にも計量を新たにかけないので、これも同じです。

最後の縮約では逆行列を使います。$tilde(R)=g^(j l) R_(j l) slash 9=18 slash 9=2$です。長さが3~倍になると曲率がその2~乗に反比例することとも合います。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[入力と出力が同じ種類のベクトルなら、行列はどう変わりますか。],back:[#sec-link(1, [#box[第1節]])、#study-ref("qs1.2")[確認問題1.2]])[
新しい成分を$(p,q)$とすれば$p=a+2b,q=b$なので、$a=p-2q$です。操作後の$(a,0)$を新しい座標で書いても$(a,0)$です。したがって
$ T'=mat(1,-2;0,0), quad T'^2=mat(1,-2;0,0)=T' $
です。操作後は2つめの成分が0なので、もう1回引く量は0です。対角和はもとの行列でも新しい行列でも$1+0=1$です。
]

#answer("TH", [H],kind:[初見問題],aim:[斜めに交わる座標線の長さだけで面積を求められますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(3, [#box[第3節]])、#study-ref("qs3.3")[確認問題3.3]])[
接ベクトルは$(-2 sin u,2 cos u,1)$と$(0,0,1)$です。第一基本形式の係数は$E=5,F=1,G=1$です。角の余弦は$F slash sqrt(E G)=1 slash sqrt(5)$です。

面積は
$ integral_0^pi integral_0^1 sqrt(5-1) dif v dif u=2 pi $
です。2辺の長さの積は$pi sqrt(5)$で、実際の面積を上回ります。円柱を開くと平行四辺形になり、高さを求めるには斜めの辺の長さに角の正弦$2 slash sqrt(5)$をかけます。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[下の添字に対する補正の符号を、直交座標で確かめられますか。],back:[#sec-link(4, [#box[第4節]])、#study-ref("qs4.3")[確認問題4.3]])[
$W_r=sin phi,W_phi=r cos phi$なので、#h(1.2pt)$partial_phi W_phi=-r sin phi$です。$Gamma^r_(phi phi)=-r$、$Gamma^phi_(phi phi)=0$を使います。下の添字には負号がつくので
$ nabla_phi W_phi=-r sin phi-(-r) sin phi=0 $
です。

直交座標で書くと$f=y$です。勾配の成分は$(0,1)$で一定、クリストッフェル記号も0です。共変微分はテンソルなので、極座標でも全成分が0です。
]

#answer("TJ", [J],kind:[初見問題],aim:[発散が0の領域を通って、流れが外に出るのはなぜですか。],back:[#sec-link(5, [#box[第5節]])、#study-ref("qs5.3")[確認問題5.3]])[
極座標で$partial_r (r partial_r f) slash r=0$なので、$r partial_r f=C$は一定です。積分して$f=C ln r+D$です。内周の値から$D=0$、外周の値から$C=1 slash (ln 4)$となり、
$ f=frac(ln r,ln 4) $
です。

勾配は半径が増える向きに大きさ$C slash r$です。外周では円周をかけて$2 pi slash (ln 4)$です。内周では円環の外は原点側なので$-2 pi slash (ln 4)$です。和は0で、発散の積分と一致します。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[測地線の上でクリストッフェル記号が消えたら、曲率も消えますか。],back:[#sec-link(6, [#box[第6節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.3")[確認問題7.3]])[
下の添字の入れかえを除き、0にならない可能性があるのは
$ Gamma^u_(v v)=-u, quad Gamma^v_(u v)=frac(u,1+u^2) $
だけです。線上では両方とも0で、座標の2~階微分も0なので測地線です。

曲率の式では、線上で記号の積は消えても、線を横切る向きの微分は残ります。$Gamma^u_(u v)$はどこでも0なので
$ R^u""_(v u v)=partial_u Gamma^u_(v v)=-1 $
です。線上では$g_(u u)=g=1$なので$K=-1$です。
]

#answer("TL", [L],kind:[初見問題],aim:[リッチテンソルの発散から、スカラー曲率の変化を読めますか。],back:[#sec-link(8, [#box[第8節]])、#study-ref("qs8.3")[確認問題8.3]])[
縮約したビアンキの恒等式と$nabla g=0$から
$ nabla_i R^(i j)=frac(1,2) g^(i j) partial_i R $
です。この点では添字を上げても成分は変わらないので、#h(1.2pt)$partial_j R$の成分は$(2,-4,0)$です。

求める発散は$(1+2b)(1,-2,0)$です。最初の成分が0になるには$b=-1 slash 2$が必要で、この値なら残りの成分も0です。勾配が0ならどの$b$でもよいところですが、ここでは1つに決まります。
]