#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題6.2・到達テスト5 は、与えられた f(r) から発散を計算する。ここは逆向きに、半径ごとの流束のグラフの傾きから、湧き出しと吸い込みの場所と発散を読み、f(r) のグラフを自分で描く。

// 図1：F(r) の折れ線。a = 1.25 cm、4πKa = 1.7 cm
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, H) = (1.35, 1.7)
  line((-0.25, 0), (5.1 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.25), (0, H + 0.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.1 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  content((0, H + 0.81), anchor: "south", lab(size: 8pt, fill: c.sub)[$F$])
  for (k, t) in ((1, [$a$]), (2, [$2 a$]), (3, [$3 a$]), (4, [$4 a$])) {
    if k in (2, 3) { line((k * sx, 0), (k * sx, H), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed")) }
    line((k * sx, -0.06), (k * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  line((0, H), (2 * sx, H), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  content((-0.12, H), anchor: "east", lab(size: 8pt, fill: c.sub)[$4 pi K a$])
  content((-0.12, -0.05), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  line((0, 0), (sx, 0), (2 * sx, H), (3 * sx, H), (4 * sx, 0), (4.85 * sx, 0), stroke: (paint: c.blue, thickness: 1.7pt))
})

#problem([6], level: "kihon", title: [流束のグラフから、湧き出しを読む], fuda: "15-6", time: [20分], types: ([作図], [説明]))[
  原点を中心に、まわりへ対称に広がる流れがあります。流れを表す場は $bold(A) = f(r) hat(bold(r))$ の形です（$r$ は原点からの距離、$hat(bold(r))$ は原点から外へ向かう単位ベクトル）。半径 $r$ の球面を通って外へ出ていく流束 $F(r)$ を測ったところ、図1の折れ線になりました。$a$ と $K$ は正の定数で、区間ごとの式は次のとおりです。
  $ F(r) = cases(0 & quad (0 < r < a), 4 pi K (r - a) & quad (a < r < 2 a), 4 pi K a & quad (2 a < r < 3 a), 4 pi K (4 a - r) & quad (3 a < r < 4 a), 0 & quad (r > 4 a)) $

  #zu([1], fig-k06, [半径 $r$ の球面を通って外へ出ていく流束 $F(r)$。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　薄い球の殻に入る流束と、出ていく流束を比べて、湧き出しのある領域、吸い込みのある領域、どちらもない領域を、グラフから答えなさい。],
    [(2)　5つの領域のそれぞれで $op("div") bold(A)$ を求めなさい。また、湧き出しの合計（湧き出しのある領域での $op("div") bold(A)$ の体積積分）を求め、グラフのどこに現れているかを答えなさい。吸い込みの合計も求めなさい。],
    [(3)　$f(r)$ のグラフを描きなさい。$r = 2 a$ と $r = 3 a$ での値と、$f$ がいちばん大きくなる $r$ も答えなさい。また、$2 a < r < 3 a$ では $f$ が減っているのに、発散が0である理由を説明しなさい。],
  )
]
