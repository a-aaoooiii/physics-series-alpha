#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：横 S/(N k_B)、縦 T（K）。青＝磁場0（S = ln 2 のたての線）、橙＝B_i の線 S = ln(2cosh x) − x tanh x（x = ln3/T）
// 操作1：T = 1 で S が 0.693 から 0.325 へ。操作2：T = exp(−(S − 0.325))（C_0 = N k_B）で (0.325, 1.0) から (0.693, 0.692) へ。灰の点線：C_0 = 0
#let fig-st = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 8.6
  let sy = 2.9
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (0.86 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.86 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$S \/ (N k_upright(B))$])
  content((0, 1.5 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$T$（K）])
  for (k, t) in ((0.2, [$0.2$]), (0.325, [$0.325$]), (0.5, [$0.5$]), (0.693, [$ln 2$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for (k, t) in ((0.5, [$0.5$]), (1, [$1.0$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  let l3 = calc.ln(3)
  let ent(x) = calc.ln(2 * calc.cosh(x)) - x * calc.tanh(x)
  line((0.6931 * sx, 0), (0.6931 * sx, 1.42 * sy), stroke: (paint: c.blue, thickness: 1.3pt))
  content((0.6931 * sx + 0.1, 1.32 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[磁場0])
  curve(t => (ent(l3 / t) * sx, t * sy), 0.12, 1.42, n: 120, stroke: (paint: c.orange, thickness: 1.3pt))
  content((0.40 * sx, 1.32 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[磁場 $B_"i"$])
  // 操作1
  let si = 0.3250
  line((0.6931 * sx, sy), (si * sx, sy), stroke: (paint: c.red, thickness: 1.5pt))
  arr((0.54 * sx, sy), (0.49 * sx, sy), color: c.red, w: 1.5pt)
  content((0.52 * sx, sy + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[操作1])
  // 操作2
  curve(s => (s * sx, calc.exp(-(s - si)) * sy), si, 0.6931, n: 60, stroke: (paint: c.green, thickness: 1.5pt))
  arr((0.50 * sx, calc.exp(-(0.50 - si)) * sy), (0.54 * sx, calc.exp(-(0.54 - si)) * sy), color: c.green, w: 1.5pt)
  content((0.55 * sx, 0.73 * sy), anchor: "north", lab(size: 8pt, fill: c.green)[操作2])
  // 相手がいないとき
  line((si * sx, sy), (si * sx, 0.04), stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((si * sx + 0.12, 0.30 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[相手がいないとき])
  for p in ((0.6931, 1), (si, 1), (0.6931, 0.6921)) { circle((p.at(0) * sx, p.at(1) * sy), radius: 0.07, fill: c.ink, stroke: none) }
  content((0.6931 * sx + 0.12, sy), anchor: "west", lab(size: 8pt)[はじめ])
  content((0.6931 * sx + 0.12, 0.6921 * sy), anchor: "west", lab(size: 8pt)[0.69 K])
})

#solution([2], level: "hyojun", title: [磁場で冷やす、相手も冷やす], aim: [全体のエントロピーが一定という条件を、磁気モーメントと相手の2つに分けて使うこと。冷やす手順を、エントロピーと温度の図の上の道として読むこと。], fuda: "37-2, 32-8", back: [第2節の向きの平均と断熱消磁、第32巻第8節のエントロピー（可逆な変化の熱と、温度によるエントロピーの変化）])[
  #plan[
    どちらの操作もゆっくりなので、可逆な変化とみなせます。操作1は温度が一定なので、出入りする熱は $T_"i"$ にエントロピーの変化をかけたものです。操作2は熱の出入りがないので、磁気モーメントと相手を合わせたエントロピーが一定です。磁場が0になると磁気モーメントのエントロピーは増えるので、その分だけ、相手のエントロピーが減ります。相手のエントロピーが減るとは、相手が冷えることです。
  ]
  #solve[
    #strong[(1)]　$x = mu B \/ (k_upright(B) T)$ を $B$ について解き、$x = ln 3$ と $T = T_"i"$ を入れます。
    $ B_"i" = (k_upright(B) T_"i" ln 3) / mu = (1.381 times 10^(-23) times 1.0 times 1.0986) / (9.27 times 10^(-24)) "T" approx 1.6 "T" $

    操作1のエントロピーの変化を求めます。磁場0（$x = 0$）では、$cosh 0 = 1$、$tanh 0 = 0$ なので $S = N k_upright(B) ln 2$ です。$x = ln 3$ では $ee^x = 3$、$ee^(-x) = 1 \/ 3$ なので、$2 cosh x = 10 \/ 3$、$tanh x = (3 - 1 \/ 3) \/ (3 + 1 \/ 3) = 0.8$ です。
    $ S = N k_upright(B) [ln 10 / 3 - 0.8 ln 3] $
    減った分を、$ln (10 \/ 3) = ln 2 + ln 5 - ln 3$ を使って整理すると
    $ Delta S &= N k_upright(B) [ln 2 - (ln 2 + ln 5 - ln 3) + 0.8 ln 3] \ &= N k_upright(B) (1.8 ln 3 - ln 5) approx 0.368 N k_upright(B) $
    です。相手は温度も熱容量も変わらないので、エントロピーも変わりません。温度が一定の可逆な変化なので、熱浴へ出る熱は $T_"i" Delta S approx 0.368 N k_upright(B) T_"i"$ です。0.10 mol では $N k_upright(B) = 0.10 times 8.314$~J/K なので、出る熱は次のとおりです。
    $ 0.368 times 0.8314 times 1.0 "J" approx 0.31 "J" $
    #kotae[$B_"i" approx 1.6$~T。出る熱は $0.368 N k_upright(B) T_"i"$ で、0.10 mol なら約 0.31 J。]

    #strong[(2)]　操作2では、磁場が0になると、磁気モーメントのエントロピーは、終わりの温度によらず $N k_upright(B) ln 2$ にもどります。増えた分は、(1) と同じ $0.368 N k_upright(B)$ です。

    相手のエントロピーの変化は、熱容量が一定なので、$C_0 dif T \/ T$ を $T_"i"$ から $T_"f"$ まで積分して $C_0 ln (T_"f" \/ T_"i")$ です。合わせて0なので
    $ 0.368 N k_upright(B) + C_0 ln T_"f" / T_"i" = 0 quad "より" quad T_"f" = T_"i" ee^(-0.368 N k_upright(B) \/ C_0) $
    です。$C_0 = N k_upright(B)$ なら約 0.69 K、$C_0 = 0.10 N k_upright(B)$ なら約 0.025 K です。磁気モーメントの数にくらべて相手の熱容量が小さいほど、よく冷えます。

    磁気モーメントだけなら、$B \/ T$ が一定、つまりエントロピーが一定のまま、温度だけが下がり続けます。相手がいると、冷えた相手から熱が流れこみ、磁気モーメントのエントロピーは増えていきます。

    磁気モーメントが引き受けられるエントロピーは、多くても $0.368 N k_upright(B)$ です。一方、相手のエントロピーは $T -> 0$ で限りなく下がる形（$C_0 ln T$）なので、0 K まで冷やすには、限りなく多くのエントロピーを引き受けてもらう必要があります。だから、途中で止まります。
    #kotae[$T_"f" = T_"i" ee^(-0.368 N k_upright(B) \/ C_0)$ で、約 0.69 K と約 0.025 K。\ 磁気モーメントが相手から引き受けられるエントロピーに、上限があるから。]

    #strong[(3)]　磁場0では、温度によらず $S = N k_upright(B) ln 2$ なので、たての直線です。$B_"i"$ の線は、低温で全部そろって0に近づき、高温で $N k_upright(B) ln 2$ に近づく曲線です（図1）。

    操作1は、温度 1.0 K の水平な線の上を、左へ進みます。操作2は、$T = T_"i" ee^(-(S - S_"i") \/ C_0)$（$S_"i"$ は操作1のあとの $S$）に沿って、右下へ進み、磁場0の線に 0.69 K でぶつかって終わります。相手がいないときは、真下へ進みます。

    熱浴に触れさせたまま磁場を0にもどすと、水平な線の上を右へ引き返すだけです。磁気モーメントが引き受けるエントロピーは、すべて熱浴から来ます。磁場0の線の 1.0 K の点にもどってしまい、そこで離しても、もう弱める磁場がありません。冷えるのは、エントロピーを減らした状態のまま離して、相手からしかエントロピーをもらえないようにしたときです。
    #kotae[図1。磁場を先に切ると、エントロピーを相手でなく熱浴からもらうので、もとの点にもどり、冷えない。]
  ]
  #zu([1], fig-st, [磁気モーメントのエントロピーと温度。操作1（赤）で熱浴へエントロピーを出し、操作2（緑）で相手からもらう。磁場0の線（青）にぶつかったところが、終わりの温度。])
  #verify(
    unit: [$N k_upright(B)$ も $C_0$ も J/K なので、指数 $0.368 N k_upright(B) \/ C_0$ は単位のない数です。],
    limit: [$C_0 -> infinity$（相手がとても大きい）では $T_"f" -> T_"i"$ で、ほとんど冷えません。$C_0 -> 0$ では $T_"f" -> 0$ で、磁気モーメントだけのときの結果にもどります。],
    number: [(1) の熱を、エネルギーから確かめます。磁気モーメントのエネルギーは、0から $-N mu B_"i" tanh x = -0.879 N k_upright(B) T_"i"$ に下がります。外からの仕事は、自由エネルギー $-N k_upright(B) T ln (2 cosh x)$ の変化で、$-ln (5 \/ 3) = -0.511$ 倍です。出た熱は、差の $0.879 - 0.511 = 0.368$ 倍で、一致します。],
  )
  #pitfall[
    #slip([(2) で、磁気モーメントのエントロピーだけを一定とする], [一定なのは、相手と合わせた全体のエントロピーです。], [$C_0$ がどれだけ大きくても、磁場0で 0 K になってしまいます。])
    #slip([(2) で、熱の量を等しいとして $C_0 (T_"i" - T_"f") = 0.368 N k_upright(B) T_"i"$ とする], [等しいのはエントロピーの変化です。熱をもらう温度は、下がっていきます。], [$C_0 = N k_upright(B)$ では 0.63 K で気づけませんが、$C_0 = 0.10 N k_upright(B)$ では $-2.7$~K と負になります。])
    #slip([(3) で、磁場をかけること自体が冷やすと考える], [磁場を強めるときは、熱が出ます。], [図1で操作2を逆向きにたどると、磁場を強めるほど温度が上がります。])
  ]
  #further[
    温度がもっと低くなると、磁気モーメントどうしの弱い影響で、磁場が0でも向きがそろい始めます。磁場0の線は、低温で左へ曲がり、$T -> 0$ で $S = 0$ に近づきます。そのため、操作1と操作2をくり返しても、有限回では 0 K に届きません。
  ]
]
