#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：円電流の磁場（左）と、磁束の輪のベクトルポテンシャル（右）。斜めから見た図
#let fig-ring(core, coreCol, ringLab, axCol, axLab, tube) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b) = (1.2, 0.36)
  let ell(t) = (a * calc.cos(t), b * calc.sin(t))
  // 奥の半分 → 軸 → 手前の半分
  let w = if tube { 6pt } else { 1.6pt }
  let arc-line(t0, t1) = {
    if tube { curve(ell, t0, t1, stroke: (paint: coreCol, thickness: w + 1.2pt)); curve(ell, t0, t1, stroke: (paint: c.green-l, thickness: w)) } else { curve(ell, t0, t1, stroke: (paint: coreCol, thickness: w)) }
  }
  arc-line(0deg, 180deg)
  line((0, -1.15), (0, 1.6), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.05, 1.62), anchor: "south", lab(size: 8pt, fill: c.sub)[$z$])
  for (z0, L) in ((-0.9, 0.42), (-0.05, 0.62), (0.85, 0.42)) {
    arr((0, z0), (0, z0 + L), color: axCol, w: 1.5pt)
  }
  arc-line(180deg, 360deg)
  arr(ell(262deg), ell(285deg), color: coreCol, w: 1.2pt)
  content((0.55, -b - 0.12), anchor: "north-west", lab(fill: coreCol)[#ringLab])
  content((0.1, 1.15), anchor: "west", lab(fill: axCol)[#axLab])
})

#solution([9], level: "hyojun", title: [磁束の輪がつくるベクトルポテンシャル], aim: [同じ形の式を満たす2組の量を見つけ、一方の答えをもう一方の答えとして使い回すこと。磁場が0の場所にもベクトルポテンシャルがあり、その積分が磁束を表すことを確かめること。], fuda: "19-5, 19-8, 19-9", back: [第5節の円電流の磁場、第8節のトロイダルコイル、第9節のベクトルポテンシャル（$op("rot") bold(A) = bold(B)$、$op("div") bold(A) = 0$）と「磁束は $bold(A)$ の循環」])[
  #plan[
    「同じ式には、同じ答え」という考えで進みます。$bold(B)$ の源は $mu_0 bold(J)$、$bold(A)$ の源は $bold(B)$ で、源と場の関係はまったく同じ形です。だから、源の#strong[形]が同じなら、場の形も同じになります。

    細い導線は「細いところにまとまった電流」、細いソレノイドやトロイダルコイルの芯は「細いところにまとまった磁束」です。形の同じものどうしを探して、答えを写します。
  ]
  #solve[
    #strong[(1)]　2組の式を、上下に並べます。
    $ op("rot") bold(B) = mu_0 bold(J), & quad op("div") bold(B) = 0 \
      op("rot") bold(A) = bold(B) thick, & quad op("div") bold(A) = 0 $
    上の式で $bold(B)$ を $bold(A)$ に、$mu_0 bold(J)$ を $bold(B)$ に置きかえると、下の式になります。面を通る量で言えば、$mu_0 bold(J)$ の流束 $mu_0 I$ が、$bold(B)$ の流束、つまり磁束 $Phi$ に置きかわります。場は発散と回転でただ1つに決まるので、源が同じ形に分布していれば、答えも同じ形です。

    細くて長いソレノイドの磁場は、$z$ 軸のまわりの細い円柱の中だけにあり、$+z$ の向きです。これは、$z$ 軸にそった太さのある直線の導線の中の電流と、同じ形の分布です。導線の外の磁場 $mu_0 I \/ (2 pi s) bold(e)_phi$ で、$mu_0 I$ を $Phi$ に置きかえると
    $ bold(A) = Phi / (2 pi s) bold(e)_phi $
    です。軸を囲む半径 $s$ の円で循環をとると、$2 pi s times Phi \/ (2 pi s) = Phi$ で、中の磁束に等しくなっています。無限に長いものは遠くで0になりませんが、とても長いものの極限と考えます。
    #kotae[$bold(B) -> bold(A)$、$mu_0 bold(J) -> bold(B)$、$mu_0 I -> Phi$ と読みかえる。\ ソレノイドの外では $A_phi = Phi \/ (2 pi s)$。]

    #strong[(2)]　芯の中の磁場は、アンペールの法則で求めます。芯の中心の円（半径 $R$）を縁とする円板を、$N$ 本の巻き線が同じ向きに通るので、$2 pi R B = mu_0 N I$ です。芯は細いので、断面のどこでも、磁場はこの値とみなせます。
    $ B = (mu_0 N I) / (2 pi R), quad Phi = B S = (mu_0 N I S) / (2 pi R) $

    芯の外には磁場がないので、軸の上では $bold(B) = bold(0)$ です。

    ベクトルポテンシャルの源は、芯の中の磁場です。細い芯の中だけを、半径 $R$ の円にそって1周する磁束 $Phi$ は、半径 $R$ の円い導線を1周する電流と、同じ形をしています（図1）。円電流の軸の上の磁場で、$mu_0 I$ を $Phi$ に置きかえると、答えになります。
    $ A_z = (Phi R^2) / (2 (R^2 + z^2)^(3\/2)) $
    向きは、磁束の回る向き $bold(e)_phi$ と右手の関係にある $+z$ の向きです。
    #kotae[$Phi = mu_0 N I S \/ (2 pi R)$。軸の上では $bold(B) = bold(0)$ なのに、$A_z = Phi R^2 \/ (2 (R^2 + z^2)^(3\/2))$ で、0ではない。]

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 20mm, row-gutter: 5pt, align: center + bottom,
        fig-ring("wire", c.orange, [$I$], c.green, [$bold(B)$], false), fig-ring("tube", c.green, [$Phi$], c.blue, [$bold(A)$], true),
        [(a) 円電流がつくる磁場], [(b) 磁束の輪がつくる $bold(A)$],
      )
    }, [(a) 円い導線を回る電流 $I$（橙）が、軸の上に磁場（緑）をつくる。(b) 細い芯の中を回る磁束 $Phi$（緑）が、軸の上にベクトルポテンシャル（青）をつくる。式の形が同じなので、軸の上の値の変わり方も同じになる。])

    #strong[(3)]　与えられた積分を使います。
    $ integral_(-infinity)^infinity A_z dif z = (Phi R^2) / 2 times 2 / R^2 = Phi $

    この積分は、軸にそって端から端まで進む道の、$bold(A)$ の線積分です。そこで、軸の長い一部分と、その両端を結ぶ大きな半円で、閉じた道をつくります。半円の半径を $L$ とすると、遠くの $bold(A)$ は、円電流の遠くの磁場と同じく $1 \/ L^3$ に比例して小さくなり、半円の長さは $pi L$ です。半円の部分の線積分は $1 \/ L^2$ に比例して、$L -> infinity$ で0になります。残るのは軸の部分だけです。

    一方、$bold(A)$ の循環は、道を縁とする面を通る磁束に等しくなります。軸と半円で囲まれた平らな面は、芯をちょうど1回横切るので、通る磁束は $Phi$ です。道の上に磁場がなくても、道が磁束を囲んでいれば、循環は0になりません。
    #kotae[積分は $Phi$ になる。軸と遠くの半円でできた道が、芯の磁束 $Phi$ を1回囲んでいて、$bold(A)$ の循環が囲んだ磁束に等しいから。]

    #strong[(4)]　$mu_0 \/ (2 pi) = 2.0 times 10^(-7) space "N/A"^2$、$S = 1.0 times 10^(-4) space "m"^2$ を使います。中心では、(2) の式で $z = 0$ として $A_z = Phi \/ (2 R)$ です。
    $ B & = 2.0 times 10^(-7) times 1000 / 0.10 = 2.0 times 10^(-3) "T" \
      Phi & = 2.0 times 10^(-3) times 1.0 times 10^(-4) = 2.0 times 10^(-7) "T" dot "m"^2 \
      A_z & = (2.0 times 10^(-7)) / (2 times 0.10) = 1.0 times 10^(-6) "T" dot "m" $
    #kotae[芯の中の磁場 $2.0 times 10^(-3)$~T、磁束 $2.0 times 10^(-7)$~T·m²、中心の $A_z = 1.0 times 10^(-6)$~T·m。]
  ]
  #verify(
    unit: [$Phi R^2 \/ (R^2 + z^2)^(3\/2)$ の単位は、T·m² を m で割った T·m で、ベクトルポテンシャルの単位と合います。$mu_0 I$ の単位は T·m、$Phi$ の単位は T·m² なので、読みかえた答えは、磁場よりも m が1つ多い単位になります。],
    limit: [遠く（$abs(z) >> R$）では $A_z approx Phi R^2 \/ (2 abs(z)^3)$ で、距離の3乗に反比例します。円電流の遠くの磁場と同じ弱まり方です。(3) で遠くの半円を無視できたのは、このためです。],
    number: [$z = R$ では、$A_z$ は中心の値の $1 \/ (2 sqrt(2)) approx 0.35$ 倍です。円電流の磁場も、$z = R$ で中心の0.35倍なので、同じ減り方です。],
  )
  #pitfall[
    #slip([軸の上では $bold(B) = bold(0)$ だから、$bold(A)$ も0だとする], [$bold(B) = bold(0)$ からわかるのは、そこで $bold(A)$ の回転が0ということだけです。], [軸の上で $A_z = 0$ なら、(3) の循環が0になります。道が囲む磁束 $Phi$ と合いません。])
    #slip([(2) で、巻き線の電流を円電流とみて $mu_0 N I R^2 \/ (2 (R^2 + z^2)^(3\/2))$ とする], [巻き線の電流は、芯の細い断面のまわりを回っていて、$z$ 軸のまわりは回っていません。$z$ 軸のまわりを回るのは、芯の中の磁場です。], [単位が T になり、T·m と合いません。])
    #slip([読みかえで、$I$ をそのまま $Phi$ にする], [源どうしの対応は $mu_0 bold(J) -> bold(B)$ なので、$mu_0$ も一緒に置きかわります。], [$mu_0 Phi$ が残り、(4) の中心の値が $1.3 times 10^(-12)$ になります。軸を囲む循環が $Phi$ と合わないことからも、気づけます。])
  ]
  #further[
    磁場のない軸の上のベクトルポテンシャルは、計算の道具にすぎないようにも見えます。けれども、コイルの電流を変えて磁束を変えると、軸の上に電場が現れます。その大きさは $bold(A)$ の時間変化で決まります（第21巻第6節「ポテンシャルで書く」）。電流を一定に保っていても、量子力学では、磁場のない場所を通る電子に $bold(A)$ が影響することが知られています。
  ]
]
