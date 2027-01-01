#import "/template/physics.typ": *

#ans-chapter([第1節　スピン])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [回る電荷の磁気モーメントを計算してボーア磁子とくらべ、角運動量の量子数とビームの数の関係を使えること。], back: [#study-ref("qin4")[入口テスト4]の磁気モーメント、第1節ステップ2・4])[
  #strong[(1)]　ステップ1から
  $ mu = (e v r) / 2 = (1.60 times 10^(-19) times 2.2 times 10^6 times 5.3 times 10^(-11)) / 2 "A" dot "m"^2 approx 9.3 times 10^(-24) "A" dot "m"^2 $
  で、$mu_"B" = 9.27 times 10^(-24)$~J/Tとほぼ同じです（J/TとA·m²は同じ単位）。この模型では角運動量$m_e v r$が約$1.06 times 10^(-34)$~J·sで、$ℏ$にほぼ等しいからです。

  #strong[(2)]　$m_l = -2, -1, 0, 1, 2$なので、$mu_z = -mu_"B" m_l$は$2 mu_"B"$、$mu_"B"$、$0$、$-mu_"B"$、$-2 mu_"B"$の5~つで、ビームは5~本です。

  #strong[(3)]　量子数を$j$とすると、本数は$2 j + 1 = 4$なので、$j = 3 slash 2$です。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [ビームのずれを速さを変えて求め、古典的な予想が連続した帯になる理由と、水素原子の結果が示すことを説明できること。], back: [第1節ステップ3、#study-ref("read-1")[解説例「銀の原子のビームが分かれる幅」]])[
  #strong[(1)]　磁石の中にいる時間は$0.035 slash 800$~s $approx 4.4 times 10^(-5)$~sです。力の大きさを質量で割ると、加速度の大きさは$5.2 times 10^4$~m/s²です。初めの鉛直速度は0なので、変位の大きさは
  $ 1 / 2 times 5.2 times 10^4 times (4.4 times 10^(-5))^2 "m" approx 5.0 times 10^(-5) "m" $
  です。ずれは速さの2乗に反比例します。

  #strong[(2)]　磁気モーメントと$z$軸のなす角を$theta$とすると、$mu_z = mu cos theta$です。向きが球面の上で一様なら、角が$theta$と$theta + dif theta$の間に入る割合は、球面の帯の面積の割合
  $ (2 pi sin theta dif theta) / (4 pi) = 1 / 2 sin theta dif theta $
  です。$u = cos theta$とおくと$|dif u| = sin theta dif theta$なので、$u$が$u$と$u + dif u$の間に入る割合は$dif u slash 2$で、$-1 <= u <= 1$のどこでも同じです。

  したがって、$mu_z$は$-mu$から$mu$のどこにも同じ割合で入り、スクリーンには一様な帯ができます。

  #strong[(3)]　軌道角運動量が0なので、ビームを分ける磁気モーメントは、軌道の運動からではありません。2~本なので、$2 s + 1 = 2$から量子数$1 slash 2$の、軌道とは別の角運動量（電子のスピン）があることがわかります。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [スピンの2~つの準位の差をeVで求め、それに当たる光子の振動数と温度の大きさを見積もれること。], back: [第1節ステップ5・6、#study-ref("qin4")[入口テスト4]])[
  #strong[(1)]　$g mu_"B" B = 2.002 times 5.79 times 10^(-5) times 1.0$~eV $approx 1.16 times 10^(-4)$~eVです。

  #strong[(2)]　$f = (1.16 times 10^(-4)) slash (4.14 times 10^(-15))$~Hz $approx 2.8 times 10^10$~Hzで、約28~GHzのマイクロ波です。

  #strong[(3)]　$T = (1.16 times 10^(-4)) slash (8.62 times 10^(-5))$~K $approx 1.3$~Kです。室温では、熱のエネルギーのほうがずっと大きくなります。
]
]
