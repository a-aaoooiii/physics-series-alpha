#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：本編のフーリエ変換は、光が通るすき間の形に使う（確認問題5.1〜5.3、到達テスト5）。ここは、すき間を2つの点に決め、光を出す側の広がりにフーリエ変換を使って、縞が消える間隔から光源の大きさを逆算する。確認問題6.3(1) のレイリーの条件は、最後に比べるために使う。

// 図1：2つの穴（間隔 d）に、軸から角 β の向きに進む光が届き、レンズの焦点の面の θ の点で重なる
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let be = 14deg
  let th = 18deg
  let h = 0.62
  let xl = 1.05
  let F = 3.4
  // 軸
  line((-3.3, 0), (xl + F + 0.55, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // 波面と進む向き
  for k in range(4) {
    let s = -0.55 - 0.3 * k
    let cx = s * calc.cos(be)
    let cy = s * calc.sin(be)
    line((cx + 0.95 * calc.sin(be), cy - 0.95 * calc.cos(be)), (cx - 0.95 * calc.sin(be), cy + 0.95 * calc.cos(be)), stroke: (paint: c.blue, thickness: 0.6pt))
  }
  for y0 in (h, -h) {
    arr((-1.6, y0 - 1.6 * calc.tan(be)), (-0.12, y0 - 0.12 * calc.tan(be)), color: c.red, w: 0.9pt, s: 0.4)
  }
  // 板
  let wall = (paint: c.ink, thickness: 2pt)
  line((0, 1.35), (0, h + 0.07), stroke: wall)
  line((0, h - 0.07), (0, -h + 0.07), stroke: wall)
  line((0, -h - 0.07), (0, -1.35), stroke: wall)
  // レンズ
  let bul = 0.13
  arc((xl, -1.2), start: -28deg, stop: 28deg, radius: 1.2 / calc.sin(28deg), stroke: (paint: c.blue, thickness: 0.8pt))
  arc((xl, 1.2), start: 152deg, stop: 208deg, radius: 1.2 / calc.sin(28deg), stroke: (paint: c.blue, thickness: 0.8pt))
  // 出ていく光（角 θ）→ 焦点の面の1点
  let yP = F * calc.tan(th)
  for y0 in (h, -h) {
    let yl = y0 + xl * calc.tan(th)
    line((0, y0), (xl, yl), stroke: (paint: c.orange, thickness: 0.9pt))
    line((xl, yl), (xl + F, yP), stroke: (paint: c.orange, thickness: 0.9pt))
  }
  line((xl + F, -1.35), (xl + F, 1.35), stroke: (paint: c.sub, thickness: 1.4pt))
  circle((xl + F, yP), radius: 0.055, fill: c.orange, stroke: none)
  content((xl + F + 0.12, yP + 0.08), anchor: "north-west", lab(size: 8pt, fill: c.orange)[向き $theta$ の光が\ 集まる点])
  // 間隔 d
  line((0.22, -h), (0.22, h), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((0.3, -0.24), anchor: "west", lab(size: 8pt)[$d$])
  // 角 β
  let bx = -3.15
  arr((bx, 0), (bx + 1.35 * calc.cos(be), 1.35 * calc.sin(be)), color: c.red, w: 0.9pt, s: 0.4)
  arc((bx, 0), start: 0deg, stop: be, radius: 0.8, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((bx + 0.88, 0.115), anchor: "west", lab(size: 8pt)[$beta$])
  content((-1.0, 1.42), anchor: "south-east", lab(size: 8pt, fill: c.red)[光源の1点からの光])
  // 角 θ
  line((0, h), (xl * 0.98, h), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  content((xl * 0.42, h + 0.14), anchor: "south", lab(size: 8pt, fill: c.orange)[$theta$])
  content((0, 1.42), anchor: "south", lab(size: 8pt)[板])
  content((xl, 1.42), anchor: "south", lab(size: 8pt, fill: c.blue)[レンズ])
  content((xl + F, 1.42), anchor: "south", lab(size: 8pt, fill: c.sub)[焦点の面])
})

#problem([2], level: "hatten", title: [縞が消える間隔から、星の大きさを測る], fuda: "24-4, 24-5, 24-6, 10-5", time: [75分], types: ([見積もり], [説明]))[
  望遠鏡の口を板でおおい、板にあけた2つの小さな穴（間隔 $d$）だけから、遠くの光源の光を入れます。2つの穴を通った光をレンズの焦点の面で重ねると、縞が見えます。ところが、$d$ を広げていくと、ある間隔で縞が消えます。

  2つの穴を結ぶ向きを含む、1つの平面の中で考えます。光源の1点からは、軸から角 $beta$ の向きに進む平行な光が届きます。焦点の面では、軸から角 $theta$ の向きに進む光が1点に集まります（図1）。光源の、$beta$ から $beta + upright(d) beta$ までの部分の光が、1つの穴だけを通って焦点の面につくる強度を $B(beta) dif beta$ とします。この強度は、見る範囲では $theta$ によらないとします。

  光は波長がほぼ1つの $lambda$ で、光の波の列は十分に長いとします。光源の各点は、互いに関係なく、でたらめに変わる位相で光ります。角はどれも小さいとします。縞のはっきりさは、焦点の面での強度の最大 $I_"max"$ と最小 $I_"min"$ から $V = (I_"max" - I_"min") \/ (I_"max" + I_"min")$ で測ります。

  #zu([1], fig1, [2つの穴を通った光を、焦点の面で重ねる（縮尺は正しくない。角は大きく描いた）。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　焦点の面の強度を $theta$ の関数で求め、縞のはっきりさ $V$ を、$B(beta)$ を使って表しなさい。また、光源が、角 $alpha$ だけ離れた同じ明るさの2つの点のとき、縞が最初に消える間隔 $d$ を求めなさい。],
    [(2)　光源が、角の幅 $alpha$ の、明るさが一様な帯のとき、縞が最初に消える間隔 $d$ を求めなさい。この結果を使って、2つのスリットに光を当てる実験で、ランプの光をまず1つの細いスリット $upright(S)_0$ に通す理由を説明しなさい。2つのスリットの間隔が 0.25 mm、$upright(S)_0$ から2つのスリットまでが 0.50 m、$lambda = 550$~nm のとき、$upright(S)_0$ の幅がいくらになると縞が消えますか（$upright(S)_0$ の各点は、互いに関係なく光るとします）。],
    [(3)　円くて明るさが一様な星では、見かけの直径の角を $alpha$ とすると、縞が最初に消えるのは $d = 1.22 lambda \/ alpha$ のときです（使ってよい）。$lambda = 550$~nm で、$d = 3.0$~m のときに縞が初めて消えたとします。$alpha$ は何 rad ですか。また何秒ですか（1秒は $1 \/ 3600$ 度）。この星までの距離が $5.0 times 10^18$~m なら、直径は太陽（$1.4 times 10^9$~m）の約何倍ですか。さらに、この $alpha$ を、口径 3.0 m の望遠鏡で見分けられる最も小さい角と比べ、小さな穴が2つだけでも同じ細かさに届く理由を説明しなさい。],
  )
]
