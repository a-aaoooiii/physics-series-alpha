#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：B/B0 = 1 − e^{−t/τ}（上）と、K/(B0/μ0) = −e^{−t/τ}（下）
#let fig-graphs = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.35, 1.35)
  let st = (paint: c.sub, thickness: 0.5pt)
  let axis(y0, up, dn, yl) = {
    line((-0.9, y0), (4 * sx + 0.35, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, y0 - dn), (0, y0 + up), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((4 * sx + 0.42, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
    content((0, y0 + up + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  }
  // 上：外の磁場（破線）と中の磁場
  axis(0, 1.85, 0.15, [磁場])
  line((-0.9, 0), (0, 0), stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  line((0, 0), (0, sy), (4 * sx, sy), stroke: (paint: c.green, thickness: 1.1pt, dash: "dashed"))
  content((-0.1, sy), anchor: "east", lab(size: 8pt)[$B_0$])
  content((2.9, sy + 0.08), anchor: "south", lab(size: 8pt, fill: c.green)[外の磁場 $B_upright(e)$])
  curve(t => (t * sx, sy * (1 - calc.exp(-t))), 0, 4, stroke: (paint: c.blue, thickness: 1.5pt))
  content((2.6, 0.72), anchor: "west", lab(size: 8pt, fill: c.blue)[中の磁場 $B$])
  line((0, 0), (sx, sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((sx, sy), (sx, -3.35), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((sx + 0.06, -0.08), anchor: "north-west", lab(size: 8pt)[$tau$])
  // 下：面電流密度
  axis(-1.75, 0.35, 1.65, [面電流密度 $K$])
  line((-0.9, -1.75), (0, -1.75), stroke: (paint: c.orange, thickness: 1.5pt))
  curve(t => (t * sx, -1.75 - sy * calc.exp(-t)), 0, 4, stroke: (paint: c.orange, thickness: 1.5pt))
  line((0, -1.75), (0, -1.75 - sy), stroke: (paint: c.orange, thickness: 0.8pt, dash: "dotted"))
  content((-0.1, -1.75 - sy), anchor: "east", lab(size: 8pt)[$-B_0 \/ mu_0$])
})

#solution([7], level: "hyojun", title: [金属の筒に、磁場は遅れて入る], aim: [渦電流が中の磁場を決め、中の磁場の変わり方が渦電流を決める、という輪になった関係を、1本の微分方程式にすること。その時間の目安を、回路の時定数として読むこと。], fuda: "20-4, 20-5, 20-6, 19-8", back: [第4節の渦電流、第5節の自己インダクタンスと時定数、第6節の磁場のエネルギー密度、第19巻第8節のソレノイドの磁場と面電流密度])[
  #plan[
    未知のものは、中の磁場 $B$ と、筒を回る面電流密度 $K$ の2つです。関係も2つあります。1つは、面電流が、中と外の磁場の差をつくること。もう1つは、中の磁場が変わると、筒にそった誘導電場が生まれて電流を流すことです。

    2つから $K$ を消すと、$B$ だけの1階の微分方程式になります。形は、コイルと抵抗の回路と同じです。
  ]
  #solve[
    #strong[(1)]　筒を回る電流は、外の磁場と同じ向きの磁場をつくる向き（磁場の向きに右ねじを進めるときに回す向き）を正とします。筒は、長さ 1 m あたりの電流が $K$ のソレノイドと同じです。長いソレノイドは、中だけに $mu_0 times$（1 m あたりの電流）の磁場をつくるので、中の磁場は次のように書けます。
    $ B = B_upright(e) + mu_0 K $

    次に、筒にそった半径 $b$ の円でファラデーの法則を使います。円を通る磁束は $pi b^2 B$ なので、円の向きの電場 $E_phi$ は
    $ 2 pi b E_phi = -pi b^2 (dif B) / (dif t) quad "より" quad E_phi = -b / 2 (dif B) / (dif t) $
    です。ここで使うのは、外の磁場 $B_upright(e)$ ではなく、円の中にある実際の磁場 $B$ です。

    筒の中の電流密度は $sigma E_phi$ で、厚さ $h$ をかけると面電流密度になります。
    $ K = sigma h E_phi = -(sigma b h) / 2 (dif B) / (dif t) $
    これを1つ目の式に入れます。
    $ B = B_upright(e) - (mu_0 sigma b h) / 2 (dif B) / (dif t) $
    右辺の第2項を左辺に移すと、問題の式になります。
    #kotae[$B = B_upright(e) + mu_0 K$ と $K = -(sigma b h \/ 2) thin upright(d) B \/ upright(d) t$ から $K$ を消すと、$tau thin upright(d) B \/ upright(d) t + B = B_upright(e)$。]

    #strong[(2)]　$t > 0$ では $B_upright(e) = B_0$ で一定なので、解は、定数の解 $B_0$ と $C_1 ee^(-t \/ tau)$ の和です。定数 $C_1$ は、$t = 0$ の直後の $B$ で決まります。もし $B$ が急に変わると、誘導電場も電流も限りなく大きくなってしまうので、$B$ は0からつながって増えます。$B(0) = 0$ から $C_1 = -B_0$ で
    $ B = B_0 (1 - ee^(-t \/ tau)), quad K = (B - B_0) / mu_0 = -B_0 / mu_0 ee^(-t \/ tau) $
    です。はじめ、渦電流は、外の磁場を完全に打ち消す大きさ $B_0 \/ mu_0$ で流れ、中に磁場を入れません。負の符号は、外の磁場と逆向きの磁場をつくる向きに回ることを表します。渦電流が弱まるにつれて、磁場が中に入ってきます（図2）。
    #kotae[$B = B_0 (1 - ee^(-t \/ tau))$、$K = -(B_0 \/ mu_0) ee^(-t \/ tau)$。グラフは図2。]

    #zu([2], fig-graphs, [外の磁場を急に $B_0$ に上げたときの、中の磁場（上の青）と、筒を回る面電流密度（下の橙）。中の磁場は、時間 $tau$ くらい遅れて外の値に近づく。])

    #strong[(3)]　筒の面積 1 m² を考えます。電流 $K$（幅 1 m あたり）が、長さ 1 m だけ流れるときの抵抗は $1 \/ (sigma h)$ なので、面積あたりに出る熱の仕事率は $K^2 \/ (sigma h)$ です。筒の長さ 1 m の側面の面積は $2 pi b$（m²）なので、出る熱の合計は
    $ integral_0^infinity K^2 / (sigma h) times 2 pi b dif t = (2 pi b) / (sigma h) B_0^2 / mu_0^2 integral_0^infinity ee^(-2 t \/ tau) dif t = (2 pi b) / (sigma h) B_0^2 / mu_0^2 times tau / 2 $
    です。$tau = mu_0 sigma b h \/ 2$ を入れると、$sigma h$ が約分されて
    $ (2 pi b) / (sigma h) B_0^2 / mu_0^2 times (mu_0 sigma b h) / 4 = B_0^2 / (2 mu_0) times pi b^2 $
    です。$B_0^2 \/ (2 mu_0)$ は磁場のエネルギー密度、$pi b^2$ は筒の中の、長さ 1 m あたりの体積です。熱の合計は、最後に筒の中にたくわえられた磁場のエネルギーと、ちょうど同じです。数値は
    $ (0.10^2 times pi times 0.050^2) / (2 times 4 pi times 10^(-7)) = 31.25 "J" $
    です（$pi$ は約分されます）。
    #kotae[長さ 1 m あたり $pi b^2 B_0^2 \/ (2 mu_0)$（約 31 J）で、$sigma$ にも $h$ にもよらない。\ 筒の中にたくわえられた磁場のエネルギーに等しい。]

    #strong[(4)]　長さ $ell$ の筒を考えます。筒を回る電流 $I$ がつくる中の磁場は $mu_0 I \/ ell$ なので、磁束は $mu_0 I pi b^2 \/ ell$ です。電流の通り道は、長さ $2 pi b$、断面積 $h ell$ なので
    $ L = (mu_0 pi b^2) / ell, quad R = (2 pi b) / (sigma h ell), quad L / R = (mu_0 pi b^2) / ell times (sigma h ell) / (2 pi b) = (mu_0 sigma b h) / 2 $
    です。$L \/ R$ は $tau$ と一致します。筒は、自己インダクタンスと抵抗だけの回路なのです。銅の筒では、次のようになります。
    $ tau = (4 pi times 10^(-7) times 6.0 times 10^7 times 0.050 times 1.0 times 10^(-3)) / 2 approx 1.9 times 10^(-3) "s" $

    渦電流のつくる磁場は $mu_0 K = B - B_upright(e) = -tau thin upright(d) B \/ upright(d) t$ です。外の磁場が、時間 $T$ くらいかけてゆっくり変わるとき、$upright(d) B \/ upright(d) t$ は $B \/ T$ くらいなので、渦電流の磁場は、もとの磁場の $tau \/ T$ 倍くらいです。$T$ が $tau$ よりずっと長ければ、無視してかまいません。
    #kotae[$L \/ R = mu_0 sigma b h \/ 2 = tau$。銅の筒では約 $1.9 times 10^(-3)$~s。\ 渦電流の磁場を無視してよいのは、外の磁場が $tau$ よりずっとゆっくり変わるとき。]
  ]
  #verify(
    unit: [$mu_0 sigma b h$ は（H/m）×（S/m）×m² = H·S です。S = 1/Ω なので H/Ω = s になります。$B_0^2 \/ (2 mu_0)$ は J/m³ で、$pi b^2$ をかけると J/m、つまり長さ 1 m あたりのエネルギーです。],
    limit: [$sigma -> 0$ では $tau -> 0$ で、中の磁場は外の磁場とすぐ同じになります。電気を通さない筒なら、何も起こらないことと合います。$sigma -> infinity$ では $tau -> infinity$ で、中の磁場は0のままです。抵抗のない閉じた回路では磁束が変わらない、ということです。],
    number: [厚さの中で電流が一様になるまでの時間の目安は、$tau$ の $b$ を $h$ に置きかえた $mu_0 sigma h^2 \/ 2 approx 3.8 times 10^(-5)$~s です。これは $tau$ の $1 \/ 50$ なので、急に上げた直後のごく短い時間を除けば、「厚さの中で一様に流れる」とした仮定は成り立っています。],
  )
  #pitfall[
    - (1) で、誘導電場を外の磁場の変わり方 $upright(d) B_upright(e) \/ upright(d) t$ から求める誤りです。(2) では、外の磁場が急に上がる瞬間だけ電流が流れ、そのあとは $K = 0$、$B = B_0$ となって、遅れが出てきません。
    - (1) で、筒の両側の磁場の差を、平らな面電流の片側の磁場 $mu_0 K \/ 2$ と取り違える誤りです。$tau$ が半分の $mu_0 sigma b h \/ 4$ になり、(4) の $L \/ R$ と合わないので気づけます。両側で $mu_0 K \/ 2$ ずつ逆向きなので、差は $mu_0 K$ です。
    - (3) で、電気をよく通す筒ほど熱が少ないと考える誤りです。抵抗は小さくなりますが、電流が長く流れ続けるので、合計は変わりません。
  ]
  #further[
    熱の合計が抵抗によらず、たくわえられたエネルギーと等しくなるのは、抵抗を通して電池でコンデンサーを充電するときと同じ形です。また、金属の筒は、$tau$ より速く変わる磁場を中に入れません。金属の中に磁場や電場がどこまで入りこむかは、第24巻第7節「導体中の電磁波」で扱います。
  ]
]
