#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[枝分かれした管の圧力差から流量を求められますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs1.3")[確認問題1.3]])[
分岐前の速さを$u$とすると、2本を合わせた断面積は半分なので各枝の速さは$2u$です。一方の枝へ進む流線に沿って
$ 6000 "Pa"=rho/2 ((2u)^2-u^2), quad u=2.0 "m/s" $
です。全流量は$20 times 10^(-4) times 2.0 "m³/s"=4.0 times 10^(-3) "m³/s"$で、各枝にはその半分が流れます。
]

#answer("TB", [B],kind:[初見問題],aim:[沈めた固体の体積の変化から深さを推定できますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(11, [#box[第11節]])、#study-ref("qs11.2")[確認問題11.2]])[
体積の減少を正の圧力の増加に直します。圧力の増加分だけを使うので気圧は不要です。
$ Delta p=-K (Delta V)/V=2.0 times 10^9 times 10^(-4) "Pa" $
水深$h$での増加分は$rho g h$です。したがって$h=200000 slash (1000 times 10) "m"=20 "m"$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[循環から回転する水面の高低差を求められますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs3.1")[確認問題3.1]])[
円周での速さは循環の大きさを円周の長さで割って$U=1.0 "m/s"$です。水面では圧力が一定なので、半径方向と鉛直方向の圧力の勾配から
$ (dif z)/(dif r)=(Omega^2 r)/g, quad Delta z=(Omega^2 R^2)/(2g)=U^2/(2g)=0.050 "m" $
です。逆回転で循環の符号は変わりますが、高低差は同じ5.0~cmです。
]

#answer("TD", [D],kind:[初見問題],aim:[模型の回りの流れから実物の翼の揚力を見積もれますか。],back:[#sec-link(6, [#box[第6節]])、#sec-link(8, [#box[第8節]])、#study-ref("qs6.3")[確認問題6.3]])[
動粘性率は同じです。実物の翼の長さ$c$は模型の2~倍なので、$U c$を一定にするには実物の流速を20~#box[m/s]にします。迎え角も同じなので、循環$Gamma=pi c U sin alpha$は変わりません。
$ L=rho U Gamma=1.2 times 20 times 3.0 "N/m"=72 "N/m" $
時計回りの循環なら、右向きの流れで揚力は上向きです。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[2枚の板の実験から円管の流量を予測できますか。],back:[#sec-link(7, [#box[第7節]])、#sec-link(9, [#box[第9節]])、#study-ref("qs7.2")[確認問題7.2]])[
板の間の速度勾配は$0.20 slash 0.0010 "s⁻¹"=200 "s⁻¹"$です。応力をこの勾配で割ると粘性率は0.10~#box[Pa·s]です。円管では壁で速度が0になる放物線の分布を積分して
$ Q=(pi a^4 Delta p)/(8 eta L)=(pi times 10^(-12) times 4000)/(8 times 0.10 times 0.50) "m³/s" $
です。流量は約$3.1 times 10^(-8)$~#box[m³/s]です。
]

#answer("TF", [F],kind:[初見問題],aim:[音の波長と乱流の最小の渦の大きさを比べられますか。],back:[#sec-link(10, [#box[第10節]])、#sec-link(12, [#box[第12節]])、#study-ref("qs10.2")[確認問題10.2]])[
コルモゴロフの長さは$eta_"K"=(nu^3 slash epsilon)^(1 slash 4)$です。数値を入れると$(10^(-18) slash 10^(-2))^(1 slash 4) "m"=10^(-4) "m"$です。
$ f=c/(10 eta_"K")=1500/10^(-3) "Hz"=1.5 times 10^6 "Hz" $
したがって振動数は1.5~MHzです。波長は1.0~mmになります。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[断面積の変化から粘性による垂直応力の差を求められますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.1")[確認問題7.1]])[
面の2辺はそれぞれ割合$b$で伸びるので、面積の変化率から$2b=-4 "s⁻¹"$です。連続の式から$a+2b=0$で、$a=4 "s⁻¹"$です。圧力の分は差を取ると消えます。
$ sigma_(x x)-sigma_(y y)=2 eta (a-b)=2 times 0.50 times (4+2) "Pa"=6 "Pa" $
面積が減る分だけ流体は面に垂直な向きに伸びます。
]

#answer("TH", [H],kind:[初見問題],aim:[液柱の高さから気体中の音速を求められますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(12, [#box[第12節]])、#study-ref("qs12.1")[確認問題12.1]])[
水面が低い側ほど圧力が高いので、容器の圧力は外気圧に$rho_"水" g h=5000 "Pa"$を加えた105~kPaです。
$ c=sqrt((gamma p)/rho)=sqrt((1.4 times 105000)/1.2) "m/s"=350 "m/s" $
音速の式には気体の密度を使い、圧力には外気圧も含めます。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[円柱表面で流線が曲がる向きと圧力勾配を結びつけられますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(6, [#box[第6節]])、#study-ref("qs6.1")[確認問題6.1]])[
真上の速さは遠くの2~倍の6.0~#box[m/s]です。表面の流線の曲率半径は円柱の半径$a$なので、加速度の外向き成分は$-v^2 slash a$です。オイラー方程式から
$ (partial p)/(partial r)=rho v^2/a=(1000 times 6.0^2)/0.20 "Pa/m"=1.8 times 10^5 "Pa/m" $
です。外側ほど圧力が高く、その差が流体を中心に向けて加速します。
]

#answer("TJ", [J],kind:[初見問題],aim:[流量と噴流の速さを両方保つにはどれだけの圧力が要りますか。],back:[#sec-link(4, [#box[第4節]])、#sec-link(9, [#box[第9節]])、#study-ref("qs9.1")[確認問題9.1]])[
管の損失は流量が一定なら半径の4#sym.wj;乗に反比例します。出口の面積は変えていないので、噴流の速さも動圧も同じです。液面での速さを無視し、液面から噴流までのエネルギーの収支を書くと
$ p-p_"外"=2.0 times 2^4 "kPa"+6.0 "kPa"=38 "kPa" $
です。16~倍になるのは管の損失だけです。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[循環が同じ2つの運動で弾性体の変形を区別できますか。],back:[#sec-link(5, [#box[第5節]])、#sec-link(11, [#box[第11節]])、#study-ref("qs11.1")[確認問題11.1]])[
どちらも渦度の$z$#sym.wj;成分は$2a$です。面積$S$の円に沿う反時計回りの循環はともに$2 a S$です。せん断ひずみには偏微分の和を使います。
$ epsilon_(x y)=1/2 ((partial u_x)/(partial y)+(partial u_y)/(partial x)) $
Aでは0、Bでは$-a Delta t$です。$sigma_(x y)=2 mu epsilon_(x y)$はAで0、Bで$-4.0 "MPa"$です。
]

#answer("TL", [L],kind:[初見問題],aim:[模型で最小の渦まで測るために必要な目盛りの細かさを決められますか。],back:[#sec-link(8, [#box[第8節]])、#sec-link(10, [#box[第10節]])、#study-ref("qs8.2")[確認問題8.2]])[
レイノルズ数の比は$2 times (1 slash 4)=1 slash 2$です。大きな渦の長さを$L$とすると$eta_"K" slash L$はレイノルズ数の$-3 slash 4$~乗に比例します。
$ eta_("K", "模型")/eta_("K", "実物")=1/4 (1/2)^(-3 slash 4) approx 0.42 $
最小の渦は実物より小さくなりますが、模型の長さに対する割合は大きくなります。
]