#import "/template/companion.typ": *
// 本編との違い：本編の第12節・確認問題12.1は、瞬間の力 δ(t) への応答で、極は応答関数の側にしかない。ここはかけ続ける力なので、力の変換にも極がある。3つの極の役割を分け、一定の力での行き過ぎまで求める。

#problem([8], level: "hyojun", title: [急にかけた力：力の極と、系の極], fuda: "25-11, 25-12", time: [40分], types: ([長い計算], [作図]))[
  止まっていた減衰振動子 $dot.double(x) + gamma dot(x) + omega_0^2 x = F(t) \/ m$（$0 < gamma < 2 omega_0$）に、時刻0から角振動数 $Omega$（実数）の力をかけ続けます。力も変位も複素表示で書き、本当の値はその実部です。変換の積分が収束するように、はじめは小さな減衰 $ee^(-epsilon t)$（$epsilon > 0$）をつけておき、最後に $epsilon -> 0$ とします。
  $ F(t) = F_0 theta(t) ee^(-ii Omega t) ee^(-epsilon t) $
  $F_0 > 0$ とし、$theta(t)$ は階段関数（$t > 0$ で1、$t < 0$ で0）です。変位は、応答関数 $chi(omega)$ を使って、次の式で求まります。
  $ x(t) = integral_(-infinity)^infinity chi(omega) tilde(F)(omega) ee^(-ii omega t) (dif omega) / (2 pi) $
  $ chi(omega) = -1 / (m (omega - omega_+)(omega - omega_-)), quad omega_(plus.minus) = plus.minus omega_1 - ii gamma / 2, quad omega_1 = sqrt(omega_0^2 - gamma^2 / 4) $
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$tilde(F)(omega) = integral_(-infinity)^infinity F(t) ee^(ii omega t) dif t = ii F_0 \/ (omega - Omega + ii epsilon)$ を示しなさい。$chi tilde(F)$ の3つの極を複素 $omega$ 平面に描き、$t < 0$ で $x = 0$ となることを示しなさい。],
    [(2)　$t > 0$ での $x(t)$ を留数で求め、$epsilon -> 0$ として、次の式を示しなさい。力の極と系の極は、それぞれどんな運動を受け持っていますか。
      $ x(t) = F_0 [chi(Omega) ee^(-ii Omega t) - ee^(-ii omega_+ t) / (2 m omega_1 (omega_+ - Omega)) + ee^(-ii omega_- t) / (2 m omega_1 (omega_- - Omega))] $],
    [(3)　一定の力（$Omega = 0$）では、$t > 0$ で次のようになることを示しなさい。
      $ x(t) = F_0 / (m omega_0^2) [1 - ee^(-gamma t \/ 2) (cos omega_1 t + gamma / (2 omega_1) sin omega_1 t)] $],
    [(4)　(3) の $x(t)$ が最初に最大になる時刻と、そのとき落ち着き先 $F_0 \/ (m omega_0^2)$ の何倍まで行き過ぎるかを求めなさい。$omega_0 = 10 space "s"^(-1)$、$gamma = 12 space "s"^(-1)$ の場合に値を求め、グラフを描きなさい（$ee^(-3 pi \/ 4) approx 0.0948$）。],
  )
]
