#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": otimes
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第4節 ステップ4 は、抵抗につないだ棒が止まっていく話。第7節の LC 回路と力学の対応の表は、直列の回路どうしの比較。ここは、棒につなぐ部品をコンデンサーやコイルに替え、棒の運動方程式がどう変わるかを比べる（L と C の役が本編の表と入れかわる）。

// 図1：左の端に部品（箱）をつないだレールと棒。磁場は紙面の表から裏（⊗）
#let fig-part = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let h = 1.5
  let xr = 3.1
  let st = (paint: c.ink, thickness: 0.9pt)
  for xx in (0.95, 1.65, 2.35, 3.95, 4.65) {
    for yy in (0.4, 1.0) { otimes((xx, yy), r: 0.07) }
  }
  line((0, h), (5.2, h), stroke: st)
  line((0, 0), (5.2, 0), stroke: st)
  line((0, 0), (0, 0.4), stroke: st)
  line((0, h), (0, h - 0.4), stroke: st)
  rect((-0.45, 0.4), (0.45, h - 0.4), fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.8pt))
  content((0, h / 2), anchor: "center", lab(fill: c.blue)[部品])
  line((xr, -0.15), (xr, h + 0.15), stroke: (paint: c.ink, thickness: 2.4pt))
  content((xr, h + 0.2), anchor: "south", lab[棒（質量 $m$）])
  otimes((4.55, h + 0.35), r: 0.07)
  content((4.7, h + 0.35), anchor: "west", lab(fill: c.green)[$bold(B)$])
  let dm = (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35)
  line((5.4, 0), (5.4, h), stroke: (paint: c.sub, thickness: 0.5pt), mark: dm)
  content((5.5, h / 2), anchor: "west", lab[$ell$])
  line((2.4, -0.4), (4.4, -0.4), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  line((xr, -0.34), (xr, -0.46), stroke: (paint: c.sub, thickness: 0.6pt))
  content((xr, -0.5), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content((4.46, -0.4), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
})

#problem([2], level: "hyojun", title: [棒につなぐ部品を替える：質量になるもの、ばねになるもの], fuda: "20-1, 20-5, 20-7, 18-2", time: [35分], types: ([説明],))[
  水平な面の上に、間隔 $ell$ の長い平行なレールを置き、その上に質量 $m = 0.010$~kg の金属の棒をのせます。左の端には、いろいろな部品をつなぎます（図1）。一様な磁場（大きさ $B$）が、面に垂直に、紙面の表から裏へ向いていて、$B ell = 0.10$~T·m です。抵抗、摩擦、空気の抵抗は無視します。回路の自己インダクタンスも、(2) でつなぐコイルの分のほかは無視します。電流は準定常電流とします。棒の位置 $x$ と速度 $v$ は、右向きを正とします。

  #zu([1], fig-part, [左の端に部品をつないだレールと棒を、上から見た図。磁場（緑）は紙面の表から裏へ向く。$x$ は、棒のはじめの位置から右向きに測る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　電荷のたまっていないコンデンサー（静電容量 $C$）をつなぎ、止まっている棒を、一定の大きさ $F$ の力で右へ引きます。棒の加速度が一定で、$F \/ (m + C B^2 ell^2)$ になることを示しなさい。$C = 1.0$~F なら、加速度は、何もつながないときの何倍ですか。また、棒が $x$ だけ動くあいだに引く力がした仕事が、棒とコンデンサーのエネルギーの和に等しいことを示しなさい。],
    [(2)　コンデンサーのかわりに、自己インダクタンス $L$ のコイルをつなぎます。電流が0のときに、$x = 0$ にある棒に右向きの速度 $v_0$ を与え、そのあとは引きません。電流を $x$ で表し、棒が単振動することを示しなさい。$L = 1.0 times 10^(-4)$~H、$v_0 = 1.0$~m/s のときの、角振動数、棒の振幅、電流の最大値も求めなさい。],
    [(3)　(2) の運動のあいだ、回路を通る磁束の合計（面に垂直な磁場の分と、コイルの電流がつくる磁場の分の和）が変わらないことを示しなさい。また、このことをレンツの法則の言葉で説明しなさい。],
    [(4)　部品が抵抗 $R$、コンデンサー $C$、コイル $L$ のとき、棒が磁場から受ける力を、それぞれ棒の速度、加速度、位置で表しなさい。3つの部品は、棒にとって、力学の何と同じはたらきをしますか。また、実際の回路には抵抗が残ります。(2) の振動がほとんど弱まらずに続くには、残った抵抗が何Ωに比べて十分小さければよいですか。],
  )
]
