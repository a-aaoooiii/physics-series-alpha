#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let xm(p, col) = {
  import cetz.draw: *
  let d = 0.09
  line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: 1.4pt))
  line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: 1.4pt))
}

// 図1：(a) ガウス関数の長方形の積分路（中に極なし）、(b) 1/(z²+1) で b > 1（長方形の中に極 i）
#let fig-rects = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let W = 2.2
  let panel(x0, h, pole, ttl) = group({
    translate((x0, 0))
    let st = (paint: c.sub, thickness: 0.5pt)
    line((-W - 0.55, 0), (W + 0.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -1.3), (0, 2.25), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((W + 0.62, -0.02), anchor: "west", lab(size: 8pt, fill: c.sub)[Re])
    content((0, 2.27), anchor: "south", lab(size: 8pt, fill: c.sub)[Im])
    line((-W, 0), (W, 0), stroke: (paint: c.blue, thickness: 1.4pt))
    line((W, 0), (W, h), stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
    line((W, h), (-W, h), stroke: (paint: c.orange, thickness: 1.4pt))
    line((-W, h), (-W, 0), stroke: (paint: c.green, thickness: 1.2pt, dash: "dashed"))
    arr((0.75, 0), (1.25, 0), color: c.blue, w: 1.4pt, s: 0.55)
    arr((-0.75, h), (-1.25, h), color: c.orange, w: 1.4pt, s: 0.55)
    arr((W, h / 2 - 0.15), (W, h / 2 + 0.2), color: c.green, w: 1.2pt, s: 0.5)
    arr((-W, h / 2 + 0.15), (-W, h / 2 - 0.2), color: c.green, w: 1.2pt, s: 0.5)
    content((-W, -0.1), anchor: "north", lab(size: 8pt)[$-R$])
    content((W, -0.1), anchor: "north", lab(size: 8pt)[$R$])
    content((W + 0.08, h), anchor: "south-west", lab(size: 8pt)[$R + ii b$])
    content((-W, h + 0.08), anchor: "south", lab(size: 8pt)[$-R + ii b$])
    if pole {
      xm((0, 0.9), c.red)
      xm((0, -0.9), c.red)
      content((0.14, 0.9), anchor: "west", lab(size: 8.5pt, fill: c.red)[$ii$])
      content((0.14, -0.9), anchor: "west", lab(size: 8.5pt, fill: c.red)[$-ii$])
    }
    content((0, -1.45), anchor: "north", lab(size: 8.5pt, ttl))
  })
  panel(0, 1.2, false, [(a) $ee^(-a z^2)$：中に極がない])
  panel(6.7, 1.7, true, [(b) $1 \/ (z^2 + 1)$、$b > 1$：中に極 $ii$ がある])
})

// 図2：I(b) のグラフ
#let fig-jump = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (sx, sy) = (1.35, 0.4)
  line((-3.0 * sx, 0), (3.0 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 4.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.0 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$b$])
  content((0, 4.4 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$I(b)$])
  let y = calc.pi * sy
  let bl = (paint: c.blue, thickness: 1.5pt)
  line((-sx, y), (sx, y), stroke: bl)
  line((-2.8 * sx, 0), (-sx, 0), stroke: bl)
  line((sx, 0), (2.8 * sx, 0), stroke: bl)
  for s in (-1, 1) {
    line((s * sx, 0), (s * sx, y), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
    circle((s * sx, y), radius: 0.06, fill: white, stroke: (paint: c.blue, thickness: 1pt))
    circle((s * sx, 0), radius: 0.06, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  }
  content((-sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$-1$])
  content((sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$1$])
  content((0.1, y + 0.04), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$pi$])
})

#solution([3], level: "hyojun", title: [積分路を、平行にずらす], aim: [無限に長い積分路を平行に動かしたときに、積分の値がどう変わるかを、2本の直線のあいだにある極だけから言えるようになること。], fuda: "25-6, 25-7, 25-10", back: [第6節の積分の大きさの見積もり、第7節のコーシーの積分定理と積分路の変形、第10節の留数定理])[
  #plan[
    ずらす前とずらした後の2本の直線を、遠くの縦の辺でつなぐと、長方形の閉じた積分路ができます。長方形の中に極がなければ1周の積分は0で、2本の直線の積分は等しくなります。中に極があれば、その留数の分だけ違います。

    無限に長い直線を扱うので、縦の辺に沿う積分が0に近づくことを、はじめに見積もりで確かめておきます。
  ]
  #solve[
    #strong[(1)]　$b > 0$ とします。長方形を反時計回りにたどると、下の辺は $-R$ から $R$ へ、上の辺は $R + ii b$ から $-R + ii b$ へ進みます（図1(a)）。$ee^(-a z^2)$ は平面全体で正則なので、コーシーの積分定理から、1周の積分は0です。上の辺は左向きなので、右向きの積分に直すと符号が変わり
    $ integral_(-R)^R ee^(-a x^2) dif x - integral_(-R)^R ee^(-a (x + ii b)^2) dif x + (#text[縦の2#h(0.22em);辺の積分]) = 0 $
    となります。あとは、縦の2辺の積分が0に近づくことを示せば、左の2つの積分が等しくなります。

    縦の辺の上の点は $z = plus.minus R + ii y$（$0 <= y <= b$）です。$z^2 = R^2 - y^2 plus.minus 2 ii R y$ で、指数関数の絶対値は肩の実部だけで決まるので
    $ abs(ee^(-a z^2)) = ee^(-a (R^2 - y^2)) <= ee^(-a (R^2 - b^2)) $
    です。辺の長さは $b$ なので、1つの辺の積分の大きさは $b ee^(a b^2) ee^(-a R^2)$ 以下です。$b$ は決まった数で、$R -> infinity$ とすると0に近づきます。

    残った2つの積分が等しくなり、1つ目は $sqrt(pi \/ a)$ です。$b < 0$ のときは、実軸の下に長方形ができます。中に正則でない点がないのは同じで、縦の辺の見積もりの $b$ を $|b|$ に変えれば、同じ結論になります。$b = 0$ では、もとの式そのものです。
    #kotae[長方形の中で $ee^(-a z^2)$ は正則で、縦の辺に沿う積分の絶対値は $|b| ee^(a b^2) ee^(-a R^2)$ 以下で0に近づくので、積分は $b$ によらず $sqrt(pi \/ a)$。]

    #strong[(2)]　左辺の指数の肩を、$(x + ii b)^2$ の形にまとめます。平方完成すると
    $ -a x^2 - ii k x = -a (x^2 + (ii k) / a x) = -a (x + (ii k) / (2 a))^2 - k^2 / (4 a) $
    です（$(ii k \/ 2 a)^2 = -k^2 \/ (4 a^2)$ なので、広げると $+k^2 \/ (4 a)$ が余分に出ます。それを最後の項で引きました）。$x$ によらない $ee^(-k^2 \/ (4 a))$ を積分の外に出し、(1) で $b = k \/ (2 a)$ とすると
    $ integral_(-infinity)^infinity ee^(-a x^2) ee^(-ii k x) dif x = ee^(-k^2 \/ (4 a)) integral_(-infinity)^infinity ee^(-a (x + ii k \/ (2 a))^2) dif x = sqrt(pi / a) thin ee^(-k^2 \/ (4 a)) $
    となり、求める式が出ました。
    #kotae[平方完成して $b = k \/ (2 a)$ とすると、積分は (1) から $sqrt(pi \/ a)$、残りの因子は $ee^(-k^2 \/ (4 a))$。]

    #strong[(3)]　$f(z) = 1 \/ (z^2 + 1)$ の特異点は、1位の極 $ii$ と $-ii$ です。長方形を使うために、まず縦の辺を見積もります。縦の辺の上では $|z| >= R$ なので $|z^2 + 1| >= R^2 - 1$ です。積分の大きさは $|b| \/ (R^2 - 1)$ 以下で、$R -> infinity$ で0に近づきます。

    $|b| < 1$：実軸と直線 $op("Im") z = b$ のあいだに極はありません。(1) と同じ理由で、積分は実軸の上の値と等しく、$I(b) = pi$ です。

    $b > 1$：長方形の中に、極 $ii$ が1つ入ります（図1(b)）。留数は、分母の微分 $2 z$ に $z = ii$ を入れて $1 \/ (2 ii)$ です。反時計回りに1周する積分は、下の辺（実軸）の積分から、右向きにとった上の辺の積分 $I(b)$ を引いたものなので
    $ pi - I(b) = 2 pi ii dot 1 / (2 ii) = pi, quad "よって" quad I(b) = 0 $
    となり、実軸の上の値 $pi$ とは違う値になります。

    $b < -1$：こんどは直線が実軸の下にあり、長方形の下の辺が $I(b)$、上の辺が実軸です。中の極は $-ii$ で、留数は $1 \/ (-2 ii)$ です。
    $ I(b) - pi = 2 pi ii dot 1 / (-2 ii) = -pi, quad "よって" quad I(b) = 0 $
    グラフは、図2のように、$-1 < b < 1$ だけが高さ $pi$ の、箱の形です。
    #kotae[$|b| < 1$ なら $I(b) = pi$、$|b| > 1$ なら $I(b) = 0$。グラフは $b = plus.minus 1$ でとぶ箱の形。]

    #zu([1], fig-rects, [長方形の積分路（反時計回り）。青がずらす前の実軸、橙がずらした直線（たどる向きは左向き）、緑の破線が縦の辺。(a) では中に極がないので、青と橙の積分は等しい。(b) では中に極 $ii$ があるので、その留数の分だけ違う。])

    #zu([2], fig-jump, [$I(b)$ のグラフ。$b = plus.minus 1$ では直線が極の真上を通り、積分が決まらない（白い丸）。])

    #strong[(4)]　平行にずらした2本の直線の積分の差は、あいだの長方形の1周の積分です。その値は、中にある極の留数だけで決まります。$ee^(-a z^2)$ は平面のどこでも正則なので、直線をどこまで動かしても、またぐ極がありません。だから値は変わりません。

    $1 \/ (z^2 + 1)$ には極 $plus.minus ii$ があります。直線が極に触れずに動いているあいだは、値は変わりません。極をまたいだ瞬間に、その極が長方形の中に入り、留数の $2 pi ii$ 倍だけ値が変わります。

    $b$ を0から増やして1をこえると、$I$ は $2 pi ii times 1 \/ (2 ii) = pi$ だけ減ります。とびの大きさは、またいだ極の留数だけで決まり、直線をどれだけ動かしたかにはよりません。
    #kotae[違いは、動かすあいだに極をまたぐかどうか。とびの大きさは、またいだ極の留数の $2 pi ii$ 倍で、ここでは $pi$。]
  ]
  #verify(
    unit: [$x$ を長さとみると、$a$ の単位は m#super[−2]、$k$ は m#super[−1] です。$k^2 \/ (4 a)$ には単位がなく、$sqrt(pi \/ a)$ は m で、左辺の $dif x$ と合います。],
    limit: [(2) で $k = 0$ とすると、$sqrt(pi \/ a)$ に戻ります。(3) で $b = 0$ とすると、$I(0) = pi$ です。$|b|$ がとても大きいときは $|(x + ii b)^2 + 1| >= x^2 + b^2 - 1$ なので、$|I(b)| <= pi \/ sqrt(b^2 - 1)$ です。$|b|$ を大きくすると0に近づき、$I(b) = 0$ と矛盾しません。],
    number: [$b = 2$ の被積分関数は、$x = 0$ で $1 \/ ((2 ii)^2 + 1) = -1 \/ 3$ と負です。$x = 3$ では $1 \/ (6 + 12 ii)$ で、実部は $6 \/ 180 = 1 \/ 30$ と正です。中央の負の部分と、両側に長くのびる正の部分が打ち消し合えば、合計が0になりえます。],
  )
  #pitfall[
    #slip([$u = x + ii b$ と置きかえ、$dif u = upright(d) x$ だから $I(b) = integral_(-infinity)^infinity dif u \/ (u^2 + 1) = pi$ とする], [$u$ が動くのは実軸ではなく、直線 $op("Im") u = b$ です。実軸に戻してよいのは、あいだに極がないときだけです。], [あいだに極がない (1) と (2) では、答えが合ってしまい、気づけません。(3) の $b = 2$ なら、上の確かめのように $|I(2)| <= pi \/ sqrt(3) approx 1.8$ のはずなのに $pi$ になるので、気づけます。])
    #slip([$b < -1$ でも、$b > 1$ と同じ向きのまま $pi - I(b) = 2 pi ii op("Res")(f, -ii)$ とする], [直線が実軸の下にあるときは、反時計回りにたどると、右向きになるのは直線のほうです。], [$I(b) = 2 pi$ になります。$I(-b)$ は $I(b)$ の共役なので、$I(2) = 0$ なら $I(-2) = 0$ のはずです。])
  ]
  #further[
    極が積分路の近くにあるときは、極のどちら側を通るかで値が変わります。振動の応答で、極を実軸からわずかに下へずらしておいたのは、この選び方を決めるためでした。第60巻第7節「ランダウ減衰」では、逆に、動いてくる極にまたがれないように積分路のほうを曲げます。
  ]
]
