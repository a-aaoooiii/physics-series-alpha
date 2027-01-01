#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [外積を成分で計算し、両方のベクトルに垂直であることを確かめること。基本ベクトルどうしの外積と、外積の順番で結果が変わることを確かめること。], back: [第4巻第3節（外積、右手系）。この巻では第2節（ローレンツ力）、第3節（電流にはたらく力）、第4節（ビオ-サバールの法則）、第8節（鏡の面の上の磁場）で使います。])[
  #strong[(1)]　成分の式 $bold(a) times bold(b) = (a_y b_z - a_z b_y, thin a_z b_x - a_x b_z, thin a_x b_y - a_y b_x)$ から
  $ bold(a) times bold(b) = (2 times 3 - 0 times 1, thin 0 times 0 - 1 times 3, thin 1 times 1 - 2 times 0) = (6, -3, 1) $
  です。$bold(a) dot (6, -3, 1) = 6 - 6 + 0 = 0$、$bold(b) dot (6, -3, 1) = 0 - 3 + 3 = 0$ なので、どちらとも垂直です。

  #strong[(2)]　$bold(e)_x times bold(e)_y = bold(e)_z$、$bold(e)_y times bold(e)_z = bold(e)_x$、$bold(e)_z times bold(e)_x = bold(e)_y$ です。$(bold(e)_x times bold(e)_y) times bold(e)_y = bold(e)_z times bold(e)_y = -bold(e)_x$ ですが、$bold(e)_y times bold(e)_y = bold(0)$ なので $bold(e)_x times (bold(e)_y times bold(e)_y) = bold(0)$ です。外積は、かっこの位置を変えると結果が変わります。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [位置を時間で微分して、等速円運動の速度と加速度を求めること。角運動量を外積で計算すること。], back: [第4巻第4節（等速円運動）、第5巻第4節（角運動量）。この巻では第2節（サイクロトロン運動）、第10節（磁気モーメントと角運動量）で使います。])[
  #strong[(1)]　微分して
  $ bold(v) = r omega (-sin omega t, cos omega t, 0), quad bold(a) = -r omega^2 (cos omega t, sin omega t, 0) = -omega^2 bold(r) $
  です。加速度の大きさは $r omega^2$ で、向きは円の中心（原点）を向きます。

  #strong[(2)]　外積を計算すると
  $ bold(r) times bold(v) = r^2 omega (cos omega t, sin omega t, 0) times (-sin omega t, cos omega t, 0) = (0, thin 0, thin r^2 omega (cos^2 omega t + sin^2 omega t)) $
  で、$z$ 成分は $r^2 omega$ です。したがって $bold(L) = M r^2 omega bold(e)_z$ で、反時計回りの運動では $+z$ の向きです。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [円にそった線積分を、角を使って位置を書き、計算すること。回転を成分で求め、ストークスの定理で同じ値になることを確かめること。], back: [第16巻第1節（循環）、第2節（回転）、第3節（ストークスの定理）。この巻では第7節（アンペールの法則の積分の形）、第9節（磁束とベクトルポテンシャル）で使います。])[
  #strong[(1)]　円を $bold(r) = a (cos t, sin t, 0)$（$0 <= t <= 2 pi$）と表すと、$dif bold(r) = a (-sin t, cos t, 0) dif t$ です。円の上では $bold(E) = a (-sin t, cos t, 0)$ なので、$bold(E) dot dif bold(r) = a^2 (sin^2 t + cos^2 t) dif t = a^2 dif t$ で、循環は $2 pi a^2$ です。

  #strong[(2)]　$op("rot") bold(E) = (0, 0, partial x \/ partial x - partial (-y) \/ partial y) = (0, 0, 2)$ です。円を縁とする円板（法線 $bold(e)_z$）を通る流束は $2 times pi a^2 = 2 pi a^2$ で、(1) と一致します。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [対称性で電場の向きと大きさの決まり方を読み、ガウスの法則で大きさを求めること。閉じた面の流束が、中の電荷だけで決まることを確かめること。], back: [第17巻第4節（ガウスの法則）、第5節（ガウスの法則の使い方）。この巻では第6節（磁場の発散）、第8節（アンペールの法則の使い方）で、比べるために使います。])[
  #strong[(1)]　電場は、直線から遠ざかる向きで、大きさは距離 $s$ だけで決まります。直線を軸とする半径 $s$、長さ $ell$ の円柱の面をとると、側面の流束は $2 pi s ell E$、上下の面では電場が面にそうので0です。中の電荷は $lambda ell$ なので、$2 pi s ell E = lambda ell \/ epsilon_0$ で
  $ E = lambda / (2 pi epsilon_0 s) $
  です。

  #strong[(2)]　ガウスの法則から、閉じた面から出ていく流束は、中の電荷を $epsilon_0$ で割ったものです。$q$ を囲む球面の流束は $q \/ epsilon_0$、$q$ を囲まない閉じた面の流束は0です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [1次の近似で、遠くの点への距離の逆数を展開すること。ポテンシャルを微分して電場を求めること。], back: [第2巻第1節（1次の近似）、第17巻第10節（電気双極子）。この巻では第5節（円電流の遠くの磁場）、第10節（磁気双極子）で使います。])[
  #strong[(1)]　$r^2$ でくくると
  $ 1 / abs(bold(r) - bold(r)') = 1 / r (1 - (2 bold(r) dot bold(r)') / r^2 + r'^2 / r^2)^(-1\/2) $
  です。かっこの中の $1$ のほかの項は小さく、$r'^2 \/ r^2$ は $r' \/ r$ の2乗の程度なので落とします。$(1 + x)^(-1\/2) approx 1 - x \/ 2$ を使うと
  $ 1 / abs(bold(r) - bold(r)') approx 1 / r (1 + (bold(r) dot bold(r)') / r^2) = 1 / r + (bold(r) dot bold(r)') / r^3 $
  です。

  #strong[(2)]　$z$ 軸の上（$theta = 0$、$r = z$）では $phi = p \/ (4 pi epsilon_0 z^2)$ で、電場は $z$ の向きを向くので
  $ E_z = -(dif phi) / (dif z) = (2 p) / (4 pi epsilon_0 z^3) $
  です。
]
]
