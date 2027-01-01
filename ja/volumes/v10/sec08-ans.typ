#import "/template/physics.typ": *

#ans-chapter([第8節　デルタ関数])

#block(breakable:false)[
#answer("s8.1", [8.1], aim: [値を取り出す性質と、変数変換の式 $delta(g(x)) = sum delta(x - x_i) \/ abs(g'(x_i))$ を使うこと。山が積分の区間に入っているかを確かめること。])[
  #strong[(1)]　$x = pi \/ 3$ での $cos x$ の値を取り出すので、$cos(pi \/ 3) = 1 \/ 2$ です。

  #strong[(2)]　$delta(2 x - 1) = delta(2 (x - 1 \/ 2)) = delta(x - 1 \/ 2) \/ 2$ なので、積分は $(1 \/ 2)(1 \/ 2)^2 = 1 \/ 8$ です。

  #strong[(3)]　$g(x) = x^2 - 4$ は $x = plus.minus 2$ で0になり、$|g'(plus.minus 2)| = 4$ なので、定理から
  $ delta(x^2 - 4) = (delta(x - 2) + delta(x + 2)) / 4 $
  です。積分は $(upright(e)^2 + upright(e)^(-2)) \/ 4$ です。

  #strong[(4)]　$delta(x + 1)$ の山は $x = -1$ にあり、積分の区間 $x >= 0$ に入っていないので、積分は0です。
]
]

#block(breakable:false)[
#answer("s8.2", [8.2], aim: [瞬間の力の運動方程式を、デルタ関数と階段関数で書いて積分すること。])[
  #strong[(1)]　運動方程式 $m dif v \/ upright(d) t = -J delta(t - t_0)$ を、$t_0$ より前の時刻から $t$ まで積分すると
  $ m v(t) - m v_0 = -J integral_(-infinity)^t delta(s - t_0) dif s = -J theta(t - t_0) $
  なので、$v(t) = v_0 - (J \/ m) theta(t - t_0)$ です。時刻 $t_0$ に、速度が $J \/ m$ だけ減ります。

  #strong[(2)]　$t > t_0$ で $v = v_0 - J \/ m = 0$ になるのは、$J = m v_0$ のときです。もとの運動量をちょうど打ち消す力積です。運動エネルギーは $m v_0^2 \/ 2$ から0になるので、変化は $-m v_0^2 \/ 2$ です。
]
]

#block(breakable:false)[
#answer("s8.3", [8.3], aim: [デルタ関数のフーリエ変換を求めること。$integral upright(e)^(-ii (k - k') x) dif x = 2 pi delta(k - k')$ を使って、ふつうの意味では変換のない関数の変換を求めること。])[
  #strong[(1)]　値を取り出す性質から、変換は
  $ upright(e)^(-ii k a) + upright(e)^(ii k a) = 2 cos k a $
  です。実数で、$k$ を $-k$ に変えても同じなので偶関数です。$delta(x - a) + delta(x + a)$ が $x$ の偶関数だからで、第5節ステップ3と合っています。

  #strong[(2)]　$cos k_0 x = (upright(e)^(ii k_0 x) + upright(e)^(-ii k_0 x)) \/ 2$ なので、変換は
  $ 1 / 2 integral_(-infinity)^infinity upright(e)^(-ii (k - k_0) x) dif x + 1 / 2 integral_(-infinity)^infinity upright(e)^(-ii (k + k_0) x) dif x = pi [delta(k - k_0) + delta(k + k_0)] $
  です。波数の分布は、$k = plus.minus k_0$ の2点にだけ集中しています。第5節の「よくある誤解」で、いつまでもくり返す波の分布は、ふつうの関数では書けない、決まった波数の点だけに集まったものになると書いたものが、デルタ関数で書けました。
]
]

#block(breakable:false)[
#answer("s8.4", [8.4], aim: [値が飛ぶ関数の導関数をデルタ関数で書くこと。デルタ関数を含めると、微分の変換が $ii k tilde(f)$ になる性質が、値が飛ぶ関数でも成り立つことを確かめること。])[
  #strong[(1)]　$f$ は、$0 < x < a$ で1、それ以外で0の四角い山です。$x = 0$ で値が1だけ上がり、$x = a$ で1だけ下がるので
  $ f'(x) = delta(x) - delta(x - a) $
  です。

  #strong[(2)]　$f'$ の変換は、値を取り出す性質から $1 - upright(e)^(-ii k a)$ です。$f$ の変換は
  $ tilde(f)(k) = integral_0^a upright(e)^(-ii k x) dif x = [upright(e)^(-ii k x) / (-ii k)]_0^a = (1 - upright(e)^(-ii k a)) / (ii k) $
  なので、$ii k tilde(f)(k) = 1 - upright(e)^(-ii k a)$ で、$f'$ の変換に等しくなります。
]
]
