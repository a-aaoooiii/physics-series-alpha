#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [位置が時刻にもよる一般化座標で、位置・運動エネルギー・ラグランジアンを書き、ラグランジュ方程式を導くこと。方程式の意味を、動く支点の立場から読むこと。], back: [第1節（ステップ3〜6、確認問題1.2）、第6節（ステップ2・3、確認問題6.2）、第7巻第6節（慣性力）])[
  #strong[(1)]　平面の点の座標2つに、糸の長さの拘束1本なので、自由度は1で、一般化座標は $theta$ です。支点は $(0, A cos omega t)$ にあるので
  $ x = ell sin theta, quad y = A cos omega t - ell cos theta $
  です。

  #strong[(2)]　$dot(x) = ell dot(theta) cos theta$、$dot(y) = -A omega sin omega t + ell dot(theta) sin theta$ なので
  $ T = 1 / 2 m (ell^2 dot(theta)^2 - 2 A omega ell dot(theta) sin omega t sin theta + A^2 omega^2 sin^2 omega t) $
  です。

  #colbreak()
  #strong[到達テスト 1　解答の続き]

  #strong[(3)]　$U = m g y = m g (A cos omega t - ell cos theta)$ で、$L = T - U$ です。偏微分は
  $ (partial L) / (partial dot(theta)) = m (ell^2 dot(theta) - A omega ell sin omega t sin theta), quad (partial L) / (partial theta) = -m A omega ell dot(theta) sin omega t cos theta - m g ell sin theta $
  です。1つ目を時刻で微分すると、$sin omega t$ と $sin theta$ の両方が変わるので
  $ upright(d) / (upright(d) t) (partial L) / (partial dot(theta)) = m (ell^2 dot.double(theta) - A omega^2 ell cos omega t sin theta - A omega ell dot(theta) sin omega t cos theta) $
  です。引き算すると、$dot(theta)$ を含む項が打ち消し合い
  $ m ell^2 dot.double(theta) - m A omega^2 ell cos omega t sin theta + m g ell sin theta = 0 $
  です。$m ell^2$ で割って
  $ dot.double(theta) = -(g - A omega^2 cos omega t) / ell sin theta $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　支点の加速度は $dot.double(y)_upright(s) = -A omega^2 cos omega t$（上向きを正）です。支点とともに動く立場では、重力 $m g$（下向き）に、慣性力 $-m dot.double(y)_upright(s) = m A omega^2 cos omega t$（上向き）が加わり、下向きの「見かけの重力」は $m (g - A omega^2 cos omega t)$ です。振り子は、重力加速度が時刻とともに $g - A omega^2 cos omega t$ に変わる世界の、ふつうの振り子のように振れます。$A = 0$ なら、ふつうの振り子の式に戻ります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [汎関数の値と変分を計算すること。部分積分でオイラー-ラグランジュ方程式を導いて解き、停留させる関数のほうが $J$ が小さいことを確かめること。], back: [第2節（ステップ3〜5、変分と停留の定義、確認問題2.1）、第3節（ステップ2〜5、定理）、第2巻第7節（双曲線関数）])[
  #strong[(1)]　$J[x] = integral_0^1 (1 + 4 x^2) dif x = 1 + 4 \/ 3 = 7 \/ 3$ です。

  #strong[(2)]　$y = x + epsilon eta$ を入れて $(1 + epsilon eta')^2 + 4 (x + epsilon eta)^2$ を展開すると、$J$ の $epsilon$ の1次の項は
  $ 2 epsilon integral_0^1 (eta' + 4 x eta) dif x $
  です。$integral_0^1 eta' dif x = eta(1) - eta(0) = 0$、$integral_0^1 x dot x (1 - x) dif x = 1 \/ 3 - 1 \/ 4 = 1 \/ 12$ なので
  $ delta J = 2 epsilon times 4 / 12 = (2 epsilon) / 3 $
  です。0ではないので、$J$ は $y = x$ で停留しません。

  #strong[(3)]　一般の $eta$（両端で0）について、1次の変わり方は $delta J = 2 epsilon integral_0^1 (y' eta' + 4 y eta) dif x$ です。部分積分で $integral_0^1 y' eta' dif x = [y' eta]_0^1 - integral_0^1 y'' eta dif x = -integral_0^1 y'' eta dif x$ なので
  $ delta J = 2 epsilon integral_0^1 (4 y - y'') eta dif x $
  です。どんな $eta$ でも0になるのは、$y'' - 4 y = 0$ のときです（第3節ステップ4）。$cosh 2 x$ と $sinh 2 x$ は2回微分すると4倍になるので、解は $y = C_1 cosh 2 x + C_2 sinh 2 x$ で、$y(0) = 0$ から $C_1 = 0$、$y(1) = 1$ から $C_2 = 1 \/ sinh 2$ です。
  $ y = (sinh 2 x) / (sinh 2) $

  #colbreak()
  #strong[到達テスト 2　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$y' = 2 cosh 2 x \/ sinh 2$ なので
  $ y'^2 + 4 y^2 = (4 (cosh^2 2 x + sinh^2 2 x)) / (sinh^2 2) $
  です。定義から $cosh^2 u + sinh^2 u = cosh 2 u$、$sinh 2 u = 2 sinh u cosh u$ なので
  $ J = 4 / (sinh^2 2) integral_0^1 cosh 4 x dif x = (sinh 4) / (sinh^2 2) = (2 cosh 2) / (sinh 2) $
  です。$upright(e)^2 approx 7.39$、$upright(e)^(-2) approx 0.135$ から $cosh 2 approx 3.76$、$sinh 2 approx 3.63$ で、$J approx 2.07$ です。(1) の $7 \/ 3 approx 2.33$ より小さく、停留させる関数のほうが $J$ が小さくなっています。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [$x$ を含まない $f$ の第一積分を導き、解を確かめること。第一積分が一定でも解でない場合を見分けること。最速降下線が早い理由を言葉で説明すること。], back: [第4節（ステップ1〜4、第一積分の定義、手が止まりやすいところ、よくある誤解）])[
  #strong[(1)]　長さ $dif s = sqrt(1 + y'^2) dif x$ の部分を進む時間は $dif s \/ (k y)$ なので、全体では $J \/ k$ です（第2節ステップ2と同じ考え方）。$f = sqrt(1 + y'^2) \/ y$ は $x$ を含みません。$partial f \/ partial y' = y' \/ (y sqrt(1 + y'^2))$ なので、2つ目の項の分母を $y sqrt(1 + y'^2)$ にそろえて
  $ H = y'^2 / (y sqrt(1 + y'^2)) - sqrt(1 + y'^2) / y = (y'^2 - 1 - y'^2) / (y sqrt(1 + y'^2)) = -1 / (y sqrt(1 + y'^2)) $
  です。$H$ が一定なので、$y sqrt(1 + y'^2)$ も一定です。

  #strong[(2)]　円の式を $x$ で微分すると $2 (x - x_0) + 2 y y' = 0$ なので、$y' = -(x - x_0) \/ y$ です。
  $ 1 + y'^2 = (y^2 + (x - x_0)^2) / y^2 = R^2 / y^2 $
  なので、$y sqrt(1 + y'^2) = y times R \/ y = R$ で一定です。$y>0$ なので、$sqrt(y^2)=y$ としました。

  ここで念のため、停留の条件にも戻ってみましょう。円の弧では $y sqrt(1 + y'^2)=R$ なので、$partial f \/ partial y'=y' \/ R$。$x-x_0+y y'=0$ をもう1回微分すると
  $ 1+y'^2+y y''=0, quad y''=-R^2/y^3 . $
  よって $upright(d) \/ upright(d)x (partial f \/ partial y')=y'' \/ R=-R \/ y^3$ です。$partial f \/ partial y=-sqrt(1+y'^2) \/ y^2$ も同じ値なので、頂点を含めて方程式を満たします。

  #colbreak()
  #strong[到達テスト 3　解答の続き]

  #strong[(3)]　$f$ を $y$ で偏微分すると $-sqrt(1 + y'^2) \/ y^2$ です。$y = h$ では $y' = 0$ で、$partial f \/ partial y'$ も0なので、方程式の左辺は
  $ upright(d) / (upright(d) x) (0) - (-1 / h^2) = 1 / h^2 != 0 $
  で、方程式を満たしません。第一積分を微分すると「$y'$ × 方程式の左辺」になるので（第4節ステップ1）、$y' = 0$ の関数では、方程式を満たさなくても $H$ は一定になってしまいます。

  物理で言えば、上ほど光が速いので、水平にまっすぐ進むより、少し上へふくらんで進むほうが早く着きます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　出発点から下がった深さを $y$ とすると、速さはその深さだけで決まり（$v = sqrt(2 g y)$）、道の形によりません。サイクロイドは、はじめに急に下るので、早いうちに深く下がって速くなり、残りの長い道のりを速い速さで進みます。線分は短い道ですが、はじめの下りがゆるやかで、速くなるのに時間がかかります。かかる時間は「長さ ÷ 速さ」の合計なので、少し長くても、速さをかせぐサイクロイドのほうが早く着きます。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [作用の停留から運動方程式を導くこと。力を受けない物体の実際の動きで、作用を計算すること。停留と最小の違いを説明すること。], back: [第5節（ステップ2・4、#study-ref("read-7")[解説例「真上に投げたボールの作用」]、定理、よくある誤解、確認問題5.3）])[
  #strong[(1)]　$L$ を $dot(x)$ と $x$ で偏微分すると
  $ (partial L) / (partial dot(x)) = m dot(x), quad (partial L) / (partial x) = -(dif U) / (dif x) $
  なので、オイラー-ラグランジュ方程式は $upright(d) \/ upright(d) t (m dot(x)) + upright(d) U \/ upright(d) x = 0$、つまり $m dot.double(x) = -upright(d) U \/ upright(d) x$ です。

  #strong[(2)]　実際の動きでは速度は一定の $D \/ tau$ なので
  $ S = integral_0^tau 1 / 2 m (D / tau)^2 dif t = (m D^2) / (2 tau) $
  です（問題で $U=0$ と決めたので、ラグランジアンは運動エネルギーだけです）。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　角振動数 $omega$ の単振動で、時刻0と $t_2$ にどちらも $x = 0$ になる、止まったままの動きを考えます。これは運動方程式を満たすので、両端を固定したどのずらし方に対しても作用は停留します。そこで、これを $epsilon sin (pi t \/ t_2)$ でずらすと、作用は $(m epsilon^2 \/ 2)((pi \/ t_2)^2 - omega^2)(t_2 \/ 2)$ です。どの $t_2$ でも1次の項はなく、作用は停留します。ところが、$t_2$ が半周期 $pi \/ omega$ より長いと係数が負になり、ずらすと作用が減ります。実際の動きは作用を最小にしていないのに、運動方程式は満たしています。運動を決めるのは、最小ではなく停留です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [曲面の上の運動で一般化座標を選び、その座標でラグランジュ方程式が成り立つ理由を説明して、方程式を立てること。循環座標から保存量を見つけ、有効ポテンシャルで円運動を求めること。], back: [第1節（自由度、一般化座標）、第6節（ステップ1・2・5）、第7節（ステップ2〜4、循環座標の定義、よくある誤解）])[
  #strong[(1)]　空間の点の座標3つに、面の上にある拘束1本なので、自由度は2です。軸からの距離は $s sin alpha$、高さは $s cos alpha$ です。速度は、面に沿って頂点から遠ざかる向きの $dot(s)$ と、軸のまわりに回る向きの $s sin alpha dot dot(phi)$ に分かれ、2つは垂直なので
  $ T = 1 / 2 m (dot(s)^2 + s^2 sin^2 alpha dot(phi)^2), quad U = m g s cos alpha $
  です。

  #strong[(2)]　$s$ について、$partial L \/ partial dot(s) = m dot(s)$、$partial L \/ partial s = m s sin^2 alpha dot(phi)^2 - m g cos alpha$ なので
  $ m dot.double(s) = m s sin^2 alpha dot(phi)^2 - m g cos alpha $
  です。$phi$ について、$partial L \/ partial dot(phi) = m s^2 sin^2 alpha dot(phi)$、$partial L \/ partial phi = 0$ なので、$upright(d) \/ upright(d) t (m s^2 sin^2 alpha dot(phi)) = 0$ です。$s$ と $phi$ でもラグランジュ方程式が成り立つのは、作用 $S = integral (T - U) dif t$ が、同じ動き方ならどの座標で書いても同じ値で、停留するかどうかも座標の選び方によらないからです（第6節ステップ1）。

  垂直抗力は面に垂直で、拘束が許す向き（$s$ と $phi$ を変える向き）と垂直なので、ラグランジアンに入れなくてよく、式にも出てきません（第6節ステップ5）。

  #colbreak()
  #strong[到達テスト 5　解答の続き]

  #strong[(3)]　$L$ は $phi$ を含まないので、$phi$ が循環座標です。$p_phi = m s^2 sin^2 alpha dot(phi) = m (s sin alpha)^2 dot(phi)$ は、鉛直な軸のまわりの角運動量です。重力は軸と平行、垂直抗力は軸を含む平面の中にあるので、どちらも軸のまわりのトルクをもたず、この角運動量は一定です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$s$ の方程式に $dot(phi) = p_phi \/ (m s^2 sin^2 alpha)$ を入れると（方程式を出したあとで入れます）
  $ m dot.double(s) = p_phi^2 / (m s^3 sin^2 alpha) - m g cos alpha = -upright(d) / (upright(d) s) U_"eff", quad U_"eff" (s) = m g s cos alpha + p_phi^2 / (2 m s^2 sin^2 alpha) $
  です。水平な円を描くのは $U_"eff"$ が最も小さい点で、$upright(d) U_"eff" \/ upright(d) s = 0$ から
  $ s_0 = (p_phi^2 / (m^2 g sin^2 alpha cos alpha))^(1 \/ 3) $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [未定乗数法で条件つきの最大を求めること。拘束を足したラグランジアンから拘束力を求め、物体が面を離れる条件を出すこと。積分の拘束を1つの乗数で扱う理由を説明し、第一積分から懸垂線を確かめること。], back: [第4節（ステップ1・5・6、第一積分の定義）、第8節（ステップ1〜5、未定乗数法と拘束力と懸垂線の定義、確認問題8.1〜8.3）])[
  #strong[(1)]　$f = 4 x y$、$h = x^2 + y^2 - R^2$ として、$nabla f = lambda nabla h$ から $4 y = 2 lambda x$、$4 x = 2 lambda y$ です。2つの式の比から $y \/ x = x \/ y$、つまり $x^2 = y^2$ で、$x = y > 0$ です。条件から $x = y = R \/ sqrt(2)$ で、ここで $4 x y=2 R^2-2(x-y)^2$ なので、確かに面積の最大値は $4 times R^2 \/ 2 = 2 R^2$（正方形）です。

  #strong[(2)]　鉛直な平面で、物体の位置を $(r sin theta, r cos theta)$ と書きます（$theta$ は鉛直上向きから測ります）。運動エネルギーとポテンシャルエネルギーは
  $ T = 1 / 2 m (dot(r)^2 + r^2 dot(theta)^2), quad U = m g r cos theta $
  です。拘束の条件を $h = r - R = 0$ として、第8節ステップ2と同じように乗数をかけて足した $L' = T - U + lambda h$（「′」は微分の印ではありません）の $r$ の方程式は
  $ m dot.double(r) - m r dot(theta)^2 + m g cos theta - lambda = 0 $
  です。拘束の上では $r = R$、$dot.double(r) = 0$ なので、$lambda = m g cos theta - m R dot(theta)^2$ です。拘束力 $lambda nabla h$ は、中心から外向きの単位ベクトルの $lambda$ 倍なので、$lambda$ がそのまま垂直抗力の大きさです。

  球面は止まっていて、拘束力は仕事をしないので、力学的エネルギーは保存されます。初速度が厳密に0なら頂上で静止します。ここでは初めの運動エネルギーを0に近づけた極限で、頂上から $R (1 - cos theta)$ 下がったところでは $(1 \/ 2) m R^2 dot(theta)^2 = m g R (1 - cos theta)$ です。入れると
  $ lambda = m g cos theta - 2 m g (1 - cos theta) = m g (3 cos theta - 2) $
  です。垂直抗力は負になれないので、$lambda = 0$、つまり $cos theta = 2 \/ 3$（約 48°）で物体は球面を離れます。

  #colbreak()
  #strong[到達テスト 6　解答の続き]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　長さの条件は、ある点の座標の条件ではなく、曲線全体で決まる1つの数（長さ）が決まった値になるという、ただ1本の式です。条件が1本なので、関数の値がたくさんあっても、乗数は1つ（定数）で足ります（第8節ステップ4）。$f = (y - lambda) sqrt(1 + y'^2)$ は $x$ を含まず、$partial f \/ partial y' = (y - lambda) y' \/ sqrt(1 + y'^2)$ なので、第一積分は
  $ H = ((y - lambda) y'^2) / sqrt(1 + y'^2) - (y - lambda) sqrt(1 + y'^2) = -(y - lambda) / sqrt(1 + y'^2) $
  です。$y = lambda + c cosh (x \/ c)$ では $sqrt(1 + y'^2) = cosh (x \/ c)$ なので、$H = -c$ で一定です。$y'=sinh(x \/ c)$ は中央以外で0にならず、そこでは元の方程式も満たします。中央でも方程式の両辺は連続なので、左右から近づければ等しくなります。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [回る拘束のある問題でラグランジアンを書き、つり合いと小さな振動を求めること。回転系の見方で、遠心力とコリオリ力を読むこと。], back: [第1節（ステップ4）、第6節（確認問題6.1）、第9節（ステップ3〜5、よくある誤解）])[
  #strong[(1)]　速さの2乗は $dot(r)^2 + r^2 Omega^2$ なので
  $ L = 1 / 2 m (dot(r)^2 + r^2 Omega^2) - 1 / 2 k (r - r_0)^2 $
  です。$partial L \/ partial dot(r) = m dot(r)$、$partial L \/ partial r = m r Omega^2 - k (r - r_0)$ なので、$m dot.double(r) = m r Omega^2 - k (r - r_0)$ です。

  #strong[(2)]　つり合いでは $m r_upright(e) Omega^2 = k (r_upright(e) - r_0)$ なので、$r_upright(e) = k r_0 \/ (k - m Omega^2)$ です。$r = r_upright(e) + xi$ とすると $m dot.double(xi) = -(k - m Omega^2) xi$ で、角振動数は $sqrt(k \/ m - Omega^2)$ です。

  #strong[(3)]　$m r Omega^2$ は、棒とともに回る座標系から見た遠心力（軸から遠ざかる向き）です。その座標系では、ビーズの棒に沿う速度は $dot(r)$ なので、棒に垂直な向きに、大きさ $2 m Omega |dot(r)|$ のコリオリ力を受けます。ビーズは棒の向きと垂直には動かないので、棒がビーズを横から押す力がこれを打ち消し、その大きさは $2 m Omega |dot(r)|$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$m Omega^2 = 0.10 times 25$~N/m $= 2.5$~N/m なので、$r_upright(e) = 10 times 0.20 \/ (10 - 2.5)$~m $approx 0.27$~m、角振動数は $sqrt(100 - 25)$~rad/s $= sqrt(75)$~rad/s $approx 8.7$~rad/s です。$Omega >= sqrt(k \/ m) = 10$~rad/s では $k - m Omega^2 <= 0$ で、つり合いの位置がありません。外へ向かう遠心力 $m Omega^2 r$ が、どの位置でもばねの力 $k (r - r_0)$ より大きい（差は $(m Omega^2 - k) r + k r_0 > 0$）ので、ビーズは外へすべり出し続けます。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [2重振り子のラグランジアンを書き、振れが小さいときの基準振動を、行列式が0の条件から求めること。振れが大きいときに1次の近似が使えないことを説明すること。], back: [第10節（ステップ1〜6、図10.2・10.3、よくある誤解、確認問題10.3）])[
  #strong[(1)]　右向きを $x$、上向きを $y$、支点を原点とします。上のおもりの座標は
  $ x_1=ell_1 sin theta_1, quad y_1=-ell_1 cos theta_1 , $
  下のおもりの座標は $x_2=x_1+ell_2 sin theta_2$、$y_2=y_1-ell_2 cos theta_2$ です。これを微分して、下のおもりの速さの2乗を求めます。
  $ dot(x)_2^2+dot(y)_2^2 &= ell_1^2 dot(theta)_1^2+ell_2^2 dot(theta)_2^2 \
    &quad + 2 ell_1 ell_2 dot(theta)_1 dot(theta)_2 cos(theta_1-theta_2). $
  最後の項には $cos theta_1 cos theta_2+sin theta_1 sin theta_2=cos(theta_1-theta_2)$ を使いました。上のおもりの速さの2乗は $ell_1^2 dot(theta)_1^2$。上下の運動エネルギーを足し、高さから $U=m g (y_1+y_2)$ を求めると
  $ T = m ell_1^2 dot(theta)_1^2 + 1 / 2 m ell_2^2 dot(theta)_2^2 + m ell_1 ell_2 dot(theta)_1 dot(theta)_2 cos(theta_1 - theta_2), quad U = -2 m g ell_1 cos theta_1 - m g ell_2 cos theta_2 $
  です。

  #strong[(2)]　角と角速度が小さいとき、方程式の1次の項は、$L=T-U$ の2次の項から出ます。$T$ の最後の項は角速度2つの積を含むので、$cos(theta_1-theta_2)$ を1とおきます。$U$ では $cos theta_j approx 1-theta_j^2 \/ 2$ とし、定数を除きます。例えば上の棒については
  $ (partial L)/(partial dot(theta)_1) &approx 2 m ell_1^2 dot(theta)_1+m ell_1 ell_2 dot(theta)_2, \
     (partial L)/(partial theta_1) &approx -2m g ell_1 theta_1 . $
  1行目を時間で微分して2行目と等しいとおき、$m ell_1$ で割ります。下の棒でも同様に計算して $m ell_2$ で割ると
  $ 2 ell_1 dot.double(theta)_1 + ell_2 dot.double(theta)_2 + 2 g theta_1 = 0, quad ell_1 dot.double(theta)_1 + ell_2 dot.double(theta)_2 + g theta_2 = 0 $
  です。

  #colbreak()
  #strong[到達テスト 8　解答の続き]

  #strong[(3)]　$theta_j = a_j cos(omega t - phi)$ を入れると
  $ (2 g - 2 ell_1 omega^2) a_1 - ell_2 omega^2 a_2 = 0, quad -ell_1 omega^2 a_1 + (g - ell_2 omega^2) a_2 = 0 $
  です。行列式が0の条件を展開して整理すると
  $ ell_1 ell_2 omega^4 - 2 g (ell_1 + ell_2) omega^2 + 2 g^2 = 0 $
  です。$omega^2$ の2次方程式で、判別式 $4 g^2 (ell_1 + ell_2)^2 - 8 g^2 ell_1 ell_2$ は $4 g^2 (ell_1^2 + ell_2^2)$ に等しいので、解の公式に $ell_1 = 0.30$、$ell_2 = 0.40$（m）を入れると
  $ omega^2 = (g ((ell_1 + ell_2) plus.minus sqrt(ell_1^2 + ell_2^2))) / (ell_1 ell_2) = (9.8 times (0.70 plus.minus 0.50)) / 0.12 space "1/s"^2 $
  から、$omega^2 approx 16.3$ と $98$（単位 $1 \/ "s"^2$）、角振動数は約 4.0 rad/s と約 9.9 rad/s です。

  形は2つ目の式から $a_2 \/ a_1 = ell_1 omega^2 \/ (g - ell_2 omega^2)$ で、ゆっくりの振動では $4.9 \/ 3.27 approx 1.5$（同じ向き）、速い振動では $29.4 \/ (-29.4) = -1$（逆向きで同じ角）です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　(2) では $L$ を2次まで残しました。例えば $U$ の $theta_j^4$ の項や、$T$ の $dot(theta)_1 dot(theta)_2 (theta_1-theta_2)^2$ に比例する項を落としています。

  第10節ステップ3の厳密な運動方程式から始めても同じです。$sin theta_j approx theta_j$、$cos(theta_1-theta_2) approx 1$ とし、$dot(theta)_j^2 sin(theta_1-theta_2)$ を含む項は3次から始まるので落とすと、(2) の1次の式になります。
  振れが大きいとこれらの近似が成り立たず、方程式は非線形のままで、基準振動の重ね合わせとして解けません。そこで数値計算を使います。第10節の図10.3の例では、初期条件のわずかな違いが時間とともにふくらみ、やがてまったく違う動きになります。振れが大きければ必ずこうなるとは限りません。
  ]
]
