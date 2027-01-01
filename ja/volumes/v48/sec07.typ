#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：1 kg あたりの有効ポテンシャル V(r)（G = c = 1、M を単位に）。
// 青：一般相対論 L = 4M（V = −1/r + 8/r² − 16/r³）。山 A（r = 4M、V = 0）と谷 B（r = 12M、V = −1/27）。
// 橙の破線：ニュートン L = 4M（V = −1/r + 8/r²）。谷 C（r = 16M、V = −1/32）。
// 緑：一般相対論 L² = 12M²。山と谷が r = 6M（D、V = −1/18）で重なる。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.22
  let sy = 35.0
  let vlo = -0.08
  let vhi = 0.06
  let P(r, v) = (r * sx, (v - vlo) * sy)
  let vg(l2, r) = -1 / r + l2 / (2 * r * r) - l2 / (r * r * r)
  let vn(l2, r) = -1 / r + l2 / (2 * r * r)
  let curve(f, r0, r1) = range(0, 161).map(j => { let r = r0 + (r1 - r0) * calc.pow(j / 160, 2); (r, f(r)) }).filter(q => q.at(1) >= vlo and q.at(1) <= vhi).map(q => P(q.at(0), q.at(1)))
  // 軸
  line(P(0, vlo), P(33.5, vlo), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((P(33.5, vlo).at(0) + 0.08, P(33.5, vlo).at(1)), anchor: "west", lab(size: 8pt)[$r slash M$])
  line(P(0, vlo), P(0, vhi + 0.008), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((0, P(0, vhi + 0.008).at(1) + 0.05), anchor: "south", lab(size: 8pt)[$V$])
  for k in (10, 20, 30) {
    line(P(k, vlo), (P(k, vlo).at(0), P(k, vlo).at(1) - 0.08), stroke: 0.5pt + c.sub)
    content((P(k, vlo).at(0), P(k, vlo).at(1) - 0.12), anchor: "north", lab(size: 7.5pt)[#k])
  }
  for (v, t) in ((-0.05, [$-0.05$]), (0, [$0$]), (0.05, [$0.05$])) {
    line(P(0, v), (-0.08, P(0, v).at(1)), stroke: 0.5pt + c.sub)
    content((-0.12, P(0, v).at(1)), anchor: "east", lab(size: 7.5pt)[#t])
  }
  line(P(0, 0), P(32.5, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line(..curve(r => vn(16, r), 5.8, 32.5), stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line(..curve(r => vg(12, r), 3.2, 32.5), stroke: 1.3pt + c.green)
  line(..curve(r => vg(16, r), 2.6, 32.5), stroke: 1.4pt + c.blue)
  // 点と文字
  circle(P(4, 0), radius: 0.06, fill: c.blue, stroke: none)
  content((P(4, 0).at(0), P(4, 0).at(1) + 0.1), anchor: "south", lab(size: 7.5pt, fill: c.blue)[A])
  circle(P(12, vg(16, 12)), radius: 0.06, fill: c.blue, stroke: none)
  content((P(12, vg(16, 12)).at(0) - 0.05, P(12, vg(16, 12)).at(1) + 0.08), anchor: "south-east", lab(size: 7.5pt, fill: c.blue)[B])
  circle(P(16, vn(16, 16)), radius: 0.06, fill: c.orange, stroke: none)
  content((P(16, vn(16, 16)).at(0), P(16, vn(16, 16)).at(1) + 0.1), anchor: "south", lab(size: 7.5pt, fill: c.orange)[C])
  circle(P(6, vg(12, 6)), radius: 0.06, fill: c.green, stroke: none)
  content((P(6, vg(12, 6)).at(0), P(6, vg(12, 6)).at(1) - 0.12), anchor: "north", lab(size: 7.5pt, fill: c.green)[D])
  // 凡例
  let lx = 15.0
  for (i, (st, t)) in (
    (1.4pt + c.blue, [一般相対論（$L = 4 M$）]),
    ((paint: c.orange, thickness: 1.2pt, dash: "dashed"), [ニュートン（$L = 4 M$）]),
    (1.3pt + c.green, [一般相対論（$L = sqrt(12) M$）]),
  ).enumerate() {
    let yv = 0.05 - 0.014 * i
    line(P(lx, yv), P(lx + 2.6, yv), stroke: st)
    content((P(lx + 2.6, yv).at(0) + 0.1, P(lx, yv).at(1)), anchor: "west", lab(size: 7.5pt)[#t])
  }
})

// 図7.2：近日点が少しずつ進む軌道 u = (1 + e cos kφ)/p（e = 0.3、k = 0.9：1周で 40° 進む。大げさに描いたもの）。
// 近日点（黒い点）は 0°、40°、80°、120° の向き。太陽は原点。
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.0
  let p = 1.0
  let e = 0.3
  let k = 0.9
  let n = 600
  let phimax = 3 * 2 * calc.pi / k
  let pts = range(0, n + 1).map(j => { let ph = phimax * j / n; let r = p / (1 + e * calc.cos(k * ph)); (r * calc.cos(ph) * s, r * calc.sin(ph) * s) })
  line(..pts, stroke: 1.1pt + c.blue)
  let rp = p / (1 + e) * s
  for m in range(0, 4) {
    let ph = 2 * calc.pi * m / k
    line((0.22 * calc.cos(ph), 0.22 * calc.sin(ph)), (1.25 * rp * calc.cos(ph), 1.25 * rp * calc.sin(ph)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    circle((rp * calc.cos(ph), rp * calc.sin(ph)), radius: 0.06, fill: c.ink, stroke: none)
    content((0.72 * rp * calc.cos(ph + 0.16), 0.72 * rp * calc.sin(ph + 0.16)), lab(size: 7.5pt)[#(m + 1)])
  }
  circle((0, 0), radius: 0.09, fill: c.orange, stroke: none)
  content((0, -0.16), anchor: "north", lab(size: 8pt)[太陽])
})

#opener(no: 7, title: [近日点移動], subtitle: [水星の軌道が、少しずつ回っていく])

#goals(time: [100〜120分],
  [シュヴァルツシルト時空の有効ポテンシャルを作り、ニュートンの重力とのちがいを説明できる],
  [軌道の方程式$u'' + u = M slash L^2 + 3 M u^2$を導き、補正の項を小さいものとして扱って、近日点が1~周で$6 pi M slash (a (1 - e^2))$進むことを示せる],
  [水星の#strong[近日点移動]（100~年で43~秒角）を計算できる],
)

#prereq[#box[第6節]（保存量$E$、$L$と、$dot(r)^2$の式）、#box[第6巻]#sym.wj;#box[第5節]（有効ポテンシャル）、#box[第6巻]#sym.wj;#box[第6節]（軌道の方程式）、#box[第6巻]#sym.wj;#box[第8節]（近日点移動の入口）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ニュートンの重力では、太陽のまわりを回る惑星は楕円を描きます。太陽に最も近い点を近日点と呼びます。太陽だけが惑星を引くとき、近日点の向きは変わりません。

ところが水星の近日点の向きは、星々を基準にすると、100~年に約574~秒角（$1 degree = 3600$~秒角）ずつ回っています。

そのうち約531~秒角は、金星や木星などほかの惑星の引力で説明できますが、約43~秒角が説明できずに残りました。

このずれは1859~年にルヴェリエが見つけ（当時の値は約38~秒角）、1915~年にアインシュタインが一般相対論で計算して、ぴったり合うことを示しました。この節で、その計算をします。

#recall(src: [#box[第6節]、#box[第6巻]#sym.wj;#box[第5・6・8節]])[
  - 保存量（#box[第6節]）：赤道面の測地線では、$E = (1 - 2 M slash r) dot(t)$と$L = r^2 dot(phi)$が一定で、$dot(r)^2 = E^2 - (1 - 2 M slash r)(1 + L^2 slash r^2)$です（ドットは$tau$での微分）。
  - 有効ポテンシャル（#box[第6巻]#sym.wj;#box[第5節]）：中心力の運動は、$U_"eff" = U + L^2 slash (2 m r^2)$の中の$r$だけの1~次元の運動とみなせ、谷や山の位置が円軌道です。
  - 軌道の方程式（#box[第6巻]#sym.wj;#box[第6節]）：$u = 1 slash r$を角$phi$の関数とみると（$'$は$phi$での微分）、逆2~乗の引力では$u'' + u$が定数で、解は楕円$r = p slash (1 + e cos phi)$、$p = a (1 - e^2)$です（$a$は長半径）。
  - 円軌道の安定性と近日点移動の入口（#box[第6巻]#sym.wj;#box[第8節]）：谷の底の円軌道は安定、山の頂上の円軌道は不安定です。$r$が1~回振動するあいだに回る角が$2 pi$より大きいと、近点の向きは、回る向きに少しずつ進みます。
]

#part[有効ポテンシャル]

#step(1, [エネルギーの式に直す])[
  #box[第6節]の式の右辺の積を展開すると
  $ (1 - (2 M) / r)(1 + L^2 / r^2) = 1 - (2 M) / r + L^2 / r^2 - (2 M L^2) / r^3 $
  です。$dot(r)^2$の式に入れて、両辺を2で割り、並べかえると、次の定理になります。
]

#theorem(title: [定理　シュヴァルツシルト時空の有効ポテンシャル])[
  赤道面の測地線では
  $ 1 / 2 ((dif r) / (dif tau))^2 + V(r) = (E^2 - 1) / 2, quad V(r) = -M / r + L^2 / (2 r^2) - (M L^2) / r^3 $
  が成り立ちます。$V$は1~kgあたりの有効ポテンシャルです。
]

#readeq[
  - #strong[ニュートンと同じ2~つの項]：$-M slash r$は重力のポテンシャルエネルギー、$L^2 slash (2 r^2)$は遠心力の項です。ゆっくり動く物体では$E = 1 + epsilon$（$epsilon$は小さい）で、右辺の$(E^2 - 1) slash 2 approx epsilon$は、ニュートン力学の1~kgあたりのエネルギーです。
  - #strong[新しい項]：$-M L^2 slash r^3$は、$r$が小さいほど強くはたらく引力の項です。遠心力の項との比は$2 M slash r$で、水星の軌道では$5 times 10^(-8)$ほどです。
  - #strong[中心の近く]：$r -> 0$で、ニュートンの$V$は$+infinity$ですが、ここでは$-infinity$です。遠心力の壁に山の頂上があり、それをこえた物体は中心へ落ちていきます（図7.1）。
]

#step(2, [円軌道])[
  円軌道は、$dot(r) = 0$のまま回る軌道で、$V$の山や谷の位置にあります。
  $ (dif V) / (dif r) = M / r^2 - L^2 / r^3 + (3 M L^2) / r^4 = 0 $
  の両辺に$r^4$をかけると$M r^2 - L^2 r + 3 M L^2 = 0$なので
  $ r = (L^2 plus.minus sqrt(L^4 - 12 M^2 L^2)) / (2 M) $
  です。大きいほうは$V$の谷で安定な円軌道、小さいほうは山で不安定な円軌道です。$L = 4 M$なら、谷は$r = 12 M$（図7.1のB）、山は$r = 4 M$（A）です。
]

#zu("7.1", fig71, [1~kgあたりの有効ポテンシャル（$G = c = 1$）。一般相対論（青）には、ニュートン（橙）にない山Aがあり、谷Bはニュートンの谷Cより内側にある。$L^2 = 12 M^2$（緑）では山と谷が$r = 6 M$のDで重なる。])

#example("read-7",split:false,title: [いちばん内側の安定な円軌道])[
  $L$を小さくしていくと、山と谷は近づき、$L^4 = 12 M^2 L^2$、つまり$L^2 = 12 M^2$で重なります。その位置は$r = L^2 slash (2 M) = 6 M$です（図7.1のD）。

  $L^2 < 12 M^2$では円軌道がありません。谷の位置$r = (L^2 + sqrt(L^4 - 12 M^2 L^2)) slash (2 M)$は、いつも$L^2 slash (2 M) >= 6 M$より外なので、$r < 6 M$に安定な円軌道はありません。

  ニュートンの重力では、どんなに小さな$r$にも安定な円軌道があったのと対照的です。太陽の質量の1.4~倍の中性子星では$6 M approx 12.4$~kmで、星の半径（12~km）より外にあります。
]

#part[軌道の方程式]

#step(3, [$u = 1 slash r$と$phi$を使う])[
  軌道の形を調べるには、時間より角$phi$を使うほうが便利です。$dot(phi) = L slash r^2 = L u^2$と、$r = 1 slash u$から
  $ (dif r) / (dif tau) = (dif r) / (dif phi) dot(phi) = -1 / u^2 (dif u) / (dif phi) L u^2 = -L u' $
  です。定理の式に入れると、$V$を$u$で書いて
  $ 1 / 2 L^2 u'^2 - M u + 1 / 2 L^2 u^2 - M L^2 u^3 = (E^2 - 1) / 2 $
  です。右辺は一定なので、両辺を$phi$で微分すると
  $ L^2 u' u'' - M u' + L^2 u u' - 3 M L^2 u^2 u' = 0 $
  です。まず$u' != 0$の区間で$L^2 u'$で割ります。近日点や遠日点では$u'=0$ですが、両側から連続につながるので、得られた式はそこでも成り立ちます。
]

#theorem(title: [定理　シュヴァルツシルト時空の軌道の方程式])[
  赤道面の測地線で、$u = 1 slash r$を$phi$の関数とみると
  $ (dif^2 u) / (dif phi^2) + u = M / L^2 + 3 M u^2 $
  が成り立ちます。
]

#readeq[
  - #strong[ニュートンとのちがい]：左辺と右辺の第1~項は、#box[第6巻]#sym.wj;#box[第6節]ステップ4の$u$の式（1~kgあたり、$G = 1$）そのものです。一般相対論で加わるのは$3 M u^2$の項だけです。
  - #strong[大きさ]：第1~項との比は$3 L^2 u^2$です。ニュートンの円軌道$L^2 = M r$を使うと$3 M slash r$で、水星では$8 times 10^(-8)$です。
]

#part[近日点が進む]

#step(4, [補正がないときの軌道])[
  $3 M u^2$の項がなければ、#box[第6巻]#sym.wj;#box[第6節]のとおり、解は
  $ u = M / L^2 (1 + e cos phi) $
  です（近日点を$phi = 0$にとりました）。これは$p = L^2 slash M = a (1 - e^2)$の楕円で、$phi$が$2 pi$ふえると元の点に戻り、近日点は動きません。
]

#step(5, [補正を入れる])[
  補正の項は小さいので、解は楕円に近いはずです。そこで解の形を
  $ u = A (1 + e cos(k phi)) $
  と予想し、$A$と$k$を決めます（$A$は$M slash L^2$に、$k$は1に近い数）。左辺は
  $ u'' + u = A + A e (1 - k^2) cos(k phi) $
  です。右辺は、$cos^2 x = (1 + cos 2 x) slash 2$を使うと
  $ M / L^2 + 3 M A^2 (1 + e^2 / 2) + 6 M A^2 e cos(k phi) + 3 / 2 M A^2 e^2 cos(2 k phi) $
  です。$cos(k phi)$の係数をくらべると、$A e (1 - k^2) = 6 M A^2 e$から
  $ k^2 = 1 - 6 M A, quad k approx 1 - 3 M A approx 1 - (3 M^2) / L^2 $
  です。$6 M A$が十分小さいので平方根を1~次まで展開しました。定数項と$cos(2 k phi)$の項は軌道の大きさや形をわずかに変えますが、この近似では近日点の向きを変えません。理由は「手が止まりやすいところ」で確かめます。
]

#step(6, [近日点の角])[
  近日点は$u$がいちばん大きいところ、つまり$k phi = 0, 2 pi, 4 pi, dots.c$です。となりあう近日点の角の差は
  $ (2 pi) / k approx 2 pi (1 + (3 M^2) / L^2) $
  です。物体は、1~周よりも$6 pi M^2 slash L^2$だけ余分に回ってから、次の近日点に来ます。$L^2 approx M p = M a (1 - e^2)$を入れると、次の定理になります。
]

#theorem(title: [定理　近日点移動])[
  シュヴァルツシルト時空で、楕円に近い軌道（長半径$a$、離心率$e$）を回る物体の近日点は、1~周ごとに、回る向きに
  $ Delta phi = (6 pi M) / (a (1 - e^2)) $
  ずつ進みます（$M << a (1 - e^2)$。SIでは$M$を$G M slash c^2$にします）。これを#strong[近日点移動]（perihelion precession）と呼びます。
]

#zu("7.2", fig72, [近日点（黒い点、1〜4の順）が、1~周ごとに少しずつ進む軌道。見やすいように、1~周で40°進むよう大げさに描いた。水星では、1~周で約0.1~秒角。])

#example("read-8",split:false,title: [水星の近日点移動])[
  水星の軌道は$a = 5.79 times 10^10$~m、$e = 0.206$、周期88.0~日です。太陽の$M = 1.48$~kmを使うと、1~周で
  $ Delta phi = (6 pi times 1.48 times 10^3) / (5.79 times 10^10 times (1 - 0.206^2)) approx 5.03 times 10^(-7) "rad" $
  です。100~年（36525~日）に$36525 slash 88.0 approx 415$~周するので、100~年で
  $ 415 times 5.03 times 10^(-7) "rad" approx 2.09 times 10^(-4) "rad" approx 43 med "秒角" $
  です（$1 "rad" = 2.06 times 10^5$~秒角）。ほかの惑星の引力で説明できなかった約43~秒角と、ぴったり合います。
]

#stuck[
  #qa(
    [ステップ5で、定数の項や$cos(2 k phi)$の項を合わせなくてよいのはなぜですか。],
    [定数の項は、$A$を$M slash L^2$からわずかにずらすだけです。$cos(2 k phi)$の項は、解に小さな項$b cos(2 k phi)$を足せば合わせられ、$u' = -k sin(k phi)(A e + 4 b cos(k phi))$なので、$u' = 0$の位置は$sin(k phi) = 0$のままです。近日点の角は$k$だけで決まります。],
  )
]

#misread[
  「水星の近日点が100~年に574~秒角進むのは、一般相対論の効果だ」は誤りです。そのほとんど（約531~秒角）は、ほかの惑星の引力によるもので、ニュートンの重力で計算できます。一般相対論の効果は、残りの約43~秒角です。
]

#summary[一般相対論の軌道の方程式には、ニュートンにない$3 M u^2$の項が加わります。\ そのため近日点が1~周ごとに少し進み、水星では100~年で43~秒角です。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  有効ポテンシャルで円軌道を調べます（$G = c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$L = 4 M$の2~つの円軌道で$V$を求め、図7.1のA、Bの高さを確かめなさい。],
    [(2)　円軌道では$L^2 = M r^2 slash (r - 3 M)$であることを示しなさい。また、どんな円軌道も（不安定なものも）$r > 3 M$にあることを示しなさい。],
    [(3)　円軌道の$E$が$E^2 = (1 - 2 M slash r)^2 slash (1 - 3 M slash r)$となることを示し、$r = 6 M$での$E$を求めなさい。遠くで止まっていた物体がこの円軌道に移るまでに、静止エネルギーの#box[#set text(cjk-latin-spacing: none);何%]を外へ出しますか。],
  )
]

#exercise("s7.2", [7.2])[
  円に近い軌道で、近日点の進み方を確かめます（$G = c = 1$）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　定理（有効ポテンシャル）の式を$u$と$phi$で書いて$phi$で微分し、軌道の方程式を導きなさい。また、円軌道$u = u_0$（半径$r_0 = 1 slash u_0$）から少しずれた軌道を$u = u_0 + xi$とすると、$xi$が小さいとき$xi'' + (1 - 6 M u_0) xi = 0$となることを示しなさい。],
    [(2)　近日点が1~周で$2 pi (1 slash sqrt(1 - 6 M slash r_0) - 1)$進み、$r_0 >> M$では$6 pi M slash r_0$になることを示しなさい。],
    [(3)　$r_0 = 6 M$では、$xi$はどう動きますか。有効ポテンシャルから求めた安定性の境目と比べなさい。],
  )
]

#exercise("s7.3", [7.3])[
  惑星の近日点移動をくらべます（太陽の$M = 1.48$~km）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　金星の長半径は$1.08 times 10^11$~m、離心率は0.0068、周期は225~日です。地球では順に$1.50 times 10^11$~m、0.017、365~日です。それぞれの近日点は100~年で何秒角進みますか。],
    [(2)　$e$が小さいとき、100~年あたりの値が$a^(-5 slash 2)$に比例することを示しなさい（周期は$a^(3 slash 2)$に比例）。],
    [(3)　水星の長半径と周期を固定し、離心率を0に近づけると、100~年あたりの近日点移動は何秒角に近づきますか。実際の離心率0.206では、この値より#box[#set text(cjk-latin-spacing: none);何%]増えますか。],
  )
]

#deepdive[
  近日点移動は重力が強いほど大きく、7.75~時間で回り合う中性子星の連星PSR B1913+16では、最も近づく点の向きが1~年に約4.2°進みます。

  この連星が重力波を出して近づく様子は、#box[第49巻]#sym.wj;#box[第7節]「重力波の放射と検出」で調べます。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([有効ポテンシャルを作り、ニュートンの重力とのちがいを説明できる], [ステップ1・2、定理（有効ポテンシャル）、図7.1、#study-ref("read-7")[解説例「いちばん内側の安定な円軌道」]、確認問題7.1]),
  ([軌道の方程式を導き、近日点が1~周で$6 pi M slash (a (1 - e^2))$進むことを示せる], [ステップ3〜6、定理（軌道の方程式）、定理（近日点移動）、図7.2、手が止まりやすいところ、確認問題7.2]),
  ([水星の近日点移動（100~年で43~秒角）を計算できる], [#study-ref("read-8")[解説例「水星の近日点移動」]、よくある誤解、確認問題7.3]),
)

#nextsec([第8節　光の曲がり])[
  光の世界線では固有時が0なので、測地線方程式のパラメーターを取りかえます。太陽のすぐそばを通る星の光が、1.75~秒角だけ曲がることを導きます。
]
]
