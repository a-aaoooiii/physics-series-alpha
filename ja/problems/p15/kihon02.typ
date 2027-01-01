#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節の立方体・確認問題2.2・2.3 は座標軸に平行な箱、確認問題2.1 は1枚の面を傾けた流束。ここは斜めの屋根をもつ閉じた面で正味が0になることを確かめ、受ける光を影の面積という別の道で数え、屋根の形を変えても合計が変わらない理由を言う。

// 図1：家の断面（南から見た図。右が東）。1 m を 0.42 cm で描く。日光は (-4/5, -3/5) の向き
#let fig-k02 = cetz.canvas(length: 0.42cm, {
  import cetz.draw: *
  line((-7, 0), (15.5, 0), stroke: (paint: c.ink, thickness: 1pt))
  line((0, 0), (0, 3), (4, 6), (8, 3), (8, 0), close: true, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1.2pt))
  line((4, 0), (4, 6), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 3), (8, 3), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 日光（東の上から、西の下へ）
  for (x, y) in ((14.4, 5.2), (13.6, 7.0), (12.2, 8.6)) { arr((x, y), (x - 3.2, y - 2.4), color: c.orange, w: 1.2pt) }
  content((13.9, 8.2), anchor: "west", lab(fill: c.orange)[日光 $bold(d)$])
  // 寸法
  let dm(a, b) = line(a, b, stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  dm((0, -0.7), (8, -0.7))
  content((4, -0.85), anchor: "north", lab(size: 8pt, fill: c.sub)[8 m])
  dm((-0.7, 0), (-0.7, 3))
  content((-0.85, 1.5), anchor: "east", lab(size: 8pt, fill: c.sub)[3 m])
  dm((4.35, 0.05), (4.35, 5.6))
  content((4.55, 1.7), anchor: "west", lab(size: 8pt, fill: c.sub)[6 m])
  content((-0.35, 4.6), anchor: "east", lab(size: 8pt)[西の屋根])
  content((6.6, 4.5), anchor: "south-west", lab(size: 8pt)[東の屋根])
  // 軸
  line((8, 0), (17, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((17.15, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（東）])
  line((0, 3), (0, 8.6), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 8.75), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  content((-0.15, -0.15), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  content((-5, 0.1), anchor: "south", lab(size: 8pt)[地面])
})

#problem([2], level: "kihon", title: [日なたの家が受ける光], fuda: "15-2", time: [20分], types: ([説明],))[
  三角屋根の家が、水平な地面に建っています（図1）。幅は東西に 8 m（$0 <= x <= 8$~m、東が $x$ 軸の正の向き）、奥行きは南北に 10 m、壁の高さは 3 m です。屋根のてっぺんは高さ 6 m で、家のまん中（$x = 4$~m）を南北に通ります。東西の屋根は、どちらも、斜面にそって測った長さが 5 m、奥行きが 10 m の長方形です。

  日光は、どこでも同じ向き（鉛直上向きを $z$ 軸の正の向きとします）
  $ bold(d) = (-4 / 5, thin 0, thin -3 / 5) $
  に進む、一様な流れです（$bold(d)$ は大きさ1のベクトル）。$bold(d)$ に垂直な面を、1 m² あたり1秒に $I = 1000$~J のエネルギーが通ります。つまり、日光は一様なベクトル場 $bold(A) = I bold(d)$ です。

  #zu([1], fig-k02, [家を南から見た図。紙面に垂直な向き（南北）の奥行きは 10 m。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　家を囲む閉じた面（東西の屋根、東西南北の壁、床）を考えます。日光が家を素通りするとして、それぞれの面の流束（法線は外向き）を求め、$I$ で割った値を m² の単位で答えなさい。また、正味の流束を求めなさい。],
    [(2)　本当は、日光は屋根や壁でさえぎられます。家が1秒間に受ける光のエネルギーを、(1) の値を使って求めなさい。また、家が地面につくる影は、西の壁から何 m 先までのびますか。床と影を合わせた、日光の当たらない地面の面積を使って、受けるエネルギーを確かめなさい。],
    [(3)　壁はそのままにして、屋根だけを、壁の上の縁（高さ 3 m の、8 m $times$ 10 m の長方形）にぴったりのる別の形にとりかえます。日光が素通りするとして流束を符号つきで数えると、屋根の形によらず、屋根全体の流束は $-48 I$ になります。その理由を、高さ 3 m の長方形を通る日光と比べて説明しなさい。],
  )
]
