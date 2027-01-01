#import "/template/physics.typ": *

#ans-chapter([入口テストの解答])

#block(breakable:false)[
#answer("in1", [1], kind: [入口テスト], aim: [定常状態の時間発展、1~次と2~次の摂動、2~準位の時間発展演算子を使えること。], back: [#box[第40巻]#box[第8節]（時間発展の描像）、#box[第43巻]#box[第1・2節]（1~次の摂動、2~次の摂動）、#box[第42巻]#box[第2節]（パウリ行列）。この巻では#box[第1・2・6節]で使います。])[
  #strong[(1)]　各成分に$ee^(-ii E_n t slash ℏ)$がかかるので、$(ee^(-ii E_1 t slash ℏ) |1 chevron.r + ee^(-ii E_2 t slash ℏ) |2 chevron.r) slash sqrt(2)$です。#h(1.2pt)$|2 chevron.r$に見つかる確率は$abs(ee^(-ii E_2 t slash ℏ) slash sqrt(2))^2 = 1 slash 2$で、時間によりません。

  #strong[(2)]　1~次の補正は対角の成分$chevron.l 1|hat(V)|1 chevron.r = 0$です。2~次の補正は
  $ abs(chevron.l 2|hat(V)|1 chevron.r)^2 / (E_1 - E_2) = -v^2 / (E_2 - E_1) $
  で、下の準位はさらに下がります。

  #strong[(3)]　$sigma_x^2 = I$なので、$ee^(-ii v t sigma_x slash ℏ) = cos(v t slash ℏ) - ii sigma_x sin(v t slash ℏ)$です。$sigma_x |1 chevron.r = |2 chevron.r$なので、時刻$t$の状態は$ee^(-ii E t slash ℏ) (cos(v t slash ℏ) |1 chevron.r - ii sin(v t slash ℏ) |2 chevron.r)$で、確率は$sin^2 (v t slash ℏ)$です。
]
]

#block(breakable:false)[
#answer("in2", [2], kind: [入口テスト], aim: [デルタ関数の積分表示と変数の置きかえ、$sin^2$の形の関数の積分を使えること。], back: [#box[第10巻]#box[第5・8節]（フーリエ変換、デルタ関数）。この巻では#box[第1〜3節]で使います。])[
  #strong[(1)]　$k$を$t$、$x$を$omega - omega_0$と読みかえると、$2 pi delta(omega - omega_0)$です。

  #strong[(2)]　$x = omega T slash 2$とおくと、$dif omega = (2 slash T) dif x$、$sin(omega T slash 2) slash (omega slash 2) = T sin x slash x$なので
  $ integral_(-infinity)^infinity T^2 ((sin x) / x)^2 2 / T dif x = 2 T pi = 2 pi T $
  です。

  #strong[(3)]　$delta(c x) = delta(x) slash abs(c)$から、$delta(E - E_0) = delta(ℏ (omega - omega_0)) = delta(omega - omega_0) slash ℏ$です。
]
]

#block(breakable:false)[
#answer("in3", [3], kind: [入口テスト], aim: [2~つのスピンの3~重項と1~重項を書き、$hat(bold(S))_1 dot hat(bold(S))_2$の値と、入れかえに対する対称性を確かめられること。], back: [#box[第42巻]#box[第4・5節]（2~粒子の状態、角運動量の合成）。この巻では#box[第4・6・10節]で使います。])[
  #strong[(1)]　3~重項は$lr(|arrow.t arrow.t chevron.r)$#h(1.2pt)、$(lr(|arrow.t arrow.b chevron.r) + lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$、#h(1.2pt)$lr(|arrow.b arrow.b chevron.r)$#h(1.2pt)、1~重項は$(lr(|arrow.t arrow.b chevron.r) - lr(|arrow.b arrow.t chevron.r)) slash sqrt(2)$です。

  #strong[(2)]　$hat(S)_1^2 = hat(S)_2^2 = (3 slash 4) ℏ^2$なので
  $ hat(bold(S))_1 dot hat(bold(S))_2 = (hat(S)^2 - hat(S)_1^2 - hat(S)_2^2) / 2 = (S(S + 1) - 3 slash 2) / 2 ℏ^2 $
  です。3~重項（$S = 1$）では$ℏ^2 slash 4$、1~重項（$S = 0$）では$-3 ℏ^2 slash 4$です。

  #strong[(3)]　3~重項の3~つは入れかえても変わらず（対称）、1~重項は符号が変わります（反対称）。
]
]

#block(breakable:false)[
#answer("in4", [4], kind: [入口テスト], aim: [水素原子の準位の差から光の波長を求め、電気双極子のエネルギーと、電磁波のエネルギー密度を書けること。], back: [#box[第41巻]#box[第6節]（水素原子のエネルギー）、#box[第17巻]#box[第10節]（電気双極子）、#box[第23巻]#box[第4節]（エネルギーと運動量の輸送）。この巻では#box[第3節]で使います。])[
  #strong[(1)]　光のエネルギーは
  $ 13.6 times (1 / 4 - 1 / 9) "eV" = 13.6 times 5 / 36 "eV" approx 1.89 "eV" $
  で、波長は$1240 slash 1.89$~nm $approx 656$~nmです。

  #strong[(2)]　双極子モーメントは$bold(p) = q bold(l)$、エネルギーは$U = -bold(p) dot bold(E)$です。

  #strong[(3)]　電場の部分の時間平均は$epsilon_0 chevron.l E^2 chevron.r slash 2 = epsilon_0 E_0^2 slash 4$で、磁場の部分も同じなので、合わせて
  $ epsilon_0 / 2 E_0^2 = (8.85 times 10^(-12) times 100^2) / 2 space "J/m"^3 approx 4.4 times 10^(-8) space "J/m"^3 $
  です。
]
]

#block(breakable:false)[
#answer("in5", [5], kind: [入口テスト], aim: [留数定理とジョルダンの補題で積分を求め、散乱公式から微分断面積の比を出し、球ベッセル関数の遠くの形を確かめられること。], back: [#box[第25巻]#box[第10・11節]（留数定理、ジョルダンの補題）、\ #box[第7巻]#box[第10節]（ラザフォードの散乱公式）、\ #box[第27巻]#box[第3節]（球ベッセル関数）。この巻では#box[第7〜10節]で使います。])[
  #strong[(1)]　分母は$(q - ii a)(q + ii a)$で、上半分にある極は$q = ii a$だけです。$q - ii a$をかけて$q -> ii a$とすると、留数は
  $ (ii a ee^(-a r)) / (2 ii a) = ee^(-a r) / 2 $
  です。#h(1.2pt)$abs(q) -> infinity$で$q slash (q^2 + a^2) -> 0$なので、ジョルダンの補題から、大きな半円の上の積分は0に近づき
  $ integral_(-infinity)^infinity (q ee^(ii q r)) / (q^2 + a^2) dif q = 2 pi ii times ee^(-a r) / 2 = pi ii ee^(-a r) $
  です。この巻の#box[第8節]では、分母が$q^2 - k^2$で極が実軸の近くにある積分を、同じ方法で計算します。

  #strong[(2)]　$sin^4 45 degree slash sin^4 30 degree = 0.25 slash 0.0625 = 4$~倍です。

  #strong[(3)]　$j_0 = sin x slash x = sin(x - 0) slash x$です。$j_1$は、$x$が大きいと$sin x slash x^2$が$cos x slash x$よりずっと小さいので、$j_1 approx -cos x slash x = sin(x - pi slash 2) slash x$です。$l$が1~つふえるごとに、遠くの波の位相は$pi slash 2$ずつ遅れます。この巻の#box[第9節]では、この形を使って、遠くの部分波を、中心へ集まる球面波と外へ広がる球面波に分けます。
]
]
