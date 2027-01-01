#import "/template/physics.typ": *

#ans-chapter([第3節　電場の計算])

#answer("s3.1", [3.1], aim: [曲がった線電荷を角度で表して小さな部分に分け、対称性で打ち消し合う成分を見分けてから、残る成分を積分すること。])[
  弧の上の点を、$x$ 軸から測った角 $alpha$（$0 <= alpha <= pi$）で $bold(r)' = a (cos alpha, sin alpha, 0)$ と表します。角が $dif alpha$ だけ変わるあいだの弧の長さは $a dif alpha$ で、その電荷は $lambda a dif alpha$ です。

  原点では $bold(r) - bold(r)' = -bold(r)'$ で、その大きさは $a$ です。小さな部分の電場は
  $ dif bold(E) = (lambda a dif alpha) / (4 pi epsilon_0 a^3) (-a cos alpha, -a sin alpha, 0) = -lambda / (4 pi epsilon_0 a) (cos alpha, sin alpha, 0) dif alpha $
  です。$alpha$ と $pi - alpha$ の部分を組にすると、$cos alpha$ の符号が逆なので $x$ 成分は打ち消し合い、実際に $integral_0^pi cos alpha dif alpha = 0$ です。$y$ 成分は
  $ E_y = -lambda / (4 pi epsilon_0 a) integral_0^pi sin alpha dif alpha = -lambda / (4 pi epsilon_0 a) times 2 = -lambda / (2 pi epsilon_0 a) $
  です。電場は $y$ の負の向き、つまり弧から遠ざかる向きで、大きさは $lambda \/ (2 pi epsilon_0 a)$ です。

  この大きさは、無限に長い直線から距離 $a$ の点の電場と同じです。弧の真ん中 $(0, a)$ で円に接する直線 $y = a$ と比べます。

  原点から見て、$y$ 軸から角 $beta$ と $beta + dif beta$ のあいだの向きにある部分は、弧では長さ $a dif beta$、距離 $a$、直線では長さ $a dif beta \/ cos^2 beta$、距離 $a \/ cos beta$ です（ステップ2と同じ置きかえ）。

  どちらも電場の大きさは $lambda dif beta \/ (4 pi epsilon_0 a)$ で、向きも同じです。弧も直線も $-90 degree < beta < 90 degree$ の向きをちょうど覆うので、合計が一致します。
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [線の延長の上では、どの部分の電場も同じ向きを向き、打ち消し合わないことを見て、大きさをそのまま積分すること。遠くの極限で点電荷に戻ることを確かめること。])[
  #strong[(1)]　点 $x'$ にある長さ $dif x'$ の部分（電荷 $lambda dif x'$）から、点 $x = L + d$ までの距離は $L + d - x'$ です。どの部分の電場も、線から遠ざかる $x$ の正の向き（$lambda > 0$ のとき）なので、大きさをそのまま足し合わせます。
  $ E_x = lambda / (4 pi epsilon_0) integral_0^L (dif x') / (L + d - x')^2 $
  $1 \/ (L + d - x')$ を $x'$ で微分すると $1 \/ (L + d - x')^2$ なので
  $ E_x = lambda / (4 pi epsilon_0) [1 / (L + d - x')]_0^L = lambda / (4 pi epsilon_0) (1 / d - 1 / (L + d)) = (lambda L) / (4 pi epsilon_0 d (L + d)) $
  です。

  #strong[(2)]　$d$ が $L$ よりずっと大きいと、$L + d approx d$ なので $E_x approx lambda L \/ (4 pi epsilon_0 d^2)$ です。$lambda L$ は線の全電荷なので、点電荷の電場に近づきます。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [球面の一部を、軸のまわりの細い円輪に分けてステップ4の式を使うこと。どの円輪も中心から同じ距離にあることを使って、積分を簡単にすること。])[
  半球の殻を、中心から見て $z$ 軸からの角が $theta$ と $theta + dif theta$ のあいだにある細い円輪に分けます。円輪の半径は $R sin theta$、幅は $R dif theta$ なので、面積は $2 pi R sin theta times R dif theta$、電荷は
  $ dif Q = sigma times 2 pi R^2 sin theta dif theta $
  です。円輪は中心から高さ $R cos theta$ にあり、どの部分も中心から距離 $R$ にあります。

  ステップ4のとおり、円輪の電場のうち軸に垂直な成分は打ち消し合います。軸の向きの成分は、大きさが $dif Q \/ (4 pi epsilon_0 R^2)$ の $cos theta$ 倍で、円輪から遠ざかる下向きなので
  $ E_z = -integral_0^(pi\/2) (sigma 2 pi R^2 sin theta cos theta) / (4 pi epsilon_0 R^2) dif theta = -sigma / (2 epsilon_0) integral_0^(pi\/2) sin theta cos theta dif theta $
  です。$sin theta cos theta = (1 \/ 2) sin 2 theta$ を使うと、積分は $1 \/ 2$ なので、$E_z = -sigma \/ (4 epsilon_0)$ です。電場は下向き（半球から遠ざかる向き）で、大きさは $sigma \/ (4 epsilon_0)$ です。

  半径 $R$ が答えに入らないのは、殻の面積が $R^2$ に比例して増え、1つ1つの部分の電場が $R^2$ に反比例して弱まり、打ち消し合うからです。
]
]

#block(breakable:false)[
#answer("s3.4", [3.4], aim: [距離によらない理由を、1つの円すいが切り取る部分の電荷が作る電場と、平面に当たる円すいの集まりに分けて説明すること。])[
  細い円すいが切り取った部分の電荷が作る電場は、距離によりません。「よくある誤解」で確かめたとおりです。平面と円板で違うのは、面に当たる円すいの集まりです。

  無限に広い平面には、どれだけ遠ざかっても平面の側のすべての円すいが当たります。円板では、すぐ近くならほとんどの円すいが当たって平面の値に近く、遠ざかると円板を見込む円すいが細くなって減ります。
]
]
