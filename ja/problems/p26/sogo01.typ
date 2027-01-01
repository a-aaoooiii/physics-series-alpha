#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「上半分と下半分で違う値の球面」は、落ち着いた静電ポテンシャルの係数だけ。ここは岩の中の殻の温度で、熱しはじめの殻の近く（熱核）→ 球面の平均で棒の問題に直した中心の温度 → 落ち着いた温度の級数と対称性 → 外へ出ていく熱と、遠くから見える熱の源の位置まで、1つの場面で通す。

// 図1：岩の中の球形の殻の断面。上半分は U0、下半分は 0
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.35
  let st = (paint: c.sub, thickness: 0.5pt)
  rect((-2.6, -1.75), (2.6, 1.75), fill: c.gray-l, stroke: none)
  arc((0, 0), start: 4deg, stop: 176deg, radius: a, anchor: "origin", stroke: (paint: c.red, thickness: 2.4pt))
  arc((0, 0), start: 184deg, stop: 356deg, radius: a, anchor: "origin", stroke: (paint: c.blue, thickness: 2.4pt))
  line((0, -2.0), (0, 2.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.21), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  line((-a, 0), (a, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  // 点 (r, θ)
  let th = 38deg
  let P = (0.92 * calc.sin(th), 0.92 * calc.cos(th))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.7pt))
  circle(P, radius: 0.05, fill: c.ink, stroke: none)
  circle((0, 0), radius: 0.045, fill: c.ink, stroke: none)
  arc((0, 0), start: 90deg - th, stop: 90deg, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.17, 0.56), lab(size: 8pt)[$theta$])
  content((0.42, 0.3), anchor: "west", lab(size: 8pt)[$r$])
  // 半径 a
  line((0, 0), (a * calc.cos(215deg), a * calc.sin(215deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((-0.62, -0.52), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$a$])
  content((1.02, 1.3), anchor: "west", lab(size: 8.5pt, fill: c.red)[$U_0$ に保つ])
  content((1.02, -1.3), anchor: "west", lab(size: 8.5pt, fill: c.blue)[0 に保つ])
  content((-2.5, 1.5), anchor: "west", lab(size: 8.5pt, fill: c.sub)[岩])
})

#problem([1], level: "sogo", title: [岩の中の球形の殻を、上半分だけ温める], fuda: "26", secs: "26-1, 26-2, 26-3, 26-6, 26-7, 26-8, 26-9, 26-10", time: [110分], types: ([見積もり], [説明]))[
  一様な岩の中に、半径 $a$ の薄い球形の殻が埋まっています。殻の中も同じ岩で満たされ、岩は殻よりずっと遠くまで広がっています。岩の熱伝導率を $kappa$、熱拡散率を $D$ とします。温度は、はじめの一様な岩の温度を0として測り、$u$ と書きます。

  時刻 $t = 0$ から、殻の上半分を温度 $U_0$（$U_0 > 0$）に、下半分を温度0に保ちます。赤道には、細い断熱のすき間があります（図1）。殻の中心を原点とし、点の位置を、中心からの距離 $r$ と、$z$ 軸からの角 $theta$ で表します。数値が要るときは、$a = 1.0$~m、$U_0 = 80$~K、$D = 1.0 times 10^(-6)$~m²/s、$kappa = 2.5$~W/(m·K)、$pi^2 approx 9.87$ とします。

  #zu([1], fig1, [岩に埋まった球形の殻の、$z$ 軸を含む断面。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　殻の中の温度 $u(r, theta, t)$ が満たす方程式、初めの条件、境界の条件を書き、方程式の型を答えなさい。十分に時間がたち、温度が時刻によらなくなったあとの方程式と型も答えなさい。そのときの温度を決めるのに、初めの条件が要らない理由を説明しなさい。],
    [(2)　熱しはじめのころ、上半分の殻のすぐ近く（赤道から離れたところ）では、殻を平らな壁とみなせます。殻から中へ測った深さを $x$ とすると、温度が
      $ u = (2 U_0) / sqrt(pi) integral_(x \/ sqrt(4 D t))^infinity ee^(-w^2) dif w $
      となることを示しなさい。壁のかわりに、$x < 0$ の側に、初めの温度が $2 U_0$ の長い棒がつながっていると考えるとよいです。また、殻の 1 m² から1秒あたりに中へ入る熱が $kappa U_0 \/ sqrt(pi D t)$ であることを示し、熱の広がりの幅 $sqrt(2 D t)$ が $a \/ 10$ になる時刻を求めなさい。],
    [(3)　半径 $r$ の球面の上での $u$ の平均は $overline(u)(r, t) = (1 \/ 2) integral_0^pi u sin theta dif theta$ です。これが次の式を満たすことを示しなさい。
      $ (partial overline(u)) / (partial t) = D / r^2 (partial) / (partial r) (r^2 (partial overline(u)) / (partial r)) $
      さらに、$v = U_0 \/ 2 - overline(u)$ とおいて $r v$ の満たす式を調べ、中心の温度が、$tau = a^2 \/ (pi^2 D)$ として次のようになることを示しなさい。
      $ u(0, t) = U_0 / 2 [1 + 2 sum_(n = 1)^infinity (-1)^n ee^(-n^2 t \/ tau)] $],
    [(4)　中心の温度が、最後の値の 90% になる時刻を見積もりなさい（$ln 20 approx 3.00$）。],
    [(5)　時刻によらなくなったあとの殻の中の温度が、次の式になることを示しなさい。$cos theta > 0$ で1、$cos theta < 0$ で $-1$ となる関数が $(3 \/ 2) P_1 - (7 \/ 8) P_3 + (11 \/ 16) P_5 - dots$（$P_l$ は $P_l (cos theta)$）と展開できることを使ってよいとします。
      $ u = U_0 [1 / 2 + 3 / 4 (r / a) P_1 - 7 / 16 (r / a)^3 P_3 + 11 / 32 (r / a)^5 P_5 - dots] $
      また、赤道面の上の温度がどこでも $U_0 \/ 2$ になることを、級数を使わずに、対称性から説明しなさい。],
    [(6)　(5) の温度について、$z$ 軸の上の $z = a \/ 2$ の値を、$P_5$ の項まで使って求めなさい。また、中心での熱の流れの密度の向きと大きさを、式と数値で答えなさい。],
    [(7)　時刻によらなくなったあとの、殻の外の温度を書きなさい（遠くで0に近づきます）。殻から遠くへ出ていく熱が、1秒あたり $2 pi kappa a U_0$ であることを示し、数値を求めなさい。],
    [(8)　岩の中の1点から、1秒あたり $q$ の熱が出つづけるとき、その点から距離 $ell$ の点の、時刻によらない温度は $q \/ (4 pi kappa ell)$ です。遠くから見ると、(7) の温度は、$z$ 軸の上のある1点に置いた熱の源のつくる温度と、$1 \/ r^2$ の項まで同じになります。その点の位置を求め、それが殻の外にある理由を説明しなさい。],
  )
]
