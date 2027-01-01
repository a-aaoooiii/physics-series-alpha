#import "/template/companion.typ": *
// 本編との違い：本編 第10節 ステップ2 は信号のエネルギーを角振動数に分け、確認問題11.2 は応答関数の山の幅と速さの応答関数を求める（11.2(3) の1点 ω = ω0 の値だけ）。第3巻 第10節は、いつまでも続く力の仕事率の平均。ここは、終わりのある力がした仕事の全体を角振動数ごとに分け、山の細さの比べ方で、続く時間 T の2乗と1乗が入れかわることを導く。
#problem([5], level: "hatten", title: [力がした仕事を、角振動数ごとに分ける], fuda: "10-8, 10-10, 10-11, 3-10", secs: "10-7, 10-8, 10-10, 10-11, 3-10", time: [90分], types: ([長い計算], [見積もり]))[
  止まっていた振動子に、しばらくのあいだだけ力 $F(t)$ を加えます。つり合いの位置からのずれを $x(t)$、速度を $v = x'$ とすると（$'$ は時刻 $t$ での微分）、運動方程式は
  $ m (x'' + gamma x' + omega_0^2 x) = F(t) $
  です。$m$ は質量、$omega_0$ は抵抗がないときの角振動数で、$gamma > 0$ は抵抗の大きさを表します。$F(t)$ は実数の値で、限られた時間のほかでは0です。力がした仕事の全体を
  $ W = integral_(-infinity)^infinity F(t) v(t) dif t $
  とします。時間のフーリエ変換は $tilde(F)(omega) = integral F(t) upright(e)^(ii omega t) dif t$ の約束です。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$W$ は、力のスペクトル $abs(tilde(F)(omega))^2$ に、実数の関数 $rho(omega)$ をかけて足した形
      $ W = integral_(-infinity)^infinity abs(tilde(F)(omega))^2 rho(omega) (dif omega) / (2 pi) $
      に書けます。$rho(omega)$ を求めなさい。また、どの角振動数の成分も、$W$ を減らさないことを確かめなさい。],
    [(2)　力の向きが途中で変わらず、力の続く時間が $1 \/ omega_0$ と $1 \/ gamma$ のどちらよりもずっと短いとき、$W$ は力積 $J$ と $m$ だけで決まります。$W$ を $J$ と $m$ で表し、$gamma$ にも $omega_0$ にもよらない理由を説明しなさい。それを (1) と比べて、$integral_(-infinity)^infinity rho(omega) dif omega$ の値を求めなさい。$omega_0 = 0$ の場合は、直接の積分でも確かめなさい。],
    [(3)　$gamma$ は $omega_0$ よりずっと小さいとします。$F = F_0 cos omega_0 t$ を、時刻0から $T$ まで加えます。$T$ は1周期よりずっと長いとします。$T$ が $1 \/ gamma$ よりずっと短いときと、ずっと長いときの $W$ を、$abs(tilde(F))^2$ と $rho$ の山のどちらが細いかに注目して、それぞれ見積もりなさい。また、2つの見積もりが入れかわる $T$ の目安を求めなさい。次の積分は使ってよいとします。
      $ integral_(-infinity)^infinity (sin^2 (u T \/ 2)) / u^2 dif u = (pi T) / 2 $],
  )
]
