#import "/template/physics.typ": *

#ans-chapter([第7節　導体中の電磁波])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [よい導体の条件 $sigma >> epsilon omega$ を確かめてから表皮の深さを計算し、振動数が低いほど電磁波が深く入ることを、使い道に結びつけること。])[
  #strong[(1)]　$epsilon = 80 epsilon_0 approx 7.1 times 10^(-10)$~F/m です。10 kHz（$omega = 6.28 times 10^4$~rad/s）では
  $ sigma / (epsilon omega) = 4.0 / (7.1 times 10^(-10) times 6.28 times 10^4) approx 9.0 times 10^4 $
  で、1 MHz ではその100分の1の約 900 です。どちらも1よりずっと大きいので、よい導体とみなせます。

  #strong[(2)]　10 kHz では
  $ delta = sqrt(2 / (4 pi times 10^(-7) times 4.0 times 6.28 times 10^4)) approx sqrt(6.3) approx 2.5 "m" $
  です。$delta$ は $1 \/ sqrt(omega)$ に比例するので、1 MHz では $2.5 \/ sqrt(100) = 0.25$~m です。

  #strong[(3)]　海水の中では、電波は深さ $delta$ ごとに振幅が $1 \/ ee$ 倍に減ります。1~MHzでは深さ1~mで振幅は約2%に下がります。振動数を低くするほど $delta$ が大きくなり、深いところまで届くので、海の中にもぐった潜水艦との通信には、とても低い振動数（数 kHz から数十 kHz）の電波が使われます。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [磁場が電場より周期の8分の1遅れることを時間に直し、よい導体の中では、磁場のエネルギーが電場のエネルギーよりずっと大きいことを、インピーダンスの小ささから確かめること。])[
  #strong[(1)]　ステップ4 の式の係数 $sqrt(2) ee^(ii pi \/ 4) \/ (mu omega delta)$ の偏角は $pi \/ 4$ なので、磁場の強さは、電場より位相が $pi \/ 4$、つまり周期 $T = 1 \/ f$ の8分の1だけ遅れて最大になります。1 GHz では
  $ T / 8 = 1 / (8 times 1.0 times 10^9 "Hz") = 1.25 times 10^(-10) "s" $
  です。電場と磁場の強さの振幅の比は、係数の大きさから $abs(tilde(bold(E))) \/ abs(tilde(bold(H))) = mu omega delta \/ sqrt(2) = sqrt(mu omega \/ sigma)$ で、(2) で使います。

  #strong[(2)]　銅の 1 GHz では、磁場のエネルギーのほうがずっと大きくなります。時間平均は、どちらも振幅の2乗の半分なので、比は振幅の比で決まります。
  $ (chevron.l mu abs(bold(H))^2 chevron.r) / (chevron.l epsilon abs(bold(E))^2 chevron.r) = mu / epsilon abs(tilde(bold(H)))^2 / abs(tilde(bold(E)))^2 = mu / epsilon sigma / (mu omega) = sigma / (epsilon omega) $
  です。銅の 1 GHz では、この比は約 $10^9$ になります。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [銅の表皮の深さとインピーダンスの実部を計算し、金属で反射されずに熱になる割合を見積もること。])[
  #strong[(1)]　$delta=1 \/ sqrt(pi mu_0 sigma f)$ に数値を入れると、$delta approx 0.065 \/ sqrt(10^10) = 6.5 times 10^(-7)$~m、つまり $0.65$~μm です。
  $ op("Re") Z = (mu_0 omega delta) / 2 = (4 pi times 10^(-7) times 2 pi times 10^10 times 6.5 times 10^(-7)) / 2 approx 0.0257 thin Omega $
  です。

  #strong[(2)]　$1 - R approx 4 op("Re") Z \/ Z_0 = 4 times 0.0257 \/ 377 approx 2.7 times 10^(-4)$ です。10 GHz のマイクロ波の 99.97% ほどが反射され、熱になるのは 0.03% ほどです。
]
]
