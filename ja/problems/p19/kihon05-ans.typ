#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：半径 R の円（灰の破線）と、内接（青）・外接（橙）の正六角形。右の辺で、垂線と両端への線・角 π/N を示す
#let fig-k05a(ins) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.45
  let n = 6
  let ap = calc.pi / n
  let rv = if ins { R } else { R / calc.cos(ap) }
  let col = if ins { c.blue } else { c.orange }
  let pts = range(n).map(k => (rv * calc.cos(-ap + 2 * ap * k), rv * calc.sin(-ap + 2 * ap * k)))
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line(..pts, close: true, stroke: (paint: col, thickness: 1.4pt))
  let sd = rv * calc.cos(ap)
  let v1 = (sd, -rv * calc.sin(ap))
  let v2 = (sd, rv * calc.sin(ap))
  line((0, 0), v1, stroke: (paint: c.ink, thickness: 0.5pt))
  line((0, 0), v2, stroke: (paint: c.ink, thickness: 0.5pt))
  line((0, 0), (sd, 0), stroke: (paint: c.ink, thickness: 0.8pt))
  line((sd - 0.12, 0), (sd - 0.12, 0.12), (sd, 0.12), stroke: (paint: c.ink, thickness: 0.5pt))
  arc((0, 0), start: 0deg, stop: 30deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.5pt))
  content((0.54, 0.15), anchor: "west", lab(size: 8pt)[$pi \/ N$])
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
  if ins {
    content((0.62, -0.42), anchor: "north", lab(size: 8pt)[$R$])
    content((sd + 0.35, 0), anchor: "west", lab(size: 8pt)[$s = R cos (pi \/ N)$])
  } else {
    content((sd + 0.12, 0), anchor: "west", lab(size: 8pt)[$s = R$])
  }
})

#solution([5], level: "kihon", title: [正多角形ではさむ、円電流の磁場], aim: [線分の磁場の式を、中心から見た距離と角に合わせて使うこと。導線の各部分が作る磁場を比べて、積分をせずに大小を決めること。], fuda: "19-4, 19-5", back: [第4節のビオ-サバールの法則と線分の磁場、第5節の円電流の中心の磁場])[
  #plan[$N$ 個の辺は、中心から見てどれも同じ形で、つくる磁場の向きもそろうので、1辺の値を $N$ 倍します。内接と外接で違うのは、辺までの距離 $s$ だけです。大小の理由は、中心から同じ角の幅に見える部分どうしを比べると、距離だけの話になります。]
  #solve[
    #strong[(1)]　1つの辺の両端と中心を結ぶと、中心の角が $2 pi \/ N$ の二等辺三角形ができます。中心から辺におろした垂線は、この角を2等分するので、$alpha_1 = -pi \/ N$、$alpha_2 = pi \/ N$ です（図1）。したがって、1辺が作る磁場は
    $ (mu_0 I) / (4 pi s) times 2 sin pi / N = (mu_0 I) / (2 pi s) sin pi / N $
    です。どの辺が作る磁場も、多角形の面に垂直な同じ向きなので、全体は $N$ 倍です。

    内接のときは、頂点までの距離が $R$ なので、辺までの距離は $s = R cos (pi \/ N)$ です。$sin$ を $cos$ で割って $tan$ になります。
    $ B_"内" = (mu_0 N I) / (2 pi R cos (pi \/ N)) sin pi / N = (mu_0 N I) / (2 pi R) tan pi / N $
    外接のときは、辺が円に接するので、$s = R$ をそのまま入れます。
    $ B_"外" = (mu_0 N I) / (2 pi R) sin pi / N $
    #kotae[1辺の両端の角は $plus.minus pi \/ N$。内接は $s = R cos (pi \/ N)$、外接は $s = R$ を入れて $N$ 倍すると、問題文の式になる。]

    #strong[(2)]　$B_"円" = mu_0 I \/ (2 R)$ で割ると、係数は $N \/ pi = 1 \/ x$ になります。
    $ B_"内" / B_"円" = (tan x) / x, quad B_"外" / B_"円" = (sin x) / x $
    $N = 6$ では $x = pi \/ 6$、$tan x = 1 \/ sqrt(3)$、$sin x = 1 \/ 2$ なので
    $ B_"内" / B_"円" = 6 / (sqrt(3) pi) approx 1.10, quad B_"外" / B_"円" = 3 / pi approx 0.955 $
    です。円電流の値1が、あいだにはさまれています。
    #kotae[$(tan x) \/ x$ と $(sin x) \/ x$。$N = 6$ で約 1.10 倍と約 0.955 倍。]

    #strong[(3)]　導線の小さな部分の長さを $dif l'$、その向きと、中心へ向かう向きのなす角を $chi$ とします。ビオ-サバールの法則から、この部分が作る磁場の大きさは $(mu_0 I \/ (4 pi)) dif l' sin chi \/ ell^2$ です。

    $dif l' sin chi$ は、小さな部分の、視線に垂直な成分です。中心から角 $dif alpha$ の幅に見えるとき、これは距離 $ell$ の円弧の長さ $ell dif alpha$ に等しいので
    $ (mu_0 I) / (4 pi) (ell dif alpha) / ell^2 = (mu_0 I) / (4 pi) (dif alpha) / ell $
    です。同じ角の幅に見える部分どうしなら、傾きによらず、中心に近いほどその部分が作る磁場が大きくなります。

    内接多角形の導線は、頂点のほかは円の内側にあって $ell < R$ なので、どの角の幅でも、その部分が作る磁場は円電流より大きくなります。外接多角形の導線は、接点のほかは円の外側にあって $ell > R$ なので、その部分が作る磁場は小さくなります。どれも中心のまわりの角を1周ぶん足すので、合計でも $B_"外" < B_"円" < B_"内"$ です。
    #kotae[その部分が作る磁場は $(mu_0 I \/ (4 pi)) dif alpha \/ ell$ で、中心に近いほど大きい。\ 内接は円の内側、外接は円の外側にあるので、$B_"外" < B_"円" < B_"内"$。]

    #strong[(4)]　ずれの割合は $(tan x) \/ x - 1 approx x^2 \/ 3$ です。これが 0.01 以下になる条件に $x = pi \/ N$ を入れます。
    $ pi^2 / (3 N^2) <= 0.01 quad "より" quad N^2 >= pi^2 / 0.03 approx 329 $
    $18^2 = 324$ では足りず、$19^2 = 361$ なら満たすので、$N >= 19$ です。
    #kotae[およそ $N >= 19$（正19角形か、それより細かく）。]
  ]
  #zu([1], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
      fig-k05a(true), fig-k05a(false),
      [(a) 内接], [(b) 外接],
    )
  }, [半径 $R$ の円（破線）と、正 $N$ 角形（図は $N = 6$）。中心から辺までの距離 $s$ は、内接では $R cos (pi \/ N)$、外接では $R$。])
  #verify(
    limit: [$N$ を大きくすると $x -> 0$ で、$(tan x) \/ x$ も $(sin x) \/ x$ も1に近づきます。どちらの多角形も、円電流の $mu_0 I \/ (2 R)$ に両側から近づきます。],
    number: [$N = 4$ の内接では $B_"内" = 2 mu_0 I \/ (pi R)$ です。正方形の1辺を $a$ とすると $R = a \/ sqrt(2)$ なので、$2 sqrt(2) mu_0 I \/ (pi a)$ となり、本編で求めた正方形の中心の磁場と一致します。],
  )
  #pitfall[
    #slip([外接でも、頂点までの距離を $R$ として $s = R cos (pi \/ N)$ とする], [外接では、円に接しているのが辺なので、$R$ は辺までの距離です。頂点は円の外にあります。], [$B_"外"$ が $B_"内"$ と同じ式になり、$N = 6$ でどちらも 1.10 倍です。円の値をはさめません。])
    #slip([両端の角を、中心の角の全体 $plus.minus 2 pi \/ N$ とする], [垂線は三角形の頂角 $2 pi \/ N$ を2等分するので、片側の角は $pi \/ N$ です。], [内接では、辺までの距離も $R cos (2 pi \/ N)$ となるので、比が $(N \/ pi) tan (2 pi \/ N)$ になり、$N = 6$ で約 3.3 倍、$N = 4$ では無限大です。])
  ]
  #further[内接の値を1、外接の値を2の割合でまぜて平均すると、もっと速く円に近づきます。$(sin x) \/ x approx 1 - x^2 \/ 6$ なので、$x^2$ の項が打ち消し合うからです。$N = 6$ でも $(1.103 + 2 times 0.955) \/ 3 approx 1.004$ で、ずれは約 0.4% です。]
]
