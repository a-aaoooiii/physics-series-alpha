#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題1.1・到達テスト1(1) は、場所の2階差分だけを計算して微分と比べる。ここは時刻も差分にし、vτ = a ならダランベールの解が近似なしに成り立つことを使って、両端固定の弦を手計算で動かす。例題「中央をつまんではなした弦」はモード展開で L/v の形を出すが、ここは中央でない点をつまみ、上下と左右の両方が入れかわることを、端での反射で説明する。

// 図1：左＝はじめの形、右＝x と t の平面のひし形
#let fig-rule = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 0.88
  let sy = 0.24
  // 左：はじめの形
  line((-0.25, 0), (6 * sx + 0.55, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 8 * sy + 0.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6 * sx + 0.6, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 8 * sy + 0.55), anchor: "south", lab(size: 8pt, fill: c.sub)[ずれ（mm）])
  let u0 = (0, 4, 8, 6, 4, 2, 0)
  for k in (4, 8) {
    line((-0.05, k * sy), (0.05, k * sy), stroke: st)
    content((-0.1, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line(..u0.enumerate().map(((i, y)) => (i * sx, y * sy)), stroke: (paint: c.blue, thickness: 1.1pt))
  for (i, y) in u0.enumerate() { circle((i * sx, y * sy), radius: 0.055, fill: c.blue, stroke: none) }
  for (i, l) in ([$0$], [$a$], [$2 a$], [$3 a$], [$4 a$], [$5 a$], [$6 a$]).enumerate() {
    if i > 0 { line((i * sx, -0.05), (i * sx, 0.05), stroke: st) }
    content((i * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  content((3 * sx, -0.6), anchor: "north", lab(size: 8pt)[はじめの形])
  // 右：ひし形
  let ox = 9.6
  let oy = 1.15
  let d = 0.95
  for i in (-1, 0, 1) {
    line((ox + i * d, oy - 1.25), (ox + i * d, oy + 1.25), stroke: (paint: c.line, thickness: 0.5pt))
    line((ox - 1.45, oy + i * d), (ox + 1.45, oy + i * d), stroke: (paint: c.line, thickness: 0.5pt))
  }
  line((ox, oy + d), (ox + d, oy), (ox, oy - d), (ox - d, oy), close: true, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  for (px, py) in ((-1, 0), (1, 0), (0, -1)) { circle((ox + px * d, oy + py * d), radius: 0.075, fill: c.blue, stroke: none) }
  circle((ox, oy + d), radius: 0.09, fill: c.orange, stroke: none)
  for (i, l) in ((-1, [$x - a$]), (0, [$x$]), (1, [$x + a$])) { content((ox + i * d, oy - 1.33), anchor: "north", lab(size: 8pt, fill: c.sub, l)) }
  for (i, l) in ((-1, [$t - tau$]), (0, [$t$]), (1, [$t + tau$])) { content((ox - 1.53, oy + i * d), anchor: "east", lab(size: 8pt, fill: c.sub, l)) }
  content((ox + 0.15, oy + d + 0.07), anchor: "south-west", lab(size: 8pt, fill: c.orange)[求める点])
  content((ox, -0.6), anchor: "north", lab(size: 8pt)[ひし形に並ぶ4つの点])
})

#problem([1], level: "hyojun", title: [ひし形の規則：足し算と引き算だけで弦を動かす], fuda: "11-1, 11-3, 11-5, 2-4", time: [40分], types: ([作図],))[
  張られた弦の、弦に垂直な向きのずれを $u(x, t)$ とします。傾きは小さく、重力は無視できるとすると、$u$ は波動方程式 $partial^2 u \/ partial t^2 = v^2 partial^2 u \/ partial x^2$ に従います（$v$ は波の速さ）。この弦の動きを、間隔 $a$ の場所と、間隔 $tau$ の時刻だけで追います。両辺の2階の微分を、どちらも2階差分で置きかえると
  $ (u(x, t + tau) - 2 u(x, t) + u(x, t - tau)) / tau^2 = v^2 (u(x + a, t) - 2 u(x, t) + u(x - a, t)) / a^2 $
  となります。この式を「差分の式」と呼びます。

  #zu([1], fig-rule, [左：(2) の弦の、はじめの形。右：(1) の式に出てくる4つの点。横に場所、縦に時刻をとると、ひし形の角に並ぶ。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$v tau = a$ となるように $tau$ を選ぶと、差分の式は、次の式になることを示しなさい。
      $ u(x, t + tau) = u(x + a, t) + u(x - a, t) - u(x, t - tau) $
      また、波動方程式の解 $f(x - v t) + g(x + v t)$ が、この式を近似なしに満たすことを示しなさい。],
    [(2)　長さ $L = 6 a$ の弦の両端を固定し、$x = 2 a$ の点をつまんで、時刻0に静かにはなします。はじめのずれは、$x = 0, a, 2 a, dots, 6 a$ の順に 0、4、8、6、4、2、0 mm です（図1の左）。角のところでも、弦の動きは $f(x - v t) + g(x + v t)$ の形で表せるとします。$v tau = a$ とし、はじめの1歩だけは
      $ u(x, tau) = 1 / 2 [u(x + a, 0) + u(x - a, 0)] $
      を使います。この式が成り立つ理由を説明しなさい。次に、$t = 6 tau$ までのずれの表を作り、$t = 3 tau$ と $t = 6 tau$ の弦の形を描きなさい。],
    [(3)　$t = 6 tau$（$= L \/ v$）の形は、はじめの形とどんな関係にありますか。そうなる理由を、右へ進む波と左へ進む波が端で反射するようすから説明しなさい。],
    [(4)　こんどは、$v tau$ を $a$ と等しくするとは限りません。正弦波 $cos(k x - omega t)$ が差分の式を満たす条件は、次の式であることを示しなさい（$0 < k a <= pi$、$0 < omega tau <= pi$ とします）。
      $ sin (omega tau) / 2 = (v tau) / a sin (k a) / 2 $
      また、$k a$ が小さいとき、位相速度と $v$ の比 $omega \/ (v k)$ を $k a$ の2次まで求めなさい。$v tau > a$ に選ぶと、条件を満たす実数の $omega$ がない波数があることも示しなさい。],
  )
]
