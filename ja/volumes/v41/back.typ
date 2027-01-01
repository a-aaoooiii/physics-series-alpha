#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  値の計算には関数電卓を使ってかまいません。$ℏ = 1.055 times 10^(-34)$~J·s、電気素量$e = 1.60 times 10^(-19)$~C、電子の質量$m_e = 9.11 times 10^(-31)$~kgとします。
]

#exercise("out1", [1], kind: [到達テスト])[
  辺の長さが$L$、$L$、$L slash 2$の箱（$0 < x < L$、$0 < y < L$、$0 < z < L slash 2$）に質量$m$の粒子を閉じ込めます。内部ではポテンシャルが0、外では無限大です。$E_0 = pi^2 ℏ^2 slash (2 m L^2)$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　エネルギーを$E_0$と$(n_x, n_y, n_z)$で表し、低いほうから4~つの準位のエネルギーと縮退の数を求めなさい。],
    [(2)　エネルギー$21 E_0$の状態をすべて求め、縮退のうち、$x$と$y$の入れかえで説明できるものと、できないものを区別しなさい。],
    [(3)　エネルギーが$E$以下の状態の数を、$E$が大きいときについて求め、箱の体積に比例することを確かめなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  角運動量の交換関係を満たす演算子について考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　角運動量の交換関係から$[hat(L)_z, hat(L)_plus.minus] = plus.minus ℏ hat(L)_plus.minus$を示し、はしごの両端を考えて、$hat(L)^2$と$hat(L)_z$の固有値が次のようになることを導きなさい。
      $ hat(L)^2 : ℏ^2 l (l + 1) quad (l = 0, 1 / 2, 1, dots), quad hat(L)_z : m ℏ quad (m = -l, dots, l) $],
    [(2)　$l = 1$の状態$|1, 1 chevron.r$で、$chevron.l L_x chevron.r$、$chevron.l L_x^2 chevron.r$、$sigma_(L_x)$を求めなさい。],
    [(3)　$|1, 1 chevron.r$で$L_x$を測ると、$ℏ$、$0$、$-ℏ$がそれぞれどんな確率で出ますか。(2)の結果と合うことも確かめなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  軌道角運動量の固有関数を、微分の形で調べます。$hat(L)_+ = ℏ ee^(ii phi) (partial slash partial theta + ii cot theta thin partial slash partial phi)$です。$Y_(0 0)=1 slash sqrt(4 pi)$、$Y_(2 0)=sqrt(5 slash (16 pi))(3 cos^2 theta-1)$を使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$hat(L)_+$を$Y_(1 0) prop cos theta$にほどこし、$Y_(1 1) prop sin theta thin ee^(ii phi)$に比例することを確かめなさい。],
    [(2)　$sin^2 theta thin ee^(2 ii phi)$が$hat(L)^2$の固有関数で、固有値が$6 ℏ^2$になることを、$hat(L)^2$の角度の微分の形で確かめなさい。],
    [(3)　角度の部分が$cos^2 theta$に比例する状態で$L^2$を測ると、$0$と$6 ℏ^2$がそれぞれどんな確率で出ますか。$L_z$の値も答えなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  深さ$V_0$、半径$a$の球の井戸（$r < a$で$V = -V_0$、$r > a$で$V = 0$）の中の、質量$mu$の粒子の、$l = 0$の束縛状態（$-V_0 < E < 0$）を考えます。壁の内側と外側で、波動関数を規格化できる解を選びなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$u = r R$が満たす方程式を$r < a$と$r > a$で書き、原点と遠くでの条件から、$u = A sin k r$（$r < a$）、$u = C ee^(-kappa r)$（$r > a$）となることを説明しなさい（$k$、$kappa$を$E$で表す）。],
    [(2)　$r = a$でのつながりの条件から、$k cot k a = -kappa$を導きなさい。],
    [(3)　束縛状態ができるには、$V_0 a^2 > pi^2 ℏ^2 slash (8 mu)$が必要なことを示しなさい。],
    [(4)　陽子と中性子が結びついた重陽子を、半径$a = 2.0$~fmの球の井戸で表します。$mu c^2 = 469$~MeV、$ℏ c = 197$~MeV·fmとして、束縛状態ができる$V_0$の下限を求めなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  水素原子と、それに似た原子のエネルギー準位を調べます（$h c = 1240$~eV·nm）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　水素原子の動径方程式を、$rho = r slash a_0$と$E = -kappa^2 E_"R"$（$kappa > 0$）を使って書きます。解を$u = rho^(l + 1) ee^(-kappa rho) f(rho)$、$f = sum_k c_k rho^k$の形で探すと、係数$c_k$は次の式に従います（これは使ってよい）。
      $ c_(k + 1) = (2 (kappa (k + l + 1) - 1)) / ((k + 1)(k + 2 l + 2)) c_k $
      級数が途中で終わらなければならない理由を説明し、$E_n = -E_"R" slash n^2$（$E_"R" approx 13.6$~eV）を導きなさい。],
    [(2)　水素原子のパッシェン系列（$n >= 4$から$n = 3$へ移るときの光）で、いちばん長い波長と、系列の短い側の端の波長を求めなさい。],
    [(3)　陽子と、電子の代わりに質量$207 m_e$のミュー粒子からなる原子の、いちばん低いエネルギーと、ボーア半径にあたる長さを、換算質量を使って求めなさい（陽子の質量は$1836 m_e$、$a_0 = 5.29 times 10^(-11)$~m）。],
    [(4)　水素原子の$n = 3$の準位の縮退の数を、$l$と$m$を数えて求めなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  水素原子の波動関数を調べます。$rho=r slash a_0$、$V=-2 E_"R" slash rho$、$E_n=-E_"R" slash n^2$です。$alpha>0$と非負整数$j$に対し、$integral_0^infinity x^j ee^(-alpha x) dif x=j! slash alpha^(j+1)$を使えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　3pの状態（$R_(3 1) prop r (1 - r slash (6 a_0)) ee^(-r slash (3 a_0))$）で、動径の確率密度$r^2 |R|^2$が0になる$r$（$r = 0$をのぞく）と、山になる$r$をすべて求め、どちらの山が高いかを答えなさい。],
    [(2)　3dの状態（$R_(3 2) prop r^2 ee^(-r slash (3 a_0))$）の$chevron.l r chevron.r$を求めなさい。],
    [(3)　同じ3dの状態で$chevron.l 1 slash r chevron.r = 1 slash (9 a_0)$を示し、ポテンシャルエネルギーの期待値が$2 E_3$になることを確かめなさい。],
    [(4)　1sの動径関数は$R_(1 0)=2 a_0^(-3 slash 2) ee^(-rho)$です。電子が$r > 10 a_0$に見つかる確率を求めなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  ポテンシャル$V = m omega^2 (x^2 + y^2 + 4 z^2) slash 2$（$z$の向きだけ角振動数が$2 omega$）の中の粒子を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　エネルギーを$(n_x, n_y, n_z)$で表し、低いほうから3~つの準位のエネルギーと縮退の数を求めなさい。],
    [(2)　運動エネルギーの演算子は、角運動量のどの成分とも交換します。$[V, hat(L)_z] = 0$と$[V, hat(L)_x] = 3 ii ℏ m omega^2 y z$を示し、保存される角運動量の成分を答えなさい。],
    [(3)　2~番目の準位の2~つの状態から、$L_z$の値が決まった状態を作り、その値を答えなさい。また、$z$軸のまわりに角$alpha$だけ回す回転演算子を$hat(L)_z$で書き、それをその状態にほどこすとどうなるかを答えなさい。],
    [(4)　$z$の向きの角振動数も$omega$にすると、(3)の2~つの状態が入る準位の縮退の数を求めなさい。回転対称性から理由を説明しなさい。],
  )
]

#exercise("out8", [8], kind: [到達テスト])[
  $z$の向きの一様な磁場$B$の中の、電荷$q > 0$、質量$m$の粒子の、$x y$面の中の運動を考えます。

  ベクトルポテンシャルを$bold(A) = (-B y slash 2, B x slash 2, 0)$にとり、$omega_"c" = q B slash m$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ハミルトニアン演算子が、次の形に書けることを示しなさい。
      $ hat(H) = (hat(p)_x^2 + hat(p)_y^2) / (2 m) + (m omega_"c"^2) / 8 (x^2 + y^2) - omega_"c" / 2 hat(L)_z $],
    [(2)　角振動数$omega$の2~次元の等方的な振動子のエネルギーは、$L_z = k ℏ$（$k$は整数）の状態では$(2 n_r + |k| + 1) ℏ omega$（$n_r = 0, 1, 2, dots$）です（これは使ってよい）。(1)の$hat(H)$のエネルギーを求め、ランダウ準位になることと、$n_r$を固定すると$k >= 0$の状態がすべて同じ準位に入ることを示しなさい。],
    [(3)　ゲージ$bold(A)' = (0, B x, 0)$とこの$bold(A)$を結ぶゲージ変換の$chi$を求め、固有関数の関係を答えなさい。],
    [(4)　いちばん低い準位の$k = 0$の状態は$ee^(-r^2 slash (4 ell_B^2))$に比例します（$ell_B = sqrt(ℏ slash (q B))$）。電子と同じ質量と電荷の大きさをもつ粒子が$B = 2.0$~Tにあるとき、$ℏ omega_"c"$と$sqrt(chevron.l r^2 chevron.r)$を求めなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([3~次元の箱], [辺$a$、$b$、$c$の直方体の中で$V = 0$、外で無限大のポテンシャル。$E = (pi^2 ℏ^2 slash (2 m))(n_x^2 slash a^2 + n_y^2 slash b^2 + n_z^2 slash c^2)$], [第1節]),
  ([角運動量演算子$hat(bold(L))$], [$hat(bold(r)) times hat(bold(p))$。$hat(L)_z = hat(x) hat(p)_y - hat(y) hat(p)_x$など。大きさの2~乗は$hat(L)^2 = hat(L)_x^2 + hat(L)_y^2 + hat(L)_z^2$], [第2節]),
  ([角運動量の交換関係], [$[hat(L)_x, hat(L)_y] = ii ℏ hat(L)_z$と、添字を順にずらした式。$hat(L)^2$はどの成分とも交換する], [第2節]),
  ([昇降演算子$hat(L)_plus.minus$], [$hat(L)_x plus.minus ii hat(L)_y$。$m$を1~つ上げ下げし、係数は$ℏ sqrt((l minus.plus m)(l plus.minus m + 1))$], [第3節]),
  ([角運動量の固有値], [$hat(L)^2$は$ℏ^2 l (l + 1)$（$l = 0, 1 slash 2, 1, dots$）、$hat(L)_z$は$m ℏ$（$m = -l, dots, l$）。$bold(r) times bold(p)$では$l$は整数], [第3節]),
  ([軌道角運動量], [粒子の位置と運動量から作った角運動量$bold(r) times bold(p)$。$l$は整数に限られる], [第4節]),
  ([軌道角運動量の\ 固有関数], [$hat(L)^2$と$hat(L)_z$の同時固有関数で、球面調和関数$Y_(l m) (theta, phi)$], [第4節]),
  ([s、p、d、f], [$l = 0, 1, 2, 3$の状態の名前。$p_x$、$p_y$、$p_z$は$l = 1$の実数の組み合わせで、$x slash r$、$y slash r$、$z slash r$に比例する], [第4節]),
  ([動径方程式], [中心力の波動関数$R(r) Y_(l m)$の距離の部分の方程式。$u = r R$は1~次元と同じ形], [第5節]),
  ([遠心力ポテンシャル], [$ℏ^2 l (l + 1) slash (2 m r^2)$。動径方程式で、ポテンシャルに加わる], [第5節]),
  ([ボーア半径$a_0$], [$4 pi epsilon_0 ℏ^2 slash (m_e e^2) approx 5.29 times 10^(-11)$~m。エネルギーの単位は$E_"R" approx 13.6$~eV], [第6節]),
  ([主量子数$n$], [$n = n_r + l + 1$（$n_r$は動径方向の節の数）。$n$を決めると、$l = 0, 1, dots, n - 1$], [第6節]),
  ([水素原子のエネルギー準位], [$E_n = -E_"R" slash n^2 approx -13.6 "eV" slash n^2$。縮退の数は$n^2$], [第6節]),
  ([水素原子の波動関数$psi_(n l m)$], [$R_(n l) (r) Y_(l m) (theta, phi)$。動径の確率密度は$r^2 |R_(n l)|^2$], [第7節]),
  ([3~次元調和振動子], [$V = m omega^2 r^2 slash 2$。$E = (N + 3 slash 2) ℏ omega$、$N = 2 n_r + l$（$n_r$は動径方向の節の数）、縮退の数は$(N + 1)(N + 2) slash 2$], [第8節]),
  ([最小結合], [運動量の演算子$hat(bold(p))$を$hat(bold(p)) - q bold(A)$に置きかえて、電磁場を入れること], [第9節]),
  ([磁場中のシュレディンガー方程式], [$ii ℏ partial psi slash partial t = (-ii ℏ nabla - q bold(A))^2 psi slash (2 m) + q phi psi$。ゲージ変換で$psi -> ee^(ii q chi slash ℏ) psi$], [第9節]),
  ([ランダウ準位], [一様な磁場に垂直な運動のエネルギー$(n + 1 slash 2) ℏ omega_"c"$（$omega_"c" = abs(q) B slash m$）。試料を貫く磁束を$Phi$として、1~つの準位に$Phi slash (h slash abs(q))$~個の状態], [第9節]),
  ([回転演算子$hat(R)_(bold(n)) (alpha)$], [$ee^(-ii alpha bold(n) dot hat(bold(L)) slash ℏ)$。状態を$bold(n)$の向きの軸のまわりに角$alpha$だけ回す], [第10節]),
)
