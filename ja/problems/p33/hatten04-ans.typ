#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：1 m³ の水（泡 1.0%）を 1 Pa だけ押したときの、体積と熱の動き（模式図）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.8pt)
  let tub(x, rad, col) = {
    rect((x, 0), (x + 2.6, 2.3), fill: c.blue-l, stroke: st)
    for (dx, dy) in ((0.4, 0.45), (1.05, 1.2), (0.55, 1.8), (1.65, 0.5), (2.15, 1.1), (1.7, 1.75), (1.1, 0.35), (2.2, 1.95)) {
      circle((x + dx, dy), radius: rad, fill: white, stroke: (paint: col, thickness: 0.8pt))
    }
  }
  tub(0, 0.16, c.red)
  tub(6.8, 0.115, c.red)
  arr((2.9, 1.15), (6.5, 1.15), color: c.orange, w: 1.4pt)
  content((4.7, 1.27), anchor: "south", lab(size: 8pt, fill: c.orange)[圧力を少し上げる])
  content((1.3, -0.12), anchor: "north", lab(size: 8pt)[温度 $T$、圧力 $P^* (T)$])
  content((8.1, -0.12), anchor: "north", lab(size: 8pt)[温度 $T + dif T$、圧力 $P^* + dif P$])
  content((4.7, 1.02), anchor: "north", lab(size: 8pt, w: 3.4cm)[水蒸気の一部が水になり、\ 潜熱が水を温める])
})

#solution([4], level: "hatten", title: [沸きかけの水の中を、音はどれだけ遅く進むか], aim: [2つの相が共存する系の応答係数を、ヤコビアンの変数変換と共存曲線の傾きから作ること。縮みやすさの出どころを、潜熱と熱容量の収支として読むこと。], fuda: "33-3, 33-4, 33-6, 33-7", back: [第4節のヤコビアンを使った変数変換と断熱圧縮率、第3節のマクスウェルの関係式、第7節のクラウジウス-クラペイロンの式、第6節の相平衡])[
  #plan[
    エントロピー一定での $(partial P \/ partial V)_S$ を、$T$ と $V$ を変数にした偏微分に書き直します。共存しているあいだ、圧力は温度だけで決まるので、体積で偏微分した項が消え、残りは共存曲線の傾きで書けます。

    $kappa_S = kappa_T \/ gamma$ は使えません。温度一定で体積を減らしても、水蒸気が水に戻るだけで圧力は変わらず、$kappa_T$ が限りなく大きいからです。(3) は、押したときの熱と体積のゆくえを、順に数えます。
  ]
  #solve[
    #strong[(1)]　止める変数を $S$ から $T$ と $V$ に移すため、ヤコビアンで書き、$(T, V)$ をはさみます。
    $ ((partial P) / (partial V))_S = (partial(P, S)) / (partial(V, S)) = (partial(P, S)) / (partial(T, V)) (partial(T, V)) / (partial(V, S)) $

    1つ目の因子は、行列式の定義から、次のとおりです。
    $ (partial(P, S)) / (partial(T, V)) = ((partial P) / (partial T))_V ((partial S) / (partial V))_T - ((partial P) / (partial V))_T ((partial S) / (partial T))_V $
    2つ目の因子は、逆数にすると $partial(V, S) \/ partial(T, V) = -partial(S, V) \/ partial(T, V) = -(partial S \/ partial T)_V$ です。定積熱容量は $C_V = T (partial S \/ partial T)_V$ なので、2つ目の因子は $-T \/ C_V$ です。

    マクスウェルの関係式 $(partial S \/ partial V)_T = (partial P \/ partial T)_V$ も使って、まとめます。
    $ ((partial P) / (partial V))_S = ((partial P) / (partial V))_T - T / C_V ((partial P) / (partial T))_V^2 $
    ここまでは、どんな系でも成り立ちます。

    共存しているあいだ、圧力は $P = P^* (T)$ で、温度だけで決まります。体積を変えても、2つの相の割合が変わるだけです。だから、$(partial P \/ partial V)_T = 0$、$(partial P \/ partial T)_V = upright(d) P^* \/ upright(d) T$ です。
    $ ((partial P) / (partial V))_S = -T / C_V ((dif P^*) / (dif T))^2 $
    断熱圧縮率は $kappa_S = -(1 \/ V)(partial V \/ partial P)_S$ なので、逆数をとります。
    $ kappa_S = C_V / (T V (dif P^* \/ upright(d) T)^2) $

    #kotae[$kappa_S = C_V \/ [T V (dif P^* \/ upright(d) T)^2]$。]

    #strong[(2)]　#strong[$C_V$ の近似]　全体の物質量を $n$ とします。体積を一定にして 1 K 温めるときの熱は、水を温める分、水蒸気を温める分、水が水蒸気に変わる分（潜熱）の3つです。

    泡がごくわずかなら、水蒸気の物質量はとても小さいので、水蒸気を温める分は無視できます。体積が決まっていて、水は膨らまないとするので、新しくできた水蒸気の入る場所がありません。圧力が上がって泡の中の水蒸気が濃くなる分だけ、水が蒸発できますが、その量は、もとの水蒸気の量に比例するので、これもわずかです。残るのは、水を温める分だけです。
    $ C_V approx n c_"液" $

    #strong[音の速さ]　泡の体積も無視できるので、$V approx n v_"液"$、$rho approx M_"w" \/ v_"液"$ です。$kappa_S$ に入れると、$n$ は約分で消えます。
    $ kappa_S approx c_"液" / (T v_"液" (dif P^* \/ upright(d) T)^2), quad rho kappa_S approx (M_"w" c_"液") / (T v_"液"^2 (dif P^* \/ upright(d) T)^2) $
    共存曲線の傾きは、クラウジウス-クラペイロンの式から $dif P^* \/ upright(d) T = L \/ (T Delta v)$ です。
    $ rho kappa_S approx (M_"w" c_"液") / (T v_"液"^2) dot (T^2 (Delta v)^2) / L^2 = (M_"w" c_"液" T (Delta v)^2) / (v_"液"^2 L^2) $
    音の速さは、この平方根の逆数です。
    $ 1 / sqrt(rho kappa_S) approx (v_"液" L) / (Delta v sqrt(M_"w" c_"液" T)) $

    値を入れます。分母の平方根の中は約 504 で、平方根は 22.4 です。
    $ (1.9 times 10^(-5) times 4.07 times 10^4) / (3.0 times 10^(-2) times sqrt(0.018 times 75 times 373)) = 0.773 / (3.0 times 10^(-2) times 22.4) approx 1.1 "m/s" $
    人がゆっくり歩くくらいの速さです。泡の量が答えに残らないことにも注意します。泡は「ある」ことだけが大切で、どれだけあるかは影響しません。

    #kotae[$v_"液" L \/ (Delta v sqrt(M_"w" c_"液" T)) approx 1.1$~m/s。泡がごくわずかなら、体積一定で入る熱は、ほとんど水を温める分なので、$C_V approx n c_"液"$ とした。]

    #strong[(3)]　#strong[何倍か]　共存曲線の傾きは $4.07 times 10^4 \/ (373 times 3.0 times 10^(-2)) approx 3.64 times 10^3$~Pa/K です。
    $ kappa_S approx 75 / (373 times 1.9 times 10^(-5) times (3.64 times 10^3)^2) space "Pa"^(-1) approx 8.0 times 10^(-4) space "Pa"^(-1) $
    泡のない水の値で割ると、$8.0 times 10^(-4) \/ (5.0 times 10^(-10)) = 1.6 times 10^6$ 倍です。

    #strong[押したときに起こること]　泡の混じった水を、熱の出入りなしに押します。圧力が $dif P$ 上がっても平衡が保たれるには、温度も、共存曲線にそって $dif T = upright(d) P \/ (dif P^* \/ upright(d) T)$ だけ上がらなければなりません。この温度の上昇に要る熱は、外からは来ないので、水蒸気の一部が水に戻って出す潜熱でまかなわれます（図1）。

    #zu([1], fig1, [泡の混じった水を押したときの変化。縮むのは水でも水蒸気でもなく、水蒸気が水に変わる分だけ、泡の体積が減る。])

    1 m³ の水を、1 Pa だけ押すとして数えます。
    - 温度は $1 \/ (3.64 times 10^3) approx 2.7 times 10^(-4)$~K 上がります。
    - 水は $1 \/ (1.9 times 10^(-5)) approx 5.3 times 10^4$~mol あり、熱容量は $3.9 times 10^6$~J/K です。温めるのに、約 $1.1 times 10^3$~J が要ります。
    - この熱を出すために、水蒸気が $1.1 times 10^3 \/ (4.07 times 10^4) approx 0.027$~mol だけ水に戻ります。
    - 1 mol が水に戻るごとに、体積は $3.0 times 10^(-2)$~m³ 減ります。0.027 mol では、約 $8.0 times 10^(-4)$~m³ 減ります。

    1 Pa あたり $8.0 times 10^(-4)$ の割合で縮み、上の $kappa_S$ と同じ値になりました。水は熱容量が大きいので、少し温まるだけでも、たくさんの水蒸気が水に戻らなければなりません。しかも、1 mol の水蒸気が水に戻ると、体積は1600分の1ほどになります。この2つが重なって、とても縮みやすくなるのです。

    #strong[使える範囲]　体積が減るのは、泡がなくなるまでです。泡が体積の 1.0% なら、減る割合 $kappa_S Delta P$ は 0.010 をこえられません。
    $ Delta P < 0.010 / (8.0 times 10^(-4)) "Pa" approx 12 "Pa" $
    1気圧の1万分の1ほどです。これより大きく押すと、泡がすべて消えて、ふつうの水の縮みにくさに戻ります。

    #kotae[$1.6 times 10^6$ 倍。押すと、平衡を保つために温度が上がり、その熱を出すために水蒸気が水に戻って、泡の体積が大きく減るから。\ 泡が 1.0% のとき、使えるのは、圧力の上がり方がおよそ 12 Pa まで。]
  ]
  #verify(
    unit: [$C_V \/ [T V (dif P^* \/ upright(d) T)^2]$ は (J/K) ÷ (K·m³·Pa²/K²) $=$ J ÷ (m³·Pa²) です。J/m³ $=$ Pa なので、$"Pa"^(-1)$ になります。$L \/ sqrt(M_"w" c_"液" T)$ は (J/mol) ÷ $sqrt("kg·J")$/mol $= sqrt("J/kg") =$ m/s です。],
    limit: [$C_V -> infinity$（熱をいくらでも引き受け、温度が変わらない）とすると、$kappa_S -> infinity$ です。温度一定で押すと圧力が変わらないこと（$kappa_T$ が限りなく大きい）と合います。],
    number: [密度は $rho = 0.018 \/ (1.9 times 10^(-5)) approx 947$~kg/m³ です。(3) の $kappa_S$ をかけると $rho kappa_S approx 0.758$ で、$1 \/ sqrt(0.758) approx 1.1$~m/s となり、(2) と一致します。また、泡のない水との速さの比は約 1300 です。その2乗は約 $1.7 times 10^6$ で、縮みやすさの比 $1.6 times 10^6$ とほぼ合います。],
  )
  #pitfall[
    #slip([泡を、ただ押されて縮むだけの気体とみなす], [温度一定で縮む気体の圧縮率は $1 \/ P$ なので、泡が 1.0% なら全体の圧縮率は $0.010 \/ P approx 1 times 10^(-7) space "Pa"^(-1)$ です。水蒸気が水に戻る分が入っていません。], [音の速さが約 100 m/s になり、泡の量を0に近づけると、答えが泡の量で変わっていきます。平衡が保たれる場合は、(2) のとおり、泡の量によりません。])
    #slip([$kappa_S = kappa_T \/ gamma$ を使おうとする], [共存しているあいだは $kappa_T$ も $C_P$ も限りなく大きく、割り算ができません。], [温度一定で体積だけを減らしても、圧力は $P^* (T)$ のままです。])
    #slip([$rho$ や $kappa_S$ の $V$ に、水蒸気の 1 mol あたりの体積を使う], [泡はごくわずかで、体積のほとんどは水です。], [速さの式の $v_"液"$ が $Delta v$ に変わり、約 $1.8 times 10^3$~m/s になります。泡のない水の $1.5 times 10^3$~m/s より速くなってしまいます。])
  ]
  #further[
    圧力の変化が速い音では、泡の中の水蒸気が水に戻るひまが足りず、平衡が保たれません。そのときの速さは 1.1 m/s よりずっと速く、「よくある誤り」の1つ目の見積もりに近づきます。それでも、泡のない水よりはずっと遅く、細かい泡の混じった飲み物のカップをたたくと音が低くなるのは、このためです。
  ]
]
