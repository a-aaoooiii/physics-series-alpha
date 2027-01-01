#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：外・部屋・箱の温度（平均からのずれ）。8 cos、4 cos(−60°)、2 cos(−120°)
#let fig-house = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.235, 0.18)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.15, 0), (37.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -9 * sy), (0, 10 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((37.5 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（h）])
  content((0, 10 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[平均からのずれ（℃）])
  for k in (-8, -4, 4, 8) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for k in (12, 24, 36) {
    line((k * sx, 0.06), (k * sx, -9 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((k * sx, -9 * sy - 0.05), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  let w = 360deg / 24
  curve(t => (t * sx, 8 * calc.cos(w * t) * sy), 0, 36, n: 140, stroke: (paint: c.orange, thickness: 1.3pt))
  curve(t => (t * sx, 4 * calc.cos(w * t - 60deg) * sy), 0, 36, n: 140, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (t * sx, 2 * calc.cos(w * t - 120deg) * sy), 0, 36, n: 140, stroke: (paint: c.green, thickness: 1.4pt, dash: "dashed"))
  // 山の位置
  for (t, h, col) in ((24, 8, c.orange), (28, 4, c.blue), (32, 2, c.green)) {
    circle((t * sx, h * sy), radius: 0.05, fill: col, stroke: none)
    line((t * sx, h * sy), (t * sx, 9.4 * sy), stroke: (paint: col, thickness: 0.5pt, dash: "dotted"))
  }
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3)
  line((24 * sx, 9.4 * sy), (28 * sx, 9.4 * sy), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  line((28 * sx, 9.4 * sy), (32 * sx, 9.4 * sy), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((26 * sx, 9.4 * sy + 0.06), anchor: "south", lab(size: 8pt)[4 h])
  content((30 * sx, 9.4 * sy + 0.06), anchor: "south", lab(size: 8pt)[4 h])
  content((3.2 * sx, 6.6 * sy), anchor: "west", lab(fill: c.orange)[外])
  content((7.3 * sx, 3.4 * sy), anchor: "west", lab(fill: c.blue)[部屋])
  content((21.2 * sx, -2.2 * sy), anchor: "north-west", lab(fill: c.green)[箱])
})

#solution([4], level: "hyojun", title: [家は、外の気温を遅れて追いかける], aim: [1階線形の方程式を複素表示で解き、振れ幅の縮みと遅れが1つの角で決まることを使って、縮み方から遅れを読むこと。], fuda: "3-4, 3-7", back: [第4節の周期的に変わる力で押す例題、第7節の複素表示（微分は $-ii omega$ をかけること）])[
  #plan[
    複素表示では、時刻の微分が $-ii omega$ をかけることに変わるので、微分方程式が複素振幅の1次方程式になります。答えの $1 \/ (1 - ii omega tau)$ を極形式に直すと、絶対値が縮み方、偏角が遅れです。

    分母の $1 - ii omega tau$ を、複素平面で、底辺が1、高さが $omega tau$ の直角三角形として見ると、縮みも遅れも、その1つの角 $phi$ で書けます。(2) は、縮みから $phi$ を逆に求めます。
  ]
  #solve[
    #strong[(1)]　平均からのずれを $u = T - T_"av"$、$u_"out" = T_"out" - T_"av"$ と書きます。$T_"av"$ は定数なので $u' = T'$ で、温度差は $T_"out" - T = u_"out" - u$ です。もとの式の両辺に $tau$ をかけると
    $ tau u' = u_"out" - u quad "つまり" quad tau u' + u = u_"out" $
    です。$u = op("Re") [A upright(e)^(-ii omega t)]$ を微分すると、複素振幅は $-ii omega A$ になるので、複素振幅どうしを比べると、示したい式になります。
    $ (-ii omega tau + 1) A = A_"out" quad "より" quad A = A_"out" / (1 - ii omega tau) $

    次に、分母を極形式にします。$1 - ii omega tau$ は、実部が1、虚部が $-omega tau$ の複素数です。$tan phi = omega tau$ とすると、絶対値は
    $ sqrt(1 + omega^2 tau^2) = sqrt(1 + tan^2 phi) = 1 / (cos phi) $
    で、偏角は $-phi$ です。つまり $1 - ii omega tau = (1 \/ cos phi) upright(e)^(-ii phi)$ なので、$A = A_"out" cos phi upright(e)^(ii phi)$ となります。

    $T_"out" - T_"av" = 8.0 cos omega t$ から、$A_"out" = 8.0$（正の実数）です。複素表示では、$A$ の絶対値が振れ幅、偏角が位相の遅れなので、振れ幅は $A_"out" cos phi$、遅れは $phi$ です。
    #kotae[$A = A_"out" \/ (1 - ii omega tau) = A_"out" cos phi upright(e)^(ii phi)$。振れ幅は $cos phi$ 倍、遅れは $phi$。]

    #strong[(2)]　振れ幅が $8.0$~℃ から 4.0 ℃ に縮んだので、$cos phi = 1 \/ 2$、$phi = pi \/ 3$（60°）です。$tau$ がわからなくても、縮み方だけから遅れの角が決まります。

    1周期の 360° が 24 h にあたるので、60° は 24 h の $1 \/ 6$ の 4.0 h です。これが、部屋の山が外の山から遅れる時間です。また、$omega tau = tan 60 degree = sqrt(3)$ から、$tau$ が決まります。
    $ tau = sqrt(3) / omega = sqrt(3) / (2 pi) times 24 = 0.276 times 24 approx 6.6 "h" $
    #kotae[4.0 時間後。$tau approx 6.6$~h。]

    #strong[(3)]　箱の中の温度のずれの複素振幅を $A_"box"$ とします。箱は部屋の温度を同じ $tau$ で追いかけるので、(1) の「外」を「部屋」に、「部屋」を「箱」に読みかえて
    $ A_"box" = A / (1 - ii omega tau) = A cos phi upright(e)^(ii phi) = A_"out" cos^2 phi upright(e)^(2 ii phi) $
    です。振れ幅は $8.0 times (1 \/ 2)^2 = 2.0$~℃、遅れの角は $2 phi = 120 degree$ で、時間にすると 8.0 h です。複素数の積では、絶対値はかけ算、偏角は足し算になります。1段ごとに「縮みはかけ算、遅れは足し算」で重なるのは、このためです（図1）。

    複素表示のかけ算で計算できないのは、力と速度の積のような、「時刻とともに振動する量どうし」の積です。知りたいのは、実部をとったあとの、実際の量どうしの積です。かけてから実部をとると、それとは違う値になります。

    ここで求めているのは、温度どうしの積ではなく、箱の温度そのものです。$1 \/ (1 - ii omega tau)$ は温度ではなく、時刻によらない定数で、これをかけることは、方程式 $tau u'_"box" + u_"box" = u$ を複素振幅で解くことにあたります。実部は、最後に $A_"box" upright(e)^(-ii omega t)$ から1回とるだけなので、実部をとる順番の問題は起こりません。
    #kotae[振れ幅は 2.0 ℃、遅れは 8.0 h。かけたのは振動どうしではなく、振動と、時刻によらない複素数の定数。]

    #strong[(4)]　周期が7倍になると、角振動数は $1 \/ 7$ になるので、$omega tau = sqrt(3) \/ 7 = 0.247$ です。振れ幅の比は
    $ cos phi = 1 / sqrt(1 + (sqrt(3) \/ 7)^2) = 1 / sqrt(1 + 3 \/ 49) = 7 / sqrt(52) approx 0.97 $
    です。遅れの角は $phi = arctan (sqrt(3) \/ 7) = 0.243$~rad です。1周期の7日、つまり 168 h が $2 pi$ にあたるので、遅れの時間は次のようになります。
    $ phi / omega = 0.243 times 168 / (2 pi) approx 6.5 "h" $

    $omega tau$ が1よりずっと小さいときは、$tan phi approx phi$ なので、$phi approx omega tau$ です。遅れの時間は $phi \/ omega approx tau$ になります。ゆっくりした変化なら、部屋の温度は外の気温とほとんど同じだけ変わり、時間 $tau$ だけ遅れて追いかけます。
    #kotae[振れ幅は約 0.97 倍、遅れは約 6.5 h。$omega tau$ が小さいと $phi approx omega tau$ なので、遅れは $phi \/ omega approx tau$。]
  ]
  #zu([1], fig-house, [外の気温（橙）、部屋の温度（青）、箱の中の温度（緑の破線）の、平均からのずれ。1段ごとに振れ幅が半分になり、山が 4 h ずつ遅れる。])
  #verify(
    unit: [$omega tau$ は（rad/h）×（h）で、単位のない数です。$1$ と足せて、$tan phi$ と等しいとおけます。遅れの時間 $phi \/ omega$ は、rad を rad/h で割って h です。],
    limit: [$tau -> 0$（壁がないのと同じ）では $phi -> 0$、$cos phi -> 1$ で、部屋は外とまったく同じ温度になります。$tau -> infinity$（断熱が完全）では $cos phi -> 0$ で、部屋の温度は平均のまま変わりません。],
    number: [(2) で、外がいちばん暑い $t = 0$ の部屋の温度のずれは、$4.0 cos (-60 degree) = 2.0$~℃ です。温度差 $8.0 - 2.0 = 6.0$~℃ を $tau = 6.62$~h で割ると 0.91 ℃/h です。一方、$4.0 cos (omega t - 60 degree)$ を微分した $4.0 omega sin 60 degree$ も $0.91$~℃/h で、もとの式の両辺が一致します。],
  )
  #pitfall[
    - (1) で、$1 - ii omega tau$ の偏角が負なので「部屋のほうが早く暑くなる」と読む誤りです。$1 - ii omega tau$ は分母にあり、割り算では偏角の符号が逆になるので、$A$ の偏角は $+phi$ です。偏角が正なら、遅れています。追いかけるほうの部屋が、これから来る暑さを先に知るはずがない、と考えれば気づけます。
    - (3) で、振れ幅を「1段で 4.0 ℃ 縮むから、2段で 8.0 ℃ 縮んで0」と引き算で考える誤りです。1段ごとに決まるのは、減る量ではなく、比 $cos phi$ です。引き算だと、部屋の温度が 4.0 ℃ の振れ幅で変わっているのに、箱の中がまったく変わらないことになります。温度差があるかぎり箱の温度も変わるはずなので、気づけます。
  ]
  #further[
    速い変化ほど強く縮み、ゆっくりした変化はそのまま通ります。外の気温に、1日の変化と7日の変化が混ざっていても、線形の方程式なので、別々に計算して足せば部屋の温度が出ます。いろいろな振動数の混ざった入力への応えを、このように振動数ごとに考える方法は、第10巻第11節「線形応答」で広げます。
  ]
]
