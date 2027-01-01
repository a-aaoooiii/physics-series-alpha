#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：雲が原子核を引き戻す電場 E_c(d)（E_max を1とする）。d ≤ b では 3x − (9/4)x²、d ≥ b では 3/(4x²)（x = d/b）。破線は比例の式 3x。
// 水平線 E = 0.6 E_max との交点は x = 0.245（比例の式では 0.2）
#let fig-pull = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.2, 3.0)
  let st = (paint: c.sub, thickness: 0.5pt)
  let f(x) = if x <= 1 { 3 * x - 2.25 * x * x } else { 0.75 / (x * x) }
  line((-0.15, 0), (1.62 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.32 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.62 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$d \/ b$])
  content((0, 1.32 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$E_upright(c) \/ E_"max"$])
  line((0, 0), (0.42 * sx, 1.26 * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  content((0.43 * sx, 1.24 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[比例の式])
  line((0, 0.6 * sy), (1.5 * sx, 0.6 * sy), stroke: (paint: c.orange, thickness: 0.9pt))
  content((1.5 * sx + 0.06, 0.6 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[外の電場 $E$])
  curve(x => (x * sx, f(x) * sy), 0, 1.55, n: 160, stroke: (paint: c.blue, thickness: 1.5pt))
  line((2 / 3 * sx, 0), (2 / 3 * sx, sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  line((0, sy), (2 / 3 * sx, sy), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  circle((2 / 3 * sx, sy), radius: 0.05, fill: c.blue, stroke: none)
  content((0.74 * sx, sy + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.blue)[雲が引き戻す電場 $E_upright(c)$])
  line((sx, 0), (sx, 0.75 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  let x1 = 0.24503
  circle((x1 * sx, 0.6 * sy), radius: 0.055, fill: c.orange, stroke: none)
  line((x1 * sx, 0), (x1 * sx, 0.6 * sy), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  line((0.2 * sx, 0), (0.2 * sx, 0.6 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((x1 * sx + 0.02, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.orange)[$d$])
  content((0.2 * sx - 0.02, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$d_0$])
  content((2 / 3 * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$2 \/ 3$])
  content((sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
})

#solution([1], level: "hyojun", title: [分極は、いつまで電場に比例するか], aim: [つり合いの式を、小さい量の低い次数から順に読むこと。「比例する」という言い方が、どこまで正しいかを数で決めること。], fuda: "22-1, 17-5", back: [第1節の電子雲の模型と分極率、第17巻第5節の球対称な電荷の電場])[
  #plan[
    原子核にはたらく力は、外の電場が押す力 $e E$ と、電子雲が引き戻す力の2つです。電子雲は球対称なので、雲の中心から距離 $d$ の点の電場は、半径 $d$ の球の中の電荷を数えれば決まります。

    つり合いの式ができたら、$d \/ b$ の小さいほうの項から順に読みます。はじめの項だけなら「比例」、次の項まで入れると「比例からのずれ」、式全体のグラフを見ると「つり合える限界」が出てきます。
  ]
  #solve[
    #strong[(1)]　電子雲の電荷の大きさを、半径 $r$ と $r + dif r$ の球面にはさまれた薄い層（体積 $4 pi r^2 dif r$）ごとに足します。
    $ integral_0^b rho_c (1 - r / b) 4 pi r^2 dif r = 4 pi rho_c (b^3 / 3 - b^4 / (4 b)) = (pi rho_c b^3) / 3 $
    これが $e$ に等しいので、$rho_c = 3 e \/ (pi b^3)$ です。

    次に、半径 $d$ の球の中の電荷の大きさ $q(d)$ を、同じ積分を $r = d$ で止めて求めます。
    $ q(d) = 4 pi rho_c integral_0^d (r^2 - r^3 / b) dif r = 4 pi rho_c (d^3 / 3 - d^4 / (4 b)) $
    電荷は球対称なので、電場は中心を通る直線の向きで、大きさは中心からの距離だけで決まります。その大きさを $E_upright(c) (d)$ として、半径 $d$ の球面にガウスの法則を使うと、$E_upright(c) times 4 pi d^2 = q(d) \/ epsilon_0$ です。両辺を $4 pi d^2$ で割ります。
    $ E_upright(c) (d) = rho_c / epsilon_0 (d / 3 - d^2 / (4 b)) $
    雲の電荷は負なので、電場は雲の中心へ向かいます。原子核（正の電荷）は、中心へ引き戻されます。
    #kotae[$rho_c = 3 e \/ (pi b^3)$。電場は雲の中心へ向かい、大きさは $(rho_c \/ epsilon_0)(d \/ 3 - d^2 \/ (4 b))$。]

    #strong[(2)]　原子核にはたらく力のつり合い $e E = e E_upright(c) (d)$ から、$E = E_upright(c) (d)$ です。$E_upright(c)$ の第2項は、第1項の $3 d \/ (4 b)$ 倍です。$d$ が $b$ よりずっと小さければ、第2項を捨ててよいので
    $ E = (rho_c d_0) / (3 epsilon_0), quad "つまり" quad d_0 = (3 epsilon_0 E) / rho_c = (pi epsilon_0 b^3 E) / e $
    です。双極子モーメントは $p = e d_0 = pi epsilon_0 b^3 E$ なので、分極率は $alpha = p \/ E = pi epsilon_0 b^3$ です。

    雲の形によらない理由を考えます。球対称な雲では、半径 $d$ より外側の電荷は、距離 $d$ の点に電場をつくりません。電場を決めるのは、半径 $d$ の小さな球の中の電荷です。その中では、どの雲でも、密度はほぼ中心の値 $-rho_c$ です。電荷の大きさは $rho_c times 4 pi d^3 \/ 3$、電場は $rho_c d \/ (3 epsilon_0)$ とみなせるので
    $ alpha = (e d_0) / E = (3 epsilon_0 e) / rho_c $
    となり、中心の密度だけで決まります。
    #kotae[$d_0 = pi epsilon_0 b^3 E \/ e$、$alpha = pi epsilon_0 b^3$。小さなずれでは、原子核のまわりの小さな球の中の電荷だけが電場を決め、その密度はどの雲でも $-rho_c$ とみなせるから。]

    #strong[(3)]　つり合いの式 $E = (rho_c \/ epsilon_0)(d \/ 3 - d^2 \/ (4 b))$ の両辺に $3 epsilon_0 \/ rho_c$ をかけます。左辺は $3 epsilon_0 E \/ rho_c = d_0$ なので
    $ d_0 = d - (3 d^2) / (4 b), quad "つまり" quad d = d_0 + (3 d^2) / (4 b) $
    です。右辺の第2項は小さな補正です。その中の $d$ を $d_0$ で置きかえても、生じる違いは $d_0^3 \/ b^2$ くらいの、さらに小さい量です。したがって
    $ d approx d_0 + (3 d_0^2) / (4 b) = d_0 (1 + (3 d_0) / (4 b)) $
    です。引き戻す電場が比例の式より弱いので、比例の式より大きくずれます。

    1% 大きくなるのは $3 d_0 \/ (4 b) = 0.01$ のとき、つまり $d_0 \/ b = 0.04 \/ 3 = 1 \/ 75$ のときです。(2) の $d_0$ の式を $E$ について解いて、$d_0 = b \/ 75$ を入れます。
    $ E = (e d_0) / (pi epsilon_0 b^3) = e / (75 pi epsilon_0 b^2) = (1.6 times 10^(-19)) / (75 pi times 8.85 times 10^(-12) times (2.0 times 10^(-10))^2) approx 1.92 times 10^9 "V/m" $
    #kotae[$d approx d_0 (1 + 3 d_0 \/ (4 b))$。1% 大きくなるのは $d_0 \/ b = 1 \/ 75$ のときで、$E approx 1.9 times 10^9$~V/m。]

    #strong[(4)]　$E_upright(c) (d)$ のグラフを調べます（図1）。$d <= b$ で微分すると
    $ (dif E_upright(c)) / (dif d) = rho_c / epsilon_0 (1 / 3 - d / (2 b)) $
    なので、$E_upright(c)$ は $d = 2 b \/ 3$ まで増え、そこから減ります。$d > b$ では、雲の全電荷 $-e$ を中心に集めた点電荷の電場 $e \/ (4 pi epsilon_0 d^2)$ なので、やはり減っていきます。したがって、$E_upright(c)$ の最大の値は
    $ E_"max" = rho_c / epsilon_0 (1 / 3 dot (2 b) / 3 - 1 / (4 b) dot (4 b^2) / 9) = (rho_c b) / (9 epsilon_0) = e / (3 pi epsilon_0 b^2) $
    です。$E$ がこれより大きいと、どの $d$ でも、押す力 $e E$ が引き戻す力より大きくなります。原子核と電子雲は引き離されて、原子はこわれます。

    $E_"max"$ は、(3) の電場 $e \/ (75 pi epsilon_0 b^2)$ の25倍です。$E_"max" = 25 times 1.92 times 10^9 approx 4.8 times 10^(10)$~V/m です。

    $E = 1.0 times 10^6$~V/m では
    $ d_0 / b = (pi epsilon_0 b^2 E) / e = (pi times 8.85 times 10^(-12) times 4.0 times 10^(-20) times 1.0 times 10^6) / (1.6 times 10^(-19)) approx 7.0 times 10^(-6) $
    です。比例からのずれの割合 $3 d_0 \/ (4 b)$ は約 $5 times 10^(-6)$、つまり20万分の1ほどなので、比例すると言ってかまいません。
    #kotae[引き戻す電場に最大の値があるから。$E_"max" = e \/ (3 pi epsilon_0 b^2) approx 4.8 times 10^(10)$~V/m。\ $1.0 times 10^6$~V/m では、比例からのずれの割合は約 $5 times 10^(-6)$ で、比例すると言ってよい。]
  ]
  #zu([1], fig-pull, [電子雲が原子核を引き戻す電場 $E_upright(c)$（青）。$d$ が小さいうちは比例の式（破線）と重なり、$d = 2 b \/ 3$ で最大になる。外の電場 $E$（橙）との交点がつり合いの位置で、比例の式の $d_0$ より右にずれる。電場を0から強くしていくとき、原子核がいるのは左側の交点。$E$ の線が山の頂上をこえると、交点がなくなる。])
  #verify(
    unit: [$e \/ (epsilon_0 b^2)$ は、C を C/(V·m) と m² で割ったものなので V/m です。$alpha = pi epsilon_0 b^3$ は $"C/(V·m)" times "m"^3 = "C·m"^2"/V"$ で、分極率の単位です。],
    limit: [$alpha = 3 epsilon_0 e \/ rho_c$ を、半径 $a$ の一様な雲に使います。密度は $rho_c = 3 e \/ (4 pi a^3)$ なので $alpha = 4 pi epsilon_0 a^3$ となり、一様な球の電子雲の模型の結果に戻ります。],
    number: [$d_0 \/ b = 1 \/ 75$ のとき、近似をせずに2次方程式 $d_0 = d - 3 d^2 \/ (4 b)$ を解くと $d \/ b = (1 - sqrt(0.96)) \/ 1.5 approx 0.01347$ です。$d_0 \/ b$ の 1.010 倍で、1% という見積もりと合います。],
  )
  #pitfall[
    #slip([(2) で、半径 $d$ の球の中の電荷を $e (d \/ b)^3$ とする], [この式は、密度が一様な雲のものです。この雲は中心が濃く、中心の密度は平均の密度 $3 e \/ (4 pi b^3)$ の4倍です。], [分極率が $4 pi epsilon_0 b^3$ と、正しい値の4倍になります。中心が濃い雲ほど原子核を強く引き戻すので、一様な雲より小さくなるはずです。])
    #slip([(3) で、$d approx d_0 (1 - 3 d_0 \/ (4 b))$ とする], [$d_0 = d - 3 d^2 \/ (4 b)$ の右辺の形を、そのまま $d$ の式だと思ってしまう誤りです。], [第2項は、引き戻す電場を弱めます。弱い力で引き戻されるなら、ずれは比例の式より大きくなるはずです。])
    #slip([(3) の「1%」を、$d_0$ が $b$ の 1% になることと読む], [比べる相手は $b$ ではなく、比例の式の値 $d_0$ です。], [$E approx 1.4 times 10^9$~V/m と少し小さな値になります。$d_0 \/ b = 0.01$ を (3) の式に入れると、ずれは 0.75% にしかなりません。])
  ]
  #further[
    中心で密度が平らな雲、たとえば $-rho_c (1 - r^2 \/ b^2)$ では、比例の次の項は $d_0^2 \/ b^2$ に比例し、$d approx d_0 (1 + 3 d_0^2 \/ (5 b^2))$ です。1% ずれるのは $d_0 \/ b approx 0.13$ のときで、比例の範囲がずっと広くなります。比例の係数は中心の密度で決まり、比例からのずれは、中心の近くでの密度の減り方で決まります。
  ]
]
