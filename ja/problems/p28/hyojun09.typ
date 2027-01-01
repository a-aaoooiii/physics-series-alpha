#import "/template/companion.typ": *
// 本編との違い：確認問題6.3(2)(3) と到達テスト7(2) は、共鳴の山の高さだけを求める。ここは線全体の面積を求め、それが色（$omega_0$）によらないことを示す。短いパルスでたたく別の道（時間のフーリエ変換）で、同じ値を出し直す。
#problem([9], level: "hyojun", title: [1本の線が散らす光の総量：どの色でも同じ], fuda: "28-6, 28-8, 10-10", time: [40分], types: ([長い計算], [作図]))[
  固有の角振動数 $omega_0$ のばねにつながれた電子（電荷 $-e$、質量 $m$）が、放射の反作用だけで弱まるとします。減衰係数は $gamma = omega_0^2 tau$（$tau = 2 r_e \/ (3 c)$、$gamma << omega_0$）です。角振動数 $omega$ の光に対する散乱断面積は
  $ sigma(omega) = sigma_upright(T) omega^4 / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2), quad sigma_upright(T) = (8 pi) / 3 r_e^2, quad r_e = e^2 / (4 pi epsilon_0 m c^2) $
  で、$omega_0$ のところに細く高い山（線）があります。

  この電子に、いろいろな色がまざった白い光を当てます。角振動数 1 rad/s あたりの強度を $I_omega$ とし、線のまわりでは一定とします。線のところで散乱される電力は $I_omega Sigma$ で、$Sigma$ は、線のまわりで $sigma(omega)$ を積分した面積です。$omega$ が $omega_0$ よりずっと大きいところの散乱は、数えないことにします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$omega$ が $omega_0$ に近いとき、$sigma(omega) approx (sigma_upright(T) omega_0^2 \/ 4) \/ [(omega - omega_0)^2 + gamma^2 \/ 4]$ となることを示し、$Sigma$ を $r_e$ と $c$ で表しなさい。$beta > 0$ のとき $integral_(-infinity)^infinity dif u \/ (u^2 + beta^2) = pi \/ beta$ です。],
    [(2)　同じ $Sigma$ を、別の道で求めます。ばねにつながれて静止している電子を、電場 $E(t) = cal(A) delta(t)$ の短いパルスの光でたたきます。パルスの長さは $1 \/ omega_0$ よりずっと短く、$tau$ よりはずっと長いので、たたいているあいだの放射は無視できます。電子が受けとるエネルギーと、パルスが 1 m² あたり、1 rad/s あたりに運ぶエネルギーを求め、受けとったエネルギーがすべて線の光として出ていくことから、$Sigma$ を求めなさい。実数の $f(t)$ について
    $ integral_(-infinity)^infinity f(t)^2 dif t = integral_0^infinity abs(tilde(f)(omega))^2 (dif omega) / pi, quad tilde(f)(omega) = integral_(-infinity)^infinity f(t) ee^(ii omega t) dif t $
    を使ってかまいません。],
    [(3)　固有の角振動数が $omega_0$ の電子と、$2 omega_0$ の電子の線を比べます。山の高さと、高さが半分になる幅は、それぞれ何倍ですか。2つの線のおよその形を、山の位置をそろえて1つの図に描き、$Sigma$ が同じになるわけを説明しなさい。],
    [(4)　$I_omega = 3.3 times 10^(-13)$~W/m²（1 rad/s あたり）の白い光が当たるとき、電子1個が線のところで散乱する電力を求めなさい。$r_e = 2.82 times 10^(-15)$~m、$c = 3.00 times 10^8$~m/s とします。],
  )
]
