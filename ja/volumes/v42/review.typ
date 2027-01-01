#import "/template/physics.typ": *


#chapter(kind:"review", title:[応用問題], lead:[A〜L])

#part[問題A〜C]

#exercise("TA", [A],kind:[初見問題])[
中性原子の磁気モーメントを$hat(mu)_z=-mu_"B" sigma_z$、$mu_"B"=9.27 times 10^(-24)$~J/Tとします。$z$基底で上、下の成分が$(1,2 ii) slash sqrt(5)$の原子を、$partial B_z slash partial z=200$~T/mの磁石に通します。$+z$に曲がる割合と、入射した全原子についての磁気力の$z$成分の平均を求めてください。
]

#exercise("TB", [B],kind:[初見問題])[
$hat(H)=omega_0 hat(S)_z$、$omega_0=2 pi times 250$~rad/sとします。初めに$+y$を向くスピン$1 slash 2$を1.0~ms後に$x$軸で測ります。正の結果が出る確率を求めてください。磁場を逆にして$hat(H)$の符号を変えるとどうなりますか。
]

#exercise("TC", [C],kind:[初見問題])[
2つのスピン$1 slash 2$の$z$基底を$arrow.t arrow.t,arrow.t arrow.b,arrow.b arrow.t,arrow.b arrow.b$の順に並べます。左が粒子1です。成分$(1,2,2,-1) slash sqrt(10)$の状態で、粒子1の$x$成分が正になる確率と、その条件で粒子2の$z$成分が正になる確率を求めてください。
]

#pagebreak()
#part[問題D〜F]

各問で何を測るのかを書き出し、その測定で出る値と確率を区別して答えてください。

#exercise("TD", [D],kind:[初見問題])[
2つのスピン$1 slash 2$を$z$基底で$(3 lr(|arrow.t arrow.b chevron.r)-4 lr(|arrow.b arrow.t chevron.r)) slash 5$に用意します。合計の$S_z$と$hat(S)^2$を測ると、どの値がどの確率で出ますか。$hat(S)^2$の期待値も求めてください。
]

#exercise("TE", [E],kind:[初見問題])[
2つの角運動量$j_1=j_2=1$で、積の状態$m_1=1,m_2=0$を用意します。全体の$J$の候補を絞り、それぞれの確率を求めてください。最上端から下げて係数を作り、$J=0$が出ない理由も答えてください。
]

#exercise("TF", [F],kind:[初見問題])[
2人がスピンを測り、各自が2方向から1つを選びます。4方向の角度を同じ平面で$a=0 degree$、$alpha=90 degree$、$b=45 degree$、$beta=-45 degree$とします。結果は$plus.minus 1$で、積の平均を$E$と書きます。
$ S=E(a,b)+E(a,beta)+E(alpha,b)-E(alpha,beta) $
左の人は$a,alpha$、右の人は$b,beta$から選びます。各方向の結果が前もって決まり、相手の選択に左右されず、選択と独立に対が供給されるとき、$abs(S)<=2$を示してください。1重項の予測と比べてください。
]

#pagebreak()
#part[問題G〜I]


#exercise("TG", [G],kind:[初見問題])[
電子スピンの共鳴振動数が14.0~GHzです。$g=2.00$、$mu_"B"=9.27 times 10^(-24)$~J/T、$h=6.63 times 10^(-34)$~J·sとして静磁場の強さを求めてください。共鳴時の回る座標系で$hat(H)=omega_1 hat(S)_x$、$omega_1=2 pi times 20$~krad/sです。上から始めて、下が出る確率が初めて$1 slash 4$になる時刻を求めてください。
]

#exercise("TH", [H],kind:[初見問題])[
$+z$にそろえたスピン$1 slash 2$のビームを、$z$軸となす角が$theta$の装置に通します。正の出口だけを残し、さらに$z$軸で測ります。入射数に対して最後に$-z$に出る割合を最大にする$theta$とその割合を求めてください。$0<=theta<=pi$とします。
]

#exercise("TI", [I],kind:[初見問題])[
2つのスピン$1 slash 2$の$z$基底を$arrow.t arrow.t,arrow.t arrow.b,arrow.b arrow.t,arrow.b arrow.b$の順にとります。左が粒子1です。成分$(1,ii,ii,u) slash 2$で、$u=1$と$u=-1$のどちらにもつれがありますか。左の粒子の$y$成分の測定結果の分布で両者を区別できますか。測定を繰り返すたびに、同じ状態の対を用意します。
]

#pagebreak()
#part[問題J〜L]

#exercise("TJ", [J],kind:[初見問題])[
区別できる3粒子で$j_1=j_2=1 slash 2$、$j_3=1$とします。初めに粒子1と2を合成して、全体の$J$ごとに状態の数を求めてください。全体の$M=0$に限ると全部で何状態ですか。
]

#exercise("TK", [K],kind:[初見問題])[
$j_1=3 slash 2$と$j_2=1 slash 2$を合成した$J=2,M=1$の状態で、粒子1の$z$成分の期待値を求めてください。下げる演算子の係数$ℏ sqrt((j+m)(j-m+1))$を使って展開し、粒子2の期待値との和も確かめてください。
]

#exercise("TL", [L],kind:[初見問題])[
1重項にあるスピン$1 slash 2$の対を2人に配ります。2人の測定方向は$60 degree$をなします。1人目が正の結果を得た組に限ると、2人目が正になる確率はいくつですか。1人目が軸を反転して同じ選別をした場合と比べてください。2人目が自分の記録だけで反転に気づけるかも説明してください。
]

