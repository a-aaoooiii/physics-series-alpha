#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節 ステップ7 と例題「電荷0の孤立した導体球」は、像を使って、球に現れる電荷と球のポテンシャルを求める。第1節の例題・確認問題は対称な並び。ここは像を使わず、2つの状態をくらべる式から、どんな形の導体でも成り立つ形で同じ量を求め、像の見つからない同軸の導線と管に使う。

// 図1：(a) 導体が1つと点 P の電荷 q。(b) 同じ軸の導線（半径 a）と管（半径 b）のあいだ、軸から s の点に電荷 q（断面）
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  hobby((-1.0, 0.1), (-0.35, 0.85), (0.6, 0.55), (0.95, -0.25), (0.1, -0.75), (-0.75, -0.6), close: true,
    fill: luma(232), stroke: (paint: c.ink, thickness: 0.8pt))
  content((0, 0), lab(size: 8.5pt)[導体])
  circle((2.1, 0.75), radius: 0.11, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
  line((2.04, 0.75), (2.16, 0.75), stroke: (paint: c.red, thickness: 0.8pt))
  line((2.1, 0.69), (2.1, 0.81), stroke: (paint: c.red, thickness: 0.8pt))
  content((2.28, 0.75), anchor: "west", lab(size: 8.5pt)[P の電荷 $q$])
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 1.62, fill: luma(232), stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, 0), radius: 1.45, fill: white, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((0, 0), radius: 0.2, fill: luma(210), stroke: (paint: c.ink, thickness: 0.8pt))
  let t = 28deg
  let p = (0.88 * calc.cos(t), 0.88 * calc.sin(t))
  line((0, 0), p, stroke: (paint: c.sub, thickness: 0.6pt))
  circle(p, radius: 0.11, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
  line((p.at(0) - 0.06, p.at(1)), (p.at(0) + 0.06, p.at(1)), stroke: (paint: c.red, thickness: 0.8pt))
  line((p.at(0), p.at(1) - 0.06), (p.at(0), p.at(1) + 0.06), stroke: (paint: c.red, thickness: 0.8pt))
  content((p.at(0) + 0.08, p.at(1) + 0.13), anchor: "south", lab(size: 8.5pt)[$q$])
  content((0.46, 0.34), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$s$])
  // b
  let u = 215deg
  line((0, 0), (1.45 * calc.cos(u), 1.45 * calc.sin(u)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.85 * calc.cos(u) + 0.02, 0.85 * calc.sin(u) - 0.08), anchor: "north-west", lab(size: 8.5pt, fill: c.sub)[$b$])
  // 導線
  line((0.13, -0.15), (1.72, -0.62), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.76, -0.62), anchor: "west", lab(size: 8pt)[導線（半径 $a$）])
  content((1.76, 0.35), anchor: "west", lab(size: 8pt)[管（内側の半径 $b$）])
})

#problem([2], level: "hatten", title: [2つの状態をくらべて、像を使わずに電荷を求める], fuda: "18-1, 18-2, 18-5, 17-9", time: [75分], types: ([説明],))[
  いくつかの導体（番号 $i$）が、決まった場所に置かれています。この同じ導体の並びに、違う電荷を与えた2つの静電平衡の状態を考えます。

  - 状態1：導体の外の電荷密度が $rho$、導体 $i$ の全電荷が $Q_i$、ポテンシャルが $V_i$、空間のポテンシャルが $phi$。
  - 状態2：同じ量が、それぞれ $rho'$、$Q'_i$、$V'_i$、$phi'$（′ は状態を区別する印で、微分ではありません）。

  どちらの状態でも、電荷は有限の範囲にあり、ポテンシャルは無限遠で0です。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 12mm, row-gutter: 5pt, align: center + bottom,
      fig1a, fig1b,
      [(a) 1つの導体と点電荷], [(b) 同じ軸の導線と管（断面）],
    )
  }, [左は小問 (2)、右は小問 (3) の並び。左の導体の形は何でもよい。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　2つの状態のあいだに、次の式が成り立つことを示しなさい（積分は、導体の外の空間全体）。
      $ sum_i Q_i V'_i + integral rho phi' dif V = sum_i Q'_i V_i + integral rho' phi dif V $
      点 P に点電荷 $q$ があるときは、その点電荷の分の $integral rho phi' dif V$ を $q phi'(upright(P))$ と読みます（もう一方の状態では、P に電荷がないとします）。],
    [(2)　導体が1つだけあり、静電容量は $C$ です。ほかに電荷がないとき、この導体のポテンシャルを $V_0$ にすると、点 P のポテンシャルは $f V_0$ になります。$f$ は、導体の形と P の位置だけで決まる数です。

      次に、点 P に点電荷 $q$ を置きます（図1(a)）。導体を接地したとき、導体に現れる全電荷を求めなさい。また、導体を接地せず、全電荷が0のとき、導体のポテンシャルを求めなさい。どちらも $q$、$f$、$C$ のうち必要なもので表します。最後に、半径 $R$ の導体球（P は中心から距離 $a$）で、像を使った結果と一致することを確かめなさい。],
    [(3)　半径 $a$ の長い導線を、同じ軸の、内側の半径 $b$ の導体の管が囲んでいます。どちらも接地されています。あいだの、軸から距離 $s$ の点に、点電荷 $q$ があります（図1(b)。端の効果は無視します）。導線と管に現れる全電荷を、それぞれ求めなさい。

      導線の表面のすぐそばにできた電荷 $q$ が、管までゆっくり動くとします（各瞬間は静電平衡とみなせます）。大地から導線へ移る電荷の合計を求め、その半分が移り終わるときの $s$ を求めなさい。$a = 25$~μm、$b = 1.0$~cm のとき、$s = 10 a$ まで動いただけで、全体の何割が移りますか（$ln 400 = 5.99$、$ln 10 = 2.303$）。],
  )
]
