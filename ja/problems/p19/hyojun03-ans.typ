#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 磁場の印（紙面の裏から表）
#let dots(pts) = {
  import cetz.draw: *
  for p in pts {
    circle(p, radius: 0.06, stroke: (paint: c.green, thickness: 0.5pt))
    circle(p, radius: 0.015, fill: c.green, stroke: none)
  }
}
// 図1(a)：導線の小さな部分。中心は下。電流は左向き、両端の張力、磁場の力は上（外）向き
#let fig-wire = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.2
  let al = 24deg
  let P(a) = (R * calc.sin(a), R * calc.cos(a))
  dots(((-1.9, 1.2), (1.9, 1.2), (-1.15, 0.45), (1.15, 0.45), (-0.75, 2.9), (0.75, 2.9)))
  line((0, 0), P(-al), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  line((0, 0), P(al), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  curve(a => P(a), -al, al, stroke: (paint: c.ink, thickness: 2pt))
  let (xl, yl) = P(-al)
  let (xr, yr) = P(al)
  arr((xl, yl), (xl - 1.0 * calc.cos(al), yl - 1.0 * calc.sin(al)), color: c.blue, w: 1.1pt)
  arr((xr, yr), (xr + 1.0 * calc.cos(al), yr - 1.0 * calc.sin(al)), color: c.blue, w: 1.1pt)
  content((xl - 1.0 * calc.cos(al) - 0.05, yl - 0.35), anchor: "east", lab(fill: c.blue)[$T$])
  content((xr + 1.0 * calc.cos(al) + 0.05, yr - 0.35), anchor: "west", lab(fill: c.blue)[$T$])
  arr((0, R + 0.03), (0, R + 0.85), color: c.red, w: 1.1pt)
  content((0, R + 0.9), anchor: "south", lab(fill: c.red)[$I B dif l$])
  arr((0.35, R - 0.28), (-0.35, R - 0.28), color: c.orange, w: 1pt)
  content((0, R - 0.36), anchor: "north", lab(fill: c.orange)[$I$])
  arc((0, 0), start: 90deg - al, stop: 90deg + al, radius: 0.55, anchor: "origin", stroke: (paint: c.sub, thickness: 0.5pt))
  content((0, 0.62), anchor: "south", lab(size: 8pt)[$dif alpha$])
  content((R * calc.sin(al) / 2 + 0.12, R * calc.cos(al) / 2 - 0.1), anchor: "west", lab(size: 8pt)[$R$])
  circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
})
// 図1(b)：同じ場所の粒子。速度は右向き、磁場の力は中心（下）向き
#let fig-part = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 2.2
  let P(a) = (R * calc.sin(a), R * calc.cos(a))
  dots(((-1.5, 0.9), (1.5, 0.9), (-0.75, 0.55), (0.75, 0.55), (-0.75, 2.75), (0.75, 2.75)))
  curve(a => P(a), -45deg, 45deg, stroke: (paint: c.ink, thickness: 0.9pt, dash: "dashed"))
  arr((0, R), (1.05, R), color: c.red, w: 1.1pt)
  content((1.1, R + 0.05), anchor: "west", lab(fill: c.red)[$bold(v)$])
  arr((0, R), (0, R - 0.95), color: c.red, w: 1.1pt)
  content((0.08, R - 0.8), anchor: "west", lab(fill: c.red)[$q v B$])
  circle((0, R), radius: 0.09, fill: c.red, stroke: none)
  content((0, R + 0.14), anchor: "south", lab(fill: c.red)[$q$])
  circle((0, 0), radius: 0.035, fill: c.ink, stroke: none)
  content((0.1, 0), anchor: "west", lab(size: 8pt)[中心])
})

#solution([3], level: "hyojun", title: [粒子の軌道を、導線でまねる], aim: [磁場の中の導線の小さな部分について、張力と磁場の力のつり合いを書くこと。導線の曲がり方と粒子の軌道の曲がり方が、同じ規則で決まることを見抜くこと。], fuda: "19-2, 19-3", back: [第2節の円運動（$m v^2 \/ r = q v B$）と「磁場の力は仕事をしない」、第3節の電流にはたらく力 $I dif bold(l) times bold(B)$])[
  #plan[
    導線も軌道も、1本の曲線です。曲線の形は「それぞれの場所で、どちらへ、どれだけ曲がるか」で決まります。そこで、小さな部分だけを見て、曲がり方（半径）を決める式を、導線と粒子のそれぞれについて書きます。導線では力のつり合い、粒子では円運動の運動方程式です。2つの半径が等しくなる条件が、(2) の答えです。
  ]
  #solve[
    #strong[(1)]　導線の長さ $dif l$ の小さな部分をとり、その曲がり方を半径 $R$ の円弧とみます。この部分が中心に張る角は $dif alpha = upright(d) l \/ R$ です。両端の張力は、どちらも大きさ $T$ ですが、向きが $dif alpha$ だけ違います（図1(a)）。

    2つの張力を足すと、導線にそう向きの成分は打ち消し合い、中心へ向かう成分がそれぞれ $T sin(dif alpha \/ 2) approx T dif alpha \/ 2$ ずつ残ります。合わせて、中心へ向かう $T dif alpha$ です。一方、磁場は導線に垂直なので、磁場からの力の大きさは $I B dif l$ で、導線に垂直な向きです。静止しているので、2つは逆向きで、大きさが等しくなります。
    $ T dif alpha = I B dif l quad "つまり" quad T (dif l) / R = I B dif l $
    両辺を $dif l$ で割って $R$ について解くと $R = T \/ (I B)$ です。$T$、$I$、$B$ はどこでも同じなので、導線はどの場所でも同じ半径で曲がります。平面の中で、いつも同じ半径で曲がり続ける曲線は、円弧です。
    #kotae[張力の合力 $T dif alpha$ と磁場の力 $I B dif l$ のつり合いから、半径 $R = T \/ (I B)$ の円弧。]

    #strong[(2)]　粒子が磁場から受ける力は $q v B$ で、いつも速度に垂直です。これが円運動の「質量×中心へ向かう加速度」に等しいので
    $ m v^2 / r = q v B quad "より" quad r = (m v) / (q B) $
    です。導線の半径 $T \/ (I B)$ と等しくなるのは
    $ T / I = (m v) / q $
    のときです。磁場 $B$ は両辺から消えました。

    次に向きです。粒子では、磁場の力が#strong[中心へ]向かい、軌道を曲げます。導線では、中心へ引いているのは張力で、磁場の力はそれに逆らって#strong[外へ]向かわなければなりません。磁場の力の向きは、粒子では $bold(v) times bold(B)$、導線では $dif bold(l) times bold(B)$ の向きです。2つが逆になるには、$dif bold(l)$（電流の向き）が $bold(v)$ と逆でなければなりません（図1）。
    #kotae[$T \/ I = m v \/ q$ となるように選び、電流は粒子の進む向きと逆向きに流す。]

    #zu([1], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 14mm, row-gutter: 5pt, align: center + bottom,
        fig-wire, fig-part,
        [(a) 導線の小さな部分], [(b) 同じ場所を通る粒子],
      )
    }, [磁場（緑の印）は紙面の裏から表へ向かう。(a) 両端の張力（青）の合力は中心を向くので、つり合うには、磁場の力（赤）が外を向かなければならない。電流は左向き。(b) 正の電荷の粒子は、右向きに進むとき、中心へ向かう磁場の力を受ける。])

    #strong[(3)]　まず $m v \/ q$ を求めます。
    $ (m v) / q = (1.67 times 10^(-27) times 1.2 times 10^7) / (1.6 times 10^(-19)) approx 0.125 "T" dot "m" $
    張力は、これに電流をかけて $T = 0.125 times 2.0 approx 0.25$~N です。おもりの重さがこの張力になればよいので、質量は $0.25 \/ 9.8 approx 0.026$~kg、つまり 26 g です。0.25 T のところでの半径は
    $ r = (m v) / (q B) = 0.125 / 0.25 = 0.50 "m" $
    です。大きな装置で加速した陽子の道すじを、小さなおもりと2.0 A の電流で調べられます。
    #kotae[張力 0.25 N、おもり 26 g。軌道の半径は 0.50 m。]

    #strong[(4)]　どちらも、磁場の力が、曲線の進む向き（接線の向き）に垂直だからです。
    - 導線：小さな部分にはたらく力のうち、導線にそう向きの成分をもつのは、両端の張力だけです。磁場の力 $I dif bold(l) times bold(B)$ は $dif bold(l)$ に垂直で、導線を縦には引きません。つり合うには、両端の張力の大きさが等しくなければなりません。これがどの部分でも成り立つので、張力は導線の端から端まで同じ大きさです。
    - 粒子：磁場の力 $q bold(v) times bold(B)$ は $bold(v)$ に垂直で、仕事をしません。だから速さは変わりません。
    ここでは磁場の大きさを使っていないので、磁場が場所によって違っても、$T$ と $v$ は一定です。

    したがって、(1) と (2) の式は、磁場の大きさが違うそれぞれの場所で、そこの $B$ を入れれば成り立ちます。半径は、導線では $T \/ (I B)$、粒子では $m v \/ (q B)$ です。$T \/ I = m v \/ q$ なら、同じ場所では必ず同じ半径で、同じ側へ曲がります。

    同じ点を同じ向きに出発すれば、小さく進んだあとの位置も向きも同じです。そこでの $B$ も同じなので、次の曲がり方も同じです。これがくり返されるので、導線と軌道は、磁場が場所によって違っても、ずっと重なります。
    #kotae[磁場の力が接線に垂直なので、張力も速さも変わらない。\ どの場所でも、曲がる半径 $T \/ (I B) = m v \/ (q B)$ と曲がる側が同じなので、重なり続ける。]
  ]
  #verify(
    unit: [$T \/ I$ の単位は $"N/A"$ です。$m v \/ q$ の単位は $"kg" dot "m/(s" dot "C)"$ で、$"N" = "kg" dot "m/s"^2$、$"C" = "A" dot "s"$ を使うと、これも $"N/A" = "T" dot "m"$ です。],
    limit: [磁場を弱くすると（$B -> 0$）、どちらの半径も限りなく大きくなり、まっすぐになります。強く引っぱった導線がまっすぐに近づくことと、速い粒子ほど曲がりにくいことが、同じ式で対応しています。],
    number: [導線の重さを無視してよいかを見ます。断面積 0.20 mm² の銅線（密度 $8.96 times 10^3$~kg/m³）の重さは、1 m あたり $8.96 times 10^3 times 2.0 times 10^(-7) times 9.8 approx 0.018$~N です。磁場の力は 1 m あたり $2.0 times 0.25 = 0.50$~N で、重さはその30分の1ほどです。],
  )
  #pitfall[
    #slip([電流を、粒子の進む向きと同じ向きに流す], [粒子では磁場の力が軌道を曲げる役ですが、導線を中心へ引くのは張力です。磁場の力の役が違います。], [図に力を描くと、張力の合力も磁場の力も中心を向き、つり合いません。])
    #slip([半円の導線のつり合いを $2 T = I B times pi R$ と書く], [磁場の力の向きは場所ごとに違うので、大きさだけを足すことはできません。], [$R = 2 T \/ (pi I B)$ となり、(3) の数では 0.32 m です。小さな部分のつり合いから出る 0.50 m と食い違います。])
    #slip([「磁場が強いところほど、張力も大きくなる」と考える], [磁場の力は導線に垂直なので、張力を変えられません。変わるのは曲がる半径です。], [導線にそう向きのつり合いを書くと、磁場の力がどこにも入りません。])
  ]
  #further[
    この方法は、粒子加速器の磁石を調べるために、実際に使われてきました。粒子の速さが光の速さに近いときは、$m v$ を、第30巻第5節「相対論的な運動方程式」の運動量 $p$ に取りかえて $T \/ I = p \/ q$ とすれば、同じように使えます。負の電荷の粒子なら、電流は粒子と同じ向きに流します。
  ]
]
