#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第2節の例題は、回転どうしの積から加法定理を導く。ここは回転でない2つの操作（進む・レンズを通る）の積で、成分の1つが0になることが「1点に集まる」という意味をもつ。行列式が1であることも、像の大きさと光の広がりの関係として読む。

// 図1：光線を (y, θ) で表す。レンズは x = 0、焦点距離 1.7（図の長さ）。角は大きくかいてある
#let fig-ray = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (x0, y0, th, f, b) = (-3.6, 0.42, 0.2, 1.9, 3.4)
  let yl = y0 - x0 * th
  let th2 = th - yl / f
  let yb = yl + b * th2
  line((-4.5, 0), (4.6, 0), stroke: st)
  content((4.65, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[軸])
  line((0, -1.35), (0, 1.55), stroke: (paint: c.blue, thickness: 1.2pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.45))
  content((0, 1.62), anchor: "south", lab(fill: c.blue)[レンズ])
  // 光線
  line((x0, y0), (0, yl), stroke: (paint: c.orange, thickness: 1.2pt))
  arr((x0, y0), (x0 / 2, y0 - x0 / 2 * th), color: c.orange, w: 1.2pt)
  line((0, yl), (b, yb), stroke: (paint: c.orange, thickness: 1.2pt))
  arr((0, yl), (b * 0.42, yl + b * 0.42 * th2), color: c.orange, w: 1.2pt)
  circle((x0, y0), radius: 0.055, fill: c.ink, stroke: none)
  circle((b, yb), radius: 0.055, fill: c.ink, stroke: none)
  // 高さと角
  line((x0, 0), (x0, y0 - 0.05), stroke: (paint: c.red, thickness: 0.9pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  content((x0 - 0.1, y0 / 2), anchor: "east", lab(fill: c.red)[$y$])
  line((x0, y0), (x0 + 1.55, y0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  let r = 1.3
  let aa = calc.atan(th)
  line(..range(9).map(i => (x0 + r * calc.cos(aa * i / 8), y0 + r * calc.sin(aa * i / 8))), stroke: (paint: c.ink, thickness: 0.6pt))
  content((x0 + r + 0.1, y0 + 0.13), anchor: "west", lab[$theta$])
  // 距離
  let dm = (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35)
  line((x0, -1.05), (0, -1.05), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((x0 / 2, -1.1), anchor: "north", lab[$a$])
  line((0, -1.05), (b, -1.05), stroke: (paint: c.ink, thickness: 0.5pt), mark: dm)
  content((b / 2, -1.1), anchor: "north", lab[$b$])
  line((x0, -0.08), (x0, -1.15), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((b, yb - 0.08), (b, -1.15), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
})

#problem([4], level: "hyojun", title: [光線を、行列のかけ算で追う], fuda: "8-2, 8-5", time: [35分], types: ([長い計算],))[
  凸レンズの軸の近くを、軸とほぼ平行に、左から右へ進む光線を考えます。ある場所での光線を、軸からの高さ $y$（上向きを正）と、軸となす小さな角 $theta$（右上がりを正。単位は rad）の組 $(y, theta)$ で表します（図1）。$theta$ はとても小さく、$tan theta approx theta$ としてよいとします。レンズはうすく、厚さを無視します。このとき、光線が進むことも、レンズを通ることも、$(y, theta)$ の線形変換とみなせます。

  #zu([1], fig-ray, [光線を、その場所での高さ $y$ と角 $theta$ の組で表す（角は大きくかいてある）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　光線が軸の向きに距離 $a$ だけまっすぐ進む操作の行列 $D(a)$ を求めなさい。また、焦点距離 $f$ の凸レンズを通る操作の行列 $S(f)$ を、次の2本の光線の行き先から求めなさい。
      - 軸に平行に入った光線は、レンズの後ろ $f$ のところにある焦点を通る。
      - レンズの中心に入った光線は、そのまままっすぐ進む。],
    [(2)　光線が、レンズの手前 $a$ のところを出て、レンズを通り、レンズの後ろ $b$ のところに届くまでの操作の行列 $G$ を求めなさい。手前 $a$ のところの1点からいろいろな向きに出た光が、後ろ $b$ のところで1点に集まるのは、$G$ のどの成分がどうなるときですか。その条件が、高校で学ぶレンズの式 $1 \/ a + 1 \/ b = 1 \/ f$ と同じであることを示しなさい。],
    [(3)　(2) の条件が成り立つとき、$G$ の対角の成分が、左上は $-b \/ a$、右下は $-a \/ b$ になることを示し、それぞれが何の倍率かを答えなさい。また、$det G$ を行列式の性質から求め、像を大きく写すことと、集まってくる光の角の広がりとの関係を説明しなさい。$f = 10$~cm、$a = 12$~cm のときの2つの倍率も求めなさい。],
    [(4)　焦点距離 $f_1$ のレンズの後ろ $L$ のところに、焦点距離 $f_2$ のレンズを置きます。平行な光を入れると、いつも平行な光になって出てくるようにするには、$L$ をいくらにすればよいですか。そのとき、出てくる光の角は、入った光の角の何倍ですか。$f_1 = 80$~cm、$f_2 = 2.0$~cm の場合の値も求めなさい。],
  )
]
