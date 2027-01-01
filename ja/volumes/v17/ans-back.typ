#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [2つの点電荷から受ける力を重ね合わせ、対称性で打ち消す成分を見つけること。1次の近似で、つり合いの点のまわりの運動が振動になるか、離れていくかを調べること。], back: [第1節（クーロンの法則、ステップ2、#study-ref("read-2")[解説例「2つの電荷から受ける力」]）、第2節（#study-ref("read-5")[解説例「同じ電荷が2つあるときの電場」]）、第2巻第1節（1次の近似）、第3巻第5・11節（単振動、平衡点の安定性）])[
  #strong[(1)]　物体の位置を $bold(r) = (0, 0, z)$ とすると、$(plus.minus a, 0, 0)$ の電荷について $bold(r) - bold(r)_i = (minus.plus a, 0, z)$ で、大きさはどちらも $sqrt(z^2 + a^2)$ です。物体の電荷は $-q$ なので
  $ bold(F) = (-q Q) / (4 pi epsilon_0 (z^2 + a^2)^(3\/2)) ((-a, 0, z) + (a, 0, z)) = (0, 0, -(2 Q q z) / (4 pi epsilon_0 (z^2 + a^2)^(3\/2))) $
  です。$x$ 成分は打ち消し合い、$z$ 成分は原点へ引きもどす向きです。

  #strong[(2)]　$|z|$ が $a$ よりずっと小さいと、$(z^2 + a^2)^(3\/2) approx a^3$ なので、運動方程式と、その単振動の角振動数は
  $ m (dif^2 z) / (dif t^2) = -(2 Q q) / (4 pi epsilon_0 a^3) z, quad omega = sqrt((2 Q q) / (4 pi epsilon_0 m a^3)) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　物体を $(delta, 0, 0)$ に置くと、右の電荷（距離 $a - delta$）には右向きに、左の電荷（距離 $a + delta$）には左向きに引かれます。$x$ 成分の合計は
  $ F_x = (Q q) / (4 pi epsilon_0) (1 / (a - delta)^2 - 1 / (a + delta)^2) $
  です。1次の近似で $1 \/ (a minus.plus delta)^2 = (1 \/ a^2)(1 minus.plus delta \/ a)^(-2) approx (1 \/ a^2)(1 plus.minus 2 delta \/ a)$ なので
  $ F_x approx (Q q) / (4 pi epsilon_0 a^2) times (4 delta) / a = (Q q delta) / (pi epsilon_0 a^3) $
  です。力はずらした向きと同じ向きで、物体はさらに離れていきます。原点は、$z$ 軸の向きのずれには安定ですが、$x$ 軸の向きのずれには不安定です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [円環を、大きな円板から小さな円板を引いたものとみて、円板の軸の上の電場の式を重ね合わせること。近くと遠くの2つの極限を、1次の近似で調べること。無限に広い平面の電場を、円柱の閉じた面のガウスの法則で求めること。], back: [第3節（ステップ5〜7、円板の電場と遠くの近似、無限に広い平面）、第5節（ステップ4）、第2節（ステップ2、重ね合わせ）、第2巻第1節（1次の近似）])[
  #strong[(1)]　円環は、半径 $2 a$ の円板から、半径 $a$ の円板を取り除いたものです。半径 $b$ の円板の軸の上の電場は $(sigma \/ (2 epsilon_0))(1 - z \/ sqrt(z^2 + b^2))$ なので、引き算すると
  $ E_z = sigma / (2 epsilon_0) (z / sqrt(z^2 + a^2) - z / sqrt(z^2 + 4 a^2)) $
  です（向きは、円環から遠ざかる $z$ の正の向き）。

  #strong[(2)]　$z$ が $a$ よりずっと小さいと、$sqrt(z^2 + a^2) approx a$、$sqrt(z^2 + 4 a^2) approx 2 a$ なので
  $ E_z approx (sigma z) / (2 epsilon_0) (1 / a - 1 / (2 a)) = sigma / (4 epsilon_0 a) z $
  で、比例の係数は $sigma \/ (4 epsilon_0 a)$ です。中心の穴の上では、電場は0から始まって、$z$ に比例して増えます。

  #colbreak()
  #strong[到達テスト 2　解答の続き]

  #strong[(3)]　$z$ が $a$ よりずっと大きいとき、$a^2 \/ z^2$ についての1次の近似で
  $ z / sqrt(z^2 + a^2) = (1 + a^2 / z^2)^(-1\/2) approx 1 - a^2 / (2 z^2), quad z / sqrt(z^2 + 4 a^2) approx 1 - (2 a^2) / z^2 $
  です。差は $3 a^2 \/ (2 z^2)$ なので
  $ E_z approx sigma / (2 epsilon_0) times (3 a^2) / (2 z^2) = (3 pi a^2 sigma) / (4 pi epsilon_0 z^2) $
  です。円環の面積は $pi (2 a)^2 - pi a^2 = 3 pi a^2$ なので、全電荷は $3 pi a^2 sigma$ で、点電荷の電場に近づいています。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　(1) の第2項の $4 a^2$ は外側の半径の2乗です。半径を限りなく大きくすると第2項は0に近づき、$z$ が $a$ よりずっと大きいと、$E_z$ は $sigma \/ (2 epsilon_0)$ に近づきます。ガウスの法則では、平面をはさむ断面積 $A$ の円柱をとります。電場は平面に垂直で、上と下で大きさ $E$ が同じで向きが逆です。側面からは出ていかず、上下の面から $E A$ ずつ出ていくので、$2 E A = sigma A \/ epsilon_0$ から $E = sigma \/ (2 epsilon_0)$ で、一致します。$z$ 成分は、平面の下の $-sigma \/ (2 epsilon_0)$ から上の $sigma \/ (2 epsilon_0)$ へ、$sigma \/ epsilon_0$ だけ跳びます。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [一様に帯電した球の中の電場を、ガウスの法則でベクトルの形に書くこと。空洞を「負の電荷の球を重ねたもの」とみて、重ね合わせで電場を求めること。電場が0でなくても流束が0になること、対称性がないとガウスの法則だけでは電場が決まらないことを説明すること。], back: [第5節（ステップ1・2、#study-ref("read-11")[解説例「一様に帯電した球」]、「ガウスの法則だけでは決まらないとき」の項）、第4節（ステップ4、よくある誤解）、第2節（ステップ2、重ね合わせ）])[
  #strong[(1)]　電荷は球対称なので、電場は $bold(E) = E(r) hat(bold(r))$ の形です。半径 $r$（$r < R$）の球面にガウスの法則を使うと、中の電荷は $rho times (4 \/ 3) pi r^3$ なので
  $ E(r) times 4 pi r^2 = (4 pi r^3 rho) / (3 epsilon_0), quad E(r) = (rho r) / (3 epsilon_0) $
  です。$r hat(bold(r)) = bold(r)$ なので、$bold(E) = rho bold(r) \/ (3 epsilon_0)$ です。

  #strong[(2)]　空洞のある球は、「空洞のない一様な球（電荷密度 $rho$）」と、「空洞の場所にある、電荷密度 $-rho$ の小さな球」を重ねたものです。空洞の中の点 $bold(r)$ では、大きな球の電場は (1) から $rho bold(r) \/ (3 epsilon_0)$ です。小さな球の電場は、その中心 $bold(c)$ から測った位置 $bold(r) - bold(c)$ を使って、(1) と同じく $-rho (bold(r) - bold(c)) \/ (3 epsilon_0)$ です。足すと
  $ bold(E) = (rho bold(r)) / (3 epsilon_0) - (rho (bold(r) - bold(c))) / (3 epsilon_0) = (rho bold(c)) / (3 epsilon_0) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　(2) の結果には $bold(r)$ が入っていないので、空洞の中の電場は、どこでも同じ向きと大きさをもちます。向きは、大きな球の中心から空洞の中心へ向かう $bold(c)$ の向きで、大きさは $rho abs(bold(c)) \/ (3 epsilon_0)$ です。空洞の中の電場は一様です。

  空洞の表面の中に電荷はないので、正味の流束は0です。一様な電場は、表面の一方から入った分だけ反対側から出るので、電場が0でなくても流束は0です。

  空洞のある球は球対称ではなく、表面の上で $bold(E) dot hat(bold(n))$ が一定にならないので、流束から電場は決まりません。

  そこで (2) では、2つの球の電場を重ね合わせました。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [電場から、ガウスの法則の微分形で電荷密度を求めること。積分形で中の電荷を求め、全電荷が0になる意味を説明すること。放射状の電場の回転が0であることを説明し、ポテンシャルを線積分で求めること。], back: [第6節（ステップ1〜3、#study-ref("read-15")[解説例「電場から電荷密度を求める」]）、第4・5節（ガウスの法則、球対称な電荷）、第7節（ステップ1〜4）])[
  #strong[(1)]　まず $r>0$ で、球対称な場の発散 $(1 \/ r^2) dif (r^2 E) \/ upright(d) r$ を使います。$r^2 E = (E_0 \/ a) r^3 ee^(-r\/a)$ を微分すると
  $ dif / (dif r) (r^3 ee^(-r\/a)) = 3 r^2 ee^(-r\/a) - r^3 / a ee^(-r\/a) $
  なので
  $ rho = epsilon_0 / r^2 E_0 / a (3 r^2 - r^3 / a) ee^(-r\/a) = (epsilon_0 E_0) / a (3 - r / a) ee^(-r\/a) $
  です。

  #strong[(2)]　$ee^(-r\/a) > 0$ なので、符号は $3 - r \/ a$ で決まります。$r < 3 a$ で正、$r > 3 a$ で負です。

  #colbreak()
  #strong[到達テスト 4　解答の続き]

  #strong[(3)]　半径 $r$ の球面の流束は $E(r) times 4 pi r^2$ なので、ガウスの法則から
  $ Q(r) = 4 pi epsilon_0 r^2 E(r) = (4 pi epsilon_0 E_0) / a r^3 ee^(-r\/a) $
  です。$r -> infinity$ では、$ee^(-r\/a)$ が $r^3$ よりずっと速く0に近づくので、$Q(r) -> 0$ です。中心の近くの正の電荷と、外側に広がった負の電荷が、全体としてちょうど打ち消し合っています。

  遠くの電場が、点電荷のように $1 \/ r^2$ で残らず、指数関数で速く消えるのは、このためです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　原点では $bold(E)=(E_0\/a) ee^(-r\/a) (x,y,z)$ から、各成分を対応する座標で微分すると $E_0\/a$、他の座標で微分すると0です。したがって発散は $3E_0\/a$ で (1) と合い、回転は0です。$r>0$ では電場は中心から放射状で、大きさは $r$ だけで決まるので、$bold(E) = g(r) bold(r)$（$g = E \/ r$）と書けます。第7節ステップ1 と同じく、回転の $z$ 成分は $(g' \/ r)(y x - x y) = 0$ で、ほかの成分も0です。空間全体は単連結なので、ポテンシャルが決まります。半直線にそって無限遠から中心まで線積分し、$r \/ a = t$ とおくと
  $ phi(0) = -integral_infinity^0 E(r) dif r = E_0 a integral_0^infinity t ee^(-t) dif t = E_0 a $
  です（$integral_0^infinity t ee^(-t) dif t = 1$ は部分積分で求まります）。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [円板の軸の上のポテンシャルを使い、エネルギー保存則で、電場で押し出される物体の速さを求めること。], back: [第8節（ステップ3、円板のポテンシャル）、第7節（ステップ5、電荷のポテンシャルエネルギーとエネルギー保存則）])[
  #strong[(1)]　円板を、半径 $s'$、幅 $dif s'$ の細い円輪に分けます。円輪の電荷は $sigma 2 pi s' dif s'$ で、どの部分も軸の上の点から距離 $sqrt(z^2 + s'^2)$ にあるので、足し合わせると
  $ phi(z) = 1 / (4 pi epsilon_0) integral_0^a (sigma 2 pi s' dif s') / sqrt(z^2 + s'^2) = sigma / (2 epsilon_0) [sqrt(z^2 + s'^2)]_0^a = sigma / (2 epsilon_0) (sqrt(z^2 + a^2) - abs(z)) $
  です（$sqrt(z^2 + s'^2)$ を $s'$ で微分すると $s' \/ sqrt(z^2 + s'^2)$ です）。中心（$z = 0$）では $phi(0) = sigma a \/ (2 epsilon_0)$ です。

  #strong[(2)]　エネルギー保存則 $(1 \/ 2) m v^2 + q phi = thick "一定"$ で、はじめは止まっていて $phi = phi(0)$、十分遠くでは $phi = 0$ なので
  $ 1 / 2 m v^2 = q phi(0) = (q sigma a) / (2 epsilon_0), quad v = sqrt((q sigma a) / (epsilon_0 m)) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　高さ $a$ では $phi(a) = (sigma \/ (2 epsilon_0))(sqrt(2) a - a)$ なので
  $ 1 / 2 m v^2 = q (phi(0) - phi(a)) = (q sigma a) / (2 epsilon_0) (2 - sqrt(2)), quad v = sqrt(((2 - sqrt(2)) q sigma a) / (epsilon_0 m)) $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [点電荷と一様に帯電した球を重ねた電荷の電場を、ガウスの法則で求めること。ポテンシャルを電場の線積分で作り、ポアソン方程式を満たすことを球対称なラプラシアンで確かめること。], back: [第5節（ステップ2、#study-ref("read-11")[解説例「一様に帯電した球」]）、第7節（#study-ref("read-17")[解説例「一様に帯電した球のポテンシャル」]）、第9節（ステップ1・2）])[
  #strong[(1)]　電荷は球対称なので、電場は $E(r) hat(bold(r))$ の形です。半径 $r$ の球面の中の電荷は、球の中（$r < R$）では、中心の $Q$ と、体積の比で $-Q r^3 \/ R^3$ なので、ガウスの法則から
  $ E(r) = 1 / (4 pi epsilon_0 r^2) (Q - Q r^3 / R^3) = Q / (4 pi epsilon_0) (1 / r^2 - r / R^3) quad (0 < r < R) $
  です。球の外では、中の電荷の合計が $Q - Q = 0$ なので、$E = 0$ です。

  #strong[(2)]　球の外では電場が0なので、ポテンシャルは無限遠と同じ0で、$phi(R) = 0$ です。球の中では
  $ phi(r) = phi(R) - integral_R^r E(r') dif r' = Q / (4 pi epsilon_0) [1 / r' + r'^2 / (2 R^3)]_R^r = Q / (4 pi epsilon_0) (1 / r + r^2 / (2 R^3) - 3 / (2 R)) $
  です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　球対称なラプラシアンで、項ごとに計算します。$1 \/ r$ は $r != 0$ で $nabla^2 (1 \/ r) = 0$、定数も0です。$r^2$ については、$r^2 dif (r^2) \/ upright(d) r = 2 r^3$ を微分して $r^2$ で割ると $6$ なので、$nabla^2 (r^2 \/ (2 R^3)) = 3 \/ R^3$ です。したがって
  $ nabla^2 phi = Q / (4 pi epsilon_0) times 3 / R^3 = (3 Q) / (4 pi epsilon_0 R^3) $
  です。球の中の電荷密度は $rho = -Q \/ ((4 \/ 3) pi R^3) = -3 Q \/ (4 pi R^3)$ なので、これは $-rho \/ epsilon_0$ と一致します。$phi$ はポアソン方程式を満たしています。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [一様な電荷のある領域で、球対称なポアソン方程式の解の形を確かめ、2つの境界の条件で定数を決めること。解がただ1つに決まる理由を、解の一意性で説明すること。], back: [第9節（ステップ5・7、解の一意性、#study-ref("read-20")[解説例「同心の2つの球面のあいだ」]）])[
  #strong[(1)]　$r^2$ のラプラシアンは6なので、$nabla^2 (-rho r^2 \/ (6 epsilon_0)) = -rho \/ epsilon_0$ です。定数と $1 \/ r$ のラプラシアンは、$r != 0$ では0です。領域 $a < r < b$ は原点を含まないので、$phi$ はポアソン方程式を満たします。

  #strong[(2)]　条件は
  $ -(rho a^2) / (6 epsilon_0) + A + B / a = 0, quad -(rho b^2) / (6 epsilon_0) + A + B / b = 0 $
  です。引き算すると $B (1 \/ a - 1 \/ b) = rho (a^2 - b^2) \/ (6 epsilon_0)$ です。$1 \/ a - 1 \/ b = (b - a) \/ (a b)$ と $a^2 - b^2 = -(b - a)(a + b)$ を使うと
  $ B = -(rho a b (a + b)) / (6 epsilon_0), quad A = (rho a^2) / (6 epsilon_0) - B / a = (rho (a^2 + a b + b^2)) / (6 epsilon_0) $
  です。まとめると
  $ phi(r) = rho / (6 epsilon_0) (a^2 + a b + b^2 - r^2 - (a b (a + b)) / r) $
  で、$r = a$、$r = b$ で0になることが確かめられます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　領域の中の電荷密度は決まっていて、領域の表面（2つの球面）の上でポテンシャルの値（0）も決まっています。解の一意性から、ポアソン方程式とこの境界の条件を満たす解は、ただ1つです。(2) の $phi$ は両方を満たしているので、それが求める解で、ほかにはありません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [双極子の電場の成分から、電場が双極子モーメントと垂直になる向きを求めること。点電荷と双極子が及ぼし合う力を2つの方法で求め、作用反作用の法則を確かめること。電荷の集まりの双極子モーメントが原点によらない条件を説明すること。], back: [第10節（ステップ3〜5、確認問題10.1・10.2）、第1節（作用反作用）])[
  #strong[(1)]　$bold(e)_z = cos theta hat(bold(r)) - sin theta hat(bold(theta))$ なので、電場の $bold(p)$ の向きの成分は
  $ E_r cos theta - E_theta sin theta = p / (4 pi epsilon_0 r^3) (2 cos^2 theta - sin^2 theta) = p / (4 pi epsilon_0 r^3) (3 cos^2 theta - 1) $
  です。これが0になるのは $cos^2 theta = 1 \/ 3$、つまり $theta approx 54.7 degree$ と $theta approx 125.3 degree$ のところです。$theta = 90 degree$ では $cos theta = 0$ で $phi = 0$ ですが、$E_theta = p \/ (4 pi epsilon_0 r^3)$ で、電場は $bold(p)$ と逆向きに残ります。

  電場を決めるのは、$phi$ の値ではなく、場所による変わり方です。

  #strong[(2)]　$z$ 軸の上（$theta = 0$）では、双極子の電場は $2 p \/ (4 pi epsilon_0 r^3)$ で $bold(e)_z$ の向きなので、点電荷が受ける力は $bold(F) = 2 p q bold(e)_z \/ (4 pi epsilon_0 r^3)$ です。

  #strong[(3)]　第10節ステップ5 の $U = q phi(bold(r)_+) - q phi(bold(r)_-)$ を、多変数の1次の近似で $bold(d)$ の1次まで書くと、電場が場所によって変わっても $U = -bold(p) dot bold(E)_q$ です。一様な電場なら $U$ は位置によらず、力の合計は0でした。ここでは $bold(E)_q$ が場所によって変わるので、力が出ます。点電荷の電場は、$z$ 軸の上の点 $z$（$z < r$）で、点電荷から遠ざかる下向きなので、$bold(E)_q (z) = -q \/ (4 pi epsilon_0 (r - z)^2) bold(e)_z$ です。したがって
  $ U(z) = -bold(p) dot bold(E)_q (z) = (p q) / (4 pi epsilon_0 (r - z)^2), quad F_z = -(dif U) / (dif z) = -(2 p q) / (4 pi epsilon_0 (r - z)^3) $
  です。$z = 0$ では $-2 p q \/ (4 pi epsilon_0 r^3)$ で、(2) の力と大きさが等しく、向きが逆です。作用反作用の法則のとおりです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$bold(p) = sum_i q_i bold(r)_i = 2 Q (d bold(e)_z) + (-Q) bold(0) + (-Q)(-d bold(e)_z) = 3 Q d bold(e)_z$ です。原点を $bold(a)$ だけずらすと、$sum_i q_i (bold(r)_i - bold(a)) = bold(p) - (sum_i q_i) bold(a)$ で、全電荷 $2 Q - Q - Q$ が0なので、$bold(p)$ は変わりません。
  ]
]
