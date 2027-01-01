#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：電気抵抗率と温度（模式図）。灰：ふつうの金属は低温で一定の値（残留抵抗）に近づく。
// 橙：超伝導体は転移温度 T_c（ここでは水銀の 4.15 K）で、抵抗率が突然0になる。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.55
  let sy = 2.3
  let st = (paint: c.sub, thickness: 0.5pt)
  let Tc = 4.15
  line((0, 0), (10.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.12 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((10.8 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$T$])
  content((0, 1.12 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[電気抵抗率])
  let rn(T) = 0.42 + 0.58 * calc.pow(T / 10, 3)
  let rs(T) = 0.20 + 0.62 * calc.pow(T / 10, 3)
  line(..range(0, 101).map(i => { let T = 10 * i / 100; (T * sx, rn(T) * sy) }), stroke: 1.0pt + c.sub)
  line(..range(0, 61).map(i => { let T = Tc + (10 - Tc) * i / 60; (T * sx, rs(T) * sy) }), stroke: 1.0pt + c.orange)
  line((Tc * sx, rs(Tc) * sy), (Tc * sx, 0), stroke: 1.0pt + c.orange)
  line((Tc * sx, 0.012), (0, 0.012), stroke: 1.6pt + c.orange)
  for (x, t) in ((Tc, [$T_"c"$]), (10, [10 K])) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub, t))
  }
  content((0, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[0])
  content((10 * sx + 0.08, rn(10) * sy), anchor: "west", lab(size: 7pt, fill: c.sub)[ふつうの金属])
  content((10 * sx + 0.08, rs(10) * sy), anchor: "west", lab(size: 7pt, fill: c.orange)[超伝導体])
  content((0.12, rn(0) * sy + 0.05), anchor: "south-west", lab(size: 7pt, fill: c.sub)[残留抵抗])
})

// 図4.2：一様な磁場の中の球（磁場の向きは上）。青の線は磁力線。(a) 常伝導の状態：磁場は球を素通りする。
// 完全導体を、この状態から冷やしても、中の磁場は変わらない。(b) 超伝導の状態：磁場は押し出され、球の中は0。
// 外の磁力線は、ψ = (1/2) B_0 ϖ²(1 − R³/r³) が一定の線（ϖ は軸からの距離）。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.68
  let cs = (0.3, 0.6, 0.9, 1.2, 1.5, 1.8)
  let zmax = 2.2
  let wsolve(cc, z) = {
    let lo = calc.sqrt(calc.max(1 - z * z, 0)) + 0.000001
    let hi = 6.0
    for it in range(46) {
      let mid = (lo + hi) / 2
      let f = mid * mid * (1 - 1 / calc.pow(mid * mid + z * z, 1.5)) - cc * cc
      if f > 0 { hi = mid } else { lo = mid }
    }
    (lo + hi) / 2
  }
  let X0 = 0
  circle((X0, 0), radius: s, fill: c.gray-l, stroke: 0.8pt + c.sub)
  for cc in cs {
    for sg in (-1, 1) {
      line((X0 + sg * cc * s, -zmax * s), (X0 + sg * cc * s, zmax * s), stroke: 0.6pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.3))
    }
  }
  content((X0, -zmax * s - 0.15), anchor: "north", lab(size: 7.5pt)[(a) 常伝導（$T > T_"c"$）])
  let X1 = 3.9
  circle((X1, 0), radius: s, fill: c.blue-l, stroke: 0.6pt + c.sub)
  for cc in cs {
    for sg in (-1, 1) {
      let pts = range(0, 45).map(i => {
        let z = -zmax + 2 * zmax * i / 44
        (X1 + sg * wsolve(cc, z) * s, z * s)
      })
      line(..pts, stroke: 0.6pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.3))
    }
  }
  content((X1, -zmax * s - 0.15), anchor: "north", lab(size: 7.5pt)[(b) 超伝導（$T < T_"c"$）])
})

// 図4.3：臨界磁場 μ0 H_c と温度。放物線 μ0 H_c (0)[1 − (T/T_c)²]で描いた。
// 鉛 7.19 K・80.3 mT、水銀 4.15 K・41.2 mT、スズ 3.72 K・30.5 mT、アルミニウム 1.18 K・10.5 mT。
#let fig43 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.72
  let sy = 0.042
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (8.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 95 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.6 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$T$ (K)])
  content((0, 95 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$mu_0 H_"c"$ (mT)])
  for x in (2, 4, 6, 8) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    content((x * sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[#x])
  }
  content((0, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[0])
  for y in (40, 80) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: st)
    content((-0.1, y * sy), anchor: "east", lab(size: 7pt, fill: c.sub)[#y])
  }
  let data = (([鉛], 7.19, 80.3, c.blue), ([水銀], 4.15, 41.2, c.orange), ([スズ], 3.72, 30.5, c.green), ([アルミニウム], 1.18, 10.5, c.purple))
  for (nm, tc, b0, col) in data {
    line(..range(0, 61).map(i => { let T = tc * i / 60; (T * sx, b0 * (1 - calc.pow(T / tc, 2)) * sy) }), stroke: 1.0pt + col)
    content((0.1, b0 * sy + 0.07), anchor: "south-west", lab(size: 7pt, fill: col, nm))
  }
  content((6.6 * sx, 70 * sy), anchor: "center", lab(size: 7.5pt, fill: c.sub)[常伝導])
  content((2.3 * sx, 52 * sy), anchor: "center", lab(size: 7.5pt, fill: c.blue)[超伝導（鉛）])
})

// 図4.4：磁場の強さ H と、体積あたりのギブスの自由エネルギー（温度は一定）。常伝導（灰）は H によらない。
// 超伝導（青）は μ0 H²/2 だけ上がり、H_c で常伝導と等しくなる。H > H_c の破線の部分は実現しない。
#let fig44 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.6
  let sy = 1.3
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (1.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.5 * sx + 0.06, 0), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$H$])
  content((0, 1.9 * sy + 0.06), anchor: "south", lab(size: 7.5pt, fill: c.sub)[ギブスの自由エネルギー])
  let g0 = 0.35
  line((0, (g0 + 1) * sy), (1.42 * sx, (g0 + 1) * sy), stroke: 1.0pt + c.sub)
  line(..range(0, 41).map(i => { let h = i / 40; (h * sx, (g0 + h * h) * sy) }), stroke: 1.0pt + c.blue)
  line(..range(0, 21).map(i => { let h = 1 + 0.3 * i / 20; (h * sx, (g0 + h * h) * sy) }), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dashed"))
  line((sx, -0.05), (sx, (g0 + 1) * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((sx, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[$H_"c"$])
  content((0, -0.1), anchor: "north", lab(size: 7pt, fill: c.sub)[0])
  line((0.12, g0 * sy), (0.12, (g0 + 1) * sy), stroke: 0.6pt + c.orange, mark: (start: "stealth", end: "stealth", fill: c.orange, scale: 0.35))
  content((0.18, (g0 + 0.5) * sy), anchor: "west", lab(size: 7pt, fill: c.orange)[$mu_0 H_"c"^2 slash 2$])
  content((1.42 * sx + 0.06, (g0 + 1) * sy), anchor: "west", lab(size: 7pt, fill: c.sub)[常伝導])
  content((1.3 * sx + 0.06, (g0 + 1.69) * sy), anchor: "west", lab(size: 7pt, fill: c.blue)[超伝導])
})

#opener(no: 4, title: [超伝導の現象], subtitle: [抵抗が消えるだけでなく、磁場を押し出す])

#goals(time: [80〜100分],
  [#strong[超伝導]で電気抵抗が0になることとその確かめ方（輪に流した電流）を説明し、ドルーデ模型で緩和時間を無限大にした完全導体では中の磁場が変わらないことを導いて、#strong[マイスナー効果]との違いを説明できる],
  [臨界磁場と、磁場の中のギブスの自由エネルギーから、超伝導の凝縮エネルギーを求められる],
  [転移のエントロピーと、同位体効果・エネルギーのすき間の実験から、超伝導の状態の特徴を説明できる],
)

#prereq[#box[第19巻第1節]・#box[第7節]（電気伝導度、アンペールの法則）、#box[第53巻第1節]（ドルーデ模型）、#box[第24巻第7節]（表皮効果）、#box[第20巻第3節]・#box[第5節]（ファラデーの法則の微分形、時定数）、#box[第22巻第7節]（磁場の強さH）、#box[第33巻第2節]・#box[第7節]（ギブスの自由エネルギー、クラウジウス-クラペイロンの式）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

#box[第1〜3節]では、電子のスピンがそろう磁性を見ました。この節からは、もう1~つの大きな話題、超伝導に進みます。

ある温度より下で電気抵抗が消える現象ですが、それだけなら「とても抵抗の小さい金属」と区別がつきません。

超伝導の本当の特徴は、中から磁場を押し出すこと（マイスナー効果）にあり、そのおかげで超伝導は、熱力学で扱える1~つの状態（相）になります。

この節では、実験の事実と熱力学から、超伝導の状態の性質を整理します。理論は、#box[第5〜7節]で組み立てます。

#recall(src: [#box[第19巻第1節]・#box[第7節]、#box[第53巻第1節]、#box[第24巻第7節]、#box[第20巻第3節]・#box[第5節]、#box[第22巻第7節]、#box[第33巻第2節]・#box[第7節]])[
  - 電気伝導度（#box[第19巻第1節]）とアンペールの法則（#box[第19巻第7節]）：$bold(J) = sigma bold(E)$で、$sigma$の逆数が抵抗率です。電流がゆっくり変わるときは、#h(1.2pt)$nabla times bold(B) = mu_0 bold(J)$です。また$nabla times (nabla times bold(B)) = nabla (nabla dot bold(B)) - nabla^2 bold(B)$です（#box[第16巻第7節]）。
  - ドルーデ模型（#box[第53巻第1節]）：電子の運動方程式は$m dif bold(v) slash upright(d) t = -e bold(E) - (m slash tau) bold(v)$で、電流密度$bold(J) = -n e bold(v)$（$n$は伝導電子の数密度）から、電気伝導度は$sigma = n e^2 tau slash m$です。プラズマ角振動数は$omega_"p"^2 = n e^2 slash (epsilon_0 m)$です。
  - 表皮効果（#box[第24巻第7節]）：よい導体の中では、角振動数$omega$の電磁場は、深さ$delta = sqrt(2 slash (mu_0 sigma omega))$ほどで減ります。
  - ファラデーの法則の微分形と時定数（#box[第20巻第3節]・#box[第5節]）：$nabla times bold(E) = -partial bold(B) slash partial t$です。自己インダクタンス$L$と抵抗$R$の回路では、電流は$I = I_0 ee^(-R t slash L)$で減り、$L slash R$を時定数と呼びました。
  - 磁場の強さH（#box[第22巻第7節]）：$bold(B) = mu_0 (bold(H) + bold(M))$で、$bold(H)$の渦は自由な電流だけで決まります。巻き数$N$、長さ$ell$の長いソレノイドに電流$I$を流すと、中に物質があってもなくても$H = N I slash ell$です。
  - ギブスの自由エネルギーとクラウジウス-クラペイロンの式（#box[第33巻第2節]・#box[第7節]）：$G = U - T S + P V$で、$dif G = -S dif T + V dif P$です。温度と圧力が決まると、$G$の低い相が実現します。2~つの相の共存曲線の上では2~つの$G$が等しく、その傾きは$dif P slash upright(d) T = (s_2 - s_1) slash (v_2 - v_1)$（$s$、$v$は1~molあたりのエントロピーと体積）で、$T (s_2 - s_1)$が潜熱です。
]

#part[抵抗が0になる]

#step(1, [突然消える電気抵抗])[
  カメルリング・オネスは1911~年、液体ヘリウムで水銀を冷やし、電気抵抗が4.2~Kあたりで突然0になることを見つけました。

  このように、ある温度$T_"c"$より下で抵抗が0になる金属や合金はたくさんあります。たとえば、アルミニウム1.2~K、スズ3.7~K、鉛7.2~K、ニオブ9.3~Kです。

  一方、銅・銀・金は、これまで調べられたいちばん低い温度でも超伝導になっていません。ふつうの金属の抵抗率は、低温で、不純物や結晶の乱れで決まる一定の値（残留抵抗）に近づきます（図4.1）。
]

#zu("4.1", fig41, [電気抵抗率と温度（模式図）。ふつうの金属（灰）は、低温で一定の値（残留抵抗）に近づく。超伝導体（橙）は、転移温度$T_"c"$で抵抗率が突然0になる。])

#step(2, [輪に流した電流は減らない])[
  抵抗が「とても小さい」のか「本当に0」なのかは、電圧計では決められません。そこで、超伝導の輪に電流を流しておき、減るかどうかを見ます。

  自己インダクタンス$L$、抵抗$R$の輪の電流は$I = I_0 ee^(-R t slash L)$で減るので、時定数$L slash R$の下限がわかれば、$R$の上限がわかります。
]

#example("read-5",split:false,title: [超伝導の輪の抵抗の上限])[
  超伝導のコイルに流した電流の時定数が、10万年（$3.2 times 10^12$~s）より長いことが確かめられています（ファイルとミルズ、1963~年）。

  半径1~cm、太さ1~mmの輪（自己インダクタンス約$4 times 10^(-8)$~H）で同じ時定数が確かめられたとすると
  $ R < L / (3.2 times 10^12 "s") = (4 times 10^(-8) "H") / (3.2 times 10^12 "s") approx 1 times 10^(-20) space Omega $
  です。同じ形の銅の輪は、4~Kでも抵抗率が$10^(-11) "Ω·m"$ほど残るので、抵抗は
  $ R = rho times (2 pi times 0.01 "m") / (pi times (0.0005 "m")^2) approx 8 times 10^(-7) space Omega $
  で、時定数は$L slash R approx 0.05$~sです。
]

#part[完全導体と超伝導体]

#step(3, [抵抗のない導体の中の磁場])[
  抵抗が0になっただけの導体を、完全導体（perfect conductor）と呼びます。完全導体では、何が起きるでしょうか。

  ドルーデ模型で$tau -> infinity$とすると、電子の運動方程式は$m dif bold(v) slash upright(d) t = -e bold(E)$で、$bold(J) = -n e bold(v)$なので
  $ (partial bold(J)) / (partial t) = (n e^2) / m bold(E) $
  です。両辺の回転をとり、ファラデーの法則$nabla times bold(E) = -partial bold(B) slash partial t$を使うと
  $ nabla times (partial bold(J)) / (partial t) = -(n e^2) / m (partial bold(B)) / (partial t) $
  です。一方、アンペールの法則$nabla times bold(B) = mu_0 bold(J)$の回転をとると、#h(1.2pt)$nabla dot bold(B) = 0$から$nabla times (nabla times bold(B)) = -nabla^2 bold(B)$なので、#h(1.2pt)$-nabla^2 bold(B) = mu_0 nabla times bold(J)$です。これを$t$で微分して上の式を入れると
  $ nabla^2 (partial bold(B)) / (partial t) = 1 / lambda^2 (partial bold(B)) / (partial t), quad lambda = sqrt(m / (mu_0 n e^2)) $
  です。導体が$x > 0$を占め、$bold(B)$が$z$の向きで$x$だけによるとき、$dot(B) = partial B slash partial t$は$dif^2 dot(B) slash upright(d) x^2 = dot(B) slash lambda^2$を満たし、奥へ行くほど限りなく大きくなる解を除くと
  $ dot(B)(x) = dot(B)(0) ee^(-x slash lambda) $
  です。鉛の伝導電子（$n = 1.32 times 10^29 space "m"^(-3)$）では
  $ lambda = sqrt((9.109 times 10^(-31)) / (4 pi times 10^(-7) times 1.32 times 10^29 times (1.602 times 10^(-19))^2)) "m" med approx 1.5 times 10^(-8) "m" $
  で、15~nmほどです。表面から$lambda$の何倍も奥では、磁場は時間とともに変わりません。
]

#step(4, [完全導体は、磁場を閉じ込める])[
  ふつうの金属では、表皮の深さ$delta = sqrt(2 slash (mu_0 sigma omega))$は$omega -> 0$で限りなく大きくなり、変わらない磁場は奥まで入ります。

  完全導体は、$omega << omega_"p"$の変化なら、振動数によらず同じ深さ$lambda$でさえぎります（確認問題4.1(2)）。

  けれども、変わらない磁場を追い出すことはしません。完全導体を磁場の中で冷やせば、中の磁場はそのまま残り、冷やしてから磁場をかければ、磁場は入りません。中の磁場は、どの順に操作したかで決まります。
]

#step(5, [超伝導体は、磁場を押し出す])[
  マイスナーとオクセンフェルトは1933~年、スズや鉛を磁場の中で$T_"c"$より下に冷やすと、中の磁場が外へ押し出されることを見つけました（図4.2）。

  冷やしてから磁場をかけても、磁場の中で冷やしても、表面のごく近くを除いて、中の磁場は$bold(B) = bold(0)$になります。

  操作の順によらないので、$bold(B) = bold(0)$は超伝導の状態そのものの性質で、超伝導体は完全導体とは違います。
]

#zu("4.2", fig42, [一様な磁場の中の球（磁場は上向き）。青の線は磁力線。(a)常伝導の状態では、磁場は球を素通りする。完全導体なら、この状態から冷やしても中の磁場は変わらない。(b)超伝導の状態では、磁場が押し出され、球の中は0になる。])

#definition(title: [定義　超伝導とマイスナー効果])[
  ある温度$T_"c"$（転移温度）より下で、電気抵抗が0になり、中から磁場を押し出す状態を、#strong[超伝導]（superconductivity）と呼びます。

  超伝導体が、それまでの操作によらず、中の磁場を$bold(B) = bold(0)$にすることを、#strong[マイスナー効果]（Meissner effect）と呼びます。
]

#step(6, [完全反磁性])[
  磁場に平行な長い棒の超伝導体を考えます。中で$bold(B) = mu_0 (bold(H) + bold(M)) = bold(0)$なので
  $ bold(M) = -bold(H), quad chi_"m" = -1 $
  です。#box[第1節]のラーモア反磁性は$chi_"m" approx -10^(-9)$〜$-10^(-5)$でしたから、けた違いの反磁性です（完全反磁性）。表面から深さ$lambda$ほどまでの層を流れる電流がこの磁化を生み、外からの磁場を打ち消します（#box[第5節]）。
]

#part[臨界磁場と凝縮エネルギー]

#step(7, [強い磁場は超伝導をこわす])[
  超伝導体にかける磁場の強さ$H$を大きくしていくと、ある値$H_"c"$で超伝導が消え、磁場が入って常伝導にもどります。

  $H_"c"$を臨界磁場（critical field）と呼びます。臨界磁場は温度とともに下がり、$T_"c"$で0になります。測った値は、おおよそ
  $ H_"c" (T) approx H_"c" (0) [1 - (T / T_"c")^2] $
  に従います（図4.3）。$T$と$H$の平面で、この曲線は、超伝導の相と常伝導の相の共存曲線です。
]

#zu("4.3", fig43, [臨界磁場$mu_0 H_"c"$と温度。$mu_0 H_"c" (0) [1 - (T slash T_"c")^2]$で描いた（鉛7.19~K・80.3 mT、水銀4.15~K・41.2 mT、スズ3.72~K・30.5 mT、アルミニウム1.18~K・10.5 mT）。それぞれの曲線の下が超伝導、上が常伝導。])

#step(8, [磁場の中のギブスの自由エネルギー])[
  長さ$ell$、断面積$A$の長い棒を、同じ長さのソレノイド（巻き数$N$）にすき間なく入れ、電流$I$を流します。

  中は$H = N I slash ell$、$B = mu_0 (H + M)$です。$B$が$dif B$変わると、$N$~回の巻き線に起電力が生まれ、電源は電流をその起電力にさからって流すので、仕事
  $ dif W = I times N A dif B = ell A H dif B $
  をします。体積あたりでは
  $ H dif B = H dif (mu_0 H + mu_0 M) = upright(d) ((mu_0 H^2) / 2) + mu_0 H dif M $
  です。はじめの項は、棒がなくても必要な、磁場そのもののエネルギーの増え方です。残りの$mu_0 H dif M$が、棒に対してする仕事です（気体の$-P dif V$にあたります）。

  体積あたりの内部エネルギーは$dif U = T dif S + mu_0 H dif M$で、ギブスの自由エネルギーを$G = U - T S - mu_0 H M$とすると
  $ dif G = -S dif T - mu_0 M dif H $
  です。超伝導の状態では$M = -H$なので、温度一定で$H$を0から増やすと
  $ G_"s" (T, H) = G_"s" (T, 0) + integral_0^H mu_0 H' dif H' = G_"s" (T, 0) + (mu_0 H^2) / 2 $
  です（sは超伝導）。常伝導の状態では$M approx 0$なので、$G_"n" (T, H) = G_"n" (T, 0)$です（nは常伝導）。$H < H_"c"$で超伝導の$G$が低く、$H = H_"c"$で等しくなります（図4.4）。
]

#zu("4.4", fig44, [温度が一定のときの、磁場の強さ$H$と、体積あたりのギブスの自由エネルギー。常伝導（灰）は$H$によらず、超伝導（青）は$mu_0 H^2 slash 2$だけ上がる。$H_"c"$で等しくなり、それより強い磁場では常伝導が実現する（破線の部分は実現しない）。])

#theorem(title: [定理　超伝導の凝縮エネルギー])[
  体積あたりのギブスの自由エネルギーは、磁場のないとき、超伝導の状態の方が
  $ G_"n" (T, 0) - G_"s" (T, 0) = (mu_0 H_"c" (T)^2) / 2 $
  だけ低くなります。この差が凝縮エネルギー（condensation energy）です。
]

#example("read-6",split:false,title: [鉛の凝縮エネルギー])[
  鉛の0~Kの臨界磁場は$mu_0 H_"c" = 0.080$~Tなので
  $ (mu_0 H_"c"^2) / 2 = (mu_0 H_"c")^2 / (2 mu_0) = 0.080^2 / (2 times 4 pi times 10^(-7)) space "J/m"^3 med approx 2.5 times 10^3 space "J/m"^3 $
  です。伝導電子（$n = 1.32 times 10^29 space "m"^(-3)$）1~つあたりでは$1.9 times 10^(-26)$~J、つまり$1.2 times 10^(-7)$~eVです。鉛のフェルミエネルギー9.5~eVにくらべてはもちろん、$k_"B" T_"c" = 6.2 times 10^(-4)$~eVにくらべても、ずっと小さい値です。
]

#readeq[
  - #strong[単位]：$mu_0 H^2 = B^2 slash mu_0$はJ/m³で、$mu_0 H_"c"^2 slash 2$は、磁場のエネルギー密度$B^2 slash (2 mu_0)$（#box[第20巻第6節]）に$B = mu_0 H_"c"$を入れたものです。凝縮エネルギーは、磁場を押し出すのに必要なエネルギーで測られます。
  - #strong[大きさ]：得をするのが、フェルミ面から$k_"B" T_"c"$ほどの範囲の電子だけで、それぞれ$k_"B" T_"c"$ほど得をすると考えます。その割合は$k_"B" T_"c" slash epsilon_"F" approx 7 times 10^(-5)$なので、電子1~つあたり$4 times 10^(-8)$~eVほどで、#study-ref("read-6")[解説例「鉛の凝縮エネルギー」]の値の3分の1ほどの、大まかに合う大きさです。超伝導に関わるのは、フェルミ面のごく近くの電子です。
  - #strong[温度]：$T -> T_"c"$で$H_"c" -> 0$なので、2~つの$G$は$T_"c"$でつながります。
]

#step(9, [エントロピーと潜熱])[
  共存曲線$H = H_"c" (T)$の上では$G_"s" = G_"n"$です。曲線に沿って$T$を$dif T$、$H$を$dif H$動かしても等しいままなので、$dif G_"s" = upright(d) G_"n"$から
  $ -S_"s" dif T - mu_0 (-H) dif H = -S_"n" dif T - mu_0 times 0 times dif H $
  です。$H = H_"c"$として整理すると
  $ S_"n" - S_"s" = -mu_0 H_"c" (dif H_"c") / (dif T) $
  です。これは、#box[第33巻第7節]のクラウジウス-クラペイロンの式と同じ形の関係です。$dif H_"c" slash upright(d) T < 0$なので$S_"n" > S_"s"$で、超伝導の状態は、常伝導の状態より秩序がある（エントロピーが小さい）状態です。

  磁場の中で共存曲線を横切るときは、潜熱$T (S_"n" - S_"s")$を出し入れします。磁場のない$T = T_"c"$では$H_"c" = 0$なので潜熱は0で、熱容量だけが跳びます（確認問題4.2）。
]

#part[電子の対を指す手がかり]

#step(10, [同位体効果と、エネルギーのすき間])[
  超伝導のしくみを指す実験が、2~つあります。1~つは同位体効果（isotope effect）で、原子核の質量$M$（ステップ6〜9の磁化とは別のもの）だけが違う同位体をくらべると、$T_"c"$が$M^(-1 slash 2)$にほぼ比例します（水銀で、1950~年）。

  格子振動の振動数も$M^(-1 slash 2)$に比例するので（#box[第52巻第5節]）、格子振動（フォノン）が超伝導に関わっていることがわかります。

  もう1~つは、エネルギーのすき間（energy gap）です。ふつうの金属の電子の熱容量は温度に比例しますが（#box[第45巻第5節]）、超伝導体では低温で$ee^(-Delta slash (k_"B" T))$のように減ります。

  また、低温の超伝導体は、$h nu > 2 Delta$の電磁波しか吸収しません。多くの金属で$2 Delta approx 3.5 k_"B" T_"c"$です。スズ（3.72~K）では$2 Delta approx 3.5 times 8.617 times 10^(-5) times 3.72$~eV $approx 1.1 times 10^(-3)$~eVで、$nu = 2 Delta slash h approx 2.7 times 10^11$~Hzの電波にあたります。

  電子が対を作り、それを壊すのに$2 Delta$が要ると考えると、熱容量の減り方も、電磁波の吸収が始まる振動数も説明できます（#box[第7節]）。
]

#stuck[
  #qa(
    [完全導体とマイスナー効果は、同じことではないのですか。],
    [完全導体は、中の磁場が「変わらない」だけで、冷やす前に入っていた磁場は残ります（ステップ4）。超伝導体は、冷やす前に入っていた磁場も押し出し、中の磁場を0にします。この差が、超伝導が熱平衡の1~つの状態（相）であることを示しています。],
  )
  #qa(
    [磁石の上に超伝導体を置くと、なぜ浮くのですか。],
    [超伝導体の体積あたりのギブスの自由エネルギーは、磁場の中で$mu_0 H^2 slash 2$だけ上がります（ステップ8）。磁場の弱いところほどエネルギーが低いので、超伝導体は磁場の弱い向き、つまり磁石から遠ざかる向きに力を受けます。この力が重力とつり合うところで浮きます。],
  )
]

#misread[
  「超伝導体は抵抗が0の導体なので、中の磁場を閉じ込める」というのは誤りです。磁場を閉じ込めるのは完全導体の性質です。

  超伝導体は、磁場の中で冷やしても中の磁場を押し出し、$bold(B) = bold(0)$にします（マイスナー効果）。
]

#summary[超伝導体は電気抵抗が0になり、弱い磁場を内部から押し出します。これがマイスナー効果です。\ 単位体積あたりの凝縮エネルギーは$mu_0 H_"c"^2 slash 2$です。転移温度より低い正の温度では、超伝導相のほうが常伝導相よりエントロピーが小さくなります。]

#part[確認問題]

#exercise("s4.1", [4.1])[
  抵抗が0の導体を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　アルミニウムの伝導電子（$n = 1.81 times 10^29 space "m"^(-3)$）で$lambda = sqrt(m slash (mu_0 n e^2))$を求めなさい。また、$lambda = c slash omega_"p"$であることを示しなさい。],
    [(2)　ドルーデ模型で$tau -> infinity$のとき、比誘電率は$epsilon_"r" = 1 - omega_"p"^2 slash omega^2$です。$omega << omega_"p"$の電磁場が、導体の中で$ee^(-x slash lambda)$のように減ることを示しなさい。表皮の深さ$delta$とのちがいは何ですか。],
    [(3)　厚さ$d$の完全導体の板（$0 < x < d$）の両面で、磁場が同じように$dot(B)_0$の速さで変わるとき、中の$dot(B)(x)$を求めなさい。$d >> lambda$のとき、まん中の$dot(B)$は$dot(B)_0$の何倍ですか。],
    [(4)　超伝導の輪（自己インダクタンス約$4 times 10^(-8)$~H）の電流が、1~年（$3.2 times 10^7$~s）たっても、はじめの100万分の1より多くは減らなかったとします。輪の抵抗の上限と、時定数の下限を求めなさい。],
  )
]

#exercise("s4.2", [4.2])[
  超伝導の熱力学を調べます。$H_"c" (T) = H_"c" (0) [1 - (T slash T_"c")^2]$とします。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　スズ（$mu_0 H_"c" (0) = 0.031$~T、$T_"c" = 3.7$~K、伝導電子$n = 1.48 times 10^29 space "m"^(-3)$）の0~Kの凝縮エネルギーを、体積あたりと電子1~つあたりで求め、$k_"B" T_"c"$とくらべなさい。],
    [(2)　$S_"n" - S_"s"$を$T$の式で書き、$T = 0$と$T_"c"$で0になること、$T = T_"c" slash sqrt(3)$で最大になることを示しなさい。],
    [(3)　熱容量は$C = T partial S slash partial T$です。$T_"c"$で、超伝導側と常伝導側の熱容量の差$C_"s" - C_"n"$が$mu_0 T_"c" (dif H_"c" slash upright(d) T)^2$になることを示し、鉛（$mu_0 H_"c" (0) = 0.080$~T、$T_"c" = 7.2$~K）の値を求めなさい。],
    [(4)　鉛で、エネルギーのすき間$2 Delta approx 3.5 k_"B" T_"c"$と、吸収が始まる電磁波の振動数を求めなさい。また、質量数208の鉛の$T_"c"$を7.20~Kとして、質量数204の鉛の$T_"c"$を同位体効果から見積もりなさい。],
  )
]

#exercise("s4.3", [4.3])[
  半径$R$の超伝導体の球を、一様な磁場$bold(H)_0 = H_0 bold(e)_z$の中に置きます。球の外には電流がないので、#h(1.2pt)$nabla times bold(H) = bold(0)$から$bold(H) = -nabla psi$と書け、#h(1.2pt)$nabla dot bold(B) = 0$から$nabla^2 psi = 0$です。

  球の表面では、$bold(B)$の法線成分が0です。方位角によらない$psi(r, theta)$では、球座標で（#box[第16巻第6節]）
  $ bold(H) = -(partial psi) / (partial r) hat(bold(r)) - 1 / r (partial psi) / (partial theta) hat(bold(theta)), quad nabla^2 psi = 1 / r^2 partial / (partial r) (r^2 (partial psi) / (partial r)) + 1 / (r^2 sin theta) partial / (partial theta) (sin theta (partial psi) / (partial theta)) $
  です。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$psi = -H_0 (r + R^3 slash (2 r^2)) cos theta$が$nabla^2 psi = 0$と表面の条件を満たし、遠くで$bold(H) -> bold(H)_0$になることを示しなさい。],
    [(2)　球の表面の磁場の強さを$theta$の式で書き、赤道（$theta = pi slash 2$）と極（$theta = 0$）での値を求めなさい。],
    [(3)　赤道の磁場が臨界磁場に達すると、球の一部が常伝導になり始めます。それは$H_0$がいくらのときですか。鉛（$mu_0 H_"c" = 0.080$~T）の0~Kでの値を求めなさい。],
  )
]

#deepdive[
  カメルリング・オネスは、1908~年に初めてヘリウムを液体にし、その3~年後に超伝導を見つけました。

  金属や合金の転移温度は、長いあいだ23~Kほどが最高でしたが、1986~年に銅の酸化物で、より高い転移温度の超伝導が見つかり、液体窒素の温度（77~K）より高い転移温度のものも作られています。

  ニオブなどの超伝導体（第2種と呼びます）では、ある強さより強い磁場が、細い糸の形で中に入ります。

  この糸のふるまいは、#box[第6節]のギンツブルグ-ランダウ理論で理解できます。超伝導の電磁石は、病院のMRIや加速器で使われています。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([超伝導で抵抗が0になることと、その確かめ方を説明できる], [ステップ1・2、図4.1、#study-ref("read-5")[解説例「超伝導の輪の抵抗の上限」]、確認問題4.1(4)]),
  ([完全導体では中の磁場が変わらないことを導き、マイスナー効果との違いを説明できる], [ステップ3〜6、図4.2、定義、手が止まりやすいところ、よくある誤解、確認問題4.1・4.3]),
  ([磁場の中のギブスの自由エネルギーから、凝縮エネルギーを求められる], [ステップ7・8、図4.3・4.4、定理、#study-ref("read-6")[解説例「鉛の凝縮エネルギー」]、式を読む、確認問題4.2(1)]),
  ([エントロピーと実験から、超伝導の状態の特徴を説明できる], [ステップ9・10、確認問題4.2(2)〜(4)]),
)

#nextsec([第5節　ロンドン方程式])[
  マイスナー効果を表す方程式を立て、磁場が表面から侵入長の深さだけ入ることを導きます。
]
]
