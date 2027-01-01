#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 h(x) = x(d − x)²（d = 1）と、α/k の3つの値。右 U/(kd²) = s²/2 − A/(1 − s)（A = α/(kd³) = 2/27、4/27、6/27）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.4pt, dash: "dotted")
  let sx = 4.6
  let sy = 14.0
  let h(s) = s * (1 - s) * (1 - s)
  let lines = ((2, c.blue, none), (4, c.orange, "dashed"), (6, c.red, "dash-dotted"))
  // 左
  line((-0.2, 0), (sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 0.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((sx + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 0.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x (d - x)^2$])
  for (n, col, d) in lines {
    line((0, n / 27 * sy), (sx, n / 27 * sy), stroke: (paint: col, thickness: 0.9pt, dash: d))
  }
  fplot(h, 0, 1, sx: sx, sy: sy, stroke: (paint: c.ink, thickness: 1.4pt))
  let xa = (2 - calc.sqrt(3)) / 3
  for s in (xa, 2 / 3) { circle((s * sx, 2 / 27 * sy), radius: 0.07, fill: c.blue, stroke: none) }
  circle((sx / 3, 4 / 27 * sy), radius: 0.07, fill: c.orange, stroke: none)
  line((sx / 3, 0), (sx / 3, 4 / 27 * sy), stroke: dot)
  for (s, l) in ((1 / 3, [$d \/ 3$]), (2 / 3, [$2 d \/ 3$]), (1, [$d$])) {
    line((s * sx, -0.06), (s * sx, 0.06), stroke: st)
    content((s * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  line((2 * sx / 3, 0), (2 * sx / 3, 2 / 27 * sy), stroke: dot)
  content((-0.12, 2 / 27 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[$2 d^3 \/ 27$])
  content((-0.12, 4 / 27 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$4 d^3 \/ 27$])
  content((-0.12, 6 / 27 * sy), anchor: "east", lab(size: 8pt, fill: c.red)[$6 d^3 \/ 27$])
  content((sx * 0.365, 2 / 27 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.blue)[平衡点は2つ])
  content((sx * 0.99, 4 / 27 * sy + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.orange)[1つ])
  content((sx * 0.99, 6 / 27 * sy + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.red)[なし])
  // 右
  let ox = 6.6
  let ux = 4.6
  let uy = 7.0
  let oy = 2.6
  let u(a, s) = s * s / 2 - a / (1 - s)
  line((ox - 0.15, oy), (ox + ux + 0.35, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -0.3), (ox, oy + 0.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + ux + 0.41, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox, oy + 0.81), anchor: "south", lab(size: 8pt, fill: c.sub)[$U$])
  line((ox + ux, oy - 0.06), (ox + ux, oy + 0.06), stroke: st)
  content((ox + ux, oy + 0.1), anchor: "south", lab(size: 8pt, fill: c.sub)[$d$])
  for ((n, col, d), s1) in lines.zip((0.86, 0.735, 0.62)) {
    curve(s => (ox + s * ux, oy + u(n / 27, s) * uy), 0, s1, n: 160, stroke: (paint: col, thickness: 1.3pt, dash: d))
  }
  circle((ox + xa * ux, oy + u(2 / 27, xa) * uy), radius: 0.07, fill: c.blue, stroke: none)
  circle((ox + 2 / 3 * ux, oy + u(2 / 27, 2 / 3) * uy), radius: 0.07, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  circle((ox + ux / 3, oy + u(4 / 27, 1 / 3) * uy), radius: 0.07, fill: c.orange, stroke: none)
  content((ox + 0.25, oy - 0.72), anchor: "north-west", lab(size: 8pt, fill: c.blue)[谷])
  content((ox + 2 / 3 * ux, oy + 0.14), anchor: "south", lab(size: 8pt, fill: c.blue)[山])
  content((ox + 0.15, oy - 1.3), anchor: "north-west", lab(size: 8pt, fill: c.orange)[1つ])
  content((ox + 0.15, oy - 1.95), anchor: "north-west", lab(size: 8pt, fill: c.red)[なし])
})

// 図2：限りに近づくときの U の、平衡点の近く。x = d/3 での値を引き、縦を同じ割合で引きのばす。ε = 0.10、0.030、0
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 11.0
  let sy = 210.0
  let u(a, s) = s * s / 2 - a / (1 - s)
  let f(e, s) = { let a = 4 / 27 * (1 - e); u(a, s) - u(a, 1 / 3) }
  line((0.02 * sx, 0), (0.68 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.68 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((sx / 3, -0.06), (sx / 3, 0.06), stroke: st)
  content((sx / 3 + 0.05, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$d \/ 3$])
  let clip(e, a, b, col, d) = curve(s => (s * sx, f(e, s) * sy), a, b, n: 120, stroke: (paint: col, thickness: 1.3pt, dash: d))
  clip(0.10, 0.075, 0.59, c.blue, none)
  clip(0.030, 0.13, 0.545, c.green, "dashed")
  clip(0, 0.16, 0.51, c.orange, "dash-dotted")
  for (i, (l, col, d)) in (([$epsilon = 0.10$], c.blue, none), ([$epsilon = 0.030$], c.green, "dashed"), ([$epsilon = 0$], c.orange, "dash-dotted")).enumerate() {
    let yy = 1.0 - 0.42 * i
    line((0.78 * sx, yy), (0.85 * sx, yy), stroke: (paint: col, thickness: 1.3pt, dash: d))
    content((0.86 * sx, yy), anchor: "west", lab(size: 8pt, fill: col, l))
  }
})

#solution([5], level: "hatten", title: [近づけると、吸いつく], aim: [2つの力の大きさのかね合いで、ポテンシャルエネルギーの谷が浅くなり、消えていく様子を、平衡点の数と谷の底の曲がり具合で追うこと。消える直前のふるまいを、展開で取り出すこと。], fuda: "3-5, 3-11, 2-4", back: [第11節の平衡点の安定性と微小振動の近似、第5節の単振動、第2巻第4節のテイラー展開])[
  #plan[
    つり合いの式は3次方程式になり、そのまま解くのは大変です。平衡点の数だけなら、式を「$x$ の関数 $=$ 定数」の形にして、グラフと水平な線の交わりを数えれば済みます。

    (2) では、$U''(x_e)$ から $alpha$ を消すと、安定かどうかが $x_e$ の場所だけで決まることが見えてきます。(3) は、平衡点がなくなる位置 $d \/ 3$ のまわりで、つり合いの式を2次まで展開し、平衡点のずれを $epsilon$ で表します。
  ]
  #solve[
    #strong[(1)]　動く物体にはたらく力は、ばねの力 $-k x$ と、引き寄せる力 $alpha \/ (d - x)^2$ です。合力が0になる条件は
    $ k x = alpha / (d - x)^2 quad "つまり" quad x (d - x)^2 = alpha / k $
    です。左辺を $h(x) = x (d - x)^2$ とおいて、$0 < x < d$ での変わり方を調べます。
    $ h'(x) = (d - x)^2 - 2 x (d - x) = (d - x)(d - 3 x) $
    なので、$h$ は $x = d \/ 3$ まで増え、そのあと減ります。両端では0で、最大の値は
    $ h(d / 3) = d / 3 dot ((2 d) / 3)^2 = (4 d^3) / 27 $
    です。このグラフと、高さ $alpha \/ k$ の水平な線の交わりを数えます（図1の左）。平衡点は、$alpha \/ k$ が $4 d^3 \/ 27$ より小さければ2つ、等しければ $x = d \/ 3$ の1つで、大きければ1つもありません。

    合力は $F = k (alpha \/ k - h(x)) \/ (d - x)^2$ と書けます。平衡点が2つなら、$F$ の符号は、1つ目の手前で正、2つのあいだで負、2つ目の先で正です。$U$ は、$F > 0$ のところで下がり、$F < 0$ のところで上がります。そのため、$U$ は1つ目の平衡点で谷、2つ目で山になり、そのあと落ちこみます。式では
    $ U(x) = 1 / 2 k x^2 - alpha / (d - x) $
    です（$x$ で微分して符号を変えると、2つの力の和になります）。平衡点が1つなら、$U$ は $x = d \/ 3$ で一瞬水平になるほかは下がり続け、1つもなければ、ずっと下がり続けます（図1の右）。

    #zu([1], fig1, [左：$h(x) = x (d - x)^2$ と、高さ $alpha \/ k$ の線。交わりが平衡点。右：同じ3つの場合の $U(x)$。平衡点が2つのとき（実線）は谷と山があり、1つのとき（破線）は一瞬水平になるだけ、ないとき（1点鎖線）は下がり続ける。])

    $d$ を小さくすると、限りの値 $4 d^3 \/ 27$ が下がり、やがて $alpha \/ k$ に追いつきます。そのときの距離が $d_c$ なので、次のとおりです。
    $ (4 d_c^3) / 27 = alpha / k quad "より" quad d_c = ((27 alpha) / (4 k))^(1 \/ 3) $
    $d < d_c$ では、$0 < x < d$ のどこでも $F > 0$ です。$x <= 0$ でも、ばねの力 $-k x$ は0以上、引き寄せる力は正なので、やはり $F > 0$ です。$F$ は、$x -> d$ でも $x -> -infinity$ でも限りなく大きくなるので、いちばん小さい値も正です。

    動く物体は、いつもこの値以上の力で固定した物体のほうへ押されます。いったん遠ざかる向きに動いていても、やがて向きを変えて速くなり続け、引き止める場所はどこにもないので、最後には必ず吸いつきます。

    #kotae[平衡点は、$alpha \/ k < 4 d^3 \/ 27$ なら2つ（谷と山）、等しければ1つ、大きければなし。グラフは図1の右。\
    $d_c = (27 alpha \/ (4 k))^(1 \/ 3)$。これより近いと、力がどこでも固定した物体の向きになる。]

    #strong[(2)]　$U$ を2回微分すると
    $ U''(x) = k - (2 alpha) / (d - x)^3 $
    です。平衡点では $alpha = k x_e (d - x_e)^2$ なので、これを入れて $alpha$ を消すと
    $ U''(x_e) = k - (2 k x_e) / (d - x_e) = k (d - 3 x_e) / (d - x_e) $
    です。$d - x_e > 0$ なので、$U''$ の符号は $d - 3 x_e$ の符号で決まります。$x_e < d \/ 3$ の平衡点は $U'' > 0$ で安定、$x_e > d \/ 3$ の平衡点は $U'' < 0$ で不安定です。安定な平衡点のまわりの小さな振動の角振動数は、次のとおりです。
    $ omega = sqrt((U''(x_e)) / m) = omega_0 sqrt((d - 3 x_e) / (d - x_e)) $

    $alpha \/ k = 2 d^3 \/ 27$ のとき、$x_e = r d$ とおくと、つり合いの式は $r (1 - r)^2 = 2 \/ 27$、展開して
    $ r^3 - 2 r^2 + r - 2 / 27 = 0 $
    です。$r = 2 \/ 3$ が解なので、左辺は $r - 2 \/ 3$ で割りきれて
    $ (r - 2 / 3)(r^2 - 4 / 3 r + 1 / 9) = 0 $
    となります。2つ目のかっこを0にする $r$ は、解の公式から $r = (2 plus.minus sqrt(3)) \/ 3$ です。$0 < r < 1$ にあるのは $r = (2 - sqrt(3)) \/ 3 approx 0.089$ です。これは $1 \/ 3$ より小さいので安定で、$2 \/ 3$ のほうは不安定です。安定なほうの角振動数は
    $ omega / omega_0 = sqrt((1 - 3 r) / (1 - r)) = sqrt((1 - 0.268) / (1 - 0.0893)) = sqrt(0.732 / 0.911) approx 0.90 $
    で、ばねだけのときより遅くなります。物体が右へずれると、ばねの引き戻す力だけでなく、引き寄せる力も強くなり、引き戻しの一部が打ち消されるからです。

    #kotae[$omega = omega_0 sqrt((d - 3 x_e) \/ (d - x_e))$。$x_e < d \/ 3$ の平衡点が安定で、$x_e > d \/ 3$ は不安定。\
    もう1つの平衡点は $x_e = (2 - sqrt(3)) d \/ 3 approx 0.089 d$ で、こちらが安定。$omega approx 0.90 omega_0$。]

    #strong[(3)]　平衡点がなくなる限りの値は $alpha = 4 k d^3 \/ 27$ なので、いまは $alpha \/ k = (4 d^3 \/ 27)(1 - epsilon)$ です。$epsilon$ が小さいと、安定な平衡点は $d \/ 3$ の少し手前にあるはずです。そこで $x_e = d \/ 3 - eta$（$eta > 0$）とおき、$h(x)$ を $d \/ 3$ のまわりで展開します。

    ここでは $h' = 0$ なので、1次の項がなく、$eta$ は2次の項から決まります。$h$ を展開した $x^3 - 2 d x^2 + d^2 x$ を2回微分すると $6 x - 4 d$ で、$x = d \/ 3$ での値は $-2 d$ です。したがって
    $ h(x_e) approx (4 d^3) / 27 - d eta^2 $
    です。つり合いの式 $h(x_e) = (4 d^3 \/ 27)(1 - epsilon)$ と比べて
    $ d eta^2 = (4 d^3) / 27 epsilon quad "より" quad eta = (2 d) / 3 sqrt(epsilon / 3) $
    です。これを (2) の式に入れます。$d - 3 x_e = 3 eta$ で、$d - x_e$ は、$eta$ が小さいので $2 d \/ 3$ とみなせます。
    $ omega^2 / omega_0^2 approx (3 eta) / (2 d \/ 3) = (9 eta) / (2 d) = 3 sqrt(epsilon / 3) = sqrt(3 epsilon) $
    平方根をとると、$omega \/ omega_0 approx (3 epsilon)^(1 \/ 4)$ です。

    数値では、$epsilon = 0.010$ で $sqrt(0.030) approx 0.173$、もう1回平方根をとって約 0.42 です。$epsilon = 1.0 times 10^(-4)$ では $sqrt(3.0 times 10^(-4)) approx 0.0173$ で、約 0.13 です。限りまであと1%のところで、角振動数はもう半分より小さくなっています。

    遅くなる理由は、谷の形にあります。限りに近づくと、谷の底 $x approx d \/ 3 - eta$ と山の頂上 $x approx d \/ 3 + eta$ が、両側から $d \/ 3$ に寄ってきます。谷の底では上に開き（$U'' > 0$）、山の頂上では下に開いている（$U'' < 0$）ので、そのあいだで曲がり具合は0を通ります。2つが近づくと、谷の底の曲がり具合も0に近づき、谷は浅く、平たくなります（図2）。

    平たい谷では、ずれても引き戻す力がとても弱いので、振動はゆっくりになります。谷と山が重なって消える瞬間に、引き戻す力もなくなり、物体は吸いつきます。

    #zu([2], fig2, [限りに近づくときの $U(x)$ を、$x = d \/ 3$ での値をそろえ、縦に引きのばして描いたもの。$epsilon$ が小さくなると、谷と山が近づき、谷の底が平たくなる。$epsilon = 0$ で谷も山も消える。])

    #kotae[$omega \/ omega_0 approx (3 epsilon)^(1 \/ 4)$。$epsilon = 0.010$ で約 0.42、$1.0 times 10^(-4)$ で約 0.13。\
    谷と山が近づいて谷の底が平たくなり、引き戻す力が弱くなるから。]
  ]
  #verify(
    unit: [$alpha$ の単位は $"N" dot "m"^2$、$k$ は N/m なので、$alpha \/ k$ は $"m"^3$ で、$d^3$ とそろいます。$d_c$ は $"m"^3$ の3乗根で m です。$(d - 3 x_e) \/ (d - x_e)$ と $epsilon$ は単位のない数です。],
    limit: [$alpha -> 0$（引き寄せる力がない）とすると、安定な平衡点は $x_e -> 0$ で、$omega -> omega_0$ となり、ばねだけの単振動に戻ります。$x_e -> d \/ 3$ では $omega -> 0$ で、(3) の $epsilon -> 0$ と合います。],
    number: [#set par(justify: false);$epsilon = 0.010$ のつり合いの式を計算機で正確に解くと、$x_e approx 0.296 d$、$omega \/ omega_0 approx 0.40$ です。(3) の式の 0.42 とのずれは4%ほどです。$epsilon = 1.0 times 10^(-4)$ では、ずれは 0.5% より小さくなります。],
  )
  #pitfall[
    - (2) で、角振動数をいつも $sqrt(k \/ m)$ とする誤り：重力のように一定の力なら、つり合いの位置をずらすだけで周期を変えません。ここでは引き寄せる力が $x$ で変わるので、$U''$ にその変化率が現れます。$x = 2 d \/ 3$ でも同じ $omega_0$ の振動になってしまい、不安定な平衡点が説明できないことで気づけます。
    - (3) で、$x_e approx d \/ 3$ をそのまま (2) の式に入れて、$omega = 0$ とする誤り：$epsilon$ が0でなければ谷は残っているので、$omega$ は0ではないはずです。分子の $d - 3 x_e$ のように、近似すると消えてしまう差は、ずれ $eta$ を残して計算します。
    - (3) で、ずれ $eta$ が $epsilon$ に比例すると決めて、$omega \/ omega_0$ が $sqrt(epsilon)$ に比例すると答える誤り：$d \/ 3$ では $h' = 0$ なので、$eta$ が $epsilon$ に比例すると、$h$ は限りの値から $epsilon^2$ に比例する分しか下がりません。つり合いの式が求める $epsilon$ に比例する分に届かないことで気づけます。
  ]
  #further[
    谷の深さ（谷の底から山の頂上までの高さ）は、限りの近くで約 $(8 \/ 9) k d^2 (epsilon \/ 3)^(3 \/ 2)$ と、角振動数よりずっと速く0に近づきます。そのため、実際には限りの手前で、小さな揺れや衝撃だけでも吸いついてしまいます。平衡点の数が変わる境目の近くのふるまいは、第61巻第4節「分岐」で、いろいろな方程式に共通の形として扱います。
  ]
]
