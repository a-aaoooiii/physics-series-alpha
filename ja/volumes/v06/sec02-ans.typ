#import "/template/physics.typ": *

#ans-chapter([第2節　重力ポテンシャル])

#block(breakable:false)[
#answer("s2.1", [2.1], aim: [脱出速度を、天体の質量と、出発する点の距離から求めること。円運動の速さと比べること。全エネルギーの符号で、とらわれているかどうかを判断すること。])[
  #strong[(1)]　$v_"esc" = sqrt(2 G M \/ R)$ から
  $ v_"esc" = sqrt((2 times 6.67 times 10^(-11) times 7.35 times 10^22) / (1.74 times 10^6)) approx 2.4 times 10^3 "m/s" $
  です。地球の脱出速度の約5分の1です。

  #strong[(2)]　出発する点が太陽から $r = 1.5 times 10^11$~m のところなので、$R$ を $r$ に置きかえて
  $ sqrt((2 G M) / r) = sqrt((2 times 6.67 times 10^(-11) times 2.0 times 10^30) / (1.5 times 10^11)) approx 4.2 times 10^4 "m/s" $
  です。公転の速さの約1.4倍です。円運動の速さ $sqrt(G M \/ r)$ と比べると、ちょうど $sqrt(2)$ 倍になっています。

  公転の速さ $v$ は、どこまでも遠ざかるのに必要な速さより小さいので、$(1 \/ 2) m v^2 < G M m \/ r$ で、全エネルギー $E = (1 \/ 2) m v^2 - G M m \/ r$ は負です（$m$ は地球の質量）。地球は無限遠まで行けず、太陽にとらわれています。
]
]

#block(breakable:false)[
#answer("s2.2", [2.2], aim: [重力ポテンシャルエネルギーを使ったエネルギー保存で、遠くまで上がる物体の高さを求めること。速さが小さいときは $m g h$ の式に戻ること、戻らない場合があることを知ること。])[
  #strong[(1)]　#study-ref("read-5")[解説例「真上に打ち上げた物体の高さ」]と同じ式で
  $ r_"max" = R / (1 - v_0^2 \/ (2 g R)) = (6.37 times 10^6) / (1 - (8.0 times 10^3)^2 \/ (2 times 9.8 times 6.37 times 10^6)) approx 1.31 times 10^7 "m" $
  です。地表からの高さは $1.31 times 10^7 - 6.37 times 10^6 approx 6.7 times 10^6$~m で、地球の半径ほどです。$m g h$ を使うと $h = v_0^2 \/ (2 g) approx 3.3 times 10^6$~m で、およそ半分にしかなりません。

  地表から離れるほど重力は弱くなります。重力を地表での値に固定して計算すると、到達する高さを過小評価します。

  #strong[(2)]　$x = v_0^2 \/ (2 g R)$ とおくと、#study-ref("read-5")[解説例「真上に打ち上げた物体の高さ」]の式は $r_"max" = R \/ (1 - x)$ です。$v_0$ が小さいと $x$ は1よりずっと小さいので、1次の近似 $1 \/ (1 - x) approx 1 + x$（第2巻第1節の $1 \/ (1 + x) approx 1 - x$ で、$x$ を $-x$ にしたもの）を使うと
  $ r_"max" - R approx R (1 + x) - R = R x = v_0^2 / (2 g) $
  で、$m g h$ を使って求めた高さに近づきます。(1) では $x approx 0.51$ で、1よりずっと小さいとはいえないので、この近似が使えず、2倍ほどの違いが出ました。
]
]

#block(breakable:false)[
#answer("s2.3", [2.3], aim: [ポテンシャルエネルギー（向きのない量）を足し合わせて、球殻の定理を短く導くこと。])[
  #strong[(1)]　第1節ステップ1から、輪の質量は $(M \/ 2) sin theta dif theta$ です。これに、第1節ステップ3の置きかえ $sin theta dif theta = ell dif ell \/ (a r)$ を使うと
  $ dif M = M / 2 times (ell dif ell) / (a r) = (M ell dif ell) / (2 a r) $
  なので、輪のポテンシャルエネルギーは
  $ -(G m dif M) / ell = -(G M m) / (2 a r) dif ell $
  です。$theta$ が 0 から $pi$ まで動くと $ell$ は $|r - a|$ から $r + a$ まで動くので、足し合わせると $U = -(G M m) \/ (2 a r) integral_(|r - a|)^(r + a) dif ell$ です。

  #strong[(2)]　積分の値は $(r + a) - |r - a|$ です。$r > a$ では $2 a$ なので
  $ U = -(G M m) / r, quad -(upright(d) U) / (upright(d) r) = -(G M m) / r^2 $
  です。負の符号は中心の向きを表すので、中心の向きに大きさ $G M m \/ r^2$ の力で、質点の場合と同じです。

  $r < a$ では積分は $2 r$ なので、$U = -G M m \/ a$ で $r$ によらない定数です。したがって $-upright(d) U \/ upright(d) r = 0$ で、殻の中では力がはたらきません。

  向きをもつ力を足すより、向きをもたない $U$ を足すほうが、計算がずっと短く済みます。
]
]

#block(breakable:false)[
#answer("s2.4", [2.4], aim: [円軌道の運動エネルギーとポテンシャルエネルギーの関係を求めること。全エネルギーと軌道の半径の関係を読むこと。])[
  #strong[(1)]　円運動の加速度は中心向きで大きさ $v^2 \/ r$ なので、運動方程式は $m v^2 \/ r = G M m \/ r^2$ で、$v = sqrt(G M \/ r)$ です。
  $ K = 1 / 2 m v^2 = (G M m) / (2 r), quad U = -(G M m) / r, quad E = K + U = -(G M m) / (2 r) $
  なので、$E = -K$ です。

  #strong[(2)]　$G M = g R^2 = 9.8 times (6.37 times 10^6)^2 approx 3.98 times 10^14 space "m"^3"/s"^2$ なので
  $ v = sqrt((3.98 times 10^14) / (7.0 times 10^6)) approx 7.5 times 10^3 "m/s" $
  です。

  #strong[(3)]　$E = -G M m \/ (2 r)$ は、$r$ が大きいほど大きく（0に近く）なるので、全エネルギーを増やす必要があります。いっぽう、速さ $v = sqrt(G M \/ r)$ は、$r$ が大きいほど小さくなります。エネルギーを加えて外の軌道に移ると、かえって遅くなります。
]
]
