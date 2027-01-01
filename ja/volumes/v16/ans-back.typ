#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [回転を計算し、ストークスの定理で循環を面積分として求め、面は縁だけで決まる理由を言うこと。線積分の直接の計算で確かめ、面積あたりの循環の極限と羽根車の角速度が、回転で決まることを確かめること。], back: [第1節（ステップ1・2・5、循環の定義）、第2節（ステップ1〜4・6、回転の定義）、第3節（ステップ1〜5、ストークスの定理、#study-ref("read-5")[解説例「同じ縁をもつ半球で確かめる」]）])[
  #strong[(1)]　$E_z = 0$ で、$E_x$、$E_y$ は $z$ を含まないので、$x$ 成分と $y$ 成分は0です。
  $ (op("rot") bold(E))_z = (partial (x^3 + x)) / (partial x) - (partial (-y^3)) / (partial y) = 3 x^2 + 1 + 3 y^2 $
  なので、$op("rot") bold(E) = (0, 0, 3 (x^2 + y^2) + 1)$ です。

  #strong[(2)]　円板の法線は $bold(e)_z$ で、極座標で $x^2 + y^2 = r^2$、面積の要素は $r dif r dif phi$ なので
  $ Gamma = integral_0^(2 pi) integral_0^R (3 r^2 + 1) r dif r dif phi = 2 pi ((3 R^4) / 4 + R^2 / 2) = (3 pi R^4) / 2 + pi R^2 $
  です。左辺の循環は縁 $C$ だけで決まるので、$C$ を縁とする面なら、半球でもどんな面でも右辺は同じ値です。

  #strong[(3)]　円を $bold(r)(t) = (R cos t, R sin t, 0)$ と表すと
  $ bold(E) = (-R^3 sin^3 t, R^3 cos^3 t + R cos t, 0), quad bold(r)' = (-R sin t, R cos t, 0) $
  なので、$bold(E) dot bold(r)' = R^4 (sin^4 t + cos^4 t) + R^2 cos^2 t$ です。$sin^4 t = (3 - 4 cos 2 t + cos 4 t) \/ 8$ なので $integral_0^(2 pi) sin^4 t dif t = 3 pi \/ 4$ で、$cos^4 t$ も同じです。$integral_0^(2 pi) cos^2 t dif t = pi$ も使って
  $ Gamma = R^4 (3 / 4 pi + 3 / 4 pi) + pi R^2 = (3 pi R^4) / 2 + pi R^2 $
  で、(2) と一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$Gamma \/ (pi R^2) = 3 R^2 \/ 2 + 1$ で、$R -> 0$ で1になります。原点での $(op("rot") bold(E))_z = 3 (0 + 0) + 1 = 1$ と一致します。羽根車は、上から見て反時計回りに、角速度 $1 \/ 2$（回転の半分。第2節ステップ6）で回ります。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [グリーンの定理から出る面積の式を、パラメータ表示の曲線に使うこと。たどる向きの大切さと、穴のある領域での境界の向きを説明すること。渦の場の循環が、穴を囲む円の大きさによらないことを、グリーンの定理で示すこと。], back: [第3節（ステップ6・7、グリーンの定理、確認問題3.2）、第4節（ステップ5）、第1節確認問題1.3])[
  #strong[(1)]　$x' = -3 a cos^2 t sin t$、$y' = 3 a sin^2 t cos t$ なので
  $ x y' - y x' = 3 a^2 cos^4 t sin^2 t + 3 a^2 sin^4 t cos^2 t = 3 a^2 sin^2 t cos^2 t = 3 / 4 a^2 sin^2 2 t $
  です。$sin^2 2 t$ の1周の積分は $pi$ なので
  $ A = 1 / 2 integral_0^(2 pi) 3 / 4 a^2 sin^2 2 t dif t = 3 / 8 a^2 times pi = (3 pi a^2) / 8 $
  です。

  #strong[(2)]　$-3 pi a^2 \/ 8$ になります。逆向きにたどると、線積分の符号が変わるからです。面積の式は、内側を左に見る向き（反時計回り）にたどったときに、面積を与えます。

  #strong[(3)]　内側を左に見る向きにたどります。外側の円は反時計回り、内側の円は時計回りです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$D$ の中では $partial E_y \/ partial x - partial E_x \/ partial y = 0$（第2節の#study-ref("read-3")[解説例「円を描く流れでも、回転は0」]）なので、グリーンの定理から、(3) の向きの境界の線積分は0です。
  $ integral.cont_("外側、反時計回り") bold(E) dot dif bold(r) + integral.cont_("内側、時計回り") bold(E) dot dif bold(r) = 0 $
  内側を時計回りにたどる線積分は、反時計回りの循環の $-1$ 倍なので、外側と内側の反時計回りの循環は等しくなります（どちらも $2 pi$）。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [回転が0であることを確かめ、座標軸にそった道の線積分でポテンシャルを作ること。別の道の線積分と、ポテンシャルの差が一致することを確かめること。], back: [第4節（ステップ3・4、定理「渦なしの場とポテンシャル」、#study-ref("read-7")[解説例「ポテンシャルを、座標軸にそった道で求める」]、確認問題4.1）])[
  #strong[(1)]　回転の3つの成分は
  $ (partial (x^2 + 2 z)) / (partial y) - (partial x) / (partial z) = 0, quad (partial (2 x z + y)) / (partial z) - (partial (x^2 + 2 z)) / (partial x) = 2 x - 2 x = 0 $
  $ (partial x) / (partial x) - (partial (2 x z + y)) / (partial y) = 1 - 1 = 0 $
  です。

  #strong[(2)]　原点から $(x, 0, 0)$ へは $E_x (s, 0, 0) = 0$ で0、$(x, y, 0)$ へは $integral_0^y x dif s = x y$、$(x, y, z)$ へは $integral_0^z (x^2 + 2 s) dif s = x^2 z + z^2$ です。したがって
  $ phi = -(x y + x^2 z + z^2) $
  です。$-nabla phi = (y + 2 x z, x, x^2 + 2 z) = bold(E)$ と確かめられます。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　線分の上では $bold(E) = (2 t^2 + t, t, t^2 + 2 t)$、$bold(r)' = (1, 1, 1)$ なので
  $ integral_0^1 (3 t^2 + 4 t) dif t = 1 + 2 = 3 $
  です。$phi(0, 0, 0) - phi(1, 1, 1) = 0 - (-3) = 3$ で、一致します。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [湧き出しなしの場から、ベクトルポテンシャルを積分で作ること。ストークスの定理で、流束がベクトルポテンシャルの循環に等しいことを確かめること。], back: [第4節（ステップ6・7、定理「ベクトルポテンシャルの存在」、確認問題4.3）、第3節（ストークスの定理）])[
  #strong[(1)]　$op("div") bold(B) = partial y \/ partial x + partial z \/ partial y + partial x \/ partial z = 0$ です。

  #strong[(2)]　$A_z = 0$ として
  $ A_x = integral_0^z B_y (x, y, s) dif s = integral_0^z s dif s = z^2 / 2, quad A_y = -integral_0^z y dif s + integral_0^x s dif s = -y z + x^2 / 2 $
  です（$B_x = y$、$B_z (s, y, 0) = s$）。回転は
  $ op("rot") bold(A) = (-(partial A_y) / (partial z), thin (partial A_x) / (partial z), thin (partial A_y) / (partial x) - (partial A_x) / (partial y)) = (y, z, x) = bold(B) $
  です。違う $bold(A)$（たとえば $(z^2 \/ 2, x^2 \/ 2, y^2 \/ 2)$）でも、$op("rot") bold(A) = bold(B)$ なら正解です（差は勾配。第4節ステップ6）。

  #strong[(3)]　$z$ 軸の正の向きの成分は $B_z = x$ なので、流束は $integral_0^1 integral_0^1 x dif x dif y = 1 \/ 2$ です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$z = 0$ では $bold(A) = (0, x^2 \/ 2, 0)$ です。下の辺と上の辺では、進む向きの成分 $A_x = 0$ なので0です。左の辺（$x = 0$）では $A_y = 0$ なので0です。右の辺（$x = 1$ を上へ）では $A_y = 1 \/ 2$ なので、線積分は $1 \/ 2$ です。循環は $1 \/ 2$ で、(3) と一致します。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [球座標の勾配・発散・ラプラシアンの式を、角による関数に使うこと。$-nabla$ と $op("div")$ の関係から、ラプラシアンの結果を確かめること。], back: [第5節（定理「曲線座標の勾配」「曲線座標の発散」、#study-ref("read-9")[解説例「同じ場を、2つの座標で計算する」]）、第6節（定理「曲線座標のラプラシアン」、#study-ref("read-11")[解説例「球座標でラプラシアンを計算する」]）])[
  #strong[(1)]　$E_r = -partial Phi \/ partial r = 2 cos theta \/ r^3$、$E_theta = -(1 \/ r) partial Phi \/ partial theta = sin theta \/ r^3$、$E_phi = 0$ です。

  #strong[(2)]　球座標の発散の式で
  $ 1 / r^2 (partial) / (partial r) ((2 cos theta) / r) + 1 / (r sin theta) (partial) / (partial theta) ((sin^2 theta) / r^3) = -(2 cos theta) / r^4 + (2 sin theta cos theta) / (r^4 sin theta) = 0 $
  です。

  #strong[(3)]　動径の項は、$r^2 partial Phi \/ partial r = -2 cos theta \/ r$ を $r$ で微分して $r^2$ で割り、$2 cos theta \/ r^4$ です。角の項は
  $ 1 / (r^2 sin theta) (partial) / (partial theta) (sin theta times (-(sin theta) / r^2)) = -(2 sin theta cos theta) / (r^4 sin theta) = -(2 cos theta) / r^4 $
  で、合わせて $nabla^2 Phi = 0$ です。$nabla^2 Phi = op("div") (nabla Phi) = -op("div") bold(E) = 0$ と合います。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　流束は、球面の上の $E_r = 2 cos theta \/ R^3$ に面積の要素 $R^2 sin theta dif theta dif phi$ をかけて積分したもので、被積分関数は $(2 \/ R) cos theta sin theta$ です。$cos theta sin theta$ は $theta = pi \/ 2$ をはさんで符号が逆で打ち消すので、流束は0です。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [円筒座標の回転の式を、$hat(bold(phi))$ の向きの場に使うこと。循環を線積分と面積分の両方で求め、穴のある領域では回転が0でも循環が残ることを説明すること。], back: [第6節（定理「曲線座標の回転」、ステップ2、確認問題6.1）、第3節（ストークスの定理）、第4節（ステップ5、単連結の定義）])[
  #strong[(1)]　$B_s = B_z = 0$ で、$B_phi$ は $s$ だけの関数なので、$bold(e)_z$ 成分だけが残ります。
  $ s < a : 1 / s (dif) / (dif s) (s dot (k s) / a^2) = (2 k) / a^2, quad s > a : 1 / s (dif) / (dif s) (s dot k / s) = 0 $
  です。軸上でも、内側の場を $bold(B)=(k\/a^2)(-y,x,0)$ と書いて微分すれば同じです。したがって $s < a$ で $op("rot") bold(B) = (2 k \/ a^2) bold(e)_z$、$s > a$ で $bold(0)$ です。

  #strong[(2)]　場は円にそっていて、大きさは一定なので、循環は「大きさ $times$ 円周」です。$s < a$ では $(k s \/ a^2) times 2 pi s = 2 pi k s^2 \/ a^2$、$s > a$ では $(k \/ s) times 2 pi s = 2 pi k$ で、半径によりません。

  #strong[(3)]　境目 $s=a$ で場は連続です。面をそこで分けると、境目の循環は逆向きに2回現れて消えます。円板の上の回転の $z$ 成分は、半径 $a$ の内側で $2 k \/ a^2$、外側で0なので、面積分は $(2 k \/ a^2) times pi a^2 = 2 pi k$ で、(2) と一致します。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$s > a$ の領域は、$s <= a$ の部分（円柱）が抜けた、穴のある領域で、単連結ではありません。$z$ 軸を囲む円は、この領域から出ずには縮められず、円を縁とする面はどれも $s < a$ の部分を通ります。そこには回転（渦）があるので、循環が0になりません。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [ベクトル解析の公式を組み合わせて、新しい恒等式を導くこと。回転の回転の公式を成分で示し、ベクトル場のラプラシアンの意味を説明すること。ヘルムホルツの定理の前提（遠くで0になること）を読むこと。], back: [第7節（ベクトル解析の公式、ステップ3、確認問題7.1・7.2、ヘルムホルツの定理、よくある誤解）、第5節（ステップ1、よくある誤解）、第4節（ステップ1・2）])[
  #strong[(1)]　公式 $op("div") (f bold(E)) = f op("div") bold(E) + nabla f dot bold(E)$ で $bold(E) = nabla f$ とおきます。$op("div") (nabla f) = nabla^2 f$ なので
  $ op("div") (f nabla f) = f nabla^2 f + |nabla f|^2 $
  です。

  #strong[(2)]　公式 $op("rot") (f bold(E)) = f op("rot") bold(E) + nabla f times bold(E)$ で $bold(E) = nabla g$ とおきます。$op("rot") (nabla g) = bold(0)$ なので
  $ op("rot") (f nabla g) = nabla f times nabla g $
  です。回転の発散はいつも0なので
  $ op("div") (nabla f times nabla g) = op("div") (op("rot") (f nabla g)) = 0 $
  です。

  #strong[(3)]　$z$ 成分は $partial (op("rot") bold(E))_y \/ partial x - partial (op("rot") bold(E))_x \/ partial y$ で、回転の成分を入れると
  $ (partial^2 E_x) / (partial x partial z) + (partial^2 E_y) / (partial y partial z) - (partial^2 E_z) / (partial x^2) - (partial^2 E_z) / (partial y^2) $
  です。$partial^2 E_z \/ partial z^2$ を足して引き、偏微分の順序を入れかえると、$(partial \/ partial z)(op("div") bold(E)) - nabla^2 E_z$ になります。$nabla^2 bold(E)$ は直交座標の成分ごとのラプラシアン $(nabla^2 E_x, nabla^2 E_y, nabla^2 E_z)$ です。

  曲線座標では単位ベクトルの向きが変わるので、成分ごとには計算できません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　ヘルムホルツの定理の $phi$ と $bold(A)$ は、発散と回転の積分なので、どちらも0です。したがって $bold(E) = bold(0)$ です。一様な場は遠くでも0にならないので、定理の前提にあてはまらず、矛盾しません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [円筒座標の発散と回転の式で、湧き出しと渦が軸の上だけにある流れを調べること。流束と循環を求め、位置だけでは1つに決まらないポテンシャルと単連結でない領域を結びつけること。流線の方程式を解くこと。], back: [第5節（定理「曲線座標の発散」、確認問題5.2）、第6節（定理「曲線座標の回転」、ステップ2）、第4節（ステップ5）、第1節（循環）])[
  #strong[(1)]　$v_s = q \/ (2 pi s)$、$v_phi = kappa \/ (2 pi s)$、$v_z = 0$ で、どれも $phi$ と $z$ によりません。
  $ op("div") bold(v) = 1 / s (partial (s v_s)) / (partial s) = 1 / s (partial) / (partial s) (q / (2 pi)) = 0, quad (op("rot") bold(v))_z = 1 / s (partial (s v_phi)) / (partial s) = 0 $
  です。回転のほかの成分は、$v_z = 0$ で、$v_s$、$v_phi$ が $z$ によらないので0です。

  #strong[(2)]　側面の外向きの成分は $v_s$ で、面積は $2 pi s times 1$ なので、流束は $q$ です。円の循環は $v_phi times 2 pi s = kappa$ です。どちらも半径によらず、湧き出し $q$ と渦 $kappa$ が $z$ 軸の上にあります。

  #strong[(3)]　円筒座標の勾配の式と比べて、$-partial Phi \/ partial s = q \/ (2 pi s)$、$-(1 \/ s) partial Phi \/ partial phi = kappa \/ (2 pi s)$ なので
  $ Phi = -q / (2 pi) ln s - kappa / (2 pi) phi $
  です。$z$ 軸のまわりを1周すると $phi$ が $2 pi$ 増え、$Phi$ が $kappa$ だけ減るので、位置だけでは1つに決まりません。

  $s > 0$ の領域は単連結でないので、回転が0でも、1つに決まるポテンシャルがあるとは限らないのです。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　曲線が $bold(v)$ に接するのは、曲線にそって少し進んだときの、$hat(bold(s))$ の向きの変位 $dif s$ と $hat(bold(phi))$ の向きの変位 $s dif phi$ の比が、$v_s : v_phi = q : kappa$ に等しいときです。$s = s_0 ee^(q phi \/ kappa)$ では、$phi$ で微分して
  $ (dif s) / (dif phi) = q / kappa s_0 ee^(q phi \/ kappa) = q / kappa s, quad (dif s) / (s dif phi) = q / kappa $
  なので、比は $q : kappa$ で、どの点でも $bold(v)$ に接しています。外へ広がっていく渦巻き（対数らせん）です。
  ]
]
