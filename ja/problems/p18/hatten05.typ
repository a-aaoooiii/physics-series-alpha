#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第5節の例題「電荷0の孤立した導体球」と確認問題5.3(3) は、止まった電荷が受ける力を求めるところまで。確認問題5.2(2) は平面から引き離す仕事。ここは、球の力をポテンシャルエネルギーに直し、角運動量をもって近づくイオンの運動に使って、つかまる断面積を求め、双極子とみなした近似と比べる。

// 図1：電荷0の導体の粒（半径 R）と、衝突径数 b で近づくイオン
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 0.8
  let b = 1.45
  let dash = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  line((-5.2, 0), (2.2, 0), stroke: dash)
  line((-4.6, b), (0.9, b), stroke: dash)
  circle((0, 0), radius: R, fill: luma(232), stroke: (paint: c.ink, thickness: 0.9pt))
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
  line((0, 0), (R * calc.cos(-50deg), R * calc.sin(-50deg)), stroke: (paint: c.sub, thickness: 0.6pt))
  content((0.2, -0.42), anchor: "north-east", lab(size: 8.5pt)[$R$])
  content((0.95, -0.55), anchor: "west", lab(size: 8.5pt)[電荷0の導体の粒])
  arr((-4.6, b), (-3.6, b), color: c.blue, w: 1.2pt)
  circle((-4.6, b), radius: 0.11, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
  line((-4.66, b), (-4.54, b), stroke: (paint: c.red, thickness: 0.8pt))
  line((-4.6, b - 0.06), (-4.6, b + 0.06), stroke: (paint: c.red, thickness: 0.8pt))
  content((-4.6, b + 0.16), anchor: "south", lab(size: 8.5pt)[イオン（電荷 $q$、エネルギー $K_0$）])
  line((-2.6, 0.03), (-2.6, b - 0.03), stroke: (paint: c.orange, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((-2.7, b / 2), anchor: "east", lab(size: 8.5pt, fill: c.orange)[衝突径数 $b$])
})

#problem([5], level: "hatten", title: [電荷0の粒が、イオンをつかまえる], fuda: "18-5, 18-8, 6-5", time: [80分], types: ([長い計算],))[
  真空の中に、半径 $R$ の小さな導体の粒が浮かんでいます。粒は接地されておらず、全電荷は0です。そこへ、遠くから、電荷 $q$、質量 $m$ のイオンが、運動エネルギー $K_0$、衝突径数 $b$ で近づきます（図1）。衝突径数は、遠くのイオンの進む直線と、それに平行で粒の中心を通る直線の距離です。

  粒はイオンよりずっと重いので、動かないとします。イオンは点電荷とみなし、粒の表面にふれると、粒についてしまいます。重力と、ほかの粒やイオンの影響は無視し、各瞬間は静電平衡とみなします。

  #zu([1], fig1, [粒に近づくイオン。破線は、粒がないときのイオンの道すじと、それに平行で粒の中心を通る直線。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　イオンが粒の中心から距離 $r$（$r > R$）にあるとき、イオンのポテンシャルエネルギーが、無限遠を基準にして、次の式で表されることを示しなさい。
      $ U(r) = -(q^2 R^3) / (8 pi epsilon_0 r^2 (r^2 - R^2)) $],
    [(2)　イオンが粒につくための、$b$ の条件を求めなさい。粒につくイオンの $b$ の上限を $b_"max"$ とし、つかまる断面積 $S_"c" = pi b_"max"^2$ を、$R$、$q$、$K_0$、$epsilon_0$ で表しなさい。],
    [(3)　遠くのイオンから見ると、粒は、イオンの電場で生じた双極子のように見えます。粒を、大きさのない双極子とみなした近似で、イオンのポテンシャルエネルギーと、つかまる断面積（この近似では、中心まで落ちこむイオンの断面積）を求めなさい。それを (2) の結果とくらべて、(2) の式のそれぞれの部分が何を表すかを説明しなさい。
      $R = 40$~nm、$q = e$（電気素量）、$K_0 = 0.018$~eV のとき、$S_"c"$ は粒の断面 $pi R^2$ の何倍ですか。$S_"c"$ の値も求めなさい（$e^2 \/ (4 pi epsilon_0) = 1.44 "eV" dot "nm"$）。],
  )
]
