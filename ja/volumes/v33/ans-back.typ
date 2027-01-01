#import "/template/physics.typ": *

#ans-chapter([到達テストの解答])
#let block = block.with(width: 100%)

#answer("out1", [1], kind: [到達テスト], aim: [エントロピー表示から温度・圧力・自由エネルギーを導き、オイラーの関係式と比べ、$F$の減少から取り出せる仕事の上限を求められること。], back: [第1節（定義「エントロピー表示」、ステップ5、定理「オイラーの関係式」）、第2節（ステップ1、定義「ヘルムホルツの自由エネルギー」）])[
  #strong[(1)]　$U$で偏微分すると
  $ 1 / T = ((partial S) / (partial U))_V = b^(1 slash 4) U^(-1 slash 4) V^(1 slash 4) $
  です。両辺を4乗して逆数をとると、$U = b V T^4$です。$V$で偏微分すると
  $ P / T = ((partial S) / (partial V))_U = 1 / 3 b^(1 slash 4) U^(3 slash 4) V^(-3 slash 4) $
  です。両辺に、上の式から出る$T = U^(1 slash 4) slash (b^(1 slash 4) V^(1 slash 4))$をかけると
  $ P = 1 / 3 b^(1 slash 4) U^(3 slash 4) V^(-3 slash 4) dot U^(1 slash 4) / (b^(1 slash 4) V^(1 slash 4)) = U / (3 V) $
  です。

  #strong[(2)]　$U = b V T^4$を$S$に入れると、$S = (4 slash 3) b^(1 slash 4) (b V T^4)^(3 slash 4) V^(1 slash 4) = (4 slash 3) b V T^3$です。よって
  $ F = U - T S = b V T^4 - 4 / 3 b V T^4 = -1 / 3 b V T^4 $
  です。$(partial F slash partial V)_T = -(1 slash 3) b T^4 = -U slash (3 V) = -P$、$(partial F slash partial T)_V = -(4 slash 3) b V T^3 = -S$です。

  #strong[(3)]　$T S - P V = (4 slash 3) b V T^4 - (1 slash 3) b V T^4 = b V T^4 = U$です。オイラーの関係式と比べると$mu n$にあたる項が0で、$G = F + P V = 0$です。$S$が$U$と$V$だけの関数で、物質量のような変数がないことと合っています。また、$S$は$U$と$V$を$lambda$倍すると$lambda$倍になる（示量的な）関数で、この関係はその性質から出ています。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(4)]　温度一定で取り出せる仕事は、$F$の減少$-Delta F$までです（第2節ステップ2）。(2)から$-Delta F = (1 slash 3) b T^4 (V_2 - V_1)$で、$P = b T^4 slash 3$なので、$-Delta F = P (V_2 - V_1)$です。
  ]
]

#pagebreak(weak:true)
#answer("out2", [2], kind: [到達テスト], aim: [マクスウェルの関係式で内部エネルギーの体積依存を求め、真空への膨張の温度変化とエントロピーの変化を計算できること。], back: [第3節（定理「エネルギーの式」、確認問題3.3）、第4節（ステップ1の熱容量）、第32巻第9節（エントロピー増大則）])[
  #strong[(1)]　$dif U = T dif S - P dif V$から$(partial U slash partial V)_T = T (partial S slash partial V)_T - P$で、マクスウェルの関係式$(partial S slash partial V)_T = (partial P slash partial T)_V = n R slash (V - n b)$を使うと
  $ ((partial U) / (partial V))_T = (n R T) / (V - n b) - P = (a n^2) / V^2 $
  です。$(partial U slash partial T)_V = C_V$と合わせて積分すると、$U = C_V T - a n^2 slash V + med "定数"$です。

  #strong[(2)]　断熱壁の中で真空へ広がるので、$Q = 0$、$W = 0$で$Delta U = 0$です。
  $ C_V (T_2 - T_1) = a n^2 (1 / V_2 - 1 / V_1) $
  なので
  $ T_2 - T_1 = 0.364 / 28.5 times (500 - 1000) "K" approx -6.4 "K" $
  で、終わりの温度は約294~Kです。$U$が変わらないので、$-a n^2 slash V$が増える分だけ$C_V T$が減ります。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$(partial S slash partial T)_V = C_V slash T$と$(partial S slash partial V)_T = n R slash (V - n b)$を、状態の道にそって積分すると
  $ Delta S = C_V ln frac(T_2,T_1) + n R ln frac(V_2 - n b,V_1 - n b) $
  です。値を入れると
  $ Delta S approx (28.5 times ln (293.6 / 300) + 8.314 times ln (1.957 / 0.957)) "J/K" approx (-0.61 + 5.95) "J/K" approx 5.3 "J/K" $
  で、断熱された系のエントロピーが増えています（不可逆な変化）。
  ]
]

#pagebreak(weak:true)
#answer("out3", [3], kind: [到達テスト], aim: [ヤコビアンで断熱変化の偏微分を書き換え、理想気体の断熱の式を導き、第三法則から低温のふるまいを説明できること。], back: [第4節（ステップ2・3、定義「ヤコビアンを使った変数変換」、法則「熱力学第三法則」、ステップ5・6）、第3節（定理「マクスウェルの関係式」）])[
  #strong[(1)]　$(T, V)$をはさむと
  $ ((partial T) / (partial V))_S = (partial(T, S)) / (partial(V, S)) = (partial(T, S) slash partial(T, V)) / (partial(V, S) slash partial(T, V)) = ((partial S slash partial V)_T) / (-(partial S slash partial T)_V) $
  です（分母では、入れ替えの規則で、上の組の$V$と$S$を入れ替えて符号を変えました）。$(partial S slash partial T)_V = C_V slash T$と、マクスウェルの関係式$(partial S slash partial V)_T = (partial P slash partial T)_V$を使うと
  $ ((partial T) / (partial V))_S = -(T (partial P slash partial T)_V) / C_V $
  です。

  #strong[(2)]　理想気体では$(partial P slash partial T)_V = n R slash V$なので
  $ (dif T) / T = -(n R) / C_V (dif V) / V = -(gamma - 1) (dif V) / V $
  です（$n R slash C_V = (C_P - C_V) slash C_V = gamma - 1$）。$C_V$が一定なら、積分して$ln T + (gamma - 1) ln V = thick "一定"$、つまり$T V^(gamma - 1)$が一定です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　マクスウェルの関係式から$(partial S slash partial P)_T = -(partial V slash partial T)_P = -alpha V$です。第三法則によれば、温度を0に近づけると、圧力を変える等温の過程でのエントロピーの変化は0に近づくので、$(partial S slash partial P)_T -> 0$です。体積$V$は0にならないので、$alpha -> 0$です。
  ]
]

#pagebreak(weak:true)
#answer("out4", [4], kind: [到達テスト], aim: [安定性の条件を具体的なエントロピーの関数で確かめ、温度一定の系の平衡を$F$の最小から求められること。], back: [第5節（ステップ1・3・4、定理「熱力学的安定性」、確認問題5.1・5.2）])[
  #strong[(1)]　偏微分すると
  $ S_(U U) = -(2 A) / 9 U^(-5 slash 3) V^(1 slash 3) < 0, quad S_(V V) = -(2 A) / 9 U^(1 slash 3) V^(-5 slash 3), quad S_(U V) = A / 9 U^(-2 slash 3) V^(-2 slash 3) $
  です。よって
  $ S_(U U) S_(V V) - S_(U V)^2 = (4 A^2 - A^2) / 81 (U V)^(-4 slash 3) = A^2 / 27 (U V)^(-4 slash 3) > 0 $
  で、2つの条件が成り立ちます。

  #strong[(2)]　$1 slash T = (partial S slash partial U)_V$から
  $ 1 / T = A / 3 U^(-2 slash 3) V^(1 slash 3), quad "つまり" quad U = ((A T) / 3)^(3 slash 2) V^(1 slash 2) $
  です。$P slash T = (partial S slash partial V)_U = (A slash 3) U^(1 slash 3) V^(-2 slash 3)$にこれを入れると
  $ P = (A T) / 3 U^(1 slash 3) V^(-2 slash 3) = ((A T) / 3)^(3 slash 2) V^(-1 slash 2) $
  です。$(partial P slash partial V)_T = -P slash (2 V) < 0$なので、$kappa_T = -1 slash (V (partial P slash partial V)_T) = 2 slash P > 0$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　一方の体積を$V_1$とすると、全体の$F = F_1 (T, V_1) + F_2 (T, V - V_1)$が最小なので、$V_1$で微分して0とおくと、$(partial F slash partial V)_T = -P$から$-P_1 + P_2 = 0$です。理想気体では$n_1 R T slash V_1 = n_2 R T slash V_2$なので、$V_1 : V_2 = 1 : 3$で
  $ V_1 = 1.0 times 10^(-2) space "m"^3, quad V_2 = 3.0 times 10^(-2) space "m"^3, quad P = (8.314 times 300) / (1.0 times 10^(-2)) "Pa" approx 2.5 times 10^5 "Pa" $
  です。$F$を$V_1$で2回微分すると$-(partial P_1 slash partial V_1)_T - (partial P_2 slash partial V_2)_T > 0$（$kappa_T > 0$）なので、この点は最小です。
  ]
]

#pagebreak(weak:true)
#answer("out5", [5], kind: [到達テスト], aim: [2つの相が共存する条件から、圧力が一定に保たれることや、圧力を下げたときに現れる相を説明し、共存曲線と三重点の数え方を説明できること。], back: [第1節（ステップ3）、第2節（ステップ5）、第6節（ステップ2〜4、定義「相平衡」、手が止まりやすいところ、確認問題6.1・6.2）])[
  #strong[(1)]　共存している間は、温度と圧力が2つの相で等しく、$mu_"液" (T, P) = mu_"気" (T, P)$が成り立ちます。温度$T$が決まっていると、この式で圧力が1つに決まるので、体積を増やしても圧力は変わりません。気体の物質量を$n_"気"$、全体の物質量を$n$とすると
  $ V=n v_"液"+n_"気" (v_"気"-v_"液") $
  です。両相のモル体積は一定なので、体積を増やすと気体の割合が増えます。液体がすべて蒸発したあとは気体だけになり、体積を増やすと圧力は下がります。

  #strong[(2)]　温度一定では$dif mu = v dif P$（ギブス-デュエムの関係式）で、$v_"気" > v_"液"$なので、圧力を下げると$mu_"気"$のほうが大きく下がります。共存する圧力では$mu_"液" = mu_"気"$なので、それより低い圧力では$mu_"気" < mu_"液"$です。物質は化学ポテンシャルの高い液体から低い気体へ移り、液体はすべて蒸発して、気体の相だけが現れます（相図では、共存曲線より下の領域）。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　1種類の物質では、示強変数で自由に選べるのは$T$と$P$の2つです。2つの相の共存には$mu_"液" = mu_"気"$の1つの式がつくので、自由に選べるのは1つで、$(T, P)$は曲線になります。3つの相の共存には、$mu_"固" = mu_"液"$と$mu_"液" = mu_"気"$の2つの式がつくので、自由に選べるものはなく、通常は1点だけになります。
  ]
]

#pagebreak(weak:true)
#answer("out6", [6], kind: [到達テスト], aim: [潜熱がエンタルピーの差であることを使い、クラウジウス-クラペイロンの式で共存曲線の傾きと蒸気圧を求められること。], back: [第7節（ステップ2・3、定義「潜熱」、定理、式を読む、#study-ref("read-13")[解説例「山の上の沸点」]、確認問題7.1）])[
  #strong[(1)]　潜熱は1~molあたりのエンタルピーの差で、エンタルピーは状態量です。三重点では3つの相が同じ$T$、$P$で共存するので
  $ h_"気" - h_"固" = (h_"気" - h_"液") + (h_"液" - h_"固") $
  で、昇華熱は$4.5 times 10^4 + 6.0 times 10^3 = 5.1 times 10^4$~J/molです。

  #strong[(2)]　$Delta v approx v_"気" = R T slash P$とすると、クラウジウス-クラペイロンの式は
  $ (dif P) / (dif T) = (L P) / (R T^2) $
  です。三重点では
  $ R T^2 = 8.314 times 273.16^2 "J·K/mol" approx 6.20 times 10^5 "J·K/mol" $
  なので、固体と気体の共存曲線の傾きは$5.1 times 10^4 times 611 slash (6.20 times 10^5)$~Pa/K $approx 50$~Pa/K、液体と気体の共存曲線の傾きは$4.5 times 10^4 times 611 slash (6.20 times 10^5)$~Pa/K $approx 44$~Pa/Kです。固体と気体の共存曲線のほうが急です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　第7節ステップ3の式$ln (P slash P_0) = -(L slash R)(1 slash T - 1 slash T_0)$を、三重点から使います。$1 slash 263 - 1 slash 273.16 approx 1.414 times 10^(-4) space "K"^(-1)$、$L slash R = 5.1 times 10^4 slash 8.314$~K $approx 6.13 times 10^3$~Kなので
  $ P approx 611 times ee^(-6.13 times 10^3 times 1.414 times 10^(-4)) "Pa" = 611 times ee^(-0.868) "Pa" approx 2.6 times 10^2 "Pa" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out7", [7], kind: [到達テスト], aim: [ファン・デル・ワールス気体の臨界点と共存の値を求め、等面積則の根拠を説明し、マクスウェルの関係式で潜熱を求められること。], back: [第8節（ステップ2・3、定理「臨界点」、定理「等面積則」、#study-ref("read-14")[解説例「窒素の臨界点」]）、第3節（定理「マクスウェルの関係式」）、第7節（定義「潜熱」）])[
  #strong[(1)]　第8節の定理から
  $ T_"c" = (8 a) / (27 R b) approx 151 "K", quad P_"c" = a / (27 b^2) approx 4.92 times 10^6 "Pa", quad v_"c" = 3 b approx 9.60 times 10^(-5) space "m"^3"/mol" $
  です。この温度では、$T approx 136$~K、$P^* approx 3.18 times 10^6$~Paです。液体と気体のモル体積は、$v_"液" approx 5.79 times 10^(-5)$~m³/mol、$v_"気" approx 2.26 times 10^(-4)$~m³/molです。

  #strong[(2)]　$mu = f + P v$で、$(partial f slash partial v)_T = -P$です。2つの点は同じ等温線の上にあって、圧力はどちらも$P^*$です。$mu_"液" = mu_"気"$は$f(v_"気") - f(v_"液") = -P^* (v_"気" - v_"液")$で、左辺は$-integral_(v_"液")^(v_"気") P dif v$なので、$integral_(v_"液")^(v_"気") (P - P^*) dif v = 0$です。これが、横線の上と下の面積が等しいことを表します。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　温度一定で$(partial s slash partial v)_T = (partial P slash partial T)_v = R slash (v - b)$なので
  $ s_"気" - s_"液" = R ln frac(v_"気" - b,v_"液" - b) $
  です。潜熱は$L = T (s_"気" - s_"液")$なので
  $ L approx 8.314 times 136.3 times ln (1.94 slash 0.259) "J/mol" approx 2.3 times 10^3 "J/mol" $
  です。
  ]
]

#pagebreak(weak:true)
#answer("out8", [8], kind: [到達テスト], aim: [栓を通す膨張でエンタルピーが保たれることを示し、状態方程式からジュール-トムソン効果の温度変化と逆転温度を求められること。], back: [第8節（ステップ4〜6、定義「ジュール-トムソン効果」、確認問題8.3）、第4節（ヤコビアンの規則）])[
  #strong[(1)]　ある量の気体が栓を通る間に、気体は押しこむ側から$P_1 V_1$の仕事をされ、出ていく側に$P_2 V_2$の仕事をします。熱の出入りはないので、第一法則から
  $ U_2 - U_1 = P_1 V_1 - P_2 V_2 $
  で、$U_1 + P_1 V_1 = U_2 + P_2 V_2$、つまり$H$が等しくなります。

  #strong[(2)]　ヤコビアンで$(T, P)$をはさむと、$(partial T slash partial P)_H = -(partial H slash partial P)_T slash C_P$です。$dif H = T dif S + V dif P$とマクスウェルの関係式$(partial S slash partial P)_T = -(partial V slash partial T)_P$から、$(partial H slash partial P)_T = V - T (partial V slash partial T)_P$です。$(partial V slash partial T)_P = n R slash P + n B'(T)$なので
  $ T ((partial V) / (partial T))_P - V = (n R T) / P + n T B'(T) - (n R T) / P - n B(T) = n (T B'(T) - B(T)) $
  で、$(partial T slash partial P)_H = n (T B' - B) slash C_P$です。

  #block(width: 100%, sticky:true,breakable:false)[
  #strong[(3)]　$B'(T) = a slash (R T^2)$なので、$T B' - B = 2 a slash (R T) - b$です。これが0になる逆転温度は$T_"inv" = 2 a slash (R b)$です。水素では
  $ T_"inv" = frac(2 times 2.48,8.314 times 2.66) times 10^3 "K" approx 2.2 times 10^2 "K" $
  なので、はじめに約$2.2 times 10^2$~Kより低くしておく必要があります。
  ]
]
