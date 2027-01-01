#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])

#answer("out1", [1], kind: [到達テスト], aim: [極形式でべき乗を計算すること。コーシー-リーマンの関係式で正則かどうかを判定し、「1点で微分可能」と「正則」を区別すること。], back: [第1節（かけ算は回転と拡大）、第3節（コーシー-リーマンの関係式、$|z|^2$ の例、#study-ref("read-5")[解説例「指数関数 $upright(e)^z$」]と#study-ref("read-4")[解説例「$overline(z)$ は微分できない」]）])[
  #strong[(1)]　$1 + upright(i) = sqrt(2) upright(e)^(upright(i) pi \/ 4)$ なので、$(1 + upright(i))^8 = (sqrt(2))^8 upright(e)^(2 pi upright(i)) = 16$ です。

  #strong[(2)]　$upright(e)^(2 z) = upright(e)^(2 x) (cos 2 y + upright(i) sin 2 y)$ なので、$u = upright(e)^(2 x) cos 2 y$、$v = upright(e)^(2 x) sin 2 y$ です。
  $ (partial u)/(partial x) = 2 upright(e)^(2 x) cos 2 y = (partial v)/(partial y), quad (partial u)/(partial y) = -2 upright(e)^(2 x) sin 2 y = -(partial v)/(partial x) $
  で、関係式はどこでも成り立ち、偏導関数も連続なので、平面全体で正則です。導関数は
  $ f' = (partial u)/(partial x) + upright(i) (partial v)/(partial x) = 2 upright(e)^(2 x) (cos 2 y + upright(i) sin 2 y) = 2 upright(e)^(2 z) $
  です。

  #colbreak()
  #strong[到達テスト 1　解答の続き]

  #strong[(3)]　直線 $y=x$ の上でだけ微分可能で、正則な点はありません。差の比でも確かめられます。$h=s+upright(i)t$ とすると
  $ g(z+h)-g(z)=2x s+2 upright(i)y t+s^2+upright(i)t^2 $
  です。$y=x$ なら1次の項は $2x h$ です。残りを $h$ で割った値の絶対値は $(s^2+t^2) \/ abs(h)=abs(h)$ 以下なので0に近づきます。

  関係式で見ると $u = x^2$、$v = y^2$ です。1つ目の関係式は $2 x = 2 y$、2つ目は $0 = 0$ なので、関係式が成り立つのは直線 $y = x$ の上だけです。偏導関数は連続なので、$g$ はこの直線の上の点で微分可能（導関数は $2 x$）です。しかし、直線の上のどの点のまわりの円も、直線からはみ出した点（微分できない点）を含むので、$g$ はどこでも正則ではありません。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　$overline(z)$ の差の比は $overline(h) \/ h$ です。$h$ を角 $alpha$ の向きから0に近づけると、この比は $upright(e)^(-2 upright(i) alpha)$ で、実軸の向きからなら1、虚軸の向きからなら $-1$ です。近づく向きで極限が違うので、複素微分の定義（どの向きからでも同じ値）を満たしません。図形で言えば、$overline(z)$ は小さな図形を裏返すので、「回転と拡大」では表せないのです。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [調和関数と共役調和関数、複素ポテンシャル、隅の流れを、1つの関数でつなげること。], back: [第4節（実部と虚部は調和関数、確認問題4.1）、第13節（例1、確認問題13.2）])[
  #strong[(1)]　2階の偏導関数は $partial^2 u \/ partial x^2 = 6 x$、$partial^2 u \/ partial y^2 = -6 x$ で、和は0です。関係式から
  $ (partial v) / (partial y) = (partial u) / (partial x) = 3 x^2 - 3 y^2 $
  なので、$y$ で積分して $v = 3 x^2 y - y^3 + g(x)$ です。$partial v \/ partial x = 6 x y + g'(x)$ が $-partial u \/ partial y = 6 x y$ に等しいので、$g$ は定数 $C$ です。$u + upright(i) v = z^3 + upright(i) C$ です（$z^3$ の展開は第3節の確認問題3.1）。

  #strong[(2)]　$z^3 = r^3 upright(e)^(3 upright(i) theta)$ なので、$psi = U r^3 sin 3 theta$ です。$theta = 0$ と $theta = pi \/ 3$ では $sin 3 theta = 0$ なので、$psi = 0$ で、どちらも流線（壁）です。これは角 $60 degree$ の隅の流れです。速さは $|dif Phi \/ upright(d) z| = 3 U r^2$ で、原点に近づくと0に近づきます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　流線は $psi$ の等高線、等ポテンシャル線は $phi$ の等高線です。関係式から $nabla phi dot nabla psi = 0$ で、2つの勾配は直交します。勾配は等高線に垂直なので、2つの等高線も直交します。物理で言えば、場は等ポテンシャル線に垂直な向き（ポテンシャルが最も急に変わる向き）を向き、流線は場の向きに沿うからです。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [収束半径を特異点の位置から読むこと。対数の多価性と主値。リウヴィルの定理の条件を正しく読むこと。], back: [第5節（収束円、対数関数の主値）、第8節（テイラー展開と収束半径、リウヴィルの定理）])[
  #strong[(1)]　$z^2 - 2 z + 2 = 0$ の解は $z = 1 plus.minus upright(i)$ で、原点からの距離はどちらも $sqrt(2)$ です。ほかの点では正則なので、収束半径は $sqrt(2)$ です。

  #strong[(2)]　$1 + upright(i) = sqrt(2) upright(e)^(upright(i) pi \/ 4)$ なので
  $ log(1 + upright(i)) = ln sqrt(2) + upright(i) (pi/4 + 2 pi n) = 1/2 ln 2 + upright(i) (pi/4 + 2 pi n) $
  です（$n$ は整数）。主値は $n = 0$ の $op("Log")(1 + upright(i)) = (ln 2) \/ 2 + upright(i) pi \/ 4$ です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　定義に $z = upright(i) y$ を入れると、$upright(i) z = -y$ なので
  $ sin(upright(i) y) = (upright(e)^(-y) - upright(e)^y)/(2 upright(i)) = upright(i) (upright(e)^y - upright(e)^(-y))/2 = upright(i) sinh y $
  です。$|sinh y|$ は $y$ を大きくするといくらでも大きくなるので、$sin z$ は平面全体では有界ではありません。

  リウヴィルの定理は「平面全体で有界な正則関数は定数」と言っていて、$|sin x| <= 1$ は実軸の上だけの性質なので、定理の条件に当てはまりません。

  むしろ定理は、定数でない $sin z$ がどこかで大きくなることを保証しています。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [原始関数で積分を計算すること。正則でない関数の周回積分を直接計算すること。コーシーの積分定理を、場の流束の言葉でも説明すること。], back: [第6節（原始関数と積分、円に沿った $z^n$ の積分）、第7節（コーシーの積分定理、物理での意味）])[
  #strong[(1)]　$z^3 \/ 3$ が平面全体で正則な原始関数なので、積分は端の値の差で、経路によりません。
  $ ((1 + upright(i))^3)/3 = ((1 + upright(i)) dot 2 upright(i))/3 = (-2 + 2 upright(i))/3 $

  #strong[(2)]　$z = upright(e)^(upright(i) theta)$ とすると、$overline(z)^2 = upright(e)^(-2 upright(i) theta)$、$dif z = upright(i) upright(e)^(upright(i) theta) dif theta$ なので
  $ integral_0^(2 pi) upright(e)^(-2 upright(i) theta) dot upright(i) upright(e)^(upright(i) theta) dif theta = upright(i) integral_0^(2 pi) upright(e)^(-upright(i) theta) dif theta = 0 $
  です。$overline(z)^2$ は正則ではありませんが、この円では、たまたま積分が0になります（単位円の上では $overline(z)^2 = 1 \/ z^2$ だからです）。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　円 $|z - 2| = 1$ の内側には原点がなく、$1 \/ z$ は内側全体で正則なので、コーシーの積分定理から0です。円 $|z| = 1$ は、正則でない原点を囲むので、定理が使えず、値は $2 pi upright(i)$ です。

  場の言葉では、$1 \/ z$ は場 $(x, y) \/ r^2$、つまり原点に強さ $2 pi$ の湧き出しがある場を表します。積分の虚部は曲線から出ていく流束です。

  原点を囲む円からは $2 pi$ が出ていきますが、原点を囲まない円では、入った分がそのまま出ていくので、正味の流束は0です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [導関数の公式、ローラン展開、留数定理を使い分けること。留数定理の仕組みを言葉で言えること。], back: [第8節（導関数の公式）、第9節（ローラン展開、係数の式）、第10節（留数定理、留数の和の確かめ）])[
  #strong[(1)]　$f(z) = upright(e)^z$、$z_0 = 1$、$n = 1$ の導関数の公式から、積分は $2 pi upright(i) f'(1) = 2 pi upright(i) upright(e)$ です。円の内側にある $z=1$ のまわりで展開して確かめます。
  $ upright(e)^z/(z-1)^2 = upright(e)/(z-1)^2 + upright(e)/(z-1) + upright(e)/2 + dots $
  小さな円で積分すると、2番目の項だけが残ります。もとの円との間にほかの特異点はないので、2つの積分は一致します。

  #strong[(2)]　$|z| < 2$ なので、$1 \/ (z - 2) = -(1 \/ 2) dot 1 \/ (1 - z \/ 2)$ を等比級数にして
  $ 1/(z (z - 2)) = -1/(2 z) (1 + z/2 + z^2/4 + dots) = -1/(2 z) - 1/4 - z/8 - dots $
  です。主要部は $-1 \/ (2 z)$ だけなので、原点は1位の極で、留数は $-1 \/ 2$ です。

  #colbreak()
  #strong[到達テスト 5　解答の続き]

  #strong[(3)]　$z = 1$ と $z = 2$ は1位の極で、どちらも円の内側にあります。
  $ op("Res")(1) = 1/(1 - 2) = -1, quad op("Res")(2) = 2/(2 - 1) = 2 $
  積分は $2 pi upright(i) (-1 + 2) = 2 pi upright(i)$ です。半径を $R>3$ に広げても、新たな極は入りません。大きな円で $1 \/ z$ との差を調べます。
  $ z/((z-1)(z-2))-1/z=(3z-2)/(z(z-1)(z-2)) $
  差の積分の絶対値は $2 pi (3R+2) \/ ((R-1)(R-2))$ 以下なので0に近づきます。したがって積分は $integral.cont dif z \/ z=2 pi upright(i)$ と一致します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　ローラン展開を項ごとに積分すると、$(z - a)^n$ の円に沿った積分は、$n = -1$ のときだけ $2 pi upright(i)$ で、ほかはすべて0です。$n != -1$ の項には1価の原始関数 $(z - a)^(n + 1) \/ (n + 1)$ があるので1周で打ち消し合い、$n = -1$ の原始関数 $log(z - a)$ だけが1周で $2 pi upright(i)$ ずれるからです。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [2位の極の留数と、フーリエ積分の閉じる側の選び方。], back: [第10節（$m$ 位の極の留数）、第11節（有理関数の積分、ジョルダンの補題）])[
  #strong[(1)]　$1 \/ (z^2 + 1)^2 = 1 \/ ((z - upright(i))^2 (z + upright(i))^2)$ で、上半分の極は $upright(i)$（2位）です。$(z - upright(i))^2 f = (z + upright(i))^(-2)$ を1回微分すると $-2 (z + upright(i))^(-3)$ で、$z = upright(i)$ では
  $ op("Res")(f, upright(i)) = -2/((2 upright(i))^3) = -2/(-8 upright(i)) = 1/(4 upright(i)) $
  です。分母の次数が分子より4大きいので、半円に沿う積分は0に近づき
  $ integral_(-infinity)^infinity (dif x)/(x^2 + 1)^2 = 2 pi upright(i) dot 1/(4 upright(i)) = pi/2 $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(2)]　$upright(e)^(2 upright(i) z) \/ (z^2 + 9)$ を積分し、実部をとります。$|upright(e)^(2 upright(i) z)| = upright(e)^(-2 y)$ は上半分（$y > 0$）で小さくなるので、#strong[上]に半円を足して閉じます（ジョルダンの補題で半円に沿う積分が0に近づきます）。上半分の極は $3 upright(i)$ で
  $ op("Res") = (upright(e)^(2 upright(i) dot 3 upright(i)))/(6 upright(i)) = (upright(e)^(-6))/(6 upright(i)) $
  なので、積分は $2 pi upright(i) times upright(e)^(-6) \/ (6 upright(i)) = (pi \/ 3) upright(e)^(-6)$ です。これは実数なので、$cos(2 x)$ の積分がこの値で、$sin(2 x)$ の積分は0です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [応答関数の極の位置と、因果律の関係を、計算と言葉の両方で言えること。], back: [第12節（極を求める、ステップ2、因果律と極の位置）])[
  #strong[(1)]　$omega^2 + upright(i) gamma omega - omega_0^2 = 0$ を解いて、$omega = plus.minus omega_1 - upright(i) gamma \/ 2$（$omega_1 = sqrt(omega_0^2 - gamma^2 \/ 4)$）です。虚部が $-gamma \/ 2 < 0$ なので、どちらも下半分にあります。

  #strong[(2)]　$|upright(e)^(-upright(i) omega t)| = upright(e)^(omega_i t)$（$omega_i$ は $omega$ の虚部）なので、$t < 0$ なら上半分（$omega_i > 0$）で小さくなり、上に半円を足して閉じます。上半分には極がないので、留数の和は0で、$G(t) = 0$ です。減衰（$gamma > 0$）が極を下へずらしていることが、「力をかける前は動かない」ことを保証しています。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$t < 0$ で上に閉じたとき、その極の留数が残り、$G(t) != 0$（$t < 0$）になります。つまり、力をかける前に応答が現れることになります。原因より先に結果が出ることは物理として起こらないので、物質の応答関数は上半分に極をもてません。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [角の大きさに合わせたべき乗の写像を選び、隅の流れを作ること。出っ張った角で流れが速くなることを、写像の性質から読むこと。], back: [第13節（例1、例2、確認問題13.2）、第2節（$z^2$ は角を2倍にする）])[
  #strong[(1)]　$z = r upright(e)^(upright(i) theta)$ なら
  $ z^(2 \/ 3) = r^(2 \/ 3) upright(e)^(2 upright(i) theta \/ 3) $
  で、偏角が $2 \/ 3$ 倍になります。$0 < theta < 3 pi \/ 2$ は $0 < 2 theta \/ 3 < pi$ に写るので、上半分の平面になります。

  #strong[(2)]　$psi = op("Im")(U z^(2 \/ 3)) = U r^(2 \/ 3) sin(2 theta \/ 3)$ です。$theta = 0$（正の $x$ 軸）では $sin 0 = 0$、$theta = 3 pi \/ 2$（負の $y$ 軸）では $sin pi = 0$ なので、どちらの壁の上でも $psi = 0$ で、壁は流線です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　速さは $|dif Phi \/ upright(d) z| = (2 \/ 3) U r^(-1 \/ 3)$ で、角に近づくと $r^(-1 \/ 3)$ のように無限に大きくなります。板の縁（角 $2 pi$）では $r^(-1 \/ 2)$ でした。角が大きく出っ張るほど、縁に近づいたときに速さが急に大きくなります。
  ]
]
