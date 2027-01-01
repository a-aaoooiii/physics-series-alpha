#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図3.1：自由な粒子の分散関係 ω = ℏk²/(2m)（放物線）。k₀ での原点からの直線の傾きが位相速度 ω/k、
// 接線の傾きが群速度dω/dk。接線は横軸とk₀/2で交わり、傾きは原点からの直線のちょうど2~倍。目盛りはk₀ を1とする。
#let fig31 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.3
  let sy = 1.15
  let w(k) = k * k / 2
  line((0, 0), (2.25 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((2.3 * sx, 0), anchor: "west", lab(size: 8pt)[$k$])
  line((0, 0), (0, 2.3 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, 2.35 * sy), anchor: "south", lab(size: 8pt)[$omega$])
  fplot(w, 0, 2.1, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.blue)
  content((2.1 * sx + 0.05, w(2.1) * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$omega = ℏ k^2 slash (2 m)$])
  // 原点からの直線（位相速度）
  line((0, 0), (2.0 * sx, w(1) * 2.0 * sy), stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  content((2.0 * sx + 0.05, w(1) * 2.0 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[傾き$omega slash k = v_"p"$])
  // 接線（群速度）
  line((0.5 * sx, 0), (1.9 * sx, (1.9 - 0.5) * sy), stroke: 1.0pt + c.green)
  content((1.9 * sx + 0.08, 1.4 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[傾き$upright(d) omega slash upright(d) k = v_"g"$])
  circle((1 * sx, w(1) * sy), radius: 0.06, fill: c.ink, stroke: none)
  line((1 * sx, 0), (1 * sx, w(1) * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((1 * sx, 0), (1 * sx, -0.08), stroke: 0.5pt + c.sub)
  content((1 * sx, -0.12), anchor: "north", lab(size: 8pt)[$k_0$])
  line((0.5 * sx, 0), (0.5 * sx, -0.08), stroke: 0.5pt + c.sub)
  content((0.5 * sx, -0.12), anchor: "north", lab(size: 8pt)[$k_0 slash 2$])
})

// 図3.2：自由な粒子のガウス型の波束の実部Re ψ（青）と包絡線 ±|ψ|（灰色の破線）。上はt = 0、下は包絡線の山が5進んだ時刻t₁。
// ψ(x, t) = (1 + iτ)^(−1/2) exp[ik₀x − iω₀t − (x − v_g t)²/(2σ²(1 + iτ))]、τ = ℏt/(mσ²)。λ = 2π/k₀ を長さの単位として σ = 2、v_g t₁ = 5、
// τ₁ = 5/(2π·4) ≈ 0.199（幅は2~%広がる）。t = 0にx = 0にあった山（橙の点）は、t₁ にx ≈ 2.49にある（位相速度は群速度の半分）。
#let fig32 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 0.55
  let k0 = 2 * calc.pi
  let sg = 2.0
  let pk(x, vt) = {
    let tau = vt / (k0 * sg * sg)
    let dd = 1 + tau * tau
    let u = x - vt
    let env = calc.pow(dd, -0.25) * calc.exp(-u * u / (2 * sg * sg * dd))
    let ph = k0 * x - k0 * vt / 2 + tau * u * u / (2 * sg * sg * dd) - calc.atan(tau).rad() / 2
    (env, env * calc.cos(ph))
  }
  for (row, vt, crest, tl) in ((0, 0.0, 0.0, [$t = 0$]), (1, 5.0, 2.4917, [$t = t_1$])) {
    let y0 = -row * 1.75
    line((-5.2 * sx, y0), (10.6 * sx, y0), stroke: 0.5pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.45))
    content((10.65 * sx, y0), anchor: "west", lab(size: 8pt)[$x$])
    content((-5.2 * sx, y0 + 0.65), anchor: "west", lab(size: 8pt)[#tl])
    line(..range(0, 241).map(i => { let x = -5 + 15 * i / 240; (x * sx, y0 + pk(x, vt).at(0) * sy) }), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    line(..range(0, 241).map(i => { let x = -5 + 15 * i / 240; (x * sx, y0 - pk(x, vt).at(0) * sy) }), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    line(..range(0, 601).map(i => { let x = -5 + 15 * i / 600; (x * sx, y0 + pk(x, vt).at(1) * sy) }), stroke: 1.0pt + c.blue)
    circle((crest * sx, y0 + pk(crest, vt).at(1) * sy), radius: 0.07, fill: c.orange, stroke: none)
    line((0, y0 - 0.68), (0, y0 + 0.68), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
  let ya = -1.75 - 0.85
  line((0, ya), (2.4917 * sx, ya), stroke: 0.8pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.4))
  content((2.4917 * sx + 0.08, ya), anchor: "west", lab(size: 8pt, fill: c.orange)[1~つの山：$v_"p" t_1$])
  line((0, ya - 0.4), (5 * sx, ya - 0.4), stroke: 0.8pt + c.green, mark: (end: ">", fill: c.green, scale: 0.4))
  content((5 * sx + 0.08, ya - 0.4), anchor: "west", lab(size: 8pt, fill: c.green)[包絡線の山：$v_"g" t_1$])
})

#opener(no: 3, title: [ド・ブロイの関係], subtitle: [粒子の運動量とエネルギーを、波の波数と角振動数に結ぶ])

#goals(time: [70〜90分],
  [#strong[ド・ブロイの関係] $p = ℏ k$、$E = ℏ omega$を説明し、運動量とエネルギーの決まった粒子の波動関数を平面波で書ける],
  [自由な粒子の分散関係$omega = ℏ k^2 slash (2 m)$を導き、位相速度が粒子の速さの半分になることを確かめられる],
  [#strong[物質波の群速度]が粒子の速さに等しいことを示し、粒子を波束で表す理由を説明できる],
)

#prereq[第11巻第9・#box[10節]（群速度と波束、平面波）、第1節（ド・ブロイ波長）、第30巻第6節（光子）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

第1節で、運動量$p$の粒子には波長$lambda = h slash p$の波が結びつくことを見ました。第2節では、その波の絶対値の2乗が、粒子の見つかる確率密度を表すと読みました。

では、波動関数は、具体的にどんな式で書けるのでしょうか。

波を式で書くには、波長（波数）だけでなく、振動数（角振動数）も要ります。ここでは、運動量を波数に、エネルギーを角振動数に結ぶ関係を決め、自由に飛ぶ粒子の波動関数を書きます。

そして、その波が粒子と同じ速さで進むかどうかを確かめます。

#recall(src: [第11巻第9・#box[10節]、第1節、第30巻第6節])[
  - 平面波（第11巻第10節）：$x$の向きに進む波は$a cos(k x - omega t + phi)$で、複素表示では$op("Re")[A ee^(ii (k x - omega t))]$と書きます。波数$k = 2 pi slash lambda$、角振動数$omega = 2 pi f$で、山は位相速度$omega slash k$で進みます。
  - 群速度と波束（第11巻第9節）：波数によって$omega$が変わる関係$omega(k)$を分散関係と呼びます。波数$k_0$のまわりの正弦波を重ねたかたまり（波束）の包絡線は、群速度$v_"g" = upright(d) omega slash upright(d) k$（$k = k_0$での値）で進み、中の細かい波は位相速度で進みます。
  - 光子とド・ブロイ波長（第30巻第6節、第1節）：光子のエネルギーは$E = h f$、運動量は$p = h slash lambda$でした。電子のような粒子にも、同じ$lambda = h slash p$の波長があります。
]

#part[運動量と波数、エネルギーと角振動数]

#step(1, [運動量は波数で決まる])[
  ド・ブロイ波長$lambda = h slash p$を、波数$k = 2 pi slash lambda$で書きなおすと
  $ p = h / lambda = h / (2 pi) dot (2 pi) / lambda = ℏ k, quad ℏ = h / (2 pi) $
  です。$ℏ$はエイチバーと読み、ディラック定数とも呼びます。$ℏ = 1.055 times 10^(-34)$~J·sです。波数と角振動数を使うと$2 pi$が消えるので、量子力学では$h$より$ℏ$をよく使います。
]

#step(2, [エネルギーは角振動数で決まる])[
  光子のエネルギーは$E = h f = ℏ omega$でした。ド・ブロイは、粒子の波でも、エネルギーと角振動数が同じ関係で結ばれると考えました。

  運動量とエネルギーの2~つの関係がそろうと、決まった運動量とエネルギーをもつ粒子の波を、1~つの平面波として書けます。
]

#definition(title: [定義　ド・ブロイの関係])[
  粒子の運動量$p$とエネルギー$E$を、波動関数の波数$k$と角振動数$omega$に結ぶ関係
  $ p = ℏ k, quad E = ℏ omega $
  を、#strong[ド・ブロイの関係]（de Broglie relations）と呼びます。

  3~次元では、運動量ベクトルと波数ベクトルが$bold(p) = ℏ bold(k)$で結ばれます。
]

#readeq[
  - #strong[単位]：$ℏ k$はJ·s × 1/m = kg·m/s、$ℏ omega$はJ·s × 1/s = Jで、それぞれ運動量とエネルギーの単位です。
  - #strong[大きさ]：eVを使うと$ℏ = 6.58 times 10^(-16)$~eV·sなので、1~eVのエネルギーには$omega = 1.52 times 10^15$~rad/sが対応します。
  - #strong[向き]：$k > 0$の波は$+x$の向きに、$k < 0$の波は$-x$の向きに進む粒子を表します。
]

#step(3, [平面波で書く])[
  運動量$p$、エネルギー$E$が決まった粒子の波動関数として
  $ psi(x, t) = A ee^(ii (k x - omega t)) = A ee^(ii (p x - E t) slash ℏ) $
  をとります。$cos(k x - omega t)$ではなく、複素数の平面波そのものを使うのが大事なところです。確率密度は
  $ |psi|^2 = |A|^2 |ee^(ii (k x - omega t))|^2 = |A|^2 $
  で、場所にも時刻にもよりません。運動量がぴったり決まった粒子は、どこにでも同じ確率で見つかるのです。もし$psi = A cos(k x - omega t)$とすると
  $ |psi|^2 = |A|^2 cos^2 (k x - omega t) $
  には、粒子がまったく見つからない点が並び、それが動いていきます。運動量が決まっただけの粒子に、そのような特別な点ができる理由はありません。

  ただし、$|A|^2$を$x$のすべての範囲で積分すると限りなく大きくなるので、平面波は第2節の意味では規格化できません。

  平面波は、とても幅の広い波束を理想化したものです。実際の粒子は、波数が$k_0$のまわりに少し広がった平面波を重ね合わせた、規格化できる波束で表します。

  長さ$L$の範囲だけを考えて、$|A|^2 L = 1$と決めることもあります。
]

#part[物質波の速さ]

#step(4, [自由な粒子の分散関係])[
  力を受けずに飛ぶ粒子（自由な粒子）のエネルギーは運動エネルギー$E = p^2 slash (2 m)$です。ド・ブロイの関係を入れると$ℏ omega = (ℏ k)^2 slash (2 m)$で
  $ omega = (ℏ k^2) / (2 m) $
  が、物質波の分散関係です（図3.1）。山が進む位相速度は
  $ v_"p" = omega / k = (ℏ k) / (2 m) = p / (2 m) = v / 2 $
  で、粒子の速さ$v = p slash m$の半分です。波の山は、粒子の半分の速さでしか進みません。
]

#step(5, [群速度は粒子の速さ])[
  第11巻第9節で見たように、波束の包絡線は群速度で進みます。分散関係を微分すると
  $ v_"g" = (dif omega) / (dif k) = (ℏ k) / m = p / m = v $
  で、ちょうど粒子の速さです。ド・ブロイの関係$omega = E slash ℏ$、$k = p slash ℏ$を使うと
  $ v_"g" = (dif (E slash ℏ)) / (dif (p slash ℏ)) = (dif E) / (dif p) $
  とも書け、運動エネルギー$E = p^2 slash (2 m)$なら$p slash m$です。粒子が見つかりやすい場所（包絡線の山）は、古典的な粒子と同じ速さで動きます（図3.2）。
]

#definition(title: [定義　物質波の群速度])[
  粒子の波動関数を、波数$k_0$のまわりの平面波の重ね合わせ（波束）で表したとき、その包絡線が進む速さ
  $ v_"g" = (dif omega) / (dif k) = (dif E) / (dif p) $
  を、#strong[物質波の群速度]（group velocity of matter waves）と呼びます（$k = k_0$での値）。

  自由な粒子では$v_"g" = p slash m$で、粒子の速さに等しくなります。
]

#zu("3.1", fig31, [自由な粒子の分散関係（青）。$k_0$での位相速度は原点からの直線の傾き（橙）、群速度は接線の傾き（緑）。接線は横軸と$k_0 slash 2$で交わり、傾きは原点からの直線の2~倍になる。])

#zu("3.2", fig32, [自由な粒子の波束の実部（青）と包絡線（灰色の破線）。下の図までに包絡線の山は群速度で5波長進み、$t = 0$に$x = 0$にあった山（橙の点）は、位相速度でその半分ほどしか進まない。])

#example("read-3",split:false,title: [54~eVの電子の速さ])[
  第1節の#study-ref("read-1")[解説例「54~eVの電子の回折」]の電子（$K = 54$~eV $= 8.65 times 10^(-18)$~J、$lambda = 1.67 times 10^(-10)$~m）で、粒子の速さ、位相速度、群速度をくらべます。#box[粒子の速さは]
  $ v = sqrt((2 K) / m) = sqrt((2 times 8.65 times 10^(-18)) / (9.11 times 10^(-31))) "m/s" approx 4.36 times 10^6 "m/s" $
  です。波数と角振動数は
  $ k = (2 pi) / lambda approx 3.76 times 10^10 space "m"^(-1), quad omega = K / ℏ = (8.65 times 10^(-18)) / (1.055 times 10^(-34)) "rad/s" approx 8.20 times 10^16 "rad/s" $
  です。したがって位相速度は$omega slash k approx 2.18 times 10^6$~m/s、群速度は$ℏ k slash m approx 4.35 times 10^6$~m/sです。群速度は粒子の速さと合い（ずれは四捨五入の分）、位相速度はその半分です。
]

#stuck[
  #qa(
    [エネルギーに静止エネルギー$m c^2$を含めると、$omega$が変わってしまいませんか。],
    [変わります。$omega$に定数$m c^2 slash ℏ$が足され、位相速度も変わります。けれども、群速度$upright(d) omega slash upright(d) k$は変わらず、確率密度$|psi|^2$も、全体にかかる位相$ee^(-ii m c^2 t slash ℏ)$では変わりません（第2節）。測れる量は、エネルギーの基準のとり方によりません（確認問題3.2）。],
  )
]

#misread[
  「物質波の山は粒子と同じ速さで進むので、波の山の位置が粒子の位置だ」は誤りです。自由な粒子では、山は粒子の半分の速さで進み、包絡線の中を後ろへずれていきます。

  粒子の動きを表すのは、確率密度$|psi|^2$の山、つまり包絡線で、それが群速度で進みます。
]

#summary[ド・ブロイの関係$p = ℏ k$、$E = ℏ omega$で、$p$の決まった粒子は平面波$ee^(ii (k x - omega t))$です。\ 自由な粒子では、群速度$p slash m$が粒子の速さで、位相速度はその半分です。]

#part[確認問題]

#exercise("s3.1", [3.1])[
  波長0.20~nmの中性子が自由に進みます。中性子の質量は$1.675 times 10^(-27)$~kgとし、$h = 6.63 times 10^(-34)$~J·s、$ℏ = 1.055 times 10^(-34)$~J·s、1~eV $= 1.60 times 10^(-19)$~Jを使いなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　運動量、速さ、運動エネルギー（JとmeV）を求めなさい。],
    [(2)　波数と角振動数を求め、位相速度と群速度を求めなさい。],
  )
]

#exercise("s3.2", [3.2])[
  相対論では、自由な粒子のエネルギーは$E = sqrt(p^2 c^2 + m^2 c^4)$です（第30巻第3節）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$v_"g" = upright(d) E slash upright(d) p = p c^2 slash E$を示し、$p = gamma m v$、$E = gamma m c^2$（$gamma = 1 slash sqrt(1 - v^2 slash c^2)$）を入れて、$v_"g"$が粒子の速さ$v$に等しいことを確かめなさい。],
    [(2)　位相速度$v_"p" = E slash p$と群速度の積が$c^2$になることを示しなさい。$v_"p" > c$でもかまわない理由を説明しなさい。],
    [(3)　$p << m c$のとき$E approx m c^2 + p^2 slash (2 m)$です。$omega$の定数の部分は、群速度と確率密度を変えないことを確かめなさい。],
  )
]

#exercise("s3.3", [3.3])[
  自由な粒子の2~つの平面波を重ねた波動関数
  $ psi = A (ee^(ii (k_1 x - omega_1 t)) + ee^(ii (k_2 x - omega_2 t))), quad omega_j = (ℏ k_j^2) / (2 m) quad (k_2 > k_1 > 0) $
  を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$|psi|^2 = 2 |A|^2 [1 + cos((k_2 - k_1) x - (omega_2 - omega_1) t)]$を示しなさい。],
    [(2)　確率密度の山が進む速さを求め、$k_0 = (k_1 + k_2) slash 2$の粒子の速さ$ℏ k_0 slash m$に等しいことを示しなさい。],
    [(3)　2~つの平面波のそれぞれの位相速度とくらべなさい。],
    [(4)　1~つの平面波では粒子の動きを表せない理由を、確率密度から説明しなさい。],
  )
]

#deepdive[
  幅の狭い波束を作るには、広い範囲の波数（運動量）を重ねなければなりません。位置の広がりと運動量の広がりのこの関係は、第39巻第8節「不確定性関係」でまとめます。

  自由な粒子の波束が時間とともに広がっていくようすは、第10節で計算します。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ド・ブロイの関係を説明し、平面波の波動関数を書ける], [ステップ1〜3、定義（ド・ブロイの関係）、式を読む、確認問題3.1]),
  ([自由な粒子の分散関係を導き、位相速度が粒子の速さの半分になることを確かめられる], [ステップ4、図3.1、#study-ref("read-3")[解説例「54~eVの電子の速さ」]、よくある誤解、確認問題3.1]),
  ([物質波の群速度が粒子の速さに等しいことを示し、波束で表す理由を説明できる], [ステップ3・5、定義（物質波の群速度）、図3.2、手が止まりやすいところ、確認問題3.2・3.3]),
)

#nextsec([第4節　シュレディンガー方程式])[
  平面波が満たす微分方程式を探し、どんな波動関数の時間変化も決める方程式を組み立てます。
]
]
