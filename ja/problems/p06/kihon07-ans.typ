#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：横軸 r/b、縦軸はエネルギー/E。力なし：1/ρ²（青）、引力あり：1/ρ² − 1.5/ρ（橙）、E の線（赤）
#let fig-k07a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.0, 1.15)
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.25, 0), (4 * sx + 0.35, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.95 * sy), (0, 2.25 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4 * sx + 0.41, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$r$])
  content((0, 2.25 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[エネルギー])
  content((-0.1, -0.05), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  for (q, t) in ((2, [$2 b$]), (3, [$3 b$])) {
    line((q * sx, -0.06), (q * sx, 0.06), stroke: st)
    content((q * sx, -0.09), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  // E の線
  line((0.5 * sx, sy), (4 * sx, sy), stroke: (paint: c.red, thickness: 1pt))
  line((0, sy), (0.5 * sx, sy), stroke: (paint: c.red, thickness: 0.5pt, dash: "dotted"))
  content((-0.1, sy), anchor: "east", lab(size: 8.5pt, fill: c.red)[$E$])
  fplot(q => 1 / (q * q), 0.68, 4, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(q => 1 / (q * q) - 1.5 / q, 0.418, 4, sx: sx, sy: sy, n: 160, stroke: (paint: c.orange, thickness: 1.4pt, dash: "densely-dashed"))
  line((sx, sy), (sx, 0), stroke: (paint: c.blue, thickness: 0.5pt, dash: "dotted"))
  line((0.5 * sx, sy), (0.5 * sx, 0), stroke: (paint: c.orange, thickness: 0.5pt, dash: "dotted"))
  circle((sx, sy), radius: 0.07, fill: c.blue, stroke: none)
  circle((0.5 * sx, sy), radius: 0.07, fill: c.orange, stroke: none)
  content((sx, -0.08), anchor: "north", lab(size: 8pt, fill: c.blue)[$b$])
  content((0.5 * sx - 0.04, -0.08), anchor: "north-east", lab(size: 8pt, fill: c.orange)[$b \/ 2$])
  content((0.82 * sx, 1.75 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[力がないとき $L^2 \/ (2 m r^2)$])
  content((1.55 * sx, -0.62 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[引力があるとき $-k \/ r + L^2 \/ (2 m r^2)$])
})

// 図3：力を受けずにまっすぐ進む物体の、同じ時間ごとの位置と、O からの距離
#let fig-k07b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let b = 1.1
  let w = 1.75
  line((-2 * w - 0.5, b), (2 * w + 0.9, b), stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  for i in range(-2, 3) {
    let x = i * w
    line((0, 0), (x, b), stroke: (paint: if i == 0 { c.red } else { c.sub }, thickness: if i == 0 { 1.1pt } else { 0.6pt }))
    circle((x, b), radius: 0.09, fill: if i == 0 { c.red } else { c.blue }, stroke: none)
  }
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.1), anchor: "north", lab(size: 8.5pt)[O])
  content((0, b + 0.17), anchor: "south", lab(size: 8pt, fill: c.red)[$t = 0$、$r = b$（最も近い）])
  content((-1.6 * w, b + 0.17), anchor: "south", lab(size: 8pt, fill: c.sub)[$r$ が縮む])
  content((1.6 * w, b + 0.17), anchor: "south", lab(size: 8pt, fill: c.sub)[$r$ がのびる])
})

#solution([7], level: "kihon", title: [力がなくても、近づけない], aim: [有効ポテンシャルの $L^2 \/ (2 m r^2)$ の項が、力ではなく回る運動のエネルギーであることを、力のない運動で確かめること。], fuda: "6-5", back: [第5節の有効ポテンシャルと折り返し点])[
  #plan[$L$ と $E$ は一定なので、遠くでの値を計算すれば、いつでも使えます。(1) は $U_"eff"$ が $L^2 \/ (2 m r^2)$ だけの場合です。(2) では、まっすぐな道筋から $r$ を三平方の定理で求め、エネルギーの式と比べます。(3) は、最も近い点で $r' = 0$、つまり $U_"eff" = E$ になることから、$r$ の2次方程式を作ります。]
  #solve[
    #strong[(1)]　角運動量の大きさは、（質量）×（速さ）×（O から速度の線までの距離）なので、$L = m v_0 b$ です。$U = 0$ なので、$E$ は運動エネルギーだけで、$E = (1 \/ 2) m v_0^2$ です。これらを $U_"eff"$ の式に入れると
    $ U_"eff" (r) = L^2 / (2 m r^2) = (m^2 v_0^2 b^2) / (2 m r^2) = 1 / 2 m v_0^2 times b^2 / r^2 = E b^2 / r^2 $
    です。$r$ が小さいほど高くなり、遠くで0に近づく、谷のないグラフです（図2の青い実線）。$U_"eff" = E$ となるのは $b^2 \/ r^2 = 1$ のときで、$r > 0$ なので $r = b$ だけです。
    #zu([2], fig-k07a, [有効ポテンシャルと $E$ の線（赤）。力がないとき（青の実線）は $r = b$ で、引力があるとき（橙の破線）は $r = b \/ 2$ で $E$ と交わる。])
    #kotae[$L = m v_0 b$、$E = (1 \/ 2) m v_0^2$。グラフは図2の青い線で、$E$ と交わるのは $r = b$ だけ。]

    #strong[(2)]　力がはたらかないので、物体は速さ $v_0$ でまっすぐ進みます。最も近い点から時刻 $t$ までに進む距離は $v_0 abs(t)$ です。この向きは、O から直線におろした長さ $b$ の線と垂直なので、三平方の定理から
    $ r = sqrt(b^2 + v_0^2 t^2) $
    です。$r^2 = b^2 + v_0^2 t^2$ の両辺を時刻で微分すると、$2 r r' = 2 v_0^2 t$、つまり $r' = v_0^2 t \/ r$ です。これを2乗し、$v_0^2 t^2 = r^2 - b^2$ を使うと
    $ r'^2 = (v_0^2 dot v_0^2 t^2) / r^2 = (v_0^2 (r^2 - b^2)) / r^2 = v_0^2 (1 - b^2 / r^2) $
    となります。両辺に $m \/ 2$ をかけると $(1 \/ 2) m r'^2 = E - U_"eff"$ で、(1) のグラフの読み方と合っています。

    $r = b$ では $r' = 0$ です。その前は $t < 0$ なので $r' < 0$、そのあとは $r' > 0$ です。つまり「折り返す」のは、O からの距離 $r$ です。縮んでいた $r$ が、いちばん短くなって、のび始めるのです（図3）。
    #zu([3], fig-k07b, [同じ時間ごとの物体の位置と、O からの距離。物体はまっすぐ進み続け、距離だけが、縮む・のびるを入れかえる。])
    物体そのものは、この瞬間も、同じ向きに同じ速さ $v_0$ で、O のわきを通り過ぎていきます。押し返す力は、どこにもはたらいていません。$L^2 \/ (2 m r^2)$ の項は、O のまわりを回る向きの速度 $r phi'$ の運動エネルギーです。O に近づくにつれて、速度のうち、O へ近づく向きの成分が減り、横切る向きの成分が増えます。$r = b$ では、$E$ のすべてが横切る向きの運動になっています。
    #kotae[$r = sqrt(b^2 + v_0^2 t^2)$。物体は、力を受けずに、速さ $v_0$ でまっすぐ通り過ぎる。\ 折り返すのは距離 $r$ だけで、縮む向きからのびる向きに変わる。]

    #strong[(3)]　引力は O を中心とする中心力なので、$L$ は一定で、遠くでの値 $m v_0 b$ のままです。遠くでは $U = -k \/ r$ が0に近づくので、$E$ も $(1 \/ 2) m v_0^2$ です。最も近い点では $r' = 0$ なので、$U_"eff" (r) = E$、つまり
    $ -(3 m v_0^2 b) / (4 r) + (m v_0^2 b^2) / (2 r^2) = 1 / 2 m v_0^2 $
    です。両辺に $2 r^2 \/ (m v_0^2)$ をかけると $-(3 \/ 2) b r + b^2 = r^2$ となり、右辺に集めて因数分解します。
    $ r^2 + 3 / 2 b r - b^2 = (r - b / 2)(r + 2 b) = 0 $
    $r > 0$ なので $r = b \/ 2$ です。

    最も近い点では、速度は O からの向きと垂直なので、そこでの速さを $v$ とすると $L = m (b \/ 2) v$ です。$L = m v_0 b$ と等しいとおくと $v = 2 v_0$ です。グラフは図2の橙の破線です。(1) の曲線に $-k \/ r$ を足した分だけ低くなるので、$E$ の線と交わる点が、O に近いほうへ動きます。
    #kotae[最も近い距離は $b \/ 2$、そこでの速さは $2 v_0$。グラフは図2の橙の破線。]
  ]
  #verify(
    limit: [$k$ を文字のまま残すと、最も近い点の式は $r^2 + (2 k \/ (m v_0^2)) r - b^2 = 0$ です。$k$ を0に近づけると $r = b$ に近づき、(1) に戻ります。],
    number: [(3) の答えを、使っていない式で確かめます。$r = b \/ 2$ での運動エネルギーは $(1 \/ 2) m (2 v_0)^2 = 2 m v_0^2$、ポテンシャルエネルギーは $-k \/ (b \/ 2) = -(3 \/ 2) m v_0^2$ です。足すと $(1 \/ 2) m v_0^2$ で、遠くでの $E$ に等しくなります。],
  )
  #pitfall[
    - (2) で「$r = b$ ではね返されて、来た道を戻る」→グラフの横軸は $r$ だけで、向きの角 $phi$ は描かれていません。→$r' = 0$ でも、速さは $v_0$ のままです。はね返るなら、1度は止まるか、力を受けるはずなので、気づけます。
    - (3) で、最も近い点での速さも $v_0$ として、$L = m v_0 r$ から $r = b$ とする→引力に引かれて速くなります。$L$ は、遠くの速さ $v_0$ と距離 $b$ の組で決まっています。→$r = b$ では $U_"eff" = (1 \/ 2) m v_0^2 - (3 \/ 4) m v_0^2 < E$ で、$r' != 0$ です。まだ近づいている途中だと気づけます。
  ]
  #further[同じ大きさの $k$ で反発する力（$U = k \/ r$）なら、2次方程式の左辺は $(r - 2 b)(r + b \/ 2)$ となって、最も近い距離は $2 b$ です。引力なら半分、反発する力なら2倍になります。反発する力で物体がそれていく運動は、第7巻第10節「ラザフォード散乱」で、原子核の小ささを知るために使います。]
]
