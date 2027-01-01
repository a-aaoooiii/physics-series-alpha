#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題1.2 は、与えられた一様な磁場の中で回る棒の起電力。ここは、取り出した電流が自分で磁場をつくる円板で、磁場の形によらない起電力、電流が育つ境目の速さ、一定のトルクでつり合う状態、そのまわりのゆれまで進む（第3節の深追い注意の単極発電機は、名前と考え方だけで、計算はない）。

// 図1：軸のまわりに回る円板と、同じ軸のコイル。上から見て反時計回りに回り、コイルの電流も上から見て反時計回り（手前で左から右）なので、磁場は上向き
#let fig1 = cetz.canvas(length: 1.12cm, {
  import cetz.draw: *
  let ink = (paint: c.ink, thickness: 0.8pt)
  let cur = (paint: c.orange, thickness: 1.2pt)
  let zd = 1.75
  let rx = 1.75
  let ry = 0.42
  let rc = 1.15
  let k = 0.24
  // コイル（らせん）。θ は上から見て反時計回り。z は 0.55 から −0.75 まで、2.5回巻き
  let hx(th) = (rc * calc.cos(th), 0.55 - 1.3 * th / (5 * calc.pi) + rc * k * calc.sin(th))
  let seg(a, b, w) = line(..range(25).map(i => hx((a + (b - a) * i / 24) * calc.pi)), stroke: (paint: c.orange, thickness: w))
  // 奥の半分
  for a in (0, 2, 4) { seg(a, a + 1, 0.7pt) }
  // 軸（円板の下）
  line((0, zd - ry), (0, -1.35), stroke: (paint: c.sub, thickness: 2.2pt))
  // 手前の半分
  for a in (1, 3) { seg(a, a + 1, 1.4pt) }
  for a in (1, 3) {
    let p = hx((a + 0.64) * calc.pi)
    let q = hx((a + 0.74) * calc.pi)
    line(p, q, stroke: (paint: c.orange, thickness: 1.4pt), mark: (end: "stealth", fill: c.orange, scale: 0.6))
  }
  // 円板
  circle((0, zd - 0.12), radius: (rx, ry), fill: c.gray-l, stroke: ink)
  circle((0, zd), radius: (rx, ry), fill: white, stroke: ink)
  // 軸（円板の上）
  line((0, zd), (0, zd + 0.95), stroke: (paint: c.sub, thickness: 2.2pt))
  // 円板の中の電流（軸から縁へ）
  for th in (20, 160, 200, 340) {
    let a = th * calc.pi / 180
    line((0.3 * calc.cos(a), zd + 0.3 * ry / rx * calc.sin(a)), (0.86 * rx * calc.cos(a), zd + 0.86 * ry * calc.sin(a)), stroke: (paint: c.orange, thickness: 0.9pt), mark: (end: "stealth", fill: c.orange, scale: 0.45))
  }
  // 磁場
  for x in (-0.75, 0.75) {
    line((x, zd + 0.02), (x, zd + 0.95), stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  }
  content((0.9, zd + 0.86), anchor: "west", lab(size: 8pt, fill: c.green)[磁場])
  // 縁の接点と導線
  rect((rx - 0.02, zd - 0.17), (rx + 0.16, zd + 0.05), fill: c.sub, stroke: none)
  line((rx + 0.16, zd - 0.06), (2.55, zd - 0.06), (2.55, 0.55), (rc, 0.55), stroke: cur)
  line((2.55, 1.25), (2.55, 1.05), stroke: cur, mark: (end: "stealth", fill: c.orange, scale: 0.6))
  content((2.65, 1.12), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$I$])
  // 軸の接点と導線
  line((-rc, -0.75), (-rc - 0.35, -0.75), (-rc - 0.35, -1.2), (-0.17, -1.2), stroke: cur)
  rect((-0.19, -1.31), (-0.05, -1.09), fill: c.sub, stroke: none)
  // 回る向き（手前で左から右）
  let ro(t) = (0.42 * calc.cos(t), zd + 0.62 + 0.13 * calc.sin(t))
  line(..range(21).map(i => ro(calc.pi * (1.12 + 0.8 * i / 20))), stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.55))
  content((0.1, zd + 0.98), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$omega$])
  // 名前
  content((-rx - 0.1, zd - 0.05), anchor: "east", lab(size: 8pt)[円板])
  content((rx + 0.12, zd + 0.13), anchor: "south-west", lab(size: 8pt)[縁の接点])
  content((rc + 0.12, -0.35), anchor: "west", lab(size: 8pt)[コイル])
  content((0.14, -1.25), anchor: "west", lab(size: 8pt)[軸の接点])
})

#problem([1], level: "hatten", title: [自分で磁場を育てる発電機], fuda: "20-1, 20-5, 20-6, 3-11", time: [75分], types: ([長い計算], [説明]))[
  導体の円板（半径 $a$）を、中心を通る軸のまわりに角速度 $omega$ で回します。軸と、円板の縁の全周に、すべる接点をあてて電流 $I$ を取り出し、円板と同じ軸のコイルに流してから戻します（図1）。電池も磁石もなく、磁場をつくるのは、この回路の電流 $I$ だけです。

  磁場は軸のまわりに対称で、円板を上向きに通る磁束は $M I$ です（$M$ は正の定数。円板の中を流れる電流は、この磁束を変えないとします）。回路の自己インダクタンスを $L$、抵抗の合計を $R$ とします。$I$ の正の向きと回転の向きは、図1の矢印のとおりです。電流は準定常電流とし、摩擦は無視します。

  数値が要るときは、$M = 1.0 times 10^(-4)$~H、$R = 1.0 times 10^(-3) thin Omega$、$L = 2.0 times 10^(-2)$~H とします。

  #zu([1], fig1, [円板は上から見て反時計回りに回る。電流（橙）は円板の中を軸から縁へ流れ、コイルを上から見て反時計回りに回って、軸に戻る。縁の接点は、全周のうち1か所だけを描いた。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　円板の上の磁場が一様でなくても、円板が回ることによる起電力は、円板を通る磁束と $omega$ だけで決まることを示しなさい。また、回路に残っていたわずかな電流が育っていくのは、$omega$ がどんな条件を満たすときですか。境目の速さは毎秒何回転ですか。$omega$ を境目の2倍に保つと、1.0~mA の電流が 100~A になるまでに何秒かかりますか（$ln 10 = 2.30$ とします）。],
    [(2)　円板を、外から回転の向きに一定のトルク $T$ で回し続けます。電流（$I > 0$）も回転の速さも変わらずにいられるときの、$omega$ と $I$ を求めなさい。また、円板の慣性モーメントを $J$（電流密度ではありません）として、$(1 \/ 2) L I^2 + (1 \/ 2) J omega^2$ が1秒あたりにどれだけ変わるかを求め、その意味を説明しなさい。$T = 1.0$~N·m のときの $I$ と、1秒あたりに出る熱も求めなさい。],
    [(3)　(2) の状態から、電流と回転の速さが少しだけずれました。トルク $T$ はそのままです。ずれの1次までの近似で、このあと電流と回転の速さがどう変わっていくかを求め、理由を言葉で説明しなさい。$J = 10$~kg·m²、$T = 1.0$~N·m の数値も入れなさい。],
  )
]
