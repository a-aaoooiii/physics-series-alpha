#import "/template/physics.typ": *

#ans-chapter([第8節　ファン・デル・ワールス気体])
#let block = block.with(width: 100%)

#answer("s8.1", [8.1], aim: [臨界点の値で状態方程式を書き直し、実験の臨界点から定数を決め、モデルの限界を数で確かめられること。])[
  #strong[(1)]　$v = v_"c" tilde(v) = 3 b tilde(v)$、$R T = R T_"c" tilde(T) = (8 a slash (27 b)) tilde(T)$を入れると
  $ (R T) / (v - b) = (8 a tilde(T) slash (27 b)) / (b (3 tilde(v) - 1)) = a / (27 b^2) dot (8 tilde(T)) / (3 tilde(v) - 1), quad a / v^2 = a / (9 b^2 tilde(v)^2) = a / (27 b^2) dot 3 / tilde(v)^2 $
  です。$a slash (27 b^2) = P_"c"$なので、両辺を$P_"c"$で割ると$tilde(P) = 8 tilde(T) slash (3 tilde(v) - 1) - 3 slash tilde(v)^2$です。$a$と$b$が消えて、どの物質にも同じ式になりました。

  #strong[(2)]　$T_"c" slash P_"c" = (8 a slash (27 R b)) slash (a slash (27 b^2)) = 8 b slash R$なので
  $ b = (R T_"c") / (8 P_"c") = (8.314 times 304) / (8 times 7.38 times 10^6) space "m"^3"/mol" approx 4.28 times 10^(-5) space "m"^3"/mol" $
  です。$P_"c" = a slash (27 b^2)$から
  $ a = 27 b^2 P_"c" = 27 times (4.28 times 10^(-5))^2 times 7.38 times 10^6 space "Pa·m"^6"/mol"^2 approx 0.365 space "Pa·m"^6"/mol"^2 $
  です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　臨界点の値を入れると
  $ (P_"c" v_"c") / (R T_"c") = (a slash (27 b^2) times 3 b) / (8 a slash (27 b)) = (3 a slash (27 b)) / (8 a slash (27 b)) = 3 / 8 = 0.375 $
  で、$a$と$b$によりません。実際の値0.23〜0.31より大きく、この式が臨界点の近くの細かい数までは表せないことがわかります。
  ]
]

#pagebreak(weak:true)
#answer("s8.2", [8.2], aim: [臨界点の近くの近似式で、不安定な範囲と等面積則の解を、対称性を使って手で求められること。], back: [第5節ステップ4の等温圧縮率と安定性])[
  #strong[(1)]　$omega$で偏微分すると
  $ ((partial pi) / (partial omega))_tau = -6 tau - 9 / 2 omega^2 $
  です。$tau < 0$なので、$-6 tau = 6 abs(tau)$は正です。この偏微分が正になるのは、$omega^2 < 4 abs(tau) slash 3$、つまり$abs(omega) < 2 sqrt(abs(tau) slash 3)$のときで、この範囲が不安定です。

  #strong[(2)]　$g(omega) = pi - 4 tau = -6 tau omega - (3 slash 2) omega^3$は奇関数です。$pi^* = 4 tau$とおくと、$pi = pi^*$となるのは$g(omega) = omega (-6 tau - (3 slash 2) omega^2) = 0$のときで、$omega = 0$、$plus.minus 2 sqrt(abs(tau))$です。両端を$omega = plus.minus 2 sqrt(abs(tau))$にとると
  $ integral_(-2 sqrt(abs(tau)))^(2 sqrt(abs(tau))) (pi - pi^*) dif omega = integral_(-2 sqrt(abs(tau)))^(2 sqrt(abs(tau))) g(omega) dif omega = 0 $
  です（奇関数を、0について対称な範囲で積分すると0）。両端で$pi = pi^*$で、面積も等しいので、共存する圧力は$pi^* = 4 tau$、つまり$P^* = P_"c" (1 + 4 tau)$です。

  体積の小さいほうが液体なので、$omega_"液" = -2 sqrt(abs(tau))$、$omega_"気" = 2 sqrt(abs(tau))$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$v_"気" - v_"液" = v_"c" (omega_"気" - omega_"液") = 4 v_"c" sqrt(abs(tau))$で、$abs(tau) = (T_"c" - T) slash T_"c"$なので
  $ v_"気" - v_"液" = (4 v_"c") / sqrt(T_"c") sqrt(T_"c" - T) $
  です。$T$が$T_"c"$に近づくと、$sqrt(T_"c" - T)$に比例して0に近づきます。
  ]
]

#pagebreak(weak:true)
#answer("s8.3", [8.3], aim: [ジュール-トムソン効果の温度変化を、希薄な気体の近似で求め、冷えるか温まるかを判定できること。])[
  #strong[(1)]　ステップ5の式の分子と分母を$n$で割ると、$(partial T slash partial P)_H = (T (partial v slash partial T)_P - v) slash c_P$です。与えられた$v$から$(partial v slash partial T)_P = R slash P + a slash (R T^2)$なので
  $ T ((partial v) / (partial T))_P - v = (R T) / P + a / (R T) - ((R T) / P + b - a / (R T)) = (2 a) / (R T) - b $
  です。よって
  $ ((partial T) / (partial P))_H approx 1 / c_P ((2 a) / (R T) - b) $
  です。与えられた$v$は、状態方程式を$P (v - b) = R T - a (v - b) slash v^2$と書き、右辺の#box[第2項]で$v - b approx v approx R T slash P$とおくと得られます。

  #strong[(2)]　$2 a slash (R T) = 2 times 0.137 slash (8.314 times 300)$~m³/mol $approx 1.10 times 10^(-4)$~m³/molなので
  $ ((partial T) / (partial P))_H approx (1.10 times 10^(-4) - 3.87 times 10^(-5)) / 29.1 "K/Pa" approx 2.4 times 10^(-6) "K/Pa" $
  です。$Delta P = -1.0 times 10^6$~Paなので、$Delta T approx 2.4 times 10^(-6) times (-1.0 times 10^6)$~K $approx -2.4$~Kで、約2.4~K冷えます。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　逆転温度は
  $ T_"inv" = (2 a) / (R b) = (2 times 3.46 times 10^(-3)) / (8.314 times 2.38 times 10^(-5)) "K" approx 35 "K" $
  です。300~Kは逆転温度より高いので、$2 a slash (R T) - b < 0$で$(partial T slash partial P)_H < 0$です。圧力が下がると温度は上がり、ヘリウムは温まります。
  ]
]
