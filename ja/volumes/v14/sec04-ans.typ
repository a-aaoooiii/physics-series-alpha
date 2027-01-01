#import "/template/physics.typ": *

#ans-chapter([第4節　ポアソン括弧])

#block(breakable:false)[
#answer("s4.1", [4.1], aim: [ポアソン括弧を定義から計算し、正準方程式を括弧で書くこと。$q p$ の変わり方の平均から、運動エネルギーとポテンシャルエネルギーの平均の関係を導くこと。])[
  #strong[(1)]　${q^2, p^2} = (partial q^2 \/ partial q)(partial p^2 \/ partial p) - 0 = 2 q dot 2 p = 4 q p$ です。

  #strong[(2)]　${q, H} = 1 dot partial H \/ partial p = p \/ m$、${p, H} = -1 dot partial H \/ partial q = -U'(q)$ で、正準方程式と同じです。

  #strong[(3)]　$q p$ の偏微分は $partial (q p) \/ partial q = p$、$partial (q p) \/ partial p = q$ なので
  $ {q p, H} = p dot p / m - q U'(q) = p^2 / m - q U'(q) $
  です。周期運動では、1周期たつと $q p$ はもとの値に戻るので、$upright(d) (q p) \/ upright(d) t$ の1周期の平均は0です。$p^2 \/ m = 2 T$ なので、平均を $chevron.l thin chevron.r$ で書くと、$2 chevron.l T chevron.r = chevron.l q U'(q) chevron.r$ です。

  $U = (1 \/ 2) k q^2$ では $q U' = k q^2 = 2 U$ なので、$chevron.l T chevron.r = chevron.l U chevron.r$ です。
]
]

#block(breakable:false)[
#answer("s4.2", [4.2], aim: [積の規則を定義から導いてくり返し使い、ヤコビの恒等式を確かめること。])[
  #strong[(1)]　積の微分 $partial (f g) \/ partial q = f_q g + f g_q$、$partial (f g) \/ partial p = f_p g + f g_p$ を定義に入れると
  $ {f g, h} = (f_q g + f g_q) h_p - (f_p g + f g_p) h_q = (f_q h_p - f_p h_q) g + f (g_q h_p - g_p h_q) $
  で、$g$ がかかった項は ${f, h} g$、$f$ がかかった項は $f {g, h}$ です。

  #strong[(2)]　まず ${q^2, p} = {q, p} q + q {q, p} = 2 q$ です。次に
  $ {q^3, p} = {q, p} q^2 + q {q^2, p} = q^2 + q dot 2 q = 3 q^2 $
  です。

  #strong[(3)]　反対称性と積の規則から
  $ {p, q^2 p} = -{q^2 p, p} = -({q^2, p} p + q^2 {p, p}) = -2 q p $
  です（${p, p} = 0$）。

  #strong[(4)]　定義から、内側の括弧は ${g, h} = {p^2, q p} = -2 p^2$、${h, f} = {q p, q^2} = -2 q^2$ です。${f, g} = 4 q p$ は確認問題4.1(1) で求めました。3つの項は、1次の性質と反対称性から ${q^2, -2 p^2} = -8 q p$、${p^2, -2 q^2} = 2 {q^2, p^2} = 8 q p$、${q p, 4 q p} = 0$ で、和は0です。
]
]

#block(breakable:false)[
#answer("s4.3", [4.3], aim: [ポアソン括弧で保存量を確かめ、2つの保存量の括弧から、新しい保存量を作ること（ポアソンの定理）。])[
  #strong[(1)]　ステップ3の計算で $k_1 = k_2 = k$ とすると、${ell_z, H} = (k_1 - k_2) x y$ は0です。次に、$H_x = p_x^2 \/ (2 m) + (1 \/ 2) k x^2$、$H_y = p_y^2 \/ (2 m) + (1 \/ 2) k y^2$ とすると、$H = H_x + H_y$、$A = H_x - H_y$ です。$H_x$ と $H_y$ は別の変数の関数なので、${H_x, H_y} = 0$ です。したがって
  $ {A, H} = {H_x, H_x} + {H_x, H_y} - {H_y, H_x} - {H_y, H_y} = 0 $
  です。

  #strong[(2)]　$ell_z$ の偏微分は、ステップ3のとおり $(p_y, -p_x, -y, x)$（$x$、$y$、$p_x$、$p_y$ の順）です。$A$ の偏微分は $(k x, -k y, p_x \/ m, -p_y \/ m)$ なので
  $ {ell_z, A} = p_y dot p_x / m + (-p_x) dot (-p_y / m) - (-y) dot k x - x dot (-k y) = 2 ((p_x p_y) / m + k x y) $
  で、$B = p_x p_y \/ m + k x y$ です。$B$ と $H$ の偏微分を、同じ順に並べると
  $ B : (k y, k x, p_y / m, p_x / m), quad H : (k x, k y, p_x / m, p_y / m) $
  なので
  $ {B, H} = k y dot p_x / m - p_y / m dot k x + k x dot p_y / m - p_x / m dot k y = 0 $
  で、$B$ も保存量です。
]
]
