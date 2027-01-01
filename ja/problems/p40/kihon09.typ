#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節の例題・確認問題9.3(3) は、決まった重ね合わせの期待値の動きを求める。ここは状態を決めずに、半周期の時間発展演算子そのものがパリティの定数倍になることを示し、形だけを与えた波の図を描く。

// 図1：t = 0 の確率密度。左 y = −2.2 に標準偏差 0.3 の高い山、右 y = 1.4 に標準偏差 0.8 の低い山（重みは半分ずつ）
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.0, 2.3)
  let ga(y, m, s) = 0.5 * calc.exp(-calc.pow((y - m) / s, 2) / 2) / (s * calc.sqrt(2 * calc.pi))
  let P(y) = ga(y, -2.2, 0.3) + ga(y, 1.4, 0.8)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-4.0 * sx, 0), (4.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.08), (0, 1.85), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.3 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 1.9), anchor: "south", lab(size: 8pt, fill: c.sub)[$|psi(x, 0)|^2$])
  line(..range(0, 241).map(i => { let y = -4 + 8 * i / 240; (y * sx, P(y) * sy) }), stroke: (paint: c.blue, thickness: 1.3pt))
  for (v, t) in ((-2.2, [$-b$]), (0, [$0$]), (1.4, [$a$])) {
    line((v * sx, -0.06), (v * sx, 0.06), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

#problem([9], level: "kihon", title: [半周期あとの波の形], fuda: "40-8, 40-9, 39-4", time: [15分], types: ([作図], [説明]))[
  質量 $m$、角振動数 $omega$ の調和振動子を考えます（古典的な周期は $T = 2 pi \/ omega$）。消滅演算子 $hat(a)$ とハミルトニアン $hat(H)$ は、次のとおりです。$|n chevron.r$ は、$hat(N)$ の固有値 $n$ の固有ケットとします。
  $ hat(a) = 1 / sqrt(2) (hat(x) / ell + (ii ell) / ℏ hat(p)), quad ell = sqrt(ℏ / (m omega)), quad hat(H) = ℏ omega (hat(N) + 1 / 2), quad hat(N) = hat(a)^dagger hat(a) $
  左右を入れかえるパリティの演算子を $hat(P)$ とします（$hat(P) psi(x) = psi(-x)$）。$hat(P)$ はエルミートで、$hat(P)^2 = hat(1)$ です。また、次の2つが成り立ちます（使ってかまいません）。
  $ hat(P) hat(x) hat(P) = -hat(x), quad hat(P) hat(p) hat(P) = -hat(p) $

  #zu([1], fig-k09, [時刻0の確率密度。左の $x = -b$ に高くて細い山、右の $x = a$ に低くて広い山がある。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$hat(P) hat(a) hat(P) = -hat(a)$ と $hat(P) hat(a)^dagger hat(P) = -hat(a)^dagger$ を示しなさい。これと $hat(P) |0 chevron.r = |0 chevron.r$（基底状態は偶関数）から、固有関数の形を使わずに、$hat(P) |n chevron.r = (-1)^n |n chevron.r$ を示しなさい。],
    [(2)　時間発展演算子 $hat(U)(t) = ee^(-ii hat(H) t \/ ℏ)$ について、$hat(U)(T \/ 2) = -ii hat(P)$ と $hat(U)(T) = -hat(1)$ を示しなさい。],
    [(3)　時刻0の確率密度が、図1の形をしているとします。時刻 $T \/ 2$ と $T$ の確率密度を描きなさい。],
    [(4)　(3) の答えが、波の細かい形によらずに決まるのは、エネルギー準位のどんな性質のおかげですか。古典的なばねにつけたおもりの、半周期あとの位置とくらべなさい。また、エネルギー準位には $ℏ$ が入っているのに、もどるまでの時間 $T$ に $ℏ$ が入らないのはなぜですか。],
  )
]
