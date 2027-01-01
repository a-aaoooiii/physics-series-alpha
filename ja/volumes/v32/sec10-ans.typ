#import "/template/physics.typ": *

#ans-chapter([第10節　基本関係式])

#block(breakable:false)[
#answer("s10.1", [10.1], aim: [基本関係式が不可逆な温め方でも使えることを確かめ、熱容量をエントロピーの偏微分で書く式を導いて、理想気体で確かめること。], back: [第4節ステップ1の定積熱容量])[
  #strong[(1)]　体積が一定（$dif V = 0$）なので仕事はされず、第一法則から$upright(d)' Q = upright(d) U$です。基本関係式は、近い2つの平衡状態のあいだなら過程によらず成り立つので、熱源との温度差で熱が伝わる不可逆な過程でも、$dif U = T dif S$です（$T$は系の温度）。したがって$upright(d)' Q = T dif S$です。$dif U = T dif S$の両辺を、体積を一定に保ったまま温度の変化$dif T$で割ると
  $ ((partial U) / (partial T))_V = T ((partial S) / (partial T))_V $
  です。左辺は定積熱容量$C_V$なので、$C_V = T (partial S slash partial T)_V$です。

  #strong[(2)]　$(partial S slash partial T)_V = C_V slash T$なので、$T (partial S slash partial T)_V = T times C_V slash T = C_V$で、確かに$C_V$が出てきます。
]
]

#block(breakable:false)[
#answer("s10.2", [10.2], aim: [$U(S, V)$の偏微分から温度と圧力を求め、そこから状態方程式にあたる関係を取り出すこと。])[
  #strong[(1)]　ステップ3の式から
  $ T = ((partial U) / (partial S))_V = 4 / 3 b S^(1 slash 3) V^(-1 slash 3), quad P = -((partial U) / (partial V))_S = 1 / 3 b S^(4 slash 3) V^(-4 slash 3) $
  です。

  #strong[(2)]　$P = (1 slash 3) b S^(4 slash 3) V^(-1 slash 3) times V^(-1) = U slash (3 V)$です。

  #strong[(3)]　1~m³あたりの内部エネルギーは
  $ U / V = b S^(4 slash 3) V^(-4 slash 3) = b (S / V)^(4 slash 3) $
  です。(1)から$T = (4 slash 3) b (S slash V)^(1 slash 3)$なので
  $ S / V = ((3 T) / (4 b))^3 $
  です。これを入れると
  $ U / V = b ((3 T) / (4 b))^4 $
  で、$T^4$に比例します。
]
]

#block(breakable:false)[
#answer("s10.3", [10.3], aim: [基本関係式から出る$(partial S slash partial V)_U = P slash T$を使い、自由膨張でエントロピーが増えることを、気体の種類によらずに示すこと。], back: [第8節ステップ5の自由膨張と第1巻第5節の定積分])[
  #strong[(1)]　壁は断熱壁なので$Q = 0$です。真空へ広がる気体を押し返すものはないので$W = 0$です。第一法則から$Delta U = Q + W = 0$です。

  #strong[(2)]　始めと終わりの状態は、$U$が同じで、体積が$V_1$から$V_2$（$> V_1$）に増えています。$S$は状態量なので、$U$を一定に保ったまま体積を変える可逆な道を選んで計算すると
  $ Delta S = integral_(V_1)^(V_2) ((partial S) / (partial V))_U dif V = integral_(V_1)^(V_2) P / T dif V $
  です。$P > 0$、$T > 0$なので、被積分関数は正で、$Delta S > 0$です。
]
]
