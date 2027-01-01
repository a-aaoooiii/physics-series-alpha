#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.2（支点が横に揺れる）と到達テスト1（縦に揺れる）は、運動方程式を立てたところで終わる。ここは斜めの向きに揺らす式を1つ作り、速い揺れとゆっくりした動きに分けて有効ポテンシャルを導き、横に傾いて止まる振り子と、逆さに立つ振り子を、同じ1つの式から読む。

// 図1：支点が、鉛直上向きから角 β 傾いた直線に沿って A cos ωt と振動する振り子
#let fig1 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  let be = 38deg
  let th = 42deg
  let l = 2.1
  let s = 0.62
  let dirx = calc.sin(be)
  let diry = calc.cos(be)
  let P = (s * dirx, s * diry)
  let B = (P.at(0) + l * calc.sin(th), P.at(1) - l * calc.cos(th))
  let thin = (paint: c.sub, thickness: 0.5pt)
  // 揺らす直線と、中心の点
  line((-1.0 * dirx, -1.0 * diry), (1.6 * dirx, 1.6 * diry), stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  line((0, 0), (0, 1.5), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arc((0, 0), start: 90deg, stop: 90deg - be, radius: 1.15, anchor: "origin", stroke: (paint: c.green, thickness: 0.7pt))
  content((0.42, 1.3), anchor: "center", lab(size: 8.5pt, fill: c.green)[$beta$])
  circle((0, 0), radius: 0.045, fill: c.green, stroke: none)
  // 支点のずれ
  let off = 0.2
  line((-off * diry, off * dirx), (P.at(0) - off * diry, P.at(1) + off * dirx), stroke: thin, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-0.1, 0.5), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$A cos omega t$])
  // 棒とおもり
  line(P, (P.at(0), P.at(1) - 1.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(P, B, stroke: (paint: c.ink, thickness: 1.6pt))
  arc(P, start: -90deg, stop: -90deg + th, radius: 0.75, anchor: "origin", stroke: (paint: c.orange, thickness: 0.8pt))
  content((P.at(0) + 0.34, P.at(1) - 0.93), anchor: "center", lab(size: 8.5pt, fill: c.orange)[$theta$])
  circle(P, radius: 0.075, fill: white, stroke: 0.9pt + c.ink)
  circle(B, radius: 0.15, fill: c.blue, stroke: none)
  content((B.at(0) + 0.24, B.at(1)), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$m$])
  content(((P.at(0) + B.at(0)) / 2 + 0.12, (P.at(1) + B.at(1)) / 2 + 0.08), anchor: "south-west", lab(size: 8.5pt)[$ell$])
  content((P.at(0) + 0.17, P.at(1) + 0.02), anchor: "west", lab(size: 8pt)[支点])
  content((1.62 * dirx + 0.05, 1.62 * diry), anchor: "west", lab(size: 8pt, fill: c.green)[揺らす向き])
})

#problem([3], level: "hatten", title: [支点を速く揺らす：横に傾く振り子、逆さに立つ振り子], display: [支点を速く揺らす：\ 横に傾く振り子、逆さに立つ振り子], fuda: "12-6, 12-9, 3-11", time: [85分], types: ([作図], [説明]))[
  長さ $ell$ の軽い棒の先に、質量 $m$ のおもりをつけた振り子があります。棒は曲がらず、支点のまわりに、1つの鉛直な平面の中でなめらかに1回転できます。棒が鉛直下向きとなす角を $theta$ とします。

  この支点を、同じ平面の中で、鉛直上向きから角 $beta$ だけ傾いた直線に沿って振動させます（図1）。水平に $x$ 軸、鉛直上向きに $y$ 軸をとり、振動の中心を原点とすると、時刻 $t$ の支点の位置は次のとおりです（$A$、$omega$ は正の定数）。
  $ (A cos omega t sin beta, A cos omega t cos beta) $
  重力の加速度の大きさを $g$ とし、空気の抵抗は無視します。

  #zu([1], fig1, [支点が、緑の破線に沿って振動する振り子。緑の点が振動の中心。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$theta$ のラグランジュ方程式が、次の形になることを示しなさい。
      $ ell dot.double(theta) = -g sin theta + A omega^2 cos omega t sin(theta + beta) $],
    [(2)　揺れの幅 $A$ は $ell$ よりずっと小さく、角振動数 $omega$ は $sqrt(g \/ ell)$ よりずっと大きいとします。このとき、$theta = Theta + xi$ と分けられます。$Theta$ は、支点が1回振動するあいだにほとんど変わらない、ゆっくりした動きです。$xi$ は、支点と同じ周期の小さな揺れで、1周期の平均は0です。\
      $xi$ を $Theta$ で表しなさい。また、運動方程式を1周期で平均して、$Theta$ が、ある有効ポテンシャル $U_"eff" (Theta)$ の中の動きになることを示し、$U_"eff" (Theta)$ を求めなさい。],
    [(3)　横に揺らす場合（$beta = 90 degree$）と、縦に揺らす場合（$beta = 0$）のそれぞれで、揺れが弱いときと強いときの $U_"eff"$ のグラフを描きなさい。横に揺らすとき、真下が不安定になる条件と、そのときの安定なつり合いの角を求めなさい。縦に揺らすとき、逆さの位置 $Theta = 180 degree$ が安定になる条件を求めなさい。\
      2つの結果を、揺らす向きと棒の向きの関係として、1つの文にまとめなさい。また、$ell = 0.20$~m、$A = 1.0$~cm、$g = 9.8 space "m/s"^2$ のとき、境になる $omega$ と、その振動数を求めなさい（$sqrt(3.92) approx 1.98$）。],
  )
]
