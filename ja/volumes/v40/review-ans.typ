#import "/template/physics.typ": *


#ans-chapter([初見問題の解答])

#answer("TA", [A],kind:[初見問題],aim:[測定結果に対応する固有関数を、境界条件から選べましたか。],back:[#sec-link(1, [第1節])、#sec-link(2, [第2節])、#study-ref("qs1.2")[確認問題1.2]])[
内積で微分を左に移すと、2つの内積の差は
$ chevron.l f,hat(p) g chevron.r-chevron.l hat(p) f,g chevron.r=-ii ℏ [f^* g]_0^L $
です。両端で$f$も$g$も同じ値をとるため、右辺は0です。

定数の項の運動量は0です。指数関数を微分すると運動量は$-4 pi ℏ slash L$で、規格化した固有関数の係数は$ii slash sqrt(5)$です。したがって確率は$1 slash 5$です。全体の位相を除くと、直後の状態は$ee^(-4 pi ii x slash L) slash sqrt(L)$です。
]

#answer("TB", [B],kind:[初見問題],aim:[行列を何度もかけずに、固有値だけを変えられますか。],back:[#sec-link(3, [第3節])、#sec-link(4, [第4節])、#sec-link(5, [第5節])、#study-ref("qs5.1")[確認問題5.1]])[
ブラの成分は$(1,-2 ii) slash sqrt(5)$です。列に行をかけると
$ P=frac(1,5) mat(1,-2 ii;2 ii,4) $
です。$chevron.l u|u chevron.r=1$から$P^2=P$です。

$Q=I-P$とおくと$P Q=Q P=0$、$A=2 P-Q$です。2つの固有値をそれぞれ4乗するので
$ A^4=16 P+Q=I+15 P=mat(4,-6 ii;6 ii,13) $
です。対角成分の和も$16+1$です。
]

#pagebreak(weak:true)

#answer("TC", [C],kind:[初見問題],aim:[位相が変わっても、2つの標準偏差の積は最小ですか。],back:[#sec-link(6, [第6節])、#sec-link(7, [第7節])、#study-ref("qs6.2")[確認問題6.2]])[
$hat(x)=ii ℏ dif slash (dif p)$です。$p g$を微分した結果から$p g'$を引くと$g$が残るため、交換子は$ii ℏ hat(1)$です。よって積の下限は$ℏ slash 2$になります。

$|g|^2$は平均0、分散$s^2$のガウス分布です。
$ hat(x) g=(-b-frac(ii ℏ,2 s^2)) p g $
なので位置の平均も0です。右辺の大きさの2乗を積分すると$sigma_x^2=b^2 s^2+ℏ^2 slash (4 s^2)$です。積の2乗は$b^2 s^4+ℏ^2 slash 4$で、等号は$b=0$に限ります。
]

#answer("TD", [D],kind:[初見問題],aim:[異なる時刻の位置の交換子を、初めの位置と運動量で書けましたか。],back:[#sec-link(7, [第7節])、#sec-link(8, [第8節])、#study-ref("qs8.2")[確認問題8.2]])[
$hat(H)=hat(p)^2 slash (2 m)$です。運動量は保存され、位置の時間微分は$hat(p) slash m$なので
$ hat(x)_"H" (T)=hat(x)+(T slash m) hat(p) $
です。初めの位置との交換子は$(T slash m)[hat(x),hat(p)]=ii ℏ T slash m$です。

同じ初期状態で2つの演算子の標準偏差を評価すると$d^2 >= ℏ T slash (2 m)$です。したがって$d >= sqrt(ℏ T slash (2 m))$です。根号内は長さの2乗です。
]

#pagebreak(weak:true)

#answer("TE", [E],kind:[初見問題],aim:[位置をかけたあと、各成分の大きさをそろえ直しましたか。],back:[#sec-link(9, [第9節])、#study-ref("qs9.2")[確認問題9.2]])[
$ell=sqrt(ℏ slash (m omega))$を振動子の長さとします。位置を消滅演算子と生成演算子の和で表し、各項を求めると
$ hat(x)|3 chevron.r=frac(ell,sqrt(2))(sqrt(3)|2 chevron.r+2|4 chevron.r) $
です。大きさの2乗は$7 ell^2 slash 2$です。

規格化すると、2の確率は$3 slash 7$、4の確率は$4 slash 7$です。平均は$(2 times 3+4 times 4) slash 7=22 slash 7$です。上がる項の重みの方が大きいので、平均も3を超えます。
]

#answer("TF", [F],kind:[初見問題],aim:[生成演算子をかけると、もとの数の分布はどう変わりますか。],back:[#sec-link(9, [第9節])、#sec-link(10, [第10節])、#study-ref("qs10.1")[確認問題10.1]])[
$hat(a) hat(a)^dagger=hat(N)+hat(1)$なので、大きさの2乗は$2+1=3$、大きさは$sqrt(3)$です。

1になるのは、もとの0の成分に生成演算子がかかったときだけです。この項にかかる係数は$sqrt(1)=1$です。もとの0の確率は$ee^(-2)$なので、新しい1の確率は$ee^(-2) slash 3$です。

新しい状態には0の成分がありません。どの有限の複素数$beta$でも$ee^(-|beta|^2)>0$なので、コヒーレント状態ではありません。
]

#pagebreak(weak:true)

#answer("TG", [G],kind:[初見問題],aim:[行と列のどちらに、基底への作用を書きますか。],back:[#sec-link(1, [第1節])、#sec-link(4, [第4節])、#study-ref("qs4.3")[確認問題4.3]])[
与えられた成分は第1列です。エルミート性から右上は$-ii$、対角成分の和から右下は3です。したがって
$ B=mat(2,-ii;ii,3), quad det(B-lambda I)=(2-lambda)(3-lambda)-1 $
です。これを0とおくと、固有値は$(5 plus.minus sqrt(5)) slash 2$です。

期待値は両固有値の重みつき平均で、重みは0以上、和は1です。したがって範囲は小さい固有値から大きい固有値までで、両端も含みます。重ね合わせの係数を選べば、その間のどの値もとれます。
]

#answer("TH", [H],kind:[初見問題],aim:[測定で残った2つの成分は、次の測定で強め合いますか。],back:[#sec-link(2, [第2節])、#sec-link(3, [第3節])、#sec-link(5, [第5節])、#study-ref("qs5.3")[確認問題5.3]])[
$E$への射影は$|1 chevron.r chevron.l 1|+|2 chevron.r chevron.l 2|$です。残る重みは$2 slash 6=1 slash 3$です。規格化すると
$ |phi chevron.r=frac(|1 chevron.r+ii |2 chevron.r,sqrt(2)) $
です。2つの成分の相対位相は保たれます。

ブラを作ると$-ii$は$ii$に変わるので、$chevron.l u|phi chevron.r=(1+ii^2) slash 2=0$です。条件付き確率も0です。どちらの基底成分かまで測れば、この打ち消し合いは失われます。
]

#pagebreak(weak:true)

#answer("TI", [I],kind:[初見問題],aim:[2つの波束の位置が重ならなくても、運動量の分布に干渉は現れますか。],back:[#sec-link(6, [第6節])、#study-ref("qs6.2")[確認問題6.2]])[
位置で重なる部分がないため、規格化の条件は$2 C^2=1$です。よって$C=1 slash sqrt(2)$です。第2項の積分で$y=x-d$とおくと、運動量表示は
$ chevron.l p|psi chevron.r=frac(1+ee^(-ii p d slash ℏ),sqrt(2)) g(p) $
です。絶対値を2乗すると$(1+cos(p d slash ℏ))|g(p)|^2$です。

相対位相の因子が初めて$-1$になるのは$p=pi ℏ slash d$です。位置の分布にはない干渉が、運動量の分布には現れます。
]

#answer("TJ", [J],kind:[初見問題],aim:[位置の平均が0なら、力の平均も0になりますか。],back:[#sec-link(7, [第7節])、#sec-link(8, [第8節])、#study-ref("qs7.3")[確認問題7.3]])[
$[hat(p),hat(x)]=-ii ℏ hat(1)$です。積の規則で4つの因子に順に交換子をとると
$ [hat(p),hat(H)]=-4 ii ℏ c hat(x)^3 $
です。運動量の平均の時間微分は、この交換子の期待値を$ii ℏ$で割ったものです。

初めの変化率は$-4 c (-d^3)=4 c d^3>0$です。単位はエネルギーを長さで割った力の単位です。一方、力の式に平均位置$x=0$を代入すると力は0になります。力が位置の3乗に比例するため、平均位置だけでは力の平均は決まりません。
]

#pagebreak(weak:true)

#answer("TK", [K],kind:[初見問題],aim:[2つの準位を結ぶには、何回上がる必要がありますか。],back:[#sec-link(9, [第9節])、#study-ref("qs9.3")[確認問題9.3]])[
位置を1回かけると数は1だけ変わるため、最初の行列要素は0です。2回かけると、2回とも上がる項だけが残り、
$ chevron.l 4|hat(x)^2|2 chevron.r=frac(ell^2,2) sqrt(3) sqrt(4)=sqrt(3) ell^2 $
です。

重ね合わせでも位置の平均は0です。2乗の対角成分は、1~段上がってから下がる項と、1~段下がってから上がる項を足すと$(2 n+1) ell^2 slash 2$です。非対角成分には負号がつくので
$ sigma_x^2=frac(1,2)(frac(5,2)+frac(9,2)-2 sqrt(3)) ell^2=(frac(7,2)-sqrt(3)) ell^2 $
です。
]

#answer("TL", [L],kind:[初見問題],aim:[初めの状態に戻ることと、平均位置が戻ることを区別しましたか。],back:[#sec-link(8, [第8節])、#sec-link(10, [第10節])、#study-ref("qs10.3")[確認問題10.3]])[
各準位の位相$ee^(-ii (n+1 slash 2) omega t)$から共通因子を除くと、時刻$t$の状態は$beta=(1+ii) ee^(-ii omega t)$のコヒーレント状態です。位置の平均は実部$cos(omega t)+sin(omega t)$に比例します。これが初めて1に戻るのは$omega t=pi slash 2$、つまり$t=pi slash (2 omega)$です。

このとき$beta=1-ii$です。数の基底で内積をとると、和は指数関数の級数になり、
$ chevron.l alpha|beta chevron.r=ee^(-(|alpha|^2+|beta|^2) slash 2+alpha^* beta) $
です。求める確率は$ee^(-|alpha-beta|^2)=ee^(-4)$です。運動量の平均は初めと逆符号です。
]