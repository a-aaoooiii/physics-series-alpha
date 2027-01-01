#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：離心率 0.6 の楕円。引力の中心 F は焦点。短半径の端 B、B′ で r = a。B から遠点を通って B′ まで（橙）が、r > a の部分。
// 掃く面積 ＝ 楕円の左半分（πab/2）＋ 三角形 F B B′（abe）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 3.0
  let e = 0.6
  let b = a * calc.sqrt(1 - e * e)
  let F = (a * e, 0)
  let pts = range(61).map(i => (a * calc.cos((90 + 3 * i) * 1deg), b * calc.sin((90 + 3 * i) * 1deg)))
  line(..pts, close: true, fill: c.orange-l, stroke: none)
  line((0, b), F, (0, -b), close: true, fill: c.blue-l, stroke: none)
  curve(u => (a * calc.cos(u * 1deg), b * calc.sin(u * 1deg)), -90, 90, n: 90, stroke: (paint: c.sub, thickness: 1.1pt, dash: "dashed"))
  curve(u => (a * calc.cos(u * 1deg), b * calc.sin(u * 1deg)), 90, 270, n: 90, stroke: (paint: c.orange, thickness: 1.8pt))
  line((-a - 0.3, 0), (a + 0.3, 0), stroke: (paint: c.sub, thickness: 0.5pt))
  line((0, b), (0, -b), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(F, (0, b), stroke: (paint: c.blue, thickness: 0.9pt))
  line(F, (0, -b), stroke: (paint: c.blue, thickness: 0.9pt))
  content((0.5 * a * e + 0.12, 0.5 * b + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$a$])
  content((0.5 * a * e + 0.12, -0.5 * b - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$a$])
  content((-0.1, 0.52 * b), anchor: "east", lab(size: 8pt, fill: c.sub)[$b$])
  content((0.5 * a * e, 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$a e$])
  circle(F, radius: 0.09, fill: c.ink, stroke: none)
  content((F.at(0) + 0.05, -0.12), anchor: "north-west", lab(size: 8pt)[星 F])
  circle((0, 0), radius: 0.04, fill: c.sub, stroke: none)
  content((-0.06, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.sub)[C])
  for (y, tx, an) in ((b, [B], "south"), (-b, [B′], "north")) {
    circle((0, y), radius: 0.06, fill: c.orange, stroke: none)
    content((0, y + if y > 0 { 0.1 } else { -0.1 }), anchor: an, lab(size: 8pt)[#tx])
  }
  circle((-a, 0), radius: 0.06, fill: c.orange, stroke: none)
  content((-a - 0.1, 0.1), anchor: "south-east", lab(size: 8pt)[遠点])
  circle((a, 0), radius: 0.05, fill: c.sub, stroke: none)
  content((a + 0.1, 0.1), anchor: "south-west", lab(size: 8pt)[近点])
  content((-1.5, 0.75), anchor: "center", lab(size: 8pt, fill: c.orange)[$r > a$])
})

#solution([3], level: "hatten", title: [中心の星が軽くなる：ゆっくりの場合と、急な場合], display: [中心の星が軽くなる：\ ゆっくりの場合と、急な場合], aim: [知っている周期から作用変数を逆に決めること。ゆっくりした変化では作用変数を、急な変化ではその瞬間の位置と運動量を、変わらないものとして使い分けること。], fuda: "14-2, 14-3, 14-8, 6-7", back: [第8節の $T = upright(d) J \/ upright(d) E$ と断熱不変量、第2節の中心力のハミルトニアン（保存される運動量を定数として入れること）、第3節の相空間の軌道、第6巻第7節のケプラーの法則と楕円の面積])[
  #plan[
    (1) は、本編とは逆向きに使います。ふつうは $J$ を積分で求めて $T = partial J \/ partial E$ で周期を出しますが、ここでは周期 $T$ がわかっているので、$T$ を $E$ で積分すれば $J_r$ が出ます。積分の定数は、$J_r$ の値がわかる特別な軌道で決めます。

    (2) は、ゆっくりした変化なので、$J_r$ と $p_phi$ が保たれることを使います。

    (3) は、一瞬の変化なので、その瞬間の位置と運動量がそのままです。新しいエネルギーの符号を調べ、$r$ の条件に直します。時間の割合は、面積速度が一定であることから、面積の割合で求めます。
  ]
  #solve[
    #strong[(1)]　極座標のハミルトニアンは
    $ H = p_r^2 / (2 m) + p_phi^2 / (2 m r^2) - alpha / r $
    です。$phi$ を含まないので $p_phi$ は一定で、定数とみてかまいません。すると、$r$ と $p_r$ の自由度1の往復運動で、$p_phi$ と $alpha$ を止めて $E$ で微分すると、$partial J_r \/ partial E$ が往復の周期です。

    $r$ は、近点から出て、遠点を通り、次に近点に戻るまでで1往復です。楕円の軌道は閉じているので、この時間は公転の周期 $T$ と同じです。$T$ の式に $a = alpha \/ (2 abs(E))$ を入れて、$E$ の式にします。
    $ T = 2 pi sqrt(m / alpha) (alpha / (2 abs(E)))^(3 \/ 2) = (2 pi alpha sqrt(m)) / (2 abs(E))^(3 \/ 2) $

    これを $E$ で積分します。$abs(E) = -E$ なので、$(2 abs(E))^(-1 \/ 2) = (-2 E)^(-1 \/ 2)$ を $E$ で微分すると、$(-2 E)^(-3 \/ 2)$ になります。したがって
    $ J_r = (2 pi alpha sqrt(m)) / sqrt(2 abs(E)) + C $
    です。$C$ は、$E$ によらない量です（$p_phi$ にはよってもかまいません）。

    $C$ を決めるには、同じ $p_phi$ の円軌道を使います。円軌道では $r$ が動かず、$p_r = 0$ なので、相空間では1点で、$J_r = 0$ です。円は $e = 0$ なので、与えられた式から $2 abs(E) p_phi^2 = m alpha^2$、つまり $sqrt(2 abs(E)) = alpha sqrt(m) \/ p_phi$ です。これを入れて、$C$ を決めます。
    $ 0 = 2 pi p_phi + C quad "より" quad C = -2 pi p_phi $

    #kotae[$J_r = 2 pi (alpha sqrt(m \/ (2 abs(E))) - p_phi)$]

    #strong[(2)]　変わらない量を2つ確かめます。$alpha$ が時刻とともに変わっても、$H$ は $phi$ を含まないので、$p_phi$ は一定です。$J_r$ は、$alpha$ の変わり方が往復の周期に比べてゆっくりなので、断熱不変量として、ほぼ保たれます。

    (1) の式を書き直すと、次の量も保たれることがわかります。
    $ alpha sqrt(m / (2 abs(E))) = J_r / (2 pi) + p_phi $
    左辺が一定なので、$alpha^2 \/ abs(E)$ が一定です。$alpha$ が $1 \/ 2$ になると、$abs(E)$ は $1 \/ 4$ になります。ほかの量は、この2つの倍率から決まります。

    - 長半径 $a = alpha \/ (2 abs(E))$ は、$(1 \/ 2) div (1 \/ 4) = 2$ 倍です。
    - 周期 $T = 2 pi sqrt(m a^3 \/ alpha)$ は、$sqrt(2^3 div (1 \/ 2)) = sqrt(16) = 4$ 倍です。
    - 離心率は、$1 - e^2 = 2 abs(E) p_phi^2 \/ (m alpha^2)$ で、$abs(E) \/ alpha^2$ も $p_phi$ も変わらないので、もとのままです。

    軌道は、形を変えずに、大きさだけが2倍になります。

    #kotae[$abs(E)$ は $1 \/ 4$ 倍、長半径は2倍、周期は4倍。離心率は変わらない（1倍）。]

    #strong[(3)]　#strong[遠ざかってしまわない条件。]　一瞬の変化では、惑星の位置と運動量は変わりません。変わるのは、ポテンシャルエネルギーだけです。その瞬間の距離を $r$ とすると、$-alpha \/ r$ が $-alpha \/ (2 r)$ になるので、新しいエネルギーは
    $ E' = E + alpha / (2 r) = -alpha / (2 a) + alpha / (2 r) = alpha / 2 (1 / r - 1 / a) $
    です。限りなく遠ざかってしまわないのは $E' < 0$ のとき、つまり $r > a$ のときです。

    距離 $r$ が長半径 $a$ と等しくなる点を探します。楕円の上の点では、2つの焦点からの距離の和が $2 a$ です。短半径の端 B、B′ は、2つの焦点から同じ距離にあるので、そこで $r = a$ です。$r > a$ なのは、B から遠点を通って B′ までの、星から遠い側の半分です（図1）。

    #zu([1], fig1, [星 F が一瞬で軽くなるとき、惑星が橙の部分（$r > a$）にいれば、束縛されたままになる。B、B′ は短半径の端で、F からの距離がちょうど $a$。塗った部分は、B から B′ まで動くあいだに、星と惑星を結ぶ線分が掃く面積。])

    #strong[時間の割合。]　角運動量が一定なので、星と惑星を結ぶ線分が掃く面積は、時間に比例します。B から遠点を通って B′ まで動くあいだに掃く面積は、図1の塗った部分で、次の2つの和です。
    - 楕円の左半分（橙）：楕円の面積 $pi a b$ の半分で、$pi a b \/ 2$
    - 三角形 F B B′（青）：底辺が $2 b$、高さが、楕円の中心 C から焦点までの $a e$ なので、$a b e$
    1周で掃く面積は $pi a b$ なので、割合は
    $ (pi a b \/ 2 + a b e) / (pi a b) = 1 / 2 + e / pi $
    です。軌道が細長いほど、遠い側にいる時間が長く、割合は大きくなります。

    #strong[円軌道の場合。]　ゆっくり軽くなると、$J_r = 0$ が保たれるので、軌道は円のままで、(2) から半径が2倍になります。急に軽くなると、円ではいつでも $r = a$ なので、$E' = 0$ です。惑星は放物線の軌道に移り、限りなく遠ざかって、戻ってきません。

    2つの違いは、$J_r$ が保たれるかどうかです。$p_phi$ は、$alpha$ がどう変わっても中心力のままなので、どちらの場合も一定です。一方、$J_r$ が保たれるのは、$alpha$ の変わり方が $r$ の往復の周期よりずっとゆっくりで、$J_r$ の増える分と減る分が、1往復ごとに打ち消し合うときだけです。一瞬の変化では打ち消し合いが起こらず、$J_r$ は保たれません。いまの場合は、$E' = 0$ になって、$r$ が往復する運動そのものがなくなります。

    #kotae[$r > a$ の部分（短半径の両端から、遠点の側の半分）。時間の割合は $1 \/ 2 + e \/ pi$。\ 円軌道では、ゆっくりなら半径2倍の円、急なら戻ってこない。$p_phi$ はどちらも一定だが、$J_r$ は往復の周期よりゆっくりなときしか保たれない。]
  ]
  #verify(
    unit: [$alpha$ の単位は J·m なので、$alpha^2 m \/ abs(E)$ の単位は J²·m²·kg ÷ J $=$ J·kg·m² です。kg·m² は J·s² と同じなので、これは (J·s)² です。平方根をとった $alpha sqrt(m \/ (2 abs(E)))$ は J·s で、作用変数や、角運動量 $p_phi$ の単位 kg·m²/s と同じです。],
    limit: [$J_r$ を離心率で書くと、$2 pi p_phi (1 \/ sqrt(1 - e^2) - 1)$ です。$e -> 0$ で0に近づき、$e -> 1$ では限りなく大きくなります。(3) の割合は、$e -> 1$ で $1 \/ 2 + 1 \/ pi approx 0.82$ です。とても細長い軌道でも、1周期の約 18% は $r < a$ の側にいて、そのときに軽くなると、戻ってきません。],
    number: [$m = alpha = 1$ の単位で $E = -0.30$、$p_phi = 0.80$ とすると、(1) の式は $J_r approx 3.085$ です。$p_r$ の式を数値で積分した値と一致します。また、$a = 1$、$e = 0.30$ の軌道で、$alpha$ を、はじめの周期の約 640 倍の時間をかけて半分にする数値計算をすると、長半径は約 2.0、離心率は約 0.30 になります。],
  )
  #pitfall[
    - (2) で、$E$ が保たれるとする誤り：$a = alpha \/ (2 abs(E))$ から、長半径が半分になってしまいます。引力が弱くなったのに、軌道が縮むのはおかしいと気づけます。$alpha$ が時刻とともに変わるので、$upright(d) E \/ upright(d) t = partial H \/ partial t$ は0ではありません。
    - (1) で、積分の定数 $C$ を忘れる誤り：円軌道でも $J_r = 2 pi p_phi$ となり、0になりません。(2) の倍率は $C$ がなくても同じになるので、そこでは気づけません。1点しかない軌道の囲む面積が0かどうかを、(1) で確かめておくと気づけます。
    - (3) の時間の割合を、軌道の長さや形の半分だから $1 \/ 2$ とする誤り：惑星は、星から遠い側ではゆっくり動きます。$e = 0.60$ なら、割合は $0.69$ です。近点と遠点での速さの違いを思い出すと気づけます。
  ]
  #further[
    ゆっくりした変化では、$alpha$ と長半径の積 $alpha a$ が一定です。太陽が年をとって、ゆっくり質量を失っていくときにも、惑星の軌道は、これと同じ割合で大きくなると考えられています（第58巻第6節「星の進化」）。また、$H = -2 pi^2 m alpha^2 \/ (J_r + 2 pi p_phi)^2$ と書くと、エネルギーは2つの作用変数の和だけで決まります（$p_phi$ に $2 pi$ をかけたものが、$phi$ の運動の作用変数です）。
  ]
]
