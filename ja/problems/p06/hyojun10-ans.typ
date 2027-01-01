#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：ω_r/ω_φ = 1.12 の軌道（ずれを誇張）。近点 1〜4 が、回る向きと逆にもどる
#let fig-back = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r0 = 1.35
  let A = 0.3
  let nu = 1.12
  let rr(ph) = r0 * (1 - A * calc.cos(nu * ph))
  let phmax = 2 * calc.pi * 3 / nu
  line(..range(0, 481).map(i => { let ph = phmax * i / 480; (rr(ph) * calc.cos(ph), rr(ph) * calc.sin(ph)) }), stroke: (paint: c.blue, thickness: 0.9pt))
  let rmin = r0 * (1 - A)
  for k in range(0, 4) {
    let ph = 2 * calc.pi * k / nu
    line((0, 0), (1.62 * r0 * calc.cos(ph), 1.62 * r0 * calc.sin(ph)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    circle((rmin * calc.cos(ph), rmin * calc.sin(ph)), radius: 0.065, fill: c.ink, stroke: none)
    content((1.78 * r0 * calc.cos(ph), 1.78 * r0 * calc.sin(ph)), anchor: "center", lab(size: 8pt)[#(k + 1)])
  }
  let dl = 2 * calc.pi * (1 / nu - 1)
  arc((0, 0), start: 0deg, stop: dl * 1rad, radius: 0.55, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.35))
  // 回る向き（外側の弧）
  arc((0, 0), start: 100deg, stop: 140deg, radius: 2.05, anchor: "origin", stroke: (paint: c.green, thickness: 0.9pt), mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((2.15 * calc.cos(120deg), 2.15 * calc.sin(120deg)), anchor: "south-east", lab(size: 8pt, fill: c.green)[回る向き])
  line((0.62 * calc.cos(dl / 2), 0.62 * calc.sin(dl / 2)), (2.6, -0.5), stroke: (paint: c.red, thickness: 0.4pt))
  content((2.65, -0.5), anchor: "west", lab(size: 8pt, fill: c.red)[1周あたりにもどる角 $abs(Delta)$])
  circle((0, 0), radius: 0.1, fill: c.orange, stroke: none)
})

#solution([10], level: "hyojun", title: [太陽のまわりのちりは、近点を進めるか、もどすか], display: [太陽のまわりのちりは、\ 近点を進めるか、もどすか], aim: [広がった質量の引力を球殻の定理で書くこと。円軌道のまわりの振動から、近点の動く向きと大きさを求め、観測と比べること。], fuda: "6-1, 6-8, 2-1", back: [第6巻第1節の球殻の定理、第8節の円軌道の安定性と近点の向き、第2巻第1節の1次の近似])[
  #plan[
    ちりは太陽を中心に一様に広がっているので、薄い球殻に分けて、球殻の定理を使います。惑星を引くのは、惑星より内側のちりだけです。内側のちりの質量は $r$ とともに増えるので、力の形は逆2乗からずれます。

    力がわかれば、有効ポテンシャルの2階微分から $omega_r$ が、円軌道の条件から $omega_phi$ が出ます。2つの比が1からどちらにずれるかで、近点が進むか、もどるかが決まります。
  ]
  #solve[
    #strong[(1)]　惑星より外側のちりの球殻は、惑星に力をおよぼしません。内側のちりは、質量が太陽の位置に集まったときと同じ力をおよぼします。内側のちりの質量は $(4 \/ 3) pi r^3 rho$ なので、その引力の大きさは
    $ (G m) / r^2 times 4 / 3 pi r^3 rho = 4 / 3 pi G rho m r = kappa r $
    です。太陽の引力と合わせ、どちらも太陽の向き（$-bold(e)_r$ の向き）なので、負の符号をつけます。
    $ f(r) = -k / r^2 - kappa r $
    #kotae[$f(r) = -k \/ r^2 - kappa r$。ちりの引力は、距離に比例する。]

    #strong[(2)]　有効ポテンシャルを $U_"eff"$ とすると、傾きは $-f(r) - L^2 \/ (m r^3)$ です（$L$ は角運動量）。円軌道では、これが0です。
    $ L^2 / (m r_0^3) = -f(r_0) = k / r_0^2 + kappa r_0 $
    傾きをもう1回 $r$ で微分すると、$U''_"eff" = -f'(r) + 3 L^2 \/ (m r^4)$ です。$f'(r) = 2 k \/ r^3 - kappa$ なので、上の条件を使って $L$ を消すと、次のようになります。
    $ U''_"eff" (r_0) = -(2 k) / r_0^3 + kappa + 3 / r_0 (k / r_0^2 + kappa r_0) = k / r_0^3 + 4 kappa $

    ここで $delta$ を $kappa$ で表します。
    $ delta = ((4 \/ 3) pi r_0^3 rho) / M = (kappa r_0^3) / k $
    2つ目の等号では、分母と分子に $G m$ をかけました。したがって $kappa = delta k \/ r_0^3$ です。2つの角振動数の2乗は
    $ omega_r^2 = (U''_"eff" (r_0)) / m = k / (m r_0^3) (1 + 4 delta), quad omega_phi^2 = L^2 / (m^2 r_0^4) = k / (m r_0^3) (1 + delta) $
    となり、比をとると $delta$ だけが残ります。
    $ omega_r^2 / omega_phi^2 = (1 + 4 delta) / (1 + delta) $

    次の近点までの時間は $2 pi \/ omega_r$ で、そのあいだに回る角は $2 pi omega_phi \/ omega_r$ です。1周 $2 pi$ との差が、近点の向きの動く角 $Delta$ です（回る向きに進めば正）。$delta$ が小さいとき、1次の近似で
    $ omega_phi / omega_r = (1 + delta)^(1 \/ 2) (1 + 4 delta)^(-1 \/ 2) approx (1 + 1 / 2 delta)(1 - 2 delta) approx 1 - 3 / 2 delta $
    です。したがって、$Delta$ は負になります。
    $ Delta = 2 pi (omega_phi / omega_r - 1) approx -3 pi delta $
    #kotae[$omega_r^2 \/ omega_phi^2 = (1 + 4 delta) \/ (1 + delta)$。近点の向きは、回る向きと逆に、1周あたり約 $3 pi delta$ だけもどる。]
    #zu([2], fig-back, [ちりがあるときの軌道。近点（黒い点、1〜4の順）の向きは、回る向きと逆にもどっていく。わかりやすくするため、円からのずれも、もどる角も大きく描いている。])

    #strong[(3)]　水星の軌道を円に近いとみなして、(2) の結果を使います。水星の近点は、回る向きに進んでいます。ちりは近点をもどすので、向きが逆です。ちりをどれだけ増やしても、このずれは説明できません。

    大きさだけを合わせると、$3 pi delta = 5.0 times 10^(-7)$ から
    $ delta = (5.0 times 10^(-7)) / (3 pi) approx 5.3 times 10^(-8) $
    です。軌道の内側のちりの質量は、これに太陽の質量をかけたものです。
    $ delta M = (5.0 times 10^(-7)) / (3 pi) times 2.0 times 10^30 approx 1.06 times 10^23 "kg" $
    月の質量で割ると、$1.06 times 10^23 \/ (7.35 times 10^22) approx 1.4$ 倍です。太陽の2000万分の1ほどの、月より少し重いだけの質量で、観測できるずれが生まれます。近点の向きは、力の形のわずかなずれを映し出す、とても敏感なはかりなのです。
    #kotae[向きが逆なので、説明できない。大きさだけなら約 $1.06 times 10^23$~kg で、月の約1.4倍。]

    #strong[(4)]　半径 $r_0$ の球の中のちりが、すべて太陽の位置に集まっていたとします。このとき、力は、少し重くなった太陽の逆2乗の引力です。軌道は閉じた楕円で、近点の向きは動きません。これを基準にして、本当の、広がったちりの場合と比べます。
    - 惑星が $r_0$ より外にいるとき：内側のちりは、半径 $r_0$ の球の中の量より多くなっています。引力は基準より強いので、惑星は早く引きもどされます。
    - 惑星が $r_0$ より内にいるとき：内側のちりは、基準より少なくなっています。引力は基準より弱いので、惑星は早く外へ向きを変えます。
    どちらの側でも、$r_0$ へもどるのが早くなるので、$r$ の振動は基準より速くなります。1周し終わる前に次の近点に着くので、近点の向きは、回る向きと逆にもどります（図2）。
    #kotae[外側ではちりが増えて引力が強まり、内側ではちりが減って引力が弱まる。どちらも $r_0$ へ早くもどすので、1周の手前で次の近点に着く。]
  ]
  #verify(
    unit: [$kappa = (4 \/ 3) pi G rho m$ の単位は $"s"^(-2) times "kg" = "N/m"$ なので、$kappa r$ は N です。$delta$ は質量どうしの比で、単位のない数です。],
    limit: [$delta = 0$ なら比は1で、閉じた楕円に戻ります。逆に $delta -> infinity$（ちりだけの引力）では、比の2乗は4、$omega_r \/ omega_phi = 2$ です。距離に比例する引力では、原点を中心とする楕円を描き、1周に2回近づくことと合います。],
    number: [$delta = 0.01$ を近似せずに計算すると、$sqrt(1.01 \/ 1.04) approx 0.9855$ で、$Delta approx -0.091$~rad です。1次の近似 $-3 pi times 0.01 approx -0.094$~rad と、ほぼ合います。],
  )
  #pitfall[
    - 「ちりの分だけ太陽が重くなったのと同じ」として、$f = -G (M + M_"ちり") m \/ r^2$ とする誤りです。このとき比は1になり、近点は動きません。内側のちりの質量 $M_"ちり"$ が、$r$ とともに変わることを落としています。力を $r$ で微分するところで、$M_"ちり"$ が定数かどうかを確かめます。
    - $f'(r)$ の $-kappa$ の符号を逆にする誤りです。$U''_"eff" (r_0) = k \/ r_0^3 + 2 kappa$ となり、$Delta approx -pi delta$ と、3分の1の大きさになります。向きは同じなので、(3) の「説明できない」という結論だけでは気づけません。$delta -> infinity$ で $omega_r \/ omega_phi$ が2ではなく $sqrt(2)$ になることから気づけます。
    - $omega_r > omega_phi$ を「近点が進む」と読む誤りです。$r$ の振動が速いということは、1周する前に次の近点に着くということです。図2のように、近点の番号を順に書きこむと、向きを取りちがえません。
  ]
  #further[
    近点が進むのは、逆に、中心へ近づくときの引力の強まり方が、逆2乗より急な場合です。水星のずれを、向きも大きさも説明したのは、新しい重力の理論でした（第48巻第7節「近日点移動」）。
  ]
]
