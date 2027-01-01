#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節 ステップ2・確認問題5.3 は、エネルギーをやりとりする2つの系の、山の頂上と幅。ここはやりとりするのが体積で、圧力がそろうことと仕切りの位置のずれを出し、第1節の「左半分にいる分子の数」の幅と同じ式になる理由まで考える。

// 図1：断熱壁の筒と、動く仕切り
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 8.0
  let H = 1.9
  let xp = 3.1
  let t = 0.16
  rect((-t, -t), (W + t, H + t), fill: c.gray-l, stroke: 0.8pt + c.sub)
  rect((0, 0), (xp, H), fill: c.blue-l, stroke: none)
  rect((xp, 0), (W, H), fill: c.orange-l, stroke: none)
  rect((0, 0), (W, H), stroke: 0.8pt + c.sub)
  rect((xp - 0.07, 0), (xp + 0.07, H), fill: c.ink, stroke: none)
  arr((xp + 0.12, H / 2), (xp + 0.75, H / 2), color: c.ink, w: 0.9pt, s: 0.45)
  arr((xp - 0.12, H / 2), (xp - 0.75, H / 2), color: c.ink, w: 0.9pt, s: 0.45)
  content((xp / 2, 1.55), lab(size: 8.5pt, fill: c.blue)[ヘリウム])
  content((xp / 2, 0.42), lab(size: 8.5pt, fill: c.blue)[$N_1$ 個、体積 $V_1$])
  content(((xp + W) / 2, 1.55), lab(size: 8.5pt, fill: c.orange)[アルゴン])
  content(((xp + W) / 2, 0.42), lab(size: 8.5pt, fill: c.orange)[$N_2$ 個、体積 $V - V_1$])
  line((xp, H + t), (xp, H + 0.42), stroke: 0.5pt + c.sub)
  content((xp, H + 0.46), anchor: "south", lab(size: 8.5pt)[動く仕切り（熱を通す）])
})

#problem([9], level: "kihon", title: [動く仕切り：圧力はなぜそろうか], fuda: "35-4, 35-6, 32-10", time: [20分], types: ([説明],))[
  断熱壁でできた体積 $V$ の筒を、なめらかに動く軽い仕切りで2つに分けます（図1）。仕切りは熱を通しますが、原子は通しません。片方に質量 $m_1$ のヘリウム原子が $N_1$ 個、もう片方に質量 $m_2$ のアルゴン原子が $N_2$ 個入っています。どちらも単原子の理想気体で、全体のエネルギーは $E$ です。仕切りの質量と、仕切り自身の運動は考えません。

  #zu([1], fig-k09, [断熱壁の筒の中の、熱を通す動く仕切り。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　ヘリウムの側の体積が $V_1$ のとき、2つの気体を合わせた全体の状態数（エネルギーは $E$ 以下）が $V_1^(N_1) (V - V_1)^(N_2)$ に比例し、比例の定数が $V_1$ によらないことを説明しなさい。],
    [(2)　いちばん起こりやすい $V_1$ を求めなさい。それが、2つの気体の圧力がそろう条件と同じであることを示しなさい。圧力は $P \/ T = (partial S \/ partial V)_(E, N)$ から求めなさい。原子の重さの違いは、なぜ関係しないのですか。],
    [(3)　(1) の対数を、いちばん起こりやすい $V_1$ のまわりで2次まで展開し、$V_1$ の分布がガウス分布の形になることを示して、その標準偏差 $sigma$ と $V$ の比を求めなさい。長さ 1.0 m の筒に、合わせて $N = 1.0 times 10^(20)$ 個の原子が半分ずつ（$N_1 = N_2 = N \/ 2$）入っているとき、仕切りの位置のずれの大きさは何 m くらいですか。],
    [(4)　仕切りのない容器に分子が $N$ 個あるとき、左半分にいる数の標準偏差 $sigma_n$ は $sqrt(N) \/ 2$ で、$N$ で割ると $1 \/ (2 sqrt(N))$ です。(3) で $N_1 = N_2$ としたときの $sigma \/ V$ が、これと同じになるわけを、言葉で説明しなさい。],
  )
]
