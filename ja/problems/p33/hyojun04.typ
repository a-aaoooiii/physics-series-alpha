#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第4節ステップ5は κ_S = κ_T/γ を導き、例題は κ_T を与えられて水の C_P − C_V を出す。ここは圧力の変化が伝わる速さから κ_S を決め、測りにくい κ_T と C_V を逆に求める。

// 図1：管の中の薄い層。つり合いの位置 x と x + Δx が、u(x,t) と u(x+Δx,t) だけずれる
#let fig-layer = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (8.2, 1.0), fill: c.blue-l, stroke: none)
  line((0, 0), (8.2, 0), stroke: 1.2pt + c.ink)
  line((0, 1.0), (8.2, 1.0), stroke: 1.2pt + c.ink)
  // つり合いのときの層（破線）
  line((2.6, 0), (2.6, 1.0), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  // ずれた層
  rect((3.3, 0.02), (4.8, 0.98), fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.0pt))
  line((4.4, 0), (4.4, 1.0), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  arr((2.6, 1.22), (3.3, 1.22), color: c.orange, w: 0.9pt)
  content((2.95, 1.3), anchor: "south", lab(size: 8pt, fill: c.orange)[$u(x, t)$])
  arr((4.4, 1.22), (4.8, 1.22), color: c.orange, w: 0.9pt)
  content((4.62, 1.3), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$u(x + Delta x, t)$])
  content((2.6, -0.1), anchor: "north", lab(size: 8.5pt)[$x$])
  content((4.4, -0.1), anchor: "north", lab(size: 8.5pt)[$x + Delta x$])
  // まわりの液体が押す力
  arr((2.75, 0.5), (3.27, 0.5), color: c.blue, w: 1.1pt)
  arr((5.4, 0.5), (4.84, 0.5), color: c.blue, w: 1.1pt)
  content((5.5, 0.5), anchor: "west", lab(size: 8pt, fill: c.blue)[まわりの液体が押す])
})

#problem([4], level: "hyojun", title: [音の速さから、測りにくい2つの量を出す], fuda: "33-4, 11-1", time: [30分], types: ([説明],))[
  まっすぐな管に入った液体の中を、圧力の小さな変化が、管にそって伝わります（音）。つり合いのとき位置 $x$ にある薄い層の、管にそったずれを $u(x, t)$ とします（図1）。つり合いのときの密度を $rho$、つり合いのときからの圧力の変化を $p(x, t)$ とします。ずれは小さく、管と液体の摩擦は無視します。

  #zu([1], fig-layer, [管の中の薄い層。破線はつり合いのときの位置。両側の液体が、層を押している。])

  応答係数の記号は、体膨張率 $alpha = (1 \/ V)(partial V \/ partial T)_P$、等温圧縮率 $kappa_T = -(1 \/ V)(partial V \/ partial P)_T$、断熱圧縮率 $kappa_S = -(1 \/ V)(partial V \/ partial P)_S$、定圧熱容量 $C_P$、定積熱容量 $C_V$ です。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$u(x, t)$ が波動方程式にしたがうことを、薄い層の運動方程式から示しなさい。伝わる速さが $c_upright(s) = 1 \/ sqrt(rho kappa_S)$ となることも示しなさい。圧縮率に、$kappa_T$ ではなく $kappa_S$ を使うのは、なぜですか。],
    [(2)　$kappa_T - kappa_S = T V alpha^2 \/ C_P$ を示しなさい。],
    [(3)　液体のベンゼンは、293 K で、密度が 879 kg/m³、音の速さが $1.32 times 10^3$~m/s、体膨張率が $1.2 times 10^(-3) space "K"^(-1)$、1 kg あたりの定圧熱容量が $1.7 times 10^3$~J/(kg·K) とします。$kappa_S$、$kappa_T$、$C_P \/ C_V$ と、1 kg あたりの定積熱容量を求めなさい。],
    [(4)　(3) のベンゼンを、変形しない容器にすきまなく入れて 1 K 温めると、圧力はどれだけ上がりますか。この値をもとに、液体の定積熱容量を直接測るのがむずかしい理由を説明しなさい。],
  )
]
