#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ε_r の極（×）と零点（○）は、どれも下半分。上半分の ω から下半分の点 a を引いた差の偏角は、0 と π のあいだに収まる
// 位置は ω0 = 1、ωp² = 1.25、γ = 0.7（見やすく大きくした）：極 ±√(1 − 0.1225) − 0.35i、零点 ±√(2.25 − 0.1225) − 0.35i
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.45
  line((-2.75, 0), (3.0, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.95), (0, 1.95), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$op("Re") omega$])
  content((0, 2.0), anchor: "south", lab(size: 8pt, fill: c.sub)[$op("Im") omega$])
  rect((-2.6, 0.0), (2.75, 1.8), fill: c.blue-l.transparentize(50%), stroke: none)
  let yy = -0.35 * s
  let pa = 0.9367 * s
  let za = 1.4586 * s
  let q = 0.09
  for g in (1, -1) {
    line((g * pa - q, yy - q), (g * pa + q, yy + q), stroke: (paint: c.red, thickness: 1.4pt))
    line((g * pa - q, yy + q), (g * pa + q, yy - q), stroke: (paint: c.red, thickness: 1.4pt))
    circle((g * za, yy), radius: 0.09, stroke: (paint: c.orange, thickness: 1.4pt), fill: white)
  }
  // 極 ω+ から、上半分の点 ω への矢印と偏角
  let w = (0.35, 1.25)
  arr((pa, yy), w, color: c.blue, w: 1pt, s: 0.5)
  circle(w, radius: 0.05, fill: c.ink, stroke: none)
  content((w.at(0) - 0.06, w.at(1) + 0.06), anchor: "south-east", lab(size: 8.5pt)[$omega$])
  line((pa, yy), (pa + 0.55, yy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  let an = calc.atan2(w.at(0) - pa, w.at(1) - yy)
  arc((pa, yy), start: 0deg, stop: an, radius: 0.3, anchor: "origin", stroke: (paint: c.blue, thickness: 0.8pt))
  content((pa + 0.36, yy + 0.3), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$theta$])
  content((-pa, yy - 0.16), anchor: "north", lab(size: 8pt, fill: c.red)[極])
  content((-za, yy - 0.16), anchor: "north", lab(size: 8pt, fill: c.orange)[零点])
  content((-1.4, 1.0), lab(size: 8pt, fill: c.sub)[上半分には、\ 極も零点もない])
})

#solution([5], level: "hatten", title: [信号の先頭は、光より速く進まない], aim: [平方根を含む関数を、極と零点の位置から1価に選ぶこと。証明で使った性質と使わなかった性質を分けて、群速度との関係を説明すること。], fuda: "25-2, 25-7, 25-11, 25-12", back: [第2節の分岐点、第11節のジョルダンの補題、第12節の因果律と極の位置、第23巻第6・7節の複素屈折率と群速度])[
  #plan[
    上半分の平面で閉じて、1周の積分を0にするのが目標です。そのためにまず、指数の肩にある $tilde(n) = sqrt(epsilon_upright(r))$ の値が、上半分で1つに決まることを確かめます。平方根の値が入れかわるのは、極か零点のまわりを回るときです。どちらも下半分にあれば、上半分の中では回れません。

    (2) では、指数を「真空の分 $ee^(ii omega (x \/ c - t))$」と「物質による残り」に分けます。残りの部分が大きな半円の上で1に近づけば、閉じる側は $x \/ c - t$ の符号だけで決まります。
  ]
  #solve[
    #strong[(1)]　#strong[極と零点]　$epsilon_upright(r)$ を通分します。
    $ epsilon_upright(r) = (omega_0^2 + omega_upright(p)^2 - omega^2 - ii gamma omega) / (omega_0^2 - omega^2 - ii gamma omega) = (omega^2 + ii gamma omega - (omega_0^2 + omega_upright(p)^2)) / (omega^2 + ii gamma omega - omega_0^2) $
    分母も分子も、$B$ を正の定数として、$omega^2 + ii gamma omega - B = 0$ の形の2次方程式で0になる点を決めます。解は次のとおりです。
    $ omega = -(ii gamma) / 2 plus.minus sqrt(B - gamma^2 / 4) $
    $B > gamma^2 \/ 4$ なら、虚部はどちらも $-gamma \/ 2$ です。$B <= gamma^2 \/ 4$ なら、解は $-ii (gamma \/ 2 plus.minus sqrt(gamma^2 \/ 4 - B))$ で、かっこの中はどちらも正です。だから、どんな $gamma > 0$ でも、虚部は負です。

    極は $B = omega_0^2$、零点は $B = omega_0^2 + omega_upright(p)^2$ の場合で、4つとも下半分にあります（図1）。

    #zu([1], fig1, [$epsilon_upright(r)$ の極（×）と零点（○）。$omega$ が上半分にあるかぎり、下半分の点から $omega$ へ引いた矢印の偏角 $theta$ は、0と $pi$ のあいだに収まる。])

    #strong[1価に選べること]　極を $a_1$、$a_2$、零点を $b_1$、$b_2$ とすると、$epsilon_upright(r)$ は次のように因数分解できます。
    $ epsilon_upright(r) = ((omega - b_1)(omega - b_2)) / ((omega - a_1)(omega - a_2)) $
    $a$ を、下半分の点の1つとします。$omega$ が実軸か上半分にあると、差 $omega - a$ の虚部は正です。だから、偏角 $theta$ を $0 < theta < pi$ の範囲から、切れ目なく選べます。$omega$ が上半分の中をどう動いても、$a$ のまわりを1周することはないので、$theta$ はもとの値からずれません。

    そこで $sqrt(omega - a) = abs(omega - a)^(1 \/ 2) ee^(ii theta \/ 2)$ と決めると、実軸と上半分で、値が1つに決まる正則な関数になり、0にもなりません。4つの因数の平方根を、この決め方で選んでかけ合わせます。
    $ tilde(n)(omega) = (sqrt(omega - b_1) sqrt(omega - b_2)) / (sqrt(omega - a_1) sqrt(omega - a_2)) $
    2乗すると $epsilon_upright(r)$ に戻り、実軸と上半分で1価の正則な関数です。

    #strong[遠くで1に近づくこと]　$abs(omega)$ が大きいと、4つの差の絶対値の比は1に近づき、偏角はどれも $omega$ の偏角に近づきます。$tilde(n)$ の偏角は、（零点の2つの和 $-$ 極の2つの和）の半分なので、0に近づきます。だから $tilde(n) -> 1$ です。平方根の選び方には、全体の符号の自由がありますが、この選び方なら $-1$ ではなく1に近づきます。

    #kotae[極も零点も下半分。上半分の $omega$ からは、どの点のまわりも回れないので、偏角 $0 < theta < pi$ で4つの因数の平方根を決められる。遠くでは偏角が打ち消し合い、$tilde(n) -> 1$。]

    #strong[(2)]　#strong[積分で書く]　$x = 0$ の電場 $f(t)$ のフーリエ変換を求めます。$ee^(-eta t)$ をかけたので、$t -> infinity$ で0になり、積分は収束します。
    $ tilde(f)(omega) = integral_0^infinity E_0 ee^(-ii Omega t - eta t) ee^(ii omega t) dif t = (-E_0) / (ii (omega - Omega) - eta) = (ii E_0) / (omega - Omega + ii eta) $
    最後は、分母と分子に $-ii$ をかけました。極は $omega = Omega - ii eta$ で、実軸のすぐ下にあります。それぞれの成分は $ee^(ii omega (tilde(n) x \/ c - t))$ の形で進むので、足し合わせます。
    $ E(x, t) = integral_(-infinity)^infinity tilde(f)(omega) ee^(ii omega (tilde(n) x \/ c - t)) (dif omega) / (2 pi) $
    $x = 0$ では $f(t)$ に戻ります。

    (1) で選んだ $tilde(n)$ が、進むにつれて弱まる波になっていることも確かめます。実数の $omega > 0$ では、$tilde(n)^2 = epsilon_upright(r)$ の虚部が正なので、$tilde(n)$ は実数になりません。$tilde(n)$ が1に近い遠くでは虚部が正で、途中で実軸をまたげないので、どの $omega > 0$ でも正です。

    $omega < 0$ では、同じ理由で虚部が負です。だから $omega tilde(n)$ の虚部は、どちらの側でも正で、どの成分も、進むにつれて弱まります。

    #strong[指数を分ける]　$tau = x \/ c - t$ とおきます。
    $ tilde(f)(omega) ee^(ii omega (tilde(n) x \/ c - t)) = ee^(ii omega tau) g(omega), quad g(omega) = tilde(f)(omega) ee^(ii omega (tilde(n) - 1) x \/ c) $
    $g$ が、遠くの半円の上で小さくなるかを調べます。$tilde(n)^2 - 1 = (tilde(n) - 1)(tilde(n) + 1)$ を使います。
    $ omega (tilde(n) - 1) = omega / (tilde(n) + 1) dot omega_upright(p)^2 / (omega_0^2 - omega^2 - ii gamma omega) approx -omega_upright(p)^2 / (2 omega) $
    この値は $abs(omega) -> infinity$ で0に近づくので、$g$ の指数関数の部分は1に近づきます。$tilde(f)$ は $E_0 \/ abs(omega)$ のように小さくなるので、半円の上の $abs(g)$ の最大値は、$R -> infinity$ で0に近づきます。

    #strong[閉じる]　$t < x \/ c$ なら $tau > 0$ です。$ee^(ii omega tau)$ は上半分の平面で小さくなるので、上に半円を足して閉じます。ジョルダンの補題から、半円に沿う積分は0に近づきます。

    $g$ の中で正則でなくなるのは、$tilde(f)$ の極 $Omega - ii eta$ と、$tilde(n)$ の極と零点で、すべて下半分にあります。閉じた道の内側には何もないので、コーシーの積分定理から1周の積分は0です。だから、実軸の積分も0です。
    $ E(x, t) = 0 quad (t < x / c) $
    これはどの $eta > 0$ でも成り立つので、$eta -> 0$ としても0です。

    #kotae[$E(x, t) = integral tilde(f) ee^(ii omega (tilde(n) x \/ c - t)) dif omega \/ (2 pi)$、$tilde(f) = ii E_0 \/ (omega - Omega + ii eta)$。$omega (tilde(n) - 1) -> 0$ なので、$t < x \/ c$ なら上で閉じられ、上半分に特異点がないので0。]

    #strong[(3)]　#strong[時間]　先頭は、$t = x \/ c$ より前には届きません。$c$ で進むときの時間は、次のとおりです。
    $ (3.0 times 10^(-2)) / (3.0 times 10^8) = 1.0 times 10^(-10) "s" $
    $t$ が $x \/ c$ をこえると、上では閉じられなくなり、電場が現れます。先頭が届くのは、この時刻です。

    おもな波は、角振動数が $Omega$ の近くの成分が重なったもので、群速度で進みます。$Omega$ が $omega_0$ よりずっと小さいと、屈折率は振動数でほとんど変わらないので、群屈折率も約 1.5 です。だから、およそ $1.5 times 10^(-10)$~s かかります。先頭とおもな波の差は、約 $5 times 10^(-11)$~s です。

    #strong[先頭が遅れない理由]　電場が急に始まる瞬間には、とても速い変化、つまり、とても大きな $abs(omega)$ の成分が集まっています。電子には質量があるので、$omega_0$ や $omega_upright(p)$ よりずっと速い振動にはついていけません。そういう成分にとって、物質は真空と同じで、$tilde(n) approx 1$ です。(2) で、指数に残ったのが $x \/ c - t$ だったのは、このためです。

    先頭のあとから、電子が動きはじめて波を出し、もとの波と重なります。その結果として、$Omega$ の近くの成分が主役の、遅れて進む波ができあがります。

    #strong[群速度との関係]　(2) の証明で使ったのは、次の2つだけです。

    - $epsilon_upright(r)$ の極も零点も、下半分にあること。
    - $abs(omega) -> infinity$ で、$epsilon_upright(r) - 1$ が $1 \/ omega^2$ のように0に近づくこと。

    実軸の上で屈折率がどう変わるかは、使っていません。群速度は、ある振動数の近くでの $upright(d)(n omega) \/ upright(d) omega$ で決まり、波のかたまりの山がどう動くかを表すだけです。山は、すでに届いている前のほうの部分から作り直されるので、$c$ より速く動いて見えることがあります。それでも、$t < x \/ c$ の電場は0のままで、山が先頭を追いこすことはありません。

    #kotae[先頭は $1.0 times 10^(-10)$~s、おもな波はおよそ $1.5 times 10^(-10)$~s。速い変化には電子がついていけず、先頭にとって物質は真空と同じ。(2) は極と零点の位置と、$abs(omega) -> infinity$ のようすだけで決まり、群速度の値を使わないので、食いちがわない。]
  ]
  #verify(
    unit: [$omega (tilde(n) - 1) x \/ c$ は (1/s) × m ÷ (m/s) で、単位がありません。$omega_upright(p)^2 \/ (2 omega)$ は 1/s で、$omega$ と同じ単位です。],
    limit: [物質がない場合（$omega_upright(p) = 0$）は $tilde(n) = 1$ で、$E(x, t) = f(t - x \/ c)$ です。$t < x \/ c$ で0になり、形を変えずに $c$ で進みます。],
    number: [$omega_upright(p)^2 = 1.25 omega_0^2$ なら、$omega -> 0$ の屈折率は $sqrt(1 + 1.25) = 1.5$ です。$omega = 100 omega_0$ では、$tilde(n) - 1 approx -1.25 \/ (2 times 10^4) approx -6 times 10^(-5)$ で、ほとんど1です。],
  )
  #pitfall[
    #slip([閉じる側を、$t$ の符号だけで決める], [$ee^(ii omega tilde(n) x \/ c)$ も、遠くでは $ee^(ii omega x \/ c)$ のように振る舞います。大きさを決めるのは $x \/ c - t$ です。], [$t > 0$ だから下で閉じる、とすると、極や $tilde(n)$ の分岐点が内側に残り、$0 < t < x \/ c$ の電場を0と言えません。])
    #slip([極が下半分にあることだけを確かめて、$tilde(n)$ も上半分で正則だとする], [平方根は、零点のまわりを1周しても符号が変わります。], [たとえば $sqrt(omega - ii)$ には極がないのに、上半分の点 $ii$ を囲む円を1周すると、値が $-1$ 倍になります。零点の位置も調べる必要があります。])
    #slip([信号の先頭も、屈折率 1.5 の速さ $c \/ 1.5$ で進むとする], [屈折率 1.5 は、ゆっくりした振動の成分だけの値です。], [先頭が $1.5 times 10^(-10)$~s となり、(2) で電場が0だと示せた範囲 $t < 1.0 times 10^(-10)$~s との差を説明できません。$omega -> infinity$ で $tilde(n) -> 1$ となることを見直すと気づけます。])
  ]
  #further[
    先頭では、電場は弱められずに $E_0$ だけとびます。ただし、そこから変わりはじめるまでの時間はおよそ $2 c \/ (omega_upright(p)^2 x)$ で、紫外線に共鳴のあるガラスの 3 cm では、$10^(-22)$~s もありません。光より速い信号が、なぜ因果律とぶつかるのかは、第29巻第5節「時空図」で見ます。
  ]
]
