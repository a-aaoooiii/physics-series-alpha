#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題1.2 は、動かない端で熱し続ける棒の、時刻によらない温度。ここは熱源が動くので、止まって見ると温度は変わり続ける。炎と一緒に動く座標に移って常微分方程式に直し、前とうしろで解を選び分ける。熱の広がりと炎の進みの競争を、数で比べる。

// 図1：側面を断熱した長い棒を、点とみなせる炎が速さ V で右へ動きながら熱する
#let fig-flame = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 棒（断熱材でおおう）
  rect((-4.6, 0), (4.6, 0.42), fill: c.gray-l, stroke: none)
  line((-4.6, 0.42), (4.6, 0.42), stroke: (paint: c.sub, thickness: 1.4pt))
  line((-4.6, 0), (4.6, 0), stroke: (paint: c.sub, thickness: 1.4pt))
  content((-3.3, 0.21), lab(size: 8pt, fill: c.sub)[側面を断熱した棒])
  // 炎
  merge-path(fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt), close: true, {
    bezier((0, -0.04), (-0.17, -0.5), (-0.03, -0.22), (-0.2, -0.3))
    bezier((-0.17, -0.5), (0.17, -0.5), (-0.14, -0.72), (0.14, -0.72))
    bezier((0.17, -0.5), (0, -0.04), (0.2, -0.3), (0.03, -0.22))
  })
  content((-0.3, -0.42), anchor: "east", lab(fill: c.orange)[炎])
  arr((0.35, -0.42), (1.35, -0.42), color: c.red, w: 1.0pt, s: 0.45)
  content((1.42, -0.42), anchor: "west", lab(fill: c.red)[速さ $V$])
  // 座標
  line((-4.6, -1.05), (4.75, -1.05), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.82, -1.05), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-3.2, -1.11), (-3.2, -0.99), stroke: (paint: c.sub, thickness: 0.5pt))
  content((-3.2, -1.17), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  line((0, -1.11), (0, 0.8), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((0, -1.17), anchor: "north", lab(size: 8pt)[$V t$])
  // ξ
  line((0, 0.72), (3.0, 0.72), stroke: (paint: c.blue, thickness: 0.6pt), mark: (end: "stealth", fill: c.blue, scale: 0.4))
  content((1.5, 0.79), anchor: "south", lab(fill: c.blue)[$xi$])
  line((3.0, 0.8), (3.0, -1.05), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

#problem([2], level: "hyojun", title: [動く炎の前とうしろ], fuda: "26-1, 26-3, 7-5", time: [35分], types: ([作図], [説明]))[
  側面を断熱した長い棒を、点とみなせる炎が、一定の速さ $V$ で $+x$ の向きに動きながら熱します（図1）。時刻 $t$ の炎の位置は $x = V t$ です。棒の断面積を $S_0$、熱伝導率を $kappa$、1 m³ あたりの熱容量を $C$ とすると、熱拡散率は $D = kappa \/ C$ です。温度 $u(x, t)$ は
  $ (partial u) / (partial t) = D (partial^2 u) / (partial x^2) $
  を、炎の位置を除いて満たします。棒は、熱する前はどこも 0~℃ でした。

  十分に時間がたつと、炎と一緒に動いて見たときの温度の分布は、時刻によらなくなります。このとき、炎の位置の温度は $U_0$、炎のはるか前の温度は 0~℃ で、炎のうしろの温度は、どこまで行っても有限です。

  #zu([1], fig-flame, [側面を断熱した棒を、炎が速さ $V$ で動きながら熱する。$xi$ は、炎から前向きに測った位置。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　炎から測った位置を $xi = x - V t$ とし、$u(x, t) = w(xi, t)$ とおきます。$w$ が満たす偏微分方程式を求めなさい。この方程式は双曲型・放物型・楕円型のどれですか。],
    [(2)　$w$ が時刻によらなくなったときの分布 $w(xi)$ を、炎の前（$xi > 0$）とうしろ（$xi < 0$）について求め、グラフに描きなさい。],
    [(3)　$w$ が (2) の分布になったとき、炎が1秒に棒へ与えている熱を、炎のすぐ前とすぐうしろの熱の流れから求め、$C$、$S_0$、$V$、$U_0$ で表しなさい。また、その式の意味を、1秒に新しく温められる棒の長さから説明しなさい。],
    [(4)　鉄の棒（$D = 2.0 times 10^(-5)$~m²/s）を、$V = 1.0$~mm/s で熱します。(2) の分布で、炎の前の温度が $U_0$ の $1 \/ ee$ 倍になるのは、炎から何 cm のところですか。また、1点に置いた熱が時間 $t$ のあいだに広がる幅 $sqrt(2 D t)$ と、炎が進む距離 $V t$ が等しくなる時刻 $t$ と、そのときの距離を求めなさい。これらを使って、時間がたっても、熱が炎のずっと前まで進んでいかない理由を説明しなさい。],
  )
]
