#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：おもり n と n+1 のあいだの切り口（赤の破線）を横切るばね。k1 が1本、k2 が2本
#let fig-k01a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.9
  let cut = 1.5 * sx
  let xs = (0, 1, 2, 3)
  let seg(x0, x1, hot) = line((x0, 0), (x1, 0), stroke: (paint: if hot { c.ink } else { c.sub.lighten(40%) }, thickness: if hot { 1.6pt } else { 0.7pt }))
  seg(-0.5 * sx, 0, false); seg(0, sx, false); seg(sx, 2 * sx, true); seg(2 * sx, 3 * sx, false); seg(3 * sx, 3.5 * sx, false)
  let bow(i, sg) = {
    let (xa, xb) = (i * sx, (i + 2) * sx)
    curve(s => (xa + (xb - xa) * s, sg * (0.16 + 0.85 * calc.sin(s * 180deg))), 0.0, 1.0, n: 60, stroke: (paint: c.orange, thickness: 1.6pt))
  }
  bow(0, 1); bow(1, -1)
  line((cut, -1.35), (cut, 1.35), stroke: (paint: c.red, thickness: 0.9pt, dash: "dashed"))
  content((cut, 1.4), anchor: "south", lab(size: 8pt, fill: c.red)[切り口])
  for i in xs { circle((i * sx, 0), radius: 0.15, fill: c.blue, stroke: none) }
  content((-0.08, -0.24), anchor: "north", lab(size: 8pt, fill: c.blue)[$n - 1$])
  content((3 * sx + 0.1, -0.24), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$n + 2$])
  content((1 * sx - 0.08, -0.24), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$n$])
  content((2 * sx + 0.12, 0.2), anchor: "south-west", lab(size: 8pt, fill: c.blue)[$n + 1$])
  content((3.6 * sx, 0.62), anchor: "west", lab(size: 8pt, fill: c.orange)[$k_2$ のばね：2本。伸びは $2 delta$ ずつ])
  content((3.6 * sx, 0), anchor: "west", lab(size: 8pt)[$k_1$ のばね：1本。伸びは $delta$])
})

#solution([1], level: "kihon", title: [隣の隣ともつながった列], aim: [間隔 $2 a$ の2階差分も差分近似で2階の微分に直し、速さの式に出る4の意味を、ばねの伸びと本数で説明すること。], fuda: "11-1", back: [第1節の差分近似と連続極限])[
  #plan[おもり $n$ には、左右の隣と、左右の隣の隣から、4本のばねの力がはたらきます。隣の隣のばねの力は、間隔 $2 a$ の2階差分の形になるので、差分近似の $a$ を $2 a$ に置きかえて使えます。(2) では、列を1か所で切ったと考えて、切り口を横切るばねが何本あり、それぞれどれだけ伸びるかを数えます。]
  #solve[
    #strong[(1)]　おもり $n$ と右隣をつなぐばねの伸びは $u_(n + 1) - u_n$ で、おもり $n$ を右へ $k_1 (u_(n + 1) - u_n)$ の力で引きます。左隣とのばねの伸びは $u_n - u_(n - 1)$ で、左へ引くので、力は $-k_1 (u_n - u_(n - 1))$ です。隣の隣とのばねも、相手が $n + 2$ と $n - 2$ に変わるだけです。4つの力を足すと、運動方程式は次のようになります（「′」は時刻での微分です）。
    $ m u''_n = k_1 (u_(n + 1) - 2 u_n + u_(n - 1)) + k_2 (u_(n + 2) - 2 u_n + u_(n - 2)) $

    波長が $a$ よりずっと長いとき、間隔 $h$ の2階差分は、2階の微分で置きかえられます。
    $ u(x + h) - 2 u(x) + u(x - h) approx h^2 (partial^2 u) / (partial x^2) $
    1つ目のかっこは、間隔 $h = a$ の2階差分です。2つ目のかっこは、$2 a$ 離れた点との差なので、$h = 2 a$ として使います。すると
    $ m (partial^2 u) / (partial t^2) approx k_1 a^2 (partial^2 u) / (partial x^2) + k_2 (2 a)^2 (partial^2 u) / (partial x^2) = (k_1 + 4 k_2) a^2 (partial^2 u) / (partial x^2) $
    です。両辺を $m$ で割ると、波動方程式の形になります。
    $ (partial^2 u) / (partial t^2) = v^2 (partial^2 u) / (partial x^2), quad v^2 = ((k_1 + 4 k_2) a^2) / m $
    #kotae[運動方程式は $m u''_n = k_1 (u_(n + 1) - 2 u_n + u_(n - 1)) + k_2 (u_(n + 2) - 2 u_n + u_(n - 2))$。 \ 波長が長いと波動方程式になり、$v = a sqrt((k_1 + 4 k_2) \/ m)$。]

    #strong[(2)]　列を一様に伸ばして、隣どうしの間隔を、どこでも $delta$ だけ広げたとします。おもり $n$ と $n + 1$ のあいだで列を切ったと考え、切り口の左右が引き合う力を数えます（図2）。

    #zu([2], fig-k01a, [おもり $n$ と $n + 1$ のあいだの切り口を横切るばね（太い線）。$k_1$ のばねは1本、$k_2$ のばねは、$n - 1$ と $n + 1$、$n$ と $n + 2$ をつなぐ2本。])

    - $k_1$ のばねは1本だけ横切ります。伸びは $delta$ なので、力は $k_1 delta$ です。
    - $k_2$ のばねは、間隔2つ分をまたいでいるので、伸びは2倍の $2 delta$ で、1本の力は $2 k_2 delta$ です。しかも、切り口を横切るものが2本あるので、合わせて $4 k_2 delta$ です。

    引き合う力の合計は $(k_1 + 4 k_2) delta$ です。$k_2$ のばねでは、「2倍伸びる」ことと「2本が横切る」ことの2つの理由で、4倍の係数がつきます。

    波長がずっと長いときは、おもり数個分の範囲では、列はほぼ一様に伸び縮みしています。そのため、この列は、隣どうしだけを、ばね定数 $k_1 + 4 k_2$ のばねでつないだ列と同じようにふるまい、波の速さも $a sqrt((k_1 + 4 k_2) \/ m)$ になります。
    #kotae[一様に伸ばすと、$k_2$ のばねは $k_1$ のばねの2倍伸び、どの切り口も2本ずつ横切る。 \ 引き合う力の式でばね定数にかかる係数が $2 times 2 = 4$ 倍になる。]

    #strong[(3)]　$k_1 + 4 k_2 = 80 + 4 times 5.0 = 100$~N/m なので
    $ v = 0.020 times sqrt(100 / 0.010) "m/s" = 0.020 times 100 "m/s" = 2.0 "m/s" $
    です。$k_2$ のばねをはずすと、$k_1 = 80$~N/m だけが残り、次のようになります。
    $ v = 0.020 times sqrt(80 / 0.010) "m/s" = sqrt(3.2) "m/s" approx 1.8 "m/s" $
    #kotae[$v = 2.0$~m/s。$k_2$ のばねをはずすと、約 1.8 m/s。]
  ]
  #verify(
    unit: [$k \/ m$ の単位は（N/m）/kg で、$1 "N" = 1 "kg" dot "m/s"^2$ から $1\/"s"^2$ です。平方根に $a$ をかけた $v$ は m/s になります。],
    limit: [$k_1 = 0$ とすると、偶数番目のおもりと奇数番目のおもりは、たがいにつながっていない2つの列に分かれます。どちらも、間隔 $2 a$、ばね定数 $k_2$ の、隣どうしだけがつながった列なので、速さは $2 a sqrt(k_2 \/ m)$ のはずです。(1) の答えで $k_1 = 0$ としても $a sqrt(4 k_2 \/ m) = 2 a sqrt(k_2 \/ m)$ で、一致します。],
  )
  #pitfall[
    #slip([2つ目のかっこも $a^2 partial^2 u \/ partial x^2$ と近似して、$v = a sqrt((k_1 + k_2) \/ m)$ とする], [2階差分の式の $a$ は、差をとる点までの距離です。$u_(n plus.minus 2)$ は $2 a$ 離れた点なので、$(2 a)^2$ がかかります。], [小問 (3) の数では 1.84 m/s となって、もっともらしく見えます。$k_1 = 0$ のときの速さが $a sqrt(k_2 \/ m)$ になり、上の「極限」の $2 a sqrt(k_2 \/ m)$ と合わないことで気づけます。])
    #slip([(2) で、伸びが2倍になることだけを数えて、$k_1 + 2 k_2$ とする], [切り口を横切る $k_2$ のばねは、$n - 1$ と $n + 1$ をつなぐものと、$n$ と $n + 2$ をつなぐものの2本です。], [小問 (1) の式の4と合いません。(3) の数でも 1.9 m/s となり、2.0 m/s とずれます。])
  ]
  #further[同じように、$j$ 個先のおもりどうしをばね定数 $k_j$ のばねでつなぐと、伸びが $j$ 倍、切り口を横切る本数が $j$ 本なので、$v^2$ には $j^2 k_j$ が加わります。何個か先の原子まで力が届く固体でも、波長がその届く長さよりずっと長ければ、やはり1つの速さの波動方程式になるのです。結晶の中の波は、第52巻第5節「格子振動」で調べます。]
]
