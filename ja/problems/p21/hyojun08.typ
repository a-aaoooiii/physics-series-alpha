#import "/template/companion.typ": *
// 本編との違い：第7節の例題は一様な磁場の2つのベクトルポテンシャル、確認問題7.2 は1次元の場。ここは動く点電荷で、2つのゲージの条件をどちらも成分から確かめ、φ の変わり方を v/c の次数で比べる。

#problem([8], level: "hyojun", title: [ゆっくり動く電荷の、2つのベクトルポテンシャル], fuda: "21-6, 21-7, 16-7", time: [40分], types: ([長い計算],))[
  電荷 $q$ が、$z$ 軸の上を $z$ の向きに、一定の速度 $bold(v) = v bold(e)_z$ で動いています。時刻 $t$ の電荷の位置は $(0, 0, v t)$ です。空間の点 $(x, y, z)$ を、時刻 $t$ の電荷の位置から見た位置ベクトルを
  $ bold(r) = (x, y, z - v t), quad r = sqrt(x^2 + y^2 + (z - v t)^2), quad hat(bold(r)) = bold(r) / r $
  とし、$hat(bold(r))$ が $z$ 軸となす角を $theta$ とします。$v$ が光の速さ $c = 1 \/ sqrt(mu_0 epsilon_0)$ よりずっと小さいとき、電荷がつくる電場と磁場は、$v \/ c$ の1次まででは
  $ bold(E) = q / (4 pi epsilon_0) hat(bold(r)) / r^2, quad bold(B) = mu_0 / (4 pi) (q bold(v) times hat(bold(r))) / r^2 $
  です。この場を表すポテンシャルを考えます。電荷のある点（$r = 0$）は除きます。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　次の組が、ローレンツゲージの条件 $op("div") bold(A)_1 + mu_0 epsilon_0 partial phi \/ partial t = 0$ をちょうど満たすことと、$op("rot") bold(A)_1$ が上の $bold(B)$ になることを示しなさい。
      $ phi = q / (4 pi epsilon_0 r), quad bold(A)_1 = (mu_0 q bold(v)) / (4 pi r) $],
    [(2)　もう1つのベクトルポテンシャル
      $ bold(A)_2 = (mu_0 q) / (8 pi r) (bold(v) + (bold(v) dot hat(bold(r))) hat(bold(r))) $
      が、クーロンゲージの条件 $op("div") bold(A)_2 = 0$ を満たすことを示しなさい。また、$bold(v) dot hat(bold(r))$ の勾配を計算して、$bold(A)_2 = bold(A)_1 + nabla chi$ となる $chi$ を求めなさい。電荷の真正面（$theta = 0$）と真横（$theta = 90 degree$）では、$bold(A)_2$ は $bold(A)_1$ の何倍ですか。],
    [(3)　(2) の $chi$ によるゲージ変換で、$phi$ は $phi' = phi - partial chi \/ partial t$ に変わります。$phi'$ が $phi$ の何倍かを、$v \/ c$ と $theta$ で表しなさい。$v \/ c$ の1次までの計算では、$phi$ を変えなくてよいことを説明しなさい。$v = 3.0 times 10^6$~m/s のとき、$phi$ の変わる割合は、いちばん大きいところでいくらですか。],
  )
]
