#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[密度と流れの符号から波束の進む向きを判断できますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs2.2")[確認問題2.2]])[
$partial_t phi=-ii E phi$、#h(1.2pt)$partial_x phi=ii p phi$です。密度と流れの式に入れると、振幅の絶対値が1なので$rho=E slash m$、$j_x=p slash m$です。よって$E=-5m slash 3$、$p=4m slash 3$です。

$E^2-p^2=m^2$を満たし、負の枝にあります。微分すると群速度は$p slash E=-4 slash 5$です。流れが正でも密度が負なので、波束は負の向きに進みます。
]

#answer("TB", [B],kind:[初見問題],aim:[時間成分と空間成分の符号を区別して逆行列を求められますか。],back:[#sec-link(3, [#box[第3節]])、#study-ref("qs3.2")[確認問題3.2]])[
異なる添字の行列は反交換するので、2#sym.wj;乗すると交差項が消えます。時間成分の2#sym.wj;乗は$I$、空間成分の2#sym.wj;乗は$-I$です。したがって$D^2=(25-9-16)I=0$です。$D$が可逆なら$D^2$も可逆になるので、$D$に逆行列はありません。

一方、$(D-2I)(D+2I)=D^2-4I=-4I$です。順序を変えても同じなので、$(D-2I)^(-1)=-(D+2I) slash 4$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[運動量が横を向いたときのスピノルと流れを求められますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs3.3")[確認問題3.3]])[
$E=sqrt(3^2+4^2)=5$です。上を$phi$、下を$chi$とすると、下の式は$8chi=4sigma_y phi$です。よって$chi=(0,ii slash 2)^upright(T)$です。

密度は$rho=1+1 slash 4=5 slash 4$です。$sigma_y chi=(1 slash 2,0)^upright(T)$なので、$j_y=phi^dagger sigma_y chi+chi^dagger sigma_y phi=1$です。比は$4 slash 5$で、$p_y slash E$と一致します。
]

#answer("TD", [D],kind:[初見問題],aim:[スピンを含めるとどの軌道が同じエネルギーになりますか。],back:[#sec-link(5, [#box[第5節]])、#study-ref("qs5.3")[確認問題5.3]])[
$sigma_z$の固有値を$s$とします。電荷は正なので、スピンの項は$-e B s$です。軌道の項と足すと
$ E^2-m^2=(2n+1-s)e B $
です。$s=+1$なら$2n=4$、$s=-1$なら$2n+2=4$です。したがって$(n,s)=(2,+1),(1,-1)$の2~組です。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[2つの補正のうち、準位を分けるのはどちらですか。],back:[#sec-link(6, [#box[第6節]])、#study-ref("qs6.2")[確認問題6.2]])[
$V'(r) slash r=k$なので、スピン軌道相互作用は$k bold(L) dot bold(S) slash (2m^2)$です。各座標で2~回微分するとそれぞれ$k$なので、ダーウィン項は$3k slash (8m^2)$です。

$k slash (8m^2)$を単位にして足すと、$j=3 slash 2$では$2+3=5$、$j=1 slash 2$では$-4+3=-1$です。前者が$3k slash (4m^2)$だけ高く、差にはスピン軌道相互作用だけが残ります。
]

#answer("TF", [F],kind:[初見問題],aim:[光子の交差角が対生成の条件をどう変えますか。],back:[#sec-link(7, [#box[第7節]])、#study-ref("qs7.2")[確認問題7.2]])[
光子1~個のエネルギーを$E$とすると、全運動量の大きさの2#sym.wj;乗は$2E^2(1+cos theta)$です。全エネルギーは$2E$なので、不変質量の2#sym.wj;乗は
$ M^2=4E^2-2E^2(1+cos theta)=2E^2(1-cos theta) $
です。$M >= 2m$が必要です。$E=2m$を入れると$cos theta <= 1 slash 2$なので、最小の角度は60#sym.wj;度です。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[正のエネルギーの波だけでも密度は負になりますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(2, [#box[第2節]])、#study-ref("qs2.2")[確認問題2.2]])[
第2の波が方程式を満たすには$p^2=(3m)^2-m^2=8m^2$が必要です。したがって$p=2sqrt(2)m$です。

原点で$phi=2-1=1$、#h(1.2pt)$partial_t phi=-2ii m+3ii m=ii m$です。よって$rho=ii (ii m+ii m) slash (2m)=-1$です。エネルギーは$m$と$3m$で、ともに正です。重ねた波の密度には2つの波の積も現れるので、それぞれの密度を足すだけでは求まりません。
]

#answer("TH", [H],kind:[初見問題],aim:[負のエネルギーの解を作り、正の解との直交を確かめられますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(4, [#box[第4節]])、#study-ref("qs4.2")[確認問題4.2]])[
負の固有値は$-sqrt(16+9)=-5$です。上の2~成分を$phi$、下を$chi$とすると、$9phi=3sigma_z chi$です。したがって解は$(0,-1 slash 3,0,1)^upright(T)$です。

正の解との内積は$-1 slash 3+1 slash 3=0$です。上下とも$sigma_z$の固有値は$-1$で、運動量は負の$z$#sym.wj;方向です。運動方向のスピン成分は$+1 slash 2$です。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[時間に依存するゲージ変換でエネルギーと運動量の組を追えますか。],back:[#sec-link(5, [#box[第5節]])、#study-ref("qs5.1")[確認問題5.1]])[
波動関数に$ee^(ii q Lambda)$を掛けると、位相は$(p+q a)x-(E+q b)t$です。したがって$p'=p+q a$、$E'=E+q b$です。

ポテンシャルは$A'_x=a$、$(A^0)'=b$です。最小結合で現れる組は$p'-q A'_x=p$、$E'-q (A^0)'=E$です。位相の変化がポテンシャルの変化と打ち消し合います。
]

#answer("TJ", [J],kind:[初見問題],aim:[下の成分を消した式から運動エネルギーの補正を取り出せますか。],back:[#sec-link(6, [#box[第6節]])、#study-ref("qs6.1")[確認問題6.1]])[
下の式を上の式に代入し、$(bold(sigma) dot bold(p))^2=p^2 I$を使うと、$2m epsilon+epsilon^2=p^2$です。まず2#sym.wj;乗の項を省くと$epsilon approx p^2 slash (2m)$です。

この近似値を2#sym.wj;乗の項だけに入れて解き直すと
$ epsilon approx frac(p^2,2m)-frac(p^4,8m^3) $
です。補正と先頭の項の比は$-p^2 slash (4m^2)$で、$p=m slash 5$なら$-1 slash 100$、つまり−1%です。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[複素位相をもつ解に荷電共役を施せますか。],back:[#sec-link(3, [#box[第3節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.3")[確認問題7.3]])[
まず複素共役をとると、時間因子は$ee^(-ii m t)$、下の2~成分の比は$1 : -ii$です。$ii sigma_y$は列$(a,b)^upright(T)$を$(b,-a)^upright(T)$に移すので
$ psi_"c"=frac(1,sqrt(2))(-ii,-1,0,0)^upright(T) ee^(-ii m t) $
です。時間因子からエネルギーは$+m$、荷電共役で電荷は$+e$です。密度は$(abs(-ii)^2+1) slash 2=1$で変わりません。
]

#answer("TL", [L],kind:[初見問題],aim:[エネルギーの異なる2~光子が運ぶ全運動量を求められますか。],back:[#sec-link(1, [#box[第1節]])、#sec-link(7, [#box[第7節]])、#study-ref("qs7.2")[確認問題7.2]])[
全エネルギーは1.50~MeV、全運動量の$x$#sym.wj;成分は0.90~MeVです。保存則から衝突前も同じです。不変質量は$sqrt(1.50^2-0.90^2)=1.20$~MeVで、重心の速さは$0.90 slash 1.50=0.60$です。

重心系では2~光子の運動量の和が0です。エネルギーは等しく、1~個あたり0.60~MeVです。波長には$h c=2pi ℏ c$を使うので、$lambda=2pi times 197.3 slash 0.60 approx 2.07 times 10^3$~fmです。
]