#import "/template/physics.typ": *

#ans-chapter([第3節　無限に長い棒の拡散])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [熱核が拡散方程式を満たすことを、フーリエ変換を使わずに直接確かめること。熱核はどこでも正なのに、遠くでは急に小さくなることを、数で見ること。])[
  #strong[(1)]　$G = (4 pi D t)^(-1 \/ 2) ee^(-x^2 \/ (4 D t))$ を $t$ で微分します。前の因子の微分は $-(1 \/ (2 t)) (4 pi D t)^(-1 \/ 2)$、指数の微分は $x^2 \/ (4 D t^2)$ なので
  $ (partial G)/(partial t) = G (-1 / (2 t) + x^2 / (4 D t^2)) $
  です。$x$ では、$partial G \/ partial x = G times (-x \/ (2 D t))$ で、もう1回微分すると（積の微分）
  $ (partial^2 G)/(partial x^2) = G (x / (2 D t))^2 - G / (2 D t) = G (x^2 / (4 D^2 t^2) - 1 / (2 D t)) $
  です。$D$ をかけると $G (x^2 \/ (4 D t^2) - 1 \/ (2 t))$ で、$partial G \/ partial t$ と同じです。

  #strong[(2)]　$1 \/ sqrt(4 pi D t)$ も $ee^(-x^2 \/ (4 D t))$ も正なので、$t > 0$ ならどの $x$ でも $G > 0$ で、熱は一瞬でどこにでも届いています。$x = 3 sigma$ では $x^2 \/ (4 D t) = 9 sigma^2 \/ (2 sigma^2) = 4.5$ なので、$G$ は中心の $ee^(-4.5) approx 0.011$ 倍です。$sigma$ の数倍より外では値が急に小さくなるので、目に見えて温まるのは中心から $sigma$ の数倍までで、その距離は $sqrt(t)$ に比例してのびます。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [フーリエ変換を使って、ガウス関数の形の初めの温度が、ガウス関数のまま、時刻 $t$ に幅の2乗が $s_0^2+2D t$ になることを確かめること。])[
  #strong[(1)]　$ee^(-a x^2)$ の変換の式で $a = 1 \/ (2 s_0^2)$ とおくと、$sqrt(pi \/ a) = s_0 sqrt(2 pi)$、$k^2 \/ (4 a) = s_0^2 k^2 \/ 2$ なので
  $ tilde(f)(k) = U_0 s_0 sqrt(2 pi) ee^(-s_0^2 k^2 \/ 2) $
  です。本文のステップ2から
  $ tilde(u)(k, t) = tilde(f)(k) ee^(-D k^2 t) = U_0 s_0 sqrt(2 pi) ee^(-(s_0^2 + 2 D t) k^2 \/ 2) = U_0 s_0 / s dot s sqrt(2 pi) ee^(-s^2 k^2 \/ 2) $
  です。最後の形の $s sqrt(2 pi) ee^(-s^2 k^2 \/ 2)$ は、$ee^(-x^2 \/ (2 s^2))$ の変換です。逆変換で戻すと
  $ u(x, t) = U_0 s_0 / s ee^(-x^2 \/ (2 s^2)), quad s^2 = s_0^2 + 2 D t $
  です。

  #strong[(2)]　中央の温度 $U_0 s_0 \/ s$ が $U_0 \/ 2$ になるのは、$s = 2 s_0$、つまり $s_0^2 + 2 D t = 4 s_0^2$ のときで
  $ t = (3 s_0^2) / (2 D) = (3 times (0.010)^2) / (2 times 2.0 times 10^(-5)) "s" = 7.5 "s" $
  です。

  #strong[(3)]　ガウス積分から $integral ee^(-x^2 \/ (2 s^2)) dif x = s sqrt(2 pi)$ なので、$integral u dif x = U_0 (s_0 \/ s) s sqrt(2 pi) = U_0 s_0 sqrt(2 pi)$ です。$s$ によらないので、時刻によりません。これは $tilde(u)(0, t) = tilde(f)(0)$ とも同じです（$k = 0$ の成分は消えない）。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [熱核から温度の積分を求め、移った熱が $sqrt(t)$ に比例することと、熱の流れが $1 \/ sqrt(t)$ に比例して減ることを確かめること。])[
  #strong[(1)]　初めに温度が0でないのは $x'<0$ だけです。熱核との畳み込みで $y=x-x'$ とおくと、$u(x,t)=U_0 integral_x^infinity G(y,t) dif y$ です。これを積分すると
  $ integral_0^infinity u dif x = U_0 integral_0^infinity (integral_x^infinity G(y, t) dif y) dif x $
  です。積分する範囲は $0 < x < y$ の部分なので、順序を入れかえると、$y$ を止めて $x$ を0から $y$ まで積分することになり
  $ = U_0 integral_0^infinity G(y, t) (integral_0^y dif x) dif y = U_0 integral_0^infinity y G(y, t) dif y $
  です。$y ee^(-y^2 \/ (4 D t))$ は $-2 D t ee^(-y^2 \/ (4 D t))$ の導関数なので
  $ U_0 / sqrt(4 pi D t) [-2 D t ee^(-y^2 \/ (4 D t))]_0^infinity = U_0 (2 D t) / sqrt(4 pi D t) = U_0 sqrt((D t) / pi) $
  です。

  #strong[(2)]　右側へ移った量は $sqrt(t)$ に比例し、$t$ には比例しません。つないだ点を通る熱の流れは、この量を時刻で微分したものに比例し
  $ (dif)/(dif t) (U_0 sqrt((D t) / pi)) = U_0 / 2 sqrt(D / (pi t)) $
  なので、$1 \/ sqrt(t)$ に比例して減っていきます。つないだ直後は温度の勾配が急で、熱がたくさん流れますが、勾配がならされるにつれて流れが弱まるのです。フーリエの法則で、つないだ点の勾配 $-U_0 G(0, t)$ から計算しても同じ結果になります。
]
]
