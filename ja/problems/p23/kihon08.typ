#import "/template/companion.typ": *
// 本編との違い：第6節 ステップ3〜6・到達テスト6(1)(2) は、複素数の虚部で吸収を示す。第3巻 第10節は、仕事率の平均の山の形と幅。ここは同じことを、電場・分極・∂P/∂t の時刻のグラフと位相の遅れ φ で読み、吸収の強さと、屈折率が1より大きいか小さいかを、1つの角で同時に説明する。
#problem([8], level: "kihon", title: [電子は、光に遅れてついていく], fuda: "23-6, 3-9", time: [20分], types: ([作図], [説明]))[
  薄い気体に、ある場所での電場が $E(t) = E_0 cos omega t$（$E_0 > 0$）の光が入り、分極が
  $ P(t) = P_0 cos(omega t - phi) quad (P_0 > 0, quad 0 <= phi <= pi) $
  と振動しています。$phi$ は、分極が電場からどれだけ遅れているかを表します。気体はローレンツ模型に従い、電気感受率は
  $ chi_upright(e) = omega_upright(p)^2 / (omega_0^2 - omega^2 - ii gamma omega) $
  です。分極の複素振幅は、電場の複素振幅の $epsilon_0 chi_upright(e)$ 倍です。$gamma$ は $omega_0$ よりずっと小さいとします。電場が電子にする仕事率は、1 m³ あたり $E thin partial P \/ partial t$ です。これらは使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$tan phi = gamma omega \/ (omega_0^2 - omega^2)$（$omega != omega_0$）を示しなさい。$phi$ は、$omega$ が $omega_0$ よりずっと小さいとき、$omega = omega_0$ のとき、$omega_0$ よりずっと大きいときに、それぞれおよそいくらですか。3つの場合の $E$、$P$、$partial P \/ partial t$ を、1周期ぶん、同じ時刻の軸に描きなさい（縦の大きさは、見やすいように決めてかまいません）。],
    [(2)　仕事率の時間平均が $(1 \/ 2) omega E_0 P_0 sin phi$ であることを示しなさい。1周期の仕事が0になる場合と、$omega$、$E_0$、$P_0$ を同じにして $phi$ を変えたときに最大になる場合を、(1) のグラフからも説明しなさい。],
    [(3)　$phi = pi \/ 4$ になる角振動数が、およそ $omega_0 - gamma \/ 2$ であることを示しなさい。],
    [(4)　薄い気体では、$n - 1 approx (1 \/ 2) op("Re") chi_upright(e)$、$kappa approx (1 \/ 2) op("Im") chi_upright(e)$ です。どちらも $abs(chi_upright(e))$ と $phi$ で表しなさい。屈折率が1より大きいか小さいかは、電子がどちらの側にずれるかで、どう決まりますか。また、$phi = pi \/ 4$ のときの $n - 1$ と $kappa$ の関係と、そのときの $kappa$ が $omega = omega_0$ での値の何倍かを答えなさい。],
  )
]
