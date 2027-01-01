#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第7節のステップ1・2 は輪の遠くの点、確認問題1.2 は長い直線導線の外の場。ここは輪の中心（近く）の磁場を遅れを入れて求め、遅れの1次の分が打ち消し合うことを式・グラフ・数値で確かめる。

// 図1：真上から見た輪。中心の近くの点 P(s, 0, 0) と、輪の上の点（角 φ'）
#let fig-ring = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.75
  let s = 0.78
  let al = 58deg
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.2, 0), (2.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.0), (0, 2.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  circle((0, 0), radius: b, stroke: (paint: c.orange, thickness: 1.6pt))
  let q = (b * calc.cos(al), b * calc.sin(al))
  line((0, 0), q, stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.5 * q.at(0) - 0.1, 0.5 * q.at(1) + 0.08), anchor: "south-east", lab[$b$])
  line((s, 0), q, stroke: (paint: c.blue, thickness: 1.0pt))
  content((0.5 * (s + q.at(0)) + 0.1, 0.5 * q.at(1)), anchor: "west", lab(fill: c.blue)[$R$])
  arc((0, 0), start: 0deg, stop: al, radius: 0.3, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.44, 0.22), lab(size: 8pt)[$phi'$])
  // 電流の小さな部分
  arr(q, (q.at(0) - 0.62 * calc.sin(al), q.at(1) + 0.62 * calc.cos(al)), color: c.orange, w: 1.4pt, s: 0.5)
  content((q.at(0) - 0.5, q.at(1) + 0.42), anchor: "south", lab(fill: c.orange)[$dif bold(l)'$])
  circle(q, radius: 0.05, fill: c.ink, stroke: none)
  circle((s, 0), radius: 0.055, fill: c.ink, stroke: none)
  content((s, -0.1), anchor: "north", lab[P])
  content((-0.08, -0.1), anchor: "north-east", lab[O])
  content((-1.3, -1.3), anchor: "north-east", lab(fill: c.orange)[$I(t)$])
})

#problem([1], level: "hyojun", title: [輪の中心の磁場：遅れはどこで打ち消し合うか], fuda: "28-1, 19-5", time: [35分], types: ([長い計算], [説明]))[
  半径 $b$ の円形の導線を $x y$ 平面に置き、中心を原点 O とします（図1）。導線には、時刻とともに変わる電流 $I(t)$ が流れます。$b$ は、電流の変化が出す波の波長よりずっと短く、電流は輪のどこでも同じとします。電荷はどこにもたまらないので、スカラーポテンシャルは0です。ベクトルポテンシャルは、輪の小さな部分 $dif bold(l)'$ から調べる点までの距離を $R$ として、次の式です。
  $ bold(A)(t) = mu_0 / (4 pi) integral.cont (I(t - R \/ c)) / R dif bold(l)' $

  電流が時刻によらないとき、中心の磁場は $+z$ の向きで、大きさ $mu_0 I \/ (2 b)$ です。電流が変わるとき、この式をどう直せばよいかを調べます。以下では $t_b = t - b \/ c$ と書きます。

  #zu([1], fig-ring, [真上（$+z$ の側）から見た輪。電流は反時計回りを正とする。点 P は中心から $s$ だけ離れている。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　中心の近くの点 P $(s, 0, 0)$（$s << b$）での $bold(A)$ を、$s$ の1次まで求め、$I(t_b)$ と $dot(I)(t_b)$ で表しなさい。],
    [(2)　中心の磁場 $B(t)$（$z$ 成分）を求めなさい。電流が時刻によらないとき、円電流の式に戻ることも確かめなさい。],
    [(3)　時刻0までは電流が流れず、時刻0から $I = alpha t$（$alpha$ は正の定数）で増えていくとします。$B(t)$ を求め、グラフに描きなさい。$t > b \/ c$ では、円電流の式に#strong[今の]電流 $alpha t$ を入れた値とぴったり同じになります。それでも、電流の知らせが光より速く届いたわけではないことを説明しなさい。],
    [(4)　なめらかに変わる電流 $I(t)$ について、(2) の結果を $b \/ c$ の2次まで展開し、今の電流を入れた値 $mu_0 I(t) \/ (2 b)$ からのずれを求めなさい。次に、$b = 0.10$~m の輪に、振れ幅 $I_0$、振動数 30 MHz の正弦波の電流を流します。円電流の式に「遅れた電流 $I(t_b)$」を入れたときと、「今の電流 $I(t)$」を入れたときの、(2) の値からのずれの振れ幅は、それぞれ $mu_0 I_0 \/ (2 b)$ の何%ですか（$c = 3.00 times 10^8$~m/s）。],
  )
]
