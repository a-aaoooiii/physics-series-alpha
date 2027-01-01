#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編 確認問題5.3 は、一様な場が半球と円板を通る流束が等しいことを見る。ここは、深さで変わる圧力の力を半球の上で面積分し、水に触れていない平らな面があるために、浮力の式が使えないことをガウスの定理で読む。

// 図1：プールの底に貼りついた半球（断面）。縮尺は、水深と半径の比を実際より小さく描いた
#let fig-pool = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 3.6
  let H = 2.7
  let a = 1.15
  rect((-W, 0), (W, H), fill: c.blue-l, stroke: none)
  line((-W, H), (W, H), stroke: (paint: c.blue, thickness: 1pt))
  line((-W, 0), (W, 0), stroke: (paint: c.ink, thickness: 1.2pt))
  for i in range(0, 29) { line((-W + 0.25 + 0.25 * i, 0), (-W + 0.1 + 0.25 * i, -0.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  // 半球
  line(..range(37).map(i => (a * calc.cos(i * 5deg), a * calc.sin(i * 5deg))), close: true, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.1pt))
  // 軸
  line((0, -0.35), (0, H + 0.55), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, H + 0.6), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  content((0.08, -0.2), anchor: "north-west", lab(size: 8pt)[原点])
  // 半径と角
  let th = 38deg
  let P = (a * calc.sin(th), a * calc.cos(th))
  line((0, 0), P, stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.42, 0.34), anchor: "west", lab(size: 8.5pt)[$a$])
  arc((0, 0), start: 90deg - th, stop: 90deg, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.17, 0.56), anchor: "south", lab(size: 8.5pt)[$theta$])
  arr(P, (P.at(0) + 0.8 * calc.sin(th), P.at(1) + 0.8 * calc.cos(th)), color: c.green, w: 1.1pt)
  content((P.at(0) + 0.8 * calc.sin(th) + 0.08, P.at(1) + 0.8 * calc.cos(th)), anchor: "west", lab(size: 8.5pt, fill: c.green)[$hat(bold(n))$])
  // 水深
  line((-2.7, 0), (-2.7, H), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-2.62, H / 2), anchor: "west", lab(size: 8.5pt)[$H$])
  content((W - 0.1, H + 0.08), anchor: "south-east", lab(size: 8pt, fill: c.blue)[水面（気圧 $p_0$）])
  content((W - 0.1, 0.12), anchor: "south-east", lab(size: 8pt)[プールの底])
})

#problem([3], level: "hyojun", title: [プールの底に貼りついた半球], fuda: "15-2, 15-4, 15-5", time: [30分], types: ([説明],))[
  水深 $H$ のプールの底に、半径 $a$ の半球が、平らな面を下にして貼りついています（図1）。平らな面と底のあいだにはすきまがなく、水は入りません。半球の中心（平らな面の中心）を原点とし、鉛直上向きに $z$ 軸をとります。

  水は止まっていて、水面での気圧を $p_0$、水の密度を $rho$、重力加速度の大きさを $g$ とすると、高さ $z$ での圧力は $p(z) = p_0 + rho g (H - z)$ です。水は、触れている面を垂直に押します。面の、水の側を向く単位法線を $hat(bold(n))$ とすると、面積 $dif S$ のかけらを押す力は $-p hat(bold(n)) dif S$ です。

  #zu([1], fig-pool, [プールの底に貼りついた半球（断面）。$hat(bold(n))$ は球面から水の側を向く。図の $H$ は、実際の比より小さく描いてある。])

  数値は、$H = 2.0$~m、$a = 0.30$~m、$p_0 = 1.0 times 10^5$~Pa、$rho = 1.0 times 10^3 space "kg/m"^3$、$g = 9.8 space "m/s"^2$ とします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　水が、半球の球面の部分を押す力の合計を考えます。水平な成分が0になる理由を言い、鉛直な成分 $F_z$（上向きを正）を、面積分で求めなさい。],
    [(2)　$F_z$ の値を求めなさい。それは、およそ何 kg の物体の重さにあたりますか。],
    [(3)　場 $bold(A) = (0, 0, p(z))$ を、半球の中まで同じ式でのばして考えます。球面と平らな面を合わせた閉じた面にガウスの定理を使い、(1) の答えの2つの項が、それぞれ何から来ているかを説明しなさい。],
    [(4)　平らな面の下に水がしみこんで、ごく薄い水の層ができると、水が半球を押す力の合計は、どう変わりますか。向きと大きさを求めなさい。また、「水中の物体は、押しのけた水の重さと同じ大きさの浮力を上向きに受ける」という浮力の式が使えるのは、どんなときかを、言葉でまとめなさい。],
  )
]
