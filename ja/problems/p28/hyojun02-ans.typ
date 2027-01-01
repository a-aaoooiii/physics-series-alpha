#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：球面を通る瞬間の電力 P/<P>。kr = 1（青）と、kr → ∞（橙の破線）。横は ωt_r
#let fig-power = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 0.95
  let st = (paint: c.sub, thickness: 0.5pt)
  let hp = calc.pi
  line((-0.25, 0), (2 * hp * sx + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.75), (0, 2.95), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2 * hp * sx + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega t_upright(r)$])
  content((0, 3.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$P(r, t) \/ chevron.l P chevron.r$])
  line((0, sy), (2 * hp * sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  for (k, tx) in ((0.5, [$pi \/ 2$]), (1, [$pi$]), (1.5, [$3 pi \/ 2$]), (2, [$2 pi$])) {
    line((k * hp * sx, -0.06), (k * hp * sx, 0.06), stroke: st)
    content((k * hp * sx, if k == 1 or k == 2 { -0.45 } else { -0.14 }), anchor: "north", lab(size: 8pt, fill: c.sub)[#tx])
  }
  for k in (1, 2) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  curve(q => (q * sx, sy * (1 + calc.cos(2 * q))), 0, 2 * hp, n: 160, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  curve(q => (q * sx, sy * (1 - calc.cos(2 * q) + calc.sin(2 * q))), 0, 2 * hp, n: 160, stroke: (paint: c.blue, thickness: 1.4pt))
  content((3 * hp / 8 * sx, 2.42 * sy + 0.06), anchor: "south", lab(fill: c.blue)[$k r = 1$])
  content((2 * hp * sx + 0.1, 2 * sy), anchor: "west", lab(fill: c.orange)[$k r -> infinity$])
})

#solution([2], level: "hyojun", title: [どの球面でも、平均の電力は同じ], aim: [近くの項も残した場から球面を通る電力を求め、時間平均で消える項と残る項を、微分の形で見分けること。近くのエネルギーの行き来を、瞬間の電力から読むこと。], fuda: "28-2, 28-3, 28-4, 3-10", back: [第2節のポテンシャル、第3節の電場の求め方、第4節の放射電力、第3巻第10節の時間平均])[
  #plan[
    ポテンシャルから $E_theta$ を求め、ポインティングベクトルの外向きの成分 $E_theta B_phi \/ mu_0$ を球面で積分します。積は6つの項になりますが、1つずつ平均するより、「何かの時間微分」の形にまとまる項を先に探すほうが見通しがよくなります。周期運動では、時間微分の1周期の平均は0だからです。残った項が、外へ運ばれるエネルギーです。
  ]
  #solve[
    #strong[(1)]　$bold(E) = -nabla phi - partial bold(A) \/ partial t$ の $hat(bold(theta))$ 成分をとります。勾配の $hat(bold(theta))$ 成分は $(1 \/ r) partial phi \/ partial theta$ です。$t_upright(r)$ は $theta$ によらないので、$cos theta$ だけを微分します。
    $ -1 / r (partial phi) / (partial theta) = (sin theta) / (4 pi epsilon_0) (p / r^3 + dot(p) / (r^2 c)) $
    $bold(e)_z$ の $hat(bold(theta))$ 成分は $-sin theta$ なので、$bold(A)$ からの分は、$mu_0 = 1 \/ (epsilon_0 c^2)$ を使って
    $ -(partial A_theta) / (partial t) = (mu_0 dot.double(p) sin theta) / (4 pi r) = (sin theta) / (4 pi epsilon_0) dot.double(p) / (r c^2) $
    です。2つを足すと、問題文の式になります。

    ポインティングベクトルは $bold(S) = bold(E) times bold(B) \/ mu_0$ です。電場の $hat(bold(r))$ 成分がつくる分は、$hat(bold(r)) times hat(bold(phi)) = -hat(bold(theta))$ の向きで、球面にそっています。球面を通りぬけるのは $hat(bold(r))$ の向きの流れなので、$hat(bold(theta)) times hat(bold(phi)) = hat(bold(r))$ となる $E_theta$ の分だけが残ります。
    #kotae[2つの分を足すと、問題文の $E_theta$ になる。$hat(bold(r))$ 成分がつくるエネルギーの流れは球面にそうので、球面を通らない。]

    #strong[(2)]　半径 $r$ の球面の面積要素は $r^2 dif Omega$ です。$E_theta B_phi$ には $sin^2 theta$ がかかるので
    $ P(r, t) = integral (E_theta B_phi) / mu_0 r^2 dif Omega = r^2 / (16 pi^2 epsilon_0) (8 pi) / 3 (p / r^3 + dot(p) / (r^2 c) + dot.double(p) / (r c^2)) (dot(p) / r^2 + dot.double(p) / (r c)) $
    です。係数は $1 \/ (6 pi epsilon_0)$ にまとまります。かっこを展開し、$r$ のべきでそろえると
    $ P(r, t) = 1 / (6 pi epsilon_0) [(p dot(p)) / r^3 + (p dot.double(p) + dot(p)^2) / (r^2 c) + (2 dot(p) dot.double(p)) / (r c^2) + dot.double(p)^2 / c^3] $
    になります。はじめの3つは、積の微分から、どれも時間微分の形です。
    $ p dot(p) = (dif) / (dif t) (p^2 / 2), quad p dot.double(p) + dot(p)^2 = (dif) / (dif t) (p dot(p)), quad 2 dot(p) dot.double(p) = (dif) / (dif t) (dot(p)^2) $
    $p$ は周期運動なので、$p^2$、$p dot(p)$、$dot(p)^2$ は1周期でもとの値に戻ります。時間微分の平均は（増えた量）÷（周期）なので、0です。残るのは4つ目だけです。

    $dot.double(p)^2 = omega^4 p_0^2 cos^2 omega t_upright(r)$ の平均は $omega^4 p_0^2 \/ 2$ なので
    $ chevron.l P chevron.r = (chevron.l dot.double(p)^2 chevron.r) / (6 pi epsilon_0 c^3) = (p_0^2 omega^4) / (12 pi epsilon_0 c^3) = (mu_0 p_0^2 omega^4) / (12 pi c) $
    です。$r$ が消えたので、どの球面でも同じ値です。
    #kotae[$chevron.l P chevron.r = mu_0 p_0^2 omega^4 \/ (12 pi c)$。$r$ を含む項は、どれも時間微分の形で、平均が0になる。]

    #strong[(3)]　$q = omega t_upright(r)$、$x = k r$ とおきます。$p = p_0 cos q$、$dot(p) = -omega p_0 sin q$、$dot.double(p) = -omega^2 p_0 cos q$ を、(2) の4つの項に入れます。$2 sin q cos q = sin 2 q$、$cos^2 q - sin^2 q = cos 2 q$ を使い、共通の $omega^4 p_0^2 \/ (2 c^3)$ をくくり出すと、4つの項は順に次のようになります。
    $ -(sin 2 q) / x^3, quad -(2 cos 2 q) / x^2, quad (2 sin 2 q) / x, quad 1 + cos 2 q $
    くくり出した量に $1 \/ (6 pi epsilon_0)$ をかけると、ちょうど $chevron.l P chevron.r$ です。したがって
    $ (P(r, t)) / (chevron.l P chevron.r) = 1 + (1 - 2 / x^2) cos 2 q + (2 / x - 1 / x^3) sin 2 q $
    です。同じ振動数の $cos$ と $sin$ の和は1つの $cos$ にまとまり、振れ幅は、係数の2乗の和の平方根です。
    $ C^2 = (1 - 2 / x^2)^2 + (2 / x - 1 / x^3)^2 = 1 - 4 / x^2 + 4 / x^4 + 4 / x^2 - 4 / x^4 + 1 / x^6 $
    途中の項は打ち消し合い、$1 + 1 \/ x^6$ が残ります。
    #kotae[$C = sqrt(1 + 1 \/ (k r)^6)$。]

    #strong[(4)]　$P(r, t)$ は、$chevron.l P chevron.r$ の $1 - C$ 倍から $1 + C$ 倍のあいだを、もとの2倍の振動数でゆれます。
    - $k r = 0.1$：$C = sqrt(1 + 10^6) approx 1000$ なので、最大は約 $1001$ 倍、最小は約 $-999$ 倍です。
    - $k r = 1$：$C = sqrt(2) approx 1.41$ なので、最大は約 $2.41$ 倍、最小は約 $-0.41$ 倍です（図1）。
    #zu([1], fig-power, [球面を通る瞬間の電力。$k r = 1$（青）では、内向き（負）になる時間がある。遠くの極限（橙の破線）では、負にならない。1周期の平均（点線）は、どちらも1。])

    負の値は、エネルギーが球面を内向きに通ることを表します。近くでは、平均の約1000倍の電力でエネルギーが出ていき、すぐに同じくらいの電力で戻ってきます。差し引きで、毎周期 $chevron.l P chevron.r times$（周期）の分だけが外に残ります。

    行き来しているのは、(2) の時間微分の項です。はじめの項は、双極子のまわりの静電場にたまるエネルギーが、$p^2$ とともに増えたり減ったりする分です。まわりの空間は、このエネルギーを1周期に2回借りて、2回返します。貸し借りは平均すると0で、本当に出ていく分は、どの球面でも $dot.double(p)^2$ の項が決めています。
    #kotae[$k r = 0.1$ では約 1001 倍と約 $-999$ 倍、$k r = 1$ では約 2.41 倍と約 $-0.41$ 倍。近くの場のエネルギーは球面を出たり入ったりし、1周期の差し引きが0になる。]
  ]
  #verify(
    unit: [$p dot(p) \/ (epsilon_0 r^3)$ は、$"C"^2"·m"^2"/s"$ を、$epsilon_0$ の F/m と、$r^3$ の m³ で割るので、$"C"^2"/(F·s)"$ です。$"C"^2"/F"$ は J なので、W になります。],
    limit: [$k r -> infinity$ で $C -> 1$ となり、(3) の式は $1 + cos 2 q = 2 cos^2 q$ です。遠くの場だけから求めた瞬間の電力 $mu_0 dot.double(p)^2 \/ (6 pi c)$ に戻ります。],
    other-label: [静電場のエネルギー],
    other: [静止した双極子の電場のエネルギーを、半径 $r$ の球の外で積分すると $U = p^2 \/ (12 pi epsilon_0 r^3)$ です。その時間微分は $p dot(p) \/ (6 pi epsilon_0 r^3)$ で、$k r << 1$ でいちばん大きい、(2) のはじめの項と一致します。],
  )
  #pitfall[
    #slip([$chevron.l p dot(p) chevron.r = 0$ と同じように、$chevron.l p dot.double(p) chevron.r = 0$ とする], [$p$ と $dot.double(p)$ は、位相がちょうど逆です。平均は0ではなく $-chevron.l dot(p)^2 chevron.r$ で、これが $dot(p)^2$ の項を打ち消します。], [平均の電力が $1 + 1 \/ (k r)^2$ 倍になります。$k r = 1$ で2倍、$k r = 0.1$ で101倍と、球面によって違う値になり、毎周期どこかでエネルギーが消えることになります。])
    #slip([はじめから $1 \/ r$ の項だけで計算する], [近くの球面では、$1 \/ r^2$ や $1 \/ r^3$ の項のほうがずっと大きく、瞬間の電力を決めています。], [平均は正しい値になるので、(2) では気づけません。(3) で $C = 1$ となり、$k r$ が残らないことで気づけます。])
    #slip([(4) で、最小の値は0だとする], [$C$ は、どんな $r$ でも1より大きいので、負の値になる瞬間があります。], [$k r = 1$ の式 $1 - cos 2 q + sin 2 q$ に、$q = 7 pi \/ 8$ を入れると $1 - sqrt(2) < 0$ です。])
  ]
  #further[
    (2) で使ったのは、$p$ が周期運動だということだけです。正弦波でなくても、周期運動なら、どの球面でも平均の電力は $chevron.l dot.double(p)^2 chevron.r \/ (6 pi epsilon_0 c^3)$ です。また $C > 1$ なので、どんなに遠くても、$r$ が有限なら、$P$ がわずかに負になる瞬間があります。$k r = 10$ では、$chevron.l P chevron.r$ の $-5 times 10^(-7)$ 倍ほどです。
  ]
]
