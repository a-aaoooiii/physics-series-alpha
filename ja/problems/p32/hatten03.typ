#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題10.2 は、熱放射の U(S, V) を与えて偏微分で T⁴ を出す。ここは U(S, V) を使わず、うすいカルノーサイクルとカルノーの定理だけから、どの物質でも成り立つ (∂U/∂V)_T の式を作り、P = u/3 から4乗を出し、同じ組み立てを、気体でない「液体の表面」に自分で移す。
// 図1：うすいカルノーサイクル。等温線の向き (1, −0.32)、断熱線の向き (0.42, −1)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  let A = (1.5, 2.75)
  let B = (4.0, 1.95)
  let dl = (0.36, -0.95)
  let D = (A.at(0) + dl.at(0), A.at(1) + dl.at(1))
  let C = (B.at(0) + dl.at(0), B.at(1) + dl.at(1))
  line(A, B, C, D, close: true, fill: c.blue-l, stroke: none)
  line((-0.1, 0), (6.3, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, 3.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.36, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$V$])
  content((0, 3.56), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$P$])
  let ext(p, q, a, b, col, dash) = line(
    (p.at(0) - a * (q.at(0) - p.at(0)), p.at(1) - a * (q.at(1) - p.at(1))),
    (q.at(0) + b * (q.at(0) - p.at(0)), q.at(1) + b * (q.at(1) - p.at(1))),
    stroke: (paint: col, thickness: 1.2pt, dash: dash))
  ext(A, B, 0.3, 0.42, c.red, none)
  ext(D, C, 0.36, 0.3, c.blue, none)
  ext(A, D, 0.35, 0.55, c.sub, "dashed")
  ext(B, C, 0.45, 0.4, c.sub, "dashed")
  for (p, t, an) in ((A, [A], "south-west"), (B, [B], "south-west"), (C, [C], "north-east"), (D, [D], "north-east")) {
    circle(p, radius: 0.055, fill: c.ink, stroke: none)
    let dx = if an == "south-west" { 0.08 } else { -0.1 }
    let dy = if an == "south-west" { 0.05 } else { -0.05 }
    content((p.at(0) + dx, p.at(1) + dy), anchor: an, lab(size: 8.5pt, t))
  }
  content((5.12, 1.62), anchor: "west", lab(size: 8.5pt, fill: c.red)[温度 $T$])
  content((5.2, 0.76), anchor: "west", lab(size: 8.5pt, fill: c.blue)[温度 $T - Delta T$])
  content((0.92, 3.3), anchor: "west", lab(size: 8.5pt, fill: c.sub)[断熱線])
  line((A.at(0), A.at(1)), (A.at(0), 0), stroke: dot)
  line((B.at(0), B.at(1)), (B.at(0), 0), stroke: dot)
  line((A.at(0), 0.22), (B.at(0), 0.22), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content(((A.at(0) + B.at(0)) / 2, 0.27), anchor: "south", lab(size: 8.5pt)[$Delta V$])
})
#problem([3], level: "hatten", title: [うすいカルノーサイクルで、物質の性質をしぼり出す], display: [うすいカルノーサイクルで、\ 物質の性質をしぼり出す], fuda: "32-3, 32-5, 32-7, 4-6", time: [75分], types: ([長い計算], [説明]))[
  カルノーの定理は、どんな物質を使った可逆な熱機関でも成り立ちます。そこで、2つの温度の差がごく小さいカルノーサイクルを回すと、その物質についての新しい関係が得られます。

  図1は、一定量のある物質の $P$-$V$ 図の一部です。気体とは限りません。温度 $T$ の等温線と、それより少し低い温度 $T - Delta T$ の等温線を、2本の断熱線で結んだ、うすいカルノーサイクル A→B→C→D→A が描いてあります。4つの過程は、どれも準静的です。温度 $T$ のまま A から B へふくらむとき、体積は $Delta V$ だけ増えます。$Delta T$ も $Delta V$ も小さいとし、どの量も、いちばん低い次数だけを残します。

  #zu([1], fig1, [うすいカルノーサイクル（実際より大きく描いてある）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　このサイクルが1周で外にする仕事と、A→B で入る熱を比べます。温度を保って体積を増やしたときの、内部エネルギーの増え方 $(partial U \/ partial V)_T$ を、$P$、$T$、$(partial P \/ partial T)_V$ だけで表しなさい。],
    [(2)　空洞の中の熱放射では、1 m³ あたりの内部エネルギー $u$ も、壁を押す圧力 $P$ も、温度だけで決まり、$P = u \/ 3$ の関係があります。$u$ は、温度の何乗に比例しますか。また、この空洞を断熱壁で囲み、体積を準静的に8倍に広げると、温度は何倍になりますか。広げるあいだも、中はいつも熱平衡にあるとします。],
    [(3)　液体の表面を、温度を保ったまま準静的に広げるには、1 m² あたり $sigma$ の仕事が要ります（単位は N/m $=$ J/m²）。$sigma$ は温度だけで決まり、表面の広さによりません。液体の体積の変化は無視します。\
      表面を広げたり縮めたりする、うすいカルノーサイクルを自分で組み、温度 $T$ を保って表面を 1 m² 広げるときに入る熱と、内部エネルギーの増加を、$T$、$sigma$、$dif sigma \/ upright(d) T$ で表しなさい。293 K の水で $sigma = 0.0728$~N/m、$dif sigma \/ upright(d) T = -1.5 times 10^(-4)$~N/(m·K) とすると、それぞれ何 J ですか。\
      また、熱の出入りなしに準静的に表面を広げると、水の温度は上がりますか、下がりますか。],
  )
]
