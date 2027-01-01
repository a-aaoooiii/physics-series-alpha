#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[曲率の2つの測定値から圧力を取り出せますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs2.1")[確認問題2.1]])[
静止系では$T_(0 0)=rho$、$T=-rho+3p$です。時間成分とトレースを順に使うと
$ kappa rho=R_(0 0)+R slash 2=12 b, quad kappa (rho-3p)=R=6 b $
です。差をとると$3 kappa p=6 b$なので、$rho=12 b slash kappa$、$p=2 b slash kappa$です。

比は$p slash rho=1 slash 6$です。放射だけならこの比は$1 slash 3$で、$R=0$のはずです。
]

#answer("TB", [B],kind:[初見問題],aim:[2つの時計の比較から、光源の位置を推定できますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs4.1")[確認問題4.1]])[
$f(r)=1-r_"s" slash r$とします。山と山の間の座標時間は変わらず、各時計の固有時間はその$sqrt(f)$#sym.wj;倍です。振動数は周期の逆数なので
$ frac(1,2)=sqrt(frac(f(r_"e"),3 slash 4)) $
です。したがって$f(r_"e")=3 slash 16$で、光源は$r_"e"=16 r_"s" slash 13$にあります。

動径方向で$dif s^2=0$とおくと、外向きの解は$dif r slash upright(d) t=c f(r)$です。放出時の座標速度は$3 c slash 16$です。光源のそばで測る光速は$c$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[真空の波動方程式を満たす成分から偏りを読み取れますか。],back:[#sec-link(5, [#box[第5節]])、#sec-link(6, [#box[第6節]])、#study-ref("qs6.1")[確認問題6.1]])[
発散に現れるのは$x$と$y$による微分だけで、どちらも0です。トレースも0なので$h=overline(h)=0$で、ずれの各成分は変換前後で同じです。

波動演算子を作用させると係数は$omega^2 slash c^2-k^2$です。これが0なので、振動数は$c k slash (2 pi)=50$~Hzです。$times$の偏りだけがあり、$theta=45°$では$sin 2 theta=1$なので、$Delta L slash L=b slash 2$です。
]

#answer("TD", [D],kind:[初見問題],aim:[片腕の変化と2つの腕の長さの差を区別できますか。],back:[#sec-link(6, [#box[第6節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.3")[確認問題7.3]])[
各腕の変化は$plus.minus h_+ L slash 2$なので、差は$h_+ L$です。$L=3000$~mで割ると$h_+=2.0 times 10^(-21)$です。$x$の腕は$3.0 times 10^(-18)$~m伸び、$y$の腕は同じだけ縮みます。

往復の光路差は腕の長さの差の2~倍です。位相差の変化は
$ abs(Delta phi)=frac(2 pi,lambda) times 2 h_+ L approx 7.5 times 10^(-11) "rad" $
です。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[スペクトル線から放出時の宇宙の年齢と密度を求められますか。],back:[#sec-link(8, [#box[第8節]])、#sec-link(9, [#box[第9節]])、#study-ref("qs8.3")[確認問題8.3]])[
波長比は$1+z=1200 slash 400=3$なので、放出時のスケール因子は今の$1 slash 3$です。

放射の密度は$a^(-4)$に比例するので、放出時は$3^4=81$~倍です。膨張率の2~乗が密度に比例するので、膨張率は9~倍です。放射だけなら$a$は$sqrt(t)$に比例し、年齢の比は$(1 slash 3)^2=1 slash 9$になります。
]

#answer("TF", [F],kind:[初見問題],aim:[振動数が分かると、連星の放射の強さをどう比べられますか。],back:[#sec-link(7, [#box[第7節]])、#study-ref("qs7.2")[確認問題7.2]])[
重力波の振動数は$Omega slash pi$なので、$Omega$も8~倍です。ケプラーの法則から$Omega^2 a^3$は一定で、間隔は$8^(-2 slash 3)=1 slash 4$~倍になります。

振幅は距離と質量が同じなら$a^2 Omega^2$に比例し、$8^2 slash 4^2=4$~倍です。電力は$8^6 slash 4^4=1024$~倍です。振幅の増え方だけでは電力の増え方は分かりません。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[流体が動いて見えるときも、トレースから同じ曲率が求まりますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs1.2")[確認問題1.2]])[
$gamma=5 slash 4$なので、完全流体の式から
$ T^(0 x)=(rho+p) gamma^2 v=frac(4,3) rho times frac(25,16) times frac(3,5)=frac(5,4) rho $
です。時間の添字を下げると符号が反転します。$g_(0 x)=0$なので、$R_(0 x)=8 pi G T_(0 x)=-10 pi G rho$です。

トレースはどの系でも$-rho+3p=0$です。したがって$R=0$で、流体の静止系と同じです。
]

#answer("TH", [H],kind:[初見問題],aim:[潮汐力を測って地平線の大きさと質量を推定できますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs4.3")[確認問題4.3]])[
間隔を$l$とすると、動径方向の相対加速度は$2 G M l slash r^3$です。地平線では$2 G M=c^2 r_"s"$なので、測定値を$alpha$として
$ r_"s"=c sqrt(l slash alpha)=3.00 times 10^6 "m" $
です。ここから$M=c^2 r_"s" slash (2 G) approx 2.02 times 10^33$~kgを得ます。太陽の約$1.01 times 10^3$~倍です。地平線が大きいほど、そこでの潮汐力は弱くなります。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[線形化した式の係数とポアソン方程式の係数はどうつながりますか。],back:[#sec-link(2, [#box[第2節]])、#sec-link(5, [#box[第5節]])、#study-ref("qs5.3")[確認問題5.3]])[
時間微分は消え、3つの2~階微分がそれぞれ$-2q$です。$T_(0 0)=rho c^2$を使うと
$ -6 q=-2 kappa rho c^2, quad rho=frac(3 q c^2,8 pi G) $
です。

トレースを元に戻すと$h_(0 0)=overline(h)_(0 0) slash 2$なので、$Phi=-c^2 overline(h)_(0 0) slash 4$です。よって$nabla^2 Phi=3 q c^2 slash 2=4 pi G rho$となります。
]

#answer("TJ", [J],kind:[初見問題],aim:[波動方程式を満たせば、どんな振幅でもローレンツゲージになりますか。],back:[#sec-link(5, [#box[第5節]])、#sec-link(6, [#box[第6節]])、#study-ref("qs6.2")[確認問題6.2]])[
$partial_t^2 u=partial_z^2 u=-u$なので、$square u=0$です。ここまでは$d$を決められません。

発散のうち0とは限らないのは$partial_z (d u)=d sin(t-z)$です。すべての時刻で0にするには$d=0$が必要です。このときトレースは0で、横方向の$+$の偏りが$h_+=2 b u$だけ残ります。間隔の変化率は$x$#sym.wj;方向で$b u$、$y$#sym.wj;方向で$-b u$です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[干渉計を回すと、同じ波のどの成分を測れますか。],back:[#sec-link(6, [#box[第6節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs6.2")[確認問題6.2]])[
第1の腕の角度を$theta$とすると、直交する腕では変化の符号が逆です。差の変化は
$ D=L(h_+ cos 2 theta+h_times sin 2 theta) $
です。0~度と45~度を入れると、それぞれ$L h_+$と$L h_times$が残ります。

$L=4000$~mで割ると$h_+=2.0 times 10^(-21)$、$h_times=-1.0 times 10^(-21)$です。90~度では腕の順が逆になるので、$D=-8.0 times 10^(-18)$~mです。
]

#answer("TL", [L],kind:[初見問題],aim:[赤方偏移と今の膨張率から、放出時の臨界密度を求められますか。],back:[#sec-link(8, [#box[第8節]])、#sec-link(9, [#box[第9節]])、#study-ref("qs9.2")[確認問題9.2]])[
$1+z=4$なので、放出時のスケール因子は今の$1 slash 4$です。物質の密度は$4^3=64$~倍で、平らな宇宙では$H^2$が密度に比例します。よって$H=8 H_0$です。

$H_0=70000 slash (3.09 times 10^22) space "s"^(-1)$なので、$H approx 1.81 times 10^(-17) space "s"^(-1)$です。臨界密度は
$ rho_"c"=frac(3 H^2,8 pi G) approx 5.9 times 10^(-25) space "kg/m"^3 $
です。空間が平らなので、この値は放出時の物質の密度にも等しくなります。
]