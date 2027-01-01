#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題8.2(1) は円の中心の平均、第13節の例と確認問題13.3(2) は静電ポテンシャルが0の導体の壁。ここは、値が場所で変わる直線の縁から、実部だけで中を決める式を作り、留数で値を出し、1/z の写像で等ポテンシャル線を読み、z² で直角の角へ写す。

// 図1：平らな面と、面の上の静電ポテンシャル V(x, 0) = V0 a²/(x² + a²)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 4.1
  for i in range(-20, 20) {
    rect((i * 0.2 + 0.02, -0.17), (i * 0.2 + 0.18, 0), fill: luma(205), stroke: none)
  }
  line((-W, 0), (W + 0.15, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 2.1), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((W + 0.21, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0.0, 2.16), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let a = 0.9
  let h = 1.25
  curve(x => (x, h * a * a / (x * x + a * a)), -3.95, 3.95, n: 160, stroke: (paint: c.blue, thickness: 1.3pt, dash: "dashed"))
  line((-0.06, h), (0.06, h), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-0.1, h + 0.05), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$V_0$])
  for s in (1, -1) {
    line((s * a, 0), (s * a, h / 2), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  }
  content((a, -0.24), anchor: "north", lab(size: 8pt, fill: c.sub)[$a$])
  content((-a, -0.24), anchor: "north", lab(size: 8pt, fill: c.sub)[$-a$])
  content((1.35, 0.72), anchor: "west", lab(size: 8pt, fill: c.blue)[面の上の値 $V(x, 0)$（破線）])
  content((-3.9, 1.6), anchor: "west", lab(size: 8pt)[$y > 0$ に電荷はない])
  content((3.4, -0.24), anchor: "north", lab(size: 8pt, fill: c.sub)[細い電極])
})

#problem([1], level: "sogo", title: [縁の静電ポテンシャルから、中の電場を組み立てる], display: [縁の静電ポテンシャルから、\ 中の電場を組み立てる], fuda: "25", secs: "25-2, 25-3, 25-4, 25-6, 25-7, 25-8, 25-10, 25-11, 25-13", time: [120分], types: ([長い計算], [作図]))[
  平らな面 $y = 0$ に、紙面に垂直な細い電極が、すき間なく並んでいます。電極ごとに電圧を変えて、面の上の静電ポテンシャルを $V(x, 0) = V_0 a^2 \/ (x^2 + a^2)$ にしました（$V_0$ と $a$ は正の定数。図1）。$y > 0$ に電荷はなく、場は紙面に平行で、奥行きの向きには変わりません。

  断面を $z = x + ii y$ の複素平面とみて、静電ポテンシャル $V$ を実部にもつ複素ポテンシャルを $Phi = V + ii W$ とします。電場は $E_x - ii E_y = -upright(d) Phi \/ upright(d) z$ です。$Phi$ は $y >= 0$ で正則で、$abs(z)$ が大きいところでは、ある正の定数 $K$ で $abs(Phi) <= K \/ abs(z)$ となるとします。

  #zu([1], fig1, [面の上に並べた電極と、静電ポテンシャルの分布。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　上半分の点 $z_0 = x_0 + ii y_0$（$y_0 > 0$）で、次の式が成り立つことを示しなさい。
      $ Phi(z_0) = 1 / (2 pi ii) integral_(-infinity)^infinity Phi(x) / (x - z_0) dif x $],
    [(2)　$integral_(-infinity)^infinity Phi(x) \/ (x - overline(z_0)) dif x = 0$ を示し、(1) と合わせて、次の式を示しなさい。
      $ V(x_0, y_0) = integral_(-infinity)^infinity p(x) V(x, 0) dif x, quad p(x) = y_0 / (pi [(x - x_0)^2 + y_0^2]) $
      右辺に $W$ が現れないことは、何を意味しますか。],
    [(3)　$p(x)$ は、面の上の値につける重みと読めます。重みの和が1であることを示しなさい。また、その半分が、$abs(x - x_0) < y_0$ の範囲に入ることを示しなさい。点が面に近いときと遠いときの、$V(x_0, y_0)$ の決まり方の違いを説明しなさい。],
    [(4)　(2) の式と留数定理を使って、$V(0, y) = V_0 a \/ (y + a)$ となることを示しなさい（$y > 0$、$y != a$ とします）。],
    [(5)　$Phi = ii a V_0 \/ (z + ii a)$ が、問題の条件をすべて満たすことを確かめ、$V$ と、電場の強さ $abs(bold(E)) = a V_0 \/ abs(z + ii a)^2$ を示しなさい。],
    [(6)　等ポテンシャル線が、点 $-ii a$ を通る円の一部であることを、$1 \/ zeta$ の写像（$zeta = z + ii a$）を使って示しなさい。$V = V_0 \/ 2$ の線が、原点を中心とする半径 $a$ の半円であることを示し、ほかの線も入れて、等ポテンシャル線と電気力線の図を描きなさい。],
    [(7)　面の $abs(x) < a$ の部分から上へ出ていく電場の流束（奥行き1あたり）が、$a$ によらず $V_0$ であることを、$W$ の差を使って示しなさい。その流束は、どこへ行きますか。],
    [(8)　次に、平らな面を折り曲げて、正の $x$ 軸と正の $y$ 軸を2つの壁とする直角の角にします。壁の上の静電ポテンシャルを、角からの距離 $s$ で $V_0 L^4 \/ (s^4 + L^4)$ とします（$L$ は正の定数）。$w = z^2$ で写して、角の内側の複素ポテンシャルが $Phi = ii L^2 V_0 \/ (z^2 + ii L^2)$ となることを示しなさい。これを使って、2つの壁から等しく離れた線の上では $V = V_0 L^2 \/ (r^2 + L^2)$（$r = abs(z)$）、角の近くでは $abs(bold(E)) approx 2 V_0 r \/ L^2$ となることを示しなさい。],
  )
]
