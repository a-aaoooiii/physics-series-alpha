#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題4.3のらせんは、速さが一定だと初めから決まっている。確認問題11.4は摩擦で失われたエネルギーの大きさだけを問う。ここは曲がるために要る力と摩擦から速さの変わり方が決まり、一定の値に近づくことを示す。

// 図1：らせんの管（斜めから見た図）。R = 1.35 cm、1周で 1.7 cm 下がる（見やすいように傾きは実際より小さい）
#let fig-helix = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.35
  let k = 0.3
  let pz = 1.2 / 360
  // 角 a（度）の点を紙の上へ：x は右、y は奥
  let P(a) = (R * calc.cos(a * 1deg), k * R * calc.sin(a * 1deg) - pz * a)
  // 軸
  line((0, -pz * 590), (0, 0.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arr((0, 0.6), (0, 0.95), color: c.sub, w: 0.6pt, s: 0.4)
  content((0.1, 0.9), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$（らせんの軸）])
  // 奥の半周（うすく）、手前の半周（濃く）
  for n in range(2) {
    curve(a => P(a), n * 360 + 0, n * 360 + 180, n: 40, stroke: (paint: c.blue, thickness: 3.2pt, cap: "round", dash: none))
    curve(a => P(a), n * 360 + 0, n * 360 + 180, n: 40, stroke: (paint: c.blue-l, thickness: 1.8pt, cap: "round"))
  }
  for n in range(2) {
    curve(a => P(a), n * 360 + 180, n * 360 + 360, n: 40, stroke: (paint: c.blue, thickness: 4.6pt, cap: "round"))
    curve(a => P(a), n * 360 + 180, n * 360 + 360, n: 40, stroke: (paint: white, thickness: 3pt, cap: "round"))
  }
  // 人と、速度・軸へ向かう向き
  let a0 = 590
  let Q = P(a0)
  let T = (P(a0 + 2).at(0) - P(a0 - 2).at(0), P(a0 + 2).at(1) - P(a0 - 2).at(1))
  let nT = calc.sqrt(T.at(0) * T.at(0) + T.at(1) * T.at(1))
  let C = (0, -pz * a0)
  line(Q, C, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dotted"))
  content((-0.4, -pz * a0 - 0.02), anchor: "south", lab[$R$])
  arr(Q, (Q.at(0) + 1.35 * T.at(0) / nT, Q.at(1) + 1.35 * T.at(1) / nT), color: c.green, w: 1.3pt)
  content((Q.at(0) + 1.42 * T.at(0) / nT, Q.at(1) + 1.42 * T.at(1) / nT), anchor: "west", lab(fill: c.green)[$bold(v)$])
  circle(Q, radius: 0.1, fill: c.orange, stroke: none)
  content((Q.at(0) + 0.25, Q.at(1) - 0.24), anchor: "north-east", lab(fill: c.orange)[人（質量 $m$）])
})

// 図1の右：管を平らに開いた図。水平に Rφ 進むあいだに Rφ tan β 下がる
#let fig-open = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (3.2, 2.4 * 0.72)
  line((0, 0), (w, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((w, 0), (w, -h), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line((0, 0), (w, -h), stroke: (paint: c.blue, thickness: 1.6pt))
  arr((0.5 * w, -0.5 * h), (0.5 * w + 1.0, -0.5 * h - 1.0 * h / w), color: c.green, w: 1.3pt)
  circle((0.5 * w, -0.5 * h), radius: 0.09, fill: c.orange, stroke: none)
  let be = calc.atan2(w, h)
  arc((0, 0), start: 0deg, stop: -be, radius: 0.7, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.88, -0.2), anchor: "west", lab[$beta$])
  content((0.5 * w, 0.1), anchor: "south", lab(size: 8pt)[水平に $R phi$])
  content((w + 0.1, -0.5 * h), anchor: "west", lab(size: 8pt)[$R phi tan beta$ 下がる])
})

#problem([4], level: "hyojun", title: [らせんのすべり台で、速さは一定に近づく], fuda: "4-2, 4-4, 4-5, 4-11", time: [40分])[
  半径 $R$ のらせんの形をした管のすべり台の中を、質量 $m$ の人（1つの点とみなします）がすべり下ります（図1）。鉛直上向きの $z$ 軸をらせんの軸に重ね、軸のまわりに測った人の角を $phi(t)$ とすると、人の位置は
  $ bold(r) = (R cos phi, R sin phi, -R phi tan beta) $
  です。$phi$ は、下るにつれて増えます。管は、どこでも水平から角 $beta$ だけ傾いています。

  人は管から、進む向きに直交する力 $bold(N)$（管の壁は、進む向きに直交するどの向きにも押せます）と、進む向きと逆向きで、大きさが $mu abs(bold(N))$ の摩擦力を受けます（$mu$ は動摩擦係数）。重力の加速度の大きさを $g$ とし、空気の抵抗は無視します。

  #zu([1], grid(columns: (auto, auto), column-gutter: 22pt, align: horizon, fig-helix, fig-open), [左：斜めから見た、らせんの管。右：管を平らに開くと、水平から角 $beta$ だけ傾いたまっすぐな斜面になる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　人の速さ $v$ を $R$、$beta$、$upright(d) phi \/ upright(d) t$ で表しなさい。また、加速度が、進む向きの成分 $upright(d) v \/ upright(d) t$ と、軸へ向かう水平な向きの成分 $v^2 cos^2 beta \/ R$ の2つに分けられることを示しなさい。],
    [(2)　$abs(bold(N)) = m sqrt((g cos beta)^2 + (v^2 cos^2 beta \/ R)^2)$ を示し、進む向きの運動方程式を書きなさい。],
    [(3)　$tan beta > mu$ のとき、速さが一定の値に近づくことを説明し、その値 $v_infinity$ を求めなさい。$R = 3.0$~m、$tan beta = 3 \/ 4$、$mu = 0.45$、$g = 9.8 space "m/s"^2$ では、いくらになりますか。],
    [(4)　傾きも $mu$ も (3) と同じで、まっすぐな斜面なら、加速度はいくらですか。まっすぐな斜面では速さに限りがないのに、らせんでは限りがある理由を、言葉で説明しなさい。また、(3) のらせんに摩擦がなければ、止まった状態から1周下ったときの速さはいくらになりますか（$pi = 3.14$、$sqrt(277) = 16.6$）。],
  )
]
