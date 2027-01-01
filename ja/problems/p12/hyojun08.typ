#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"
// 本編との違い：確認問題9.1 は平面の上で止まった物体を回る系から見る。9.3 は Y の方程式とコリオリ力の向きを確かめる。ここは皿の形のおかげで遠心力の項と重力の項がラグランジアンの中で消し合い、コリオリ力の項だけが残る。慣性系でのまっすぐな往復が、回る系では中心のずれた円に見えることを描く。（問題集 第7巻の氷の上の円盤と同じ方程式になるので、方程式を解くことは山場にしない）

// 図1：(a) 皿の断面 z = s²/(2a) と玉。(b) 上から見た、慣性系の軸 x、y と、皿といっしょに回る軸 X、Y
#let fig-dish = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  // (a)
  let a = 1.9
  let Z(s) = s * s / (2 * a)
  curve(s => (s, Z(s)), -2.3, 2.3, stroke: (paint: c.blue, thickness: 1.8pt))
  line((0, -0.35), (0, 2.5), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"))
  content((0.1, 2.42), anchor: "west", lab(size: 8pt, fill: c.sub)[軸（$z$、鉛直上向き）])
  let sb = 1.55
  circle((sb, Z(sb) + 0.12), radius: 0.12, fill: c.orange, stroke: none)
  content((sb + 0.3, Z(sb) - 0.02), anchor: "west", lab(size: 8pt, fill: c.orange)[玉 $m$])
  line((0, Z(sb) + 0.12), (sb - 0.14, Z(sb) + 0.12), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((sb / 2, Z(sb) + 0.18), anchor: "south", lab(size: 8pt)[$s$])
  arc((0, -0.42), start: 200deg, stop: 340deg, radius: (0.55, 0.16), anchor: "origin", stroke: (paint: c.red, thickness: 1pt), mark: (end: "stealth", fill: c.red, scale: 0.45))
  content((0.62, -0.5), anchor: "west", lab(fill: c.red)[$Omega$])
  content((0, -0.85), anchor: "north", lab(size: 8.5pt)[(a) 横から見た断面])
  // (b)
  let o = (6.3, 0.95)
  let R = 1.35
  let P(r, t) = (o.at(0) + r * calc.cos(t), o.at(1) + r * calc.sin(t))
  circle(o, radius: R, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1pt))
  line(o, P(1.75, 0deg), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(o, P(1.65, 90deg), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(P(1.8, 0deg), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content(P(1.7, 90deg), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  arr(o, P(1.75, 32deg), color: c.ink, w: 0.9pt)
  arr(o, P(1.75, 122deg), color: c.ink, w: 0.9pt)
  content(P(1.82, 32deg), anchor: "south-west", lab(size: 8pt)[$X$])
  content(P(1.82, 122deg), anchor: "south-east", lab(size: 8pt)[$Y$])
  arc(o, start: 0deg, stop: 32deg, radius: 0.75, anchor: "origin", stroke: (paint: c.red, thickness: 0.9pt), mark: (end: "stealth", fill: c.red, scale: 0.4))
  content(P(0.98, 15deg), anchor: "center", lab(size: 8pt, fill: c.red)[$Omega t$])
  content((o.at(0), -0.85), anchor: "north", lab(size: 8.5pt)[(b) 上から見た図])
})

#problem([8], level: "hyojun", title: [回るくぼんだ皿の上の玉], fuda: "12-9, 7-7", time: [35分], types: ([作図], [説明]))[
  くぼんだ皿が、鉛直な軸のまわりを、上から見て反時計回りに、一定の角速度 $Omega$ で回っています（図1）。皿の面は軸のまわりに回転対称で、軸から $s$ だけ離れたところの高さは $z = s^2 \/ (2 a)$ です（$a$ は長さの定数）。皿の面はなめらかで、その上を、質量 $m$ の小さな玉が転がらずにすべります。玉の大きさと空気の抵抗は無視します。

  玉の位置を、皿といっしょに回る座標 $X$、$Y$ で表します（$s^2 = X^2 + Y^2$）。慣性系の座標 $x$、$y$ との関係は
  $ X = x cos Omega t + y sin Omega t, quad Y = -x sin Omega t + y cos Omega t $
  です。回る座標で書いたラグランジアンは、上下の運動の分 $(1 \/ 2) m dot(z)^2$ も入れて、次の形です（使ってよい）。
  $ L = 1 / 2 m (dot(X)^2 + dot(Y)^2 + dot(z)^2) + m Omega (X dot(Y) - Y dot(X)) + 1 / 2 m Omega^2 (X^2 + Y^2) - m g z $

  #zu([1], fig-dish, [(a) 皿の断面と玉。(b) 上から見た、慣性系の軸 $x$、$y$ と、皿といっしょに回る軸 $X$、$Y$。])

  #grid(columns: (1fr,), row-gutter: 6pt,
    [(1)　$z$ と $dot(z)$ を消して、$L$ を $X$、$Y$ とその時間微分で書きなさい。$Omega^2 = g \/ a$ のとき、$L$ の中のどの項とどの項が打ち消し合いますか。このとき、皿に対して止まった玉は、皿の上のどこでも、止まったままでいられることを示しなさい。],
    [(2)　皿はなめらかなので、玉を回る向きに押すことはできません。(1) の「皿に対して止まった玉」は、慣性系から見ると、どんな運動をしていますか。その運動に必要な力を出しているのは何ですか。皿が回っていることは、玉の運動そのものに影響していますか。],
    [(3)　以下では $Omega^2 = g \/ a$ とし、玉は最下点の近く（$X$、$Y$ が $a$ よりずっと小さいところ）だけを動くとして、$L$ の $dot(z)^2$ の項を無視します。$X$ と $Y$ の方程式を書き、皿に対して速さ $V$ で動き出した玉が、皿の上で等速円運動をすることを、方程式を解かずに説明しなさい。円の半径、回る向きと角速度を求めなさい。$a = 2.45$~m、$V = 0.20$~m/s、$g = 9.8 space "m/s"^2$ のときの半径と周期も求めなさい。],
    [(4)　慣性系で見て、点 $x = x_0$、$y = 0$ で時刻0に静かにはなした玉の運動を、慣性系の座標で求めなさい（(3) と同じく、最下点の近くとします）。それを $X$、$Y$ に直して、皿の上では円を描くことを示しなさい。慣性系の動きと皿の上の動きを、$Omega t = 0$、45°、90°、135°、180° の位置に印をつけて、並べて描きなさい。],
  )
]
