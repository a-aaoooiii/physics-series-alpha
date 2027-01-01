#import "/template/physics.typ": *

#ans-chapter([第10節　乱流])

#answer("s10.1", [10.1], aim: [レイノルズ数で、層流と乱流のどちらになりやすいかを判断し、乱流がよくまぜることを説明できること。], back: [#box[第8節]ステップ1のレイノルズ数と代表的な長さ])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$"Re" med = U d slash nu = 2000$から
  $ U = (2000 times 1.0 times 10^(-6)) / 0.020 "m/s" med = 0.10 "m/s" $
  です。これより速いと、乱れやすくなります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$"Re" med = 1.0 times 0.010 slash (1.0 times 10^(-6)) = 1.0 times 10^4$で、2000よりずっと大きいので、乱流に近い流れです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　煙は、まわりより温かく軽いので、のぼるにつれて速くなり、太さも増します。速さと太さの積が増えるので、レイノルズ数は高さとともに大きくなり、ある高さで乱れはじめる大きさをこえると、筋が急に乱れます。乱れたあとは、速度のゆらぎが煙をあちこちへ運んでまぜるので、分子の拡散よりはるかに速く広がります（式を読むの「まぜる力」）。
  ]
]

#set text(size:11.7pt)
#set par(leading:1.5em)
#answer("s10.2", [10.2], aim: [動粘性率と散逸率から、乱流のいちばん小さな渦の大きさ・速さ・時間を次元解析で作れること。])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　動粘性率の次元は$[nu] = "L"^2 space "T"^(-1)$で、散逸率の次元は$[epsilon] = "L"^2 space "T"^(-3)$です。$nu^3 slash epsilon$は長さの4乗、$nu epsilon$は速さの4乗、$nu slash epsilon$は時間の2乗の次元をもつので
  $ eta_"K" = (nu^3 / epsilon)^(1 slash 4), quad u_"K" = (nu epsilon)^(1 slash 4), quad tau_"K" = (nu / epsilon)^(1 slash 2) $
  が、それぞれ長さ・速さ・時間です。たとえば長さの式では、動粘性率を3乗して散逸率で割ると、時間の次元が消えて長さの4乗が残ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$u_"K" eta_"K" slash nu = (nu epsilon)^(1 slash 4) (nu^3 slash epsilon)^(1 slash 4) slash nu = (nu^4)^(1 slash 4) slash nu = 1$です。この大きさの渦では、慣性の項と粘性の項が同じ程度になります。これより小さな渦では粘性の影響が強まり、運動エネルギーが熱に変わります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$epsilon tilde u^3 slash L = 1.0^3 slash 100 "m²/s³" med = 1.0 times 10^(-2) "m²/s³"$で
  $ eta_"K" = ((1.5 times 10^(-5))^3 / (1.0 times 10^(-2)))^(1 slash 4) "m" med approx 7.6 times 10^(-4) "m" $
  です。1~mmほどです。
  ]
]

#set text(size:10.5pt)
#set par(leading:1.05em)
#answer("s10.3", [10.3], aim: [慣性小領域の法則を次元解析で導き、スペクトルと渦の速さの関係を確かめられること。], back: [#box[第1巻第5節]の分数のべきの原始関数と定積分])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$u_ell = C' epsilon^a ell^b$とおくと、$"L" space "T"^(-1) med = "L"^(2 a + b) space "T"^(-3 a)$から$a = 1 slash 3$、$b = 1 slash 3$で、$u_ell = C' (epsilon ell)^(1 slash 3)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]
  $ integral_(1 slash ell)^infinity C epsilon^(2 slash 3) k^(-5 slash 3) dif k = C epsilon^(2 slash 3) [-3 / 2 k^(-2 slash 3)]_(1 slash ell)^infinity = 3 / 2 C (epsilon ell)^(2 slash 3) $
  で、$u_ell^2 prop (epsilon ell)^(2 slash 3)$と同じ形です。大きさ$ell$より小さな渦がもつエネルギーが、大きさ$ell$の渦の速さの2#sym.wj;乗ほどだということです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$L slash eta_"K" tilde "Re"^(3 slash 4)$なので、箱の数は$("Re"^(3 slash 4))^3 = "Re"^(9 slash 4) = 10^(13.5) approx 3 times 10^(13)$ほどです。
  ]
]
