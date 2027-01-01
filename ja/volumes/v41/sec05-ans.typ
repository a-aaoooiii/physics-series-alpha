#import "/template/physics.typ": *

#ans-chapter([第5節　中心力と動径方程式])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [中心力のハミルトニアンと$hat(L)_z$の交換を微分の形で確かめ、$u = r R$の書きかえと、原点の近くの解のふるまいを導けること。], back: [#study-ref("qin1")[入口テスト1]のラプラシアン、第5節ステップ4])[
  #strong[(1)]　ステップ1の$hat(H)$は3~つの項からできています。距離の項は$r$だけを微分するので、$phi$の微分と順番を入れかえられます（偏微分の順番は入れかえられる）。$hat(L)^2 slash (2 m r^2)$は、$1 slash r^2$が$phi$によらず、$hat(L)^2$が$hat(L)_z$と交換する（第2節）ので、$hat(L)_z$と交換します。$V(r)$も$phi$によらないので、$partial slash partial phi$と交換します。したがって$[hat(H), hat(L)_z] = 0$です。

  #strong[(2)]　$R = u slash r$を微分すると$R' = u' slash r - u slash r^2$なので、$r^2 R' = r u' - u$です。もう1回微分すると
  $ (r^2 R')' = u' + r u'' - u' = r u'' $
  で、$r^2$で割ると$(1 slash r^2)(r^2 R')' = u'' slash r$です。

  #strong[(3)]　$V$が原点で$1 slash r^2$より弱いとします。原点の近くでは遠心力ポテンシャルがいちばん大きいので、$u'' approx l (l + 1) u slash r^2$です。$u = r^s$を入れると、$s (s - 1) r^(s - 2) = l (l + 1) r^(s - 2)$なので
  $ s^2 - s - l (l + 1) = (s - l - 1)(s + l) = 0 $
  で、$s = l + 1$または$s = -l$です。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [球の井戸の$l = 0$の状態を規格化し、$l = 1$の条件$tan x = x$の解の位置をグラフで説明して、準位の順番と状態の数を数えられること。], back: [第5節ステップ5・6の壁での条件])[
  #strong[(1)]　$u = A sin (pi r slash a)$で、$integral_0^a |u|^2 dif r = A^2 a slash 2 = 1$から$A = sqrt(2 slash a)$です。したがって
  $ R(r) = sqrt(2 / a) (sin (pi r slash a)) / r $
  です。角度の部分$Y_(0 0) = 1 slash sqrt(4 pi)$をかけると、$psi = sin (pi r slash a) slash (r sqrt(2 pi a))$です。

  #strong[(2)]　$tan 4.493 approx 4.485$で、ほぼ等しくなります（ここでは$tan x$の傾きが約21と大きいので、$x$を0.0004ずらすだけで値が0.008変わります。より正確には$x approx 4.4934$です）。$pi < x < 3 pi slash 2$では、$tan x$は0から増え、$x = 3 pi slash 2$に近づくと限りなく大きくなります。直線$y = x$はこの範囲で3.1〜4.7の値なので、$tan x$がその値に追いつくのは、$tan x$が急に大きくなりはじめる$3 pi slash 2$の少し手前です。

  #strong[(3)]　低い順に、$l = 0$の$9.87$（1~つ）、$l = 1$の$20.2$（3~つ）、$l = 2$の$5.763^2 approx 33.2$（5~つ）、$l = 0$の2~番目の$(2 pi)^2 approx 39.5$（1~つ）です（$ℏ^2 slash (2 m a^2)$を単位）。状態の数の合計は$1 + 3 + 5 + 1 = 10$です。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [球の井戸のエネルギーを数値で求め、エネルギーの差と、井戸の大きさによる変わり方を見積もれること。], back: [#study-ref("read-5")[解説例「原子核の中の中性子」]のエネルギーの単位])[
  #strong[(1)]　$l = 2$のいちばん低い状態と、$l = 0$の2~番目は
  $ 33.2 times 0.83 "MeV" approx 27.6 "MeV", quad 39.5 times 0.83 "MeV" approx 32.8 "MeV" $
  です。

  #strong[(2)]　$(20.2 - 9.87) times 0.83 approx 8.6$~MeVです。

  #strong[(3)]　エネルギーは$ℏ^2 slash (2 m a^2)$に比例するので、$a$が2~倍なら$1 slash 4$~倍の約2.1~MeVです。小さい原子核ほど、準位の間隔は広くなります。
]
]
