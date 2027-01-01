#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 題の変更：目次案の題「回る電荷の電波に、2倍の振動数が混ざるわけ」は (2) の答えを言ってしまうため、変えた。
// 本編との違い：本編の確認問題5.1 と到達テスト2 は、双極子放射の範囲で、回る電荷（双極子）の電場の向きと偏光を求める。到達テスト8(1) は、円の中心のポテンシャル（遅れが一定）。ここは円の外の遠くの点で、遅れた時刻がゆれることを v/c の1次まで入れ、波形のひずみを求める。

// 図1：xy 平面の円を回る電荷と、x 軸の上の遠くの点 P
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 0.9
  let ph = 50deg
  line((-1.4, 0), (4.7, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.2), (0, 1.45), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.5), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((0, 0), radius: b, stroke: (paint: c.blue, thickness: 1pt))
  line((0, 0), (b * calc.cos(ph), b * calc.sin(ph)), stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.18, 0.42), anchor: "center", lab(size: 8pt)[$b$])
  arc((0, 0), start: 0deg, stop: ph, radius: 0.36, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.42, 0.16), anchor: "west", lab(size: 8pt)[$omega t$])
  let q = (b * calc.cos(ph), b * calc.sin(ph))
  arr(q, (q.at(0) - 0.75 * calc.sin(ph), q.at(1) + 0.75 * calc.cos(ph)), color: c.orange, w: 1pt, s: 0.4)
  content((q.at(0) - 0.75 * calc.sin(ph) + 0.12, q.at(1) + 0.75 * calc.cos(ph) + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$v$])
  circle(q, radius: 0.08, fill: c.blue, stroke: none)
  content((q.at(0) + 0.12, q.at(1) + 0.02), anchor: "west", lab(size: 8pt, fill: c.blue)[$q$])
  line((2.55, -0.12), (2.62, 0.12), stroke: (paint: c.sub, thickness: 0.6pt))
  line((2.67, -0.12), (2.74, 0.12), stroke: (paint: c.sub, thickness: 0.6pt))
  circle((4.1, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((4.1, 0.12), anchor: "south", lab(size: 8pt)[P])
  line((0, -1.05), (4.1, -1.05), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((2.6, -0.98), anchor: "south", lab(size: 8pt)[$r$（とても遠い）])
})

#problem([5], level: "hatten", title: [回る電荷の電波は、正弦波からどうずれるか], fuda: "28-3, 28-5, 28-9", time: [75分], types: ([長い計算], [作図]))[
  電荷 $q$ が、$x y$ 平面の、原点を中心とする半径 $b$ の円の上を、一定の速さ $v$（光より遅い）で回り、時刻 $t$ に点 $(b cos omega t, b sin omega t, 0)$ にあります（$v = b omega$）。$x$ 軸の上の遠くの点 P に届く電波を調べます（図1）。原点から P までの距離 $r$ は、$b$ と波長 $2 pi c \/ omega$ のどちらよりもずっと長いとします。

  P に届く時刻から、原点から P まで光が進む時間を引いた $t' = t - r \/ c$ を、時刻のかわりに使います（$t'$ の「$'$」は微分ではありません）。

  #zu([1], fig1, [円を回る電荷と、遠くの点 P（縮尺は正しくない）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　P のベクトルポテンシャルの $y$ 成分 $A_y$ を、遅れた時刻 $t_upright(r)$ の関数として求めなさい。また、$t_upright(r)$ と $t'$ の関係を式で書きなさい。$1 \/ r$ より速く小さくなる項は捨てます。$v \/ c$ は、まだ小さいとしません。],
    [(2)　$v \/ c$ が小さいとして、1次の項まで残し、P の電場の $y$ 成分 $E_y$ を $t'$ の関数として求めなさい。双極子放射の式から求めた電場にはない波は、どんな振動数で、どんな原因から、それぞれどれだけずつ生まれますか。$v = 0.10 c$ のとき、その波の振れ幅と強度は、もとの波のそれぞれ何倍ですか。],
    [(3)　$v = 0.10 c$ として、$E_y$ の1周期分の波形を、双極子放射だけの波形と重ねて描きなさい。電場が最も強くなるのは、電荷がどこで、どちらへ動いているときに出た電波が届いたときですか。また、$z$ 軸の上の遠くの点では、$v \/ c$ の1次のずれが現れません。その理由を説明しなさい。],
  )
]
