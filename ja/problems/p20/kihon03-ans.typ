#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "../../volumes/v20/circuit.typ": odot
#import "@preview/cetz:0.5.3"

// 図2：穴の中の一様な電場（赤）と、2つのソレノイドにはさまれた部分の電場（青）。矢印は、その点の電場の式から描く（長さは大きさに比例）
#let fig-k03a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, d, cc) = (2.1, 0.85, 0.75)
  circle((0, 0), radius: a, fill: c.green-l, stroke: (paint: c.orange, thickness: 1.5pt))
  circle((d, 0), radius: cc, fill: white, stroke: (paint: c.blue, thickness: 1.5pt))
  line((-2.6, 0), (2.7, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.5), (0, 2.6), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 2.66), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  // 穴の中の円（点線）
  circle((d, 0), radius: 0.55, stroke: (paint: c.ink, thickness: 0.7pt, dash: "dotted"))
  let k = 0.9
  // 穴の外（はさまれた部分）：E = (1/2)[(y, −x) − (c²/ρ²)(y, −(x − d))]
  let eout(x, y) = {
    let r2 = (x - d) * (x - d) + y * y
    let q = cc * cc / r2
    (0.5 * (y - q * y), 0.5 * (-x + q * (x - d)))
  }
  for (s, ang) in ((1.75, 75), (1.75, 120), (1.75, 165), (1.75, 210), (1.75, 255), (1.75, 300), (1.9, 30), (1.0, 100), (1.0, 170), (1.0, 235)) {
    let x = s * calc.cos(ang * 1deg)
    let y = s * calc.sin(ang * 1deg)
    let (u, v) = eout(x, y)
    arr((x - u * k / 2, y - v * k / 2), (x + u * k / 2, y + v * k / 2), color: c.blue, w: 0.9pt, s: 0.4)
  }
  // 穴の中：(0, −d/2)
  for (dx, dy) in ((0, 0.42), (0, -0.0), (0, -0.42), (0.38, 0.22), (0.38, -0.22), (-0.38, 0.22), (-0.38, -0.22)) {
    arr((d + dx, dy + d * k / 4), (d + dx, dy - d * k / 4), color: c.red, w: 1.2pt, s: 0.4)
  }
  line((d + 0.42, -0.35), (2.45, -1.3), stroke: (paint: c.red, thickness: 0.5pt))
  content((2.5, -1.35), anchor: "west", lab(size: 8pt, fill: c.red)[穴の中の電場（どこでも同じ）])
  line((1.75 * calc.cos(75deg) + 0.4, 1.75 * calc.sin(75deg) - 0.05), (2.35, 1.95), stroke: (paint: c.blue, thickness: 0.5pt))
  content((2.4, 1.95), anchor: "west", lab(size: 8pt, fill: c.blue)[まわりの電場（時計回り）])
})

#solution([3], level: "kihon", title: [磁場のない穴の中の、そろった電場], aim: [2つの誘導電場をベクトルとして重ねること。「電場がある」ことと「電場が渦を巻く」ことを、循環と $op("rot") bold(E)$ で区別すること。], fuda: "20-3", back: [第3節のファラデーの法則の微分形、ソレノイドのまわりの誘導電場を循環から求める手順])[
  #plan[細いソレノイドは、軸の位置が $(d, 0)$ で、磁場の符号が逆です。だから、与えられた式で、$B$ を $-B$ に、$x$ を「細いソレノイドの軸から測った $x$ の向きの距離」$x - d$ に置きかえます。2つを足すと、場所による部分が打ち消し合います。(3) の循環は、電場を積分しなくても、円を通る磁束の変わり方から求められます。]
  #solve[
    #strong[(1)]　細いソレノイドの軸から見ると、点 $(x, y)$ の位置は $(x - d, y)$ です。磁場は $-B(t) bold(e)_z$ なので、与えられた式の $x$ を $x - d$ に、$B$ を $-B$ に置きかえて、細いソレノイドの誘導電場は
    $ bold(E)_"細" = -1 / 2 (dif B) / (dif t) (y, -(x - d), 0) $
    です。穴は、大きいソレノイドの中でもあります。だから、問題文の式で表される、大きいほうの誘導電場も加わります。2つを足すと、次のようになります。
    $ bold(E) = 1 / 2 (dif B) / (dif t) (y - y, -x + (x - d), 0) = 1 / 2 (dif B) / (dif t) (0, -d, 0) $
    $x$ と $y$ が消えたので、電場は穴の中のどこでも同じで、$-y$ の向きです。大きさは、数値を入れると次のようになります。
    $ d / 2 (dif B) / (dif t) = 0.030 / 2 times 0.20 = 3.0 times 10^(-3) "V/m" $
    #kotae[$bold(E) = (0, -(d \/ 2) thin upright(d) B \/ upright(d) t, 0)$ で、場所によらない。大きさは $3.0 times 10^(-3)$~V/m。]

    #strong[(2)]　穴の中の矢印は、どこでも同じ長さで、$-y$ の向きです（図2の赤い矢印）。穴の中の円を $C$ とすると、電場 $bold(E)$ は円の上で一定なので、積分の外に出せます。
    $ integral.cont_C bold(E) dot dif bold(r) = bold(E) dot integral.cont_C dif bold(r) = 0 $
    最後の等号は、1周すると出発点に戻るので、小さな部分 $dif bold(r)$ を全部足すと $bold(0)$ になるからです。図で見ると、円の左半分を下へ進むときの正の分と、右半分を上へ進むときの負の分が、ちょうど打ち消し合います。
    #kotae[矢印は、どこでも同じ長さで $-y$ の向き（図2）。循環は0。]

    #zu([2], fig-k03a, [電場の矢印（長さは大きさに比例）。穴の中（赤）では、どこでも同じ向きと大きさで、穴の中の円（点線）の循環は0。2つのソレノイドにはさまれた部分（青）では、全体として時計回りに回る。])

    #strong[(3)]　半径 $a$ の円を通る磁束を考えます。磁場があるのは、円の面積 $pi a^2$ から穴の面積 $pi c^2$ を引いた部分だけで、そこでは $B(t) bold(e)_z$ です。反時計回りと右ねじの関係になる向きは $+bold(e)_z$ なので、磁束は $B(t) (pi a^2 - pi c^2)$ です。ファラデーの法則から、循環は磁束の減る割合に等しくなります。
    $ integral.cont bold(E) dot dif bold(r) = -pi (a^2 - c^2) (dif B) / (dif t) $
    負の符号は、電場が全体として時計回りに回っていることを表します。

    穴の中では $bold(B)$ がいつも $bold(0)$ なので、ファラデーの法則の微分形 $op("rot") bold(E) = -partial bold(B) \/ partial t$ から、$op("rot") bold(E) = bold(0)$ です。これは「穴の中では電場が渦を巻かない」、つまり「穴の中の円の循環は0」という意味で、「電場が0」という意味ではありません。どこでも同じ電場は、渦を巻かないので、この条件を満たしています。

    電場の大きさを決めているのは、穴の外側の、磁場が変わっている部分です。その部分を囲む円では、循環は0になりません。穴の中の電場は、まわりを回る電場の一部が、穴の中を通っているものです。
    #kotae[循環は $-pi (a^2 - c^2) thin upright(d) B \/ upright(d) t$。\ 穴の中で0なのは、電場ではなく、$op("rot") bold(E)$ と、穴の中の閉じた曲線の循環。]
  ]
  #verify(
    unit: [$d thin upright(d) B \/ upright(d) t$ の単位は m·T/s です。$"T" dot "m"^2\/"s" = "V"$ なので、m·T/s は V/m で、電場の単位と合います。],
    limit: [軸のずれをなくして $d = 0$ とすると、穴の中の電場は0になります。このときは全体が $z$ 軸のまわりに対称なので、軸の上の電場は、どの向きも選べずに0のはずで、それと合います。また、$c -> 0$ として細いソレノイドをなくすと、(3) の循環は $-pi a^2 thin upright(d) B \/ upright(d) t$ で、1本のソレノイドの値に戻ります。],
    other: [細いソレノイドの軸の上 $(d, 0)$ では、細いソレノイドの誘導電場は0です。そこでの電場は、大きいほうの式に $x = d$、$y = 0$ を入れた $(1 \/ 2)(upright(d) B \/ upright(d) t)(0, -d, 0)$ だけで、(1) の答えと一致します。],
  )
  #pitfall[
    - 「穴の中は磁場が0だから、電場も0」と考える→磁場が変わらないことから言えるのは、$op("rot") bold(E) = bold(0)$ までです。→細いソレノイドの軸の上では、大きいほうの電場だけが残って0にならないことで気づけます。
    - 細いソレノイドの式で、$x - d$ を $x + d$ とする→和が $(0, +(d \/ 2) thin upright(d) B \/ upright(d) t, 0)$ となり、向きが逆になります。→大きさは $3.0 times 10^(-3)$~V/m のままで、数値では気づけませんが、(1) で示す式と符号が合いません。どこで誤ったかは、$x = d$、$y = 0$ を入れたとき、細いソレノイドの分が0になるかを見るとわかります。
    - (3) の磁束を $B(t) times pi a^2$ とする→穴の部分には磁場がありません。→循環の大きさが $a^2 \/ (a^2 - c^2)$ 倍に大きくなります（$c = a \/ 2$ なら $4 \/ 3$ 倍）。図1で、磁場の印がある部分だけを塗ってみると気づけます。
  ]
  #further[同じ重ね合わせは、磁場でも使えます。断面に一様な電流が流れる太い導線に、軸のずれた円い穴をあけると、「穴のない導線」と「穴の位置を逆向きに流れる電流」を重ねたものとみなせて、穴の中の磁場はどこでも同じになります。]
]
