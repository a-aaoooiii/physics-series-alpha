#import "/template/physics.typ": *

#ans-chapter([第7節　磁気双極子放射とアンテナ])

#answer("s7.1", [7.1], aim: [磁気双極子放射の場をベクトルの形で書き、電気双極子放射との対応を確かめること。])[
  #strong[(1)]　$bold(e)_z = cos theta thin hat(bold(r)) - sin theta thin hat(bold(theta))$なので、$hat(bold(r)) times hat(bold(r)) = bold(0)$、$hat(bold(r)) times hat(bold(theta)) = hat(bold(phi))$から
  $ hat(bold(r)) times bold(e)_z = -sin theta thin hat(bold(r)) times hat(bold(theta)) = -sin theta thin hat(bold(phi)) $
  です。したがって
  $ mu_0 / (4 pi r c) hat(bold(r)) times dot.double(bold(m)) = mu_0 / (4 pi r c) dot.double(m) (-sin theta thin hat(bold(phi))) = -(mu_0 dot.double(m) sin theta) / (4 pi r c) hat(bold(phi)) $
  で、ステップ3の電場と一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　ベクトル三重積$hat(bold(r)) times (hat(bold(r)) times dot.double(bold(m))) = hat(bold(r))(hat(bold(r)) dot dot.double(bold(m))) - dot.double(bold(m))(hat(bold(r)) dot hat(bold(r)))$と$hat(bold(r)) dot hat(bold(r)) = 1$から
  $ bold(B) = 1 / c hat(bold(r)) times bold(E) = mu_0 / (4 pi r c^2) (hat(bold(r))(hat(bold(r)) dot dot.double(bold(m))) - dot.double(bold(m))) $
  です。第3節の電気双極子の電場$(mu_0 \/ (4 pi r))(hat(bold(r))(hat(bold(r)) dot dot.double(bold(p))) - dot.double(bold(p)))$で$dot.double(bold(p))$を$dot.double(bold(m)) \/ c$に置きかえると、$c bold(B)$になります。
  ]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [放射抵抗の大きさから、アンテナの効率を見積もれること。])[
  #strong[(1)]　波長は$lambda = c \/ f = 3.0 times 10^8 \/ (1.0 times 10^6)$~m $= 300$~mです。
  $ R_"rad" approx 789 times (1.0 / 300)^2 space Omega approx 8.8 times 10^(-3) space Omega $
  です。

  #strong[(2)]　放射電力と発熱の比は抵抗の比に等しいので、放射の割合は
  $ R_"rad" / (R_"rad" + R) = (8.8 times 10^(-3)) / (1.0 + 8.8 times 10^(-3)) approx 0.0087 $
  です。放射は約0.87%で、残りは導線の熱になります。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [輪のアンテナの放射抵抗が$(b \/ lambda)^4$でとても小さく、同じ大きさの短いアンテナよりずっと弱くしか放射しないことを、数で確かめること。])[
  #strong[(1)]　$lambda = 300$~mなので$b \/ lambda = 0.050 \/ 300 approx 1.67 times 10^(-4)$です。
  $ R_"rad" approx 3.07 times 10^5 times (1.67 times 10^(-4))^4 space Omega approx 2.4 times 10^(-10) space Omega $
  です。

  #strong[(2)]　$10^4$倍です。$N$回巻くと磁気モーメント$N I_0 pi b^2$は$N$倍です。電力はその2乗に比例するので、放射抵抗も$100^2$倍になります。

  #strong[(3)]　約$2.7 times 10^(-6)$倍です。長さ$d = 0.10$~mの短いアンテナの放射抵抗は、7.2と同じ式で
  $ R_"rad" approx 789 times (0.10 / 300)^2 space Omega approx 8.8 times 10^(-5) space Omega $
  です。同じ電流なら電力の比は抵抗の比なので
  $ P_"m" / P_"e" = (2.4 times 10^(-10)) / (8.8 times 10^(-5)) approx 2.7 times 10^(-6) $
  です。ステップ5の式でも
  $ pi^2 / 4 ((2 pi b) / lambda)^2 = 2.47 times (1.05 times 10^(-3))^2 approx 2.7 times 10^(-6) $
  となり、一致します。
]
]
