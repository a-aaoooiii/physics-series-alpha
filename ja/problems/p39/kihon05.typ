#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「窒素の分子の振動」・確認問題5.3・到達テスト5 は、1つの分子の間隔と零点エネルギーを求める。ここは同じ谷に重さのちがう原子核を入れて零点エネルギーの差を出し、それが分子の切れやすさの差になるところまで進む。

// 図1：2つの原子のあいだのポテンシャルエネルギー。V = 4.75 (1 − e^(−u))²（u = (d − d0)·定数、谷の形の例）。縦は 1 eV を 0.55 cm。
#let fig-k05 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.5
  let sy = 0.55
  let v(u) = 4.75 * calc.pow(1 - calc.exp(-u), 2)
  let x0 = -1.0
  line((x0 * sx, 0), (4.7 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((4.75 * sx, 0), anchor: "west", lab(size: 8pt)[原子のあいだの距離 $d$])
  line((x0 * sx, 0), (x0 * sx, 6.0 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((x0 * sx, 6.1 * sy), anchor: "south", lab(size: 8pt)[$V$（eV）])
  for (e, t) in ((0, [$0$]), (4.75, [$4.75$])) {
    line((x0 * sx, e * sy), (x0 * sx - 0.08, e * sy), stroke: 0.5pt + c.sub)
    content((x0 * sx - 0.12, e * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  line((x0 * sx, 4.75 * sy), (4.5 * sx, 4.75 * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  line(..range(0, 201).map(i => { let u = -0.74 + 5.24 * i / 200; (u * sx, v(u) * sy) }), stroke: 1.4pt + c.blue)
  content((3.3 * sx, 4.85 * sy), anchor: "south", lab(size: 8pt)[2つの原子がばらばらのとき])
  line((0, 0), (0, -0.08), stroke: 0.5pt + c.sub)
  content((0, -0.14), anchor: "north", lab(size: 8pt)[谷の底])
})

#problem([5], level: "kihon", title: [重い水素の分子は、切れにくい], fuda: "39-5, 36-1", time: [15分], types: ([見積もり], [説明]))[
  水素の分子 $"H"_2$ の2つの原子は、図1 のような谷の形のポテンシャルエネルギーの中で、近づいたり離れたりしています。谷の底から測って、2つの原子をばらばらに引き離すのに 4.75 eV 要るとします。谷の形は、電子が2つの原子核を結びつけるはたらきで決まり、原子核の質量によらないとします。だから、原子核の質量が2倍の水素（重水素）の分子 $"D"_2$ でも、同じ形です。
  #zu([1], fig-k05, [2つの原子のあいだのポテンシャルエネルギー。谷の底の近くだけは、放物線とみなせる。])
  谷の底の近くを、ばね定数 $s$ の放物線とみなします。分子の振動は、換算質量 $mu$（質量 $M$ の同じ原子が2つなら $mu = M \/ 2$）の粒子の、角振動数 $omega = sqrt(s \/ mu)$ の量子調和振動子として扱えます。$"H"_2$ では $ℏ omega = 0.54$~eV とします。$sqrt(2) = 1.414$ です。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$"D"_2$ の $ℏ omega$ を求めなさい。また、$"H"_2$ と $"D"_2$ の零点エネルギーを求めなさい。],
    [(2)　いちばん低い状態にある分子を、ばらばらの原子に切り離すのに要るエネルギーを、$"H"_2$ と $"D"_2$ について求めなさい。谷の底の近くを広げた図を描き、2つの分子のいちばん低いエネルギーを描きこみなさい。],
    [(3)　分子の切れる速さが、(2) のエネルギー $Delta E$ のボルツマン因子 $ee^(-Delta E \/ (k_upright(B) T))$ に比例し、比例の係数は2つの分子で同じとします。300 K（$k_upright(B) T = 0.0259$~eV）では、$"H"_2$ は $"D"_2$ の何倍切れやすいですか（$ee^3 approx 20$ を使ってよい）。古典力学で考えると切れやすさに差が出ないわけと、温度を上げると差がどうなるかも説明しなさい。],
  )
]
