#import "/template/physics.typ": *

#ans-chapter([第7節　磁場の強さ H])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [対称性のある問題で $bold(H)$ を自由な電流だけから求め、物質の中で $bold(B)$ と $bold(M)$ に直すこと。反磁性体の磁化が磁場を弱める向きであることを確かめること。])[
  #strong[(1)]　導線の電流に右ねじを合わせます。ねじが進む向きを電流の向きにしたとき、回す向きの単位ベクトルを $bold(e)_phi$ と書きます。対称性から $bold(H)$ は軸を囲む向きで、大きさは $s$ だけで決まります。半径 $s$ の円で $bold(H)$ の循環をとると、中（$s < a$）では円の中の自由な電流が $I s^2 \/ a^2$ なので $H = I s \/ (2 pi a^2)$、外（$s > a$）では $H = I \/ (2 pi s)$ です。$bold(B)$ は、中で $mu_0 (1 + chi_upright(m)) I s \/ (2 pi a^2)$、外で $mu_0 I \/ (2 pi s)$ です。表面で $H$ は連続ですが、$B$ は内側と外側で値が違います。

  #strong[(2)]　中の磁化は $bold(M) = chi_upright(m) bold(H) = -9.7 times 10^(-6) times I s \/ (2 pi a^2) bold(e)_phi$ で、$bold(H)$ と逆向きです。銅の磁化は磁場をわずかに弱めます（反磁性）。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [自由な電流のない磁化の問題を、分極の問題の答えの置きかえで解き、形によって中の $bold(H)$ と $bold(B)$ が変わることを確かめること。])[
  #strong[(1)]　$-bold(P) \/ (2 epsilon_0)$ を置きかえて、$bold(H) = -bold(M) \/ 2$ です。$bold(B) = mu_0 (bold(H) + bold(M)) = mu_0 bold(M) \/ 2$ です。

  #strong[(2)]　面に垂直な向きに一様に分極した板の中の電場は $-bold(P) \/ epsilon_0$ だったので、$bold(H) = -bold(M)$ です。$bold(B) = mu_0 (bold(H) + bold(M)) = bold(0)$ です。板の外でも $bold(B) = bold(0)$ で、$bold(B)$ の法線成分は板の面でつながっています。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [鉄心の中の磁化を求め、鉄心の表面の磁化電流がコイルの電流と同じ向きに回り、全体として電流が $mu_upright(r)$ 倍になったのと同じになることを説明すること。])[
  #strong[(1)]　巻き線の電流は内側で $+z$ 向きです。右ねじの関係から、$bold(H)$ は $+z$ 側から見て反時計回りです。この向きの単位ベクトルを $bold(e)_phi$ と書きます。$H=N I \/ (2 pi s)$ なので、磁化は $bold(M)=M bold(e)_phi$ で、大きさは
  $ M = chi_upright(m) H = (mu_upright(r) - 1) (N I) / (2 pi s) $
  です。

  #strong[(2)]　$bold(M)$ は、直線電流の外の磁場と同じく、軸からの距離に反比例して軸のまわりを回る場なので、回転は0で、鉄心の中に磁化電流はありません。表面の $bold(K)_upright(b) = bold(M) times hat(bold(n))$ は、内側の側面（外向きの法線 $-bold(e)_s$）で $M bold(e)_phi times (-bold(e)_s) = M bold(e)_z$、外側の側面（法線 $bold(e)_s$）で $-M bold(e)_z$ です。各面を1周する線を横切る電流の大きさは $M$ に円周 $2 pi s$ をかけた $(mu_upright(r) - 1) N I$ です。

  上面では $M bold(e)_s$（軸から離れる向き）、下面では $-M bold(e)_s$（軸に近づく向き）です。こうして内側を上り、上面を外へ進み、外側を下り、下面を内へ戻ります。巻き線の電流と同じ回り方です。導線の電流 $N I$ に同じ向きの $(mu_upright(r) - 1) N I$ が加わって $mu_upright(r) N I$ になるので、磁場は鉄心がないときの $mu_upright(r)$ 倍になります。
]
]
