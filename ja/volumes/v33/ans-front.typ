#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [偏微分では、固定する変数をどれにするかで値が変わることを確かめ、偏微分の順序交換を計算できること。], back: [第4巻第6・7節（偏微分、偏微分の順序交換、多変数の連鎖律）、第32巻第2節（式を読む、手が止まりやすいところ：固定する変数を右下に書く記号）。この記号の偏微分を、この巻では第1節から使います。])[
  #strong[(1)]　$y$を一定にすると、$(partial u slash partial x)_y = 1$です。

  #strong[(2)]　$w = x - y$から$y = x - w$です。これを入れると
  $ u = x + (x - w) = 2 x - w $
  なので、$(partial u slash partial x)_w = 2$で、(1)とは違います。$w$を一定にして$x$を増やすと、$y$も同じだけ増えるからです。

  #strong[(3)]　$partial f slash partial x = 2 x ln y$を$y$で偏微分すると$2 x slash y$、$partial f slash partial y = x^2 slash y$を$x$で偏微分すると$2 x slash y$で、等しくなります。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [ヤコビアンを、偏微分を並べた行列式として計算できること。], back: [第5巻第7節（座標変換とヤコビアン）。この巻では第4節で、偏微分の変数を取り替えるのに使います。])[
  #strong[(1)]　まず、$x$と$y$をそれぞれ$r$と$phi$で偏微分します。列の順序を$r,phi$とすると、偏微分を並べた行列は
  $ mat(cos phi,-r sin phi; sin phi,r cos phi) $
  です。第2列の両方に$r$が現れます。この行列の行列式を計算すると
  $ (partial(x, y)) / (partial(r, phi)) = (partial x) / (partial r) (partial y) / (partial phi) - (partial x) / (partial phi) (partial y) / (partial r) = cos phi dot r cos phi - (-r sin phi) sin phi = r $
  です。

  #strong[(2)]　半径が$r$のところでは、角度の幅$dif phi$に対する弧の長さは$r dif phi$です。微小な面積は$r dif r dif phi$となり、(1)の結果と一致します。半径を0から$a$、角度を0から$2 pi$まで積分すると、円の面積は
  $ integral_0^(2 pi) integral_0^a r dif r dif phi = 2 pi dot a^2 / 2 = pi a^2 $
  です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [2行2列の判定で2次形式の正定値を見分け、多変数のテイラー展開の2次の項の符号を調べられること。], back: [第9巻第5節（2次形式、正定値）、第13巻第4節（多変数のテイラー展開）。この巻では第5節で、平衡の安定性を調べるのに使います。])[
  #strong[(1)]　2つの2次形式の行列は
  $ A_1 = mat(2, 1; 1, 1), quad A_2 = mat(1, 2; 2, 1) $
  です。$A_1$は、左上の成分$2 > 0$、行列式$2 - 1 = 1 > 0$なので、$q_1$は正定値です。$A_2$は、行列式$1 - 4 = -3 < 0$なので、$q_2$は正定値ではありません。

  実際、$(x, y) = (1, -1)$で$q_2 = -2$です。

  #strong[(2)]　点$(1, 1)$では$f = 0$で、偏微分の値は次のとおりです。
  $ (partial f) / (partial x) = 1, quad (partial f) / (partial y) = 2, quad (partial^2 f) / (partial x^2) = -1, quad (partial^2 f) / (partial y^2) = -2, quad (partial^2 f) / (partial x partial y) = 0 $
  したがって
  $ f approx (x - 1) + 2 (y - 1) - 1 / 2 (x - 1)^2 - (y - 1)^2 $
  です。2次の項は、$(x, y) != (1, 1)$でいつも負です（負定値）。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [ルジャンドル変換を計算し、新しい変数での微分がもとの変数に戻ることを確かめられること。], back: [第14巻第1節（ルジャンドル変換）。この巻では第2節で、自由エネルギーを作るのに使います。])[
  #strong[(1)]　$p = 2 a x$なので$x = p slash (2 a)$です。
  $ g(p) = p dot p / (2 a) - a (p / (2 a))^2 = p^2 / (2 a) - p^2 / (4 a) = p^2 / (4 a) $
  です。

  #strong[(2)]　$g'(p) = p slash (2 a)$で、これは$x$に等しくなります。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [理想気体の等温膨張と真空への膨張で、エントロピーの変化を求め、状態量であることを使えること。], back: [第32巻第8・9節（エントロピー、エントロピー増大則）。この巻では第1節から、エントロピーを基本の関数として使います。])[
  #strong[(1)]　温度一定なので$Delta U = 0$で、気体が受け取る熱は、外にする仕事に等しく
  $ Q = n R T ln 2 = 8.314 times 300 times ln 2 "J" approx 1.7 times 10^3 "J" $
  です。可逆なので、$Delta S = Q slash T = n R ln 2 approx 5.8$~J/Kです。

  #strong[(2)]　エントロピーは状態量で、はじめと終わりの状態は(1)と同じなので、$Delta S approx 5.8$~J/Kです。断熱壁の中なので外界は変わらず、全体のエントロピーは5.8~J/K増えました。これは不可逆な変化です。
]
]
