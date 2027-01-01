#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": battery, resistor, otimes
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第1節 ステップ4・確認問題1.1 は手で押す棒（発電）、第4節 ステップ4 は止まっていく棒、到達テスト1 は重力ですべり下りる棒。ここは電池で棒を動かす向きで、速さの上限、電池の仕事の半分が熱になること、荷を引く仕事率の最大を求める。

// 図1：左の端に電池をつないだレールと棒を、上から見た図。磁場は紙面の表から裏（⊗）。
#let fig-motor = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let h = 1.5
  let xr = 3.3
  for xx in (0.75, 1.5, 2.25, 4.1, 4.75) {
    for yy in (0.4, 0.95) { otimes((xx, yy), r: 0.07) }
  }
  battery((0, 0), (0, h))
  content((-0.32, h / 2), anchor: "east", lab[$cal(E)_0$])
  resistor((0, h), (2.0, h), len: 0.7, amp: 0.1, w: 0.9pt)
  content((1.0, h + 0.17), anchor: "south", lab[$R$])
  line((2.0, h), (5.2, h), stroke: (paint: c.ink, thickness: 0.9pt))
  line((0, 0), (5.2, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  line((xr, -0.15), (xr, h + 0.15), stroke: (paint: c.ink, thickness: 2.4pt))
  content((xr, h + 0.2), anchor: "south", lab[棒（質量 $m$）])
  otimes((4.55, h + 0.35), r: 0.07)
  content((4.7, h + 0.35), anchor: "west", lab(fill: c.green)[$bold(B)$])
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((5.4, 0), (5.4, h), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((5.5, h / 2), anchor: "west", lab[$ell$])
  arr((xr, -0.4), (xr + 0.9, -0.4), color: c.sub, w: 0.8pt, s: 0.45)
  content((xr + 0.96, -0.4), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$ の正の向き（右）])
})

#problem([1], level: "hyojun", title: [電池で走る棒：速さの上限と、エネルギーのゆくえ], fuda: "20-1, 20-4, 3-4", time: [35分], types: ([説明],))[
  水平な面の上に、間隔 $ell$ の長い平行なレールを置き、左の端に起電力 $cal(E)_0$ の電池をつなぎます。質量 $m$ の金属の棒を、レールに垂直にのせて、静かに放します（図1）。面に垂直な一様な磁場（大きさ $B$）が、紙面の表から裏へ向いています。回路の抵抗の合計は $R$ で、棒が動いても変わりません。レールは十分に長く、摩擦、空気の抵抗、回路の自己インダクタンスは無視します。電流は準定常電流とします。

  数値は、$cal(E)_0 = 1.5$~V、$B = 0.50$~T、$ell = 0.20$~m、$R = 0.50 thin Omega$、$m = 0.020$~kg とします。

  #zu([1], fig-motor, [左の端に電池をつないだレールと棒を、上から見た図。電池の長い線のほうが正の極で、回路の抵抗は $R$ にまとめて描いた。磁場（緑）は紙面の表から裏へ向く。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　棒が右へ動き出すことを確かめなさい。次に、棒の速さが $v$ のときの電流を求め、運動方程式を解いて $v(t)$ を求めなさい。十分時間がたったあとの速さ $v_infinity$ と、そこへ近づく時間の目安 $tau$ の値も答えなさい。],
    [(2)　棒を放してから十分時間がたつまでに、電池がする仕事の合計と、抵抗で出る熱の合計を、$m$ と $v_infinity$ で表しなさい。残りのエネルギーはどこにありますか。また、抵抗 $R$ を2倍にすると、熱の合計は変わりますか。],
    [(3)　棒に糸で荷をつなぎ、一定の大きさ $f$ の力に逆らって荷を引かせます。一定になったあとの速さ $v_f$ を求め、電池の仕事のうち荷を引く仕事になる割合が $v_f \/ v_infinity$ であることを示しなさい。また、荷を引く仕事率がいちばん大きくなるときの、$f$、$v_f$、電流、仕事率を求めなさい。],
    [(4)　磁場は、動く電荷に仕事をしません。それなのに、磁場から力を受けた棒が、荷を引く仕事をできるのはなぜですか。棒の中の電荷の速度を、棒といっしょに右へ動く分 $bold(v)$ と、棒にそって動く分 $bold(u)$ に分けて説明しなさい。],
  )
]
