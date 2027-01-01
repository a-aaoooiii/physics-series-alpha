#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左＝位相速度と群速度（v_min を単位に）。右＝棒のまわりに止まって見える波（波長の比 1 : 4）
#let fig-both = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.45
  let sy = 1.55
  let vp(q) = calc.sqrt((q + 1 / q) / 2)
  let vg(q) = vp(q) * (1 + (q * q - 1) / (2 * (q * q + 1)))
  let us = calc.sqrt(1.25)
  line((-0.1, 0), (3.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 2.0 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.35 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$kappa$])
  content((0, 2.0 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[速さ$\/ v_"min"$])
  line((0, us * sy), (3.2 * sx, us * sy), stroke: (paint: c.ink, thickness: 0.8pt, dash: "dotted"))
  content((3.2 * sx + 0.04, us * sy), anchor: "west", lab(size: 8pt)[$U$])
  curve(q => (q * sx, vp(q) * sy), 0.142, 3.2, n: 160, stroke: (paint: c.blue, thickness: 1.2pt))
  curve(q => (q * sx, vg(q) * sy), 0.12, 2.75, n: 160, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  for q in (0.5, 2) {
    line((q * sx, 0), (q * sx, calc.max(us, vg(q)) * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    circle((q * sx, us * sy), radius: 0.06, fill: c.blue, stroke: none)
    circle((q * sx, vg(q) * sy), radius: 0.06, fill: c.orange, stroke: none)
  }
  for (q, l) in ((0.5, [$1 \/ 2$]), (1, [$1$]), (2, [$2$]), (3, [$3$])) {
    line((q * sx, -0.05), (q * sx, 0.05), stroke: st)
    content((q * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  line((-0.05, sy), (0.05, sy), stroke: st)
  content((-0.1, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  content((0.42 * sx, 1.72 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$v_"p"$])
  content((2.5 * sx, 1.78 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$v_"g"$])
  // 右：止まって見える波
  let ox = 9.3
  let y0 = 1.55
  let ls = 0.5
  let w(X) = if X < 0 { 0.13 * calc.sin(2 * calc.pi * X / ls) * calc.min(1, -X / 0.25) } else { 0.2 * calc.sin(2 * calc.pi * X / (4 * ls)) * calc.min(1, X / 0.25) }
  let pts = range(0, 401).map(i => { let X = -2.6 + 5.4 * i / 400; (ox + X, y0 + w(X)) })
  line((ox - 2.6, y0 - 0.75), ..pts, (ox + 2.8, y0 - 0.75), close: true, fill: c.blue-l, stroke: none)
  line(..pts, stroke: (paint: c.blue, thickness: 1.1pt))
  circle((ox, y0 + 0.08), radius: 0.1, fill: c.orange, stroke: none)
  arr((ox - 0.6, y0 - 0.5), (ox + 0.6, y0 - 0.5), color: c.blue, w: 1.0pt)
  content((ox + 0.7, y0 - 0.5), anchor: "west", lab(size: 8pt, fill: c.blue)[流れ])
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.28)
  line((ox - 1.625, y0 + 0.32), (ox - 1.125, y0 + 0.32), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((ox - 1.375, y0 + 0.4), anchor: "south", lab(size: 8pt)[0.86 cm])
  line((ox + 0.5, y0 + 0.36), (ox + 2.5, y0 + 0.36), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((ox + 1.5, y0 + 0.44), anchor: "south", lab(size: 8pt)[3.5 cm])
  content((ox - 1.4, y0 - 0.9), anchor: "north", lab(size: 8pt)[上流側])
  content((ox + 1.6, y0 - 0.9), anchor: "north", lab(size: 8pt)[下流側])
})

#solution([7], level: "hyojun", title: [流れの中に立つさざ波], aim: [分散関係から位相速度と群速度を求め、いちばんおそい波があることを読むこと。山が止まって見える条件（位相速度）と、波がどちら側に並ぶか（群速度）を使い分けること。], fuda: "11-4, 11-9", back: [第4節の位相速度、第9節の分散と群速度])[
  #plan[
    式の形をそろえるために、波数を $k_0$ で割った $kappa$ を使います。位相速度は $kappa + 1 \/ kappa$ で決まるので、波が短すぎても長すぎても速くなり、あいだに最小の値があります。流れの中で山が止まって見えるのは、波が流れをさかのぼる速さと、流れの速さが等しいときです。どちら側に並ぶかは、かたまりの速さ（群速度）と流れの速さの大小で決まります。
  ]
  #solve[
    #strong[(1)]　位相速度は $v_"p" = omega \/ k$ なので、分散関係の両辺を $k^2$ で割ると $v_"p"^2$ になります。これに $k = k_0 kappa$ を入れます。$k_0 = sqrt(g \/ beta)$ から、$g \/ k_0$ も $beta k_0$ も $sqrt(g beta)$ なので
    $ v_"p"^2 = g / k + beta k = g / (k_0 kappa) + beta k_0 kappa = sqrt(g beta) (1 / kappa + kappa) $
    となります。$v_"min"^2 = sqrt(4 g beta) = 2 sqrt(g beta)$ なので、$sqrt(g beta) = v_"min"^2 \/ 2$ を入れると、問題文の式になります。

    $kappa + 1 \/ kappa = (sqrt(kappa) - 1 \/ sqrt(kappa))^2 + 2$ と書けるので、この値は $kappa = 1$ のときにいちばん小さく、2です。このとき $v_"p" = v_"min"$ です。つまり、いちばんおそい波は $k = k_0$ の波で、波長は $2 pi \/ k_0 approx 6.28 \/ 364 approx 0.017$~m です。
    #kotae[波長約 1.7 cm、速さ $v_"min" approx 0.23$~m/s。これより長い波も短い波も、これより速く進む。]

    #strong[(2)]　$omega = k v_"p"$ を、積の微分で $k$ について微分します。
    $ v_"g" = (dif omega) / (dif k) = v_"p" + k (dif v_"p") / (dif k) $

    $k dif v_"p" \/ upright(d) k$ は、$k$ と $kappa$ が比例するので、$kappa dif v_"p" \/ upright(d) kappa$ と同じです。これを求めるために、(1) の式の両辺を $kappa$ で微分します。左辺は合成関数の微分で $2 v_"p" dif v_"p" \/ upright(d) kappa$ です。
    $ 2 v_"p" (dif v_"p") / (dif kappa) = v_"min"^2 / 2 (1 - 1 / kappa^2) $
    両辺に $kappa$ をかけ、$2 v_"p"^2 = v_"min"^2 (kappa + 1 \/ kappa)$ で割ると
    $ kappa / v_"p" (dif v_"p") / (dif kappa) = (kappa - 1 \/ kappa) / (2 (kappa + 1 \/ kappa)) = (kappa^2 - 1) / (2 (kappa^2 + 1)) $
    となります。最後に、分子と分母に $kappa$ をかけました。したがって、群速度と位相速度の比は次のとおりです。
    $ v_"g" / v_"p" = 1 + (kappa^2 - 1) / (2 (kappa^2 + 1)) $
    #kotae[$v_"g" \/ v_"p" = 1 + (kappa^2 - 1) \/ [2 (kappa^2 + 1)]$。$kappa < 1$ では $v_"g" < v_"p"$、$kappa = 1$ では等しく、$kappa > 1$ では $v_"g" > v_"p"$。]

    #strong[(3)]　水は、岸から見て速さ $U$ で下流へ動いています。下流へ進む波は、流れにも運ばれて下流へ動くので、止まっては見えません。上流へ進む波なら、水に対して $v_"p"$ でさかのぼり、流れに $U$ で押し戻されます。岸から見て山が動かないのは、$v_"p" = U$ のときです。

    (1) の式に $v_"p"^2 = U^2 = (5 \/ 4) v_"min"^2$ を入れて、両辺を $v_"min"^2 \/ 2$ で割ります。
    $ kappa + 1 / kappa = 5 / 2, quad "両辺に" 2 kappa "をかけて" quad 2 kappa^2 - 5 kappa + 2 = 0 $
    左辺は $(2 kappa - 1)(kappa - 2)$ と因数分解できるので、$kappa = 2$ と $kappa = 1 \/ 2$ です。波長は $2 pi \/ (k_0 kappa)$ なので、$kappa = 2$ では $6.28 \/ 728 approx 0.0086$~m、$kappa = 1 \/ 2$ では $6.28 \/ 182 approx 0.035$~m です。
    #kotae[約 0.86 cm（$kappa = 2$）と、約 3.5 cm（$kappa = 1 \/ 2$）の2つ。]

    #strong[(4)]　棒が送り出した波のかたまりは、水に対して群速度で進みます。(2) の式に $kappa$ を入れると
    $ kappa = 2 : quad v_"g" / v_"p" = 1 + 3 / 10 = 1.3, quad quad kappa = 1 / 2 : quad v_"g" / v_"p" = 1 - (3 \/ 4) / (5 \/ 2) = 0.7 $
    です。どちらも $v_"p" = U$ なので、上流へ進むかたまりの速さは、水に対して $1.3 U$ と $0.7 U$ です。岸から見ると、ここから流れの速さ $U$ を引きます。
    - 短い波（0.86~cm）：$1.3 U - U = 0.3 U > 0$ なので、かたまりは上流へ進みます。波は棒の上流側に広がります。
    - 長い波（3.5~cm）：$0.7 U - U = -0.3 U < 0$ なので、かたまりは下流へ流されます。波は棒の下流側に広がります。
    山の位置はどちらも止まっていますが、棒から出たエネルギーは、短い波では上流へ、長い波では下流へ運ばれていくのです（図2）。

    流れの速さが $v_"min"$ より小さいと、$kappa + 1 \/ kappa = 2 U^2 \/ v_"min"^2$ の右辺は2より小さくなります。左辺は2以上なので、解がありません。どの波も流れより速いので、止まって見える波はできません。
    #zu([2], fig-both, [左：位相速度（青）と群速度（橙の破線）。$v_"p" = U$ となる波は2つあり、$kappa = 2$ では群速度が $U$ より大きく、$kappa = 1 \/ 2$ では小さい。右：棒のまわりに止まって見える波。])
    #kotae[短い 0.86 cm の波は、群速度 $1.3 U$ が流れより速いので上流側。長い 3.5 cm の波は、群速度 $0.7 U$ が流れよりおそいので下流側。$U < v_"min"$ なら、どちらの波もできない。]
  ]
  #verify(
    unit: [$g k$ は（m/s²）×（1/m）、$beta k^3$ は（m³/s²）×（1/m³）で、どちらも 1/s² です。$g beta$ は m⁴/s⁴ なので、$(4 g beta)^(1 \/ 4)$ は m/s です。],
    limit: [$kappa -> 0$（とても長い波）では $v_"g" \/ v_"p" -> 1 \/ 2$ で、重力だけの深い水の波 $omega = sqrt(g k)$ の結果に戻ります。$kappa -> infinity$ では $3 \/ 2$ で、$omega = sqrt(beta) k^(3 \/ 2)$ を微分した結果と合います。],
    number: [短い波（$k = 2 k_0 approx 728$~rad/m）を、もとの分散関係に入れて確かめます。2つの項は、$g k approx 7.1 times 10^3 space "s"^(-2)$ と $beta k^3 approx 2.86 times 10^4 space "s"^(-2)$ で、足して平方根をとると $omega approx 189$~rad/s です。位相速度 $omega \/ k$ は約 0.26~m/s で、たしかに $U$ と同じです。],
  )
  #pitfall[
    #slip([止まって見える条件を $v_"g" = U$ とする], [山の位置が動くかどうかは、位相速度で決まります。$v_"g" = U$ は、かたまりが止まる条件です。], [波長は約 1.4~cm と約 16~cm になりますが、これらの波では $v_"p"$ が $U$ と違うので、岸から見ると山が動いていきます。])
    #slip([$v_"g" = v_"p" \/ 2$ を、いつも使う], [これは、重力だけがはたらく深い水の波（$kappa$ がとても小さい場合）の結果です。], [どちらの波のかたまりも $0.5 U$ で流れに負け、両方とも下流側に並ぶことになります。上流側にも波が並ぶことと合いません。])
  ]
  #further[
    止まった水の上で、棒のほうを速さ $U$ で動かしても、棒から見れば同じことが起こります。棒の前に細かいさざ波、後ろに長い波が、棒といっしょに進みます。実際には、短いさざ波は水の粘りけで早く弱まるので、棒のすぐ近くにだけ見えます。
  ]
]
