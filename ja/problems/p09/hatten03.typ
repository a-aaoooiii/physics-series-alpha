#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：第7節 ステップ2・4と確認問題7.4・8.2 は、ばねで直接つないだ2つの振り子のうなり。例題「ばねでつながれた2つの原子」は2つの物体。ここは振り子どうしがつながっておらず、支える台車が動くことで伝わる。質量の違う3つの物体で直交を使い、最後に台車だけの抵抗で1つの基準振動だけが残ることを、エネルギーと保存量から示す。

// 図1：レールの上の台車（橙）と2つの振り子（青）。破線がつり合いの位置
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let X = 0.75
  let s1 = 1.45
  let s2 = 0.4
  let L = 2.0
  let d = 1.85
  let yb = 0.2
  let dash = (paint: c.sub, thickness: 0.6pt, dash: "dashed")
  // レール
  line((-3.8, 0), (4.6, 0), stroke: (paint: c.ink, thickness: 1.2pt))
  // 台車
  rect((X - 2.4, yb), (X + 2.4, yb + 0.42), fill: c.orange-l, stroke: (paint: c.orange, thickness: 0.9pt))
  content((X + 0.85, yb + 0.21), lab(size: 8.5pt, fill: c.orange)[台車 $m_0$])
  for w in (-2.15, 2.15) { circle((X + w, 0.1), radius: 0.1, fill: white, stroke: (paint: c.orange, thickness: 0.9pt)) }
  // 台車の真ん中とそのつり合いの位置
  line((0, -0.1), (0, 1.25), stroke: dash)
  line((X, yb + 0.42), (X, 1.25), stroke: (paint: c.orange, thickness: 0.6pt))
  arr((0, 1.05), (X, 1.05), color: c.orange, w: 1pt)
  content((X + 0.08, 1.05), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$X$])
  // 振り子
  for (k, px, s) in ((1, -d, s1), (2, d, s2)) {
    let bx = px + s
    let piv = (px + X, yb)
    let by = yb - calc.sqrt(L * L - (s - X) * (s - X))
    line((px, yb - 0.35), (px, yb - L - 0.5), stroke: dash)
    line(piv, (bx, by), stroke: (paint: c.ink, thickness: 0.8pt))
    circle(piv, radius: 0.045, fill: c.ink, stroke: none)
    circle((bx, by), radius: 0.15, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.9pt))
    arr((px, yb - L - 0.32), (bx, yb - L - 0.32), color: c.blue, w: 1pt, s: if k == 1 { 0.55 } else { 0.4 })
    content((bx + 0.08, yb - L - 0.34), anchor: "west", lab(size: 8.5pt, fill: c.blue)[$s_#k$])
    content((bx + 0.24, by), anchor: "west", lab(size: 8.5pt, fill: c.blue)[おもり#k])
  }
  content(((d + X + d + s2) / 2 + 0.14, yb - 1.0), anchor: "west", lab(size: 8.5pt)[$ell$])
})

#problem([3], level: "hatten", title: [台車につるした2つの振り子：最後に残るゆれ], fuda: "9-6, 9-7, 9-8, 5-1", time: [90分], types: ([長い計算], [説明]))[
  水平でなめらかなレールの上を、質量 $m_0$ の台車が動きます。台車から、長さ $ell$ の軽い糸の先に質量 $m$ のおもりをつけた同じ振り子を、間をあけて2つつるします（図1）。おもりは、レールに沿った鉛直な面の中だけで振れ、たがいにぶつからないとします。

  つり合いの位置からの水平なずれを、台車は $X$、2つのおもりは $s_1$、$s_2$ とします。どれも床から見たもので、右向きを正とします。重力加速度の大きさを $g$ とします。振れの角は小さく、その1次までを考えます。このとき、おもりの上下の動きは無視でき、糸の張力の大きさは $m g$ としてかまいません。

  #zu([1], fig1, [レールの上の台車と2つの振り子。破線は、台車の真ん中と2つのおもりの、つり合いの位置。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　台車と2つのおもりの運動方程式を書き、基準振動の形 $(X, s_1, s_2)$ と角振動数を、すべて求めなさい。また、どの2つの形も、質量をかけた内積で直交することを確かめなさい。],
    [(2)　おもり1だけを $a$ ずらし、台車とおもり2はつり合いの位置のままにして、3つとも静かにはなします。$m_0 = 100 m$ のとき、ゆれがはじめておもり2に移りきるまでに、おもり1はおよそ何回往復しますか。],
    [(3)　今度は、台車の車輪に、台車の速度に比例する抵抗 $-c X'$ がはたらきます（$c$ は正の定数）。ほかに抵抗はありません。(2) と同じ始め方をして、長い時間がたったあとに残る動きを求めなさい。そのときのエネルギーは、はじめの何倍ですか。また、その答えが $m_0$ や $c$ の値で変わるかどうかも答えなさい（$m_0$ は $100 m$ とは限りません）。],
  )
]
