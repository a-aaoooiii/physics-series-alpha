#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：できごとの範囲 0 ≤ p ≤ 1 m、0 ≤ q ≤ 1 m（左：S）と、β = 0.60 の S′ での形 0 ≤ p′ ≤ 2.0、0 ≤ q′ ≤ 0.50（右）。
// ct = (p + q)/2、x = (q − p)/2
#let fig-pq = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.5
  let st = (paint: c.sub, thickness: 0.6pt)
  let pt(ox, p, q) = (ox + (q - p) / 2 * s, (p + q) / 2 * s)
  for (ox, pm, qm, xl, yl, nm) in ((0, 1.0, 1.0, [$x$], [$c t$], [S]), (6.9, 2.0, 0.5, [$x'$], [$c t'$], [S′（$beta = 0.60$）])) {
    let xl0 = if ox == 0 { -1.0 } else { -1.15 }
    line((ox + xl0 * s, 0), (ox + 0.95 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.2), (ox, 1.42 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 0.95 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[#xl])
    content((ox, 1.42 * s + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[#yl])
    // 光の線
    line((ox, 0), (ox - 1.05 * s, 1.05 * s), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
    line((ox, 0), (ox + 0.85 * s, 0.85 * s), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
    // 範囲
    line(pt(ox, 0, 0), pt(ox, pm, 0), pt(ox, pm, qm), pt(ox, 0, qm), close: true, fill: c.blue-l, stroke: 1.1pt + c.blue)
    line((ox, 0), (ox, 1.3 * s), stroke: st)
    for (p, q) in ((pm, 0), (pm, qm), (0, qm)) { circle(pt(ox, p, q), radius: 0.06, fill: c.blue, stroke: none) }
    content((ox + 0.45 * s, 1.3 * s), anchor: "west", lab[#nm])
    for k in (-1, 1) {
      if k * s > xl0 * s - 0.01 and k < 0.96 or k == -1 {
        line((ox + k * s, -0.06), (ox + k * s, 0.06), stroke: st)
        content((ox + k * s, -0.13), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$ m])
      }
    }
    line((ox - 0.06, s), (ox + 0.06, s), stroke: st)
    if ox > 0 { content((ox - 0.12, s), anchor: "east", lab(size: 8pt, fill: c.sub)[1 m]) }
  }
  // S のかど
  content((-0.5 * s - 0.1, 0.5 * s - 0.02), anchor: "east", lab(size: 8pt, fill: c.blue)[$(0.50, -0.50)$])
  content((0.5 * s + 0.12, 0.5 * s - 0.05), anchor: "west", lab(size: 8pt, fill: c.blue)[$(0.50, 0.50)$])
  content((0.12, 1.0 * s + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$(1.0, 0)$])
  // S′ のかど
  content((6.9 - 1.0 * s + 0.02, 1.0 * s - 0.12), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$(1.0, -1.0)$])
  content((6.9 - 0.75 * s, 1.25 * s + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[$(1.25, -0.75)$])
  content((6.9 + 0.25 * s + 0.12, 0.25 * s - 0.04), anchor: "west", lab(size: 8pt, fill: c.blue)[$(0.25, 0.25)$])
  arr((2.95, 1.5), (3.75, 1.5), color: c.sub, w: 0.9pt)
})

#solution([3], level: "hyojun", title: [光の向きにそった座標], aim: [ローレンツ変換を、光の2つの向きの伸び縮みとして見ること。同じ倍率が、座標・波動方程式・振動数に現れるわけをつかむこと。], fuda: "29-3, 29-6, 29-7, 9-1", back: [第3節のローレンツ変換の行列、第6節の不変間隔、第7節のドップラー効果、第9巻第1節の固有値と固有ベクトル])[
  #plan[
    光の世界線は、どの系でも $45 degree$ の線です。そこで、光の2つの向きを新しい軸に選ぶと、ローレンツ変換は軸の向きを変えず、それぞれの軸の目盛りを伸び縮みさせるだけになるはずです。これは、行列の固有ベクトルを軸に選ぶことと同じです。

    (1) で倍率 $k$ と $1 \/ k$ が出たら、(2) の範囲、(3) の微分、(4) の波の山の数え方に、その倍率を1回ずつ使います。
  ]
  #solve[
    #strong[(1)]　ローレンツ変換 $c t' = gamma (c t - beta x)$、$x' = gamma (x - beta c t)$ の差と和をとります。
    $ p' = c t' - x' & = gamma (c t - beta x - x + beta c t) = gamma (1 + beta)(c t - x) = gamma (1 + beta) p \
    q' = c t' + x' & = gamma (c t - beta x + x - beta c t) = gamma (1 - beta)(c t + x) = gamma (1 - beta) q $
    $gamma = 1 \/ sqrt((1 - beta)(1 + beta))$ なので、係数は
    $ gamma (1 + beta) = sqrt((1 + beta) / (1 - beta)) = k, quad gamma (1 - beta) = sqrt((1 - beta) / (1 + beta)) = 1 / k $
    です。これで $p' = k p$、$q' = q \/ k$ が示せました。

    次に固有ベクトルです。$q = 0$ のできごと、たとえば $(c t, x) = (1, -1)$ では $p = 2$ です。変換すると $p' = 2 k$、$q' = 0$ で、これは $(c t', x') = (k, -k)$ のことです。向きが変わらず、$k$ 倍になりました。同じように、$p = 0$ の $(1, 1)$ は $1 \/ k$ 倍になります。
    $ Lambda mat(1; -1) = k mat(1; -1), quad Lambda mat(1; 1) = 1 / k mat(1; 1) $
    2つの向きは、左へ進む光と、右へ進む光の世界線の向きです。光の世界線の向きがどの系でも変わらないことが、「固有ベクトル」という形で現れています。
    #kotae[$gamma (1 plus.minus beta) = k^(plus.minus 1)$ から示せる。\ 固有ベクトル $(1, -1)$ の固有値は $k$、$(1, 1)$ の固有値は $1 \/ k$。]

    #strong[(2)]　$beta = 0.60$ では $k = sqrt(1.60 \/ 0.40) = 2.0$ です。$p' = 2.0 p$、$q' = 0.50 q$ なので、S′ での範囲は $0 <= p' <= 2.0$~m、$0 <= q' <= 0.50$~m です。$p$ と $q$ の定義を逆に解くと
    $ c t = (p + q) / 2, quad x = (q - p) / 2 $
    で、S′ でも同じ形です。これでかどの座標が出ます（単位は m、順に $(c t, x)$ と $(c t', x')$）。
    - $(p, q) = (0, 0)$：$(0, 0)$ が $(0, 0)$ に。
    - $(p, q) = (1.0, 0)$：$(0.50, -0.50)$ が $(1.0, -1.0)$ に。
    - $(p, q) = (1.0, 1.0)$：$(1.0, 0)$ が $(1.25, -0.75)$ に。
    - $(p, q) = (0, 1.0)$：$(0.50, 0.50)$ が $(0.25, 0.25)$ に。
    #zu([1], fig-pq, [できごとの範囲（青）。左の S では正方形、右の S′ では、左へ進む光の向きに2倍に伸び、右へ進む光の向きに半分に縮んだ長方形になる。かっこの中は $(c t, x)$ と $(c t', x')$（m）。])

    $p$ と $q$ の目盛りで測った面積は、S で $1.0 times 1.0 = 1.0 space "m"^2$、S′ で $2.0 times 0.50 = 1.0 space "m"^2$ です。一般にも、片方が $k$ 倍、もう片方が $1 \/ k$ 倍なので変わりません。行列で言えば、固有値の積、つまり $Lambda$ の行列式が1だということです。

    積も同じ理由で $p' q' = k p dot q \/ k = p q$ です。中身を展開すると
    $ p q = (c t - x)(c t + x) = (c t)^2 - x^2 = -Delta s^2 $
    で、原点とそのできごとの不変間隔の符号を変えたものです。
    #kotae[かどは図1のとおり。面積も積も、$k$ と $1 \/ k$ が打ち消し合って変わらない。\ $p q$ は、原点とのあいだの不変間隔の符号を変えた $-Delta s^2$。]

    #strong[(3)]　$partial p \/ partial x = -1$、$partial q \/ partial x = 1$、$partial p \/ partial t = c$、$partial q \/ partial t = c$ なので、多変数の連鎖律から
    $ (partial psi) / (partial x) = -(partial psi) / (partial p) + (partial psi) / (partial q), quad 1 / c (partial psi) / (partial t) = (partial psi) / (partial p) + (partial psi) / (partial q) $
    です。同じ規則をもう一度使います。偏微分の順序は入れかえてよいので、混ざった項は2つずつまとまります。
    $ (partial^2 psi) / (partial x^2) & = (partial^2 psi) / (partial p^2) - 2 (partial^2 psi) / (partial p thin partial q) + (partial^2 psi) / (partial q^2) \
    1 / c^2 (partial^2 psi) / (partial t^2) & = (partial^2 psi) / (partial p^2) + 2 (partial^2 psi) / (partial p thin partial q) + (partial^2 psi) / (partial q^2) $
    上から下を引くと、混ざった項だけが残ります。
    $ (partial^2 psi) / (partial x^2) - 1 / c^2 (partial^2 psi) / (partial t^2) = -4 (partial^2 psi) / (partial p thin partial q) $
    左辺が0なので、$partial^2 psi \/ (partial p thin partial q) = 0$ です。

    S′ では、$p' = k p$、$q' = q \/ k$ から $partial \/ partial p = k thin partial \/ partial p'$、$partial \/ partial q = (1 \/ k) partial \/ partial q'$ です。2つをかけると $k$ が消えるので
    $ (partial^2 psi) / (partial p thin partial q) = (partial^2 psi) / (partial p' thin partial q') $
    です。S で0なら、S′ でも0で、同じ形です。

    最後に解の形です。$partial \/ partial q (partial psi \/ partial p) = 0$ は、$partial psi \/ partial p$ が $q$ によらず、$p$ だけの関数であることを表します。これを $p$ で積分したものを $F(p)$ とします。積分するとき、$q$ だけの関数 $G(q)$ を足しても、$p$ で微分した値は変わりません。したがって $psi = F(p) + G(q)$ です。右へ進む波と、左へ進む波の重ね合わせになっています。
    #kotae[左辺は $-4 thin partial^2 psi \/ (partial p thin partial q)$ に等しい。S′ へ移ると $k$ と $1 \/ k$ が消えて同じ形。\ 解は $psi = F(p) + G(q)$。]

    #strong[(4)]　$p = p' \/ k$ を入れると、右へ進む光の波は $sin(2 pi (f \/ k) p' \/ c)$ です。S′ の決まった場所 $x' = 0$ では $p' = c t'$ なので、$sin(2 pi (f \/ k) t')$ となり、振動数は $f \/ k$ です。左へ進む光は、$q = k q'$ を入れると $sin(2 pi k f q' \/ c)$ となり、振動数は $k f$ です。$k = 2.0$ なら、それぞれ $0.50 f$ と $2.0 f$ です。

    波の山になるできごとは、どの系で見ても同じできごとです。S の時空図で、右へ進む光の山は、$p$ の間隔が $c \/ f$ の平行な線です。S′ では、$p$ の目盛りがすべて $k$ 倍に伸びるので、山の間隔も $k$ 倍の $k c \/ f$ になります。山の間隔が $k$ 倍なら、振動数は $1 \/ k$ 倍です。左へ進む光は $q$ の間隔が $1 \/ k$ 倍に縮むので、振動数が $k$ 倍です。色の変化は、目盛りの伸び縮みを、波の山で数えたものなのです。
    #kotae[右へ進む光は $f \/ k$（$0.50 f$）、左へ進む光は $k f$（$2.0 f$）。\ 山の間隔が、$p$、$q$ の目盛りと一緒に $k$ 倍、$1 \/ k$ 倍になるから。]
  ]
  #verify(
    unit: [$p$、$q$ は m、$k$ は単位のない数なので、$p'$、$q'$ も m です。$f p \/ c$ は (1/s)·m を m/s で割るので単位がなく、$sin$ の中に入れられます。],
    limit: [$beta -> 0$ で $k -> 1$ となり、長方形は正方形に、振動数は $f$ に戻ります。$beta -> 1$ では $k$ が限りなく大きくなり、長方形は細長くつぶれますが、面積は変わりません。],
    number: [(2) のかど $(c t, x) = (1.0, 0)$~m を、ローレンツ変換で直接うつします。$gamma = 1.25$ なので $c t' = 1.25$~m、$x' = -1.25 times 0.60 = -0.75$~m で、(2) の値と一致します。],
    other-label: [ドップラー効果との一致],
    other: [S′ は右へ動くので、右へ進む光の光源は、S′ から見て遠ざかります。倍率 $1 \/ k = sqrt((1 - beta) \/ (1 + beta))$ は、遠ざかる光源の式そのものです。左へ進む光の光源は近づくので、$k$ 倍です。],
  )
  #pitfall[
    #slip([右へ進む光の世界線 $(1, 1)$ の向きが $k$ 倍に伸びるとする], [右へ進む光の世界線の上で変わるのは $q$ で、$q$ は $1 \/ k$ 倍です。$k$ 倍になる $p$ は、この線の上では一定です。], [$(c t, x) = (1, 1)$~m を $beta = 0.60$ で変換すると、$c t' = 1.25 (1 - 0.60) = 0.50$~m です。])
    #slip([(3) で、2回目の微分を1つずつの2乗だけにし、混ざった項を落とす], [$(-a + b)^2$ の展開と同じで、$-2 a b$ にあたる項が要ります。], [差が $0 = 0$ になり、どんな関数でも解だという、おかしな結論になります。$psi = p q = (c t)^2 - x^2$ を入れると、左辺は $-2 - 2 = -4$ で、0ではありません。])
    #slip([(4) で $p' = k p$ をそのまま使い、右へ進む光の振動数を $k f$ とする], [波の式に入れるのは $p$ です。$p'$ で書き直すには、$p = p' \/ k$ と逆に解きます。], [光から逃げる S′ の人に、山が2倍も多く届くことになります。逃げれば、山は届きにくくなるはずです。])
  ]
  #further[
    ローレンツ変換を2回続けると、合わせた倍率は、2つの倍率の積になります。$beta = 0.60$ を2回なら4.0倍です。$k$ の式を $beta$ について解いた $beta = (k^2 - 1) \/ (k^2 + 1)$ に入れると、$15 \/ 17 approx 0.88$ となり、合成した速さが出ます。速度の合成が、かけ算に変わりました。$k = ee^phi$ と書くと、第3節の深追い注意のラピディティ $phi$ の足し算になります。
  ]
]
