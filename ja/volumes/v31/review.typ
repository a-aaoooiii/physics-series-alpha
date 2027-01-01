#import "/template/physics.typ": *


#chapter(kind:"review", title:[応用問題], lead:[A〜L])

#part[問題A〜C]
#set par(leading:1.3em, spacing:1.2em)

#exercise("TA", [A],kind:[初見問題])[
1種類の正電荷が一様に流れています。実験室で$J^mu=(13,5,0,0)$~A/m²です。電荷とともに動く系の速度と、その系での電荷密度を求めてください。$c=3.0 times 10^8$~m/sとします。
]

#exercise("TB", [B],kind:[初見問題])[
$A^mu=(-frac(d y,c),0,a z t,0)$で$a,d$は定数です。ローレンツゲージの条件を満たすか調べ、$F^(0 2)$、$F^(2 3)$と、電場、磁場を求めてください。
]

#exercise("TC", [C],kind:[初見問題])[
ある領域で$E_z=a t$、$B_y=b x$、ほかの成分は0です。$a,b$は定数です。共変形のマクスウェル方程式から4元電流を求め、双対テンソルの発散が0になることを確かめてください。
]

#block(breakable:false)[
  #text(fill:c.sub)[適用条件]
  #for i in range(3) {v(13pt); line(length:100%,stroke:0.5pt+c.line)}
]

#pagebreak()
#part[問題D〜F]
#set par(leading:1.3em, spacing:1.2em)



#exercise("TD", [D],kind:[初見問題])[
正の点電荷が$x$軸上を$+x$向きに等速で進み、原点を通る瞬間に$(0,d,0)$で$E_y=5E_0$、$c B_z=4E_0$を測りました。$d,E_0>0$です。電荷の速さと、この事象で電荷の静止系から見た電場と磁場を求めてください。
]

#exercise("TE", [E],kind:[初見問題])[
電荷$q$の非相対論的な粒子に対し、$phi=-a x$、$bold(A)=bold(0)$とします。定数$a$とゲージ関数$chi=-a x t$を使って変換した後のポテンシャルと、変換による$L$と$p_x$の変化を求め、加速度を比べてください。
]

#exercise("TF", [F],kind:[初見問題])[
真空中で$phi=0$、$bold(A)=(0,u(x,t),0)$とし、電荷も電流もありません。電磁場のラグランジアン密度を$u_t,u_x$で書き、場の方程式と、波が伝わる速さを求めてください。
]

#block(breakable:false)[
  #text(fill:c.sub)[適用条件]
  #for i in range(3) {v(13pt); line(length:100%,stroke:0.5pt+c.line)}
]

#pagebreak()
#part[問題G〜I]
#set par(leading:1.3em, spacing:1.2em)


#exercise("TG", [G],kind:[初見問題])[
電磁場テンソルの上三角で0でない成分は$F^(0 1)=a x t$だけです。$a$は定数です。4元電流を求め、$x>0$で$a>0$のときに電荷密度が増える理由を、電流の流れから説明してください。
]

#exercise("TH", [H],kind:[初見問題])[
$A^mu=(-frac(2a t,c),2b x,0,0)$で$a,b$は定数です。電磁場テンソルを求めてください。さらに、このポテンシャルを0から作るゲージ関数を1つ挙げ、ローレンツゲージになる条件を求めてください。
]

#exercise("TI", [I],kind:[初見問題])[
$bold(E)=c b(0,0,5)$、$bold(B)=b(0,-3,0)$です。$b>0$です。$x$軸に沿って動く系で磁場が消えるように速度を決め、その系の電場を求めてください。
]

#block(breakable:false)[
  #text(fill:c.sub)[適用条件]
  #for i in range(3) {v(13pt); line(length:100%,stroke:0.5pt+c.line)}
]

#pagebreak()
#part[問題J〜L]
#set par(leading:1.3em, spacing:1.2em)

#exercise("TJ", [J],kind:[初見問題])[
点電荷が$x$軸上を$+x$向きに$0.60c$で等速運動し、時刻0に原点を通ります。この瞬間に$x=-d$に届く光が出た時刻と位置を求めてください。$d>0$です。遅延ポテンシャルの分母に現れる長さ$R-frac(bold(R) dot bold(V),c)$も求めてください。$bold(R)$は光が出た位置から観測点までの変位です。
]

#exercise("TK", [K],kind:[初見問題])[
質量$m$、電荷$q>0$の粒子が$phi=0$、$bold(A)=(0,B x,0)$の中を運動します。$B>0$です。原点での初速度は$(0,0.80c,0)$です。相対論的なラグランジアンを使い、初めて$v_y=0$になるときの$x$と$v_x$を求めてください。
]

#exercise("TL", [L],kind:[初見問題])[
$phi=0$、$bold(A)=(0,0,u(x,t))$とし、電荷密度は0、電流密度は$(0,0,j(x,t))$です。電磁場のラグランジアン密度から$u$の方程式を導いてください。$j$が定数で場が静的なら、$B_y$は$x$とともにどう変わりますか。
]

