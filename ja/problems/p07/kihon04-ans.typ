#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：上の段は横から（南から北を見る）、下の段は上から見た図。L（青）は (a)(b) で同じ向き、N（赤）は逆向き
#let fig-k04a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let e = (calc.sin(30deg), calc.cos(30deg))
  let p = (calc.cos(30deg), -calc.sin(30deg))
  let at(o, s) = (o.at(0) + s * e.at(0), o.at(1) + s * e.at(1))
  let disk(gc) = line(..range(0, 73).map(i => { let a = 5deg * i; (gc.at(0) + 0.7 * calc.cos(a) * p.at(0) + 0.19 * calc.sin(a) * e.at(0), gc.at(1) + 0.7 * calc.cos(a) * p.at(1) + 0.19 * calc.sin(a) * e.at(1)) }), close: true, fill: c.orange-l, stroke: (paint: c.sub, thickness: 0.7pt))
  let into(q) = { circle(q, radius: 0.15, fill: white, stroke: (paint: c.red, thickness: 1pt)); line((q.at(0) - 0.1, q.at(1) - 0.1), (q.at(0) + 0.1, q.at(1) + 0.1), stroke: (paint: c.red, thickness: 0.9pt)); line((q.at(0) - 0.1, q.at(1) + 0.1), (q.at(0) + 0.1, q.at(1) - 0.1), stroke: (paint: c.red, thickness: 0.9pt)) }
  let outof(q) = { circle(q, radius: 0.15, fill: white, stroke: (paint: c.red, thickness: 1pt)); circle(q, radius: 0.045, fill: c.red, stroke: none) }
  // ── (a) 横から
  let Oa = (0, 0)
  line((-1.1, 0), (1.3, 0), stroke: (paint: c.ink, thickness: 0.9pt))
  line(Oa, at(Oa, 1.3), stroke: (paint: c.sub, thickness: 1pt))
  disk(at(Oa, 1.2))
  let G = at(Oa, 1.2)
  arr(at(Oa, 1.2), at(Oa, 2.9), color: c.blue, w: 1.4pt)
  content((at(Oa, 2.9).at(0) + 0.08, at(Oa, 2.9).at(1) - 0.05), anchor: "west", lab(fill: c.blue)[$bold(L)$])
  arr(G, (G.at(0), G.at(1) - 0.9), color: c.sub, w: 0.9pt)
  content((G.at(0) + 0.08, G.at(1) - 0.8), anchor: "west", lab(size: 8pt, fill: c.sub)[$M g$])
  circle(Oa, radius: 0.05, fill: c.ink, stroke: none)
  content((-0.1, -0.08), anchor: "north-east", lab(size: 8pt)[O])
  into((-0.75, 0.85))
  content((-0.95, 0.85), anchor: "east", lab(fill: c.red)[$bold(N)$（奥 = 北）])
  content((0.1, -0.55), anchor: "north", lab[(a) 横から見た図])
  // ── (b) 横から
  let Ob = (6.6, 1.75)
  line((Ob.at(0) - 1.0, Ob.at(1) + 0.0), (Ob.at(0) - 0.05, Ob.at(1) + 0.0), stroke: (paint: c.ink, thickness: 0.9pt))
  line(Ob, at(Ob, -1.3), stroke: (paint: c.sub, thickness: 1pt))
  disk(at(Ob, -1.2))
  line(at(Ob, -1.2), Ob, stroke: (paint: c.sub, thickness: 1pt))
  let Gb = at(Ob, -1.2)
  arr(Ob, at(Ob, 1.45), color: c.blue, w: 1.4pt)
  content((at(Ob, 1.45).at(0) + 0.08, at(Ob, 1.45).at(1) - 0.05), anchor: "west", lab(fill: c.blue)[$bold(L)$])
  arr(Gb, (Gb.at(0), Gb.at(1) - 0.9), color: c.sub, w: 0.9pt)
  content((Gb.at(0) + 0.08, Gb.at(1) - 0.8), anchor: "west", lab(size: 8pt, fill: c.sub)[$M g$])
  circle(Ob, radius: 0.05, fill: c.ink, stroke: none)
  content((Ob.at(0) + 0.12, Ob.at(1) - 0.05), anchor: "north-west", lab(size: 8pt)[O])
  outof((Ob.at(0) + 0.95, 0.85))
  content((Ob.at(0) + 1.15, 0.85), anchor: "west", lab(fill: c.red)[$bold(N)$（手前 = 南）])
  content((Ob.at(0) - 0.1, -0.55), anchor: "north", lab[(b) 横から見た図])
  // ── 上から見た図
  let top(o, sgn, name, turn) = {
    let r = 1.35
    circle(o, radius: r, stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    arr(o, (o.at(0) + r, o.at(1)), color: c.blue, w: 1.4pt)
    content((o.at(0) + 0.58, o.at(1) - sgn * 0.1), anchor: if sgn > 0 { "north" } else { "south" }, lab(size: 8pt, fill: c.blue)[$I_3 omega_s sin theta$])
    arr((o.at(0) + r, o.at(1)), (o.at(0) + r, o.at(1) + sgn * 0.75), color: c.red, w: 1.3pt)
    content((o.at(0) + r + 0.14, o.at(1) + sgn * 0.45), anchor: "west", lab(fill: c.red)[$bold(N) Delta t$])
    circle(o, radius: 0.05, fill: c.ink, stroke: none)
    arc(o, start: sgn * 100deg, stop: sgn * 165deg, radius: r + 0.17, anchor: "origin", stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.4))
    content((o.at(0) - 1.35, o.at(1) + sgn * 1.05), anchor: "east", lab(fill: c.green, turn))
    content((o.at(0), o.at(1) - r - 0.3), anchor: "north", lab(name))
  }
  top((0, -3.1), 1, [(a) 上から見た図], [反時計回り])
  top((6.6, -3.1), -1, [(b) 上から見た図], [時計回り])
  arr((3.0, -3.15), (3.7, -3.15), color: c.sub, w: 0.8pt)
  arr((3.0, -3.15), (3.0, -2.45), color: c.sub, w: 0.8pt)
  content((3.75, -3.15), anchor: "west", lab(size: 8pt, fill: c.sub)[東])
  content((3.0, -2.4), anchor: "south", lab(size: 8pt, fill: c.sub)[北])
})

#solution([4], level: "kihon", title: [立てたこま、つるしたこま：首を振る向き], aim: [角運動量とトルクを向きのあるものとして図に描き、「$bold(L)$ の先が $bold(N)$ の向きへ動く」ことから、首振りの向きを決めること。], fuda: "7-4", back: [第4節のこまの歳差運動、角運動量とトルクの関係])[
  #plan[$bold(L)$ の向きは自転の向きから右ねじの決まりで、$bold(N)$ の向きは O から重心への位置ベクトルと重力の外積で決まります。$upright(d) bold(L) \/ upright(d) t = bold(N)$ なので、$bold(L)$ の先は $bold(N)$ の向きへ動きます。(a) と (b) では自転が同じなので $bold(L)$ は同じです。違うのは、重心が O の上にあるか下にあるかだけです。]
  #solve[
    #strong[(1)]　東を $x$、北を $y$、鉛直上向きを $z$ とします。自転は上から見て反時計回りなので、右ねじの決まりから、$bold(L)$ は軸に沿って上向きです。これは (a) でも (b) でも同じで、図の瞬間には、$bold(L)$ は上を向きながら東へ傾いています。

    重力 $(0, 0, -M g)$ は重心にはたらくので、トルクは $bold(r)_upright(G) times (0, 0, -M g)$ です。O から見た重心の位置 $bold(r)_upright(G)$ は、(a) では $d (sin theta, 0, cos theta)$、(b) では $d (-sin theta, 0, -cos theta)$ なので、外積を計算すると次のようになります。
    $ bold(N)_a = (0, M g d sin theta, 0), quad bold(N)_b = (0, -M g d sin theta, 0) $
    (a) のトルクは北向き、(b) のトルクは南向きです（図2の上の段）。

    上から見ると、$bold(L)$ の水平な成分は東向きです。その先に $bold(N) Delta t$ をつぎ足すと、(a) では $bold(L)$ の先が東から北へ、(b) では東から南へ動きます（図2の下の段）。上から見て、東から北へ回るのは反時計回り、東から南へ回るのは時計回りです。
    #kotae[(a) は反時計回り（自転と同じ向き）、(b) は時計回り（自転と逆向き）。図は図2のとおり。]
    #zu([2], fig-k04a, [上の段：横から見た $bold(L)$（青）と重力のトルク $bold(N)$（赤）。丸に×の印は紙面の奥向き、丸に点の印は手前向き。下の段：上から見た図。$bold(L)$ の水平な成分の先が $bold(N) Delta t$ の向きへ動くので、首振りの向き（緑）は (a) と (b) で逆になる。])

    #strong[(2)]　$bold(L)$ の水平な成分の大きさは $I_3 omega_s sin theta$ で、$bold(N) Delta t$ はそれに垂直に、大きさ $M g d sin theta Delta t$ で加わります。$Delta t$ が短いとき、$bold(L)$ の水平な成分が向きを変える角 $Delta phi$ は、この2つの長さの比です。
    $ Delta phi = (M g d sin theta Delta t) / (I_3 omega_s sin theta) = (M g d) / (I_3 omega_s) Delta t quad "より" quad Omega = (Delta phi) / (Delta t) = (M g d) / (I_3 omega_s) $
    2つの長さは (a) と (b) で同じなので、$Omega$ の大きさも同じです。$sin theta$ は約分されて消えるので、傾きにもよりません。数を入れると
    $ Omega = (0.20 times 9.8 times 0.030) / (6.0 times 10^(-5) times 200) = 0.0588 / 0.0120 = 4.9 "rad/s" $
    で、1周の時間は $2 pi \/ Omega = 6.28 \/ 4.9 approx 1.28$~s です。
    #kotae[(a) も (b) も $Omega = M g d \/ (I_3 omega_s) = 4.9$~rad/s。1周はおよそ 1.28 s。]

    #strong[(3)]　もし自転していなければ、重力のトルクは軸をどう動かすでしょうか。(a) では重心が O より上にあるので、重力は軸を鉛直からさらに遠ざけます。軸を#strong[倒す]向きのトルクです。(b) では重心が O より下にあるので、重力は重心を O の真下へもどそうとします。軸を鉛直へ#strong[起こす]向きのトルクです。

    倒す回転と起こす回転は、逆向きの回転です。だから、東へ傾いた同じ軸に対して、トルクのベクトルは、(a) では北、(b) では南と、逆を向きます。

    速く自転しているときは、このトルクが、軸を倒したり起こしたりする代わりに、$bold(L)$ の先をトルクの向き（水平）へ動かします。$bold(L)$ は (a) と (b) で同じなのに、トルクが逆なので、首振りも逆向きになります。
    #kotae[同じ $bold(L)$ に対して、(a) の重力のトルクは軸を倒す向き、(b) では軸を起こす向きで、互いに逆だから。]
  ]
  #verify(
    limit: [自転を速くする（$omega_s$ を大きくする）ほど $Omega$ は小さくなり、首振りはゆっくりになります。重心で支える（$d = 0$）と $Omega = 0$ で、軸は向きを変えません。],
    number: [$Omega$ は $omega_s$ のおよそ $1 \/ 41$ で、軸が1周するあいだに、回転体はおよそ41回自転しています。首振りで重心が動く分の角運動量は、大きくても $M d^2 Omega$ です。自転の分 $I_3 omega_s$ に対する割合は $8.8 times 10^(-4) \/ 0.0120$ で、7% ほどにとどまります。「自転の分だけとみなす」のは、このくらいの粗さの近似です。],
  )
  #pitfall[
    - 「こまの首振りは、いつも自転と同じ向き」とおぼえて、(b) も反時計回りと答える→これは、重心が支点より上にあるときの結果です。→(b) の図に $bold(L)$ とトルクを描いてみると、トルクが南向きになるので気づけます。
    - $bold(L)$ は「支点から重心へ向かう向き」だと思い、(b) の $bold(L)$ を下向きに描く→$bold(L)$ の向きを決めるのは、支点の位置ではなく、自転の向きです。下向きに描くと、首振りは (b) も反時計回り、という逆の答えになります。→上から見て反時計回りに右手の指を曲げると、親指は上を向くので、下向きは合いません。
    - トルクを、重力と同じ下向きに描く→トルクは $bold(r)_upright(G) times bold(F)$ なので、重力に垂直、つまり水平です。→下向きのトルクなら $bold(L)$ が下へ動いて傾き $theta$ が変わるので、「傾きは一定」という条件と合いません。
  ]
  #further[地球の自転軸も、およそ2万6000年で1周する首振りをしていて、その向きは自転と逆です。月と太陽の引力のトルクが、傾いた自転軸を起こす向きにはたらくからで、つるしたこまと同じしくみです。傾き $theta$ が変わる動きまで含めたこまの運動は、第13巻第9節「対称こま」で扱います。]
]
