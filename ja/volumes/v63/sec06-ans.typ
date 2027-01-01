#import "/template/physics.typ": *

#ans-chapter([第6節　数値微分と数値積分])

#answer("s6.1", [6.1], aim: [前進差分と中心差分を計算し、誤差がテイラー展開の目安どおりに$h$と$h^2$に比例することを確かめ、後退差分の誤差をテイラー展開で導けること。], back: [#box[第6節]ステップ1・2])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　前進差分と中心差分は
  $ (0.891207 - 0.841471) / 0.1 = 0.49736, quad (0.891207 - 0.783327) / 0.2 = 0.53940 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　近似値から正しい値を引いた誤差は、前進差分と中心差分で
  $ 0.49736 - 0.540302 approx -0.0429, quad 0.53940 - 0.540302 approx -0.00090 $
  です。$f'' = -sin x$、$f''' = -cos x$なので、目安は
  $ f'' h / 2 = -0.841471 times 0.05 approx -0.0421, quad f''' h^2 / 6 = -0.540302 times 0.01 / 6 approx -0.00090 $
  で、どちらもよく合います。前進差分の少しのずれは、次の項$f''' h^2 slash 6 approx -0.0009$の分です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　前進差分の誤差は$h$に比例するので約$1 slash 2$~倍（#h(1.2pt)$-0.0213$）、中心差分の誤差は$h^2$に比例するので約$1 slash 4$~倍（#h(1.2pt)$-0.00023$）になります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$f(x - h) = f(x) - f'(x) h + f''(x) h^2 slash 2 - f'''(x) h^3 slash 6 + dots.c$なので
  $ (f(x) - f(x - h)) / h = f'(x) - (f''(x)) / 2 h + (f'''(x)) / 6 h^2 - dots.c $
  で、誤差の主な項は$-f''(x) h slash 2$です。$h$に比例し、前進差分と符号が逆です。$sin x$では$-f'' h slash 2 = 0.841471 times 0.05 approx 0.0421$で、$(0.841471 - 0.783327) slash 0.1 = 0.58144$の誤差$0.58144 - 0.540302 approx 0.0411$とよく合います。

  前進差分と後退差分を平均すると、$h$の1#sym.wj;乗の項が打ち消し合い、中心差分になります。
  ]
]

#answer("s6.2", [6.2], aim: [打ち切り誤差と丸め誤差の和を最小にするきざみ幅を求め、計算のけた数によって、数値微分で得られる精度が大きく変わることを説明できること。], back: [#box[第6節]ステップ3])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$upright(d) E slash upright(d) h = 1 slash 2 - epsilon slash h^2 = 0$から、$h = sqrt(2 epsilon) = sqrt(2.4 times 10^(-7)) approx 4.9 times 10^(-4)$です。そのとき
  $ E = sqrt(2 epsilon) / 2 + epsilon / sqrt(2 epsilon) = sqrt(epsilon / 2) + sqrt(epsilon / 2) = sqrt(2 epsilon) approx 4.9 times 10^(-4) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$upright(d) E slash upright(d) h = h slash 3 - epsilon slash h^2 = 0$から、$h^3 = 3 epsilon$、$h = (3.6 times 10^(-7))^(1 slash 3) approx 7.1 times 10^(-3)$です。そのとき$epsilon slash h = h^2 slash 3$なので
  $ E = h^2 / 6 + h^2 / 3 = h^2 / 2 approx 2.5 times 10^(-5) $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　正しい値は1なので、前進差分は3~けたほど、中心差分は4〜5~けたほどしか正しくありません。倍精度ではそれぞれ8~けたと10~けたほどだったので、単精度では数値微分の精度が大きく落ちます。$h = 10^(-8)$では、$10^(-8)$が$epsilon slash 2 approx 6 times 10^(-8)$より小さいので、$ee^(10^(-8)) approx 1 + 10^(-8)$はちょうど1に丸められます。分子が0になり、微分は0と出て、まったく役に立ちません。
  ]
]

#answer("s6.3", [6.3], aim: [台形則とシンプソン則を手で計算し、区間を2~倍にしたときの誤差のへり方と、2~つの台形則の組み合わせがシンプソン則になることを確かめられること。], back: [#box[第6節]ステップ4〜6])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$n = 2$では$h = pi slash 2$、$f_0 = 0$、$f_1 = 1$、$f_2 = 0$なので
  $ T_2 = pi / 2 (0 + 1 + 0) approx 1.570796, quad S_2 = pi / 6 (0 + 4 + 0) approx 2.094395 $
  です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$n = 4$では$h = pi slash 4$、$f = 0, sqrt(2) slash 2, 1, sqrt(2) slash 2, 0$なので
  $ T_4 & = pi / 4 (0.707107 + 1 + 0.707107) approx 1.896119 \
    S_4 & = pi / 12 (4 times 0.707107 + 2 times 1 + 4 times 0.707107) approx 2.004560 $
  です。台形則の誤差は$-0.4292$から$-0.1039$へ約4#sym.wj;分の1に、シンプソン則の誤差は$0.0944$から$0.00456$へ約21#sym.wj;分の1になりました。

  シンプソン則で誤差が16分の1よりも小さくなったのは、$h = pi slash 2$では$h^4$より高い次数の項もまだ無視できないためです。

  $n = 8$と$n = 4$の比は約17で、16に近づきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$(4 times 1.896119 - 1.570796) slash 3 = 6.013680 slash 3 approx 2.004560$で、シンプソン則の$S_4$とぴったり一致します。
  ]
]
