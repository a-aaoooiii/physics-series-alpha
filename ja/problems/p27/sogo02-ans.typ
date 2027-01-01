#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：押された膜の断面（F/(2πS) を1として）。点：ln(1/q)、半径 b = 0.2a の円：外は同じ、中は ln(1/b) + 1/2 − q²/(2b²)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.1
  let sy = 0.72
  let b = 0.2
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.12 * sx, 0), (1.18 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.12), (0, 3.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.18 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[位置])
  content((0.08, 3.7 * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$u$])
  for (k, tx) in ((-1, [$-a$]), (-b, [$-b$]), (b, [$b$]), (1, [$a$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  let pt(q) = calc.ln(1 / calc.abs(q))
  let ds(q) = if calc.abs(q) > b { calc.ln(1 / calc.abs(q)) } else { calc.ln(1 / b) + 0.5 - q * q / (2 * b * b) }
  fplot(pt, -1, -0.035, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  fplot(pt, 0.035, 1, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  fplot(ds, -1, 1, sx: sx, sy: sy, n: 240, stroke: (paint: c.blue, thickness: 1.3pt))
  content((0.13 * sx, 2.85 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[1点で押す])
  content((0.3 * sx, 1.5 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[半径 $b$ の円で押す])
})

// 図2：振幅の比（n = 1 を1として）。はなす C_n、点でたたく B_n、b = 0.1a のばちでたたく。α_n と J_1(α_n) から計算した値
#let relC = (1.0, 0.442, 0.282, 0.207, 0.164, 0.135, 0.115)
#let relB = (1.0, 1.014, 1.016, 1.017, 1.018, 1.018, 1.018)
#let relM = (1.0, 0.983, 0.931, 0.857, 0.765, 0.660, 0.547)
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let dx = 1.2
  let w = 0.28
  let sy = 2.1
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.1, 0), (7 * dx + 0.35, 0), stroke: st)
  line((0, 0), (0, 1.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 1.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[振幅の比])
  for k in (0.5, 1) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  for i in range(7) {
    let x = 0.2 + i * dx
    rect((x, 0), (x + w, relC.at(i) * sy), fill: c.orange, stroke: none)
    rect((x + w + 0.03, 0), (x + 2 * w + 0.03, relB.at(i) * sy), fill: c.blue, stroke: none)
    rect((x + 2 * w + 0.06, 0), (x + 3 * w + 0.06, relM.at(i) * sy), fill: white, stroke: (paint: c.blue, thickness: 0.8pt))
    content((x + 1.5 * w + 0.03, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$n = #(i + 1)$])
  }
  let ly = 1.36 * sy
  rect((1.9, ly - 0.08), (2.1, ly + 0.12), fill: c.orange, stroke: none)
  content((2.18, ly + 0.02), anchor: "west", lab(size: 8pt)[はなす])
  rect((3.4, ly - 0.08), (3.6, ly + 0.12), fill: c.blue, stroke: none)
  content((3.68, ly + 0.02), anchor: "west", lab(size: 8pt)[1点でたたく])
  rect((5.6, ly - 0.08), (5.8, ly + 0.12), fill: white, stroke: (paint: c.blue, thickness: 0.8pt))
  content((5.88, ly + 0.02), anchor: "west", lab(size: 8pt)[半径 $0.1 a$ のばちでたたく])
})

#solution([2], level: "sogo", title: [太鼓を押す・はなす・たたく], aim: [点の力への応答を、つり合いの形・固有関数の和・振動の3つで書き、同じ係数でつなぐこと。力の加え方で、高いモードの混ざり方がどう変わるかを読むこと。], fuda: "27", back: [第6節の平面のグリーン関数、第5節の点の源と重ね合わせ、第3節の円い膜とベッセル関数の直交性、第8節の固有関数展開と時間を含む問題、第2節の重み、第11巻の膜の波動方程式])[
  #plan[
    中心の力は、向きによらない形だけを作ります。(1)(2) は、円の内側の膜に注目して、力のつり合いから傾きを決めます。

    (3)〜(5) は、どれも $phi_n$ の和で考えます。$phi_n$ をかけて膜全体で積分すると、点の力からは中心の値 $phi_n (0) = 1$ が出てくるので、係数は割り算で決まります。(3) の割る数には $alpha_n^2$ が、(5) には $omega_n$、つまり $alpha_n$ が入ることに注目すると、はなす音とたたく音の違いがわかります。
  ]
  #solve[
    以下、′ は $r$ での微分です。$phi_n$ の2乗を膜全体で積分した値を $N_n$ とおきます。面積は、幅 $dif r$ の輪で $2 pi r dif r$ なので、与えられた式から次の値です。
    $ N_n = integral_0^a phi_n^2 thin 2 pi r dif r = pi a^2 J_1 (alpha_n)^2 $

    #strong[(1)]　半径 $r$ の円の内側の膜を考えます。力 $F$ の向きを $u$ の正の向きとします。円周の外側の膜は、長さあたり $S$ の力で引き、その $u$ の向きの成分は、傾き $u'$ が小さいので $S u'$ です。円周の長さは $2 pi r$ なので、つり合いの式は次のとおりです。
    $ F + 2 pi r S u' = 0, quad u' = -F / (2 pi S r) $
    ふちの $u(a) = 0$ を使って、$r$ から $a$ まで積分します。
    $ u(r) = integral_r^a F / (2 pi S r') dif r' = F / (2 pi S) ln a / r $

    #kotae[円の内側のつり合い $F + 2 pi r S u' = 0$ を、$u(a) = 0$ で積分して、$u = (F \/ (2 pi S)) ln(a \/ r)$。]

    #strong[(2)]　$r > b$ では、円の内側に力 $F$ がすべて入っているので、(1) と同じ式です。$r < b$ では、半径 $r$ の円の中に入る力は、面積の割合で $F r^2 \/ b^2$ です。
    $ F r^2 / b^2 + 2 pi r S u' = 0, quad u' = -(F r) / (2 pi S b^2) $
    中心のずれは、$r = b$ のずれに、0から $b$ までに下がった分を足したものです。
    $ u(0) = u(b) + integral_0^b (F r) / (2 pi S b^2) dif r = F / (2 pi S) ln a / b + F / (4 pi S) = F / (2 pi S) (ln a / b + 1 / 2) $
    1点で押すと、中心のすぐ近くで傾きが $1 \/ r$ のように大きくなるので、ずれは限りなく大きくなりました。面で押すと、力を加えた円の中では、傾きが中心へ向かって0に近づきます（図1）。

    #zu([1], fig1, [押された膜の断面（$b = 0.2 a$、横と縦の縮尺は違う）。橙の破線は1点で押したとき、青の実線は半径 $b$ の円の中を一様に押したとき。$b$ より外では同じ形。])

    #kotae[$r < b$ では $u' = -F r \/ (2 pi S b^2)$ で、$b$ から中心までの差が $F \/ (4 pi S)$。中心のずれは $(F \/ (2 pi S)) (ln(a \/ b) + 1 \/ 2)$。]

    #strong[(3)]　1点に加えた力 $F$ は、平面のデルタ関数 $delta^2$ を使って $p = F delta^2 (bold(r))$ と書けるので、つり合いの式は $-S nabla^2 u = F delta^2 (bold(r))$ です。基準振動の形は $nabla^2 phi_n = -(alpha_n \/ a)^2 phi_n$ を満たすので、$u = sum C_n phi_n$ を入れると次の形になります。
    $ sum_n S alpha_n^2 / a^2 C_n phi_n = F delta^2 (bold(r)) $
    両辺に $phi_n$ をかけて膜全体で積分します。違う $phi_n$ どうしは重み $r$ で直交するので、左辺は1つの項だけが残ります。右辺は $F phi_n (0) = F$ です。
    $ S alpha_n^2 / a^2 C_n N_n = F, quad C_n = (F a^2) / (S alpha_n^2 dot pi a^2 J_1 (alpha_n)^2) = F / (pi S alpha_n^2 J_1 (alpha_n)^2) $
    どの $phi_n$ もふちで0なので、和もふちで0です。つり合いの形は1つに決まるので、この和は (1) の形と同じものです。

    #kotae[つり合いの式 $-S nabla^2 u = F delta^2$ に $phi_n$ をかけて積分すると、$S (alpha_n \/ a)^2 C_n N_n = F$。$N_n = pi a^2 J_1 (alpha_n)^2$ で割って、$C_n = F \/ (pi S alpha_n^2 J_1 (alpha_n)^2)$。]

    #strong[(4)]　はなしたあとは力がないので、$phi_n$ ごとに角振動数 $omega_n$ で振動します。はじめの速度が0なので、時間の部分は $cos omega_n t$ です。
    $ u(r, t) = sum_(n = 1)^infinity F / (pi S alpha_n^2 J_1 (alpha_n)^2) J_0 ((alpha_n r) / a) cos omega_n t $
    振幅の比は、共通の定数が約分されて、次の値です。
    $ C_2 / C_1 = ((alpha_1 J_1 (alpha_1)) / (alpha_2 J_1 (alpha_2)))^2 = ((2.405 times 0.5191) / (5.520 times 0.3403))^2 approx 0.665^2 approx 0.44 $

    #kotae[$u = sum C_n phi_n (r) cos omega_n t$（$C_n$ は (3)）。$n = 2$ の振幅は、$n = 1$ の約 0.44 倍。]

    #strong[(5)]　たたく力は、中心だけに、一瞬だけはたらくので、$p = I delta^2 (bold(r)) delta(t)$ です。もとの式を、時刻0をはさむ短い時間で積分すると、膜はずれる前に、速度だけをもらいます。
    $ rho (partial u) / (partial t) = I delta^2 (bold(r)) quad (t = 0 "の直後") $
    $t > 0$ では力がなく、はじめのずれは0なので、$u = sum B_n phi_n sin omega_n t$ と書けます。その直後の速度は $sum B_n omega_n phi_n$ です。上の式に $phi_n$ をかけて膜全体で積分すると、係数が決まります。
    $ rho B_n omega_n N_n = I phi_n (0) = I, quad B_n = I / (pi a^2 rho omega_n J_1 (alpha_n)^2) $
    $omega_n$ は $alpha_n$ に比例するので、振幅の比は次の値です。
    $ B_2 / B_1 = alpha_1 / alpha_2 ((J_1 (alpha_1)) / (J_1 (alpha_2)))^2 = 2.405 / 5.520 times (0.5191 / 0.3403)^2 approx 1.01 $

    #strong[(4) との違い]　どちらも、中心の1点に加えた $F$ や $I$ から出発するので、分子は同じ $phi_n (0) = 1$ です。違うのは割る数です。静かに押したずれは、ばねの強さにあたる $S (alpha_n \/ a)^2$ で割るので、$1 \/ alpha_n^2$ が入ります。たたいたときは、もらった速度を $omega_n$ で割ってずれにするので、$1 \/ alpha_n$ が入ります。だから、$n = 2$ と $n = 1$ の比は、ちょうど $alpha_2 \/ alpha_1 approx 2.30$ 倍違います。

    膜をたたくと、高いモードも低いモードと同じくらいの振幅で鳴ります。指で押してはなすより、硬く明るい音になります（図2）。

    #kotae[速度 $(I \/ rho) delta^2$ から始まるので、$rho omega_n B_n N_n = I$。比は約 1.01。はなすときは $alpha_n^2$ で、たたくときは $omega_n$、つまり $alpha_n$ の1乗で割るので、比は $alpha_2 \/ alpha_1$ 倍違う。]

    #strong[(6)]　たたいた点を $bold(r)_0$ とすると、(5) の計算の $phi_n (0)$ は、鳴らす形の、たたいた点での値にかわります。$m >= 1$ の形は、$J_m (0) = 0$ なので中心で0です。中心をたたいても、その形には速度が1つも渡りません。

    $phi_2$ を鳴らさないのは、$phi_2$ が0になる点をたたくときです。$alpha_2 r_0 \/ a = alpha_1$ から、次の距離です。
    $ r_0 = alpha_1 / alpha_2 a = 2.405 / 5.520 a approx 0.436 a $
    ここは、$n = 2$ の振動でいつも動かない円の上です（$m >= 1$ の形は鳴ります）。

    #kotae[$m >= 1$ の形は $J_m (0) = 0$ で、中心では動かないから。$phi_2$ を鳴らさないのは、中心から $r_0 = (alpha_1 \/ alpha_2) a approx 0.436 a$ をたたくとき。]

    #strong[(7)]　#strong[エネルギー]　$n$ 番目の振動だけが起きているとき、ずれが0になる瞬間には、エネルギーはすべて運動エネルギーです。そのときの速度は $B_n omega_n phi_n$ なので、膜全体で足します。
    $ E_n = 1 / 2 rho integral_0^a (B_n omega_n phi_n)^2 thin 2 pi r dif r = 1 / 2 rho B_n^2 omega_n^2 N_n = I^2 / (2 rho N_n) = I^2 / (2 pi a^2 rho J_1 (alpha_n)^2) $
    最後の変形では、$rho B_n omega_n N_n = I$ を使いました。$n = 2$ は、$n = 1$ の $(0.5191 \/ 0.3403)^2 approx 2.33$ 倍です。$J_1 (alpha_n)^2$ は、$n$ が大きいとおよそ $2 \/ (pi alpha_n)$ で小さくなるので、1点でたたいたときのエネルギーは、高いモードほど大きくなります。

    #strong[ばちの面]　力積 $I$ を半径 $b$ の円の中に一様に与えると、速度は、円の中で $I \/ (rho pi b^2)$、外で0です。(5) の $I phi_n (0)$ は、円の中の $phi_n$ の平均に $I$ をかけたものにかわります。与えられた積分で $kappa = alpha_n \/ a$ とおきます。
    $ I / (pi b^2) integral_0^b J_0 ((alpha_n r) / a) 2 pi r dif r = I dot 2 / b^2 dot (a b) / alpha_n J_1 ((alpha_n b) / a) = I dot (2 J_1 (x)) / x, quad x = (alpha_n b) / a $

    #strong[見積もり]　この係数は $x -> 0$ で1で、$x = 3.832$ ではじめて0になります。$b = 0.1 a$ なら、$alpha_n = 38.32$ のところです。$alpha_n$ は 2.405 からほぼ $pi$ ずつ増えるので、次の不等式から $n$ の範囲がわかります。
    $ 2.405 + pi (n - 1) <= 38.32, quad n <= 1 + 35.9 / 3.14 approx 12.4 $
    はじめて0になるまでに、およそ12個の形があります。13番目からあとの形も、まったく鳴らないわけではありません。ただし、振幅は、1点でたたいたときの 0.14 倍より小さくなります。

    #strong[大きなばち]　$phi_n$ の山と谷の間隔は、およそ $pi a \/ alpha_n$ です。ばちの半径がこれより大きいと、面の中に $phi_n$ の正の部分と負の部分が両方入り、押す向きと動く向きが打ち消し合います。ばちが大きいほど、低いモードからこの打ち消しが始まるので、高い音が出にくくなり、やわらかい音になります。

    #zu([2], fig2, [$n = 1$ の振幅を1とした、モードごとの振幅の比。1点でたたくと、高いモードもほとんど同じ振幅で鳴る。半径 $0.1 a$ のばちでは、$n$ が大きいほど小さくなる。])

    #kotae[$E_n = I^2 \/ (2 pi a^2 rho J_1 (alpha_n)^2)$ で、$n = 2$ は $n = 1$ の約 2.33 倍。半径 $b$ の面では、$phi_n (0)$ が面の中の平均 $2 J_1 (x) \/ x$ にかわる。$b = 0.1 a$ では、この係数がはじめて0になるまでに、およそ12個。大きなばちでは、面の中で山と谷が打ち消し合うので、高い音が出にくい。]
  ]
  #verify(
    unit: [$F \/ S$ は N ÷ (N/m) $=$ m で、(1)〜(4) のずれは m です。$I \/ (a^2 rho omega_n)$ は (kg·m/s) ÷ (m²·(kg/m²)·(1/s)) $=$ m で、(5) もそろっています。],
    limit: [(2) で $b -> a$（膜全体を一様に押す）とすると、中心のずれは $F \/ (4 pi S)$ です。$S nabla^2 u = -F \/ (pi a^2)$ の解 $u = F (a^2 - r^2) \/ (4 pi S a^2)$ の、中心の値と一致します。(7) で $b -> 0$ とすると係数は1で、1点でたたいたときに戻ります。],
    number: [$n = 2$ の (4) の比と (5) の比を、別々に計算した値で割ると、$1.01 \/ 0.44 approx 2.3$ で、$alpha_2 \/ alpha_1 = 2.30$ と合います。(7) の見積もりも、正しい零点 $alpha_12 = 36.9$、$alpha_13 = 40.1$ のあいだに 38.32 が入り、12個で合っています。],
  )
  #pitfall[
    #slip([(3) で、面積の重みを忘れ、$N_n = integral_0^a phi_n^2 dif r$ とする], [膜の上の積分は、幅 $dif r$ の輪の面積 $2 pi r dif r$ で足します。直交性も、重み $r$ つきです。], [$N_n$ の単位が m になり、$C_n$ の単位が m² になってしまいます。])
    #slip([(5) で、たたいた直後の形を (1) の形だとする], [一瞬の力は、速度だけを与えます。ずれは、まだ0です。], [振幅の比が (4) と同じ 0.44 になります。$t = 0$ のずれが0になるかを確かめると気づけます。])
    #slip([(7) で、振幅の比 1.01 を2乗して、エネルギーの比も 1.03 とする], [エネルギーは振幅の2乗だけでなく、$omega_n^2$ と $N_n$ にも比例します。], [$omega_n^2$ の比 $2.30^2 approx 5.27$ と、$N_n$ の比 0.430 をかけると、2.33 になります。])
  ]
  #further[
    1点でたたくと、すべてのモードのエネルギーの和は限りなく大きくなります。本物のばちは大きさがあり、膜に触れている時間も0ではないので、どちらもが、高いモードを弱めます。触れている時間が長いほど、$omega_n$ の大きいモードは鳴りにくくなります。
  ]
]
