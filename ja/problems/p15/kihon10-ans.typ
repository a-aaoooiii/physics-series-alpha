#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：上は T − T0（A = 1）、矢印は熱の流れ（長さは |j| に比例）。下は ∂T/∂t（DA/σ² を単位にして (x² − 1) e^(−x²/2)）
#let fig-k10a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let L = 3.7
  let sy = 2.3
  let yb = -2.75
  // 区間の色
  rect((-1 * sx, yb - 1.45), (1 * sx, sy + 0.25), fill: c.blue-l, stroke: none)
  for s in (-1, 1) { rect((s * 1 * sx, yb - 1.45), (s * L * sx, sy + 0.25), fill: c.orange-l, stroke: none) }
  // 上
  line((-L * sx, 0), (L * sx + 0.35, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.1), (0, sy + 0.55), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, sy + 0.6), anchor: "south", lab(size: 8pt, fill: c.sub)[$T$])
  content((L * sx + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T_0$])
  fplot(x => calc.exp(-x * x / 2), -L, L, sx: sx, sy: sy, n: 140, stroke: (paint: c.red, thickness: 1.6pt))
  for x in (-1, 1) { circle((x * sx, calc.exp(-0.5) * sy), radius: 0.075, fill: c.ink, stroke: none) }
  // 熱の流れ（横軸のすぐ下に、|j| に比例した長さで）
  for x in (0.35, 1.0, 1.95, 2.9) {
    let m = x * calc.exp(-x * x / 2) * 1.35
    for s in (-1, 1) { arr((s * (x * sx - m / 2), -0.42), (s * (x * sx + m / 2), -0.42), color: c.orange, w: 1.5pt, s: 0.5) }
  }
  for (x, t) in ((-1, [$-sigma$]), (0, [0]), (1, [$sigma$])) { content((x * sx, -0.75), anchor: "north", lab(size: 8pt, fill: c.sub, t)) }
  // 下
  line((-L * sx, yb), (L * sx + 0.35, yb), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((L * sx + 0.4, yb), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  curve(x => (x * sx, yb + (x * x - 1) * calc.exp(-x * x / 2) * 1.2), -L, L, n: 160, stroke: (paint: c.ink, thickness: 1.4pt))
  content((-L * sx + 0.12, yb + 0.95), anchor: "north-west", lab(size: 8pt)[$partial T \/ partial t$])
  let q = calc.sqrt(3)
  for s in (-1, 1) { circle((s * q * sx, yb + 2 * calc.exp(-1.5) * 1.2), radius: 0.06, fill: c.ink, stroke: none) }
  content((q * sx, yb + 0.62), anchor: "south", lab(size: 8pt)[$sqrt(3) sigma$])
  content((-q * sx, yb + 0.62), anchor: "south", lab(size: 8pt)[$-sqrt(3) sigma$])
  content((0, yb + 0.35), lab(fill: c.blue)[冷える])
  for s in (-1, 1) { content((s * 2.4 * sx, yb - 0.6), lab(fill: c.orange)[温まる]) }
})

#solution([10], level: "kihon", title: [温度の山：どこが冷え、どこが温まるか], aim: [温度のグラフの傾きから熱の流れを、曲がり方から温度の変わり方を読み分けること。流れの強さと、流れの変わり方を区別すること。], fuda: "15-8, 15-9", back: [第8節の「2階微分の符号と、両どなりの平均との差」、第9節のフーリエの法則と拡散方程式])[
  #plan[熱の流れは温度の#strong[傾き]（1階微分）で決まり、温度の変わる速さは#strong[曲がり方]（2階微分）で決まります。そこで、$T(x, 0)$ を2回微分して、符号の変わるところを探します。流れがいちばん強いところは、傾きの大きさが最大のところなので、2階微分が0になるところです。]
  #solve[
    #strong[(1)]　$E = ee^(-x^2 \/ (2 sigma^2))$ と書きます。指数を $x$ で微分すると $-x \/ sigma^2$ なので
    $ (partial T) / (partial x) = -(A x) / sigma^2 E $
    です。もう1回、積の微分で微分します。
    $ (partial^2 T) / (partial x^2) = -A / sigma^2 E + (A x^2) / sigma^4 E = (A (x^2 - sigma^2)) / sigma^4 E $

    熱の流れは $j = -kappa partial T \/ partial x = kappa A x E \/ sigma^2$ です。$x > 0$ では正（右向き）、$x < 0$ では負（左向き）で、頂上から両側へ流れ出します。流れがいちばん強いのは、傾き $partial T \/ partial x$ が最大か最小になるところです。そこでは2階微分が0なので、$x = plus.minus sigma$ です。

    温度の変わる速さ $D partial^2 T \/ partial x^2$ の符号は、$x^2 - sigma^2$ の符号と同じです。だから、$|x| < sigma$ では負で温度が下がり、$|x| > sigma$ では正で温度が上がります。
    #kotae[$partial T \/ partial x = -(A x \/ sigma^2) E$、$partial^2 T \/ partial x^2 = A (x^2 - sigma^2) E \/ sigma^4$（$E = ee^(-x^2 \/ (2 sigma^2))$）。\ 流れは頂上から両側へ向かい、$x = plus.minus sigma$ で最強。$|x| < sigma$ で下がり、$|x| > sigma$ で上がる（図1）。]

    #zu([1], fig-k10a, [上の図は、時刻0の温度（赤）と、熱の流れ（橙の矢印。長さは強さに比例）。黒い丸は、流れがいちばん強い $x = plus.minus sigma$。下の図は、同じ瞬間の、温度の変わる速さ。])

    #strong[(2)]　$sigma = 1.0 times 10^(-2)$~m なので、$sigma^2 = 1.0 times 10^(-4) space "m"^2$ です。頂上では、$x = 0$、$E = 1$ を入れて
    $ (partial T) / (partial t) = -(D A) / sigma^2 = -(2.0 times 10^(-5) times 40) / (1.0 times 10^(-4)) = -8.0 "K/s" $
    です。$x = plus.minus sqrt(3) sigma$ では、$x^2 - sigma^2 = 2 sigma^2$、$E = ee^(-3\/2)$ なので、次の値になります。
    $ (partial T) / (partial t) = (2 D A) / sigma^2 ee^(-3\/2) = 16 times 0.223 approx 3.6 "K/s" $
    #kotae[頂上は $-8.0$~K/s（下がる）、$x = plus.minus sqrt(3) sigma$ は $+3.6$~K/s（上がる）。]

    #strong[(3)]　$x = sigma$ に、棒の薄い一切れを考えます。左の面からは、頂上の側から来る熱が入り、右の面からは、熱が外側へ出ていきます。一切れの温度が変わるかどうかは、流れの強さではなく、入る熱と出る熱の差で決まります。

    $x = sigma$ では、流れの強さが最大です。最大のところでは、$x$ を少しずらしても、流れの強さは（ずらした幅について1次では）変わりません。だから、左の面から入る熱と、右の面から出る熱が等しく、熱はたくさん通り抜けるだけで、たまりも減りもしません。$x = -sigma$ でも、左右が逆になるだけで同じです。
    #kotae[流れが最大のところでは、となりの場所でも流れの強さがほぼ同じ。入る熱と出る熱が等しいので、熱がたまらず、温度は変わらない。]
  ]
  #verify(
    unit: [$D A \/ sigma^2$ の単位は $("m"^2\/"s") times "K" div "m"^2 = "K/s"$ で、温度の変わる速さになっています。],
    number: [頂上の $-8.0$~K/s がそのまま続くと、高さ 40 K の山は 5 s で消えます。この時間は $sigma^2 \/ D = 5.0$~s で、熱が長さ $sigma$ ほど広がる時間の見積もりと同じです。],
    other: [棒全体の熱は変わらないので、下がる分と上がる分は打ち消し合うはずです。$partial^2 T \/ partial x^2$ を棒全体で積分すると、傾き $partial T \/ partial x$ の両端での値の差になり、遠くでは傾きが0なので、たしかに0です。],
  )
  #pitfall[
    - 「まわりの $T_0$ より熱いところは、どこも冷える」と考える→比べる相手は $T_0$ ではなく、すぐ両どなりの平均です。→棒のどこでも $T_0$ より熱いので、棒全体が冷えることになります。側面から熱が逃げないのに、熱の合計が減ってしまうので、気づけます。
    - 「熱がいちばん強く流れるところが、いちばん速く冷える」と考える→温度を変えるのは、流れの強さではなく、流れの場所による差です。→(1) の式では、流れが最強の $x = plus.minus sigma$ で温度の変わる速さは0、流れが0の頂上でいちばん速く冷えます。頂上では、両側へ熱が出ていくだけで、入ってこないからです。
    - (2) で、$sigma$ を cm のまま $sigma^2 = 1.0$ とする→$D$ の単位が m²/s なので、$sigma$ も m に直します。→頂上が $-8.0 times 10^(-4)$~K/s となり、40 K の山がならされるのに半日ほどかかることになります。見積もりの $sigma^2 \/ D = 5.0$~s とまったく合わないので、気づけます。
  ]
  #further[時間がたつと、頂上は下がり、すそは広がります。冷える区間と温まる区間の境目も、外へ動いていきます。このとき山は、いつも同じ種類の関数（ガウス関数）のまま、低く広くなります。これは第26巻第3節「無限に長い棒の拡散」で導きます。]
]
