#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：k = √3 の切り口（管にまっすぐな断面から 60° 傾く）。同じ細い流れを、まっすぐな口（緑）と斜めの口（青）で受ける
#let fig-k05a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = calc.sqrt(3)
  let (x0, x1) = (0.15, 0.95)
  // 細い流れ
  rect((-3.4, x0), (3.4, x1), fill: c.orange-l, stroke: none)
  for x in (x0, x1) { line((-3.4, x), (3.4, x), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed")) }
  arr((-3.2, 0.55), (-2.2, 0.55), color: c.orange, w: 1.4pt)
  content((-2.1, 0.55), anchor: "west", lab(fill: c.orange)[$bold(v)$])
  // まっすぐな口
  line((-1.0, -0.55), (-1.0, 1.65), stroke: (paint: c.green, thickness: 0.8pt))
  line((-1.0, x0), (-1.0, x1), stroke: (paint: c.green, thickness: 2.6pt))
  content((-1.0, 1.72), anchor: "south", lab(fill: c.green)[まっすぐな口])
  // 斜めの口
  line((-0.55 * k, -0.55), (1.65 * k, 1.65), stroke: (paint: c.blue, thickness: 0.8pt))
  line((x0 * k, x0), (x1 * k, x1), stroke: (paint: c.blue, thickness: 2.6pt))
  content((1.65 * k + 0.08, 1.65), anchor: "west", lab(fill: c.blue)[斜めの口（$k = sqrt(3)$）])
  // 法線と速度（切り口の中央の点）
  let M = (0.55 * k, 0.55)
  arr(M, (M.at(0) + 1.5, M.at(1)), color: c.orange, w: 1.4pt)
  arr(M, (M.at(0) + 1.5 * calc.cos(60deg), M.at(1) - 1.5 * calc.sin(60deg)), color: c.ink, w: 1.2pt)
  content((M.at(0) + 1.5 * calc.cos(60deg) + 0.08, M.at(1) - 1.5 * calc.sin(60deg)), anchor: "west", lab[$hat(bold(n))$])
  arc((M.at(0) + 0.85, M.at(1)), start: 0deg, stop: -60deg, radius: 0.85, stroke: (paint: c.sub, thickness: 0.7pt))
  content((M.at(0) + 0.78, 0.07), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$60 degree$])
  content((M.at(0) + 1.55, M.at(1) + 0.02), anchor: "west", lab(fill: c.orange)[$bold(v)$])
})

#solution([5], level: "kihon", title: [斜めに切った管の口], aim: [傾いた面を2つのパラメータで表し、外積1つから、面積と流束の両方を求めること。面積と流束の違いを、面に垂直な成分で説明できること。], fuda: "15-5", back: [第5節の面要素 $|bold(r)_u times bold(r)_v| dif u dif v$ と、流束の式])[
  #plan[$bold(r)$ を $s$ と $phi$ で偏微分して、外積を作ります。面積には外積の大きさを、流束には外積そのものと $bold(v)$ の内積を使います。$bold(v)$ は $z$ 成分しかもたないので、流束に現れるのは外積の $z$ 成分だけです。]
  #solve[
    #strong[(1)]　まず、$bold(r) = (s cos phi, thin s sin phi, thin k s cos phi)$ を、$s$ と $phi$ で偏微分します。
    $ bold(r)_s &= (cos phi, thin sin phi, thin k cos phi) \
      bold(r)_phi &= (-s sin phi, thin s cos phi, thin -k s sin phi) $
    外積を、成分ごとに計算します。
    - $x$ 成分：$sin phi dot (-k s sin phi) - k cos phi dot s cos phi = -k s (sin^2 phi + cos^2 phi) = -k s$
    - $y$ 成分：$k cos phi dot (-s sin phi) - cos phi dot (-k s sin phi) = 0$
    - $z$ 成分：$cos phi dot s cos phi - sin phi dot (-s sin phi) = s$
    まとめると $bold(r)_s times bold(r)_phi = (-k s, 0, s)$ で、大きさは $s sqrt(1 + k^2)$ です。切り口の面積は、これを積分して次のようになります。
    $ integral_0^(2 pi) integral_0^a s sqrt(1 + k^2) dif s dif phi = 2 pi sqrt(1 + k^2) dot a^2 / 2 = pi a^2 sqrt(1 + k^2) $

    楕円で確かめます。切り口は、$y$ 方向には傾いていないので、$y$ 方向の半径は $a$ のままです。$x$ 方向では、中心から $x = a$ まで行くあいだに $z$ が $k a$ だけ増えるので、半径は $sqrt(a^2 + (k a)^2) = a sqrt(1 + k^2)$ です。楕円の面積の公式から $pi dot a dot a sqrt(1 + k^2)$ となり、一致します。
    #kotae[$bold(r)_s times bold(r)_phi = (-k s, 0, s)$、面積は $pi a^2 sqrt(1 + k^2)$。]

    #strong[(2)]　外積 $(-k s, 0, s)$ の $z$ 成分は正なので、下流側を向いていて、そのまま使えます。$bold(v)$ は $z$ 成分しかもたないので
    $ bold(v) dot (bold(r)_s times bold(r)_phi) = v_0 (1 - s^2 / a^2) s $
    で、$k$ が消えます。これを積分します。
    $ integral_0^(2 pi) integral_0^a v_0 (s - s^3 / a^2) dif s dif phi = 2 pi v_0 (a^2 / 2 - a^2 / 4) = (pi a^2 v_0) / 2 $
    #kotae[$pi a^2 v_0 \/ 2$。$k$ によらない。]

    #strong[(3)]　$k = sqrt(3)$ では $sqrt(1 + k^2) = 2$ なので、面積はまっすぐ切った口 $pi a^2$ の2倍です。

    いっぽう、切り口の法線は、外積を大きさで割った
    $ hat(bold(n)) = 1 / sqrt(1 + k^2) (-k, 0, 1) $
    です。面に垂直な速度の成分は、$bold(v) dot hat(bold(n)) = abs(bold(v)) \/ sqrt(1 + k^2)$ で、$k = sqrt(3)$ なら、どの点でも速さの半分です。面積が2倍になっても、面を通り抜ける速さが半分になるので、出る水の量は変わりません（図2）。

    ほかの $k$ でも、面積には $sqrt(1 + k^2)$ がかかり、垂直な成分は $sqrt(1 + k^2)$ で割られるので、いつも打ち消し合います。同じ細い流れを、まっすぐな口で受けても、斜めの口で受けても、通る水は同じだということです。
    #kotae[面積は2倍。面に垂直な速度の成分が半分になり、面積の増え方とちょうど打ち消し合うから。]

    #zu([2], fig-k05a, [同じ細い流れ（橙）を、まっすぐな口（緑の太線）と斜めの口（青の太線）で受ける。斜めの口は長さが2倍で、$bold(v)$ と法線のなす角は $60 degree$。])
  ]
  #verify(
    unit: [面積は $a^2$ の m²、流束は $a^2 v_0$ の $"m"^2 dot "m/s" = "m"^3\/"s"$ で、1秒あたりの体積になっています。],
    limit: [$k = 0$ では、まっすぐ切った口です。面積は円の $pi a^2$ に戻り、$bold(r)_s times bold(r)_phi = (0, 0, s)$ も平面の円の面要素 $s dif s dif phi$ に戻ります。],
    other: [まっすぐな断面と斜めの切り口、そのあいだの管の壁で囲まれた部分を考えます。$bold(v)$ の $z$ 成分は $z$ によらないので、$op("div") bold(v) = 0$ です。壁では流れが0なので、入る量と出る量は等しく、流束が $k$ によらないことが、ガウスの定理からもわかります。],
  )
  #pitfall[
    - 切り口の面積を、$dif S = s dif s dif phi$ として求める→$pi a^2$ になります。$s dif s dif phi$ は、切り口を $z$ 軸の向きから見た影の面積です。→$k$ を大きくして長く斜めに切っても、面積が変わらないことになるので、気づけます。
    - 流束を「速さ $times$ 切り口の面積」で求める→面に平行な成分まで数えています。→$pi a^2 v_0 sqrt(1 + k^2) \/ 2$ となり、$k = sqrt(3)$ では2倍の水が出ます。管の中を来る水より多くなってしまうので、気づけます。
  ]
  #further[切り口が平面でなくても、$bold(r) = (s cos phi, thin s sin phi, thin f(s, phi))$ と書ける口なら、外積の $z$ 成分はいつも $s$ です。だから、どんな形に切っても、出る水の量は同じになります。平均の速さは $(pi a^2 v_0 \/ 2) \/ (pi a^2) = v_0 \/ 2$ で、軸の上の速さの半分です。この速さの分布がなぜできるかは、第59巻第9節「粘性流の解」で扱います。]
]
