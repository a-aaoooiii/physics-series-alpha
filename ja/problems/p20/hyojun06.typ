#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第2節の例題（ソレノイドを囲む輪）と第3節 ステップ4・5 は、対称性と循環で誘導電場を求める。到達テスト6 はトロイダルコイルの L とエネルギー。ここは、円電流の磁場の式を読みかえて軸の上の誘導電場を求め、軸の線積分をファラデーの法則で読み、コイルを電流計として使う。

// 図1：細いトロイダルコイルを斜めから見た図。芯の中の磁束 Φ の向き（緑）と z 軸は右ねじの関係。穴を通る電線（赤）
#let fig-toroid = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let (rx, ry, w) = (1.9, 0.62, 0.2)
  let el(t, k) = ((rx + k * w) * calc.cos(t), (ry + k * w * 0.62) * calc.sin(t) - k * 0)
  let ring(k) = range(73).map(i => el(2 * calc.pi * i / 72, k))
  // z 軸（穴の中・後ろ側）
  line((0, -1.35), (0, 1.75), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  // 芯
  line(..ring(1), close: true, stroke: (paint: c.sub, thickness: 0.7pt))
  line(..ring(-1), close: true, stroke: (paint: c.sub, thickness: 0.7pt))
  // 巻き線
  for i in range(40) {
    let t = 2 * calc.pi * i / 40
    line(el(t, -1), el(t + 0.03, 1), stroke: (paint: c.orange, thickness: 0.8pt))
  }
  // 磁束の向き（手前側では右向き：上から見て反時計回り）
  let ts = range(13).map(i => -2.05 + 0.95 * i / 12)
  line(..ts.map(t => el(t, 3.1)), stroke: (paint: c.green, thickness: 1.3pt), mark: (end: "stealth", fill: c.green, scale: 0.55))
  content((1.2, -0.92), anchor: "west", lab(fill: c.green)[$Phi$])
  // 半径 a
  line((0, 0), (rx, 0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((1.05, 0.05), anchor: "south", lab[$a$])
  content((0.08, -0.05), anchor: "north-west", lab(size: 8pt)[O])
  // 芯の断面積
  content((2.75, 0.75), anchor: "west", lab[芯の断面積 $S$])
  line((2.7, 0.72), (2.0, 0.22), stroke: (paint: c.ink, thickness: 0.5pt))
  content((2.75, 0.2), anchor: "west", lab(fill: c.orange)[$N$ 回巻き])
})

#problem([6], level: "hyojun", title: [変わる磁束の輪は、円電流に似ている], fuda: "20-3, 20-5, 19-5", time: [35分], types: ([説明],))[
  断面積 $S$ の細い芯を、半径 $a$ の円の形に曲げ、導線を一様に $N$ 回巻いたトロイダルコイルがあります（図1。$S$ は $a^2$ よりずっと小さいとします）。芯は磁場に影響しない材料です。コイルの電流 $I_1$ を増やすと、芯の中を回る磁束 $Phi$ が増えます。コイルの電流がつくる磁場は芯の中だけにあり、その大きさは、芯の中のどこでも半径 $a$ の円の上の値とみなします。電荷はどこにもなく、電流は準定常電流とします。

  #zu([1], fig-toroid, [細いトロイダルコイル。原点 O はコイルの中心、$z$ 軸はコイルの軸で、芯の中の磁束 $Phi$ の向き（緑）と右ねじの関係にとる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　同じ半径 $a$ の円電流 $I$ が、$Phi$ と同じ向きに回るとき、$z$ 軸の上の磁場は
      $ B_z = (mu_0 I a^2) / (2 (a^2 + z^2)^(3 \/ 2)) $
      です（使ってかまいません）。コイルのまわりの誘導電場が満たす発散と回転の式を、円電流の磁場が満たす式と比べ、$z$ 軸の上の誘導電場 $E_z$ を $upright(d) Phi \/ upright(d) t$ で表しなさい。$N = 1000$、$S = 1.0 space "cm"^2$、$a = 5.0$~cm で、$I_1$ が1秒あたり $1.0 times 10^4$~A の割合で増えるとき、中心 O の電場の大きさも求めなさい。],
    [(2)　(1) の $E_z$ を、$z$ 軸全体（$-infinity$ から $infinity$ まで）で積分しなさい。その結果を、ファラデーの法則で説明しなさい。],
    [(3)　コイルの穴に長い電線を1本通します。電線は、遠くを回って閉じた回路になっています。コイルと電線の相互インダクタンスを、コイルの磁束が電線の回路を通ることからと、電線の磁場がコイルの巻き線を通ることからの2通りで求め、一致することを確かめなさい。電線が穴のどこを通っても同じ値になることも説明し、(1) のコイルでの値を求めなさい。],
    [(4)　(3) の電線に、振幅 10 A、振動数 50 Hz の電流が流れています。(1) のコイルに生まれる起電力の振幅を求めなさい。電線が穴ではなく、コイルの外側を通っているときはどうなりますか。電線を切らずに電流を測る道具として、このコイルが使える理由をまとめなさい。],
  )
]
