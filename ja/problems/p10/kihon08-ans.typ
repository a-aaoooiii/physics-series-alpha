#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let k08-ax(x0, y0, half, up, dn, name, col) = {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((x0 - half, y0), (x0 + half + 0.15, y0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((x0, y0 - dn), (x0, y0 + up), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((x0 + half + 0.2, y0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((x0 - half - 0.1, y0 + 0.05), anchor: "east", lab(size: 9pt, fill: col, name))
}

// 図1：f = e^{−a|x|}（左）と f'（右）
#let fig-k08a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (0.9, 1.25)
  k08-ax(0, 0, 2.5, 1.75, 0.2, [$f$], c.blue)
  curve(x => (x * sx, calc.exp(-calc.abs(x)) * sy), -2.6, 2.6, n: 200, stroke: (paint: c.blue, thickness: 1.5pt))
  content((0.1, sy + 0.05), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$1$])
  let X = 6.9
  k08-ax(X, 0, 2.5, 1.75, 1.5, [$f'$], c.orange)
  let os = (paint: c.orange, thickness: 1.5pt)
  curve(x => (X + x * sx, calc.exp(x) * sy), -2.6, 0, n: 90, stroke: os)
  curve(x => (X + x * sx, -calc.exp(-x) * sy), 0, 2.6, n: 90, stroke: os)
  line((X, sy), (X, -sy), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dotted"))
  content((X + 0.1, sy + 0.02), anchor: "west", lab(size: 8pt, fill: c.sub)[$a$])
  content((X - 0.1, -sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$-a$])
})

// 図2：台形の山 p（上）、p'（中）、p''（下、デルタ関数の矢印）。b = 1、c = 2.2
#let fig-k08b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let (b, q) = (1.0, 2.2)
  let ys = (0, -2.35, -4.95)
  for x in (-q, -b, b, q) {
    line((x * sx, 1.15), (x * sx, ys.at(2) - 1.1), stroke: (paint: c.line, thickness: 0.5pt, dash: "dashed"))
  }
  let hh = 3.75
  k08-ax(0, ys.at(0), hh, 1.5, 0.15, [$p$], c.blue)
  line((-2.7 * sx, 0), (-q * sx, 0), (-b * sx, 1.1), (b * sx, 1.1), (q * sx, 0), (2.7 * sx, 0), stroke: (paint: c.blue, thickness: 1.5pt))
  content((0.1, 1.12), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$1$])
  k08-ax(0, ys.at(1), hh, 0.95, 0.8, [$p'$], c.orange)
  let os = (paint: c.orange, thickness: 1.5pt)
  let s = 0.62
  let y1 = ys.at(1)
  line((-2.7 * sx, y1), (-q * sx, y1), stroke: os)
  line((-q * sx, y1 + s), (-b * sx, y1 + s), stroke: os)
  line((-b * sx, y1), (b * sx, y1), stroke: os)
  line((b * sx, y1 - s), (q * sx, y1 - s), stroke: os)
  line((q * sx, y1), (2.7 * sx, y1), stroke: os)
  content((-(b + q) / 2 * sx, y1 + s + 0.07), anchor: "south", lab(size: 8pt, fill: c.orange)[$1 \/ (c - b)$])
  content(((b + q) / 2 * sx, y1 - s - 0.07), anchor: "north", lab(size: 8pt, fill: c.orange)[$-1 \/ (c - b)$])
  k08-ax(0, ys.at(2), hh, 1.1, 0.95, [$p''$], c.red)
  let y2 = ys.at(2)
  for (x, sg) in ((-q, 1), (-b, -1), (b, -1), (q, 1)) {
    arr((x * sx, y2), (x * sx, y2 + sg * 0.85), color: c.red, w: 1.4pt)
    if sg > 0 { content((x * sx + 0.14, y2 + 0.72), anchor: "west", lab(size: 8pt, fill: c.red)[$1 \/ (c - b)$]) }
    else { content((x * sx + (if x < 0 { -0.14 } else { 0.14 }), y2 - 0.72), anchor: if x < 0 { "east" } else { "west" }, lab(size: 8pt, fill: c.red)[$-1 \/ (c - b)$]) }
  }
  for (x, t) in ((-q, [$-c$]), (-b, [$-b$]), (b, [$b$]), (q, [$c$])) {
    content((x * sx, y2 - 1.15), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
})

#solution([8], level: "kihon", title: [折れ線を2回微分する], aim: [角を「傾きの飛び」と読みかえてデルタ関数で書き、微分の性質だけで、積分をせずに変換を求めること。], fuda: "10-6, 10-8", back: [第6節の微分の性質、第8節の値が飛ぶ関数の導関数])[
  #plan[角のある関数を1回微分すると、値が飛ぶ関数になります。もう1回微分すると、飛びのところにデルタ関数が出ます。デルタ関数の変換は指数関数1つなので、$f''$ の変換は計算なしに書けます。それが $(ii k)^2 tilde(f) = -k^2 tilde(f)$ に等しいことから、$tilde(f)$ を求めます。]
  #solve[
    #strong[(1)]　$x > 0$ では $f = upright(e)^(-a x)$ で $f' = -a upright(e)^(-a x)$、$x < 0$ では $f = upright(e)^(a x)$ で $f' = a upright(e)^(a x)$ です（図1）。

    $x != 0$ では、もう1回微分すると、どちらの側でも $a^2$ がかかって $a^2 f$ に戻ります。$x = 0$ では、$f'$ の値が左の $a$ から右の $-a$ に飛びます。飛びは、右の値から左の値を引いて $-a - a = -2 a$ なので、$f''$ には $-2 a delta(x)$ が含まれます。合わせると、求める式になります。
    $ f'' = a^2 f - 2 a delta(x) $
    #kotae[$x != 0$ では $f'' = a^2 f$。$x = 0$ で $f'$ が $-2 a$ だけ飛ぶので、$-2 a delta(x)$ が加わる。グラフは図1。]

    #zu([1], fig-k08a, [$f = upright(e)^(-a |x|)$（左）と $f'$（右）。$f$ の $x = 0$ の角は、$f'$ では値の飛び（$a$ から $-a$ へ）になる。])

    #strong[(2)]　$f''$ の変換は、微分を2回したので $(ii k)^2 tilde(f) = -k^2 tilde(f)$ です。$delta(x)$ の変換は1なので、(1) の両辺を変換すると
    $ -k^2 tilde(f) = a^2 tilde(f) - 2 a $
    です。$tilde(f)$ を左辺に集めて、両辺に $-1$ をかけると $(k^2 + a^2) tilde(f) = 2 a$ なので、次のように求まります。
    $ tilde(f)(k) = (2 a) / (a^2 + k^2) $
    #kotae[$tilde(f)(k) = 2 a \/ (a^2 + k^2)$。]

    #strong[(3)]　$p$ の傾きは、$-c < x < -b$ で、幅 $c - b$ のあいだに1だけ上がるので $1 \/ (c - b)$、$b < x < c$ で $-1 \/ (c - b)$、ほかでは0です。$p'$ は、4つの点で値が飛びます。右の値から左の値を引くと、$x = plus.minus c$ では $+1 \/ (c - b)$、$x = plus.minus b$ では $-1 \/ (c - b)$ です（図2）。飛びのほかでは $p'$ は一定なので、$p''$ はデルタ関数だけになります。
    $ p'' = 1 / (c - b) [delta(x + c) - delta(x + b) - delta(x - b) + delta(x - c)] $

    #zu([2], fig-k08b, [上から $p$、$p'$、$p''$。$p$ の折れ曲がる点が $p'$ では値の飛びに、$p''$ ではデルタ関数（矢印。そえた式は面積）になる。])

    両辺を変換します。左辺は $-k^2 tilde(p)$、右辺は $upright(e)^(ii k c) + upright(e)^(-ii k c) = 2 cos k c$ などを使って
    $ -k^2 tilde(p) = 1 / (c - b) (upright(e)^(ii k c) - upright(e)^(ii k b) - upright(e)^(-ii k b) + upright(e)^(-ii k c)) = (2 (cos k c - cos k b)) / (c - b) $
    です。$k != 0$ として、両辺を $-k^2$ で割ると、次のようになります。
    $ tilde(p)(k) = (2 (cos k b - cos k c)) / ((c - b) k^2) $
    #kotae[$tilde(p)(k) = 2 (cos k b - cos k c) \/ ((c - b) k^2)$。グラフは図2。]
  ]
  #verify(
    limit: [$k -> 0$ では、$cos u approx 1 - u^2 \/ 2$ から $cos k b - cos k c approx k^2 (c^2 - b^2) \/ 2$ なので、$tilde(p) -> (c^2 - b^2) \/ (c - b) = b + c$ です。台形の面積（上底 $2 b$、下底 $2 c$、高さ1）と一致します。
      また、$b -> 0$ とすると、三角形の山の変換 $2 (1 - cos k c) \/ (c k^2)$ になります。$c -> b$ とすると、$(cos k b - cos k c) \/ (c - b)$ が $-cos k x$ の $x = b$ での傾き $k sin k b$ に近づくので、四角い山の変換 $2 sin(k b) \/ k$ になります。],
    other: [(2) の答えは、$k = 0$ で $2 \/ a$ です。$f$ のグラフの面積は $2 integral_0^infinity upright(e)^(-a x) dif x = 2 \/ a$ で、一致します。],
  )
  #pitfall[
    #slip([(1) で、$x = 0$ の角を忘れて $f'' = a^2 f$ とする], [$x != 0$ の計算だけでは、$x = 0$ での傾きの飛びが抜けます。], [変換すると $(k^2 + a^2) tilde(f) = 0$ で、$tilde(f) = 0$ になります。0でない関数の変換が0になるのは、おかしいとわかります。])
    #slip([飛びの符号を逆にして $+2 a delta(x)$ とする], [飛びは「右の値から左の値を引いたもの」です。$f'$ は、正から負へ下がっています。], [$tilde(f) = -2 a \/ (a^2 + k^2)$ となり、$k = 0$ の値が負になります。$f$ のグラフの面積は正なので、合いません。])
    #slip([(3) で、4つのデルタ関数の符号をどれか1つまちがえる], [傾きが増える $x = plus.minus c$ では正、傾きが減る $x = plus.minus b$ では負です。], [$p'$ は両端で0なので、4つの面積の和は0のはずです。1つでも符号が違うと、和が0になりません。])
  ]
  #further[どんな折れ線の山でも、$tilde(f)(k)$ は、「折れ曲がる点 $x_j$ での傾きの変わり方」に $upright(e)^(-ii k x_j)$ をかけて足し、$-k^2$ で割ったものになります。折れ曲がる場所と、傾きの変わり方だけで、変換が決まります。分母の $k^2$ は、角のある形の変換が $1 \/ k^2$ のように小さくなることを表しています。]
]
