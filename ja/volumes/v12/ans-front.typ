#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#answer("in1", [1], kind: [入口テスト], aim: [部分積分で、積の積分を計算すること。1次の近似で、振り子の式を単振動の式にし、角振動数を読むこと。双曲線関数を定義から微分し、基本の関係式を示すこと。], back: [第1巻第6節（部分積分）、第2巻第1節（1次の近似）、第3巻第5節（単振動、振り子）、第2巻第7節（双曲線関数）。この巻では、部分積分を第3・5節、1次の近似を第2・3・10節、単振動と振り子を第5・6・9・10節、双曲線関数を第4・6・8節で使います])[
  #strong[(1)]　$x$ を微分し、$upright(e)^x$ を積分する向きに部分積分すると
  $ integral_0^1 x upright(e)^x dif x = [x upright(e)^x]_0^1 - integral_0^1 upright(e)^x dif x = upright(e) - (upright(e) - 1) = 1 $
  です。

  #strong[(2)]　$sin theta$ の $theta = 0$ での傾きは $cos 0 = 1$ なので、$theta$ について1次の近似で $sin theta approx theta$ です。式は $upright(d)^2 theta \/ upright(d) t^2 = -(g \/ ell) theta$ になり、ばねの $upright(d)^2 x \/ upright(d) t^2 = -(k \/ m) x$ と同じ形の単振動の式です。角振動数は $omega = sqrt(g \/ ell)$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$upright(e)^(-u)$ を微分すると $-upright(e)^(-u)$ なので
  $ upright(d) / (upright(d) u) cosh u = (upright(e)^u - upright(e)^(-u)) / 2 = sinh u, quad upright(d) / (upright(d) u) sinh u = (upright(e)^u + upright(e)^(-u)) / 2 = cosh u $
  です。$upright(e)^u upright(e)^(-u) = 1$ を使って2乗を展開すると
  $ cosh^2 u - sinh^2 u = (upright(e)^(2 u) + 2 + upright(e)^(-2 u)) / 4 - (upright(e)^(2 u) - 2 + upright(e)^(-2 u)) / 4 = 4 / 4 = 1 $
  です。
  ]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [偏微分と多変数の連鎖律を計算すること。直接代入した結果と比べて確かめること。], back: [第4巻第6節（偏微分）、第4巻第7節（多変数の連鎖律）。この巻では、連鎖律を第1・3・4節で、偏微分を第2節から最後の節まで使います])[
  #strong[(1)]　$y$ を止めて $x$ で微分したもの、$x$ を止めて $y$ で微分したものは
  $ (partial f) / (partial x) = 2 x y, quad (partial f) / (partial y) = x^2 + 3 y^2 $
  です。

  #strong[(2)]　連鎖律から
  $ (dif f) / (dif t) = (partial f) / (partial x) (dif x) / (dif t) + (partial f) / (partial y) (dif y) / (dif t) = 2 x y (-sin t) + (x^2 + 3 y^2) cos t $
  です。$t = 0$ では $x = 1$、$y = 0$ なので、右辺の第1項は0、第2項は1で、値は1です。

  確かめに、先に $x$、$y$ を入れると $f = cos^2 t sin t + sin^3 t = sin t (cos^2 t + sin^2 t) = sin t$ で、これを微分すると $cos t$、$t = 0$ で1です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [ポテンシャルエネルギーの勾配から力を求めること。勾配が等高線に垂直であることを確かめること。], back: [第4巻第8節（勾配と等高線）、第4巻第10節（3次元のポテンシャル）。この巻では第5・8節で使います])[
  #strong[(1)]　勾配は $nabla U = (k x, 4 k y)$ なので、点 $(1, 1)$ では $nabla U = (k, 4 k)$、力は $bold(F) = -nabla U = (-k, -4 k)$ です。

  #strong[(2)]　点 $(1, 1)$ を通る等高線は $x^2 + 4 y^2 = 5$ です。等高線に沿って $x$、$y$ を少し動かすと、$2 x dif x + 8 y dif y = 0$ なので、接線の向きは $(dif x, dif y) prop (8 y, -2 x)$、点 $(1, 1)$ では $(8, -2)$、つまり $(4, -1)$ の向きです。$nabla U = (k, 4 k)$ との内積は $4 k - 4 k = 0$ で、垂直です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [極座標で速さと角運動量を求めること。中心力で角運動量が保存される理由と、遠心力の向きを確かめること。], back: [第6巻第4節（極座標の速度と加速度）、第5巻第5節（角運動量保存則）、第7巻第7節（遠心力）。この巻では第1・6・7・9節で使います])[
  #strong[(1)]　$upright(d) r \/ upright(d) t = 0$、$r (dif phi \/ upright(d) t) = 2.0 times 3.0$~m/s $= 6.0$~m/s なので、速さは 6.0 m/s です。角運動量は $m r^2 (dif phi \/ upright(d) t) = m times 4.0 times 3.0 = 12 m$ で、$m$ を kg で測ると、単位は $"kg" dot "m"^2"/s"$ です。

  原点のまわりのトルクは $bold(r) times bold(F)$ で、中心力 $bold(F)$ は $bold(r)$ と平行（または反平行）なので、外積は0です。

  角運動量の変わる速さはトルクに等しいので、角運動量は一定です。

  #strong[(2)]　大きさは $m omega^2 r$ で、向きは回転の軸から遠ざかる向きです。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [連成振動の基準振動を、連立1次方程式が0以外の解をもつ条件（行列式が0）から求めること。], back: [第9巻第7節（連成振動、基準振動）、第8巻第5節（行列式）。この巻では第10節で使います])[
  #strong[(1)]　運動方程式に $x_j = a_j cos(omega t - phi)$ を入れます。$t$ で2回微分すると $-omega^2 x_j$ になるので、$cos(omega t - phi)$ で割ると
  $ (2 k - m omega^2) a_1 - k a_2 = 0, quad -k a_1 + (2 k - m omega^2) a_2 = 0 $
  です。$a_1 = a_2 = 0$ 以外の解があるのは、係数の行列式 $(2 k - m omega^2)^2 - k^2$ が0のときで、$2 k - m omega^2 = plus.minus k$ から、$omega^2 = k \/ m$ と $omega^2 = 3 k \/ m$ です。

  #strong[(2)]　$omega^2 = k \/ m$ のとき、1つ目の式は $k a_1 - k a_2 = 0$ なので、$a_2 \/ a_1 = 1$（同じ向き）です。$omega^2 = 3 k \/ m$ では $-k a_1 - k a_2 = 0$ で、$a_2 \/ a_1 = -1$（逆向き）です。
]
]
