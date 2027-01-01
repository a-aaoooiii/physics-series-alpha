#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(3) の棒（x' = L/3）の温度。(a) 横軸 x/L、(b) 横軸 P(x)/P(L)。縦は u を QL/κ0 を単位にして描く
#let fig-temp = {
  let sy = 11.5
  let base(xl, W) = {
    import cetz.draw: *
    let st = (paint: c.sub, thickness: 0.5pt)
    line((-0.1, 0), (W + 0.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -0.1), (0, 0.195 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((0, 0.195 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$u$])
    content((W + 0.36, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
    line((-0.05, sy / 6), (0.05, sy / 6), stroke: st)
    content((-0.1, sy / 6), anchor: "east", lab(size: 8pt, fill: c.sub)[$Q L \/ (6 kappa_0)$])
  }
  let ticks(xs) = {
    import cetz.draw: *
    for (x, tx) in xs { line((x, -0.05), (x, 0.05), stroke: (paint: c.sub, thickness: 0.5pt)); content((x, -0.42), anchor: "base", lab(size: 8pt, fill: c.sub, tx)) }
  }
  let W = 3.9
  let a = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    rect((0, 0), (W / 2, 0.19 * sy), fill: c.blue-l, stroke: none)
    rect((W / 2, 0), (W, 0.19 * sy), fill: c.orange-l, stroke: none)
    base([$x$], W)
    ticks(((0, [$0$]), (W / 3, [$L \/ 3$]), (W / 2, [$L \/ 2$]), (W, [$L$])))
    line((W / 3, 0), (W / 3, sy / 6), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((W / 2, 0), (W / 2, sy / 12), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((0, 0), (W / 3, sy / 6), (W / 2, sy / 12), (W, 0), stroke: 1.4pt + c.red)
    circle((W / 2, sy / 12), radius: 0.06, fill: white, stroke: 1pt + c.red)
    circle((W / 3, sy / 6), radius: 0.06, fill: c.red, stroke: none)
  })
  let b = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    rect((0, 0), (W * 0.75, 0.19 * sy), fill: c.blue-l, stroke: none)
    rect((W * 0.75, 0), (W, 0.19 * sy), fill: c.orange-l, stroke: none)
    base([$s$], W)
    ticks(((0, [$0$]), (W / 2, [$P(L) \/ 2$]), (W, [$P(L)$])))
    line((W / 2, 0), (W / 2, sy / 6), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((0, 0), (W / 2, sy / 6), (W, 0), stroke: 1.4pt + c.red)
    circle((W * 0.75, sy / 12), radius: 0.06, fill: white, stroke: 1pt + c.red)
    circle((W / 2, sy / 6), radius: 0.06, fill: c.red, stroke: none)
  })
  grid(columns: (auto, auto), column-gutter: 14pt, row-gutter: 5pt, align: center + bottom,
    a, b, lab(size: 8pt)[(a) 横軸が $x$], lab(size: 8pt)[(b) 横軸が $s = P(x)$])
}

#solution([6], level: "hyojun", title: [場所で性質が変わる棒：$1 \/ kappa$ で測る道のり], display: [場所で性質が変わる棒：\ $1 \/ kappa$ で測る道のり], aim: [係数が場所で変わる方程式のグリーン関数を、つなぎの条件から作ること。うまい変数を選ぶと、一様な棒の問題に戻せることを読むこと。], fuda: "27-5, 15-9", back: [第5節のつなぎの条件と弦のグリーン関数、第15巻第9節のフーリエの法則])[
  #plan[
    熱源のないところでは、熱は途中で増えも減りもしないので、流れ $-kappa u'$ が一定です。一定なのは傾き $u'$ ではなく、$kappa u'$ です。そこで、左へ流れる熱と右へ流れる熱を未知数にします。温度の差は、（流れる熱）×（$P$ の差）で書けるので、つなぎの条件は、2つの未知数の連立方程式になります。
  ]
  #solve[
    #strong[(1)]　温度が時刻によらないので、どの区間でも、入る熱と出る熱は等しくなります。$x < x'$ の区間には熱源がなく、側面は断熱なので、通る熱 $-kappa u'$ はどこでも同じ、つまり $kappa u'$ は一定です。$x > x'$ でも同じです。

    左向きに流れる熱を1秒あたり $q_1$、右向きに流れる熱を $q_2$ とします。$x < x'$ では $kappa u' = q_1$、$x > x'$ では $-kappa u' = q_2$ です。$u' = q_1 \/ kappa$ を0から $x$ まで積分し、$u(0) = 0$ を使うと、$u = q_1 P(x)$ です。右側も同じように、$x$ から $L$ まで積分して $u(L) = 0$ を使います。
    $ u = q_1 P(x) quad (x <= x'), quad quad u = q_2 (P(L) - P(x)) quad (x >= x') $

    点 $x'$ でのつなぎの条件は、次の2つです。
    - 温度がつながる：$q_1 P(x') = q_2 (P(L) - P(x'))$
    - 加えた熱が左右に分かれる：$q_1 + q_2 = Q$（$kappa u'$ が、$x'$ をはさんで $Q$ だけ減る）
    1つめから $q_1 : q_2 = (P(L) - P(x')) : P(x')$ です。比の2つの数の和は $P(L)$ なので、2つめと合わせて次のようになります。
    $ q_1 = Q (P(L) - P(x')) / P(L), quad q_2 = Q (P(x')) / P(L) $
    これを上の2つの式に入れると、$u = Q G$ の形で、問題文の式が出ます。

    入れかえを調べます。$x <= x'$ の式で $x$ と $x'$ を入れかえると、$P(x') (P(L) - P(x)) \/ P(L)$ です。これは $x >= x'$ の式と同じなので、$G(x, x') = G(x', x)$ です。$kappa$ が一定なら $P(x) = x \/ kappa$ で、$x <= x'$ では $G = x (L - x') \/ (kappa L)$ です。張力 $T$ で張って両端を止めた弦の1点を押したときの形 $x (L - x') \/ (T L)$ の、$T$ を $kappa$ に変えたものになっています。
    #kotae[熱源のない区間では通る熱が一定。温度がつながり、流れの和が $Q$ になる条件から、問題文の $G$ が出る。\ $G(x, x') = G(x', x)$。$kappa$ が一定なら、弦のグリーン関数の $T$ を $kappa$ に変えた形。]

    #strong[(2)]　左半分では $P(x) = x \/ kappa_0$ です。まん中までの値と、棒全体の値を求めます。
    $ P(L / 2) = L / (2 kappa_0), quad P(L) = L / (2 kappa_0) + L / (2 dot 3 kappa_0) = (2 L) / (3 kappa_0) $
    比は $P(L \/ 2) : P(L) = 3 : 4$ です。(1) の $q_1$ と $q_2$ の式に入れます。
    $ q_1 = Q (1 - 3 / 4) = Q / 4, quad q_2 = 3 / 4 Q $
    温度は $u(L \/ 2) = q_1 P(L \/ 2) = (Q \/ 4) times L \/ (2 kappa_0)$ です。
    #kotae[左へ $1 \/ 4$、右へ $3 \/ 4$。まん中の温度は $Q L \/ (8 kappa_0)$。]

    #strong[(3)]　加えた点の温度は、(1) の式で $x = x'$ とおいたものです。
    $ u(x') = Q (P(x') (P(L) - P(x'))) / P(L) $
    $P(x')$ と $P(L) - P(x')$ は、和が $P(L)$ で一定の2つの正の数です。積がいちばん大きいのは2つが等しいとき、つまり $P(x') = P(L) \/ 2$ のときです。いまの棒では $P(L) \/ 2 = L \/ (3 kappa_0)$ です。これは左半分の終わりの値 $L \/ (2 kappa_0)$ より小さいので、$x'$ は左半分にあります。
    $ x' / kappa_0 = L / (3 kappa_0) quad "より" quad x' = L / 3 $
    そのときの温度は $Q P(L) \/ 4 = Q L \/ (6 kappa_0)$ です。棒のまん中に加えたときの $4 \/ 3$ 倍になります。
    #kotae[$x' = L \/ 3$ のとき。温度は $Q L \/ (6 kappa_0)$。]

    #strong[(4)]　$dif s \/ upright(d) x = P'(x) = 1 \/ kappa$ なので、$x$ での微分は、$s$ での微分に $1 \/ kappa$ をかけたものです。まず、$kappa$ がちょうど消えます。
    $ kappa (dif u) / (dif x) = kappa dot 1 / kappa (dif u) / (dif s) = (dif u) / (dif s) $
    次に、方程式の左辺は $-(1 \/ kappa) dif^2 u \/ upright(d) s^2$ になります。右辺のデルタ関数も、$x$ で積分して1になる山を $s$ で測り直すと $delta(x - x') = (1 \/ kappa) delta(s - s')$ です（$s' = P(x')$）。両辺に $kappa$ をかけます。
    $ -(dif^2 u) / (dif s^2) = Q delta(s - s'), quad u = 0 quad (s = 0, thin P(L)) $
    これは、長さ $P(L)$、熱伝導率1の一様な棒の方程式です。

    (3) の棒の温度は、図2 のようになります。横軸を $x$ にすると、$x = L \/ 3$ と $x = L \/ 2$ の2か所で折れます。$L \/ 3$ では、熱が加わって流れが変わるからです。$L \/ 2$ では、流れ $kappa u'$ は変わらないのに $kappa$ が3倍になるので、傾き $u'$ が3分の1になります。横軸を $s$ にすると、折れるのは熱を加えた点だけで、左右対称な三角形です。

    「$1 \/ kappa$ で測った道のり」で見ると、性質が場所で変わる棒も、一様な棒と同じです。いちばん熱くなるのは、いつもこの道のりのまん中に加えたときです。
    #kotae[$-upright(d)^2 u \/ upright(d) s^2 = Q delta(s - s')$（一様な棒の式）。\ $x$ では熱を加えた点と継ぎ目の2か所、$s$ では熱を加えた点だけで折れる。]
  ]
  #zu([2], fig-temp, [$x' = L \/ 3$ に熱を加えたときの温度。赤い点が熱を加えた点、白い点が継ぎ目。青い部分の熱伝導率は $kappa_0$、橙の部分は $3 kappa_0$。])
  #verify(
    unit: [$P$ は m を W/(m·K) で割ったもので、m²·K/W です。断面積が 1 m² なので、W の熱が通ると K の温度差になります。$Q L \/ kappa_0$ も、断面積 1 m² で割って K です。],
    limit: [右半分の熱伝導率を限りなく大きくすると、右半分はどこも 0 ℃ で、左半分だけの一様な棒になります。$P(L) = L \/ (2 kappa_0)$ なので、いちばん熱くなるのは $x' = L \/ 4$、つまり左半分のまん中に加えたときです。],
    number: [(3) では、$P(x')$ が $P(L)$ の半分なので、熱は左右に $Q \/ 2$ ずつ流れます。温度差は、左が $(Q \/ 2) times L \/ (3 kappa_0)$、右が $(Q \/ 2)(L \/ (6 kappa_0) + L \/ (6 kappa_0))$ で、どちらも $Q L \/ (6 kappa_0)$ です。],
  )
  #pitfall[
    #slip([(2) で、まん中なので熱は半分ずつ流れるとする], [両側の長さは同じでも、熱の通しやすさが3倍違います。], [まん中の温度を左から計算すると $Q L \/ (4 kappa_0)$、右から計算すると $Q L \/ (12 kappa_0)$ となり、つながりません。])
    #slip([熱伝導率の平均 $2 kappa_0$ の一様な棒とみなす], [足し合わせてよいのは $kappa$ ではなく、$1 \/ kappa$ です。], [まん中の温度は、偶然 (2) の答えと同じ $Q L \/ (8 kappa_0)$ になり、気づけません。食いちがうのは、流れの割合が半分ずつになることと、(3) の答えが $x' = L \/ 2$ になることです。])
    #slip([継ぎ目で傾き $u'$ がつながるとする], [つながるのは温度と、通る熱 $kappa u'$ です。], [図2 (a) で、$L \/ 3$ から先の傾きを変えずにのばすと、$x = 2 L \/ 3$ で 0 ℃ になり、右端の 0 ℃ と合いません。])
  ]
  #further[
    線密度が一様で、張力 $T(x)$ が場所で変わる弦のつり合いも $-(T u')' = f$ なので、$1 \/ T$ を足した道のりで同じ形になります。上の端でつるした鎖を横に押す場合は、張力が高さ $x$ に比例します。このとき道のりは $ln x$ の形になり、下の端まで測ると限りなく長くなります。
  ]
]
