#import "/template/physics.typ": *

#ans-chapter([第3節　双極子放射の場])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [ベクトルの形の放射場が横波であることを確かめ、双極子の向きと見る向きから電場を読み、ブルースター角のしくみに使えること。])[
  #strong[(1)]　$hat(bold(r)) dot hat(bold(r)) = 1$なので、$bold(E) dot hat(bold(r)) = (mu_0 \/ 4 pi r)(hat(bold(r)) dot dot.double(bold(p)) - hat(bold(r)) dot dot.double(bold(p))) = 0$です。$bold(E)$が$hat(bold(r))$に垂直なので、$abs(hat(bold(r)) times bold(E)) = abs(bold(E))$で、$abs(bold(B)) = abs(bold(E)) \/ c$です。

  #strong[(2)]　$z$軸の上では$hat(bold(r)) = bold(e)_z$、$hat(bold(r)) dot dot.double(bold(p)) = 0$なので、$bold(E) = -(mu_0 dot.double(p) \/ (4 pi r)) bold(e)_x$です。$x$軸の上では$hat(bold(r)) = bold(e)_x$なので、$hat(bold(r))(hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p)) = dot.double(p) bold(e)_x - dot.double(p) bold(e)_x = bold(0)$で、電場は0です。双極子の軸の向きには放射が出ないことと合っています。ブルースター角では、ガラスの中の電子が反射の向きに振動する（ステップ5）ので、反射の向きは軸の向きで、反射波が出ません。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [2つの向きの振動を重ねた双極子で、見る向きによって偏光が変わることを、ベクトルの形の放射場で確かめること。])[
  #strong[(1)]　成分ごとに2回微分すると、$dot.double(bold(p)) = -omega^2 p_0 (cos omega t, sin omega t, 0) = -omega^2 bold(p)$です。

  #strong[(2)]　$z$軸の上では$hat(bold(r)) = bold(e)_z$、$hat(bold(r)) dot dot.double(bold(p)) = 0$なので
  $ bold(E) = -mu_0 / (4 pi r) dot.double(bold(p)) = (mu_0 omega^2 p_0) / (4 pi r) (cos omega t_"r", sin omega t_"r", 0) $
  です。大きさは一定で、向きが$x y$平面の中を角振動数$omega$で回るので、円偏光です。

  #strong[(3)]　$x$軸の上では$hat(bold(r)) = bold(e)_x$なので、$hat(bold(r))(hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p))$は$dot.double(bold(p))$の$x$成分が打ち消され、$(0, -dot.double(p)_y, 0)$です。$bold(E) = (mu_0 omega^2 p_0 \/ 4 pi r) sin omega t_"r" thin bold(e)_y$で、いつも$y$の向きなので、直線偏光です。$x$の向きの振動は、視線にそった動きなので見えません。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [遠くで$1 \/ r$の項だけを残してよい理由を、$k r$で確かめること。])[
  $A_z = mu_0 dot(p)(t_"r") \/ (4 pi r)$は$r$と$t$だけによるので、近似をしなくても$nabla A_z = (partial A_z \/ partial r) hat(bold(r))$です。$hat(bold(r)) times bold(e)_z = -sin theta thin hat(bold(phi))$から
  $ B_phi = -(partial A_z) / (partial r) sin theta = (mu_0 sin theta) / (4 pi) ((dot(p)) / r^2 + (dot.double(p)) / (r c)) $
  です。振れ幅は$omega p_0 \/ r^2$と$omega^2 p_0 \/ (r c)$なので、比は$c \/ (omega r) = 1 \/ (k r)$です。遠くの領域（$k r >> 1$）では、$1 \/ r^2$の項はとても小さくなります。
]
]
