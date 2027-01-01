#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 第4節 ステップ6・確認問題4.3 は、渦電流のつくる磁場を無視した発熱。ここは無視せず、筒の中の磁場が外の磁場に遅れるようすを方程式で求め、その時間が L/R と同じで、出る熱が中の磁場のエネルギーに等しいことを確かめる。

// 図1：軸に平行な外の磁場の中の金属の筒（斜めから見た図）
#let fig-tube = cetz.canvas(length: 1.1cm, {
  import cetz.draw: *
  let (rx, ry, h) = (0.95, 0.3, 2.1)
  let el(t, y0, k: 1.0) = (rx * k * calc.cos(t), y0 + ry * k * calc.sin(t))
  let half(a, b, y0) = range(37).map(i => el(a + (b - a) * i / 36, y0))
  line(..half(calc.pi, 2 * calc.pi, 0), ..half(2 * calc.pi, calc.pi, h).map(p => p), close: true, fill: c.gray-l, stroke: none)
  line(..range(73).map(i => el(2 * calc.pi * i / 72, h)), close: true, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  line(..range(73).map(i => el(2 * calc.pi * i / 72, h, k: 0.88)), close: true, stroke: (paint: c.ink, thickness: 0.6pt))
  line(..half(calc.pi, 2 * calc.pi, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  for s in (-1, 1) { line((s * rx, 0), (s * rx, h), stroke: (paint: c.ink, thickness: 0.9pt)) }
  for xx in (-2.0, -1.5, 1.5, 2.0) { arr((xx, 0.3), (xx, 1.8), color: c.green, w: 1pt) }
  content((2.12, 1.6), anchor: "west", lab(fill: c.green)[$B_upright(e) (t)$])
  arr((0, h - 0.05), (0, h + 0.75), color: c.green, w: 1pt)
  content((0.1, h + 0.6), anchor: "west", lab(fill: c.green)[$B(t)$])
  line((0, h), (rx * 0.94, h), stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.36, h + 0.045), anchor: "south", lab(size: 8pt)[$b$])
  content((2.9, 0.12), anchor: "west", lab[厚さ $h$、電気伝導度 $sigma$])
  line((2.85, 0.12), (0.96, 0.12), stroke: (paint: c.ink, thickness: 0.5pt))
})

#problem([7], level: "hyojun", title: [金属の筒に、磁場は遅れて入る], fuda: "20-4, 20-5, 20-6, 19-8", time: [35分], types: ([作図], [説明]))[
  半径 $b$、厚さ $h$（$h$ は $b$ よりずっと小さい）、電気伝導度 $sigma$ の長い金属の筒が、筒の軸に平行な一様な磁場の中にあります（図1）。外の磁場 $B_upright(e) (t)$ が変わると、筒にそって回る渦電流が流れます。ここでは、渦電流がつくる磁場を無視しません。渦電流は筒の厚さの中で一様に流れ、準定常電流とします。端の効果は無視します。長い筒なので、渦電流は長いソレノイドと同じように、筒の中だけに一様な磁場をつくり、筒の外の磁場は $B_upright(e)$ のままです。

  #zu([1], fig-tube, [外の磁場 $B_upright(e) (t)$ の中の、長い金属の筒。筒の中の磁場を $B(t)$ とする。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　筒の中の一様な磁場を $B(t)$ とします。$B$ が
      $ tau (dif B) / (dif t) + B = B_upright(e), quad tau = (mu_0 sigma b h) / 2 $
      に従うことを示しなさい。],
    [(2)　はじめ、磁場はどこでも0です。時刻0に、外の磁場を急に $B_0$ まで上げ、そのあと一定に保ちます。$B(t)$ と、筒を回る面電流密度 $K(t)$ を求め、2つのグラフを、時刻の軸をそろえて描きなさい（$K$ は、外の磁場と同じ向きの磁場を筒の中につくる向きを正とします）。],
    [(3)　(2) で、十分時間がたつまでに筒の長さ 1 m あたりに出る熱の合計を求めなさい。それが $sigma$ や $h$ によらないことを確かめ、筒の中にたくわえられた磁場のエネルギーと比べなさい。$B_0 = 0.10$~T、$b = 5.0$~cm のときの値も求めなさい。],
    [(4)　筒を1回巻きの長いソレノイドとみなして自己インダクタンス $L$ と抵抗 $R$ を求め、$L \/ R$ が $tau$ と一致することを確かめなさい。銅（$sigma = 6.0 times 10^7$~S/m）で $h = 1.0$~mm、$b = 5.0$~cm のとき、$tau$ は何 s ですか。また、渦電流のつくる磁場を無視してよいのはどんなときか、$tau$ を使って説明しなさい。],
  )
]
