#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[ホール係数と直流の測定から、密度と散乱の違いを区別できますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(10, [#box[第10節]])、#study-ref("qs10.2")[確認問題10.2]])[
横方向の力のつり合いから$E_y=v_x B_z$です。電流密度は$J_x=-n e v_x$なので、$R=-1 slash (n e)$です。絶対値が半分なら$n_2 slash n_1=2$です。

直流では抵抗力と電気力がつり合い、$v_x=-e tau E_x slash m$です。したがって$sigma=n e^2 tau slash m$で、$tau_2 slash tau_1=3 slash 2$です。プラズマ角振動数の2#sym.wj;乗は$n e^2 slash (epsilon_0 m)$なので、角振動数の比は$sqrt(2)$です。
]

#answer("TB", [B],kind:[初見問題],aim:[同じ並進の固有値をもつ2つの波から、境目のエネルギーを求められますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(3, [#box[第3節]])、#study-ref("qs3.1")[確認問題3.1]])[
どちらの波にも$ee^(plus.minus ii pi)=-1$が掛かります。波数の差は逆格子ベクトル$2pi slash a$で、2つは同じブロッホ波数に属します。

余弦を指数関数に分けると、一方の波を他方に移す係数は両向きとも$U$です。対角成分は共通で$D=ℏ^2 pi^2 slash (2m a^2)+C$です。2つの波の和には$D+U$、差には$D-U$が掛かります。低い方は差で、定数倍を除くと$sin(pi x slash a)$です。ポテンシャルの高い原点に節があります。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[2つの軌道からできる帯の幅と重なりを判定できますか。],back:[#sec-link(4, [#box[第4節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs4.3")[確認問題4.3]])[
胞番号が1つ違うとブロッホ和の係数に$ee^(ii k a)$または$ee^(-ii k a)$が掛かります。左右からの項を足すと、どちらの準位にも$-2t cos(k a)$が加わります。帯の範囲は$-2t$から$2t$までと、$Delta-2t$から$Delta+2t$までです。

1本の帯には胞あたり2つの電子が入ります。$Delta=3t$なら2本目は$t$から始まり、1本目の上端より低いため両方が途中まで埋まり、金属です。$Delta=5t$なら1本目だけが埋まり、すき間は$t$です。これはバンド絶縁体です。
]

#answer("TD", [D],kind:[初見問題],aim:[同じ帯で速度の向きと有効質量の符号を追えますか。],back:[#sec-link(6, [#box[第6節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.1")[確認問題7.1]])[
波数の変化率は$F slash ℏ$です。波数が$2pi slash a$増えると同じ状態に戻るので、周期は$2pi ℏ slash (F a)$です。その3分の1が過ぎると$k a=2pi slash 3$です。

エネルギーを波数で1回微分して$ℏ$で割ると速度、2回微分して$ℏ^2$で割ると有効質量の逆数です。
$ v=frac(2t a,ℏ) sin(k a)=frac(sqrt(3)t a,ℏ), quad 1/m^*=frac(2t a^2,ℏ^2) cos(k a) $
したがって$m^*=-ℏ^2 slash (t a^2)$です。加速度$F slash m^*$は負で、速度は正ですから、速さは減っています。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[有効状態密度の違いが化学ポテンシャルにどう表れるか説明できますか。],back:[#sec-link(8, [#box[第8節]])、#study-ref("qs8.1")[確認問題8.1]])[
中央から高い方へのずれを$delta$とします。伝導帯の底までの差は$10 k_"B" T-delta$、価電子帯の上端からの差は$10 k_"B" T+delta$です。ボルツマン近似で
$ n=9N ee^(-10+delta slash (k_"B" T)), quad p=N ee^(-10-delta slash (k_"B" T)) $
です。$n=p$から$ee^(2delta slash (k_"B" T))=1 slash 9$です。したがって$delta=-k_"B" T ln 3$で、価電子帯の方にずれます。積を取るとずれが消え、$n_i=sqrt(n p)=3N ee^(-10)$です。
]

#answer("TF", [F],kind:[初見問題],aim:[拡散電位から逆電圧をかけたときの幅を予測できますか。],back:[#sec-link(9, [#box[第9節]])、#study-ref("qs9.2")[確認問題9.2]])[
熱平衡での電子密度はn側で$10^5 n_i$、p側では電子と正孔の数密度の積が$n_i^2$なので$10^(-5)n_i$です。比は$10^10$で、これが$ee^(e V_"bi" slash (k_"B" T))$に等しいので
$ V_"bi"=0.026 times 10 times 2.303 "V" med approx 0.599 "V" $
です。空乏層では電場の最大値が幅に比例し、電位差は電場の三角形の面積なので幅の2#sym.wj;乗に比例します。逆電圧で電位差が増すため、幅の比は$sqrt((0.599+1.80) slash 0.599) approx 2.00$です。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[反射の境目と直流の伝導度から散乱を無視できるか確かめられますか。],back:[#sec-link(1, [#box[第1節]])、#study-ref("qs1.3")[確認問題1.3]])[
比誘電率$1-n e^2 slash (epsilon_0 m omega^2)$が負なら波は内部を伝わりません。境目でこれを0とおき、その角振動数を$omega_"p"$とすると
$ n=frac(epsilon_0 m omega_"p"^2,e^2) approx 1.26 times 10^27 space "m"^(-3) $
です。直流の伝導度は$sigma=n e^2 tau slash m=epsilon_0 omega_"p"^2 tau$なので、$tau=2.00 times 10^(-14)$~sです。$omega_"p" tau=40$で1より十分大きく、散乱を無視した見積もりと整合します。
]

#answer("TH", [H],kind:[初見問題],aim:[輪の並進対称性から、移る距離の異なる2つの項を足せますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs4.1")[確認問題4.1]])[
1周で$ee^(6ii k a)=1$なので、$k=j pi slash (3a)$で$j=-2,-1,0,1,2,3$です。胞番号を1つ進めたときの位相因子を$z=ee^(ii k a)$とすると、2つ進めたときは$z^2$です。左右の項を足して
$ E=-t(z+z^(-1))-(t slash 2)(z^2+z^(-2))=-2t cos(k a)-t cos(2k a) $
です。$j=0$で$-3t$、$j=plus.minus 1$で$-t slash 2$、$j=plus.minus 2$で$3t slash 2$、$j=3$で$t$です。低い順に縮退度は1、2、1、2で、合計は6です。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[周期が倍になると、電子の数から下の帯がちょうど埋まるかどうかを判断できますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs5.2")[確認問題5.2]])[
長さ$L$に対し、波数の間隔は$2pi slash L$です。スピンも数えると$2 times 2k_"F" slash (2pi slash L)=L slash a$なので、$k_"F"=pi slash (2a)$です。周期が$2a$のポテンシャルの逆格子の間隔は$pi slash a$で、新しい境目は$plus.minus k_"F"$です。

2つの波の運動エネルギーを$E_0$とします。余弦のフーリエ係数は両方向とも$U$なので、$(E-E_0)^2=U^2$となり、すき間は$2U$です。新しい胞には電子が2つあり、下の帯をちょうど埋めます。したがって絶縁体になります。
]

#answer("TJ", [J],kind:[初見問題],aim:[抜けた電子の速度と正孔の速度を、電流の符号まで含めて比べられますか。],back:[#sec-link(6, [#box[第6節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.2")[確認問題7.2]])[
満杯の帯の結晶運動量を0とすると、残りの総和は$-ℏ k_0$なので正孔の波数は$-k_0$です。電子を抜くための余分なエネルギーは$A k_0^2$です。正孔の分散関係は$A k_h^2$なので、質量は$ℏ^2 slash (2A)$、初速度は$-2A k_0 slash ℏ$です。

これは抜けた電子の群速度と同じです。電荷は逆の$+e$なので、その電子が運んでいた電流を差し引いた結果になります。電場の中では$ℏ k_h=-ℏ k_0+e cal(E) t$です。速度が0になる時刻は$ℏ k_0 slash (e cal(E))$です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[多数キャリアの符号とホール係数の符号が一致するか判断できますか。],back:[#sec-link(8, [#box[第8節]])、#sec-link(10, [#box[第10節]])、#study-ref("qs10.3")[確認問題10.3]])[
電子の数密度を$n$、正孔の数密度を$p$とすると、電荷のつり合いから$p=n+8n_i slash 3$です。$n p=n_i^2$に入れると$(n-n_i slash 3)(n+3n_i)=0$です。正の解から$n=n_i slash 3$、$p=3n_i$です。

弱い磁場では、横電流を0にする条件は
$ (n mu_e+p mu_h)E_y=(p mu_h^2-n mu_e^2)E_x B_z $
です。$E_y$について解き、$J_x=e(n mu_e+p mu_h)E_x$を使って$E_y slash (J_x B_z)$を求めます。$mu_e=4mu_h$を入れると
$ e n_i R=frac(3-16 slash 3,(3+4 slash 3)^2)=-frac(21,169) $
です。正孔の方が多くても、数密度に移動度の2#sym.wj;乗を掛けると電子の項の方が大きくなるので、ホール係数は負です。
]

#answer("TL", [L],kind:[初見問題],aim:[正負の電圧で測った電流から温度と逆飽和電流を求められますか。],back:[#sec-link(9, [#box[第9節]])、#study-ref("qs9.3")[確認問題9.3]])[
正の電圧の大きさを$V$、$x=ee^(e V slash (k_"B" T))$とおきます。逆飽和電流の大きさを$I_s$とすると、順方向の電流は$I_s (x-1)$、逆方向の電流は$I_s (1 slash x-1)$です。絶対値の比は
$ frac(x-1,1-1 slash x)=x=frac(99,0.99)=100 $
です。したがって$I_s=99 slash (100-1)$~μAで、値は$1.0$~μAです。$ln x=2 ln 10$なので
$ T=frac(0.120,8.62 times 10^(-5) times 2 times 2.303) "K" med approx 302 "K" $
です。逆方向の実測値は飽和値の大きさの99%です。
]