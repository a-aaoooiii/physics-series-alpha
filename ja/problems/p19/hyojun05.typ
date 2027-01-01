#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題8.2 と到達テスト5(4) は、面電流の両側の磁場と、その差まで。ここは、厚みのある電流の層がその磁場から受ける力を、電流の分布によらずに求め、強い磁石の巻き線を支える鋼の厚さを見積もる。

// 図1：電流の板の断面（+x の側から見た図。y は右、z は上、電流は手前向き）
#let fig-slab = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, a) = (3.0, 0.6)
  rect((-w, -a), (w, a), fill: c.orange-l, stroke: none)
  line((-w, a), (w, a), stroke: (paint: c.orange, thickness: 0.8pt))
  line((-w, -a), (w, -a), stroke: (paint: c.orange, thickness: 0.8pt))
  for i in range(8) {
    for yy in (-0.35, 0.35) {
      let xx = -2.65 + i * 0.757
      circle((xx, yy), radius: 0.085, stroke: (paint: c.orange, thickness: 0.7pt), fill: white)
      circle((xx, yy), radius: 0.022, fill: c.orange, stroke: none)
    }
  }
  line((0, -0.85), (0, 0.95), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.02, 0.98), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  line((-w - 0.3, 0), (w + 0.35, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((w + 0.42, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$y$])
  content((-w - 0.1, a), anchor: "east", lab(size: 8pt)[$z = a$])
  content((-w - 0.1, -a), anchor: "east", lab(size: 8pt)[$z = -a$])
  content((w + 0.1, 0.42), anchor: "west", lab(size: 8pt, fill: c.orange)[電流（手前向き）])
})

#problem([5], level: "hyojun", title: [電流の板は、自分をしめつける], fuda: "19-3, 19-7, 19-8, 18-4", time: [35分], types: ([見積もり],))[
  $x$ と $y$ の向きに無限に広い、厚さ $2 a$ の板（$-a <= z <= a$）に、$+x$ の向きの定常電流が流れています（図1）。電流密度 $J_x$ は $z$ だけで決まり、中央の面 $z = 0$ について上下対称です。$y$ の向きの幅 1 m あたりに、板全体を流れる電流を $K$ とします。

  #zu([1], fig-slab, [電流の流れる板の断面。$+x$ の側から見た図で、電流（$dot.o$）は手前を向く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電流密度が一様で $J_x = J$ のとき、板の中と外の磁場を求めなさい。外の磁場の大きさを $B_0$ として、$B_0$ を $K$ で表しなさい。],
    [(2)　板の上半分（$0 <= z <= a$）が磁場から受ける力を考えます。(1) の一様な場合に、面積 1 m² あたりの力の向きを答え、大きさを $B_0$ と $mu_0$ で表しなさい。次に、電流密度が一様でなくても、$K$ が同じなら、同じ力になることを示しなさい。],
    [(3)　長いソレノイド（中の磁場の大きさ $B$、外は0）の巻き線を、半径に比べて薄い、円筒の形の電流の層とみます。巻き線は、層の中の電流の分布によらず、外向きに、面積 1 m² あたり $B^2 \/ (2 mu_0)$ の力を受けることを示しなさい。導体の表面の電荷が受ける面積あたりの力も、「面電荷密度 $sigma$ ×すぐ外の電場 $sigma \/ epsilon_0$」の半分の $sigma^2 \/ (2 epsilon_0)$ です。2つに共通する「半分」の理由を説明しなさい。],
    [(4)　半径 0.30 m の長いソレノイドで 10 T の磁場をつくります。巻き線を押す面積あたりの力は、大気圧 $1.0 times 10^5 space "N/m"^2$ の何倍ですか。この力を、巻き線のすぐ外を囲む鋼の円筒だけで支えるとします。鋼が $4.0 times 10^8 space "N/m"^2$ の引っぱりまで耐えるとして、必要な厚さを見積もりなさい（$mu_0 = 4 pi times 10^(-7) space "N/A"^2$。円筒を縦に半分に割った片方のつり合いを考えるとよい）。],
  )
]
