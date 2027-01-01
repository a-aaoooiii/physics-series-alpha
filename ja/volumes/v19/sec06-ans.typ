#import "/template/physics.typ": *

#ans-chapter([第6節　磁場の発散])

#block(breakable:false)[
#answer("s6.1", [6.1], aim: [成分で書かれた場の発散を計算し、磁場になりうるか（発散が0か）を判定すること。電流の小さな部分の磁場の形 $bold(k) times bold(r) \/ r^3$ の発散が0になることを、外積の発散の公式で確かめること。])[
  それぞれの発散は
  - (a)　$c (1 + 1 - 2) = 0$
  - (b)　$c (partial y \/ partial x + partial (-x) \/ partial y + 0) = 0$
  - (c)　$c (1 + 1 + 1) = 3 c$
  - (d)　$c (partial (y z) \/ partial x + partial (z x) \/ partial y + partial (x y) \/ partial z) = 0$
  - (e)　$(bold(r) \/ r^3) dot op("rot") bold(k) - bold(k) dot op("rot") (bold(r) \/ r^3) = 0$（外積の発散の公式。$bold(k)$ は定数、$bold(r) \/ r^3 = -nabla (1 \/ r)$ は勾配なので、どちらの回転も $bold(0)$）
  です。磁場になりうるのは、発散が0の (a)、(b)、(d)、(e) です。(e) は、原点にある電流の小さな部分がつくる磁場と同じ形で、ステップ2の計算そのものです。

  (c) は、発散がどこでも $3 c$（$c != 0$）で0にならないので、磁場にはなりません（$c>0$ ならどこでも湧き出し、$c<0$ ならどこでも吸い込みです）。

  (a) の場は原点で0です。$c > 0$ なら、$z$ 軸の上の流線は原点へ向かって入って終わり、$z = 0$ の面の中の流線は原点から出ていきます（$c < 0$ なら向きが逆）。流線が始まったり終わったりしないのは、磁場が0でない点でのことです（本文の「式を読む」）。
]
]

#block(breakable:false)[
#answer("s6.2", [6.2], aim: [閉じた面の各部分の流束を面積分で計算し、発散が0の場では合計が0になることを確かめること。電流が面の中を通るときも流束が0になる理由を、説明できること。])[
  #strong[(1)]　側面：外向きの法線は $hat(bold(n)) = (x, y, 0) \/ a$ で、側面の上では $x^2 + y^2 = a^2$ なので
  $ bold(B) dot hat(bold(n)) = c (x^2 + y^2) / a = c a $
  です。どこでも同じ値なので、側面の面積 $2 pi a h$ をかけて、流束は $2 pi c a^2 h$ です。

  上の面（$z = h$）：法線は $bold(e)_z$ で、$bold(B) dot bold(e)_z = -2 c h$ なので、流束は $-2 c h times pi a^2 = -2 pi c a^2 h$ です。

  下の面（$z = 0$）：法線は $-bold(e)_z$ で、$bold(B) dot (-bold(e)_z) = 2 c z = 0$ なので、流束は0です。

  #strong[(2)]　$2 pi c a^2 h - 2 pi c a^2 h + 0 = 0$ です。

  #strong[(3)]　磁場の流束は、電流の小さな部分（位置 $bold(r)'$）ごとの、$bold(e)_x times bold(G)$ などの場の流束の和です（ステップ3）。$bold(r)'$ が円筒の外にあれば、その場は円筒の中で発散が0なので、ガウスの定理から流束は0です。$bold(r)'$ が円筒の中にあれば、$bold(r)'$ を中心とする小さな球を除いた部分にガウスの定理を使うと、円筒の流束は小さな球面の流束に等しくなります。球面の上では $bold(G)$ が法線と平行なので、$(bold(e)_x times bold(G)) dot hat(bold(n)) = 0$ で、その流束も0です。電流のどの部分が作る場も流束が0なので、電流が中を通っていても、3つの和は0です。
]
]

#block(breakable:false)[
#answer("s6.3", [6.3], aim: [軸の上の磁場の変わり方から、閉じた面の流束が0であることを使って、軸に垂直な成分を求めること。])[
  #strong[(1)]　#study-ref("read-11")[解説例「円電流の軸の近くの磁場」]と同じく、$s$ について1次の近似で $B_s approx -(s \/ 2) upright(d) B_z \/ upright(d) z$ です。
  $ dif / (dif z) z / sqrt(R^2 + z^2) = (sqrt(R^2 + z^2) - z^2 \/ sqrt(R^2 + z^2)) / (R^2 + z^2) = R^2 / (R^2 + z^2)^(3\/2) $
  なので、$upright(d) B_z \/ upright(d) z = -(mu_0 n I \/ 2) R^2 \/ (R^2 + z^2)^(3\/2)$ で
  $ B_s approx (mu_0 n I s R^2) / (4 (R^2 + z^2)^(3\/2)) $
  です。

  #strong[(2)]　$z = 0$ では
  $ B_s approx (mu_0 n I s) / (4 R) $
  です。$B_s > 0$ なので、流線は軸から遠ざかる向きに曲がり、ソレノイドの端から外へ広がります（図5.2(b)）。
]
]
