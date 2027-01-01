#import "/template/physics.typ": *

#ans-chapter([第6節　ガウス分布])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [スターリングの公式の精度を、小さな$n$で確かめられること。])[
  #strong[(1)]　$sqrt(10 pi) approx 5.605$、$5^5 = 3125$、$upright(e)^(-5) approx 0.006738$なので
  $ sqrt(2 pi times 5) times 5^5 times upright(e)^(-5) approx 5.605 times 3125 times 0.006738 approx 118.0 $
  です。$120$より1.7%ほど小さいだけです。

  #strong[(2)]　$20 ln 20 - 20 approx 59.91 - 20 = 39.91$で、正しい値42.34より2.4小さくなります。$(1 slash 2) ln (40 pi) approx 2.42$を足すと42.33で、ほとんど一致します。$n = 20$ではまだ最後の項を無視できませんが、$n$が大きくなるほど、$n ln n - n$に比べて無視できるようになります。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [ガウス積分をパラメータで微分して新しい積分を求め、ガウス分布の分散を確かめられること。], back: [入口テスト4(1)、第10巻第7節のガウス積分])[
  #strong[(1)]　左辺を$a$で微分すると、積分の中では$upright(e)^(-a x^2)$を$a$で微分して$-x^2 upright(e)^(-a x^2)$になります。右辺は$sqrt(pi) times (-1 slash 2) a^(-3 slash 2)$なので
  $ -integral_(-infinity)^infinity x^2 upright(e)^(-a x^2) dif x = -sqrt(pi) / (2 a^(3 slash 2)) $
  で、両辺の符号を変えれば求める式です。

  #strong[(2)]　$y = x - mu$とおくと、分散は
  $ chevron.l y^2 chevron.r = 1 / sqrt(2 pi sigma^2) integral_(-infinity)^infinity y^2 upright(e)^(-y^2 slash (2 sigma^2)) dif y $
  です。(1)で$a = 1 slash (2 sigma^2)$とおくと、積分は
  $ sqrt(pi) / 2 (2 sigma^2)^(3 slash 2) = sqrt(2 pi) sigma^3 $
  なので、$chevron.l y^2 chevron.r = sqrt(2 pi) sigma^3 slash (sqrt(2 pi) sigma) = sigma^2$です。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [ガウス近似とスターリングの公式で二項分布の値を見積もり、$plus.minus 2 sigma$の確率を使えること。], back: [第4節ステップ1の二項分布])[
  #strong[(1)]　期待値は$N p = 200$、標準偏差は$sqrt(N p q) = sqrt(100) = 10$です。ガウス近似では
  $ P(200) approx 1 / sqrt(2 pi times 100) = 1 / (10 sqrt(2 pi)) approx 0.0399 $
  です。

  #strong[(2)]　$binom(400, 200) = 400! slash (200!)^2$の階乗に、スターリングの公式を使います。$n^n upright(e)^(-n)$の部分は
  $ (400^400 upright(e)^(-400)) / (200^200 upright(e)^(-200))^2 = 400^400 / 200^400 = 2^400 $
  で、$2^400$で割ると打ち消し合います。残るのは$sqrt(2 pi n)$の部分で
  $ sqrt(2 pi times 400) / (sqrt(2 pi times 200))^2 = sqrt(800 pi) / (400 pi) = 1 / sqrt(200 pi) approx 0.0399 $
  です。(1)と同じ値です。

  #strong[(3)]　180~回から220~回は、期待値から$plus.minus 2 sigma$の範囲なので、およそ0.95です。
]
]
