#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：速度の空間でのフェルミ球（2~次元の切り口）。電場がないとき原点を中心とする半径 vF の円（灰の破線）。
// 右向きの電場 E をかけると、電子は負の電荷なので、円全体が左へ δv = −eEτ/m だけずれる（青）。ずれは大きく描いた。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.3
  let d = 0.32
  line((-2.0, 0), (2.0, 0), stroke: 0.4pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.7), (0, 1.75), stroke: 0.4pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.05, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$v_x$])
  content((0, 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$v_y$])
  circle((0, 0), radius: R, stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  circle((-d, 0), radius: R, fill: c.blue.lighten(85%), stroke: 1.0pt + c.blue)
  circle((-d, 0), radius: 0.04, fill: c.blue, stroke: none)
  arr((0, -0.35), (-d, -0.35), color: c.orange, w: 0.9pt, s: 0.4)
  content((-d / 2, -0.42), anchor: "north", lab(size: 7.5pt, fill: c.orange)[$delta bold(v)$])
  line((0, 0), (R * calc.cos(50deg), R * calc.sin(50deg)), stroke: 0.6pt + c.sub)
  content((0.5 * R * calc.cos(50deg) + 0.12, 0.5 * R * calc.sin(50deg) + 0.02), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$v_"F"$])
  arr((1.55, 1.35), (2.25, 1.35), color: c.green, w: 1.0pt, s: 0.45)
  content((1.9, 1.42), anchor: "south", lab(size: 8pt, fill: c.green)[$bold(E)$])
})

// 図1.2：ドルーデ模型の金属の反射率 R（γ = 0.02 ωp）。横軸 ω/ωp。ωp より低い振動数ではほとんど全部を反射し、
// ωp をこえると急に透明になる。ε = 1 − ωp²/(ω² + iγω)、ñ = √ε、R = |(ñ − 1)/(ñ + 1)|²。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.4
  let sy = 2.0
  xy-axes(x0: 0, x1: 2.05, y0: 0, y1: 1.08, sx: sx, sy: sy, xt: (1, 2), yt: (1,), xl: [$omega slash omega_"p"$], yl: [$R$])
  let g = 0.02
  let refl = x => {
    let den = x * x + g * g
    let e1 = 1 - 1 / den
    let e2 = g / (x * den)
    let m = calc.sqrt(e1 * e1 + e2 * e2)
    let n = calc.sqrt(calc.max(0, (m + e1) / 2))
    let k = calc.sqrt(calc.max(0, (m - e1) / 2))
    ((n - 1) * (n - 1) + k * k) / ((n + 1) * (n + 1) + k * k)
  }
  fplot(refl, 0.15, 2.0, sx: sx, sy: sy, n: 300, stroke: 1.2pt + c.blue)
  line((1 * sx, 0), (1 * sx, 1.05 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((0.5 * sx, 1.02 * sy), anchor: "south", lab(size: 7.5pt, fill: c.blue)[よく反射])
  content((1.55 * sx, 0.18 * sy), anchor: "south", lab(size: 7.5pt, fill: c.blue)[透明])
})

#opener(no: 1, title: [自由電子模型と電気伝導], subtitle: [金属の電子を自由な粒子とみて、オームの法則と光の反射を導く])

#goals(time: [80〜100分],
  [#strong[自由電子模型]で、電子密度、フェルミエネルギー、フェルミ速度を求められる],
  [#strong[ドルーデ模型]の運動方程式から電気伝導度$sigma = n e^2 tau slash m$を導き、銅の緩和時間と平均自由行程を見積もれる],
  [交流の電気伝導度と誘電率が、ローレンツ模型で復元力を0にした形になることを示し、金属が光を反射し、紫外線では透明になることと、熱伝導率と電気伝導度の比を説明できる],
)

#prereq[#box[第3巻]#sym.wj;#box[第3節]（抵抗力）、#box[第19巻]#sym.wj;#box[第1節]（電流密度、電気伝導度）、#box[第23巻]#sym.wj;#box[第6節]（ローレンツ模型）、#box[第45巻]#sym.wj;#box[第4節]（縮退フェルミ気体）、#box[第45巻]#sym.wj;#box[第5節]（電子比熱）、#box[第52巻]#sym.wj;#box[第7節]（格子熱伝導）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第19巻]では、導体の中で電流密度が電場に比例すること（オームの法則の局所形）を、実験の事実として使いました。

この節では、その比例の係数（電気伝導度）を、金属の中を動く電子の運動から導きます。同じ模型で、金属がなぜ光をよく反射し、紫外線では透明になるのか、なぜ電気をよく通す金属は熱もよく伝えるのかも説明できます。

#recall(src: [#box[第3巻]#sym.wj;#box[第3節]、#box[第19巻]#sym.wj;#box[第1節]、#box[第23巻]#sym.wj;#box[第6節]、#box[第45巻]#sym.wj;#box[第4節]、#box[第45巻]#sym.wj;#box[第5節]、#box[第52巻]#sym.wj;#box[第7節]])[
  - 抵抗力（#box[第3巻]#sym.wj;#box[第3節]）：速さに比例する抵抗力$-b v$を受けて一定の力$F$で動く物体は、時間がたつと終端速度$F slash b$に近づきます。
  - 電流密度と電気伝導度（#box[第19巻]#sym.wj;#box[第1節]）：数密度$n$、電荷$q$の粒子が速度$bold(v)$で動くと、電流密度は$bold(J) = n q bold(v)$です。多くの導体では$bold(J) = sigma bold(E)$（オームの法則の局所形）で、$sigma$が電気伝導度です。
  - ローレンツ模型（#box[第23巻]#sym.wj;#box[第6節]）：$dot.double(x) + gamma dot(x) + omega_0^2 x = -(e slash m) E(t)$で、$E prop ee^(-ii omega t)$のとき、分極は$P = -n e x$（$n$は電子の数密度）です。比誘電率$epsilon_"r" = 1 + P slash (epsilon_0 E)$は$1 + omega_"p"^2 slash (omega_0^2 - omega^2 - ii gamma omega)$（$omega_"p"^2 = n e^2 slash (epsilon_0 m)$）です。
  - 縮退フェルミ気体（#box[第45巻]#sym.wj;#box[第4節]）：電子の数密度を$n$とすると、フェルミ波数は$k_"F" = (3 pi^2 n)^(1 slash 3)$、フェルミエネルギーは$epsilon_"F" = ℏ^2 k_"F"^2 slash (2 m)$、フェルミ速度は$v_"F" = ℏ k_"F" slash m$です。銅では$n = 8.47 times 10^28 space "m"^(-3)$、$epsilon_"F" approx 7.0$~eV、$v_"F" approx 1.6 times 10^6$~#box[m/s]です。
  - 電子比熱（#box[第45巻]#sym.wj;#box[第5節]）：伝導電子の熱容量は、フェルミエネルギーでの状態密度$g(epsilon_"F")$を使って$C = (pi^2 slash 3) g(epsilon_"F") k_"B"^2 T$です。自由電子では$g(epsilon_"F") = 3 N slash (2 epsilon_"F")$（$N$は伝導電子の数）です。
  - 格子熱伝導（#box[第52巻]#sym.wj;#box[第7節]）：熱を運ぶ粒子の気体の熱伝導率の目安は、単位体積あたりの熱容量$C$、速さ$v$、平均自由行程$ell$で$kappa approx C v ell slash 3$です。
]

#part[自由電子模型]

#step(1, [伝導電子を自由な粒子とみる])[
  金属の原子は、いちばん外側の電子（価電子）を手放して正のイオンになり、その電子は結晶全体を動き回ります。

  この電子を伝導電子と呼びます。伝導電子は、イオンからも、ほかの電子からも力を受けますが、まずはそれを無視し、金属の大きさの箱の中を自由に動くフェルミ粒子とみなします。

  銅やナトリウムでは原子1~つから電子1~つ、アルミニウムでは3~つが伝導電子になります。伝導電子の数密度$n$は、原子の数密度に、原子1~つあたりの伝導電子の数をかけたものです。
]

#definition(title: [定義　自由電子模型])[
  金属の伝導電子を、金属の大きさの箱の中を自由に動く、相互作用のないフェルミ粒子の気体とみなす模型を、#strong[自由電子模型]（free electron model）と呼びます。
]

#part[ドルーデ模型]

#step(2, [電場の中の電子の運動])[
  電場$bold(E)$をかけると、電子は力$-e bold(E)$を受けて加速されます。けれども、電子は結晶の乱れ（原子の振動や不純物）でときどき散乱され、運動の向きがばらばらになります。

  散乱が平均して時間$tau$ごとに起きるとすると、平均の運動量$m bold(v)$は散乱で失われ、1~秒あたり$m bold(v) slash tau$ずつ減ります。

  この効果を抵抗力$-m bold(v) slash tau$で表すと
  $ m (dif bold(v)) / (dif t) = -e bold(E) - m / tau bold(v) $
  です。時間$tau$を緩和時間（relaxation time）と呼びます。時間がたつと（#box[第3巻]#sym.wj;#box[第3節]の終端速度と同じく）、平均の速度は
  $ bold(v)_"d" = -(e tau) / m bold(E) $
  に落ち着きます。これを流れの速度（ドリフト速度）と呼びます。電流密度は$bold(J) = -n e bold(v)_"d"$なので
  $ bold(J) = (n e^2 tau) / m bold(E) $
  で、オームの法則の局所形が出ます。
]

#definition(title: [定義　ドルーデ模型])[
  金属の伝導電子が、電場で加速され、平均して緩和時間$tau$ごとに散乱されて速度の向きがばらばらになるとみて、平均の速度に$-m bold(v) slash tau$の抵抗力を入れる模型を、#strong[ドルーデ模型]（Drude model）と呼びます。電気伝導度は
  $ sigma = (n e^2 tau) / m $
  です。
]

#step(3, [電場をかけると、フェルミ球がずれる])[
  電場がないとき、伝導電子の速度は、速度の空間で半径$v_"F"$の球（フェルミ球）を埋めています。平均の速度は0です。

  電場をかけると、どの電子も同じだけ加速されるので、球全体が$delta bold(v) = -e bold(E) tau slash m$だけずれて止まります（図1.1）。

  ずれは、電子の速さ$v_"F"$にくらべてとても小さく、ふつうの電流では$10^(-4)$~#box[m/s]ほどです（手が止まりやすいところ）。
]

#zu("1.1", fig11, [速度の空間のフェルミ球（2~次元の切り口）。電場$bold(E)$をかけると、負の電荷の電子は電場と逆向きに加速され、球全体が$delta bold(v) = -e bold(E) tau slash m$だけずれる（ずれは大きく描いた）。])

#example("read-1",split:false,title: [銅の緩和時間と平均自由行程])[
  室温の銅の電気伝導度は$sigma = 5.96 times 10^7$~#box[S/m]です。ドルーデ模型の式から
  $ tau = (m sigma) / (n e^2) = (9.11 times 10^(-31) times 5.96 times 10^7) / (8.47 times 10^28 times (1.602 times 10^(-19))^2) "s" med approx 2.5 times 10^(-14) "s" $
  です。散乱のあいだに電子が進む距離（平均自由行程）は、電子がフェルミ速度で動いているので
  $ ell = v_"F" tau approx 1.6 times 10^6 times 2.5 times 10^(-14) "m" med approx 4 times 10^(-8) "m" med = 40 "nm" $
  で、原子の間隔（0.26~nm）の150~倍ほどです。
]

#readeq[
  - #strong[単位]：$n e^2 tau slash m$の単位は#box[C²·s/(kg·m³)]です。$1 "J" med = 1 "kg·m²/s²"$を使うと#box[C²/(J·s·m)]になります。さらに#box[C/s]をA、#box[J/C]をVに置き換えると#box[A/(V·m)]、つまり#box[S/m]になります。
  - #strong[電荷の符号]：$sigma$には電荷が2#sym.wj;乗で入るので、正の電荷の粒子が流れても同じ形です。正負は、ホール効果（#box[第10節]）で見分けます。
  - #strong[どの電子が速いのか]：フェルミ球の中の電子は$v_"F"$ほどで動いていますが、電流を決めるのは、全体のずれ$delta bold(v)$だけです。散乱の時間を決めるのは、移る先の空いた状態があるフェルミ面の近くの電子です。
]

#part[交流の電場と光]

#step(4, [交流の電気伝導度])[
  電場が$bold(E) = op("Re")[tilde(bold(E)) ee^(-ii omega t)]$のように振動するとき、平均の速度も$tilde(bold(v)) ee^(-ii omega t)$と書けて、運動方程式は$-ii omega m tilde(bold(v)) = -e tilde(bold(E)) - m tilde(bold(v)) slash tau$です。これを解いて$tilde(bold(J)) = -n e tilde(bold(v))$を作ると
  $ tilde(bold(J)) = sigma(omega) tilde(bold(E)), quad sigma(omega) = sigma_0 / (1 - ii omega tau) quad (sigma_0 = (n e^2 tau) / m) $
  です。$omega tau << 1$では直流と同じ$sigma_0$、$omega tau >> 1$では$sigma approx ii sigma_0 slash (omega tau)$で、電流は電場から位相が$pi slash 2$遅れます。
]

#step(5, [ローレンツ模型で、ばねをはずしたもの])[
  電子のずれを$x$とすると$v = dot(x)$で、ドルーデ模型の運動方程式は
  $ dot.double(x) + 1 / tau dot(x) = -e / m E(t) $
  です。これは、#box[第23巻]#sym.wj;#box[第6節]のローレンツ模型で、復元力を0（$omega_0 = 0$）、抵抗の係数を$gamma = 1 slash tau$にしたものです。したがって、伝導電子の比誘電率は
  $ epsilon_"r" (omega) = 1 - omega_"p"^2 / (omega^2 + ii omega slash tau), quad omega_"p"^2 = (n e^2) / (epsilon_0 m) $
  です。束縛されていない電子は、ゆっくりした電場にはどこまでもついていき、電流になります。これは$1 + ii sigma(omega) slash (epsilon_0 omega)$とも書けます（確認問題1.2(2)）。
]

#theorem(title: [定理　ドルーデ模型の交流の応答])[
  ドルーデ模型では、角振動数$omega$の電場に対する電気伝導度と比誘電率は
  $ sigma(omega) = sigma_0 / (1 - ii omega tau), quad epsilon_"r" (omega) = 1 + (ii sigma(omega)) / (epsilon_0 omega) = 1 - omega_"p"^2 / (omega^2 + ii omega slash tau) $
  です。$omega tau >> 1$では$epsilon_"r" approx 1 - omega_"p"^2 slash omega^2$で、$omega < omega_"p"$なら負、$omega > omega_"p"$なら正になります。
]

#zu("1.2", fig12, [ドルーデ模型の金属に垂直に当たる光の反射率$R = abs((tilde(n) - 1) slash (tilde(n) + 1))^2$（$tilde(n) = sqrt(epsilon_"r")$は複素屈折率、$1 slash tau = 0.02 omega_"p"$。#box[第24巻]#sym.wj;#box[第2節]）。$omega_"p"$より低い角振動数の光はほとんど全部反射され、$omega_"p"$をこえると急に透明になる。])

#example("read-2",split:false,title: [ナトリウムが紫外線を通す])[
  ナトリウムは$n = 2.53 times 10^28 space "m"^(-3)$なので
  $ omega_"p" = sqrt((n e^2) / (epsilon_0 m)) = sqrt((2.53 times 10^28 times (1.602 times 10^(-19))^2) / (8.854 times 10^(-12) times 9.11 times 10^(-31))) space "s"^(-1) med approx 9.0 times 10^15 space "s"^(-1) $
  です。この角振動数の光の波長は$2 pi c slash omega_"p" approx 210$~nmです。$epsilon_"r" < 0$では、屈折率がほとんど純虚数になって光は中に入れず、反射されます（図1.2）。

  ナトリウムは目に見える光をよく反射しますが、薄い膜は、波長がおよそ210~nmより短い紫外線を通すことが測られていて、この見積もりとよく合います。
]

#part[電気と熱の伝わりやすさ]

#step(6, [電子が運ぶ熱])[
  金属では、伝導電子も熱を運びます。#box[第52巻]#sym.wj;#box[第7節]の式で、熱容量を単位体積あたりの電子比熱$C = (pi^2 slash 2) n k_"B"^2 T slash epsilon_"F"$（$g(epsilon_"F") = 3 N slash (2 epsilon_"F")$を入れ、体積で割ったもの）、速さを$v_"F"$、平均自由行程を$v_"F" tau$とすると、$epsilon_"F" = m v_"F"^2 slash 2$を使って
  $ kappa approx 1 / 3 C v_"F"^2 tau = (pi^2 n k_"B"^2 T tau) / (3 m) $
  です。$sigma = n e^2 tau slash m$との比をとると、$n$、$tau$、$m$が消えて
  $ kappa / (sigma T) = pi^2 / 3 (k_"B" / e)^2 $
  になり、値は$2.44 times 10^(-8)$~W·Ω/K²です。熱伝導率と電気伝導度の比が温度に比例し、その係数がどの金属でも同じだという、ヴィーデマン-フランツの法則（Wiedemann-Franz law）です。

  銅では、300~Kの$kappa = 401$~#box[W/(m·K)]から$kappa slash (sigma T) approx 2.2 times 10^(-8)$~W·Ω/K²で、よく合います。
]

#stuck[
  #qa(
    [電子は$10^6$~#box[m/s]で動いているのに、電子の流れの速さが遅いのはなぜですか。],
    [電流を決めるのは、フェルミ球全体のずれ$delta bold(v)$だけだからです。断面1~mm²の銅線に1~A流すと、電流密度は$10^6$~#box[A/m]²なので、流れの速度は
    $ v_"d" = J / (n e) = 10^6 / (8.47 times 10^28 times 1.602 times 10^(-19)) "m/s" med approx 7 times 10^(-5) "m/s" $
    です。電子1~つ1~つは速く動いていても、向きがそろっていないので、平均すると、ずれの分しか流れません。],
  )
]

#misread[
  「電子は、すべてのイオンにぶつかりながら進む」というのは誤りです。銅の平均自由行程は40~nmほどで、原子の間隔の150~倍もあります。

  完全に周期的に並んだイオンは、電子を散乱しません（#box[第2節]のブロッホの定理）。電子を散乱するのは、原子の熱振動（フォノン）や不純物など、周期からのずれです。

  そのため、金属の電気抵抗は温度とともに大きくなり、低温では不純物で決まる値に近づきます。
]

#summary[散乱を緩和時間$tau$でまとめると、電気伝導度は$sigma = n e^2 tau slash m$です。\ 交流の応答はローレンツ模型の$omega_0 = 0$の形で、金属は光をよく反射します。]

#exercise("E1-0", [反射の境目が変わらない金属],kind:[例題])[
ドルーデ模型に従う金属を冷やすと、直流の電気伝導度は4~倍になりました。反射の境目の角振動数は変わりません。

電子の質量は一定で、境目では散乱を無視できます。伝導電子の数密度と緩和時間はそれぞれ何倍になりましたか。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  ドルーデ模型の直流の応答を調べます。電場をかける前の平均速度は0です。アボガドロ定数は$6.022 times 10^23 space "mol"^(-1)$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　時刻$t = 0$に電場$E$をかけたとき、ステップ2の運動方程式を解いて、平均の速度が$v_"d" (1 - ee^(-t slash tau))$になることを示しなさい。],
    [(2)　アルミニウム（密度2.70~#box[g/cm³]、モル質量27.0~#box[g/mol]、原子1~つから伝導電子3~つ、$sigma = 3.77 times 10^7$~#box[S/m]）の伝導電子の数密度、フェルミエネルギー、フェルミ速度と、緩和時間を求めなさい。],
    [(3)　銅の温度を下げて、電気伝導度が室温の100~倍になったとします。緩和時間と平均自由行程はいくらになりますか。],
  )
]

#exercise("s1.2", [1.2])[
  交流の応答を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ4の運動方程式から、$sigma(omega) = sigma_0 slash (1 - ii omega tau)$を導きなさい。],
    [(2)　伝導電子の電流を、分極の時間微分$partial bold(P) slash partial t$とみると、比誘電率が$epsilon_"r" = 1 + ii sigma slash (epsilon_0 omega)$になることを示し、(1)を入れてローレンツ模型の$omega_0 = 0$の形になることを確かめなさい。],
    [(3)　銅で$omega tau = 1$になる光の振動数と波長を求めなさい（$tau = 2.5 times 10^(-14)$~s）。],
  )
]

#exercise("s1.3", [1.3])[
  光の反射と熱伝導を調べます。真空中の光速は$2.998 times 10^8$~#box[m/s]、真空の誘電率は$8.854 times 10^(-12)$~#box[F/m]とします。光は真空から金属の表面に垂直に入射します。反射の境目を求めるときには、電子の散乱と束縛電子の分極を無視します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　カリウム（$n = 1.40 times 10^28 space "m"^(-3)$）が透明になる光の波長を、ドルーデ模型で見積もりなさい。],
    [(2)　$omega tau >> 1$、$omega < omega_"p"$で$epsilon_"r" approx 1 - omega_"p"^2 slash omega^2 < 0$のとき、複素屈折率が純虚数$ii eta$（$eta > 0$）になり、反射率$abs((ii eta - 1) slash (ii eta + 1))^2$が1になることを示しなさい。],
    [(3)　比$kappa slash (sigma T)$で$n$、$tau$、$m$が消える理由を説明して値を計算し、アルミニウム（300~Kで$kappa = 237$~#box[W/(m·K)]、$sigma = 3.77 times 10^7$~#box[S/m]）の$kappa slash (sigma T)$とくらべなさい。],
  )
]

#deepdive[
  ドルーデは1900~年に、気体の分子運動論を金属の電子に当てはめてこの模型を作りました。電子を古典的な粒子とした彼の模型では、電子比熱が大きく出すぎるなどの問題がありましたが、1928~年にゾンマーフェルトが電子をフェルミ粒子として扱い直し、多くの問題が解けました。

  ステップ5の$omega_"p"$は、電子の集団の振動の角振動数で、プラズマ角振動数と呼ばれます（#box[第60巻]#sym.wj;#box[第2節]「プラズマ振動」）。

  銅や金の色は、伝導電子のほかに、内側の電子が光を吸収することで決まり、この節の模型だけでは説明できません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([自由電子模型で、伝導電子の数密度とフェルミエネルギーとフェルミ速度を見積もれる], [ステップ1、定義（自由電子模型）、確認問題1.1(2)]),
  ([ドルーデ模型から電気伝導度を導き、緩和時間と平均自由行程を見積もれる], [ステップ2・3、定義（ドルーデ模型）、図1.1、#study-ref("read-1")[解説例「銅の緩和時間と平均自由行程」]、式を読む、手が止まりやすいところ、よくある誤解、確認問題1.1]),
  ([交流の応答がローレンツ模型の形になることを示し、光の反射と熱伝導率との比を説明できる], [ステップ4〜6、定理、図1.2、#study-ref("read-2")[解説例「ナトリウムが紫外線を通す」]、確認問題1.2・1.3]),
)

#nextsec([第2節　ブロッホの定理])[
  完全に周期的なポテンシャルの中の電子の波動関数は、平面波と、格子の周期をもつ関数の積の形に書けます。周期的に並んだイオンが電子を散乱しない理由が、ここにあります。
]
]
