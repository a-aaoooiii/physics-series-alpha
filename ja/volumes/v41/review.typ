#import "/template/physics.typ": *


#chapter(kind:"review", title:[応用問題], lead:[A〜L])

#part[問題A〜C]

#exercise("TA", [A],kind:[初見問題])[
質量$M$の粒子を、1辺$L$の立方体の無限井戸か、角振動数$omega$の3~次元等方調和振動子に入れます。井戸の内部はポテンシャルが0で、$epsilon=pi^2 ℏ^2 slash (2 M L^2)$、$ℏ omega=3 epsilon$です。それぞれ、基底からのエネルギー差が$6 epsilon$以下の独立な空間状態は、基底を含めていくつありますか。初めて数に差がつく準位も答えてください。
]

#exercise("TB", [B],kind:[初見問題])[
規格化した状態$|2,1 chevron.r$で$L_x$と$L_y$の標準偏差の積を求めてください。$hat(L)_plus.minus=hat(L)_x plus.minus ii hat(L)_y$を使い、交換関係から得る不確定性関係の下限の何倍か答えてください。
]

#exercise("TC", [C],kind:[初見問題])[
球面上で正規直交する球面調和関数を使い、角度の状態を$psi=(Y_(2 2)+Y_(2,-2)) slash sqrt(2)$とします。状態を$z$軸のまわりに正の角$alpha$だけ回します。元の状態と初めて直交する角を求めてください。そのとき$L_z$の測定で出る値と確率は変わりますか。
]

#pagebreak()
#part[問題D〜F]



#exercise("TD", [D],kind:[初見問題])[
水素原子で$l=2$に固定します。$rho=r slash a_0$、$a_0$はボーア半径、$E_"R"=13.6$~eVです。ポテンシャルは$-2 E_"R" slash rho$で、$ℏ^2 slash (2 m_e a_0^2)=E_"R"$です。動径方程式の有効ポテンシャルが最低になる距離を求めてください。この$l$で許される最低エネルギーは、その底より何eV高いですか。原子核の運動は無視します。
]

#exercise("TE", [E],kind:[初見問題])[
水素原子の2p状態で、規格化した動径関数は$R=(r slash a_0) ee^(-r slash (2 a_0)) slash (sqrt(24) a_0^(3 slash 2))$です。原子核からの距離が$b$未満となる確率を、$b slash a_0$が十分小さいときの最低次まで求めてください。半径を半分にすると、確率はもとの何倍になりますか。
]

#exercise("TF", [F],kind:[初見問題])[
面積$S$の平面に垂直な一様磁場$B>0$の下で、質量$M$、電荷$q>0$の粒子の軌道運動を調べます。$hat(bold(Pi))=hat(bold(p))-q bold(A)$とします。$B$を3~倍にし、$S$を半分にした別の試料で、$[hat(Pi)_x,hat(Pi)_y]$、ランダウ準位の間隔、各準位の状態数はそれぞれ何倍ですか。どちらも端の影響を無視できるとします。
]

#pagebreak()
#part[問題G〜I]


#exercise("TG", [G],kind:[初見問題])[
$0<x,y,z<L$でポテンシャルが0、外で無限大の箱に粒子がいます。規格化した積の固有関数を$psi_(i j k)=(2 slash L)^(3 slash 2) sin (i pi x slash L) sin (j pi y slash L) sin (k pi z slash L)$とします。$(psi_(2 1 1)-psi_(1 2 1)) slash sqrt(2)$の確率密度が、時刻によらず平面$x=y$で0になる理由を示してください。負号を正号に替えたとき、点$(L slash 4,L slash 4,L slash 2)$の確率密度はいくらですか。
]

#exercise("TH", [H],kind:[初見問題])[
$hat(W)=hat(x)+ii hat(y)$とします。$hat(L)_z=hat(x)hat(p)_y-hat(y)hat(p)_x$と正準交換関係から$[hat(L)_z,hat(W)^3]$を求めてください。さらに、滑らかな動径関数$f(r)$を使った規格化ずみの状態$(x+ii y)^3 f(r)$を、$z$軸のまわりに$pi slash 6$だけ正に回すと何倍になりますか。
]

#exercise("TI", [I],kind:[初見問題])[
$Y_(1 m)$は正規直交し、昇降演算子の係数が正になる位相を選びます。$psi=(Y_(1 1)+c Y_(1,-1)) slash sqrt(2)$で$abs(c)=1$です。$hat(L)_x psi=0$となる$c$を求めてください。$Y_(1,plus.minus 1) prop minus.plus sin theta thin ee^(plus.minus ii phi)$で比例定数は共通です。このとき粒子を見つける確率密度はどの軸の向きで最大ですか。
]

#pagebreak()
#part[問題J〜L]

#exercise("TJ", [J],kind:[初見問題])[
水素原子の束縛状態で、$rho=r slash a_0$、$u=r R=C rho^4 ee^(-rho slash 4)$です。$C$は規格化定数です。次の式で$u''$は$rho$による2階微分です。
$ -u''+(frac(l(l+1),rho^2)-frac(2,rho))u=frac(E,E_"R") u $
代入して$l$と$E slash E_"R"$を決め、主量子数と動径の確率密度が最大になる距離を求めてください。$a_0$はボーア半径、$E_"R"$は基底状態の束縛エネルギーです。
]

#exercise("TK", [K],kind:[初見問題])[
3~次元の等方調和振動子で、エネルギーが$13 ℏ omega slash 2$の空間状態を考えます。この準位の縮退の数と、そのうち$L_z=-2 ℏ$の独立な状態の数を求めてください。後者について、動径の節の数$n_r$と$l$の組をすべて書いてください。
]

#exercise("TL", [L],kind:[初見問題])[
$z$方向の一様磁場$B>0$で、電荷$q != 0$の粒子の状態が$bold(A)=(0,B x,0)$で$psi=ee^(ii k y)g(x)$と書けます。定数$b$を使い$bold(A)'=(0,B(x-b),0)$に変えます。$bold(A)'=bold(A)+nabla chi$となる時刻によらない$chi$を1つ選び、新しい波数と振動の中心を求めてください。静電ポテンシャルは0です。
]

