#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節は弦のラグランジアン密度から運動方程式とエネルギーを出す。ここは同じ形の式に電荷・電流・電圧を読みこみ、「通りぬけた電荷」を場の変数に選ぶと、連続の式が自動的に成り立つことと、エネルギーの流れが電流×電圧になることを見る。

// 図1：ケーブルの短い区間。点 x と x + Δx を、左から右へ通りぬけた電荷の合計が Q(x, t)、Q(x + Δx, t)
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // 外側の導体（断面）
  rect((0, 0.95), (9, 1.15), fill: c.gray-l, stroke: 0.7pt + c.sub)
  rect((0, -1.15), (9, -0.95), fill: c.gray-l, stroke: 0.7pt + c.sub)
  // 内側の導体
  rect((0, -0.2), (9, 0.2), fill: c.blue-l, stroke: 0.8pt + c.blue)
  rect((3.2, -0.2), (5.8, 0.2), fill: c.orange-l, stroke: 0.8pt + c.orange)
  content((4.5, 0.25), anchor: "south", lab(size: 8pt, fill: c.orange)[電荷 $lambda Delta x$])
  for xx in (3.2, 5.8) { line((xx, -1.45), (xx, 0.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed")) }
  arr((2.3, 0), (3.05, 0), color: c.red, w: 1.4pt)
  arr((5.95, 0), (6.7, 0), color: c.red, w: 1.4pt)
  content((2.2, 0.27), anchor: "south", lab(size: 8pt, fill: c.red)[$Q(x, t)$])
  content((7.0, 0.27), anchor: "south", lab(size: 8pt, fill: c.red)[$Q(x + Delta x, t)$])
  content((3.2, -1.5), anchor: "north", lab(size: 8pt, fill: c.sub)[$x$])
  content((5.8, -1.5), anchor: "north", lab(size: 8pt, fill: c.sub)[$x + Delta x$])
  content((9.12, 0), anchor: "west", lab(size: 8pt, fill: c.blue)[内側の導体])
  content((9.12, 1.05), anchor: "west", lab(size: 8pt, fill: c.sub)[外側の導体])
})

#problem([9], level: "kihon", title: [ケーブルを伝わる信号を、場として書く], fuda: "31-8, 20-5", time: [20分], types: ([説明],))[
  内側の導体を外側の導体で囲んだ、長いケーブルがあります（図1）。信号が来ると、内側の導体の点 $x$ を電流 $I(x, t)$ が右へ流れ、内側の導体は長さあたり $lambda(x, t)$ の電荷を帯びます。外側の導体には、いつも、符号が反対で同じ大きさの電流と電荷があります。導体の抵抗は0とします。

  長さあたりの自己インダクタンスを $ell_1$、長さあたりの静電容量を $c_1$ とします（どちらも定数）。長さあたりの磁場のエネルギーは $ell_1 I^2 \/ 2$、電場のエネルギーは $lambda^2 \/ (2 c_1)$、2つの導体のあいだの電圧は $lambda \/ c_1$ です。

  はじめ、ケーブルのどこにも電荷と電流はありません。それ以後、内側の導体の点 $x$ を右へ通りぬけた電荷の合計を $Q(x, t)$ とし、これを場の変数に選びます。$Q_t = partial Q \/ partial t$、$Q_x = partial Q \/ partial x$ と略し、ラグランジアン密度を次のようにおきます。
  $ cal(L) = 1 / 2 ell_1 Q_t^2 - 1 / (2 c_1) Q_x^2 $
  #zu([1], fig-k09, [ケーブルの縦の断面。$x$ と $x + Delta x$ のあいだにたまる電荷は、入った電荷と出た電荷の差。])
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$I = Q_t$、$lambda = -Q_x$ となるわけを説明しなさい。また、$partial lambda \/ partial t + partial I \/ partial x = 0$ が、どんな $Q(x, t)$ でも成り立つことを示しなさい。$cal(L)$ の2つの項は、それぞれ何のエネルギーですか。],
    [(2)　場のオイラー-ラグランジュ方程式
      $ (partial) / (partial t) (partial cal(L)) / (partial Q_t) + (partial) / (partial x) (partial cal(L)) / (partial Q_x) - (partial cal(L)) / (partial Q) = 0 $
      から、信号の速さを $ell_1$ と $c_1$ で表しなさい。長さ 100 m のケーブルを信号が進むのに、何 s かかりますか。ここでは、$ell_1$ を $2.5 times 10^(-7)$~H/m、$c_1$ を $1.0 times 10^(-10)$~F/m とします。また、導体の半径が $a$ と $b$（$a < b$）で、あいだが真空の同軸ケーブルでは
      $ ell_1 = mu_0 / (2 pi) ln b / a, quad c_1 = (2 pi epsilon_0) / (ln (b \/ a)) $
      です。このときの速さを求めなさい。],
    [(3)　エネルギーの流れは $Q_t partial cal(L) \/ partial Q_x$ です。これが電流と電圧の積になることを示しなさい。また、弦のラグランジアン密度 $rho u_t^2 \/ 2 - S u_x^2 \/ 2$（$u$ は横のずれ、$rho$ は線密度、$S$ は張力）と見比べて、弦の $u$、$rho$、$S$、$u_t$、横向きの力 $-S u_x$ が、ケーブルでは何にあたるかを表にしなさい。],
  )
]
