#import "/template/physics.typ": *

#ans-chapter([第5節　中心力と角運動量保存])

#block(breakable:false)[
#answer("s5.1", [5.1], aim: [力を受けない質点でも、面積速度が一定になることを、三角形の面積で確かめること。])[
  #strong[(1)]　2つの時刻の位置は $(v_0 t_1, d, 0)$ と $(v_0 (t_1 + Delta t), d, 0)$ です。質点はまっすぐ進むので、掃く図形はちょうど、原点とこの2点を頂点とする三角形です。底辺を直線 $y = d$ の上の長さ $v_0 Delta t$ の部分とみると、高さは原点からこの直線までの距離 $d$ なので、面積は
  $ 1 / 2 v_0 Delta t times d = 1 / 2 d v_0 Delta t $
  で、$t_1$ を含みません。同じ時間には、どこでも同じ面積を掃きます。

  #strong[(2)]　$Delta t$ で割ると $d v_0 \/ 2$ です。第4節の#study-ref("read-9")[解説例「まっすぐ進む質点の角運動量」]から $|bold(L)| = m v_0 d$ なので、$|bold(L)| \/ (2 m) = v_0 d \/ 2$ で、等しくなります。
]
]

#block(breakable:false)[
#answer("s5.2", [5.2], aim: [中心力のもとでの角運動量保存則を使うこと。運動エネルギーの増加が、中心力のした仕事に等しいことを確かめること。])[
  #strong[(1)]　小球にはたらく重力と台が押す力は鉛直でつり合い、ひもが引く力はいつも穴に向かいます。合力は穴を中心とする中心力なので、穴のまわりの角運動量が保存されます。速度は円の接線の向きで、位置ベクトルに垂直なので、角運動量の大きさは $m r v$ です。$m r v$ が変わらないので
  $ 0.20 times 0.50 times 2.0 = 0.20 times 0.25 times v, quad v = 4.0 "m/s" $
  です。

  #strong[(2)]　$(1 \/ 2) times 0.20 times 2.0^2 = 0.40$~J から $(1 \/ 2) times 0.20 times 4.0^2 = 1.6$~J に変わります（4~倍）。

  #strong[(3)]　角運動量の大きさは $L = 0.20 times 0.50 times 2.0 = 0.20$~kg·m²/s で、半径 $r$ のときの速さは $v = L \/ (m r) = 1.0 \/ r$（m/s、$r$ は m で表した数）です。等速円運動の加速度の大きさは $v^2 \/ r$ なので、張力は
  $ T = m v^2 / r = 0.20 times (1.0 \/ r)^2 / r = 0.20 / r^3 "N" $
  です。張力は穴に向かい、小球は穴に近づく向きに動くので、張力のする仕事は正です（速度の円の接線の向きの部分は、張力と垂直なので仕事をしません）。

  穴から遠ざかる向きを正とすると、張力は $-T$ で、半径は 0.50 m から 0.25 m まで減るので、仕事は
  $ W &= integral_0.50^0.25 (-0.20 / r^3) dif r = integral_0.25^0.50 0.20 / r^3 dif r \
  &= 0.20 [-1 / (2 r^2)]_0.25^0.50 = 0.20 times (-2.0 + 8.0) = 1.2 "J" $
  です（2つ目の等号で、積分の下端と上端を入れかえて、マイナスを消しました）。(2) の増加 $1.6 - 0.40 = 1.2$~J と等しくなります。
]
]

#block(breakable:false)[
#answer("s5.3", [5.3], aim: [最も近い点と最も遠い点で、速度が位置ベクトルに垂直になることを使って、角運動量保存則を当てはめること。角運動量が一定であることから、運動が1つの平面の上で起こり、面積速度がどこでも同じになることを説明すること。])[
  #strong[(1)]　最も近い点と最も遠い点では速度が位置ベクトルに垂直なので、$r_1 v_1 = r_2 v_2$ から
  $ v_2 = (8.8 times 10^10 times 5.5 times 10^4) / (5.3 times 10^12) approx 9.1 times 10^2 "m/s" $
  です。最も近い点の60分の1ほどの速さです。

  #strong[(2)]　最も近い点で $sin alpha = 1$ なので
  $ (dif A) / (dif t) = 1 / 2 r_1 v_1 = 1 / 2 times 8.8 times 10^10 times 5.5 times 10^4 approx 2.4 times 10^15 space "m"^2"/s" $
  です。

  #strong[(3)]　太陽が彗星を引く力は、いつも太陽に向かう中心力なので、太陽のまわりのトルクは $bold(0)$ で、太陽のまわりの角運動量 $bold(L) = m bold(r) times bold(v)$ は一定です。最も近い点で $|bold(L)| = m r_1 v_1$ なので、$bold(L)$ は $bold(0)$ ではありません。$bold(L)$ は外積なので位置ベクトル $bold(r)$ に垂直で、$bold(r)$ はいつも、この決まったベクトル $bold(L)$ に垂直です。したがって彗星は、太陽を通り $bold(L)$ に垂直な1つの平面の上を動きます。また、面積速度は $|bold(L)| \/ (2 m)$ に等しく、$|bold(L)|$ が変わらないので、軌道のどこでも (2) と同じ値です。
]
]

#answer("s5.4", [5.4], aim: [角運動量が保存されるかどうかは、考える点によって決まることを、具体的な計算で確かめること。])[
  #strong[(1)]　速度は $bold(v) = R omega (-sin omega t, cos omega t, 0)$ です。$bold(r)$ も $bold(v)$ も $z$ 成分が0なので、外積は $z$ 成分だけで
  $ (bold(r) times bold(v))_z = R cos omega t times R omega cos omega t - R sin omega t times (-R omega sin omega t) = R^2 omega $
  です。$bold(L)_upright(O) = (0, 0, m R^2 omega)$ で、一定です。

  #strong[(2)]　$bold(r) - bold(r)_upright(A) = R (cos omega t - 1, sin omega t, 0)$ なので
  $ ((bold(r) - bold(r)_upright(A)) times bold(v))_z &= R (cos omega t - 1) times R omega cos omega t - R sin omega t times (-R omega sin omega t) \
  &= R^2 omega (1 - cos omega t) $
  です（$cos^2 omega t + sin^2 omega t = 1$ を使いました）。$bold(L)_upright(A) = (0, 0, m R^2 omega (1 - cos omega t))$ で、質点が A にいるとき（$t = 0$）の0から、A の反対側にいるときの $2 m R^2 omega$ まで変わります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$bold(F) = -m omega^2 R (cos omega t, sin omega t, 0)$ なので
  $ ((bold(r) - bold(r)_upright(A)) times bold(F))_z &= R (cos omega t - 1) (-m omega^2 R sin omega t) - R sin omega t (-m omega^2 R cos omega t) \
  &= m R^2 omega^2 sin omega t $
  です。(2) を時刻で微分すると $m R^2 omega times omega sin omega t = m R^2 omega^2 sin omega t$ で、等しくなります。力は O に向かう中心力ですが、A に向かってはいないので、A のまわりのトルクは0ではありません。
  ]
]
