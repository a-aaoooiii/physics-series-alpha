#import "/template/physics.typ": *


#ans-chapter([例題の解答])

#answer("E1-0", [波の山と波束の進み方],kind:[例題],aim:[同じ分散関係から2つの速さを求められますか。],back:[#sec-link(1, [#box[第1節]ステップ3])])[
中央の平面波では$E=sqrt(4^2+3^2)=5$~MeVです。位相$p x-E t$が一定の点を追うと、山の速さは$E slash p=5 slash 4$です。

一方、$E^2=p^2+m^2$を$p$で微分すると$2E dif E slash upright(d) p=2p$です。群速度は$p slash E=4 slash 5$となります。

同じ時間に進む距離の比は速さの比です。山は$(5 slash 4)^2$~fm、約1.56~fm進みます。山は光より速く進みますが、波束の群速度は光速を下回ります。
]

#answer("E2-0", [密度が消える初期条件],kind:[例題],aim:[密度が0の場所では流れも0でしょうか。],back:[#sec-link(2, [#box[第2節]ステップ1・4])])[
$p=m$なので、エネルギーの大きさは$E_p=sqrt(2)m$です。$ee^(-ii E_p t)$と$ee^(ii E_p t)$の係数を順に$A,B$とすると、初期条件から$A+B=1$、#h(1.2pt)$-ii E_p (A-B)=0$です。

したがって$A=B=1 slash 2$で、$phi=ee^(ii m x) cos(E_p t)$です。$phi^* partial_t phi$は実数なので、密度はいつも0です。一方、#h(1.2pt)$partial_x phi=ii m phi$より
$ j_x=frac(phi^* partial_x phi-phi partial_x phi^*,2m ii)=cos^2(E_p t) $
です。流れは初め1で、$t=pi slash (2 sqrt(2)m)$に初めて0になります。流れは場所によらないので、密度が変わらなくても連続の式と矛盾しません。
]

#answer("E3-0", [流れを変える相対位相],kind:[例題],aim:[成分の大きさが同じでも流れの向きは変わりますか。],back:[#sec-link(3, [#box[第3節]ステップ4・6])])[
上下を2~成分ずつに分けて$u=(1,0)^upright(T) slash sqrt(2)$、$w=(0,ee^(ii theta))^upright(T) slash sqrt(2)$と書きます。密度は$u^dagger u+w^dagger w=1$です。

流れ$j_i=u^dagger sigma_i w+w^dagger sigma_i u$は第1#sym.wj;項の実部の2~倍です。パウリ行列を掛けると
$ (u^dagger sigma_x w,u^dagger sigma_y w,u^dagger sigma_z w)=frac(ee^(ii theta),2)(1,-ii,0) $
なので、$bold(j)=(cos theta,sin theta,0)$です。$theta=pi slash 2$なら$y$#sym.wj;軸の正の向きに流れます。
]

#answer("E4-0", [下の成分から運動量を求める],kind:[例題],aim:[スピノルの成分比から粒子の速さを求められますか。],back:[#sec-link(4, [#box[第4節]ステップ3・4])])[
上の2~成分は$sigma_z$の固有値が$+1$なので、下と上の比は$p slash (E+m)=1 slash 3$です。両辺を2#sym.wj;乗し、$p^2=(E-m)(E+m)$を使うと
$ frac(E-m,E+m)=frac(1,9), quad 8 E=10 m $
です。よって$E slash m=5 slash 4$、$p slash m=(5 slash 4+1) slash 3=3 slash 4$で、速さは$p slash E=3 slash 5$です。

比例係数を$N$とすると、$(1+1 slash 9)N^2=2E=5m slash 2$です。正の根をとると$N=3 sqrt(m) slash 2$で、#h(1.2pt)$sqrt(E+m)$と一致します。
]

#answer("E5-0", [磁場を反転したときの最低準位],kind:[例題],aim:[磁場の向きを変えると、どちらのスピンが低くなりますか。],back:[#sec-link(5, [#box[第5節]ステップ3〜5])])[
電子では$-q bold(sigma) dot bold(B)=-e B_0 sigma_z$です。$sigma_z$の固有値を$s=plus.minus 1$とすると
$ E_s^2=m^2+e B_0 (1-s) $
となります。$s=+1$では軌道とスピンの項が打ち消し合って$E_+=m$、$s=-1$では$E_-=sqrt(m^2+2e B_0)$です。

差を有理化すると$E_--E_+=2e B_0 slash (sqrt(m^2+2e B_0)+m)$です。$e B_0 << m^2$なら分母はほぼ$2m$で、差は約$e B_0 slash m$です。低い方のスピンは磁場と逆向きです。
]

#answer("E6-0", [原点以外にも残るダーウィン項],kind:[例題],aim:[ポテンシャルの曲がり方から補正の符号を判断できますか。],back:[#sec-link(6, [#box[第6節]ステップ6・7])])[
各方向に2~回微分すると、#h(1.2pt)$partial_x^2 V=2b$、#h(1.2pt)$partial_y^2 V=4b$、#h(1.2pt)$partial_z^2 V=6b$です。和は$12b$なので、ダーウィン項は
$ frac(nabla^2 V,8m^2)=frac(3 b,2m^2) $
です。場所によらないので、規格化したどの状態で期待値をとっても同じ値です。各準位はこの分だけ上がり、準位の差は変わりません。
]