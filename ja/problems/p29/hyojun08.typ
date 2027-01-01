#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題7.3(1) と到達テスト6 は、光の向きの変わり方だけを速度の合成で求める。ここは筒（物）の向きと光の向きが別々に、しかも逆向きに変わることと、それでも光が筒を抜けることを、S だけの計算で確かめる。秒角の計算はしない。

// 図1：S′ に止まった筒と、その中を進む光。長さ 5.0 m、cosθ0 = 3/5
#let fig-tube = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.62
  let (ex, ey) = (3 * s, 4 * s)
  let (nx, ny) = (-0.8 * 0.13, 0.6 * 0.13)
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.6, 0), (4.0, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.35), (0, 3.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x'$])
  content((0, 3.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$y'$])
  line((nx, ny), (ex + nx, ey + ny), stroke: 1.2pt + c.blue)
  line((-nx, -ny), (ex - nx, ey - ny), stroke: 1.2pt + c.blue)
  arr((0, 0), (ex, ey), color: c.orange, w: 1.1pt)
  arc((0, 0), start: 0deg, stop: calc.acos(0.6), radius: 0.6, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.66, 0.3), anchor: "west", lab[$theta_0$])
  content((ex / 2 + 0.32, ey / 2 - 0.05), anchor: "west", lab(size: 8pt, fill: c.blue)[長さ 5.0 m の筒])
  content((ex + 0.12, ey + 0.12), anchor: "south-west", lab(size: 8pt, fill: c.orange)[光])
  content((-0.12, -0.08), anchor: "north-east", lab(size: 8pt)[入口])
  content((ex - 0.2, ey + 0.08), anchor: "south-east", lab(size: 8pt)[出口])
  arr((5.0, 1.4), (6.1, 1.4), color: c.red, w: 1.1pt)
  content((5.55, 1.5), anchor: "south", lab(size: 8pt, fill: c.red)[S に対する S′ の速さ $0.60 c$])
})

#problem([8], level: "hyojun", title: [動く斜めの筒の中を進む光], fuda: "29-4, 29-7", time: [30分], types: ([作図], [説明]))[
  慣性系 S′ は、S に対して $+x$ の向きに速さ $V = beta c$（$beta = 0.60$）で動いています。S′ に、長さ 5.0 m のまっすぐで細い筒が止まっています。筒は $x' y'$ 平面の中にあり、$x'$ 軸と角 $theta_0$ をなします（図1。$cos theta_0 = 3 \/ 5$、$sin theta_0 = 4 \/ 5$、$theta_0 approx 53.1 degree$）。下の入口から入った光が、筒の中をまっすぐ進み、上の出口から出ていきます。

  #zu([1], fig-tube, [S′ に止まった筒と、その中を進む光。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　S で、入口と出口の位置を同じ時刻に読みます。筒が $x$ 軸となす角 $theta$ の $tan theta$ を求めなさい。S では、筒は $theta_0$ より起き上がりますか、倒れますか。],
    [(2)　S での光の速度の $x$ 成分と $y$ 成分を求め、速さが $c$ であることを確かめなさい。光の進む向きが $x$ 軸となす角 $alpha$ の $tan alpha$ も求めなさい。],
    [(3)　S では、筒の向きと光の向きが違います。それでも光が筒の壁に当たらず、出口から出られることを、S の量だけを使って示しなさい。光が入口に入る瞬間と、出口に着く瞬間の筒の位置、光の道すじを、1枚の図にかきなさい。],
    [(4)　$beta << 1$ のとき、$theta - alpha$ が、$beta$ の1次までで $beta sin theta_0$（rad）になることを示しなさい。この差は、筒と光のどちらの向きの変化から来ますか。また、星の光を見る望遠鏡の筒は、地球が動いているために、星のある向きから少し傾けておかなければなりません（星の向きは、太陽に止まった系で決めるとします）。どちらへ傾けるのか、なぜ傾けるのかを、この筒を例にして説明しなさい。],
  )
]
