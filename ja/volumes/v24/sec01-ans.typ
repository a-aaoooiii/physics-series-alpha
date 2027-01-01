#import "/template/physics.typ": *

#ans-chapter([第1節　反射と屈折の法則])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [反射の法則とスネルの法則で角を求め（角そのものは比例しない）、物質の中の波長と、境目にそって山が並ぶ間隔が両側でそろうことを確かめること。])[
  #strong[(1)]　屈折角は入射角の $1 \/ 1.50$ 倍にはなりません。反射角は入射角と同じ $60 degree$ です。屈折角 $theta_2$ は、スネルの法則から
  $ sin theta_2 = (1.00 times sin 60 degree) / 1.50 = 0.866 / 1.50 approx 0.577 $
  なので、$theta_2 approx 35.3 degree$ です。入射角の $1 \/ 1.50$ 倍の $60 degree \/ 1.50 = 40 degree$ とは違います。比例するのは、角そのものではなく $sin theta$ です。

  #strong[(2)]　ガラスの中の波長は $lambda_0 \/ n = 600 \/ 1.50 = 400$~nm です。

  #strong[(3)]　入射波の山は、境目の上に $lambda_1 \/ sin theta_1 = 600 \/ 0.866 approx 693$~nm の間隔で並びます。屈折波の山は $lambda_2 \/ sin theta_2 = 400 \/ 0.577 approx 693$~nm の間隔で並び、等しくなります。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [2つの面で続けてスネルの法則を使い、出てくる光の向きと、道すじのずれを図形から求めること。])[
  #strong[(1)]　板の中の屈折角を $theta'$ とします。入る面では $sin theta = n sin theta'$ です。2つの面は平行なので、板の中の光は、出る面にも角 $theta'$ で当たります。出る面で、出ていく光が法線となす角を $theta''$ とすると、$n sin theta' = sin theta''$ です。2つの式から $sin theta'' = sin theta$ で、$theta'' = theta$ です。出る面の法線は入る面の法線と平行なので、出てくる光は入る前の光と平行です。

  #strong[(2)]　板の中で光が進む長さは $d \/ cos theta'$ です。入る前の向きと板の中の向きの角は $theta - theta'$ なので、板の中を進むあいだに、入る前の道すじを延ばした直線から離れる距離は
  $ s = d / (cos theta') sin(theta - theta') $
  で、出たあとは平行に進むので、これが2本の直線の距離です。$theta = 45 degree$、$n = 1.50$ では $sin theta' = 0.707 \/ 1.50 approx 0.471$、$theta' approx 28.1 degree$ なので
  $ s = (1.0 times sin 16.9 degree) / (cos 28.1 degree) approx (1.0 times 0.290) / 0.882 approx 0.33 "cm" $
  です。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [かかる時間が最小になる条件を微分で求め、スネルの法則と同じ式になることを確かめること。])[
  #strong[(1)]　A から P までの距離は $sqrt(x^2 + a^2)$、P から B までは $sqrt((D - x)^2 + b^2)$ です。速さは $c \/ n_1$ と $c \/ n_2$ なので
  $ T(x) = n_1 / c sqrt(x^2 + a^2) + n_2 / c sqrt((D - x)^2 + b^2) $
  です。

  #strong[(2)]　$x$ で微分すると
  $ T'(x) = n_1 / c x / sqrt(x^2 + a^2) - n_2 / c (D - x) / sqrt((D - x)^2 + b^2) $
  です。$0<x<D$ では、AP と法線（$z$ 軸）のなす角を $theta_1$、PB と法線のなす角を $theta_2$ とすると
  $ sin theta_1 = x / sqrt(x^2 + a^2), quad sin theta_2 = (D - x) / sqrt((D - x)^2 + b^2) $
  なので、$T'(x) = 0$ は
  $ n_1 sin theta_1 = n_2 sin theta_2 $
  で、スネルの法則です。もう1回微分すると
  $ T''(x) = n_1 / c a^2 / (x^2 + a^2)^(3 \/ 2) + n_2 / c b^2 / ((D - x)^2 + b^2)^(3 \/ 2) > 0 $
  なので、$T'(x)$ は $x$ とともに単調に大きくなります。また
  $ T'(0) = - n_2 / c D / sqrt(D^2 + b^2) < 0, quad T'(D) = n_1 / c D / sqrt(D^2 + a^2) > 0 $
  なので、$T'(x) = 0$ となる $x$ は 0 と $D$ のあいだにただ1つあり、そこで $T$ は最小です。
]
]
