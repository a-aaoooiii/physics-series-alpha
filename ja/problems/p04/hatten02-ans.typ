#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：L = 54 m、V = 12 m/s、θ0 = 90°。Q の道の式（P の道までの距離を 54h とする）
//   u = 15 m/s（k = V/u = 0.8）：X = 27{(1 − h^0.2)/0.2 − (1 − h^1.8)/1.8}
//   u = 12 m/s（k = 1）：X = 27{−ln h − (1 − h²)/2}
// 2 s ごとの Q の位置（検算で確かめた値）を点で示し、P と結ぶ
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.088
  let st = (paint: c.sub, thickness: 0.5pt)
  // P の道（y = 0）
  line((-3 * u, 0), (138 * u, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((138 * u + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[P の道])
  let X1(h) = 27 * ((1 - calc.pow(h, 0.2)) / 0.2 - (1 - calc.pow(h, 1.8)) / 1.8)
  let X2(h) = 27 * (-calc.ln(h) - (1 - h * h) / 2)
  // h を等比に刻んで曲線を描く
  let hs1 = range(121).map(i => calc.pow(10, -14 * calc.pow(i / 120, 2)))
  line(..hs1.map(h => (X1(h) * u, -54 * h * u)), stroke: (paint: c.orange, thickness: 1.5pt))
  let hs2 = range(121).map(i => calc.pow(10, -1.72 * i / 120))
  line(..hs2.map(h => (X2(h) * u, -54 * h * u)), stroke: (paint: c.green, thickness: 1.3pt, dash: "dashed"))
  // 2 s ごとの視線
  let q1 = ((0, -54.0), (7.74, -25.44), (30.75, -6.96), (60.02, -0.94))
  for (i, p) in q1.enumerate() {
    line((p.at(0) * u, p.at(1) * u), (24 * i * u, 0), stroke: (paint: c.orange, thickness: 0.5pt))
    circle((p.at(0) * u, p.at(1) * u), radius: 0.055, fill: c.orange, stroke: none)
  }
  let q2 = ((5.92, -31.03), (22.95, -14.51), (45.35, -6.15), (69.06, -2.54), (93.01, -1.05))
  for (i, p) in q2.enumerate() {
    line((p.at(0) * u, p.at(1) * u), (24 * (i + 1) * u, 0), stroke: (paint: c.green, thickness: 0.5pt))
    circle((p.at(0) * u, p.at(1) * u), radius: 0.055, fill: c.green, stroke: none)
  }
  for (i, tx) in ([$0$~s], [$2$~s], [$4$~s], [$6$~s], [$8$~s], [$10$~s]).enumerate() {
    circle((24 * i * u, 0), radius: 0.06, fill: c.blue, stroke: none)
    content((24 * i * u, 0.12), anchor: "south", lab(size: 8pt, fill: c.blue, tx))
  }
  content((-0.15, -27 * u), anchor: "east", lab(size: 8pt, fill: c.sub)[$54$~m])
  content((0.12, -54 * u), anchor: "west", lab(size: 8pt)[Q の出発点])
  content((16 * u, -31 * u), anchor: "west", lab(size: 8.5pt, fill: c.green)[$u = 12$~m/s（破線）])
  line((15.5 * u, -29.8 * u), (12.6 * u, -22.6 * u), stroke: (paint: c.green, thickness: 0.4pt))
  content((55 * u, -14 * u), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$u = 15$~m/s（実線）：10 s で追いつく])
  line((54.5 * u, -13.2 * u), (41 * u, -4.1 * u), stroke: (paint: c.orange, thickness: 0.4pt))
})

#solution([2], level: "hatten", title: [いつも相手を向いて追う], aim: [軌道の式を求めずに、長さと成分の変わる速さを内積で書き、じゃまな角が消える組み合わせを自分で見つけて、答えの時間だけを取り出すこと。], fuda: "4-1, 4-2, 4-4, 1-5", back: [第4節の内積の微分、第2節のある向きの成分、第1節の単位ベクトル、第1巻第5節の微積分の基本定理])[
  #plan[
    Q の道は曲線で、その式を求めるのは大変です。求めたいのは時間だけなので、2つの点を結ぶ矢印 $bold(s)$ に注目します。$bold(s)$ の変わる速さは、P の速度と Q の速度の差です。

    長さ $ell$ と成分 $q$ の変わる速さには、どちらも、時間とともに変わる角 $theta$ が入ります。そこで、2つを組み合わせて $theta$ を消します。残るのは定数だけなので、そのまま積分できます。

    追いつく・追いつかないは、組み合わせた量と $ell$ の大小の関係（不等式）から決めます。
  ]
  #solve[
    #strong[(1)]　$bold(s)$ は（P の位置）−（Q の位置）なので、変わる速さは P の速度と Q の速度の差です。P の速度は $V hat(bold(e))$ です。Q は $bold(s)$ の向きに速さ $u$ で進むので、$bold(s)$ と同じ向きの単位ベクトル $hat(bold(s)) = bold(s) \/ ell$ を使うと、速度は $u hat(bold(s))$ です。したがって、次の式が成り立ちます。
    $ (dif bold(s)) / (dif t) = V hat(bold(e)) - u hat(bold(s)) $

    長さの変わる速さを求めるために、$ell^2 = bold(s) dot bold(s)$ の両辺を時刻で微分します。内積の微分も、ふつうの積の微分と同じ決まりなので
    $ 2 ell (dif ell) / (dif t) = 2 bold(s) dot (dif bold(s)) / (dif t) quad "より" quad (dif ell) / (dif t) = hat(bold(s)) dot (V hat(bold(e)) - u hat(bold(s))) $
    です。右の式では、両辺を $2 ell$ で割り、$bold(s) \/ ell$ を $hat(bold(s))$ と書きました。$hat(bold(s))$ も $hat(bold(e))$ も単位ベクトルなので、$hat(bold(s)) dot hat(bold(e)) = cos theta$、$hat(bold(s)) dot hat(bold(s)) = 1$ です。かっこを外すと
    $ (dif ell) / (dif t) = V cos theta - u $
    です。P が遠ざかる分 $V cos theta$ から、Q が近づく分 $u$ を引いた形です。

    成分は $q = bold(s) dot hat(bold(e))$ です。$hat(bold(e))$ は時間がたっても変わらないので、$bold(s)$ だけを微分すれば、次のようになります。
    $ (dif q) / (dif t) = (V hat(bold(e)) - u hat(bold(s))) dot hat(bold(e)) = V - u cos theta $

    #kotae[$dif ell \/ upright(d) t = V cos theta - u$、$dif q \/ upright(d) t = V - u cos theta$。]

    #strong[(2)]　$theta$ は時間とともに変わるので、1つの式だけでは積分できません。$cos theta$ の係数は、$dif ell \/ upright(d) t$ では $V$、$dif q \/ upright(d) t$ では $-u$ です。そこで、1つ目を $u$ 倍、2つ目を $V$ 倍して足すと、$cos theta$ が消えます。
    $ u (dif ell) / (dif t) + V (dif q) / (dif t) = u V cos theta - u^2 + V^2 - u V cos theta = -(u^2 - V^2) $

    右辺は定数です。$w = u ell + V q$ とおくと、$w$ は一定の割合で減ります。$q = ell cos theta$ なので、$t = 0$ での値は $u L + V L cos theta_0$ です。0から $t$ まで積分すると、次のようになります。
    $ w(t) = L (u + V cos theta_0) - (u^2 - V^2) t $

    この $w$ と $ell$ の関係を調べます。$w = ell (u + V cos theta)$ で、$cos theta$ は $-1$ と1のあいだにあるので
    $ (u - V) ell <= w <= (u + V) ell $
    です。$u > V$ なので、左の $u - V$ も正です。$w$ が0になる時刻を $T$ とすると、$w(T) = 0$ から次のようになります。
    $ T = (L (u + V cos theta_0)) / (u^2 - V^2) $

    $T$ より前には $w > 0$ です。右側の不等式から $ell >= w \/ \(u + V\) > 0$ なので、まだ追いついていません。いっぽう、左側の不等式から $ell <= w \/ \(u - V\)$ です。$t$ が $T$ に近づくと右辺は0に近づくので、$ell$ も0に近づき、時刻 $T$ に追いつきます。

    数値を入れます。$cos 90 degree = 0$ なので
    $ T = (54 times 15) / (15^2 - 12^2) = 810 / 81 = 10 "s" $
    です。道のりは、速さがどちらも一定なので、P が $12 times 10 = 120$~m、Q が $15 times 10 = 150$~m です。Q の道は図2の実線です。

    #zu([2], fig2, [$L = 54$~m、$V = 12$~m/s、$theta_0 = 90 degree$ のときの Q の道。細い線は、2 s ごとの Q と P を結ぶ矢印 $bold(s)$ の位置。$u = 15$~m/s（実線）では 10 s 後に、120 m 先で追いつく。$u = 12$~m/s（破線）では、P の後ろを 27 m に近い間隔でついていくようになる。])

    #kotae[$T = L (u + V cos theta_0) \/ \(u^2 - V^2\)$。$t < T$ では $ell >= w \/ \(u + V\) > 0$、$t -> T$ では $ell <= w \/ \(u - V\) -> 0$。\ 数値では $T = 10$~s、P は 120 m、Q は 150 m 進む。]

    #strong[(3)]　$u = V$ では、(2) で作った式の右辺が0になり、$w = V (ell + q)$ は変わりません。$theta_0 = 90 degree$ なので、はじめの値は $V L$ です。両辺を $V$ で割って $q = ell cos theta$ を入れると、いつも
    $ ell (1 + cos theta) = L $
    です。$1 + cos theta$ は2以下なので
    $ ell = L / (1 + cos theta) >= L / 2 $
    です。長さは $L \/ 2$ より短くならないので、Q は P に追いつけません。

    次に、近づく値を調べます。(1) から
    $ (dif ell) / (dif t) = -V (1 - cos theta) <= 0 $
    なので、$ell$ は増えることがありません。増えることがなく、$L \/ 2$ より小さくもならない量は、$L \/ 2$ 以上のある値に近づきます。その値を $ell_oo$ とします。

    $ell_oo$ が $L \/ 2$ より大きいとすると、おかしなことが起こります。上の関係から $cos theta = L \/ ell - 1$ なので
    $ (dif ell) / (dif t) = -V (2 - L / ell) $
    です。$ell$ はいつも $ell_oo$ 以上なので、かっこの中は、正の定数 $k = 2 - L \/ ell_oo$ 以上です。すると $ell$ は、1秒あたり $V k$ 以上の割合で減り続け、いつかは $ell_oo$ より小さくなってしまいます。これは $ell >= ell_oo$ と合いません。

    したがって $ell_oo = L \/ 2$ です。このとき $cos theta$ は1に、つまり $theta$ は0に近づきます。Q は、P の真後ろを、間隔 $L \/ 2$ でついていくようになります（図2の破線）。

    #kotae[いつも $ell (1 + cos theta) = L$ なので $ell >= L \/ 2$ で、追いつけない。$ell$ は $L \/ 2$ に近づく（$ell > L \/ 2$ のあいだは減り続けるから）。]
  ]
  #verify(
    unit: [$L (u + V cos theta_0)$ は m × m/s = m²/s、$u^2 - V^2$ は m²/s² です。割ると s になり、時間です。$w = u ell + V q$ の2つの項も、どちらも m²/s でそろっています。],
    limit: [P がまっすぐ逃げる $theta_0 = 0$ では $T = L \/ \(u - V\)$、向かってくる $theta_0 = 180 degree$ では $T = L \/ \(u + V\)$ で、直線の上の追いかけっこの答えに戻ります。$V = 0$（止まった相手）なら、角によらず $T = L \/ u$ です。],
    number: [(2) で Q の出発点から追いついた点までの直線の距離は $sqrt(120^2 + 54^2) approx 132$~m です。Q の道のり 150 m はこれより長く、曲がった道を通ったことと合います。],
  )
  #pitfall[
    - 縮む速さをいつも $u - V$ とする誤り：$54 \/ 3 = 18$~s になります。$u - V$ になるのは、P がまっすぐ逃げる $theta = 0$ のときだけです。はじめは $theta = 90 degree$ で、縮む速さが 15 m/s であることを (1) の式で確かめると気づけます。
    - 2つの点が出会う場所へ、Q がまっすぐ進むとする誤り：直角三角形の式 $15^2 t^2 = 12^2 t^2 + 54^2$ から 6 s となり、短すぎます。これは、P の行く先を見こして進むときの時間です。問題の Q は、はじめ、P の道と直角の向きへ出発します。直角三角形の斜辺の向きではないことで気づけます。
    - (3) で「$ell$ は減り続けるから、いつかは0になる」とする誤り：減り続けても、0に着くとは限りません。$ell (1 + cos theta) = L$ に $ell < L \/ 2$ を入れると、$cos theta$ が1をこえてしまうことで気づけます。
  ]
  #further[
    1辺 $L$ の正方形のかどから、4人がいっせいに、同じ速さ $u$ でとなりの人を追うと、4人は正方形を作ったまま近づきます。追う相手の速度は、いつも $bold(s)$ と直交するので $dif ell \/ upright(d) t = -u$ で、出会うまでの時間は $L \/ u$ です。
  ]
]
