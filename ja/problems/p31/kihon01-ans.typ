#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(cρ′, J′_x) の平面。ア（青）：(cρ′)² − J′² = 9 の右の枝。イ（橙）：J′² − (cρ′)² = 9 の上の枝。ウ（緑）：45°の半直線。
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = 0.5
  let sinh(t) = (calc.exp(t) - calc.exp(-t)) / 2
  let cosh(t) = (calc.exp(t) + calc.exp(-t)) / 2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-5.6 * k, 0), (7.3 * k, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -5.4 * k), (0, 7.1 * k), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.4 * k, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$c rho'$])
  content((0, 7.2 * k), anchor: "south", lab(size: 8pt, fill: c.sub)[$J'_x$])
  for n in (-4, 4) {
    line((n * k, -0.06), (n * k, 0.06), stroke: st)
    content((n * k, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#n$])
    line((-0.06, n * k), (0.06, n * k), stroke: st)
    content((-0.12, n * k), anchor: "east", lab(size: 8pt, fill: c.sub)[$#n$])
  }
  // 45°の線（近づく先）
  line((-5.1 * k, 5.1 * k), (5.1 * k, -5.1 * k), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((-5.1 * k, -5.1 * k), (0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // ウ
  line((0, 0), (6.6 * k, 6.6 * k), stroke: (paint: c.green, thickness: 1.2pt))
  circle((0, 0), radius: 0.055, fill: white, stroke: 0.8pt + c.green)
  // ア
  line(..range(61).map(i => { let t = -1.3 + 2.72 * i / 60; (3 * cosh(t) * k, 3 * sinh(t) * k) }), stroke: (paint: c.blue, thickness: 1.5pt))
  // イ
  line(..range(61).map(i => { let t = -1.3 + 2.72 * i / 60; (3 * sinh(t) * k, 3 * cosh(t) * k) }), stroke: (paint: c.orange, thickness: 1.5pt, dash: "densely-dash-dotted"))
  let dot(p, col, full) = circle((p.at(0) * k, p.at(1) * k), radius: 0.075, fill: if full { col } else { white }, stroke: 1pt + col)
  dot((5, 4), c.blue, true); dot((3, 0), c.blue, false)
  dot((4, 5), c.orange, true); dot((0, 3), c.orange, false)
  dot((4, 4), c.green, true); dot((4 / 3, 4 / 3), c.green, false)
  content((5 * k + 0.14, 4 * k - 0.04), anchor: "west", lab(size: 8pt, fill: c.blue)[ア $(5, 4)$])
  content((3 * k + 0.13, 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$(3, 0)$])
  content((4 * k - 0.14, 5 * k + 0.1), anchor: "east", lab(size: 8pt, fill: c.orange)[イ $(4, 5)$])
  content((-0.13, 3 * k - 0.1), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$(0, 3)$])
  content((6.6 * k + 0.08, 6.6 * k), anchor: "west", lab(size: 8pt, fill: c.green)[ウ])
})

#solution([1], level: "kihon", title: [電荷だけの系、電流だけの系], aim: [$J_mu J^mu$ の符号だけから、電流を消せるか、電荷密度を消せるかを言い当て、その型を作れる電荷の集まりを見分けること。], fuda: "31-1, 29-6", back: [第31巻第1節の4元電流とその変換、第29巻第6節の不変間隔])[
  #plan[$J_mu J^mu = -(c rho)^2 + J_x^2$ は、どの慣性系でも同じ値です。だから、とりうる点は、この値を一定にする曲線の上に限られます。曲線のどこまでを動くかは、$beta$ を $1$ と $-1$ に近づけて調べます。(3) では、$rho$ と $J_x$ を電荷の種類ごとの和で書き、絶対値の大きさを比べます。]
  #solve[
    #strong[(1)]　下つき添字にすると、時間成分だけ符号が変わります（$J_0 = -c rho$）。だから
    $ J_mu J^mu = -(c rho)^2 + J_x^2 $
    です。単位を $10^4 space "A"^2\/"m"^4$ として、アでは $-25 + 16$ で $-9$、イでは $-16 + 25$ で9、ウでは $-16 + 16$ で0です。

    $beta = 0.80$ では $gamma = 1 \/ sqrt(1 - 0.64) = 5 \/ 3$ です。アを変換すると
    $ c rho' = 5 / 3 (5 - 0.80 times 4) = 5 / 3 times 1.8 = 3, quad J'_x = 5 / 3 (4 - 0.80 times 5) = 0 $
    で、電流が消えます。イでは、2つの式の5と4が入れかわるので $(0, 3)$ となり、電荷密度が消えます。ウでは、2つの成分がどちらも $(5 \/ 3)(4 - 0.80 times 4) = 4 \/ 3$ です。
    #kotae[ア：$-9$、$(3, 0)$。イ：$9$、$(0, 3)$。ウ：$0$、$(4 \/ 3, 4 \/ 3)$。]

    #strong[(2)]　どの S′ でも $J_mu J^mu$ は同じなので、点は次の線の上にあります。
    $ "ア：" quad & (c rho')^2 - J'_x^2 = 9 \
      "イ：" quad & J'_x^2 - (c rho')^2 = 9 \
      "ウ：" quad & (c rho')^2 = J'_x^2 $
    アとイは双曲線、ウは $45 degree$ の直線です。

    次に、線のどの部分を動くかを調べます。アでは $c rho' = gamma (5 - 4 beta)$ で、$abs(beta) < 1$ ならかっこの中は正なので、$c rho' > 0$ の枝だけです。$J'_x = gamma (4 - 5 beta)$ は、$beta$ を1に近づけると、かっこの中が $-1$ に近づき、$gamma$ が限りなく大きくなるので、いくらでも小さく（負で大きく）なります。$beta$ を $-1$ に近づけると、いくらでも大きくなります。途中の値もすべてとるので、枝の全体を動きます。

    イは、アの2つの成分を入れかえたものなので、$J'_x > 0$ の枝の全体です。電荷密度 $c rho'$ は正にも負にもなります。

    ウでは、2つの成分がどちらも
    $ 4 gamma (1 - beta) = 4 sqrt((1 - beta) / (1 + beta)) $
    です（$gamma = 1 \/ sqrt((1 - beta)(1 + beta))$ を使いました）。この値は、$beta$ が1に近いと0に近づき、$-1$ に近いと限りなく大きくなります。だから、原点を除く、右上への半直線です。
    #zu([1], fig-k01, [とりうる点の全体。塗った丸は S での値、白い丸は $beta = 0.80$ の S′ での値（原点の白い丸は、ウが原点を含まない印）。破線は $45 degree$ の線。])
    #kotae[ア：双曲線 $(c rho')^2 - J'_x^2 = 9$ の右の枝。イ：$J'_x^2 - (c rho')^2 = 9$ の上の枝。\ ウ：原点から右上へのびる $45 degree$ の半直線（原点を除く）。図1。]

    #strong[(3)]　速度 $u_k$ で動く電荷の密度を $rho_k > 0$ とすると、全体では $c rho = c sum_k rho_k$、$J_x = sum_k rho_k u_k$ です。和の絶対値は、絶対値の和をこえません。また、どの電荷でも $abs(u_k) < c$ です。そこで
    $ abs(J_x) = abs(sum_k rho_k u_k) <= sum_k rho_k abs(u_k) < c sum_k rho_k = c rho $
    となり、$J_mu J^mu = J_x^2 - (c rho)^2 < 0$ です。

    負の電荷だけの集まりでも、$rho$ と $J_x$ の符号が両方変わるだけなので、$abs(J_x) < c abs(rho)$ は同じです。イでは $abs(J_x) > c abs(rho)$ なので、どちらか一方の符号の電荷だけでは作れません。正と負の電荷密度が打ち消しあって $rho$ が小さくなり、電流のほうは打ち消しあわずに残っているのです。

    正の電荷の分が $(6, 4)$ なら、負の電荷の分は $(4 - 6, 5 - 4) = (-2, 1)$ です。同じ速度 $u$ で動く電荷では $J_x = rho u$ なので
    $ u / c = J_x / (c rho) = 1 / (-2) = -0.50 $
    で、$-x$ の向きに $0.50 c$ です。負の電荷が $-x$ の向きに動くので、電流は $+x$ の向きになります。
    #kotae[$abs(J_x) < c rho$ なので $J_mu J^mu < 0$。イは $abs(J_x) > c abs(rho)$ なので、正負の両方が要る。\ 負の電荷の分は $(-2, 1)$ で、$-x$ の向きに $0.50 c$。]
  ]
  #verify(
    limit: [$beta = 0$ では、もとの点に戻ります。止まった電荷 $(c rho_0, 0)$ はアの型で、電流だけの中性の導線 $(0, J_x)$ はイの型です。どちらも、はじめから軸の上にある点です。],
    number: [別の系でも、線の上にあることを確かめます。$beta = -0.60$（$gamma = 1.25$）では、アは $(9.25, 8.75)$ です。
      $ 9.25^2 - 8.75^2 = (9.25 - 8.75)(9.25 + 8.75) = 0.50 times 18 = 9 $
      なので、双曲線の上にあります。],
  )
  #pitfall[
    #slip([$J_mu J^mu$ を $(c rho)^2 + J_x^2$ とする], [下つきの $J_mu$ は、時間成分の符号が逆です。], [アの値が S では41、$beta = 0.80$ の S′ では9となり、慣性系によらない値になりません。])
    #slip([アの双曲線の、左の枝（$c rho' < 0$）も描く], [アの電荷密度は $gamma (5 - 4 beta)$ で、いつも正です。左の枝へは、$beta$ をどう変えても移れません。], [(1) の値から $c rho'$ を減らしていっても、図では3が最小です。電荷密度の符号が慣性系で変わりうるのは、イの型だけです。])
    #slip([イで $J_x \/ rho = 1.25 c$ だから、光より速い電荷があると考える], [$J_x \/ rho$ が電荷の速度になるのは、どの電荷も同じ速度で動くときだけです。], [(3) の例では、正の電荷の平均の速さは $4 c \/ 6 approx 0.67 c$、負の電荷は $0.50 c$ で、どちらも $c$ より遅いのに、和は $(4, 5)$ です。])
  ]
  #further[アで電流が消えるのは $beta = J_x \/ (c rho)$ の系です。イで電荷密度が消えるのは、その逆数の $beta = c rho \/ J_x$ の系です。2つのできごとのあいだの不変間隔の符号から、「同じ場所で起きる系」があるか、「同時に起きる系」があるかを見分けたのと、同じしくみです。]
]
