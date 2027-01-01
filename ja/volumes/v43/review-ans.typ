#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[上下の準位を経由する項の符号を区別しましたか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs2.1")[確認問題2.1]])[
対角成分から1~次の補正は$2v$です。状態の補正では、行列要素を出発点から見たエネルギー差で割るので、第1成分は$v slash (2D)$、第3成分は$2v slash (-6D)=-v slash (3D)$です。

これらにもう1回行列要素をかけて足すと、2~次の補正は
$ frac(v^2,2D)-frac(4v^2,6D)=-frac(v^2,6D) $
です。上の準位による押し下げのほうが大きく、答えは$2D+2v-v^2 slash (6D)$です。
]

#answer("TB", [B],kind:[初見問題],aim:[電場の向きと双極子の向きを対応させましたか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs4.2")[確認問題4.2]])[
電子の摂動は$+e cal(E) z$です。非対角成分$e cal(E) d$だけの行列になるので、和と差をとって対角化します。和の補正は正、差の補正は負で、分かれ幅は$2e cal(E) d$です。

低い側は$(a-b) slash sqrt(2)$です。この状態での$z$の平均は$-d$なので、双極子の平均は$+e d$です。電場の向きにそろう側でエネルギーが下がります。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[磁場が弱いといえる根拠を示しましたか。],back:[#sec-link(5, [#box[第5節]])、#sec-link(6, [#box[第6節]])、#study-ref("qs6.1")[確認問題6.1]])[
$j=5 slash 2,3 slash 2$の順に、$[j(j+1)-l(l+1)-s(s+1)] slash 2$は$1,-3 slash 2$です。分かれ幅は$5 zeta slash 2=10$~meVです。磁場によるエネルギーの尺度はその0.003~倍なので、弱い磁場の式を使います。

高い側は$j=5 slash 2$で、$2j+1=6$~本です。ランデのg因子は$1+1 slash (2l+1)=6 slash 5$です。$m_j$が1増すごとに$g mu_"B" B=0.036$~meVずつ上がります。
]

#answer("TD", [D],kind:[初見問題],aim:[2つの電子を残す場合と1つを取り去る場合を比べましたか。],back:[#sec-link(7, [#box[第7節]])、#sec-link(8, [#box[第8節]])、#study-ref("qs8.3")[確認問題8.3]])[
2電子系の平均は
$ E(u)=2u^2-frac(59,4)u=2(u-frac(59,16))^2-frac(3481,128) $
です。最小にする$u=59 slash 16$は4より小さく、電子が核の電荷を一部さえぎっています。

自由電子を静止させたときのエネルギーを0にとると、必要なエネルギーは$-16+3481 slash 128=1433 slash 128$リュードベリです。変分原理で2電子系の値は厳密な値以上です。これを厳密な1電子系の値から引くので、見積もりは下限です。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[折り返し点での位相と準位の番号を結びつけましたか。],back:[#sec-link(9, [#box[第9節]])、#sec-link(10, [#box[第10節]])、#study-ref("qs10.1")[確認問題10.1]])[
左端からの位相を$u$、右端からの位相を$w$とすると、$u+w=I slash ℏ$です。減衰する解からつなぐと、共通の振幅因子を除いて$cos(u-pi slash 4)$と$cos(w-pi slash 4)$を得ます。

任意の位置で両者が比例するには、2つの引数の和が$pi$の整数倍になります。よって$I=(n+1 slash 2)pi ℏ$です。正の根をとると$E_n=D sqrt(n+1 slash 2)$なので、差は$D (sqrt(19 slash 2)-sqrt(17 slash 2))$です。
]

#answer("TF", [F],kind:[初見問題],aim:[位相のうち1周の時間によって変わる部分はどれですか。],back:[#sec-link(11, [#box[第11節]])、#study-ref("qs11.3")[確認問題11.3]])[
固有エネルギーは$+ℏ omega slash 2$です。時間による位相は$-omega T slash 2=-201pi slash 2$です。経路が囲む立体角は$2pi (1-1 slash 3)=4pi slash 3$なので、ベリー位相は$-2pi slash 3$です。

時間による位相から$-100pi$を除くと、和は$-pi slash 2-2pi slash 3=-7pi slash 6$です。$2pi$を足して$5pi slash 6$を得ます。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[観測したずれから何が決まり、何が決まりませんか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs1.3")[確認問題1.3]])[
対角成分$a$は両方の準位を同じだけ動かします。2~次の補正は分母の符号が違うので、下は$-v^2 slash D$、上は$+v^2 slash D$です。

2つのずれの平均から$a=0.002D$、差の半分から$v^2 slash D=0.001D$です。したがって$abs(v)=D slash sqrt(1000)$です。求める係数は$-v slash D$で、大きさは$1 slash sqrt(1000)$です。エネルギーだけから符号は決まりません。
]

#answer("TH", [H],kind:[初見問題],aim:[電場と結びつかない重ね合わせを作れますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs3.2")[確認問題3.2]])[
摂動は$e F(3x+4y)$です。$p_x,p_y$の係数を$a,b$とすると、$s$との行列要素は$e F d(3a+4b)$です。したがって$(4p_x-3p_y) slash 5$は動きません。

これに直交する$p=(3p_x+4p_y) slash 5$と$s$の間では、行列要素は$5e F d$です。対角成分は0なので、$(s plus.minus p) slash sqrt(2)$の補正は$plus.minus 5e F d$です。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[重心を求めるときに各準位の状態数を使いましたか。],back:[#sec-link(5, [#box[第5節]])、#sec-link(6, [#box[第6節]])、#study-ref("qs5.1")[確認問題5.1]])[
角運動量の合成から、高い側の補正は$zeta slash 2$、低い側は$-zeta$です。差が6~meVなので$zeta=4$~meVです。状態数は順に4と2で、$4 times 2+2 times (-4)=0$です。低い側は重心より4~meV下です。

磁場による分裂は小さく、$j=1 slash 2$のランデのg因子は$2 slash 3$です。$m_j=plus.minus 1 slash 2$でのずれは$plus.minus 0.04$~meVなので、求める位置は$-3.96$~meVと$-4.04$~meVです。
]

#answer("TJ", [J],kind:[初見問題],aim:[遮蔽の大きさは反発の強さにどう依存しますか。],back:[#sec-link(7, [#box[第7節]])、#sec-link(8, [#box[第8節]])、#study-ref("qs8.1")[確認問題8.1]])[
$u$で微分すると$4u-8+5t slash 4$です。2階微分は正なので、$u=2-5t slash 16$で最小です。反発を弱めると、核の電荷をさえぎる分も減ります。

平方完成すると最小値との差は$2(u-2+5t slash 16)^2$です。$u=2$からの低下量は$25t^2 slash 128$です。通常の反発では$t=1$なので、$t^2=1 slash 4$を満たす$t=1 slash 2$が答えです。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[波の減衰と透過率の指数はどう違いますか。],back:[#sec-link(9, [#box[第9節]])、#sec-link(10, [#box[第10節]])、#study-ref("qs10.3")[確認問題10.3]])[
禁止領域の減衰率は$kappa=sqrt(2m(V-E)) slash ℏ$です。$y=2x slash L-1$とおくと
$ integral_0^L kappa dif x=20 integral_(-1)^1 sqrt(1-y^2) dif y=10pi $
です。積分は半径1の半円の面積です。振幅には$ee^(-10pi)$がかかり、透過率には2乗の$ee^(-20pi)$が現れます。

両端では$kappa$が0になり、振幅の因子$1 slash sqrt(kappa)$が発散します。そこでポテンシャルを直線で近似し、エアリー関数で両側の解をつなぎます。
]

#answer("TL", [L],kind:[初見問題],aim:[波動関数が変わらない場合と量子数が変わらない場合を区別しましたか。],back:[#sec-link(11, [#box[第11節]])、#study-ref("qs11.2")[確認問題11.2]])[
急に広げると、波動関数はもとの区間で変わらず、広がった部分で0です。新しい#box[第3~準位]の正弦因子は$sin(pi x slash L)$です。もとの区間では規格化定数だけが違い、新しい固有関数はもとの$1 slash sqrt(3)$~倍です。

したがって内積は$1 slash sqrt(3)$で、確率は$1 slash 3$です。断熱的に広げれば粒子は基底状態にとどまるので、#box[第3~準位]の確率は0です。
]