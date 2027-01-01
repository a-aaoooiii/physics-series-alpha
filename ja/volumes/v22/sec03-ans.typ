#import "/template/physics.typ": *

#ans-chapter([第3節　電束密度])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [誘電体と真空が重なったコンデンサーで、$bold(D)$ が両方の部分で同じになることを使って電場を求め、静電容量を導くこと。])[
  #strong[(1)]　端の効果を無視すると、$bold(D)$ は極板に垂直です。正の極板を包む箱で $bold(D)$ のガウスの法則を使うと、$D = Q \/ A$ です。誘電体の面には自由な電荷がないので、$D$ は境目を越えても変わりません。電場は、真空の部分で $Q \/ (epsilon_0 A)$、誘電体の中で $Q \/ (epsilon_upright(r) epsilon_0 A)$ です。

  #strong[(2)]　ポテンシャルの差は
  $ V = Q / (epsilon_0 A) (d - t) + Q / (epsilon_upright(r) epsilon_0 A) t $
  なので
  $ C = Q / V = (epsilon_0 A) / (d - t + t \/ epsilon_upright(r)) $
  です。$t = 0$ なら $epsilon_0 A \/ d$（真空）、$t = d$ なら $epsilon_upright(r) epsilon_0 A \/ d$（全部が誘電体）に戻ります。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [球対称な問題で $bold(D)$ を自由な電荷だけから求め、領域ごとに電場に直すこと。分極電荷が誘電体の面に現れ、合計が0になることを確かめること。])[
  #strong[(1)]　対称性から $bold(D)$ は外向きで、半径 $r$ の球面の中の自由な電荷はいつも $q$ なので、どの領域でも
  $ bold(D) = q / (4 pi r^2) hat(bold(r)) $
  です。電場は、$r < a$ と $r > b$ で $q \/ (4 pi epsilon_0 r^2)$、$a < r < b$ で $q \/ (4 pi epsilon_upright(r) epsilon_0 r^2)$（どれも外向き）です。

  #strong[(2)]　誘電体の中の分極は
  $ bold(P) = bold(D) - epsilon_0 bold(E) = (1 - 1 / epsilon_upright(r)) q / (4 pi r^2) hat(bold(r)) $
  です。内側の面では誘電体から外へ向かう法線が $-hat(bold(r))$ なので $sigma_upright(b) = -(1 - 1 \/ epsilon_upright(r)) q \/ (4 pi a^2)$、外側の面では $+(1 - 1 \/ epsilon_upright(r)) q \/ (4 pi b^2)$ です。面積をかけた合計は、内側が $-(1 - 1 \/ epsilon_upright(r)) q$、外側が $+(1 - 1 \/ epsilon_upright(r)) q$ で、和は0です。

  内部は、$r^2 P$ が一定なので $op("div") bold(P) = 0$ で、分極電荷はありません。

  #strong[(3)]　内側の面の合計 $-(1 - 1 \/ epsilon_upright(r)) q$ には $a$ が入っていません。$a$ がどんなに小さくても同じで、誘電体が点電荷のすぐまわりまで満ちているステップ4の場合に、点電荷のまわりに集まる分極電荷と同じ値です。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [誘電体を満たした同軸ケーブルの静電容量を、$bold(D)$ のガウスの法則で求め、数値を出すこと。])[
  内側の導体の半径を $a$、外側の導体の内半径を $b$ とします。内側の導体に長さあたり $lambda$ の自由な電荷をのせると、半径 $s$ の円筒の面で $bold(D)$ のガウスの法則を使って $D = lambda \/ (2 pi s)$、$E = lambda \/ (2 pi epsilon s)$ です。2つの導体のポテンシャルの差は
  $ V = integral_a^b lambda / (2 pi epsilon s) dif s = lambda / (2 pi epsilon) ln b / a $
  なので、長さあたりの静電容量は
  $ lambda / V = (2 pi epsilon_upright(r) epsilon_0) / (ln (b \/ a)) = (2 pi times 2.3 times 8.85 times 10^(-12)) / (ln 3.5) approx 1.0 times 10^(-10) "F/m" $
  で、1 m あたり約 100 pF です。
]
]
