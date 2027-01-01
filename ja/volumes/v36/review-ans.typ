#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[1つの状態の重みから分配関数を組み立てましたか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])、#study-ref("qs2.1")[確認問題2.1]])[
$q=ee^(-epsilon slash (k_"B" T))$とおくと、確率の比から$q^3=1 slash 8$、つまり$q=1 slash 2$です。したがって$Z=1+q+q^3=13 slash 8$です。$k_"B" T=epsilon slash ln 2$より
$ F=-k_"B" T ln Z=-epsilon frac(ln (13 slash 8),ln 2) $
です。状態が1つだけのときの値0より低くなります。
]

#answer("TB", [B],kind:[初見問題],aim:[運動量の積分の温度依存性を使いましたか。],back:[#sec-link(3, [第3節])、#sec-link(4, [第4節])、#study-ref("qs4.3")[確認問題4.3]])[
ガウス積分1つにつき$sqrt(T)$が掛かります。運動量の成分は1800~個で、位置の積分と粒子の入れ替えの補正は温度によらず、$Z prop T^900$です。$beta=1 slash (k_"B" T)$で書くと$ln Z$の微分は$-900 slash beta$、2階微分は$900 slash beta^2$です。平均は$900 slash beta$、標準偏差は$30 slash beta$なので比は$1 slash 30$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[振動の運動エネルギーとポテンシャルエネルギーを両方数えましたか。],back:[#sec-link(5, [第5節])、#sec-link(6, [第6節])、#study-ref("qs6.2")[確認問題6.2]])[
並進が3項、回転が2項で、振動が最低準位にとどまると$c_V=5R slash 2$です。振動の運動と位置が各1項加わると$c_V=7R slash 2$です。$c_P=c_V+R$なので比熱比は順に$7 slash 5$と$9 slash 7$です。同じ$R$を足すため、定積モル熱容量が大きいほど比は1に近づきます。
]

#answer("TD", [D],kind:[初見問題],aim:[数密度と平均の速さの変化を別々に求めましたか。],back:[#sec-link(7, [第7節])、#sec-link(8, [第8節])、#study-ref("qs8.1")[確認問題8.1]])[
マクスウェル分布の平均の速さ$u$は$sqrt(T)$に比例するので2~倍です。数密度$n=P slash (k_"B" T)$は4~分の1です。直径$d$の剛体球どうしは中心間距離が$d$で衝突します。したがって衝突断面積$sigma=pi d^2$は温度によらず、
$ ell=frac(1,sqrt(2)n sigma), quad D approx frac(u ell,3) $
より平均自由行程は4~倍、自己拡散係数は8~倍です。速さと長さの積は面積を時間で割った単位になります。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[観測した2方向の分散を足しましたか。],back:[#sec-link(8, [第8節])、#study-ref("qs8.3")[確認問題8.3]])[
横と縦の変位を$x,y$とすると、それぞれの平均は0、分散は$2D t$です。画面で測るのは$x^2+y^2$の平均なので$4D t=40$~μm²です。したがって$D=2.0$~μm²/#sym.wj;sです。横方向だけなら20~秒で$sqrt(2 times 2.0 times 20)$~μm、約8.9~μmです。
]

#answer("TF", [F],kind:[初見問題],aim:[空の確率から平均粒子数を逆算しましたか。],back:[#sec-link(9, [第9節])、#study-ref("qs9.2")[確認問題9.2]])[
領域の内外で粒子を交換し、粒子どうしに相互作用がないため、粒子数は理想気体の大分配関数から得られるポアソン分布に従います。初めの平均を$a$とすると$ee^(-a)=1 slash 4$より$a=ln 4$です。数密度は同じです。$n$を数密度、$V$を初めの体積とすると、
$ a=n V, quad n (2 V)=2a $
です。新しい平均は$2 ln 4=ln 16$です。空の確率は$ee^(-2 ln 4)=1 slash 16$、分散は平均に等しく$ln 16$です。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[上の準位の確率を分散に変換できましたか。],back:[#sec-link(1, [第1節])、#sec-link(4, [第4節])、#study-ref("qs4.1")[確認問題4.1]])[
上と下の確率の比は$ee^(-ln 3)=1 slash 3$で、上の確率は$1 slash 4$です。エネルギーの2乗の平均から平均の2乗を引くと
$ sigma_E^2=frac(epsilon^2,4)-(frac(epsilon,4))^2=frac(3 epsilon^2,16) $
です。$C_V=sigma_E^2 slash (k_"B" T^2)=3k_"B" (ln 3)^2 slash 16$です。正で、単位は熱容量の単位です。
]

#answer("TH", [H],kind:[初見問題],aim:[内部状態の数は自由エネルギーのどの項に入りますか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])、#study-ref("qs3.3")[確認問題3.3]])[
1粒子の分配関数は並進の因子と内部の因子の積です。後者では内部の因子が3~倍で、全体では$N!$で割る補正が共通なので分配関数の比は$3^N$です。よって$Delta F=-N k_"B" T ln 3$です。この差は体積によらず、$Delta P=-partial Delta F slash partial V=0$です。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[モル熱容量の増加分から振動の数を読めましたか。],back:[#sec-link(5, [第5節])、#sec-link(6, [第6節])、#study-ref("qs6.2")[確認問題6.2]])[
並進と回転はそれぞれ3項なので、合わせて$6 times R slash 2=3R$です。残りは$2R$です。等分配則に従う振動は運動と位置の2項で1つにつき$R$加わるので、該当する振動は2つです。したがって最低準位にとどまるのは1つです。3つとも古典的なら$6R$となり、測った値を上回ります。
]

#answer("TJ", [J],kind:[初見問題],aim:[壁に垂直な速度成分の2乗平均を使いましたか。],back:[#sec-link(7, [第7節])、#study-ref("qs7.2")[確認問題7.2]])[
弾性衝突で壁が受け取る運動量と衝突頻度はともに垂直な速度成分の大きさに比例します。圧力は質量密度にその成分の2乗平均を掛けた値です。等方性から
$ P=frac(0.90 times 500^2,3) "Pa"=7.5 times 10^4 "Pa" $
です。運動エネルギーは$3P V slash 2$で、$V=2.0 times 10^(-3)$~m³より225~Jです。$1 "Pa" times 1 space "m"^3=1 "J"$です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[同じ距離を拡散する時間と抵抗の関係を使いましたか。],back:[#sec-link(8, [第8節])、#study-ref("qs8.3")[確認問題8.3]])[
抵抗係数$b$は粘性率と半径の積に比例するので$3 slash 2$~倍です。$D=k_"B" T slash b$より拡散係数は$2 slash 3$~倍です。同じ分散$2D t$に達する時間は$3 slash 2$~倍です。小さい球でも、この場合は抵抗が増すため長くかかります。
]

#answer("TL", [L],kind:[初見問題],aim:[2つの席が同時に埋まる場合も数えましたか。],back:[#sec-link(9, [第9節])、#study-ref("qs9.3")[確認問題9.3]])[
両方空、1つ目だけ、2つ目だけ、両方に分子がある場合の重みは順に1、2、3、6です。大分配関数は$Xi=(1+2)(1+3)=12$です。1~個だけの確率は$5 slash 12$、平均は$(5+2 times 6) slash 12=17 slash 12$です。各席の平均を足しても$2 slash 3+3 slash 4=17 slash 12$になります。
]