#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [2つの変数の関数を、片方を止めて微分すること。変数を取りかえた関数を、多変数の連鎖律で偏微分すること。], back: [第4巻第6節（偏微分）、第4巻第7節（多変数の連鎖律、ステップ5「2つの変数に取りかえるとき」）。この巻では第1節から、とくに第3・10節で使います])[
  #strong[(1)]　$t$ を止めて $x$ で微分すると、合成関数の微分から
  $ (partial u) / (partial x) = 2 cos(2 x - 3 t), quad (partial^2 u) / (partial x^2) = -4 sin(2 x - 3 t) $
  です。$x$ を止めて $t$ で2回微分すると、$partial^2 u \/ partial t^2 = -9 sin(2 x - 3 t)$ です。

  #strong[(2)]　$partial xi \/ partial x = partial eta \/ partial x = 1$、$partial xi \/ partial t = -2$、$partial eta \/ partial t = 2$ なので、多変数の連鎖律から
  $ (partial u) / (partial x) = (partial U) / (partial xi) + (partial U) / (partial eta), quad (partial u) / (partial t) = -2 (partial U) / (partial xi) + 2 (partial U) / (partial eta) $
  です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [テイラー展開を2次まで書くこと。小角近似の誤差が、角の3乗の大きさであることを、数で見ること。], back: [第2巻第4節（テイラー展開）、第2巻第8節（小角近似）。この巻では第1・2節で使います])[
  #strong[(1)]　$cos$ の導関数は $-sin$、2回微分は $-cos$ なので
  $ cos(x + h) approx cos x - h sin x - h^2 / 2 cos x $
  です。

  #strong[(2)]　展開の次の項まで残すと、$sin theta approx theta - theta^3 \/ 6$、$cos theta approx 1 - theta^2 \/ 2$ です。$1 \/ cos theta approx 1 + theta^2 \/ 2$（第2巻第1節の $(1 + x)^(-1) approx 1 - x$）なので、$tan theta approx (theta - theta^3 \/ 6)(1 + theta^2 \/ 2) approx theta + theta^3 \/ 3$ です。差は $tan theta - sin theta approx theta^3 \/ 2 = 5.0 times 10^(-4)$ で、$theta = 0.10$ の 0.5% ほどです。小角近似のずれ（$theta^3 \/ 6$ と $theta^3 \/ 3$）は $theta$ の3乗の大きさで、$theta$ に比べて小さいことがわかります。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [複素振幅の絶対値と偏角から、振幅と位相を読むこと。$cos^2$ の時間平均が $1 \/ 2$ であることを使うこと。], back: [第3巻第7節（複素表示）、第3巻第10節（時間平均）。この巻では第4・7〜11節で使います])[
  #strong[(1)]　複素振幅を絶対値と偏角で書くと
  $ 2 + 2 ii = 2 sqrt(2) upright(e)^(ii pi \/ 4) $
  なので、振幅は $a = 2 sqrt(2)$、位相の遅れは $phi = pi \/ 4$ で、$x(t) = 2 sqrt(2) cos(omega t - pi \/ 4)$ です。

  #strong[(2)]　$cos^2 omega t = (1 + cos 2 omega t) \/ 2$ で、$cos 2 omega t$ の1周期の平均は0なので、平均は $1 \/ 2$ です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [2つのおもりの基準振動を、運動方程式の和と差から求めること。], back: [第9巻第7節（基準振動）。この巻では第5・6節で使います])[
  2つの式を足すと $m (x_1 + x_2)'' = -k (x_1 + x_2)$、引くと $m (x_1 - x_2)'' = -3 k (x_1 - x_2)$ です。基準振動は、形 $(1, 1)$（同じ向きにそろってずれる）で角振動数 $sqrt(k \/ m)$ と、形 $(1, -1)$（逆向きにずれる）で角振動数 $sqrt(3 k \/ m)$ です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [おもりの列の分散関係を読み、波長が長いときの近似を確かめること。], back: [第9巻第9節（格子振動の基準振動、分散関係）。この巻では第1節、第5節（おもりの列の極限）、第9節で使います])[
  #strong[(1)]　$theta = pi \/ 3$ では $omega = 2 sqrt(k \/ m) sin(pi \/ 6) = sqrt(k \/ m)$、$theta = pi$ では $omega = 2 sqrt(k \/ m)$（いちばん大きい角振動数）です。

  #strong[(2)]　$theta$ が小さいと、小角近似で $sin(theta \/ 2) approx theta \/ 2$ なので、$omega approx sqrt(k \/ m) theta$ で、$theta$ に比例します。
]
]

#block(breakable:false)[
#answer("in6", [6], kind: [入口テスト], aim: [3倍角の公式で、$sin^3$ を $sin$ だけの級数に直すこと。ガウス関数の変換で、幅の反比例関係を読むこと。], back: [第10巻第2節（$sin$ だけのフーリエ級数）、第10巻第7節（ガウス関数の変換、幅の反比例関係）。この巻では第6・9節で使います])[
  #strong[(1)]　$sin^3 alpha = (3 sin alpha - sin 3 alpha) \/ 4$ なので、$f(x) = (3 \/ 4) sin(pi x \/ L) - (1 \/ 4) sin(3 pi x \/ L)$ です。$b_1 = 3 \/ 4$、$b_3 = -1 \/ 4$ で、ほかの係数は0です。

  #strong[(2)]　第10巻第7節の形 $upright(e)^(-x^2 \/ (2 sigma^2))$ と比べると、$upright(e)^(-a x^2)$ の $x$ での幅は $sigma = 1 \/ sqrt(2 a)$ なので、$a$ を4倍にすると半分になります。変換 $upright(e)^(-k^2 \/ (4 a))$ の $k$ での幅は $sqrt(2 a)$ なので、2倍になります。幅の積は1のまま変わりません。
]
]
