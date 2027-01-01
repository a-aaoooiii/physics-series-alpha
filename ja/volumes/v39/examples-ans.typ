#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E1-0", [反射率から段の高さを求める],kind:[例題],aim:[上りの段で反射振幅の符号を決めましたか。],back:[#sec-link(1, [第1節])、#study-ref("read-1")[解説例「段を越える電子」]])[
全反射ではないので$E>V_0$です。左右の波数を$k,k'$とすると、上りの段では$k'<k$です。したがって
$ r=frac(k-k',k+k')=+sqrt(0.04)=0.20 $
です。境界で波をつなぐと$t=1+r=1.20$です。

波数比は$k' slash k=(1-r) slash (1+r)=2 slash 3$です。運動エネルギーの比はその2乗なので
$ V_0=E(1-4 slash 9)=5.0 "eV" $
です。透過率は$(2 slash 3) times 1.20^2=0.96$で、反射率との和は1です。
]

#answer("E2-0", [透過率を10分の1にする厚さ],kind:[例題],aim:[壁の幅を変えても同じ係数はどれですか。],back:[#sec-link(2, [第2節])、#study-ref("read-3")[解説例「原子1~個ぶんのすき間」]])[
初めから$kappa a=6.0$で、幅を増すとこの値はさらに大きくなります。厚い壁では幅$a$に対して$T(a) approx C ee^(-2 kappa a)$です。壁の高さも入射エネルギーも変えないので、比をとると$C$が消えます。
$ frac(T(a+d),T(a)) approx ee^(-2 kappa d)=frac(1,10) $
両辺の対数をとると$-2 kappa d=-ln 10$です。増やす幅は$d=(ln 10) slash (2 kappa) approx 0.14$~nmです。
]

#answer("E3-0", [井戸の外で半分になる距離],kind:[例題],aim:[奇関数の傾きと値の比を境界の両側で比べましたか。],back:[#sec-link(3, [第3節])、#study-ref("read-4")[解説例「幅1~nmの井戸の電子」]])[
右側の解を$B ee^(-kappa (x-a))$とします。$x=a$で傾きを値で割ると
$ k cot(k a)=-kappa $
です。$cot(3 pi slash 4)=-1$なので$kappa=k$です。

境界から距離$d$だけ進むと振幅の比は$ee^(-kappa d)$、密度の比は$ee^(-2 kappa d)$です。後者を半分とおくと
$ frac(d,a)=frac(ln 2,2 kappa a)=frac(2 ln 2,3 pi) approx 0.147 $
です。井戸の半幅の約15%です。
]

#answer("E5-0", [節の間隔から振動子の長さを測る],kind:[例題],aim:[エルミート多項式の変数を位置に戻しましたか。],back:[#sec-link(5, [第5節])、#study-ref("read-6")[解説例「窒素の分子の振動」]])[
節が2つなので下から3番目、つまり$n=2$です。ガウス因子は0にならないので、節は$H_2 (x slash ell)=0$の解です。
$ frac(|x|,ell)=frac(1,sqrt(2)), quad ell=0.20 sqrt(2) "nm" $
平均位置は対称性から0です。$chevron.l x^2 chevron.r=(n+1 slash 2) ell^2$なので
$ sigma_x=sqrt(5 slash 2) ell=0.20 sqrt(5) "nm" approx 0.45 "nm" $
です。節より外にも粒子が見つかります。
]

#answer("E6-0", [井戸の強さを倍にする],kind:[例題],aim:[減衰定数の変化を規格化にも反映しましたか。],back:[#sec-link(6, [第6節])、#study-ref("read-7")[解説例「電子と短い距離の力」]])[
波を$A ee^(-kappa abs(x))$とおくと、原点での傾きのとびは$-2 kappa A$です。これを$-2 m alpha A slash ℏ^2$と等しくおくと$kappa=m alpha slash ℏ^2$です。強さを倍にすると$kappa$も2~倍になり、$|E|=ℏ^2 kappa^2 slash (2 m)$は4~倍になります。

規格化条件は$1=2 |A|^2 integral_0^infinity ee^(-2 kappa x) dif x=|A|^2 slash kappa$です。原点の密度$|A|^2=kappa$は2~倍になります。振幅が半分になる距離は$(ln 2) slash kappa$なので、元の半分です。
]

#answer("E7-0", [壁の強さと帯の端],kind:[例題],aim:[トレースの半分と比べる値は何ですか。],back:[#sec-link(7, [第7節])、#study-ref("read-8")[解説例「間隔0.30~nmの壁の中の電子」]])[
転送行列の行列式は1です。トレースの半分を$F$とすると、固有値は$mu^2-2 F mu+1=0$を満たします。絶対値が1の解をもつ条件は$-1<=F<=1$です。

この模型では
$ F=cos(k a)+P frac(sin(k a),k a)=frac(2 P,pi) $
です。$P>0$なので範囲は$0<P<=pi slash 2$です。上端では$F=1$で、2つの固有値はともに1です。
]