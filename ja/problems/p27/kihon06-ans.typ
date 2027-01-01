#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) σ だけの電気力線。上では (0, −d) へ、下では (0, d) へ向かう直線で、面で終わる。(b) q と σ を合わせた電気力線
#let k06-d = 1.0
#let k06-img(x, y, col) = {
  import cetz.draw: *
  circle((x, y), radius: 0.12, fill: white, stroke: (paint: col, thickness: 0.8pt, dash: "dashed"))
  line((x - 0.06, y), (x + 0.06, y), stroke: (paint: col, thickness: 0.8pt))
}
#let fig-k06a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H, d) = (2.6, 2.15, k06-d)
  line((-W, 0), (W, 0), stroke: (paint: c.ink, thickness: 1.1pt))
  // 像の印に線が重なると、線が像まで届いて見えるので、まん中（0度）には線を置かない
  for th in (-62, -44, -27, -9, 9, 27, 44, 62) {
    let t = calc.tan(th * 1deg)
    for sg in (1, -1) {
      // 面の上の点 (d tanθ, 0) から、像と反対の側へのびる直線
      let zt = calc.min(H, if calc.abs(t) > 0.01 { W / calc.abs(t) - d } else { H })
      let far = ((d + zt) * t, sg * zt)
      let near = (d * t, 0)
      let mid = ((d + zt * 0.45) * t, sg * zt * 0.45)
      line(far, near, stroke: (paint: c.blue, thickness: 1pt))
      arr(far, mid, color: c.blue, w: 1pt, s: 0.5)
      // 面の先を、像までうすくのばす（上の線だけ）
      if sg == 1 { line(near, (0, -d), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted")) }
    }
  }
  line((0.12, -d), (W + 0.02, -d), stroke: (paint: c.sub, thickness: 0.5pt))
  k06-img(0, -d, c.sub)
  content((W + 0.06, -d), anchor: "west", lab(size: 8pt, fill: c.sub)[像の位置])
  content((W + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z = 0$])
})
#let k06-line(al) = {
  // 電荷 +1（0, d）と −1（0, −d）の電気力線を、q のまわりの角 al（真下から測る）から、面か枠まで追う
  let d = k06-d
  let f(p) = {
    let (x, z) = p
    let r1 = calc.pow(x * x + (z - d) * (z - d), 1.5)
    let r2 = calc.pow(x * x + (z + d) * (z + d), 1.5)
    let (u, v) = (x / r1 - x / r2, (z - d) / r1 - (z + d) / r2)
    let n = calc.sqrt(u * u + v * v)
    (u / n, v / n)
  }
  let p = (0.14 * calc.sin(al), d - 0.14 * calc.cos(al))
  let pts = (p,)
  let h = 0.04
  for i in range(140) {
    let (u, v) = f(p)
    let (u2, v2) = f((p.at(0) + h / 2 * u, p.at(1) + h / 2 * v))
    let q = (p.at(0) + h * u2, p.at(1) + h * v2)
    if q.at(1) <= 0 {
      let t = p.at(1) / (p.at(1) - q.at(1))
      pts.push((p.at(0) + t * (q.at(0) - p.at(0)), 0))
      break
    }
    if calc.abs(q.at(0)) > 2.6 or q.at(1) > 2.15 { break }
    p = q
    pts.push(p)
  }
  pts
}
#let fig-k06b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (W, H, d) = (2.6, 2.15, k06-d)
  rect((-W, -H), (W, 0), fill: c.gray-l, stroke: none)
  line((-W, 0), (W, 0), stroke: (paint: c.ink, thickness: 1.1pt))
  for a in (0, 30, 60, 90, 118, 145, 180) {
    for sg in (if a == 0 or a == 180 { (1,) } else { (1, -1) }) {
      let pts = k06-line(sg * a * 1deg)
      line(..pts, stroke: (paint: c.orange, thickness: 1pt))
      let k = calc.floor(pts.len() * 0.55)
      arr(pts.at(k - 1), pts.at(k), color: c.orange, w: 1pt, s: 0.5)
    }
  }
  circle((0, d), radius: 0.13, fill: white, stroke: (paint: c.red, thickness: 1pt))
  line((-0.07, d), (0.07, d), stroke: (paint: c.red, thickness: 0.9pt))
  line((0, d - 0.07), (0, d + 0.07), stroke: (paint: c.red, thickness: 0.9pt))
  content((0.21, d + 0.17), anchor: "south-west", box(fill: white, inset: 1pt, lab(size: 8.5pt, fill: c.red)[$q$]))
  content((0, -H / 2), lab(size: 8pt, fill: c.sub)[導体の中では打ち消し合って、電場は0])
})
#let fig-k06s = grid(columns: (auto, auto), column-gutter: 16pt, row-gutter: 7pt, align: center,
  fig-k06a, fig-k06b,
  lab(size: 8pt)[(a) 面の電荷 $sigma$ だけの電気力線], lab(size: 8pt)[(b) $q$ と $sigma$ を合わせた電気力線],
)

#solution([6], level: "kihon", title: [像の正体は、面に並んだ電荷], aim: [鏡像法の「像」を、本当にある面電荷のポテンシャルとして説明し直し、グリーン関数 $G_upright(D)$ の2つ目の項の意味をつかむこと。], fuda: "27-6, 18-5", back: [第6節の、平面より上の領域のグリーン関数、第18巻第5節の鏡像法])[
  #plan[本当にある電荷は $q$ と $sigma$ だけなので、全体のポテンシャルは、いつでも $q$ の分と $phi_sigma$ の和です。$z > 0$ では全体がわかっているので、引き算で $phi_sigma$ が決まります。$z < 0$ の側は、面の電荷の対称性で、上側の値をそのまま写します。]
  #solve[
    #strong[(1)]　面の上の点 $bold(r)'$ から見ると、点 $(x, y, z)$ と $(x, y, -z)$ は、面について折り返した2点なので、同じ距離にあります。積分の中の距離がどの $bold(r)'$ でも等しいので、$phi_sigma$ の値も同じです。

    $z > 0$ では、全体のポテンシャルから $q$ の分 $q \/ (4 pi epsilon_0 R_+)$ を引くと、$phi_sigma$ が残ります。
    $ phi_sigma = -q / (4 pi epsilon_0 R_-) quad (z > 0) $
    これは、点 $(0, 0, -d)$ に置いた $-q$ のポテンシャルです。

    $z < 0$ の点 $(x, y, z)$ での値は、対称性から、折り返した点 $(x, y, -z)$ での値と同じです。その点から $(0, 0, -d)$ までの距離は、全体を面について折り返すと、もとの点 $(x, y, z)$ から $(0, 0, d)$ までの距離、つまり $R_+$ です。
    $ phi_sigma = -q / (4 pi epsilon_0 R_+) quad (z < 0) $
    これは、点 $(0, 0, d)$ に置いた $-q$ のポテンシャルです。

    導体の中（$z < 0$）で $q$ の分 $q \/ (4 pi epsilon_0 R_+)$ を足すと、ちょうど打ち消し合って0です。接地した導体のポテンシャルが0であることと合っています。
    #kotae[面の上の点から、$(x, y, z)$ と $(x, y, -z)$ までの距離が等しいから対称。\ $phi_sigma$ は、$z > 0$ で $-q \/ (4 pi epsilon_0 R_-)$、$z < 0$ で $-q \/ (4 pi epsilon_0 R_+)$。導体の中では、$q$ の分と打ち消し合って0。]

    #strong[(2)]　面を、半径 $s$、幅 $dif s$ の輪に分けます。1つの輪の面積は $2 pi s dif s$ で、輪の上のどの点からも、$(0, 0, z)$ までの距離は $sqrt(s^2 + z^2)$ です。
    $ phi_sigma = integral_0^infinity (sigma(s) dot 2 pi s dif s) / (4 pi epsilon_0 sqrt(s^2 + z^2)) = -(q d) / (4 pi epsilon_0) integral_0^infinity (s dif s) / ((s^2 + d^2)^(3 \/ 2) sqrt(s^2 + z^2)) $
    与えられた積分を入れると、$d$ が約分されます。
    $ phi_sigma = -(q d) / (4 pi epsilon_0) dot 1 / (d (d + z)) = -q / (4 pi epsilon_0 (d + z)) $
    $(0, 0, z)$ から $(0, 0, -d)$ までの距離は $R_- = z + d$ なので、(1) と一致します。
    #kotae[$phi_sigma = -q \/ (4 pi epsilon_0 (d + z))$。$R_- = d + z$ なので、(1) と一致する。]

    #strong[(3)]　(1) から、$sigma$ だけの電場は、面の上では点 $(0, 0, -d)$ の $-q$ の電場、面の下では点 $(0, 0, d)$ の $-q$ の電場と同じです。$-q$ の電気力線は、まっすぐ $-q$ へ向かいます。だから、上の線は下の像へ向かい、下の線は上の像へ向かいますが、どちらも像までは届かず、面の負の電荷で終わります（図2 (a)）。

    $q$ と合わせると、面の下では0です。面の上では、$q$ から出た線が曲がって、面に垂直に入ります（図2 (b)）。

    #zu([2], fig-k06s, [(a) 面の電荷だけの電場は、面の上と下で対称。点線は、上の線を像の位置までのばしたもの。(b) $q$ の電場を足すと、下側はちょうど0になる。])

    電荷 $epsilon_0$ の点の源で考えると、$G_0 = 1 \/ (4 pi R_+)$ で、$G_upright(D)$ に足した関数は $-1 \/ (4 pi R_-)$ です。これは、(1) の $z > 0$ の $phi_sigma$ で、$q$ を $epsilon_0$ にしたものです。つくっているのは、像の点にある電荷ではなく、導体の表面に並んだ電荷です。電荷は領域の端の面にあり、中にはないので、足した関数は領域の中でラプラス方程式を満たします。
    #kotae[電気力線は図2。足した関数をつくっているのは、導体の表面に現れた電荷 $sigma$。]
  ]
  #verify(
    limit: [面から十分遠い $z$ 軸の上（$z >> d$）では、$phi_sigma approx -q \/ (4 pi epsilon_0 z)$ です。面の電荷の合計は $integral_0^infinity sigma dot 2 pi s dif s = -q d times 1 \/ d = -q$ なので、遠くからは $-q$ の点電荷に見えるはずで、合っています。],
    other: [面のすぐ上とすぐ下で、$sigma$ だけの電場の $z$ 成分は、$minus.plus q d \/ (4 pi epsilon_0 (s^2 + d^2)^(3 \/ 2))$ です。上から下を引いた飛びは $-q d \/ (2 pi epsilon_0 (s^2 + d^2)^(3 \/ 2)) = sigma \/ epsilon_0$ で、面電荷をはさむ電場の飛びと合います。],
  )
  #pitfall[
    #slip([導体の中のポテンシャルも、$q$ と、点 $(0, 0, -d)$ の像 $-q$ の和で計算する], [像の式が使えるのは $z > 0$ だけです。面の電荷を下から見ると、像は $(0, 0, d)$ の側にあります。], [点 $(0, 0, -d \/ 2)$ で $q \/ (4 pi epsilon_0 d)$ の $2 \/ 3 - 2 = -4 \/ 3$ 倍となり、接地した導体なのに0になりません。])
    #slip([導体の中で電場が0なのは、面の電荷が中に電場をつくらないからだとする], [面の電荷は、上にも下にも同じ強さの電場をつくります。0になるのは、$q$ の電場と打ち消し合うからです。], [中の点 $(0, 0, -d)$ には、$q$ が大きさ $q \/ (16 pi epsilon_0 d^2)$ の電場をつくっています。何かが打ち消さなければ、0になりません。])
  ]
  #further[平面でなくても、同じことが言えます。表面で0になるグリーン関数 $G_upright(D)$ は、いつも $G_0$ と、表面に現れた電荷がつくる分の和です。表面の形が複雑だと、その分を1つの像では書けません。像は、面の電荷のポテンシャルが、たまたま点電荷の形になる場合の近道です。]
]
