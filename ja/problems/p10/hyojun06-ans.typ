#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：時間の割合の分布 ρ(x)（青）と、一定の速さで往復する点の 1/(2A)（橙の破線）
#let fig-rho = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 2.6
  let sy = 1.35 // 1/A あたり
  let r(u) = 1 / (calc.pi * calc.sqrt(1 - u * u))
  // |x| < A/2 の面積
  let pts = range(41).map(i => { let u = -0.5 + i / 40; (u * sx, sy * r(u)) })
  line((-0.5 * sx, 0), ..pts, (0.5 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  line((-1.45 * sx, 0), (1.55 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.08), (0, 2.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.55 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$rho(x)$])
  for s in (-1, 1) { line((s * sx, 0), (s * sx, 2.6), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted")) }
  curve(u => (u * sx, sy * r(u)), -0.985, 0.985, n: 300, stroke: (paint: c.blue, thickness: 1.3pt))
  line((-1.4 * sx, 0), (-sx, 0), stroke: (paint: c.blue, thickness: 1.3pt))
  line((sx, 0), (1.4 * sx, 0), stroke: (paint: c.blue, thickness: 1.3pt))
  line((-sx, 0.5 * sy), (sx, 0.5 * sy), stroke: (paint: c.orange, thickness: 0.9pt, dash: "dashed"))
  content((0.09, 0.5 * sy + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$1 \/ (2 A)$])
  content((0.25 * sx, 0.2), anchor: "center", lab(size: 8pt, fill: c.blue)[割合 $1 \/ 3$])
  for (u, t) in ((-1, [$-A$]), (-0.5, [$-A \/ 2$]), (0, [$0$]), (0.5, [$A \/ 2$]), (1, [$A$])) {
    line((u * sx, -0.05), (u * sx, 0.05), stroke: st)
    content((u * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

#solution([6], level: "hyojun", title: [往復する物体は、どこに長くいるか], aim: [デルタ関数を「その場所にいた時間を数える道具」として使うこと。変数変換の式の $1 \/ abs(g')$ が、速さの逆数として現れることを読むこと。], fuda: "10-8", back: [第8節のデルタ関数の定義と、デルタ関数の変数変換])[
  #plan[
    デルタ関数を細い四角い山に戻すと、(1) の積分は「光の点が $x$ のすぐ近くにいた時間」を数えています。(2) では、$x$ を1つ決めて、デルタ関数の中身を時刻 $t$ の関数とみます。中身が0になる時刻（光の点が $x$ を通る時刻）が1周期に何回あるかと、そのときの傾きを調べれば、変数変換の式が使えます。
  ]
  #solve[
    #strong[(1)]　デルタ関数を、幅 $w$、高さ $1 \/ w$ の四角い山に置きかえます。$x$ を1つ決めると、この山の値は、光の点が $x$ から $w \/ 2$ 以内にいる時刻だけ $1 \/ w$ で、ほかの時刻では0です。したがって
    $ 1 / T integral_0^T ("四角い山") dif t = 1 / w times (x "を中心とする幅" w "の範囲にいる時間") / T $
    です。右辺は、幅 $w$ の範囲にいる時間の割合を、幅 $w$ で割ったものです。$rho(x) dif x$ は、幅 $dif x$ の範囲にいる時間の割合だったので、$w -> 0$ の極限で、右辺は $rho(x)$ になります。
    #kotae[四角い山なら、積分は「幅 $w$ の範囲にいる時間の割合を $w$ で割ったもの」。$w -> 0$ で $rho(x)$。]

    #strong[(2)]　$x$ を1つ決めて、デルタ関数の中身を $t$ の関数 $g(t) = x - A cos omega t$ とみます。

    $|x| > A$ なら、$g(t)$ は0になりません。光の点が来ないところなので、$rho(x) = 0$ です。

    $|x| < A$ なら、$cos omega t = x \/ A$ となる時刻は、1周期に2回あります（右へ動くときと、左へ動くときに1回ずつ通ります）。その時刻での傾きの大きさは、$g'(t) = A omega sin omega t$ から
    $ |g'(t)| = A omega sqrt(1 - cos^2 omega t) = omega sqrt(A^2 - x^2) $
    で、2回とも同じです。これは、光の点が $x$ を通る速さです。デルタ関数の変数変換の式から、中身が0になる時刻を $t_1$、$t_2$ として
    $ delta(x - A cos omega t) = (delta(t - t_1) + delta(t - t_2)) / (omega sqrt(A^2 - x^2)) $
    です。$t$ で1周期積分すると、分子の2つのデルタ関数から1ずつ出て、2になります。$T = 2 pi \/ omega$ なので
    $ rho(x) = 1 / T times 2 / (omega sqrt(A^2 - x^2)) = 1 / (pi sqrt(A^2 - x^2)) $
    です。グラフは図2です。まん中で最も小さく $1 \/ (pi A)$ で、両端に近づくと限りなく大きくなります。
    #kotae[$|x| < A$ で $rho(x) = 1 \/ (pi sqrt(A^2 - x^2))$、$|x| > A$ で0。]

    #zu([2], fig-rho, [時間の割合の分布 $rho(x)$（青）。速く通りすぎるまん中では小さく、速さが0になる両端で大きい。橙の破線は、同じ範囲を一定の速さで往復する点の場合。どちらも、下の面積は1。])

    #strong[(3)]　$x = A sin theta$ と置換すると、$dif x = A cos theta dif theta$、$sqrt(A^2 - x^2) = A cos theta$ で、$theta$ は $-pi \/ 2$ から $pi \/ 2$ まで動きます。
    $ integral_(-A)^A (dif x) / (pi sqrt(A^2 - x^2)) = 1 / pi integral_(-pi \/ 2)^(pi \/ 2) dif theta = 1 $
    同じ置換で、$x^2$ の平均を $rho(x)$ を使って求めます。
    $ integral_(-A)^A x^2 rho(x) dif x = A^2 / pi integral_(-pi \/ 2)^(pi \/ 2) sin^2 theta dif theta = A^2 / pi times pi / 2 = A^2 / 2 $
    時刻の平均で求めると、$cos^2 omega t = (1 + cos 2 omega t) \/ 2$ で、$cos 2 omega t$ の1周期の平均は0なので
    $ 1 / T integral_0^T A^2 cos^2 omega t dif t = A^2 / 2 $
    で、一致します。時刻の順に見て平均しても、場所ごとにいた時間の重みをつけて平均しても、同じ値になります。
    #kotae[$integral rho dif x = 1$。$x^2$ の平均は、どちらの計算でも $A^2 \/ 2$。]

    #strong[(4)]　(3) の置換で、$x = plus.minus A \/ 2$ は $theta = plus.minus pi \/ 6$ にあたるので
    $ integral_(-A \/ 2)^(A \/ 2) rho(x) dif x = 1 / pi (pi / 6 + pi / 6) = 1 / 3 $
    です。一定の速さなら、いる時間は長さに比例するので、割合は $A \/ (2 A) = 1 \/ 2$ です。

    次に、右端から長さ $A \/ 100$ までの範囲を考えます。光の点が $x > 0.99 A$ にいるのは、$cos omega t > 0.99$ のとき、つまり $omega t$ が0のまわりの $-theta_0$ から $theta_0$ までのときです。$cos theta_0 = 0.99$ から $1 - theta_0^2 \/ 2 approx 0.99$ で、$theta_0 approx sqrt(0.02) approx 0.141$ です。1周期の $2 pi$ のうちの $2 theta_0$ なので、割合は $theta_0 \/ pi approx 0.045$ です。左端も同じなので、合わせて約 0.090、つまり9%です。一定の速さの場合は、長さの割合で $2 times (A \/ 100) \/ (2 A) = 1 \/ 100$ です。往復する光の点は、この範囲に9倍も長くいます。

    右端から長さ $d$ までの範囲で同じ計算をすると、$theta_0 approx sqrt(2 d \/ A)$ なので、いる時間の割合は $sqrt(d)$ に比例して、$d -> 0$ で0に近づきます。$rho(x)$ は端で限りなく大きくなりますが、そうなる範囲の幅がそれより速くせまくなるので、面積は有限です。割合を表すのは $rho$ の高さではなく、グラフの下の面積です。面積の合計は、(3) のとおり1です。
    #kotae[$|x| < A \/ 2$ に $1 \/ 3$、両端の範囲に約9%（一定の速さなら $1 \/ 2$ と1%）。\ 割合は $rho$ の下の面積で、端の近くの面積は、幅とともに0に近づくから。]
  ]
  #verify(
    unit: [$rho(x)$ は $1 \/ (pi sqrt(A^2 - x^2))$ なので、単位は 1/m です。$dif x$（m）をかけると、単位のない割合になります。],
    limit: [端までの範囲 $|x| < A$ を同じ式で計算すると、$theta$ は $plus.minus pi \/ 2$ なので、割合は1です。せまい範囲 $|x| < d$ では、$rho(0) times 2 d = 2 d \/ (pi A)$ に近づきます。まん中の速さ $A omega$ で $2 d$ を進む時間 $2 d \/ (A omega)$ の、1周期に2回分を、$T$ で割った値と同じです。],
    number: [図1の13の点は、半周期を12等分した時刻の位置です。$cos 60 degree = 1 \/ 2$、$cos 120 degree = -1 \/ 2$ なので、まん中の $|x| < A \/ 2$ を通るのは、12の区間のうち4つです。$4 \/ 12 = 1 \/ 3$ で、(4) と合います。],
  )
  #pitfall[
    #slip([(2) で、中身が0になる時刻を1つだけ数えて、$rho(x) = 1 \/ (2 pi sqrt(A^2 - x^2))$ とする。], [1周期のあいだに、光の点は同じ $x$ を、右向きと左向きに1回ずつ通ります。], [$-A$ から $A$ まで積分すると $1 \/ 2$ になり、割合の合計が1になりません。])
    #slip([$delta(x - A cos omega t)$ を $t$ で積分するとき、中身の傾き $|g'(t)|$ で割るのを忘れる。], [積分の変数は $t$ なので、中身の $x - A cos omega t$ とは変わる速さが違います。その分を直すのが $1 \/ abs(g')$ です。], [答えが、$x$ によらない $2 \/ T$ になります。単位が 1/s で、1/m になりません。])
  ]
  #further[
    「いる時間の割合の分布」は、量子力学の粒子が、どこに見つかりやすいかを表す量とよく似ています。量子力学では、波のような関数の大きさの2乗がその役をします。それは、第38巻第2節「確率解釈」で扱います。
  ]
]
