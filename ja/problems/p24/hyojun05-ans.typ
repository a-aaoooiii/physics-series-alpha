#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：I(x)/I0 = 4[1 + cos(k̄x) cos(Δk x/2)]。もどるまでの縞は約980本だが、見やすいように 24 本で描く。
// 横軸の 1 目盛りは X = λ1λ2/Δλ = 0.579 mm を 7.2 cm とする
#let fig-beat = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 7.2
  let sy = 0.33
  let xm = 1.28
  let n = 24
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (xm * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 8 * sy + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((xm * sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 8 * sy + 0.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$I(x)$])
  for (v, t) in ((4, [$4 I_0$]), (8, [$8 I_0$])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: st)
    content((-0.14, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0, 4 * sy), (xm * sx, 4 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  curve(t => (t * sx, sy * 4 * (1 + calc.cos(2 * calc.pi * n * t) * calc.cos(calc.pi * t))), 0, xm, n: 1100, stroke: (paint: c.blue, thickness: 0.8pt))
  for s in (1, -1) {
    curve(t => (t * sx, sy * 4 * (1 + s * calc.abs(calc.cos(calc.pi * t)))), 0, xm, n: 200, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  }
  for (v, t) in ((0.5, [0.29 mm\ （消える）]), (1, [0.58 mm\ （もどる）])) {
    line((v * sx, 0), (v * sx, 8 * sy + 0.25), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, w: 2cm, t))
  }
})

#solution([5], level: "hyojun", title: [2本の黄色い線と、消えてまた現れる縞], aim: [2つの波長の縞を強度で足し、うなりと同じ形から、縞が消える道のりの差を読むこと。近い波長を分けるのに何が要るかを、道具によらない言葉で言うこと。], fuda: "24-4, 24-6, 9-7", back: [第4節の2つの光の強度、第6節の回折格子の分解能、第9巻第7節のうなり])[
  #plan[
    それぞれの線は、自分の波長で縞を作ります。まず1本の線の縞の式を書き、2本の線の強度を足します。$cos k_1 x + cos k_2 x$ は、角振動数の近い2つの振動を重ねたうなりと同じ形です。時刻のかわりに、道のりの差 $x$ について「うなり」が起こると見れば、縞が消える間隔が読めます。
  ]
  #solve[
    #strong[(1)]　2本の線の光は、角振動数が違います。電場を足して2乗すると、2本の線の電場をかけた項が出ますが、この項は、角振動数の差で時間とともに速く振動します。その振動数は、$f = c \/ lambda$ の差で約 $5 times 10^11$~Hz です。目や測定器は、もっとずっと長い時間の平均を見るので、この項は平均されて0になります。残るのは、それぞれの線の強度の和です。

    1本の線だけなら、同じ角振動数の、強度 $I_0$ の光が2つ重なっています。位相の差は、道のりの差による $k_1 x$ なので、強度は次のとおりです。
    $ I_0 + I_0 + 2 sqrt(I_0 dot I_0) cos k_1 x = 2 I_0 (1 + cos k_1 x) $
    もう1本の線では、$k_1$ が $k_2$ に変わるだけです。2つを足すと
    $ I(x) = 4 I_0 + 2 I_0 (cos k_1 x + cos k_2 x) $
    です。ここで、$k_1 = overline(k) + Delta k \/ 2$、$k_2 = overline(k) - Delta k \/ 2$ と書きます。加法定理で2つの $cos$ を開いて足すと、$sin$ の積の項が打ち消し合い
    $ cos k_1 x + cos k_2 x = 2 cos(overline(k) x) cos((Delta k thin x) / 2) $
    です。これを入れると、示す式になります。
    #kotae[角振動数の違う光の干渉の項は、時間の平均で0になるので、強度で足せる。$2 I_0 (1 + cos k_1 x) + 2 I_0 (1 + cos k_2 x)$ を加法定理でまとめると、示す式になる。]

    #strong[(2)]　$overline(k)$ は $Delta k$ よりずっと大きいので、$cos(overline(k) x)$ は速く変わり、細かい縞を作ります。$cos(Delta k thin x \/ 2)$ はゆっくり変わり、細かい縞の振れ幅を決めます。強度は、$4 I_0$ を中心に $4 I_0 abs(cos(Delta k thin x \/ 2))$ の幅で上下します。

    縞が消えるのは、振れ幅が0になる $Delta k thin x \/ 2 = pi \/ 2$、つまり $x = pi \/ Delta k$ のときです。$Delta k$ を波長で書くと
    $ Delta k = 2 pi (1 / lambda_1 - 1 / lambda_2) = (2 pi (lambda_2 - lambda_1)) / (lambda_1 lambda_2) = (2 pi Delta lambda) / (lambda_1 lambda_2) $
    なので、縞がはじめて消える道のりの差は次のとおりです。
    $ x = (lambda_1 lambda_2) / (2 Delta lambda) = (3.473 times 10^5) / (2 times 0.6) approx 2.89 times 10^5 "nm" approx 0.29 "mm" $

    縞の振れ幅がもとの大きさにもどるのは、$cos$ の大きさがまた1になるとき、つまり $Delta k thin x \/ 2 = pi$ のときです。消えるときのちょうど2倍で、$x = lambda_1 lambda_2 \/ Delta lambda approx 0.58$~mm です。$cos$ の値は $-1$ ですが、変わるのは明暗の位置だけで、縞のはっきりさは同じです。およその形は図1のとおりです。
    #kotae[はじめて消えるのは $lambda_1 lambda_2 \/ (2 Delta lambda) approx 0.29$~mm、もとのようにはっきりするのは $lambda_1 lambda_2 \/ Delta lambda approx 0.58$~mm（図1）。]

    #strong[(3)]　明るい縞は、$overline(k) x$ が $2 pi$ 進むごとに1本現れます。道のりの差にすると $2 pi \/ overline(k)$ で、ほぼ2本の線のまん中の波長 $lambda approx 589.3$~nm です。0.58 mm までに数える本数は、次のとおりです。
    $ (lambda_1 lambda_2 \/ Delta lambda) / lambda approx lambda / (Delta lambda) = 589.3 / 0.6 approx 980 $
    #kotae[およそ 980 本（$lambda \/ Delta lambda$）。]

    #strong[(4)]　$d sin theta = m lambda$ の向きでは、となりどうしのすき間から来る光の道のりの差は $m lambda$ です。両端のすき間のあいだには間隔が $N - 1$ 個あるので、両端の光の道のりの差は $(N - 1) m lambda$ です。$N$ が大きいので、ほぼ $m N lambda$ です。見分けるのに必要な $m N = lambda \/ Delta lambda$ を入れると
    $ m N lambda = lambda^2 / (Delta lambda) approx 0.58 "mm" $
    で、(2) で縞がもとにもどる道のりの差と同じです。

    理由は、波の数を数えるとわかります。道のりの差 $x$ の中に入る波の数は、2本の線で $x \/ lambda_1$ と $x \/ lambda_2$ です。その差は
    $ x / lambda_1 - x / lambda_2 = (x thin Delta lambda) / (lambda_1 lambda_2) $
    で、$x = lambda_1 lambda_2 \/ Delta lambda$ のとき、ちょうど1になります。

    2本の線は波長がよく似ているので、短い道のりでは、ほとんど同じようにふるまいます。(2) の縞は、波の数の差が0.5で消え、1でもとにもどります。

    格子では、$lambda_1$ の明るい線の向きを見ます。$lambda_1$ の光は、どのすき間からも同じ位相で届きます。$lambda_2$ の光は、すき間ごとに位相が少しずつずれ、端から端までで波の数が1つ、つまり $2 pi$ ずれます。0から $2 pi$ まで同じ間隔で並んだ位相の光は、全部足すと打ち消し合います。$lambda_1$ がいちばん明るい向きで $lambda_2$ が暗いので、2本を見分けられます。道のりの差を、遠まわりで作っても、すき間を並べて作っても、必要な長さは同じです。
    #kotae[両端の道のりの差は約 $m N lambda = lambda^2 \/ Delta lambda approx 0.58$~mm で、(2) と同じ。どちらも、2本の線で、波の数がちょうど1つ食いちがう長さだから。]
  ]
  #zu([1], fig-beat, [重ねた光の強度のおよその形。細かい縞（青）の振れ幅が、ゆっくり変わる（橙の破線）。もどるまでの縞は約 980 本あるが、見やすいように24本に減らして描いた。])
  #verify(
    unit: [$lambda_1 lambda_2 \/ Delta lambda$ は nm² ÷ nm で nm、$lambda \/ Delta lambda$ は nm ÷ nm で単位のない数です。長さと本数になっています。],
    limit: [$Delta lambda -> 0$ では、縞が消える $x$ は限りなく大きくなります。$cos(Delta k thin x \/ 2) -> 1$ で、$I(x) = 4 I_0 (1 + cos k x)$ となり、1つの波長だけの、いつまでも消えない縞です。],
    number: [$x = 2.894 times 10^5$~nm の中の波の数は、$lambda_1$ で約 491.3、$lambda_2$ で約 490.8 です。差がちょうど 0.5 なので、一方の線の明るい縞に、もう一方の暗い縞が重なり、縞が消えます。],
  )
  #pitfall[
    #slip([$cos(Delta k thin x \/ 2)$ が1周期変わるまで、もどらないとする], [縞のはっきりさを決めるのは、$cos$ の大きさ（絶対値）です。値が $-1$ でも、縞は同じようにはっきりします。], [もどるのが約 1.16 mm になります。消えるのは 0.29 mm なので、その4倍です。消えた2倍のところで波の数の差がちょうど1になり、2本の縞がまた重なることを確かめると、気づけます。])
    #slip([2本の線の光も、電場で足してから2乗する], [角振動数の違う光の干渉の項は、平均すると0です。], [$x = 0$ で、4つの光の電場がすべてそろうことになり、強度が $16 I_0$ と出ます。正しくは、1本の線で $4 I_0$、2本で $8 I_0$ です。])
  ]
  #further[
    線が2本ではなく、いろいろな波長の光がまざっていても、強度を $x$ の関数として記録し、その縞をフーリエ変換すれば、どの波長の光がどれだけ入っているかがわかります。この方法は、赤外線の光を波長ごとに分ける装置に使われています。
  ]
]
