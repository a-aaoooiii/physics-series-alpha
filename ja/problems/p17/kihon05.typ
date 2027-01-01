#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：例題「円板を通る流束」・確認問題4.1 は、円板や立方体の面1枚の流束を求める。ここは円板の式を与え、残る側面の流束を直接積分して合計を確かめる。電荷を動かして、変わる流束（面ごと）と変わらない流束（合計）を分け、無限に長い直線の場合と比べる。

// 図1：円柱の面（半径 a、高さ 2h = 1.5a）。(a) 中心に q (b) 上のふたのすぐ下に q
#let can(qy, lbl) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (a, h, e) = (1.2, 0.9, 0.4)   // e は、斜め上から見た円のつぶれ
  let st = (paint: c.blue, thickness: 0.9pt)
  let half(y, s0, s1, stl) = line(..range(41).map(i => { let t = s0 + (s1 - s0) * i / 40; (a * calc.cos(t), y + e * calc.sin(t)) }), stroke: stl)
  half(h, 0deg, 360deg, st)
  half(-h, 180deg, 360deg, st)
  half(-h, 0deg, 180deg, (paint: c.blue, thickness: 0.6pt, dash: "dashed"))
  line((-a, -h), (-a, h), stroke: st)
  line((a, -h), (a, h), stroke: st)
  line((0, -h), (0, h), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, qy), radius: 0.12, fill: white, stroke: (paint: c.red, thickness: 0.9pt))
  line((-0.065, qy), (0.065, qy), stroke: (paint: c.red, thickness: 0.8pt))
  line((0, qy - 0.065), (0, qy + 0.065), stroke: (paint: c.red, thickness: 0.8pt))
  content((0.19, qy + 0.02), anchor: "west", lab[$q$])
  if lbl {
    line((0, h), (a, h), stroke: (paint: c.sub, thickness: 0.5pt))
    content((a / 2, h + 0.02), anchor: "south", lab(size: 8pt)[$a$])
    for (y0, y1) in ((0, h), (-h, 0)) {
      line((a + 0.25, y0), (a + 0.25, y1), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
      content((a + 0.33, (y0 + y1) / 2), anchor: "west", lab(fill: c.sub)[$h$])
    }
    line((0.14, 0), (a + 0.3, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  }
})

#problem([5], level: "kihon", title: [缶の中の点電荷：ふたからか、側面からか], fuda: "17-4", time: [15分], types: ([説明],))[
  何もない空間に、缶の形の閉じた面を考えます。半径 $a$、高さ $2 h$ の円柱の面で、上のふた、底、側面の3つでできています（図1）。面を考えるだけで、そこに物はありません。缶の中心に、点電荷 $q$（$q > 0$）を置きます。

  #zu([1], {
    set text(size: 9pt)
    grid(columns: 2, column-gutter: 16mm, row-gutter: 5pt, align: center + bottom,
      can(0, true), can(0.74, false),
      [(a) $q$ が缶の中心にある], [(b) $q$ が上のふたのすぐ下にある],
    )
  }, [缶の形の閉じた面（青）と点電荷 $q$。(a) は (1)・(2)・(4)、(b) は (3) の場面。])

  半径 $a$ の円板の中心軸の上に、円板から距離 $d$ だけ離れて点電荷 $q$ があるとき、円板をつらぬく流束（電荷から遠ざかる向きを正とする）は
  $ Phi = q / (2 epsilon_0) (1 - d / sqrt(d^2 + a^2)) $
  です。この式は使ってかまいません。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$h = (3 \/ 4) a$ のとき、上のふたから出ていく流束と、側面から出ていく流束は、それぞれ $q \/ epsilon_0$ の何倍ですか。],
    [(2)　側面から出ていく流束を、側面の上の電場を直接積分して求めなさい。$h$ と $a$ の式で答え、$h = (3 \/ 4) a$ のときに (1) と一致することを確かめなさい。],
    [(3)　$h = (3 \/ 4) a$ のまま、$q$ を中心軸にそって、上のふたのすぐ下まで動かします（ふたとの距離は $a$ よりずっと小さい）。上のふた、底、側面から出ていく流束は、それぞれ $q \/ epsilon_0$ の何%になりますか。電荷を動かしたときに変わるものと、変わらないものを答えなさい。$sqrt(3.25) = 1.803$ を使いなさい。],
    [(4)　$q$ を缶の中心に戻し、$a$ を変えずに $h$ を限りなく大きくすると、流束はどこから出ていくようになりますか。無限に長いまっすぐな線電荷を、線を軸とする缶で囲んだときのふたの流束と、似ているところと違うところを説明しなさい。],
  )
]
