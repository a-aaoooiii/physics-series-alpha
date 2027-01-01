#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：x の向きに δ ずらしたときの力（kδ を 2.0 cm とする縮尺）。左は2本（0°、60°）、右は3本（0°、120°、240°）
#let force-fig(angles, names) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 2.0
  let pt(r, a) = (r * calc.cos(a), r * calc.sin(a))
  let O = (-3.05, 0)
  // x 軸と原点
  line((-3.45, 0), (1.35, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.4, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  // ばねの向き（細い破線）
  for a in angles { line((0, 0), pt(1.15, a), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dashed")) }
  let (sx, sy) = (0, 0)
  for (i, a) in angles.enumerate() {
    let q = -u * calc.cos(a)
    let F = (q * calc.cos(a), q * calc.sin(a))
    sx = sx + F.at(0)
    sy = sy + F.at(1)
    let off = if a == 0deg { 0.07 } else { 0 }
    arr((0, off), (F.at(0), F.at(1) + off), color: c.blue, w: 1.3pt)
    let nm = names.at(i)
    content((F.at(0) + nm.at(1), F.at(1) + nm.at(2)), anchor: nm.at(3), lab(fill: c.blue)[#nm.at(0)])
  }
  let oy = if calc.abs(sy) < 1e-6 { -0.07 } else { 0 }
  arr((0, oy), (sx, sy + oy), color: c.red, w: 1.9pt)
  circle((0, 0), radius: 0.09, fill: c.orange, stroke: none)
  circle(O, radius: 0.05, fill: c.ink, stroke: none)
  content((O.at(0), 0.1), anchor: "south", lab(size: 8pt)[原点へ])
  if calc.abs(sy) > 1e-6 {
    content((sx - 0.08, sy - 0.02), anchor: "north-east", lab(fill: c.red)[合力])
    arc((0, 0), start: 180deg, stop: 199.1deg, radius: 1.35, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
    content((-1.45, -0.24), anchor: "east", lab(size: 8pt)[$19 degree$])
  } else {
    content((sx + 0.75, -0.24), anchor: "north", lab(fill: c.red)[合力])
  }
})
#let fig-two = force-fig((0deg, 60deg), (([$0 degree$ のばね], 0.45, 0.2, "south"), ([$60 degree$ のばね], 0.08, -0.05, "north-west")))
#let fig-tri = force-fig((0deg, 120deg, 240deg), (([$0 degree$], 0.75, 0.2, "south"), ([$120 degree$], -0.12, 0.04, "east"), ([$240 degree$], -0.12, -0.04, "east")))

#solution([8], level: "hyojun", title: [3本のばねで支えた物体のゆれ], aim: [ばねの長さを2つの変数の関数とみて1次まで展開し、ばねの並べ方から、力の向きと運動を導くこと。], fuda: "4-2, 4-6, 4-7, 4-10", back: [第2節の「ある向きの成分」、第6節の偏微分、第7節の多変数の1次の近似、第10節の保存力の条件、第3巻第5節の単振動])[
  #plan[
    ばねの力は「伸び」と「向き」で決まり、どちらも $x$、$y$ の関数です。そこで、力の成分 $F_x$、$F_y$ を式で書き、原点での偏微分を求めて、1次の近似を作ります。原点では伸びが0なので、向きの変化は1次には現れず、計算が短くなります。結果は、「ばねは、ばねに沿うずれだけを押し返す」という簡単な形です。(3) と (4) は、この力を、ばねの向きごとに足すだけです。
  ]
  #solve[
    #strong[(1)]　壁の点は $ell hat(bold(n))$ なので、物体から壁の点への矢印は $ell hat(bold(n)) - bold(r)$ です。その長さ、つまりばねの長さを $q(x, y)$ とします。$hat(bold(n)) = (n_x, n_y)$ とすると
    $ q = sqrt((ell n_x - x)^2 + (ell n_y - y)^2) $
    です。ばねの伸びは $q - ell$ で、伸びているときは物体を壁の点のほうへ、縮んでいるときは反対へ、大きさ $k abs(q - ell)$ の力で押し引きします。向きの単位ベクトル $(ell hat(bold(n)) - bold(r)) \/ q$ をかけると、どちらの場合も
    $ bold(F) = k (q - ell) (ell hat(bold(n)) - bold(r)) / q, quad F_x = k (1 - ell / q) (ell n_x - x) $
    と書けます（$F_y$ は、$n_x$、$x$ を $n_y$、$y$ に替えた式です）。

    原点での値と偏微分を求めます。原点では $q = ell$ なので、$F_x = 0$ です。$q$ の偏微分は、根号の合成関数の微分から
    $ (partial q) / (partial x) = -(ell n_x - x) / q, quad (partial q) / (partial y) = -(ell n_y - y) / q $
    で、原点ではそれぞれ $-n_x$、$-n_y$ です。$F_x$ を積の微分で微分します。
    $ (partial F_x) / (partial x) &= k ell / q^2 (partial q) / (partial x) (ell n_x - x) - k (1 - ell / q) \
      (partial F_x) / (partial y) &= k ell / q^2 (partial q) / (partial y) (ell n_x - x) $
    原点では $1 - ell \/ q = 0$ なので、1行目の2つ目の項は消えます。$q = ell$ と上の値を入れると
    $ (partial F_x) / (partial x) = -k n_x^2, quad (partial F_x) / (partial y) = -k n_x n_y $
    です。多変数の1次の近似から
    $ F_x approx 0 - k n_x^2 x - k n_x n_y y = -k (n_x x + n_y y) n_x $
    です。$n_x x + n_y y = hat(bold(n)) dot bold(r)$ で、$F_y$ も、同じ計算で $-k (hat(bold(n)) dot bold(r)) n_y$ になります。2つをまとめると、示したい式です。
    #kotae[原点で $partial F_x \/ partial x = -k n_x^2$、$partial F_x \/ partial y = -k n_x n_y$（$F_y$ も同じ形）となり、$bold(F) approx -k (hat(bold(n)) dot bold(r)) hat(bold(n))$。]

    #strong[(2)]　(1) に $n_x = cos phi$、$n_y = sin phi$ を入れると
    $ (partial F_x) / (partial y) = -k cos phi sin phi, quad (partial F_y) / (partial x) = -k sin phi cos phi $
    で、等しくなります。

    1 mm は $ell$ よりずっと小さいので、力は1次の近似で考えます。$x$ の向きに 1 mm ずらしたときの力の $y$ 成分は、（$partial F_y \/ partial x$）× 1 mm です。$y$ の向きに 1 mm ずらしたときの力の $x$ 成分は、（$partial F_x \/ partial y$）× 1 mm です。だから、2つが等しいことは、偏微分が等しいことと同じです。

    ばねの力は、伸びで決まるポテンシャルエネルギー $(1 \/ 2) k (q - ell)^2$ をもつ保存力です。何本つないでも、ポテンシャルエネルギーを足せばよいので、合力も保存力です。保存力では、いつも $partial F_x \/ partial y = partial F_y \/ partial x$ が成り立ちます。ばねの向きや本数、ばね定数がそろっているかどうかには、よりません。
    #kotae[どちらも $-k sin phi cos phi$。\ ばねの合力は何本でも保存力で、保存力なら $partial F_x \/ partial y = partial F_y \/ partial x$ だから。]

    #strong[(3)]　3本のばねの向き $hat(bold(n))$ は、順に
    $ (1, 0), quad (-1 / 2, sqrt(3) / 2), quad (-1 / 2, -sqrt(3) / 2) $
    で、ばねに沿うずれ $hat(bold(n)) dot bold(r)$ は、順に
    $ x, quad 1 / 2 (-x + sqrt(3) y), quad 1 / 2 (-x - sqrt(3) y) $
    です。それぞれに $-k hat(bold(n))$ をかけて足すと、合力の $x$ 成分は
    $ F_x = -k {x + (x - sqrt(3) y) / 4 + (x + sqrt(3) y) / 4} = -3 / 2 k x $
    です。$y$ 成分は
    $ F_y = -k {0 + (-sqrt(3) x + 3 y) / 4 + (sqrt(3) x + 3 y) / 4} = -3 / 2 k y $
    です。まとめると $bold(F) = -(3 \/ 2) k bold(r)$ で、原点へまっすぐ引き戻す力です。$-nabla U = bold(F)$ となるのは、原点を基準（$U = 0$）にして $U = (3 \/ 4) k (x^2 + y^2)$ です。

    運動方程式は $m bold(r)'' = -(3 \/ 2) k bold(r)$（「′」は時刻での微分）です。成分ごとに見ると、$x$ も $y$ も、同じ角振動数 $omega = sqrt(3 k \/ (2 m))$ の単振動です。静かに放した位置を $bold(r)_0$ とすると、初速度が0なので
    $ bold(r)(t) = bold(r)_0 cos omega t $
    です。$bold(r)$ はいつも $bold(r)_0$ に平行なので、どの向きにずらしても、原点を通る線分の上をまっすぐ往復します。数値では、$omega = sqrt(3 times 40 \/ (2 times 0.60)) = sqrt(100) = 10$~rad/s、周期は $2 pi \/ omega = 6.28 \/ 10 approx 0.63$~s です。
    #kotae[合力 $-(3 \/ 2) k bold(r)$、$U = (3 \/ 4) k (x^2 + y^2)$。原点を通ってまっすぐ往復する。\ 角振動数 $sqrt(3 k \/ (2 m)) = 10$~rad/s、周期 0.63 s。]

    #strong[(4)]　$bold(r) = (delta, 0)$ とします。$0 degree$ のばねは $delta$ だけ縮み、$-k delta (1, 0)$ の力を出します。$60 degree$ のばねが縮むのは、ばねに沿うずれ $delta cos 60 degree = delta \/ 2$ だけで、力は $-(k delta \/ 2) (1 \/ 2, sqrt(3) \/ 2)$ です。足すと
    $ bold(F) = -k delta (5 / 4, sqrt(3) / 4) $
    です。静かに放すと、物体は力の向きに動き出します。原点へ向かう向きは $(-1, 0)$ なので、それる角 $psi$ は
    $ tan psi = (sqrt(3) \/ 4) / (5 \/ 4) = sqrt(3) / 5 approx 0.346 $
    で、$tan 19 degree = 0.344$ と比べて、約 $19 degree$ です。

    図2の左のように、$60 degree$ のばねは、斜めに押し返します。その $y$ 成分を打ち消す相手がないので、合力が原点の向きからそれます。3本のとき（図2の右）は、$120 degree$ と $240 degree$ のばねが $x$ 軸について対称なので、$y$ 成分が打ち消し合い、合力は原点を向きます。
    #kotae[約 $19 degree$（$tan psi = sqrt(3) \/ 5$）。$60 degree$ のばねが斜めに押す力の $y$ 成分を、打ち消すばねがないから。]
  ]
  #zu([2], grid(columns: (auto, auto), column-gutter: 14pt, align: horizon, fig-two, fig-tri), [物体を $x$ の向きに $delta$ だけずらしたときの力。青はばね1本ごとの力、赤は合力、破線はばねの向き。左は2本（$0 degree$、$60 degree$）、右は3本のとき。])
  #verify(
    unit: [$hat(bold(n)) dot bold(r)$ は長さ（m）なので、$k$ をかけて N になります。$k \/ m$ は (N/m)/kg = 1/s² で、$omega$ は 1/s（rad/s）です。],
    limit: [ずれがばねに直交するとき（$hat(bold(n)) dot bold(r) = 0$）、(1) の力は0です。壁の点を中心とする円の接線に沿って少し動くだけなので、ばねの長さが1次では変わらないことと合います。],
    number: [(4) をエネルギーでも確かめます。2本のばねの縮みは $delta$ と $delta \/ 2$ です。ポテンシャルエネルギーは、1本目が $(1 \/ 2) k delta^2$、2本目がその $1 \/ 4$ なので、合わせて $U = (5 \/ 8) k delta^2$ です。$delta$ で微分してマイナスをつけると $-(5 \/ 4) k delta$ で、力の $x$ 成分と一致します。],
  )
  #pitfall[
    - ばねがいつも $-k bold(r)$ の力を出すとする誤りです。これを3本ぶん足すと合力は $-3 k bold(r)$ で、角振動数は $sqrt(200) approx 14$~rad/s と、正しい値 10 rad/s より大きくなります。ばねが押し返すのは、ばねに沿うずれだけです。ずれの向きによって、各ばねの伸びが違うことを思い出すと、気づけます。
    - (4) で、「引いた向きの反対へ戻るはず」と考えて、角を $0 degree$ とする誤りです。3本のときは、この考えで正しい答えになるので、気づけません。力をばねごとに描いて足すと、$y$ 成分が残ることがわかります。
    - (4) で、2本の力の大きさ $k delta$ と $k delta \/ 2$ をそのまま足して、$(3 \/ 2) k delta$ とする誤りです。力はベクトルなので、成分ごとに足します。正しい合力の大きさは $k delta sqrt(28) \/ 4 approx 1.32 k delta$ です。
  ]
  #further[
    (4) の2本のばねでも、$30 degree$ の向き（2本のまん中）と $120 degree$ の向きにずらしたときだけは、まっすぐ往復します。引き戻す強さは、それぞれ $(3 \/ 2) k$ と $(1 \/ 2) k$ です。このような特別な向きを見つける方法は、第9巻第1節「固有値と固有ベクトル」で扱います。
  ]
]
