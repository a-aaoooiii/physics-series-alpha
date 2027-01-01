#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [複素数の絶対値と共役、オイラーの公式、部分積分を使えること。], back: [第2巻第6節（複素数と複素平面）、第2巻第7節（オイラーの公式）、第1巻第6節（部分積分）。この巻では第2・8・9節で使います。])[
  #strong[(1)]　$|z| = sqrt(3^2 + 4^2) = 5$です。$overline(z) = 3 - 4 ii$なので、$z overline(z) = 9 + 16 = 25$で、$|z|^2$に等しくなります。

  #strong[(2)]　$ee^(ii theta) = cos theta + ii sin theta$、$ee^(-ii theta) = cos theta - ii sin theta$なので、和は$2 cos theta$、差は$2 ii sin theta$です。また$|ee^(ii theta)|^2 = cos^2 theta + sin^2 theta = 1$です。

  #strong[(3)]　部分積分で
  $ integral_0^infinity x ee^(-b x) dif x = [-(x ee^(-b x)) / b]_0^infinity + 1 / b integral_0^infinity ee^(-b x) dif x = 0 + 1 / b^2 $
  です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [正弦波の波長・周期・位相速度、群速度、2~つのスリットの縞の間隔を求められること。], back: [第11巻第4節（正弦波、位相速度）、第11巻第9節（群速度）、第24巻第4節（光の干渉）。この巻では第2・#box[3節]で使います。])[
  #strong[(1)]　$k x$が$2 pi$変わるとくり返すので、波長は$2 pi slash k$です。同じように、周期は$2 pi slash omega$です。山は$k x - omega t$が一定の点なので、$x = (omega t + med "定数") slash k$で、速さは$omega slash k$です。

  #strong[(2)]　$v_"g" = (dif omega) / (dif k) = (v^2 k) / sqrt(omega_"c"^2 + v^2 k^2) = (v^2 k) / omega$です。

  #strong[(3)]　明るい縞の間隔は、スリットの間隔を$d$、スクリーンまでの距離を$L$として
  $ (lambda L) / d = (600 times 10^(-9) times 2.0) / (0.20 times 10^(-3)) "m" = 6.0 times 10^(-3) "m" $
  で、6.0~mmです。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [確率密度関数を規格化し、期待値と標準偏差、ある範囲の確率を求められること。], back: [第34巻第2節（確率密度関数）、第34巻第3節（期待値と分散）。この巻では第2・#box[9節]で使います。])[
  #strong[(1)]　$integral_0^infinity C ee^(-x slash a) dif x = C a = 1$から$C = 1 slash a$です。入口テスト1(3)で$b = 1 slash a$とすると
  $ chevron.l X chevron.r = 1 / a integral_0^infinity x ee^(-x slash a) dif x = 1 / a dot a^2 = a $
  です。部分積分をもう1~回使うと$integral_0^infinity x^2 ee^(-x slash a) dif x = 2 a^3$なので、$chevron.l X^2 chevron.r = 2 a^2$で、分散は$2 a^2 - a^2 = a^2$、標準偏差は$a$です。

  #strong[(2)]　$ P = integral_a^(2 a) 1 / a ee^(-x slash a) dif x = [-ee^(-x slash a)]_a^(2 a) = ee^(-1) - ee^(-2) approx 0.233 $
]
]

#answer("in4", [4], kind: [入口テスト], aim: [ガウス関数のフーリエ変換、微分のフーリエ変換を求め、拡散方程式を平面波で解き、関数をsinの重ね合わせに展開できること。], back: [第10巻第2節（フーリエ級数）、第10巻第5〜7節（フーリエ変換、その性質、ガウス関数と幅）、第15巻第9節（拡散方程式）、第26巻第3節（無限に長い棒の拡散）、第27巻第8節（固有関数展開）。この巻では第4・8・10節で使います。])[
  #strong[(1)]　$f' = -x f slash sigma^2$なので$x f = -sigma^2 f'$です。$tilde(f)(k)$を$k$で微分し（積分記号下の微分）、(2)の結果を使うと
  $ (dif tilde(f)) / (dif k) = integral_(-infinity)^infinity (-ii x) f ee^(-ii k x) dif x = ii sigma^2 integral_(-infinity)^infinity f' ee^(-ii k x) dif x = -sigma^2 k tilde(f) $
  です。これを解き、$tilde(f)(0)$がガウス積分$sigma sqrt(2 pi)$に等しいことを使うと
  $ tilde(f)(k) = tilde(f)(0) ee^(-sigma^2 k^2 slash 2) = sigma sqrt(2 pi) ee^(-sigma^2 k^2 slash 2) $
  です。

  #strong[(2)]　部分積分で、$f$が遠くで0になることを使うと
  $ integral_(-infinity)^infinity f'(x) ee^(-ii k x) dif x = [f ee^(-ii k x)]_(-infinity)^infinity + ii k integral_(-infinity)^infinity f ee^(-ii k x) dif x = ii k tilde(f)(k) $
  です。

  #strong[(3)]　$u = c(t) ee^(ii k x)$を入れると
  $ c'(t) ee^(ii k x) = D (ii k)^2 c(t) ee^(ii k x) = -D k^2 c(t) ee^(ii k x) $
  です。したがって$c' = -D k^2 c$で、$c(t) = c(0) ee^(-D k^2 t)$です。波数の大きい（細かい）成分ほど速く減ります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$integral_0^L sin(m pi x slash L) sin(n pi x slash L) dif x$は$m = n$で$L slash 2$、$m != n$で0です。展開の両辺に$sin(m pi x slash L)$をかけて$0$から$L$まで積分すると、右辺は$m = n$の項だけが残るので
  $ b_n = 2 / L integral_0^L f(x) sin(n pi x slash L) dif x $
  です。
  ]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [光子のエネルギー、ばねのハミルトニアン、等分配則とその破れを思い出せること。], back: [第30巻第6節（光子）、第14巻第2節（ハミルトニアンと正準方程式）、第36巻第5節（等分配則）、第36巻第6節（比熱）。この巻では第1・#box[9節]で使います。])[
  #strong[(1)]　$E = h c slash lambda = 1240 slash 500$~eV $approx 2.48$~eVです。

  #strong[(2)]　運動エネルギーとポテンシャルエネルギーの和を、座標$x$と運動量$p$で書いて
  $ H(x, p) = p^2 / (2 m) + (m omega^2 x^2) / 2 $
  です。

  #strong[(3)]　等分配則で、運動エネルギーとポテンシャルエネルギーがそれぞれ$k_"B" T slash 2$なので、平均エネルギーは$k_"B" T$です。熱容量は温度によらない一定の値（1~molの固体で約$3 R$）と予想されますが、実際の固体の熱容量は、低温でこれよりずっと小さくなり、0に近づきます。
]
]
