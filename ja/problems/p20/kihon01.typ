#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：ステップ3〜5・確認問題1.1（平行なレール）は、起電力も抵抗も一定。確認問題1.3 は正方形の導線が磁場に入る場面。ここは V 字のレールで、棒の長さも回路の抵抗も時刻とともに増え、割り算すると電流だけが一定に残る。押す力と熱の仕事率は増える。
// 目次案からの変更：目安を 15分→20分（起電力を2通りで求め、回路の抵抗・力・仕事率まで進むため）。

// 図1：V字のレール（開きは x 軸の両側に 30° ずつ）と、右へ動く棒。磁場は紙面の表から裏（⊗、緑）
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let k = calc.tan(30deg)
  let xb = 2.9
  let xe = 3.9
  // 磁場の印（レール・棒・軸の線にかからない位置）
  for p in ((1.35, 0.35), (1.35, -0.35), (2.15, 0.4), (2.15, -0.4), (2.15, 0.9), (2.15, -0.9), (0.55, 1.15), (0.55, -1.15), (1.35, 1.45), (1.35, -1.45), (3.55, 0.6), (3.55, -0.6), (3.55, 1.35), (3.55, -1.35)) {
    otimes(p, r: 0.08)
  }
  content((-0.05, 1.15), anchor: "east", lab(fill: c.green)[$bold(B)$（紙面の奥へ）])
  arr((0.0, 1.15), (0.42, 1.15), color: c.green, w: 0.4pt, s: 0.3)
  // x 軸
  line((-0.5, 0), (4.6, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // レール
  line((xe, k * xe), (0, 0), (xe, -k * xe), stroke: (paint: c.ink, thickness: 1pt))
  content((xe + 0.05, k * xe), anchor: "west", lab(size: 8pt)[レール])
  // 棒
  line((xb, -k * xb - 0.3), (xb, k * xb + 0.3), stroke: (paint: c.ink, thickness: 2.4pt))
  content((xb, k * xb + 0.36), anchor: "south", lab(size: 8pt)[棒])
  arr((xb + 0.06, 0.28), (xb + 0.95, 0.28), color: c.red, w: 1.2pt)
  content((xb + 1.0, 0.3), anchor: "west", lab(fill: c.red)[$bold(v)$])
  // 角と O
  arc((0, 0), start: 0deg, stop: 30deg, radius: 0.72, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  arc((0, 0), start: 0deg, stop: -30deg, radius: 0.72, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.9, 0.22), lab(size: 8pt)[$alpha$])
  content((0.9, -0.22), lab(size: 8pt)[$alpha$])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((-0.08, -0.1), anchor: "north-east", lab[O])
  // 位置
  line((0, -2.3), (xb, -2.3), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  line((0, -0.12), (0, -2.4), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((xb, -2.05), (xb, -2.4), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((xb / 2, -2.36), anchor: "north", lab(size: 8pt, fill: c.sub)[$v t$])
})

#problem([1], level: "kihon", title: [V字のレールの上を走る棒], fuda: "20-1", time: [20分], types: ([説明],))[
  水平な面の上に、点 O で開いた V 字の形のレールがあります（図1）。レールは2本のまっすぐな導線で、O でつながっていて、$x$ 軸の両側に、それぞれ $x$ 軸と角 $alpha$ をなしてのびています。レールの上に、まっすぐな導線の棒を $x$ 軸に垂直に渡し、$+x$ の向きに一定の速さ $v$ で動かします。棒は時刻0に O を通り、$t > 0$ で考えます。一様な磁場（大きさ $B$）が、紙面の表から裏への向きにあります。

  #zu([1], fig-k01, [真上から見た V 字のレールと棒。棒は、いつも $x$ 軸に垂直なまま右へ動く。磁場（緑）は紙面の表から裏への向き。])

  レールも棒も、長さあたりの抵抗は同じ $r$ です。棒とレールは、ふれているところで電気がつながり、そこの抵抗と摩擦は無視します。回路の自己インダクタンスも無視します。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　時刻 $t$ の起電力の大きさを、次の2通りで求め、一致することを確かめなさい。1つは、棒にそった $bold(v) times bold(B)$ の線積分、もう1つは、回路を通る磁束の変わり方です。電流は、上から見てどちら回りに流れますか。],
    [(2)　電流の大きさ $I$ を求め、時刻によらないことを示しなさい。$alpha = 30 degree$、$B = 0.30$~T、$v = 1.0$~m/s、$r = 0.50 thin Omega"/m"$ のときの値も求めなさい。起電力は時刻とともに増えるのに、電流が増えない理由を、言葉で説明しなさい。],
    [(3)　棒の速さを一定に保つために、棒を押す力の大きさを、時刻 $t$ の式で表しなさい。(2) の数値で $t = 1.0$~s のときの値も求めなさい（$1 \/ sqrt(3) = 0.577$）。また、この力の仕事率が、回路で熱に変わる仕事率に等しいことを示しなさい。電流が一定なのに、熱の仕事率が増えていくのはなぜですか。],
  )
]
