#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第3節 ステップ3・確認問題3.3 は、粒子が受ける4元力 qF^{μν}U_ν。ここは粒子ではなく導体で、1つの系だけで成り立つオームの法則を、どの系でも通じる形に作り直し、動く塩水の電圧と電力に使う。
// 図1：上から見た管。塩水が +x に流れ、磁場は紙面の裏から表（+z）。上下の壁に電極
#let fig-flow = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (5.6, 1.7), fill: c.blue-l, stroke: none)
  line((0, 0), (5.6, 0), stroke: 0.9pt + c.sub)
  line((0, 1.7), (5.6, 1.7), stroke: 0.9pt + c.sub)
  // 電極
  line((2.1, 1.7), (3.5, 1.7), stroke: 3pt + c.orange)
  line((2.1, 0), (3.5, 0), stroke: 3pt + c.orange)
  content((1.95, 1.8), anchor: "south-east", lab(size: 8pt, fill: c.orange)[電極])
  content((1.95, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.orange)[電極])
  // 流れ
  for y in (0.45, 1.25) { arr((0.75, y), (1.75, y), color: c.blue, w: 1.0pt) }
  content((1.25, 0.85), lab(size: 8.5pt, fill: c.blue)[塩水　$u$])
  // 磁場の印
  for p in ((2.55, 0.5), (3.55, 0.5), (4.55, 0.5), (2.55, 1.2), (3.55, 1.2)) {
    circle(p, radius: 0.12, stroke: 0.7pt + c.ink)
    circle(p, radius: 0.03, fill: c.ink, stroke: none)
  }
  content((4.55, 1.2), lab(size: 8.5pt)[$bold(B)$])
  // 幅 d
  line((-0.3, 0), (-0.3, 1.7), stroke: 0.5pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.4, 0.85), anchor: "east", lab(size: 8.5pt)[$d$])
  // 外の回路
  line((2.8, 1.75), (2.8, 2.25), (6.9, 2.25), (6.9, 1.2), stroke: 0.7pt + c.ink)
  line((2.8, -0.05), (2.8, -0.55), (6.9, -0.55), (6.9, 0.5), stroke: 0.7pt + c.ink)
  rect((6.7, 0.5), (7.1, 1.2), stroke: 0.8pt + c.ink, fill: white)
  content((7.25, 0.85), anchor: "west", lab(size: 8pt, w: 2.0cm, al: left)[電圧計\ または抵抗 $R$])
  // 座標軸
  arr((-2.0, 0.2), (-1.3, 0.2), color: c.sub, w: 0.6pt)
  arr((-2.0, 0.2), (-2.0, 0.9), color: c.sub, w: 0.6pt)
  content((-1.25, 0.2), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((-2.0, 0.95), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
})

#problem([1], level: "hyojun", title: [動く導体のオームの法則], fuda: "31-1, 31-3, 31-5, 19-1", time: [35分], types: ([説明],))[
  オームの法則 $bold(J) = sigma bold(E)$（$sigma$ は電気伝導度）は、導体が止まって見える慣性系で成り立つ式です。導体が動いて見える系でも使えるように、作り直します。

  導体の速度を $bold(u)$、4元速度を $U^mu = gamma_u (c, bold(u))$ とします（$gamma_u = 1 \/ sqrt(1 - u^2 \/ c^2)$）。$sigma$ と、電荷密度 $rho_0$ は、導体が止まって見える系で測った数と決めます。電磁場テンソルを $F^(mu nu)$（$F^(0 i) = E_i \/ c$、$F^(1 2) = B_z$、$F^(2 3) = B_x$、$F^(3 1) = B_y$ で、反対称）として、4元電流 $J^mu = (c rho, bold(J))$ についての次の式を考えます。
  $ J^mu = rho_0 U^mu + sigma F^(mu nu) U_nu $

  (3) と (4) では、図1の管を流れる塩水を考えます。

  #zu([1], fig-flow, [管を磁場の向きから見た図。塩水は $x$ の向きに流れ、磁場 $bold(B)$ は紙面の裏から表（$z$ の向き）。電極は $y$ の向きに向かい合う。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　この式が、導体が止まって見える系では $rho = rho_0$ とオームの法則になることを確かめ、どの慣性系でも成り立つと言える理由を説明しなさい。また、$rho_0 = -U_mu J^mu \/ c^2$ を示しなさい。],
    [(2)　導体が速度 $bold(u)$ で動いて見える系での $rho$ と $bold(J)$ を、$rho_0$、$sigma$、$bold(u)$、$bold(E)$、$bold(B)$ で表しなさい。また、$u \/ c$ の1次までで、$bold(J) approx rho bold(u) + sigma (bold(E) + bold(u) times bold(B))$ となることを示しなさい。],
    [(3)　絶縁体でできた幅 $d = 2.0$~cm の四角い管を、塩水が一様な速さ $u = 0.50$~m/s で流れています。流れにも幅の向きにも垂直に、一様な磁場 $B = 0.10$~T をかけます。向かい合う壁の電極に、電流をほとんど流さない電圧計をつなぎます。電圧を求め、それが $sigma$ によらない理由を説明しなさい。],
    [(4)　電圧計のかわりに、抵抗 $R$ をつなぎます。電極のあいだの塩水の抵抗を $r$ とします。流れる電流を求めなさい。また、磁場が塩水を押しもどす力の仕事率の大きさが、回路全体で使われる電力に等しいことを示しなさい。],
  )
]
