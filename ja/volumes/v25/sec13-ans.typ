#import "/template/physics.typ": *

#ans-chapter([第13節　等角写像])

#block(breakable:false)[
#answer("s13.1", [13.1], aim: [$f' != 0$ の点では角が、回る向きも含めて保たれ、$f' = 0$ の点では角が変わることを、具体的に計算すること。])[
  #strong[(1)]　$f'(z) = 2 z$ なので $f'(z_0) = 2 (1 + upright(i))$ です。写したあとの1歩は
  $ f'(z_0) h_1 = 2 (1 + upright(i)) upright(i) epsilon = 2 (-1 + upright(i)) epsilon, quad f'(z_0) h_2 = 2 (1 + upright(i)) epsilon $
  です。2つの矢印 $(-1, 1)$ と $(1, 1)$ の内積は $-1 + 1 = 0$ なので、像でも直角に交わります。

  回る向きも比べます。もとの1歩は、$h_1 = upright(i) epsilon$ の偏角が $pi \/ 2$、$h_2 = epsilon$ の偏角が0なので、なす角は $alpha = 0 - pi \/ 2 = -pi \/ 2$ です。

  $h_1$ から $h_2$ へ、時計回りに直角です。写したあとは、$f'(z_0) h_1$ の偏角が $3 pi \/ 4$、$f'(z_0) h_2$ の偏角が $pi \/ 4$ なので、なす角は $pi \/ 4 - 3 pi \/ 4 = -pi \/ 2$ で、やはり時計回りに直角です。

  $f'(z_0) = 2 (1 + upright(i)) = 2 sqrt(2) thin upright(e)^(upright(i) pi \/ 4)$ なので、どちらの1歩も $45 degree$ 回って $2 sqrt(2)$ 倍になっています。

  #strong[(2)]　$z = r$（$r > 0$）は $z^2 = r^2$ で、正の実軸（$arg = 0$）へ写ります。$z = r upright(e)^(upright(i) pi \/ 4)$ は $z^2 = r^2 upright(e)^(upright(i) pi \/ 2)$ で、正の虚軸（$arg = pi \/ 2$）へ写ります。像のなす角は $pi \/ 2$ で、もとの $pi \/ 4$ の2倍です。原点では $f'(0) = 0$ なので、角は保たれません。
]
]

#block(breakable:false)[
#answer("s13.2", [13.2], aim: [値の決め方をそろえたうえで、隅の流れの流れ関数と速さを、極形式で求めること。隅の角の大きさで、隅の近くの流れのふるまいが変わること。])[
  #strong[(1)]　問題の約束どおり $z^n = r^n upright(e)^(upright(i) n theta)$（$0 <= theta <= pi \/ n$）なので
  $ psi = op("Im")(U z^n) = U r^n sin(n theta) $
  です。$theta = 0$ では $sin 0 = 0$、$theta = pi \/ n$ では $sin pi = 0$ なので、どちらの壁の上でも $psi = 0$ で、壁は流線です。

  #strong[(2)]　本文のとおり、$n$ が整数でなくても $dif Phi \/ upright(d) z = n U z^(n - 1)$ です（$z^(n - 1) = r^(n - 1) upright(e)^(upright(i) (n - 1) theta)$ も同じ $theta$ で値を決めます）。$|upright(e)^(upright(i) (n - 1) theta)| = 1$ なので、速さはその絶対値の $n U r^(n - 1)$ です。

  - $n = 3$：速さは $3 U r^2$ で、隅（$r -> 0$）に近づくと0に近づきます。角が $pi$ より小さい隅では、流れが止まります。
  - $n = 1 \/ 2$：隅は $0 <= theta <= 2 pi$ で、$theta = 0$ と $theta = 2 pi$ はどちらも正の実軸です。板は正の実軸の上にあり、縁は原点です。この $theta$ の範囲は、例2の主値（$-pi < theta < pi$）とは違います。速度は $F_x + upright(i) F_y = (U \/ 2) r^(-1 \/ 2) upright(e)^(upright(i) theta \/ 2)$ で、板の下側（$theta -> 2 pi$）では $-x$ 向き、上側（$theta -> 0$）では $+x$ 向きです。流れは板の下側を縁へ向かい、縁を回って上側を遠ざかります。速さは $(U \/ 2) r^(-1 \/ 2)$ で、縁に近づくと無限に大きくなります。板の縁を回りこむ流れは、縁で非常に速くなります。
]
]

#pagebreak(weak:true)
#answer("s13.3", [13.3], aim: [写像で作った解の電場の向きを、板の上下で確かめること。簡単な領域の答えを自分で写して、直角の隅の静電場を求めること。とがった縁とへこんだ隅で、電場の強まり方が逆になること。])[
  #strong[(1)]　主値の平方根は $sqrt(z) = sqrt(r) thin upright(e)^(upright(i) theta \/ 2)$ なので
  $ E_x - upright(i) E_y = A/(2 sqrt(z)) = A/(2 sqrt(r)) upright(e)^(-upright(i) theta \/ 2) $
  です。$theta -> pi$ では $upright(e)^(-upright(i) pi \/ 2) = -upright(i)$ なので、$E_x - upright(i) E_y -> -upright(i) A \/ (2 sqrt(r))$ で、$E_x = 0$、$E_y = A \/ (2 sqrt(r))$ です。$theta -> -pi$ では $upright(e)^(upright(i) pi \/ 2) = upright(i)$ なので、$E_x = 0$、$E_y = -A \/ (2 sqrt(r))$ です。

  どちらも $E_x = 0$ なので、電場は板（$x$ 軸に沿った線）に垂直です。板のすぐ上では $E_y > 0$（上向き）、すぐ下では $E_y < 0$（下向き）なので、どちらも板から離れる向きです。

  電場の強さは $|bold(E)| = A \/ (2 sqrt(r))$ なので、$r$ が $1 \/ 4$ になると $sqrt(r)$ は $1 \/ 2$ になり、電場の強さは2倍になります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　まず $w$ 平面を確かめます。$w = u + upright(i) v$ とすると、$V = op("Re")(upright(i) A w) = -A v$ は実軸（$v = 0$）で0です。電場は $E_u - upright(i) E_v = -upright(d) Phi \/ upright(d) w = -upright(i) A$ から $(E_u, E_v) = (0, A)$ で、導体から離れる上向きに一様です。

  $w = z^2$ を入れると $Phi = upright(i) A z^2$ です。$z^2 = x^2 - y^2 + 2 upright(i) x y$ なので
  $ Phi = upright(i) A (x^2 - y^2) - 2 A x y, quad V = op("Re") Phi = -2 A x y $
  です。正の $x$ 軸（$y = 0$）でも正の $y$ 軸（$x = 0$）でも $V = 0$ で、2枚の板の静電ポテンシャルは0になっています。電場は
  $ E_x - upright(i) E_y = -(dif Phi)/(dif z) = -2 upright(i) A z = 2 A y - 2 upright(i) A x $
  なので、$E_x = 2 A y$、$E_y = 2 A x$、つまり $bold(E) = 2 A (y, x)$ です。強さは $|bold(E)| = 2 A sqrt(x^2 + y^2) = 2 A r$ で、隅（$r -> 0$）に近づくと0に近づきます。

  へこんだ直角の隅では、電場は隅に近づくほど弱くなります。例2のとがった板の縁では、電場が $1 \/ sqrt(r)$ で強くなったので、ちょうど逆です。
  ]
]
