#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.3 は、片側が無限の壁の井戸を、sin と指数関数をつないで解く。ここは箱のまんなかの床が高く、エネルギーがちょうど床の高さになる特別な場合だけを使って、平らな波・直線の波という形から条件を出し、床の高さで波の曲がり方が変わることを見る。

// 図1：箱の中のポテンシャル。壁は x = ±(b + c)、|x| < b の床が V1。図は b = c で描く。
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.5
  let h = 1.0
  rect((-2 * s - 0.35, 0), (-2 * s, 2.0), fill: c.gray-l, stroke: none)
  rect((2 * s, 0), (2 * s + 0.35, 2.0), fill: c.gray-l, stroke: none)
  line((-2 * s, 2.0), (-2 * s, 0), (-s, 0), (-s, h), (s, h), (s, 0), (2 * s, 0), (2 * s, 2.0), stroke: 1.4pt + c.ink)
  for (v, t) in ((-2, [$-(b + c)$]), (-1, [$-b$]), (0, [$0$]), (1, [$b$]), (2, [$b + c$])) {
    line((v * s, 0), (v * s, -0.08), stroke: 0.5pt + c.sub)
    content((v * s, -0.12), anchor: "north", lab(size: 8pt)[#t])
  }
  content((0, h + 0.08), anchor: "south", lab(size: 8pt)[床の高さ $V_1$])
  content((-1.5 * s, 0.08), anchor: "south", lab(size: 8pt)[$V = 0$])
  content((1.5 * s, 0.08), anchor: "south", lab(size: 8pt)[$V = 0$])
  content((2 * s + 0.45, 1.6), anchor: "west", lab(size: 8pt, fill: c.sub)[無限に高い壁])
  arr((2 * s + 0.75, 0), (3 * s + 0.4, 0), color: c.sub, w: 0.5pt, s: 0.4)
  content((3 * s + 0.45, 0), anchor: "west", lab(size: 8pt)[$x$])
})

#problem([4], level: "kihon", title: [まんなかが平らな波動関数], fuda: "39-3, 39-4", time: [20分], types: ([作図], [説明]))[
  $x = plus.minus (b + c)$ に無限に高い壁がある箱の中に、質量 $m$ の粒子を閉じこめます。箱のまんなかの $|x| < b$ では床が $V_1$（$> 0$）だけ高く、両側の幅 $c$ の部分では $V = 0$ です（図1）。$V_1$ の値によっては、束縛状態のエネルギー $E$ が、ちょうど $V_1$ に等しくなります。
  #zu([1], fig-k04, [まんなかの床が高い箱。$V$ のとびは有限なので、$x = plus.minus b$ で $phi$ と $phi'$ はつながる。])
  $V$ が左右対称なので、束縛状態は偶関数か奇関数です。また、下から $n$ 番目の状態の節は $n - 1$ 個です（壁は節に数えません）。これらは使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　基底状態のエネルギーが、ちょうど $V_1$ に等しいとします。このとき、$|x| < b$ で $phi$ はどんな形ですか。それを使って $V_1$ を求めなさい。],
    [(2)　(1) の $V_1$ は、まんなかの幅 $b$ によりません。$b$ を広げてもエネルギーが変わらない理由を、まんなかでの粒子の運動エネルギーから説明しなさい。また、粒子が $|x| < b$ に見つかる確率を求めなさい。],
    [(3)　$b = c$ とし、エネルギーを $epsilon = ℏ^2 \/ (2 m c^2)$ を単位に測ります。$V_1 = 0$、$1 epsilon$、$2.47 epsilon$、$6 epsilon$ のとき、基底状態のエネルギーは順に $0.62 epsilon$、$1.41 epsilon$、$2.47 epsilon$、$4.29 epsilon$ です。4つの $phi$ の形を並べて描き、まんなかでの曲がり方が何で決まるかを答えなさい。],
    [(4)　こんどは、奇関数の状態のエネルギーが $V_1$ に等しいとします。$k = sqrt(2 m V_1) \/ ℏ$ として、$tan k c = -k b$ を導きなさい。$b = c$ のとき、この式のいちばん小さい解は $k c = 2.03$ です。$V_1$ を $epsilon$ で表し、この状態が下から何番目かを答えなさい。],
  )
]
