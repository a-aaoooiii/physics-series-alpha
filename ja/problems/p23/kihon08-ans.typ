#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：φ = 0、π/2、π の E（青の実線）、P（橙の破線）、∂P/∂t（緑の点線）。横軸は時刻（1周期 T）。
// 縦の大きさは E 1.0、P 0.7、∂P/∂t 0.42 の比で描く（見やすさのため）
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 3.3
  let h = 1.15
  let panel(ox, ph, title) = {
    line((ox - 0.12, 0), (ox + w + 0.35, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.3), (ox, 1.45), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + w + 0.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    for (v, tt) in ((0.5, [$T \/ 2$]), (1, [$T$])) {
      line((ox + v * w, -0.06), (ox + v * w, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
      line((ox + v * w, -1.3), (ox + v * w, 1.25), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
      content((ox + v * w, -1.36), anchor: "north", lab(size: 8pt, fill: c.sub, tt))
    }
    let tp = 2 * calc.pi
    curve(s => (ox + s * w, h * calc.cos(tp * s)), 0, 1, n: 90, stroke: (paint: c.blue, thickness: 1.4pt))
    curve(s => (ox + s * w, 0.7 * h * calc.cos(tp * s - ph)), 0, 1, n: 90, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
    curve(s => (ox + s * w, -0.42 * h * calc.sin(tp * s - ph)), 0, 1, n: 90, stroke: (paint: c.green, thickness: 1.4pt, dash: "dotted"))
    content((ox + w / 2, -1.85), anchor: "north", lab(title))
  }
  panel(0, 0, [$omega$ が小さい（$phi approx 0$）])
  panel(4.6, calc.pi / 2, [$omega = omega_0$（$phi = pi \/ 2$）])
  panel(9.2, calc.pi, [$omega$ が大きい（$phi approx pi$）])
  // 凡例
  let y = 2.05
  line((1.6, y), (2.3, y), stroke: (paint: c.blue, thickness: 1.4pt))
  content((2.4, y), anchor: "west", lab(fill: c.blue)[$E$（電場）])
  line((5.0, y), (5.7, y), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((5.8, y), anchor: "west", lab(fill: c.orange)[$P$（分極）])
  line((8.4, y), (9.1, y), stroke: (paint: c.green, thickness: 1.4pt, dash: "dotted"))
  content((9.2, y), anchor: "west", lab(fill: c.green)[$partial P \/ partial t$])
})

#solution([8], level: "kihon", title: [電子は、光に遅れてついていく], aim: [電気感受率の偏角が分極の遅れであることを使い、吸収と屈折率を、1つの角 $phi$ から読むこと。], fuda: "23-6, 3-9", back: [第6節のローレンツ模型・複素誘電率・薄い気体の $n - 1$ と $kappa$、第3巻第9節の強制振動の位相の遅れ])[
  #plan[$ee^(-ii omega t)$ の約束では、複素振幅の偏角が、遅れの角です。電場の複素振幅は正の実数 $E_0$ なので、分極の遅れ $phi$ は $chi_upright(e)$ の偏角そのものです。

  (2) は、$sin(omega t - phi)$ を加法定理で分けてから、平均をとります。(4) では、$chi_upright(e) = abs(chi_upright(e)) ee^(ii phi)$ の実部と虚部を読みます。]
  #solve[
    #strong[(1)]　$P(t) = op("Re")[P_0 ee^(ii phi) ee^(-ii omega t)]$ なので、分極の複素振幅は $P_0 ee^(ii phi)$ です。これが $epsilon_0 chi_upright(e) E_0$ に等しいので、$phi$ は $chi_upright(e)$ の偏角です。$chi_upright(e)$ の分母と分子に、分母の共役複素数をかけると
    $ chi_upright(e) = omega_upright(p)^2 / ((omega_0^2 - omega^2)^2 + gamma^2 omega^2) (omega_0^2 - omega^2 + ii gamma omega) $
    です。前の分数は正の実数なので、偏角は $omega_0^2 - omega^2 + ii gamma omega$ の偏角です。虚部と実部の比をとると、次のようになります。
    $ tan phi = (gamma omega) / (omega_0^2 - omega^2) $

    虚部 $gamma omega$ はいつも正なので、$phi$ は0と $pi$ のあいだにあります。実部の符号で、3つの場合が分かれます。
    - $omega$ が $omega_0$ よりずっと小さいとき：実部は正で、虚部よりずっと大きいので、$phi approx 0$ です。
    - $omega = omega_0$ のとき：実部が0なので、$phi = pi \/ 2$ です。
    - $omega$ が $omega_0$ よりずっと大きいとき：実部は負で、大きさは虚部よりずっと大きいので、$phi approx pi$ です。

    $partial P \/ partial t = -omega P_0 sin(omega t - phi)$ なので、グラフは図1のようになります。
    #kotae[$phi$ は $chi_upright(e)$ の偏角なので、示す式が成り立つ。\ $phi$ は順に、およそ0、ちょうど $pi \/ 2$、およそ $pi$。グラフは図1。]

    #zu([1], fig-k08, [電場、分極、$partial P \/ partial t$ の1周期（$T = 2 pi \/ omega$）。左から、$omega$ が小さいとき、$omega = omega_0$、大きいとき。縦の大きさは、見やすいようにそろえていない。])

    #strong[(2)]　仕事率は $E thin partial P \/ partial t = -omega E_0 P_0 cos omega t sin(omega t - phi)$ です。加法定理で $sin(omega t - phi)$ を分けます。
    $ -cos omega t sin(omega t - phi) = -cos omega t sin omega t cos phi + cos^2 omega t sin phi $
    ここで、1周期の平均をとります。右辺の1つ目の項は、$cos omega t sin omega t$ の平均が0なので消えます。2つ目の項は、$cos^2 omega t$ の平均が $1 \/ 2$ なので残り、仕事率の平均は $(1 \/ 2) omega E_0 P_0 sin phi$ です。

    図1の左と右では、$partial P \/ partial t$（緑）は、電場（青）が負のあいだ（$T \/ 4$ から $3 T \/ 4$ まで）の、前半と後半で符号が変わります。電場が電子に仕事をする4分の1周期と、同じだけ返してもらう4分の1周期が、交互に来ます。1周期の仕事は0です。

    図1のまん中では、$partial P \/ partial t$ は電場と同時に正になり、同時に負になります。積はいつも0以上で、電場は電子を、動く向きにずっと押し続けます。$omega$、$E_0$、$P_0$ が同じなら、このとき仕事が最大です。
    #kotae[平均は $(1 \/ 2) omega E_0 P_0 sin phi$。0になるのは $phi = 0$ と $pi$、最大は $phi = pi \/ 2$ のとき。]

    #strong[(3)]　$tan (pi \/ 4) = 1$ なので、条件は $omega_0^2 - omega^2 = gamma omega$ です。左辺を因数分解します。
    $ (omega_0 - omega)(omega_0 + omega) = gamma omega $
    $gamma$ が $omega_0$ よりずっと小さいので、これを満たす $omega$ は $omega_0$ のすぐ近くです。$omega_0 + omega approx 2 omega$ とおくと、両辺を $2 omega$ で割って $omega_0 - omega approx gamma \/ 2$ です。
    #kotae[$omega approx omega_0 - gamma \/ 2$。共鳴より、幅 $gamma$ の半分だけ低いところ。]

    #strong[(4)]　$chi_upright(e) = abs(chi_upright(e)) (cos phi + ii sin phi)$ なので、次のようになります。
    $ n - 1 approx 1 / 2 abs(chi_upright(e)) cos phi, quad kappa approx 1 / 2 abs(chi_upright(e)) sin phi $
    $n - 1$ の符号は、$cos phi$ の符号と同じです。$phi$ が $pi \/ 2$ より小さい（$omega < omega_0$）なら1より大きく、$pi \/ 2$ より大きい（$omega > omega_0$）なら1より小さくなります。

    電子が電場から受ける力は、電場と逆向きです。低い振動数では、電子は力の向きについていき、分極は電場と同じ向きになります。高い振動数では、電子の動きがほぼ半周期遅れ、力と逆の側にずれます。このとき分極は、電場と逆向きです。屈折率が1をこえるか、下回るかは、電子が力と同じ側にずれるか、逆の側にずれるかで決まります。

    $phi = pi \/ 4$ では $cos phi = sin phi$ なので、$n - 1 approx kappa$ です。$kappa$ の大きさは、(1) で共役複素数をかけた式の虚部から求めます。$omega = omega_0$ では $op("Im") chi_upright(e) = omega_upright(p)^2 \/ (gamma omega_0)$ です。$phi = pi \/ 4$ では $omega_0^2 - omega^2 = gamma omega$ なので
    $ op("Im") chi_upright(e) = (omega_upright(p)^2 gamma omega) / (gamma^2 omega^2 + gamma^2 omega^2) = omega_upright(p)^2 / (2 gamma omega) $
    です。$omega approx omega_0$ なので、$omega = omega_0$ での値の、およそ半分です。
    #kotae[$n - 1 approx (1 \/ 2) abs(chi_upright(e)) cos phi$、$kappa approx (1 \/ 2) abs(chi_upright(e)) sin phi$。\ 電子が力と同じ側にずれると $n > 1$、逆の側なら $n < 1$。\ $phi = pi \/ 4$ では $n - 1 approx kappa$ で、$kappa$ は $omega = omega_0$ での値のおよそ半分。]
  ]
  #verify(
    unit: [$omega$ は 1/s、$E_0$ は N/C、$P_0$ は $"C/m"^2$ です。(2) の積の単位は $"N/(m"^2"·s)"$、つまり $"J/(m"^3"·s)" = "W/m"^3$ で、1 m³ あたりの仕事率になっています。],
    limit: [抵抗がない（$gamma -> 0$）とき、$phi$ は $omega < omega_0$ で0、$omega > omega_0$ で $pi$ になります。どちらも $sin phi = 0$ で、吸収はありません。抵抗がなければエネルギーの失われる先がないので、合っています。],
    number: [$gamma = 0.10 omega_0$ として、(3) の式をそのまま解くと $omega approx 0.951 omega_0$ です。近似の $omega_0 - gamma \/ 2 = 0.950 omega_0$ とほぼ同じです。],
  )
  #pitfall[
    - $omega > omega_0$ で $tan phi$ が負になるのを見て、$phi$ を負の小さな角（分極が電場より先に進む）とする→$tan$ だけでは、角が1つに決まりません。虚部が正なので、$phi$ は $pi \/ 2$ と $pi$ のあいだです。→$gamma = 0.10 omega_0$、$omega = 2 omega_0$ なら、$phi$ は $-3.8 degree$ ではなく約 $176 degree$ です。負の角では $sin phi < 0$ となり、電子が光にエネルギーを与え続けることになるので、気づけます。
    - 「$omega = omega_0$ で電子がいちばん大きく揺れるので、屈折率もいちばん大きい」とする→屈折率を変えるのは、電場と同じ位相の成分だけです。→$omega = omega_0$ では $cos phi = 0$ なので、$n - 1 approx 0$ です。大きく揺れるエネルギーは、吸収に使われています。
  ]
  #further[レーザーの光を増やす物質では、外からエネルギーを入れて、電子に $sin phi < 0$ の応答をさせます。このとき電場は電子から仕事を受けとり、光は進むほど強くなります。第55巻第8節「レーザー」につながる話です。]
]
