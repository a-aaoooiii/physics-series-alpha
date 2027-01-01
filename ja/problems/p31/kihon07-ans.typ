#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：片側8本の線は、cos θ′ = ±1/8, ±3/8, ±5/8, ±7/8（どの線も同じ立体角を代表する）。帯は |cos θ′| < 1/2
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.9
  let panel(cx, g, al, title) = {
    for s in (1, -1) {
      merge-path(close: true, fill: c.orange-l, stroke: none, {
        line((cx, 0), (cx + R * calc.cos(90deg - al), s * R * calc.sin(90deg - al)))
        arc((), start: s * (90deg - al), stop: s * (90deg + al), radius: R)
      })
    }
    circle((cx, 0), radius: R, stroke: (paint: c.sub, thickness: 0.5pt))
    line((cx - R - 0.3, 0), (cx + R + 0.35, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    for m in (-7, -5, -3, -1, 1, 3, 5, 7) {
      let ct = m / 8
      let st = calc.sqrt(1 - ct * ct)
      let ang = calc.atan2(ct, g * st)
      let inside = calc.abs(m) < 4
      for s in (1, -1) {
        line((cx + 0.12 * calc.cos(ang), s * 0.12 * calc.sin(ang)), (cx + R * calc.cos(ang), s * R * calc.sin(ang)),
          stroke: (paint: if inside { c.orange } else { c.blue }, thickness: if inside { 1.3pt } else { 0.8pt }))
      }
    }
    circle((cx, 0), radius: 0.09, fill: c.ink, stroke: none)
    content((cx, -R - 0.3), anchor: "north", lab(size: 8pt, title))
  }
  panel(0, 1.0, 30deg, [(a) 止まった電荷：両側へ $30 degree$ ずつ])
  panel(6.4, 5 / 3, 19.107deg, [(b) $beta = 0.80$：両側へ $19 degree$ ずつ])
  arr((8.75, 0.3), (9.55, 0.3), color: c.purple, w: 1.3pt)
  content((9.15, 0.4), anchor: "south", lab(size: 8.5pt, fill: c.purple)[$bold(V)$])
})

#solution([7], level: "kihon", title: [電気力線の半分は、どれだけ薄い円盤に入るか], aim: [動く電荷の電場が横に集まることを、積分をせずに、力線の本数と通り道の面積で数にすること。], fuda: "31-6, 7-10", back: [第31巻第6節の図の $tan theta = gamma tan theta'$、第7巻第10節の立体角])[
  #plan[まず、本数を数えやすい「電荷が止まって見える系」で、半分が入る帯を見つけます。力線の本数は慣性系によらないので、動く電荷でも、その帯の中の力線は半分のままです。変わるのは、帯の縁の向きだけです。縁の角を $tan theta = gamma tan theta'$ で移せば、半分が入る範囲がわかります。]
  #solve[
    #strong[(1)]　本数は立体角に比例します。$60 degree$ と $120 degree$ のあいだの帯に入る割合は、次のとおり、ちょうど半分です。
    $ (2 pi (cos 60 degree - cos 120 degree)) / (4 pi) = 1 / 2 (1 / 2 + 1 / 2) = 1 / 2 $
    #kotae[帯の立体角は $2 pi (1 \/ 2 + 1 \/ 2) = 2 pi$ で、全体 $4 pi$ の半分。]

    #strong[(2)]　電荷と一緒に動く系では、電荷は止まっています。(1) から、力線の半分は $theta' = 60 degree$ と $120 degree$ のあいだにあります。その縁の力線は、$tan 60 degree = sqrt(3)$ から
    $ tan theta = gamma tan 60 degree = sqrt(3) gamma $
    の向きに見えます。もう1つの縁は、運動に垂直な平面について対称な向きです。$tan theta$ は $theta'$ とともに増えるので、縁の内側の力線は、移したあとも縁の内側にあります。だから、半分が入る範囲は、この2つの縁のあいだです。

    垂直な平面から縁までの角は $alpha = 90 degree - theta$ なので
    $ tan alpha = 1 / (tan theta) = 1 / (sqrt(3) gamma) $
    です。$beta = 0.80$ では $gamma = 5 \/ 3$ なので
    $ tan alpha = 3 / (5 sqrt(3)) = sqrt(3) / 5 approx 0.346, quad alpha approx 19 degree $
    です。$beta = 0.99$ では、$tan alpha = 1 \/ (1.73 times 7.1) approx 0.081$ です。小さい角なので $alpha approx 0.081$~rad で、$57.3 degree$ をかけて $4.7 degree$ です。

    図1の線は、どれも同じ本数の力線を代表するように選びました。(b) では、同じ半分の本数が、薄い範囲に集まります。
    #zu([1], fig-k07, [力線の半分が入る範囲（橙）。上下それぞれ8本の線のうち4本（太い線）が中にある。実際には、軸のまわりに1回転させた、外へ行くほど厚い円盤の形。])
    #kotae[$tan alpha = 1 \/ (sqrt(3) gamma)$。$beta = 0.80$ で $19 degree$、$beta = 0.99$ で $4.7 degree$。図1。]

    #strong[(3)]　電場の大きさは、力線に垂直な面の、面積あたりの本数に比例します。力線は電荷から放射状に出るので、球面はどこでも力線に垂直です。帯を通る本数は、いつも全体の半分です。速いほど $alpha$ が小さくなって、帯の面積 $4 pi R^2 sin alpha$ が狭くなるので、面積あたりの本数が増え、電場が強くなります。本数が増えたのではなく、通り道が狭くなったのです。

    倍率を見積もります。止まった電荷では、全部の本数が球面の面積 $4 pi R^2$ に一様に広がります。動く電荷の帯では、半分の本数が $4 pi R^2 sin alpha$ を通るので、平均の電場の比は
    $ (1 \/ 2) / (sin alpha) = 1 / (2 sin alpha) approx 1 / (2 times 0.33) approx 1.5 $
    です。真横での倍率は $gamma approx 1.67$ です。帯の縁へ向かって電場は弱くなるので、平均が $gamma$ より少し小さいのは、もっともらしい値です。
    #kotae[半分の本数はそのままで、通る面積だけが狭くなるから。\ 平均の電場は、止まった電荷の約1.5倍（真横の $gamma approx 1.67$ 倍より少し小さい）。]
  ]
  #verify(
    limit: [$gamma = 1$ では $tan alpha = 1 \/ sqrt(3)$ で、$alpha = 30 degree$ です。(1) の $60 degree$ から $120 degree$ の帯に戻ります。$gamma$ が1よりずっと大きいときは、$1 \/ sqrt(3) approx 0.58$ から $alpha approx 0.58 \/ gamma$（rad）で、速さとともに限りなく薄くなります。],
    number: [(3) で $gamma = 1$ とすると、$1 \/ (2 sin 30 degree) = 1$ で、止まった電荷の1倍です。また、$gamma$ が大きいときの平均は $1 \/ (2 alpha) approx 0.87 gamma$ で、真横の $gamma$ 倍をこえません。],
  )
  #pitfall[
    #slip([力線の半分は、$45 degree$ と $135 degree$ のあいだ（角の幅の半分）にあるとする], [本数は、角の幅ではなく立体角に比例します。軸の近くの向きは、立体角がわずかです。], [立体角で計算すると、その帯には $cos 45 degree approx 0.71$、つまり71%が入っています。])
    #slip([$tan theta' = gamma tan theta$ と、逆に使う], [運動の向きの長さだけが $1 \/ gamma$ に縮むので、力線は軸から離れる側へ傾きます。$theta$ のほうが $90 degree$ に近くなります。], [$tan alpha = gamma \/ sqrt(3) approx 0.96$、$alpha approx 44 degree$ となり、止まった電荷の $30 degree$ より広がってしまいます。])
  ]
  #further[止まった観測者を、速い電荷が距離 $s$ で通りすぎるとき、円盤が通りぬけるのにかかる時間は、およそ $2 s tan alpha \/ V approx 1.2 s \/ (gamma V)$ です。電場が $gamma$ 倍に強くなり、続く時間は $1 \/ gamma$ に短くなるので、電場と時間の積は、速さが光に近いところでは $gamma$ によらなくなります。]
]
