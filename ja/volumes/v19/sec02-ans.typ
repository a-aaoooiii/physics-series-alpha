#import "/template/physics.typ": *

#ans-chapter([第2節　ローレンツ力])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [運動エネルギーから速さを求め、サイクロトロン運動の半径と周期の式に数値を入れること。])[
  #strong[(1)]　運動エネルギーは $1.0 "MeV" = 1.6 times 10^(-13)$~J なので、$(1 \/ 2) m v^2 = 1.6 times 10^(-13)$~J から
  $ v = sqrt((2 times 1.6 times 10^(-13)) / (1.67 times 10^(-27))) approx 1.4 times 10^7 "m/s" $
  です（光の速さの5%ほどなので、ふつうの運動方程式で扱えます）。半径は
  $ r = (m v) / (e B) = (1.67 times 10^(-27) times 1.38 times 10^7) / (1.6 times 10^(-19) times 1.0) approx 0.14 "m" $
  です。

  #strong[(2)]　周期は $T = 2 pi \/ omega = 2 pi m \/ (e B)$ なので
  $ T = (2 pi times 1.67 times 10^(-27)) / (1.6 times 10^(-19) times 1.0) approx 6.6 times 10^(-8) "s" $
  です。速さによらない値です。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [加速で得た運動エネルギーから速さを求め、サイクロトロン運動の半径の式に入れること。質量によって半径が変わることを、数値で確かめること。])[
  #strong[(1)]　加速のあいだに電場がする仕事 $e V$ が運動エネルギーになるので、$(1 \/ 2) m v^2 = e V$ で、$v = sqrt(2 e V \/ m)$ です。半径は
  $ r = (m v) / (e B) = 1 / B sqrt((2 m V) / e) $
  です。

  #strong[(2)]　質量 $12 "u" = 1.99 times 10^(-26)$~kg では
  $ r = 1 / 0.50 sqrt((2 times 1.99 times 10^(-26) times 1.0 times 10^3) / (1.6 times 10^(-19))) approx 3.16 times 10^(-2) "m" $
  です。これは約 3.2 cm です。半径は $sqrt(m)$ に比例するので、$14 "u"$ では $3.16 times sqrt(14 \/ 12) approx 3.4$~cm です。半円を描いて戻ってくる位置は、直径の差 0.5 cm ほど離れます。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [速度を、磁場に垂直な成分と平行な成分に分けて、らせん運動の半径と、1周で進む距離を求めること。電荷の符号で回る向きが変わることを確かめること。磁場からの力が仕事をしないことを使うこと。])[
  #strong[(1)]　磁場に垂直な成分は $v sin 60 degree = (sqrt(3) \/ 2) v$、平行な成分は $v cos 60 degree = v \/ 2$ です。らせんの半径は、垂直な成分で決まり
  $ r = (m_upright(e) (sqrt(3) \/ 2) v) / (e B) = (sqrt(3) m_upright(e) v) / (2 e B) $
  です（$m_upright(e)$ は電子の質量）。1周の時間は $2 pi m_upright(e) \/ (e B)$ なので、そのあいだに $z$ の向きに進む距離は
  $ v / 2 times (2 pi m_upright(e)) / (e B) = (pi m_upright(e) v) / (e B) $
  です。

  #strong[(2)]　正の電荷は $z$ 軸の正の側から見て時計回りに回るので、負の電荷の電子は、反時計回りに回ります。

  #strong[(3)]　磁場からの力 $-e bold(v) times bold(B)$ は速度に垂直なので、仕事率 $(-e bold(v) times bold(B)) dot bold(v)$ は0です。運動エネルギーが増える速さは仕事率に等しいので、運動エネルギーは変わらず、速さは $v$ のままです。
]
]

#block(breakable:false)[
#answer("s2.4", [2.4], aim: [力の向きと大きさから、ローレンツ力の式に戻って、磁場の向きと大きさを決めること。1 T の意味を言葉で説明すること。])[
  #strong[(1)]　$z$ の向きに動かすと力が0なので、磁場は $z$ 軸にそっていて、$bold(B) = B_z bold(e)_z$ と書けます。$x$ の向きに動かしたときの力は
  $ q (v bold(e)_x) times (B_z bold(e)_z) = -q v B_z bold(e)_y $
  です。これが $-F bold(e)_y$ に等しいので $B_z = F \/ (q v)$ です。磁場は $z$ の正の向きで、大きさは $F \/ (q v)$ です。

  #strong[(2)]　$B = 1 \/ (1 times 1) = 1$~T です。1 T は、磁場に垂直に速さ 1 m/s で動く 1 C の電荷が、1 N の力を受ける磁場です。
]
]
