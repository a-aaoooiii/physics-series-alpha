#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題・到達テスト6 は、アンテナが出す電力と効率（送信）だけを扱う。確認問題6.3・到達テスト7(2) は、原子の共鳴の散乱断面積を、ローレンツ模型の断面積の式から計算する。ここは受信を主役にし、受けとる電力の上限と、受けたアンテナが出し直す電波を求め、アンテナの回路と原子の運動方程式を同じ形に並べて、原子の断面積を計算し直さずに読みとる。

// 図1：送信アンテナ、受信アンテナ（コイルと抵抗をつなぐ）、取りかえる原子
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 0.62
  let ant(x, col) = {
    circle((x, h), radius: 0.1, fill: col, stroke: none)
    circle((x, -h), radius: 0.1, fill: col, stroke: none)
  }
  // 送信
  line((0, -h), (0, h), stroke: (paint: c.ink, thickness: 1.2pt))
  circle((0, 0), radius: 0.17, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  curve(t => (-0.1 + 0.2 * t, 0.06 * calc.sin(2 * calc.pi * t)), 0, 1, n: 24, stroke: (paint: c.ink, thickness: 0.7pt))
  ant(0, c.ink)
  line((-0.42, -h), (-0.42, h), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.5, 0), anchor: "east", lab(size: 8pt)[$d$])
  content((0, 1.0), anchor: "south", lab(size: 8pt)[送信アンテナ])
  arr((0.28, -0.3), (0.28, 0.3), color: c.green, w: 0.9pt, s: 0.4)
  content((0.36, 0.0), anchor: "west", lab(size: 8pt, fill: c.green)[$I$])
  // 電波
  for k in range(3) {
    arc((0, 0), start: -20deg, stop: 20deg, radius: 1.35 + 0.32 * k, anchor: "origin", stroke: (paint: c.blue, thickness: 0.8pt))
  }
  arr((2.25, 0), (3.1, 0), color: c.blue, w: 0.9pt, s: 0.4)
  content((2.65, 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[電波])
  // 距離
  line((0, -1.05), (4.6, -1.05), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((2.3, -1.12), anchor: "north", lab(size: 8pt)[$r = 1.5$~km])
  // 受信：まん中を切って、コイルと抵抗を入れる
  let x = 4.6
  line((x, h), (x, 0.16), (x + 0.35, 0.16), stroke: (paint: c.ink, thickness: 1.2pt))
  line((x, -h), (x, -0.16), (x + 0.35, -0.16), stroke: (paint: c.ink, thickness: 1.2pt))
  ant(x, c.ink)
  curve(t => (x + 0.35 + 0.8 * t - 0.05 * calc.sin(8 * calc.pi * t), 0.16 + 0.1 * calc.abs(calc.sin(4 * calc.pi * t))), 0, 1, n: 80, stroke: (paint: c.orange, thickness: 0.9pt))
  rect((x + 0.5, -0.25), (x + 1.0, -0.07), fill: white, stroke: (paint: c.orange, thickness: 0.9pt))
  line((x + 0.35, -0.16), (x + 0.5, -0.16), stroke: (paint: c.ink, thickness: 1.2pt))
  line((x + 1.0, -0.16), (x + 1.35, -0.16), (x + 1.35, 0.16), (x + 1.15, 0.16), stroke: (paint: c.ink, thickness: 0.9pt))
  content((x + 0.75, 0.32), anchor: "south", lab(size: 8pt, fill: c.orange)[コイル])
  content((x + 0.75, -0.32), anchor: "north", lab(size: 8pt, fill: c.orange)[抵抗 $R$])
  content((x, 1.0), anchor: "south", lab(size: 8pt)[受信アンテナ])
  // 原子
  line((x + 1.85, 0), (x + 2.85, 0), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.45))
  content((x + 2.28, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[取りかえる])
  let ax = x + 3.65
  circle((ax, 0), radius: 0.6, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  curve(t => (ax + 0.07 * calc.sin(12 * calc.pi * t), 0.34 * t), 0, 1, n: 90, stroke: (paint: c.purple, thickness: 0.8pt))
  circle((ax, 0), radius: 0.07, fill: c.red, stroke: none)
  circle((ax, 0.4), radius: 0.06, fill: c.blue, stroke: none)
  content((ax, 1.0), anchor: "south", lab(size: 8pt)[原子])
  content((ax + 0.12, 0.3), anchor: "west", lab(size: 8pt, fill: c.blue)[$-e$])
})

#problem([1], level: "sogo", title: [アンテナからアンテナへ、アンテナから原子へ], fuda: "28", secs: "28-1, 28-2, 28-3, 28-4, 28-5, 28-6, 28-7, 28-8, 28-9", time: [120分], types: ([見積もり], [説明]))[
  60 MHz（波長 $lambda = 5.0$~m）の電波を、1.5 km 離れたアンテナで受けます。送信と受信のアンテナは同じもので、長さ $d = 0.40$~m の細い導線の両端に、小さな球がついています。どちらも $z$ の向きに立て、送信アンテナを原点に、受信アンテナを $x$ 軸の上の $r = 1.5$~km に置きます（図1）。導線の電流は、どこでも同じとみなします。導線とコイルの抵抗、地面の影響は無視します。送信アンテナの電流は $I = I_0 cos omega t$、$I_0 = 2.0$~A です。最後に、受信アンテナを原子に取りかえます。

  光の速さを $c = 3.00 times 10^8$~m/s、$mu_0 c = 377$~Ω とします。原子の中の電子は、質量が $m$、電荷が $-e$ で、放射の反作用の時間は $tau = e^2 \/ (6 pi epsilon_0 m c^3) = 6.27 times 10^(-24)$~s です。

  #zu([1], fig1, [送信アンテナと受信アンテナ（縮尺は正しくない）。最後に、受信アンテナを、ばねにつながれた電子をもつ原子に取りかえる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　受信アンテナの場所のポテンシャルを決めるのは、$5.0 times 10^(-6)$~s 前の送信アンテナの電流であることを示しなさい。また、$d$、$lambda$、$r$ を比べて、送信アンテナを振動双極子とみなしてよいことと、受信アンテナが遠くの領域にあることを確かめ、双極子モーメントの振れ幅が $p_0 = 2.1 times 10^(-9)$~C·m であることを示しなさい。],
    [(2)　受信アンテナの場所の電場は $z$ 軸に平行で、振れ幅 $E_0$ が $2.0 times 10^(-2)$~V/m であることを示しなさい。磁場の向きと振れ幅も求めなさい。],
    [(3)　送信アンテナの放射抵抗 $R_"rad"$ が 5.1 Ω、放射電力の時間平均が 10 W であることを示しなさい。放射電力と向きの分布から、受信アンテナの場所の強度が $5.4 times 10^(-7) space "W/m"^2$ であることを示し、(2) の電場から求めた値と比べなさい。],
    [(4)　受信アンテナのまん中を切り、コイルと抵抗 $R$ を入れます。コイルを調節して、球にたまる電荷の効果をコイルで打ち消すと（共鳴）、電流を決めるのは抵抗だけになります。このとき、電流の振れ幅が $E_0 d \/ (R + R_"rad")$ であることを、$R_"rad"$ が加わる理由とともに示しなさい。また、$R$ が受けとる電力の平均は $R = R_"rad"$ のとき最大の $1.6 times 10^(-6)$~W で、それを強度で割った面積は、$d$ によらず $3 lambda^2 \/ (8 pi) = 3.0 space "m"^2$ であることを示しなさい。],
    [(5)　(4) の回路で $R = 0$ にします。受信アンテナが出し直す電波の電力を強度で割った面積（散乱断面積）が、$3 lambda^2 \/ (2 pi) = 12 space "m"^2$ であることを示しなさい。アンテナを短くしても、この面積が変わらない理由を説明しなさい。],
    [(6)　$R = 0$ の受信回路の式を、コイルのインダクタンス $L$、2つの球のあいだの静電容量 $C$ を使って書き、双極子モーメント $p$ の式に直しなさい。右辺が、その場所の電場の $z$ 成分 $E$ だけになるように、係数をそろえます。原子の中の電子は、角振動数 $omega_0$ のばねにつながれ、放射の反作用だけで弱まるとします。その運動方程式も、右辺が $E$ だけの $p$ の式に直し、2つの式の $dot(p)$ の係数が、角振動数だけで決まる同じ式になることを示しなさい。これを使い、(5) の計算をくり返さずに、共鳴での原子の散乱断面積が $3 lambda_0^2 \/ (2 pi)$（$lambda_0 = 2 pi c \/ omega_0$）であることを説明しなさい。],
    [(7)　$lambda_0 = 780$~nm の原子では、共鳴での散乱断面積が $2.9 times 10^(-13) space "m"^2$、光を当てるのをやめたあと、電子の振動のエネルギーが $1 \/ ee$ になるまでの時間が 27 ns、$Q$ 値が $6.6 times 10^7$ です（使ってよい）。この原子に、共鳴の振動数で、強度 $1.0 space "W/m"^2$ の光を当て続けます。原子が散乱する電力が $2.9 times 10^(-13)$~W、電子の振れ幅が $5.5 times 10^(-11)$~m であることを示しなさい（$e = 1.60 times 10^(-19)$~C）。原子の大きさの目安 $1 times 10^(-10)$~m と比べ、もっと強い光にも、ばねにつながれた電子という模型を使えるかを述べなさい。],
    [(8)　送信アンテナが、一定の速さ $v$ で受信アンテナへまっすぐ近づくと、届く電波の振動数が $1 \/ (1 - v \/ c)$ 倍になることを、続けて出る2つの山が届く時刻から示しなさい（時刻はすべて、受信アンテナに対して止まった時計で測ります）。$v = 7.5$~km/s のときのずれは 1.5 kHz で、$L = 1.0$~μH、$R = R_"rad"$ の受信回路の共鳴の幅 1.6 MHz よりずっと小さいことを示しなさい。(7) の原子では、光源が 4.5 m/s で近づくだけで、ずれが共鳴の幅と同じになることを示し、これほど違う理由を説明しなさい。],
  )
]
