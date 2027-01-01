#import "/template/physics.typ": *

#ans-chapter([第1節　波形を成分に分ける])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [周期の定義 $f(x + P) = f(x)$ から周期を求めること。周期$P$の#box[整数倍]も周期になることに注意し、正の周期のうち最も短いものを選ぶこと。])[
  #strong[(1)]　$sin y$ の周期は $2 pi$ です。$y = 3 x$ とおくと、$x$ が $2 pi \/ 3$ 進むと $y$ が $2 pi$ 進むので、$sin 3 x$ の周期は $2 pi \/ 3$ です。

  #strong[(2)]　$h(x) = cos(x \/ 2) + sin x$ とします。$cos(x \/ 2)$ は、$x$ が $4 pi$ 進むと中身が $2 pi$ 進むので、周期 $4 pi$ です。$sin x$ も $4 pi$ ごとに同じ値をくり返す（$4 pi = 2 times 2 pi$）ので、$h$ は周期 $4 pi$ の関数です。

  これより短い周期がないことを確かめます。$P$ が周期なら、$h(P) = h(0)$ で、$x = -P$ とおくと $h(0) = h(-P)$ です。$h(0) = 1$ なので、2つを足すと
  $ h(P) + h(-P) = [cos(P / 2) + sin P] + [cos(P / 2) - sin P] = 2 cos(P / 2) = 2 $
  です。$cos(P \/ 2) = 1$ なので、$P \/ 2$ は $2 pi$ の整数倍、$P$ は $4 pi$ の整数倍です。したがって、いちばん短い周期は $4 pi$ です。

  #strong[(3)]　$sin(x + pi) = -sin x$ なので、$|sin(x + pi)| = |sin x|$ で、$pi$ は周期です。$|sin x|$ が0になるのは $x$ が $pi$ の整数倍のときだけで、周期 $P$ では $|sin P| = |sin 0| = 0$ が必要なので、$P$ は $pi$ の整数倍です。いちばん短い周期は $pi$ で、$sin x$ の周期 $2 pi$ の半分です。
]
]

#block(breakable:false)[
#answer("s1.2", [1.2], aim: [積を和に直して、三角関数の直交関係を自分で確かめること。$m != n$ なら0、$m = n$ なら $pi$ になる理由を、計算の中で見ること。])[
  1つ目は、$sin A sin B = (1 \/ 2)[cos(A - B) - cos(A + B)]$ で $A = 3 x$、$B = 2 x$ とおいて
  $ integral_(-pi)^pi sin 2 x sin 3 x dif x = 1 / 2 integral_(-pi)^pi (cos x - cos 5 x) dif x = 1 / 2 [sin x - (sin 5 x) / 5]_(-pi)^pi = 0 $
  です（$sin pi = sin 5 pi = 0$ です）。2つ目は、$A = B = 3 x$ とおくと $cos 0 = 1$ なので
  $ integral_(-pi)^pi sin^2 3 x dif x = 1 / 2 integral_(-pi)^pi (1 - cos 6 x) dif x = 1 / 2 times 2 pi - 1 / 2 [(sin 6 x) / 6]_(-pi)^pi = pi $
  です。どちらも、直交関係 $chevron.l sin m x, sin n x chevron.r = pi delta_(m n)$ と一致します。
]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [関数を部品の和に書き直して係数を読むことと、係数の積分の式で求めることが、同じ答えになるのを確かめること。])[
  #strong[(1)]　3倍角の公式を $sin^3 x$ について解くと、$4 sin^3 x = 3 sin x - sin 3 x$ なので
  $ sin^3 x = 3 / 4 sin x - 1 / 4 sin 3 x $
  です。したがって、$b_1 = 3 \/ 4$、$b_3 = -1 \/ 4$ で、ほかの係数はすべて0です。

  #strong[(2)]　$sin^2 x = (1 - cos 2 x) \/ 2$ を2回使います。
  $ sin^4 x = 1 / 4 (1 - cos 2 x)^2 = 1 / 4 (1 - 2 cos 2 x + cos^2 2 x) = 1 / 4 (1 - 2 cos 2 x + (1 + cos 4 x) / 2) $
  $ = 3 / 8 - 1 / 2 cos 2 x + 1 / 8 cos 4 x $
  $cos 2 x$ と $cos 4 x$ の1周期の積分は0なので
  $ b_1 = 1 / pi integral_(-pi)^pi sin^3 x sin x dif x = 1 / pi integral_(-pi)^pi sin^4 x dif x = 1 / pi times 3 / 8 times 2 pi = 3 / 4 $
  で、(1) と一致します。
]
]

#block(breakable:false)[
#answer("s1.4", [1.4], aim: [角振動数・振動数・周期の関係を使うこと。和の周期が、基本の振動数の周期で決まることを確かめること。])[
  #strong[(1)]　1つ目の成分は、角振動数が $omega$ なので、振動数は $omega \/ 2 pi = 220$~Hz で、周期は $1 \/ 220$~s、およそ $4.5 times 10^(-3)$~s です。2つ目の成分は、角振動数が $2 omega$ なので、振動数は 440~Hz で、周期は $1 \/ 440$~s、およそ $2.3 times 10^(-3)$~s です。

  #strong[(2)]　2つ目の成分は、1つ目の周期 $1 \/ 220$~s のあいだにちょうど2回振動するので、$1 \/ 220$~s は両方の成分の周期です。したがって、$p(t)$ は $1 \/ 220$~s ごとに同じ形をくり返します。これより短い周期がないことは、次のように確かめられます。$x = omega t$ とおいて $p$ を $x$ の関数と見ると、$x$ での周期 $P$ では、傾き $A cos x + 2 B cos 2 x$（$p$ を $x$ で微分したもの）も $P$ ごとにくり返すので
  $ A cos P + 2 B cos 2 P = A + 2 B $
  です。$A$、$B$ は正で、$cos$ は1以下なので、$cos P = 1$ かつ $cos 2 P = 1$ が必要で、$P$ は $2 pi$ の整数倍です。

  $x = omega t$ の $2 pi$ は、時間では $2 pi \/ omega = 1 \/ 220$~s なので、$p(t)$ の周期は $1 \/ 220$~s（およそ $4.5 times 10^(-3)$~s）で、基本の成分の周期と同じです。

  $A = 0$ にすると、$p(t) = B sin 2 omega t$ だけが残り、周期は $1 \/ 440$~s と半分になります。音の高さ（基本の振動数）が、220~Hz から 440~Hz に変わります。
]
]
