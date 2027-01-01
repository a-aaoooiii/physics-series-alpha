#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節の例題・確認問題9.1〜9.3 は、一定の速度で動く電荷のポテンシャルを求める。ここは光の届く間隔から見かけの速さを求め、その最大を調べ、観測した値から実際の速さの下限を出す。

// 図1：銀河の中心 O から、視線と角 α をなす向きに飛び出すかたまり
#let fig-jet = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let al = 37deg
  let L = 2.5
  let p = (L * calc.cos(al), L * calc.sin(al))
  line((0, 0), (5.4, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[視線の向き（とても遠くの観測者へ）])
  line((0, 0), p, stroke: (paint: c.orange, thickness: 0.7pt, dash: "dotted"))
  circle((0, 0), radius: 0.11, fill: c.ink, stroke: none)
  content((-0.18, 0), anchor: "east", lab(size: 8pt)[銀河の中心 O])
  circle(p, radius: 0.16, fill: c.orange, stroke: none)
  arr(p, (p.at(0) + 0.95 * calc.cos(al), p.at(1) + 0.95 * calc.sin(al)), color: c.orange, w: 1.2pt)
  content((p.at(0) + 0.9, p.at(1) + 0.42), anchor: "west", lab(fill: c.orange)[速さ $v$])
  content((p.at(0) - 0.25, p.at(1) + 0.1), anchor: "south-east", lab(size: 8pt, fill: c.orange)[明るいかたまり])
  arc((0, 0), start: 0deg, stop: al, radius: 0.75, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.92, 0.28), anchor: "west", lab[$alpha$])
})

#problem([10], level: "hyojun", title: [光より速く見える、明るいかたまり], fuda: "28-9, 2-3", time: [30分], types: ([作図], [見積もり]))[
  遠くの銀河の中心 O から、明るいかたまりが、視線（観測者へ向かう向き）と角 $alpha$ をなす向きに、一定の速さ $v$（光の速さ $c$ より遅い）で飛び出しました（図1）。観測者はとても遠くにいるので、かたまりのどの位置から出た光も、視線の向きに平行に進んで届くとみてかまいません。時刻はすべて、観測者に対して止まった時計で測ります。

  #zu([1], fig-jet, [銀河の中心から、視線と角 $alpha$ をなす向きに飛び出すかたまり。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　かたまりが O を出た瞬間に出た光と、時間 $T$ だけあとに出た光の道すじを描き、2つの光が届く時刻の差 $Delta t$ と $T$ の比を求めなさい。それが、リエナール-ヴィーヒェルトポテンシャルの分母 $R - bold(R) dot bold(v) \/ c$ を $R$ で割ったものと同じ量であることも確かめなさい。],
    [(2)　観測者に見えるのは、視線に垂直な向きの動きです。その向きに動いた距離を $Delta t$ で割ったものを、見かけの速さ $v_upright(a)$ とします。$v_upright(a)$ を $v$、$c$、$alpha$ で表しなさい。$v = 0.80 c$、$cos alpha = 0.80$ のとき、$v_upright(a)$ は $c$ の何倍ですか。],
    [(3)　$v$ を決めて $alpha$ をいろいろに変えると、$v_upright(a)$ はどの向きで最大になりますか。最大の値も求めなさい。],
    [(4)　距離 $4.8 times 10^23$~m の銀河で、かたまりが1年（$3.2 times 10^7$~s）のあいだに、角度で $1.0 times 10^(-7)$~rad だけ動いて見えたとします。見かけの速さは $c$ の何倍ですか。実際の速さは、少なくとも $c$ の何倍ですか。また、何かが光より速く動いたわけではないことを説明しなさい。$c = 3.0 times 10^8$~m/s とします。],
  )
]
