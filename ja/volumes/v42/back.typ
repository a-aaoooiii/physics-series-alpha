#import "/template/physics.typ": *

#chapter(kind: "back", title: [到達テスト])

#test-note()[
  値の計算には関数電卓を使ってかまいません。
]

#exercise("out1", [1], kind: [到達テスト])[
  電子のスピンと磁気モーメントを調べます（$e = 1.60 times 10^(-19)$~C、$ℏ = 1.055 times 10^(-34)$~J·s、$m_e = 9.11 times 10^(-31)$~kg、$h = 6.63 times 10^(-34)$~J·s）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ボーア磁子$mu_"B" = e ℏ slash (2 m_e)$の値を、J/TとeV/Tの単位で求めなさい。],
    [(2)　電子のスピン（$g = 2.00$）を$B = 0.40$~Tの磁場に置いたときの、2~つの準位のエネルギーの差をeVで求め、その差に当たる電磁波の振動数を求めなさい。],
    [(3)　銀の原子のビームが2~本に分かれたことから、軌道角運動量とは別の角運動量があるといえる理由を、ビームの本数と量子数の関係から説明しなさい。],
  )
]

#exercise("out2", [2], kind: [到達テスト])[
  パウリ行列とスピン状態を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　行列のかけ算で$sigma_x sigma_y$と$sigma_y sigma_x$を計算し、$sigma_x sigma_y = ii sigma_z$と${sigma_x, sigma_y} = 0$を確かめなさい。],
    [(2)　長さ1のベクトル$bold(n)$について、$(bold(n) dot bold(sigma))^2 = I$を示し、$bold(n) dot bold(sigma)$の固有値が$plus.minus 1$の両方をとる理由を説明しなさい。],
    [(3)　スピン状態$(lr(|arrow.t chevron.r) + ii lr(|arrow.b chevron.r)) slash sqrt(2)$の$chevron.l bold(sigma) chevron.r$を求め、どの向きのスピンか答えなさい。],
    [(4)　$theta = 60 degree$、$phi = 0$の向き$bold(n)$のスピン状態$chi_(bold(n))$で、$x$の向きの成分を測って$+1$（$+ℏ slash 2$）が出る確率を求めなさい。],
  )
]

#exercise("out3", [3], kind: [到達テスト])[
  $z$の向きの一様な磁場の中のスピン$1 slash 2$で、$hat(H) = omega_0 hat(S)_z$（$omega_0 > 0$）とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　時刻0に$x$の向きのスピン$(lr(|arrow.t chevron.r) + lr(|arrow.b chevron.r)) slash sqrt(2)$だった状態の、時刻$t$での$chevron.l S_x chevron.r$と$chevron.l S_y chevron.r$を、ハイゼンベルク描像で求め、スピンの向きの動きを説明しなさい。],
    [(2)　7.0~Tの磁場の中の陽子（$gamma slash (2 pi) = 42.58$~MHz/T）と、0.35~Tの磁場の中の電子（$g = 2.00$）の歳差の振動数を求めなさい（定数は問題1の値を使います）。],
    [(3)　角振動数$omega$で回る磁場を加えます。追加項を$omega_1 (cos omega t thin hat(S)_x+sin omega t thin hat(S)_y)$、$Delta=omega_0-omega$とします。$omega_1 = 2 pi times 500$~rad/sとします。回る座標系のハミルトニアンを書き、共鳴のときと、ずれが$Delta = sqrt(3) omega_1$のときに、はじめ$arrow.t$のスピンが$arrow.b$に見つかる確率のいちばん大きな値と、それに初めてなる時刻を求めなさい。],
  )
]

#exercise("out4", [4], kind: [到達テスト])[
  2~つのスピンの状態$|psi chevron.r = (lr(|arrow.t arrow.t chevron.r) + lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r) - lr(|arrow.b arrow.b chevron.r)) slash 2$を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$|psi chevron.r$が規格化されていることを確かめ、積の形に書けるかどうかを判定しなさい。],
    [(2)　粒子1の$S_z$を測って$arrow.t$、$arrow.b$が出る確率と、それぞれが出たあとの粒子2の状態を求めなさい。],
    [(3)　粒子1を$z$の向き、粒子2を$x$の向きで測るとき、結果（$plus.minus 1$）の積の平均を求めなさい。],
  )
]

#exercise("out5", [5], kind: [到達テスト])[
  角運動量の合成を使います。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　2~つのスピン$1 slash 2$が$hat(H) = A hat(bold(S))_1 dot hat(bold(S))_2 + omega_0 (hat(S)_(1 z) + hat(S)_(2 z))$（$A > 0$、$omega_0 > 0$）にしたがうとき、4~つのエネルギー固有値を求めなさい。また、$|1, -1 chevron.r$の準位が1重項の準位と同じになる$omega_0$を求めなさい。],
    [(2)　和$hat(bold(J)) = hat(bold(J))_1 + hat(bold(J))_2$も角運動量の交換関係を満たすことを示し、$j_1 = 3 slash 2$と$j_2 = 1$の合成で出る$J$と、状態の数を確かめなさい。],
    [(3)　2~つのスピン1（$j_1 = j_2 = 1$）の合成で、$|2, 2 chevron.r = |1 chevron.r |1 chevron.r$と$|1, 1 chevron.r = (|1 chevron.r |0 chevron.r - |0 chevron.r |1 chevron.r) slash sqrt(2)$が、粒子の入れかえでそれぞれどうなるかを答えなさい。$hat(J)_-$が入れかえで変わらないことと、入れかえで変わらない状態の数が6、$-1$~倍になる状態の数が3になることから、$J = 2, 1, 0$の状態が入れかえでどうなるかを説明しなさい。],
  )
]

#exercise("out6", [6], kind: [到達テスト])[
  クレブシュ-ゴルダン係数を使います。(2)と(3)は軌道$l=1$とスピン$s=1 slash 2$の合成です。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$j_1 = j_2 = 1$の合成で、問題5(3)の$|1, 1 chevron.r$に$hat(J)_-$をほどこして$|1, 0 chevron.r$を求めなさい。],
    [(2)　p軌道（$l = 1$）の電子の$|3 slash 2, -1 slash 2 chevron.r$の状態で、$S_z$を測って$+ℏ slash 2$が出る確率を求めなさい。この状態に$|1 chevron.r lr(|arrow.b chevron.r)$の項がない理由も説明しなさい。],
    [(3)　電子の磁気モーメントの$z$成分は$hat(mu)_z = -mu_"B" (hat(L)_z + 2 hat(S)_z) slash ℏ$です（スピンの$g = 2$）。$|3 slash 2, 3 slash 2 chevron.r$、$|3 slash 2, 1 slash 2 chevron.r$、$|1 slash 2, 1 slash 2 chevron.r$の状態での期待値$chevron.l mu_z chevron.r$を求め、それぞれを$M$で割った値を比べなさい。],
  )
]

#exercise("out7", [7], kind: [到達テスト])[
  もつれとベルの不等式を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　状態$(lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$で、2~つの粒子を両方$z$の向きで測るときと、両方$x$の向きで測るときの相関を求めなさい。],
    [(2)　1重項で、平面の中の向き$bold(a)$、$bold(b)$、$bold(c)$を、$bold(a)$からそれぞれ$0 degree$、$30 degree$、$60 degree$~回した向きにとります。ベルの不等式の左辺と右辺を求め、不等式が破れることを示しなさい。],
    [(3)　測定方向の選択と独立に結果が前もって決まっていて、局所性が成り立ち、同じ向きではかならず逆の結果が出るとして、ベルの不等式を導きなさい。],
    [(4)　1重項の粒子1を向き$bold(a)$で測っても、粒子2を向き$bold(b)$で測って$+1$が出る確率は$1 slash 2$のまま変わらないことを示し、もつれを使って信号を送れない理由を説明しなさい。],
  )
]

#chapter(kind: "back", title: [記号と言葉])

#glossary(
  ([ボーア磁子$mu_"B"$], [$e ℏ slash (2 m_e)$。約$9.27 times 10^(-24)$~J/T（約$5.79 times 10^(-5)$~eV/T）で、電子の磁気モーメントの目盛り], [第1節]),
  ([シュテルン-ゲルラッハの実験], [場所によって強さの違う磁場に原子のビームを通し、磁気モーメントの$z$成分の値ごとに分ける実験。銀の原子では2~本], [第1節]),
  ([スピン$hat(bold(S))$], [電子などがもつ、軌道の運動によらない固有の角運動量。電子では$s = 1 slash 2$、$m_s = plus.minus 1 slash 2$], [第1節]),
  ([g因子$g$], [磁気モーメントと角運動量の比を$-e slash (2 m_e)$を単位に表した数。電子の軌道では1、スピンでは約2.002], [第1節]),
  ([パウリ行列$sigma_x$、$sigma_y$、$sigma_z$], [スピンを表す2行2列の行列。$hat(bold(S)) = (ℏ slash 2) bold(sigma)$、$sigma_i sigma_j = delta_(i j) I + ii epsilon_(i j k) sigma_k$], [第2節]),
  ([$epsilon_(i j k)$], [3~つの添字の完全反対称な記号。$i j k$が$x y z$を順にずらした並びなら$1$、2~つを入れかえた並びなら$-1$、ほかは$0$], [第2節]),
  ([反交換子${hat(A), hat(B)}$], [$hat(A) hat(B) + hat(B) hat(A)$。パウリ行列では${sigma_i, sigma_j} = 2 delta_(i j) I$], [第2節]),
  ([スピン状態$chi$], [$a lr(|arrow.t chevron.r) + b lr(|arrow.b chevron.r)$（$|a|^2 + |b|^2 = 1$）。どれも、全体の位相を除いて、ある向き$bold(n)$をそろえた$chi_(bold(n))$で、$chevron.l bold(sigma) chevron.r = bold(n)$], [第2節]),
  ([スピンの歳差], [一様な磁場の中で、スピンの期待値が磁場のまわりを角振動数$|omega_0| = |gamma| B$で回ること（$gamma$は磁気モーメントと角運動量の比）], [第3節]),
  ([磁気共鳴], [歳差に合わせて磁場を回し、スピンの向きを反転させること。共鳴時の反転確率は$sin^2 (omega_1 t slash 2)$], [第3節]),
  ([テンソル積$V times.o W$], [$V$の基底$|i chevron.r$（$m$~個）と$W$の基底$|j chevron.r$（$n$~個）の組$|i chevron.r times.o |j chevron.r$を基底とするベクトル空間。次元は$m n$、内積は粒子ごとの内積の積], [第4節]),
  ([2粒子系], [2~つの粒子からなる系。状態は2~つの空間のテンソル積のベクトル、波動関数は$psi(x_1, x_2)$], [第4節]),
  ([角運動量の合成], [2~つの角運動量の和を1~つの角運動量として扱うこと。$J = j_1 + j_2, dots, abs(j_1 - j_2)$、$M = m_1 + m_2$], [第5節]),
  ([3重項と1重項], [2~つのスピン$1 slash 2$を合成した$S = 1$の3~つの状態（入れかえで対称）と、$S = 0$の状態$(lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$（反対称）], [第5節]),
  ([クレブシュ-ゴルダン係数], [$|J, M chevron.r$を積の基底$|m_1 chevron.r |m_2 chevron.r$で展開した係数$chevron.l j_1 m_1 thin j_2 m_2|J M chevron.r$。$M = m_1 + m_2$以外は0], [第6節]),
  ([もつれ], [2粒子の状態が、1~つずつの状態の積の形に書けないこと。1重項はもつれた状態], [第7節]),
  ([ベルの不等式], [測定方向の選択と独立に値が決まり、局所性が成り立ち、同じ向きではかならず逆の結果が出るときの相関の不等式$abs(E(bold(a), bold(b)) - E(bold(a), bold(c))) <= 1 + E(bold(b), bold(c))$。1重項は破る], [第7節]),
)
