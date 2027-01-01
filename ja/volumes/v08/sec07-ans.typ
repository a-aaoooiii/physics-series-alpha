#import "/template/physics.typ": *

#ans-chapter([第7節　内積空間と直交基底])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [内積の3つの決まり（入れかえ、足し算と数倍、正であること）を1つずつ確かめること。成り立たないときは、例を1つ挙げること。])[
  #strong[(1)]　内積の決まりを満たします。
  - 入れかえ：$m_1 x_1 y_1 + m_2 x_2 y_2 = m_1 y_1 x_1 + m_2 y_2 x_2$ です。
  - 足し算と数倍：3つ目のベクトルを $bold(z)$ とし、$bold(x)$ を $a bold(x) + b bold(y)$ に変えると、1つ目の項は

  $ m_1 (a x_1 + b y_1) z_1 = a m_1 x_1 z_1 + b m_1 y_1 z_1 $
  と分かれ、2つ目の項も同じように分かれます。
  - 正であること：自分自身との値は $m_1 x_1^2 + m_2 x_2^2$ で、$m_1$、$m_2$ が正なので0以上です。0になるのは $x_1 = x_2 = 0$ のときだけです。

  #strong[(2)]　満たしません。$bold(x) = (0, 1)$ では、自分自身との値が $0 times 0 - 1 times 1 = -1$ で負になり、3つ目の決まりに反します。また、$(1, 1)$ は零ベクトルでないのに、値が $1 - 1 = 0$ です。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [正規直交基底であることを内積で示し、成分を内積1回で求めて、三平方の定理で確かめること。$delta_(i j)$ が、添字のそろった項だけを選び出すことを使うこと。])[
  #strong[(1)]　内積を計算すると
  $ bold(e)_1 dot bold(e)_1 = 9 / 25 + 16 / 25 = 1, quad bold(e)_2 dot bold(e)_2 = 16 / 25 + 9 / 25 = 1, quad bold(e)_1 dot bold(e)_2 = -12 / 25 + 12 / 25 = 0 $
  で、どちらも大きさ1で、直交しています。直交する2つは1次独立（ステップ3）で、$RR^2$ は2次元なので基底です（第4節ステップ6）。したがって、正規直交基底です。

  成分は、内積1回ずつで
  $ c_1 = bold(e)_1 dot bold(x) = 6 / 5 + 4 / 5 = 2, quad c_2 = bold(e)_2 dot bold(x) = -8 / 5 + 3 / 5 = -1 $
  です。確かめると
  $ 2 bold(e)_1 - bold(e)_2 = (6 \/ 5 + 4 \/ 5, space 8 \/ 5 - 3 \/ 5) = (2, 1) $
  です。また、$|bold(x)|^2 = 4 + 1 = 5$、$c_1^2 + c_2^2 = 4 + 1 = 5$ で、等しくなります。

  #strong[(2)]　$I$ の $(k, j)$ 成分は $delta_(k j)$ なので、和 $sum_k a_(i k) delta_(k j)$ で残るのは、$k = j$ の項 $a_(i j)$ だけです。どの $(i, j)$ 成分でも $(A I)_(i j) = a_(i j)$ なので、$A I = A$ です。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [グラム-シュミットの直交化の手順どおりに、1つ目を大きさで割り、2つ目から1つ目の向きの部分を引いて大きさで割ること。])[
  1つ目：$|bold(v)_1| = sqrt(3)$ なので、$bold(e)_1 = (1, 1, 1) \/ sqrt(3)$ です。

  2つ目：$bold(e)_1 dot bold(v)_2 = (1 + 2 + 3) \/ sqrt(3) = 6 \/ sqrt(3) = 2 sqrt(3)$ なので
  $ bold(u)_2 = (1, 2, 3) - 2 sqrt(3) dot 1 / sqrt(3) (1, 1, 1) = (1, 2, 3) - (2, 2, 2) = (-1, 0, 1) $
  です。$|bold(u)_2| = sqrt(2)$ なので、$bold(e)_2 = (-1, 0, 1) \/ sqrt(2)$ です。

  確かめると、$bold(e)_1 dot bold(e)_2 = (-1 + 0 + 1) \/ sqrt(6) = 0$ で直交し、どちらも大きさ1です。
]
]

#block(breakable:false)[
#answer("s7.4", [7.4], aim: [内積の決まりが変わると、直交するかどうかも変わることを確かめること。直交する2つの線形結合では、大きさの2乗に交差する項が出ないことを使うこと。])[
  #strong[(1)]　質量をかけた内積では
  $ chevron.l bold(w)_1, bold(w)_2 chevron.r_m = 1.0 times 1 times 2 + 2.0 times 1 times (-1) = 2.0 - 2.0 = 0 $
  で、直交します。ふつうの内積では $1 times 2 + 1 times (-1) = 1$ で、直交しません。$bold(w)_2 = (2, -1)$ は、運動量の和が $1.0 times 2 + 2.0 times (-1) = 0$ になる動き方で、重心が動かない動き方です。

  $bold(w)_1$（2つが同じ速さで動く）とは、質量をかけた内積で直交します。

  #strong[(2)]　内積の決まりで展開すると
  $ chevron.l bold(v), bold(v) chevron.r_m = a^2 chevron.l bold(w)_1, bold(w)_1 chevron.r_m + 2 a b chevron.l bold(w)_1, bold(w)_2 chevron.r_m + b^2 chevron.l bold(w)_2, bold(w)_2 chevron.r_m $
  です。$chevron.l bold(w)_1, bold(w)_1 chevron.r_m = 1.0 + 2.0 = 3.0$、$chevron.l bold(w)_2, bold(w)_2 chevron.r_m = 1.0 times 4 + 2.0 times 1 = 6.0$ で（単位は kg）、(1) から真ん中の項は0なので
  $ K = 1 / 2 (3.0 a^2 + 6.0 b^2) = 1.5 a^2 + 3.0 b^2 $
  です（単位は J）。運動エネルギーが、2つの動き方の部分の和に分かれ、交差する項 $a b$ が出ません。
]
]
