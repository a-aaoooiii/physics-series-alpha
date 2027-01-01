#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題9.2・9.4・到達テスト7 は、ばねの床に乗った弦の分散関係を与えて計算する。ここは、同じ分散関係が、膜のへりの条件から出てくることを導き、2つの平面波の図で位相速度と群速度の意味を見る。伝わる波の選び出し、波の列の分かれ、細い帯でのすべての反射まで、1つの帯で通す。

// 図1：幅 d の長い帯。へり y = 0、y = d
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let d = 1.1
  rect((0, 0), (8.2, d), fill: c.blue-l, stroke: none)
  line((0, 0), (8.2, 0), stroke: (paint: c.ink, thickness: 2pt))
  line((0, d), (8.2, d), stroke: (paint: c.ink, thickness: 2pt))
  line((8.2, 0), (9.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((9.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, 0), (0, d + 0.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, d + 0.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  content((-0.12, 0), anchor: "east", lab(size: 8pt, fill: c.sub)[$0$])
  content((-0.12, d), anchor: "east", lab(size: 8pt, fill: c.sub)[$d$])
  content((4.6, d + 0.1), anchor: "south", lab(size: 8pt)[固定したへり])
  arr((2.6, 0.55), (4.6, 0.55), color: c.red, w: 1.1pt, s: 0.5)
  content((4.7, 0.55), anchor: "west", lab(size: 8pt, fill: c.red)[波の進む向き])
})

#problem([2], level: "sogo", title: [帯のように細長い膜を伝わる波], fuda: "11", secs: "11-4, 11-5, 11-6, 11-7, 11-8, 11-9, 11-10, 11-11", time: [100分], types: ([作図], [説明]))[
  $x$ の向きにどこまでも長く、幅 $d = 0.50$~m の、帯の形の膜を張ります（図1）。膜の、長さ1の切れ目の両側が引き合う力は $S = 250$~N/m、面積1あたりの質量は $rho = 0.10 space "kg/m"^2$ です。膜に垂直なずれ $u(x, y, t)$ は、傾きが小さいとき、2次元の波動方程式
  $ (partial^2 u) / (partial t^2) = v^2 ((partial^2 u) / (partial x^2) + (partial^2 u) / (partial y^2)), quad v = sqrt(S / rho) = 50 "m/s" $
  に従います。(7) までは、両側のへり $y = 0$ と $y = d$ を固定します。重力は無視します。

  #zu([1], fig1, [幅 $d$ の長い帯。両側のへり（太線）を固定し、$x$ の向きに進む波を送る。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$u = Y(y) cos(k x - omega t)$（$k > 0$）の形の解が
      $ u = a sin (n pi y) / d cos(k x - omega t), quad omega^2 = v^2 k^2 + ((n pi v) / d)^2 quad (n = 1, 2, 3, dots) $
      であることを示しなさい（$a$ は定数）。この分散関係は、ばねの床に乗った弦の分散関係 $omega^2 = v^2 k^2 + omega_"c"^2$ と同じ形です。その理由を、へりが帯にすることから説明しなさい。],
    [(2)　(1) の波が、$x$ 軸から角 $+theta$ と $-theta$ の向きに進む、同じ振幅の2つの平面波の和であることを示しなさい（$cos theta = v k \/ omega$、$theta > 0$）。$n = 1$ について、ある時刻の2つの平面波の山の線と谷の線を帯の中に描き、2つがいつも打ち消し合う線がへりに重なることを確かめなさい。],
    [(3)　位相速度が $v_"p" = v \/ cos theta$、群速度が $v_"g" = v cos theta$ であることを示しなさい。(2) の図の上で、2つの速さが何の速さにあたるかを説明しなさい。],
    [(4)　膜の面積1あたりのエネルギー $e$ と、幅1あたりを $x$ の向きに通るエネルギーの流れ $P$ は
      $ e = 1 / 2 rho ((partial u) / (partial t))^2 + 1 / 2 S [((partial u) / (partial x))^2 + ((partial u) / (partial y))^2], quad P = -S (partial u) / (partial x) (partial u) / (partial t) $
      です。(1) の波の $e$ を帯の幅全体で足して時間平均をとると $rho omega^2 a^2 d \/ 4$、$P$ ではその $v_"g"$ 倍になることを示しなさい。],
    [(5)　帯の端を 125 Hz で振動させます。帯を伝わっていくのは $n = 1$ と $n = 2$ の波だけであることを示し、それぞれの $cos theta$ と群速度を求めなさい（$sqrt(21) approx 4.58$）。],
    [(6)　帯の端を 125 Hz で10回ほどだけ振動させ、$n = 1$ と $n = 2$ の混ざった短い波の列を送ります。12 m 先には、送ってから約 0.26 s 後と 0.40 s 後の2つに分かれて届くことを示しなさい。],
    [(7)　帯の先が、幅 0.30 m の、どこまでも長い帯につながっています（へりは固定）。60 Hz の $n = 1$ の波を、広い帯から送ります。狭い帯の、つなぎ目から離れたところでは、へりからの距離を $y'$ とし、時刻の原点を選ぶと、波が
      $ u = C sin (pi y') / (0.30 "m") upright(e)^(-kappa x) cos omega t, quad kappa approx 7.3 "1/m" $
      になることを示しなさい（$C$ は定数）。この形の流れ $P$ の時間平均を求め、送った波のエネルギーがすべてはね返ることを説明しなさい。],
    [(8)　もとの帯の両側のへりを、膜に垂直な向きに自由に動ける端（自由端）に変えます。(1) の波はどう変わりますか。また、幅の向きに一様な波が加わり、それがどんなに低い振動数でも、形を変えずに伝わる理由を、(1) と比べて説明しなさい。],
  )
]
