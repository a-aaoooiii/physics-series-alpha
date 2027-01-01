#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト4 は、電流を一方向に増やしているときの輪の力で、輪の自己インダクタンスは無視する。ここは交流で、自己インダクタンスを無視すると平均の力が0になることを示し、無視しないことではじめて浮くこと、その高さ、抵抗を変えたときの変化まで求める。

// 図1：電磁石（軸を含む平面で切った図）と、その上の輪。磁場は上へいくほど広がって弱い
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 磁場の流線（軸のまわりに対称）
  for sg in (-1, 1) {
    for (x0, x1) in ((0.18, 0.34), (0.48, 1.05)) {
      let g(t) = (sg * (x0 + (x1 - x0) * calc.pow(t, 1.7)), -1.1 + 3.5 * t)
      line(..range(31).map(i => g(i / 30)), stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
    }
  }
  // 電磁石の巻き線の断面
  for sg in (-1, 1) {
    rect((sg * 0.7, -1.35), (sg * 1.0, 0), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.8pt))
  }
  for k in range(5) {
    let y = -1.35 + 0.27 * (k + 0.5)
    circle((-0.85, y), radius: 0.09, stroke: (paint: c.orange, thickness: 0.7pt), fill: white)
    circle((0.85, y), radius: 0.09, stroke: (paint: c.orange, thickness: 0.7pt), fill: white)
  }
  content((-1.12, -0.7), anchor: "east", lab(size: 8.5pt, fill: c.orange)[電磁石])
  // 軸と z
  line((0, -1.5), (0, 2.75), stroke: (paint: c.line, thickness: 0.7pt, dash: "dash-dotted"))
  line((2.0, 0), (2.0, 2.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.0, 2.47), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$z$])
  line((1.05, 0), (2.08, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((2.1, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z = 0$])
  // 輪
  let zr = 1.25
  let el(t) = (0.95 * calc.cos(t), zr + 0.2 * calc.sin(t))
  line(..range(31).map(i => el(calc.pi * i / 30)), stroke: (paint: c.blue, thickness: 1.0pt))
  line(..range(31).map(i => el(calc.pi + calc.pi * i / 30)), stroke: (paint: c.blue, thickness: 2.4pt))
  line((1.0, zr), (2.08, zr), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-1.08, zr), anchor: "east", lab(size: 8.5pt, fill: c.blue)[輪])
  content((-1.2, 2.25), anchor: "east", lab(size: 8.5pt, fill: c.green)[電磁石の磁場])
})

#problem([3], level: "hatten", title: [交流の電磁石の上に浮く輪], fuda: "20-4, 20-5, 20-7, 3-10", secs: "20-2, 20-4, 20-5, 20-7", time: [75分], types: ([長い計算], [説明]))[
  縦に立てた電磁石に、角振動数 $omega$ の交流を流しておきます。その軸に、導体の細い輪（抵抗 $R$、自己インダクタンス $L$、質量 $m$）を水平に置きます（図1）。輪は、水平のまま、軸にそって上下だけに動けます。

  電磁石の磁場は軸のまわりに対称です。輪が高さ $z$ にあるとき、電磁石の磁場が輪を通る磁束は、上向きを正として $Phi_0 (z) cos omega t$ です。$Phi_0 (z)$ は正で、$z$ とともに減ります。電流は準定常電流とします。輪はゆっくりとしか動かないので、起電力は止まった輪として求め、力は1周期の平均だけを考えます。

  #zu([1], fig1, [軸を含む平面で切った図。電磁石の磁場は、上へいくほど広がって弱くなる（交流なので、向きは半周期ごとに入れかわる）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　輪が電磁石の磁場から受ける力の、1周期の平均を求めなさい。],
    [(2)　$L$ を0とみなすと、(1) の平均はどうなりますか。輪の電流と磁場が時刻とともにどう変わるかをもとに、理由を説明しなさい。また、$omega L$ が $R$ よりずっと大きい極限では、平均の力を、高さだけの関数 $U(z)$ を使って $-upright(d) U \/ upright(d) z$ と書けることを示し、$U(z)$ を、輪の電流のエネルギーの平均と比べなさい。],
    [(3)　$Phi_0 (z) = Phi_"m" ee^(-z \/ h)$、$Phi_"m" = 2.0 times 10^(-4)$~Wb、$h = 5.0$~cm、交流の振動数 50~Hz、$R = 4.0 times 10^(-5) thin Omega$、$omega L = 2.0 times 10^(-5) thin Omega$、$m = 64$~g とします。$z = 0$ での平均の力は、輪にはたらく重力の何倍ですか。輪が浮いて止まれる高さを求めなさい。また、輪を冷やして抵抗だけを $1 \/ 4$ にすると、その高さは何倍になりますか（$ln 2 = 0.693$、$g = 9.8 space "m/s"^2$ とします）。],
  )
]
