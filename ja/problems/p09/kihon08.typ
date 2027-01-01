#import "/template/companion.typ": *
// 本編との違い：確認問題7.4(1)・到達テスト6(3) は、2つの角振動数から、止まるまでの時間を出す。ここは逆に、測った周期と時間の記録から2つの角振動数の差を読み、ばね定数まで戻る。近似を使ったときのずれの大きさも調べる。
#problem([8], level: "kihon", title: [うなりの記録から、ばねの強さを読む], fuda: "9-7", time: [15分], types: ([見積もり],))[
  同じ長さ $ell$、同じ質量 $m$ の2つの振り子のおもりを、ばね定数 $k$ の弱いばねでつなぎました。振り子1だけを小さな角 $theta_0$ だけ傾けて、2つとも静かにはなします。次のことは使ってかまいません（$g$ は重力加速度の大きさ）。
  - 2つの基準振動の角振動数は $omega_1 = sqrt(g \/ ell)$ と $omega_2 = sqrt(g \/ ell + 2 k \/ m)$ です。
  - $overline(omega) = (omega_1 + omega_2) \/ 2$、$Delta omega = omega_2 - omega_1$ とおくと、振り子1の振れの角は次のとおりです。
    $ theta_1 = theta_0 cos((Delta omega) / 2 t) cos overline(omega) t $
  記録では、速い振動（$cos overline(omega) t$ の振動）の周期が 2.0 s で、振り子1の振れ幅がはじめて0になったのは 50 s 後でした。$m = 0.50$~kg、$pi^2 = 9.87$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　はなしてから振り子1の振れ幅が0になるまでに、速い振動は何回くり返しますか。また、$overline(omega)$ と $Delta omega$ を、$pi$ を使って求めなさい。],
    [(2)　$omega_2^2 - omega_1^2$ を $overline(omega)$ と $Delta omega$ で表し、それを使って $k \/ m$ と $k$ を求めなさい。],
    [(3)　ばねが弱いときの近似の式 $Delta omega approx k \/ (m omega_1)$ から $k \/ m$ を求めると、(2) の値と何%くらいずれますか。また、ばね定数が半分のばねに取りかえると、振れ幅がはじめて0になるまでの時間は、およそ何倍になりますか。],
  )
]
