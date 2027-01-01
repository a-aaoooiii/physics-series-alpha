#import "/template/physics.typ": *

#ans-chapter([第11節　断熱近似])

#answer("s11.1", [11.1], aim: [断熱定理を導く途中の式を確かめ、「ゆっくり」の目安を見積もれること。])[
  #strong[(1)]　$hat(H) |n chevron.r = E_n |n chevron.r$を微分すると
  $ dot(hat(H)) |n chevron.r + hat(H) |dot(n) chevron.r = dot(E)_n |n chevron.r + E_n |dot(n) chevron.r $
  です。左から$chevron.l m|$をかけ、$chevron.l m|hat(H) = E_m chevron.l m|$（$hat(H)$はエルミート）と$chevron.l m|n chevron.r = 0$を使うと
  $ chevron.l m|dot(hat(H))|n chevron.r + E_m chevron.l m|dot(n) chevron.r = E_n chevron.l m|dot(n) chevron.r $
  なので、$chevron.l m|dot(n) chevron.r = chevron.l m|dot(hat(H))|n chevron.r slash (E_n - E_m)$です。

  #strong[(2)]　$chevron.l n|n chevron.r = 1$を微分すると
  $ chevron.l dot(n)|n chevron.r + chevron.l n|dot(n) chevron.r = chevron.l n|dot(n) chevron.r^* + chevron.l n|dot(n) chevron.r = 2 op("Re") chevron.l n|dot(n) chevron.r = 0 $
  なので、$chevron.l n|dot(n) chevron.r$は純虚数です。$ii$をかけて積分した$gamma_n$は実数で、$ee^(ii gamma_n)$は大きさ1の位相です。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　1~eVでは$ℏ slash Delta E = 6.58 times 10^(-16) "s" approx 0.66$~fsです。スピンでは
  $ ℏ / (Delta E) = (6.58 times 10^(-16) "eV" dot "s") / (1.16 times 10^(-4) "eV") approx 5.7 times 10^(-12) "s" $
  で、約6~psです。磁場の向きを1~nsほどかけて変えれば、十分ゆっくりです。
  ]
]

#block(breakable:false)[
#answer("s11.2", [11.2], aim: [井戸を広げる例で、ゆっくりした変化と急な変化の違いを、確率とエネルギーで比べられること。], back: [#box[第38巻]#box[第7節]の無限井戸])[
  #strong[(1)]　$2 L sqrt(2 m E)$が一定なので、$sqrt(E)$は$1 slash L$に比例し、$E$は$1 slash L^2$に比例します。幅を2~倍にすると$E = E_1 slash 4$です。断熱定理では$n = 1$のままなので、$pi^2 ℏ^2 slash (2 m (2 L)^2) = E_1 slash 4$で、一致します。

  #strong[(2)]　重なりは
  $ integral_0^L sqrt(2 / L) sin (pi x) / L dot sqrt(1 / L) sin (pi x) / L dif x = sqrt(2) / L dot L / 2 = 1 / sqrt(2) $
  なので、確率は$1 slash 2$です。$n = 1$の0.36と合わせて0.86で、残りの0.14は、もっと高い状態に分かれます。

  #strong[(3)]　急に広げた直後の波動関数は元のままで、それがある$0 < x < L$では、ハミルトニアン（運動エネルギーだけ）も同じです。だから、エネルギーの平均は$E_1$のままです。壁が一瞬で動くので、粒子は壁を押す時間がなく、仕事をしません。ゆっくり広げると、粒子は動いていく壁を押しつづけ、その仕事の分$3 E_1 slash 4$だけ、エネルギーが減ります。
]
]

#answer("s11.3", [11.3], aim: [スピンのベリー位相を、逆向きの状態と位相の選び方について確かめ、時間で決まる位相と大きさを比べられること。], back: [#box[第42巻]#box[第2節]のスピンの固有状態])[
  #strong[(1)]　この状態は、#box[第42巻]#box[第2節]と同じ計算で、$bold(n) dot hat(bold(S))$の固有値$-ℏ slash 2$の状態です。$phi$で微分すると$-ii ee^(ii phi) cos(theta slash 2) lr(|arrow.b chevron.r)$なので
  $ chevron.l chi|partial_phi chi chevron.r = (-ee^(-ii phi) cos theta / 2) (-ii ee^(ii phi) cos theta / 2) = ii cos^2 theta / 2 $
  です。ベリー位相は
  $ gamma = ii integral_0^(2 pi) ii cos^2 theta / 2 dif phi = -2 pi cos^2 theta / 2 = -pi (1 + cos theta) = -2 pi + Omega / 2 $
  で、$2 pi$をのぞいて$+Omega slash 2$です。

  #strong[(2)]　$chi' = ee^(-ii phi) chi_(bold(n))$では$partial_phi chi' = -ii chi' + ee^(-ii phi) partial_phi chi_(bold(n))$なので、$chevron.l chi'|partial_phi chi' chevron.r = -ii + chevron.l chi_(bold(n))|partial_phi chi_(bold(n)) chevron.r$です。ベリー位相は$ii integral_0^(2 pi) (-ii) dif phi = 2 pi$だけ増え、$ee^(ii gamma)$は変わりません。

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　エネルギーは間隔の半分の$5.8 times 10^(-5)$~eVなので、時間で決まる位相の大きさは
  $ abs(alpha) = (E t) / ℏ = (5.8 times 10^(-5) "eV" times 10^(-9) "s") / (6.58 times 10^(-16) "eV" dot "s") approx 88 $
  です。ベリー位相は$abs(gamma) = pi (1 - cos 60 degree) = pi slash 2 approx 1.57$です。時間で決まる位相のほうがずっと大きく、時間をかけるほど増えますが、ベリー位相は、どれだけゆっくり回しても$pi slash 2$のままです。
  ]
]
