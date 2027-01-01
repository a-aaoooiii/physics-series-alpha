#import "/template/physics.typ": *

#ans-chapter([第5節　電磁場の運動量])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [動く2つの電荷のあいだのクーロン力と磁場の力を数値で求め、磁場の力がクーロン力の $v_1 v_2 \/ c^2$ 倍であることと、電荷1は磁場の力を受けず、力の和が0にならないことを確かめること。])[
  #strong[(1)]
  $ (q_1 q_2) / (4 pi epsilon_0 ell^2) = 8.99 times 10^9 times (1.0 times 10^(-6))^2 / (0.10)^2 approx 0.90 "N" $
  です。

  #strong[(2)]　ステップ1から
  $ (mu_0 q_1 q_2 v_1 v_2) / (4 pi ell^2) = 1.0 times 10^(-7) times ((1.0 times 10^(-6))^2 times (1.0 times 10^3)^2) / (0.10)^2 = 1.0 times 10^(-11) "N" $
  です。(1) との比は $1.0 times 10^(-11) \/ 0.899 approx 1.1 times 10^(-11)$ です。いっぽう
  $ (v_1 v_2) / c^2 = (1.0 times 10^3)^2 / (3.00 times 10^8)^2 approx 1.1 times 10^(-11) $
  で、一致します。式で見ると、比は $mu_0 epsilon_0 v_1 v_2 = v_1 v_2 \/ c^2$ です。電荷1の位置では電荷2の磁場が0なので（ステップ1）、電荷1が受ける磁場の力は0です。

  2つの電荷が受ける力の和は0でなく、$x$ の向きに $1.0 times 10^(-11)$~N です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [コンデンサーの場の運動量を数値で求め、放電でそれが物体に移ったときの速さを見積もること。])[
  #strong[(1)]
  $ E = Q / (epsilon_0 A) = (1.0 times 10^(-7)) / (8.85 times 10^(-12) times 1.0 times 10^(-2)) approx 1.1 times 10^6 "V/m" $
  です。極板のあいだの場の運動量の大きさは
  $ Q B d = 1.0 times 10^(-7) times 1.0 times 1.0 times 10^(-3) = 1.0 times 10^(-10) "kg·m/s" $
  です（$epsilon_0 E B A d$ で計算しても同じです）。

  #strong[(2)]　設問の仮定から、この運動量がすべて質量 $0.010$~kg の物体に移るので、速さは
  $ (1.0 times 10^(-10)) / 0.010 = 1.0 times 10^(-8) "m/s" $
  です。とても小さな値です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [同軸ケーブルの導体のあいだの場の運動量を積分で求め、送る仕事率と $V I ell \/ c^2$ で結ばれていることを示すこと。])[
  #strong[(1)]　内側の導体の長さあたりの電荷を $lambda$ とします。軸からの距離が $s$（$a<s<b$）の点では、電場は外向きに $lambda \/ (2 pi epsilon_0 s)$、磁場は内側の導体を囲む向きに $mu_0 I \/ (2 pi s)$ で、$epsilon_0 bold(E) times bold(B)$ はケーブルにそって負荷へ向かう向きに、大きさ
  $ epsilon_0 times lambda / (2 pi epsilon_0 s) times (mu_0 I) / (2 pi s) = (mu_0 lambda I) / (4 pi^2 s^2) $
  です。長さ $ell$ の部分で、半径 $s$、幅 $dif s$ の筒の体積 $2 pi s ell dif s$ をかけて積分すると
  $ integral_a^b (mu_0 lambda I) / (4 pi^2 s^2) times 2 pi s ell dif s = (mu_0 lambda I ell) / (2 pi) ln b / a $
  です。$V = (lambda \/ (2 pi epsilon_0)) ln (b \/ a)$ から $(lambda \/ (2 pi)) ln (b \/ a) = epsilon_0 V$ なので、これは
  $ mu_0 epsilon_0 V I ell = (V I ell) / c^2 $
  です。

  #strong[(2)]
  $ (V I ell) / c^2 = (1.0 times 10^2 times 2.0 times 1.0) / (3.0 times 10^8)^2 approx 2.2 times 10^(-15) "kg·m/s" $
  です（長さ 1.0 m の部分）。なお、深追い注意で述べた隠れた運動量との打ち消し合いは、この回路では起こりません。

  電池から負荷へエネルギーが移っていくので、相対論では、回路全体がそれに見合う運動量をもちます。それがちょうど、この場の運動量です。
]
]
