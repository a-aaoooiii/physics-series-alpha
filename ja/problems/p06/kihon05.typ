#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「同じ質量の2つの星」・確認問題3.3・到達テスト3 は、距離を保って回る2つの星の角速度と周期。確認問題7.4 は、動かない太陽に落ちこむ時間。ここは、止めて離した2つの星の相対運動に、換算質量を使ったエネルギー保存を使い、片方を止めた計算とのずれを出す。

// 図1：はじめの2つの星。重い星（2m）と軽い星（m）、距離 d
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let d = 6.0
  line((0, 0), (d, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.26, fill: c.orange, stroke: none)
  circle((d, 0), radius: 0.19, fill: c.blue, stroke: none)
  content((0, 0.36), anchor: "south", lab(size: 8.5pt, fill: c.orange)[星1（質量 $2 m$）])
  content((d, 0.36), anchor: "south", lab(size: 8.5pt, fill: c.blue)[星2（質量 $m$）])
  line((0, -0.38), (0, -0.7), stroke: (paint: c.sub, thickness: 0.4pt))
  line((d, -0.38), (d, -0.7), stroke: (paint: c.sub, thickness: 0.4pt))
  line((0.03, -0.56), (d - 0.03, -0.56), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((d / 2, -0.62), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$d$])
})

#problem([5], level: "kihon", title: [離して止めておいた2つの星], fuda: "6-2, 6-3", time: [15分], types: ([説明],))[
  質量 $2 m$ の星1と、質量 $m$ の星2を、距離 $d$ だけ離して、同時に静かに離します（図1）。2つの星は大きさを無視でき、互いの万有引力だけを受けて動きます。万有引力定数を $G$ とします。

  #zu([1], fig-k05, [離した瞬間の2つの星。])

  星1から見た星2の相対運動は、換算質量 $mu$ の1つの物体が、動かない点から同じ引力を受ける運動と同じです。だから、2つの星の距離を $r$、相対速度の大きさを $v$ とすると、$(1 \/ 2) mu v^2 - G dot 2 m dot m \/ r$ は一定です（このことは使ってかまいません）。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2つの星が出会う位置は、はじめの星1の位置からどれだけ離れていますか。],
    [(2)　2つの星の距離が $d \/ 2$ になったときの、相対速度の大きさ $v$ と、星1、星2のそれぞれの速さを、$G$、$m$、$d$ で表しなさい。],
    [(3)　「重いほうの星1は動かない」とみなして、距離が $d \/ 2$ になったときの星2の速さを計算しなさい。それは (2) の正しい値の何倍ですか（$sqrt(1.5) approx 1.22$）。また、ずれが出る理由を、エネルギーが何に分けられているかで説明しなさい。],
  )
]
