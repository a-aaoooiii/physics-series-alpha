#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// t = 0 の E_x（V/m）。z は m
#let F(z) = if z <= 0 or z >= 3 { 0 } else if z <= 2 { 150 * z } else { 300 * (3 - z) }

// 図2：(a) t = 0 の B_y（単位 10^-6 T）、(b) z = 6.0 m の E_x(t)（t は ns、c = 0.30 m/ns）
#let fig-k03a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let g = (paint: c.line, thickness: 0.6pt, dash: "dashed")
  // (a)
  let (sx, sy) = (1.0, 2.1)
  xy-axes(x0: 0, x1: 4, y0: 0, y1: 1, sx: sx, sy: sy, xt: (1, 2, 3), xl: [$z$（m）], yl: [$B_y$（$10^(-6)$~T）])
  for (v, t) in ((0.5, [0.5]), (1, [1.0])) {
    line((-0.06, v * sy), (0.06, v * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((2 * sx, 0), (2 * sx, sy), (0, sy), stroke: g)
  line((0, 0), (2 * sx, sy), (3 * sx, 0), (4 * sx, 0), stroke: (paint: c.green, thickness: 1.4pt))
  content((1.9, -0.75), anchor: "north", lab[(a)　$t = 0$ の磁場（場所のグラフ）])
  // (b)
  let ox = 7.0
  group({
    translate((ox, 0))
    let (tx, ty) = (0.18, 0.007)
    xy-axes(x0: 0, x1: 24, y0: 0, y1: 300, sx: tx, sy: ty, yt: (100, 200, 300), xl: [$t$（ns）], yl: [$E_x$（V/m）])
    for (v, t) in ((10, [10]), (13.333, [13.3]), (20, [20])) {
      line((v * tx, -0.06), (v * tx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
      content((v * tx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
    }
    line((13.333 * tx, 0), (13.333 * tx, 300 * ty), (0, 300 * ty), stroke: g)
    line((0, 0), (10 * tx, 0), (13.333 * tx, 300 * ty), (20 * tx, 0), (24 * tx, 0), stroke: (paint: c.blue, thickness: 1.4pt))
    content((2.1, -0.75), anchor: "north", lab[(b)　$z = 6.0$~m の電場（時刻のグラフ）])
  })
})

// 図3：(4) の t = 10 ns（ct = 3.0 m）の E_x と B_y。灰色の点線は t = 0 の E_x
#let fig-k03b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.85
  let ct = 3.0
  let ax(y0, lo, hi, yl) = {
    let st = (paint: c.sub, thickness: 0.5pt)
    line((-3.7 * sx, y0), (6.9 * sx, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((6.9 * sx + 0.08, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$（m）])
    line((0, y0 + lo), (0, y0 + hi), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((0, y0 + hi + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  }
  let ticks(y0, vs, above: false) = for v in vs {
    line((v * sx, y0 - 0.06), (v * sx, y0 + 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((v * sx, y0 + (if above { 0.14 } else { -0.14 })), anchor: if above { "south" } else { "north" }, lab(size: 8pt, fill: c.sub)[$#v$])
  }
  // 電場
  let e = 0.0068
  let y1 = 3.0
  ax(y1, -0.2, 300 * e + 0.35, [$E_x$（V/m）])
  ticks(y1, (-3, -1, 3, 5, 6))
  line((0, y1), (2 * sx, y1 + 300 * e), (3 * sx, y1), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dotted"))
  content((2 * sx + 0.12, y1 + 300 * e), anchor: "west", lab(size: 8pt, fill: c.sub)[$t = 0$])
  curve(z => (z * sx, y1 + (F(z - ct) + F(z + ct)) / 2 * e), -3.6, 6.6, n: 102, stroke: (paint: c.blue, thickness: 1.4pt))
  content((-1 * sx, y1 + 150 * e + 0.06), anchor: "south", lab(fill: c.blue)[150])
  content((5 * sx, y1 + 150 * e + 0.06), anchor: "south", lab(fill: c.blue)[150])
  arr((-2.0 * sx, y1 + 1.0), (-2.9 * sx, y1 + 1.0), color: c.red, w: 0.9pt, s: 0.5)
  arr((5.7 * sx, y1 + 1.0), (6.6 * sx, y1 + 1.0), color: c.red, w: 0.9pt, s: 0.5)
  // 磁場
  let b = 2.0
  ax(0, -1.25, 1.35, [$B_y$（$10^(-6)$~T）])
  ticks(0, (-3, -1), above: true)
  ticks(0, (3, 5, 6))
  curve(z => (z * sx, (F(z - ct) - F(z + ct)) / 600 * b), -3.6, 6.6, n: 102, stroke: (paint: c.green, thickness: 1.4pt))
  content((5 * sx, 0.5 * b + 0.06), anchor: "south", lab(fill: c.green)[$0.50$])
  content((-1 * sx, -0.5 * b - 0.06), anchor: "north", lab(fill: c.green)[$-0.50$])
})

#solution([3], level: "kihon", title: [三角の形のまま進む電磁波], aim: [場所のグラフと時刻のグラフを、進む向きを考えて描き分けること。進み方を決めるには、電場と磁場の両方が要ると知ること。], fuda: "23-2, 11-3", back: [第2節の「電場から磁場が決まる」、第11巻第3節の「はじめの形と、はじめの速さ」])[
  #plan[$+z$ へ進む平面電磁波では、磁場はどの場所でも、同じ時刻の電場の $1 \/ c$ 倍です。形は変わらずに速さ $c$ で動くので、測定器には、先頭にある $z = 3.0$~m の側から順に届きます。

  (4) では、$t = 0$ の電場と磁場の2つの式から $f$ と $g$ を求め、それぞれを逆向きに 3.0 m ずつ動かします。]
  #solve[
    #strong[(1)]　電場が $x$ の向き、進む向きが $z$ なので、磁場は $y$ の向きで、$B_y = E_x \/ c$ です。どの場所でも同じ割合なので、グラフは電場と同じ三角形です。最大の値は
    $ 300 / (3.00 times 10^8) = 1.0 times 10^(-6) "T" $
    で、電場が最大の $z = 2.0$~m にあります。
    #kotae[図2(a)。$z = 0$〜3.0 m の三角形で、最大は $z = 2.0$~m の $1.0 times 10^(-6)$~T。]

    #strong[(2)]　三角形の先頭（$z = 3.0$~m）、頂点（2.0 m）、後ろの端（0 m）から測定器までの距離は、3.0 m、4.0 m、6.0 m です。光は 1 ns に 0.30 m 進むので、届く時刻は
    $ 3.0 / 0.30 = 10 "ns", quad 4.0 / 0.30 approx 13.3 "ns", quad 6.0 / 0.30 = 20 "ns" $
    です。測定器の読みは、10 ns から急に増え、13.3 ns に最大になり、20 ns まで、ゆっくり減ります。

    図1 では、急な坂は三角形の右側、つまり進む向きの前の側にあります。測定器が最初に出会うのは、この前の側です。時刻のグラフでは、先に起きたことを左に描くので、急な坂が左に来ます。前にあるものほど先に届くので、場所のグラフと時刻のグラフは、左右が逆になります。
    #kotae[図2(b)。10 ns に始まり、13.3 ns に最大の 300 V/m、20 ns に終わる。\ 進む向きの前の側が先に届くので、左右が逆になる。]

    #zu([2], fig-k03a, [(a) 時刻 $t = 0$ の磁場。電場と同じ形で、同じ場所に頂点がある。(b) $z = 6.0$~m の測定器が読む電場。急な坂が先に来る。])

    #strong[(3)]　先に届く前の坂では、$E_x$ が $z$ の 1.0 m のあいだに 300 V/m 減るので、傾きは $-300 space "V/m"^2$ です。後ろの坂では、2.0 m のあいだに 300 V/m 増えるので、$+150 space "V/m"^2$ です。符号を逆にして、$"V/m"^2 = "T/s"$ を使うと
    $ (partial B_y) / (partial t) = +300 "T/s" quad "（前の坂）", quad (partial B_y) / (partial t) = -150 "T/s" quad "（後ろの坂）" $
    です。前の坂が通る時間は $1.0 \/ (3.00 times 10^8) approx 3.33 times 10^(-9)$~s、後ろの坂はその2倍の $6.67 times 10^(-9)$~s です。磁場の変化は、それぞれ
    $ 300 times 3.33 times 10^(-9) approx 1.0 times 10^(-6) "T", quad -150 times 6.67 times 10^(-9) approx -1.0 times 10^(-6) "T" $
    です。0から (1) の最大の値まで増え、また0に戻ります。
    #kotae[前の坂で $+300$~T/s、後ろの坂で $-150$~T/s。\ どちらも変化の大きさは $1.0 times 10^(-6)$~T で、(1) の最大の値と合う。]

    #strong[(4)]　$t = 0$ の電場（図1 の形）を $F(z)$ と書きます。$t = 0$ での2つの条件は
    $ f(z) + g(z) = F(z), quad f(z) - g(z) = 0 $
    です。2つ目の式から $f = g$ なので、どちらも $F \/ 2$ です。電場は、高さが半分の三角形2つに分かれて、左右へ進みます。

    10 ns のあいだに進む距離は 3.0 m です。右へ進む三角形は $z = 3.0$〜6.0 m にあり、頂点は 5.0 m です。左へ進む三角形は $z = -3.0$〜0 m にあり、頂点は $-1.0$~m です。電場の高さは、どちらも 150 V/m です。磁場の大きさはその $1 \/ c$ 倍の $0.50 times 10^(-6)$~T で、右へ進むほうが正、左へ進むほうが負です。

    (1)〜(3) の波と (4) の場は、$t = 0$ の電場がまったく同じなのに、そのあとの電場が違います。違いを決めたのは、$t = 0$ の磁場です。
    #kotae[図3。高さ 150 V/m の2つの三角形で、頂点は $z = 5.0$~m と $-1.0$~m。\ 磁場は $+0.50 times 10^(-6)$~T と $-0.50 times 10^(-6)$~T。電場だけでは決まらず、磁場も要る。]

    #zu([3], fig-k03b, [(4) の $t = 10$~ns の電場（上）と磁場（下）。灰色の点線は、$t = 0$ の電場。電場は2つとも正、磁場は互いに逆向き。])
  ]
  #verify(
    unit: [$"V/m"^2$ は、$"T" = "V·s/m"^2$ を使うと $"T/s"$ です。(3) の両辺の単位がそろっています。],
    other: [(4) で、場のエネルギーが変わっていないかを見ます。$t = 0$ は電場のエネルギー $epsilon_0 F^2 \/ 2$ だけです。分かれたあとの1つの三角形は、電場が半分なので $epsilon_0 (F \/ 2)^2 \/ 2$、磁場のエネルギーも同じ大きさで、合わせて $epsilon_0 F^2 \/ 4$ です。2つ足すと $epsilon_0 F^2 \/ 2$ に戻ります。],
  )
  #pitfall[
    - (2) のグラフを、図1 と同じ向き（ゆっくり増えて、急に減る形）に描く→測定器に先に届くのは、進む向きの前の側です。→この形だと、増えるのに 6.67 ns かかり、$+150$~T/s で始まることになります。(3) で最初に通る坂の $+300$~T/s と合わないので、気づけます。
    - (4) で、左へ進む三角形の磁場も正に描く→左へ進む波では、磁場は電場の $-1 \/ c$ 倍です。→$t = 0$ に戻して重ねると、磁場が0ではなく $F \/ c$ になり、条件に合わないので気づけます。
  ]
  #further[弦の山でも同じことが起こります。形を手で作って静かにはなすと、高さが半分の2つの山に分かれて、左右へ進みます。弦では「はじめの速さ」が、電磁波では「はじめの磁場」が、どちらへどれだけ進むかを決めています。]
]
