#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の例題「実験室のソレノイドと MRI」、確認問題5.3、到達テスト5 は磁場の値だけ。(2) の B(z) は第5節で導いた式なので問題文で与え、長さを変えたときの中心の磁場と熱を問う。ここは、同じ1つのコイルで、発熱・巻き線を押す力・遠くの磁場・小さな磁石を引きこむ力・電子の集まり方までを通し、「強くすると何が行きづまるか」を見積もる。

// 図1：コイルの寸法（軸を含む平面で切った図。z 軸を右向き）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 2.4
  let b = 1.0
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-a, -b), (a, b), fill: c.gray-l, stroke: none)
  line((-3.6, 0), (3.9, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.96, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  for k in range(24) {
    let x = -a + (k + 0.5) * 2 * a / 24
    circle((x, b), radius: 0.085, fill: white, stroke: (paint: c.orange, thickness: 0.7pt))
    circle((x, b), radius: 0.026, fill: c.orange, stroke: none)
    circle((x, -b), radius: 0.085, fill: white, stroke: (paint: c.orange, thickness: 0.7pt))
    line((x - 0.058, -b - 0.058), (x + 0.058, -b + 0.058), stroke: (paint: c.orange, thickness: 0.7pt))
    line((x - 0.058, -b + 0.058), (x + 0.058, -b - 0.058), stroke: (paint: c.orange, thickness: 0.7pt))
  }
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((0, -0.08), anchor: "north", lab(size: 8pt)[中心（原点）])
  circle((a, 0), radius: 0.05, fill: c.ink, stroke: none)
  content((a + 0.1, 0.08), anchor: "south-west", lab(size: 8pt)[端の中心])
  line((-a, b + 0.32), (a, b + 0.32), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((0, b + 0.38), anchor: "south", lab(size: 8.5pt, fill: c.sub)[24 cm])
  line((-a - 0.3, 0.03), (-a - 0.3, b), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((-a - 0.38, b / 2), anchor: "east", lab(size: 8.5pt, fill: c.sub)[5.0 cm])
})

#problem([1], level: "sogo", title: [電磁石を1つ設計する], fuda: "19", secs: "19-1, 19-2, 19-3, 19-5, 19-6, 19-7, 19-8, 19-10", time: [110分], types: ([作図], [見積もり]))[
  半径 $R = 5.0$~cm、長さ 24 cm の筒に、断面積 1.0 mm² の銅線を一様に 1200 回巻き、2.0 A の定常電流を流します（図1）。筒は磁場に影響しません。巻き線の厚さは無視し、巻き線は、軸にそって並んだ円電流とみなします。長さあたりの巻き数は $n = 5.0 times 10^3 "/m"$ で、$mu_0 n I = 1.26 times 10^(-2)$~T です。

  銅の電気伝導度は $6.0 times 10^7$~S/m、自由電子は 1 m³ あたり $8.5 times 10^28$ 個、電子の電荷の大きさは $1.6 times 10^(-19)$~C、質量は $9.1 times 10^(-31)$~kg、$mu_0 \/ (4 pi) = 1.0 times 10^(-7) space "N/A"^2$ とします。$sqrt(601) = 24.5$、$sqrt(1321) = 36.35$、$sqrt(3.52) = 1.88$ を使ってかまいません。

  #zu([1], fig1, [軸を含む平面で切ったコイル。$z$ 軸の正の側から見て、電流は反時計回り。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　導線の長さと抵抗、導線の両端に必要なポテンシャルの差、1秒あたりに出る熱を求めなさい。電子が導線の端から端まで進むのに、およそ何日かかりますか。],
    [(2)　軸の上の、中心から $z$ の点の磁場は $B(z) = (mu_0 n I \/ 2) (f(a - z) + f(a + z))$ です（$a$ は長さの半分、$f(u) = u \/ sqrt(R^2 + u^2)$）。中心で $(12 \/ 13) mu_0 n I = 1.16 times 10^(-2)$~T となることを示しなさい。かりに、$n$ と $I$ のまま長くして、中心で $0.99 mu_0 n I$ にするなら、長さは何 cm で、1秒あたりの熱は (1) の何倍ですか（$sqrt(0.0199) = 0.141$）。],
    [(3)　端の中心と、コイルの中心から 24 cm の軸の上の点の磁場を求めなさい。$-24$~cm から 24 cm までの $B(z)$ のグラフを描き、無限に長いコイルの値と比べなさい。],
    [(4)　端の中心で、$abs(upright(d) B \/ upright(d) z)$ が 0.125 T/m となることを示しなさい。また、端の面の上の、軸から 1.0 cm の点で、軸から遠ざかる向きの磁場の成分を求め、流線の傾きを説明しなさい。],
    [(5)　中央の近くで、中の磁場は (2) の値 $B$ で一様、外の磁場は0とみなします。巻き線の薄い層の中で、磁場は $B$ から0へ変わります。巻き線を外へ押す力が、1 m² あたり $B^2 \/ (2 mu_0)$ となることを示し、値を求めなさい。次に、このコイルのまま中心の磁場を 1.2 T にするときの、電流、1 m² あたりの力、1秒あたりに出る熱、銅線の温度が1秒に上がる値を求めなさい（熱は逃げず、銅の密度は $8.96 times 10^3 space "kg/m"^3$、比熱は $3.9 times 10^2$~J/(kg·K)）。先に行きづまるのは力と熱のどちらですか。],
    [(6)　コイル全体の磁気モーメントが $19 "A" dot "m"^2$ となることを示しなさい。中心から 1.0 m の軸の上の磁場を、磁気双極子の式と (2) の式の両方で求めて比べなさい。$R$ が $u$ よりずっと小さいとき、$u \/ sqrt(R^2 + u^2) approx 1 - R^2 \/ (2 u^2)$ です。],
    [(7)　磁気モーメント $0.20 "A" dot "m"^2$、質量 10 g の小さな磁石が、向きを磁場にそろえたまま、軸の上を動きます。摩擦と重力は考えず、コイルの電流は一定に保たれるとします。端の中心で受ける力の大きさと向きを求めなさい。十分遠くで静かに放すと、中心を通る速さはいくらですか（$sqrt(0.464) = 0.681$）。],
    [(8)　中心の近くの、軸の上の1点から、運動エネルギー 1.0 keV の電子が、軸と小さな角をなすいろいろな向きに出ます。磁場は (2) の値で一様とみなします。電子が、軸の上の1点にもう一度集まることを示し、そこまでの距離を求めなさい。],
  )
]
