#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のカルノーサイクルの効率は、熱容量が一定の理想気体と、その温度の目盛りから始めて計算した。確認問題1.3（白金の目盛り）は、2つの目盛りのずれを出すだけ。ここは、目盛りも熱容量も決めずにサイクルを回し、熱の比のほうから熱力学的温度を決め、測った PV から目盛りのずれを出す。

// 図1：カルノーサイクル（形は一例。理想気体 γ = 5/3、温度の比 1.6 で描いた）
#let fig-cycle = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.1
  let sy = 2.2
  let TH = 1.6
  let TL = 1.0
  let r = calc.pow(TH / TL, 1.5)
  let (VA, VB) = (1.0, 2.4)
  let (VC, VD) = (VB * r, VA * r)
  let up(v) = TH / v
  let lo(v) = TL / v
  let adB(v) = TH * calc.pow(VB, 2 / 3) / calc.pow(v, 5 / 3)
  let adA(v) = TL * calc.pow(VD, 2 / 3) / calc.pow(v, 5 / 3)
  xy-axes(x0: 0, x1: 5.4, y0: 0, y1: 1.7, sx: sx, sy: sy, xl: [$V$], yl: [$P$])
  fplot(up, VA, VB, sx: sx, sy: sy, stroke: 1.3pt + c.red)
  fplot(adB, VB, VC, sx: sx, sy: sy, stroke: 1.3pt + c.ink)
  fplot(lo, VD, VC, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  fplot(adA, VA, VD, sx: sx, sy: sy, stroke: 1.3pt + c.ink)
  let mk(v1, v2, f, col) = line((v1 * sx, f(v1) * sy), (v2 * sx, f(v2) * sy), stroke: 1.3pt + col, mark: (end: "stealth", fill: col, scale: 0.6))
  mk(1.6, 1.68, up, c.red)
  mk(3.4, 3.5, adB, c.ink)
  mk(3.4, 3.3, lo, c.blue)
  mk(1.62, 1.56, adA, c.ink)
  for (v, p, name, anc) in ((VA, up(VA), [A], "south-east"), (VB, up(VB), [B], "south-west"), (VC, lo(VC), [C], "south-west"), (VD, lo(VD), [D], "north-east")) {
    circle((v * sx, p * sy), radius: 0.055, fill: c.ink, stroke: none)
    content((v * sx, p * sy), anchor: anc, padding: 0.08, lab(size: 9pt)[#name])
  }
  content((1.7 * sx + 0.12, up(1.7) * sy + 0.1), anchor: "south-west", lab(size: 8pt, fill: c.red)[読み $theta_"H"$ の等温線])
  content((3.1, 0.42), anchor: "north", lab(size: 8pt, fill: c.blue)[読み $theta_"L"$ の等温線])
  content((3.4 * sx + 0.12, adB(3.4) * sy + 0.08), anchor: "south-west", lab(size: 8pt)[断熱線])
  content((1.35 * sx - 0.12, adA(1.35) * sy - 0.1), anchor: "north-east", lab(size: 8pt)[断熱線])
})

#problem([9], level: "hyojun", title: [目盛りのわからない温度計で、カルノーサイクルを回す], fuda: "32-5, 32-7, 32-8, 3-2", secs: "32-1, 32-5, 32-7, 32-8, 3-2", time: [40分], types: ([長い計算], [説明]))[
  熱力学的温度をまだ知らないつもりで考えます。手もとにあるのは、氷の融ける点を0、水の沸く点を100とした、ある温度計だけです。その読みを $theta$ とします。この温度計で、ある気体 $n$~mol を調べると、次の2つのことがわかりました。
  - $theta$ が同じなら、圧力 $P$ と体積 $V$ を変えても、$P V$ は同じ値になる。この値を $n g(theta)$ と書く。
  - 内部エネルギー $U$ は、$theta$ だけで決まる。これを $n u(theta)$ と書く。
  $g$ と $u$ は、どちらも $theta$ とともに増え、微分できます。$g$ は正です。けれども、どんな形の関数かはわかりません。

  この気体で、読みが $theta_"H"$ と $theta_"L"$（$theta_"H" > theta_"L"$）の2つの熱源のあいだのカルノーサイクル #box[A→B→C→D→A] を回します（図1）。

  #zu([1], fig-cycle, [2本の等温線と2本の断熱線でできたカルノーサイクル（曲線の形は一例）。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　断熱の部分で、$theta$ と $V$ の変化を結ぶ式を作り、積分しなさい。それを使って $V_"B" \/ V_"A" = V_"C" \/ V_"D"$ を示しなさい。],
    [(2)　1サイクルで、高温の熱源から受け取る熱を $Q_"H"$、低温の熱源へ捨てる熱を $Q_"L"$（どちらも大きさ）とします。$Q_"L" \/ Q_"H"$ を求め、熱力学的温度 $T$ と $g(theta)$ の関係を答えなさい。$u$ の形、つまり熱容量が温度でどう変わるかが、結果に出てこないのはなぜですか。],
    [(3)　この気体 1 mol の $P V$ は、$theta = 0$ で 2271 J、$theta = 50$ で 2700 J、$theta = 100$ で 3102 J でした（この問題のために作った値です）。$theta = 0$ の熱力学的温度を 273.15 K として、$theta = 50$ と $theta = 100$ の熱力学的温度を求めなさい。この温度計は、$theta = 50$ のあたりで、何度高く、または低く読んでいますか。],
    [(4)　この気体に可逆に入る小さな熱 $upright(d)' Q_"rev"$ を、$dif theta$ と $dif V$ で書きなさい。$g(theta)$ が $theta$ に比例しないとき、これを $theta$ で割っても全微分になりませんが、$g(theta)$ で割れば全微分になることを確かめ、エントロピー $S$ を $theta$ と $V$ の式で書きなさい（(2) で出てくる定数は、そのまま使ってかまいません）。],
  )
]
