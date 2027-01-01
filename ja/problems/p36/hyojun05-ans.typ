#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：U = Kx²/2 − gx³（問題の数値、300 K）。横軸は 10^-11 m、縦軸は k_B T（300 K）。
// U/(k_B T) = t²/2 − 0.03597 t³（t = x/σ、σ = 1.4387×10^-11 m）
#let fig-valley = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sg = 1.43875
  let e3 = 0.035969
  let f(x) = { let t = x / sg; 0.5 * t * t - e3 * t * t * t }
  let (sx, sy) = (0.88, 0.6)
  let root(E, lo, hi) = {
    let (a, b) = (lo, hi)
    for _ in range(50) {
      let m = (a + b) / 2
      if (f(m) - E) * (f(a) - E) <= 0 { b = m } else { a = m }
    }
    (a + b) / 2
  }
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-4.9 * sx, 0), (6.1 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 6.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((6.1 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$（$10^(-11)$~m）])
  content((0, 6.5 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$U \/ (k_upright(B) T)$（$T = 300$~K）])
  for x in (-4, -2, 0, 2, 4) {
    line((x * sx, 0), (x * sx, -0.08), stroke: st)
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$])
  }
  curve(x => (x * sx, 0.5 * calc.pow(x / sg, 2) * sy), -4.85, 4.85, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  curve(x => (x * sx, f(x) * sy), -4.42, 5.75, stroke: 1.4pt + c.blue)
  let mids = ((0, 0),)
  for E in (1, 3, 5) {
    let (a, b) = (root(E, -5, 0), root(E, 0, 7))
    line((a * sx, E * sy), (b * sx, E * sy), stroke: 0.7pt + c.orange)
    content((b * sx + 0.2, E * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$#E$])
    mids.push(((a + b) / 2 * sx, E * sy))
  }
  line(..mids, stroke: (paint: c.red, thickness: 1pt, dash: "dotted"))
  for p in mids.slice(1) { circle(p, radius: 0.07, fill: c.red, stroke: none) }
  content((5.0 * sx, 3.9 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$g > 0$])
  content((4.0 * sx, 5.75 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$g = 0$])
})

#solution([5], level: "hyojun", title: [温めると、なぜ伸びるか], aim: [左右対称でない谷で、カノニカル分布の平均を近似で求めること。熱による伸びが、ばねの弱さではなく、谷の左右のちがいから生まれることを説明すること。], fuda: "36-1, 36-5, 2-4", back: [第1節の古典的な系の確率、第5節のガウス積分の微分、第2巻第4節のテイラー展開])[
  #plan[
    ずれの平均は、$x$ に確率 $ee^(-beta U)$ をかけた積分です。そのままでは積分できないので、小さい $g$ の項を指数関数から下ろし、ガウス積分だけにします。

    そのとき、$x$ や $x^3$ のような奇数べきの積分は、左右が打ち消し合って0になります。どの項が残るかを、先に見きわめるのがこつです。(3) と (4) も、この左右の対称性だけで考えられます。
  ]
  #solve[
    #strong[(1)]　ガウス積分の両辺を $alpha$ で微分すると、左辺の被積分関数に $-x^2$ がかかります。2回くり返すと
    $ integral_(-infinity)^infinity x^2 ee^(-alpha x^2) dif x = 1 / 2 sqrt(pi) alpha^(-3 \/ 2), quad integral_(-infinity)^infinity x^4 ee^(-alpha x^2) dif x = 3 / 4 sqrt(pi) alpha^(-5 \/ 2) $
    です。$g = 0$ の確率は $ee^(-beta K x^2 \/ 2)$ に比例するので、$alpha = beta K \/ 2$ です。$x^4$ の平均は、2つめの積分を、もとのガウス積分 $sqrt(pi) alpha^(-1 \/ 2)$ で割ったものです。
    $ chevron.l x^4 chevron.r_0 = 3 / (4 alpha^2) = 3 / (beta^2 K^2) = 3 ((k_upright(B) T) / K)^2 $

    次に、$chevron.l x chevron.r$ を求めます。確率は
    $ ee^(-beta U) = ee^(-beta K x^2 \/ 2) ee^(beta g x^3) approx ee^(-beta K x^2 \/ 2) (1 + beta g x^3) $
    に比例します。平均の分子は、これに $x$ をかけた積分です。
    $ integral_(-infinity)^infinity x (1 + beta g x^3) ee^(-beta K x^2 \/ 2) dif x = 0 + beta g integral_(-infinity)^infinity x^4 ee^(-beta K x^2 \/ 2) dif x $
    $x$ の項は奇関数なので、消えます。分母では、反対に $beta g x^3$ の項が奇関数で消え、ガウス積分だけが残ります。したがって
    $ chevron.l x chevron.r = beta g chevron.l x^4 chevron.r_0 = g / (k_upright(B) T) times 3 ((k_upright(B) T) / K)^2 = (3 g k_upright(B) T) / K^2 $
    です。平均の位置は、広がる側へ、温度に比例してずれます。
    #kotae[$chevron.l x^4 chevron.r_0 = 3 (k_upright(B) T \/ K)^2$、$chevron.l x chevron.r = 3 g k_upright(B) T \/ K^2$。]

    #strong[(2)]　数を入れると
    $ chevron.l x chevron.r = (3 times 5.0 times 10^10 times 4.14 times 10^(-21)) / 20^2 "m" approx 1.6 times 10^(-12) "m" $
    です。$chevron.l x chevron.r$ は $T$ に比例するので、1 K あたりの伸びは $3 g k_upright(B) \/ K^2$ です。つり合いの間隔 $2.5 times 10^(-10)$~m で割ると、伸びの割合は
    $ (3 times 5.0 times 10^10 times 1.381 times 10^(-23)) / (20^2 times 2.5 times 10^(-10)) space "K"^(-1) approx 2.1 times 10^(-5) space "K"^(-1) $
    です。長さ 1 m の棒が、1 K で約 0.02 mm 伸びる割合で、ふつうの金属と同じくらいの大きさです。

    ゆれの幅は
    $ sqrt((k_upright(B) T) / K) = sqrt((4.14 times 10^(-21)) / 20) "m" approx 1.4 times 10^(-11) "m" $
    で、間隔の6%ほどです。ここでの $beta g x^3$ の値は
    $ (5.0 times 10^10 times (1.44 times 10^(-11))^3) / (4.14 times 10^(-21)) approx 0.036 $
    で、1よりずっと小さいので、$ee^(beta g x^3) approx 1 + beta g x^3$ が使えます。
    #kotae[$chevron.l x chevron.r approx 1.6 times 10^(-12)$~m、伸びの割合は 1 K あたり約 $2.1 times 10^(-5)$。\ ゆれの幅のところで $beta g x^3 approx 0.036$ と小さく、近似は使える。]

    #strong[(3)]　$g$ を $-g$ に替えた谷では、$x$ でのエネルギーが、もとの谷の $-x$ でのエネルギーと同じです。左右に裏返しただけなので、どのエネルギーがどんな確率で現れるかは、変わりません。したがって、平均のエネルギーは、$g$ でも $-g$ でも同じです。

    $chevron.l U chevron.r$ を $g$ で展開したとき、$g$ の1次の項があれば、$g$ の符号を替えると、その項の符号も変わってしまいます。$chevron.l U chevron.r$ は変わらないはずなので、1次の項は0です。残るのは $g = 0$ の値で、等分配則から
    $ chevron.l U chevron.r = 1 / 2 k_upright(B) T $
    です。これに対して、平均の位置 $chevron.l x chevron.r$ は、裏返すと符号が変わる量です。だから $g$ の1次から現れました。
    #kotae[裏返しても $chevron.l U chevron.r$ は変わらないので、$g$ の1次の項は0。1次までで $chevron.l U chevron.r = k_upright(B) T \/ 2$。]

    #strong[(4)]　$g = 0$ の谷 $U = K x^2 \/ 2$ は左右対称です。$K$ が小さくなると、谷はゆるくなり、ゆれの幅 $sqrt(k_upright(B) T \/ K)$ は大きくなります。けれども、右へずれる確率と左へずれる確率は、いつも同じです。平均の位置は $chevron.l x chevron.r = 0$ のままで、間隔の平均は少しものびません。

    伸びるために要るのは、谷の左右のちがいです。原子は、近づきすぎると強く押し返され、離れるときは、それより弱い力で引きもどされます。温度が上がって大きくゆれるほど、ゆるい側に長くいるので、平均の位置が広がる側へずれます（図1）。
    #zu([1], fig-valley, [問題の数値での谷（青）と、左右対称な谷（破線）。橙の横線は、そのエネルギーで動ける範囲、赤い点はその真ん中。エネルギーが高いほど、真ん中は広がる側へずれる。])
    #kotae[左右対称な谷では、どんなにゆるくても平均の位置は動かない。伸びるのは、広がる側のほうがゆるい（$g > 0$）から。]
  ]
  #verify(
    unit: [$g x^3$ が J なので、$g$ は J/m³、つまり N/m² です。$g k_upright(B) T \/ K^2$ は $("N/m"^2 times "N·m") \/ ("N/m")^2 = "m"$ で、長さになります。],
    limit: [$g -> 0$ でも $T -> 0$ でも、$chevron.l x chevron.r -> 0$ です。左右対称な谷や、ゆれのない固体は、つり合いの間隔のままです。],
    number: [(2) の数で、近似をせずに谷のまわり（ゆれの幅の6倍まで）を数値で積分すると、$chevron.l x chevron.r approx 1.66 times 10^(-12)$~m です。1次の近似の $1.55 times 10^(-12)$~m との差は、7% ほどです。],
  )
  #pitfall[
    #slip([谷の底（$upright(d) U \/ upright(d) x = 0$）は $x = 0$ のままなので、平均の位置も動かないとする], [温度のある系は、底に止まっていません。平均は、谷全体の確率で決まります。], [伸びの割合が0になり、温めると伸びるという、ふつうの経験と合いません。])
    #slip([$chevron.l x^4 chevron.r_0$ を、$chevron.l x^2 chevron.r_0$ の2乗、$(k_upright(B) T \/ K)^2$ とする], [2乗の平均と、平均の2乗は違います。4乗すると、大きなゆれが平均を強く左右します。], [$chevron.l x chevron.r$ が3分の1の $5.2 times 10^(-13)$~m になります。(2) の数値積分の値と、大きくくい違います。])
    #slip([$ee^(-beta U)$ の $g$ の項の符号をまちがえ、$1 - beta g x^3$ とする], [$-beta U = -beta K x^2 \/ 2 + beta g x^3$ です。$U$ の中の負の符号と、肩の負の符号が打ち消し合います。], [温めると縮むことになります。ゆるい側にいる確率のほうが大きいはず、と考えると気づけます。])
  ]
  #further[
    原子の振動の谷が左右対称でないことは、熱の伝わり方にも影響します。固体の中を伝わる振動の波どうしがぶつかり合い、熱がまっすぐには流れなくなるのは、この3次の項のためです（第52巻第7節「格子比熱と熱伝導」）。
  ]
]
