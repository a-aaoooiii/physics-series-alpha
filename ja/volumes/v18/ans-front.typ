#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [球対称な電荷の電場を、ガウスの法則で求めること。ポテンシャルを、電場の線積分で無限遠から求めること。], back: [第17巻第5節（球殻の電場）、第17巻第7・8節（静電ポテンシャル）。この巻では第1節（導体球）、第2節（導体球の静電容量）、第3節（球殻の静電エネルギー）で使います。])[
  #strong[(1)]　中心では対称性から電場は0です。$r>0$ では、電荷は球対称なので、電場は $E(r) hat(bold(r))$ の形です。半径 $r$ の球面にガウスの法則を使います。$r > R$ では、中の電荷は $Q$ なので
  $ E(r) times 4 pi r^2 = Q / epsilon_0, quad E(r) = Q / (4 pi epsilon_0 r^2) $
  です。$r < R$ では、中の電荷は0なので、$E = 0$ です。

  #strong[(2)]　$r > R$ では、無限遠から $r$ まで電場を線積分して、$phi(r) = integral_r^infinity E(r') dif r' = Q \/ (4 pi epsilon_0 r)$ です。$r < R$ では電場が0なので、ポテンシャルは球面の上の値と同じで、$phi = Q \/ (4 pi epsilon_0 R)$（一定）です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [無限に広い平面の電場を思い出し、2枚の平面の電場を重ね合わせること。一様な電場のポテンシャルの差を求めること。], back: [第17巻第3節（平面の電場）、第17巻第2節（重ね合わせ）、第17巻第7節（ポテンシャルの差）。この巻では第2節（平行板コンデンサー）、第4節（表面にはたらく力）で使います。])[
  #strong[(1)]　平面の両側で、平面から遠ざかる向きに、大きさ $sigma \/ (2 epsilon_0)$ の一様な電場です。

  #strong[(2)]　$sigma$ の平面の電場は、その平面から遠ざかる向きに $sigma \/ (2 epsilon_0)$、$-sigma$ の平面の電場は、その平面へ向かう向きに $sigma \/ (2 epsilon_0)$ です。2枚のあいだでは、どちらも $sigma$ の平面から $-sigma$ の平面へ向かう向きなので、足して $sigma \/ epsilon_0$ です。外側では、2つの向きが逆なので打ち消し合い、0です。あいだの電場は一様なので、ポテンシャルの差は $sigma d \/ epsilon_0$ で、$sigma$ の平面のほうが高くなります。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [球座標のラプラシアンを、方位角によらない関数に使うこと。解の一意性の条件を言えること。], back: [第16巻第6節（球座標のラプラシアン）、第17巻第9節（解の一意性）。この巻では第1節（静電遮蔽）、第5節（鏡像法）、第6節（ラプラス方程式の解の性質）、第8節（一様電場の中の導体球）で使います。])[
  #strong[(1)]　方位角によらない関数では
  $ nabla^2 f = 1 / r^2 (partial) / (partial r) (r^2 (partial f) / (partial r)) + 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta (partial f) / (partial theta)) $
  です。$f = 1 \/ r$ では、$r^2 times (-1 \/ r^2) = -1$ は定数なので、$r$ で微分して0です。$theta$ によらないので、2つめの項も0です。$f = r cos theta$ では
  $ 1 / r^2 (partial) / (partial r) (r^2 cos theta) = (2 cos theta) / r, quad 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta times (-r sin theta)) = -(2 cos theta) / r $
  で、足すと0です（$r cos theta = z$ で、直交座標の $nabla^2 z = 0$ とも合います）。

  #strong[(2)]　$V$ の中の電荷密度と、$V$ の境界の上のポテンシャルの値を決めれば、解はただ1つに決まります。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [テイラー展開を2次まで使うこと。2階差分と2階微分のずれを、具体的な関数で確かめること。], back: [第2巻第4節（テイラー展開）、第11巻第1節（差分近似）。この巻では第6節（緩和法）、第7節（多重極展開）で使います。])[
  #strong[(1)]　2次までのテイラー展開は
  $ (1 + epsilon)^n approx 1 + n epsilon + (n (n - 1)) / 2 epsilon^2 $
  です。$n = -1 \/ 2$ では $n (n - 1) \/ 2 = (-1 \/ 2)(-3 \/ 2) \/ 2 = 3 \/ 8$ なので
  $ (1 + epsilon)^(-1\/2) approx 1 - epsilon / 2 + 3 / 8 epsilon^2 $
  です。

  #strong[(2)]　$(x + h)^4 + (x - h)^4 = 2 x^4 + 12 x^2 h^2 + 2 h^4$（奇数乗の項は打ち消し合う）なので
  $ (u(x + h) - 2 u(x) + u(x - h)) / h^2 = (12 x^2 h^2 + 2 h^4) / h^2 = 12 x^2 + 2 h^2 $
  です。2階微分は $u''(x) = 12 x^2$ なので、ずれは $2 h^2$ です。これは、差分近似の誤差の式で $u''''(x) = 24$ とした $(h^2 \/ 12) times 24 = 2 h^2$ と一致します。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [積の微分の公式を成分で示すこと。ガウスの定理を、面の上の直接の計算と比べること。], back: [第16巻第7節（積の微分の公式）、第15巻第4節（ガウスの定理）。この巻では第3節（電場のエネルギー密度を導く）、第6節（平均値の性質）で使います。])[
  #strong[(1)]　$x$ 成分の項は、積の微分で
  $ (partial (phi E_x)) / (partial x) = (partial phi) / (partial x) E_x + phi (partial E_x) / (partial x) $
  です。$y$、$z$ の項も同じ形なので、3つを足すと $nabla phi dot bold(E) + phi op("div") bold(E)$ です。

  #strong[(2)]　外向きの単位法線は、球面の上の点 $(x, y, z)$ で $(x, y, z) \/ R$ です。したがって、面の上では $bold(F) dot hat(bold(n)) = (x^2 + y^2 + z^2) \/ R = R$ です。球面の面積 $4 pi R^2$ をかけて、流束は $4 pi R^3$ です。ガウスの定理では、$op("div") bold(F) = 3$ なので、$3 times (4 \/ 3) pi R^3 = 4 pi R^3$ で、一致します。
]
]
