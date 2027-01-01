#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [ローレンツ力を外積で計算すること。長いソレノイドの中の磁場を求め、断面を通る磁束を計算すること。], back: [第19巻第2節（ローレンツ力）、第19巻第5・8節（ソレノイドの磁場）、第19巻第9節（磁束）。この巻では第1節（運動起電力）、第2節（ソレノイドの中のコイル）、第5節（自己インダクタンス）で使います。])[
  #strong[(1)]　力は
  $ q (v bold(e)_x) times (B bold(e)_z) = q v B (bold(e)_x times bold(e)_z) = -q v B bold(e)_y $
  です。

  #strong[(2)]　中の磁場は $B = mu_0 n I approx 1.26 times 10^(-6) times 2.0 times 10^3 times 1.5 approx 3.8 times 10^(-3)$~T です。断面の面積は $pi times 0.020^2 approx 1.26 times 10^(-3)$~m² なので、磁束は約 $4.7 times 10^(-6)$~T·m² です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [回転を成分で計算し、線積分とストークスの定理で循環を2通りに求めること。回転が0でも循環が0でない場があることを、領域の形から説明すること。], back: [第16巻第2〜4節（回転、ストークスの定理、渦なしの場と単連結）、第16巻第6節（曲線座標の回転）、第19巻第7節（直線電流のまわりの磁場）。この巻では第3節（ソレノイドの外の誘導電場）で使います。])[
  #strong[(1)]　回転は $op("rot") bold(F) = (0 - 0, thin 0 - 0, thin partial (x^2) \/ partial x - 0) = (0, 0, 2 x)$ です。正方形の4つの辺のうち、$F_x = 0$ なので $x$ 軸に平行な2辺の線積分は0です。$x = 0$ の辺では $F_y = 0$ です。$x = 1$ の辺（$y$ が0から1へ）では $F_y = 1$ なので、循環は $integral_0^1 1 dif y = 1$ です。ストークスの定理では、面積分 $integral_0^1 integral_0^1 2 x dif x dif y = 1$ で、一致します。

  #strong[(2)]　$bold(G)$ は円の向きの成分 $G_phi = k \/ s$ だけをもつので、回転は
  $ op("rot") bold(G) = 1 / s (dif (s G_phi)) / (dif s) bold(e)_z = 1 / s (dif k) / (dif s) bold(e)_z = bold(0) $
  です。半径 $s$ の円にそった循環は $2 pi s times k \/ s = 2 pi k$ で、0ではありません。$bold(G)$ が決まっているのは $s > 0$ の領域で、$z$ 軸を囲む円は、この領域の中では1点に縮められません（単連結でない）。

  回転が0なら循環が0、と言えるのは、領域の中で縮められる閉じた曲線についてだけなので、食い違いません。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [ベクトルポテンシャルの回転を計算し、その循環が磁束に等しいことを確かめること。], back: [第19巻第9節（ベクトルポテンシャル、磁束は $bold(A)$ の循環）。この巻では第3節（$bold(E) = -partial bold(A) \/ partial t$）、第5節（ノイマンの式）で使います。])[
  #strong[(1)]　$bold(A) = (-B y \/ 2, B x \/ 2, 0)$ の回転は
  $ op("rot") bold(A) = (0 - 0, thin 0 - 0, thin B / 2 - (-B / 2)) = (0, 0, B) $
  で、$bold(B)$ に等しくなります。

  #strong[(2)]　円の上の点を $(a cos alpha, a sin alpha, 0)$ とすると
  $ bold(A) = (B a) / 2 (-sin alpha, cos alpha, 0), quad dif bold(r) = a (-sin alpha, cos alpha, 0) dif alpha $
  なので、$bold(A) dot dif bold(r) = (B a^2 \/ 2) dif alpha$ です。循環は $(B a^2 \/ 2) times 2 pi = pi a^2 B$ で、円を通る磁束 $pi a^2 B$ に等しくなります。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [平行板コンデンサーの静電容量とエネルギーを求め、それが電場のエネルギー密度の積分に等しいことを確かめること。], back: [第18巻第2節（静電容量）、第18巻第3節（静電エネルギーと電場のエネルギー密度）。この巻では第6節（磁場のエネルギー密度と比べる）、第7節（コイルとコンデンサーの回路）で使います。])[
  #strong[(1)]　極板のあいだの電場は $E = Q \/ (epsilon_0 S)$ で、ポテンシャルの差は $V = E d = Q d \/ (epsilon_0 S)$ です。静電容量とエネルギーは
  $ C = Q / V = (epsilon_0 S) / d, quad Q^2 / (2 C) = (Q^2 d) / (2 epsilon_0 S) $
  です。

  #strong[(2)]　電場のエネルギー密度に体積 $S d$ をかけると
  $ epsilon_0 / 2 (Q / (epsilon_0 S))^2 times S d = (Q^2 d) / (2 epsilon_0 S) $
  で、(1) と等しくなります。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [減衰振動の解の形を思い出すこと。強制振動の方程式を、複素表示で代数の式にして解くこと。], back: [第3巻第7〜9節（複素表示、減衰振動、強制振動）。この巻では第7節（回路の減衰振動と、交流の電源につないだ回路）で使います。])[
  #strong[(1)]　$a$、$phi$ を定数として
  $ x = a ee^(-gamma t \/ 2) cos (omega_1 t - phi), quad omega_1 = sqrt(omega_0^2 - gamma^2 / 4) $
  です。

  #strong[(2)]　$x = op("Re") [A ee^(-ii omega t)]$ とおくと、時間の微分は $-ii omega$ のかけ算になるので、方程式は
  $ (-omega^2 - ii gamma omega + omega_0^2) A = F_0 / m $
  です。したがって
  $ A = (F_0 \/ m) / (omega_0^2 - omega^2 - ii gamma omega) $
  です。
]
]
