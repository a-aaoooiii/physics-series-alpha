#import "/template/physics.typ": *

#ans-chapter([第7節　中心極限定理])

#block(breakable:false)[
#answer("s7.1", [7.1], aim: [特性関数を積分で求め、2次まで展開して分散を読み取り、和をそろえた特性関数が$upright(e)^(-k^2 slash 2)$に近づくことをたどれること。], back: [第2巻第5節の正弦のテイラー級数、第3節の確認問題3.1])[
  #strong[(1)]　確率密度関数は$[-a, a]$で$1 slash (2 a)$なので
  $ phi(k) = 1 / (2 a) integral_(-a)^a upright(e)^(ii k x) dif x = frac(upright(e)^(ii k a)-upright(e)^(-ii k a),2 a ii k) = (sin (k a)) / (k a) $
  です。ここで$upright(e)^(ii u) - upright(e)^(-ii u) = 2 ii sin u$を使いました。$k=0$では極限を取り、$phi(0)=1$です。

  #strong[(2)]　$sin u = u - u^3 slash 6 + dots.c$なので、$sin u slash u = 1 - u^2 slash 6 + dots.c$で、$phi(k) approx 1 - a^2 k^2 slash 6$です。平均は0なので、ステップ2の$1 - sigma^2 k^2 slash 2$と比べて、$sigma^2 = a^2 slash 3$です。第3節の確認問題3.1の$L^2 slash 12$で$L = 2 a$とした値と同じです。

  #strong[(3)]　$phi_(Z_N)(k) = [phi(k slash (sigma sqrt(N)))]^N = [(sin u) slash u]^N$です（$sigma = a slash sqrt(3)$、$u = sqrt(3) k slash sqrt(N)$。$Y_i = X_i slash sigma$の特性関数が$phi(k slash sigma)$なので、ステップ4の式はこの形です）。(2)の展開で$u^2 slash 6 = k^2 slash (2 N)$なので、かっこの中は$1 - k^2 slash (2 N)$に$1 slash N^2$に比例する項を足したもので、$N -> infinity$で$upright(e)^(-k^2 slash 2)$に近づきます。
]
]

#block(breakable:false)[
#answer("s7.2", [7.2], aim: [飛び飛びの値の分布の特性関数を求め、独立な和の分布を特性関数の積から決められること。], back: [第5節ステップ1のポアソン分布、第25巻第5節の指数関数])[
  #strong[(1)]　期待値の定義から
  $ phi(k) = sum_(n = 0)^infinity upright(e)^(ii k n) lambda^n / (n!) upright(e)^(-lambda) = upright(e)^(-lambda) sum_(n = 0)^infinity (lambda upright(e)^(ii k))^n / (n!) = upright(e)^(-lambda) exp(lambda upright(e)^(ii k)) = exp(lambda (upright(e)^(ii k) - 1)) $
  です（$upright(e)^x$のテイラー級数で、$x = lambda upright(e)^(ii k)$としました）。

  #strong[(2)]　独立な和の特性関数は積なので
  $ exp(lambda_1 (upright(e)^(ii k) - 1)) exp(lambda_2 (upright(e)^(ii k) - 1)) = exp((lambda_1 + lambda_2)(upright(e)^(ii k) - 1)) $
  で、平均$lambda_1 + lambda_2$のポアソン分布の特性関数です。整数の値をとる分布では、特性関数$phi(k) = sum_n P(n) upright(e)^(ii k n)$は周期$2 pi$のフーリエ級数で、係数$P(n) = (1 slash (2 pi)) integral_(-pi)^pi phi(k) upright(e)^(-ii k n) dif k$は$phi$からただ1つに決まります（ステップ1）。よって、和はこのポアソン分布に従います。
]
]

#block(breakable:false)[
#answer("s7.3", [7.3], aim: [2乗の期待値が発散することを確かめ、平均してもばらつきが減らない分布があることを、特性関数で説明できること。], back: [第2巻第3節の逆正接の微分])[
  #strong[(1)]　$x^2 slash (x^2 + b^2) = 1 - b^2 slash (x^2 + b^2)$と書き換えると
  $ integral_(-L)^L x^2 p(x) dif x = b / pi integral_(-L)^L (1 - b^2 / (x^2 + b^2)) dif x = b / pi (2 L - 2 b arctan (L / b)) $
  です。$L -> infinity$で$arctan (L slash b) -> pi slash 2$なので、およそ$2 b L slash pi$で限りなく大きくなります。

  #strong[(2)]　$N$~個の平均の特性関数は、ステップ3とステップ5から
  $ [phi(k / N)]^N = (upright(e)^(-b abs(k) slash N))^N = upright(e)^(-b abs(k)) $
  で、1~個の測定値と同じです。分布がまったく同じなので、$[-b, b]$に入る確率は
  $ integral_(-b)^b frac(b,pi (x^2+b^2)) dif x = 2 / pi arctan 1 = 1 / 2 $
  で、$N$によりません。いくつ平均しても、半分は$[-b, b]$の外に出て、ばらつきは小さくなりません。

  分散が有限なら平均の標準偏差が$sigma slash sqrt(N)$に減るのとは、対照的です。
]
]
