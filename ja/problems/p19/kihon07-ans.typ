#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：円電流の軸の上の磁場 B(z)/B(0) = (1 + (z/R)²)^(−3/2)。|z| < R/2 では上に凸（軸から離れると強くなる）、外では下に凸（弱くなる）
#let fig-k07a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (1.7, 2.4)
  let f = t => 1 / calc.pow(1 + t * t, 1.5)
  let band = range(41).map(i => { let t = -0.5 + i / 40; (t * sx, f(t) * sy) })
  line((-0.5 * sx, 0), ..band, (0.5 * sx, 0), close: true, fill: c.orange-l, stroke: none)
  for s in (-1, 1) {
    let side = range(41).map(i => { let t = s * (0.5 + 2.0 * i / 40); (t * sx, f(t) * sy) })
    line((s * 0.5 * sx, 0), ..side, (s * 2.5 * sx, 0), close: true, fill: c.blue-l, stroke: none)
  }
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.6 * sx, 0), (2.75 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.78 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z \/ R$])
  content((0, 1.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$B(z) \/ B(0)$])
  for (t, l) in ((-2, [$-2$]), (-1, [$-1$]), (-0.5, [$-1 \/ 2$]), (0.5, [$1 \/ 2$]), (1, [$1$]), (2, [$2$])) {
    line((t * sx, -0.06), (t * sx, 0.06), stroke: st)
    content((t * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, l))
  }
  line((-0.06, sy), (0.06, sy), stroke: st)
  content((0.1, sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$1$])
  curve(t => (t * sx, f(t) * sy), -2.5, 2.5, n: 160, stroke: (paint: c.green, thickness: 1.4pt))
  for t in (-0.5, 0.5) { circle((t * sx, f(t) * sy), radius: 0.06, fill: c.green, stroke: none) }
  content((0, 0.42 * sy), box(fill: c.orange-l, inset: (x: 0pt, y: 1.5pt), lab(fill: c.orange)[強くなる]))
  content((1.75 * sx, 0.42 * sy), lab(fill: c.blue)[弱くなる])
  content((-1.75 * sx, 0.42 * sy), lab(fill: c.blue)[弱くなる])
})

#solution([7], level: "kihon", title: [軸から離れると、磁場は強くなるか弱くなるか], aim: [発散が0であることと回転が0であることを続けて使い、軸の上の値だけから、軸の外の磁場を組み立てること。], fuda: "19-5, 19-6, 19-7", back: [第5節の円電流の軸の上の磁場、第6節の例題（軸の近くの $B_s$）、第7節のアンペールの法則（電流のないところでは回転が0）])[
  #plan[$B_s$ が軸の上の $B(z)$ の傾きで決まり、回転が0なので、$B_z$ の $s$ の向きの変わり方は $B_s$ の $z$ の向きの変わり方と等しくなります。だから、$B_z$ の変化は $B(z)$ の2階微分で決まります。(2) と (3) では、2階微分の符号を調べます。]
  #solve[
    #strong[(1)]　回転の $bold(e)_phi$ 成分が0なので、$partial B_z \/ partial s = partial B_s \/ partial z$ です。右辺に、与えられた $B_s$ の近似を入れます。
    $ (partial B_z) / (partial s) = (partial B_s) / (partial z) approx -s / 2 (dif^2 B) / (dif z^2) $
    $z$ を止めて、$s$ について0から $s$ まで積分します。$s = 0$ での値は $B(z)$ なので
    $ B_z (s, z) approx B(z) - (dif^2 B) / (dif z^2) integral_0^s s' / 2 dif s' = B(z) - s^2 / 4 (dif^2 B) / (dif z^2) $
    です（$s'$ は積分の変数で、′ は微分の印ではありません）。
    #kotae[回転が0であることから $partial B_z \/ partial s approx -(s \/ 2) upright(d)^2 B \/ upright(d) z^2$。これを $s$ で積分すると、問題文の式になる。]

    #strong[(2)]　与えられた2階微分の式に $z = 0$ を入れます。
    $ (3 times (-R^2)) / R^4 B(0) = -(3 B(0)) / R^2 $
    中心では、軸の上のグラフが上に凸なので、2階微分は負です。これを (1) の式に入れます。
    $ B_z (s, 0) approx B(0) + s^2 / 4 times (3 B(0)) / R^2 = B(0) (1 + (3 s^2) / (4 R^2)) $
    $s = R \/ 5$ では $(3 \/ 4) times 0.04 = 0.030$ なので、中心より 3.0% 大きくなります。

    理由を、導線からの距離で考えます。円の面の中の点から、距離 $ell$ の導線の小さな部分が角 $dif alpha$ の幅に見えるとき、その部分の、視線に垂直な長さは $ell dif alpha$ です。ビオ-サバールの法則の $1 \/ ell^2$ をかけると、その部分が作る磁場は $dif alpha \/ ell$ に比例します。同じ角の幅なら、近いほどその部分が作る磁場が大きくなります。

    中心から $R \/ 5$ だけ離れると、近い側の導線までの距離は $0.8 R$ に、遠い側は $1.2 R$ になります。その部分が作る磁場は、近い側で $1 \/ 0.8 = 1.25$ 倍、遠い側で $1 \/ 1.2 approx 0.83$ 倍です。増える分のほうが減る分より大きいので、磁場は強くなります。
    #kotae[3.0% 大きい。近づいた側の導線が作る磁場の増え方が、遠ざかった側の減り方より大きいから。]

    #strong[(3)]　(1) の式から、軸から離れると弱くなるのは、2階微分が正のところです。与えられた式では、$B(z)$ も分母も正なので、2階微分の符号を決めるのは $4 z^2 - R^2$ です。
    $ 4 z^2 - R^2 > 0 quad "より" quad abs(z) > R / 2 $
    円の中心から、軸にそって $R \/ 2$ より遠いところでは、軸から離れると弱くなります（図1）。

    2つの円電流を距離 $R$ だけ離すと、中点は、どちらの円の中心からも、軸の向きに $R \/ 2$ のところです。そこは、それぞれの $B(z)$ の2階微分が、ちょうど0になる境目です。2つの和でも、2階微分は0です。

    また、中点の両側は対称なので、和の $upright(d) B \/ upright(d) z$ も中点で0です。軸の上では、中点からのずれの1次と2次の項がなくなります。(1) の式から、軸の外へ離れたときの $s^2$ の項も同時になくなります。だから、中点のまわりでは、どの向きに動いても $B_z$ がほとんど変わりません。
    #kotae[$abs(z) > R \/ 2$ のとき。2つの円電流の中点は、どちらからも $R \/ 2$ で、$upright(d)^2 B \/ upright(d) z^2 = 0$。\ 軸の上の2次の項と、軸の外の $s^2$ の項が、同時になくなる。]
  ]
  #zu([1], fig-k07a, [円電流の軸の上の磁場。グラフが上に凸の $abs(z) < R \/ 2$（橙）では、軸から離れると $B_z$ が強くなり、下に凸の $abs(z) > R \/ 2$（青）では弱くなる。])
  #verify(
    unit: [$s^2 times upright(d)^2 B \/ upright(d) z^2$ は、長さの2乗が打ち消し合うので、$B$ と同じ単位です。],
    number: [$z = 2 R$ では、2階微分は $3 times 15 \/ 25 = 1.8$ から $1.8 B \/ R^2$ です。$s = R \/ 5$ での変化は $-(0.04 \/ 4) times 1.8 = -0.018$ で、1.8% 弱くなります。遠くで弱くなるという (3) の結果と合います。],
    other: [(1) の式と $B_s$ の式から発散を計算すると、$(1 \/ s) partial (s B_s) \/ partial s = -upright(d) B \/ upright(d) z$ が $partial B_z \/ partial z approx upright(d) B \/ upright(d) z$ と打ち消し合い、$s$ の1次までの近似で0になります。],
  )
  #pitfall[
    #slip([「円電流の磁場は中心がいちばん強い」と考えて、(2) を「小さい」と答える], [中心がいちばん強いのは、軸にそって動いたときです。円の面の中で動くと、導線に近づきます。], [$s$ を $R$ に近づけると、導線のすぐそばに来て、磁場は限りなく大きくなるはずです。中心のほうが強いのでは、つじつまが合いません。])
    #slip([積分のときに、$s \/ 2$ の積分を $s^2 \/ 2$ として、$B - (s^2 \/ 2) upright(d)^2 B \/ upright(d) z^2$ とする], [$s \/ 2$ の積分は $s^2 \/ 4$ です。], [答えは 6.0% になります。(1) の式を $s$ で微分して、$-(s \/ 2) upright(d)^2 B \/ upright(d) z^2$ に戻るかを確かめると気づけます。])
  ]
  #further[電流のない場所では、$B_z$ はラプラス方程式 $nabla^2 B_z = 0$ を満たします（(1) の式は、その解を軸の近くで書いたものです）。だから $B_z$ は、軸の向きに山なら横の向きには谷になり、どの向きにも山、またはどの向きにも谷になる点はありません。円電流の中心は、軸の向きに山、横の向きに谷の点です。]
]
