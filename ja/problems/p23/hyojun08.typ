#import "/template/companion.typ": *
// 本編との違い：確認問題7.1 は紫外線の共鳴だけの式 A + B/λ² を微分する。確認問題7.2 は到着のずれを数で与える。ここは赤外線の共鳴も入れた式を模型から導き、群屈折率がいちばん小さい波長を求めて、そこで広がりがほとんど消えることを示す。

#problem([8], level: "hyojun", title: [パルスが広がらない波長を探す], fuda: "23-6, 23-7", time: [40分], types: ([作図], [長い計算]))[
  あるガラスには、紫外線の波長 $lambda_upright(u)$ と赤外線の波長 $lambda_upright(i)$ に、共鳴が1つずつあります（どちらも真空の中の波長）。抵抗を無視したローレンツ模型では、共鳴の角振動数が $omega_0$ の粒子によって、比誘電率に
  $ S / (1 - (omega \/ omega_0)^2) $
  という項が加わります（$S$ は正の定数）。紫外線の共鳴の $S$ を $S_upright(u)$、赤外線の共鳴の $S$ を $S_upright(i)$ とし、比誘電率は $1$ にこの2つを足したもの、比透磁率は1とします。真空の中の波長を $lambda$、光速を $c = 3.00 times 10^8$~m/s とします。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$lambda_upright(u) << lambda << lambda_upright(i)$ のとき、屈折率が
      $ n(lambda) approx A + B / lambda^2 - C lambda^2 quad (A, B, C "は正の定数") $
      と書けることを示し、$A$、$B$、$C$ を、$S_upright(u)$、$S_upright(i)$、$lambda_upright(u)$、$lambda_upright(i)$ で表しなさい。第2項と第3項は $A$ よりずっと小さいとします。2つの項の符号が逆になる理由も答えなさい。],
    [(2)　群屈折率 $n_"g" = n - lambda thin upright(d) n \/ upright(d) lambda$ を求め、$n_"g"$ がいちばん小さくなる波長 $lambda_upright(m)$ を $B$ と $C$ で表しなさい。$A = 1.450$、$B = 2.89 times 10^(-3) space "μm"^2$、$C = 3.00 times 10^(-3) space "μm"^(-2)$ のとき、$lambda_upright(m)$ と $n_"g" (lambda_upright(m))$ を求め（$sqrt(1.7) approx 1.30$）、$n$ と $n_"g"$ を 0.9〜1.8 μm の範囲で同じ図に描きなさい。],
    [(3)　光のパルスが長さ $L$ のガラスを進む時間は $L n_"g" \/ c$ です。波長が 1 nm 違う2つの光を同時に入れたとき、1 km 先での到着時刻の差を、一方の光の波長が 1.55 μm の場合と、$lambda_upright(m)$ の場合で、それぞれ見積もりなさい（$1.55^3 approx 3.72$）。],
    [(4)　「$lambda_upright(m)$ のパルスは広がらないから、真空の中と同じ速さで進む」という説明は正しいですか。1 km を進む時間を真空の場合と比べて答えなさい。また、パルスの速さと広がりが、それぞれ $n_"g"$ のグラフの何で決まるかを説明しなさい。],
  )
]
