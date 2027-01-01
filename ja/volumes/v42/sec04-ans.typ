#import "/template/physics.typ": *

#ans-chapter([第4節　2粒子の状態])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [テンソル積の成分と内積を計算し、粒子の数とともに次元がかけ算で増えることを確かめられること。], back: [第4節ステップ1・2の基底と成分])[
  #strong[(1)]　分配法則で展開すると
  $ a c lr(|arrow.t arrow.t chevron.r) + a d lr(|arrow.t arrow.b chevron.r) + b c lr(|arrow.b arrow.t chevron.r) + b d lr(|arrow.b arrow.b chevron.r) $
  で、成分は上から$a c$、$a d$、$b c$、$b d$です。

  #strong[(2)]　内積は粒子ごとの内積の積なので
  $ chevron.l class("normal", arrow.t) lr(|+ chevron.r) chevron.l + lr(|arrow.t chevron.r) = 1 / sqrt(2) times 1 / sqrt(2) = 1 / 2 $
  です。

  #strong[(3)]　1~個あたり2~次元なので、3~個で$2^3 = 8$~次元、5~個で$2^5 = 32$~次元です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [片方の粒子にはたらく演算子を行列で書き、違う粒子の演算子が交換することと、成分ごとの値を確かめられること。], back: [第4節ステップ2・3の行列表示])[
  #strong[(1)]　左の矢印だけを変え、右の矢印はそのまま残します。$sigma_x$は$arrow.t$と$arrow.b$を入れかえるので、$sigma_x times.o hat(1)$は$lr(|arrow.t arrow.t chevron.r) <-> lr(|arrow.b arrow.t chevron.r)$、$lr(|arrow.t arrow.b chevron.r) <-> lr(|arrow.b arrow.b chevron.r)$と入れかえます。
  $ sigma_x times.o hat(1) = mat(0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0) $
  第1列は第1基底の移り先です。第3行にだけ1があるので、上、上の組が下、上に変わります。ほかの列も同じように読めます。

  #strong[(2)]　$|a chevron.r times.o |b chevron.r$にほどこすと、どちらの順でも$(hat(A) |a chevron.r) times.o (hat(B) |b chevron.r)$になります。どの状態も積の形の状態の和なので、2~つの積は同じ演算子です。
  たとえば、粒子1で上と下を入れ替え、粒子2で下の成分だけに負号をつけても、どちらを先に行うかで結果は変わりません。

  #strong[(3)]　粒子1は$ℏ slash 2$、粒子2は$-ℏ slash 2$で、全体は$0$です。2つの値が打ち消し合います。これは合計の$z$成分についての結論で、合計のスピンの大きさまでは決まりません。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [係数の行列式で積の形かどうかを見分け、片方を測ったあとの状態からもう片方の結果を求め、相関を確率で計算できること。], back: [第4節ステップ4・5、#study-ref("qin5")[入口テスト5]の無限井戸])[
  #strong[(1)]　1~つ目は、係数が上から$1 slash 2$、$1 slash 2$、$-1 slash 2$、$-1 slash 2$で、行列式は
  $ 1 / 2 times (-1 / 2) - 1 / 2 times (-1 / 2) = 0 $
  です。行は$(1, 1)$と$(-1, -1)$に比例するので
  $ 1 / sqrt(2) (lr(|arrow.t chevron.r) - lr(|arrow.b chevron.r)) times.o 1 / sqrt(2) (lr(|arrow.t chevron.r) + lr(|arrow.b chevron.r)) $
  です。2~つ目は、行列式が$1 slash 2 != 0$なので、積の形に書けません。

  #strong[(2)]　$arrow.t$と$arrow.b$が$1 slash 2$ずつ出ます。$arrow.t$が出ると状態は$lr(|arrow.t arrow.t chevron.r)$になり、粒子2はかならず$arrow.t$です。$arrow.b$が出ると$lr(|arrow.b arrow.b chevron.r)$になり、粒子2はかならず$arrow.b$です。

  #strong[(3)]　左半分では各固有関数の絶対値の2乗の積分が$1 slash 2$です。積の積分は、$u=pi x slash L$とおくと
  $ I=frac(2,pi) integral_0^(pi slash 2) sin u sin (2u) dif u=frac(4,3 pi) $
  です。波動関数を2乗して積分すると、2つの2乗項は合わせて$1 slash 4$で、交差項は$-I^2$です。したがって求める確率は$1 slash 4-16 slash (9 pi^2) approx 0.070$です。
]
]
