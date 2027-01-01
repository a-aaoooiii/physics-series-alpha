#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[系を倍にしたとき、どの量が変わらないか説明できましたか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])、#study-ref("qs1.2")[確認問題1.2]])[
$1$~kPa·Lは1~Jです。オイラーの関係式から
$ n mu=U-T S+P V=(5000-3600+600) "J"=2000 "J" $
なので$mu=1000$~J/molです。示強変数の$mu$は変わりません。合わせると$n$は4.0~molになり、$G=n mu=4000$~Jです。$U,T S,P V$がすべて2倍になることとも一致します。
]

#answer("TB", [B],kind:[初見問題],aim:[エントロピーの全微分で、圧力の項に付く符号を確かめましたか。],back:[#sec-link(3, [第3節])、#sec-link(4, [第4節])、#study-ref("qs3.1")[確認問題3.1]])[
$G$の混合偏微分を比べると$(partial S slash partial P)_T=-V alpha$です。定圧での微分は$C_P slash T$なので
$ 0=upright(d) S=frac(C_P,T) dif T-V alpha dif P, quad Delta T approx frac(T V alpha,C_P) Delta P $
です。体積を0.0020~m³、圧力差を$2.0 times 10^5$~Paとして代入すると1.0~K上がります。膨張率が負なら、同じ加圧で温度は下がります。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[2次の項の対角成分だけで安定と判断しませんでしたか。],back:[#sec-link(5, [第5節])、#study-ref("qs5.2")[確認問題5.2]])[
平方を完成すると
$ Delta S=(-2(x-frac(3,2)y)^2+frac(1,2)y^2) "J/K" $
です。$x=3y slash 2$とすれば、どんなに小さい$y != 0$でも2次の項は正です。$y=0$で$x$だけを変えると負なので、原点でエントロピーは最大になりません。したがって安定な平衡ではありません。
]

#answer("TD", [D],kind:[初見問題],aim:[2つの相の差を同じ順序で取りましたか。],back:[#sec-link(6, [第6節])、#sec-link(7, [第7節])、#study-ref("qs7.2")[確認問題7.2]])[
液体から固体の値を引くと$Delta s=L slash T=20$~#box[J/(mol·K)]です。共存曲線に沿って
$ Delta T approx frac(Delta v,Delta s) Delta P=frac(4.0 times 10^(-6) times 2.0 times 10^6,20) "K"=0.40 "K" $
だけ融点が上がります。温度一定では$mu_"液"-mu_"固"$が約8.0~J/mol増えるので、固体のほうが安定です。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[温度を逆数にしてから差を取りましたか。],back:[#sec-link(7, [第7節])、#study-ref("qs7.3")[確認問題7.3]])[
クラウジウス-クラペイロンの式を積分すると、圧力比の対数は逆温度の差に比例します。$ln 2=frac(1,2) ln 4$なので
$ frac(1,T)=frac(1,2) (frac(1,300)+frac(1,360)) space "K"^(-1)=frac(11,3600) space "K"^(-1) $
です。$T approx 327$~Kで、両端の温度の算術平均330~Kより少し低くなります。
]

#answer("TF", [F],kind:[初見問題],aim:[臨界モル体積と排除体積を区別しましたか。],back:[#sec-link(8, [第8節])、#study-ref("qs8.1")[確認問題8.1]])[
$T_"c"=frac(8a,27R b)$と$P_"c"=frac(a,27b^2)$から$a$を消すと
$ b=frac(R T_"c",8 P_"c")=8.3 times 10^(-5) space "m"^3"/mol" $
です。$v_"c"=3b=249$~cm³/molで、使える部分は$2b=166$~cm³/molです。$P_"c" v_"c" slash (R T_"c")$は$3 slash 8$になります。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[物質量で微分するときに、全体の内部エネルギーと体積を固定しましたか。],back:[#sec-link(1, [第1節])、#study-ref("qs1.2")[確認問題1.2]])[
$U,V,n$のうち2つを固定して残りで微分すると
$ frac(1,T)=frac(S,3U), quad frac(P,T)=frac(S,3V), quad -frac(mu,T)=frac(S,3n) $
です。したがって$T=3U slash S$、$P=U slash V$、$mu=-U slash n$です。3つの変数を一斉に同じ倍率で変えると$S$も同じ倍率で変わり、$T S-P V+mu n=3U-U-U=U$です。
]

#answer("TH", [H],kind:[初見問題],aim:[温度微分で体積を固定し、混合偏微分の符号を確かめましたか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])、#study-ref("qs3.1")[確認問題3.1]])[
$dif F=-S dif T-P dif V$の係数から
$ P=frac(A T^2,V), quad S=-f'(T)+2A T ln(V slash V_0) $
です。差を取ると$f'(T)$が消え、$Delta S=2A T ln 2$です。マクスウェルの関係式からも$(partial S slash partial V)_T=(partial P slash partial T)_V=2A T slash V$で、$V$から$2V$まで積分すれば同じ結果です。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[熱容量の差を求めた後で、定積熱容量の符号まで調べましたか。],back:[#sec-link(4, [第4節])、#sec-link(5, [第5節])、#study-ref("qs4.2")[確認問題4.2]])[
体積は0.0010~m³です。応答係数の関係式に代入すると
$ C_P-C_V=frac(T V alpha^2,kappa_T)=frac(300 times 10^(-3) times (0.0020)^2,2.0 times 10^(-8)) "J/K"=60 "J/K" $
です。$C_V=-10$~J/Kとなり、安定性の条件$C_V>0$を満たしません。等温圧縮率が正でも、この測定値の組は矛盾します。
]

#answer("TJ", [J],kind:[初見問題],aim:[化学ポテンシャルが等しい2相より低い相がないか調べましたか。],back:[#sec-link(6, [第6節])、#study-ref("qs6.2")[確認問題6.2]])[
温度上昇をケルビンで表した数値を$x$とします。定圧での傾きは$-s$なので、固体に対する化学ポテンシャルの差は液体で$(40-10x)$~J/mol、気体で$(60-30x)$~J/molです。301~Kでは液体と気体が等しくても、固体のほうが30~J/mol低いままです。302~Kで固体と気体が並び、液体はまだ20~J/mol高いので、固体から気体へ直接転移します。以後は傾きが最も急な気体が安定です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[蒸発熱から膨張の仕事を引きましたか。],back:[#sec-link(7, [第7節])、#study-ref("qs7.1")[確認問題7.1]])[
共存曲線から$Delta s=Delta v (dif P slash upright(d) T)=100$~#box[J/(mol·K)]です。1.0~molの蒸発で吸収する熱は$T Delta S=35$~kJです。外にする仕事は$P Delta V=100 times 25$~Jで2.5~kJなので
$ Delta U=(35-2.5) "kJ"=32.5 "kJ" $
です。$Delta U+P Delta V$は吸収した熱と一致します。
]

#answer("TL", [L],kind:[初見問題],aim:[圧力差をモル体積で積分した値の符号を使いましたか。],back:[#sec-link(8, [第8節])、#study-ref("qs8.2")[確認問題8.2]])[
両端で$mu=F slash n+P_0 v$です。等温線に沿ってモル自由エネルギーの変化を積分すると
$ mu_"気"-mu_"液"=-integral_(v_"液")^(v_"気") (P(v)-P_0) dif v=-(15-12) "J/mol"=-3 "J/mol" $
なので気体が安定です。圧力を上げると差は$v_"気"-v_"液">0$の割合で増えます。したがって等面積則を満たす共存圧力は$P_0$より高くなります。
]