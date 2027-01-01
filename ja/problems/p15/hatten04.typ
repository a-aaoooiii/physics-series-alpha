#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第9節の「時間とともに変わらない温度」と確認問題6.3 は、熱の流れの形だけを扱う。ここは、表面から空気へ逃げる熱の条件をつけて、巻く厚さで熱の量がどう変わるかを、円柱・平らな壁・球で比べる。

// 図1：円柱の断面。半径 a の円柱と、半径 b まで巻いた断熱材
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  circle((0, 0), radius: 1.5, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.1pt))
  circle((0, 0), radius: 0.62, fill: c.red-l, stroke: (paint: c.red, thickness: 1.1pt))
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4)
  line((0, 0), (0.62 * calc.cos(35deg), 0.62 * calc.sin(35deg)), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  line((0, 0), (1.5 * calc.cos(-40deg), 1.5 * calc.sin(-40deg)), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
  circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  content((0.16, 0.24), anchor: "center", lab(size: 8pt)[$a$])
  content((0.72, -0.78), anchor: "center", lab(size: 8pt)[$b$])
  // 文字は外に出して引き出し線で
  let ld = (paint: c.sub, thickness: 0.4pt)
  line((-0.62 * calc.cos(20deg), 0.62 * calc.sin(20deg)), (-2.0, 0.75), stroke: ld)
  content((-2.05, 0.75), anchor: "east", lab(size: 8pt, fill: c.red)[円柱の表面 $T_1$])
  line((-1.5 * calc.cos(25deg), -1.5 * calc.sin(25deg)), (-2.0, -0.85), stroke: ld)
  content((-2.05, -0.85), anchor: "east", lab(size: 8pt, fill: c.orange)[断熱材の表面 $T_s$])
  content((-0.55, -0.98), anchor: "center", lab(size: 8pt, fill: c.orange)[断熱材])
  content((1.95, 0.55), anchor: "west", lab(size: 8pt, fill: c.blue)[空気 $T_0$])
  arr((1.55, 0.0), (2.2, 0.0), color: c.red, w: 1.1pt)
  content((2.27, 0.0), anchor: "west", lab(size: 8pt, fill: c.red)[逃げる熱])
})

#problem([4], level: "hatten", title: [厚く巻くほど、よく冷める], fuda: "15-2, 15-6, 15-9, 2-2", time: [70分], types: ([見積もり], [説明]))[
  半径 $a$ の長い円柱の表面が、いつも温度 $T_1$ に保たれています。これに、熱伝導率 $kappa$ の一様な断熱材を、軸からの距離が $b$ になるまで（厚さ $b - a$）すきまなく巻きます（図1）。まわりの空気の温度は $T_0$（$T_0 < T_1$）です。断熱材の表面の温度を $T_s$ とすると、断熱材の表面からは、1 m² あたり1秒に $h (T_s - T_0)$ の熱が空気へ逃げます（$h$ は正の定数で、$b$ によらないとします。単位は W/(m²·K)）。

  十分に時間がたち、温度はどこでも、時間とともに変わらないとします。円柱は十分に長く、端の影響は考えません。熱は、円柱の表面からだけ断熱材へ入ります。断熱材の中で熱が生まれることはありません。

  #zu([1], fig1, [円柱と断熱材の断面。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　円柱の長さ 1 m あたり、1秒に逃げる熱 $q(b)$ を、$T_1$、$T_0$、$a$、$b$、$kappa$、$h$ で表しなさい。],
    [(2)　断熱材を巻くと、裸のとき（$b = a$）より逃げる熱がふえることがあります。それは $a$ がどんな条件を満たすときですか。また、$q(b)$ が最大になる $b$ を求めなさい。同じ断熱材を、平らな壁に張る場合と、半径 $a$ の球に巻く場合についても調べ、形によって結果が違う理由を説明しなさい。],
    [(3)　$kappa = 0.16$~W/(m·K)、$h = 8.0$~W/(m²·K)、$a = 0.50$~cm のとき、最大の $q(b)$ は、裸のときの何倍ですか。また、巻いたかいがあって、逃げる熱が裸のときより少なくなるのは、$b$ が何 cm をこえたときか、有効数字2けたで見積もりなさい。$ln 4 = 1.39$、$upright(e)^4 = 54.6$ とします。],
  )
]
