#import "/template/physics.typ": *

#ans-chapter([第5節　星のエネルギー源])

#answer("s5.1", [5.1], aim: [原子の質量からpp連鎖の各段のエネルギーを求め、水素を使う速さと、星が光れる時間の質量による変わり方を見積もれること。], back: [#box[第56巻第2節]の質量差と結合エネルギー、#box[第4節]ステップ5の光度と質量の関係])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　原子の質量で計算すると、陽電子が消えるエネルギーもふくまれます。最初の段では、左辺の水素原子2~つの電子のうち、1~つは重水素原子に残り、もう1~つが陽電子と出会って消えるからです（あとの2~つの段では、両辺の電子の数が同じです）。
  $ p + p: (2 times 1.007825 - 2.014102) "u" med = 0.001548 "u" -> 1.442 "MeV" $
  $ "d" + p: (2.014102 + 1.007825 - 3.016029) "u" med = 0.005898 "u" -> 5.494 "MeV" $
  $ ""^3"He" + ""^3"He": (6.032058 - 4.002603 - 2.015650) "u" med = 0.013805 "u" -> 12.859 "MeV" $
  最初の2~つの段は2~回ずつ起こるので、合計は
  $ 2 times (1.442 + 5.494) + 12.859 approx 26.73 "MeV" $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　1~秒にできるヘリウム4の数は
  $ (3.828 times 10^(26) "W") / (26.73 times 1.602 times 10^(-13) "J") approx 8.9 times 10^(37) space "s"^(-1) $
  です。1~つごとに水素原子4~つ（$4 times 1.007825$~u #box[$= 6.69 times 10^(-27)$~kg]）を使うので、$8.9 times 10^(37) times 6.69 times 10^(-27)$~#box[kg/s] $approx 6.0 times 10^(11)$~#box[kg/s]です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　時間は$M slash L prop M slash M^3 = M^(-2)$に比例します。$10 M_dot.o$では#box[$10^(10) times 10^(-2) = 1 times 10^8$~年]、$0.5 M_dot.o$では#box[$10^(10) times 0.5^(-2) = 4 times 10^(10)$~年]です。重い星ほど、ずっと短い一生を送ります。
  ]
]

#answer("s5.2", [5.2], aim: [ガモフの窓の山の高さの温度による変わり方を求め、pp連鎖とCNOサイクルの敏感さを比べられること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$E_0 = (E_"G" (k_"B" T)^2 slash 4)^(1 slash 3) prop T^(2 slash 3)$なので、$tau = 3 E_0 slash (k_"B" T) prop T^(2 slash 3) slash T = T^(-1 slash 3)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　#box[$k_"B" T = 8.617 times 10^(-5) times 1.57 times 10^7$~eV] #box[$= 1.353$~keV]です。
  $ E_0 = (493 times 1.353^2 / 4)^(1 slash 3) "keV" med approx 6.1 "keV", quad tau = (3 times 6.09) / 1.353 approx 13.5 $
  温度が10%上がると、$tau$は#box[$1.1^(-1 slash 3) = 0.9687$~倍]になり、13.50から13.08に下がります。$ee^(-tau)$は#box[$ee^(13.50 - 13.08) = ee^(0.42) approx 1.5$~倍]です。

  $T^n$に比例するなら$1.1^n = ee^(0.42)$なので、$n = 0.42 slash ln 1.1 approx 4.4$で、ステップ3の$tau slash 3 approx 4.5$~乗とほぼ同じです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　#box[$E_0 = (45000 times 1.353^2 slash 4)^(1 slash 3)$~keV] #box[$approx 27$~keV]、$tau = 3 times 27.4 slash 1.353 approx 61$です。温度が10%上がると、$tau$は$61 times (1 - 0.9687) approx 1.9$小さくなるので、$ee^(-tau)$は#box[$ee^(1.9) approx 6.7$~倍]で、$n = 1.9 slash ln 1.1 approx 20$~乗（$tau slash 3 approx 20$）です。pp連鎖の1.5~倍（4.4#sym.wj;乗）より、ずっと大きく変わります。
  ]
]

#answer("s5.3", [5.3], aim: [CNOサイクルの反応を足し合わせ、手助けの原子核の数の割合と、星の温度調節を説明できること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　6~つの反応の左辺と右辺を足すと、$""^12"C"$、$""^13"N"$、$""^13"C"$、$""^14"N"$、$""^15"O"$、$""^15"N"$は両辺に1~つずつあって消え、$4 p -> ""^4"He" + 2 e^+ + 2 nu_e + 3 gamma$が残ります（$gamma$は熱になります）。電荷は左辺$+4$、右辺$+2 + 2 = +4$、核子の数は左辺4、右辺4です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　窒素14で待つ時間がいちばん長いので、窒素14がいちばん多くたまります。もとの炭素12の多くが、窒素14に変わります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　生まれるエネルギーが光度より少ないと、星はエネルギーを失い、全エネルギー$E$が減ります。ビリアル定理から$U = -E$は増えるので、星は縮んで温度が上がり、温度に敏感な反応が速くなって、生まれるエネルギーが光度に追いつきます。
  ]
]
