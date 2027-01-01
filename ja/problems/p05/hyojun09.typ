#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題10.4 は直線の上の台車がくっつく衝突、例題「腕を縮めて速く回る」は1つの物体の半径が変わる。ここは回転どうしのくっつく衝突で、失われるエネルギーを文字で導き、直線の衝突と1つずつ対応させる。

// 図1：同じ軸に通した2枚の円板。上の B を、回っている A の上に落とす
#let fig-discs = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let disc(y, t, rx, ry, col, coll) = {
    let g = (paint: col, thickness: 0.9pt)
    let pts = range(0, 41).map(i => { let a = 180deg + 180deg * i / 40; (rx * calc.cos(a), y - t + ry * calc.sin(a)) })
    line((-rx, y), ..pts, (rx, y), fill: coll, stroke: g)
    circle((0, y), radius: (rx, ry), fill: coll, stroke: g)
  }
  // 軸（下の部分）
  line((0, -1.0), (0, 0), stroke: (paint: c.sub, thickness: 2.2pt))
  disc(0, 0.34, 2.1, 0.5, c.blue, c.blue-l)
  line((0, 0), (0, 1.25), stroke: (paint: c.sub, thickness: 2.2pt))
  disc(1.45, 0.2, 2.1, 0.5, c.orange, c.orange-l)
  line((0, 1.45), (0, 2.5), stroke: (paint: c.sub, thickness: 2.2pt))
  content((0.15, 2.4), anchor: "west", lab(size: 8pt, fill: c.sub)[なめらかな軸])
  // 回る向き（A）
  curve(a => (1.55 * calc.cos(a), 0.34 * calc.sin(a)), 215deg, 325deg, stroke: (paint: c.red, thickness: 1.2pt), mark: (end: "stealth", fill: c.red, scale: 0.5))
  content((2.3, -0.15), anchor: "west", lab(fill: c.blue)[A：4.0 kg、30 rad/s])
  content((2.3, 1.38), anchor: "west", lab(fill: c.orange)[B：2.0 kg、止まっている])
  arr((-2.45, 1.4), (-2.45, 0.55), color: c.ink, w: 1.0pt)
  content((-2.55, 1.0), anchor: "east", lab(size: 8pt)[そっと落とす])
})

#problem([9], level: "hyojun", title: [回る円板どうしの、くっつく衝突], fuda: "5-2, 5-5, 5-9", time: [35分], types: ([説明],))[
  同じ鉛直な軸に、2枚の一様な円板 A と B が通してあります（図1）。A は質量 4.0 kg、B は質量 2.0 kg で、半径はどちらも 0.50 m です。A が角速度 30 rad/s で回っているところへ、止まっている B をそっと落として重ねると、触れ合う面の摩擦で A は遅く、B は速くなり、やがて2枚は同じ角速度で回るようになります。

  軸は細くてなめらかで、軸の穴は無視できます。空気の抵抗も無視します。角速度は、A がはじめに回っている向きを正とします。

  #zu([1], fig-discs, [回っている円板 A の上に、同じ軸に通した円板 B を落とす。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　一般に、A と B の軸のまわりの慣性モーメントを $I_1$、$I_2$、重ねる前の角速度を $omega_1$、$omega_2$ とします。同じ角速度になったあとの角速度 $omega$ と、それまでに失われる運動エネルギー $Q$ を、$I_1$、$I_2$、$omega_1$、$omega_2$ で表しなさい。],
    [(2)　図1の数値を入れて、あとの角速度、はじめとあとの運動エネルギー、失われる運動エネルギーを求めなさい。],
    [(3)　直線の上で、質量 $m_1$、$m_2$、速度 $v_1$、$v_2$ の2つの物体が、ぶつかってくっつく場合とくらべます。何が何に置きかわっているかを表にまとめ、同じ形になる理由を説明しなさい。],
    [(4)　2枚の面のあいだにはたらく摩擦の、軸のまわりのトルクの大きさが 2.5 N·m で一定だとします。同じ角速度になるまでに何秒かかりますか。また、このトルクの大きさがちがっていても、あとの角速度と失われる運動エネルギーは変わりません。その理由を説明しなさい。],
    [(5)　運動エネルギーがすべて失われるのは、B をはじめにどのように回しておいたときですか。],
  )
]
