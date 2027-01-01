#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「静かにはなした三角の山」は速度0、確認問題3.3・到達テスト3(2) は形が0で速度だけ。ここは形と速度の両方があり、「片側へだけ進む」という結果から、はじめの速度を逆に決める。

// 図1：時刻0の形 u0(x)。高さ h、底の半幅 b
#let fig-k03 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.6
  let h = 1.2
  line((-3.2 * sx, 0), (3.2 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.2 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-3.0 * sx, 0), (-sx, 0), (0, h), (sx, 0), (3.0 * sx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
  line((0, 0), (0, h), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.1, 0.42), anchor: "west", lab(size: 8pt, fill: c.sub)[$h$])
  for (x, l) in ((-1, [$-b$]), (0, [0]), (1, [$b$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: st)
    content((x * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  content((0.62 * sx, 0.72), anchor: "west", lab(size: 8pt, fill: c.blue)[$u_0(x)$])
})

#problem([3], level: "kihon", title: [片側へだけ進む山を作る], fuda: "11-3", time: [20分], types: ([作図], [説明]))[
  波の速さが $v$ の、長い弦があります。時刻0に、弦を、高さ $h$、底の半幅 $b$ の三角の山の形 $u_0(x)$ にします（図1）。山を静かにはなす（どの点の速度も0ではなす）と、山は2つに分かれて左右へ進みます。ところが、弦の各点に、うまく選んだ速度 $w_0(x)$ をつけてはなすと、山は分かれずに、片側へだけ進みます。

  #zu([1], fig-k03, [時刻0の弦の形 $u_0(x)$。高さ $h$、底の半幅 $b$ の三角の山。])

  弦は波動方程式に従い、そのどんな解も $u(x, t) = f(x - v t) + g(x + v t)$ と書けることを使ってかまいません。山の角は、ほんの少し丸めてあると考え、グラフでは角のまま描いてよいものとします。「′」は、かっこの中の1つの変数での微分を表します。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　山全体が、形を変えずに右へだけ進むようにするには、$w_0(x) = -v u'_0 (x)$ とすればよいことを示しなさい。図1 の山について、$w_0(x)$ のグラフを描きなさい。],
    [(2)　速度をその半分の $w_0(x) = -(1 \/ 2) v u'_0 (x)$ にしてはなすと、どうなりますか。$u(x, t)$ を $u_0$ で表し、時刻 $t = 2 b \/ v$ の弦の形を描きなさい。],
    [(3)　山を左へだけ進ませるには、$w_0(x)$ をどう選べばよいですか。また、その速度で山が左へ動く理由を、2つの斜面の弦の点が、それぞれ上と下のどちらへ動くかを使って説明しなさい。],
  )
]
