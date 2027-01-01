#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第8節の例題・確認問題8.3・到達テスト7 は、粒の半径から拡散係数や沈む速さを求める。ここは重力の代わりに電場をかけ、拡散の測定から電気伝導度を予言する。実測とのずれと、イオンの見かけの半径から、水の中のようすを読む。

// 図1：電場の中の正負のイオン。動く向きは逆、電流への寄与は同じ向き
#let fig-ions = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (8.4, 2.1), fill: c.blue-l, stroke: 0.6pt + c.line)
  for (x, y) in ((1.7, 1.5), (4.2, 1.5), (6.7, 1.5)) {
    circle((x, y), radius: 0.2, fill: c.red-l, stroke: 0.8pt + c.red)
    content((x, y), text(size: 9pt, fill: c.red, weight: "bold")[+])
    arr((x + 0.24, y), (x + 0.85, y), color: c.red, w: 0.9pt, s: 0.45)
  }
  for (x, y) in ((1.7, 0.6), (4.2, 0.6), (6.7, 0.6)) {
    circle((x, y), radius: 0.2, fill: white, stroke: 0.8pt + c.blue)
    content((x, y), text(size: 9pt, fill: c.blue, weight: "bold")[−])
    arr((x - 0.24, y), (x - 1.05, y), color: c.blue, w: 0.9pt, s: 0.45)
  }
  arr((3.0, 2.45), (5.4, 2.45), color: c.orange, w: 1.3pt)
  content((5.5, 2.45), anchor: "west", lab(fill: c.orange)[電場 $E$])
  content((8.55, 1.5), anchor: "west", lab(size: 8pt, fill: c.red)[ナトリウムイオン])
  content((8.55, 0.6), anchor: "west", lab(size: 8pt, fill: c.blue)[塩化物イオン])
})

#problem([9], level: "hyojun", title: [塩水は、どれだけ電気を通すか], fuda: "36-8, 19-1", time: [30分], types: ([見積もり], [説明]))[
  うすい塩水の中では、塩化ナトリウムが、ナトリウムイオン（電荷 $+e$）と塩化物イオン（電荷 $-e$）に分かれています。電場をかけないときに、イオンがどれだけ速く広がるかを表す拡散係数は、298 K で、ナトリウムイオンが $D_+ = 1.33 times 10^(-9)$~m²/s、塩化物イオンが $D_- = 2.03 times 10^(-9)$~m²/s とします。この2つの値をもとに、塩水の電気の通しやすさを予測しなさい。

  #zu([1], fig-ions, [塩水に電場をかけると、正負のイオンは、熱運動をしながら、平均では逆向きにゆっくり動く（模式図）。])

  イオンは、速さに比例する抵抗力（係数 $b$）を受けながら動き、互いに関係なく動くとします。電流密度 $J$ は、単位面積を単位時間に通る電荷で、電気伝導度 $sigma$ は $J = sigma E$ で決まります。$k_upright(B) = 1.381 times 10^(-23)$~J/K、$e = 1.602 times 10^(-19)$~C とし、1 mol は $6.022 times 10^23$ 個、1 mol/L は $1.0 times 10^3$~mol/m³ です。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　大きさ $E$ の電場の中で、イオンが動く平均の速さを、$D$、$E$、$e$、$k_upright(B) T$ で表しなさい。$E = 1.0$~V/m のときのナトリウムイオンの速さを求め、熱運動の平均の速さ $sqrt(8 k_upright(B) T \/ (pi m))$（$m = 23 times 1.661 times 10^(-27)$~kg）とくらべなさい。],
    [(2)　塩の数密度（正負のイオンのそれぞれの数密度）を $n$ として、電気伝導度を、$n$、$D_+$、$D_-$、$e$、$k_upright(B) T$ で表しなさい。正負のイオンは逆向きに動くのに、2種類のイオンによる電流が打ち消し合わずに足し算になるわけを述べなさい。],
    [(3)　濃さ 0.10 mol/L の塩水の電気伝導度を予言しなさい。実測の値は 1.07 S/m とします。予言は、実測とどちらの向きにずれていますか。その理由を、イオンどうしのあいだにはたらく力から説明しなさい。],
    [(4)　$b = 6 pi eta a$（$eta$ は水の粘性率で、$0.89 times 10^(-3)$~Pa·s とします）を使って、2つのイオンの見かけの半径 $a$ を求めなさい。結晶の中での半径を、ナトリウムイオンが 0.10 nm、塩化物イオンが 0.18 nm とすると、大小の順はどうなりますか。水の中で何が起きていると考えられますか。],
  )
]
