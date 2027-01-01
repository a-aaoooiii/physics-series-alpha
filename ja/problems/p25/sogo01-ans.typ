#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：重み p(x)（y0 = 0.5 と 1.5。x0 = 0、縦は同じ目盛り）。色は |x| < y0 の部分（面積 1/2）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 2.9
  let p(x, y) = y / (calc.pi * (x * x + y * y))
  let reg(y, col) = {
    let pts = range(41).map(i => { let x = -y + 2 * y * i / 40; (x * sx, p(x, y) * sy) })
    line((-y * sx, 0), ..pts, (y * sx, 0), close: true, fill: col, stroke: none)
  }
  reg(0.5, c.blue-l)
  line((-4 * sx, 0), (4.15 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.15 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(x => (x * sx, p(x, 0.5) * sy), -3.9, 3.9, n: 200, stroke: (paint: c.blue, thickness: 1.3pt))
  curve(x => (x * sx, p(x, 1.5) * sy), -3.9, 3.9, n: 120, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  line((0, -0.05), (0, 0.05), stroke: (paint: c.sub, thickness: 0.5pt))
  content((0, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$x_0$])
  content((0.5, 1.45), anchor: "west", lab(size: 8pt, fill: c.blue)[面に近い点：真下に集中])
  content((1.75, 0.62), anchor: "west", lab(size: 8pt, fill: c.orange)[遠い点：広い範囲の平均])
})

// 図3：等ポテンシャル線（V/V0 = 0.8, 0.65, 0.5, 0.35, 0.25）と電気力線（W/V0 = ±0.1 … ±0.45）。a = 1
#let fig3 = {
  let X = 2.6
  let Y = 2.1
  let u = 1.5
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let inb(p) = p.at(1) >= -0.0001 and p.at(1) <= Y and calc.abs(p.at(0)) <= X
    // 電気力線：中心 (±1/(2κ), −1)、半径 1/(2κ)
    for k in (0.1, 0.2, 0.3, 0.4) {
      let r = 1 / (2 * k)
      for s in (1, -1) {
        let pts = range(721).map(i => (s * (r + r * calc.cos(180deg - i * 0.25deg)), -1 + r * calc.sin(180deg - i * 0.25deg))).filter(inb)
        let pts = pts.map(q => (q.at(0) * u, q.at(1) * u))
        // 図の枠で切れる線は、枠の外へ出たところで線を分ける
        let seg = ()
        for q in pts {
          if seg.len() > 0 and (calc.abs(q.at(0) - seg.last().at(0)) + calc.abs(q.at(1) - seg.last().at(1))) > 0.3 {
            if seg.len() > 1 { line(..seg, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed")) }
            seg = ()
          }
          seg.push(q)
        }
        if seg.len() > 1 { line(..seg, stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed")) }
        // 向き：面から出て上へ
        let t = 180deg - calc.asin(1 / r) - 12deg
        let q0 = (s * (r + r * calc.cos(t)) * u, (-1 + r * calc.sin(t)) * u)
        let q1 = (s * (r + r * calc.cos(t - 2deg)) * u, (-1 + r * calc.sin(t - 2deg)) * u)
        arr(q0, q1, color: c.orange, w: 0.9pt, s: 0.5)
      }
    }
    line((0, 0), (0, Y * u), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
    arr((0, 0.75), (0, 0.85), color: c.orange, w: 0.9pt, s: 0.5)
    // 等ポテンシャル線：中心 (0, 1/(2c) − 1)、半径 1/(2c)
    for (v, w) in ((0.8, 0.9pt), (0.65, 0.9pt), (0.5, 1.7pt), (0.35, 0.9pt)) {
      let r = 1 / (2 * v)
      let y0 = r - 1
      let pts = range(-450, 451).map(i => (r * calc.sin(i * 0.4deg), y0 + r * calc.cos(i * 0.4deg))).filter(inb)
      line(..pts.map(q => (q.at(0) * u, q.at(1) * u)), stroke: (paint: c.blue, thickness: w))
    }
    line((-X * u, 0), (X * u, 0), stroke: (paint: c.ink, thickness: 1.2pt))
    circle((0, -u), radius: 0.06, fill: c.red, stroke: none)
    content((0.12, -u), anchor: "west", lab(size: 8pt, fill: c.red)[極 $-ii a$])
    for s in (1, -1) {
      line((s * u, -0.06), (s * u, 0.06), stroke: (paint: c.ink, thickness: 0.7pt))
    }
    content((u, -0.12), anchor: "north", lab(size: 8pt)[$a$])
    content((-u, -0.12), anchor: "north", lab(size: 8pt)[$-a$])
    content((0.52 * u, 1.13 * u), box(fill: white, inset: 1.5pt, lab(size: 8pt, fill: c.blue)[$V_0 \/ 2$]))
  })
  pa
}

// 図4：直角の角の中の等ポテンシャル線（V/V0 = 0.8, 0.65, 0.5, 0.35）。w 平面の円（中心 (0, 1/(2c) − 1)、半径 1/(2c)）を √ で戻す。L = 1
#let fig4 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 1.75
  let M = 1.9
  for (v, w) in ((0.8, 0.9pt), (0.65, 0.9pt), (0.5, 1.7pt), (0.35, 0.9pt)) {
    let r = 1 / (2 * v)
    let y0 = r - 1
    let pts = range(-450, 451).map(i => (r * calc.sin(i * 0.4deg), y0 + r * calc.cos(i * 0.4deg))).filter(q => q.at(1) >= 0)
    let zs = pts.map(q => {
      let m = calc.sqrt(calc.sqrt(q.at(0) * q.at(0) + q.at(1) * q.at(1)))
      let t = calc.atan2(q.at(0), q.at(1)) / 2
      (m * calc.cos(t) * u, m * calc.sin(t) * u)
    })
    line(..zs, stroke: (paint: c.blue, thickness: w))
  }
  line((0, M * u), (0, 0), (M * u, 0), stroke: (paint: c.ink, thickness: 1.6pt))
  line((0, 0), (1.42 * u, 1.42 * u), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((M * u + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, M * u + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  content((1.45 * u, 1.42 * u), anchor: "west", lab(size: 8pt, fill: c.sub)[壁から等しく離れた線])
  line((u, -0.05), (u, 0.05), stroke: (paint: c.ink, thickness: 0.7pt))
  content((u, -0.1), anchor: "north", lab(size: 8pt)[$L$])
  line((1.5 * u, 0.48 * u), (0.94 * u, 0.34 * u), stroke: (paint: c.blue, thickness: 0.4pt))
  content((1.52 * u, 0.48 * u), anchor: "west", lab(size: 8pt, fill: c.blue)[$V_0 \/ 2$（半径 $L$）])
})

#solution([1], level: "sogo", title: [縁の静電ポテンシャルから、中の電場を組み立てる], display: [縁の静電ポテンシャルから、\ 中の電場を組み立てる], aim: [「縁の値が中を決める」を、直線の縁をもつ静電場の計算として最後まで通すこと。同じ場を、積分・留数・写像の3つの道で確かめること。], fuda: "25", back: [第8節の積分公式、第11節の大きな半円の見積もり、第7節の積分定理と流束、第10節の留数定理、第3・4節の正則関数と複素ポテンシャル、第2節の $1 \/ z$ の写像、第13節の「写して解く手順」])[
  #plan[
    積分公式は、閉じた曲線の上の値から、中の値を出します。面の上の区間に大きな半円を足せば閉じた曲線になり、半円の分は、$Phi$ が遠くで小さいので消えます。残るのは面の上の値だけです。

    そのままでは $V$ と $W$ の両方が要ります。上半分の点 $z_0$ と、面について対称な点 $overline(z_0)$ の2つの式を引き算すると、重みが実数になり、$V$ だけの式に分かれます。

    後半は、見つけた $Phi$ の極が面の下の $-ii a$ にあることを軸に、線の形・流束・角への写像を読みます。
  ]
  #solve[
    #strong[(1)]　$R > abs(z_0)$ として、面の上の区間 $[-R, R]$ と、上半分の半径 $R$ の半円 $C_R$ をつなぎ、反時計回りの閉じた曲線にします。$Phi$ はこの曲線の上と内側で正則で、$z_0$ は内側にあります。コーシーの積分公式から、次の式が成り立ちます。
    $ Phi(z_0) = 1 / (2 pi ii) integral_(-R)^R Phi(x) / (x - z_0) dif x + 1 / (2 pi ii) integral_(C_R) Phi(z) / (z - z_0) dif z $

    半円の上では、$abs(Phi) <= K \/ R$、$abs(z - z_0) >= R - abs(z_0)$ です。半円の長さは $pi R$ なので、2つ目の積分の大きさは次の値以下です。
    $ K / R dot 1 / (R - abs(z_0)) dot pi R = (pi K) / (R - abs(z_0)) $
    $R -> infinity$ で0に近づくので、面の上の積分だけが残ります。被積分関数は遠くで $1 \/ x^2$ のように小さくなるので、両端の動かし方によらず、同じ値になります。

    #kotae[積分公式の曲線を、面と大きな半円にとる。半円に沿う積分の絶対値は $pi K \/ (R - abs(z_0))$ 以下で0に近づき、面の上の積分だけが残る。]

    #strong[(2)]　$overline(z_0) = x_0 - ii y_0$ は下半分にあります。だから $Phi(z) \/ (z - overline(z_0))$ は、同じ閉じた曲線の上と内側で正則です。コーシーの積分定理から、1周の積分は0です。半円に沿う積分は、(1) と同じ見積もりで0に近づきます。したがって、面の上の積分も0です。

    (1) の式から、この0の式（$1 \/ (2 pi ii)$ 倍したもの）を引きます。
    $ Phi(z_0) = 1 / (2 pi ii) integral_(-infinity)^infinity Phi(x) (1 / (x - z_0) - 1 / (x - overline(z_0))) dif x $
    かっこの中を通分します。$z_0 - overline(z_0) = 2 ii y_0$、$(x - z_0)(x - overline(z_0)) = (x - x_0)^2 + y_0^2$ を使います。
    $ 1 / (x - z_0) - 1 / (x - overline(z_0)) = (2 ii y_0) / ((x - x_0)^2 + y_0^2) $
    $1 \/ (2 pi ii)$ をかけると、$ii$ が約分されて、実数の重み $p(x)$ になります。
    $ Phi(z_0) = integral_(-infinity)^infinity p(x) Phi(x) dif x $
    $p(x)$ は実数なので、両辺の実部をとると、$V$ だけの式に分かれます。

    中の $V$ は、面の上の $V$ だけで決まります。$W$ は、面の電場（つまり面の電荷）を教える量です。それを測らなくても、遠くで0に近づくという条件があれば、電極の電圧だけで、上の場がすべて決まるのです。

    #kotae[$overline(z_0)$ の式は、内側に正則でない点がないので0。引き算すると重み $p(x)$ が実数になり、実部をとると示す式になる。面の $V$ だけで中の $V$ が決まり、$W$（面の電荷）は知らなくてよい。]

    #strong[(3)]　$x - x_0 = y_0 tan u$ とおきます。$dif x = y_0 dif u \/ cos^2 u$、$(x - x_0)^2 + y_0^2 = y_0^2 \/ cos^2 u$ なので、$p(x) dif x = upright(d) u \/ pi$ です。
    $ integral_(-infinity)^infinity p(x) dif x = 1 / pi integral_(-pi \/ 2)^(pi \/ 2) dif u = 1 $
    $abs(x - x_0) < y_0$ は $abs(u) < pi \/ 4$ にあたり、$u$ の幅は全体の半分です。だから、和の半分がここに入ります。

    $V(x_0, y_0)$ は、面の上の値の、重みつきの平均です（図2）。面に近い点では、重みが真下の幅 $y_0$ ほどの範囲に集まり、真下の値にほぼ等しくなります。遠い点では、重みが広がり、広い範囲の値がならされます。高いところほど、面の細かい模様は見えなくなります。

    #zu([2], fig2, [面の上の値につける重み $p(x)$。高さが3倍の点では、山の高さは3分の1、幅は3倍になる。色をつけた $abs(x - x_0) < y_0$ の部分の面積は、どの高さでも $1 \/ 2$。])

    #kotae[$x - x_0 = y_0 tan u$ とおくと $p dif x = upright(d) u \/ pi$ で、和は1、$abs(x - x_0) < y_0$ は半分。面に近い点では真下の値、遠い点では広い範囲の平均になる。]

    #strong[(4)]　(2) の式で $x_0 = 0$、$y_0 = y$ とします。
    $ V(0, y) = (V_0 a^2 y) / pi integral_(-infinity)^infinity (dif x) / ((x^2 + a^2)(x^2 + y^2)) $
    分母は4次なので、上半分の大きな半円に沿う積分は、$1 \/ R^3$ のように小さくなって消えます。上半分の極は $ii a$ と $ii y$ で、$y != a$ なので、どちらも1位の極です。

    $x^2 + a^2$ の $ii a$ での導関数は $2 ii a$、$x^2 + y^2$ の $ii a$ での値は $y^2 - a^2$ です。$ii y$ でも同じように計算して、留数を足します。
    $ 1 / (2 ii a (y^2 - a^2)) + 1 / (2 ii y (a^2 - y^2)) &= 1 / (2 ii (y^2 - a^2)) (1 / a - 1 / y) \
      &= 1 / (2 ii (y^2 - a^2)) dot (y - a) / (a y) = 1 / (2 ii a y (y + a)) $
    最後は、$y^2 - a^2 = (y - a)(y + a)$ を約分しました。$2 pi ii$ をかけると、積分は $pi \/ [a y (y + a)]$ です。
    $ V(0, y) = (V_0 a^2 y) / pi dot pi / (a y (y + a)) = (V_0 a) / (y + a) $
    $y = a$ では2つの極が重なるので、この計算は使えません。けれども、$V(0, y)$ は $y$ の連続な関数なので、答えの式は $y = a$ でも成り立ちます。

    #kotae[極 $ii a$、$ii y$ の留数の和は $1 \/ [2 ii a y (y + a)]$ で、$V(0, y) = V_0 a \/ (y + a)$。]

    #strong[(5)]　条件を1つずつ確かめます。

    - 正則なこと：$Phi = ii a V_0 \/ (z + ii a)$ が正則でないのは、$z = -ii a$ だけです。この点は面の下にあるので、$y >= 0$ では正則です。
    - 遠くでのようす：$abs(z) > 2 a$ なら $abs(z + ii a) >= abs(z) - a > abs(z) \/ 2$ なので、$abs(Phi) < 2 a V_0 \/ abs(z)$ です。
    - 面の上の値：分母と分子に、分母の複素共役をかけて、実部を出します。
    $ Phi = (ii a V_0 (x - ii (y + a))) / (x^2 + (y + a)^2) = (a V_0 (y + a) + ii a V_0 x) / (x^2 + (y + a)^2) $
    実部は $V = V_0 a (y + a) \/ [x^2 + (y + a)^2]$ です。$y = 0$ とすると $V_0 a^2 \/ (x^2 + a^2)$ で、面の上の値と合います。

    (2) から、条件を満たす $V$ は1つしかないので、これが答えです。$x = 0$ とすると $V_0 a \/ (y + a)$ で、(4) とも一致します。電場は $Phi$ を微分して求めます。
    $ E_x - ii E_y = -(dif Phi) / (dif z) = (ii a V_0) / (z + ii a)^2, quad abs(bold(E)) = (a V_0) / abs(z + ii a)^2 $
    上から見ると、面の下の点 $-ii a$ に源があるような場です。

    #kotae[極は面の下の $-ii a$ だけで、$y >= 0$ で正則。\ $V = V_0 a (y + a) \/ [x^2 + (y + a)^2]$、$abs(bold(E)) = a V_0 \/ abs(z + ii a)^2$。]

    #strong[(6)]　$zeta = z + ii a$、$q = 1 \/ zeta$ とおくと、$Phi = ii a V_0 q$ です。$q = q_1 + ii q_2$ と書くと、実部は $V = -a V_0 q_2$ です。だから、等ポテンシャル線は、$q$ 平面では横の直線 $q_2 = -V \/ (a V_0)$ です。

    $zeta = 1 \/ q$ で戻します。原点を通らない直線は、$1 \/ q$ の写像で、原点を通る円（原点を除く）に写ります。$zeta = 0$ は $z = -ii a$ なので、等ポテンシャル線は、点 $-ii a$ を通る円の、$y >= 0$ にある部分です。

    円の中心と半径も出しておきます。$V = kappa V_0$（$0 < kappa < 1$）とおくと、(5) の式から $x^2 + (y + a)^2 = (a \/ kappa)(y + a)$ です。$y + a$ について平方完成します。
    $ x^2 + (y + a - a / (2 kappa))^2 = (a / (2 kappa))^2 $
    中心は虚軸の上の $y = a \/ (2 kappa) - a$、半径は $a \/ (2 kappa)$ です。$kappa = 1 \/ 2$ なら、中心は $y = 0$、半径は $a$ です。$y >= 0$ の部分は、原点を中心とする半径 $a$ の半円になります。

    電気力線は $W$ が一定の線です。$W = a V_0 q_1$ なので、$q$ 平面では縦の直線です。$W != 0$ なら、戻すと、$-ii a$ を通り、中心が高さ $y = -a$ にある円になります。$W = 0$ の線だけは、$q$ 平面の原点を通るので円にならず、$y$ 軸です。2組の線は、いつも直角に交わります（図3）。

    #zu([3], fig3, [等ポテンシャル線（青の実線。外へ順に $V \/ V_0 = 0.8, 0.65, 0.5, 0.35$）と、電気力線（橙の破線）。まん中の $y$ 軸のほかは、どの線も、面の下の極 $-ii a$ を通る円の一部。太い線は $V = V_0 \/ 2$ の半円。])

    #kotae[$1 \/ zeta$ の平面では、等ポテンシャル線は横の直線なので、戻すと $zeta = 0$、つまり $z = -ii a$ を通る円。\ $V = kappa V_0$ の円は、中心 $y = a \/ (2 kappa) - a$、半径 $a \/ (2 kappa)$ で、$kappa = 1 \/ 2$ なら原点が中心の半径 $a$ の半円。線のようすは図3。]

    #strong[(7)]　面の上では、上へ出ていく流束は $integral E_y dif x$ です。$E_x - ii E_y = -upright(d) Phi \/ upright(d) z$ で、面にそって $x$ の向きに微分すると、右辺の虚部は $-partial W \/ partial x$、左辺の虚部は $-E_y$ です。だから $E_y = partial W \/ partial x$ で、流束は $W$ の差になります。

    (5) の式から、面の上では $W(x, 0) = a V_0 x \/ (x^2 + a^2)$ です。$x = plus.minus a$ では $plus.minus V_0 \/ 2$ なので、差に $a$ は残りません。
    $ integral_(-a)^a E_y dif x = W(a, 0) - W(-a, 0) = V_0 / 2 - (-V_0 / 2) = V_0 $

    $x -> plus.minus infinity$ では $W -> 0$ です。右側の $x > a$ から上へ出る流束は $0 - V_0 \/ 2 = -V_0 \/ 2$、左側の $x < -a$ でも $-V_0 \/ 2 - 0 = -V_0 \/ 2$ です。負なので、下向きに面へ入っています。まん中の $abs(x) < a$ から出た電気力線は、$y$ 軸の1本を除いて、外側の $abs(x) > a$ の面へ戻ります。

    #kotae[$W(a, 0) - W(-a, 0) = V_0$ で、$a$ によらない。その流束は、右の $x > a$ と左の $x < -a$ の面へ、$V_0 \/ 2$ ずつ戻る。]

    #strong[(8)]　#strong[写す]　$w = z^2$ は偏角を2倍にするので、直角の角の内側（$0 < arg z < pi \/ 2$）を、上半分の平面へ重ならずに写します。角からの距離 $s$ の壁の点は、正の $x$ 軸の上なら $w = s^2$、正の $y$ 軸の上なら $w = -s^2$ に写ります。

    $w$ の実部を $u$ と書くと、どちらの壁でも $s^4 = u^2$ です。壁の上の値は、$w$ 平面の実軸の上で $V_0 L^4 \/ (u^2 + L^4)$ になります。これは、はじめの問題の $a$ を $L^2$ に読みかえたものです。(5) の答えで $z$ を $w$ に、$a$ を $L^2$ に取りかえ、$w = z^2$ を入れます。
    $ Phi = (ii L^2 V_0) / (w + ii L^2) = (ii L^2 V_0) / (z^2 + ii L^2) $
    正則でないのは、$z^2 = -ii L^2$、つまり $z = plus.minus L ee^(-ii pi \/ 4)$ の2点です。第4象限と第2象限にあり、角の内側（第1象限）には入りません。

    #strong[まん中の線]　2つの壁から等しく離れた線の上では $z = r ee^(ii pi \/ 4)$ で、$z^2 = ii r^2$ です。分母と分子の $ii$ が約分され、$Phi$ は実数になります。
    $ Phi = (ii L^2 V_0) / (ii r^2 + ii L^2) = (V_0 L^2) / (r^2 + L^2) $
    実部をとっても同じなので、これが $V$ です。虚部 $W$ は0なので、この線は電気力線でもあります。

    #strong[角の近く]　電場の強さは、$Phi$ を $z$ で微分した大きさです。
    $ abs(bold(E)) = abs((dif Phi) / (dif z)) = (2 r L^2 V_0) / abs(z^2 + ii L^2)^2 $
    $r$ が $L$ よりずっと小さいと、分母は $L^4$ に近づくので、$abs(bold(E)) approx 2 V_0 r \/ L^2$ です。角へ近づくと、電場は0に近づきます。直角の角の奥は、2つの壁にかこまれて、静電ポテンシャルがほとんど変わらないからです（図4）。

    #zu([4], fig4, [直角の角の内側の等ポテンシャル線（外へ順に $V \/ V_0 = 0.8, 0.65, 0.5, 0.35$）。図3の線を、偏角を半分にして折りたたんだもの。角の近くでは、線の間隔が広く、電場が弱い。])

    #kotae[壁の上の値は、$w$ 平面で $a = L^2$ とした (5) と同じになり、$Phi = ii L^2 V_0 \/ (z^2 + ii L^2)$。極は第1象限の外。\ $z^2 = ii r^2$ から $V = V_0 L^2 \/ (r^2 + L^2)$、角の近くで $abs(bold(E)) approx 2 V_0 r \/ L^2$。]
  ]
  #verify(
    unit: [$a$、$y_0$、$abs(z + ii a)$ は長さ（m）、$V_0$ は V なので、$a V_0 \/ abs(z + ii a)^2$ は V/m です。流束（奥行き1あたり）は V/m × m で V となり、(7) の答え $V_0$ と合います。],
    limit: [$a$ をとても大きくすると、面の上の値はどこでもほぼ $V_0$ で、$V -> V_0$、$abs(bold(E)) -> 0$ です。一様な静電ポテンシャルの面の上には、電場ができません。原点から遠いところでは $abs(bold(E)) approx a V_0 \/ abs(z)^2$ で、線電荷の $1 \/ abs(z)$ より速く弱まります。面から出た流束が、すべて戻るからです。],
    number: [原点の真上の $y = a$ では、(4) の式から $V = V_0 \/ 2$ です。半径 $a$ の半円の頂点にあたり、(6) と合います。(3) の重みで見ると、面の $abs(x) < a$ の値（$V_0 \/ 2$ から $V_0$）と、その外の値（$V_0 \/ 2$ から0）が、半分ずつ混ざった平均です。],
  )
  #pitfall[
    #slip([(2) を使わずに、(1) の式の両辺の実部をとって、$V$ だけの式にしようとする], [$1 \/ [2 pi ii (x - z_0)]$ は実数ではないので、右辺の実部には $W$ も混ざります。], [$V$ の分だけを残すと、重みは $p(x)$ の半分です。面の上の値が、どこでも一定の広い範囲を考えると、中の値がその半分になってしまいます。])
    #slip([(4) で、下半分の極 $-ii a$、$-ii y$ の留数も足す], [上の半円で閉じたので、内側にあるのは上半分の極だけです。], [4つの留数の和は0になり、$V(0, y) = 0$ となります。正の値の平均が0になるはずがありません。])
    #slip([(8) で、$a$ を $L^2$ でなく $L$ に読みかえる], [$w = z^2$ の単位は長さの2乗です。$w$ 平面での $a$ にあたる量も、長さの2乗でなければなりません。], [$z^2 + ii L$ という、単位のそろわない足し算が出てきます。])
  ]
  #further[
    面の上の値を、好きな分布に変えても、(2) の式で中の $V$ が求まります。円の縁でも、同じ考え方で「縁の値の重みつきの平均」になります。第26巻第5節「円の中のラプラス方程式」では、変数を分ける方法で、円の中の場を縁の値から求めます。
  ]
]
