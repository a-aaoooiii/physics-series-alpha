#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：D（紫の破線）と ε0E（青の実線）。縦軸の単位は ρf w、横軸は x/w。εr = 4、h = 2w
#let fig-k03a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.4, 2.4)
  rect((0, 0), (sx, sy * 1.18), fill: c.red.lighten(88%), stroke: none)
  rect((sx, 0), (2 * sx, sy * 1.18), fill: c.green.lighten(88%), stroke: none)
  xy-axes(x0: 0, x1: 3, y0: 0, y1: 1.18, sx: sx, sy: sy, xl: [$x$], yl: [], pad: 0.3)
  for (x, t) in ((1, [$w$]), (2, [$h = 2 w$]), (3, [$3 w$])) {
    line((x * sx, -0.06), (x * sx, 0.06), stroke: (paint: c.sub, thickness: 0.5pt))
    content((x * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((-0.12, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  for (y, t) in ((0.25, [$rho_upright(f) w \/ 4$]), (1, [$rho_upright(f) w$])) {
    line((-0.06, y * sy), (0.06, y * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.14, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((2 * sx, 0), (2 * sx, sy * 1.18), stroke: (paint: c.green, thickness: 0.8pt))
  line((0, 0), (sx, 0.25 * sy), (2 * sx, 0.25 * sy), stroke: (paint: c.blue, thickness: 1.5pt))
  line((2 * sx, 0.25 * sy), (2 * sx, sy), stroke: (paint: c.blue, thickness: 0.8pt, dash: "dotted"))
  line((2 * sx, sy - 0.035), (3 * sx, sy - 0.035), stroke: (paint: c.blue, thickness: 1.5pt))
  line((0, 0), (sx, sy + 0.035), (3 * sx, sy + 0.035), stroke: (paint: c.purple, thickness: 1.5pt, dash: "dashed"))
  content((1.35 * sx, sy + 0.1), anchor: "south", lab(fill: c.purple)[$D$])
  content((1.5 * sx, 0.25 * sy + 0.08), anchor: "south", lab(fill: c.blue)[$epsilon_0 E$])
  content((2.5 * sx, sy - 0.12), anchor: "north", lab(fill: c.blue)[$epsilon_0 E = D$])
  content((0.5 * sx, 1.2 * sy), anchor: "south", lab(size: 8pt, fill: c.red)[電荷の層])
  content((1.5 * sx, 1.2 * sy), anchor: "south", lab(size: 8pt, fill: c.green)[誘電体だけ])
  content((2.5 * sx, 1.2 * sy), anchor: "south", lab(size: 8pt)[真空])
})

#solution([3], level: "kihon", title: [電荷を埋めこんだ板：分極電荷はどこに現れるか], aim: [自由な電荷だけで $bold(D)$ を決め、そこから電場・分極・分極電荷の順に求めること。分極電荷が、自由な電荷のある場所と、誘電体の表面にだけ現れることをつかむこと。], fuda: "22-2, 22-3, 17-5", back: [第2節の分極電荷、第3節の $op("div") bold(D) = rho_upright(f)$ と $bold(D) = epsilon bold(E)$、第17巻第5節の広い板の電場])[
  #plan[わかっているのは自由な電荷だけなので、まず $bold(D)$ を求めます。$bold(P) = bold(D) - epsilon_0 bold(E)$ を $bold(D)$ だけで書けば、分極電荷は、$bold(P)$ の発散（内部）と法線成分（表面）から出ます。(1) を先に示しておくと、内部の分極電荷は自由な電荷と同じ場所にしかないとわかり、残りが表面にあることも見通せます。]
  #solve[
    #strong[(1)]　線形な誘電体では $bold(D) = epsilon_upright(r) epsilon_0 bold(E)$ なので、$epsilon_0 bold(E) = bold(D) \/ epsilon_upright(r)$ です。これを分極の式に入れて、$bold(P)$ を $bold(D)$ だけで書きます。
    $ bold(P) = bold(D) - epsilon_0 bold(E) = (1 - 1 / epsilon_upright(r)) bold(D) $
    $epsilon_upright(r)$ は場所によらない数なので、発散をとるとき、かっこは外に出せます。$op("div") bold(D) = rho_upright(f)$ を使うと
    $ rho_upright(b) = -op("div") bold(P) = -(1 - 1 / epsilon_upright(r)) op("div") bold(D) = -(1 - 1 / epsilon_upright(r)) rho_upright(f) $
    となります。$w < abs(x) < h$ では $rho_upright(f) = 0$ なので、$rho_upright(b)$ も0です。
    #kotae[$bold(P) = (1 - 1 \/ epsilon_upright(r)) bold(D)$ の発散から示せる。$w < abs(x) < h$ に分極電荷はない。]

    #strong[(2)]　板は広く、電荷は左右対称なので、$bold(D)$ は $x$ の向きで、大きさは $x$ だけで決まり、左右で逆向きです。$-x$ から $x$ までの、底面積 $A$ の箱をとると、2つの底面から出る流束の合計は $2 D A$ です。これが、箱の中の自由な電荷に等しくなります。

    $0 < x < w$ では、箱の中の自由な電荷は $rho_upright(f) times 2 x A$、$x > w$ では $rho_upright(f) times 2 w A$ です。$2 A$ で割ると
    $ D = rho_upright(f) x quad (0 < x < w), quad D = rho_upright(f) w quad (x > w) $
    です。$D$ は、板の面 $x = h$ を越えても変わりません。電場は、板の中では $epsilon_upright(r) epsilon_0$ で、板の外では $epsilon_0$ で割ります。
    $ E = (rho_upright(f) x) / (epsilon_upright(r) epsilon_0) quad (0 < x < w), quad E = (rho_upright(f) w) / (epsilon_upright(r) epsilon_0) quad (w < x < h), quad E = (rho_upright(f) w) / epsilon_0 quad (x > h) $
    $epsilon_upright(r) = 4$ では、板の中の $epsilon_0 E$ は $D$ の $1 \/ 4$ で、面 $x = h = 2 w$ で4倍に跳びます（図2）。
    #kotae[層の中：$D = rho_upright(f) x$、$E = rho_upright(f) x \/ (epsilon_upright(r) epsilon_0)$。層の外で板の中：$D = rho_upright(f) w$、$E = rho_upright(f) w \/ (epsilon_upright(r) epsilon_0)$。\ 板の外：$D = rho_upright(f) w$、$E = rho_upright(f) w \/ epsilon_0$。グラフは図2。]
    #zu([2], fig-k03a, [$D$（紫の破線）と $epsilon_0 E$（青）。$D$ は、誘電体の表面 $x = h$ を越えてもつながる。$epsilon_0 E$ は、板の中では $D$ の $1 \/ 4$ で、表面で跳ぶ。])

    #strong[(3)]　(1) の途中の式から、面 $x = h$ のすぐ内側の分極は $P = (1 - 1 \/ epsilon_upright(r)) rho_upright(f) w$ で、右向きです。板から外へ向かう法線も右向きなので、分極電荷の面密度は $+(1 - 1 \/ epsilon_upright(r)) rho_upright(f) w$ です。

    面 $x = -h$ では、分極は左向きで、板から外へ向かう法線も左向きです。だから面密度は同じ値で、やはり正です。

    面積あたりの分極電荷を合計します。内部の分は、密度 $rho_upright(b)$ に層の厚さ $2 w$ をかけたものです。2つの面の分と足すと、0になります。
    $ -(1 - 1 / epsilon_upright(r)) rho_upright(f) times 2 w + 2 times (1 - 1 / epsilon_upright(r)) rho_upright(f) w = 0 $

    広い平らな層の電荷が外につくる電場は、面積あたりの電荷の合計だけで決まり、層の中のどこに電荷があるかにはよりません。分極電荷の合計は0なので、板の外には電場をつくりません。残るのは、自由な電荷の電場だけです。
    #kotae[どちらの面も $+(1 - 1 \/ epsilon_upright(r)) rho_upright(f) w$。内部の $-2 (1 - 1 \/ epsilon_upright(r)) rho_upright(f) w$ と合わせて0。\ 平らに広がった分極電荷は、合計が0なので、板の外に電場をつくらないから。]
  ]
  #verify(
    unit: [$rho_upright(f) w$ の単位は $"C/m"^3$ に m をかけた $"C/m"^2$ で、$D$ とも面電荷密度ともそろいます。],
    limit: [$epsilon_upright(r) = 1$ なら、分極電荷はどこにもなく、$epsilon_0 E = D$ です。$epsilon_upright(r) -> infinity$ では、板の中の電場が0になり、$rho_upright(f) w$ の電荷が両面に現れます。導体に電荷を入れたときの、電荷がすべて表面に移った姿と同じです。],
    number: [図2の跳びを、すべての電荷を数えたガウスの法則で確かめます。面 $x = h$ での $epsilon_0 E$ の跳びは $rho_upright(f) w - rho_upright(f) w \/ 4 = 3 rho_upright(f) w \/ 4$ です。(3) の面密度に $epsilon_upright(r) = 4$ を入れた値と一致します。],
  )
  #pitfall[
    #slip([$w < abs(x) < h$ には分極電荷がないので、分極も0だとする], [$rho_upright(b) = 0$ は、$bold(P)$ の発散が0ということです。$bold(P)$ そのものは、一様な値で残っています。], [面 $x = plus.minus h$ の分極電荷も0になり、合計が、$epsilon_upright(r) = 4$ で $-3 rho_upright(f) w \/ 2$ のまま残ります。中性の誘電体の分極電荷の合計は0のはずなので、気づけます。])
    #slip([面 $x = -h$ の分極電荷を、負とする], [法線をいつも $+x$ の向きにとっています。$sigma_upright(b) = bold(P) dot hat(bold(n))$ の $hat(bold(n))$ は、誘電体から外へ向かう向きです。], [2つの面の分が打ち消し合い、やはり合計が0になりません。左右対称な問題なのに、答えが左右で違うことからも、気づけます。])
  ]
  #further[(1) で $1 - 1 \/ epsilon_upright(r)$ を発散の外に出せたのは、誘電率が場所によらないからです。誘電率が場所で変わる誘電体では、$-bold(D) dot nabla (1 - 1 \/ epsilon_upright(r))$ という項が加わり、自由な電荷のない内部にも、分極電荷が現れます。標準2のケーブルが、その例です。]
]
