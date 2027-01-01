#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左は B と μ0H（s = a で B だけが跳ぶ）。縦軸は途中を省く（鉄の中の B は空気の部分の1000倍）。b = 1.8a で描く
// 図2の右は (3) の管：空洞（s < a/2）・鉄・空気・コイルの外の B
#let fig-k09a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let (u, lo, hi, top) = (1.45, 0.55, 2.35, 2.9)
  let frame(ox, cap) = {
    line((ox - 0.1, 0), (ox + 4.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 4.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$s$])
    line((ox, -0.1), (ox, 1.3), stroke: st)
    line((ox, 1.5), (ox, top), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    for y in (1.3, 1.5) { line((ox - 0.12, y - 0.06), (ox + 0.12, y + 0.06), stroke: st) }
    for (y, t) in ((lo, [$mu_0 n I$]), (hi, [$mu_upright(r) mu_0 n I$])) {
      line((ox - 0.06, y), (ox + 0.06, y), stroke: st)
      content((ox - 0.14, y), anchor: "east", lab(size: 8pt, fill: c.sub, t))
    }
    content((ox - 0.1, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
    content((ox + 1.8, -0.62), anchor: "north", lab(cap))
  }
  let tick(x, t) = {
    line((x, -0.06), (x, 0.06), stroke: st)
    content((x, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  let bst = (paint: c.green, thickness: 1.6pt)
  let dst = (paint: c.green, thickness: 0.7pt, dash: "dotted")
  // 左：棒
  rect((0, 0), (u, top - 0.25), fill: c.gray-l, stroke: none)
  frame(0, [(a) 鉄の棒])
  tick(u, [$a$]); tick(1.8 * u, [$b$])
  line((0, hi), (u, hi), stroke: bst)
  line((u, hi), (u, lo), stroke: dst)
  line((u, lo + 0.03), (1.8 * u, lo + 0.03), stroke: bst)
  line((1.8 * u, lo), (1.8 * u, 0), stroke: dst)
  line((1.8 * u, 0.0), (3.9, 0.0), stroke: bst)
  line((0, lo - 0.03), (1.8 * u, lo - 0.03), stroke: (paint: c.purple, thickness: 1.4pt, dash: "dashed"))
  content((u / 2, hi + 0.06), anchor: "south", lab(fill: c.green)[$B$])
  content((u / 2, lo + 0.04), anchor: "south", lab(fill: c.purple)[$mu_0 H$])
  content((1.42 * u, lo + 0.1), anchor: "south", lab(size: 8pt, fill: c.green)[$B = mu_0 H$])
  // 右：管
  let ox = 6.6
  rect((ox + u / 2, 0), (ox + u, top - 0.25), fill: c.gray-l, stroke: none)
  frame(ox, [(b) 鉄の管])
  tick(ox + u / 2, [$a \/ 2$]); tick(ox + u, [$a$]); tick(ox + 1.8 * u, [$b$])
  line((ox, lo), (ox + u / 2, lo), stroke: bst)
  line((ox + u / 2, lo), (ox + u / 2, hi), stroke: dst)
  line((ox + u / 2, hi), (ox + u, hi), stroke: bst)
  line((ox + u, hi), (ox + u, lo), stroke: dst)
  line((ox + u, lo), (ox + 1.8 * u, lo), stroke: bst)
  line((ox + 1.8 * u, lo), (ox + 1.8 * u, 0), stroke: dst)
  line((ox + 1.8 * u, 0), (ox + 3.9, 0), stroke: bst)
  content((ox + 0.75 * u, hi + 0.06), anchor: "south", lab(fill: c.green)[$B$])
})

#solution([9], level: "kihon", title: [コイルに鉄を入れる：すき間と、管の中の磁場], aim: [自由な電流だけで $bold(H)$ を決め、物質ごとに $bold(B)$ へ直すこと。鉄が強めるのは鉄の中の磁場だけであることを、磁化電流から説明できること。], fuda: "22-7, 22-8, 19-5", back: [第7節の $bold(H)$ と $bold(B) = mu bold(H)$、第8節の境界条件（磁場）、第19巻第5節のソレノイドの磁場])[
  #plan[磁場は軸の向きで、鉄の側面に平行です。境目に自由な面電流がないので、$bold(H)$ の接線成分がつながり、$H$ は鉄の中でも空気の中でも同じ値になります。その値は、コイルの電流だけで決まります。$B$ は、$H$ にそれぞれの物質の透磁率をかけて求めます。(2) と (3) では、同じ $B$ を、コイルの電流と磁化電流のつくる磁場の足し算として見直します。]
  #solve[
    #strong[(1)]　長いコイルの中では、磁場は軸の向きです。棒とコイルのあいだの空気の中に1辺、コイルの外に1辺をもち、軸に平行な辺の長さが $ell$ の長方形で、$bold(H)$ の循環をとります。長いコイルの外の磁場は0で、軸に垂直な辺は $bold(H)$ と直交します。長方形を通る自由な電流は $n ell I$ なので
    $ H ell = n ell I, quad H = n I = 1000 times 0.50 = 500 "A/m" $
    です。鉄の側面では $bold(H)$ の接線成分がつながるので、鉄の中でも $H = 500$~A/m です。

    磁場 $B$ は、空気では $mu_0$、鉄では $mu_upright(r) mu_0$ をかけます。
    $ "空気" : B = 1.26 times 10^(-6) times 500 = 6.3 times 10^(-4) "T" $
    $ "鉄" : B = 1000 times 6.3 times 10^(-4) = 0.63 "T" $
    グラフは、図2の (a) です。$mu_0 H$ はコイルの中で一定です。$B$ は、鉄の側面 $s = a$ で、1000分の1に跳びます。コイルの外では、どちらも0です。
    #kotae[$H$ はどちらも 500 A/m。$B$ は、鉄の中で 0.63 T、空気の中で $6.3 times 10^(-4)$~T。グラフは図2の (a)。]
    #zu([2], fig-k09a, [軸からの距離 $s$ と磁場。縦軸は、2本の短い線のところで途中を省いた。灰色は鉄。(a) $B$（緑）は鉄の側面で跳び、$mu_0 H$（紫の破線）は跳ばない。(b) 管の空洞の $B$ は、まわりの空気の $B$ と同じ。])

    #strong[(2)]　鉄の磁化は $M = (mu_upright(r) - 1) H = 999 times 500 = 4.995 times 10^5$~A/m で、軸の向きです。側面の磁化電流 $bold(M) times hat(bold(n))$ の大きさは $M$ に等しく、向きは、コイルの電流と同じ回り方です。

    これを $mu_0$ 倍したものと、(1) の $B$ の跳びを比べます。
    $ mu_0 M = 1.26 times 10^(-6) times 4.995 times 10^5 approx 0.629 "T" $
    $ "跳び" : 0.63 - 6.3 times 10^(-4) approx 0.629 "T" $
    2つは一致します。文字で書いても、跳びは次のようになり、いつも等しくなります。
    $ mu_upright(r) mu_0 H - mu_0 H = mu_0 (mu_upright(r) - 1) H = mu_0 M $
    #kotae[約 $5.0 times 10^5$~A/m（コイルの電流と同じ回り方）。$mu_0$ 倍は約 0.63 T で、$B$ の跳びに等しい。]

    #strong[(3)]　管の内側の面でも $bold(H)$ の接線成分がつながるので、空洞でも $H = n I = 500$~A/m です。空洞には磁化するものがないので、$B = mu_0 H = 6.3 times 10^(-4)$~T です。鉄がないときのコイルの磁場 $mu_0 n I$ と、まったく同じです。

    磁化電流で考えます。管の外側の面では、物質から外へ向かう法線が軸から離れる向きなので、磁化電流は、コイルの電流と同じ回り方に、長さあたり $M$ だけ流れます。内側の面では、物質から外へ向かう法線が軸のほうを向くので、同じ大きさ $M$ で、逆回りに流れます。

    空洞は、どちらの面電流から見ても円筒の中なので、$+mu_0 M$ と $-mu_0 M$ が打ち消し合います。残るのは、コイルの $mu_0 n I$ だけです。鉄の中は、外側の面の電流だけの中にあるので、$mu_0 (n I + M)$ に強まります（図2の (b)）。
    #kotae[$6.3 times 10^(-4)$~T で、鉄がないときと同じ。\ 空洞では、外側の面と内側の面の、逆回りの磁化電流の磁場が打ち消し合うから。]
  ]
  #verify(
    limit: [$mu_upright(r) = 1$ なら、磁化電流は0です。$B$ はコイルの中のどこでも $mu_0 n I$ で、鉄がないときのソレノイドに戻ります。],
    number: [鉄の中の $B$ を、電流の足し算で出し直します。コイルの電流と磁化電流を合わせると、長さあたり $500 + 4.995 times 10^5 = 5.0 times 10^5$~A/m です。$mu_0$ 倍すると 0.63 T で、(1) と一致します。],
  )
  #pitfall[
    #slip([鉄の側面で $bold(B)$ がつながるとして、すき間の空気の磁場も 0.63 T とする], [接線成分がつながるのは $bold(H)$ です。$bold(B)$ でつながるのは法線成分で、ここでは法線成分がありません。], [空気では $H = B \/ mu_0$ なので、$H = 5.0 times 10^5$~A/m になります。長方形の循環 $H = n I$ と比べると、コイルの電流が1000倍なければならず、合いません。])
    #slip([管の空洞は鉄に囲まれているので、磁場も1000倍になるとする], [外側の面の磁化電流だけを数えて、内側の面の逆回りの電流を忘れています。], [空洞に磁化するものはないので $B = mu_0 H$ です。$B = 0.63$~T だと、空洞の $H$ が鉄の中の1000倍になり、内側の面で $bold(H)$ の接線成分がつながらないので、気づけます。])
  ]
  #further[では、電磁石の鉄は、どうして外の磁場も強めるのでしょうか。限られた長さの棒では、両端の面から $bold(B)$ がそのまま外へ出ていくからです。長い棒では、端がとても遠いので、側面のすぐ外には、その効果が現れません。また、管に、軸と垂直な向きの磁場をかけると、空洞の磁場は逆に弱まります。発展4の鉄の球殻は、これと同じしくみです。]
]
