#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図8.1：(a) 万有引力の U_eff/|U_min| = −2/x + 1/x²（x = r/r0）。(b) f = −c/r⁴ の U_eff/(c/r0³) = −1/(3x³) + 1/(2x²)
#let fig81 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.8
  let pts(f, x0, x1, sy, ox) = range(81).map(i => { let x = x0 + (x1 - x0) * i / 80; (ox + x * sx, f(x) * sy) })
  let axes(ox, ylo, yhi) = {
    line((ox - 0.1, 0), (ox + 4.3 * sx, 0), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
    line((ox, ylo), (ox, yhi), stroke: (paint: c.ink, thickness: 0.6pt), mark: (end: "stealth", fill: c.ink, scale: 0.4))
    content((ox + 4.35 * sx, 0), anchor: "west", lab(size: 8.5pt)[$r$])
    content((ox, yhi + 0.05), anchor: "south", lab(size: 8.5pt)[$U_"eff"$])
  }
  // (a)
  let ua(x) = -2 / x + 1 / (x * x)
  let sya = 0.95
  axes(0, -1.3, 1.05)
  line(..pts(ua, 0.43, 4.0, sya, 0), stroke: (paint: c.blue, thickness: 1.3pt))
  line((sx, 0), (sx, -sya), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((sx, 0.06), anchor: "south", lab(size: 8pt)[$r_0$])
  line((0.667 * sx, -0.75 * sya), (2.0 * sx, -0.75 * sya), stroke: (paint: c.red, thickness: 1pt))
  content((2.0 * sx + 0.05, -0.75 * sya - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.red)[$r$ が振動])
  circle((sx, -sya + 0.075), radius: 0.075, fill: c.ink, stroke: none)
  content((-0.45, 1.15), anchor: "south-east", lab(size: 8pt)[(a)])
  // (b)
  let ox = 4.7
  let ub(x) = -1 / (3 * x * x * x) + 1 / (2 * x * x)
  let syb = 4.0
  axes(ox, -1.45, 1.05)
  line(..pts(ub, 0.56, 4.0, syb, ox), stroke: (paint: c.blue, thickness: 1.3pt))
  line((ox + sx, 0), (ox + sx, ub(1) * syb), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((ox + sx, -0.06), anchor: "north", lab(size: 8pt)[$r_0$])
  circle((ox + sx, ub(1) * syb + 0.075), radius: 0.075, fill: c.ink, stroke: none)
  line((ox + 0.9 * sx, ub(0.9) * syb + 0.16), (ox + 0.74 * sx, ub(0.74) * syb + 0.16), stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  line((ox + 1.15 * sx, ub(1.15) * syb + 0.16), (ox + 1.65 * sx, ub(1.65) * syb + 0.16), stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  content((ox - 0.45, 1.15), anchor: "south-east", lab(size: 8pt)[(b)])
})

// 図8.2：r = r0 (1 − A cos νφ)、ν = ω_r/ω_φ = 0.88（ずれ A = 0.3 は大きく描いている）。近点は φ = 2πk/ν、1周あたり Δ = 2π(1/ν − 1) ≈ 49°
#let fig82 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r0 = 1.3
  let A = 0.3
  let nu = 0.88
  let phmax = 2 * calc.pi * 3 / nu
  let rr(ph) = r0 * (1 - A * calc.cos(nu * ph))
  line(..range(0, 601).map(i => { let ph = phmax * i / 600; (rr(ph) * calc.cos(ph), rr(ph) * calc.sin(ph)) }), stroke: (paint: c.blue, thickness: 0.9pt))
  let rmin = r0 * (1 - A)
  for k in range(0, 4) {
    let ph = 2 * calc.pi * k / nu
    let P = (rmin * calc.cos(ph), rmin * calc.sin(ph))
    line((0, 0), (1.6 * r0 * calc.cos(ph), 1.6 * r0 * calc.sin(ph)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    circle(P, radius: 0.06, fill: c.ink, stroke: none)
    content((1.78 * r0 * calc.cos(ph), 1.78 * r0 * calc.sin(ph)), anchor: "center", lab(size: 8pt)[#(k + 1)])
  }
  let dl = 2 * calc.pi * (1 / nu - 1)
  arc((0, 0), start: 0deg, stop: dl * 1rad, radius: 0.5, anchor: "origin", stroke: (paint: c.red, thickness: 0.8pt), mark: (end: "stealth", fill: c.red, scale: 0.35))
  content((0.62 * calc.cos(dl / 2), 0.62 * calc.sin(dl / 2)), anchor: "west", lab(size: 8pt, fill: c.red)[$Delta$])
  circle((0, 0), radius: 0.08, fill: c.orange, stroke: none)
})

#opener(no: 8, title: [円軌道の安定性], subtitle: [円からずらした軌道と、近点の向きの移動])

#goals(time: [70〜90分],
  [有効ポテンシャルの2階微分の符号で、#strong[円軌道の安定性]を判定できる],
  [円からわずかにずれた軌道で、距離が振動する角振動数を求め、回る角速度と比べられる],
  [力が逆2乗からずれると近点の向きが少しずつ回ること（近日点移動の入口）を説明し、1周あたりの角を見積もれる],
)

#prereq[第5節（有効ポテンシャル）、第6節（軌道の方程式）、第3巻第11節（平衡点の安定性、微小振動の近似）、第2巻第1節（1次の近似）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

太陽系の惑星の軌道は、どれも円に近い楕円です。けれども、惑星はほかの惑星からも少しずつ引かれていて、軌道はいつもわずかにかき乱されています。

もし円軌道が、少しのずれでどんどん崩れていくものなら、惑星は何十億年も同じような軌道を回り続けられなかったはずです。

この節では、円軌道を少しずらしたとき、もとの円の近くにとどまるか、離れていくかを、有効ポテンシャルと、第3巻の平衡点の安定性の考え方で調べます。

さらに、少しずれた軌道で、距離が振動する速さと、回る速さを比べると、軌道が閉じるかどうかがわかります。

逆2乗の引力ではちょうど閉じますが、力が逆2乗からわずかにずれると、中心に最も近い点の向きが少しずつ回っていきます。

水星の軌道で観測されたこの回り方が、のちに一般相対論を確かめる手がかりになりました。

#recall(src: [第5・6節、第3巻第11節、第2巻第1節])[
  - 有効ポテンシャル（第5節）：中心力 $f(r)$ のもとで、$E = (1 \/ 2) m r'^2 + U_"eff" (r)$、$U_"eff" = U + L^2 \/ (2 m r^2)$ で、$m r'' = -upright(d) U_"eff" \/ upright(d) r$ です。$U$ は $f = -upright(d) U \/ upright(d) r$ を満たすポテンシャルエネルギーです。
  - 平衡点の安定性と微小振動（第3巻第11節）：1次元の運動で、$U'(x_0) = 0$ の点 $x_0$ は平衡点です。$U''(x_0) > 0$ なら安定で、ずれ $xi = x - x_0$ は角振動数 $omega = sqrt(U''(x_0) \/ m)$ で単振動します。$U''(x_0) < 0$ なら不安定で、ずれは大きくなっていきます。
  - 1次の近似（第2巻第1節）：$h$ が小さいとき、$(1 + h)^a approx 1 + a h$ です。
]

#part[円軌道の安定性]

#step(1, [円軌道は有効ポテンシャルの平衡点])[
  中心力のもとで角運動量 $L$（$!= 0$）を決めると、距離 $r$ の運動は、ポテンシャル $U_"eff"$ の中の1次元の運動と同じです（第5節）。

  半径 $r_0$ の円軌道では $r$ が変わらないので $r'' = 0$ で、$m r'' = -U'_"eff" (r)$ から $U'_"eff" (r_0) = 0$ です。つまり、円軌道は $U_"eff"$ の平衡点です。$U' = -f$ なので
  $ (dif U_"eff") / (dif r) = -f(r) - L^2 / (m r^3) $
  です。平衡点の条件は、次の式です。
  $ -f(r_0) = L^2 / (m r_0^3) $
  $L = m r_0^2 phi'$ を入れると $-f(r_0) = m r_0 phi'^2$ で、中心向きの引力の大きさが、半径 $r_0$、角速度 $phi'$ の等速円運動に必要な中心向きの力に等しい、という条件です。
]

#step(2, [円軌道を少しずらす])[
  円軌道を回る物体を、中心から離れる向き（または中心に近づく向き）に軽く押して、$r$ を少しだけずらします。

  押す力は中心を通る線に沿っているので、中心のまわりのトルクは0で、$L$ は変わりません。すると、$r$ の動きは $U_"eff"$ の平衡点 $r_0$ のまわりの1次元の運動で、第3巻第11節と同じように、$U''_"eff" (r_0)$ の符号で分かれます。ずれを $xi = r - r_0$ とすると
  $ m (dif^2 xi) / (dif t^2) = -U''_"eff" (r_0) xi $
  です。$U''_"eff" (r_0) > 0$ なら、$xi$ は角振動数
  $ omega_r = sqrt((U''_"eff" (r_0)) / m) $
  で振動し、物体はもとの円の近くを回り続けます。$U''_"eff" (r_0) < 0$ なら、ずれは大きくなっていきます。なお、接線の向きに押して $L$ が少し変わったときは、新しい $L$ に対する円軌道の半径が少し変わるだけで、その円のまわりで同じように考えられます。
]

#definition(title: [定義　円軌道の安定性])[
  円軌道から少しずらした物体が、もとの円の近くを動き続けるとき、その円軌道は安定であると言います。

  ずれが大きくなっていくときは、不安定であると言います。安定か不安定かを、#strong[円軌道の安定性]（stability of circular orbits）と呼びます。

  $U''_"eff" (r_0) > 0$ なら安定、$U''_"eff" (r_0) < 0$ なら不安定です。
]

#step(3, [距離のべき乗に反比例する引力])[
  力の大きさが距離のべき乗に反比例する引力 $f(r) = -c \/ r^n$（$c > 0$）を考えます。万有引力は $n = 2$ です。ステップ1の式をもう1回 $r$ で微分すると
  $ U''_"eff" (r) = -f'(r) + (3 L^2) / (m r^4) $
  です。$f'(r) = n c \/ r^(n + 1)$ です。また、平衡点の条件から $L^2 \/ (m r_0^3) = c \/ r_0^n$ なので、$3 L^2 \/ (m r_0^4) = 3 c \/ r_0^(n + 1)$ です。したがって
  $ U''_"eff" (r_0) = -(n c) / r_0^(n + 1) + (3 c) / r_0^(n + 1) = ((3 - n) c) / r_0^(n + 1) $
  です。$n < 3$ なら安定、$n > 3$ なら不安定です。$n = 3$ では $U''_"eff" (r_0) = 0$ で、2階微分からは決まりません（確認問題6.4 の引力で、少しずれると中心に落ちこむか、遠ざかります）。

  万有引力（$n = 2$）の円軌道は安定です（図8.1）。
]

#zu("8.1", fig81, [(a) 万有引力の $U_"eff"$ は、円軌道の半径 $r_0$ で谷の底になる。少しずらすと、$r$ は $r_0$ のまわりで振動する（赤）。(b) 距離の4乗に反比例する引力では、$r_0$ は山の頂上で、少しずらすと離れていく。])

#part[距離の振動と、近点の向き]

#step(4, [距離の振動と、回る角速度を比べる])[
  安定な円軌道を少しずらすと、$r$ は角振動数 $omega_r$ で振動し、そのあいだに物体は角速度 $phi'$ で回ります。

  ずれが小さいときは、$phi'$ は円軌道の値 $omega_phi = L \/ (m r_0^2)$ とほとんど変わりません。2つを比べます。平衡点の条件 $L^2 \/ (m r_0^3) = -f(r_0)$ から
  $ omega_phi^2 = L^2 / (m^2 r_0^4) = -f(r_0) / (m r_0) $
  です。べき乗の引力では $omega_phi^2 = c \/ (m r_0^(n + 1))$ なので、ステップ3の結果を $m$ で割ったものと比べて、次のようになります。
  $ omega_r^2 / omega_phi^2 = 3 - n, quad omega_r / omega_phi = sqrt(3 - n) $
]

#readeq[
  - #strong[意味]：$r$ が1回振動するあいだに、物体がどれだけ回るかを決める比です。
  - #strong[符号]：$n < 3$ なら根号の中が正で、$r$ は振動します。$n > 3$ なら負で、ずれは大きくなっていきます（ステップ3の不安定な場合）。
  - #strong[単位]：$omega_r$ も $omega_phi$ も rad/s なので、比は単位のない数です。
  - #strong[確かめ]：万有引力（$n = 2$）では比が1で、$r$ が1回振動するあいだにちょうど1周します。第6節の閉じた楕円と合います。
]

#step(5, [近点の向きが回る])[
  $r$ が最も小さくなってから、次に最も小さくなるまでの時間は、振動の周期 $2 pi \/ omega_r$ です。そのあいだに物体が回る角は、$omega_phi times 2 pi \/ omega_r = 2 pi omega_phi \/ omega_r$ です。
  - $omega_r = omega_phi$ なら、ちょうど1周（$2 pi$）回ったところで、また最も近くなります。近点の向きは変わらず、軌道は閉じます。逆2乗の引力（$n = 2$）はこの場合で、第6節で求めた楕円と同じ結果です。
  - $omega_r$ が少し小さいと、次の近点は1周より先にあり、近点の向きは、回る向きに少しずつ進みます（図8.2）。1周あたりに進む角は $Delta = 2 pi (omega_phi \/ omega_r - 1)$ です。
  - $omega_r$ が少し大きいと、近点の向きは、回る向きと逆に少しずつ戻ります。
  太陽のまわりを回る惑星では、近点を近日点（perihelion）と呼び、その向きが少しずつ回ることを、近日点移動（perihelion precession）と呼びます。
]

#zu("8.2", fig82, [$omega_r \/ omega_phi = 0.88$ の軌道。近点（黒い点、1〜4 の順）の向きは、$r$ が1回振動するごとに、角 $Delta = 2 pi (1 \/ 0.88 - 1) approx 49 degree$ ずつ進む。わかりやすくするため、円からのずれを大きく描いている。])

#example("read-19",title: [距離に比例する引力])[
  確認問題5.4 の引力 $f(r) = -kappa r$ は、$n = -1$ の場合です。$omega_r \/ omega_phi = sqrt(3 - (-1)) = 2$ なので、$r$ は1周のあいだに2回振動し、半周ごとに最も近くなります。

  実際、この引力のもとでは、運動方程式が $x$ 成分と $y$ 成分に分かれ、どちらも角振動数 $omega = sqrt(kappa \/ m)$ の単振動になります。

  $x = a cos omega t$、$y = b sin omega t$（$a > b > 0$）の軌道は、原点を中心とする楕円で、短い軸の両端の2か所で原点に最も近くなります。

  円に近い軌道でも、1周のあいだに2回近づくことと合っています。この場合も、軌道は閉じています。
]

#example("read-20",title: [逆2乗からわずかにずれた引力])[
  力が $f(r) = -c \/ r^(2 + epsilon)$ で、$epsilon$ が小さい数だとします（$n = 2 + epsilon$）。$omega_r \/ omega_phi = sqrt(1 - epsilon)$ なので、1次の近似から
  $ omega_phi / omega_r = (1 - epsilon)^(-1 \/ 2) approx 1 + epsilon / 2 $
  です。1周あたりに近点の向きが進む角は
  $ Delta = 2 pi (omega_phi / omega_r - 1) approx pi epsilon $
  です。$epsilon = 0.01$ なら、$Delta approx 0.031 "rad" approx 1.8 degree$ です。力の形がほんの少しずれただけでも、近点の向きは1周ごとに回り、何周もするうちに大きく回ります。

  逆に、近点の向きをくわしく観測すれば、力が逆2乗からどれだけずれているかがわかります。
]

#misread[
  「円軌道が安定なら、少し押しても、もとの円軌道に戻る」は誤りです。安定とは、もとの円の近くにとどまるという意味で、円に戻るわけではありません。

  逆2乗の引力のもとで少し押した物体は、円に近い楕円を回り続けます。$r$ は $r_0$ のまわりで振動し続け、エネルギーを失う原因がないので、振動が小さくなっていくことはありません。
]

#stuck[
  #qa(
    [$r$ が振動しているあいだ、$phi'$ は一定ではありません。それでも、1回の振動のあいだに回る角を $omega_phi times 2 pi \/ omega_r$ としてよいのですか。],
    [$r = r_0 + xi$ のとき、$phi' = L \/ (m r^2) = omega_phi (1 + xi \/ r_0)^(-2) approx omega_phi (1 - 2 xi \/ r_0)$ です（1次の近似）。補正の項 $-2 omega_phi xi \/ r_0$ は、$xi$ と同じように振動するので、1周期で平均すると0になります。ずれが小さい範囲（$xi$ の1次まで）では、1周期のあいだに回る角は $omega_phi times 2 pi \/ omega_r$ です。],
  )
]

#summary[円軌道は有効ポテンシャルの平衡点で、$U''_"eff" (r_0) > 0$ なら安定です。距離の振動の角振動数 $omega_r$ が回る角速度から少しずれると、近点の向きが少しずつ回ります。]

#part[確認問題]

#exercise("s8.1", [8.1])[
  万有引力 $f(r) = -k \/ r^2$ の円軌道（半径 $r_0 = L^2 \/ (m k)$）について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$U''_"eff" (r_0)$ と $omega_r$ を、$k$、$m$、$r_0$ で表しなさい。また、$omega_r$ が円軌道を回る角速度 $omega_phi$ に等しいことを確かめなさい。],
    [(2)　地球の中心から $r_0 = 7.0 times 10^6$~m の円軌道を回る人工衛星を、少しずらしました。距離が振動する周期を求めなさい（$G M = 3.98 times 10^14 space "m"^3"/s"^2$）。],
  )
]

#exercise("s8.2", [8.2])[
  距離の4乗に反比例する引力 $f(r) = -c \/ r^4$（$c > 0$）を受ける物体を考えます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　ポテンシャルエネルギーは $U = -c \/ (3 r^3)$ です。有効ポテンシャルを書き、円軌道の半径 $r_0$ を $c$、$m$、$L$ で表しなさい。また、$U''_"eff" (r_0) < 0$ であることを確かめなさい。],
    [(2)　この円軌道を回る物体を、少し外向きに押したときと、少し内向きに押したときに、物体はそれぞれどうなりますか。$U_"eff" (r_0) > 0$ であることも使って説明しなさい。],
  )
]

#exercise("s8.3", [8.3])[
  一般の中心力 $f(r)$（$f(r_0) < 0$）の円軌道について答えなさい。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$omega_r^2 \/ omega_phi^2 = 3 + r_0 f'(r_0) \/ f(r_0)$ であることを示しなさい。],
    [(2)　$k > 0$、$lambda > 0$ を定数として、力が $f(r) = -k \/ r^2 - lambda \/ r^4$ のときを考えます。$delta = lambda \/ (k r_0^2)$ とおくと、$omega_r^2 \/ omega_phi^2 = (1 - delta) \/ (1 + delta)$ となることを示しなさい。また、$delta$ が小さいとき、近点の向きは1周あたり約 $2 pi delta$ 進むことを示しなさい。],
  )
]

#exercise("s8.4", [8.4])[
  一般相対論によると、太陽のまわりを回る惑星の軌道の形は、確認問題8.3(2) の $lambda \/ r^4$ の引力を、$lambda = 3 G M L^2 \/ (m c^2)$ として万有引力に加えたときと同じ式で決まります（$c$ は光の速さで、ステップ3の $c$ とは別のものです）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　円に近い軌道として $L^2 = G M m^2 r_0$ を使い、$delta = 3 G M \/ (c^2 r_0)$ となることを示しなさい。],
    [(2)　水星の軌道を、半径 $r_0 = 5.79 times 10^10$~m、周期 88.0 日の円に近い軌道とみなして、近日点が100年で進む角を、秒角（$1 degree = 3600$ 秒角）で求めなさい（太陽の $G M = 1.33 times 10^20 space "m"^3"/s"^2$、$c = 3.00 times 10^8$~m/s）。],
  )
]

#deepdive[
  遠くへ去らない軌道がどれも閉じる中心力は、逆2乗の引力と距離に比例する引力だけです（ベルトランの定理）。

  水星の近日点は100年に約574秒角進み、ほかの惑星の引力で説明できない約43秒角を説明したのが一般相対論です。

  確認問題8.4 はその入口で、くわしい計算は第48巻第7節「近日点移動」で行います。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([円軌道を有効ポテンシャルの平衡点としてとらえ、その安定性を判定できる], [ステップ1〜3、円軌道の安定性の定義、図8.1、よくある誤解、確認問題8.1・8.2]),
  ([少しずれた軌道で、距離の振動の角振動数を求め、回る角速度と比べられる], [ステップ4、#study-ref("read-19")[解説例「距離に比例する引力」]、確認問題8.1・8.3(1)]),
  ([近点の向きが回る理由を説明し、1周あたりの角を見積もれる], [ステップ5、図8.2、#study-ref("read-20")[解説例「逆2乗からわずかにずれた引力」]、手が止まりやすいところ、確認問題8.3(2)・8.4]),
)

#nextsec([第7巻　回る世界])[
  この巻では、万有引力のもとでの運動を最後まで解き、ケプラーの法則を導きました。第7巻では、剛体の回転と、回る立場や加速する立場から見た運動を扱い、最後に、この巻の双曲線の軌道で、原子核による α 粒子の散乱を調べます。
]
]
