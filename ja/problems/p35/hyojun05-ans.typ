#import "/template/companion.typ": *

#solution([5], level: "hyojun", title: [エネルギーの粒と、相空間の区画], aim: [「数える、対数をとる、微分する」の3手を、エネルギーを粒で持つ振動子で通すこと。相空間の区画 $h$ が、エネルギーの粒の大きさと結びつくのを、2つの数え方をつき合わせて見つけること。], fuda: "35-2, 35-3, 35-5, 35-6", back: [第2節のエネルギーの粒の模型、第3節の相空間の区画、第5節の統計力学的温度、第6節の高次元の球の体積])[
  #plan[
    分け方の数は二項係数なので、スターリングの公式で対数にし、$q$ で微分すれば温度が出ます。エネルギーは $q$ の $epsilon$ 倍なので、$E$ での微分は $q$ での微分を $epsilon$ で割ったものです。

    (4) では、同じ「エネルギーが $E$ 以下の状態の数」を、粒の数え方と、相空間の体積の数え方で、別々に出します。2つが同じものを数えているなら、一致するように $epsilon$ が決まるはずです。
  ]
  #solve[
    #strong[(1)]　$W = (q + N - 1)! \/ (q! (N - 1)!)$ です。$N$ も $q$ も大きいので、1を引いた分は無視して、$ln m! approx m ln m - m$ を3つの階乗に使います。$-m$ の項は、$-(q + N) + q + N = 0$ と消えるので
    $ S = k_upright(B) ln W approx k_upright(B) [(N + q) ln (N + q) - N ln N - q ln q] $
    です。次に、$q$ で微分します。$q ln q$ の微分は $ln q + 1$、$(N + q) ln (N + q)$ の微分は $ln (N + q) + 1$ で、1は打ち消し合います。$E = q epsilon$ なので
    $ 1 / T = (partial S) / (partial E) = 1 / epsilon (partial S) / (partial q) = k_upright(B) / epsilon ln (N + q) / q $
    です。両辺に $epsilon \/ k_upright(B)$ をかけます。
    #kotae[$S = k_upright(B) [(N + q) ln (N + q) - N ln N - q ln q]$、$epsilon \/ (k_upright(B) T) = ln (1 + N \/ q)$。]

    #strong[(2)]　(1) の両辺を指数関数に入れると、$ee^(epsilon \/ (k_upright(B) T)) = 1 + N \/ q$ です。1を移して逆数をとると $q \/ N = 1 \/ (ee^(epsilon \/ (k_upright(B) T)) - 1)$ で、$E \/ N = epsilon q \/ N$ なので
    $ E / N = epsilon / (ee^(epsilon \/ (k_upright(B) T)) - 1) $
    です。$k_upright(B) T$ が大きいとき、$y = epsilon \/ (k_upright(B) T)$ は小さな数です。分母を $y$ の2次まで展開すると、$ee^y - 1 approx y + y^2 \/ 2 = y (1 + y \/ 2)$ です。逆数は、$1 \/ (1 + y \/ 2) approx 1 - y \/ 2$ を使って
    $ E / N approx epsilon / y (1 - y / 2) = epsilon / y - epsilon / 2 = k_upright(B) T - epsilon / 2 $
    です。$k_upright(B) T$ にくらべて $epsilon \/ 2$ は小さいので、高温では $E \/ N$ は $k_upright(B) T$ に近づきます。
    #kotae[$E \/ N = epsilon \/ (ee^(epsilon \/ (k_upright(B) T)) - 1)$。高温では $k_upright(B) T - epsilon \/ 2$ に近づく。]

    #strong[(3)]　$k_upright(B) T = epsilon$ では
    $ E / N = epsilon / (2.72 - 1) approx 0.58 epsilon $
    で、粒に分けないときの $epsilon$ の約6割です。$k_upright(B) T = 0.2 epsilon$ では、指数が $epsilon \/ (0.2 epsilon) = 5$ なので
    $ E / N = epsilon / (148 - 1) approx 0.0068 epsilon $
    で、粒に分けないときの $0.2 epsilon$ の約 $1 \/ 29$ しかありません。

    理由を考えます。エネルギーを粒に分けないなら、どの振動子も、$0.2 epsilon$ くらいの小さなエネルギーを持てます。粒に分けると、いちばん少ない持ち方が0で、その次は $epsilon$ です。$0.2 epsilon$ だけを持つことはできません。

    では、5個に1個が1粒ずつ持って、平均を $0.2 epsilon$ にすればよいのでしょうか。それでは温度が合いません。$q \/ N = 0.2$ を (1) に入れると、$epsilon \/ (k_upright(B) T) = ln 6 approx 1.8$ です。$k_upright(B) T approx 0.56 epsilon$ という、もっと高い温度になってしまいます。

    温度は、「エネルギーを加えたとき、エントロピーがどれだけ増えるか」で決まり、増え方が大きいほど低温です。$k_upright(B) T = 0.2 epsilon$ なら、1粒を加えるごとに $5 k_upright(B)$ 増えなければなりません。粒が少ないほど、1粒を加えたときの置き場所の選び方は大きく増えます。粒が147個に1個ほどに減って、やっとこの温度になります。

    だから、$k_upright(B) T$ が粒の大きさ $epsilon$ より小さい温度では、ほとんどの振動子が1粒も持てないのです。
    #kotae[$k_upright(B) T = epsilon$ で約 $0.58 epsilon$（粒に分けないなら $epsilon$）、$0.2 epsilon$ で約 $0.0068 epsilon$（同じく $0.2 epsilon$）。$epsilon$ より小さいエネルギーは持てず、低い温度では、ほとんどの振動子が1粒も持てないから。]

    #strong[(4)]　粒の合計が $q$ 以下の分け方を数えるには、「残った粒を入れる箱」を1つ加えます。$N$ 個の振動子とこの箱で、ちょうど $q$ 粒を分けると考えればよいので、問題文の式の $N$ を $N + 1$ に変えて
    $ binom(q + N, N) = ((q + N) (q + N - 1) dots.c (q + 1)) / N! $
    です。分子は $N$ 個の数の積です。$N$ を決めて $q$ を大きくすると、どの数も $q$ で割ると1に近づくので、分子は $q^N$ に近づき、全体は $q^N \/ N!$ に近づきます。

    次に、相空間で数えます。位置を $x_i$、運動量を $p_i$ とすると、エネルギーが $E$ 以下の領域は
    $ sum_(i = 1)^N (p_i^2 / (2 m) + (m omega^2 x_i^2) / 2) <= E $
    です。$a_i = p_i \/ sqrt(2 m)$、$b_i = omega sqrt(m \/ 2) thin x_i$ とおくと、条件は $sum (a_i^2 + b_i^2) <= E$ で、$2 N$ 次元の半径 $sqrt(E)$ の球です。球の体積は $pi^N E^N \/ Gamma(N + 1) = (pi E)^N \/ N!$ です。

    もとの変数では、$p_i = sqrt(2 m) thin a_i$、$x_i = sqrt(2 \/ m) thin b_i \/ omega$ なので、振動子1個につき、体積は $sqrt(2 m) times sqrt(2 \/ m) \/ omega = 2 \/ omega$ 倍です。$N$ 個分をかけ、区画の大きさ $h^N$ で割ると
    $ Omega(E) = 1 / h^N (2 / omega)^N (pi E)^N / N! = 1 / N! ((2 pi E) / (h omega))^N $
    です。この $1 \/ N!$ は $2 N$ 次元の球の体積から出たもので、振動子を区別しないという意味ではありません。

    粒の数え方では、$q = E \/ epsilon$ を入れて $(E \/ epsilon)^N \/ N!$ です。2つがどの $E$ でも一致する条件は
    $ 1 / epsilon = (2 pi) / (h omega), quad "つまり" quad epsilon = (h omega) / (2 pi) $
    です。1個の振動子で見ると、意味がはっきりします。エネルギー $E$ の軌道は、相空間で面積 $2 pi E \/ omega$ の楕円です。エネルギーが $epsilon$ だけ増えると、面積は $2 pi epsilon \/ omega = h$、つまりちょうど区画1つ分増えます。相空間を面積 $h$ の輪に切り分けて、輪1つに状態を1つずつ割り当てることが、エネルギーを大きさ $h omega \/ (2 pi)$ の粒に分けることと同じなのです。
    #kotae[粒の合計が $q$ 以下は $binom(q + N, N)$ 通り、$Omega(E) = (1 \/ N!) (2 pi E \/ (h omega))^N$。一致するのは $epsilon = h omega \/ (2 pi)$ のとき。区画1つ分の面積の輪が、エネルギーの粒1つにあたる。]
  ]
  #verify(
    unit: [$h omega \/ (2 pi)$ は J·s × 1/s で J となり、エネルギーの単位です。$epsilon \/ (k_upright(B) T)$ は J を J で割るので、単位のない数です。],
    limit: [$T -> 0$ では $E \/ N$ の分母が限りなく大きくなり、$E \/ N -> 0$ です。粒を限りなく小さくすると（$epsilon -> 0$）、どの温度でも $E \/ N -> k_upright(B) T$ で、粒に分けない結果にもどります。],
    number: [$N = 3$、$q = 2$ で数えます。合計が0粒は1通り、1粒は3通り、2粒は6通りで、合わせて10通りです。$binom(5, 3) = 10$ と一致します。$N = 2$、$q = 100$ なら、$binom(102, 2) = 5151$ に対して $q^2 \/ 2 = 5000$ で、ずれは約3%です。],
  )
  #pitfall[
    #slip([同じ振動子が $N$ 個あるので、$W$ を $N!$ で割る], [振動子は決まった場所にあり、場所で区別できます。入れかえて同じになるのは、動き回る同じ種類の原子です。], [温度の式は変わらないので、(2) と (3) では気づけません。$q = 0$ では、全部が0粒の1通りしかないのに、割ると $1 \/ N!$ 通りと1より小さくなり、おかしいとわかります。])
    #slip([高温の結果 $E \/ N approx k_upright(B) T - epsilon \/ 2$ を、低い温度でも使う], [$y = epsilon \/ (k_upright(B) T)$ が小さいとした展開なので、$y = 5$ では使えません。], [$k_upright(B) T = 0.2 epsilon$ で $-0.3 epsilon$ と、負のエネルギーになります。$k_upright(B) T = epsilon$ なら $0.5 epsilon$ で、正しい $0.58 epsilon$ に近い値です。])
  ]
  #further[
    振動数 $f = omega \/ (2 pi)$ で書くと、粒の大きさは $h f$ で、同じ振動数の光の粒1つのエネルギーと同じ式です。振動子のエネルギーが、本当に $h f$ ずつとびとびになることは、量子力学から導かれます（第39巻第5節「調和振動子」）。低温で熱が入りにくくなることは、固体の熱容量に現れます（第45巻第11節「固体の比熱」）。
  ]
]
