#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：半径が a から 1.6a にふくらんだときの電場の大きさ。はじめの表面の電場 Q/(4πε0 a²) を1、はじめの半径を1とする。
// 中では r/a³、外では 1/r²。外の曲線は、2つの場合で同じ
#let fig-k02a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (2.2, 3.0)
  let A = 1.6
  xy-axes(x0: 0, x1: 3, y0: 0, y1: 1.05, sx: sx, sy: sy, xt: (1, 1.6, 3), yt: (0.5, 1), xl: [$r$（はじめの半径を1）], yl: [$E$（はじめの表面の値を1）])
  fplot(r => 1 / (r * r), A, 3, sx: sx, sy: sy, stroke: (paint: c.ink, thickness: 1.5pt))
  fplot(r => r, 0, 1, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(r => 1 / (r * r), 1, A, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.3pt))
  fplot(r => r / calc.pow(A, 3), 0, A, sx: sx, sy: sy, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  line((1 * sx, 0), (1 * sx, 1 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((A * sx, 0.2 * sy), (A * sx, sy / (A * A)), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  arr((0.72 * sx, 0.66 * sy), (0.72 * sx, 0.24 * sy), color: c.red, w: 1pt, s: 0.5)
  content((1.12 * sx, 0.9 * sy), anchor: "west", lab(fill: c.blue)[ふくらむ前])
  content((1.04 * sx, 0.18 * sy), anchor: "north-west", lab(size: 8pt, fill: c.orange)[ふくらんだあと])
  content((1.95 * sx, 0.34 * sy), anchor: "south-west", lab[外側は同じ曲線])
})

#solution([2], level: "kihon", title: [ふくらむ帯電球を、外から見る], aim: [動く電荷の電流密度と、変わる電場の変位電流を、同じ点で比べること。中と外を分けて、場が変わる場所と変わらない場所を見分けること。], fuda: "21-1, 21-2", back: [第1節の例題「球対称に流れ出す電流」、第2節のアンペール-マクスウェルの法則])[
  #plan[電流密度は、電荷密度に速度をかけたものです。時刻で微分するときは、点を止めて（$bold(r)$ を動かさずに）考えるので、変わるのは半径 $a$ だけです。

  球の表面では電荷密度が急に変わるので、中と外を別々に調べます。]
  #solve[
    #strong[(1)]　電荷密度は、全体の電荷を球の体積で割って $rho = 3 Q \/ (4 pi a^3)$ です。中心から距離 $r$ の点の電荷の速度は、向きも入れると $(1 \/ a)(upright(d) a \/ upright(d) t) bold(r)$ なので、電流密度は
    $ bold(J) = rho / a (upright(d) a) / (upright(d) t) bold(r) = (3 Q) / (4 pi a^4) (upright(d) a) / (upright(d) t) bold(r) $
    です。$rho$ を時刻で微分します。$1 \/ a^3$ の導関数は $-(3 \/ a^4) upright(d) a \/ upright(d) t$ なので
    $ (partial rho) / (partial t) = -(9 Q) / (4 pi a^4) (upright(d) a) / (upright(d) t) $
    です。$bold(J)$ の $bold(r)$ の前の量は場所によらないので、発散は、これに $op("div") bold(r) = 3$ をかけて
    $ op("div") bold(J) = (9 Q) / (4 pi a^4) (upright(d) a) / (upright(d) t) $
    です。2つを足すと0で、連続の式を満たします。
    #kotae[$rho = 3 Q \/ (4 pi a^3)$、$bold(J) = (3 Q \/ (4 pi a^4))(upright(d) a \/ upright(d) t) bold(r)$。連続の式の2つの項は、大きさが等しく符号が逆。]

    #strong[(2)]　止まった点 $bold(r)$ で電場を時刻で微分します。変わるのは $1 \/ a^3$ だけなので、変位電流の密度は
    $ epsilon_0 (partial bold(E)) / (partial t) = Q / (4 pi) times (-3 / a^4 (upright(d) a) / (upright(d) t)) bold(r) = -(3 Q) / (4 pi a^4) (upright(d) a) / (upright(d) t) bold(r) $
    です。これは、(1) の $bold(J)$ とちょうど逆向きで、同じ大きさです。だから、アンペール-マクスウェルの法則の右辺は、$mu_0 (bold(J) - bold(J)) = bold(0)$ です。左辺も、磁場がどこでも0なので $bold(0)$ で、両辺が合います。

    変位電流の項を入れないと、右辺は $mu_0 bold(J)$ です。半径が変わっているとき、$bold(J)$ が0なのは中心（$bold(r) = bold(0)$）だけです。したがって、球の中の、中心を除くすべての点で合わなくなります。
    #kotae[変位電流の密度が $-bold(J)$ なので、右辺は $bold(0)$ で、左辺と合う。\ 変位電流の項がないと、中心を除くすべての点で合わない。]

    #strong[(3)]　球の外の、中心から距離 $r$ の点で考えます。この点を通る球面の中には、いつも全部の電荷 $Q$ があります。電荷は球対称に分布しているので、ガウスの法則から、電場は
    $ bold(E) = Q / (4 pi epsilon_0 r^2) hat(bold(r)) quad (r > a) $
    です。ここに半径 $a$ は出てこないので、球がふくらんでも電場は変わりません。磁場も0のままです。外には電流も変位電流もないので、アンペール-マクスウェルの法則とも合っています。

    だから、球がふくらんでも、縮んでも、止まっていても、その人が測る電場と磁場はまったく同じです。場を測るだけでは、球の動きを知ることはできません。わかるのは、電荷の合計が $Q$ であることだけです。図1のとおり、ふくらむときに変わるのは、表面より内側の電場だけです。
    #kotae[電場は $Q \/ (4 pi epsilon_0 r^2)$ のまま、磁場は0のまま。半径 $a$ が式に出てこないので、\ 外で場を測っても、ふくらんでいるか、縮んでいるか、止まっているかはわからない。]

    #zu([1], fig-k02a, [半径がはじめの 1.6 倍になる前（青）とあと（橙の破線）の電場の大きさ。中の電場は弱くなるが、ふくらんだあとの表面より外では、同じ曲線（黒）のまま。])
  ]
  #verify(
    unit: [$Q \/ a^3$ の単位は C/m³、$upright(d) a \/ upright(d) t$ は m/s なので、$bold(J)$ は $"C/(m"^2"·s)" = "A/m"^2$ で、電流密度の単位です。],
    number: [球の中に、中心を同じくする半径 $r$ の球面をとります。中の電荷は $Q r^3 \/ a^3$ で、減る割合は $(3 Q r^3 \/ a^4) upright(d) a \/ upright(d) t$ です。球面を通って出ていく電流は、面積 $4 pi r^2$ に (1) の $bold(J)$ の大きさをかけたもので、同じ $(3 Q r^3 \/ a^4) upright(d) a \/ upright(d) t$ になります。],
  )
  #pitfall[
    - $partial bold(E) \/ partial t$ を求めるとき、$bold(r)$ も電荷と一緒に動くとして微分する→偏微分では、調べる点を止めておきます。→この計算だと、変位電流の密度が (1) の $bold(J)$ の $-2 \/ 3$ 倍になり、右辺が0にならないので、磁場が0であることと合わず、気づけます。
    - 「電荷が外向きに動いているので、外にも磁場ができる」→外で大きな円をとり、それを縁とする面を球の外に張ると、電流は通らず、電場の流束も変わりません。→アンペール-マクスウェルの法則の右辺が0になるので、磁場の循環は0です。
  ]
  #further[ポインティングベクトル $bold(E) times bold(B) \/ mu_0$ もどこでも0なので、エネルギーは空間を流れません。ふくらむにつれて中の電場のエネルギーは減りますが、減った分は、その場で、電荷を外向きに押す仕事になります。電荷が振動しても、球対称なら、外の場は変わりません。変化が遠くまで伝わるのは、電荷の動きに特別な向きがあるときで、第28巻第3節「双極子放射の場」で調べます。]
]
