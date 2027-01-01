#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左は p1、p2、p3（h = 1）。右は（ア）の速さ。3点を通る2次式（青）と折れ線（橙）
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左
  let (sx, sy) = (1.75, 1.7)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.25 * sx, 0), (1.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.35), (0, 1.32 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for (k, t) in ((-1, [$-h$]), (1, [$h$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.32), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((-0.1, -0.32), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$0$])
  content((-0.1, sy + 0.06), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$1$])
  line((-sx, sy), (sx, sy), stroke: (paint: c.line, thickness: 0.5pt))
  fplot(x => x * (x - 1) / 2, -1, 1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(x => 1 - x * x, -1, 1, sx: sx, sy: sy, stroke: (paint: c.red, thickness: 1.3pt, dash: "dashed"))
  fplot(x => x * (x + 1) / 2, -1, 1, sx: sx, sy: sy, stroke: (paint: c.green, thickness: 1.3pt, dash: "dotted"))
  content((-sx - 0.1, sy), anchor: "east", lab(fill: c.blue)[$p_1$])
  content((0.1, sy + 0.06), anchor: "south-west", lab(fill: c.red)[$p_2$])
  content((sx + 0.1, sy), anchor: "west", lab(fill: c.green)[$p_3$])
  // 右
  let ox = 4.7
  let (tx, ty) = (0.55, 0.13)
  let q(t) = 15 + 1.5 * (t - 4) - 0.1875 * (t - 4) * (t - 4)
  let P(t, v) = (ox + t * tx, v * ty)
  let area = range(0, 41).map(i => P(8 * i / 40, q(8 * i / 40)))
  line(P(0, 0), ..area, P(8, 0), close: true, fill: c.blue-l, stroke: none)
  line(P(-0.3, 0), P(8.9, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(P(0, -1.5), P(0, 20.5), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(9.0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[時刻（s）])
  content(P(0, 20.9), anchor: "south", lab(size: 8pt, fill: c.sub)[速さ（m/s）])
  for t in (4, 8) {
    line(P(t, 0), P(t, q(t)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content(P(t, -1.0), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  for v in (6, 15, 18) {
    line((ox - 0.06, v * ty), (ox + 0.06, v * ty), stroke: st)
    content((ox - 0.12, v * ty), anchor: "east", lab(size: 8pt, fill: c.sub)[#v])
  }
  line(..area, stroke: (paint: c.blue, thickness: 1.4pt))
  line(P(0, 6), P(4, 15), P(8, 18), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for (t, v) in ((0, 6), (4, 15), (8, 18)) { circle(P(t, v), radius: 0.07, fill: c.ink, stroke: none) }
})

#solution([4], level: "kihon", title: [成分が、測った値になる基底], aim: [使いみちに合わせて基底を自分で作ること。1次独立であることと次元から、基底だと言うこと。], fuda: "8-4", back: [第4節の1次独立の定義、基底と成分、次元がわかっているときの基底の確かめ方])[
  #plan[0になる点が2つ決まっているので、因数分解した形から $p_1$ などを作れます。3次元の空間では、1次独立な3つのベクトルは基底になるので、確かめるのは1次独立だけです。$x = -h$、$0$、$h$ を代入すると、線形結合の係数が1つずつ取り出せます。(3) は、線形結合の積分が、積分の線形結合であることを使います。]
  #solve[
    #strong[(1)]　$p_1$ は $x = 0$ と $x = h$ で0になる2次式なので、$p_1 = a x (x - h)$ とおけます。$x = -h$ での値は $a (-h)(-2 h) = 2 a h^2$ です。これが1なので、$a = 1 \/ (2 h^2)$ です。

    $p_2$ は $x = plus.minus h$ で0なので、$p_2 = b (x + h)(x - h) = b (x^2 - h^2)$ とおけます。$x = 0$ での値 $-b h^2$ が1なので、$b = -1 \/ h^2$ です。$p_3$ は $x = -h$ と $x = 0$ で0なので、$p_1$ と同じように決まります。
    $ p_1 = (x (x - h)) / (2 h^2), quad p_2 = 1 - x^2 / h^2, quad p_3 = (x (x + h)) / (2 h^2) $
    #kotae[$p_1 = x (x - h) \/ (2 h^2)$、$p_2 = 1 - x^2 \/ h^2$、$p_3 = x (x + h) \/ (2 h^2)$。]

    #strong[(2)]　零ベクトル（どの $x$ でも0の多項式）になる線形結合を
    $ c_1 p_1 (x) + c_2 p_2 (x) + c_3 p_3 (x) = 0 $
    とします。$x = -h$ を入れると、$p_1$ だけが1で、ほかは0なので、$c_1 = 0$ です。$x = 0$ を入れると $c_2 = 0$、$x = h$ を入れると $c_3 = 0$ です。だから、3つは1次独立です。この空間は3次元なので、1次独立な3つは基底になります。

    基底なので、どの $q(x)$ も $q = c_1 p_1 + c_2 p_2 + c_3 p_3$ と書けます。同じように $x = -h$、$0$、$h$ を入れると、$q(-h) = c_1$、$q(0) = c_2$、$q(h) = c_3$ です。成分を求めるのに、連立方程式を解く必要はありません。
    #kotae[3点の値を入れると係数が1つずつ残るので、1次独立。3次元なので基底。\ 同じ代入から、$q$ の成分は $(q(-h), q(0), q(h))$。]

    #strong[(3)]　(2) から $q = q(-h) p_1 + q(0) p_2 + q(h) p_3$ です。定積分は、足し算と数倍がそのまま外に出るので、$p_1$、$p_2$、$p_3$ の積分がわかれば十分です。$-h$ から $h$ までの積分では、$x$ の項は0になり、$x^2$ の項は $2 h^3 \/ 3$ になるので
    $ integral_(-h)^h p_1 dif x = 1 / (2 h^2) dot (2 h^3) / 3 = h / 3, quad integral_(-h)^h p_2 dif x = 2 h - 1 / h^2 dot (2 h^3) / 3 = (4 h) / 3 $
    です。$p_3$ も、$p_1$ と $x$ の項の符号が違うだけなので、$h \/ 3$ です。3つの成分をかけて足し、$h \/ 3$ でくくります。
    $ integral_(-h)^h q(x) dif x = h / 3 q(-h) + (4 h) / 3 q(0) + h / 3 q(h) = h / 3 [q(-h) + 4 q(0) + q(h)] $
    #kotae[$p_1$、$p_2$、$p_3$ の積分は $h \/ 3$、$4 h \/ 3$、$h \/ 3$。成分をかけて足すと、示す式になる。]

    #strong[(4)]　（ア）真ん中の時刻を $x = 0$ とすると、$h = 4.0$~s です。速さの積分が距離なので
    $ 4.0 / 3 times (6 + 4 times 15 + 18) = 4.0 / 3 times 84 = 112 $
    で、およそ 112 m です。折れ線では、台形2つの面積の和で
    $ (6 + 15) / 2 times 4.0 + (15 + 18) / 2 times 4.0 = 42 + 66 = 108 $
    となり、108 m です。測った値では、前半の 4.0 s で 9 m/s、後半で 3 m/s 速くなっていて、速くなり方がゆるんでいます。3点を通る2次式のグラフは、折れ線より上にふくらむので、見積もりが 4 m 大きくなります（図1の右）。

    （イ）真ん中を基準にして $x = 3 \/ 2 + s$ とおくと、$s$ は $-1 \/ 2$ から $1 \/ 2$ まで動くので、$h = 1 \/ 2$ として (3) の式が使えます。$x = 1$、$3 \/ 2$、$2$ での値は、$1$、$2 \/ 3$、$1 \/ 2$ です。
    $ integral_1^2 (dif x) / x approx (1 \/ 2) / 3 (1 + 4 times 2 / 3 + 1 / 2) = 1 / 6 times 25 / 6 = 25 / 36 approx 0.694 $
    正しい値 0.693 とのずれは、約 0.001、割合では約 0.2% です。3点の値だけで、ここまで近づきます。
    #kotae[（ア）約 112 m。折れ線の見積もり 108 m より 4 m 大きい。\ （イ）$25 \/ 36 approx 0.694$。$ln 2$ とのずれは約 0.2%。]
  ]
  #zu([1], fig-k04, [左：$p_1$（青の実線）、$p_2$（赤の破線）、$p_3$（緑の点線）。3点のうち1点だけで1になる。右：（ア）の速さ。3点を通る2次式（青）の下の面積（水色）が 112 m、折れ線（橙の破線）の下の面積が 108 m。])
  #verify(
    unit: [$p_1$、$p_2$、$p_3$ は、$x$ と $h$ が同じ単位なので、単位のない数です。成分が $q$ と同じ単位をもち、(3) の右辺は（$h$ の単位）×（$q$ の単位）で、左辺とそろいます。],
    number: [$q = 1$ なら、右辺は $(h \/ 3) times 6 = 2 h$ で、区間の長さです。$q = x^2$ なら、右辺は $(h \/ 3)(h^2 + 0 + h^2) = 2 h^3 \/ 3$ で、直接の積分と一致します。],
  )
  #pitfall[
    - （ア）で、$h$ に全体の時間 8.0 s を入れる→$h$ は、真ん中から端までの長さです。→答えが 224 m になります。いちばん速い 18 m/s で走り続けても $18 times 8.0 = 144$~m なので、大きすぎると気づけます。
    - 3つの値のふつうの平均に、区間の長さをかける→（ア）では $13 times 8.0 = 104$~m になります。真ん中の値は、両どなりの区間を受け持つので、端より重く数えます。→$q = x^2$ で確かめると、正しい $2 h^3 \/ 3$ の2倍の $4 h^3 \/ 3$ になり、合いません。
  ]
  #further[(3) の式は、3次の多項式でも、ちょうど成り立ちます。$x^3$ の積分は $-h$ から $h$ で0になり、右辺も $(h \/ 3)(-h^3 + 0 + h^3) = 0$ だからです。長い区間を細かく分けて、この式をくり返し使う方法は、第63巻第6節「数値微分と数値積分」で扱います。]
]
