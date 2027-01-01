#import "/template/physics.typ": *

#ans-chapter([第3節　電流にはたらく力])

#block(breakable:false)[
#answer("s3.1", [3.1], aim: [曲がった導線にはたらく力を、円弧に沿って角を変えながら足すこと。一様な磁場では、力が導線の両端だけで決まることを確かめること。])[
  #strong[(1)]　半円を、角 $phi$（$0 <= phi <= pi$）で $bold(r) = (R cos phi, R sin phi, 0)$ と表します。$phi$ が増える向きが、$(R, 0)$ から $(-R, 0)$ へ進む向きです。小さな変位は
  $ dif bold(l) = (-R sin phi, R cos phi, 0) dif phi $
  で、
  $ dif bold(l) times bold(B) = R B (cos phi, sin phi, 0) dif phi $
  です（$(-sin phi, cos phi, 0) times (0, 0, 1) = (cos phi, sin phi, 0)$）。$integral_0^pi cos phi dif phi = 0$、$integral_0^pi sin phi dif phi = 2$ なので
  $ bold(F) = I R B (0, 2, 0) = 2 I R B bold(e)_y $
  です。

  #strong[(2)]　磁場が一様なので、$bold(F) = I (integral dif bold(l)) times bold(B)$ と積分の外に出せます。$integral dif bold(l)$ は、出発点から終点までの変位 $(-2 R, 0, 0)$ で、道の形によりません。まっすぐな導線でも同じ変位なので、力も同じ $I (-2 R bold(e)_x) times B bold(e)_z = 2 I R B bold(e)_y$ です。
]
]

#block(breakable:false)[
#answer("s3.2", [3.2], aim: [長方形のコイルのトルクの式に数値を入れること。巻き数の分だけトルクが足し合わされることを使うこと。])[
  #strong[(1)]　1回巻きのトルクの大きさは $I S B sin theta$ で、50回巻いた導線は同じ向きのトルクを受けるので、合計は $50 I S B sin theta$ です。最大は $theta = 90 degree$ のときで
  $ 50 times 0.10 times (6.0 times 10^(-4)) times 0.50 = 1.5 times 10^(-3) "N" dot "m" $
  です（面積は $0.020 times 0.030 = 6.0 times 10^(-4)$~m²）。

  #strong[(2)]　$sin theta = 1 \/ 2$ なので、$theta = 30 degree$ か $150 degree$ です。
]
]

#block(breakable:false)[
#answer("s3.3", [3.3], aim: [電荷の符号によらず、粒子が同じ側に押されることから、ホール電圧の符号で電荷の符号を判定すること。ホール電圧の式から粒子の数を求めること。])[
  #strong[(1)]　電流は $x$ の向きなので、正の粒子なら $x$ の向きに、負の粒子なら $-x$ の向きに動きます。どちらの場合も $q bold(v)$ は $x$ の向きを向くので、力 $q bold(v) times bold(B)$ は $bold(e)_x times bold(e)_z = -bold(e)_y$ の向きで、粒子は $-y$ の側に押されます。$-y$ の側のポテンシャルが高いので、そこにたまっているのは正の電荷です。したがって、電流を運ぶ粒子の電荷は正です。半導体には、このように正の電荷が電流を運ぶものがあります。

  #strong[(2)]　$V_upright(H) = I B \/ (n q t)$ を $n$ について解いて
  $ n = (I B) / (q t V_upright(H)) = (1.0 times 10^(-2) times 0.20) / (1.6 times 10^(-19) times 5.0 times 10^(-4) times 4.0 times 10^(-3)) approx 6.3 times 10^21 \/"m"^3 $
  です。銅の $10^7$ 分の1ほどです。
]
]

#block(breakable:false)[
#answer("s3.4", [3.4], aim: [電流にはたらく力が、電荷1個1個が受けるローレンツ力の和であることを、数で確かめること。1個の力はごく小さくても、数がとても多いので、目に見える力になること。])[
  #strong[(1)]　電子の速度は導線にそった向きで、磁場に垂直なので、力の大きさは $e v B$ です。
  $ e v B = 1.6 times 10^(-19) times 7.4 times 10^(-5) times 0.50 approx 5.9 times 10^(-24) "N" $
  です。

  #strong[(2)]　長さ 1.0 m の部分の体積は $1.0 times 10^(-6) times 1.0 = 1.0 times 10^(-6)$~m³ なので、電子の数は
  $ 8.5 times 10^28 times 1.0 times 10^(-6) = 8.5 times 10^22 thin "個" $
  です。電子は電流と逆向きに動きますが、電荷も負なので、どの電子も、正の電荷が電流の向きに動くときと同じ向きの力を受けます（本文の式を読む）。合計は
  $ 8.5 times 10^22 times 5.9 times 10^(-24) approx 0.50 "N" $
  で、導線にはたらく力 $I L B = 1.0 times 1.0 times 0.50 = 0.50$~N と一致します。ステップ1の $n A dif l thin q bold(v) times bold(B) = I dif bold(l) times bold(B)$ を、数で確かめたことになります。
]
]
