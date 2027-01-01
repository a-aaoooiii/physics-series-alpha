#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[基底からの差を求めてから、同じエネルギーの状態を数えましたか。],back:[#sec-link(1, [第1節])、#sec-link(8, [第8節])、#study-ref("qs1.2")[確認問題1.2]])[
箱では基底が$3 epsilon$なので、3つの正の整数の2乗和が9以下の組を数えます。3以上の整数が1つでもあれば和は11以上です。したがって
$ (1,1,1), quad (2,1,1), quad (2,2,1) $
とその並べ替えで、基底からの差が$0,3 epsilon,6 epsilon$の順に1~個、3~個、3~個、合計7~個です。

振動子では差が$N ℏ omega$です。3つの非負整数の和が$N=0,1,2$となる組は順に1~組、3~組、6~組です。最後は$(2,0,0)$と$(1,1,0)$の並べ替えが各3~組で、合計は10~個です。差がつくのは基底から$6 epsilon$の準位です。
]

#answer("TB", [B],kind:[初見問題],aim:[交換子の期待値が与える下限と実際の広がりを比べましたか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])、#study-ref("qs3.2")[確認問題3.2]])[
昇降演算子は$m$を変えるので、元の状態との内積は0です。よって両成分の平均は0です。さらに$hat(L)_x^2-hat(L)_y^2$は昇降演算子をそれぞれ2乗した和の半分で、期待値はやはり0です。

2つの分散は等しく、その和は$hat(L)^2-hat(L)_z^2$の期待値$(6-1)ℏ^2$です。したがって標準偏差の積は$5 ℏ^2 slash 2$です。一方、$[hat(L)_x,hat(L)_y]=ii ℏ hat(L)_z$から下限は
$ frac(ℏ,2) abs(chevron.l L_z chevron.r)=frac(ℏ^2,2) $
です。実際の積は下限の5~倍です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[2つの成分の位相を別々に追いましたか。],back:[#sec-link(4, [第4節])、#sec-link(10, [第10節])、#study-ref("qs10.1")[確認問題10.1]])[
$Y_(2 m)$の方位角への依存は$ee^(ii m phi)$です。状態を回すと関数の引数は$phi-alpha$になるので、係数には順に$ee^(-2 ii alpha)$と$ee^(2 ii alpha)$がかかります。直交性から、元の状態との内積は
$ frac(ee^(-2 ii alpha)+ee^(2 ii alpha),2)=cos (2 alpha) $
です。内積が初めて0になるのは$alpha=pi slash 4$です。

2つの係数の絶対値は変わりません。回転の前後とも$2 ℏ$と$-2 ℏ$が確率$1 slash 2$ずつで出ます。
]

#answer("TD", [D],kind:[初見問題],aim:[有効ポテンシャルの底と許される最低エネルギーを区別しましたか。],back:[#sec-link(5, [第5節])、#sec-link(6, [第6節])、#study-ref("qs5.1")[確認問題5.1]])[
遠心力の項を加え、$1 slash rho$について平方を完成すると
$ frac(V_"eff",E_"R")=frac(6,rho^2)-frac(2,rho)=6 (frac(1,rho)-frac(1,6))^2-frac(1,6) $
です。底は$r=6 a_0$にあり、値は$-E_"R" slash 6$です。

$n=n_r+l+1$で$n_r$は0以上なので最小の$n$は3です。$E_3=-E_"R" slash 9$と底の差は$E_"R" (1 slash 6-1 slash 9)=E_"R" slash 18 approx 0.756$~eVです。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[小さな球での確率に体積要素を含めましたか。],back:[#sec-link(7, [第7節])、#study-ref("qs7.2")[確認問題7.2]])[
角度について積分すると1です。$s=r slash a_0$、$t=b slash a_0$とおくと
$ P=integral_0^b r^2 |R|^2 dif r=frac(1,24) integral_0^t s^4 ee^(-s) dif s $
です。$0<=s<=t$で指数関数は1に近く、最低次は$t^5 slash 120$です。半径が半分なら約$1 slash 32$~倍です。半径の3乗に比例する体積と、原点近くで距離の2乗に比例する$|R|^2$から、5乗が出ます。
]

#answer("TF", [F],kind:[初見問題],aim:[準位の間隔と1つの準位の状態数を別々に追いましたか。],back:[#sec-link(9, [第9節])、#study-ref("qs9.1")[確認問題9.1]])[
$bold(A)=(0,B x,0)$を選ぶと、交換子は$[hat(p)_x,hat(p)_y-q B hat(x)]=ii ℏ q B$です。準位の間隔は$ℏ q B slash M$です。どちらも磁場に比例し、3~倍になります。

1つの準位で状態を数えるときは、試料を貫く磁束を使います。$h=2 pi ℏ$として
$ frac(q (3 B)(S slash 2),h)=frac(3,2) frac(q B S,h) $
なので、状態数は約$3 slash 2$~倍です。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[同じエネルギーの成分を足してから絶対値を2乗しましたか。],back:[#sec-link(1, [第1節])、#study-ref("qs1.1")[確認問題1.1]])[
2つの状態は量子数の2乗和がともに6です。時間がたつと同じ位相がかかります。$x=y$では2つの正弦の積が等しく、差はいつでも0です。

指定の点では、どちらの関数も$(2 slash L)^(3 slash 2) slash sqrt(2)$です。和を$sqrt(2)$で割ると振幅は$(2 slash L)^(3 slash 2)$で、確率密度は$8 slash L^3$です。単位は体積の逆数です。
]

#answer("TH", [H],kind:[初見問題],aim:[交換子から固有値を求め、回転の位相の符号を確かめましたか。],back:[#sec-link(2, [第2節])、#sec-link(10, [第10節])、#study-ref("qs2.1")[確認問題2.1]])[
$[hat(L)_z,hat(x)]=ii ℏ hat(y)$、$[hat(L)_z,hat(y)]=-ii ℏ hat(x)$から$[hat(L)_z,hat(W)]=ℏ hat(W)$です。積の規則で3つの因子から同じ項が出るので
$ [hat(L)_z,hat(W)^3]=3 ℏ hat(W)^3 $
です。

$f$は方位角によらないので$hat(L)_z f=0$です。積全体の固有値は$3 ℏ$です。状態に$ee^(-ii alpha hat(L)_z slash ℏ)$を作用させると、$alpha=pi slash 6$では$ee^(-ii pi slash 2)=-ii$~倍です。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[同じ最終状態に移る振幅を足し合わせましたか。],back:[#sec-link(3, [第3節])、#sec-link(4, [第4節])、#study-ref("qs4.3")[確認問題4.3]])[
$hat(L)_x=(hat(L)_++hat(L)_-) slash 2$です。$m=1$には下げる項だけ、$m=-1$には上げる項だけが残ります。どちらの係数も$sqrt(2) ℏ$なので
$ hat(L)_x psi=frac(ℏ,2)(1+c) Y_(1 0) $
です。打ち消し合う条件は$c=-1$です。

この差を角度で書くと$-sin theta (ee^(ii phi)+ee^(-ii phi))=-2 x slash r$に比例します。絶対値の2乗が最大になるのは$x$軸の正負の向きです。
]

#answer("TJ", [J],kind:[初見問題],aim:[動径方程式に代入する関数と、確率を求める関数を対応させましたか。],back:[#sec-link(5, [第5節])、#sec-link(6, [第6節])、#sec-link(7, [第7節])、#study-ref("qs6.2")[確認問題6.2]])[
$r>0$で割り算をすると
$ frac(u',u)=frac(4,rho)-frac(1,4), quad frac(u'',u)=frac(12,rho^2)-frac(2,rho)+frac(1,16) $
です。$1 slash rho$の項は消え、$1 slash rho^2$の係数が0となるには$l(l+1)=12$、つまり$l=3$です。定数項は$E slash E_"R"=-1 slash 16$なので$n=4$です。

動径の確率密度は$|u|^2$です。$u' slash u$は$rho=16$で正から負に変わり、密度は両端で0に近づきます。最大になるのは$r=16 a_0$です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[指定した成分をもつ状態だけを縮退の中から選びましたか。],back:[#sec-link(8, [第8節])、#study-ref("qs8.1")[確認問題8.1]])[
$E=(N+3 slash 2)ℏ omega$から$N=5$で、縮退の数は$(5+1)(5+2) slash 2=21$です。

$2 n_r+l=5$を満たす組は$(0,5),(1,3),(2,1)$です。$m=-2$には$l>=2$が必要なので、最初の2組に1つずつ、計2~個です。全体も$(2 l+1)$を足すと$11+7+3=21$です。
]

#answer("TL", [L],kind:[初見問題],aim:[ゲージを変えたときに波数と中心を両方確かめましたか。],back:[#sec-link(9, [第9節])、#study-ref("qs9.2")[確認問題9.2]])[
差は$(0,-B b,0)$なので$chi=-B b y$が使えます。波動関数に$ee^(ii q chi slash ℏ)$をかけると、波数は$k'=k-q B b slash ℏ$になります。

中心は運動エネルギーの平方の中身が0になる位置です。新しいゲージでは
$ ℏ k'-q B(x-b)=ℏ k-q B x $
です。よって中心は$x_0=ℏ k slash (q B)$のままです。$b=0$では波数も元に戻ります。
]