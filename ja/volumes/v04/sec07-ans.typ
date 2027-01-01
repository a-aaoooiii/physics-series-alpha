#import "/template/physics.typ": *

#ans-chapter([第7節　全微分と連鎖律])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [偏微分を計算して全微分を作り、2つの量のずれを合わせた変化を見積もること。本当の変化との差が、小さな量の積の程度であることを見ること。])[
  #strong[(1)]　$H$ を定数とみて $partial V \/ partial r = 2 pi r H$、$r$ を定数とみて $partial V \/ partial H = pi r^2$ です。$r = 3.0$~cm、$H = 10.0$~cm では、$partial V \/ partial r = 60 pi$~cm²、$partial V \/ partial H = 9 pi$~cm² です。

  #strong[(2)]　全微分は $dif V = 60 pi dif r + 9 pi dif H$ です。$Delta r = 0.1$~cm、$Delta H = 0.2$~cm なので、体積の増加は
  $ Delta V approx 60 pi times 0.1 + 9 pi times 0.2 = 6 pi + 1.8 pi = 7.8 pi approx 24.5 space "cm"^3 $
  と見積もれます。実際の増加は
  $ pi (3.1^2 times 10.2 - 3.0^2 times 10.0) = pi (98.022 - 90) = 8.022 pi approx 25.2 space "cm"^3 $
  で、見積もりとの差は $0.222 pi approx 0.7$~cm³ です。実際の増加を展開すると
  $ pi (2 r H Delta r + r^2 Delta H + H (Delta r)^2 + 2 r Delta r Delta H + (Delta r)^2 Delta H) $
  で、はじめの2項が全微分による見積もりです。残りの $pi (0.1 + 0.12 + 0.002) = 0.222 pi$ が差で、小さな量どうしの積の項です（図7.2の角の部分にあたります）。差は、全体の増加の 3% ほどです。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [全微分を、もとの量で割って相対的なずれの式にすること。各変数を1つずつ変えたときの変化を足し合わせること。])[
  #strong[(1)]　$partial K \/ partial m = v^2 \/ 2$、$partial K \/ partial v = m v$ なので、全微分と、その両辺を $K = m v^2 \/ 2$ で割った式は
  $ dif K = v^2 / 2 dif m + m v dif v, quad (dif K) / K = (dif m) / m + 2 (dif v) / v $
  です。

  #strong[(2)]　$Delta m \/ m = 0.01$、$Delta v \/ v = -0.02$ なので、1次の部分で見積もると
  $ (Delta K) / K approx (Delta m) / m + 2 (Delta v) / v = 0.01 + 2 times (-0.02) = -0.03 $
  で、約 3% 小さく求まります。実際には、求めた $K$ は本当の値の
  $ 1.01 times 0.98^2 = 1.01 times 0.9604 approx 0.970 $
  倍で、ずれは $-3.0$% です。見積もりとほぼ同じです。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [連鎖律で、動く点の上での変わる速さを計算すること。変わる速さが0になる動き方の意味を読むこと。])[
  #strong[(1)]　点 $(60, 40)$ では $partial h \/ partial x = -0.12$、$partial h \/ partial y = -0.16$ なので
  $ (dif h) / (dif t) = (-0.12) times 0.4 + (-0.16) times (-0.3) = -0.048 + 0.048 = 0 $
  です。この瞬間、高さは変わりません。この人は、等高線に沿う向きに歩いています。

  #strong[(2)]　$partial U \/ partial x = k_1 x$、$partial U \/ partial y = k_2 y$、$dif x \/ upright(d) t = -R omega sin omega t$、$dif y \/ upright(d) t = R omega cos omega t$ なので
  $ (dif U) / (dif t) = k_1 R cos omega t times (-R omega sin omega t) + k_2 R sin omega t times R omega cos omega t = (k_2 - k_1) R^2 omega sin omega t cos omega t $
  です。$k_1 = k_2$ なら0です。このとき $U = (1 \/ 2) k_1 (x^2 + y^2)$ は、原点からの距離の2乗だけで決まり、円の上では $x^2 + y^2 = R^2$ がいつも同じなので、$U = (1 \/ 2) k_1 R^2$ のまま変わりません。
]
]

#block(breakable:false)[
#answer("s7.4", [7.4], aim: [変数を取りかえたときの連鎖律を使い、直接計算した結果と比べること。])[
  #strong[(1)]　$partial f \/ partial x = 2 x$、$partial f \/ partial y = -2 y$ です。$partial x \/ partial r = cos theta$、$partial y \/ partial r = sin theta$ なので
  $ (partial F) / (partial r) = 2 x cos theta - 2 y sin theta = 2 r cos^2 theta - 2 r sin^2 theta = 2 r cos 2 theta $
  です。$partial x \/ partial theta = -r sin theta$、$partial y \/ partial theta = r cos theta$ なので
  $ (partial F) / (partial theta) = 2 x (-r sin theta) - 2 y (r cos theta) = -4 r^2 sin theta cos theta = -2 r^2 sin 2 theta $
  です（$2 sin theta cos theta = sin 2 theta$）。

  #strong[(2)]　$cos 2 theta = cos^2 theta - sin^2 theta$ を使うと
  $ F = r^2 cos^2 theta - r^2 sin^2 theta = r^2 cos 2 theta $
  です。$partial F \/ partial r = 2 r cos 2 theta$、$partial F \/ partial theta = -2 r^2 sin 2 theta$ で、(1) と一致します。
]
]
