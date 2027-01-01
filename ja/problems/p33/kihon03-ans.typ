#import "/template/companion.typ": *

#solution([3], level: "kihon", title: [電池の電圧から、反応の熱を言い当てる], aim: [温度と圧力が一定のとき、電気の仕事の上限が $-Delta G$ であることを導き、電圧とその温度変化から、仕事と熱と $Delta H$ を読み分けること。], fuda: "33-2, 33-5", back: [第2節のギブスの自由エネルギーと $dif G = -S dif T + V dif P + mu dif n$、第5節の「熱源のエントロピーを合わせて数える」考え方])[
  #plan[(1) は、まわりを「温度 $T$ の大きな熱源」と見て、電池とまわりのエントロピーの変化を足します。電池に入る熱は、第一法則で、仕事と内部エネルギーの変化に書きかえます。(2) では、始めの材料でも終わりの材料でも $S = -(partial G \/ partial T)_P$ が成り立つので、その差をとります。(3) と (4) は、$Delta H = Delta G + T Delta S$ の3つの項が、それぞれ何のエネルギーかを読む問題です。]
  #solve[
    #strong[(1)]　まわりから電池に入る熱を $Q$ とします。まわりは、温度 $T$ のまま熱 $Q$ を失うので、まわりのエントロピーは $Q \/ T$ だけ減ります。合わせた全体のエントロピーは減らないので
    $ Delta S - Q / T >= 0, quad "つまり" quad Q <= T Delta S $
    です。次に、第一法則で $Q$ を書きかえます。電池が外にする仕事は、大気を押しのける $P Delta V$ と、電気の仕事 $W'_"電"$ の2つなので
    $ Delta U = Q - P Delta V - W'_"電", quad "つまり" quad Q = Delta U + P Delta V + W'_"電" $
    です。これを $Q <= T Delta S$ に入れて、$W'_"電"$ について解きます。
    $ W'_"電" <= -(Delta U + P Delta V - T Delta S) $
    $T$ と $P$ は始めと終わりで同じなので、かっこの中は $G = U - T S + P V$ の変化 $Delta G$ です。大気を押しのける仕事は、$G$ の中の $P V$ として、はじめから除かれています。
    #kotae[$Q <= T Delta S$ と第一法則から、$W'_"電" <= -(Delta U + P Delta V - T Delta S) = -Delta G$。]

    #strong[(2)]　可逆なら、(1) の不等号は等号になります。電気の仕事は $q E$ なので、$q E = -Delta G$、つまり $Delta G = -q E$ です。

    物質の量を変えなければ、$dif G = -S dif T + V dif P$ から $S = -(partial G \/ partial T)_P$ です。これは、始めの材料でも、終わりの材料でも成り立ちます。終わりから始めを引くと、差についても同じ形の式になります。$q$ は温度によらないので
    $ Delta S = -((partial Delta G) / (partial T))_P = q ((partial E) / (partial T))_P $
    です。温度は一定なので、$H = G + T S$ の変化は $Delta H = Delta G + T Delta S$ です。2つの式を入れます。
    $ Delta H = -q E + T q ((partial E) / (partial T))_P $
    #kotae[$Delta G = -q E$、$Delta S = q (partial E \/ partial T)_P$、$Delta H = -q E + T q (partial E \/ partial T)_P$。]

    #strong[(3)]　可逆なので、入る熱は $T Delta S$、つまり $T q (partial E \/ partial T)_P$ です。2つの電池に共通な $T q$ を、先に計算しておきます。
    $ T q = 298 "K" times 1.93 times 10^5 "C" approx 5.75 times 10^7 "K·C" $
    これを使うと、電気の仕事 $q E$ と、入る熱 $Q$ は、次のとおりです。
    $ "A：" quad &q E = 1.93 times 10^5 times 1.23 approx 2.37 times 10^5 "J" \
      &Q = 5.75 times 10^7 times (-8.5 times 10^(-4)) approx -4.9 times 10^4 "J" \
      "B：" quad &q E = 1.93 times 10^5 times 2.05 approx 3.96 times 10^5 "J" \
      &Q = 5.75 times 10^7 times 2.0 times 10^(-4) approx 1.15 times 10^4 "J" $
    $-Delta H = q E - Q$ なので、A では $(2.374 + 0.489) times 10^5$~J、B では $(3.957 - 0.115) times 10^5$~J です。
    #kotae[A：仕事 $2.37 times 10^5$~J、熱 $-4.9 times 10^4$~J（出ていく）、$-Delta H = 2.86 times 10^5$~J。\ B：仕事 $3.96 times 10^5$~J、熱 $+1.15 times 10^4$~J（入る）、$-Delta H = 3.84 times 10^5$~J。]

    #strong[(4)]　$-Delta H = q E - Q$ を並べかえると
    $ q E = -Delta H + Q $
    です。電池 B では、材料のエンタルピーの減少 $3.84 times 10^5$~J に、まわりから入る熱 $1.15 times 10^4$~J を足した分が、電気の仕事になります。仕事が $-Delta H$ より大きい分は、まわりが失ったエネルギーなので、エネルギーは保存しています。

    まわりの熱が仕事になっても、第二法則には反しません。まわりのエントロピーは減りますが、電池の材料のエントロピーが、同じだけ増えているからです。電池の材料は、反応のあと、元の状態には戻っていません。

    「反応の熱を電気に変える」という言い方では、まず熱 $-Delta H$ が出て、その一部が電気になるように聞こえます。電池では、材料の変化が、熱になる段を通らずに、直接、電気の仕事になります。温度がどこでも $T$ なら、熱になってしまったあとでは、熱機関でも仕事は取り出せません。仕事の上限も、熱 $-Delta H$ ではなく $-Delta G$ です。A のように上限が $-Delta H$ より小さい電池も、B のように大きい電池もあります。
    #kotae[まわりから入る熱 $1.15 times 10^4$~J が加わるので、保存に反しない。\ 熱を経ずに直接仕事になり、上限は $-Delta H$ でなく $-Delta G$。]
  ]
  #verify(
    unit: [C·V $=$ J なので、$q E$ の単位は J です。$T q (partial E \/ partial T)_P$ は K·C·V/K $=$ J で、同じ単位です。],
    limit: [電圧が温度で変わらなければ、$Delta S = 0$ です。熱は出入りせず、電気の仕事は、ちょうど $-Delta H$ になります。],
    number: [$-Delta H \/ q = E - T (partial E \/ partial T)_P$ は、$E$ と $T$ のグラフの接線を $T = 0$ まで延ばした切片です。電圧が温度とともに下がる A では、切片 1.48 V は $E$ より高く、上がる B では、切片 1.99 V は $E$ より低くなります。(3) の大小と合います。],
  )
  #pitfall[
    #slip([$Delta S$ の符号を逆にとる（$S = +partial G \/ partial T$ とする）], [$dif G = -S dif T + V dif P$ なので、$G$ は温度とともに $S$ の割合で「減り」ます。], [A の $-Delta H$ が $1.89 times 10^5$~J となり、仕事 $2.37 times 10^5$~J より小さくなります。グラフの切片で考えると、A の $-Delta H \/ q$ は 1.23 V より高いはずなので、合いません。])
    #slip([電気の仕事の上限を $-Delta H$ とする], [$-Delta H$ は、電気の仕事をさせないときに出る熱です。仕事の上限は、エントロピーの条件から $-Delta G$ に決まります。], [B の上限が $3.84 times 10^5$~J となり、実際に取り出せる $3.96 times 10^5$~J のほうが大きくなってしまいます。])
  ]
  #further[電流を多く流すと、変化は可逆でなくなり、電池の中の抵抗で熱が出ます。電気の仕事は $-Delta G$ より小さくなり、その分だけ、まわりへ出る熱が増えます（入る熱なら減ります）。それでも $q E$ の $E$ を「電流をほとんど流さないときの電圧」にとれば、(2) の式はそのまま使えます。$Delta G$ は状態量の差で、使い方によらないからです。]
]
