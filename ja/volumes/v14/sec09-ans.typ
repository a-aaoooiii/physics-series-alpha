#import "/template/physics.typ": *

#ans-chapter([第9節　回転の生成子])

#block(breakable:false)[
#answer("s9.1", [9.1], aim: [角運動量の成分どうしの括弧を、積の規則と基本の括弧で計算すること。ステップ4 の $L_z$ のほかの成分も、その軸のまわりの回転を生み出すことを確かめること。])[
  #strong[(1)]　$L_y = z p_x - x p_z$、$L_z = x p_y - y p_x$ です。0でない基本の括弧は、同じ文字の座標と運動量の組だけなので
  - ${z p_x, x p_y} = z p_y {p_x, x} = -z p_y$
  - ${z p_x, y p_x} = 0$、${x p_z, x p_y} = 0$
  - ${x p_z, y p_x} = y p_z {x, p_x} = y p_z$
  です。したがって
  $ {L_y, L_z} = -z p_y - 0 - 0 + y p_z = y p_z - z p_y = L_x $
  です。

  #strong[(2)]　$L_x = y p_z - z p_y$ の偏微分のうち、0でないのは
  $ (partial L_x) / (partial y) = p_z, quad (partial L_x) / (partial z) = -p_y, quad (partial L_x) / (partial p_y) = -z, quad (partial L_x) / (partial p_z) = y $
  です。生成子の定義の式で $G = L_x$ とすると
  $ delta y = -epsilon z, quad delta z = epsilon y, quad delta p_y = -epsilon p_z, quad delta p_z = epsilon p_y $
  で、$x$ と $p_x$ は変わりません。$bold(e)_x times (x, y, z) = (0, -z, y)$ を使うと、これは
  $ delta bold(r) = epsilon bold(e)_x times bold(r), quad delta bold(p) = epsilon bold(e)_x times bold(p) $
  と書けます。位置も運動量も、$x$ 軸のまわりに角 $epsilon$ だけ回ります（$y$ の向きを $z$ の向きへ回す向き）。
]
]

#block(breakable:false)[
#answer("s9.2", [9.2], aim: [ハミルトニアンとの括弧で、角運動量のどの成分が保存されるかを調べ、保存されない成分の変わり方をトルクとして読むこと。])[
  #strong[(1)]　ステップ9から、${L_z, p^2} = 0$ です。また、$L_z = x p_y - y p_x$ は $p_z$ を含まないので、${L_z, z} = -partial L_z \/ partial p_z$ は0です。したがって
  $ {L_z, H} = 1 / (2 m) {L_z, p^2} + m g {L_z, z} = 0 $
  で、$L_z$ は保存されます。鉛直な $z$ 軸のまわりに回しても、高さ $z$ も運動量の大きさも変わらず、ハミルトニアンが変わらないからです（定理「生成子と保存量」）。

  #strong[(2)]　${L_x, p^2} = 0$ は同じで、$L_x = y p_z - z p_y$ なので ${L_x, z} = -partial L_x \/ partial p_z = -y$ です。したがって
  $ {L_x, H} = m g (-y) = -m g y $
  で、0ではないので $L_x$ は保存されません。$upright(d) L_x \/ upright(d) t = -m g y$ で、重力 $(0, 0, -m g)$ の原点のまわりのトルク $bold(r) times bold(F)$ の $x$ 成分 $y F_z - z F_y = -m g y$ です。
]
]

#block(breakable:false)[
#answer("s9.3", [9.3], aim: [時刻を含む生成子が生み出す変換を読み、$H$ が変わっても $G$ が保存される場合があることを見て、その保存から等速運動を導くこと。])[
  #strong[(1)]　$partial G \/ partial p = t$、$partial G \/ partial x = -m$ なので
  $ delta x = epsilon t, quad delta p = -epsilon (-m) = epsilon m $
  です。位置を $epsilon t$ だけずらし、運動量を $epsilon m$（速度を $x$ の向きに $epsilon$）だけ変える変換です。見方の取りかえとして読むと、$-x$ の向きに速さ $epsilon$ で動く人から見た記述への取りかえ（ガリレイ変換）で、第5節の確認問題5.3 で $v = -epsilon$ としたものです。

  #strong[(2)]　${G, H} = {p t - m x, p^2 \/ (2 m)} = -m {x, p^2 \/ (2 m)} = -m dot p \/ m = -p$ で、$partial G \/ partial t = p$ なので
  $ (dif G) / (dif t) = -p + p = 0 $
  で、$G$ は保存されます。${G, H} = -p$ は0ではなく、$G$ の変換で、ハミルトニアンは $delta H = epsilon {H, G} = epsilon p$ だけ変わります（速度が変わり、運動エネルギーが変わるからです）。

  それでも $G$ が保存されるのは、$G$ が時刻をじかに含み、$partial G \/ partial t = p$ が ${G, H}$ を打ち消すからです。定理「生成子と保存量」は、時刻をじかに含まない $G$ についてのものでした。

  #strong[(3)]　$p$ も保存されるので、$x = (p t - G) \/ m$ で、物体は一定の速さ $p \/ m$ で動きます。$G$ の値は、時刻0の位置を $x_0$ として $-m x_0$ です。$G$ は、第13巻第2節ステップ6 の保存量 $P_x t - M X$ を、1つの物体で書いたものです。
]
]
