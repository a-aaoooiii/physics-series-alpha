#import "/template/physics.typ": *


#chapter(kind:"review", title:[応用問題], lead:[A〜L])

#part[問題A〜C]

#exercise("TA", [A],kind:[初見問題])[
自然単位系で、質量$m>0$の自由なクライン-ゴルドン場を$phi=ee^(ii (p x-E t))$とします。密度は$rho=-5 slash 3$、流れは$j_x=4 slash 3$です。$E,p$を求め、同じ枝で運動量が$p$の近くに集中した波束の群速度を答えてください。
]

#exercise("TB", [B],kind:[初見問題])[
$eta="diag"(-1,1,1,1)$、${gamma^mu,gamma^nu}=-2 eta^(mu nu) I$とします。$D=5 gamma^0-3 gamma^1-4 gamma^2$について、$D$と$D-2I$のどちらに逆行列がありますか。存在するものは逆行列も求めてください。
]

#exercise("TC", [C],kind:[初見問題])[
自然単位系で、自由粒子の質量は3、運動量は$(0,4,0)$です。ディラック表示で
$ beta="diag"(I,-I), quad alpha_i=mat(0,sigma_i;sigma_i,0), quad sigma_y=mat(0,-ii;ii,0) $
とします。上の2~成分が$(1,0)^upright(T)$の正のエネルギーの解について、下の2~成分と$j_y slash rho$を求めてください。
]

#pagebreak()
#part[問題D〜F]



#exercise("TD", [D],kind:[初見問題])[
自然単位系で、質量$m$、電荷$+e$の点粒子がディラック方程式に従います。$e>0$で、磁場は$z$#sym.wj;軸の正の向きに一定の大きさ$B$をもちます。磁場に沿う運動量は$p_z=0$で、磁場に垂直な面の運動について
$ pi_x^2+pi_y^2=(2n+1)e B, quad n=0,1,dots $
とします。$E^2=m^2+4e B$となる$n$と$sigma_z$の固有値の組をすべて求めてください。
]

#exercise("TE", [E],kind:[初見問題])[
自然単位系で、質量$m$、スピン$1 slash 2$の粒子が$V=k r^2 slash 2$の中をゆっくり動きます。$k>0$です。同じ動径波動関数をもつ$l=1$の2つの状態で、スピン軌道相互作用とダーウィン項だけによるエネルギーのずれを求めてください。$bold(L) dot bold(S)$の固有値は$j=3 slash 2$で$1 slash 2$、$j=1 slash 2$で$-1$です。
]

#exercise("TF", [F],kind:[初見問題])[
真空中で、エネルギーがどちらも1.022~MeVの光子が2~個、進行方向のなす角$theta$で交わります。自然単位系で電子の質量は0.511~MeVです。電子と陽電子を1~組作るために必要な角度の最小値を、4#sym.wj;元運動量の保存から求めてください。
]

#pagebreak()
#part[問題G〜I]


#exercise("TG", [G],kind:[初見問題])[
自然単位系で、質量$m>0$の自由なクライン-ゴルドン場を$phi=2ee^(-ii m t)-ee^(ii (p x-3m t))$とします。$p>0$を決め、$x=t=0$で$rho=ii (phi^* partial_t phi-phi partial_t phi^*) slash (2m)$を求めてください。2つの波のエネルギーの符号と比べてください。
]

#exercise("TH", [H],kind:[初見問題])[
自然単位系で、質量4の自由粒子が運動量$(0,0,-3)$をもちます。ディラック表示で
$ H=mat(4I,-3sigma_z;-3sigma_z,-4I), quad sigma_z="diag"(1,-1) $
とします。下の2~成分が$(0,1)^upright(T)$の負のエネルギーの解を求め、正の解$(0,1,0,1 slash 3)^upright(T)$との内積と、運動方向のスピン成分を答えてください。
]

#exercise("TI", [I],kind:[初見問題])[
自然単位系で、電荷$q$の粒子の自由な平面波$u ee^(ii (p x-E t))$を考えます。初めはポテンシャルがともに0です。$Lambda=a x-b t$を使い、$bold(A)'=bold(A)+nabla Lambda$、$(A^0)'=A^0-partial_t Lambda$とします。変換後の位相から$p',E'$を読み取り、$p'-q A'_x$と$E'-q (A^0)'$を求めてください。
]

#pagebreak()
#part[問題J〜L]

#exercise("TJ", [J],kind:[初見問題])[
自然単位系で、自由粒子の正のエネルギーを$E=m+epsilon$とします。ディラック表示の上下の成分は$epsilon phi=(bold(sigma) dot bold(p)) chi$、$(2m+epsilon)chi=(bold(sigma) dot bold(p)) phi$を満たします。$p << m$で$chi$を消し、$epsilon$を$p^4$まで求めてください。$p=m slash 5$での補正と先頭の項の比を、符号を付けて百分率で答えてください。
]

#exercise("TK", [K],kind:[初見問題])[
自然単位系で、静止した電子の負のエネルギーの解が$psi=(0,0,1,ii)^upright(T) ee^(ii m t) slash sqrt(2)$です。ディラック表示で
$ gamma^2=mat(0,sigma_y;-sigma_y,0), quad sigma_y=mat(0,-ii;ii,0) $
とし、$psi_"c"=ii gamma^2 psi^*$を求めてください。エネルギー、電荷、密度を答えてください。電子の電荷は$-e$です。
]

#exercise("TL", [L],kind:[初見問題])[
電子と陽電子が対消滅し、正の$x$#sym.wj;方向に1.20~MeV、負の$x$#sym.wj;方向に0.30~MeVの光子が出ました。自然単位系で、衝突前の系の不変質量と重心の速さを求めてください。重心系で光子1~個の波長は何~fmですか。$ℏ c=197.3$~#box[MeV·fm]とします。
]

