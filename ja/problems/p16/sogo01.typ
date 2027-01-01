#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第6節 ステップ2・確認問題6.1(1)・到達テスト6・8 は、φ の向きの場の回転や循環を計算し、到達テスト8(3)・確認問題4.1(3) は、角が1周で 2π 増えるのでポテンシャルが1つに決まらないことを答えるところまで（(3) の問題文で与える）。第2節の図2.2 は、この2つの流れに浮かべた羽根車の向き。ここは回転の計算をくり返さず、羽根車は2つを足した流れに浮かべ、壁のある輪の形の水路に仕切りを入れてポテンシャルを1つに決め、流量が同じ流れの中で運動エネルギーがいちばん小さいのが渦なしの流れであることを示す。

// 図1：左 上から見た水路（a : b = 1 : 2）、右 φ が一定の断面（s が右、z が上。φ が増える向きは紙面の裏へ向かう向き）
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 0.8
  let b = 1.6
  let st = (paint: c.sub, thickness: 0.5pt)
  circle((0, 0), radius: b, fill: c.blue-l, stroke: (paint: c.ink, thickness: 1.1pt))
  circle((0, 0), radius: a, fill: white, stroke: (paint: c.ink, thickness: 1.1pt))
  line((0, 0), (2.15, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.2, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // 半径
  line((0, 0), (a * calc.cos(215deg), a * calc.sin(215deg)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.24, -0.34), anchor: "north-west", lab(fill: c.sub)[$a$])
  line((0, 0), (b * calc.cos(128deg), b * calc.sin(128deg)), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.7, 1.0), anchor: "south-west", lab(fill: c.sub)[$b$])
  // φ と s
  let p = (1.22 * calc.cos(42deg), 1.22 * calc.sin(42deg))
  line((0, 0), p, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle(p, radius: 0.05, fill: c.ink, stroke: none)
  content((0.42, 0.52), anchor: "south", lab(fill: c.sub)[$s$])
  curve(u => (0.42 * calc.cos(u), 0.42 * calc.sin(u)), 0deg, 42deg, n: 12, stroke: st)
  content((0.48, 0.17), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$phi$])
  // 流れ
  for u in (75deg, 165deg, 255deg, 330deg) {
    let r = 1.2
    curve(t => (r * calc.cos(t), r * calc.sin(t)), u, u + 26deg, n: 12, stroke: (paint: c.orange, thickness: 1.1pt))
    arr((r * calc.cos(u + 25deg), r * calc.sin(u + 25deg)), (r * calc.cos(u + 30deg), r * calc.sin(u + 30deg)), color: c.orange, w: 1.1pt, s: 0.6)
  }
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.5, 0), (3.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.46, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$])
  line((-0.3, -0.3), (-0.3, 1.75), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dash-dotted"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((-0.3, 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  rect((1.0, 0), (2.5, 1.0), fill: c.blue-l, stroke: none)
  line((1.0, 1.35), (1.0, 0), (2.5, 0), (2.5, 1.35), stroke: (paint: c.ink, thickness: 1.3pt))
  line((1.0, 1.0), (2.5, 1.0), stroke: (paint: c.blue, thickness: 0.9pt))
  content((1.75, 0.5), lab(size: 8.5pt, fill: c.blue)[水])
  content((1.75, 1.06), anchor: "south", lab(size: 8.5pt, fill: c.blue)[水面])
  content((1.0, -0.12), anchor: "north", lab(fill: c.sub)[$a$])
  content((2.5, -0.12), anchor: "north", lab(fill: c.sub)[$b$])
  line((2.75, 0), (2.75, 1.0), stroke: st, mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.4))
  content((2.82, 0.5), anchor: "west", lab(fill: c.sub)[$h$])
})

#problem([1], level: "sogo", title: [輪の形の水路を流れる水], fuda: "16", secs: "16-1, 16-2, 16-3, 16-4, 16-5, 16-6, 16-7", time: [110分], types: ([長い計算], [作図]))[
  輪の形の水路に水が入っています（図1）。円筒座標 $(s, phi, z)$ で、水のある部分は $a < s < b$、$0 < z < h$ です。水の密度 $rho$ は一定で、水は縮まないので、どんな流れでも速度 $bold(v)$ の発散は0です。水は、壁・底・水面を通り抜けません。水面の高さの変化は無視します。次の2つの流れを比べます（$Omega$ と $kappa$ は正の定数）。
  $ bold(v)_"Ⅰ" = Omega s thin hat(bold(phi)) quad ("流れⅠ"), quad quad bold(v)_"Ⅱ" = kappa / s hat(bold(phi)) quad ("流れⅡ") $

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
      fig1a, fig1b, [上から見た水路], [$phi$ が一定の断面])
  }, [水は反時計回りに流れる。断面の図では、水は紙面の表から裏へ流れる。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　流れⅠとⅡの発散が0であることを、小さな曲がった箱に入る水と出る水から、言葉で説明しなさい。また、流れⅠの回転は $2 Omega bold(e)_z$、流れⅡの回転は0です（使ってかまいません）。2つを足した流れに、小さな羽根車を浮かべます。羽根車は、長さの等しい2本の腕を直角に組んだ十字で、それぞれの腕が流れに回される角速度の平均で回ります。ⅠとⅡの速さが等しい円（水路の中にあるとします）の上を1周するあいだに、羽根車は何回転しますか。腕の片端に印をつけて、$45 degree$ ごとの8か所で向きを描きなさい。],
    [(2)　$bold(v) = g(s) hat(bold(phi))$ の形の流れで、$s_1 < s < s_2$、角の幅 $Delta phi$ の扇形のふちを、反時計回りに1周します。循環が $Delta phi (s_2 g(s_2) - s_1 g(s_1))$ となることを示しなさい。また、水路の中のどの扇形でも循環が0になるのは、流れⅡの形のときだけであることを示しなさい。],
    [(3)　$Phi = -kappa phi$ とおくと、$bold(v)_"Ⅱ" = -nabla Phi$ です（使ってかまいません）。$phi$ は1周で $2 pi$ 増えるので、水路全体では、$Phi$ は1つに決まりません。水路を半平面 $phi = 0$ の薄い仕切り（考えの上の面で、水は通り抜けます）で切ると、$Phi$ を1つに決められます。その理由と、仕切りの両側での $Phi$ の差を答えなさい。また、流れⅠは切っても $-nabla Phi$ の形に書けない理由を、(2) の循環で説明しなさい。],
    [(4)　$bold(A) = -kappa ln(s \/ a) bold(e)_z$ の回転が $bold(v)_"Ⅱ"$ になることを示しなさい。また、流れⅡの流量（$phi$ が一定の断面を、1秒間に通る水の体積）が $Q = kappa h ln(b \/ a)$ となることを、面積分と、断面の縁にそった $bold(A)$ の循環の、2通りで示しなさい。],
    [(5)　流れⅠの流量も、同じ $Q$ だとします。$Omega = 2 kappa ln(b \/ a) \/ (b^2 - a^2)$ であることと、2つの流れの水全体の運動エネルギーの比が、次の式になることを示しなさい。
      $ K_"Ⅰ" / K_"Ⅱ" = (b^2 + a^2) / (b^2 - a^2) ln (b / a) $
      また、$b = 2 a$ のとき（$ln 2 = 0.693$）の比の値を求め、2つの流れの速さを、$s$ の関数としてグラフに描きなさい。],
    [(6)　流量が $Q$ の、勝手な流れ $bold(v)$ を1つ考え、流れⅡとの差を $bold(w) = bold(v) - bold(v)_"Ⅱ"$ とおきます。(3) の仕切りで切った領域と、公式 $op("div") (Phi bold(w)) = nabla Phi dot bold(w) + Phi op("div") bold(w)$ を使って、水全体で次の式が成り立つことを示しなさい。
      $ integral bold(v)_"Ⅱ" dot bold(w) dif V = 0 $
      また、これを使って、流量が $Q$ の流れのうち、運動エネルギーがいちばん小さいのは流れⅡだけであることを示しなさい。],
    [(7)　$a = 5.0$~m、$b = 10$~m、$h = 1.0$~m、$kappa = 5.0 space "m"^2"/s"$、$rho = 1.0 times 10^3 space "kg/m"^3$ とします。流れⅡの内側と外側の壁での速さ、流量 $Q$、運動エネルギー $K_"Ⅱ"$ を求めなさい。同じ流量の流れⅠについて、$Omega$、外側の壁での速さ、運動エネルギー $K_"Ⅰ"$ を求めなさい。],
  )
]
