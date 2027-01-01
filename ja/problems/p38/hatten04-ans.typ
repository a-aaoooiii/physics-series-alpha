#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：すぼまる波束の幅 ±s(t)。横は u₀t/s₀（0〜2）、縦は x/s₀。s_min = s₀/4 の場合：(s/s₀)² = 1 − 2q + (16/15)q²（q = u₀t/s₀）。灰色の破線は古典的な粒子の集まり ±|1 − q|
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.6
  let sy = 1.08
  let st = (paint: c.sub, thickness: 0.5pt)
  let s(q) = calc.sqrt(1 - 2 * q + 16 / 15 * q * q)
  let n = 80
  let up = range(n + 1).map(i => { let q = 2 * i / n; (q * sx, s(q) * sy) })
  let lo = range(n + 1).map(i => { let q = 2 * (n - i) / n; (q * sx, -s(q) * sy) })
  line(..up, ..lo, close: true, fill: c.blue-l, stroke: none)
  line(..up, stroke: (paint: c.blue, thickness: 1.4pt))
  line(..lo, stroke: (paint: c.blue, thickness: 1.4pt))
  let cl = (paint: c.sub, thickness: 0.9pt, dash: "dashed")
  line((0, sy), (2 * sx, -sy), stroke: cl)
  line((0, -sy), (2 * sx, sy), stroke: cl)
  line((-0.1, 0), (2.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25 * sy), (0, 1.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.15 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((0, 1.3 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$s_0$])
  content((-0.12, -sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-s_0$])
  let qm = 15 / 16
  line((qm * sx, 0.02), (qm * sx, 0.25 * sy), stroke: (paint: c.orange, thickness: 1.2pt))
  line((qm * sx, 0.27 * sy), (qm * sx, 0.66 * sy), stroke: (paint: c.orange, thickness: 0.5pt))
  content((qm * sx, 0.68 * sy), anchor: "south", lab(size: 8pt, fill: c.orange)[$s_"min"$])
  content((1.55 * sx, 1.12 * sy), anchor: "center", lab(size: 8pt, fill: c.blue)[波束の幅 $plus.minus s(t)$])
  content((1.02 * sx, -0.62 * sy), anchor: "north", lab(size: 8pt, fill: c.sub)[古典的な粒子の集まり])
})

#solution([4], level: "hatten", title: [波束の幅が従う運動方程式], aim: [形の決まった波動関数をシュレディンガー方程式に入れ、$x^2$ の係数と定数項をくらべて、幅だけの方程式を取り出すこと。その方程式を、力学の運動方程式と同じ道具（保存量、つり合い、小さな振動）で読むこと。], fuda: "38-5, 38-6, 38-10, 3-11", back: [第5節の確率流と連続の式、第6節の定常状態、第10節の波束の広がり、第3巻の平衡点のまわりの小さな振動])[
  #plan[
    確率密度の形は $s$ だけで決まり、流れは位相 $beta x^2$ で決まります。この2つを確率の連続の式で結ぶと、$beta$ が $s$ と $dot(s)$ で書けます。次に、波動関数を方程式に入れ、$x^2$ の係数と定数項をくらべて、$s$ と $gamma$ の方程式を取り出します。

    できた方程式は、1つの粒子の運動方程式と同じ形です。(2) では、$dot(s)$ をかけて積分し、エネルギーにあたる保存量を作ります。(3) では、つり合いの幅を求め、そのまわりで1次の近似をします。
  ]
  #solve[
    #strong[(1)]　#strong[$beta$ を決める]　$psi$ の位相は $beta x^2 + gamma$ で、その $x$ での微分は $2 beta x$ です。確率流は、確率密度 $rho = abs(psi)^2$ に $ℏ \/ m$ と位相の微分をかけたものなので
    $ j = (2 ℏ beta x) / m rho, quad rho = 1 / (sqrt(2 pi) s) ee^(-x^2 \/ (2 s^2)) $
    です。$partial rho \/ partial x = -(x \/ s^2) rho$ を使って、$rho$ の時刻での微分と、$j$ の場所での微分を計算します。
    $ (partial rho) / (partial t) = (-dot(s) / s + (x^2 dot(s)) / s^3) rho = -dot(s) / s (1 - x^2 / s^2) rho, quad (partial j) / (partial x) = (2 ℏ beta) / m (1 - x^2 / s^2) rho $
    確率の連続の式 $partial rho \/ partial t + partial j \/ partial x = 0$ がどの $x$ でも成り立つので
    $ beta = (m dot(s)) / (2 ℏ s) $
    です。広がっているとき（$dot(s) > 0$）は $beta > 0$、すぼまっているときは $beta < 0$ です。

    #strong[方程式に入れる]　$psi$ の指数を $x$ と $t$ で微分します。$mu = ii beta - 1 \/ (4 s^2)$ とおくと、指数の $x$ を含む部分は $mu x^2$ なので
    $ (partial psi) / (partial x) = 2 mu x psi, quad (partial^2 psi) / (partial x^2) = (2 mu + 4 mu^2 x^2) psi $
    です。時刻の微分では、前の係数 $s^(-1 \/ 2)$ からも項が出て
    $ (partial psi) / (partial t) = (-dot(s) / (2 s) + dot(mu) x^2 + ii dot(gamma)) psi $
    です。これらをシュレディンガー方程式に入れて $psi$ で割ると
    $ ii ℏ (-dot(s) / (2 s) + dot(mu) x^2 + ii dot(gamma)) = -ℏ^2 / (2 m) (2 mu + 4 mu^2 x^2) + 1 / 2 m omega^2 x^2 $
    となります。両辺とも $x$ の2次式で、どの $x$ でも等しいので、$x^2$ の係数どうし、定数項どうしが等しくなります。

    #strong[$x^2$ の係数の実部]　$mu^2 = 1 \/ (16 s^4) - beta^2 - ii beta \/ (2 s^2)$ です。$ii ℏ dot(mu)$ の実部は $-ℏ dot(beta)$ なので
    $ -ℏ dot(beta) = -(2 ℏ^2) / m (1 / (16 s^4) - beta^2) + 1 / 2 m omega^2 $
    です。左辺の $dot(beta)$ と右辺の $beta^2$ に、$beta = m dot(s) \/ (2 ℏ s)$ を入れます。
    $ -m / 2 (dot.double(s) / s - dot(s)^2 / s^2) = -ℏ^2 / (8 m s^4) + (m dot(s)^2) / (2 s^2) + 1 / 2 m omega^2 $
    $dot(s)^2$ の項は、両辺で同じ $m dot(s)^2 \/ (2 s^2)$ なので消えます。残りに $-2 s \/ m$ をかけると、示したかった方程式になります。
    $ dot.double(s) = -omega^2 s + ℏ^2 / (4 m^2 s^3) $

    #strong[定数項の実部]　左辺は $-ℏ dot(gamma)$、右辺は $-(ℏ^2 \/ (2 m)) dot 2 dot (-1 \/ (4 s^2)) = ℏ^2 \/ (4 m s^2)$ なので
    $ dot(gamma) = -ℏ / (4 m s^2) $
    です。なお、$x^2$ の係数と定数項の虚部をくらべると、どちらからも $beta = m dot(s) \/ (2 ℏ s)$ が出ます。連続の式から求めたものと同じです。

    #kotae[$beta = m dot(s) \/ (2 ℏ s)$、$dot(gamma) = -ℏ \/ (4 m s^2)$。$s$ の方程式は、$x^2$ の係数の実部から出る。]

    #strong[(2)]　#strong[保存量]　$omega = 0$ では $dot.double(s) = ℏ^2 \/ (4 m^2 s^3)$ です。両辺に $dot(s)$ をかけると、左辺は $dot(s)^2 \/ 2$ の、右辺は $-ℏ^2 \/ (8 m^2 s^2)$ の時刻での微分になります。したがって
    $ 1 / 2 dot(s)^2 + ℏ^2 / (8 m^2 s^2) = "一定" $
    です。幅がいちばん小さいときは $dot(s) = 0$ なので、初めの値とくらべて
    $ ℏ^2 / (8 m^2 s_"min"^2) = 1 / 2 u_0^2 + ℏ^2 / (8 m^2 s_0^2), quad 1 / s_"min"^2 = 1 / s_0^2 + (4 m^2 u_0^2) / ℏ^2 $
    です。右辺は $1 \/ s_0^2$ より大きいので、$s_"min"$ はたしかに $s_0$ より小さくなっています。

    #strong[数値]　2つの項のうち、大きいほうを調べます。
    $ (2 m u_0) / ℏ = (2 times 1.44 times 10^(-25) times 1.0 times 10^(-3)) / (1.055 times 10^(-34)) approx 2.7 times 10^6 space "m"^(-1), quad 1 / s_0 = 1.0 times 10^5 space "m"^(-1) $
    2乗して足すので、$1 \/ s_0$ の分は無視できて、最小の幅は次の値になります。
    $ s_"min" approx ℏ / (2 m u_0) approx 3.7 times 10^(-7) "m" = 0.37 "μm" $

    #strong[1点に集まらない理由]　運動エネルギーの期待値を求めます。$chevron.l p^2 chevron.r = ℏ^2 integral abs(partial psi \/ partial x)^2 dif x$ に、$abs(partial psi \/ partial x)^2 = 4 abs(mu)^2 x^2 rho$、$abs(mu)^2 = beta^2 + 1 \/ (16 s^4)$、$chevron.l x^2 chevron.r = s^2$ を入れると
    $ (chevron.l p^2 chevron.r) / (2 m) = (2 ℏ^2 s^2) / m (beta^2 + 1 / (16 s^4)) = 1 / 2 m dot(s)^2 + ℏ^2 / (8 m s^2) $
    です。これは、上の保存量の $m$ 倍です。

    第1項は、内向きや外向きの流れの分です。第2項は、流れがなくても残る、せまい波束がもつ分で、幅を小さくするほど $1 \/ s^2$ で大きくなります。力がはたらかないので、和は一定です。すぼまるにつれて、流れの分が第2項へ移り、流れの分を使い切ったところで、すぼまりは止まります。幅を0にするには限りなく大きな運動エネルギーが要るので、1点には集まれません。

    古典的な粒子の集まりには、第2項がありません。どの粒子も、時刻 $s_0 \/ u_0 = 10$~ms に中心に着きます（図1の破線）。

    #zu([1], fig1, [すぼまる波束の幅（青）と、同じ速さですぼまる古典的な粒子の集まり（灰色の破線）。見やすいように、$s_"min" = s_0 \/ 4$ となる場合を描いた。波束は、いちばん細くなったあと、また広がる。])

    #strong[$u_0 = 0$ のとき]　$s = s_0 sqrt(1 + (t \/ t_0)^2)$、$t_0 = 2 m s_0^2 \/ ℏ$ が、方程式と初めの条件を満たすことを確かめます。$s^2 = s_0^2 + s_0^2 t^2 \/ t_0^2$ を微分すると $s dot(s) = s_0^2 t \/ t_0^2$ なので、$t = 0$ で $s = s_0$、$dot(s) = 0$ です。もう1回微分して
    $ dot(s)^2 + s dot.double(s) = s_0^2 / t_0^2, quad s dot.double(s) = s_0^2 / t_0^2 - (s_0^4 t^2) / (t_0^4 s^2) = s_0^2 / (t_0^2 s^2) (s^2 - (s_0^2 t^2) / t_0^2) = s_0^4 / (t_0^2 s^2) $
    です。$s_0^4 \/ t_0^2 = ℏ^2 \/ (4 m^2)$ なので、$dot.double(s) = ℏ^2 \/ (4 m^2 s^3)$ となり、方程式を満たします。

    #kotae[$1 \/ s_"min"^2 = 1 \/ s_0^2 + 4 m^2 u_0^2 \/ ℏ^2$ で、数値は 0.37 μm。\ 運動エネルギーのうち $ℏ^2 \/ (8 m s^2)$ の分は、幅を0にすると限りなく大きくなるので、1点には集まれない。]

    #strong[(3)]　#strong[幅の変わらない波束]　$dot.double(s) = 0$、$dot(s) = 0$ となる幅を $s_*$ とすると
    $ omega^2 s_* = ℏ^2 / (4 m^2 s_*^3), quad s_* = sqrt(ℏ / (2 m omega)) $
    です。このとき $beta = 0$ で、$gamma$ の変わり方は
    $ dot(gamma) = -ℏ / (4 m s_*^2) = -ℏ / (4 m) dot (2 m omega) / ℏ = -omega / 2 $
    と一定です。$gamma(0) = 0$ とすれば
    $ psi = 1 / (2 pi s_*^2)^(1 \/ 4) ee^(-m omega x^2 \/ (2 ℏ)) ee^(-ii omega t \/ 2) $
    です。$phi(x) ee^(-ii E t \/ ℏ)$ の形なので定常状態で、エネルギーは $E = ℏ omega \/ 2$ です。

    #strong[小さな振動]　$s = s_* + eta$ とおき、$eta$ は $s_*$ よりずっと小さいとします。$eta$ について1次までの近似では、$1 \/ (s_* + eta)^3 approx (1 \/ s_*^3)(1 - 3 eta \/ s_*)$ です。これを幅の方程式に入れると
    $ dot.double(eta) = -omega^2 (s_* + eta) + ℏ^2 / (4 m^2 s_*^3) (1 - (3 eta) / s_*) = -omega^2 eta - (3 ℏ^2) / (4 m^2 s_*^4) eta $
    です。つり合いの条件から、$eta$ を含まない項は消えました。同じ条件から $ℏ^2 \/ (4 m^2 s_*^4) = omega^2$ なので
    $ dot.double(eta) = -omega^2 eta - 3 omega^2 eta = -4 omega^2 eta $
    です。幅は、角振動数 $2 omega$ で振動します。

    #strong[$2 omega$ になる理由]　ばねにつながれた古典的な粒子は、どこからどんな速さで始めても、周期 $2 pi \/ omega$ の半分だけたつと、位置と速度の符号が両方とも変わります。粒子の集まりで見れば、左右がそっくり入れかわります。

    中心が原点で左右対称な分布なら、左右が入れかわっても、幅は同じです。だから、幅は半周期ごとに元に戻り、1周期に2回振動します。波束では、方程式に $ℏ$ の項が加わりますが、上の計算は、それでも $2 omega$ が変わらないことを示しています。

    #kotae[$s_* = sqrt(ℏ \/ (2 m omega))$ の波束は、$E = ℏ omega \/ 2$ の定常状態。\ 幅の小さな振動の角振動数は $2 omega$。左右が入れかわっても幅は同じなので、半周期で元に戻る。]
  ]
  #verify(
    unit: [$ℏ \/ m$ の単位は m²/s なので、$ℏ^2 \/ (m^2 s^3)$ は (m⁴/s²) ÷ m³ $=$ m/s² で、$dot.double(s)$ と同じです。],
    limit: [$ℏ -> 0$ とすると、(2) では $s_"min" -> 0$ で、古典的な粒子の集まりのように1点に集まります。(3) では $s_* -> 0$、$E -> 0$ で、谷の底に止まります。],
    number: [(3) の波束のエネルギーを、期待値からも計算します。運動エネルギーは $ℏ^2 \/ (8 m s_*^2) = ℏ omega \/ 4$、ポテンシャルエネルギーは $m omega^2 s_*^2 \/ 2 = ℏ omega \/ 4$ で、和は $ℏ omega \/ 2$ です。位相の回り方から読んだ値と一致します。],
  )
  #pitfall[
    #slip([$psi$ の指数を $-x^2 \/ (2 s^2)$ として計算する], [標準偏差 $s$ は、$abs(psi)^2$ についての約束です。], [幅の方程式の第2項が4倍になり、(2) の最小の幅が約2倍の 0.73 μm と出ます。$u_0 = 0$ のときに、広がりの式へ戻らないことで気づけます。])
    #slip([(1) で、$beta$ が時刻で変わることを忘れ、$dot(beta)$ の項を落とす], [幅が変われば、位相の曲がり方も変わります。], [$dot.double(s)$ の出ない式 $dot(s)^2 = ℏ^2 \/ (4 m^2 s^2) - omega^2 s^2$ になります。$omega = 0$ では $dot(s)$ が0になれず、初めの速さ $u_0$ も自由に選べないので、気づけます。])
    #slip([(3) で、$ℏ^2 \/ (4 m^2 s^3)$ を一定とみなし、振動の角振動数を $omega$ とする], [幅を少しずらすと、この項も変わります。], [角振動数は、$2 omega$ の半分になります。$s$ を大きくすると、ばねの項の大きさは増え、$ℏ$ の項は減ります。どちらも元の幅へ戻す向きなので、$omega$ より速く振動するはずだと気づけます。])
  ]
  #further[
    $omega > 0$ では、$s^2$ の変化は、振れが小さくなくても、ちょうど角振動数 $2 omega$ の単振動です。中心も動く波束は、第40巻第10節「コヒーレント状態」で扱います。幅をせまくすると運動エネルギーが増えることは、第39巻第8節「不確定性関係」で、どんな波動関数でも成り立つ不等式にまとめます。
  ]
]
