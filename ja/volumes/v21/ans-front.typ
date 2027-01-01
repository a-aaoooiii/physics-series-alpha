#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [回転を成分で計算し、回転の発散が0になることを確かめること。電荷の保存を積分の形で使い、球対称に流れ出す電流の大きさを求めること。], back: [第16巻第2・4節（回転、回転の発散は0）、第15巻第9節と第19巻第1節（連続の式）。この巻では第1節（アンペールの法則の矛盾）、第2節（球対称な電流と変位電流）で使います。])[
  #strong[(1)]　成分ごとに計算すると（たとえば $x$ 成分は $partial (x y^2) \/ partial y - partial (x^2 z) \/ partial z$）
  $ op("rot") bold(F) = (2 x y - x^2, thin y - y^2, thin 2 x z - z) $
  です。その発散は $(2 y - 2 x) + (1 - 2 y) + (2 x - 1) = 0$ です。

  #strong[(2)]　半径 $r$ の球の中の電荷は $(4 pi r^3 \/ 3) rho(t)$ で、その減る割合が、球面を通って出ていく電流 $4 pi r^2 J(r)$ に等しいので
  $ 4 pi r^2 J(r) = -(4 pi r^3) / 3 (upright(d) rho) / (upright(d) t) = (4 pi r^3) / 3 rho_0 / tau ee^(-t \/ tau), quad J(r) = (rho_0 r) / (3 tau) ee^(-t \/ tau) $
  です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [線電荷の電場をガウスの法則で求め、ポテンシャルの差と、電場のエネルギーを計算すること。], back: [第17巻第4・5節（ガウスの法則、対称性による電場の計算）、第17巻第7節（ポテンシャルの差）、第18巻第3節（電場のエネルギー密度）。この巻では第4節（同軸ケーブルが運ぶエネルギー）、第5節（ケーブルの場の運動量）で使います。])[
  #strong[(1)]　直線を軸とする半径 $s$、長さ $ell$ の円筒の閉じた面で、ガウスの法則を使います。対称性から電場は軸から外向きで、大きさは $s$ だけで決まり、ふたを通る流束は0です。側面の流束 $E times 2 pi s ell$ が $lambda ell \/ epsilon_0$ に等しいので
  $ E = lambda / (2 pi epsilon_0 s) $
  で、外向きです。

  #strong[(2)]　$s = a$ から $b$ へ電場にそって線積分すると
  $ phi(a) - phi(b) = integral_a^b lambda / (2 pi epsilon_0 s) dif s = lambda / (2 pi epsilon_0) ln b / a $
  で、$lambda > 0$ なので、$a$ の点（直線に近い点）のほうが高くなります。

  #strong[(3)]　長さあたりのエネルギーは、半径 $s$、幅 $dif s$ の筒の断面積 $2 pi s dif s$ を使って
  $ integral_a^b epsilon_0 / 2 (lambda / (2 pi epsilon_0 s))^2 2 pi s dif s = lambda^2 / (4 pi epsilon_0) ln b / a = 1 / 2 lambda V $
  です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [アンペールの法則と対称性で、太い導線と同軸の導体のまわりの磁場を求めること。], back: [第19巻第7・8節（アンペールの法則、対称性による磁場の計算）。この巻では第2節（極板のあいだの磁場）、第4節（導線と同軸ケーブルのまわりのエネルギーの流れ）で使います。])[
  #strong[(1)]　磁場は軸を囲む向きで、大きさは $s$ だけで決まります。半径 $s$ の円で循環をとると $B times 2 pi s$ です。中（$s <= a$）では、円の中を通る電流は $I s^2 \/ a^2$ なので $B = mu_0 I s \/ (2 pi a^2)$、外（$s >= a$）では $B = mu_0 I \/ (2 pi s)$ です。

  #strong[(2)]　$a < s < b$ では、円の中を通る電流は導線の $I$ だけなので、$B = mu_0 I \/ (2 pi s)$ です。$s > b$ では、円の中を通る電流の合計が $I - I = 0$ なので、$B = 0$ です。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [ソレノイドの中の磁場と磁場のエネルギーを求め、ファラデーの法則で誘導電場を、中と外で求めること。], back: [第19巻第8節（ソレノイドの磁場）、第20巻第2・3節（ファラデーの法則、ソレノイドのまわりの誘導電場）、第20巻第6節（磁場のエネルギー密度）。この巻では第2節（ソレノイドの中の変位電流）、第4節（確認問題4.2）、第6節（一様に変わる磁場のポテンシャル）で使います。])[
  #strong[(1)]　中の磁場は $B = mu_0 n I$ です。長さあたりの磁場のエネルギーは、エネルギー密度 $B^2 \/ (2 mu_0)$ に断面積 $pi a^2$ をかけて
  $ (mu_0 n^2 I^2) / 2 pi a^2 $
  です。

  #strong[(2)]　半径 $s$ の円で、ファラデーの法則 $E_phi times 2 pi s = -upright(d) Phi \/ upright(d) t$ を使います（円は、磁場の向きから見て右ねじの向きにたどります）。$Phi$ は、$s < a$ では $pi s^2 mu_0 n I$、$s > a$ では $pi a^2 mu_0 n I$ なので
  $ E_phi = -s / 2 mu_0 n (upright(d) I) / (upright(d) t) quad (s < a), quad E_phi = -a^2 / (2 s) mu_0 n (upright(d) I) / (upright(d) t) quad (s > a) $
  です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [ベクトル解析の2つの公式を具体的な場で確かめ、3次元の波動方程式の解の条件を求めること。], back: [第16巻第7節（ベクトル解析の公式）、第11巻第10節（3次元の波動方程式）。この巻では第4・6・7節で使います。])[
  #strong[(1)]　$bold(F) times bold(G) = (y, 0, 0) times (0, 0, x) = (0, -x y, 0)$ なので、$op("div") (bold(F) times bold(G)) = partial (-x y) \/ partial y = -x$ です。$op("rot") bold(F) = (0, 0, -1)$、$op("rot") bold(G) = (0, -1, 0)$ なので、$bold(G) dot op("rot") bold(F) - bold(F) dot op("rot") bold(G) = -x - 0 = -x$ で、等しくなります。

  #strong[(2)]　成分ごとに回転を2回とると
  $ op("rot") bold(F) = (0, 0, 2 x y), quad op("rot") (op("rot") bold(F)) = (2 x, -2 y, 0) $
  です。$op("div") bold(F) = x^2$ なので
  $ nabla (op("div") bold(F)) - nabla^2 bold(F) = (2 x, 0, 0) - (0, 2 y, 0) = (2 x, -2 y, 0) $
  で、等しくなります。

  #strong[(3)]　$nabla^2 u = -k^2 u$、$partial^2 u \/ partial t^2 = -omega^2 u$ なので
  $ nabla^2 u - 1 / v^2 (partial^2 u) / (partial t^2) = (-k^2 + omega^2 / v^2) u $
  です。これがいつも0になる条件は $omega = v k$ です。
]
]
