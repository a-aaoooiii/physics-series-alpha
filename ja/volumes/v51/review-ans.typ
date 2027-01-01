#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[場の方程式に境界条件を組み込めますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs2.1")[確認問題2.1]])[
場で微分すると$-m^2 phi+J$です。時間微分と空間微分の項を合わせると
$ dot.double(phi)-nabla^2 phi+m^2 phi=J $
です。一様で静止していれば微分項は消え、$phi_0=J slash m^2$となります。

$phi=phi_0+u$とおくと$u$の方程式の右辺は0です。周期境界条件から$bold(k)=(2pi slash L)(2,1,0)$で、#h(1.2pt)$nabla^2 u=-5(2pi slash L)^2 u$です。よって$omega=sqrt(m^2+5(2pi slash L)^2)$です。
]

#answer("TB", [B],kind:[初見問題],aim:[領域の重なりから交換子を求められますか。],back:[#sec-link(3, [#box[第3節]])、#study-ref("qs3.2")[確認問題3.2]])[
左半分を$U$、下半分を$W$とします。平均を取るための係数は$2 slash V$です。先に$bold(y)$で積分すると、$bold(x)$が$W$にあるときだけデルタ関数の積分が1になります。

したがって$[F,P]$は$2ii slash V$に共通部分の体積を掛けた値です。初めは体積が$V slash 4$なので$ii slash 2$です。箱全体に広げると共通部分は$U$になり、体積が$V slash 2$なので$ii$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[エネルギーと運動量から規格化した状態を書けますか。],back:[#sec-link(4, [#box[第4節]])、#study-ref("qs4.3")[確認問題4.3]])[
どちらの量子もエネルギーは$sqrt(3^2+4^2)=5$~MeVです。占有数を$n,r$とすると$5(n+r)=20$、$4(n-r)=8$です。したがって$n=3,r=1$で、電荷は$3-1=2$です。

同じモードの生成演算子を3~回作用させると、状態のノルムの2#sym.wj;乗は$3!$です。反粒子は1~個なので、規格化した状態は
$ frac(1,sqrt(6))(a^dagger)^3 b^dagger |0 chevron.r $
です。
]

#answer("TD", [D],kind:[初見問題],aim:[放出される光子のうち指定の方向に入る割合を求められますか。],back:[#sec-link(5, [#box[第5節]])、#study-ref("qs5.3")[確認問題5.3]])[
偏光ごとに双極子の射影の2#sym.wj;乗を足すと、進行方向の成分を除いた$d^2(1-cos^2 theta)$が残ります。$u=cos theta$とおくと、方位角を積分した立体角要素は$2pi abs(dif u)$です。

共通因子を消すと、求める割合は
$ frac(integral_(-1 slash 2)^(1 slash 2) (1-u^2) dif u,integral_(-1)^1 (1-u^2) dif u)=frac(11 slash 12,4 slash 3)=frac(11,16) $
です。帯の立体角は全体の半分ですが、双極子に垂直な向きほど光が多く出ます。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[消滅演算子を別のモードの生成演算子と入れ替えるときの符号を追えますか。],back:[#sec-link(6, [#box[第6節]])、#study-ref("qs6.1")[確認問題6.1]])[
$b_1$は隣の$b_1^dagger$と組になり、$b_2^dagger |0 chevron.r$が残ります。$b_2$は$b_1^dagger$を1回通るため、#h(1.2pt)$-b_1^dagger |0 chevron.r$を残します。和を取ると
$ frac(b_2^dagger-b_1^dagger,sqrt(2))|0 chevron.r $
です。2つの状態は直交するのでノルムは1です。

もう1回作用させると、真空の係数が$(1-1) slash 2=0$になります。同じモードから電子を続けて2~個取り出せません。
]

#answer("TF", [F],kind:[初見問題],aim:[道の形が位相差にどう表れるかを計算できますか。],back:[#sec-link(7, [#box[第7節]])、#study-ref("qs7.2")[確認問題7.2]])[
往復の速さはどちらも$2a slash T$です。運動エネルギーは一定なので、往復する道の作用は$S=m(2a slash T)^2 T slash 2=2m a^2 slash T$です。動かない道では0です。

初めて逆位相になる条件は$2m a^2 slash (ℏ T)=pi$です。したがって$a=sqrt(pi ℏ T slash (2m))$です。質量が大きいほど小さなずれで位相が反転します。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[初期値から電荷の符号とエネルギーを判定できますか。],back:[#sec-link(1, [#box[第1節]])、#study-ref("qs1.2")[確認問題1.2]])[
初期値を代入すると電荷密度は$ii(2ii m A^2+2ii m A^2)=-4m A^2$です。エネルギー密度は$(4+1)m^2 A^2=5m^2 A^2$です。一様な自由場ではどちらも時間によらず一定です。

2つの係数を順に$a,b$とすると$a+b=A$、#h(1.2pt)$-a+b=2A$です。したがって$a=-A slash 2,b=3A slash 2$です。負の振動数に対応する$ee^(ii m t)$の振幅の絶対値が大きいため、電荷密度は負になります。
]

#answer("TH", [H],kind:[初見問題],aim:[有限の箱で零点エネルギーの増分を数えられますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(3, [#box[第3節]])、#study-ref("qs3.3")[確認問題3.3]])[
$bold(k)=(2pi slash L)bold(n)$とおくと、新たに入るのは整数の平方和が2の組だけです。0の成分を選ぶ方法が3~通り、残る2~成分の符号が各2~通りで、全部で12本です。

逆向きの1組には実数の振動子が2つあります。振動子は全部で12~個で、それぞれの零点エネルギーは$omega slash 2$です。したがって増分は
$ 6sqrt(m^2+2(2pi slash L)^2) $
です。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[粒子を1つ取り除くと重ね合わせの係数はどう変わりますか。],back:[#sec-link(4, [#box[第4節]])、#study-ref("qs4.2")[確認問題4.2]])[
第1~モードの粒子数が$n$なら、消滅演算子は係数$sqrt(n)$を掛けて粒子数を1つ減らします。したがって作用直後の状態は
$ (sqrt(2)|1,0 chevron.r+|0,1 chevron.r) slash sqrt(2) $
です。2つの項は直交するのでノルムの2#sym.wj;乗は$3 slash 2$です。

規格化すると分母は$sqrt(3)$になります。第1~モードに残る確率は$(sqrt(2) slash sqrt(3))^2=2 slash 3$です。
]

#answer("TJ", [J],kind:[初見問題],aim:[2つの放出先の確率と寿命を求められますか。],back:[#sec-link(5, [#box[第5節]])、#study-ref("qs5.3")[確認問題5.3]])[
自然放出率は光子エネルギーの3#sym.wj;乗と遷移双極子の大きさの2#sym.wj;乗に比例します。したがって第1の放出率は第2の$2^3 slash 2^2=2$~倍です。全放出率に占める第1の割合は$2 slash (2+1)=2 slash 3$です。

全放出率をエネルギーで表すと$3 times 2.194 times 10^(-7)=6.582 times 10^(-7)$~eVです。寿命は$ℏ$をこの値で割って$1.00 times 10^(-9)$~sです。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[真空の値を引いたあとで電荷とエネルギーを区別できますか。],back:[#sec-link(6, [#box[第6節]])、#study-ref("qs6.3")[確認問題6.3]])[
$d d^dagger=1-d^dagger d$なので、真空での値は順に$-E,-e$です。占有数を$n_b,n_d$と書くと、差し引いたあとの値は
$ E(n_b+n_d), quad e(n_d-n_b) $
です。

電荷0なら$n_b=n_d$です。各占有数は0か1なので、両方が0の真空と両方が1の対の状態だけが残ります。エネルギー固有値は$0,2E$です。
]

#answer("TL", [L],kind:[初見問題],aim:[時間を刻んだ作用の停留点はポテンシャルでどう変わりますか。],back:[#sec-link(7, [#box[第7節]])、#study-ref("qs7.2")[確認問題7.2]])[
始点の位置は順に0と$y$なので、ポテンシャルの項は後半だけに現れます。離散化した位相は
$ frac(S,ℏ)=frac(m,2ℏ epsilon)(y^2+(a-y)^2-(omega epsilon)^2 y^2) $
です。

$y$で微分して0とおくと$(2-(omega epsilon)^2)y=a$です。よって$y=4a slash 7$です。自由粒子では$omega=0$なので$y=a slash 2$です。今回の中間点は自由粒子より$a slash 14$だけ終点に近づきます。
]