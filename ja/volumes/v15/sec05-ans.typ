#import "/template/physics.typ": *

#ans-chapter([第5節　曲がった面の面積分])

#answer("s5.1", [5.1], aim: [パラメータ表示から面要素と法線を求める手順を、いちばん簡単な場合でたどること。平面の面要素 $s dif s dif phi$（第5巻第7節の極座標 $(r, phi)$ で書くと $r dif r dif phi$）がどこから来るかを確かめること。外積の順を入れかえると、法線の向きが逆になること。])[
  #strong[(1)]　偏微分は
  $ bold(r)_s = (cos phi, sin phi, 0), quad bold(r)_phi = (-s sin phi, s cos phi, 0) $
  です。外積の $x$ 成分と $y$ 成分は0になります。成分の式のどの項にも、どちらかのベクトルの $z$ 成分（0）がかかるからです。$z$ 成分は
  $ cos phi dot s cos phi - sin phi dot (-s sin phi) = s (cos^2 phi + sin^2 phi) = s $
  です。よって $bold(r)_s times bold(r)_phi = (0, 0, s)$ で、$s >= 0$ なので大きさは $s$、面要素は $dif S = s dif s dif phi$ です。

  半径 $a$ の円は、$0 <= s <= a$、$0 <= phi <= 2 pi$ に対応します。面積は
  $ integral_0^(2 pi) integral_0^a s dif s dif phi = 2 pi dot (a^2)/2 = pi a^2 $
  で、よく知っている値になります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$s > 0$ の点では、外積を大きさ $s$ で割って
  $ hat(bold(n)) = (bold(r)_s times bold(r)_phi) / (|bold(r)_s times bold(r)_phi|) = ((0, 0, s))/s = (0, 0, 1) = bold(e)_z $
  です。法線は上向きです。

  順を入れかえると、外積の向きが逆になります。
  $ bold(r)_phi times bold(r)_s = -(bold(r)_s times bold(r)_phi) = (0, 0, -s) $
  なので、法線は $-bold(e)_z$、つまり下向きです。なお、$s = 0$（原点）では $bold(r)_phi = bold(0)$ で外積が0になり、法線は決まりません。

  けれども原点は1点で面積をもたないので、面積の計算には影響しません。
  ]
]

#pagebreak(weak:true)
#answer("s5.2", [5.2], aim: [円筒の側面の面要素を、外積から自分で導くこと。その面要素を使った面積分と、ガウスの定理による検算。ふたの流束が0になる理由を、法線と場の向きから判断すること。])[
  #strong[(1)]　偏微分は
  $ bold(r)_phi = (-a sin phi, a cos phi, 0), quad bold(r)_z = (0, 0, 1) $
  です。外積は、次の成分の式で計算します。
  $ bold(a) times bold(b) = (a_y b_z - a_z b_y, thin a_z b_x - a_x b_z, thin a_x b_y - a_y b_x) $
  $bold(a) = bold(r)_phi$、$bold(b) = bold(r)_z$ として、成分ごとに数を入れます。
  #block(breakable: false)[
    - $x$ 成分：$(a cos phi)(1) - (0)(0) = a cos phi$
    - $y$ 成分：$(0)(0) - (-a sin phi)(1) = a sin phi$
    - $z$ 成分：$(-a sin phi)(0) - (a cos phi)(0) = 0$
  ]
  よって $bold(r)_phi times bold(r)_z = (a cos phi, a sin phi, 0)$ です。これは、側面の点 $(a cos phi, a sin phi, z)$ から $z$ 成分を除いたベクトルなので、$z$ 軸から外へ向かう向き（外向き）です。大きさは
  $ sqrt(a^2 cos^2 phi + a^2 sin^2 phi) = a $
  なので、面要素は $dif S = a dif phi dif z$ です。

  #strong[(2)]　側面の上では $bold(A) = (x, y, 0) = (a cos phi, a sin phi, 0)$ なので
  $ bold(A) dot (bold(r)_phi times bold(r)_z) = a^2 cos^2 phi + a^2 sin^2 phi = a^2 $
  です。$phi$ は $0$ から $2 pi$、$z$ は $0$ から $h$ まで動くので、側面の流束は
  $ integral_0^h integral_0^(2 pi) a^2 dif phi dif z = 2 pi a^2 h $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　上下のふたでは、外向きの法線が $plus.minus bold(e)_z$ で、$bold(A)$ の $z$ 成分が0なので、流束は0です。だから閉じた面全体の流束も $2 pi a^2 h$ です。いっぽう、$bold(A)$ は円筒の中のどこでもなめらかで、$op("div") bold(A) = 1 + 1 + 0 = 2$ と一定です。ガウスの定理の右辺は「発散 $times$ 体積」の $2 times pi a^2 h = 2 pi a^2 h$ となり、一致します。
  ]
]

#pagebreak(weak:true)
#answer("s5.3", [5.3], aim: [曲がった面の流束を、面積分で求めること。そして、発散が0の場では、縁が同じ2つの面を通る流束は、法線を同じ側（この問題では上向きの側）にそろえてとれば等しいことを、ガウスの定理で理解すること。ただし、2つの面ではさまれた部分のどこでも、場がなめらかなときに限ります（間に場が無限大になる点などがあると、成り立ちません）。])[
  #strong[(1)]　球面では $bold(r)_theta times bold(r)_phi = R^2 sin theta thin hat(bold(r))$ で、その $z$ 成分は $R^2 sin theta cos theta$ でした。$bold(A) = (0, 0, A_0)$ との内積は $A_0 R^2 sin theta cos theta$ です。上半分は $0 <= theta <= pi \/ 2$ です。$theta$ の積分は、$sin theta$ をひとかたまりと見ると、$sin theta cos theta$ は $sin^2 theta \/ 2$ の微分なので
  $ integral_0^(2 pi) integral_0^(pi\/2) A_0 R^2 sin theta cos theta dif theta dif phi = 2 pi A_0 R^2 [(sin^2 theta)/2]_0^(pi\/2) = 2 pi A_0 R^2 dot 1/2 = pi R^2 A_0 $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　球面の上半分と円板を合わせると、半球を囲む閉じた面になります。2つの面の縁は、どちらも $x y$ 平面の上の半径 $R$ の円で、同じです。一様な場は半球の中のどこでもなめらかで、発散は0です。だからガウスの定理から、この閉じた面の正味の流束は0です。

  閉じた面として外向きにとると、円板の法線は下向き（$-bold(e)_z$）です。円板の上では $bold(A) dot hat(bold(n)) = -A_0$ で一定なので、円板の流束は $-A_0 dot pi R^2$ です。正味が0なので
  $ ("球面の上半分の流束") + (-pi R^2 A_0) = 0 $
  となり、球面の上半分の流束は $pi R^2 A_0$ です。これは、上向きの法線をとった円板の流束 $A_0 dot pi R^2$ と同じです。

  円板から入った分が、そのまま球面から出ていく、と読めます。(1) の面積分の結果とも一致します。
  ]
]
