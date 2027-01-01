#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：時間の対数の軸に、4つの物質の τ と、2つの振動の周期（1 s と 1 μs）を並べる。1けたを 0.68 cm で
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.68
  let X(e) = (e + 11) * u
  line((X(-10.8), 0), (X(6.8), 0), stroke: (paint: c.sub, thickness: 0.6pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((X(6.9), 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時間（s）])
  for e in range(-10, 7) { line((X(e), -0.05), (X(e), 0.05), stroke: (paint: c.sub, thickness: 0.5pt)) }
  for e in (-10, -8, -6, -4, -2, 0, 2, 4, 6) {
    content((X(e), -0.12), anchor: "north", lab(size: 8pt, fill: c.sub, if e == 0 { $1$ } else { $10^#e$ }))
  }
  for (e, t) in ((-9.752, [海水]), (-3.890, [純水]), (1.792, [窓ガラス]), (5.309, [ポリエチレン])) {
    circle((X(e), 0), radius: 0.09, fill: c.green, stroke: none)
    content((X(e), 0.18), anchor: "south", lab(size: 8.5pt, fill: c.green, t))
  }
  for (e, t) in ((-6, [周期 1 μs\ （1秒に100万回）]), (0, [周期 1 s\ （1秒に1回）])) {
    line((X(e), 0.08), (X(e), 1.05), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
    content((X(e), 1.12), anchor: "south", { set align(center); lab(size: 8pt, fill: c.orange, t) })
  }
})

#solution([8], level: "kihon", title: [導体か誘電体かは、見る時間で決まる], aim: [自由な電荷の保存・オームの法則・$op("div") bold(D) = rho_upright(f)$ の3つから、電荷が減る時間を導くこと。同じ物質でも、見る時間によって導体にも誘電体にもなることを数で確かめること。], fuda: "22-3, 22-8, 19-1", back: [第3節の $op("div") bold(D) = rho_upright(f)$、第8節の物質中のマクスウェル方程式、第19巻第1節のオームの法則の局所形])[
  #plan[知りたいのは $rho_upright(f)$ なので、保存の式の $op("div") bold(J)_upright(f)$ を、$rho_upright(f)$ だけで書くことを目ざします。$bold(J)_upright(f)$ を $bold(E)$ で、$bold(E)$ を $bold(D)$ で表せば、$op("div") bold(D) = rho_upright(f)$ が使えます。

  (3) と (4) は、同じ $tau$ を、振動の周期や角振動数と比べる問題です。]
  #solve[
    #strong[(1)]　$bold(J)_upright(f) = sigma bold(E)$ と $bold(E) = bold(D) \/ epsilon$ から、$bold(J)_upright(f) = (sigma \/ epsilon) bold(D)$ です。物質は一様なので、$sigma \/ epsilon$ は発散の外に出せます。$op("div") bold(D) = rho_upright(f)$ を使うと
    $ op("div") bold(J)_upright(f) = sigma / epsilon op("div") bold(D) = sigma / epsilon rho_upright(f) $
    です。これを保存の式に入れると、場所ごとに、時間だけの微分方程式になります。
    $ (partial rho_upright(f)) / (partial t) = -sigma / epsilon rho_upright(f), quad rho_upright(f) (t) = rho_upright(f) (0) upright(e)^(-t \/ tau), quad tau = epsilon / sigma $
    右の解は、時間で微分すると $-1 \/ tau$ 倍になるので、たしかに左の式を満たします。$t = tau$ で、はじめの $1 \/ upright(e)$（約37%）に減ります。

    電荷は保存するので、消えてなくなることはありません。電荷は自分のつくる電場に押されて、電流として外へ運ばれ、物質の表面にたまります。内部の密度が0になったあとも、表面の電荷は残ります。
    #kotae[$rho_upright(f) (t) = rho_upright(f) (0) upright(e)^(-t \/ tau)$、$tau = epsilon \/ sigma$。電荷は、物質の表面へ移る。]

    #strong[(2)]　$tau = epsilon_upright(r) epsilon_0 \/ sigma$ に値を入れます。たとえばポリエチレンでは
    $ tau = (2.3 times 8.85 times 10^(-12)) / (1.0 times 10^(-16)) approx 2.0 times 10^5 "s" $
    です。1日は $8.64 times 10^4$~s なので、約2.4日にあたります。ほかの物質も同じように計算します。
    #align(center, table(columns: 5, align: center, inset: (x: 8pt, y: 4.5pt), stroke: 0.5pt + c.sub,
      [], [ポリエチレン], [窓ガラス], [純水], [海水],
      [$tau$（s）], [$2.0 times 10^5$], [62], [$1.3 times 10^(-4)$], [$1.8 times 10^(-10)$],
    ))
    #kotae[ポリエチレン $2.0 times 10^5$~s（約2.4日）、窓ガラス 62 s、純水 $1.3 times 10^(-4)$~s、海水 $1.8 times 10^(-10)$~s。]

    #strong[(3)]　電場が1回振動する時間（周期）と、$tau$ を比べます（図1）。$tau$ が周期よりずっと短ければ、電荷は、電場が変わるのに遅れずに動いて、中の電場を打ち消せます。$tau$ が周期よりずっと長ければ、電荷がほとんど動かないうちに、電場の向きが変わってしまいます。
    #zu([1], fig-k08a, [4つの物質の $tau$（緑の点）と、2つの振動の周期（橙の破線）。横軸の1目盛りは10倍。破線より左の物質は導体のように、右の物質は誘電体のようにふるまう。])
    周期が 1 s のとき、純水と海水の $tau$ はずっと短く、窓ガラスとポリエチレンの $tau$ はずっと長くなります。周期が $1 times 10^(-6)$~s のとき、$tau$ がそれより短いのは海水だけです。純水の $tau$ は、周期の約130倍もあります。同じ純水が、速い振動では誘電体の側に移ります。
    #kotae[1秒に1回：導体の側は純水と海水、誘電体の側はポリエチレンと窓ガラス。\ 1秒に100万回：導体の側は海水だけ。純水は誘電体の側に移る。]

    #strong[(4)]　自由な電流の密度は $sigma E_0 cos omega t$ で、振幅は $sigma E_0$ です。$D = epsilon E_0 cos omega t$ を時間で微分すると $-epsilon omega E_0 sin omega t$ なので、$partial bold(D) \/ partial t$ の振幅は $epsilon omega E_0$ です。等しいとおくと $omega = sigma \/ epsilon = 1 \/ tau$ で、振動数は
    $ f = omega / (2 pi) = sigma / (2 pi epsilon) = 4.0 / (2 pi times 80 times 8.85 times 10^(-12)) approx 9.0 times 10^8 "Hz" $
    です。$partial bold(D) \/ partial t$ の振幅は $omega$ に比例するので、これより速い振動では $partial bold(D) \/ partial t$ のほうが大きくなります。電荷が流れて動く分より、分極と電場の変化の分が主になり、誘電体のふるまいに近づきます。
    #kotae[約 $9.0 times 10^8$~Hz。それより速い振動では、誘電体のようにふるまう。]
  ]
  #verify(
    unit: [$epsilon \/ sigma$ の単位は、C/(V·m) を A/(V·m) で割った C/A です。1 C は 1 A·s なので、秒になります。],
    limit: [$sigma -> 0$ では $tau -> infinity$ で、埋めこんだ電荷はいつまでも動かない、理想的な誘電体になります。$sigma$ がとても大きいと $tau -> 0$ で、内部の電荷がたちまち表面へ移る、導体のふるまいになります。],
    other: [物質を、面積 $A$、間隔 $d$ のコンデンサーに詰めます。静電容量は $C = epsilon A \/ d$、物質の抵抗は $R = d \/ (sigma A)$ です。ためた電荷が、物質を通って減る時間の目安は $R C = epsilon \/ sigma$ で、$A$ と $d$ が消えて、$tau$ と同じになります。],
  )
  #pitfall[
    #slip([$op("div") bold(E) = rho_upright(f) \/ epsilon_0$ として、$tau = epsilon_0 \/ sigma$ とする], [ガウスの法則の右辺には、分極電荷も入ります。自由な電荷だけで書けるのは $op("div") bold(D) = rho_upright(f)$ です。], [純水の $tau$ が80分の1の $1.6 times 10^(-6)$~s になります。(3) の周期 $1 times 10^(-6)$~s とほぼ同じで、どちらの側とも言えなくなります。上の $R C$ と比べると、静電容量の $epsilon_upright(r)$ 倍が抜けていることにも気づけます。])
    #slip([海水で2つの振幅が等しくなる振動数を、$sigma \/ epsilon approx 5.6 times 10^9$~Hz とする], [$sigma \/ epsilon$ は角振動数 $omega$ で、単位は rad/s です。振動数は、それを $2 pi$ で割ったものです。], [式に単位を書きそえると、Hz ではなく rad/s だとわかります。正しい答えの周期は $2 pi tau approx 1.1 times 10^(-9)$~s で、その逆数が $9.0 times 10^8$~Hz です。])
  ]
  #further[プラスチックの下敷きにたまった静電気がなかなか消えず、金属や、水でぬらしたものにはたまらないのも、$tau$ の違いです。ここでは $epsilon$ と $sigma$ を、場が変わる速さによらないとしました。実際の物質では、速い振動で値が変わります。速く振動する電場が導体のどこまで入れるかは、第24巻第7節「導体中の電磁波」で扱います。]
]
