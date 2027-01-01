#import "/template/physics.typ": *

#ans-chapter([第3節　角運動量の固有値])

#answer("s3.1", [3.1], aim: [昇降演算子の交換子を計算し、$l = 1$の角運動量の行列を作って、交換関係と大きさの2~乗を行列で確かめられること。], back: [第3節ステップ1・6、#study-ref("read-3")[解説例「$l = 1$の角運動量の行列」]])[
  #strong[(1)]　1次の性質で分けると、$[hat(L)_x, hat(L)_x] = [hat(L)_y, hat(L)_y] = 0$なので
  $ [hat(L)_+, hat(L)_-] = [hat(L)_x + ii hat(L)_y, hat(L)_x - ii hat(L)_y] = -ii [hat(L)_x, hat(L)_y] + ii [hat(L)_y, hat(L)_x] = -ii (ii ℏ hat(L)_z) + ii (-ii ℏ hat(L)_z) = 2 ℏ hat(L)_z $
  です。

  #strong[(2)]　$m=1,0,-1$の順に基底を並べると、$hat(L)_+$の行列の$(1,2)$成分と$(2,3)$成分は$sqrt(2) ℏ$で、ほかは0です。$hat(L)_-$はその転置です。したがって
  $ L_y = 1 / (2 ii) (L_+ - L_-) = ℏ / (sqrt(2) ii) mat(0, 1, 0; -1, 0, 1; 0, -1, 0) = (ii ℏ) / sqrt(2) mat(0, -1, 0; 1, 0, -1; 0, 1, 0) $
  です。$a = ii slash sqrt(2)$とおき、単位のない固有値を$mu$として、$det(L_y slash ℏ - mu I)$を1~行目で展開すると
  $ -mu (mu^2 + a^2) + a (-a mu) = -mu^3 - 2 a^2 mu = -mu^3 + mu $
  です（$a^2 = -1 slash 2$）。これが0になるのは$mu = 1, 0, -1$なので、固有値は$ℏ$、$0$、$-ℏ$です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　行列の積を計算すると
  $ L_x L_y = (ii ℏ^2) / 2 mat(1, 0, -1; 0, 0, 0; 1, 0, -1), quad L_y L_x = (ii ℏ^2) / 2 mat(-1, 0, -1; 0, 0, 0; 1, 0, 1) $
  で、差は対角に$ii ℏ^2$、$0$、$-ii ℏ^2$が並ぶ行列、つまり$ii ℏ L_z$です。また、$L_x^2$と$L_y^2$は
  $ L_x^2 = ℏ^2 / 2 mat(1, 0, 1; 0, 2, 0; 1, 0, 1), quad L_y^2 = ℏ^2 / 2 mat(1, 0, -1; 0, 2, 0; -1, 0, 1) $
  で、足すと対角に$ℏ^2$、$2 ℏ^2$、$ℏ^2$が並びます。$L_z^2$の対角は$ℏ^2$、$0$、$ℏ^2$なので、和は$2 ℏ^2 I$です。
  ]
]

#answer("s3.2", [3.2], aim: [昇降演算子で$x$成分と$y$成分の期待値と2~乗の期待値を求め、不確定性関係の等号の条件と、ベクトルの模型の角を説明できること。], back: [第2節ステップ3の不確定性関係、第3節ステップ6])[
  #strong[(1)]　$hat(L)_x = (hat(L)_+ + hat(L)_-) slash 2$で、$hat(L)_plus.minus |l, m chevron.r$は$|l, m plus.minus 1 chevron.r$に比例し、$|l, m chevron.r$と直交するので、$chevron.l L_x chevron.r = 0$です。2~乗では、$m$を変えない項$hat(L)_+ hat(L)_- + hat(L)_- hat(L)_+$だけが残り
  $ chevron.l L_x^2 chevron.r = 1 / 4 chevron.l hat(L)_+ hat(L)_- + hat(L)_- hat(L)_+ chevron.r = 1 / 4 times 2 (l (l + 1) - m^2) ℏ^2 = ℏ^2 / 2 (l (l + 1) - m^2) $
  です（ステップ2の2~つの式の和は$2 (hat(L)^2 - hat(L)_z^2)$）。$hat(L)_y^2 = -(hat(L)_+ - hat(L)_-)^2 slash 4$で、$m$を変えない項は$(hat(L)_+ hat(L)_- + hat(L)_- hat(L)_+) slash 4$なので、同じ値です。

  #strong[(2)]　期待値が0なので、$sigma_(L_x) = sigma_(L_y) = sqrt(chevron.l L_x^2 chevron.r)$で
  $ sigma_(L_x) sigma_(L_y) = ℏ^2 / 2 (l (l + 1) - m^2), quad ℏ / 2 |chevron.l L_z chevron.r| = ℏ^2 / 2 |m| $
  です。差は$(ℏ^2 slash 2)(l (l + 1) - m^2 - |m|) = (ℏ^2 slash 2)(l - |m|)(l + |m| + 1)$で、$|m| <= l$なので0以上です。等号は$|m| = l$のときです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　上端$m=l$で$cos theta=l slash sqrt(l(l+1))=sqrt(l slash (l+1))$です。$l = 1$では$cos theta = 1 slash sqrt(2)$で$theta = 45 degree$、$l = 100$では$cos theta = 100 slash sqrt(10100) approx 0.9950$で$theta approx 5.7 degree$です。$l$が大きいほど、角運動量は$z$軸の向きにそろっていきます。
  ]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [昇降演算子の係数を計算してはしごの端を確かめ、$l = 1 slash 2$の状態の和と差を使って$x$成分の固有値を求められること。], back: [第3節ステップ5・6の端の条件と係数])[
  #strong[(1)]　$ℏ sqrt((l - m)(l + m + 1))$に$l = 3 slash 2$を入れると、$m = -3 slash 2$で$sqrt(3 times 1) ℏ = sqrt(3) ℏ$、$m = -1 slash 2$で$sqrt(2 times 2) ℏ = 2 ℏ$、$m = 1 slash 2$で$sqrt(1 times 3) ℏ = sqrt(3) ℏ$です。

  #strong[(2)]　係数をかけ合わせて
  $ (hat(L)_+)^3 |3 slash 2, -3 slash 2 chevron.r = sqrt(3) ℏ times 2 ℏ times sqrt(3) ℏ |3 slash 2, 3 slash 2 chevron.r = 6 ℏ^3 |3 slash 2, 3 slash 2 chevron.r $
  です。もう1回$hat(L)_+$をかけるとき、$m = 3 slash 2$での係数は$ℏ sqrt((3 slash 2 - 3 slash 2)(3 slash 2 + 3 slash 2 + 1)) = 0$です。したがって$(hat(L)_+)^4 |3 slash 2, -3 slash 2 chevron.r = 0$で、$m = 3 slash 2$がはしごのいちばん上です。

  #strong[(3)]　$u$は上端、$v$は下端なので、$hat(L)_+ u=hat(L)_- v=0$です。下端から上げるときの係数は
  $ ℏ sqrt((1 / 2 + 1 / 2)(1 / 2 - 1 / 2 + 1)) = ℏ $
  です。下げるときも同じ係数です。$hat(L)_x=(hat(L)_++hat(L)_-) slash 2$から
  $ hat(L)_x u=frac(ℏ,2) v, quad hat(L)_x v=frac(ℏ,2) u $
  です。両式を足すと$u+v$の固有値は$ℏ slash 2$、引くと$u-v$の固有値は$-ℏ slash 2$です。
]
]
