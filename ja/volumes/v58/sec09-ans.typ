#import "/template/physics.typ": *

#ans-chapter([第9節　膨張する宇宙])

#answer("s9.1", [9.1], aim: [スペクトルの赤方偏移からハッブルの法則で距離を求め、法則が成り立つわけを膨張率から説明し、近くの銀河では法則が使えないことを確かめられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　赤方偏移と速さ、距離は
  $ z = (662.9 - 656.3) / 656.3 approx 0.0101, quad v = c z approx 3.0 times 10^3 "km/s" $
  $ D = v / H_0 approx (3.0 times 10^3) / 70 "Mpc" med approx 43 "Mpc" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　近くの銀河では、光が届くあいだの$a$の変化が小さく、$z approx H_0 D slash c$です。遠ざかる速さを$v = c z$と読むと$v approx H_0 D$で、$dot(D) = H D$を今の時刻で見たものです。宇宙は一様なので、どの銀河から見ても同じ比例が成り立ちます。$H_0 = 67.7$~#box[km/s/Mpc]なら
  $ 1 / H_0 = (3.086 times 10^22 "m") / (6.77 times 10^4 "m/s") approx 4.56 times 10^17 "s" med approx 1.44 times 10^10 med "年" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$v = 70 times 0.78$~#box[km/s] $approx 55$~#box[km/s]で遠ざかるはずですが、実際には約300~#box[km/s]で近づいています（太陽が銀河系の中を回る動きも含む値です）。アンドロメダ銀河と銀河系は重力で引き合っていて、この近さでは、空間ののびよりも銀河の動きのほうがずっと大きいのです。
  ]
]

#set text(size:11.4pt)
#set par(leading:1.35em)
#answer("s9.2", [9.2], aim: [セファイドとIa型超新星から距離を求め、赤方偏移と比べてハッブル定数と光の届く時間を求め、超新星の明るさがそろう理由を説明できること。], back: [#box[第1節]ステップ4の等級、#box[第7節]ステップ2のチャンドラセカール限界])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　絶対等級は
  $ M approx -2.4 log_10 30 - 1.6 approx -2.4 times 1.477 - 1.6 approx -5.15 $
  です。$m - M = 25.0 + 5.15 = 30.15$なので
  $ d = 10^((30.15 + 5) slash 5) "pc" med = 10^(7.03) "pc" med approx 1.1 times 10^7 "pc" med = 11 "Mpc" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　スペクトルの$z$から、遠ざかる速さは$v = c z approx 3.15 times 10^4$~#box[km/s]です。#study-ref("read-9")[解説例「Ia型超新星までの距離と遠ざかる速さ」]の距離460~Mpcで割ると$H_0 approx 68$~#box[km/s/Mpc]で、約70~#box[km/s/Mpc]と合います。光年にすると#box[$4.6 times 10^8 times 3.26 approx 1.5 times 10^9$~光年]なので、光は約15#sym.wj;億年前に出たものです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　Ia型超新星は、白色矮星がチャンドラセカール限界（約$1.4 M_dot.o$）に近づいたところで爆発します。爆発する星の質量がどれもほぼ同じなので、燃える量と出るエネルギーもそろい、最大の明るさがほぼ同じになります。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s9.3", [9.3], aim: [物質だけの宇宙の年齢を積分で求め、赤方偏移からその光が出た時刻を求め、星の年齢と比べられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$a = C t^(2 slash 3)$なら$dot(a) = (2 slash 3) C t^(-1 slash 3)$で、$H = dot(a) slash a = 2 slash (3 t)$です。$H$を$a$で書くと、$t prop a^(3 slash 2)$から$H = H_0 (a_0 slash a)^(3 slash 2)$なので
  $ t_0 = integral_0^(a_0) (dif a) / (a H_0 (a_0 slash a)^(3 slash 2)) = 1 / (H_0 a_0^(3 slash 2)) integral_0^(a_0) a^(1 slash 2) dif a = 1 / (H_0 a_0^(3 slash 2)) 2 / 3 a_0^(3 slash 2) = 2 / (3 H_0) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$1 + z = a_0 slash a = (t_0 slash t)^(2 slash 3)$なので、$t = t_0 (1 + z)^(-3 slash 2) = 9.3 times 10^9 med "年" med slash 2^(3 slash 2) approx 3.3 times 10^9$~年後です。今からは#box[$9.3 times 10^9 - 3.3 times 10^9 approx 6.0 times 10^9$~年]前です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$10^(10) med "年" med times 0.9^(-2.5) approx 10^(10) times 1.30 med "年" med approx 1.3 times 10^10$~年です。物質だけの宇宙の$9.3 times 10^9$~年より長く、星のほうが宇宙より古くなってしまいます。宇宙の年齢が約138#sym.wj;億年なら、つじつまが合います。
  ]
]
