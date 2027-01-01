#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[境界が1つのときと2つのときで、反射波はどう変わりますか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])、#study-ref("qs2.3")[確認問題2.3]])[
波長が3~倍なら波数は$k'=k slash 3$です。段だけのとき、境界で波と傾きをつなぐと
$ r=frac(k-k',k+k')=frac(1,2), quad R=|r|^2=frac(1,4) $
です。

壁では右端でも反射します。透過率の分母は$1+V_0^2 sin^2(k' a) slash (4 E (E-V_0))$です。反射が消える最初の幅は$k' a=pi$のときで、$a=3 L slash 2$です。壁の中の波長の半分にあたります。
]

#answer("TB", [B],kind:[初見問題],aim:[境界に達しただけの解を束縛状態に数えていませんか。],back:[#sec-link(3, [第3節])、#sec-link(4, [第4節])、#study-ref("qs4.2")[確認問題4.2]])[
$xi=k a$とおきます。外側で減衰するには$0<xi<R$が必要です。$sqrt(R^2-xi^2)$のグラフは、最初の区間$(0,pi slash 2)$で$xi tan xi$と、次の区間$(pi slash 2,pi)$で$-xi cot xi$と、それぞれ1~回交わります。

$xi=pi$では外側の減衰定数が0で規格化できないため、状態は2つです。$R$が$pi$を少し超えると、$pi$の右で偶関数の枝と交わります。下から3番目なので節は2つ、パリティは$+1$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[位置の広がりが同じなら、運動量の広がりも同じですか。],back:[#sec-link(5, [第5節])、#sec-link(8, [第8節])、#study-ref("qs5.1")[確認問題5.1]])[
$ell=sqrt(ℏ slash (m omega))$とします。振動子では平均位置も平均運動量も0で、エネルギー$3 ℏ omega slash 2$を運動とポテンシャルが平均で半分ずつ受け持ちます。したがって
$ sigma_x^2=frac(3 ell^2,2), quad sigma_p^2=frac(3 ℏ^2,2 ell^2) $
です。標準偏差の積は$3 ℏ slash 2$です。

実数のガウス波では積が$ℏ slash 2$です。両者の$sigma_x$は等しいので、振動子の$sigma_p$はガウス波の3~倍です。
]

#answer("TD", [D],kind:[初見問題],aim:[反射率だけで力の向きまで決められますか。],back:[#sec-link(6, [第6節])、#study-ref("qs6.3")[確認問題6.3]])[
$U=m g^2 slash (2 ℏ^2)$とおきます。反射率$R=U slash (E+U)$から
$ U=frac(R E,1-R)=frac(0.80 times 0.30,0.20) "eV"=1.2 "eV" $
です。$R=0.40$にするには$E=U(1-R) slash R=1.8$~eVが必要です。

反射率には$g^2$しか現れません。$g>0$では束縛状態はなく、$g<0$ではエネルギー$-U=-1.2$~eVの状態が1つあります。両者はこの測定だけでは区別できません。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[1周期ごとの増減を固有値から読めましたか。],back:[#sec-link(7, [第7節])、#study-ref("qs7.2")[確認問題7.2]])[
固有方程式は
$ mu^2+frac(5,2) mu+1=(mu+2)(mu+1 slash 2)=0 $
です。どちらの解も絶対値が1ではないので禁制帯です。

右へ1周期進むたびに減衰する解では$mu=-1 slash 2$です。波動関数は3周期で$(-1 slash 2)^3=-1 slash 8$~倍、確率密度はその絶対値の2乗で$1 slash 64$~倍です。この解は左へ進むと増大するので、無限に続く結晶全体の状態にはなりません。
]

#answer("TF", [F],kind:[初見問題],aim:[平均速度と速度の標準偏差を区別しましたか。],back:[#sec-link(8, [第8節])、#study-ref("qs8.3")[確認問題8.3]])[
速度の標準偏差を$sigma_v$とすると$sigma_p=m sigma_v$です。不確定性関係から
$ sigma_v >= frac(ℏ,2 m sigma_x)=frac(1.055 times 10^(-34),2 times 9.11 times 10^(-31) times 2.5 times 10^(-10)) "m/s" $
です。下限は約$2.3 times 10^5$~m/sなので、指定の値以下にはできません。平均速度を0にそろえてもこの下限は変わりません。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[反射波の位相を定在波の節に結びつけましたか。],back:[#sec-link(1, [第1節])、#study-ref("qs1.2")[確認問題1.2]])[
$E=V_0-E$なので、右側の減衰定数は左側の波数$k=2 pi slash L$と等しくなります。境界で傾きをつなぐと$ii k(1-r)=-k(1+r)$です。したがって
$ r=frac(1-ii,1+ii)=-ii $
です。絶対値が1なので全反射です。

波の和が0になる条件は$ee^(2 ii k x)=ii$です。負の$x$で0に最も近い解は$2 k x=-3 pi slash 2$、つまり$x=-3 L slash 8$です。
]

#answer("TH", [H],kind:[初見問題],aim:[透過率が小さくないとき、幅を倍にするとどうなりますか。],back:[#sec-link(2, [第2節])、#study-ref("qs2.1")[確認問題2.1]])[
幅を$a$、壁の中の減衰定数を$kappa$とします。$E=V_0 slash 2$なら$V_0^2 slash (4 E(V_0-E))=1$なので、透過率は
$ T(a)=frac(1,1+sinh^2(kappa a))=frac(1,cosh^2(kappa a)) $
です。初めは$cosh(kappa a)=2$です。

倍角の公式で$cosh(2 kappa a)=2 times 2^2-1=7$です。したがって$T(2 a)=1 slash 49$です。初めの透過率を2乗すると$1 slash 16$です。幅を倍にしたときの透過率は、この値より小さくなります。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[壁のない対称な井戸に戻すと、どのパリティの解が対応しますか。],back:[#sec-link(3, [第3節])、#sec-link(4, [第4節])、#study-ref("qs4.3")[確認問題4.3]])[
原点で波が0になるので、左右対称な幅$2 a$の井戸の奇関数に延長できます。$xi=k a$とおくと、奇関数の条件は
$ -xi cot xi=sqrt(R^2-xi^2), quad 0<xi<R $
です。左辺が0から正の無限大まで増える枝は、$pi slash 2$、$3 pi slash 2$、$5 pi slash 2$の順に始まります。右辺は減るので、枝の左端が$R$より小さいたびに交点が1つできます。

左端が$R$と一致すると外で減衰しません。枝が2つだけ交わる条件は$3 pi slash 2<R<=5 pi slash 2$です。高い方は対称な井戸では下から4番目で、節は原点と左右に1つずつです。右半分の内部には1つ残ります。
]

#answer("TJ", [J],kind:[初見問題],aim:[エネルギーの比から量子数を絞れましたか。],back:[#sec-link(5, [第5節])、#study-ref("qs5.2")[確認問題5.2]])[
差の0.20~eVは2つの間隔の合計なので$ℏ omega=0.10$~eV、零点エネルギーは0.050~eVです。$n=E slash (ℏ omega)-1 slash 2$に代入すると、低い方は$n=1$、高い方は$n=3$です。

折り返し点では運動エネルギーが0なので
$ frac(m omega^2 x^2,2)=frac(7 ℏ omega,2), quad x=plus.minus sqrt(7) ell $
です。量子力学ではこの位置の外でも確率密度は0とは限りません。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[壁1つの反射率から周期的に並べたときの条件を求めましたか。],back:[#sec-link(6, [第6節])、#sec-link(7, [第7節])、#study-ref("qs7.1")[確認問題7.1]])[
$g=m lambda slash (ℏ^2 k)$とおきます。壁が1つなら$R=g^2 slash (1+g^2)=1 slash 2$で、斥力なので$g=1$です。

周期的に並べると$P=g k a$です。転送行列のトレースの半分は
$ cos(k a)+g sin(k a)=frac(1,sqrt(2))+frac(1,sqrt(2))=sqrt(2) $
です。1を超えるので禁制帯です。壁1つを半数が通り抜けても、周期的な列では反射波どうしが強め合います。
]

#answer("TL", [L],kind:[初見問題],aim:[位置によって変わる位相は運動量の分散にどう現れますか。],back:[#sec-link(8, [第8節])、#study-ref("qs8.2")[確認問題8.2]])[
確率密度は$A^2 ee^(-x^2 slash (2 s^2))$です。平均位置は0で$sigma_x=s$です。$psi$は偶関数で$psi'$は奇関数なので平均運動量も0です。
$ psi'=-frac((1-ii c)x,2 s^2) psi, quad sigma_p^2=frac(ℏ^2(1+c^2),4 s^4) chevron.l x^2 chevron.r $
ここに$chevron.l x^2 chevron.r=s^2$を入れると
$ sigma_x sigma_p=frac(ℏ,2) sqrt(1+c^2) $
です。密度はいつも同じガウス型ですが、下限に達するのは$c=0$のときだけです。
]