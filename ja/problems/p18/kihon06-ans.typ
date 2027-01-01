#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 層の中の電場 E(x)。一様な層（E ∝ x、青）と、外側ほど濃い層（ρ ∝ x² で E ∝ x³、緑の破線）
//      (b) 横軸を、内側からたまった電荷 s にすると、どちらの層も同じ直線。下の三角形の面積が f
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (w, h) = (3.2, 2.1)
  let st = (paint: c.sub, thickness: 0.5pt)
  let frame(ox, xl, xr) = {
    line((ox - 0.15, 0), (ox + w + 0.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.15), (ox, h + 0.45), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + w + 0.66, 0), anchor: "west", lab(size: 8pt, fill: c.sub, xl))
    content((ox + 0.1, h + 0.42), anchor: "west", lab(size: 8pt, fill: c.sub)[$E$])
    content((ox - 0.1, h), anchor: "east", lab(size: 8pt, fill: c.sub)[$sigma \/ epsilon_0$])
    content((ox + w, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub, xr))
    content((ox - 0.14, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[0])
    line((ox, h), (ox + w, h), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
    line((ox + w, 0), (ox + w, h), stroke: (paint: c.line, thickness: 0.6pt, dash: "dashed"))
  }
  frame(0, [$x$], [$t$])
  line((0, 0), (w, h), stroke: (paint: c.blue, thickness: 1.5pt))
  curve(u => (u * w, u * u * u * h), 0, 1, stroke: (paint: c.green, thickness: 1.5pt, dash: "dashed"))
  content((0.42 * w, 0.52 * h), anchor: "south-east", lab(size: 8pt, fill: c.blue)[一様な層])
  line((0.84 * w, 0.593 * h), (w + 0.2, 0.42 * h), stroke: (paint: c.green, thickness: 0.5pt))
  content((w + 0.25, 0.42 * h), anchor: "west", lab(size: 8pt, fill: c.green)[外側ほど\ 濃い層])
  let ox = 6.4
  line((ox, 0), (ox + w, 0), (ox + w, h), close: true, fill: c.orange-l, stroke: none)
  frame(ox, [$s$], [$sigma$])
  line((ox, 0), (ox + w, h), stroke: (paint: c.blue, thickness: 1.5pt))
  line((ox, 0), (ox + w, h), stroke: (paint: c.green, thickness: 1.5pt, dash: "dashed"))
  content((ox + 0.66 * w, 0.28 * h), lab(fill: c.orange)[面積 $f$])
  content((w / 2, -0.75), lab[(a) 横軸が場所 $x$])
  content((ox + w / 2, -0.75), lab[(b) 横軸がたまった電荷 $s$])
})

#solution([6], level: "kihon", title: [電荷の層に厚みがあっても、引っぱる力は同じ], aim: [表面の電荷を厚さのある層として見て、面積あたりの力の $1 \/ 2$ が、層の中で電場が0から $sigma \/ epsilon_0$ まで育つことから出てくるとわかること。], fuda: "18-4, 17-6", back: [第4節の導体表面にはたらく力、第17巻第6節のガウスの法則の微分形])[
  #plan[厚さ $dif x$ の薄いひと切れごとに、電荷 $rho dif x$ と、その場所の電場 $E(x)$ をかけて足します。(1) では電場を、導体の中から $x$ までにある電荷で求めます。(2) では $rho$ を $E$ で書きかえると、$E dif E$ の形になり、両端の値だけで積分できます。(3) は、面積あたりの力と、面積あたりの重さを比べます。]
  #solve[
    #strong[(1)]　一様なら $rho = sigma \/ t$ です。底面積 $A$ の筒を、面に垂直に、導体の中から層の中の $x$ まで入れて、ガウスの法則を使います。導体の中の底面では電場が0、側面では電場が面に平行なので、流束は $x$ の側の底面の $E A$ だけです。筒の中の電荷は $rho x A = sigma x A \/ t$ なので
    $ E(x) = (sigma x) / (epsilon_0 t) $
    です。$x = t$ では $sigma \/ epsilon_0$ になり、外の値とつながります。力は、次のようになります。
    $ f = integral_0^t sigma / t times (sigma x) / (epsilon_0 t) dif x = sigma^2 / (epsilon_0 t^2) times t^2 / 2 = sigma^2 / (2 epsilon_0) $
    #kotae[$E(x) = sigma x \/ (epsilon_0 t)$、$f = sigma^2 \/ (2 epsilon_0)$（外向き）。]

    #strong[(2)]　$rho = epsilon_0 dif E \/ upright(d) x$ を力の式に入れます。$E^2$ を $x$ で微分すると $2 E dif E \/ upright(d) x$ なので、その半分の $E dif E \/ upright(d) x$ は $E^2 \/ 2$ の導関数です。
    $ f = epsilon_0 integral_0^t E (dif E) / (dif x) dif x = epsilon_0 [E^2 / 2]_0^t = epsilon_0 / 2 (sigma / epsilon_0)^2 = sigma^2 / (2 epsilon_0) $
    使ったのは、両端の電場の値だけです。層の途中で $rho$ がどう変わっても、答えは同じです。

    半分になる理由は、次のとおりです。層の中のある場所の電場は、それより内側にたまった電荷で決まります。面積あたりのたまった電荷を $s$ とすると、電場は $s \/ epsilon_0$ です。いちばん内側の電荷が受ける電場は0で、いちばん外側の電荷だけが、$sigma \/ epsilon_0$ をいっぱいに受けます。

    電場は、たまった電荷 $s$ に比例して、0から $sigma \/ epsilon_0$ まで一定の割合で育ちます。だから、電荷1つあたりで平均すると、まん中の $sigma \/ (2 epsilon_0)$ です。力は、電荷の合計 $sigma$ に、この平均をかけたものになります（図2(b) の三角形の面積）。
    #kotae[$f = (epsilon_0 \/ 2) [E^2]_0^t = sigma^2 \/ (2 epsilon_0)$ で、$rho(x)$ の形によらない。\ 層の電荷が受ける電場は、内側の0から外側の $sigma \/ epsilon_0$ まで育ち、平均が半分だから。]

    #zu([2], fig-k06a, [(a) 層の中の電場は、電荷の並び方で変わる。(b) 横軸を、内側からたまった面積あたりの電荷 $s$ にとると、どの並び方でも同じ直線になる。塗った三角形の面積が $f$。])

    #strong[(3)]　表面のすぐ外の電場を $E = sigma \/ epsilon_0$ とすると、$sigma = epsilon_0 E$ なので、面積あたりの力は
    $ f = sigma^2 / (2 epsilon_0) = (epsilon_0 E^2) / 2 = (8.85 times 10^(-12) times (3.0 times 10^6)^2) / 2 approx 40 space "N/m"^2 $
    です。板の厚さを $b$ とすると、面積あたりの重さは $2.7 times 10^3 times 9.8 times b$ です。力が重さより大きければ浮き上がるので、境目の厚さは次のとおりです。
    $ b = 39.8 / (2.7 times 10^3 times 9.8) approx 1.5 times 10^(-3) "m" $
    #kotae[厚さ 1.5 mm まで（面積あたりの力は、およそ 40 N/m²）。]
  ]
  #verify(
    unit: [$rho E$ は $("C/m"^3) times ("N/C") = "N/m"^3$ で、厚さ（m）をかけて足すと N/m² になります。$epsilon_0 E^2$ も同じ単位です。],
    limit: [$t$ を0に近づけても、$f$ に $t$ は入っていないので、値は変わりません。厚さのない面電荷で求めた、面積あたりの力 $sigma^2 \/ (2 epsilon_0)$ と一致します。],
    number: [40 N/m² は、大気圧（およそ $1.0 times 10^5$~N/m²）の2500分の1ほどです。空気中の静電気の力で持ち上がるのは、うすくて軽いものに限られます。],
  )
  #pitfall[
    #slip([面積あたりの力を $sigma times sigma \/ epsilon_0$ とする], [すぐ外の電場 $sigma \/ epsilon_0$ を受けるのは、いちばん外側の電荷だけです。], [一様な層で求めた (1) と、2倍違います。(3) では 80 N/m²、3.0 mm と、2倍の答えが出ます。])
    #slip([層のまん中 $x = t \/ 2$ の電場を、平均として使う], [平均は、場所についてではなく、電荷についてとります。], [一様な層では、たまたま同じ答えになるので、(1) では気づけません。外側ほど濃い $rho prop x^2$ の層では、まん中の電場は $sigma \/ (8 epsilon_0)$ しかなく、(2) の結果と合わなくなります。])
  ]
  #further[導体の中の電場が0でない一般の場合にも、同じ計算が使えます。両側の電場を $E_1$、$E_2$ とすると、$f = (epsilon_0 \/ 2)(E_2^2 - E_1^2)$ で、$sigma = epsilon_0 (E_2 - E_1)$ を使って分けると $sigma (E_1 + E_2) \/ 2$ です。面の電荷が受ける電場は、いつも両側の平均です。]
]
