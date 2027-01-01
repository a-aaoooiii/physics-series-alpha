#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題4.4・到達テスト3(4)・例題「おもちゃのこま」は、重心が支点の上か真横にある場合だけ。ここは、同じ回転体を立てた場合とつるした場合を並べ、角運動量とトルクを図に描いて、首振りの向きが逆になることを決め、トルクが軸を「倒す」か「起こす」かで説明する。

// 軸の上の端が東（右）へ 30° 傾いた回転体。gc：円板の中心。自転は上から見て反時計回り（手前の側が左から右へ）
#let k04-e = (calc.sin(30deg), calc.cos(30deg))
#let k04-p = (calc.cos(30deg), -calc.sin(30deg))
#let k04-disk(gc) = {
  import cetz.draw: *
  let pt(a, u, v) = (gc.at(0) + u * calc.cos(a) * k04-p.at(0) + v * calc.sin(a) * k04-e.at(0), gc.at(1) + u * calc.cos(a) * k04-p.at(1) + v * calc.sin(a) * k04-e.at(1))
  line(..range(0, 73).map(i => pt(5deg * i, 0.85, 0.24)), close: true, fill: c.orange-l, stroke: (paint: c.ink, thickness: 0.8pt))
  line(..range(0, 21).map(i => pt(-140deg + 5deg * i, 1.02, 0.42)), stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
}
#let k04-at(o, s) = (o.at(0) + s * k04-e.at(0), o.at(1) + s * k04-e.at(1))
#let fig-k04 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let vert(o, y0, y1) = line((o.at(0), o.at(1) + y0), (o.at(0), o.at(1) + y1), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  // (a) 立てたこま
  let Oa = (0, 0)
  line((-1.3, 0), (1.5, 0), stroke: (paint: c.ink, thickness: 1pt))
  vert(Oa, 0, 2.7)
  line(Oa, k04-at(Oa, 1.5), stroke: (paint: c.ink, thickness: 1.2pt))
  k04-disk(k04-at(Oa, 1.5))
  line(k04-at(Oa, 1.55), k04-at(Oa, 2.4), stroke: (paint: c.ink, thickness: 1.2pt))
  circle(k04-at(Oa, 1.5), radius: 0.05, fill: c.ink, stroke: none)
  content((k04-at(Oa, 1.5).at(0) + 0.1, k04-at(Oa, 1.5).at(1) - 0.02), anchor: "west", lab(size: 8pt)[G])
  arc(Oa, start: 90deg, stop: 60deg, radius: 0.75, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.24, 0.92), lab(size: 8pt)[$theta$])
  circle(Oa, radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.12), anchor: "north", lab(size: 8pt)[支点 O])
  content((0.1, -0.75), anchor: "north", lab[(a) 立てたこま])
  // (b) つるしたこま
  let Ob = (6.4, 2.45)
  line((Ob.at(0) - 1.6, Ob.at(1) + 0.55), (Ob.at(0) + 1.0, Ob.at(1) + 0.55), stroke: (paint: c.ink, thickness: 1pt))
  line((Ob.at(0) - 0.18, Ob.at(1) + 0.55), Ob, (Ob.at(0) + 0.18, Ob.at(1) + 0.55), stroke: (paint: c.sub, thickness: 1pt))
  vert(Ob, -2.5, 0)
  line(Ob, k04-at(Ob, -1.5), stroke: (paint: c.ink, thickness: 1.2pt))
  k04-disk(k04-at(Ob, -1.5))
  line(k04-at(Ob, -1.45), Ob, stroke: (paint: c.ink, thickness: 1.2pt))
  circle(k04-at(Ob, -1.5), radius: 0.05, fill: c.ink, stroke: none)
  content((k04-at(Ob, -1.5).at(0) + 0.12, k04-at(Ob, -1.5).at(1) - 0.02), anchor: "west", lab(size: 8pt)[G])
  arc(Ob, start: -90deg, stop: -120deg, radius: 0.75, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((Ob.at(0) - 0.24, Ob.at(1) - 0.92), lab(size: 8pt)[$theta$])
  circle(Ob, radius: 0.06, fill: c.ink, stroke: none)
  content((Ob.at(0) + 0.15, Ob.at(1) - 0.02), anchor: "west", lab(size: 8pt)[支点 O])
  content((Ob.at(0) - 0.4, -0.75), anchor: "north", lab[(b) つるしたこま])
  // 方角
  arr((3.0, 0.75), (3.9, 0.75), color: c.sub, w: 0.8pt)
  content((3.95, 0.75), anchor: "west", lab(size: 8pt, fill: c.sub)[東])
  circle((3.0, 0.75), radius: 0.12, fill: white, stroke: (paint: c.sub, thickness: 0.8pt))
  line((2.92, 0.67), (3.08, 0.83), stroke: (paint: c.sub, thickness: 0.7pt))
  line((2.92, 0.83), (3.08, 0.67), stroke: (paint: c.sub, thickness: 0.7pt))
  content((3.0, 0.52), anchor: "north", lab(size: 8pt, fill: c.sub)[北（紙面の奥）])
})

// 目次案からの変更：目安を 15分→20分（横から見た図と上から見た図を、2つの場合について描くため）。
#problem([4], level: "kihon", title: [立てたこま、つるしたこま：首を振る向き], fuda: "7-4", time: [20分], types: ([作図], [説明]))[
  円板に軸を通した、軸について対称な回転体があります。これを次の2つのやり方で回します（図1）。
  - (a) 立てたこま：軸の下の端を、支点 O で支える。重心 G は O より上にある。
  - (b) つるしたこま：軸の上の端を、支点 O でつるす。重心 G は O より下にある。

  どちらの場合も、O は動かず、軸は O のまわりにどの向きへもなめらかに動けます。O から G までの距離は $d$ で、軸は鉛直から同じ角 $theta$ だけ傾いています。図の瞬間には、軸の上の端が東へ傾いています。回転体は、どちらも#strong[上から見て反時計回り]に、軸のまわりに角速度 $omega_s$ で速く自転しています。

  #zu([1], fig-k04, [同じ回転体を、(a) 立てて回す、(b) つるして回す。紙面は鉛直で、右が東、奥が北。緑の矢印は自転の向き（手前の側が、左から右へ動く）。])

  回転体の質量を $M$、軸のまわりの慣性モーメントを $I_3$ とします。軸は、傾き $theta$ を一定に保ったまま、鉛直線のまわりをゆっくり回っているとします（この動きを、首振りと呼ぶことにします）。O のまわりの角運動量 $bold(L)$ は、軸のまわりの自転の分（大きさ $I_3 omega_s$）だけとみなします。
  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　(a) と (b) のそれぞれについて、図の瞬間の $bold(L)$ の向きと、O のまわりの重力のトルク $bold(N)$ の向きを、図に描きなさい。次に、上から見た図に、$bold(L)$ の水平な成分と、短い時間 $Delta t$ のあいだに $bold(L)$ に加わる $bold(N) Delta t$ を描き、首振りの向きが、上から見て反時計回りか時計回りかを答えなさい。],
    [(2)　首振りの角速度の大きさ $Omega$ が、(a) でも (b) でも $M g d \/ (I_3 omega_s)$ になることを、(1) の上から見た図を使って示しなさい。$M = 0.20$~kg、$d = 0.030$~m、$I_3 = 6.0 times 10^(-5) "kg" dot "m"^2$、$omega_s = 200$~rad/s、$g = 9.8 space "m/s"^2$ のとき、$Omega$ と、軸が1周するのにかかる時間を求めなさい。],
    [(3)　(b) の首振りが (a) と逆向きになる理由を、「重力のトルクが、軸を倒す向きか、起こす向きか」に注目して説明しなさい。],
  )
]
