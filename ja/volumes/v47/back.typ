#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  値の計算には関数電卓を使ってかまいません。
]

#exercise("out1", [1], kind: [到達テスト])[
  平面の直交座標$(x, y)$から、斜めの座標$x' = x + y$、$y' = y$に取りかえます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$y$の向きの変位$V = (0, 1)$の新しい成分と、$f = x$の勾配$W_i = partial_i f$の新しい成分を求め、$W_i V^i$が変わらないことを確かめなさい。],
    [(2)　2~つの反変ベクトル$U^i$、$V^i$の成分の積$T^(i j) = U^i V^j$が、$(2, 0)$#sym.wj;型のテンソルとして変わることを示しなさい。],
    [(3)　共変ベクトル$W_i$、$U_i$から作った$A_(i j) = W_i U_j - W_j U_i$が$(0, 2)$#sym.wj;型のテンソルで、反対称がどの座標でも保たれることを示しなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  平面に、座標$(u, v)$を$x = u^2 - v^2$、$y = 2 u v$で入れます。原点を除き、変換が1対1になる範囲で考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　計量が$dif s^2 = 4 (u^2 + v^2)(dif u^2 + dif v^2)$になることを示しなさい。],
    [(2)　$g^(i j)$を求め、$f = x$の勾配の反変成分$g^(i j) partial_j f$を求めなさい。],
    [(3)　点$(u, v) = (1, 1)$で、$u$と$v$の座標線のなす角と、$u$だけを変えて長さ$0.01$進むときの$u$の増分を1~次の近似で求めなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  回転放物面$z = (x^2 + y^2) slash (2 a)$を、$bold(r)(rho, phi) = (rho cos phi, rho sin phi, rho^2 slash (2 a))$で表します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　第一基本形式を求めなさい。],
    [(2)　$rho <= rho_1$の部分の面積を求めなさい。],
    [(3)　頂点から面に沿った距離$s$の円（$rho$が一定）の周を$C$とします。$s$を$rho$の3~次まで展開し、$lim_(s -> 0) (3 slash pi)(2 pi s - C) slash s^3$を求めなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  $dif s^2 = A(rho) dif rho^2 + rho^2 dif phi^2$の形の面（$A > 0$）を考えます。回転放物面は$A = 1 + rho^2 slash a^2$です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　0でないクリストッフェル記号が$Gamma^rho_(rho rho) = A' slash (2 A)$、$Gamma^rho_(phi phi) = -rho slash A$、$Gamma^phi_(rho phi) = Gamma^phi_(phi rho) = 1 slash rho$になることを示しなさい（$A' = upright(d) A slash upright(d) rho$）。],
    [(2)　軸のまわりに回る流れ$V^rho = 0$、$V^phi = 1$の共変成分$V_k$と、共変微分$nabla_j V_k$をすべて求めなさい。],
    [(3)　$nabla_j V_k + nabla_k V_j = 0$を確かめなさい。また、平面の直交座標で、同じ回る流れ$V = (-y, x)$について$partial_i V_j + partial_j V_i = 0$を確かめなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  放物線座標$x=u^2-v^2,y=2u v$を使います。微分は原点を除いて考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　不変体積要素（面積要素）を求め、$0 <= u <= 1$、$0 <= v <= 1$に対応する部分の面積を求めなさい。],
    [(2)　ラプラシアン$nabla^2 f$を、$u$、$v$の微分で書きなさい。],
    [(3)　(2)の式で$nabla^2 x = 0$、#h(1.2pt)$nabla^2 (x^2 + y^2) = 4$を確かめなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  頂点の半分の角が$alpha$の円すい面$dif s^2 = upright(d) rho^2 + rho^2 sin^2 alpha dif phi^2$を考えます（$rho$は頂点から面に沿った距離、$phi$は軸のまわりの角）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　クリストッフェル記号を求めて測地線の方程式を書き、測地線の上で$rho^2 dot(phi)$が一定になることを示しなさい。],
    [(2)　$psi = phi sin alpha$とおくと、計量が平面の極座標と同じ形になることを示し、測地線が、切り開いた扇形の上の直線になることを説明しなさい。],
    [(3)　円$rho = rho_0$に沿って1~周平行移動すると、ベクトルは$(rho, phi)$の向きに対して何度回りますか（$alpha = 30 degree$）。頂点以外で$R = 0$の面なのに回る理由も説明しなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  正の関数$A$で表した面$dif s^2 = A(rho) dif rho^2 + rho^2 dif phi^2$の曲率を求めます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$R^rho""_(phi rho phi) = rho A' slash (2 A^2)$を示しなさい。],
    [(2)　ガウス曲率が$K = A' slash (2 rho A^2)$になることを示しなさい。],
    [(3)　回転放物面の$K$と頂点での値を求め、#study-ref("qout3")[到達テスト3(3)]の円周から求めた値とくらべなさい。$A = 1 slash (1 - rho^2 slash a^2)$（半径$a$の球面）では$K = 1 slash a^2$になることも確かめなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  回転放物面の計量を$dif s^2=(1+rho^2 slash a^2) dif rho^2+rho^2 dif phi^2$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　回転放物面のリッチテンソルとスカラー曲率を求めなさい。],
    [(2)　回転放物面の$rho <= rho_1$の部分で$integral K dif A$を求め、$rho_1 -> infinity$の極限を、半径$a$の半球面の$integral K dif A$とくらべなさい。],
    [(3)　3~次元の空間で、曲率テンソルが$R_(i j m l) = k (g_(i m) g_(j l) - g_(i l) g_(j m))$（$k$は場所の関数）と書けたとき、縮約したビアンキの恒等式から$k$が場所によらないことを示しなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([反変ベクトルと共変ベクトル], [座標の取りかえで、変位と同じ$V'^i = (partial x'^i slash partial x^j) V^j$と変わる量（反変、添字は上）と、勾配と同じ$W'_i = (partial x^j slash partial x'^i) W_j$と変わる量（共変、添字は下）。$W_i V^i$はどの座標でも同じ], [#box[第1節]]),
  ([一般の座標変換のテンソル], [上の添字ごとに$partial x'^i slash partial x^k$、下の添字ごとに$partial x^l slash partial x'^j$が1~つずつかかって変わる量。上に$p$~個、下に$q$~個の添字をもつものが$(p, q)$#sym.wj;型], [#box[第1節]]),
  ([計量テンソル$g_(i j)$], [線要素を$dif s^2 = g_(i j) dif x^i dif x^j$と表す、対称な$(0, 2)$#sym.wj;型のテンソル。逆行列$g^(i j)$と合わせて、添字を上げ下げする], [#box[第2節]]),
  ([第一基本形式], [曲面$bold(r)(u, v)$の上の線要素$E dif u^2 + 2 F dif u dif v + G dif v^2$（曲面の計量）。面積要素は$sqrt(E G - F^2) dif u dif v$], [#box[第3節]]),
  ([共変微分$nabla_j$], [$nabla_j V^k = partial_j V^k + Gamma^k_(j i) V^i$、#h(1.2pt)$nabla_j W_i = partial_j W_i - Gamma^k_(j i) W_k$。どの座標でもテンソルになる微分。計量の共変微分は$nabla_k g_(i j) = 0$], [#box[第4節]]),
  ([クリストッフェル記号$Gamma^l_(i j)$], [基底の変わり方$partial_j bold(e)_i = Gamma^k_(j i) bold(e)_k$の係数。$Gamma^l_(i j) = (1 slash 2) g^(l k) (partial_i g_(j k) + partial_j g_(i k) - partial_k g_(i j))$で、テンソルではない], [#box[第4節]]),
  ([不変体積要素], [$sqrt(abs(g)) dif^n x$（$g$は計量の行列式）。どの座標で計算しても、同じ領域に同じ体積を与える], [#box[第5節]]),
  ([共変発散], [$nabla_i V^i = (1 slash sqrt(abs(g))) partial_i (sqrt(abs(g)) V^i)$。座標によらないスカラーで、ガウスの定理が成り立つ], [#box[第5節]]),
  ([平行移動], [曲線に沿って$upright(d) V^k slash upright(d) s + Gamma^k_(j i) (upright(d) x^j slash upright(d) s) V^i = 0$となるようにベクトルを運ぶこと。運ぶあいだ、長さと角度は変わらない], [#box[第6節]]),
  ([測地線], [接ベクトルを平行移動しながら進む曲線。$dot.double(x)^k + Gamma^k_(i j) dot(x)^i dot(x)^j = 0$（点は$s$での微分。$s$は弧の長さに比例）を満たし、長さを停留させる。短い部分は、両端を結ぶいちばん短い線], [#box[第6節]]),
  ([リーマン曲率テンソル$R^i""_(j k l)$], [$partial_k Gamma^i_(l j) - partial_l Gamma^i_(k j) + Gamma^i_(k m) Gamma^m_(l j) - Gamma^i_(l m) Gamma^m_(k j)$。小さな四角を1~周する平行移動のずれで、#h(1.2pt)$nabla_k nabla_l V^i - nabla_l nabla_k V^i = R^i""_(j k l) V^j$], [#box[第7節]]),
  ([ガウス曲率$K$], [2~次元の面で$K = R_(1 2 1 2) slash g$。小さな閉じた曲線を1~周すると、ベクトルは$K times$面積だけ回る。半径$a$の球面では$1 slash a^2$], [#box[第7節]]),
  ([リッチテンソル、スカラー曲率], [$R_(j l) = R^i""_(j i l)$（対称）と$R = g^(j l) R_(j l)$。2~次元では$K g_(j l)$と$2 K$], [#box[第8節]]),
  ([局所的に平らな座標], [点Pで$g_(i j) = delta_(i j)$となり、計量の1~階微分とクリストッフェル記号がすべて0になる座標。どの点でも作れる], [#box[第8節]]),
  ([ビアンキの恒等式], [$nabla_m R^i""_(j k l) + nabla_k R^i""_(j l m) + nabla_l R^i""_(j m k) = 0$。縮約すると$nabla_i (R^(i j) - (1 slash 2) g^(i j) R) = 0$], [#box[第8節]]),
)
