#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：一定の力を T0（1周期、上）と T0/2（下）だけ加えたときの x(t)
#let fig-push = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sx = 1.55
  let sy = 0.4
  for (y0, N, lbl) in ((1.72, 1.0, [力を1周期 $T_0$ だけ加える]), (0, 0.5, [力を半周期 $T_0 \/ 2$ だけ加える])) {
    rect((0, y0 - 0.55), (N * sx, y0 + 0.92), fill: c.red-l, stroke: none)
    line((-0.5 * sx, y0), (3.7 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - 0.55), (0, y0 + 1.05), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((3.7 * sx + 0.06, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    content((-0.08, y0 + 0.98), anchor: "east", lab(size: 8pt, fill: c.sub)[$x(t)$])
    // つり合いの位置 F0/k
    line((0, y0 + sy), (N * sx, y0 + sy), stroke: (paint: c.red, thickness: 0.6pt, dash: "dashed"))
    let w = 2 * calc.pi
    line((-0.45 * sx, y0), (0, y0), stroke: (paint: c.blue, thickness: 1.3pt))
    curve(s => (s * sx, y0 + sy * (1 - calc.cos(w * s))), 0, N, n: 70, stroke: (paint: c.blue, thickness: 1.3pt))
    curve(s => (s * sx, y0 + sy * (calc.cos(w * (s - N)) - calc.cos(w * s))), N, 3.5, n: 200, stroke: (paint: c.blue, thickness: 1.3pt))
    line((N * sx, y0 - 0.06), (N * sx, y0 + 0.06), stroke: st)
    content((N * sx + 0.08, y0 + 1.0), anchor: "west", lab(size: 8.5pt, lbl))
  }
  content((sx * 1.0 + 0.08, 1.72 + sy), anchor: "west", lab(size: 8pt, fill: c.red)[$F_0 \/ k$])
})

#solution([9], level: "hyojun", title: [押し終わったあとに残る振動], aim: [力が終わったあとの運動が、力の変換の $omega_0$ での値だけで決まることを示すこと。力の時間変化のなめらかさと、残る振動の小ささを結びつけること。], fuda: "10-7, 10-10, 10-11", back: [第7節のガウス関数の変換、第10節の時間のフーリエ変換、第11節のインパルス応答と畳み込み])[
  #plan[
    応答は、インパルス応答と力の畳み込みです。力が終わったあとの時刻では、受けた力がすべて過去のものなので、積分の範囲から $t$ が消えます。$sin omega_0 (t - t')$ を加法定理で分けると、力にかかる積分は $integral F cos omega_0 t' dif t'$ と $integral F sin omega_0 t' dif t'$ の2つだけになり、これが $tilde(F)(omega_0)$ の実部と虚部です。

    (2) から (4) では、力の形ごとに $abs(tilde(F)(omega_0))$ を比べるだけで、残る振動の大きさがわかります。
  ]
  #solve[
    #strong[(1)]　応答は $x(t) = integral G(t - t') F(t') dif t'$ です。力が終わったあとの時刻 $t$ では、$F(t')$ が0でない $t'$ はどれも $t$ より前なので、$theta(t - t') = 1$ です。加法定理で $t$ と $t'$ を分けると
    $ x(t) &= 1 / (m omega_0) integral_(-infinity)^infinity F(t') sin omega_0 (t - t') dif t' \
      &= 1 / (m omega_0) (C sin omega_0 t - S cos omega_0 t) $
    です。ここで
    $ C = integral_(-infinity)^infinity F(t') cos omega_0 t' dif t', quad S = integral_(-infinity)^infinity F(t') sin omega_0 t' dif t' $
    は、時刻によらない数です。$C sin omega_0 t - S cos omega_0 t$ は、振れ幅 $sqrt(C^2 + S^2)$ の単振動です。

    一方、$upright(e)^(ii omega_0 t) = cos omega_0 t + ii sin omega_0 t$ で、$F$ は実数なので、$tilde(F)(omega_0) = C + ii S$、$abs(tilde(F)(omega_0)) = sqrt(C^2 + S^2)$ です。したがって、振れ幅は $abs(tilde(F)(omega_0)) \/ (m omega_0)$ です。力のほかの角振動数の成分は、残る振動にまったく影響しません。

    単振動のエネルギーは、振れ幅を $a$ として $(1 \/ 2) k a^2$ です。$k = m omega_0^2$ なので、残ったエネルギーは次のとおりです。
    $ 1 / 2 m omega_0^2 times abs(tilde(F)(omega_0))^2 / (m^2 omega_0^2) = abs(tilde(F)(omega_0))^2 / (2 m) $
    #kotae[振れ幅は $abs(tilde(F)(omega_0)) \/ (m omega_0)$、エネルギーは $abs(tilde(F)(omega_0))^2 \/ (2 m)$。]

    #strong[(2)]　一定の力の変換は
    $ tilde(F)(omega_0) = F_0 integral_0^T upright(e)^(ii omega_0 t) dif t = F_0 (upright(e)^(ii omega_0 T) - 1) / (ii omega_0) = F_0 upright(e)^(ii omega_0 T \/ 2) (2 sin (omega_0 T \/ 2)) / omega_0 $
    です（$upright(e)^(ii omega_0 T \/ 2)$ をくくり出し、$upright(e)^(ii u) - upright(e)^(-ii u) = 2 ii sin u$ を使いました）。大きさを $m omega_0$ で割り、$m omega_0^2 = k$ を使うと、残る振れ幅は
    $ (2 F_0) / k abs(sin (omega_0 T) / 2) $
    です。$T$ が周期 $2 pi \/ omega_0$ の $n$ 倍なら、$omega_0 T \/ 2 = n pi$ で、振れ幅は0です。

    理由を、力がはたらくあいだの運動で見ます。力 $F_0$ がかかると、つり合いの位置は $F_0 \/ k$ にずれます。振動子は $x = 0$ に静止していたので、新しい位置を中心に、振れ幅 $F_0 \/ k$ で振動します。
    $ x(t) = F_0 / k (1 - cos omega_0 t) quad (0 < t < T) $
    1周期たつごとに、振動子は $x = 0$ に戻り、その瞬間の速度は0です。ちょうどそのときに力がなくなると、つり合いの位置も $x = 0$ に戻るので、振動子はそのまま止まり続けます（図1の上）。半周期で力をやめると、$x = 2 F_0 \/ k$ で静止した状態から離されるので、振れ幅は最大の $2 F_0 \/ k$ になります（図1の下）。
    #kotae[振れ幅は $(2 F_0 \/ k) abs(sin(omega_0 T \/ 2))$。周期の整数倍では0。\ 力をやめる瞬間に、振動子がもとのつり合いの位置で、ちょうど静止しているから。]

    #zu([1], fig-push, [一定の力（赤の範囲）を加えたときの $x(t)$。赤の破線は、力があるあいだのつり合いの位置。上：1周期でやめると残らない。下：半周期でやめると、振れ幅 $2 F_0 \/ k$ の振動が残る。])

    #strong[(3)]　面積1のガウス関数の変換は $upright(e)^(-omega^2 sigma^2 \/ 2)$ なので（偶関数なので、指数の符号の約束によりません）、$tilde(F)(omega_0) = J upright(e)^(-omega_0^2 sigma^2 \/ 2)$ です。残る振れ幅は
    $ J / (m omega_0) upright(e)^(-omega_0^2 sigma^2 \/ 2) $
    です。瞬間の力は $sigma -> 0$ の場合で、振れ幅は $J \/ (m omega_0)$ です。指数関数の部分が、瞬間の力の何倍かを表します。
    - $sigma$ が周期の $1 \/ 10$：$omega_0 sigma = 2 pi \/ 10 approx 0.628$ で、$upright(e)^(-0.628^2 \/ 2) approx upright(e)^(-0.197) approx 0.82$ 倍です。
    - $sigma$ が周期の $1 \/ 2$：$omega_0 sigma = pi$ で、$upright(e)^(-pi^2 \/ 2) approx upright(e)^(-4.93) approx 0.0072$ 倍です。
    同じ力積でも、周期より長い時間をかけてなめらかに押すと、振動はほとんど残りません。
    #kotae[振れ幅は $J \/ (m omega_0) dot upright(e)^(-omega_0^2 sigma^2 \/ 2)$。瞬間の力の 0.82 倍と 0.0072 倍。]

    #strong[(4)]　決まった速さまで加速するので、加速度を時間で積分した値、つまり力積 $J$ にあたる量は、どちらの方法でも同じです。残るゆれが、瞬間の力の場合の何倍かで比べます。

    一定の加速度では、$F_0 = J \/ T$ とおくと、(2) の振れ幅は
    $ (2 J) / (T m omega_0^2) abs(sin (omega_0 T) / 2) = J / (m omega_0) times (abs(sin (omega_0 T \/ 2))) / (omega_0 T \/ 2) $
    です。$T$ をちょうど荷物のゆれの1周期にすれば、短い時間でゆれを0にできます。これがよい点です。弱い点は、$T$ が周期の整数倍からずれると、ゆれが残ることです。たとえば $T$ が周期の1.1倍なら、$sin(1.1 pi) \/ (1.1 pi)$ の大きさで約 0.09 倍、2.5倍なら $1 \/ (2.5 pi) approx 0.13$ 倍です。ゆれの周期は糸の長さで変わるので、いつもぴったり合わせるのは難しくなります。

    なめらかに変える方法では、ガウス関数の場合のように、残るゆれが $omega_0 sigma$ とともに急に小さくなります。$sigma$ が周期の $1 \/ 2$ なら 0.0072 倍で、荷物のゆれの周期が 1.1 倍に延びても、$omega_0 sigma = pi \/ 1.1$ で約 0.017 倍です。周期を正確に知らなくても、ゆれを小さくできるのがよい点です。弱い点は、時間がかかることです。加速が終わるまでに、$sigma$ の4倍、つまり周期の2倍くらいの時間が要ります。

    違いのもとは、力の値が飛ぶかどうかです。値が飛ぶ力の変換は、角振動数が大きくなっても $1 \/ omega_0$ に比例してしか小さくなりません。なめらかな力の変換は、ずっと速く小さくなります。
    #kotae[一定の加速度：時間をゆれの周期に合わせれば0にできるが、ずれると残る。\ なめらかな加速度：時間はかかるが、周期を正確に知らなくても、ほとんど残らない。]
  ]
  #verify(
    unit: [$tilde(F)$ の単位は N·s です。$m omega_0$ は kg/s なので、割ると m になります。$abs(tilde(F))^2 \/ (2 m)$ は、運動量の2乗を $2 m$ で割った形で、J です。],
    limit: [(2) で $T$ をとても短くすると、$sin(omega_0 T \/ 2)$ は $omega_0 T \/ 2$ に近づくので、振れ幅は $F_0 omega_0 T \/ k$、つまり $F_0 T \/ (m omega_0)$ になります。力積 $J = F_0 T$ の瞬間の力の答え $J \/ (m omega_0)$ と合います。],
    number: [図1の下を、エネルギーで確かめます。半周期のあいだに、一定の力 $F_0$ は $2 F_0 \/ k$ だけ押すので、した仕事は $2 F_0^2 \/ k$ です。残る振動のエネルギーは $(1 \/ 2) k (2 F_0 \/ k)^2 = 2 F_0^2 \/ k$ で、一致します。],
  )
  #pitfall[
    #slip([(2) で、力をやめるとつり合いの位置が $F_0 \/ k$ だけ戻るので、いつでも振れ幅 $F_0 \/ k$ の振動が残るとする。], [やめる瞬間に、振動子が新しいつり合いの位置で静止しているとは限りません。残る振動は、その瞬間の位置と速度の両方で決まります。], [$T -> 0$ でも振れ幅が $F_0 \/ k$ になり、力をまったく加えないのに振動が残ることになってしまいます。])
    #slip([(4) で、力積が同じなら残る振動も同じだとする。], [残る振動が力積だけで決まるのは、力の続く時間が周期よりずっと短いときです。そのときだけ、$upright(e)^(ii omega_0 t)$ が力のあいだ、ほぼ一定とみなせます。], [ガウス形の力の2つの場合は、力積が同じなのに、0.82 倍と 0.0072 倍で、100倍以上違います。])
  ]
  #further[
    周期の少しずつ違う振動子をたくさん並べて、同じ力を受けさせると、残った振れ幅から、いろいろな $omega_0$ での $abs(tilde(F)(omega_0))$ がわかります。並べた振動子が、力のスペクトルを測る装置になるのです。
  ]
]
