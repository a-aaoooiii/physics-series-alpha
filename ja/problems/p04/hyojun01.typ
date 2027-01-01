#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編の確認問題2.1(3)・2.3は、決まった1つの向きの成分をとる。ここは成分を2回続けてとり（風→帆に垂直な向き→船の進む向き）、いちばんよい帆の向きと、いちばんよい進む向きを自分で決める。

// 図1：真上から見たヨット。w（右向き）、帆に垂直な単位ベクトル n（w から 25°）、進む向き e（w から 95°）
#let fig-boat = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pt(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let ge = 95deg
  let an = 25deg
  // 風
  for y in (1.0, 0.35, -0.3, -0.95) {
    arr((-2.9, y), (-1.6, y), color: c.sub, w: 0.9pt)
  }
  content((-2.25, 1.12), anchor: "south", lab(size: 8pt, fill: c.sub)[風])
  // 船（船首は e の向き）
  let hull(s, h) = (h * calc.cos(ge) - s * calc.sin(ge), h * calc.sin(ge) + s * calc.cos(ge))
  line(hull(0, 1.35), hull(0.28, 0.75), hull(0.36, 0.0), hull(0.3, -0.9), hull(-0.3, -0.9), hull(-0.36, 0.0), hull(-0.28, 0.75), close: true, fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.8pt))
  // 帆（n に垂直な線）
  let sd = an + 90deg
  line(pt(1.05, sd), pt(-1.05, sd), stroke: (paint: c.green, thickness: 2.4pt))
  content((0.42, -1.12), anchor: "north-west", lab(fill: c.green)[帆（板）])
  // 角 γ
  arc((0, 0), start: 0deg, stop: ge, radius: 0.62, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content(pt(0.84, 62deg), anchor: "center", lab[$gamma$])
  // ベクトル
  arr((0, 0), (2.3, 0), color: c.blue, w: 1.3pt)
  content((2.38, 0), anchor: "west", lab(fill: c.blue)[$bold(w)$])
  arr((0, 0), pt(1.5, an), color: c.green, w: 1.3pt)
  content(pt(1.6, an), anchor: "west", lab(fill: c.green)[$hat(bold(n))$])
  arr((0, 0), pt(1.95, ge), color: c.orange, w: 1.3pt)
  content(pt(2.03, ge), anchor: "south", lab(fill: c.orange)[$hat(bold(e))$（船が進める向き）])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
})

#problem([1], level: "hyojun", title: [風上へ進むヨット], fuda: "4-1, 4-2", time: [35分], types: ([作図],))[
  海の上を、どこでも同じ速度 $bold(w)$（大きさ $w$）の風が吹いています。帆を張ったヨットの進み方を、真上から見た図（図1）の中で、次の模型で考えます。
  - 帆は1枚の平らな板とみなし、向きを自由に変えられます。帆に垂直な単位ベクトルを、$bold(w) dot hat(bold(n)) >= 0$ となる側へ向けて $hat(bold(n))$ とすると、帆が風から受ける力は $k (bold(w) dot hat(bold(n))) hat(bold(n))$ です（$k$ は正の定数）。
  - 船は、船首の向きの単位ベクトル $hat(bold(e))$ の向きにだけ進めます。帆の力のうち $hat(bold(e))$ に直交する部分は、船底の板が水から受ける力と打ち消し合います。
  - 船の速さが $v$ のとき、船は水から抵抗力 $-b v hat(bold(e))$ を受けます（$b$ は正の定数）。
  - 船は風よりずっと遅いので、動いている船に当たる風の速度も $bold(w)$ とみなします。
  $bold(w)$ から $hat(bold(e))$ まで測った角を $gamma$（$0 degree <= gamma <= 180 degree$）とします。

  #zu([1], fig-boat, [真上から見たヨット。風は $bold(w)$ の向きに吹く。帆は、単位ベクトル $hat(bold(n))$ に垂直な板。船は $hat(bold(e))$ の向きにだけ進める。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$gamma$ を決めておき、帆の向きだけを変えます。船を $hat(bold(e))$ の向きに進める力がいちばん大きくなる帆の向きを求め、そのときの力を $k$、$w$、$gamma$ で表しなさい。],
    [(2)　$gamma = 120 degree$、つまり、風が吹いてくるほうへ $60 degree$ の向きにも、船は進めます。このことを、$bold(w)$、$hat(bold(n))$、帆が受ける力、$hat(bold(e))$ を入れた図を描いて示しなさい。また、この模型で、帆をどう張っても前へ進めないのは、$gamma$ がいくらのときですか。],
    [(3)　(1) の向きに帆を張り、船は一定の速さになって進みます。風が吹いてくるほうへ近づく速さがいちばん大きくなる $gamma$ と、そのときの近づく速さを求めなさい。],
    [(4)　$k w \/ b = 2.0$~m/s とし（風の速さ $w$ は 10 m/s ほどです）、一定の速さになるまでの時間と、船の向きを変える時間は無視します。真の風上へ 900 m 離れた地点にいちばん早く着くには、どのように進めばよいですか。かかる時間を求め、真の風下へ 900 m まっすぐ進む時間と比べなさい。],
  )
]
