#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題9.2 は式で与えた力の線積分を2つの道で比べ、9.4 は大きさが一定で動く向きと逆向きの摩擦力（道の長さで決まる）を扱う。ここは、大きさが一定で、いつも1点（滑車）を向く力。仕事を「たぐった綱の長さ」で言い直し、道によらないことを、距離の微分から示す。

// 図1：滑車と箱（1 m を 3 cm で描く。滑車の高さ 1.2 m、箱は x = 1.6 m から 0.50 m へ）
#let fig-k09 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 3.0
  let P = (0, 1.2 * s)
  line((-1.9, 0), (6.0, 0), stroke: (paint: c.ink, thickness: 1pt))
  for i in range(0, 32) { line((-1.8 + 0.25 * i, 0), (-1.95 + 0.25 * i, -0.15), stroke: (paint: c.sub, thickness: 0.4pt)) }
  // 天井からの支えと滑車
  line((-0.6, P.at(1) + 0.75), (0.6, P.at(1) + 0.75), stroke: (paint: c.ink, thickness: 1pt))
  line((0, P.at(1) + 0.75), P, stroke: (paint: c.ink, thickness: 0.9pt))
  // 綱
  line(P, (1.6 * s, 0.12), stroke: (paint: c.orange, thickness: 1.4pt))
  line(P, (0.5 * s, 0.12), stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  line(P, (-1.5, 1.5), stroke: (paint: c.orange, thickness: 1.4pt))
  arr((-1.02, 2.18), (-1.5, 1.5), color: c.orange, w: 1.4pt)
  content((-1.75, 1.42), anchor: "north", lab[綱を引く人])
  circle(P, radius: 0.13, fill: white, stroke: (paint: c.ink, thickness: 1pt))
  content((0.2, P.at(1) + 0.12), anchor: "south-west", lab[滑車])
  // 箱
  let bx(x, st, f) = rect((x * s - 0.2, 0), (x * s + 0.2, 0.32), fill: f, stroke: st, radius: 1pt)
  bx(1.6, (paint: c.blue, thickness: 1pt), c.blue-l)
  bx(0.5, (paint: c.blue, thickness: 0.8pt, dash: "dashed"), white)
  content((1.6 * s + 0.28, 0.2), anchor: "west", lab(fill: c.blue)[箱])
  // 張力
  let u = (-1.6 * s, 1.2 * s - 0.16)
  let nn = calc.sqrt(u.at(0) * u.at(0) + u.at(1) * u.at(1))
  arr((1.6 * s - 0.15, 0.27), (1.6 * s - 0.15 + 1.5 * u.at(0) / nn, 0.27 + 1.5 * u.at(1) / nn), color: c.red, w: 1.6pt)
  content((1.6 * s - 0.75, 1.02), anchor: "south-west", lab(fill: c.red)[張力（50 N）])
  // 寸法
  line((0, P.at(1) - 0.2), (0, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((-0.08, 1.05), anchor: "east", lab(size: 8pt, fill: c.sub)[1.2 m])
  content((0, -0.2), anchor: "north", lab(size: 8.5pt)[O])
  let dim(x, y, l) = {
    line((0, y), (x * s, y), stroke: (paint: c.sub, thickness: 0.6pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
    line((x * s, -0.18), (x * s, y - 0.08), stroke: (paint: c.sub, thickness: 0.4pt))
    content((x * s / 2 + 0.1, y), anchor: "center", box(fill: white, inset: (x: 2pt), lab(size: 8pt, fill: c.sub, l)))
  }
  line((0, -0.6), (0, -1.33), stroke: (paint: c.sub, thickness: 0.4pt))
  dim(0.5, -0.72, [0.50 m])
  dim(1.6, -1.25, [1.6 m])
})

#problem([9], level: "kihon", title: [滑車ごしに引く：仕事は、たぐった長さで決まる], fuda: "4-9, 4-4", time: [20分], types: ([説明],))[
  床から 1.2 m の高さに固定した小さな滑車に綱を通し、床の上の小さな箱（質量 20 kg）につなぎます（図1）。滑車の真下の床の点を O とします。綱のもう一方のはしを人がたぐって、箱を、O から 1.6 m 離れた点から、0.50 m 離れた点まで動かします。人は、張力の大きさをいつも 50 N に保ちます。

  箱と滑車は点とみなし、綱と滑車の質量、滑車の摩擦は無視します。箱は床から浮きません。箱には、床からの力などもはたらきますが、この問題では、張力が箱にする仕事 $W$ だけを考えます。

  #zu([1], fig-k09, [滑車ごしに箱を引く。綱（橙）が箱を引く張力は、いつも箱から滑車へ向かう。破線は、動いたあとの箱と綱。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　箱は、O へ向かって床の上をまっすぐ動くとします。O を原点、O から箱のはじめの位置へ向かう向きに $x$ 軸、鉛直上向きに $z$ 軸をとります。箱が $x$ にいるときの張力を成分で表し、$W$ を線積分で求めなさい。],
    [(2)　はじめと終わりの、箱から滑車までの綱の長さを求めなさい。$W$ が、50 N と「綱が短くなった長さ」の積に等しいことを確かめ、その理由を、綱を引く人の側から説明しなさい。また、「50 N の力で 1.1 m 動かしたのだから 55 J」という計算の、どこが誤りかを答えなさい。],
    [(3)　箱が、床の上の曲がった道を通って、O から 1.6 m 離れた点を出て、O から 0.50 m 離れた点に着いたとします。滑車から箱への距離を $ell$、滑車から箱へ向かう単位ベクトルを $hat(bold(u))$、箱の速度を $bold(v)$ とします。$ell^2$ を時刻で微分して $upright(d) ell \/ upright(d) t = hat(bold(u)) dot bold(v)$ を示し、この場合も $W$ が (1) と同じであることを示しなさい。],
  )
]
