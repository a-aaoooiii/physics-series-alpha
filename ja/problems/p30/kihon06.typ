#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：到達テスト3(2) は光子2つの不変質量の式を示す。ここは式を与え、3つの光子から同じ親をもつ組を見つける。さらに、光子3つの不変質量の2乗が、2つずつの組の和になることを示して、はじめの粒子の質量を求める。

// 図1：3つの光子の運動量。長さはエネルギーに比例（100 MeV = 1.0 cm）。3 は左、1 は 15.2°、2 は −25.3°
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.01
  let a1 = 180deg - calc.acos(1 - 1.965)
  let a2 = -(180deg - calc.acos(1 - 1.904))
  arr((0, 0), (-380 * s, 0), color: c.purple, w: 1.3pt)
  arr((0, 0), (250 * s * calc.cos(a1), 250 * s * calc.sin(a1)), color: c.purple, w: 1.3pt)
  arr((0, 0), (153 * s * calc.cos(a2), 153 * s * calc.sin(a2)), color: c.purple, w: 1.3pt)
  circle((0, 0), radius: 0.09, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  content((0, 0.2), anchor: "south", lab(size: 8.5pt)[X])
  content((-3.9, 0), anchor: "east", lab(size: 8.5pt, fill: c.purple)[光子3（380 MeV）])
  content((250 * s * calc.cos(a1) + 0.1, 250 * s * calc.sin(a1)), anchor: "west", lab(size: 8.5pt, fill: c.purple)[光子1（250 MeV）])
  content((153 * s * calc.cos(a2) + 0.1, 153 * s * calc.sin(a2)), anchor: "west", lab(size: 8.5pt, fill: c.purple)[光子2（153 MeV）])
})

#problem([6], level: "kihon", title: [3つの光のうち、兄弟はどれか], fuda: "30-4, 30-6", time: [20分], types: ([説明],))[
  止まっていた粒子 X が、$pi^0$ 中間子（質量 135 MeV$\/c^2$）と光子1つに分かれ、$pi^0$ 中間子はすぐに2つの光子に分かれました。測れたのは、最後に出てきた3つの光子だけです（図1）。どの2つが $pi^0$ 中間子から出た「兄弟」なのかは、見ただけではわかりません。

  #zu([1], fig-k06, [3つの光子の運動量の矢印。長さはエネルギーに比例する。])

  光子のエネルギーは $E_1 = 250$~MeV、$E_2 = 153$~MeV、$E_3 = 380$~MeV でした。進む向きのなす角を $psi_(1 2)$ などと書くと
  $ 1 - cos psi_(1 2) = 0.238, quad 1 - cos psi_(1 3) = 1.965, quad 1 - cos psi_(2 3) = 1.904 $
  でした。エネルギーが $E_a$ と $E_b$ で、進む向きのなす角が $psi$ の2つの光子の不変質量 $M$ は、$M^2 c^4 = 2 E_a E_b (1 - cos psi)$ を満たします。この式は使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　光子の3つの組（1と2、1と3、2と3）のそれぞれの不変質量を求め、兄弟がどれかを答えなさい。平方根は、2乗して確かめながら、3けたで求めれば十分です。],
    [(2)　3つの光子全体の不変質量を $M_(1 2 3)$、2つずつの組の不変質量を $M_(1 2)$、$M_(1 3)$、$M_(2 3)$ とします。光子の4元運動量の内積を使って、
      $ M_(1 2 3)^2 = M_(1 2)^2 + M_(1 3)^2 + M_(2 3)^2 $
      を示しなさい。これから X の質量を求め、X が止まっていたことを使う別の計算でも、同じ値になることを確かめなさい。],
    [(3)　もし X が走りながら分かれたら、3つの光子のエネルギーも、なす角も、すべて違う値になります。それでも、(1) と同じ手順で兄弟が見つかる理由を説明しなさい。また、$E_1$ を1%だけ大きく測りまちがえると、$M_(1 2)$ は何パーセントずれますか。1次の近似で求めなさい。],
  )
]
