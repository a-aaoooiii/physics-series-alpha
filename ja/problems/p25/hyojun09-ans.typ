#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：曲がり角（b = 2a）と、w = Log z での像の長方形（幅 ln2、高さ π/2）。電流の道すじは、流れる量が等しくなるように引いた
#let fig-map = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, b) = (1.3, 2.6)
  let pts = range(31).map(i => (b * calc.cos(90deg * i / 30), b * calc.sin(90deg * i / 30))) + range(31).map(i => (a * calc.cos(90deg - 90deg * i / 30), a * calc.sin(90deg - 90deg * i / 30)))
  line(..pts, close: true, fill: c.gray-l, stroke: none)
  for k in range(1, 4) {
    let r = a * calc.pow(2, k / 4)
    arc((0, 0), start: 0deg, stop: 90deg, radius: r, anchor: "origin", stroke: (paint: c.orange, thickness: 0.9pt))
    let q = 48deg
    arr((r * calc.cos(q), r * calc.sin(q)), (r * calc.cos(q + 5deg), r * calc.sin(q + 5deg)), color: c.orange, w: 0.9pt, s: 0.45)
  }
  let bl = (paint: c.blue, thickness: 1.1pt, dash: "dashed")
  arc((0, 0), start: 0deg, stop: 90deg, radius: a, anchor: "origin", stroke: bl)
  arc((0, 0), start: 0deg, stop: 90deg, radius: b, anchor: "origin", stroke: bl)
  line((a, 0), (b, 0), stroke: (paint: c.red, thickness: 3pt))
  line((0, a), (0, b), stroke: (paint: c.red, thickness: 3pt))
  content((a, -0.12), anchor: "north", lab(size: 8.5pt)[$a$])
  content((b, -0.12), anchor: "north", lab(size: 8.5pt)[$2 a$])
  content((1.3, -0.6), anchor: "north", lab(size: 8.5pt)[(a) $z$ 平面])
  arr((3.2, 1.3), (4.4, 1.3), color: c.sub, w: 0.9pt)
  content((3.8, 1.42), anchor: "south", lab(size: 8.5pt)[$w = op("Log") z$])
  group({
    translate((5.6, 0))
    let s = 1.6
    let (wd, ht) = (calc.ln(2) * s, calc.pi / 2 * s)
    rect((0, 0), (wd, ht), fill: c.gray-l, stroke: none)
    for k in range(1, 4) {
      line((wd * k / 4, 0), (wd * k / 4, ht), stroke: (paint: c.orange, thickness: 0.9pt))
      arr((wd * k / 4, ht * 0.5), (wd * k / 4, ht * 0.56), color: c.orange, w: 0.9pt, s: 0.45)
    }
    line((0, 0), (0, ht), stroke: bl)
    line((wd, 0), (wd, ht), stroke: bl)
    line((0, 0), (wd, 0), stroke: (paint: c.red, thickness: 3pt))
    line((0, ht), (wd, ht), stroke: (paint: c.red, thickness: 3pt))
    content((wd / 2, -0.12), anchor: "north", lab(size: 8.5pt)[幅 $ln 2$])
    content((wd + 0.12, ht / 2), anchor: "west", lab(size: 8.5pt)[長さ $pi \/ 2$])
    content((wd / 2, -0.6), anchor: "north", lab(size: 8.5pt)[(b) $w$ 平面])
  })
})

#solution([9], level: "hyojun", title: [薄い膜の抵抗を、正方形の数で数える], aim: [複素ポテンシャルの実部と虚部の差の比として抵抗を読むこと。その比が等角写像で変わらないことを使い、曲がった膜を長方形に直して数えること。], fuda: "25-4, 25-5, 25-13", back: [第4節の流れ関数と流束、第5節の対数関数の主値、第13節の等角写像で問題を解く手順])[
  #plan[
    抵抗は、「電極のあいだの $V$ の差」を「流れる電流」で割ったものです。電流は、2本の電流の道すじのあいだを通る電場の流束から決まり、それは $W$ の差です。だから抵抗は、$V$ の差と $W$ の差の比になります。

    等角写像では、$V$ と $W$ の値をそのまま運べます。曲がった膜を長方形に写してしまえば、抵抗は「長さ÷幅」、つまり、電流の向きに並ぶ正方形の数で数えられます。
  ]
  #solve[
    #strong[(1)]　1辺 $ell$ の正方形では、電場は一様で、大きさは $V_0 \/ ell$（$V_0$ は電極のあいだの $V$ の差）です。電流は、電流密度に断面積 $ell d$ をかけて $I = sigma (V_0 \/ ell) ell d = sigma d V_0$ なので
    $ R_1 = V_0 / I = 1 / (sigma d) $
    です。電流の通る長さも、断面の幅も $ell$ に比例するので、$ell$ が約分されて消えました。

    一般の形では、まず、縁の上で $W$ がどうなるかを見ます。絶縁の縁は、電流が横切らないので、それ自身が電流の道すじです。だから、1つの絶縁の縁の上で $W$ は一定です。

    次に、一方の絶縁の縁からもう一方へ、膜を横切る線を引き、そこを通る電流を求めます。$upright(d) Phi \/ upright(d) z$ の実部と虚部から、$partial W \/ partial x = E_y$、$partial W \/ partial y = -E_x$ です。線の小さな部分 $(dif x, dif y)$ に沿った $W$ の変化は
    $ dif W = E_y dif x - E_x dif y = -(E_x dif y - E_y dif x) $
    で、かっこの中は、その部分を右側へ横切る電場の流束（奥行き1あたり）です。端から端まで足すと、流束の大きさは $|Delta W|$ です。電流密度は電場の $sigma$ 倍で、膜の厚さは $d$ なので、電流は $I = sigma d abs(Delta W)$ です。$R_1 = 1 \/ (sigma d)$ を使うと
    $ R = abs(Delta V) / I = abs(Delta V) / (sigma d abs(Delta W)) = R_1 abs(Delta V) / abs(Delta W) $
    となり、示せました。
    #kotae[正方形では $ell$ が約分されて $R_1 = 1 \/ (sigma d)$。一般の形では、膜を横切る電場の流束が $|Delta W|$ なので $I = sigma d |Delta W|$ となり、$R = R_1 abs(Delta V) \/ abs(Delta W)$。]

    #strong[(2)]　写したあとの膜での複素ポテンシャルを $Phi(w)$、写像を $w = f(z)$ とします。$Phi(f(z))$ は $z$ の正則な関数なので、もとの膜でも、湧き出しも渦もない場を表します。

    もとの膜の縁の点 $z$ での $Phi$ の値は、写った先の縁の点 $f(z)$ での値と同じです。だから、電極の上の $V$ も、絶縁の縁の上の $W$ も、同じ一定の値のままです。$Delta V$ と $Delta W$ が変わらないので、(1) の式から、抵抗も変わりません。

    もとの膜での電場の強さは、写した先の $|f'(z)|$ 倍です。けれども、1つの場所では、電流の向きにも、それに垂直な向きにも、長さが同じ割合で伸び縮みするので、小さな正方形は小さな正方形のままです。抵抗を決める正方形の数は変わらないのです。
    #kotae[$Phi$ の値がそのまま運ばれるので、$Delta V$ も $Delta W$ も変わらず、比も変わらない。小さな正方形が正方形のまま写る、と言ってもよい。]

    #strong[(3)]　$z = r ee^(ii theta)$ とすると、$w = op("Log") z = ln r + ii theta$ です。膜の範囲 $a <= r <= b$、$0 <= theta <= pi \/ 2$ は負の実軸（切れ目）に触れないので、$op("Log") z$ は膜の上で1価で正則です。$r$ と $theta$ が違えば $w$ も違うので、写像は重なりません。微分 $1 \/ z$ も0にならないので、等角写像です。

    像は、横が $ln a$ から $ln b$、縦が0から $pi \/ 2$ の長方形です（図2）。2つの弧は縦の辺に、電極は上下の辺に写ります。長方形の中では、電流は縦に一様に流れます。電流の向きの長さが $pi \/ 2$、幅が $ln b - ln a = ln(b \/ a)$ なので、正方形の数は長さ÷幅で
    $ R = R_1 (pi \/ 2) / (ln(b \/ a)) $
    です。$b = 2 a$ では $1.571 \/ 0.693 approx 2.27$ なので、$R approx 2.27 R_1$ です。

    まん中の円弧で見積もると、半径 $1.5 a$ の4分の1周の長さが $(pi \/ 2) times 1.5 a$、幅が $a$ なので、正方形の数は $0.75 pi approx 2.36$ です。正しい値のほうが、約4%小さくなります。

    電場は $|upright(d) Phi \/ upright(d) z| = |upright(d) Phi \/ upright(d) w| \/ r$ で、$w$ 平面では一様なので、$1 \/ r$ に比例します。電流は、道のりの短い内側にかたよって流れます。まん中の円弧の見積もりは、電流が幅いっぱいに同じ密度で流れるとしたものです。電流が近道を多く選ぶ分、本当の抵抗は小さくなります。
    #kotae[$R = R_1 (pi \/ 2) \/ ln(b \/ a)$。$b = 2 a$ で約 $2.27 R_1$。電流が道のりの短い内側に寄るので、まん中の円弧の見積もり $2.36 R_1$ より小さい。]

    #zu([2], fig-map, [曲がり角（$b = 2 a$）と、写した長方形。橙の線は電流の道すじで、となりあう線のあいだを同じ量の電流が流れる。(b) では等間隔、(a) では内側ほどつまっている。])

    #strong[(4)]　電極と絶縁の縁を入れかえると、長方形では、電流は横に流れます。長さが $ln(b \/ a)$、幅が $pi \/ 2$ になるので
    $ R' = R_1 (ln(b \/ a)) / (pi \/ 2), quad R R' = R_1^2 $
    です。$b = 2 a$ なら $R' approx 0.44 R_1$ です。

    一般の形では、$ii Phi = -W + ii V$ を考えます。これも正則で、実部が $-W$、虚部が $V$ です。もとの絶縁の縁で実部が一定、もとの電極で虚部が一定なので、電極と絶縁の縁を入れかえた問題の複素ポテンシャルになっています。(1) の式で $Delta V$ と $Delta W$ の役割が入れかわるので、$R' = R_1 abs(Delta W) \/ abs(Delta V)$ です。$R$ とかけると、形によらず $R_1^2$ です。

    1周分の輪では、電流はどの向きにも同じように、半径の方向へ流れます。電流は半径の線を横切らないので、輪を半径の線で4つの $90 degree$ の膜に切り分けても、流れは変わりません。4つの $R'$ が並列につながっているので
    $ R_"輪" = R' / 4 = R_1 (ln(b \/ a)) / (2 pi) $
    です。$b = 2 a$ なら $0.693 \/ 6.283 approx 0.110$ で、約 $0.110 R_1$ です。
    #kotae[$R' = R_1 ln(b \/ a) \/ (pi \/ 2)$ で $R R' = R_1^2$。一般の形でも $V$ と $W$ の役割が入れかわるので同じ。輪では $R_1 ln(b \/ a) \/ (2 pi)$（$b = 2 a$ で約 $0.110 R_1$）。]
  ]
  #verify(
    unit: [$1 \/ (sigma d)$ の単位は、$sigma$ が S/m、$d$ が m なので 1/S = Ω です。$Delta V$ も $Delta W$ も $Phi$ の一部で、単位は V です。比には単位がなく、$R$ は Ω です。],
    limit: [曲がり角の幅 $h = b - a$ が $a$ よりずっと小さいと、$ln(b \/ a) approx h \/ a$ で、$R approx R_1 (pi a \/ 2) \/ h$ です。これは、長さ $pi a \/ 2$、幅 $h$ のまっすぐな帯の抵抗です。],
    number: [(3) を、写像を使わずに確かめます。膜を、半径 $r$、幅 $dif r$ の細い弧に分けると、1本の抵抗は $R_1 (pi r \/ 2) \/ upright(d) r$ です。並列なので、抵抗の逆数を足して $1 \/ R = (1 \/ R_1) integral_a^b (2 \/ pi r) dif r = (2 \/ pi R_1) ln(b \/ a)$ です。(3) と一致します。],
  )
  #pitfall[
    #slip([比を逆にして、$R = R_1 abs(Delta W) \/ abs(Delta V)$ とする], [$W$ の差は電流に比例する量なので、抵抗では分母に来ます。], [曲がり角で $R approx 0.44 R_1$ になります。幅 $h$ を狭くすると抵抗が0に近づくことになり、細い帯ほど電流が流れにくいことと合いません。])
    #slip([まん中の円弧の「長さ÷幅」を、正しい値とみなす], [電流が一様に広がるときにしか使えません。曲がり角では、電流は内側にかたよります。], [$b = 2 a$ では4%の違いですが、$b = 5 a$ では、見積もりは $pi \/ 2 times 3 \/ 4 approx 1.18$、正しい値は $1.571 \/ 1.609 approx 0.98$ で、2割も違います。])
  ]
  #further[
    円形の膜の縁を4等分し、向かい合う2つの弧に電極をつけると、抵抗はちょうど $R_1$ です。電極と絶縁の縁を入れかえた膜は、もとの膜を $90 degree$ 回しただけなので $R' = R$ で、$R R' = R_1^2$ から決まります。電流の道すじを計算しなくても、対称性だけで答えが出ます。
  ]
]
