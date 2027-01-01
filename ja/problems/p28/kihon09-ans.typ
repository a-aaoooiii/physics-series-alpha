#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：φ/φ0 の時間変化。青：x = 3.0 m（3/(3 − 0.18t)）、橙の破線：x = −3.0 m（3/(3 + 0.18t)）。t は ns。10 ns で 1 へとぶ
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.27
  let sy = 1.35
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-10.8 * sx, 0), (21.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((21.8 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（ns）])
  line((0, -0.15), (0, 2.85 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 2.92 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$phi \/ phi_0$])
  for k in (-10, 10, 20) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  content((0.12, -0.12), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0$])
  for v in (1, 2.5) { line((-10.5 * sx, v * sy), (20.5 * sx, v * sy), stroke: (paint: c.line, thickness: 0.4pt, dash: "dotted")) }
  line((10 * sx, 0), (10 * sx, 2.6 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  curve(t => (t * sx, 3 / (3 + 0.18 * t) * sy), -10, 10, n: 80, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  curve(t => (t * sx, 3 / (3 - 0.18 * t) * sy), -10, 10, n: 80, stroke: (paint: c.blue, thickness: 1.5pt))
  line((10 * sx, sy), (20 * sx, sy), stroke: (paint: c.blue, thickness: 1.5pt))
  line((10 * sx, sy - 0.05), (20 * sx, sy - 0.05), stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  circle((10 * sx, 2.5 * sy), radius: 0.06, fill: white, stroke: (paint: c.blue, thickness: 1pt))
  circle((10 * sx, 0.625 * sy), radius: 0.06, fill: white, stroke: (paint: c.orange, thickness: 1pt))
  circle((10 * sx, sy - 0.025), radius: 0.06, fill: c.ink, stroke: none)
  content((10 * sx + 0.14, 2.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[2.5])
  content((10 * sx + 0.14, 0.6 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[0.625])
  content((-10 * sx - 0.12, 2.5 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[2.5])
  content((-10 * sx - 0.12, 0.625 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[0.625])
  content((20 * sx + 0.1, sy), anchor: "west", lab(size: 8pt)[1])
  content((7.3 * sx, 1.95 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[$x = 3.0$~m])
  content((-7.3 * sx, 1.95 * sy), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$x = -3.0$~m])
})

#solution([9], level: "kihon", title: [止まったことを、まだ知らない], aim: [ポテンシャルを決めるのが遅れた時刻の位置と速度であることを使い、電荷が止まった知らせが届く前とあとを、グラフの上で分けること。], fuda: "28-9", back: [第9節の遅れた時刻、リエナール-ヴィーヒェルトポテンシャル、運動の向きの直線上のポテンシャル])[
  #plan[P のポテンシャルを決めるのは、遅れた時刻の電荷の位置と速度だけです。時刻0に原点から出た光が P に着く時刻を境にして、遅れた時刻が「まだ動いていたころ」か「止まったあと」かを分けます。止まる前の情報しか届いていない P にとっては、電荷がそのまま動き続けた場合と、何も違いません。]
  #solve[
    #strong[(1)]　時刻0に原点から出た光が P に着くのは
    $ t_1 = (3.0 "m") / c = 10 "ns" $
    です。$t < t_1$ の P に届いているのは、時刻0より前に出た光だけなので、遅れた時刻は負で、電荷は一定の速さで動いていました。そのときの位置と速度は、止まらずに動き続ける電荷とまったく同じです。ポテンシャルは遅れた時刻の位置と速度だけで決まるので、値も同じになり、その時刻に電荷がいたはずの位置 $x = v t$ からの距離を使った
    $ phi = q / (4 pi epsilon_0 (3.0 "m" - v t)) $
    がそのまま成り立ちます。$0 < t < t_1$ では、電荷はもう原点に止まっていますが、P はまだそれを知りません。$t > t_1$ では、遅れた時刻が正で、電荷は原点に止まっています。$R = 3.0$~m、$bold(v) = bold(0)$ なので、$phi = q \/ (4 pi epsilon_0 times 3.0 "m")$ です。
    #kotae[P のポテンシャルは、遅れた時刻の位置と速度だけで決まるから。止まった知らせは $t_1 = 10$~ns に届く。\ それまでは、動き続ける電荷と同じ式が成り立つ。]

    #strong[(2)]　$v = 0.60 c$ なので、電荷は 1 ns に 0.18 m 進みます。$t$ を ns で測った数とすると、$t < 10$ では
    $ phi / phi_0 = 3.0 / (3.0 - 0.18 t) $
    です。$t = -10$ で $3.0 \/ 4.8 = 0.625$、$t = 0$ で1、$t = 10$ の直前で $3.0 \/ 1.2 = 2.5$ です。$t > 10$ では1で一定です（図1の青の実線）。電荷は時刻0に原点で止まったのに、P のポテンシャルは、そのあと 10 ns のあいだ大きくなり続け、2.5倍から1倍へとび下ります。
    #zu([1], fig-k09, [青の実線は $x = 3.0$~m、橙の破線は $x = -3.0$~m の点の $phi \/ phi_0$。どちらも 10 ns に1へとぶ。])
    #kotae[$-10$~ns で 0.625、0 ns で1、10 ns の直前で 2.5、直後で1（図1の青の実線）。]

    #strong[(3)]　(ア)　$t_1$ の直前に P に届いているのは、時刻0の直前に出た光です。電荷はほぼ原点にいて（$R = 3.0$~m）、まだ速さ $0.60 c$ で P へ向かっていました。したがって、次の値になります。
    $ phi / phi_0 = 1 / (1 - v \/ c) = 1 / (1 - 0.60) = 2.5 $

    (イ)　止まらなかったら、電荷は $t = 10$~ns に $x = 0.18 times 10 = 1.8$~m にいたはずです。P までの距離は 1.2 m なので、$phi \/ phi_0 = 3.0 \/ 1.2 = 2.5$ です。
    #kotae[(ア) $1 \/ (1 - 0.60) = 2.5$、(イ) $3.0 \/ (3.0 - 1.8) = 2.5$ で、一致する。]

    #strong[(4)]　$x = -3.0$~m の点も、原点からの距離は 3.0 m なので、知らせが届くのは同じ 10 ns です。それまでは、いたはずの位置 $x = v t$ からの距離 $3.0 "m" + v t$ を使って
    $ phi / phi_0 = 3.0 / (3.0 + 0.18 t) $
    です。電荷が遠ざかっていくので、値は減り続け、直前には $3.0 \/ 4.8 = 0.625$ です。直後は1にとび上がります（図1の橙の破線）。遅れた時刻の式でも、速度が点と反対を向くので $1 \/ (1 + 0.60) = 0.625$ で、同じです。
    #kotae[減り続けて、10 ns の直前に 0.625、直後に1へとび上がる（図1の橙の破線）。]
  ]
  #verify(
    limit: [$v -> 0$ とすると、直前の値 $1 \/ (1 minus.plus v \/ c)$ はどちらの点でも1に近づき、とびが消えます。止まっていた電荷が止まったままなので、何も起こらないはずです。],
    number: [$x = 3.0$~m の点で $t = 0$ の値が1になるのは、この瞬間だけ、いるはずの位置と、止まったあとの位置が、どちらも原点で同じだからです。青と橙の曲線が $t = 0$ で交わることと合います。],
  )
  #pitfall[
    #slip([時刻0に電荷が止まったら、P のポテンシャルもすぐに $phi_0$ で一定になるとする], [P に届いているのは、止まる前の情報だけです。止まった知らせは、光の速さで伝わります。], [$t = 0$ で値はちょうど1なので、とびのないグラフになり、一見つじつまが合います。$t = 5$~ns の遅れた時刻が正か負かを調べると、誤りに気づけます（光が 3.0 m 進むには 10 ns かかるので、負です）。])
    #slip([(3) の (ア) で、係数を忘れて $phi \/ phi_0 = 1$ とする], [遅れた位置は原点でも、電荷は、そのときまだ動いています。点に近づく電荷では、係数 $1 \/ (1 - v \/ c)$ がかかります。], [(イ) の 2.5 と合わず、グラフの $t_1$ のとびも消えてしまいます。])
  ]
  #further[$phi$ がとぶと、電場にも鋭いパルスが出そうですが、$x$ 軸の上では出ません。ベクトルポテンシャル $A_x = v phi \/ c^2$ も同時に0へとび、$c A_x$ のとび $0.60 times 2.5 phi_0 = 1.5 phi_0$ が、$phi$ のとび $1.5 phi_0$ と同じ大きさなので、電場の中で打ち消し合うからです。加速度の向き（ここでは運動の向き）には放射が出ないことと合っています。]
]
