#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第8節 ステップ4・5 は重力でたれ下がる鎖、確認問題8.4 は面積を停留させるひも。ここは遠心力で外へ張り出す縄で、第一積分を張力として読み、小さな傾きで単振動の作用・弦の基本振動と同じ式になることを、1つの縄で通す。

// 図1：水平な軸のまわりに回る縄。y = h cos(πx/2a)（h は大きめに描いた）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 3.1
  let h = 1.0
  let thin = (paint: c.sub, thickness: 0.5pt)
  let Y(x) = h * calc.cos(calc.pi * x / (2 * a))
  line((-a - 1.1, 0), (a + 1.15, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((a + 1.2, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x$（回転の軸）])
  curve(x => (x, Y(x)), -a, a, n: 80, stroke: (paint: c.blue, thickness: 1.6pt))
  for sg in (-1, 1) {
    circle((sg * a, 0), radius: 0.09, fill: c.ink, stroke: 0.6pt + white)
  }
  content((-a + 0.12, -0.18), anchor: "north", lab(size: 8.5pt)[$x = -a$])
  content((a, -0.18), anchor: "north", lab(size: 8.5pt)[$x = a$])
  let x0 = 1.05
  line((x0, 0), (x0, Y(x0) - 0.03), stroke: (paint: c.orange, thickness: 0.8pt), mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((x0 + 0.1, 0.42), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$y(x)$])
  content((-1.0, Y(-1.0) + 0.12), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[縄（線密度 $rho$）])
  arc((-a - 0.72, 0), start: -60deg, stop: 240deg, radius: (0.12, 0.36), anchor: "origin", stroke: (paint: c.green, thickness: 0.8pt), mark: (end: "stealth", fill: c.green, scale: 0.38))
  content((-a - 0.72, 0.46), anchor: "south", lab(size: 8.5pt, fill: c.green)[$Omega$])
})

#problem([2], level: "sogo", title: [回る縄の形：形の問題と運動の問題が重なる], fuda: "12", secs: "12-2, 12-3, 12-4, 12-5, 12-8, 12-9, 11-5", time: [100分], types: ([作図], [説明]))[
  伸び縮みしない、一様な縄（線密度 $rho$）の両端を、水平な軸の上の $x = -a$ と $x = a$ に留め、軸のまわりに一定の角速度 $Omega$ で回します（図1）。縄の長さは $2 a$ より少し長く、いっしょに回る座標系から見ると、縄は1つの平面の中で、山が1つの形のまま止まっています。軸からの距離を $y(x) >= 0$ とし、$y' = upright(d) y \/ upright(d) x$ と書きます。重力と空気の抵抗は無視します。

  #zu([1], fig1, [軸のまわりに回る縄。高さは大きめに描いてある。])

  いっしょに回る座標系では、軸から距離 $y$ にある質量 $M$ の小さな物体は、遠心力のポテンシャルエネルギー $-(1 \/ 2) M Omega^2 y^2$ をもちます。

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　縄全体の遠心力のポテンシャルエネルギー $V[y]$ と、縄の長さ $ell[y]$ を、汎関数として書きなさい。つり合いの形は、長さを決めたまま $V$ を停留させます。乗数を $-N_0$ とすると、停留させる積分の中身が次の $f$ になることを示し、乗数が1つの定数で足りる理由を述べなさい。
      $ f = (N_0 - 1 / 2 rho Omega^2 y^2) sqrt(1 + y'^2) $],
    [(2)　$(N_0 - rho Omega^2 y^2 \/ 2) \/ sqrt(1 + y'^2)$ が、縄のどこでも同じ値になることを示しなさい。],
    [(3)　縄の小さな部分にはたらく力の図を描きなさい。力のつり合いから、縄の張力が $N(y) = N_0 - rho Omega^2 y^2 \/ 2$ であることを示しなさい。(2) の一定の値は、何を表しますか。張力がいちばん大きいのは、縄のどこですか。],
    [(4)　ここからは、縄の傾きが小さいとします。$f$ を $y$ と $y'$ の2次まで残し、縄の形が $y = h cos (pi x \/ (2 a))$、軸のところの張力が $N_0 = rho Omega^2 (2 a \/ pi)^2$ となることを示しなさい（$h$ は、まん中での軸からの距離）。],
    [(5)　縄の留め方を変えます。右端では、縄をなめらかな穴に通し、軸に沿って一定の力 $N_0$ で外へ引きます（この小問の $N_0$ は、$Omega$ とは別に決めた値で、(4) の式が成り立つとは限りません）。また、軸といっしょに回る2枚のなめらかな板で縄をはさみ、縄が、回る平面の中だけで動けるようにします。軸の上にまっすぐのびた縄を、$y = epsilon cos (pi x \/ (2 a))$ の形に少しずらすと、縄を引く力に逆らう仕事もふくめたエネルギーが、次の値だけ増えることを示しなさい。
      $ (a epsilon^2) / 2 (N_0 (pi / (2 a))^2 - rho Omega^2) $
      まっすぐな縄がふくらみ始めるのは、角速度がいくらをこえたときですか。この計算を、単振動のラグランジアン $L = (1 \/ 2) m dot(x)^2 - (1 \/ 2) m omega^2 x^2$ の作用で、止まった動き $x = 0$ を少しずらす計算と比べ、対応する量を答えなさい。],
    [(6)　(4) の縄の長さが $2 a + e$ のとき、$e approx pi^2 h^2 \/ (8 a)$ であることを示しなさい。$a = 1.0$~m、$e = 5.0$~cm、$rho = 0.10$~kg/m で、1秒に4回転させるとき、$h$ と $N_0$ を求めなさい。また、重力を無視してよいかを確かめなさい（$sqrt(0.40) approx 0.632$、$g = 9.8 space "m/s"^2$）。],
    [(7)　長さ $2 a$ の弦を張力 $N_0$ で張り、両端を留めます。このとき、基本振動の角振動数は $(pi \/ (2 a)) sqrt(N_0 \/ rho)$ です（使ってかまいません）。(4) の $Omega$ が、これと一致することを示しなさい。その理由を、回る縄を、たがいに垂直な2つの方向の振動の重ね合わせと見て説明しなさい。],
  )
]
