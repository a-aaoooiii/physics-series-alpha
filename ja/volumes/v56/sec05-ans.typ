#import "/template/physics.typ": *

#ans-chapter([第5節　殻模型])

#answer("s5.1", [5.1], aim: [調和振動子の殻の状態を$l$と$j$に分けて数え、$l$の大きい準位が下がって殻$N - 1$までの状態に加わることから、魔法数を導けること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$l$は$N = 0$で0、$N = 1$で1、$N = 2$で2・0、$N = 4$で4・2・0です。状態の数は2、6、$10 + 2 = 12$、$18 + 10 + 2 = 30$で、下から足すと2、8、20です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1g#sub[9/2]（10~個）、1g#sub[7/2]（8~個）、2d#sub[5/2]（6~個）、2d#sub[3/2]（4~個）、3s#sub[1/2]（2~個）で、合わせて30~個です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　殻$N - 1$までの状態の数は、ステップ3の合計のとおり、$N = 3, 4, 5, 6$では20、40、70、112です。これに$j = N + 1 slash 2$の準位の$2 N + 2$~個（8、10、12、14）を加えると、28、50、82、126になります。
  ]
]

#answer("s5.2", [5.2], aim: [組になれない最後の核子（または穴）の軌道から、原子核の基底状態のスピンとパリティを予言できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#super[17]Fの9~個めの陽子は1d#sub[5/2]（$l = 2$）に入るので、$5 slash 2$、正のパリティです。#super[41]Caの21~個めの中性子は1f#sub[7/2]（$l = 3$）に入るので、$7 slash 2$、負のパリティです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　#super[209]Biの83~個めの陽子は1h#sub[9/2]（$l = 5$）で、$9 slash 2$、負のパリティです。#super[209]Pbの127~個めの中性子は2g#sub[9/2]（$l = 4$）で、$9 slash 2$、正のパリティです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#super[207]Pbは、126までの殻の最も上の3p#sub[1/2]（$l = 1$）から中性子が1~個欠けているので、$1 slash 2$、負のパリティです。#super[208]Pbは$Z$と$N$がともに偶数なので、スピン0、正のパリティです。どれも実際の値と一致します。
  ]
]

#answer("s5.3", [5.3], aim: [原子の質量から中性子を1~個取り去るエネルギーを求め、魔法数の次の核子がゆるく結びつくことと、その差が殻のすき間の大きさの程度であることを確かめ、殻模型で説明できること。], back: [#box[第2節]ステップ1の原子の質量と結合エネルギー])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#super[16]Oでは
  $ (15.003066 + 1.008665 - 15.994915) "u" med times c^2 = 0.016816 "u" med times c^2 approx 15.66 "MeV" $
  です。#super[17]Oでは
  $ (15.994915 + 1.008665 - 16.999132) "u" med times c^2 = 0.004448 "u" med times c^2 approx 4.14 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　同じように
  $ (206.975897 + 1.008665 - 207.976653) "u" med = 0.007909 "u" \
  (207.976653 + 1.008665 - 208.981091) "u" med = 0.004227 "u" $
  なので、#super[208]Pbでは約7.37~MeV、#super[209]Pbでは約3.94~MeVです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$ℏ omega approx 41 slash 5.925 "MeV" med approx 6.9$~MeVです。（2）の差$7.37 - 3.94 = 3.43$~MeVは、その半分ほどです。殻模型では、126~個めまでの中性子は3p#sub[1/2]までの準位を埋め、127~個めの中性子は、126の上のすき間をこえた次の準位2g#sub[9/2]に入るので、ゆるくしか結びつきません（差には、対の効果も少し含まれます）。
  ]
]
