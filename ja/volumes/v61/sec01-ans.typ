#import "/template/physics.typ": *

#ans-chapter([第1節　力学系])

#answer("s1.1", [1.1], aim: [1~次元の力学系の固定点を求めて安定性を判定し、1#sym.wj;次の近似で決まらない場合は流れの向きで判定できること。], back: [#box[第1節]ステップ3〜5の流れの向きと安定性])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x - x^3 = x (1 - x)(1 + x) = 0$から、固定点は$x = 0, 1, -1$です。$f'(x) = 1 - 3 x^2$なので、$f'(0) = 1 > 0$で不安定、$f'(plus.minus 1) = -2 < 0$で安定です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$0 < x < 1$では$f > 0$で右へ動くので、$x(0) = 0.1$からは$x = 1$に近づきます。$x < -1$では$f = x (1 - x^2) > 0$（$x < 0$かつ$1 - x^2 < 0$）で右へ動くので、$x(0) = -2$からは$x = -1$に近づきます。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　$x > 0$では$x^3 > 0$で右へ、$x < 0$では左へ動くので、どちら側からも$x = 0$から離れます。固定点は不安定です。ただし、ずれのふえ方は指数関数ではありません。解は$x(t) = x_0 slash sqrt(1 - 2 x_0^2 t)$で、はじめはゆっくり離れ、$t = 1 slash (2 x_0^2)$で無限大になります。
  ]
]

#answer("s1.2", [1.2], aim: [2#sym.wj;階の運動方程式を1#sym.wj;階の連立方程式に書きかえ、保存量のまわりの展開から固定点のまわりの軌道の形を読み、軌道が交わらないことを解の一意性から説明できること。], back: [#box[第1節]ステップ6・7のエネルギーと軌道])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$dot(x) = v$、$dot(v) = x - x^3$です。固定点は$v = 0$、$x - x^3 = 0$の点で、$(0, 0)$、$(1, 0)$、$(-1, 0)$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$dif E slash upright(d) t = v dot(v) - x dot(x) + x^3 dot(x) = v (x - x^3) - x v + x^3 v = 0$です。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(3)]　原点$(0, 0)$のまわりでは、$x^4$の項を落として$E approx (v^2 - x^2) slash 2$です。軌道は双曲線に近く、固定点は不安定です。

  $(plus.minus 1, 0)$のまわりでは、$x = plus.minus 1 + xi$とおくと
  $ -x^2 / 2 + x^4 / 4 = -1 / 4 + xi^2 + dots, quad E approx -1 / 4 + v^2 / 2 + xi^2 $
  なので、軌道は楕円に近く、固定点のまわりを回ります。

  全体で見ると、#h(1.2pt)$-1 slash 4 < E < 0$の軌道は$(1, 0)$か$(-1, 0)$のどちらか一方のまわりを回り、$E > 0$の軌道は2~つをまとめて囲んで回ります。

  そのあいだの$E = 0$の曲線が、原点の鞍点を通るセパラトリクスです。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(4)]　$E(0, 0) = 0$なので、$E = 0$の曲線は原点を通り、原点の近くでは$v = plus.minus x$の2~本の直線に近い形です。けれども、原点は動かない状態（固定点）で、それだけで1~つの軌道です。原点の近くでは$dot.double(x) approx x$なので、$E = 0$の曲線の上を原点へ向かう状態は、ずれが$ee^(-t)$のように小さくなり、有限の時間では原点に着きません。原点から出ていく状態も、どこまでさかのぼっても原点にはいません。原点に入る軌道、原点から出る軌道、原点という別々の軌道が、原点の近くに集まって見えるだけで、1~つの点から2~つの解が出ているのではないので、解の一意性と矛盾しません（#box[第14巻第3節]の振り子のセパラトリクスと同じです）。
  ]
]

#answer("s1.3", [1.3], aim: [ロジスティック成長の解を確かめ、ふえるのにかかる時間を求められること。], back: [#box[第1節]の#study-ref("read-1")[解説例「ロジスティック成長の解」]])[
  #block(width:100%,sticky:true,breakable:false)[
  #strong[(1)]　$x = K slash (1 + a ee^(-r t))$（$a = K slash x_0 - 1$）とおくと、$x(0) = K slash (1 + a) = x_0$です。微分すると
  $ dot(x) = (K a r ee^(-r t)) / (1 + a ee^(-r t))^2 = r x (a ee^(-r t)) / (1 + a ee^(-r t)) = r x (1 - x / K) $
  です（$1 - x slash K = a ee^(-r t) slash (1 + a ee^(-r t))$を使いました）。
  ]

  #block(width:100%,sticky:true,breakable:false)[
  #strong[(2)]　$a = 1000 slash 10 - 1 = 99$です。$x = 500$になるのは$1 + 99 ee^(-r t) = 2$、つまり$ee^(-r t) = 1 slash 99$のときで、$t = (ln 99) slash 0.50$~年$approx 9.2$~年後です。

  くらべてみましょう。10匹から$ee^(r t)$の形でずっとふえ続けたとすると、500匹になるのは$(ln 50) slash 0.50$~年$approx 7.8$~年後です。

  ロジスティック成長では、$K$に近づくにつれてふえ方がにぶるので、そのぶん長くかかります。
  ]
]
