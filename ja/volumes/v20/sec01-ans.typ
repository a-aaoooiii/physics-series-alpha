#import "/template/physics.typ": *

#ans-chapter([第1節　運動起電力])

#block(breakable:false)[
#answer("s1.1", [1.1], aim: [運動起電力 $v B ell$ と電流を求め、力に逆らう仕事率が、熱に変わる仕事率に等しいことを数値で確かめること。静電場だけでは電流が流れ続けない理由を、起電力の定義から説明すること。])[
  #strong[(1)]　右向きの速度と紙面の奥向きの磁場の外積は、紙面の上向きです。棒の中で電流は下から上へ流れます。起電力は $cal(E) = v B ell = 2.0 times 0.50 times 0.20 = 0.20$~V、電流は $I = cal(E) \/ R = 0.20 \/ 0.10 = 2.0$~A です。

  #strong[(2)]　導線が磁場から受ける力の大きさは $I ell B = 2.0 times 0.20 times 0.50 = 0.20$~N で、運動と逆の向きです。速さを一定に保つには、運動の向きに 0.20 N の力で押し続けます。その仕事率は $0.20 times 2.0 = 0.40$~W です。抵抗で熱に変わる仕事率は $I^2 R = 2.0^2 times 0.10 = 0.40$~W で、等しくなります。

  #strong[(3)]　止めると $bold(v) times bold(B)$ の力がなくなり、電荷を押すのは静電場だけになります。静電場は1周の線積分が0なので、起電力は0です。$bold(J) = sigma bold(E)$ の電流が1つの向きに流れ続けるには、1周の線積分が正でなければならない（本文ステップ1）ので、電流は止まります。
]
]

#pagebreak(weak:true)
#answer("s1.2", [1.2], aim: [場所によって速さの違う導線の運動起電力を、線積分で求めること。開いた導線では電荷がたまり、静電場が $bold(v) times bold(B)$ とつり合うことから、ポテンシャルの高い側を決めること。掃く面積から磁束の変わり方を求め、同じ大きさになることを確かめること。])[
  #strong[(1)]　O から距離 $r$ の点は、半径 $r$ の円の上を速さ $omega r$ で反時計回りに動きます。その点の円の向きの単位ベクトルを $bold(e)_phi$（添字の $phi$ は向きの印で、(2) のポテンシャル $phi$ とは別のものです）、O から遠ざかる向きの単位ベクトルを $bold(e)_r$ とすると、$bold(v) = omega r bold(e)_phi$ です。$bold(e)_phi times bold(e)_z = bold(e)_r$（$bold(e)_r = bold(e)_x$、$bold(e)_phi = bold(e)_y$ の点で $bold(e)_y times bold(e)_z = bold(e)_x$）なので、$bold(v) times bold(B) = omega r B bold(e)_r$ です。棒にそって O から P へ積分すると
  $ integral_0^ell omega r B dif r = (B omega ell^2) / 2 $
  です。

  #strong[(2)]　$bold(v) times bold(B)$ は O から P へ向かう向きなので、棒の中の正の電荷は P の側へ押され、P に正の電荷、O に負の電荷がたまります。たまった電荷の静電場 $bold(E)$ が、棒の中で $bold(v) times bold(B)$ とつり合う（$bold(E) = -bold(v) times bold(B)$）と、電荷はそれ以上動きません。このとき
  $ phi(upright(O)) - phi(upright(P)) = integral_upright(O)^upright(P) bold(E) dot dif bold(r) = -(B omega ell^2) / 2 $
  なので、P のほうが $B omega ell^2 \/ 2$ だけ高くなります。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　レールと O をつなぐ導線を、O から点 $(ell, 0, 0)$ まで $x$ 軸にそって張り、棒が $x$ 軸となす角を $omega t$ とします。回路を、O から棒にそって P へ、レールにそって $(ell, 0, 0)$ へ、導線にそって O へもどる向きにたどると、上から見て時計回りなので、右ねじの向きは $hat(bold(n)) = -bold(e)_z$ です。回路が囲む扇形の面積は $ell^2 omega t \/ 2$ なので
  $ Phi = -B (ell^2 omega t) / 2, quad -(dif Phi) / (dif t) = (B omega ell^2) / 2 $
  です。(1) と同じ大きさで、正なので、起電力は O から P へ棒をたどる向きに生まれます。これも (1) と合います。
  ]
]

#block(breakable:false)[
#answer("s1.3", [1.3], aim: [磁場の領域に入っていく導線の起電力を、$bold(v) times bold(B)$ と磁束の変わり方の両方で求めること。一様な磁場の中で平行に動く回路では、起電力が打ち消し合うことを説明すること。])[
  #strong[(1)]　$y$ 軸に平行な辺のうち、前の辺だけが磁場の中にあり、単位電荷あたり $v B$ の力 $bold(v) times bold(B)$ を、辺にそって受けます。起電力の大きさは $cal(E) = v B a$、電流は $I = v B a \/ R$ です。磁束から見ると、磁場の中に入った部分の面積は $a x$（$x$ は前の辺の位置）で、$abs(upright(d) Phi \/ upright(d) t) = B a v$ となり、同じです。$x$ 軸に平行な2辺では、$bold(v) times bold(B)$ が辺に垂直なので、この2辺にそった線積分は0です。

  #strong[(2)]　前の辺は、大きさ $I a B = B^2 a^2 v \/ R$ の力を、運動と逆の向きに受けます。$x$ 軸に平行な2辺のうち磁場の中の部分は、電流が逆向きなので、力が打ち消し合います。速さを一定に保つのに要る力は、運動の向きに $B^2 a^2 v \/ R$ です。入りきるまでの時間は $a \/ v$ なので、出る熱は
  $ I^2 R times a / v = ((v B a) / R)^2 R times a / v = (B^2 a^3 v) / R $
  です。押す力の仕事 $(B^2 a^2 v \/ R) times a$ と等しくなっています。

  #strong[(3)]　すべて入ったあとは、$y$ 軸に平行な2辺のどちらにも、同じ大きさ・同じ向きの $bold(v) times bold(B)$ がはたらきます。正方形を1周すると、一方の辺は $bold(v) times bold(B)$ の向きに、もう一方は逆向きにたどるので、2辺の線積分は打ち消し合い、起電力は0です。磁束から見ると、正方形を通る磁束は $B a^2$ のまま変わらないので、$upright(d) Phi \/ upright(d) t = 0$ です。
]
]
