#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(2) の山の線。鏡の面（たての線）の上で、当たる波の山（青）とはね返る波の山（橙の破線）は同じ点を通る。cosθ = 3/5、cosθr = 15/17、鏡にそった間隔 λ/sinθ = 1.25λ（λ = 1.0 cm × 0.8 で描く）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let q = 0.8
  line((0, -2.3), (0, 2.0), stroke: 2pt + c.ink)
  for k in range(14) {
    let y = -2.15 + 0.3 * k
    line((0, y), (-0.16, y - 0.14), stroke: 0.5pt + c.sub)
  }
  for k in (-1, 0, 1) {
    let y = 1.25 * k * q
    line((0, y), (2.9 * 0.8, y - 2.9 * 0.6), stroke: (paint: c.blue, thickness: 1.1pt))
    line((0, y), (2.9 * 8 / 17, y + 2.9 * 15 / 17 * 0.72), stroke: none)
  }
  for k in (-1, 0, 1) {
    let y = 1.25 * k * q
    let len = (3.2, 2.2, 1.1).at(k + 1)
    line((0, y), (len * 8 / 17, y + len * 15 / 17), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
    circle((0, y), radius: 0.06, fill: c.ink, stroke: none)
  }
  // 間隔
  line((-0.42, 0), (-0.42, 1.25 * q), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.52, 0.625 * q), anchor: "east", lab(size: 8pt)[同じ間隔])
  // 進む向き
  arr((3.6, 0.35), (3.6 - 0.6, 0.35 - 0.8), color: c.blue, w: 1.2pt)
  content((3.68, 0.3), anchor: "west", lab(size: 8pt, fill: c.blue)[当たる波が進む向き])
  arr((1.9, 1.55), (1.9 + 15 / 17, 1.55 - 8 / 17), color: c.orange, w: 1.2pt)
  content((2.86, 1.12), anchor: "west", lab(size: 8pt, fill: c.orange)[はね返った波が進む向き])
  arr((0, -2.0), (0.75, -2.0), color: c.red, w: 1.1pt)
  content((0.82, -2.0), anchor: "west", lab(size: 8pt, fill: c.red)[$V$])
})

// 図3：(3) 遠ざかる鏡。当たる光 (−3/5, −4/5)、はね返った光 (−5/13, −12/13)。光が鏡に当たった瞬間の鏡（実線）と、少しあとの鏡（破線）
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 2.5
  let mirror(x, col, dash) = line((x, -2.6), (x, 1.5), stroke: (paint: col, thickness: 2pt, dash: dash))
  mirror(0, c.ink, "solid")
  mirror(-0.5 * L, c.sub, "dashed")
  line((0, 0), (2.4, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[法線])
  arr((1.05, 1.4), (0.03, 0.04), color: c.blue, w: 1.3pt)
  content((1.12, 1.35), anchor: "west", lab(size: 8pt, fill: c.blue)[当たる光（$f$）])
  let p = (-5 / 13 * L, -12 / 13 * L)
  arr((0, 0), p, color: c.orange, w: 1.3pt)
  arc((0, 0), start: 0deg, stop: calc.atan2(3, 4), radius: 0.55, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.62, 0.26), anchor: "west", lab(size: 8pt)[$theta$])
  arc((0, 0), start: 0deg, stop: -calc.acos(-5 / 13), radius: 0.8, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.66, -0.66), anchor: "west", lab(size: 8pt)[$theta_upright(r)$])
  content((0.12, -1.75), anchor: "west", lab(size: 8pt, fill: c.orange)[はね返った光（$f_upright(r)$）])
  line((0.1, -1.75), (-0.62, -1.62), stroke: (paint: c.orange, thickness: 0.5pt))
  circle(p, radius: 0.06, fill: c.orange, stroke: none)
  arr((-0.5 * L - 0.05, 0.9), (-0.5 * L - 0.95, 0.9), color: c.red, w: 1.1pt)
  content((-0.5 * L - 1.02, 0.9), anchor: "east", lab(size: 8pt, fill: c.red)[$V$])
  content((0.12, -2.45), anchor: "west", lab(size: 8pt)[当たったときの鏡])
  content((-0.5 * L, -2.65), anchor: "north", lab(size: 8pt, fill: c.sub)[少しあとの鏡])
})

#solution([4], level: "hatten", title: [動く鏡は、光をどこへ、どんな色で返すか], display: [動く鏡は、光をどこへ、\ どんな色で返すか], aim: [鏡が止まって見える系へ移り、反射させて、もとの系へもどす計算をやりきること。同じ答えを、1つの系の中で波の山を数えて確かめること。], fuda: "29-3, 29-4, 29-7, 24-1", back: [第7節の速度の合成とドップラー効果（山の数え方）、第4節の時間の遅れ、第3節のローレンツ変換、第24巻の反射の法則])[
  #plan[
    反射の法則が使えるのは、鏡が止まっている系だけです。そこで、S→鏡の系→反射→S と、慣性系を往復します。光の向きは速度の合成で、振動数は「動く点が1 s に受ける山の数」と時間の遅れで移します。

    (2) では、どちらの波の山も、鏡の面の上ではずれないことを使います。面にそった山の間隔と、面の上の1点を1 s に通る山の数が、当たる波とはね返る波で等しいはずです。(3) は、(1) の式で $beta$ を $-beta$ に置きかえるだけですが、出てきた符号が何を表すかを、図で確かめます。
  ]
  #solve[
    法線の向き（光の来る側）に $x$ 軸をとり、光が進む向きを $x$ 成分と、鏡の面にそった成分で表します。S では、当たる光の速度の $x$ 成分は $-c cos theta$、はね返った光の $x$ 成分は $c cos theta_upright(r)$ です。鏡と一緒に動く系を S′ とし、S′ で測った量に $'$ をつけます。ローレンツ因子は $gamma = 1 \/ sqrt(1 - beta^2)$ とします。

    #strong[(1)]　まず、当たる光の向きを S′ に移します。S′ は $+x$ の向きに速さ $V$ で動くので、S から S′ へ直す速度の合成の式 $u'_x = (u_x - V) \/ (1 - V u_x \/ c^2)$ に、$u_x = -c cos theta$ と $u'_x = -c cos theta'$ を入れます。両辺を $-c$ で割ると、鏡の系での角が出ます。
    $ cos theta' = (cos theta + beta) / (1 + beta cos theta) = (3 \/ 5 + 1 \/ 3) / (1 + 1 \/ 5) = 7 / 9 $

    つぎに、振動数です。S で止まった点は、1 s に $f$ 個の山を受けます。鏡の上の点は、波が進む向きと反対の向きに、速さの成分 $V cos theta$ で動くので、波長 $c \/ f$ ごとに1つ、余分に山を受けます。S の1 s に受ける数は、合わせて次のとおりです。
    $ f + (V cos theta) / (c \/ f) = f (1 + beta cos theta) $
    S の1 s のあいだに、鏡と一緒に動く時計は $1 \/ gamma$~s しか進みません。鏡の時計の1 s に受ける数は、$gamma$ 倍になります。
    $ f' = gamma f (1 + beta cos theta) $

    S′ では鏡が止まっているので、光は、同じ角 $theta'$、同じ振動数 $f'$ ではね返ります。はね返った光の速度の $x$ 成分は $+c cos theta'$ です。

    これを S にもどします。向きには、逆向きの速度の合成 $u_x = (u'_x + V) \/ (1 + V u'_x \/ c^2)$ を使います。
    $ cos theta_upright(r) = (cos theta' + beta) / (1 + beta cos theta') = (7 \/ 9 + 1 \/ 3) / (1 + 7 \/ 27) = 15 / 17 $
    振動数は、もう1回、山を数えます。S に止まった受け手は、S′ では $-x$ の向きに、はね返った波を迎えるように動くので、受ける数は $f' (1 + beta cos theta')$ に増えます。受け手の時計で数えると、さらに $gamma$ 倍です。$f'$ の式も入れて、次のようになります。
    $ f_upright(r) = gamma f' (1 + beta cos theta') = gamma^2 f (1 + beta cos theta) (1 + beta cos theta') $
    数値では、$gamma^2 = 1 \/ (1 - 1 \/ 9) = 9 \/ 8$ です。
    $ f_upright(r) = 9 / 8 (1 + 1 / 5) (1 + 7 / 27) f = 9 / 8 times 6 / 5 times 34 / 27 f = 1.7 f $

    一般の式は、$1 + beta cos theta'$ に $cos theta'$ の式を入れて通分すると出ます。
    $ 1 + beta cos theta' = (1 + beta cos theta + beta cos theta + beta^2) / (1 + beta cos theta) = (1 + 2 beta cos theta + beta^2) / (1 + beta cos theta) $
    これを $f_upright(r)$ の式に入れると、分母の $1 + beta cos theta$ が約分されます。残った $gamma^2$ は $1 \/ (1 - beta^2)$ と書けます。
    $ f_upright(r) = f (1 + 2 beta cos theta + beta^2) / (1 - beta^2) $
    向きの式も、同じように通分すると $theta$ だけで書けます。これは (3) で使います。
    $ cos theta_upright(r) = ((1 + beta^2) cos theta + 2 beta) / (1 + 2 beta cos theta + beta^2) $

    #kotae[$cos theta_upright(r) = 15 \/ 17$、$f_upright(r) = 1.7 f$。一般には $f_upright(r) = f (1 + 2 beta cos theta + beta^2) \/ (1 - beta^2)$。]

    #strong[(2)]　S の中だけで考えます。はね返った波の山は、当たる波の山が鏡に届いたところから出ていきます。だから、鏡の面の上では、2つの波の山の位置が、いつも一致しています（図2）。

    #zu([2], fig2, [ある瞬間の波の山（(1) の数値で描いた）。当たる波の山（青の実線）と、はね返った波の山（橙の破線）は、鏡の面の上の同じ点（黒い点）でつながっている。])

    1つめの条件は、面にそった山の間隔です。波長 $c \/ f$ の波が法線から角 $theta$ で当たると、面にそった間隔は $c \/ (f sin theta)$ です。これが、はね返った波の間隔 $c \/ (f_upright(r) sin theta_upright(r))$ と等しくなります。
    $ f sin theta = f_upright(r) sin theta_upright(r) $

    2つめの条件は、鏡の上の1点が1 s に受ける山の数と、そこから出ていく山の数が等しいことです。受ける数は、(1) で求めた $f (1 + beta cos theta)$ です。出ていく波に対しては、鏡は波を追いかける向きに、速さの成分 $V cos theta_upright(r)$ で動くので、その分だけ数が減ります。
    $ f (1 + beta cos theta) = f_upright(r) (1 - beta cos theta_upright(r)) $

    (1) の数値を入れます。$sin theta = 4 \/ 5$、$sin theta_upright(r) = 8 \/ 17$ なので、1つめは、左辺が $0.80 f$、右辺が $1.7 times 8 \/ 17 f = 0.80 f$ です。2つめは、左辺が $1.2 f$、右辺が $1.7 times (1 - 5 \/ 17) f = 1.2 f$ です。どちらも合っています。

    角の関係を求めるには、1つめの式を2つめの式で割って、振動数を消します。
    $ (sin theta) / (1 + beta cos theta) = (sin theta_upright(r)) / (1 - beta cos theta_upright(r)) $
    左辺の角は、$tau = tan(theta \/ 2)$ で書き直せます。半角の公式から、次のとおりです。
    $ sin theta = (2 tau) / (1 + tau^2), quad cos theta = (1 - tau^2) / (1 + tau^2) $
    右辺も、$rho = tan(theta_upright(r) \/ 2)$ とおいて、同じ形に直します。両辺の分母と分子に $1 + tau^2$、$1 + rho^2$ をそれぞれかけ、2で割ると、次の式になります。
    $ tau / ((1 + beta) + (1 - beta) tau^2) = rho / ((1 - beta) + (1 + beta) rho^2) $
    分母をはらって $rho$ について整理すると、因数分解できます。
    $ ((1 + beta) rho - (1 - beta) tau) (tau rho - 1) = 0 $

    $tau rho = 1$ は $theta_upright(r) = 180 degree - theta$ を表します。これは、当たった光がそのまま、まっすぐ進む向きです。鏡がなくても成り立つ解なので、はね返った光は、もう一方の解です。
    $ tan theta_upright(r) / 2 = (1 - beta) / (1 + beta) tan theta / 2 $
    $cos theta = 3 \/ 5$ では $tan(theta \/ 2) = 1 \/ 2$ で、$(1 - beta) \/ (1 + beta) = 1 \/ 2$ なので、$tan(theta_upright(r) \/ 2) = 1 \/ 4$ です。$cos theta_upright(r) = (1 - 1 \/ 16) \/ (1 + 1 \/ 16) = 15 \/ 17$ となり、(1) と一致します。

    #kotae[2つの条件は $f sin theta = f_upright(r) sin theta_upright(r)$（面にそった山の間隔）と $f (1 + beta cos theta) = f_upright(r) (1 - beta cos theta_upright(r))$（1 s あたりの山の数）。\
    $tan(theta_upright(r) \/ 2) = ((1 - beta) \/ (1 + beta)) tan(theta \/ 2)$。]

    #strong[(3)]　遠ざかる鏡では、鏡の速度が $-x$ の向きになります。(1) の計算で、$beta$ を $-beta$ に置きかえれば、そのまま使えます。先に、光が鏡に追いつくことを確かめます。光の法線方向の速さは $c cos theta = 0.60 c$、鏡は $0.50 c$ なので、追いつきます。

    $beta = 1 \/ 2$、$cos theta = 3 \/ 5$ を、置きかえた式に入れます。
    $ cos theta_upright(r) &= ((1 + 1 \/ 4) times 3 \/ 5 - 1) / (1 - 3 \/ 5 + 1 \/ 4) = (-0.25) / 0.65 = -5 / 13 \
      f_upright(r) &= f (1 - 3 \/ 5 + 1 \/ 4) / (1 - 1 \/ 4) = 0.65 / 0.75 f = 13 / 15 f $

    $cos theta_upright(r)$ が負なので、はね返った光は、来た側へはもどりません。鏡の動く側へ、斜めに進みます（図3）。$sin theta_upright(r) = 12 \/ 13$ なので、面にそった成分のほうがずっと大きくなっています。

    #zu([3], fig3, [$beta = 1 \/ 2$ で遠ざかる鏡（(3) の数値で描いた）。はね返った光は左下へ進むが、鏡のほうが速く左へ動くので、光は鏡の右側に残される。点は、破線の鏡と同じ時刻の光の位置。])

    このようになる範囲を求めます。鏡に光が当たるには、$c cos theta > V$、つまり $cos theta > beta$ が要ります。はね返った光が鏡の動く側へ進むのは、$cos theta_upright(r) < 0$ のときです。向きの式で $beta$ を $-beta$ に置きかえます。
    $ cos theta_upright(r) = ((1 + beta^2) cos theta - 2 beta) / (1 - 2 beta cos theta + beta^2) $
    分母は $(1 - beta)^2$ 以上で正なので、分子が負になる条件を求めれば十分です。当たる条件と合わせると、次の範囲になります。
    $ beta < cos theta < (2 beta) / (1 + beta^2) $
    $1 + beta^2 < 2$ なので、右端はいつも $beta$ より大きく、この範囲は必ずあります。$beta = 1 \/ 2$ では $1 \/ 2 < cos theta < 4 \/ 5$ で、$3 \/ 5$ はこの中に入っています。

    この光が鏡から離れていくことを確かめます。鏡に当たる条件 $cos theta > beta$ から、鏡の系の $cos theta' = (cos theta - beta) \/ (1 - beta cos theta)$ も正です。$cos theta_upright(r)$ を、S′ から S にもどす式 $(cos theta' - beta) \/ (1 - beta cos theta')$ で書き、鏡の速度 $-beta$ との差をとります。
    $ cos theta_upright(r) - (-beta) = (cos theta' - beta + beta - beta^2 cos theta') / (1 - beta cos theta') = ((1 - beta^2) cos theta') / (1 - beta cos theta') > 0 $
    光の速度の $x$ 成分は、いつも鏡より大きく、光は鏡の右側に残ります。数値では、光が左へ進む速さは $5 c \/ 13 approx 0.38 c$ で、鏡の $0.50 c$ より遅く、鏡のほうが先へ逃げていきます。

    #kotae[$cos theta_upright(r) = -5 \/ 13$、$f_upright(r) = (13 \/ 15) f$。向きは図3。\
    鏡の動く側へ進むのは $beta < cos theta < 2 beta \/ (1 + beta^2)$ のとき。光の法線方向の速さは鏡より遅いので、鏡に置いていかれる形で離れる。]
  ]
  #verify(
    unit: [$beta$、$cos theta$、$f_upright(r) \/ f$ には、どれも単位がありません。(2) の $f sin theta$ は、$c$ で割ると、面にそった1 m あたりの山の数です。],
    limit: [$beta -> 0$ とすると、$cos theta_upright(r) = cos theta$、$f_upright(r) = f$ で、ふつうの反射の法則に戻ります。$theta = 0$（正面）では $f_upright(r) = f (1 + beta)^2 \/ (1 - beta^2) = f (1 + beta) \/ (1 - beta)$ で、近づく車ではね返る電波の式と同じです。],
    number: [(3) の答えを、(2) の2つの条件で確かめます。$beta$ を $-1 \/ 2$ にして、1つめは $0.80 f$ と $(13 \/ 15)(12 \/ 13) f = 0.80 f$、2つめは $0.70 f$ と $(13 \/ 15)(1 - 5 \/ 26) f = 0.70 f$ で、どちらも合います。],
  )
  #pitfall[
    #slip([S でも反射の法則がそのまま成り立つとして、$theta_upright(r) = theta$ とする], [反射の法則は、鏡が止まっている系の法則です。動く鏡では、S で測った2つの角は等しくなりません。], [面にそった間隔の条件から $f_upright(r) = f$ となりますが、鏡の1点が受ける山の数 $1.2 f$ と、出ていく山の数 $0.80 f$ が合いません。])
    #slip([(1) で、鏡の系の振動数 $f' approx 1.3 f$ を、そのまま答えにする], [$f'$ は、鏡と一緒に動く時計で数えた振動数です。S にもどすとき、もう一度、受け手の動きと時間の遅れが影響します。], [正面（$theta = 0$）に同じ手順を使うと、倍率が $sqrt((1 + beta) \/ (1 - beta))$ となり、往復で2回かかるはずのドップラー効果が、1回しか入っていません。])
    #slip([(3) で、「はね返った光は、必ず来た側へもどる」と考え、$cos theta_upright(r) = +5 \/ 13$ と直す], [離れるかどうかは、鏡に対する動きで決まります。逃げる鏡に対しては、同じ側へ進んでいても、遅ければ離れます。], [面にそった間隔の条件では、$sin theta_upright(r)$ が同じなので気づけません。山の数の条件で、左辺 $0.70 f$ に対して右辺が約 $1.0 f$ になり、合いません。])
  ]
  #further[
    近づく鏡では、光は法線の向きへ寄せられ、振動数が上がります。向き（$tan$ の比）に現れる $(1 - beta) \/ (1 + beta)$ の逆数が、正面の振動数の比 $f_upright(r) \/ f$ です。この問題では、光を波の山の列として扱いました。第30巻第6節「光子とコンプトン散乱」では、光を粒として扱い、ぶつかった光の振動数が変わる、もう1つのしくみを見ます。
  ]
]
