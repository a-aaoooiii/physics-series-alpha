#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：図2.1・確認問題2.1(2) は、正しい電気力線の図から性質を読む。ここは誤った図を、向きが1つに決まること・ガウスの法則・渦がないことの、どれに反するかで見分ける。平行な板の端で電場が急に0にならないことを循環の値で示し、力線の束の太さから電場の比を読む。

#let mid-line(pts, at: 0.5, w: 0.8pt) = {
  import cetz.draw: *
  line(..pts, stroke: (paint: c.orange, thickness: w))
  let k = int(calc.max(1, calc.min(pts.len() - 2, calc.floor(pts.len() * at))))
  line(pts.at(k - 1), pts.at(k + 1), stroke: (paint: c.orange, thickness: w), mark: (end: "stealth", fill: c.orange, scale: 0.4))
}
#let seg(a, b, n: 40) = range(n + 1).map(i => (a.at(0) + (b.at(0) - a.at(0)) * i / n, a.at(1) + (b.at(1) - a.at(1)) * i / n))
#let panel(body) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (2.1, 2.1), stroke: (paint: c.line, thickness: 0.6pt), radius: 2pt)
  body
})
// (a) 2本が1点で交わる
#let pa = panel({
  let up(o) = range(41).map(i => { let x = 0.1 + 1.9 * i / 40; (x, 1.05 + o + 0.55 * calc.tan((x - 1.05) * 0.9)) })
  let dn(o) = range(41).map(i => { let x = 0.1 + 1.9 * i / 40; (x, 1.05 + o - 0.55 * calc.tan((x - 1.05) * 0.9)) })
  mid-line(up(0), at: 0.24)
  mid-line(dn(0), at: 0.24)
})
// (b) 途中で始まる線
#let pb = panel({
  for y in (0.35, 1.05, 1.75) { mid-line(seg((0.1, y), (2.0, y)), at: 0.3) }
  for y in (0.7, 1.4) { mid-line(seg((0.95, y), (2.0, y)), at: 0.55) }
})
// (c) 輪になって閉じる
#let pc = panel({
  for r in (0.35, 0.62, 0.89) {
    mid-line(range(61).map(i => (1.05 + r * calc.cos(6deg * i), 1.05 + r * calc.sin(6deg * i))), at: 0.27)
  }
})
// (d) まっすぐ平行で、右へいくほど間が広がる
#let pd = panel({
  for x in (0.2, 0.36, 0.58, 0.88, 1.3, 1.88) { mid-line(seg((x, 0.1), (x, 2.0)), at: 0.55) }
})
// (e) 枠の左の外にある1点から放射状に広がる線の一部
#let pe = panel({
  for k in range(7) {
    let a = -30deg + 10deg * k
    let (x0, y0) = (-1.1, 1.05)
    let f(x) = y0 + (x - x0) * calc.tan(a)
    // 枠の中（x、y とも 0.1〜2.0）だけを描く
    let xe = 2.0
    if a != 0deg {
      let yl = if a > 0deg { 2.0 } else { 0.1 }
      xe = calc.min(2.0, x0 + (yl - y0) / calc.tan(a))
    }
    mid-line(seg((0.1, f(0.1)), (xe, f(xe))), at: 0.5)
  }
})
// 図2：平行な2枚の板の右の端。端で電場が急に0になる、という誤った図（板の間隔 1.5 cm、長方形の縦の辺 1.0 cm）
#let fig-k03b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((-3.0, 0.75), (0, 0.87), fill: c.red-l, stroke: (paint: c.red, thickness: 0.8pt))
  rect((-3.0, -0.87), (0, -0.75), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  content((-3.1, 0.81), anchor: "east", lab(fill: c.red)[正の板])
  content((-3.1, -0.81), anchor: "east", lab(fill: c.blue)[負の板])
  for k in range(7) { mid-line(seg((-2.8 + 0.44 * k, 0.74), (-2.8 + 0.44 * k, -0.74)), at: 0.55) }
  rect((-1.25, -0.5), (1.2, 0.5), stroke: (paint: c.ink, thickness: 0.8pt, dash: "dashed"))
  line((1.42, -0.5), (1.42, 0.5), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((1.52, 0), anchor: "west", lab(fill: c.sub)[1.0 cm])
  content((0.6, 0.0), lab[電場0])
})

#problem([3], level: "kihon", title: [ありえない電気力線の図], fuda: "17-2, 17-4, 17-7", time: [20分], types: ([作図], [説明]))[
  電気力線の決まりを使って、誤った図を見分けます。止まった電荷がつくる電場だけを考えます。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 5, column-gutter: 3mm, row-gutter: 4pt, align: center + bottom,
      pa, pb, pc, pd, pe,
      [(a)], [(b)], [(c)], [(d)], [(e)],
    )
  }, [電荷のない場所の電気力線のスケッチ。(a) 2本が1点で交わる。(b) 枠の中で始まる線がある。(c) 輪になって閉じる。(d) どれもまっすぐ平行で、右へいくほど間が広がる。(e) 枠の左の外にある1点から、放射状に広がる。])

  #zu([2], fig-k03b, [板の端で電場が急に0になる、という誤った図。破線は、板の端をまたぐ長方形の道で、縦の辺の長さは 1.0 cm。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　図1は、電荷のない場所の電気力線を、5人が描いたものです。どの図でも、紙面に垂直な向きに場所をずらしても電場は変わらず、電場は紙面にそっているとします。(a) の交わる点では、電場は0ではありません。ありえない図をすべて選び、それぞれについて、どうしてありえないのかを説明しなさい。],
    [(2)　図2は、正と負に帯電した、平行な2枚の広い板のあいだの電気力線を、右の端のあたりで描いたものです。電場は、板のあいだでは下向きに一様で大きさが $1.0 times 10^4$~V/m、板の端より右では急に0になる、と描いてあります。破線の長方形にそって1周する電場の線積分を求め、この図が誤りであることを示しなさい。また、板の端のあたりの電気力線が、本当はどのような形になるかを描きなさい。],
    [(3)　図1とは別に、電荷のない場所で、側面がどこも電気力線でできている細い管を考えます。管に垂直な断面の面積は、はじめ 4.0 cm² で、進むにつれて細くなり、1.0 cm² になります。断面の上では、電場は断面に垂直で、大きさは一定とみなせます。太いところの電場の大きさが $2.0 times 10^3$~V/m のとき、細いところの電場の大きさを求めなさい。理由も説明しなさい。],
  )
]
