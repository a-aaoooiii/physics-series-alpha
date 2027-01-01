#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[受け取る光の強さから2つの星団の年齢を比べられますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(6, [#box[第6節]])、#study-ref("qs6.2")[確認問題6.2]])[
流束に距離の2#sym.wj;乗を掛けて光度を比べると$L_B slash L_A=32 times 2^2=128$です。上端の星の質量の比は$128^(2 slash 7)=4$です。
$ t_B/t_A=(M_B slash M_A)/(L_B slash L_A)=4/128=1/32 $
燃料が4~倍あっても、それを使う速さが128~倍なので、Bのほうが若いと分かります。
]

#answer("TB", [B],kind:[初見問題],aim:[光子が出てくる時間から中心の圧力を推定できますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs4.1")[確認問題4.1]])[
拡散時間は$R^2 slash (c ell)$に比例し、平均自由行程は$ell=1 slash (kappa rho)$です。$rho prop M slash R^3$を使うと
$ t prop (kappa M)/(c R), quad R_B/R_A=1/2 $
です。中心の圧力は$M^2 slash R^4$に比例します。したがってBの中心の圧力はAの16~倍です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[収縮で出た光と同じエネルギーを生む水素の量を求められますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs3.3")[確認問題3.3]])[
収縮の前後でビリアル定理が成り立つと、重力のエネルギーの減少分の半分が内部エネルギーの増加に回ります。放射した分は#box[$6.3 times 10^39$~J]です。
$ m=(6.3 times 10^39)/(0.0070 times (3.0 times 10^8)^2) "kg"=1.0 times 10^25 "kg" $
この質量は核融合に使う水素全体の質量です。
]

#answer("TD", [D],kind:[初見問題],aim:[中性子星のスペクトルから降着で出るエネルギーを見積もれますか。],back:[#sec-link(7, [#box[第7節]])、#sec-link(8, [#box[第8節]])、#study-ref("qs7.2")[確認問題7.2]])[
振動数の比を2#sym.wj;乗して表面の重力の強さを求めます。
$ 1-(2 G M)/(R c^2)=0.80^2, quad (G M)/(R c^2)=(1-0.64)/2=0.18 $
単位質量あたりに出るエネルギーを$G M slash R$と見積もると18%です。重力が強いので、これはおおよその値です。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[背景放射の温度から光が出た時刻を求められますか。],back:[#sec-link(9, [#box[第9節]])、#sec-link(10, [#box[第10節]])、#study-ref("qs9.3")[確認問題9.3]])[
温度はスケール因子に反比例します。今を$a=1$とすると放出時は$a=1 slash 4$なので、$1+z=4$から$z=3$です。
$ a=(t slash t_0)^(2 slash 3), quad t/t_0=(1/4)^(3 slash 2)=1/8 $
光が届くまでに今の年齢の8#sym.wj;分の7が過ぎました。
]

#answer("TF", [F],kind:[初見問題],aim:[原始ヘリウムが物質全体に占める割合を求められますか。],back:[#sec-link(11, [#box[第11節]])、#sec-link(12, [#box[第12節]])、#study-ref("qs11.2")[確認問題11.2]])[
中性子1~個につき陽子1~個がヘリウムに入ります。ふつうの物質だけを数えるとヘリウムの質量の割合は$2 slash (1+7)=1 slash 4$です。
$ 1/4 times 0.05/0.30=1/24 approx 0.0417 $
暗黒物質を含めると約4.2%です。暗黒エネルギーは物質に含めません。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[標準光源の等級の誤差がハッブル定数にどう響くか説明できますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(9, [#box[第9節]])、#study-ref("qs1.2")[確認問題1.2]])[
距離指数$m-M$が0.50小さくなるので、距離の比は$D_"推定" slash D_"真"=10^(-0.50 slash 5)$です。赤方偏移から決める速さは変わりません。
$ H_"推定"/H_"真"=D_"真"/D_"推定"=10^0.10 approx 1.26 $
暗い光源だと思って距離を短く見積もったため、ハッブル定数を約26%大きく見積もります。
]

#answer("TH", [H],kind:[初見問題],aim:[縮退圧で支えられた星の質量と半径を結びつけられますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.1")[確認問題7.1]])[
縮退圧は$rho^(5 slash 3)$に比例します。重力を支える圧力は$G M^2 slash R^4$に比例し、$M prop rho R^3$を入れると$G rho^2 R^2$に比例します。
$ R prop rho^(-1 slash 6), quad R_B/R_A=4^(-1 slash 6) approx 0.794 $
質量の比は$4 times (4^(-1 slash 6))^3=2$です。重いほうが小さくなります。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[銀河団の質量を光だけで説明できるか判断できますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(12, [#box[第12節]])、#study-ref("qs12.2")[確認問題12.2]])[
全質量を$M$とします。3~方向の速度の分散を足すと$2 K=3 M sigma^2$です。一様な球の重力のエネルギーを使うと
$ 3 M sigma^2=(3 G M^2)/(5 R), quad M=(5 sigma^2 R)/G=10 M_L $
です。光から見積もれない分は$(10-1) slash 10=0.90$で、全体の90%です。
]

#answer("TJ", [J],kind:[初見問題],aim:[ガスの組成が変わると光度の上限がどう変わるか分かりますか。],back:[#sec-link(4, [#box[第4節]])、#sec-link(8, [#box[第8節]])、#study-ref("qs8.2")[確認問題8.2]])[
単位質量あたりの電子の数はヘリウムでは水素の半分です。混合したガスの不透明度は水素の$1 slash 2+1 slash 4=3 slash 4$~倍です。単位質量あたりの力を比べると
$ (kappa L)/(4 pi r^2 c)=(G M)/r^2, quad L_"Edd"=(4 pi G M c)/kappa $
なので光度の上限は$4 slash 3$~倍です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[星団の年齢から主系列を離れる星の水素の消費量を見積もれますか。],back:[#sec-link(5, [#box[第5節]])、#sec-link(6, [#box[第6節]])、#study-ref("qs5.1")[確認問題5.1]])[
寿命から上端の星の質量は太陽の$0.177^(-2 slash 5) approx 2$~倍です。光度は太陽の$2^(3.5) approx 11.3$~倍です。
$ (11.3 times 3.8 times 10^26)/(0.007 times (3.0 times 10^8)^2) "kg/s" med approx 6.8 times 10^12 "kg/s" $
光度を水素1~kgから出るエネルギーで割ると、1~秒あたりに使う水素の質量になります。
]

#answer("TL", [L],kind:[初見問題],aim:[背景放射の光子を数えて原始ヘリウムの原子核の数を求められますか。],back:[#sec-link(10, [#box[第10節]])、#sec-link(11, [#box[第11節]])、#study-ref("qs10.2")[確認問題10.2]])[
核子の数密度は$4.0 times 10^8 times 6.0 times 10^(-10)=0.24$~m#super[−3]です。核子8~個に中性子が1~個あり、原子核1~個には中性子が2~個必要です。
$ n_"He"=0.24/(8 times 2) space "m"^(-3)=0.015 space "m"^(-3) $
逆数を取ると約67~m³に1~個です。
]