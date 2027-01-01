#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の例題「電波を使ったスピード測定器」と確認問題7.4 は、正面ではね返る電波の振動数だけ（(1+β)/(1−β) 倍）。ここは斜めに当たる光で、向きも変わる。反射の法則がそのままの形では成り立たないこと、S だけで数えても同じ答えになること、遠ざかる鏡では光が鏡と同じ側へ進む場合があることまで追う。

// 図1：場面（鏡の面、法線、当たる光、角 θ、鏡の速度）。はね返る光は描かない
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 鏡
  line((0, -1.35), (0, 1.6), stroke: 2pt + c.ink)
  for k in range(10) {
    let y = -1.25 + 0.3 * k
    line((0, y), (-0.16, y - 0.14), stroke: 0.5pt + c.sub)
  }
  content((-0.28, -1.2), anchor: "east", lab(size: 8pt)[鏡])
  // 法線
  line((0, 0), (3.0, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[法線（光の来る側へ向ける）])
  // 当たる光
  arr((1.8, 2.4 * 0.75), (0.03, 0.04), color: c.orange, w: 1.3pt)
  content((1.86, 1.72), anchor: "west", lab(size: 8pt, fill: c.orange)[当たる光（振動数 $f$）])
  let a = calc.atan2(3, 4 * 0.75)
  arc((0, 0), start: 0deg, stop: a, radius: 0.7, anchor: "origin", stroke: (paint: c.ink, thickness: 0.7pt))
  content((0.82 * calc.cos(a / 2), 0.82 * calc.sin(a / 2)), anchor: "west", lab(size: 8pt)[$theta$])
  // 鏡の速度
  arr((0, -0.85), (1.05, -0.85), color: c.red, w: 1.1pt)
  content((1.12, -0.85), anchor: "west", lab(size: 8pt, fill: c.red)[(1) の鏡の速度 $V$])
})

#problem([4], level: "hatten", title: [動く鏡は、光をどこへ、どんな色で返すか], display: [動く鏡は、光をどこへ、\ どんな色で返すか], fuda: "29-3, 29-4, 29-7, 24-1", time: [75分], types: ([長い計算], [作図]))[
  平らな広い鏡が、面に垂直な向き（法線の向き）に、慣性系 S に対して一定の速さ $V$ で動いています。$beta = V \/ c$ とします（$c$ は真空中の光の速さ）。そこへ、振動数 $f$ の平面の光の波が、法線となす角 $theta$ で当たります（図1）。

  鏡と一緒に動く慣性系では、光は、振動数を変えずに、反射の法則のとおりにはね返ります。S で測った、はね返った光の振動数を $f_upright(r)$ とし、進む向きは、鏡から光の来る側へ立てた法線から測った角 $theta_upright(r)$ で表します。角と振動数は、とくに断らないかぎり、S で測った値です。

  #zu([1], fig1, [鏡に斜めに当たる光。法線は、鏡の面から光の来る側へ向ける。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　鏡が、光に向かって $beta = 1 \/ 3$ で近づいています。$cos theta = 3 \/ 5$ のとき、$cos theta_upright(r)$ と $f_upright(r)$ を求めなさい。また、一般の $beta$ と $theta$ について、$f_upright(r)$ を $f$、$beta$、$theta$ で表しなさい。],
    [(2)　慣性系を乗りかえなくても、S の中だけで、はね返る向きと振動数は決まります。鏡の面の上で、当たる波の山と、離れていく波の山を数え、$f$、$theta$、$f_upright(r)$、$theta_upright(r)$ のあいだの条件を2つ見つけて、(1) の数値を確かめなさい。また、その2つの条件から、$tan(theta_upright(r) \/ 2)$ を $beta$ と $tan(theta \/ 2)$ で表しなさい。],
    [(3)　鏡が $beta = 1 \/ 2$ で、光から遠ざかっています。$cos theta = 3 \/ 5$ のとき、はね返った光の向きと振動数を求め、鏡の速度と、当たる光、はね返った光の向きを図にかきなさい。一般の $beta$ で遠ざかる鏡では、はね返った光が、鏡の動く側へ向かって進むことがあるのは、$cos theta$ がどんな範囲のときですか。その光も鏡から離れていくことを確かめなさい。],
  )
]
