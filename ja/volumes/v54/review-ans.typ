#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[交換相互作用とイオン1個の磁気モーメントを区別できますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs2.1")[確認問題2.1]])[
$R=C' slash C$とします。2つの測定から
$ R=3 (1-theta/(200 "K"))=2 (1-theta/(400 "K")) $
となるので、$theta=100$~K、$R=3 slash 2$です。両方の温度がワイス温度を上回っています。

キュリー定数は数密度と有効磁気モーメントの2乗の積に比例します。数密度が等しいので、磁気モーメントの比は$sqrt(3 slash 2)$です。
]

#answer("TB", [B],kind:[初見問題],aim:[キュリー温度とスピン波の硬さから交換の大きさを消去できますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(3, [#box[第3節]])、#study-ref("qs3.1")[確認問題3.1]])[
1つの軸に沿って進む波では、その軸に沿う2つの隣だけが位相の違いを生みます。エネルギー$4J S (1-cos(k a))$の2次の項から$D=2J S a^2$です。

平均場近似では$k_"B" T_"C"=4J S (S+1)$です。したがって
$ D=(k_"B" T_"C" a^2)/(2(S+1)) $
です。比が$1 slash 3$なら$2(S+1)=3$なので$S=1 slash 2$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[潜熱が最大になる温度を臨界磁場の曲線から求められますか。],back:[#sec-link(4, [#box[第4節]])、#study-ref("qs4.2")[確認問題4.2]])[
単位体積あたりの凝縮エネルギーは$u=mu_0 H_0^2 (1-t^2)^2 slash 2$です。常伝導と超伝導のエントロピー密度の差は$-upright(d) u slash upright(d) T$なので、吸熱量は
$ L=-T frac(dif u,dif T)=2 mu_0 H_0^2 t^2 (1-t^2) $
です。$y=t^2$とおくと$y(1-y)=1 slash 4-(y-1 slash 2)^2$なので、$T=T_"c" slash sqrt(2)$で最大値$mu_0 H_0^2 slash 2$をとります。
]

#answer("TD", [D],kind:[初見問題],aim:[表面の磁場が未知でも侵入長を測れますか。],back:[#sec-link(5, [#box[第5節]])、#study-ref("qs5.1")[確認問題5.1]])[
内部で発散しない解は$B(x)=B_0 ee^(-x slash lambda)$です。80~nm進むたびに磁場は4分の1になるので
$ lambda=frac(80 "nm",ln 4) approx 58 "nm" $
です。40~nmでは半分になるため、表面は12~mTです。120~nmからさらに80~nm進むと$1.5 slash 4=0.375$なので、深さ200~nmでは約0.38~mTです。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[秩序変数の大きさと凝縮エネルギーの割合を区別できますか。],back:[#sec-link(6, [#box[第6節]])、#study-ref("qs6.1")[確認問題6.1]])[
$x=abs(psi)^2$とおくと、最小点は$x_0=-alpha slash beta$です。平方を完成すると
$ f(x)=beta/2 (x-x_0)^2-beta/2 x_0^2 $
です。凝縮エネルギー密度は$beta x_0^2 slash 2$です。振幅が半分なら$x=x_0 slash 4$なので、増加分はその$(1-1 slash 4)^2=9 slash 16$~倍です。
]

#answer("TF", [F],kind:[初見問題],aim:[束縛エネルギーから引力の変化を逆算できますか。],back:[#sec-link(7, [#box[第7節]])、#study-ref("qs7.1")[確認問題7.1]])[
初めは$ee^(2 slash g)-1=80$です。引力を2~倍にすると指数が半分になり、指数関数の値は81から$sqrt(81)=9$に変わります。

新しい束縛エネルギーは$2W slash (9-1)=W slash 4$です。初めの$W slash 40$と比べると10~倍です。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[粒子数を保って圧縮したときの磁化率と全磁気モーメントを区別できますか。],back:[#sec-link(1, [#box[第1節]])、#study-ref("qs1.3")[確認問題1.3]])[
数密度$n$は8~倍です。フェルミ球の体積が8~倍になるので、半径は2~倍、フェルミエネルギーは4~倍になります。

パウリ常磁性の磁化率は$n slash epsilon_"F"$に比例するので2~倍です。磁化は$M=chi_"m" H$で2~倍ですが、全磁気モーメントは磁化と体積の積なので$2 slash 8=1 slash 4$~倍です。
]

#answer("TH", [H],kind:[初見問題],aim:[2つの副格子の応答から反強磁性の転移を見分けられますか。],back:[#sec-link(2, [#box[第2節]])、#study-ref("qs2.3")[確認問題2.3]])[
2式を足すと$(T+b)(u+v)=C(H_1+H_2)$、引くと$(T-b)(u-v)=C(H_1-H_2)$です。したがって同じ向きの磁場に対する応答は$2C slash (T+b)$、逆向きの磁場に対する応答は$2C slash (T-b)$です。

$T$が$b$に近づくと後者だけが発散します。外場が0でも$u=-v$の解が現れる境目で、2つの副格子の磁化が逆向きに並ぶ反強磁性です。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[絶対零度での磁化を測らずにブロッホの法則を検査できますか。],back:[#sec-link(3, [#box[第3節]])、#study-ref("qs3.2")[確認問題3.2]])[
磁化の減少は温度の$3 slash 2$~乗に比例します。5~Kでの減少を$x$とすると、20~Kでは$8x$、45~Kでは$27x$です。

2点の差から$7x=999-992=7$なので$x=1$です。0~Kの磁化は1000、45~Kの予測値は$1000-27=973$です。測定値は予測値より2大きく、3点すべてをこの法則だけでは説明できません。
]

#answer("TJ", [J],kind:[初見問題],aim:[磁場のエネルギーと凝縮エネルギーを同じ面積あたりで比べられますか。],back:[#sec-link(4, [#box[第4節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs5.1")[確認問題5.1]])[
単位面積あたりの磁場のエネルギーは
$ integral_0^infinity frac(B_0^2,2 mu_0) ee^(-2x slash lambda) dif x = (B_0^2 lambda)/(4 mu_0) $
です。磁場を2乗するので、積分から出る長さは$lambda slash 2$です。

比較する層の凝縮エネルギーは単位面積あたり$mu_0 H_"c"^2 lambda slash 2$です。比は$(B_0 slash (mu_0 H_"c"))^2 slash 2=1 slash 8$です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[渦糸1本あたりの面積からコヒーレンス長を求められますか。],back:[#sec-link(6, [#box[第6節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.3")[確認問題7.3]])[
渦糸1本の磁束は$Phi_0=h slash (2e)$です。上部臨界磁束密度は$ℏ slash (2e xi^2)$なので、1本あたりの面積は
$ A=Phi_0/(B_"c2" slash 2)=4pi xi^2 $
です。したがって$xi=10$~nmです。$kappa=80 slash 10=8$は$1 slash sqrt(2)$より大きく、第2種の条件を満たします。
]

#answer("TL", [L],kind:[初見問題],aim:[同位体を替えたときに対の大きさと重なりがどう変わるか説明できますか。],back:[#sec-link(7, [#box[第7節]])、#study-ref("qs7.2")[確認問題7.2]])[
格子振動の角振動数は質量の平方根に反比例します。結合定数が同じなら、転移温度もデバイ角振動数も$4 slash 5$~倍です。$2 Delta(0)=3.53 k_"B" T_"c"$の近似から、すき間も$4 slash 5$~倍です。

対の大きさ$xi_0=ℏ v_"F" slash (pi Delta(0))$は$5 slash 4$~倍です。球内の電子数は体積に比例するので$(5 slash 4)^3=125 slash 64$~倍です。
]