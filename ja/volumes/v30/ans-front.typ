#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [ローレンツ変換でできごとの座標を変換し、不変間隔と固有時を求められること。], back: [第29巻第3・4・6節（ローレンツ変換、固有時、不変間隔）。この巻では第1・#box[2節]で使います。])[
  #strong[(1)]　$gamma = 1 \/ sqrt(1 - 0.36) = 1.25$なので
  $ c t' = 1.25 (10 - 0.60 times 6.0) "m" = 8.0 "m", quad x' = 1.25 (6.0 - 0.60 times 10) "m" = 0 $
  です。不変間隔は、Sで$-(10)^2 + 6.0^2 = -64 space "m"^2$、S′で$-(8.0)^2 + 0 = -64 space "m"^2$で、同じです。

  #strong[(2)]　S′では、時計は原点にとどまっているので、固有時はS′の時刻の差そのもので、$c Delta tau = 8.0$~mです。したがって、$Delta tau = 8.0 "m" \/ (3.0 times 10^8 "m/s") approx 2.7 times 10^(-8)$~sです。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [相対論的な速度の合成と、ドップラー効果の式を使えること。], back: [第29巻第7節（速度の合成、ドップラー効果）。この巻では第2・6節で使います。])[
  #strong[(1)]　$u = (0.50 c + 0.50 c) \/ (1 + 0.50 times 0.50) = 1.0 c \/ 1.25 = 0.80 c$です。

  #strong[(2)]　$f = f_0 sqrt((1 + 0.60) \/ (1 - 0.60)) = f_0 sqrt(4) = 2.0 f_0$です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [2階のテンソルの変わり方$T' = R T R^upright(T)$を、行列の計算と成分の式の両方で使えること。], back: [第13巻第7節（2階のテンソル）。この巻では第1節で使います。])[
  #strong[(1)]　$R T$を先に計算してから$R^upright(T)$をかけると
  $ R T = mat(0, -2, 0; 1, 0, 0; 0, 0, 3), quad T' = R T R^upright(T) = mat(0, -2, 0; 1, 0, 0; 0, 0, 3) mat(0, 1, 0; -1, 0, 0; 0, 0, 1) = mat(2, 0, 0; 0, 1, 0; 0, 0, 3) $
  です。$x$と$y$の軸を入れかえたので、対角の1と2が入れかわりました。

  #strong[(2)]　回した座標では$a'_i = sum_k R_(i k) a_k$、$b'_j = sum_l R_(j l) b_l$なので
  $ T'_(i j) = a'_i b'_j = sum_(k, l) R_(i k) R_(j l) a_k b_l = sum_(k, l) R_(i k) R_(j l) T_(k l) $
  で、2階のテンソルの変わり方です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [テイラー展開、双曲線関数、仕事率の計算と、運動量保存則を確かめること。], back: [第2巻第4・7節（テイラー展開、双曲線関数）、第4巻第11節（仕事率）、第5巻第2節（弾性衝突）。この巻では第2〜5節で使います。])[
  #strong[(1)]　$(1 + y)^r approx 1 + r y + r (r - 1) y^2 \/ 2$で$y = -x$、$r = -1 \/ 2$とすると、$r (r - 1) \/ 2 = 3 \/ 8$なので、$(1 - x)^(-1 \/ 2) approx 1 + x \/ 2 + 3 x^2 \/ 8$です。

  #strong[(2)]　定義から
  $ cosh^2 theta - sinh^2 theta = ((ee^theta + ee^(-theta))^2 - (ee^theta - ee^(-theta))^2) / 4 = (4 ee^theta ee^(-theta)) / 4 = 1 $
  です。$tanh 1.0 = (ee - ee^(-1)) \/ (ee + ee^(-1)) approx (2.718 - 0.368) \/ (2.718 + 0.368) approx 0.76$です。

  #strong[(3)]　仕事率は$bold(F) dot bold(v) = 1.0 times 3.0 + (-2.0) times 4.0 + 5.0 times 0 = -5.0$~Wです。

  #strong[(4)]　運動量の保存$bold(p) = bold(p)_1 + bold(p)_2$を2乗した$p^2 = p_1^2 + p_2^2 + 2 bold(p)_1 dot bold(p)_2$と、運動エネルギーの保存$p^2 = p_1^2 + p_2^2$（$2 m$が共通）から、$bold(p)_1 dot bold(p)_2 = 0$で、2つの球は直角に分かれます。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [電子ボルトとサイクロトロン運動を思い出すこと。], back: [第17巻第7節（電子ボルト）、第19巻第2節（サイクロトロン運動）。この巻では第3・5節で使います。])[
  #strong[(1)]　100~eVで、$100 times 1.60 times 10^(-19)$~J $= 1.6 times 10^(-17)$~Jです。

  #strong[(2)]　$r = m v \/ (q B) = 1.67 times 10^(-27) times 1.0 times 10^6 \/ (1.60 times 10^(-19) times 0.50)$~m $approx 2.1 times 10^(-2)$~mです。
]
]
