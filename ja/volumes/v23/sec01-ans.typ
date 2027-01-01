#import "/template/physics.typ": *

#ans-chapter([第1節　電磁波の波動方程式])

#answer("s1.1", [1.1], aim: [与えられた電場がマクスウェル方程式の解になる条件を、発散・ファラデーの法則・アンペール-マクスウェルの法則の順に確かめ、電場・磁場・進む向きの関係を読み取ること。波動方程式だけでは足りない例も見分けること。])[
  #strong[(1)]　$E_z$ は $z$ によらないので $op("div") bold(E) = partial E_z \/ partial z = 0$ です。$nabla^2 E_z = -k^2 E_z$、$partial^2 E_z \/ partial t^2 = -omega^2 E_z$ なので、波動方程式を満たす条件は $omega^2 = c^2 k^2$、つまり $omega = c k$ です。

  #strong[(2)]　$op("rot") bold(E)$ は $x$ 成分 $partial E_z \/ partial y$ だけなので、ファラデーの法則の $x$ 成分は
  $ (partial B_x) / (partial t) = -(partial E_z) / (partial y) = k E_0 sin(k y - omega t) $
  です。時刻で積分して、時間によらない部分を0とすると
  $ bold(B) = k / omega E_0 cos(k y - omega t) bold(e)_x $
  です。$B_x$ は $x$ によらないので、$op("div") bold(B) = 0$ です。

  #strong[(3)]　$op("rot") bold(B)$ は $z$ 成分だけで、法則の $z$ 成分の左辺と右辺は
  $ -(partial B_x) / (partial y) = k^2 / omega E_0 sin(k y - omega t), quad mu_0 epsilon_0 (partial E_z) / (partial t) = omega / c^2 E_0 sin(k y - omega t) $
  です。$omega = c k$ なら等しく、そのとき $bold(B) = (E_0 \/ c) cos(k y - omega t) bold(e)_x$ です。電場は $z$ の向き、磁場は $x$ の向きで、波は $y$ の向きに進みます。

  $bold(e)_z times bold(e)_x = bold(e)_y$ なので、電場から磁場へ右ねじを回すと、進む向きに進みます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　解ではありません。$omega=c k$ なら波動方程式を満たしますが、$op("div") bold(E)=partial E_y \/ partial y=-k E_0 sin(k y-omega t)$ は恒等的に0にはなりません。電荷のない場所でのガウスの法則に反します。
  ]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [真空の中の電磁波で、$f lambda = c$ と $omega = 2 pi f$ を使い、振動数と波長を行き来すること。])[
  #strong[(1)]　$lambda = c \/ f = (3.00 times 10^8) \/ (2.0 times 10^9) = 0.15$~m で、15 cm です。

  #strong[(2)]　振動数と角振動数は
  $ f = c / lambda = (3.00 times 10^8) / (633 times 10^(-9)) approx 4.74 times 10^14 "Hz", quad omega = 2 pi f approx 2.98 times 10^15 "rad/s" $
  です。

  #strong[(3)]　振動数は波長に反比例するので、$633 \/ 0.10 approx 6.3 times 10^3$ 倍で、$f approx 3.0 times 10^18$~Hz です。
]
]

#answer("s1.3", [1.3], aim: [電荷と電流がある場所で、マクスウェル方程式から電場と磁場の方程式を導き、時間によらない場合に、静電場のポアソン方程式と静磁場のベクトルポテンシャルの方程式に合うことを確かめること。])[
  #strong[(1)]　ファラデーの法則の回転をとり、アンペール-マクスウェルの法則を使うと
  $ op("rot") (op("rot") bold(E)) = -partial / (partial t) op("rot") bold(B) = -mu_0 (partial bold(J)) / (partial t) - 1 / c^2 (partial^2 bold(E)) / (partial t^2) $
  です。左辺は $nabla (op("div") bold(E)) - nabla^2 bold(E) = nabla rho \/ epsilon_0 - nabla^2 bold(E)$ なので、移項して
  $ nabla^2 bold(E) - 1 / c^2 (partial^2 bold(E)) / (partial t^2) = (nabla rho) / epsilon_0 + mu_0 (partial bold(J)) / (partial t) $
  です。

  #strong[(2)]　アンペール-マクスウェルの法則の回転をとり、ファラデーの法則を使うと
  $ op("rot") (op("rot") bold(B)) = mu_0 op("rot") bold(J) + mu_0 epsilon_0 partial / (partial t) op("rot") bold(E) = mu_0 op("rot") bold(J) - 1 / c^2 (partial^2 bold(B)) / (partial t^2) $
  です。左辺は $op("div") bold(B) = 0$ から $-nabla^2 bold(B)$ なので、$nabla^2 bold(B) - (1 \/ c^2) partial^2 bold(B) \/ partial t^2 = -mu_0 op("rot") bold(J)$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　場が時間によらなければ、$rho = epsilon_0 op("div") bold(E)$ も $bold(J) = op("rot") bold(B) \/ mu_0$ も時間によらないので、時間による項が消えて、$nabla^2 bold(E) = nabla rho \/ epsilon_0$、$nabla^2 bold(B) = -mu_0 op("rot") bold(J)$ です。静電場では $bold(E) = -nabla phi$、$nabla^2 phi = -rho \/ epsilon_0$（ポアソン方程式）なので、$nabla^2 bold(E) = -nabla (nabla^2 phi) = nabla rho \/ epsilon_0$ で合います。静磁場では $bold(B) = op("rot") bold(A)$、$nabla^2 bold(A) = -mu_0 bold(J)$ なので、$nabla^2 bold(B) = op("rot") (nabla^2 bold(A)) = -mu_0 op("rot") bold(J)$ で合います。
  ]
]
