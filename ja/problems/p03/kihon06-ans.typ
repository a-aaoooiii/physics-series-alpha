#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：x = [(3 + v0)e^(−t) − (1 + v0)e^(−3t)]/2 の v0 = 0・−3・−5。曲線は式から描く
#let fig-k06 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.7, 2.7)
  // 横軸の目盛りの文字は、曲線と重ならないように下の端に置く
  for k in (1, 2, 3) {
    line((k * sx, -1.15), (k * sx, 1 * sy), stroke: (paint: c.line, thickness: 0.5pt))
    content((k * sx, -1.22), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  xy-axes(x0: 0, x1: 3, y0: -0.35, y1: 1, sx: sx, sy: sy, yt: (0.5, 1), xl: [$t$], yl: [$x$])
  let sol(v) = t => ((3 + v) * calc.exp(-t) - (1 + v) * calc.exp(-3 * t)) / 2
  fplot(sol(0), 0, 3, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.4pt, dash: "dashed"))
  fplot(sol(-3), 0, 3, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.6pt))
  fplot(sol(-5), 0, 3, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.4pt, dash: "dash-dotted"))
  let (t1, t2) = (calc.ln(2) / 2, calc.ln(6) / 2)
  circle((t1 * sx, 0), radius: 0.06, fill: c.blue, stroke: none)
  circle((t2 * sx, sol(-5)(t2) * sy), radius: 0.06, fill: c.blue, stroke: none)
  content((t2 * sx - 0.08, sol(-5)(t2) * sy - 0.06), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$(0.90, -0.27)$])
  content((t1 * sx - 0.1, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.blue)[0.35])
  content((0.95 * sx, 0.6 * sy), anchor: "south-west", lab(fill: c.green)[$v_0 = 0$])
  content((0.42 * sx, 0.31 * sy), anchor: "south-west", lab(fill: c.orange)[$v_0 = -3$])
  content((1.75 * sx, -0.19 * sy), anchor: "north-west", lab(fill: c.blue)[$v_0 = -5$])
})

#solution([6], level: "kihon", title: [戻り方は、初速で決まる], aim: [一般解の2つの定数が初速でどう変わるかを読み、残る項とその符号から、グラフの形を言い当てること。], fuda: "3-6, 3-8", back: [第6節の特性方程式と一般解、第8節の過減衰])[
  #plan[特性方程式から2つの指数関数を求め、初期条件で定数を $v_0$ の式にします。0を横切るかどうかは、$x = 0$ を $upright(e)^(2 t)$ についての式に直し、$t > 0$ では $upright(e)^(2 t) > 1$ であることと比べます。長い時間のあとの様子は、ゆっくり減る $upright(e)^(-t)$ の項の係数で決まります。]
  #solve[
    #strong[(1)]　$x = upright(e)^(lambda t)$ を入れると、特性方程式は $lambda^2 + 4 lambda + 3 = (lambda + 1)(lambda + 3) = 0$ です。解が $-1$ と $-3$ の、異なる2つの負の実数なので、過減衰です。一般解は
    $ x = C_1 upright(e)^(-t) + C_2 upright(e)^(-3 t), quad x' = -C_1 upright(e)^(-t) - 3 C_2 upright(e)^(-3 t) $
    です。$t = 0$ とおくと、初期条件から
    $ C_1 + C_2 = 1, quad -C_1 - 3 C_2 = v_0 $
    です。2つの式を足すと $-2 C_2 = 1 + v_0$ なので $C_2 = -(1 + v_0) \/ 2$、$C_1 = 1 - C_2 = (3 + v_0) \/ 2$ と決まります。
    #kotae[特性方程式の解は $-1$ と $-3$ で、過減衰。\ $x = [(3 + v_0) upright(e)^(-t) - (1 + v_0) upright(e)^(-3 t)] \/ 2$。]

    #strong[(2)]　$v_0$ の値を入れると、順に次のようになります。
    $ x = (3 upright(e)^(-t) - upright(e)^(-3 t)) / 2, quad x = upright(e)^(-3 t), quad x = -upright(e)^(-t) + 2 upright(e)^(-3 t) $
    $v_0 = -5$ の解で $x = 0$ とおき、両辺に $upright(e)^(3 t)$ をかけると $upright(e)^(2 t) = 2$ です。両辺の対数をとると、$t = (ln 2) \/ 2 approx 0.35$ です。

    いちばん小さくなるのは、導関数が0になるときです。
    $ x' = upright(e)^(-t) - 6 upright(e)^(-3 t) = 0 quad "より" quad upright(e)^(2 t) = 6, quad t = (ln 6) / 2 = (0.693 + 1.099) / 2 approx 0.90 $
    このとき $upright(e)^(-t) = 1 \/ sqrt(6)$ で、これを3乗すると $upright(e)^(-3 t) = 1 \/ (6 sqrt(6))$ です。したがって、いちばん小さい値は
    $ x = -1 / sqrt(6) + 2 / (6 sqrt(6)) = -2 / (3 sqrt(6)) = -sqrt(6) / 9 approx -0.27 $
    です。そのあとは、負の側から0に近づきます（図1）。
    #kotae[グラフは図1。$v_0 = -5$ は $t approx 0.35$ で0を横切り、$t approx 0.90$ で最小の $-0.27$（cm）。]

    #strong[(3)]　$x = 0$ とおき、両辺に $2 upright(e)^(3 t)$ をかけると
    $ (3 + v_0) upright(e)^(2 t) = 1 + v_0 $
    です。$t > 0$ では $upright(e)^(2 t) > 1$ なので、$upright(e)^(2 t)$ が1より大きい値になるかどうかを、$v_0$ で分けて調べます。
    - $v_0 > -3$ のとき：$3 + v_0 > 0$ なので $upright(e)^(2 t) = (1 + v_0) \/ (3 + v_0)$ です。分子は分母より2だけ小さいので、この値は1より小さく、横切りません。
    - $v_0 = -3$ のとき：左辺は0、右辺は $-2$ で、等しくなることはありません。
    - $v_0 < -3$ のとき：分子も分母も負で、絶対値は分子のほうが2だけ大きくなります。値は1より大きく、横切る時刻がちょうど1つあります。

    長い時間のあとに残るのは、ゆっくり減る $upright(e)^(-t)$ の項で、その係数は $(3 + v_0) \/ 2$ です。$v_0 = -3$ のときだけ、この係数が0になり、$upright(e)^(-3 t)$ の速さで戻ります。$v_0 > -3$ なら正の側から、$v_0 < -3$ なら0を横切って負の側から、どちらも $upright(e)^(-t)$ の速さで、ゆっくり0に近づきます。
    #kotae[横切るのは $v_0 < -3$ のときだけで、1回。\ $v_0 = -3$ では遅い $upright(e)^(-t)$ の項がちょうど消えて、$upright(e)^(-3 t)$ で速く戻る。]
  ]
  #zu([1], fig-k06, [初速を変えたときの戻り方。$v_0 = 0$（緑の破線）はゆっくり戻り、$v_0 = -5$（青の一点鎖線）は1回だけ行き過ぎる。境目の $v_0 = -3$（橙）は、行き過ぎずに、いちばん速く0に近づく。])
  #verify(
    limit: [$v_0 = -1$ では $upright(e)^(-3 t)$ の係数のほうが0になり、$x = upright(e)^(-t)$ だけが残ります。$x'(0) = -1$ で、はじめの条件と合います。],
    number: [$v_0 = -5$ の解で $t = 1$ とすると、$-0.368 + 2 times 0.050 = -0.27$ で負です。$t = 0$ では $-1 + 2 = 1$ と正なので、あいだで0を横切っています。],
  )
  #pitfall[
    #slip([「過減衰だから、どんな初速でも0を横切らない」と答える], [「振動しない」のは、何度も行き来しないという意味です。つり合いの位置へ向けて強く押し出せば、1回は行き過ぎます。], [上の数値の確かめのように、$v_0 = -5$ の式に $t = 1$ を入れると負になります。])
    #slip([$x'(0)$ の式で符号を落とし、$C_1 + 3 C_2 = v_0$ とする], [$upright(e)^(-t)$、$upright(e)^(-3 t)$ の微分では、$-1$、$-3$ が前に出ます。], [$v_0 = 0$ では正しい答えと同じになるので、気づけません。$v_0 = -3$ を入れると $x = 3 upright(e)^(-t) - 2 upright(e)^(-3 t)$ となり、$x'(0)$ が $+3$ になるので気づけます。])
  ]
  #further[$x'' + gamma x' + 3 x = 0$ の抵抗を弱めて臨界減衰にすると、$gamma = 2 sqrt(3)$ で、戻る速さは $upright(e)^(-sqrt(3) t)$ の程度です。$v_0 = -3$ の過減衰は、それより速く戻ります。ただし、初速が $-3$ から少しでもずれると、遅い $upright(e)^(-t)$ の項が残ります。静かに離した場合のように、初速をねらって選ばないなら、行き過ぎずに最も速く止まるのは、やはり臨界減衰です。]
]
