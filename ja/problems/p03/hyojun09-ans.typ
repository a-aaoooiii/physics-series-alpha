#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：U/(mgℓ) と θ。kℓ = 2mg（青）、kℓ = mg/2（赤の破線）
#let fig-upot = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.042, 2.3)
  let U(q, r) = r / 2 * calc.pow(calc.sin(q * 1deg), 2) + calc.cos(q * 1deg)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-96 * sx, 0), (100 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 1.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((100 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 1.5 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$U \/ (m g ell)$])
  for (k, tx) in ((-90, [$-90 degree$]), (-60, [$-60 degree$]), (60, [$60 degree$]), (90, [$90 degree$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  for k in (-60, 60) {
    line((k * sx, 0), (k * sx, 1.25 * sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  }
  line((-60 * sx, 1.25 * sy), (60 * sx, 1.25 * sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  curve(q => (q * sx, U(q, 2) * sy), -90, 90, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(q => (q * sx, U(q, 0.5) * sy), -90, 90, n: 120, stroke: (paint: c.red, thickness: 1.4pt, dash: "dashed"))
  for k in (-60, 60) { circle((k * sx, 1.25 * sy), radius: 0.06, fill: c.blue, stroke: none) }
  circle((0, sy), radius: 0.06, fill: c.ink, stroke: none)
  content((0.1, 1.25 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$1.25$])
  content((0.1, sy - 0.12), anchor: "north-west", lab(size: 8pt)[$1$])
  content((70 * sx, 1.27 * sy), anchor: "south-west", lab(fill: c.blue)[$k ell = 2 m g$])
  content((66 * sx, 0.68 * sy), anchor: "south-west", lab(fill: c.red)[$k ell = m g \/ 2$])
})

#solution([9], level: "hyojun", title: [倒れる棒をばねで支える], aim: [1つの角で決まるポテンシャルエネルギーから、運動方程式・安定性・戻れる範囲を読むこと。「安定」にも強さの違いがあることを、周期と山の高さで比べること。], fuda: "1-10, 3-6, 3-11", back: [第1巻第10節の力学的エネルギー保存則とエネルギー図、第6節の上向きに立てた振り子、第11節の平衡点の安定性])[
  #plan[
    おもりは円の上を動くので、力を成分に分けるより、位置（角 $theta$）だけで決まるエネルギーを書くほうが早く進めます。力学的エネルギーが一定なので、時刻で微分したものは0です。そこから運動方程式が出ます。

    重力は傾きを大きくする向きに、ばねは小さくする向きにはたらきます。小さい角ではどちらが勝つかを、大きい角では $U$ のグラフの山がどこにあるかを調べます。
  ]
  #solve[
    #strong[(1)]　おもりの高さは $ell cos theta$、ばねの伸びは $ell sin theta$（右に傾くと伸び、左に傾くと縮む）なので
    $ U(theta) = 1 / 2 k ell^2 sin^2 theta + m g ell cos theta $
    です。棒とばねは軽いので、運動エネルギーはおもりの $(1 \/ 2) m (ell theta')^2$ だけです。

    力学的エネルギー $E = (1 \/ 2) m ell^2 theta'^2 + U(theta)$ は一定なので、時刻で微分すると0です。合成関数の微分から
    $ (dif E) / (dif t) = theta' (m ell^2 theta'' + k ell^2 sin theta cos theta - m g ell sin theta) = 0 $
    です。動いているあいだ（$theta' != 0$）は、かっこの中が0です。$theta'$ が0になるのは折り返す瞬間だけで、その前後でかっこの中がずっと0なので、その瞬間にも0です。$m ell^2$ で割ると
    $ theta'' = - k / m sin theta cos theta + g / ell sin theta $
    となります。$theta$ が小さいときは、1次の近似で $sin theta approx theta$、$cos theta approx 1$ とおくと、示したい式になります。
    #kotae[$U(theta) = (1 \/ 2) k ell^2 sin^2 theta + m g ell cos theta$。$E$ の微分が0であることから $theta'' = -(k \/ m - g \/ ell) theta$。]

    #strong[(2)]　$k \/ m > g \/ ell$ なら、右辺は $theta$ と逆の符号で、単振動の式です。棒は真上のまわりで小さく揺れるだけで、倒れません。$k \/ m < g \/ ell$ なら、$kappa^2 = g \/ ell - k \/ m$ として $theta'' = kappa^2 theta$ です。一般解は $C_1 upright(e)^(kappa t) + C_2 upright(e)^(-kappa t)$ なので、小さなずれは $upright(e)^(kappa t)$ で増えていきます。ちょうど $k ell = m g$ では右辺が0になり、この式からは決まりません。(3) で、$U$ の傾きから調べます。
    #kotae[条件は $k ell > m g$。角振動数は $sqrt(k \/ m - g \/ ell)$。\ $k ell < m g$ なら、ずれは $upright(e)^(kappa t)$、$kappa = sqrt(g \/ ell - k \/ m)$ で増えて倒れる。]

    #strong[(3)]　平衡点は、$U$ の傾きが0になる角です。$U$ を $theta$ で微分して、共通の $ell sin theta$ でくくると
    $ (dif U) / (dif theta) = k ell^2 sin theta cos theta - m g ell sin theta = ell sin theta (k ell cos theta - m g) $
    です。0になるのは、$theta = 0$ と $cos theta = m g \/ (k ell)$ のときです。$k ell > m g$ なら右辺は1より小さいので、$cos theta_0 = m g \/ (k ell)$ となる $theta_0$ があります。

    $0 < theta < theta_0$ では $cos theta > cos theta_0$ なので、かっこの中は正で、$U$ は増えます。$theta_0$ をこえるとかっこの中が負になり、$U$ は減ります。$theta_0$ は $U$ の山の頂上なので、不安定です。左右対称なので、$-theta_0$ も同じです。

    $k ell = m g$ なら $dif U \/ upright(d) theta = m g ell sin theta (cos theta - 1)$ で、$theta > 0$ で負、$theta < 0$ で正です。真上は $U$ の山の頂上になるので、(2) の条件に等号は入りません。

    山の高さを計算します。$m g = k ell cos theta_0$ で $m g$ を消し、$sin^2 theta_0 = (1 - cos theta_0)(1 + cos theta_0)$ を使います。
    $ U(theta_0) - U(0) & = 1 / 2 k ell^2 sin^2 theta_0 - k ell^2 cos theta_0 (1 - cos theta_0) \
      & = 1 / 2 k ell^2 (1 - cos theta_0) [(1 + cos theta_0) - 2 cos theta_0] = 1 / 2 k ell^2 (1 - cos theta_0)^2 $

    グラフは、$U \/ (m g ell)$ で描きます。$k ell = 2 m g$ では $sin^2 theta + cos theta$ で、$theta = 0$ で1、$plus.minus 60 degree$（$cos theta_0 = 1 \/ 2$）で山の 1.25、$plus.minus 90 degree$ で1です。$k ell = m g \/ 2$ では $(1 \/ 4) sin^2 theta + cos theta$ で、$theta = 0$ の1が頂上になり、$plus.minus 90 degree$ の 0.25 まで下がります（図2）。

    $k ell > m g$ のとき、角 $theta$ で静かに離すと、力学的エネルギーは $U(theta)$ です。$abs(theta) < theta_0$ なら山の高さに届かないので、谷の中を往復して、真上のまわりに戻ってきます。$abs(theta) > theta_0$ なら、山の外側なので、そのまま倒れます。
    #kotae[$cos theta_0 = m g \/ (k ell)$ で、$U$ の山の頂上（不安定）。グラフは図2。\ 戻るのは、$k ell > m g$ で、$abs(theta) < theta_0$ から離したとき。$k ell = m g \/ 2$ では、少しでも傾けると戻らない。]

    #strong[(4)]　(2) の角振動数は $omega = sqrt((g \/ ell) (k ell \/ (m g) - 1))$ と書けるので、周期は、ふつうの振り子の $2.0$~s を $sqrt(k ell \/ (m g) - 1)$ で割ったものです。また、(3) の山の高さを $m g$ で割ると $H = (1 \/ 2) [k ell \/ (m g)] ell (1 - cos theta_0)^2$ です。$H$ は、谷の底から山をこえるのに要るエネルギーを、おもりを持ち上げる高さに直したものです。
    - $k ell = 2 m g$：$cos theta_0 = 1 \/ 2$ なので、$theta_0 = 60 degree$ です。周期は、ふつうの振り子と同じ 2.0 s です。高さは $H = 1.0 times (1 \/ 2)^2 = 0.25$~m です。
    - #set par(justify: false)
      $k ell = 1.02 m g$：$cos theta_0 = 0.9804$ から $theta_0^2 approx 2 times 0.0196 = 0.0392$ で、$theta_0 approx 0.198$~rad、約 11° です。周期は $2.0 \/ 0.141 approx 14$~s です。高さは $H = 0.51 times 0.0196^2 approx 2.0 times 10^(-4)$~m、つまり 0.20 mm です。
    どちらも $k ell > m g$ を満たすので、真上は安定です。けれども $k ell = 1.02 m g$ では、周期が 14 s と長く、戻す力がとても弱いことがわかります。しかも、11° より傾くと倒れます。

    谷の深さは、おもりを 0.20 mm 持ち上げるエネルギーしかありません。25 cm 分の深さがある $k ell = 2 m g$ と違い、軽く触れただけで山を越えてしまいます。「安定」は、ごく小さなずれなら戻る、というだけの意味で、どれだけのずれに耐えるかまでは言っていないのです。
    #kotae[$k ell = 2 m g$ では 60°、2.0 s、0.25 m。\ $k ell = 1.02 m g$ では約 11°、約 14 s、約 0.20 mm。\ 戻す力が弱く、山もとても低いので、小さなきっかけで倒れる。]
  ]
  #zu([2], fig-upot, [$U(theta)$ を $m g ell$ で割ったグラフ。$k ell = 2 m g$（青）では、真上は谷の底で、$plus.minus 60 degree$ に山がある。$k ell = m g \/ 2$（赤の破線）では、真上が山の頂上になる。])
  #verify(
    unit: [$k ell$ は（N/m）× m で N、$m g$ も N なので、$k ell > m g$ は力どうしの比べです。$k \/ m$ も $g \/ ell$ も 1/s² で、引き算できます。],
    limit: [ばねをなくす（$k -> 0$）と $kappa -> sqrt(g \/ ell)$ で、支えのない上向きの振り子に戻ります。ばねがとても強いと、$cos theta_0 = m g \/ (k ell) -> 0$ で $theta_0 -> 90 degree$ になり、角振動数も $sqrt(k \/ m)$ に近づいて、重力の影響はほぼ消えます。],
    number: [$k ell = 2 m g$ の山の高さを、$U$ の値から直接引くと、$(1.25 - 1) m g ell = 0.25 m g ell$ です。$ell = 1.0$~m なら $H = 0.25$~m で、(4) と一致します。],
  )
  #pitfall[
    - ばねの伸びを $ell theta$ としたまま、大きな角まで使う誤りです。小さい角では $sin theta approx theta$ なので、(1) の運動方程式と (2) は同じ答えになり、気づけません。(3) で差が出ます。$U = (1 \/ 2) k ell^2 theta^2 + m g ell cos theta$ とすると、$k ell > m g$ では傾き $k ell^2 theta - m g ell sin theta$ が $theta > 0$ でいつも正になり、もう1つの平衡点が消えてしまいます。
    - 「$k ell > m g$ なら安定だから、どこから離しても戻る」と考える誤りです。安定かどうかは、平衡点のすぐ近くの $U$ の曲がり方だけで決まります。遠くまで戻れるかは、山の位置と高さを見ないとわかりません。$k ell = 2 m g$ でも、70° から離せば倒れます。
  ]
  #further[
    ばねを少しずつ弱くして $k ell$ を $m g$ に近づけると、両側の山が真上に近づき、谷は浅くなります。$k ell = m g$ になると、2つの山と谷が1つに重なり、真上は山の頂上に変わります。平衡点の数や安定性がこのように切りかわることは、第61巻第4節「分岐」で一般的に扱います。
  ]
]
