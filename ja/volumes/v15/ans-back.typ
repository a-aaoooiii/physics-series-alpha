#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [発散を「小さな立体から出ていく流束 $div$ 体積の極限」として言えること。発散が場の大きさではなく、決まった向きの変化を見ていること。], back: [第2節（流束）、第3節（発散の定義、よくある誤解）])[
  点 $upright(P)$ を囲む小さな閉じた面から外へ出ていく正味の流束を $Phi$、その面が囲む体積を $Delta V$ とします。

  発散は、立体を小さくしていったときの $Phi \/ Delta V$ の極限です。成分では $partial A_x \/ partial x + partial A_y \/ partial y + partial A_z \/ partial z$ です。

  #strong[一様な場]：小さな箱の $x$ に垂直な2枚の面で、$A_x = E_0$ は同じ値です。左の面から入った分が、そのまま右の面から出ていくので、正味は0です。ほかの面では場が面に平行で、流束は0です。

  #strong[回る場 $(-y, x, 0)$]：$x$ に垂直な2枚の面では、$A_x = -y$ は $x$ によらないので、2枚の面で同じ値になり、入る量と出る量が打ち消し合います。$y$ に垂直な2枚でも、$A_y = x$ は $y$ によらないので、同じく打ち消し合います。$z$ 成分は0です。だから、場がぐるぐる回っていても、どの箱からも正味では何も出ていかず、発散は0です。
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [発散の計算、ガウスの定理、面ごとの流束の計算を、1つの問題でつなげること。], back: [第2節（閉じた面の正味の流束）、第3節、第4節])[
  #strong[(1)]　$op("div") bold(A) = partial (x^2 y) \/ partial x + partial (-x y^2) \/ partial y + partial z \/ partial z = 2 x y - 2 x y + 1 = 1$ です。

  #strong[(2)]　発散が1で一定なので、正味の流束は $1 times ("体積" 1) = 1$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　各面で $bold(A) dot hat(bold(n))$ を積分します。
  - $x = 1$（$bold(e)_x$）：$A_x = y$→$integral_0^1 integral_0^1 y dif y dif z = 1 \/ 2$。　$x = 0$：$A_x = 0$→0。
  - $y = 1$（$bold(e)_y$）：$A_y = -x$→$integral_0^1 integral_0^1 (-x) dif x dif z = -1 \/ 2$。　$y = 0$：$A_y = 0$→0。
  - $z = 1$（$bold(e)_z$）：$A_z = 1$→面積1をかけて1。　$z = 0$：$A_z = 0$→0。
  合計は $1 \/ 2 - 1 \/ 2 + 1 = 1$ で、(2) と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [球面の面積分を最後まで計算すること。発散の体積積分が、湧き出しと吸い込みの打ち消し合いで0になる場合を見抜くこと。], back: [第5節（#study-ref("read-8")[解説例「球面の面要素と法線」]、#study-ref("read-9")[解説例「$bold(A) = (0, 0, z)$ が球面から出ていく流束」]）、第4節（確認問題4.3）])[
  #strong[(1)]　球面の上では $z = R cos theta$ で、$bold(r)_theta times bold(r)_phi$ の $z$ 成分は $R^2 sin theta cos theta$ です。$bold(A)$ は $z$ 成分 $z^2 = R^2 cos^2 theta$ だけをもつので
  $ bold(A) dot (bold(r)_theta times bold(r)_phi) = R^2 cos^2 theta dot R^2 sin theta cos theta = R^4 sin theta cos^3 theta $
  です。$theta$ の積分は $integral_0^pi sin theta cos^3 theta dif theta = [-(cos^4 theta) \/ 4]_0^pi = -1 \/ 4 + 1 \/ 4 = 0$ なので、流束は0です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$op("div") bold(A) = 2 z$ です。球は $z -> -z$ の折り返しで重なり、$2 z$ は上半分では正、下半分では負で、大きさは対称なので、体積積分は0です。上半分の湧き出しと、下半分の吸い込みが、ちょうど打ち消し合っています。面で見ると、$A_z = z^2$ は上でも下でも上向きなので、下半分の球面からは場が入り、上半分から同じだけ出ていきます。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [閉じた面を、側面とふたに分けて、それぞれの法線で流束を数えること。], back: [第5節（円筒の側面の面要素）、第4節])[
  - 側面：$bold(r)_phi times bold(r)_z = (a cos phi, a sin phi, 0)$ で外向きです。側面の上の $bold(A) = (a cos phi, a sin phi, z)$ との内積は $a^2$ なので、流束は $integral_0^h integral_0^(2 pi) a^2 dif phi dif z = 2 pi a^2 h$ です。
  - 上のふた（$z = h$、$hat(bold(n)) = bold(e)_z$）：$A_z = h$ で一定なので、面積 $pi a^2$ をかけて $pi a^2 h$。
  - 下のふた（$z = 0$、$hat(bold(n)) = -bold(e)_z$）：$A_z = 0$ なので0。
  合計は $3 pi a^2 h$ です。ガウスの定理では、$op("div") bold(A) = 3$ に円筒の体積 $pi a^2 h$ をかけて $3 pi a^2 h$ で、一致します。
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [球対称な場の発散の式と、流束を2通りに求めて比べること。], back: [第6節（球対称な場の発散、確認問題6.2）])[
  #strong[(1)]　$0<r<R$ では $r^2 f = k r^4$ なので、$(1 \/ r^2) dot 4 k r^3 = 4 k r$ です。原点でも、たとえば $x$ 軸上で $A_x=k |x| x$ なので $A_x \/ x=k |x|$ は0に近づきます。他の2方向も同じで、原点での発散は0です。$r > R$ では $r^2 f = k R^4$ が一定なので、発散は0です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　半径 $3 R$ の球面の上では $f = k R^4 \/ (3 R)^2 = k R^2 \/ 9$ で、面積は $4 pi (3 R)^2 = 36 pi R^2$ なので、流束は $4 pi k R^4$ です。発散の体積積分は、湧き出しのある $r < R$ だけで
  $ integral_0^R 4 k r dot 4 pi r^2 dif r = 16 pi k dot R^4/4 = 4 pi k R^4 $
  となり、一致します。$r = R$ では $f$ の微分が跳びますが、$f$ そのものは $k R^2$ でつながっています。

  球を $r < R$ と $R < r < 3 R$ の2つに分けると、それぞれの中では場がなめらかで、ガウスの定理が使えます。

  境目の球面 $r = R$ を通る流束は、2つの領域で外向きが逆なので打ち消し合い、全体として、半径 $3 R$ の球面の流束が発散の体積積分に等しくなります。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [点に集まった湧き出しの体積積分は、領域の内部にその点があるかどうかで決まること。原点の外で調和関数でも、原点で関数が定まらないと、原点を囲む面で勾配の流束が0とは限らないこと。ラプラシアンの符号から、まわりの平均との大小が言えること。], back: [第7節（点に集まった湧き出し）、第8節（$1 \/ r$ のラプラシアン、意味：まわりの平均との差）])[
  #strong[(1)]　$op("div") (hat(bold(r)) \/ r^2) = 4 pi delta^3 (bold(r))$ なので、積分は、領域が原点を含めば $4 pi$、含まなければ0です。$V_1$ は中心から原点までの距離が2で、半径1より遠いので原点を含まず、0です。$V_2$ は中心から原点までの距離が0.5で、半径1より近いので原点を含み、$4 pi$ です。

  #strong[(2)]　$nabla (1 \/ r) = -hat(bold(r)) \/ r^2$ は原点でなめらかでなく、$nabla^2 (1 \/ r) = 0$ が成り立つのは原点の外だけです。原点も含めると $nabla^2 (1 \/ r) = -4 pi delta^3 (bold(r))$ で、湧き出し（ここでは吸い込み）のすべてが原点に集まっています。原点を中心とする球面はこれを囲むので、流束は $-4 pi$ になり、0ではありません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$nabla^2 f = partial^2 (x^2 y) \/ partial x^2 + partial^2 (x^2 y) \/ partial y^2 - partial^2 (z^3) \/ partial z^2 = 2 y - 6 z$ で、点 $(1, 1, 1)$ では $2 - 6 = -4$ です。負なので、その点の値は、まわりの平均より高くなっています。6つのとなり（各方向に $plus.minus h$）で確かめると、$f(1, 1, 1) = 0$ に対して、$x$ 方向の2点の和は $2 h^2$、$y$ 方向は0、$z$ 方向は $-6 h^2$ で、平均は $-4 h^2 \/ 6 = -2 h^2 \/ 3$ です。たしかに0より低く、差 $-2 h^2 \/ 3$ は $(h^2 \/ 6) dot (-4)$ と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [連続の式と拡散方程式を、自分の言葉と式で導けること。解を足したものも解であることと、細かい凹凸ほど速く消えること。定常な温度が調和関数であること。], back: [第9節（ステップ1〜5、熱の流れ：フーリエの法則、解の例）、第8節（調和関数）])[
  #strong[(1)]　固定した領域 $V$ の中の量を $Q = integral_V rho dif V$ とします。$rho$ と $bold(j)$ はなめらかに変わるとします。量は保存し、しかも、となりへ流れることでしか移動しないので、$Q$ が変わるのは、表面 $S$ を通って出入りするときだけです。
  $ (dif Q)/(dif t) = -integral.surf_S (bold(j) dot hat(bold(n))) dif S $
  $V$ は動かないので、左辺は時間微分を積分の中へ入れて書けます。右辺には、ガウスの定理が使えます。
  $ (dif Q)/(dif t) = integral_V (partial rho)/(partial t) dif V, quad integral.surf_S (bold(j) dot hat(bold(n))) dif S = integral_V (op("div") bold(j)) dif V $
  2つを使って、右辺を左へ移すと
  $ integral_V ((partial rho)/(partial t) + op("div") bold(j)) dif V = 0 $
  です。かっこの中は急に跳ばない（$rho$ と $bold(j)$ がなめらか）ので、ある点で正なら、そのまわりの小さな領域でも正で、その領域で積分すると0になりません。負でも同じなので、かっこの中はどの点でも0です。
  $ (partial rho)/(partial t) + op("div") bold(j) = 0 $

  #strong[(2)]　単位体積あたりの内部エネルギーを $u$ とすると、$Delta u = C Delta T$ から $partial u \/ partial t = C thin partial T \/ partial t$ です。熱の出入りだけで内部エネルギーが変わるので、(1) の連続の式 $partial u \/ partial t + op("div") bold(j) = 0$ が成り立ちます。一様な物質では $kappa$ が場所によらないので
  $ op("div") bold(j) = op("div") (-kappa nabla T) = -kappa nabla^2 T $
  です。2つを連続の式に入れると $C thin partial T \/ partial t - kappa nabla^2 T = 0$ で、両辺を $C$ で割ると
  $ (partial T)/(partial t) = D nabla^2 T, quad D = kappa / C $
  です。

  #colbreak()
  #strong[到達テスト 7　解答の続き]

  #strong[(3)]　拡散方程式は $T$ について1次の式なので、解を足したものも解です。$sin k x$ の部分は $upright(e)^(-D k^2 t)$、$sin 3 k x$ の部分は $upright(e)^(-D (3 k)^2 t) = upright(e)^(-9 D k^2 t)$ で小さくなるので
  $ T(x, t) = T_0 + A upright(e)^(-D k^2 t) sin k x + B upright(e)^(-9 D k^2 t) sin 3 k x $
  です。両端ではどちらの正弦も0です。振幅がはじめの $1 \/ upright(e)$ になる時間は、順に $1 \/ (D k^2)$ と $1 \/ (9D k^2)$ です。波長の短い $sin 3 k x$ のほうが9分の1の時間で小さくなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$nabla^2 T = 2 - 4 + 2 = 0$ なので、拡散方程式から $partial T \/ partial t = 0$ で、時間とともに変わりません。この温度分布は調和関数で、熱の出入りがつり合った状態になりえます（境界で、この温度が保たれていれば）。
  ]
]
