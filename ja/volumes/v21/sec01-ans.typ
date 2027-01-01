#import "/template/physics.typ": *

#ans-chapter([第1節　アンペールの法則の矛盾])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [同じ円の循環を、2つの面で数えると違う値になることを数値で確かめ、その理由が、2つの面で囲まれた中に電荷がたまっていくことにあると説明すること。])[
  #strong[(1)]　極板の電荷は $upright(d) Q \/ upright(d) t = I$ で増えるので、1秒あたり 2.0 C です。

  #strong[(2)]　$S_1$ を通る電流は $I = 2.0$~A です。磁場は $C$ の上で一定の大きさ $B$ で、$C$ にそった向きなので、循環は $B times 2 pi r$ です（$r = 0.10$~m）。アンペールの法則から
  $ B = (mu_0 I) / (2 pi r) = (4 pi times 10^(-7) times 2.0) / (2 pi times 0.10) = 4.0 times 10^(-6) "T" $
  です。

  #strong[(3)]　$S_2$ は導線と交わらず、極板のあいだには電流が流れていないので、$S_2$ を通る電流は0で、右辺は0です。

  #strong[(4)]　$S_1$ と $S_2$ を合わせると、左の極板を囲む閉じた面になります。電流は $S_1$ から 2.0 A 入り、$S_2$ からは出ていかないので、中の電荷は1秒あたり 2.0 C ずつ増えます。アンペールの法則が面のとり方によらない答えを出すには、$S_1$ を通る電流と $S_2$ を通る電流が等しい、つまり、閉じた面から出ていく電流が0でなければなりません。これは、閉じた面の中の電荷が変わらないときにしか成り立たず、充電中のコンデンサーでは成り立ちません。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [電荷密度が時間とともに変わる領域では、連続の式が $op("div") bold(J) != 0$ を求め、アンペールの法則と矛盾することを示すこと。])[
  連続の式から
  $ op("div") bold(J) = -(partial rho) / (partial t) = rho_0 / tau ee^(-t \/ tau) $
  で、0ではありません。いっぽう、アンペールの法則 $op("rot") bold(B) = mu_0 bold(J)$ が成り立つなら、両辺の発散をとって $op("div") bold(J) = op("div") (op("rot") bold(B)) \/ mu_0 = 0$ でなければなりません。2つは両立しません。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [球対称に流れ出す電流の大きさを、オームの法則の局所形から求め、球の電荷が指数関数で減ることと、その時間の目安 $epsilon_0 \/ sigma$ を求めること。対称性で磁場が0になることと、アンペールの法則との矛盾を言えること。])[
  #strong[(1)]　オームの法則の局所形 $bold(J) = sigma bold(E)$ から、距離 $r$ の点の電流密度の大きさは $sigma Q \/ (4 pi epsilon_0 r^2)$ で、向きは中心から外向きです。半径 $r$ の球面を通る電流の合計は
  $ 4 pi r^2 times (sigma Q) / (4 pi epsilon_0 r^2) = (sigma Q) / epsilon_0 $
  で、$r$ によりません。これが球の電荷の減る割合なので
  $ (upright(d) Q) / (upright(d) t) = -sigma / epsilon_0 Q $
  です。

  #strong[(2)]　変数を分けて $(dif Q) / Q = -sigma / epsilon_0 dif t$ とし、初めの時刻から積分すると
  $ ln(Q(t) / Q_0) = -sigma / epsilon_0 t $
  です。両辺の指数をとると
  $ Q(t) = Q_0 ee^(-t \/ tau), quad tau = epsilon_0 / sigma $
  で、電荷は時間 $tau$ ごとに $1 \/ ee$ 倍に減ります。$sigma = 1.0 times 10^(-4)$~S/m なら
  $ tau = (8.85 times 10^(-12)) / (1.0 times 10^(-4)) approx 8.9 times 10^(-8) "s" $
  です。

  #strong[(3)]　#study-ref("read-1")[解説例「球対称に流れ出す電流」]と同じく、中心を通るどの軸のまわりに回しても分布が変わらないので $bold(B) = B(r) hat(bold(r))$ で、半径 $r$ の球面にガウスの定理と $op("div") bold(B) = 0$ を使うと $bold(B) = bold(0)$、$op("rot") bold(B) = bold(0)$ です。いっぽう、$mu_0 bold(J) = mu_0 sigma Q \/ (4 pi epsilon_0 r^2) hat(bold(r))$ は $Q != 0$ なら0ではなく、どの点でも両辺が合いません。
]
]
