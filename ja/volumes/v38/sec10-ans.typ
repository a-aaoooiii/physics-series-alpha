#import "/template/physics.typ": *

#ans-chapter([第10節　運動量表示と波束])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [ガウス型の波束の運動量表示を計算し、運動量の広がりが演算子で求めたものと一致することを確かめられること。], back: [#study-ref("qin4")[入口テスト4]のガウス関数の変換])[
  #strong[(1)]　$ee^(-a x^2)$の変換で$a = 1 slash (4 sigma^2)$とおくと、$ee^(-x^2 slash (4 sigma^2))$の変換は$sqrt(4 pi sigma^2) ee^(-sigma^2 k^2)$です。$ee^(ii k_0 x)$をかけると変換は$k_0$だけずれるので
  $ tilde(psi)(k) = (2 pi sigma^2)^(-1 slash 4) dot 2 sqrt(pi) sigma ee^(-sigma^2 (k - k_0)^2) = (8 pi sigma^2)^(1 slash 4) ee^(-sigma^2 (k - k_0)^2) $
  です（$(2 pi sigma^2)^(-1 slash 4) dot 2 sqrt(pi) sigma = (16 pi^2 sigma^4 slash (2 pi sigma^2))^(1 slash 4)$）。

  #strong[(2)]　$|tilde(psi)|^2 = (8 pi sigma^2)^(1 slash 2) ee^(-2 sigma^2 (k - k_0)^2)$で、ガウス積分から
  $ integral_(-infinity)^infinity |tilde(psi)|^2 (dif k) / (2 pi) = sqrt(8 pi sigma^2) sqrt(pi / (2 sigma^2)) 1 / (2 pi) = 1 $
  です。分布の対称軸は$k = k_0$なので、期待値は$chevron.l k chevron.r = k_0$です。また、$ee^(-2 sigma^2 (k - k_0)^2)$を$ee^(-(k - k_0)^2 slash (2 sigma_k^2))$と書くと、標準偏差は$sigma_k = 1 slash (2 sigma)$です。

  #strong[(3)]　$p = ℏ k$なので、$sigma_p = ℏ sigma_k = ℏ slash (2 sigma)$です。確認問題9.1(3)で演算子から求めた$sigma_p = ℏ slash (2 sigma)$と同じです。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [波束が広がり始める時間$t_0$と、長い時間での広がり方$sigma_p t slash m$を使って、広がりを見積もれること。])[
  #strong[(1)]　電子では
  $ t_0 = (2 m sigma^2) / ℏ = (2 times 9.11 times 10^(-31) times (1.0 times 10^(-9))^2) / (1.055 times 10^(-34)) "s" approx 1.7 times 10^(-14) "s" $
  です。$t = 10 t_0$では$sigma_t = sigma sqrt(1 + 100) approx 10 sigma$で、約10~nmです。

  #strong[(2)]　$t_0$は質量に比例するので、$1.67 times 10^(-27) slash (9.11 times 10^(-31)) approx 1.8 times 10^3$~倍です。

  #strong[(3)]　速さのばらつきは$sigma_p slash m = ℏ slash (2 m sigma) approx 5.8 times 10^4$~m/sなので、幅が1.0~µmになるのは$t approx (1.0 times 10^(-6)) slash (5.8 times 10^4)$~s $approx 1.7 times 10^(-11)$~sです。これは$t_0$の約$10^3$~倍なので、$t >> t_0$の形を使ってよいことが確かめられます。
]
]

#answer("s10.3", [10.3], aim: [エーレンフェストの定理を使い、期待値が古典的に動く場合と、動かない場合を区別できること。], back: [第9節ステップ6の期待値、第10節ステップ6の力の平均])[
  #strong[(1)]　$-upright(d) V slash upright(d) x = -m omega^2 x$なので、$upright(d) chevron.l p chevron.r slash upright(d) t = -m omega^2 chevron.l x chevron.r$です。$chevron.l p chevron.r = m upright(d) chevron.l x chevron.r slash upright(d) t$をもう1回微分して
  $ m (dif^2 chevron.l x chevron.r) / (dif t^2) = -m omega^2 chevron.l x chevron.r, quad (dif^2 chevron.l x chevron.r) / (dif t^2) = -omega^2 chevron.l x chevron.r $
  です。$chevron.l x chevron.r$は、角振動数$omega$の単振動をします。

  #strong[(2)]　力は$-m g$で一定なので、$upright(d)^2 chevron.l x chevron.r slash upright(d) t^2 = -g$です。$chevron.l x chevron.r$は、古典的な粒子と同じ等加速度運動（下向きの加速度$g$）をします。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　山の確率から
  $ chevron.l x^3 chevron.r = 3 / 4 a^3 + 1 / 4 (-a)^3 = a^3 / 2, quad chevron.l x chevron.r = 3 / 4 a - 1 / 4 a = a / 2, quad chevron.l x chevron.r^3 = a^3 / 8 $
  です。力は$F = -4 lambda x^3$なので、$upright(d) chevron.l p chevron.r slash upright(d) t = -4 lambda chevron.l x^3 chevron.r = -2 lambda a^3$です。一方、平均の位置$a slash 2$にいる古典的な粒子の力は$-4 lambda (a slash 2)^3 = -lambda a^3 slash 2$で、4~倍も違います。

  力が$x$の1次式でないと、$chevron.l F(x) chevron.r != F(chevron.l x chevron.r)$となり、期待値は古典的な運動からずれます。
  ]
]
