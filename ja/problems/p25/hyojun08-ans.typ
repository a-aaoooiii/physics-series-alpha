#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let xm(p, col) = {
  import cetz.draw: *
  let d = 0.085
  line((p.at(0) - d, p.at(1) - d), (p.at(0) + d, p.at(1) + d), stroke: (paint: col, thickness: 1.4pt))
  line((p.at(0) - d, p.at(1) + d), (p.at(0) + d, p.at(1) - d), stroke: (paint: col, thickness: 1.4pt))
}

// 図1：3つの極と、t > 0 で閉じる半円
#let fig-three = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-R - 0.4, 0), (R + 0.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -R - 0.15), (0, 0.75), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((R + 0.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Re") omega$])
  content((0, 0.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$op("Im") omega$])
  line((-R, 0), (R, 0), stroke: (paint: c.ink, thickness: 1.5pt))
  arr((-1.3, 0), (-0.8, 0), color: c.ink, w: 1.5pt, s: 0.55)
  arc((R, 0), start: 0deg, stop: -180deg, radius: R, stroke: (paint: c.blue, thickness: 1.1pt, dash: "dashed"))
  arr((0.2, -R), (-0.2, -R), color: c.blue, w: 1.1pt, s: 0.55)
  xm((1.35, -0.95), c.red)
  xm((-1.35, -0.95), c.red)
  xm((0.6, -0.17), c.orange)
  content((1.35, -1.12), anchor: "north", lab(size: 8.5pt, fill: c.red)[$omega_+$])
  content((-1.35, -1.12), anchor: "north", lab(size: 8.5pt, fill: c.red)[$omega_-$])
  content((0.78, 0.36), anchor: "west", lab(size: 8.5pt, fill: c.orange)[力の極 $Omega - ii epsilon$])
  line((0.62, -0.05), (0.75, 0.3), stroke: (paint: c.orange, thickness: 0.5pt))
  content((0.12, -1.45), anchor: "west", lab(size: 8pt, fill: c.red)[系の極])
  content((R * 0.75, -R * 0.75), anchor: "north-west", lab(size: 8.5pt, fill: c.blue)[$t > 0$：下で閉じる（時計回り）])
})

// 図2：x(t)/(F0/(m ω0²))。ω0 = 10、γ = 12（青）と、γ = 2（灰の破線）
#let fig-step = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (5.2, 1.45)
  let st = (paint: c.sub, thickness: 0.5pt)
  let resp(t, g) = {
    let w = calc.sqrt(100 - g * g / 4)
    1 - calc.exp(-g * t / 2) * (calc.cos(w * t * 1rad) + g / (2 * w) * calc.sin(w * t * 1rad))
  }
  line((-0.6, 0), (1.62 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 2.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.62 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 2.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x \/ (F_0 \/ m omega_0^2)$])
  line((0, sy), (1.55 * sx, sy), stroke: (paint: c.line, thickness: 0.8pt, dash: "dashed"))
  curve(t => (t * sx, resp(t, 2) * sy), 0, 1.55, n: 200, stroke: (paint: c.sub, thickness: 0.9pt, dash: "densely-dashed"))
  line((-0.6, 0), (0, 0), stroke: (paint: c.blue, thickness: 1.5pt))
  curve(t => (t * sx, resp(t, 12) * sy), 0, 1.55, n: 160, stroke: (paint: c.blue, thickness: 1.5pt))
  let tp = calc.pi / 8
  line((tp * sx, 0), (tp * sx, resp(tp, 12) * sy), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dotted"))
  circle((tp * sx, resp(tp, 12) * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((tp * sx, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[$pi \/ omega_1 approx 0.39$])
  for (k, t) in ((1, [$1$]), (1.5, [$1.5$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (k, t) in ((1, [$1$]), (2, [$2$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((0.52 * sx, 1.62 * sy), (0.36 * sx, 1.68 * sy), stroke: (paint: c.sub, thickness: 0.5pt))
  content((0.53 * sx, 1.6 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$gamma = 2 space "s"^(-1)$（減衰が弱いとき）])
  line((0.47 * sx, 0.3 * sy), (0.44 * sx, 1.05 * sy), stroke: (paint: c.blue, thickness: 0.5pt))
  content((0.475 * sx, 0.24 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$gamma = 12 space "s"^(-1)$（1.09 倍まで）])
})

#solution([8], level: "hyojun", title: [急にかけた力：力の極と、系の極], aim: [力の変換と応答関数の両方の極を留数で拾い、それぞれの極が、続く振動と消える振動のどちらを受け持つかを読むこと。], fuda: "25-11, 25-12", back: [第11節の半円を足して閉じる方法、第12節の減衰振動子の応答関数と、因果律と極の位置])[
  #plan[
    角振動数の世界では、応答は $chi$ と $tilde(F)$ のかけ算です。だから、時間に戻すときには、$chi$ の極と $tilde(F)$ の極の両方で留数を求めます。

    $t < 0$ では上、$t > 0$ では下で閉じます。3つの極の留数を足すと $x(t)$ です。$Omega = 0$ の式は、2つの系の極の項をまとめて作ります。
  ]
  #solve[
    #strong[(1)]　$F(t)$ は $t > 0$ だけで0でないので
    $ tilde(F)(omega) = F_0 integral_0^infinity ee^(ii (omega - Omega + ii epsilon) t) dif t = F_0 [ee^(ii (omega - Omega + ii epsilon) t) / (ii (omega - Omega + ii epsilon))]_0^infinity $
    です。実数の $omega$ では、上の端の大きさは $ee^(-epsilon t)$ で0になります。下の端が残り
    $ tilde(F)(omega) = -F_0 / (ii (omega - Omega + ii epsilon)) = (ii F_0) / (omega - Omega + ii epsilon) $
    です。$1 \/ ii = -ii$ を使いました。力の極は $omega = Omega - ii epsilon$ で、実軸のすぐ下にあります。系の極 $omega_(plus.minus)$ も虚部が $-gamma \/ 2$ なので、3つの極はすべて下半分の平面にあります（図1）。

    $t < 0$ では、上半分の平面で $|ee^(-ii omega t)| <= 1$ なので、上の半円 $|omega| = R$ を足して閉じます。半円の上では $|chi| <= 1 \/ [m (R^2 - gamma R - omega_0^2)]$、$|tilde(F)| <= F_0 \/ (R - |Omega| - epsilon)$ です。長さは $pi R$ なので、半円に沿う積分の絶対値は
    $ (pi R F_0) / (m (R^2 - gamma R - omega_0^2)(R - |Omega| - epsilon)) $
    以下で、$R -> infinity$ で0に近づきます。上半分には極がないので、$x(t) = 0$ です。力をかける前に、振動子は動きません。
    #kotae[$tilde(F)$ の極は実軸のすぐ下の $Omega - ii epsilon$、$chi$ の極は $plus.minus omega_1 - ii gamma \/ 2$。上半分に極がないので、$t < 0$ で $x = 0$。]

    #zu([1], fig-three, [$chi tilde(F)$ の3つの極。橙は力の極、赤は系の極。すべて下半分の平面にあるので、上で閉じる $t < 0$ では $x = 0$、下で閉じる $t > 0$ では3つの極すべての留数を足す。])

    #strong[(2)]　$t > 0$ では下の半円で閉じます。下半分では $|ee^(-ii omega t)| <= 1$ なので、半円に沿う積分は (1) と同じ見積もりで0に近づきます。時計回りなので $-2 pi ii$、それに $dif omega \/ 2 pi$ の $1 \/ 2 pi$ をかけて、留数の和に $-ii$ をかければ $x(t)$ です。積分する関数は
    $ chi tilde(F) ee^(-ii omega t) = -(ii F_0 ee^(-ii omega t)) / (m (omega - omega_+)(omega - omega_-)(omega - Omega + ii epsilon)) $
    で、3つとも1位の極です。それぞれの留数に $-ii$ をかけたものを並べます。
    - 力の極 $Omega - ii epsilon$：$tilde(F)$ の留数は $ii F_0$ で、$epsilon -> 0$ で次のようになります。
      $ -ii dot ii F_0 chi(Omega - ii epsilon) ee^(-ii (Omega - ii epsilon) t) -> F_0 chi(Omega) ee^(-ii Omega t) $
    - 系の極 $omega_+$：$omega_+ - omega_- = 2 omega_1$ なので、$epsilon -> 0$ で次のようになります。
      $ -ii dot (-(ii F_0 ee^(-ii omega_+ t)) / (m dot 2 omega_1 (omega_+ - Omega))) = -(F_0 ee^(-ii omega_+ t)) / (2 m omega_1 (omega_+ - Omega)) $
    - 系の極 $omega_-$：$omega_- - omega_+ = -2 omega_1$ なので、符号が逆になります。
      $ (F_0 ee^(-ii omega_- t)) / (2 m omega_1 (omega_- - Omega)) $
    3つを足すと、問題文の式です。

    力の極の項は、力と同じ角振動数 $Omega$ で、いつまでも同じ振れ幅で続きます。極が（$epsilon -> 0$ で）実軸の上に来るからです。系の極の項は $ee^(-gamma t \/ 2)$ で小さくなり、振動子自身の角振動数 $omega_1$ で揺れます。力をかけ始めたときの乱れが、消えていく分です。
    #kotae[3つの留数の和に $-ii$ をかけると、問題文の式になる。力の極は、角振動数 $Omega$ でずっと続く振動、系の極は、角振動数 $omega_1$ で $ee^(-gamma t \/ 2)$ とともに消える振動を受け持つ。]

    #strong[(3)]　$Omega = 0$ では $chi(0) = 1 \/ (m omega_0^2)$ です。系の極の2つの項を通分します。分母に出る積は
    $ omega_+ omega_- = (-ii gamma / 2)^2 - omega_1^2 = -(gamma^2 / 4 + omega_1^2) = -omega_0^2 $
    なので
    $ -ee^(-ii omega_+ t) / omega_+ + ee^(-ii omega_- t) / omega_- = (-omega_- ee^(-ii omega_+ t) + omega_+ ee^(-ii omega_- t)) / (omega_+ omega_-) = (omega_- ee^(-ii omega_+ t) - omega_+ ee^(-ii omega_- t)) / omega_0^2 $
    です。$ee^(-ii omega_(plus.minus) t) = ee^(-gamma t \/ 2) ee^(minus.plus ii omega_1 t)$ を入れます。分子から $ee^(-gamma t \/ 2)$ をくくり出すと、残りは
    $ (-omega_1 - ii gamma / 2) ee^(-ii omega_1 t) - (omega_1 - ii gamma / 2) ee^(ii omega_1 t) = -omega_1 (ee^(ii omega_1 t) + ee^(-ii omega_1 t)) + (ii gamma) / 2 (ee^(ii omega_1 t) - ee^(-ii omega_1 t)) $
    です。オイラーの公式から、右辺は $-2 omega_1 cos omega_1 t - gamma sin omega_1 t$ です。

    系の極の2つの項には $F_0 \/ (2 m omega_1)$ がかかっていたので、合わせて
    $ F_0 / (2 m omega_1) dot ee^(-gamma t \/ 2) / omega_0^2 (-2 omega_1 cos omega_1 t - gamma sin omega_1 t) = -F_0 / (m omega_0^2) ee^(-gamma t \/ 2) (cos omega_1 t + gamma / (2 omega_1) sin omega_1 t) $
    です。力の極の項 $F_0 \/ (m omega_0^2)$ と足して、問題文の式になります。
    #kotae[$omega_+ omega_- = -omega_0^2$ を使って系の極の2項をまとめ、力の極の項 $F_0 \/ (m omega_0^2)$ に足す。]

    #strong[(4)]　最大になる時刻を探すために、$x(t)$ を微分します。(3) のかっこの中の和を $h(t) = cos omega_1 t + (gamma \/ 2 omega_1) sin omega_1 t$ とおきます。$t$ によるのは $-ee^(-gamma t \/ 2) h$ の部分だけで、その微分は $ee^(-gamma t \/ 2) ((gamma \/ 2) h - dot(h))$ です。計算すると、$cos$ の項は打ち消し合います。
    $ gamma / 2 h - dot(h) = (gamma^2 / (4 omega_1) + omega_1) sin omega_1 t = omega_0^2 / omega_1 sin omega_1 t, quad dot(x) = F_0 / (m omega_1) ee^(-gamma t \/ 2) sin omega_1 t $
    速度は、$0 < omega_1 t < pi$ で正、$omega_1 t = pi$ で0になり、そのあと負になります。最初の最大は $t = pi \/ omega_1$ です。

    そこでは $cos omega_1 t = -1$、$sin omega_1 t = 0$ なので
    $ x(pi / omega_1) = F_0 / (m omega_0^2) (1 + ee^(-pi gamma \/ (2 omega_1))) $
    です。落ち着き先より、$ee^(-pi gamma \/ (2 omega_1))$ の割合だけ行き過ぎます。

    $omega_0 = 10$、$gamma = 12 space "s"^(-1)$ では、$omega_1 = sqrt(100 - 36) = 8 space "s"^(-1)$ です。時刻は $pi \/ 8 approx 0.39$~s で、$pi gamma \/ (2 omega_1) = 3 pi \/ 4$ なので、約 1.09 倍まで行き過ぎます。
    #kotae[$t = pi \/ omega_1$ に、$1 + ee^(-pi gamma \/ (2 omega_1))$ 倍まで行き過ぎる。$omega_0 = 10$、$gamma = 12 space "s"^(-1)$ では、0.39 s に約 1.09 倍。]

    #zu([2], fig-step, [一定の力を急にかけたときの変位（縦軸は、落ち着き先を1とした）。$omega_0 = 10 space "s"^(-1)$。$gamma = 12 space "s"^(-1)$ （青）では、わずかに行き過ぎてから落ち着く。灰色の破線は、減衰が弱い場合。])
  ]
  #verify(
    unit: [$chi$ は（変位）÷（力）で m/N です。$2 m omega_1 (omega_+ - Omega)$ の単位は kg/s² = N/m なので、(2) の3つの項はどれも $F_0$ をかけて m になります。],
    limit: [長い時間のあと、(3) は $F_0 \/ (m omega_0^2)$ に近づきます。ばねの力 $m omega_0^2 x$ が $F_0$ とつり合う位置です。$gamma -> 0$ では $x = (F_0 \/ m omega_0^2)(1 - cos omega_0 t)$ となり、最大で2倍まで行きます。静かに離したおもりが、つり合いの位置を中心に、同じだけ反対側へ行くことと合います。],
    number: [$t = 0$ を (3) に入れると $x = 0$、(4) の速度も0で、止まっていたという条件に合います。(2) の式も $t = 0$ で0です。たとえば $omega_0 = 10$、$gamma = 12$、$Omega = 0$ なら、$chi(0) = 0.01 \/ m$ です。系の極の項は $1 \/ (16 m) times (-1 \/ omega_+ + 1 \/ omega_-)$ で、$omega_(plus.minus) = plus.minus 8 - 6 ii$ を入れると $-0.01 \/ m$ となり、打ち消し合います。],
  )
  #pitfall[
    #slip([$t > 0$ でも $+2 pi ii$ をかける], [下で閉じると、曲線は時計回りです。留数の和には $-2 pi ii$ をかけます。], [$x$ の符号が全部逆になります。$Omega = 0$ で、押した向きと反対の $-F_0 \/ (m omega_0^2)$ に落ち着くので、おかしいと気づけます。])
    #slip([系の極だけを拾い、力の極を落とす], [$ee^(-epsilon t)$ をつけた力の極は、実軸のすぐ下にあり、下で閉じた曲線の中に入ります。], [$Omega = 0$ で、長い時間のあと $x$ が0に近づき、押し続けているのにもとの位置へ戻ることになります。$t = 0$ でも $x = -F_0 \/ (m omega_0^2)$ で、止まっていた条件と合いません。])
  ]
  #further[
    (4) の $dot(x)$ は、瞬間の力への応答 $G(t) = ee^(-gamma t \/ 2) sin(omega_1 t) \/ (m omega_1)$ の $F_0$ 倍です。階段の形の力を微分すると瞬間の力になるので、応答も、微分したものどうしが対応します。$gamma$ を大きくして $2 omega_0$ に近づけると、$omega_1 -> 0$ で行き過ぎの割合は0に近づきます。
  ]
]
