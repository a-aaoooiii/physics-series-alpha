#import "/template/companion.typ": *

#solution([1], level: "hyojun", title: [おもりの列の行列式を、となりどうしの関係で求める], aim: [くり返しの関係を行列の何乗に直し、対角化できる場合もできない場合も解くこと。行列式が0になる条件から、固有値をすべて求めること。], fuda: "9-2, 9-9, 8-5", back: [第2節の対角化・対角化できない行列・行列式と固有値の積、第9節の両端を固定した列、第8巻第5節の行列式の展開])[
  #plan[
    $K_N$ の端の1行をはがすと、中から $K_(N - 1)$ が出てきます。そこで、大きな行列式を一度に計算せず、$D_N$ をその前の2つ $D_(N - 1)$、$D_(N - 2)$ で表します。前の2つから次が決まるので、2つを組にすれば、「1つ進める」ことは2行2列の行列 $T$ をかけることと同じです。

    あとは $T$ の何乗を求めるだけです。対角化できる (3) では固有ベクトルに分け、対角化できない (2) では $T$ と単位行列の差に注目します。
  ]
  #solve[
    #strong[(1)]　$K_N - lambda I$ の1行目は $(2 cos theta, -1, 0, dots, 0)$ です。1行目で展開すると、0でない成分は最初の2つだけなので、項は2つです。

    1つ目の項は、$2 cos theta$ に、1行目と1列目を除いた行列の行列式をかけたものです。除いた残りは、おもりが1つ少ない列の $K_(N - 1) - lambda I$ なので、この項は $2 cos theta dot D_(N - 1)$ です。

    2つ目の項は、符号が $-$ で、成分 $-1$ に、1行目と2列目を除いた行列 $B$ の行列式をかけたものです。
    - $B$ の1列目は、もとの行列の1列目から1行目の成分を除いたもので、$(-1, 0, dots, 0)$ です。
    - 転置しても行列式は変わらないので、$B$ は1列目でも展開できます。残るのは $-1$ の項だけで、かかる行列式は、もとの行列から2つの行と2つの列を除いた $D_(N - 2)$ です。
    したがって $det B = -D_(N - 2)$ です（$N = 2$ なら、$B$ は $-1$ だけの1行1列の行列で、$D_0 = 1$ と決めたことと合います）。2つの項を合わせると
    $ D_N = 2 cos theta dot D_(N - 1) - (-1) (-D_(N - 2)) = 2 cos theta dot D_(N - 1) - D_(N - 2) $
    となります。$T$ を使った式の1行目がこの関係で、2行目は $D_(N - 1) = D_(N - 1)$ です。
    #kotae[1行目で展開すると、$2 cos theta$ の項が $D_(N - 1)$、$-1$ の項が $-D_(N - 2)$ を出す。]

    #strong[(2)]　$theta = 0$ では $cos theta = 1$ なので、$T$ は、1行目が $(2, -1)$、2行目が $(1, 0)$ の行列です。$T$ の固有値を $mu$ と書きます（$lambda$ は $K_N$ の固有値に使っているので、別の文字にします）。固有方程式は
    $ det(T - mu I) = (2 - mu) (-mu) + 1 = mu^2 - 2 mu + 1 = (mu - 1)^2 = 0 $
    で、固有値は1だけです。もし $T$ が $P^(-1) T P = D$ と対角化できるなら、$D$ の対角に並ぶのは固有値の1だけなので、$D = I$ です。すると $T = P I P^(-1) = I$ となりますが、$T$ は単位行列ではありません。したがって、$T$ は対角化できません。

    そこで、$T$ と単位行列の差を調べます。
    $ T - I = mat(1, -1; 1, -1), quad (T - I)^2 = mat(1 - 1, -1 + 1; 1 - 1, -1 + 1) = mat(0, 0; 0, 0) $
    2乗すると零行列です。このため、$T = I + (T - I)$ を何回かけても、$T - I$ の1次の項までしか残りません。実際、$T^n = I + n (T - I)$ だとすると、もう1回かけたときも
    $ T^(n + 1) = (I + n (T - I)) (I + (T - I)) = I + (n + 1) (T - I) + n (T - I)^2 = I + (n + 1) (T - I) $
    と、$n$ が1つ増えた同じ形です。$n = 1$ では $I + (T - I) = T$ で成り立つので、すべての正の整数 $n$ で $T^n = I + n (T - I)$ です。

    最初の組は $(D_1, D_0) = (2, 1)$ です。$(D_N, D_(N - 1))$ は、これを $N - 1$ 回進めたものです。$(T - I) (2, 1) = (2 - 1, 2 - 1) = (1, 1)$ なので
    $ mat(D_N; D_(N - 1)) = T^(N - 1) mat(2; 1) = mat(2; 1) + (N - 1) mat(1; 1) = mat(N + 1; N) $
    です。$lambda = 0$ では $D_N = det K_N$ なので、$det K_N = N + 1$ です。
    #kotae[$T$ は固有値が1だけなのに $I$ でないから、対角化できない。\ $T^n = I + n (T - I)$、$det K_N = N + 1$。]

    #strong[(3)]　$T$ の固有方程式は
    $ det(T - mu I) = (2 cos theta - mu) (-mu) + 1 = mu^2 - 2 mu cos theta + 1 = 0 $
    です。$2 cos theta = upright(e)^(ii theta) + upright(e)^(-ii theta)$、$1 = upright(e)^(ii theta) upright(e)^(-ii theta)$ なので、左辺は $(mu - upright(e)^(ii theta)) (mu - upright(e)^(-ii theta))$ と因数分解できます。固有値は $upright(e)^(ii theta)$ と $upright(e)^(-ii theta)$ で、$0 < theta < pi$ では $sin theta != 0$ なので、2つは違う数です。固有ベクトル $(v_1, v_2)$ は、$T$ の2行目 $v_1 = mu v_2$ から、$(mu, 1)$ です。

    最初の組を、固有ベクトルに分けます。
    $ mat(D_1; D_0) = mat(2 cos theta; 1) = c_+ mat(upright(e)^(ii theta); 1) + c_- mat(upright(e)^(-ii theta); 1) $
    成分ごとに書くと、次の2つです。
    $ c_+ + c_- = 1, quad c_+ upright(e)^(ii theta) + c_- upright(e)^(-ii theta) = upright(e)^(ii theta) + upright(e)^(-ii theta) $
    1つ目を $upright(e)^(-ii theta)$ 倍して、2つ目から引きます。$c_-$ の項が消えて、残るのは $c_+ (upright(e)^(ii theta) - upright(e)^(-ii theta)) = upright(e)^(ii theta)$ です。$upright(e)^(ii theta) - upright(e)^(-ii theta) = 2 ii sin theta$ なので
    $ c_+ = upright(e)^(ii theta) / (2 ii sin theta), quad c_- = 1 - c_+ = - upright(e)^(-ii theta) / (2 ii sin theta) $

    $T$ を1回かけるたびに、2つの成分はそれぞれ $upright(e)^(ii theta)$ 倍、$upright(e)^(-ii theta)$ 倍になります。$D_N$ は、$N - 1$ 回進めたあとの上の成分なので
    $ D_N = c_+ upright(e)^(ii (N - 1) theta) upright(e)^(ii theta) + c_- upright(e)^(-ii (N - 1) theta) upright(e)^(-ii theta) = (upright(e)^(ii (N + 1) theta) - upright(e)^(-ii (N + 1) theta)) / (2 ii sin theta) = (sin (N + 1) theta) / (sin theta) $
    です。途中は複素数でも、答えは実数になりました。

    $lambda$ が $K_N$ の固有値になるのは、$D_N = 0$ のときです。$0 < theta < pi$ で $sin (N + 1) theta = 0$ となるのは
    $ theta_j = (j pi) / (N + 1) quad (j = 1, 2, dots, N) $
    のときです。固有値は、半角の公式 $1 - cos theta = 2 sin^2 (theta \/ 2)$ を使って
    $ lambda_j = 2 - 2 cos theta_j = 4 sin^2 theta_j / 2 = 4 sin^2 (j pi) / (2 (N + 1)) $
    です。$cos theta$ は $0 < theta < pi$ で減り続けるので、この $N$ 個はすべて違います。$D_N$ は $lambda$ の $N$ 次式で、0になる $lambda$ は多くても $N$ 個なので、これで全部です。角振動数は $omega_j = sqrt(k lambda_j \/ m)$ です。
    #kotae[固有値は $lambda_j = 4 sin^2 (j pi \/ (2 (N + 1)))$（$j = 1, dots, N$）。\ 角振動数は $omega_j = 2 sqrt(k \/ m) sin (j pi \/ (2 (N + 1)))$。]

    #strong[(4)]　行列式は、固有値をすべてかけたものに等しくなります。$K_N$ の固有値は (3) の $lambda_1$、…、$lambda_N$ で、行列式は (2) の $det K_N = N + 1$ です。したがって、次の式が成り立ちます。
    $ 4 sin^2 pi / (2 (N + 1)) times 4 sin^2 (2 pi) / (2 (N + 1)) times dots.c times 4 sin^2 (N pi) / (2 (N + 1)) = N + 1 $

    $N = 2$ では、角は $30 degree$ と $60 degree$ で、$4 sin^2 30 degree times 4 sin^2 60 degree = 1 times 3 = 3$ です。$N = 5$ では、角は $15 degree$、$30 degree$、$45 degree$、$60 degree$、$75 degree$ です。$4 sin^2 (theta \/ 2) = 2 - 2 cos theta$ で計算すると、5つの数は $2 - sqrt(3)$、$1$、$2$、$3$、$2 + sqrt(3)$ なので
    $ (2 - sqrt(3)) times 1 times 2 times 3 times (2 + sqrt(3)) = 6 times (4 - 3) = 6 $
    です。どちらも $N + 1$ になりました。
    #kotae[固有値の積が $det K_N$ に等しいから。$N = 2$ は $1 times 3 = 3$、$N = 5$ は 6。]
  ]
  #verify(
    unit: [$K_N$ と $lambda$ には単位がありません。$k \/ m$ の単位は（N/m）÷ kg $=$ 1/s² なので、$omega_j$ は 1/s（rad/s）です。],
    limit: [$theta -> 0$ では、$sin (N + 1) theta \/ sin theta$ は $(N + 1) theta \/ theta = N + 1$ に近づき、(2) の $det K_N$ につながります。$T$ が対角化できないのは $theta = 0$ ちょうどのときだけですが、答えはそこでもとびません。],
    number: [$N = 1$ では $D_1 = sin 2 theta \/ sin theta = 2 cos theta$ で、決めたとおりです。角振動数は $2 sqrt(k \/ m) sin 45 degree = sqrt(2 k \/ m)$ で、2本のばねにはさまれた1つのおもりの値と一致します。],
  )
  #pitfall[
    #slip([(1) の2つ目の項の符号を落とし、$D_N = 2 cos theta dot D_(N - 1) + D_(N - 2)$ とする], [成分の $-1$、展開の符号の $-$、$det B$ の中の $-1$ と、マイナスが3つあります。3つかけると、$D_(N - 2)$ の前はマイナスです。], [$N = 2$、$theta = 0$ で確かめます。直接計算すると $2 times 2 - (-1) times (-1) = 3$ ですが、誤った式では $4 + 1 = 5$ になります。])
    #slip([$(D_1, D_0)$ を $N$ 回進めた上の成分を、$D_N$ とする], [$(D_1, D_0)$ の上の成分は、はじめから $D_1$ です。$N$ 回進めると、上の成分は $D_(N + 1)$ になります。], [$theta = 0$ で $det K_N = N + 2$ となり、$N = 1$ で3です。1行1列の $K_1$ の行列式は2なので、数え方が1つずれているとわかります。])
  ]
  #further[
    「となりとの関係」を小さな行列の何乗に直す方法は、物理のほかの場面でも活躍します。たとえば、1列に並んだ小さな磁石の集まりの性質は、2行2列の行列の何乗から求まり、長い列では、いちばん大きい固有値だけで決まります（第37巻第4節「1次元イジング模型」）。
  ]
]
