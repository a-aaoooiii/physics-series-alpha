#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節の本文は、単位ベクトル r̂ の場のラプラシアンで注意をうながす。確認問題7.2(1) は、直交座標の成分で回転の回転を計算する。到達テスト6 は、式の決まった渦の場の回転を求める。ここは φ̂ の向きの場のラプラシアンを作り、2つの円筒の表面の条件から流れそのものを決め、羽根車が逆に回る理由を説明する。

// 図1：2つの円筒の断面（z 軸の正の側から見た図）。b = 2a
#let fig-cyl = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b) = (0.85, 1.7)
  circle((0, 0), radius: b + 0.18, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt))
  circle((0, 0), radius: b, fill: c.blue-l, stroke: (paint: c.ink, thickness: 1pt))
  circle((0, 0), radius: a, fill: c.gray-l, stroke: (paint: c.ink, thickness: 1pt))
  curve(u => (0.42 * calc.cos(u), 0.42 * calc.sin(u)), 20deg, 150deg, n: 30, stroke: (paint: c.red, thickness: 1.2pt))
  arr((0.42 * calc.cos(146deg), 0.42 * calc.sin(146deg)), (0.42 * calc.cos(158deg), 0.42 * calc.sin(158deg)), color: c.red, w: 1.2pt)
  content((0, 0.46), anchor: "south", lab(fill: c.red)[$Omega$])
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((0, 0), (a * calc.cos(-25deg), a * calc.sin(-25deg)), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((0.46, -0.3), anchor: "north", lab[$a$])
  line((0, 0), (b * calc.cos(-110deg), b * calc.sin(-110deg)), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.5, -1.1), anchor: "east", lab[$b$])
  content((2.15, 0.9), anchor: "west", lab[外側の円筒（止まっている）])
  line((2.1, 0.9), (1.72, 0.72), stroke: (paint: c.sub, thickness: 0.5pt))
  content((2.15, 0.2), anchor: "west", lab(fill: c.blue)[水])
  line((2.1, 0.2), (1.3, 0.1), stroke: (paint: c.sub, thickness: 0.5pt))
  content((2.15, -0.5), anchor: "west", lab[内側の円筒（角速度 $Omega$ で回る）])
  line((2.1, -0.5), (0.7, -0.12), stroke: (paint: c.sub, thickness: 0.5pt))
})

#problem([8], level: "hyojun", title: [回る2つの円筒のあいだの水], fuda: "16-2, 16-6, 16-7", time: [35分], types: ([長い計算], [説明]))[
  $z$ 軸を軸とする、半径 $a$ と $b$（$a < b$）の2つの長い円筒があり、あいだは水で満たされています（図1）。内側の円筒は、一定の角速度 $Omega$（$Omega > 0$）で反時計回りに回り、外側の円筒は止まっています。円筒の表面に触れている水は、表面と同じ速度で動きます。

  円筒は十分に長いので、水の速度は、円筒座標で $bold(v) = f(s) hat(bold(phi))$ と書けるとします。$nabla^2 bold(v)$ は、直交座標の成分ごとのラプラシアン $(nabla^2 v_x, nabla^2 v_y, nabla^2 v_z)$ を表します。

  #zu([1], fig-cyl, [2つの円筒の断面を、$z$ 軸の正の側から見た図。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　公式 $op("rot") (op("rot") bold(v)) = nabla (op("div") bold(v)) - nabla^2 bold(v)$ を使って、次の式を示しなさい（′ は $s$ での微分）。
      $ nabla^2 bold(v) = (f'' + f' / s - f / s^2) hat(bold(phi)) $
      また、$f$ だけのラプラシアン $nabla^2 f$ とちがって、$-f \/ s^2$ の項が加わるのはなぜですか。],
    [(2)　ゆっくりした、時間によらない流れでは、$nabla^2 bold(v) = bold(0)$ が成り立つことを認めて、$f(s)$ を求めなさい。],
    [(3)　水の速度の回転を求めなさい。$b = 2 a$ のとき、軸を $z$ 軸に平行にして水の中に置いた小さな羽根車（直角に組んだ2本の腕の角速度の平均で回る十字）は、どちら向きに、どんな角速度で回りますか。水はどこでも反時計回りに流れているのに、その向きに回る理由を、円にそった循環を使って説明しなさい。],
    [(4)　$a$ と $Omega$ を変えずに、外側の円筒を限りなく大きくすると（$b -> infinity$）、$f$ と回転はそれぞれどうなりますか。],
  )
]
