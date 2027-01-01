#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.1 と第5節の誤解の囲みは、1つの電荷の加速度と放射を扱う。到達テスト2(1) は、回る双極子の放射電力を求める。(2) では電力の式を求めさせず、両端の電荷を 3q と q にしても (イ) と同じ電力になることを、双極子モーメントから見ぬく。ここは電荷がいくつもある5つの動きを、理由をつけて分類し、「どの電荷も加速しているのに放射しない」場合を説明する。(オ) と似た場面は問題集 第21巻 基本2 にあるが、あちらは変位電流の計算、ここは放射の有無の判定。

// 図1：5つの動き。1つの幅 2.6 cm。
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 2.75
  let ball(p, col, s) = {
    circle(p, radius: 0.15, fill: if col == c.blue { c.blue-l } else { c.orange-l }, stroke: (paint: col, thickness: 0.8pt))
    content(p, text(size: 7.5pt, fill: col, s))
  }
  let name(i, t) = content((i * W, -1.55), anchor: "north", lab(size: 8.5pt, t))
  // ア
  line((0, -1.3), (0, 1.3), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.1, 1.32), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  circle((0, 0), radius: 0.03, fill: c.ink, stroke: none)
  for s in (1, -1) {
    ball((0, s * 0.72), c.orange, [$+$])
    line((0.32, s * 0.72 - 0.3), (0.32, s * 0.72 + 0.3), stroke: (paint: c.green, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.35))
  }
  content((-0.24, 0.72), anchor: "east", lab(size: 8pt, fill: c.orange)[$q$])
  content((-0.24, -0.72), anchor: "east", lab(size: 8pt, fill: c.orange)[$q$])
  name(0, [(ア)])
  // イ・ウ
  for (i, col2, s2, q2) in ((1, c.blue, [$-$], [$-q$]), (2, c.orange, [$+$], [$q$])) {
    let ox = i * W
    let u = (calc.cos(30deg), calc.sin(30deg))
    let r = 0.85
    circle((ox, 0), radius: r, stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    line((ox - r * u.at(0), -r * u.at(1)), (ox + r * u.at(0), r * u.at(1)), stroke: (paint: c.ink, thickness: 1.1pt))
    circle((ox, 0), radius: 0.035, fill: c.ink, stroke: none)
    ball((ox + r * u.at(0), r * u.at(1)), c.orange, [$+$])
    ball((ox - r * u.at(0), -r * u.at(1)), col2, s2)
    arc((ox, 0), start: 55deg, stop: 105deg, radius: r, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
    content((ox + 0.1, r + 0.08), anchor: "south", lab(size: 8pt, fill: c.green)[$omega$])
    content((ox + r * u.at(0) + 0.2, r * u.at(1)), anchor: "west", lab(size: 8pt, fill: c.orange)[$q$])
    content((ox - r * u.at(0) - 0.2, -r * u.at(1)), anchor: "east", lab(size: 8pt, fill: col2, q2))
    name(i, if i == 1 { [(イ)] } else { [(ウ)] })
  }
  // エ
  {
    let ox = 3 * W
    circle((ox, 0), radius: 0.8, stroke: (paint: c.orange, thickness: 3pt))
    circle((ox, 0), radius: 0.03, fill: c.ink, stroke: none)
    arc((ox, 0), start: 55deg, stop: 125deg, radius: 1.03, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
    content((ox, 1.1), anchor: "south", lab(size: 8pt, fill: c.green)[$omega$])
    name(3, [(エ)])
  }
  // オ
  {
    let ox = 4 * W
    circle((ox, 0), radius: 0.7, stroke: (paint: c.orange, thickness: 2pt), fill: c.orange-l)
    circle((ox, 0), radius: 1.0, stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
    for d in (0, 90, 180, 270) {
      let t = d * 1deg
      line((ox + 0.5 * calc.cos(t), 0.5 * calc.sin(t)), (ox + 1.15 * calc.cos(t), 1.15 * calc.sin(t)), stroke: (paint: c.green, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.green, scale: 0.35))
    }
    name(4, [(オ)])
  }
})

#problem([5], level: "kihon", title: [放射する動き、しない動き], fuda: "28-5, 28-3, 28-1, 17-4", time: [15分], types: ([説明],))[
  次の5つの動きでは、どの電荷も加速しています（図1）。電荷の速さは光よりずっと遅く、全体の大きさは、出る電磁波の波長よりずっと小さいとします。
  - (ア)　同じ電荷 $q$ の2つの粒が、$z$ 軸の上の $z = h + a cos omega t$ と $z = -(h + a cos omega t)$ で、鏡に映したように振動する（$h > a > 0$）。
  - (イ)　長さ $ell$ の軽い棒の両端に、電荷 $q$ と $-q$ の粒をつけ、棒の中点を通って棒に垂直な軸のまわりに、一定の角速度 $omega$ で回す。
  - (ウ)　(イ) の $-q$ の粒を、$q$ の粒に取りかえて、同じように回す。
  - (エ)　一様に帯電した細い円形の輪を、中心を通って輪の面に垂直な軸のまわりに、一定の角速度で回す。
  - (オ)　一様に帯電した球面が、中心を動かさず、球の形のまま、半径だけを大きくしたり小さくしたりする。電荷はいつも一様に広がっている。

  #zu([1], fig-k05, [5つの動き。(イ)〜(エ) は回転の軸の向きから見た図。緑の矢印は動きを表す。])

  双極子モーメントを、すべての電荷について（電荷）×（位置ベクトル）を足した $bold(p)$ とすると、双極子放射の電力は $P = mu_0 abs(dot.double(bold(p)))^2 \/ (6 pi c)$ です。この式は使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　5つの動きを、次の A、B、C に分け、それぞれ理由を書きなさい。
      - A：双極子放射をする。
      - B：双極子放射はしない。ただし、電荷の分布が時間とともに変わるので、双極子放射よりずっと弱い放射が残る可能性はある。
      - C：弱い放射もふくめて、まったく放射しない。],
    [(2)　(ウ) の片方の粒を $3 q$ に替えて回すと、$P$ は A の動きの $P$ の何倍ですか。],
    [(3)　(エ) では、輪の上のどの電荷も円運動をしていて、加速しています。「加速する電荷は必ず放射する」はずなのに、輪全体では放射しないのはなぜですか。遠くの電場の足し合わせを使って説明しなさい。],
  )
]
