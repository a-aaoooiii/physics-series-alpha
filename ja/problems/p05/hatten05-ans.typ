#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：3つの角の区別（途中の時刻。M = 3m、β = 90° のとき θ = 30°（時計回り）、φ = 60°）。単位は R = 2.0 cm、G が原点
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.0
  let ph = 60deg
  let th = 30deg
  let cx = -R / 4 * calc.cos(ph)
  let cy = -R / 4 * calc.sin(ph)
  let man = (0.75 * R * calc.cos(ph), 0.75 * R * calc.sin(ph))
  let mark = (cx + R * calc.cos(-th), cy + R * calc.sin(-th))
  circle((cx, cy), radius: R, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  // 基準の向き（はじめの印の向き）
  line((cx, cy), (cx + 2.75, cy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((cx + 2.8, cy), anchor: "west", lab(size: 8pt, fill: c.sub)[はじめに人がいた向き])
  // 印の向き、人の向き
  line((cx, cy), mark, stroke: (paint: c.red, thickness: 0.8pt))
  line((cx, cy), man, stroke: (paint: c.blue, thickness: 0.8pt))
  circle((cx, cy), radius: 0.05, fill: c.ink, stroke: none)
  content((cx - 0.08, cy - 0.05), anchor: "north-east", lab(size: 8pt)[円板の中心])
  circle((0, 0), radius: 0.06, fill: c.purple, stroke: none)
  content((-0.1, 0.08), anchor: "south-east", lab(size: 8pt, fill: c.purple)[G])
  circle(man, radius: 0.1, fill: c.blue, stroke: none)
  content((man.at(0) + 0.12, man.at(1) + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.blue)[人])
  circle(mark, radius: 0.07, fill: c.red, stroke: none)
  content((mark.at(0) + 0.12, mark.at(1) - 0.04), anchor: "north-west", lab(size: 8pt, fill: c.red)[印])
  // 角
  arc((cx, cy), start: 0deg, stop: ph, radius: 0.95, anchor: "origin", stroke: (paint: c.blue, thickness: 0.9pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  content((cx + 1.13 * calc.cos(27deg), cy + 1.13 * calc.sin(27deg)), lab(size: 8.5pt, fill: c.blue)[$phi$])
  arc((cx, cy), start: 0deg, stop: -th, radius: 1.15, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  content((cx + 1.36 * calc.cos(-15deg), cy + 1.36 * calc.sin(-15deg)), lab(size: 8.5pt, fill: c.red)[$theta$])
  arc((cx, cy), start: -th, stop: ph, radius: 1.62, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
  content((cx + 1.8 * calc.cos(18deg), cy + 1.8 * calc.sin(18deg)), lab(size: 8.5pt, fill: c.green)[$beta$])
})

// 図3：M = 3m で1周したときの道すじ。G が原点、R = 2.0 cm
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.4
  let b = R / 4
  let a = 3 * R / 4
  let e = 240deg
  let c0 = (-b, 0)
  let c1 = (-b * calc.cos(e), -b * calc.sin(e))
  let m0 = (a, 0)
  let m1 = (a * calc.cos(e), a * calc.sin(e))
  // 円板（はじめ・あと）
  circle(c0, radius: R, fill: none, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  circle(c1, radius: R, fill: none, stroke: (paint: c.ink, thickness: 0.9pt))
  content((c0.at(0) - R * calc.cos(20deg) - 0.08, c0.at(1) + R * calc.sin(20deg)), anchor: "east", lab(size: 8pt, fill: c.sub)[はじめの円板])
  content((c1.at(0) + R * calc.cos(25deg) + 0.08, c1.at(1) + R * calc.sin(25deg)), anchor: "west", lab(size: 8pt)[1周したあとの円板])
  // 道すじ
  arc((0, 0), start: 0deg, stop: e, radius: a, anchor: "origin", stroke: (paint: c.blue, thickness: 1.3pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  arc((0, 0), start: 180deg, stop: 180deg + e, radius: b, anchor: "origin", stroke: (paint: c.orange, thickness: 1.3pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  // G と点
  circle((0, 0), radius: 0.05, fill: c.purple, stroke: none)
  content((0.07, -0.03), anchor: "north-west", lab(size: 8pt, fill: c.purple)[G])
  circle(m0, radius: 0.09, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  circle(m1, radius: 0.09, fill: c.blue, stroke: none)
  circle(c0, radius: 0.07, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  circle(c1, radius: 0.07, fill: c.orange, stroke: none)
  line((m0.at(0) + 0.12, m0.at(1) - 0.05), (3.1, -0.55), stroke: (paint: c.sub, thickness: 0.4pt))
  content((3.15, -0.55), anchor: "west", lab(size: 8pt, fill: c.blue)[はじめの人])
  line((m1.at(0) - 0.12, m1.at(1) - 0.05), (-2.75, -2.05), stroke: (paint: c.sub, thickness: 0.4pt))
  content((-2.8, -2.05), anchor: "east", lab(size: 8pt, fill: c.blue)[1周したあとの人])
  content((-0.1, 1.58), anchor: "north", lab(size: 8pt, fill: c.blue)[人の道すじ])
  content((-0.1, -b - 0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[中心の道すじ])
})

#solution([5], level: "hatten", title: [氷の上の円板のふちを、人が1周する], aim: [内力だけで動く2つの物体を、動かない重心と、変わらない角運動量の2つから追うこと。「どこから見た角か」を区別して、式をつなぐこと。], fuda: "5-3, 5-5, 5-9, 5-10", back: [第3節の重心の運動、第5節の角運動量保存則、第9節の円板の慣性モーメント、第10節の重心運動と相対運動の分離])[
  #plan[
    氷はなめらかなので、人と円板を合わせた全体には、水平の外力がはたらきません。はじめ止まっていたので、全体の重心 G は動かず、G のまわりの角運動量は0のままです。

    人が歩くと、円板は回るだけでなく、中心の位置も動きます。そこで、角運動量を「人の分」「円板の中心が動く分」「円板が自分の中心のまわりに回る分」の3つに分けて足します。角は、氷から見たものと円板から見たものを、はじめに区別しておきます。
  ]
  #solve[
    #strong[(1)]　円板の重心は、円板の中心にあります。全体の重心 G は、人と円板の中心を結ぶ線分（長さ $R$）の上にあり、2つからの距離の比は、質量の比の逆です。G から人までの距離を $a$、G から円板の中心までの距離を $b$ とすると
    $ a = M / (M + m) R, quad b = m / (M + m) R $
    になります。氷から見て G は動かず、$a$ と $b$ も変わらないので、人は半径 $a$、円板の中心は半径 $b$ の、G を中心とする円の上を動きます。2つはいつも G をはさんで反対側にあるので、同じ角速度で回ります。

    角を、反時計回りを正として、次のように決めます（図2）。

    - $phi$：円板の中心から人への向きが、はじめの向きから回った角（氷から見る）。
    - $theta$：円板が回った角（氷から見る。印の向きが回った角と同じ）。時計回りなら負です。
    - $beta$：円板から見て、人が進んだ角。印の向きから人の向きまでの角なので、$beta = phi - theta$ です。

    #zu([2], fig2, [3つの角。$phi$ と $theta$ は、氷の上の決まった向き（点線）から測る。$beta$ は、円板の上の印から測る。この図の $theta$ は時計回りなので、負の値。])

    G のまわりの角運動量を3つに分けます。円板の分は、「円板の全質量が中心にあるとした分」と「円板の中心のまわりに回る分」の和です。円板の中心のまわりの慣性モーメントは $M R^2 \/ 2$ なので

    - 人：$m a^2 (dif phi \/ upright(d) t)$
    - 円板の中心が動く分：$M b^2 (dif phi \/ upright(d) t)$
    - 円板が中心のまわりに回る分：$(1 \/ 2) M R^2 (dif theta \/ upright(d) t)$

    です。はじめの2つをまとめます。$a$ と $b$ を入れると
    $ m a^2 + M b^2 = (m M^2 + M m^2) / (M + m)^2 R^2 = (m M) / (M + m) R^2 $
    です。人が円板を押す力と、円板が人を押す力は内力です。外力は、重力と氷が押し上げる力だけです。どちらも鉛直なので、そのトルクに鉛直な成分はありません。だから、3つの和（角運動量の鉛直な成分）は、はじめの0のままです。
    $ (m M) / (M + m) R^2 (dif phi) / (dif t) + 1 / 2 M R^2 (dif theta) / (dif t) = 0 $
    両辺を $M R^2$ で割って、はじめ（$phi = theta = 0$）から積分すると
    $ m / (M + m) phi + 1 / 2 theta = 0 $
    です。速さを途中でどう変えて歩いても、この関係は変わりません。ここに $phi = beta + theta$ を入れて、$theta$ でまとめると
    $ (m / (M + m) + 1 / 2) theta = -m / (M + m) beta $
    です。両辺に $2 (M + m)$ をかけると、左辺のかっこは $2 m + (M + m) = M + 3 m$ になるので
    $ theta = -(2 m) / (M + 3 m) beta $
    です。マイナスは、時計回りを表します。

    #kotae[円板は、人と逆向きの時計回りに $2 m beta \/ (M + 3 m)$ だけ回っている。]

    #strong[(2)]　$M = 3 m$、$beta = 360 degree$ を入れると
    $ theta = -(2 m) / (6 m) times 360 degree = -120 degree, quad phi = beta + theta = 240 degree $
    です。人は印に戻りましたが、円板は時計回りに $120 degree$ 回っています。

    道すじの半径は $a = 3 R \/ 4$、$b = R \/ 4$ です。氷から見ると、人は半径 $3 R \/ 4$、円板の中心は半径 $R \/ 4$ の円の弧に沿って、どちらも反時計回りに $240 degree$ だけ動きます（図3）。

    #zu([3], fig3, [$M = 3 m$ で1周したときの道すじ。人（青）と円板の中心（橙）は、G を中心とする円の弧を $240 degree$ ずつ動く。白い丸がはじめ、塗った丸が1周したあとの位置。])

    $240 degree$ 進んだ点は、逆向きに $120 degree$ 戻った点と同じです。円板の中心のずれは、半径 $R \/ 4$ の円の上で、$120 degree$ 離れた2点のあいだの距離です。
    $ 2 times R / 4 times sin 60 degree = sqrt(3) / 4 R approx 0.43 R $

    来た道を逆向きに歩いて1周すると、$beta$ は $360 degree$ から0に戻ります。(1) の式から、$theta$ は $beta$ だけで決まり、$beta = 0$ なら $theta = 0$、$phi = 0$ です。円板の向きも位置も、元どおりになります。

    #kotae[
      円板は時計回りに $120 degree$ 回る。中心のずれは $sqrt(3) R \/ 4 approx 0.43 R$。道すじは図3。\
      逆向きに1周すると、向きも位置も元に戻る。
    ]

    #strong[(3)]　円板の中心を軸で留めると、人は、氷から見て半径 $R$ の円の上を動きます。軸が円板を押す力は、軸の位置にはたらくので、軸のまわりのトルクは0です。だから、軸のまわりの角運動量が保存されます。円板の中心は動かないので、角運動量は2つの分だけです。
    $ m R^2 (dif phi) / (dif t) + 1 / 2 M R^2 (dif theta) / (dif t) = 0 quad "より" quad m phi + 1 / 2 M theta = 0 $
    $phi = beta + theta$ を入れて $theta$ について解き、$M = 3 m$、$beta = 360 degree$ を入れると
    $ theta = -(2 m) / (M + 2 m) beta = -2 / 5 times 360 degree = -144 degree $
    です。円板は時計回りに $144 degree$ 回り、留めないときの $120 degree$ より大きくなります。

    違いは、(1) の式の1つ目の項、つまり、人と円板の中心が G のまわりを回る分の角運動量にあります。$dif phi \/ upright(d) t$ にかかる係数は、留めないときには
    $ m a^2 + M b^2 = 9 / 16 m R^2 + 3 / 16 m R^2 = 3 / 4 m R^2 $
    でした。円板の中心が人と反対側へ動くので、人が回る円の半径が $a = 3 R \/ 4$ に縮みます。円板の中心の分を足しても、$m R^2$ には届きません。留めると、人は半径 $R$ の円を回り、係数は $m R^2$ に増えます。この大きくなった角運動量を打ち消すために、円板は大きく回ります。

    ここで保存されないのは、水平の運動量です。軸が円板を押す力は外力なので、人と円板の重心は動き、運動量の和は0のままではありません。

    ボートとの違いを考えます。まっすぐなボートの上では、ボートのずれは、人がボートの上のどこにいるかだけで決まります。元の場所に戻れば、ずれも0に戻ります。円板でも、円板の向きは、歩いた角 $beta$ だけで決まります。違うのは、円には「1周」があることです。印に戻っても、歩いた角は0ではなく $360 degree$ なので、その分だけ円板は回っています。

    内力だけでは、止まっている重心を動かすことはできません。けれども、1周する動きを使えば、内力だけで物体の向きを変えることはできます。

    #kotae[
      時計回りに $144 degree$。人の回る半径が増えた分、大きく回る。運動量は保存されない。\
      往復では歩いた分が0に戻るが、1周では元の印に戻っても、歩いた角が $360 degree$ 残る。
    ]
  ]
  #verify(
    unit: [$2 m \/ (M + 3 m)$ は質量どうしの比で、単位がありません。$theta$ は $beta$ と同じ角の単位になります。$sqrt(3) R \/ 4$ は長さです。],
    limit: [$m -> 0$（とても軽い人）では $theta -> 0$ で、円板は動きません。$m -> infinity$（とても重い人）では $theta -> -2 beta \/ 3$、$phi -> beta \/ 3$ です。このとき G は人の位置にあり、人は動かずに、円板のほうが、人のまわりを進みながら回ります。],
    number: [(2) の角運動量を、$m R^2$ を単位にして、回った角で確かめます。人の分は $(3 \/ 4)^2 times 240 degree = 135 degree$、円板の中心が動く分は $3 times (1 \/ 4)^2 times 240 degree = 45 degree$、円板が回る分は $(1 \/ 2) times 3 times (-120 degree) = -180 degree$ で、和は0です。],
  )
  #pitfall[
    - 円板の中心が動かないと思いこんで、(1) の角を $2 m beta \/ (M + 2 m)$ とする誤り：(2) は $144 degree$ になります。これは (3) の、中心を留めた場合の答えです。中心が動かなければ、人だけが動いて全体の重心が動いてしまうことで気づけます。
    - $beta$ を、氷から見た人の角 $phi$ と同じだとする誤り：(2) の答えは時計回りに $180 degree$ になります。すると、円板から見た人の角は $360 degree - (-180 degree) = 540 degree$ で、1周半になってしまいます。$phi$、$theta$、$beta$ を図にかいて確かめると、気づけます。
    - 円板の中心が G のまわりを動く分の角運動量を忘れる誤り：人の分 $m a^2 phi$ と円板が回る分だけで0になるとすると、(2) は約 $98 degree$ になります。人をとても重くした極限で、円板が回らないという答えになり、上の「極限」で確かめた $-2 beta \/ 3$ と合わないことで気づけます。
  ]
  #further[
    $M = 3 m$ なら、同じ向きに3周すると、円板は時計回りに $360 degree$ 回り、中心は G のまわりを2周するので、向きも位置も元に戻ります。落ちる猫が、何も押さずに体の向きを変えて足から着地できるのも、体の部分を順に動かして角運動量を0に保ったまま、向きだけを変えるからです。
  ]
]
