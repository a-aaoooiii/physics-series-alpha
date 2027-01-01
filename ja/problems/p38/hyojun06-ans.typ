#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(a) t = 0 の確率密度（ψ± で同じ）。(b) t = 0 の確率流 ∓sin³(πx/L)（単位 2πħ/(mL²)）。(c) 4分の1周期後の確率密度 (sinθ ± sin2θ)²/L
#let fig-three = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.5
  let th(x) = calc.pi * x
  let ax(x0, y0, y1, tl) = {
    line((x0, 0), (x0 + sx + 0.3, 0), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((x0, y0), (x0, y1), stroke: 0.6pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((x0 + sx, -0.07), (x0 + sx, 0.07), stroke: 0.5pt + c.sub)
    line((x0 + sx / 2, -0.07), (x0 + sx / 2, 0.07), stroke: 0.5pt + c.sub)
    content((x0 + 0.1, 2.75), anchor: "south-west", lab(size: 8pt, tl))
  }
  let pl(x0, f, sy, st) = line(..range(0, 101).map(i => { let x = i / 100; (x0 + x * sx, f(x) * sy) }), stroke: st)
  let s1 = 0.75
  ax(0, -0.1, 2.6, [(a) $t = 0$ の確率密度])
  pl(0, x => calc.pow(calc.sin(th(x)), 2) + calc.pow(calc.sin(2 * th(x)), 2), s1, 1.4pt + c.ink)
  content((sx / 2, 1.7), anchor: "center", lab(size: 8pt)[$psi_+$、$psi_-$ で同じ])
  let x1 = 4.6
  ax(x1, -1.35, 2.6, [(b) $t = 0$ の確率流])
  pl(x1, x => calc.pow(calc.sin(th(x)), 3), 1.1, (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  pl(x1, x => -calc.pow(calc.sin(th(x)), 3), 1.1, 1.4pt + c.blue)
  content((x1 + sx / 2, 1.4), anchor: "center", lab(size: 8pt, fill: c.orange)[$psi_-$：右へ])
  content((x1 + sx / 2, -1.38), anchor: "center", lab(size: 8pt, fill: c.blue)[$psi_+$：左へ])
  let x2 = 9.2
  ax(x2, -0.1, 2.6, [(c) 4分の1周期後の確率密度])
  pl(x2, x => calc.pow(calc.sin(th(x)) - calc.sin(2 * th(x)), 2), s1, (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  pl(x2, x => calc.pow(calc.sin(th(x)) + calc.sin(2 * th(x)), 2), s1, 1.4pt + c.blue)
  content((x2 + 0.085 * sx, 1.6), anchor: "center", lab(size: 8pt, fill: c.blue)[$psi_+$])
  content((x2 + 0.915 * sx, 1.6), anchor: "center", lab(size: 8pt, fill: c.orange)[$psi_-$])
  for (x0, dy) in ((0, 0), (x1, 0), (x2, 0)) {
    content((x0 + sx, -0.13), anchor: "north", lab(size: 8pt)[$L$])
    if x0 != x1 { content((x0 + sx / 2, -0.13), anchor: "north", lab(size: 8pt)[$L \/ 2$]) }
    content((x0 - 0.05, -0.13), anchor: "north-east", lab(size: 8pt)[$0$])
  }
})

#solution([6], level: "hyojun", title: [同じ確率密度、ちがう行き先], aim: [係数の位相が、確率密度には見えなくても、確率の流れとその後の動きを決めることを、3通りの計算で確かめること。], fuda: "38-5, 38-7, 38-8", back: [第5節の確率流、第7節の無限井戸、第8節の時間発展])[
  #plan[
    $phi_1$ と $phi_2$ は実数の関数なので、$psi_+ = (phi_1 + ii phi_2) \/ sqrt(2)$ の実部と虚部はすぐに読めます。絶対値の2乗では、実部と虚部の平方を足すので、符号のちがいが消えます。確率流では、実部と虚部を組み合わせた項が残るので、符号のちがいが残ります。

    2つの状態は、互いに共役です。だから、(2) からあとは $psi_+$ だけを計算し、$psi_-$ は符号を変えれば済みます。
  ]
  #solve[
    #strong[(1)]　$phi_1$、$phi_2$ は実数なので、$abs(phi_1 plus.minus ii phi_2)^2 = phi_1^2 + phi_2^2$ です。どちらの状態でも
    $ abs(psi_plus.minus)^2 = 1 / 2 (phi_1^2 + phi_2^2) $
    です。$phi_1^2$ も $phi_2^2$ も、中央について左右対称です。左半分に見つかる確率は、どちらも $1 \/ 2$ です。
    #kotae[どちらも $(phi_1^2 + phi_2^2) \/ 2$。左半分の確率は、どちらも $1 \/ 2$。]

    #strong[(2)]　$psi_+$ では
    $ psi_+^* psi'_+ = 1 / 2 (phi_1 - ii phi_2)(phi'_1 + ii phi'_2) = 1 / 2 [phi_1 phi'_1 + phi_2 phi'_2 + ii (phi_1 phi'_2 - phi_2 phi'_1)] $
    です。虚部をとって $ℏ \/ m$ をかけたものが、確率流です。
    $ j_+ = ℏ / (2 m) (phi_1 phi'_2 - phi_2 phi'_1) $

    $theta = pi x \/ L$ とおくと、$phi_1 = sqrt(2 \/ L) sin theta$、$phi_2 = sqrt(2 \/ L) sin 2 theta$ です。$x$ で微分すると $pi \/ L$ が前に出るので
    $ phi_1 phi'_2 - phi_2 phi'_1 = (2 pi) / L^2 (2 sin theta cos 2 theta - sin 2 theta cos theta) $
    です。$cos 2 theta = 1 - 2 sin^2 theta$、$sin 2 theta cos theta = 2 sin theta cos^2 theta = 2 sin theta (1 - sin^2 theta)$ を入れると、かっこの中は
    $ 2 sin theta - 4 sin^3 theta - 2 sin theta + 2 sin^3 theta = -2 sin^3 theta $
    にまとまります。したがって
    $ j_+ = ℏ / (2 m) dot (2 pi) / L^2 dot (-2 sin^3 theta) = -(2 pi ℏ) / (m L^2) sin^3 (pi x) / L $
    です。$psi_-$ は $psi_+$ の共役なので、$psi^* psi'$ も共役に変わり、虚部の符号が逆になります。したがって $j_- = -j_+$ です。

    井戸の中では $sin^3 (pi x \/ L) > 0$ なので、$psi_+$ ではどこでも左向き、$psi_-$ ではどこでも右向きに流れています（図1(b)）。
    #kotae[$j_plus.minus = minus.plus (2 pi ℏ \/ (m L^2)) sin^3 (pi x \/ L)$。$psi_+$ では左へ、$psi_-$ では右へ流れている。]

    #strong[(3)]　それぞれの定常状態に $ee^(-ii E_n t \/ ℏ)$ をかけます。全体の位相 $ee^(-ii E_1 t \/ ℏ)$ をくくり出すと
    $ psi_+ (x, t) = 1 / sqrt(2) ee^(-ii E_1 t \/ ℏ) (phi_1 + ii phi_2 ee^(-ii omega t)) $
    です。$ii ee^(-ii omega t) = ii cos omega t + sin omega t$ なので、かっこの中の実部は $phi_1 + phi_2 sin omega t$、虚部は $phi_2 cos omega t$ です。2乗して足します。
    $ abs(psi_+)^2 = 1 / 2 (phi_1^2 + phi_2^2 + 2 phi_1 phi_2 sin omega t) = 1 / 2 (phi_1^2 + phi_2^2) + phi_1 phi_2 sin omega t $
    左半分で積分すると、はじめの項は $1 \/ 2$、あとの項は $4 \/ (3 pi)$ に $sin omega t$ をかけたものです。$psi_-$ では $ii$ が $-ii$ に変わるので、あとの項の符号が逆になります。
    $ P_"左" (t) = 1 / 2 plus.minus 4 / (3 pi) sin omega t $
    上の符号が $psi_+$、下の符号が $psi_-$ です。

    $psi_+$ で、$t = 0$ での増える割合は $4 omega \/ (3 pi)$ です。$omega = 3 E_1 \/ ℏ = 3 pi^2 ℏ \/ (2 m L^2)$ を入れると
    $ (4 omega) / (3 pi) = 4 / (3 pi) dot (3 pi^2 ℏ) / (2 m L^2) = (2 pi ℏ) / (m L^2) $
    です。一方、左半分の確率は、左の壁から入る流れと、中央を右へ出る流れの差で増えます。壁では $j = 0$ なので、増える割合は $0 - j_+ (L \/ 2) = 2 pi ℏ \/ (m L^2)$ です。2つは一致します。
    #kotae[$P_"左" (t) = 1 \/ 2 plus.minus (4 \/ (3 pi)) sin omega t$。$t = 0$ での増える割合は $plus.minus 2 pi ℏ \/ (m L^2)$ で、$-j_plus.minus (L \/ 2)$ と一致する。]

    #strong[(4)]　2つの $P_"左"$ の差は $(8 \/ (3 pi)) sin omega t$ です。いちばん大きくなるのは $sin omega t = 1$ のとき、つまり4分の1周期後の $t = pi \/ (2 omega)$ です。このとき $P_"左"$ は
    $ 1 / 2 plus.minus 4 / (3 pi) approx 0.92 "と" 0.08 $
    で、はっきり分かれます（図1(c)）。4分の3周期後でも、左右が入れかわって同じように見分けられます。反対に、半周期後や1周期後は $sin omega t = 0$ で、確率密度がまた同じになり、見分けられません。

    運動量の期待値は、(2) の $j$ を積分して
    $ chevron.l p chevron.r = m integral_0^L j_plus.minus dif x = minus.plus (2 pi ℏ) / L^2 dot (4 L) / (3 pi) = minus.plus (8 ℏ) / (3 L) $
    です。$psi_+$ は左向き、$psi_-$ は右向きの運動量をもっています。

    1つの時刻の位置の分布だけでは、状態は決まりません。運動量を運んでいるのは、波動関数の位相の、場所による変わり方です。$psi_+$ の位相を $chi(x)$ とすると、実部と虚部の比から
    $ tan chi = phi_2 / phi_1 = 2 cos (pi x) / L $
    です。位相は、右へ行くほど小さくなります。だから、左へ流れるのです。
    #zu([1], fig-three, [2つの状態の、$t = 0$ の確率密度と確率流、4分の1周期後の確率密度。はじめの確率密度は同じでも、流れの向きが逆なので、左右に分かれていく。])
    #kotae[4分の1周期後（または4分の3周期後）がいちばん見分けやすく、半周期の整数倍では見分けられない。$chevron.l p chevron.r = minus.plus 8 ℏ \/ (3 L)$ で、符号が逆。]
  ]
  #verify(
    unit: [$2 pi ℏ \/ (m L^2)$ は、J·s を kg·m² で割るので 1/s で、確率流の単位です。$8 ℏ \/ (3 L)$ は J·s/m = kg·m/s で、運動量の単位です。],
    limit: [壁（$x = 0$、$L$）では $sin^3 (pi x \/ L) = 0$ で、流れは0です。通り抜けられない壁なので、そうなるはずです。],
    other: [$chevron.l p chevron.r = m upright(d) chevron.l x chevron.r \/ upright(d) t$ からも確かめます。$integral_0^L phi_1 x phi_2 dif x = -16 L \/ (9 pi^2)$ を使うと、$psi_+$ では $chevron.l x chevron.r = L \/ 2 - (16 L \/ (9 pi^2)) sin omega t$ です。$t = 0$ で微分して $m$ をかけると $-16 L m omega \/ (9 pi^2)$ で、$omega = 3 pi^2 ℏ \/ (2 m L^2)$ を入れると $-8 ℏ \/ (3 L)$ です。],
  )
  #pitfall[
    #slip([(1) で、確率密度に $2 phi_1 phi_2$ の項を残す], [係数が $ii$ なので、$phi_1$ は実部、$phi_2$ は虚部になり、2乗しても混ざりません。], [残すと、$t = 0$ の $P_"左"$ が約 0.92 になります。(3) の式で $t = 0$ とした $1 \/ 2$ と合いません。])
    #slip([「確率密度が同じなら同じ状態なので、そのあとも同じように動く」とする], [その後の動きは $psi$ で決まります。確率密度は、$psi$ の大きさだけを見たものです。], [(2) の流れの向きが逆になることで気づけます。])
    #slip([(3) で、$ii ee^(-ii omega t)$ の実部を $-sin omega t$ とする], [$ii times (-ii sin omega t) = + sin omega t$ です。], [$psi_+$ の $P_"左"$ が減ることになり、$j_+ < 0$（左へ流れる）と食いちがいます。])
  ]
  #further[
    $psi_+$ を時間とともに進めたものは、共役の $psi_-$ を時間を逆に進めたものと、確率密度が同じになります。実際、$t$ を $-t$ に変えると、2つの $P_"左"$ が入れかわります。共役をとることは、運動の向きを逆にすることにあたります。$V$ が実数なら、どんな波動関数でも成り立ちます。
  ]
]
