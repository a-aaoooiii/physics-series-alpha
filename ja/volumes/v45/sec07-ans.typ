#import "/template/physics.typ": *

#ans-chapter([第7節　ボース-アインシュタイン凝縮])

#answer("s7.1", [7.1], aim: [$zeta(3 slash 2)$と係数を自分で確かめ、状態密度の形しだいで凝縮が起こらないこともあることを、積分の発散から説明できること。], back: [#study-ref("qs3.1")[確認問題3.1]の平面での状態密度、#box[第2節]ステップ2のボース分布])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　10~項までの和は
  $ 1 + 0.354 + 0.192 + 0.125 + 0.089 + 0.068 + 0.054 + 0.044 + 0.037 + 0.032 approx 1.995 $
  です。11~項め以降は、$j$を中心とする幅1の区間で$x^(-3 slash 2)$を積分したものに近いので、#h(1.2pt)$integral_(10.5)^infinity x^(-3 slash 2) dif x = 2 slash sqrt(10.5) approx 0.617$で見積もれます。合わせて$2.612$ほどです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　左辺の数の部分は
  $ (2^(3 slash 2) sqrt(pi)) / (8 pi^2) = 1 / (2^(3 slash 2) pi^(3 slash 2)) = (2 pi)^(-3 slash 2) $
  なので、左辺は$(m k_"B" T slash (2 pi ℏ^2))^(3 slash 2)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　状態密度が一定の$g_0$なら
  $ N_"max" = g_0 k_"B" T integral_0^infinity (dif x) / (ee^x - 1) $
  です。$x$が小さいところでは$ee^x - 1 approx x$で、#h(1.2pt)$integral dif x slash x$は$x -> 0$で発散します。$mu$を0に近づければ、いちばん低い状態以外にいくらでも粒子が入れるので、上限がなく、凝縮は起こりません。
  ]
]

#answer("s7.2", [7.2], aim: [$T_c$を数で求め、質量と密度で$T_c$がどう変わるかを読み、相互作用のない気体の模型が実際の液体とどこまで合うかを確かめられること。], back: [#study-ref("read-8")[解説例「ルビジウム原子の気体」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　#study-ref("read-8")[解説例「ルビジウム原子の気体」]と同じ計算で、$2 pi ℏ^2 slash (m k_"B")$は約$1.33 times 10^(-19)$（単位は#box[K·m²]）なので
  $ T_c approx 1.33 times 10^(-19) times 1.14 times 10^13 "K" approx 1.5 times 10^(-6) "K" $
  です。$T_c$は質量に反比例するので、ルビジウム87の質量は$1.44 times 10^(-25)$~kgなので、凝縮温度はルビジウムの$1.44 times 10^(-25) slash (3.82 times 10^(-26)) approx 3.8$~倍です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$1 - 0.5^(3 slash 2) approx 1 - 0.354 = 0.646$で、約65%です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　数密度と原子の質量は
  $ n = 0.145 / 4.00 times 6.02 times 10^23 space "cm"^(-3) approx 2.18 times 10^28 space "m"^(-3) $
  $ m = (4.00 times 10^(-3) "kg") / (6.02 times 10^23) approx 6.64 times 10^(-27) "kg" $
  です。$2 pi ℏ^2 slash (m k_"B")$は約$7.63 times 10^(-19)$（単位は#box[K·m²]）、$(n slash 2.612)^(2 slash 3)$は約$4.12 times 10^18 space "m"^(-2)$なので、$T_c approx 3.1$~Kです。2.17~Kと同じ程度です。

  値が近いことは、液体ヘリウムの超流動が凝縮と関係していることをうかがわせます。ただし、液体の中では原子どうしの力が強いので、相互作用のない気体の模型は目安にとどまり、ずれはその力によるものと考えられます。
  ]
]

#answer("s7.3", [7.3], aim: [凝縮した気体の熱容量と圧力を計算し、押し縮めたときのふるまいを、液体と気体が共存するときとくらべて説明できること。], back: [#box[第7節]ステップ5・6、#box[第33巻]の相平衡])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$(15 slash 4) times 1.341 slash 2.612 approx 1.93$で、$C approx 1.93 N k_"B"$です。古典論の$1.5 N k_"B"$を上回ります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　ステップ5から$E = (3 slash 2)(zeta(5 slash 2) slash zeta(3 slash 2)) N_"ex" k_"B" T$で、$N_"ex" = N_"max"$なので
  $ P = 2 / 3 E / V = (zeta(5 slash 2)) / (zeta(3 slash 2)) (N_"max") / V k_"B" T = g_s zeta(5 / 2) k_"B" T ((m k_"B" T) / (2 pi ℏ^2))^(3 slash 2) $
  です。$N$も$V$も入らず、温度だけで決まります。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　温度が一定なら、押し縮めても圧力は変わりません。$N_"max"$は$V$に比例して減るので、あふれた粒子が凝縮した状態に移ります。液体と気体が共存しているとき、押し縮めても圧力（蒸気圧）が変わらず、気体が液体になっていくのと同じふるまいです（#box[第33巻]#box[第6節]）。
  ]
]
