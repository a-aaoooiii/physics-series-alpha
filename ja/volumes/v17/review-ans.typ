#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[電場では符号つきの成分を、ポテンシャルでは電荷ごとの値を足せたか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])、#sec-link(7, [第7節])、#sec-link(8, [第8節])])[
原点での電場の $x$ 成分は
$ E_x=1/(4pi epsilon_0) (Q/a^2-q/(4a^2)). $
これが0なので $q=4Q$。ポテンシャルは距離の逆数で足すので、$(Q\/a+4Q\/(2a))\/(4pi epsilon_0)=3Q\/(4pi epsilon_0 a)$ です。点電荷は正同士で反発します。原点で力が消えても、2つの点電荷は静止を保ちません。
]

#answer("TB", [B],kind:[初見問題],aim:[対称性で消える成分と、距離の違いで残る成分を見分けられたか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])、#sec-link(8, [第8節])])[
中心では各円輪の向かい合う部分の電場が消し合います。ポテンシャルは $(Q\/a-Q\/(2a))\/(4pi epsilon_0)=Q\/(8pi epsilon_0 a)$。軸上では横向きの成分だけが打ち消し合い、
$ E_z=(Q z)/(4pi epsilon_0)(1/(z^2+a^2)^(3\/2)-1/(z^2+4a^2)^(3\/2)). $
最初の分母のほうが小さいので、$z>0$ では上向きです。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[内側の電荷と境目の面電荷を、別々に数えられたか。],back:[#sec-link(4, [第4節])、#sec-link(5, [第5節])、#sec-link(6, [第6節])])[
内部の発散は $3k$ なので $rho=3epsilon_0 k$。外向き成分が $k a$ から0に変わるので $sigma=epsilon_0 (0-k a)=-epsilon_0 k a$ です。合計は
$ 3epsilon_0 k dot (4pi a^3)/3-epsilon_0 k a dot 4pi a^2=0. $
外にとった球面で流束が0になることとも合います。
]

#answer("TD", [D],kind:[初見問題],aim:[電荷密度だけでは静電場の候補を選べないことを説明できたか。],back:[#sec-link(6, [第6節])、#sec-link(7, [第7節])、#sec-link(9, [第9節])])[
どちらも発散は0です。回転の $z$ 成分は前者が $k-k=0$、後者が $k-(-k)=2k$ なので後者は静電場になれません。内部でも $phi=-k x y$ とおけば
$ nabla^2 phi=0, quad -nabla phi=k(y,x,0). $
球面の値と電荷密度が決まっているので、解の一意性からこのポテンシャル、したがって電場も1つです。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[全電荷があるときの原点の選び方を、遠くでの電場と区別できたか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])、#sec-link(10, [第10節])])[
新しい原点を $x=h$ とすると、双極子モーメントの $x$ 成分は $2q(-h)-q(d-h)=-q(h+d)$。よって $h=-d$ です。全電荷は $q$ のままです。遠くの点では
$ E_x=q/(4pi epsilon_0) (2/(R-d)^2-1/(R-2d)^2) approx q/(4pi epsilon_0 R^2). $
双極子モーメントが0でも、距離の2乗に反比例する項が残ります。
]

#answer("TF", [F],kind:[初見問題],aim:[無限遠を基準にできない場合でも、2点間の仕事を求められたか。],back:[#sec-link(3, [第3節])、#sec-link(7, [第7節])、#sec-link(8, [第8節])])[
電場は距離 $s$ で $lambda\/(2pi epsilon_0 s)$、向きは外向きです。負の電荷を引き離すには正の仕事が要ります。出発点の距離を $b$ とすると
$ W=integral_b^(2b) (q lambda)/(2pi epsilon_0 s) dif s=(q lambda)/(2pi epsilon_0) ln 2. $
同じ仕事で毎回距離が2倍になります。合計は回数に比例して増え、有限の値には近づきません。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[面をはさんだ電場の向きと、負の電荷に対する仕事の符号を照合できたか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])、#sec-link(3, [第3節])、#sec-link(7, [第7節])])[
上向きを正にし、$E_0=sigma\/(2epsilon_0)$ とおきます。最初の面は下で $-E_0$、上で $E_0$。次の面は下で $2E_0$、上で $-2E_0$ です。領域ごとに、2つの面がつくる電場の $z$ 成分を足します。
$ E_z=cases(E_0=sigma/(2epsilon_0) & (z<0), 3E_0=(3sigma)/(2epsilon_0) & (0<z<d), -E_0=-sigma/(2epsilon_0) & (z>d)). $
各区間の長さは $d$ なので
$ W=-q d(E_0+3E_0-E_0)=-3q d E_0=-(3q d sigma)/(2epsilon_0). $
向きが逆の両端の区間の仕事は消し合います。
]

#answer("TH", [H],kind:[初見問題],aim:[電場の測定では区別できない2つの球殻を、別の測定で見分けられたか。],back:[#sec-link(4, [第4節])、#sec-link(5, [第5節])、#sec-link(8, [第8節])])[
どちらも中心の電場は0、外の点の電場は外向きで大きさは $Q\/(4pi epsilon_0 (3a)^2)$ です。電場の2つの値からはわかりません。一方、半径を $R$ とすると
$ phi(0)-phi(3a)=Q/(4pi epsilon_0) (1/R-1/(3a)). $
括弧の中は $R=a$ なら $2\/(3a)$、$R=2a$ なら $1\/(6a)$ で、差の測定なら区別できます。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[面の電荷を、左右のポテンシャルの傾きから見つけられたか。],back:[#sec-link(5, [第5節])、#sec-link(6, [第6節])、#sec-link(9, [第9節])])[
$z != 0$ では $phi''=phi\/a^2$ なので $rho=-epsilon_0 phi\/a^2$。ところが $E_z=-phi'$ は面のすぐ下で $-A\/a$、すぐ上で $A\/a$ に近づきます。したがって $sigma=2epsilon_0 A\/a$ の面電荷も必要です。
体積に広がる電荷を、単位面積あたりで足すと
$ 2integral_0^infinity rho dif z=- (2epsilon_0 A)/a^2 integral_0^infinity exp(-z/a) dif z=-(2epsilon_0 A)/a. $
単位は面電荷密度と同じ C/m² です。面の分 $sigma$ を足すと0です。上下の遠くで電場が0に近づくことと合います。
]

#answer("TJ", [J],kind:[初見問題],aim:[トルクが0になる2つの向きで、わずかに回したときの違いを説明できたか。],back:[#sec-link(7, [第7節])、#sec-link(10, [第10節])])[
角を $theta$ とすると、$p E sin theta=0$ なので $theta=0,pi$ の2通りです。$U=-p E cos theta$ は同じ向きで最小、逆向きで最大です。少しずらすと前者ではエネルギーが増え、後者では減ります。戻ろうとするのは前者だけです。
逆向きから同じ向きへの仕事は $U(pi)-U(0)=2p E$。ちょうど逆向きで静止していると自分では回り始めません。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[円板を細い円輪に分け、同じ量の電荷がつくる電場を距離で比べられたか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])、#sec-link(8, [第8節])])[
円輪の中心では $Q\/(4pi epsilon_0 a)$ です。円板では $sigma=Q\/(pi a^2)$ なので $sigma a\/(2epsilon_0)$、つまり円輪の2倍です。半径 $s$ の細い円輪が軸上に作る電場の $z$ 成分は
$ dif E_z=(z dif Q)/(4pi epsilon_0 (z^2+s^2)^(3\/2)). $
同じ電荷を $s=a$ から $s<a$ に移すと、電場の $z$ 成分が増えます。どの高さでも円板のほうが強く、逆転はありません。
]

#answer("TL", [L],kind:[初見問題],aim:[境界の値が同じでも、内部の電荷密度を変えれば何が変わるかを見抜けたか。],back:[#sec-link(4, [第4節])、#sec-link(6, [第6節])、#sec-link(9, [第9節])])[
$phi_1$ の電場と電荷密度は0です。一方、$r^2=x^2+y^2+z^2$ なので $nabla^2 phi_2=-6B$。したがって $rho_2=6epsilon_0 B$ です。電荷密度が違い、一意性の前提がそろいません。
2番目の場では $E_r=2B r$ なので、半径を内側から $a$ に近づけたときの流束は $4pi a^2 dot 2B a=8pi B a^3$。これに $epsilon_0$ をかけると $rho_2 dot 4pi a^3\/3$ と一致します。
]