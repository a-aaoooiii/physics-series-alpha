#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [球座標で書いた関数のラプラシアンを球座標の式で計算し、直交座標での値と比べられること。$r$だけの関数のラプラシアンを計算できること。], back: [第5巻第7節（球座標）、第16巻第6節（曲線座標のラプラシアン）。この巻では第2・4・#box[5節]で使います。])[
  #strong[(1)]　$x^2 + y^2 = r^2 sin^2 theta$、$z^2 = r^2 cos^2 theta$なので
  $ f = r^2 (sin^2 theta - 2 cos^2 theta) = r^2 (1 - 3 cos^2 theta) $
  です。

  #strong[(2)]　球座標のラプラシアンのうち、動径方向の項は、$r^2 partial f slash partial r = 2 r^3 (1 - 3 cos^2 theta)$を$r$で微分して$r^2$で割り、$6 (1 - 3 cos^2 theta)$です。$theta$の部分は、$partial f slash partial theta = 6 r^2 sin theta cos theta$から
  $ 1 / (r^2 sin theta) partial / (partial theta) (6 r^2 sin^2 theta cos theta) = 6 / (sin theta) (2 sin theta cos^2 theta - sin^3 theta) = 6 (3 cos^2 theta - 1) $
  です。$phi$の部分は0なので、合わせて$nabla^2 f = 0$です。直交座標では$nabla^2 f = 2 + 2 - 4 = 0$で、一致します。

  #strong[(3)]　$r$だけの関数では動径方向の項だけが残ります。$partial f slash partial r = -ee^(-r)$なので
  $ nabla^2 f = 1 / r^2 (dif) / (dif r) (-r^2 ee^(-r)) = 1 / r^2 (-2 r + r^2) ee^(-r) = (1 - 2 / r) ee^(-r) $
  です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [外積で角運動量を、ポアソン括弧で$L_z$が生み出す回転を求められること。原子の大きさでのクーロン力のエネルギーを、eVで見積もれること。], back: [第5巻第4節（角運動量）、第14巻第4・#box[9節]（ポアソン括弧、回転の生成子）、第17巻第1節（クーロンの法則）。この巻では第2・6・#box[10節]で使います。])[
  #strong[(1)]　$bold(L) = (y p_z - z p_y, z p_x - x p_z, x p_y - y p_x)$に入れると
  $ bold(L) = (2 times 3 - 0, 0 - 1 times 3, 1 times 1 - 0) = (6, -3, 1) $
  で、単位はkg·m²/sです。

  #strong[(2)]　$L_z = x p_y - y p_x$なので、ポアソン括弧の定義から
  $ {x, L_z} = (partial L_z) / (partial p_x) = -y, quad {y, L_z} = (partial L_z) / (partial p_y) = x $
  です。$L_z$が生み出す変換は$delta x = epsilon {x, L_z} = -epsilon y$、$delta y = epsilon x$で、$z$軸のまわりの角$epsilon$の回転です。

  #strong[(3)]　ポテンシャルエネルギーは
  $ -(e^2) / (4 pi epsilon_0 r) = -(8.99 times 10^9 times (1.60 times 10^(-19))^2) / (5.3 times 10^(-11)) "J" approx -4.3 times 10^(-18) "J" $
  で、$1.60 times 10^(-19)$~Jで割ると、約$-27$~eVです。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [微分方程式に級数を入れて漸化式を作り、級数が途中で終わる条件を見つけられること。ルジャンドル多項式と、ガンマ関数の形の積分を使えること。], back: [第26巻第7節（級数解法とルジャンドル多項式）、第27巻第4節（エルミート多項式）、第10巻第7節（ガンマ関数）。この巻では第6〜#box[8節]で使います。])[
  #strong[(1)]　$y'' = sum k (k - 1) a_k x^(k - 2)$の$k$を$k + 2$にずらして、$x^k$の係数を集めると
  $ (k + 2)(k + 1) a_(k + 2) - 2 k a_k + 2 lambda a_k = 0, quad a_(k + 2) = (2 (k - lambda)) / ((k + 1)(k + 2)) a_k $
  です。$lambda = 2$、$a_0 = 1$では、$a_2 = 2 (0 - 2) slash 2 = -2$、$a_4 = 2 (2 - 2) a_2 slash 12 = 0$で、そこから先の偶数の係数はすべて0です。$a_1 = 0$なので奇数の係数も0で、$y = 1 - 2 x^2$という多項式です。

  #strong[(2)]　$y = (3 x^2 - 1) slash 2$、$y' = 3 x$、$y'' = 3$を入れると
  $ (1 - x^2) times 3 - 2 x times 3 x + 6 times (3 x^2 - 1) / 2 = 3 - 3 x^2 - 6 x^2 + 9 x^2 - 3 = 0 $
  です。

  #strong[(3)]　$s = 2 r$とおくと
  $ integral_0^infinity r^4 ee^(-2 r) dif r = 1 / 2^5 integral_0^infinity s^4 ee^(-s) dif s = (4!) / 32 = 3 / 4 $
  です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [交換子を、演算子の積の順番に気をつけて計算できること。対角の行列の指数関数を求められること。], back: [第40巻第2・#box[7節]（交換子、正準交換関係と計算の規則）、第9巻第6節（行列の指数関数）。この巻では第2・3・#box[10節]で使います。])[
  #strong[(1)]　あいだに$hat(p) hat(x) hat(p)$を引いて足すと
  $ hat(x) hat(p)^2 - hat(p)^2 hat(x) = (hat(x) hat(p) - hat(p) hat(x)) hat(p) + hat(p) (hat(x) hat(p) - hat(p) hat(x)) = ii ℏ hat(p) + hat(p) ii ℏ = 2 ii ℏ hat(p) $
  です。

  #strong[(2)]　同じように$hat(B) hat(A) hat(C)$を引いて足すと、$hat(A) hat(B) hat(C) - hat(B) hat(C) hat(A) = (hat(A) hat(B) - hat(B) hat(A)) hat(C) + hat(B) (hat(A) hat(C) - hat(C) hat(A))$です。

  #strong[(3)]　$A$は対角の行列で、$A^n$は対角に$1$と$(-1)^n$が並びます。級数の成分ごとに足すと、$ee^(ii theta A)$は対角に$ee^(ii theta)$と$ee^(-ii theta)$が並ぶ行列です。$theta = pi$では、どちらも$-1$で、単位行列の$-1$~倍です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [ベクトルポテンシャルの回転から磁場を求め、サイクロトロン運動の角振動数と、量子調和振動子のエネルギーと基底状態を思い出せること。], back: [第19巻第2・#box[9節]（サイクロトロン運動、ベクトルポテンシャル）、第39巻第5節（量子調和振動子）。この巻では第8・#box[9節]で使います。])[
  #strong[(1)]　$op("rot") bold(A)$の$z$成分は$partial A_y slash partial x - partial A_x slash partial y = B$で、$A_z = 0$で$A_y$は$x$だけの関数なので、$x$成分と$y$成分は0です。$z$の向きの一様な磁場$B$です。

  #strong[(2)]　速さ$v$、半径$r$の円運動で、向心力が磁場からの力なので$m v^2 slash r = abs(q) v B$です。角振動数は$omega = v slash r = abs(q) B slash m$で、速さによりません。

  #strong[(3)]　エネルギー固有値は$(n + 1 slash 2) ℏ omega$（$n = 0, 1, 2, dots$）です。いちばん低い状態は、$ell = sqrt(ℏ slash (m omega))$として$ee^(-x^2 slash (2 ell^2))$に比例します。
]
]
