#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 単位の途中で改行しないように、改行しない文字（U+2060）をはさむ
#let mev1 = [MeV#sym.wj$\/c$]

// 図1：相手の電子の運動量 q が光子の線に垂直なとき。角は大きくかいた（実際は片側 0.21°）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 2.6
  let d = 14deg
  let p1 = (r * calc.cos(d), r * calc.sin(d))
  let p2 = (-r * calc.cos(d), r * calc.sin(d))
  arc((0, 0), start: -14deg, stop: 194deg, radius: r, anchor: "origin", stroke: (paint: c.sub, thickness: 2.2pt))
  line((-r, 0), (r, 0), stroke: (paint: c.line, thickness: 0.7pt, dash: "dashed"))
  line(p1, p2, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
  arr((0, 0), p1, color: c.orange, w: 1.4pt, s: 0.55)
  arr((0, 0), p2, color: c.orange, w: 1.4pt, s: 0.55)
  arr((0, 0), (0, 1.55), color: c.purple, w: 1.2pt, s: 0.5)
  content((0.1, 1.45), anchor: "west", lab(size: 8.5pt, fill: c.purple)[$q$])
  arc((1.15, 0), start: 0deg, stop: 14deg, radius: 1.15, stroke: (paint: c.ink, thickness: 0.6pt))
  content((1.05, -0.08), anchor: "north", lab(size: 8pt)[$delta \/ 2$])
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  content((-0.08, -0.12), anchor: "north-east", lab(size: 8pt)[輪の中心])
  content((-1.15, r * calc.sin(d) + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue)[2点を結ぶ直線])
  content((r + 0.18, r * calc.sin(d)), anchor: "west", lab(size: 8pt, fill: c.orange)[光子をとらえた点])
  line((0, 0), (r * calc.cos(52deg), r * calc.sin(52deg)), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((r * 0.5 * calc.cos(52deg) + 0.12, r * 0.5 * calc.sin(52deg)), anchor: "west", lab(size: 8pt, fill: c.sub)[半径 $R$])
})

// 図2：時空図。検出器 A（x = −ℓ）と B（x = +ℓ）、出会いのできごと P（x = x0）、光の線は傾き ±1。ct の差は 2x0。x0 は大きくかいた
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let l = 2.4
  let x0 = 0.7
  let y0 = 0.45
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.6pt, dash: "dotted")
  line((-3.0, 0), (3.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((0, -0.15), (0, 4.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0, 4.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$c t$])
  line((-l, 0), (-l, 3.9), stroke: (paint: c.blue, thickness: 1.3pt))
  line((l, 0), (l, 3.9), stroke: (paint: c.blue, thickness: 1.3pt))
  content((-l, -0.12), anchor: "north", lab(size: 8pt, fill: c.blue)[A（$x = -ell$）])
  content((l, -0.12), anchor: "north", lab(size: 8pt, fill: c.blue)[B（$x = ell$）])
  let ya = y0 + l + x0
  let yb = y0 + l - x0
  arr((x0, y0), (-l, ya), color: c.orange, w: 1.4pt, s: 0.5)
  arr((x0, y0), (l, yb), color: c.orange, w: 1.4pt, s: 0.5)
  circle((x0, y0), radius: 0.07, fill: c.red, stroke: none)
  content((x0 + 0.12, y0 - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.red)[出会い])
  line((x0, y0), (x0, 0), stroke: dot)
  content((x0, -0.12), anchor: "north", lab(size: 8pt)[$x_0$])
  line((-l, ya), (l + 0.55, ya), stroke: dot)
  line((l, yb), (l + 0.55, yb), stroke: dot)
  line((l + 0.45, yb), (l + 0.45, ya), stroke: (paint: c.ink, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((l + 0.55, (ya + yb) / 2), anchor: "west", lab(size: 8pt)[$c Delta t = 2 x_0$])
})

#solution([1], level: "sogo", title: [体の中を、ガンマ線で見る], aim: [加速、減速、反応、散乱、時刻の測定という別々の場面を、4元運動量の保存とエネルギー運動量関係で1つにつなぎ、どの量が保たれ、どの量が変わるかを見分けること。], fuda: "30", back: [第3節のエネルギー運動量関係と静止エネルギー、第5節の運動方程式と磁場の中の円運動、第4節の4元運動量保存と不変質量、第6節の光子の4元運動量とコンプトン散乱])[
  #plan[
    どの小問でも、粒子のエネルギーと運動量を、4元運動量としてひとまとめに扱います。1つの粒子ならエネルギー運動量関係、光子なら $E = p c$、反応なら前と後の4元運動量の和が等しいことを使います。

    (3) で、いちばん理想的な場合（どちらも止まっている）を調べます。そのあとで、相手が動く (4)、途中で曲げられる (5)、時刻の差がある (6)、陽電子が動く (7) と、理想からのずれを1つずつ調べます。(8) で全体を数えます。
  ]
  #solve[
    #strong[(1)]　運動エネルギーを $K$ とすると、$E = K + m_p c^2$ です。エネルギー運動量関係から
    $ (p c)^2 = E^2 - (m_p c^2)^2 = K^2 + 2 K m_p c^2 $
    です。$K = 11$~MeV、$m_p c^2 = 938.3$~MeV を入れると、$p c = sqrt(121 + 20643) = 144$~MeV で、$p = 144$~#mev1 です。

    磁場の中の円運動の半径は $r = p \/ (e B)$ です。分子と分母に $c$ をかけます。$p c$ を eV から J に直すときの $e$ が、分母の $e$ と約分で消えるので、次のように計算できます。
    $ r = (p c) / (e B c) = (1.44 times 10^8 "V") / (2.0 "T" times 3.0 times 10^8 "m/s") = 0.24 "m" $

    #strong[磁場を2倍にしたとき]　$p = e B r$ なので、同じ半径なら運動量も2倍で、$p c = 288$~MeV です。エネルギー運動量関係から、運動エネルギーは
    $ K = sqrt(288^2 + 938.3^2) "MeV" - 938.3 "MeV" = 981.5 "MeV" - 938.3 "MeV" approx 43 "MeV" $
    で、4倍の 44~MeV より少し小さくなります。わけは、はじめの式 $(p c)^2 = K (K + 2 m_p c^2)$ を書きかえるとわかります。
    $ K = (p c)^2 / (2 m_p c^2 + K) $
    $p$ が2倍になると分子は4倍ですが、分母も、$K$ が増えた分だけ大きくなります。ニュートン力学の $K = p^2 \/ (2 m_p)$ は、分母の $K$ を無視した式なので、ちょうど4倍になります。

    #kotae[$p c = sqrt(K^2 + 2 K m_p c^2) = 144$~MeV。半径 0.24~m。\ 磁場が2倍なら約 43~MeV。$K = (p c)^2 \/ (2 m_p c^2 + K)$ の分母も大きくなるので、4倍の 44~MeV より小さい。]

    #strong[(2)]　運動エネルギー $(gamma_u - 1) m c^2$ が $m c^2$ と同じ 511~keV なので、$gamma_u = 2$ です。
    $ u / c = sqrt(1 - 1 / gamma_u^2) = sqrt(3) / 2 = 0.866 $
    で、速さは $0.87 c$ です。

    力の大きさ $F$ は、1~mm あたりに失うエネルギーなので、0.20~MeV/mm です。止まるまでの距離は、運動エネルギーをすべて失うまでの長さです。
    $ K / F = (0.511 "MeV") / (0.20 "MeV/mm") = 2.6 "mm" $

    時間は、運動量から求めます。運動方程式 $dif p \/ upright(d) t = -F$ から、運動量は一定の割合で減ります。はじめの運動量は $p = gamma_u m u = sqrt(3) m c$ で、$p c = 0.885$~MeV です。
    $ p / F = (p c) / (c F) = (0.885 "MeV") / (3.0 times 10^8 "m/s" times 0.20 "MeV/mm") = (4.43 times 10^(-3) "m") / (3.0 times 10^8 "m/s") = 1.5 times 10^(-11) "s" $

    距離はエネルギーで、時間は運動量で決まります。実際の陽電子は曲がりながら止まるので、薬の場所から離れる距離は、これより短くなります。

    #kotae[$gamma_u = 2$ から $u = (sqrt(3) \/ 2) c = 0.87 c$。距離 2.6~mm、時間 $1.5 times 10^(-11)$~s。]

    #strong[(3)]　出会う前の4元運動量の和は $(2 m c, bold(0))$ です。保存則から、出てくる光子の全エネルギーは $2 m c^2 = 1022$~keV、運動量の和は0です。

    #strong[光子1つ]　光子の運動量の大きさは $E \/ c$ なので、エネルギーが0でなければ、運動量も0になりません。運動量の和が0という条件を満たせないので、光子1つだけにはなれません。

    #strong[光子2つ]　運動量の和が0なので、2つの運動量は、反対の向きで同じ大きさです。$E = p c$ から、エネルギーも等しくなります。和が $2 m c^2$ なので、1つは $m c^2 = 511$~keV です。

    #strong[光子3つ]　エネルギーを $E_1$、$E_2$、$E_3$、運動量を $bold(p)_1$、$bold(p)_2$、$bold(p)_3$ とします。$bold(p)_1 = -(bold(p)_2 + bold(p)_3)$ で、2つのベクトルの和の大きさは、大きさの和をこえないので
    $ E_1 = c abs(bold(p)_2 + bold(p)_3) <= c abs(bold(p)_2) + c abs(bold(p)_3) = E_2 + E_3 = 2 m c^2 - E_1 $
    です。$2 E_1 <= 2 m c^2$ から、$E_1 <= m c^2 = 511$~keV です。どの光子を1番にしても同じです。

    #kotae[運動量の和が0なので、光子1つにはなれない。2つなら、同じ大きさで反対の向き、511~keV ずつ。3つなら、$E_1 <= E_2 + E_3$ から、どれも 511~keV 以下。]

    #strong[(4)]　#strong[電子の運動量]　(1) と同じ式で、$K = 13.6$~eV は $m c^2$ よりずっと小さいので、$K^2$ の項は無視できます。
    $ q c = sqrt(2 K m c^2) = sqrt(2 times 13.6 times 511 times 10^3) "eV" = 3.73 times 10^3 "eV" $

    #strong[垂直なとき]　全エネルギーは $2 m c^2$、運動量の和は $q$ です。2つの光子は、$q$ の向きについて左右対称に出るので、エネルギーは同じ $m c^2$ で、$q$ に平行な成分を $q \/ 2$ ずつもちます。一直線からのずれを $delta$ とすると、1つの光子は $delta \/ 2$ だけ傾いているので（図1）
    $ sin delta / 2 = (q \/ 2) / (m c) = (q c) / (2 m c^2) $
    です。角が小さいので $sin (delta \/ 2) approx delta \/ 2$ として
    $ delta = (q c) / (m c^2) = 3.73 / 511 = 7.3 times 10^(-3) "rad" $
    です（約 $0.42 degree$）。輪の半径を $R$ とすると、光子をとらえた2点は、中心を通る線から、どちらも同じ側へ $R sin (delta \/ 2)$ だけずれています。2点を結ぶ直線のずれは
    $ R delta / 2 = 0.40 "m" times 3.65 times 10^(-3) = 1.5 times 10^(-3) "m" $
    で、1.5~mm です。

    #zu([1], fig1, [相手の電子の運動量 $q$ が、光子の進む向きに垂直なとき。2つの光子は、どちらも $q$ の側へ $delta \/ 2$ だけ傾き、とらえた2点を結ぶ直線は、輪の中心を通らない。輪は上の半分だけを、角は大きくかいてある。])

    #strong[平行なとき]　$q$ と同じ向きに出る光子を1、反対の向きに出る光子を2とします。$E_1 + E_2 = 2 m c^2$ と、運動量の保存 $E_1 \/ c - E_2 \/ c = q$ から
    $ E_1 = m c^2 + (q c) / 2, quad E_2 = m c^2 - (q c) / 2 $
    で、ずれは $3.73 \/ 2 = 1.9$~keV です。

    #kotae[$q c = sqrt(2 K m c^2) = 3.73$~keV。垂直なら、一直線から $7.3 times 10^(-3)$~rad ずれ、直線は中心から 1.5~mm ずれる。平行なら、エネルギーが $plus.minus 1.9$~keV ずれる。]

    #strong[(5)]　エネルギー $E$ の光子が、止まった電子に当たって角 $theta$ だけ向きを変えると、エネルギーは $E'$ になります。コンプトン散乱の式を、エネルギーで書くと
    $ 1 / E' - 1 / E = (1 - cos theta) / (m c^2) $
    です（体の中の電子の動きは、511~keV に比べて小さいので無視します）。$E = m c^2$ なので、右辺に $1 \/ E = 1 \/ (m c^2)$ を足して逆数をとると
    $ E' = (m c^2) / (2 - cos theta) = 511 / (2 - cos theta) "keV" $
    です。$theta$ が大きいほど、$E'$ は小さくなります。$E' = 450$~keV になるのは
    $ cos theta = 2 - 511 / 450 = 0.864 $
    のときです。$cos 30 degree = sqrt(3) \/ 2 = 0.866$ とほぼ同じなので、約 $30 degree$ です。

    #kotae[$E' = 511 \/ (2 - cos theta)$~keV。450~keV 以上だけを数えると、約 $30 degree$ より大きく曲がった光子を捨てられる。]

    #strong[(6)]　光子をとらえた2点を A、B とし、線分にそって $x$ 軸をとります。まん中を原点とし、A を $x = -ell$、B を $x = ell$、出会った場所を $x = x_0$ とします。時空図で、検出器の世界線は縦の直線、光の世界線は傾き $1$ と $-1$ の直線です（図2）。

    出会った時刻を $t_0$ とすると、A までの距離は $ell + x_0$、B までの距離は $ell - x_0$ なので、届く時刻は
    $ c t_upright(A) = c t_0 + ell + x_0, quad c t_upright(B) = c t_0 + ell - x_0 $
    です。引き算をすると、$t_0$ と $ell$ が消えます。
    $ x_0 = (c (t_upright(A) - t_upright(B))) / 2 = (3.0 times 10^8 times 0.20 times 10^(-9)) / 2 "m" = 0.030 "m" $
    出会った時刻がわからなくても、差だけから場所が決まります。$x_0 > 0$ なら B に近く、B に先に届きます。

    #zu([2], fig2, [線分にそった時空図。出会いのできごとから、光の世界線が傾き $plus.minus 1$ で出て、検出器 A、B の世界線（青）に届く。縦軸で測った差 $c Delta t$ は、ずれ $x_0$ の2倍になる。ずれは大きくかいてある。])

    #kotae[先に光子が届いた側へ、3.0~cm 離れている（図2）。]

    #strong[(7)]　#strong[不変質量]　陽電子は $gamma_u = 2$ なので、エネルギーは $2 m c^2$、運動量は (2) から $sqrt(3) m c$ です。止まった電子を合わせると、全エネルギーは $3 m c^2$、運動量の和は $sqrt(3) m c$ です。不変質量を $M$ とすると
    $ M^2 c^4 = (3 m c^2)^2 - (sqrt(3) m c^2)^2 = 6 m^2 c^4 $
    で、$M = sqrt(6) m$ です。

    #strong[光子のエネルギー]　前へ出る光子を1、後ろへ出る光子を2とします。エネルギーと運動量の保存は
    $ E_1 + E_2 = 3 m c^2, quad E_1 - E_2 = sqrt(3) m c^2 $
    です。和と差を2で割ると
    $ E_1 = (3 + sqrt(3)) / 2 m c^2 = 1209 "keV", quad E_2 = (3 - sqrt(3)) / 2 m c^2 = 324 "keV" $
    です。$E_2$ は 450~keV より小さいので、後ろの光子は数えられず、組としては残りません。

    #kotae[全エネルギー $3 m c^2$、運動量 $sqrt(3) m c$ から $M = sqrt(6) m$。前が 1209~keV、後ろが 324~keV。後ろの光子が 450~keV に届かないので、組として数えられない。]

    #strong[(8)]　なくなった質量は、1組について $2 m$ です。
    $ 2 times 9.11 times 10^(-31) times 1.0 times 10^12 "kg" = 1.8 times 10^(-18) "kg" $
    光子のエネルギーの合計は、1組について 1022~keV なので
    $ 1.022 times 10^6 times 1.60 times 10^(-19) times 1.0 times 10^12 "J" = 0.16 "J" $
    です。1組について、出会う前と後を比べると、次の表になります。
    #align(center, table(columns: 4, align: center + horizon, inset: (x: 9pt, y: 4.5pt), stroke: 0.5pt + c.line,
      [], [前（陽電子と電子）], [後（光子2つ）], [],
      [全エネルギー], [$2 m c^2$], [$2 m c^2$], [変わらない],
      [運動量の和], [$bold(0)$], [$bold(0)$], [変わらない],
      [不変質量], [$2 m$], [$2 m$], [変わらない],
      [質量の和], [$2 m$], [$0$], [変わる],
      [運動エネルギーの和], [$0$], [$2 m c^2$], [変わる],
    ))
    光子の静止エネルギーは0なので、光子のエネルギーは、すべて運動エネルギーと数えます。1つずつの質量は0でも、2つを合わせた集まりの不変質量は $2 m$ です。保存するのは4元運動量の和と、そこから決まる不変質量で、質量の和ではありません。

    #kotae[質量 $1.8 times 10^(-18)$~kg がなくなり、光は合計 0.16~J。全エネルギー、運動量の和、不変質量は変わらず、質量の和（$2 m$ から0）と、運動エネルギーの和（0から $2 m c^2$）は変わる。]
  ]
  #verify(
    unit: [(1) の $p c \/ (e B c)$ は V ÷ (T·m/s) で、T·m²/s $=$ V なので m になります。(2) の $K \/ F$ は MeV ÷ (MeV/mm) $=$ mm、$p \/ F$ は mm $div$ (m/s) の形で、時間です。],
    limit: [(4) で $q = 0$、(7) で陽電子の速さが0（全エネルギー $2 m c^2$、運動量0）とすると、どちらも (3) の、反対の向きに 511~keV ずつに戻ります。(5) で $theta = 0$ なら $E' = 511$~keV で、曲がらない光子はエネルギーを失いません。],
    number: [(7) の2つの光子は、反対の向きに進みます。光子2つの不変質量の式 $M^2 c^4 = 2 E_1 E_2 (1 - cos psi)$ で $psi = 180 degree$ とすると、$M c^2 = 2 sqrt(1209 times 324) = 1252$~keV です。$sqrt(6) times 511 = 1252$~keV と一致します。],
  )
  #pitfall[
    #slip([(2) で、はじめの速さ $0.87 c$ のまま進むとして、時間を求める], [速さは減っていきます。一定の割合で減るのは、速さではなく運動量です。], [$9.8 times 10^(-12)$~s になり、$p \/ F$ の約 $2 \/ 3$ です。止まるまでの平均の速さが、はじめの速さと同じになってしまうことで気づけます。])
    #slip([(4) で、直線のずれを $R delta$ とする], [一直線からのずれ $delta$ は、2つの光子の傾きの合計です。1つの傾きは $delta \/ 2$ です。], [2.9~mm になります。図1で、とらえた点の高さが $R sin (delta \/ 2)$ であることから気づけます。])
    #slip([(6) で、$c Delta t$ をそのまま、まん中からの距離とする], [場所が $x_0$ だけずれると、一方の道のりは $x_0$ だけのび、もう一方は $x_0$ だけ縮みます。], [6.0~cm になります。出会った場所が A の上（$x_0 = -ell$）なら、道のりの差は $2 ell$ になるはずだ、と端で確かめると気づけます。])
  ]
  #further[
    陽電子のように、質量が同じで電荷が逆の粒子が、なぜあるのかは、第50巻第7節「反粒子」で扱います。(6) の時刻の差を、もっと細かく測れるようになれば、線分の上の場所も、それに比例して細かく決まります。
  ]
]
