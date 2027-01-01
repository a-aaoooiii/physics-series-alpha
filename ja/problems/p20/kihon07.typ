#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": wire, resistor, inductor, battery
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題5.3 はスイッチを入れて電流が増える場面、確認問題6.3 は電池を外してコイルと抵抗1つを残す場面。ここは並列の抵抗を残したままスイッチを切り、抵抗の両端のポテンシャルの差が電池よりずっと大きくなること、抵抗の電流の向きが逆になることを、切る前後を通したグラフで問う。

// 図1：電池、（閉じた）スイッチ、コイル（L と導線の抵抗 r）、並列の抵抗 R'
#let fig-k07 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 2.7
  let (x1, x2) = (2.7, 5.0)
  battery((0, 0), (0, h))
  content((-0.35, h / 2), anchor: "east", lab(size: 8pt)[電池 6.0 V])
  content((0.3, h / 2 + 0.24), anchor: "west", lab(size: 8pt)[$+$])
  // 閉じたスイッチ
  wire((0, h), (0.7, h))
  circle((0.75, h), radius: 0.045, fill: c.ink, stroke: none)
  circle((1.4, h), radius: 0.045, fill: c.ink, stroke: none)
  line((0.75, h), (1.4, h), stroke: (paint: c.ink, thickness: 1.2pt))
  content((1.08, h + 0.12), anchor: "south", lab(size: 8pt)[スイッチ])
  wire((1.4, h), (x2, h))
  // コイル（L と r）
  rect((x1 - 0.42, 0.22), (x1 + 0.42, h - 0.22), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), radius: 3pt)
  inductor((x1, h), (x1, 1.3), len: 0.8, n: 4)
  resistor((x1, 1.3), (x1, 0), len: 0.6)
  content((x1 + 0.52, 1.9), anchor: "west", lab(size: 8pt)[$L$])
  content((x1 + 0.52, 0.68), anchor: "west", lab(size: 8pt)[$r$])
  content((x1 - 0.5, h / 2), anchor: "east", lab(size: 8pt, fill: c.sub)[コイル])
  // 抵抗 R'
  resistor((x2, h), (x2, 0), len: 0.9)
  content((x2 + 0.2, h / 2), anchor: "west", lab(size: 8pt)[$R'$])
  wire((x2, 0), (0, 0))
  circle((x1, h), radius: 0.045, fill: c.ink, stroke: none)
  circle((x1, 0), radius: 0.045, fill: c.ink, stroke: none)
  // 正の向き
  arr((x2 + 0.95, h / 2 + 0.55), (x2 + 0.95, h / 2 - 0.55), color: c.orange, w: 1pt)
  content((x2 + 1.05, h / 2), anchor: "west", lab(size: 8pt, fill: c.orange)[電流の正の向き])
})

#problem([7], level: "kihon", title: [スイッチを切ると、電池よりずっと高い電圧], fuda: "20-5, 20-6", time: [15分], types: ([作図],))[
  起電力 6.0 V の電池、スイッチ、コイルを直列につなぎ、コイルの両端に、抵抗 $R' = 98 thin Omega$ を並列につなぎます（図1）。コイルの自己インダクタンスは $L = 0.10$~H、コイルの導線の抵抗は $r = 2.0 thin Omega$ です。図では、この2つを分けて描いてあります。電池の中の抵抗、つなぐ導線の抵抗、コイル以外の部分の自己インダクタンスは無視します。電流の変化は、磁場がその時刻の電流で決まるとみなせるほどゆっくりです（準定常電流）。

  #zu([1], fig-k07, [スイッチを入れた状態。コイル（破線の囲み）は、自己インダクタンス $L$ と、導線の抵抗 $r$ をもつ。コイルの電流も $R'$ の電流も、上から下へ流れる向きを正とする。])

  スイッチを入れて十分時間がたち、電流が一定になったあと、時刻0にスイッチを切ります。スイッチは、1 ms よりずっと短い時間で切れ、そのあとは電流を通しません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　スイッチを切る前の、コイルの電流 $I_0$ と、$R'$ の電流を求めなさい。],
    [(2)　スイッチを切ったあとの、コイルの電流 $I(t)$ と時定数を求めなさい。コイルの電流と $R'$ の電流を、切る前から $t = 4$~ms まで、それぞれグラフに描きなさい。切った直後の、$R'$ の両端のポテンシャルの差の大きさは、電池の起電力の何倍ですか。],
    [(3)　スイッチを切ったときにコイルにたくわえられていたエネルギーと、そのうち $R'$ で熱に変わる分を求めなさい。また、$R'$ をつながずにスイッチを切ると、スイッチのすき間に火花が飛びます。その理由を説明しなさい。],
  )
]
