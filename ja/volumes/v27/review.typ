#import "/template/physics.typ": *


#chapter(kind:"review", title:[応用問題], lead:[A〜L])

#part[問題A〜C]

#exercise("TA", [A],kind:[初見問題])[
真空中の半径 $R$ の球面で静電ポテンシャルを $V sin^2 theta sin(2 phi)$ に保ちます。$theta$ は天頂角、$phi$ は方位角です。外部には電荷がなく、無限遠でポテンシャルは0です。大きさ1の球面調和関数を $Y_(2,plus.minus 2)=C sin^2 theta dot ee^(plus.minus 2 ii phi)$、$C=sqrt(15 \/ (32 pi))$ とします。
球面の値をこの2つの関数で表してください。球面で値が最大になる方向に沿って、値が最大値の8分の1になる半径を求めてください。$V>0$ とし、次数 $l$ の半径の関数は $r^l$ と $r^(-l-1)$ の組み合わせです。
]

#exercise("TB", [B],kind:[初見問題])[
半径 $a$ の円い膜のふちを止めます。$u_n=J_0 (k_n r)$ は中心で値も導関数も有限で、$k_n a$ は $J_0 (x)$ の $n$ 番目の正の零点です。$x=k_n r$ とし、$u''_n+u'_n \/ r+k_n^2 u_n=0$ とします。
式を $(p u'_n)'+k_n^2 w u_n=0$ の形に直し、$p(a)=a$ とします。端の項から直交性を示し、$f=3u_1-2u_2$ に対して $chevron.l u_2,f chevron.r_w \/ chevron.l u_2,u_2 chevron.r_w$ を求めてください。内積は $integral_0^a u v w dif r$ です。
]

#exercise("TC", [C],kind:[初見問題])[
最高次の係数が $2^n$ のエルミート多項式 $H_n$ で、$psi_n=H_n ee^(-x^2 \/ 2)$ とします。実数全体で $H_n$ は重み $ee^(-x^2)$ で直交し、大きさの2乗は $2^n n! sqrt(pi)$ です。$x H_n=H_(n+1) \/ 2+n H_(n-1)$ です。
$integral_(-infinity)^infinity x^2 psi_1 psi_3 dif x$ と、$x^2$ を $x$ に変えた積分を求めてください。
]

#pagebreak()
#part[問題D〜F]



#exercise("TD", [D],kind:[初見問題])[
長さ $L$、張力 $T$ の弦の両端を止めます。$-T G''=delta(x-x')$、$G(0,x')=G(L,x')=0$ です。つなぎの条件から $G(L \/ 3,L \/ 3)$ を求めてください。
重み1で固有関数が $sin(n pi x \/ L)$、固有値が $T(n pi \/ L)^2$ であることを使い、同じ値を固有関数の和で表してください。そこから、3の倍数を除く正の整数 $n$ について $1 \/ n^2$ の和を求めてください。
]

#exercise("TE", [E],kind:[初見問題])[
真空中で、接地した導体の平面 $z=0$ の上方、$(0,0,a)$ に点電荷 $q>0$ を置きます。高さは $a>0$ です。上方にはほかに電荷がなく、遠くで静電ポテンシャル $phi$ は0です。$nabla^2 (1 \/ r)=-4 pi delta^3 (bold(r))$、$-nabla^2 phi=rho \/ epsilon_0$ とします。
像を使って $z>0$ での $phi$ を求め、原点のすぐ上での電場の向きと大きさを答えてください。
]

#exercise("TF", [F],kind:[初見問題])[
境界のない3次元空間で、$nabla^2 psi-(1 \/ c^2) partial^2 psi \/ partial t^2=-f$ を遅延グリーン関数で解きます。波の速さは $c>0$ です。観測点から距離 $s$ にある点の源の強さが $g(t)$ なら応答は $g(t-s \/ c) \/ (4 pi s)$ です。観測点から距離 $a$ と $2a$ の2つの源が、$0<t<3a \/ c$ の間だけそれぞれ $q$ と $-2q$ の強さで波を出します。$a,q>0$ です。
2つの波が届いているのに応答が0になる時間はありますか。その前後で片方だけが届く間の値も求めてください。
]

#pagebreak()
#part[問題G〜I]


#exercise("TG", [G],kind:[初見問題])[
真空中の直交座標で $(0,a,0)$ に $q$、$(0,-a,0)$ に $-q$ を置きます。$a,q>0$ です。$theta$ は天頂角、$phi$ は $+x$ 軸から $+y$ 軸へ測る方位角です。大きさ1の $Y_(1 0)=sqrt(3 \/ (4 pi)) cos theta$、$Y_(1,plus.minus 1)=minus.plus C sin theta dot ee^(plus.minus ii phi)$、$C=sqrt(3 \/ (8 pi))$ を使います。
$q_(1 m)=sum_j q_j r_j overline(Y_(1 m) (theta_j,phi_j))$ を求め、$r>a$ で静電ポテンシャルの項 $sum_m q_(1 m) Y_(1 m) \/ (3 epsilon_0 r^2)$ を実数で書いてください。
]

#exercise("TH", [H],kind:[初見問題])[
実数全体で $y''-2x y'+lambda y=0$ を $(p y')'+lambda w y=0$ に直します。$p(0)=1$ とします。$p,w$ を求め、最高次の係数が $2^n$ のエルミート多項式 $H_0=1$ と $H_2=4x^2-2$ の固有値を求めてください。
この2つが内積 $integral_(-infinity)^infinity H_0 H_2 w dif x$ で直交することを端の項から示し、重みつきの $x^2$ の平均を求めてください。
]

#exercise("TI", [I],kind:[初見問題])[
半径 $a$ の円い膜のふちを止めます。軸対称の初めの2つのモードを $u_n=J_0 (alpha_n r \/ a)$ とし、$alpha_1=2.405$、$alpha_2=5.520$ は $J_0 (x)$ の初めの2つの正の零点です。$J_0 (0)=1$ です。重み $r$ で2つは直交し、$integral_0^a r u_n^2 dif r=a^2 J_1 (alpha_n)^2 \/ 2$ です。
初めの形 $f=A u_1+B u_2$ は中心で0です。$integral_0^a r f u_1 dif r=a^2 h$、$h>0$、$J_1 (alpha_1)=0.5191$ から $A,B$ を求めてください。初速が全体で0なら、中心はそのまま止まっていますか。
]

#pagebreak()
#part[問題J〜L]

#exercise("TJ", [J],kind:[初見問題])[
長さ $L$、張力 $T$ の弦の両端を止め、位置の異なる2点に力を加えます。上向きを正とし、$-T u''=f$、$-T G''=delta(x-x')$ とします。弦は $x=0,L \/ 4,3L \/ 4,L$ で順に高さ $0,h,-h,0$ をとり、各区間では直線です。$h>0$ です。
2つの力の位置と符号つきの大きさを求めてください。力の和が0なら、弦の端での傾きはどちらも0ですか。
]

#exercise("TK", [K],kind:[初見問題])[
$z>0$ で $nabla^2 psi-(1 \/ c^2) partial^2 psi \/ partial t^2=-f$ とし、平面 $z=0$ で $psi=0$ とします。波の速さは $c>0$ です。時刻0に $(0,0,a)$ から波を出し始め、その後は源の強さを $q>0$ に保ちます。$a>0$ で、それまでは波がありません。境界がなければ距離 $s$ での応答は階段関数を使って $q theta(t-s \/ c) \/ (4 pi s)$ です。
像を使って $(0,0,3a)$ での応答を求め、十分に時間がたったときの値を、同じ平面で0になる $-nabla^2 G=delta^3 (bold(r)-bold(r)')$ の解と比べてください。遠くで解は0とします。
]

#exercise("TL", [L],kind:[初見問題])[
長さ $L$ の棒の両端を断熱します。温度 $u$ は $partial u \/ partial t=D partial^2 u \/ partial x^2$、$D>0$ に従います。重み1で固有関数は $cos(n pi x \/ L)$、$n=0,1,2,dots$ です。初めの温度は $U+A cos(pi x \/ L)+B cos(2 pi x \/ L)$ で、$A,B>0$ です。
温度を固有関数の和で求め、両端の温度差が初めの半分になったとき、中央の温度と棒全体の平均温度との差は初めの何倍か答えてください。
]

