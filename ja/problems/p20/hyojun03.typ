#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 確認問題2.1(2)(3) は磁場を減らしたときに流れる電荷（コイル自身の磁場は無視）、到達テスト5(4) は電流を切ったときの電荷。ここは、自己インダクタンスがあっても電荷が変わらないことを示し、2回の測定から磁場の大きさと傾きを組み立て、起電力の最大値を測る方法と比べる。

// 図1：コイルを真横から見た図（コイルは線分に見える）。(a) 水平に置く (b) 鉛直に立てる
#let coil-panel(vertical) = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  // 磁場とその成分（傾きは模式的）
  let (bx, by) = (1.0, -1.0)
  let o = (-2.5, 0.75)
  line(o, (o.at(0) + bx, o.at(1)), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.green, scale: 0.4))
  line((o.at(0) + bx, o.at(1)), (o.at(0) + bx, o.at(1) + by), stroke: (paint: c.green, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.green, scale: 0.4))
  arr(o, (o.at(0) + bx, o.at(1) + by), color: c.green, w: 1.2pt)
  content((o.at(0) + 0.32, o.at(1) - 0.62), anchor: "east", lab(fill: c.green)[$bold(B)$])
  content((o.at(0) + bx / 2, o.at(1) + 0.08), anchor: "south", lab(size: 8pt, fill: c.green)[水平な成分])
  content((o.at(0) + bx + 0.08, o.at(1) + by / 2 - 0.1), anchor: "west", lab(size: 8pt, fill: c.green, w: 1.1cm, al: left)[鉛直な成分])
  // コイル
  let cc = (1.15, 0.25)
  if vertical {
    line((cc.at(0), cc.at(1) - 0.75), (cc.at(0), cc.at(1) + 0.75), stroke: (paint: c.orange, thickness: 3pt))
    arr((cc.at(0), cc.at(1)), (cc.at(0) + 0.8, cc.at(1)), color: c.blue, w: 0.9pt)
    content((cc.at(0) + 0.86, cc.at(1)), anchor: "west", lab(size: 8pt, fill: c.blue)[法線])
    line((cc.at(0), cc.at(1) - 1.05), (cc.at(0), cc.at(1) + 1.15), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dash-dotted"))
    content((cc.at(0), cc.at(1) + 1.2), anchor: "south", lab(size: 8pt, fill: c.sub)[回す軸])
  } else {
    line((cc.at(0) - 0.75, cc.at(1)), (cc.at(0) + 0.75, cc.at(1)), stroke: (paint: c.orange, thickness: 3pt))
    arr((cc.at(0), cc.at(1)), (cc.at(0), cc.at(1) + 0.8), color: c.blue, w: 0.9pt)
    content((cc.at(0) + 0.08, cc.at(1) + 0.8), anchor: "west", lab(size: 8pt, fill: c.blue)[法線])
    content((cc.at(0), cc.at(1) - 0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[コイル])
  }
})

#problem([3], level: "hyojun", title: [コイルを裏返して、地球の磁場の向きを知る], fuda: "20-2, 20-5", time: [30分], types: ([説明],))[
  地球の磁場は弱く、しかも地面に対して斜めを向いています。その大きさと傾きを、コイル1つで測ります。$N = 200$ 回巻き、1巻きの面積 $S = 1.0 times 10^(-2) space "m"^2$ のコイルを、流れた電荷の合計を測る計器につなぎました。コイルと計器を合わせた回路の抵抗は $R = 20 thin Omega$、自己インダクタンスは $L$ です。電流は準定常電流とします。測るあいだ、地球の磁場は一様で、時間とともに変わらないとします。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
      coil-panel(false), coil-panel(true),
      [(a) 水平に置いたコイル], [(b) 鉛直に立てたコイル],
    )
  }, [コイル（橙）を真横から見た図。地球の磁場（緑）の傾きは、模式的に描いた。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　コイルを動かして、1つの輪を通る地球の磁場の磁束を、$Phi_1$ から $Phi_2$ に変えます。はじめの電流は0で、動かしたあと、電流が0になるまで待ちます。流れた電荷の合計が $N (Phi_1 - Phi_2) \/ R$ であることを示しなさい。また、この値がコイルの動かし方にも $L$ にもよらない理由を説明しなさい。],
    [(2)　次の2回の測定をしました。(a) 水平に置いたコイルを $180 degree$ 裏返すと、大きさ $8.0$~μC の電荷が流れました。(b) コイルの面を鉛直に立て、法線を磁場の水平な成分の向きにそろえてから、鉛直な軸のまわりに $180 degree$ 回すと、大きさ $6.0$~μC の電荷が流れました（図1）。磁場の鉛直な成分の大きさ、水平な成分の大きさ、磁場の大きさを求めなさい。磁場が水平面となす角の $tan$ も答えなさい。],
    [(3)　(a) で、コイルを、磁場の水平な成分に平行な軸のまわりに、一定の角速度で 0.20 s かけて裏返したとします。地球の磁場による起電力の最大値を求めなさい。0.10 s で裏返すと、起電力の最大値と、流れる電荷の合計は、それぞれ何倍になりますか。磁場を測るのに、起電力の最大値より電荷の合計を使うほうがよい理由を説明しなさい。],
  )
]
