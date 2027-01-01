#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：一定の電場をかける前（灰色の破線）と、かけたあと（青）のポテンシャル。放物線は形を変えずに x1 だけ右へ、
// q²ℰ²/(2mω0²) だけ下へずれる。固有値（水平の線）の間隔は変わらない。ℏ = m = ω0 = 1、x1 = 1.4 で描く
#let fig-shift = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 0.62
  let x1 = 1.4
  let dE = x1 * x1 / 2
  line((-3.2 * sx, 0), (4.9 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((5.0 * sx, 0), anchor: "west", lab(size: 8pt)[$x$])
  line((0, -1.4 * sy), (0, 5.1 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 5.2 * sy), anchor: "south", lab(size: 8pt)[エネルギー])
  fplot(x => x * x / 2, -3.0, 3.0, sx: sx, sy: sy, n: 80, stroke: (paint: c.sub, thickness: 1.0pt, dash: "dashed"))
  fplot(x => (x - x1) * (x - x1) / 2 - dE, -1.6, 4.4, sx: sx, sy: sy, n: 80, stroke: 1.4pt + c.blue)
  for n in (0, 1, 2) {
    let e = n + 0.5
    let a = calc.sqrt(2 * e)
    line((-a * sx, e * sy), (a * sx, e * sy), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
    line(((x1 - a) * sx, (e - dE) * sy), ((x1 + a) * sx, (e - dE) * sy), stroke: 1.0pt + c.orange)
  }
  circle((x1 * sx, -dE * sy), radius: 0.055, fill: c.blue, stroke: none)
  line((x1 * sx, 0), (x1 * sx, -dE * sy), stroke: (paint: c.ink, thickness: 0.5pt, dash: "dotted"))
  content((x1 * sx + 0.1, -dE * sy - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.blue)[底：$x_1$ だけ右、$q^2 cal(E)^2 \/ (2 m omega_0^2)$ だけ下])
  content((-3.12 * sx, 4.4 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[電場なし])
  content((4.52 * sx, 3.4 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[電場あり])
})

#solution([8], level: "hyojun", title: [ばねにつながれた電子の模型は、なぜ当たるのか], aim: [力が $x$ の1次式なら、期待値が古典の運動方程式に正確に従うことを使い、古典の模型が当たる理由と限界を説明すること。], fuda: "38-6, 38-10, 23-6", back: [第6節の時間に依存しないシュレディンガー方程式、第10節のエーレンフェストの定理、第23巻第6節のローレンツ模型])[
  #plan[
    エーレンフェストの定理の右辺は、力の期待値です。力が $x$ の1次式なら、1次式の期待値は、期待値の1次式になります。だから、波動関数の形が何であっても、$chevron.l x chevron.r$ だけの式が閉じます。

    (4) で $x^4$ の項が加わると、力に $x^3$ が入り、$chevron.l x^3 chevron.r$ が出てきます。これは $chevron.l x chevron.r$ だけでは決まりません。古典の模型が当たるかどうかは、ここで分かれます。
  ]
  #solve[
    #strong[(1)]　力は $-partial V \/ partial x = -m omega_0^2 x + q cal(E) (t)$ です。$cal(E)$ は場所によらないので、期待値をとると $-m omega_0^2 chevron.l x chevron.r + q cal(E)$ になります。1つ目の式をもう1回 $t$ で微分し、2つ目の式を入れると
    $ (dif^2 chevron.l x chevron.r) / (dif t^2) = -omega_0^2 chevron.l x chevron.r + (q cal(E) (t)) / m $
    です。ばねにつながれた古典的な粒子の運動方程式と、同じ形です。近似は使っていないので、どんな波動関数でも成り立ちます。

    この式の解には、はじめの条件で決まる角振動数 $omega_0$ の振動も含まれます。ここでは、電場にそろってゆれる分だけを求めます。$chevron.l x chevron.r = X cos Omega t$ を入れると、左辺は $-Omega^2 X cos Omega t$ です。両辺を $cos Omega t$ で割って
    $ -Omega^2 X = -omega_0^2 X + (q cal(E)_0) / m quad "より" quad X = (q cal(E)_0) / (m (omega_0^2 - Omega^2)) $
    です。双極子モーメント $q X cos Omega t$ を $cal(E)_0 cos Omega t$ で割ると、分極率は
    $ alpha(Omega) = q^2 / (m (omega_0^2 - Omega^2)) $
    で、$ℏ$ は入りません。
    #kotae[$upright(d)^2 chevron.l x chevron.r \/ upright(d) t^2 = -omega_0^2 chevron.l x chevron.r + q cal(E) \/ m$。$X = q cal(E)_0 \/ [m (omega_0^2 - Omega^2)]$、$alpha = q^2 \/ [m (omega_0^2 - Omega^2)]$。$ℏ$ は入らず、古典の模型と同じ。]

    #strong[(2)]　$x_1 = q cal(E) \/ (m omega_0^2)$ とおくと、$q cal(E) x = m omega_0^2 x_1 x$ なので
    $ V = 1 / 2 m omega_0^2 (x^2 - 2 x_1 x) = 1 / 2 m omega_0^2 (x - x_1)^2 - (q^2 cal(E)^2) / (2 m omega_0^2) $
    です。電場をかけると、放物線は形を変えずに、$x_1$ だけ横へ、$q^2 cal(E)^2 \/ (2 m omega_0^2)$ だけ下へずれます（図1）。

    $y = x - x_1$ とおくと、2階微分は変わらず、方程式は電場がないときと同じ形で、エネルギーだけが定数の分ずれます。したがって、固有関数は $phi_n (x - x_1)$、固有値は $E_n - q^2 cal(E)^2 \/ (2 m omega_0^2)$ です。

    どの状態も同じだけ下がるので、固有値の差は変わりません。吸う光の振動数は差を $h$ で割ったものなので、電場をかけても変わりません。双極子モーメントは $q x_1 = q^2 cal(E) \/ (m omega_0^2)$ で、(1) で $Omega -> 0$ とした分極率と合っています。
    #zu([1], fig-shift, [一定の電場をかける前（灰色の破線）と、かけたあと（青）のポテンシャル。固有値（水平の線）は、どれも同じだけ下がる。])
    #kotae[固有関数は $phi_n (x - x_1)$（$x_1 = q cal(E) \/ (m omega_0^2)$）、固有値は $E_n - q^2 cal(E)^2 \/ (2 m omega_0^2)$。固有値の差が同じなので、吸う光の振動数は変わらない。]

    #strong[(3)]　$Omega$ が小さいとき $alpha = e^2 \/ (m omega_0^2)$ です。分子と分母に $ℏ^2$ をかけて、与えられた数の形にします。
    $ alpha / (4 pi epsilon_0) = e^2 / (4 pi epsilon_0) dot (ℏ^2 \/ m) / (ℏ omega_0)^2 = 1.44 times 0.0762 / 10^2 space "nm"^3 approx 1.1 times 10^(-3) space "nm"^3 $
    $1 space "nm"^3 = 10^(-27) space "m"^3$ なので、$1.1 times 10^(-30) space "m"^3$ です。0.1 nm の3乗は $1.0 times 10^(-30) space "m"^3$ なので、原子の体積ほどの大きさになっています。

    3.0 eV の光では $Omega \/ omega_0 = 0.30$ なので、倍率は
    $ omega_0^2 / (omega_0^2 - Omega^2) = 1 / (1 - 0.30^2) = 1 / 0.91 approx 1.10 $
    です。目に見える光でも、電場がゆっくり変わるときの値から1割ほど増えるだけです。
    #kotae[約 $1.1 times 10^(-30) space "m"^3$ で、0.1 nm の3乗とほぼ同じ。3.0 eV の光では約 1.10 倍。]

    #strong[(4)]　力に $-4 lambda x^3$ が加わります。期待値の式は
    $ m (dif^2 chevron.l x chevron.r) / (dif t^2) = -m omega_0^2 chevron.l x chevron.r - 4 lambda chevron.l x^3 chevron.r + q cal(E) (t) $
    です。$chevron.l x^3 chevron.r$ は、ふつう $chevron.l x chevron.r^3$ とはちがい、$chevron.l x chevron.r$ だけでは決まりません。

    $chevron.l x chevron.r = overline(x)$、$x = overline(x) + y$ とおきます。$chevron.l y chevron.r = 0$、$chevron.l y^2 chevron.r = s^2$ で、左右対称なので $chevron.l y^3 chevron.r = 0$ です。
    $ chevron.l x^3 chevron.r = overline(x)^3 + 3 overline(x)^2 chevron.l y chevron.r + 3 overline(x) chevron.l y^2 chevron.r + chevron.l y^3 chevron.r = overline(x)^3 + 3 s^2 overline(x) $
    小さなゆれで $overline(x)^3$ を落とすと、力は $-(m omega_0^2 + 12 lambda s^2) overline(x)$ です。$omega_0^2$ が
    $ omega_0^2 + (12 lambda s^2) / m $
    に変わったように見えます。

    $s$ は波動関数の広がりです。同じばねでも、波動関数の形がちがえば、応答がちがいます。古典的な1つの粒子なら、$s = 0$ で、小さなゆれに $lambda$ は影響しません。古典の模型が正確に当たるのは、力が $x$ の1次式のとき、つまり波動関数の広がりが応答に顔を出さないときです。

    力が1次式でなくても、$12 lambda s^2 << m omega_0^2$ なら、$omega_0^2$ はほとんど変わらず、古典の模型は近似としてよく当たります。波動関数が広がっている範囲の中では、力をほぼ1次式とみてよい、ということです。
    #kotae[力に $-4 lambda chevron.l x^3 chevron.r$ が加わり、$omega_0^2$ が $omega_0^2 + 12 lambda s^2 \/ m$ に変わったように見える。正確に当たる条件は、力が $x$ の1次式であること。近似として当たる条件は、$12 lambda s^2 << m omega_0^2$。]
  ]
  #verify(
    unit: [$q^2 \/ (m omega_0^2)$ は $"C"^2 \/ ("N/m") = "C"^2 dot "m/N"$ で、分極率の単位 $"C·m"^2"/V"$ と同じです。$lambda s^2 \/ m$ は（J/m⁴）×m²/kg = 1/s² で、$omega_0^2$ と同じ単位です。],
    limit: [$Omega -> 0$ で、(1) の $X$ は (2) の $x_1$ に一致します。ゆっくり変わる電場では、電子はいつもつり合いの位置にいることになります。$Omega$ が $omega_0$ に近づくと $X$ は限りなく大きくなり、共鳴になります。],
    number: [ばねの基底状態では $s^2 = ℏ \/ (2 m omega_0)$ です。(3) の電子では $s approx 0.062$~nm で、原子の大きさに見合った広がりになっています。],
  )
  #pitfall[
    #slip([(1) で「エーレンフェストの定理は、波束がせまいときの近似なので、分極率も近似」とする], [定理そのものは正確です。近似が要るのは、力の期待値を「期待値の場所での力」におきかえるときで、力が1次式なら、このおきかえも正確です。], [波動関数の形について何も仮定せずに (1) の式が出たことを、もう一度見なおすと気づけます。])
    #slip([(2) で「電場で状態が変わるので、吸う光の振動数も変わる」とする], [固有関数もエネルギーも変わりますが、どの固有値も同じだけ下がります。], [差 $E_2 - E_1$ をとると、電場の項が消えます。])
    #slip([(4) で $chevron.l x^3 chevron.r = chevron.l x chevron.r^3$ とする], [3乗の平均と、平均の3乗は別のものです。], [その式では、小さなゆれで $omega_0^2$ が変わらないことになります。$overline(x)$ を少し動かして $chevron.l x^3 chevron.r$ を計算すると、$3 s^2 overline(x)$ が残ります。])
  ]
  #further[
    ここで示したのは「ばねなら、量子力学でも古典の答えになる」ことで、「原子の中の電子が本当にばねにつながれている」ことではありません。本物の原子で、電場がエネルギー固有値をどうずらすかは、第43巻第4節「シュタルク効果」で計算します。そのとき、固有値のずれは状態ごとにちがい、吸う光の振動数も変わります。
  ]
]
