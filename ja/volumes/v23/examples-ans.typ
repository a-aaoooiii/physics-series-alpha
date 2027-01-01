#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E1-0", [2つ目の波の速さ],kind:[例題],aim:[時間と場所でそれぞれ2回微分し、どの項が残るか確かめましたか。],back:[#sec-link(1, [第1節])])[
満たしません。$partial^2 E_y \/ partial t^2 - c^2 partial^2 E_y \/ partial x^2$ を計算すると、第1項は微分した結果の差が0になります。第2項からは
$ A (-(c k)^2 + c^2 (2 k)^2) cos(2 k x - c k t) $
が残ります。第2項の山は速さ $c \/ 2$ でしか進みません。角振動数を $2 c k$ にすれば、2つの波はどちらも速さ $c$ で進み、上の差は常に0になります。
]

#answer("E2-0", [磁場の測定から電場を求める],kind:[例題],aim:[進む向きと外積の順序を確かめましたか。],back:[#sec-link(2, [第2節])])[
$bold(E)=-c (-bold(e)_x) times bold(B)$ です。$bold(e)_x times bold(e)_y=bold(e)_z$、$bold(e)_x times bold(e)_z=-bold(e)_y$ なので、
$ bold(E)=c (0,-B_z,B_y)=(0,-1.2,0.90) " V/m" $
です。$bold(E) times bold(B)$ の $x$ 成分は $-c (B_z^2+B_y^2)<0$ で、ほかは0です。確かに波と同じ $-x$ 向きです。
]

#pagebreak(weak:true)

#answer("E3-0", [回る電場を斜めの軸に映す],kind:[例題],aim:[複素振幅の絶対値と、実際の電場の向きを区別しましたか。],back:[#sec-link(3, [第3節])])[
原点では $E_x=3 cos(omega t)$、$E_y=-4 sin(omega t)$ です。単位は V/m です。先端は楕円を描き、$t=0$ に $+x$ 軸上から $-y$ 向きに動き始めます。
透過軸に沿う複素振幅は $(3-4ii) \/ sqrt(2)$~V/m です。その絶対値をとると、振幅は $sqrt(3^2+4^2) \/ sqrt(2)=5 \/ sqrt(2)$~V/m です。
]

#answer("E4-0", [光の一部をはね返す板],kind:[例題],aim:[吸収した光とはね返した光が板に渡す運動量を分けましたか。],back:[#sec-link(4, [第4節])])[
板が吸収する光の出力は 9 W、反射する光の出力は 3 W です。反射する分は運動量の向きが逆になるので、板が受ける力の $z$ 成分は
$ F_z=(9+2 times 3)/(3.00 times 10^8) " N" = 5.0 times 10^(-8) " N" $
です。力は $+z$ 向きです。入る光と出る光の運動量の差から求めても、分子は $12-(-3)=15$ になります。
]

#pagebreak(weak:true)

#answer("E5-0", [比透磁率が1でない物質],kind:[例題],aim:[電場と磁場の振幅の比に、物質の中の速さを使いましたか。],back:[#sec-link(5, [第5節])])[
屈折率は $n=sqrt(4 times 2.25)=3$ で、速さは $v=c \/ n=1.00 times 10^8$~m/s です。$bold(e)_y times bold(e)_z=bold(e)_x$ なので、磁場は
$ bold(B)=(bold(e)_y times bold(E))/v=6.0 times 10^(-7) bold(e)_x " T" $
です。波長は $v \/ f=(1.00 times 10^8) \/ (50 times 10^6)=2.0$~m です。
]

#answer("E7-0", [到着時刻から屈折率の傾きを読む],kind:[例題],aim:[パルスの遅れから群屈折率を求め、波長に対する傾きの符号を確かめましたか。],back:[#sec-link(7, [第7節])])[
真空では 10.0 ns かかるので、物質の中では 15.4 ns です。距離が同じなら、かかった時間の比が群屈折率 $n_"g"=15.4 \/ 10.0=1.54$ です。$n_"g"=n-lambda upright(d) n \/ upright(d) lambda$ から
$ (upright(d) n)/(upright(d) lambda)=(1.50-1.54)/500 space "nm"^(-1)=-8 times 10^(-5) space "nm"^(-1) $
です。真空波長が長くなるほど屈折率が小さくなるので、正常分散です。
]