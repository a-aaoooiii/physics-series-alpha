#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「同軸ケーブルが運ぶエネルギー」・確認問題4.3・到達テスト4 は、同軸の形で、負荷へ届く側だけを調べる。ここは平らな帯で、電池の側から出ていく流れ、途中、抵抗の側へ入る流れを閉じた面で勘定し、電池の向きを逆にしてもエネルギーの向きが変わらない理由を問う。

// 図1：横から見た図。上下の帯、左の電池の板、右の抵抗の板、電流の向き
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (X, h) = (3.6, 0.75)
  rect((-X, -h), (-X + 0.35, h), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1pt))
  rect((X - 0.35, -h), (X, h), fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  line((-X, h), (X, h), stroke: (paint: c.ink, thickness: 2.6pt))
  line((-X, -h), (X, -h), stroke: (paint: c.ink, thickness: 2.6pt))
  content((-X - 0.15, -0.1), anchor: "east", lab(fill: c.orange, w: 62pt, al: right)[電池の板\ （起電力 $V$）])
  content((X + 0.12, 0), anchor: "west", lab[抵抗の板])
  content((-X - 0.15, h + 0.02), anchor: "east", lab(size: 8pt, fill: c.orange)[正の極])
  arr((-0.6, h + 0.22), (0.6, h + 0.22), color: c.orange, w: 1.1pt, s: 0.5)
  content((0, h + 0.3), anchor: "south", lab(fill: c.orange)[$I$])
  arr((0.6, -h - 0.22), (-0.6, -h - 0.22), color: c.orange, w: 1.1pt, s: 0.5)
  content((0, -h - 0.3), anchor: "north", lab(fill: c.orange)[$I$])
  arr((X - 0.6, 0.4), (X - 0.6, -0.4), color: c.orange, w: 1.1pt, s: 0.5)
  arr((-X + 0.6, -0.4), (-X + 0.6, 0.4), color: c.orange, w: 1.1pt, s: 0.5)
  arr((1.7, 0), (1.7, h - 0.05), color: c.sub, w: 0.6pt, s: 0.4)
  arr((1.7, 0), (1.7, -h + 0.05), color: c.sub, w: 0.6pt, s: 0.4)
  content((1.62, 0), anchor: "east", lab(size: 8pt)[間隔 $d$])
})

#problem([6], level: "kihon", title: [電池から抵抗まで、エネルギーの地図を描く], fuda: "21-4, 19-8", time: [20分], types: ([作図], [説明]))[
  幅 $w$ の長い導体の帯が2枚、間隔 $d$ で平行に向かい合っています。$d$ は $w$ よりずっと小さく、帯の抵抗は0です。左の端には起電力 $V$ の電池の板を、右の端には抵抗の板を、どちらも帯の幅いっぱいにはさみます（図1）。上の帯が電池の正の極につながっています。一定の電流 $I$ が、幅いっぱいに一様に、上の帯を右へ、抵抗の板を下へ、下の帯を左へ、電池の板を上へ流れています。

  #zu([1], fig-k06, [2枚の帯、電池の板、抵抗の板を横から見た図。帯の幅 $w$ は、紙面に垂直な向き。])

  端の近くの場の乱れは無視し、2枚の帯にはさまれた場所の外では、電場も磁場も0とします。次の2つのことは、使ってかまいません。
  - 広い面に面電流密度 $K$（幅 1 m あたりの電流）の電流が流れると、面の両側に、大きさ $mu_0 K \/ 2$ の磁場ができる。
  - 電場と磁場が時間によらないとき、閉じた面から出ていくエネルギーは、毎秒 $integral.surf (bold(S) dot hat(bold(n))) dif S = -integral bold(J) dot bold(E) dif V$ である（$bold(S) = bold(E) times bold(B) \/ mu_0$、右辺は面の中での体積積分）。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　帯のあいだの電場 $bold(E)$、磁場 $bold(B)$、ポインティングベクトル $bold(S)$ の大きさを求め、向きを、横から見た図に描き入れなさい。],
    [(2)　電池の板を囲む閉じた面、帯の途中（2枚の帯と、そのあいだ）を囲む閉じた面、抵抗の板を囲む閉じた面から出ていくエネルギーは、それぞれ毎秒いくらですか。それぞれの場所の $bold(J) dot bold(E)$ の符号と合っていることも確かめなさい。],
    [(3)　電池の向きを逆にすると、$bold(E)$、$bold(B)$、$bold(S)$ の向きはどうなりますか。電池を交流の電源に替えても、エネルギーが、行ったり来たりせずに、いつも抵抗のほうへ届く理由を説明しなさい。交流はゆっくりで、各時刻の場は、その時刻の電圧と電流から (1) と同じ式で決まるとします。],
  )
]
