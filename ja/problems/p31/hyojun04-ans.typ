#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：電場の半分を受けもつ範囲。s = 2.0、γ = 5/3。間隔 0.231 で、止まった列は 10 個、動く列は 6 個
#let fig-half = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 2.0
  let d = 0.23094
  let panel(cx, half, title, col, note) = {
    line((cx, s), (cx - half, 0), (cx + half, 0), close: true, fill: if col == c.orange { c.orange-l } else { c.gray-l }, stroke: none)
    line((cx - 1.9, 0), (cx + 1.9, 0), stroke: 0.5pt + c.sub)
    for k in range(-8, 8) {
      let x = (k + 0.5) * d
      let on = calc.abs(x) < half
      circle((cx + x, 0), radius: 0.07, fill: if on { col } else { white }, stroke: 0.7pt + col)
    }
    line((cx, s), (cx - half, 0), stroke: (paint: col, thickness: 0.8pt, dash: "dashed"))
    line((cx, s), (cx + half, 0), stroke: (paint: col, thickness: 0.8pt, dash: "dashed"))
    circle((cx, s), radius: 0.06, fill: c.ink, stroke: none)
    content((cx + 0.12, s + 0.05), anchor: "west", lab(size: 8.5pt)[P])
    line((cx, -0.35), (cx + half, -0.35), stroke: 0.5pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.3))
    content((cx + half + 0.12, -0.37), anchor: "west", lab(size: 8.5pt, note))
    content((cx, -0.95), lab(size: 8pt, title))
  }
  panel(0, s / calc.sqrt(3), [(a) 止まった電荷の列], c.sub, [$0.58 s$])
  panel(5.4, s / calc.sqrt(3) * 0.6, [(b) $beta = 0.80$ で動く電荷の列], c.orange, [$0.35 s$])
  arr((7.4, 0), (8.0, 0), color: c.orange, w: 1.1pt)
  content((8.05, 0), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$V$])
})

#solution([4], level: "hyojun", title: [つぶれた電場も、並べて足すと丸い], aim: [1個ずつの場を足し合わせて列の場を作り、$gamma$ が消えるしくみを言葉で説明すること。長さの縮みを「だれが測った間隔か」に注意して使うこと。], fuda: "31-1, 31-6, 17-3", back: [第6節の等速運動する電荷の場、第1節の4元電流と、導線の帯電、第17巻第3節の線電荷の電場])[
  #plan[
    P の真下について対称な2つの電荷を組にすると、電場の $x$ 成分が打ち消し合い、軸に垂直な成分だけが残ります。長さ $dif X$ の部分の電荷 $lambda dif X$ について積分します。

    (2) は、同じ積分を途中の長さで止めるだけです。(4) では、同じ電子の列の間隔を、実験室と、電子と一緒に動く系の2つで測り、どちらが何で決まるかを分けます。
  ]
  #solve[
    #strong[(1)]　$X$ と $-X$ にある2つの電荷では、$bold(R)$ の $x$ 成分が逆の符号なので、電場の $x$ 成分は打ち消し合います。軸に垂直な成分は、$bold(R)$ のその成分が $s$ なので、どの電荷からも同じ向きです。電荷 $lambda dif X$ について足し合わせると
    $ E = (gamma lambda s) / (4 pi epsilon_0) integral_(-infinity)^infinity (dif X) / (gamma^2 X^2 + s^2)^(3\/2) $
    です。$gamma X = s tan w$ とおきます。$gamma dif X = s dif w \/ cos^2 w$、$gamma^2 X^2 + s^2 = s^2 \/ cos^2 w$ なので
    $ integral_(-infinity)^infinity (dif X) / (gamma^2 X^2 + s^2)^(3\/2) = 1 / (gamma s^2) integral_(-pi \/ 2)^(pi \/ 2) cos w dif w = 2 / (gamma s^2) $
    です。前にかかっていた $gamma$ と打ち消し合い、残りません。
    $ E = (gamma lambda s) / (4 pi epsilon_0) dot 2 / (gamma s^2) = lambda / (2 pi epsilon_0 s) $

    磁場は、どの電荷でも $bold(B) = bold(V) times bold(E) \/ c^2$ なので、和についても同じ関係です。$bold(V)$ と $bold(E)$ は垂直で、$1 \/ (epsilon_0 c^2) = mu_0$ から
    $ B = (V E) / c^2 = (mu_0 lambda V) / (2 pi s) $
    です。$lambda V$ は電流 $I$ なので、直線電流の磁場 $mu_0 I \/ (2 pi s)$ と同じです。
    #kotae[$E = lambda \/ (2 pi epsilon_0 s)$、$B = mu_0 lambda V \/ (2 pi s)$。$gamma$ は残らない。]

    #strong[(2)]　真下から両側へ長さ $ell$ の部分だけを足します。(1) の置きかえで、$X = ell$ のときの $w$ を $w_1$ とすると、積分は $(2 \/ (gamma s^2)) sin w_1$ です。全体の半分になるのは、$sin w_1 = 1 \/ 2$、つまり $w_1 = 30 degree$ のときです。
    $ gamma ell = s tan 30 degree quad "より" quad ell = s / (sqrt(3) gamma) $
    止まった列（$gamma = 1$）では $s \/ sqrt(3) approx 0.58 s$ です。たとえば $beta = 0.80$ なら $gamma = 5 \/ 3$ で、$0.35 s$ に短くなります（図2）。

    2つの列は、実験室での線密度が同じなので、長さあたりの個数も同じです。電場の半分を作る区間の長さが $1 \/ gamma$ 倍なら、個数も $1 \/ gamma$ 倍です。一方、真下の電荷1個が作る電場は、$X = 0$ を入れると $gamma q \/ (4 pi epsilon_0 s^2)$ で、止まった電荷の $gamma$ 倍です。
    $ gamma "倍（" 1 med "個あたりの強さ）" times 1 / gamma "倍（区間内の電荷の個数）" = 1 med "倍" $
    電場がつぶれて真横に集まっても、力線の本数は増えません。だから、列全体で足すと、もとの丸い場にもどります。
    #zu([2], fig-half, [P の電場の半分を受けもつ部分（色をつけた粒）。1個あたりの強さは (b) が $gamma = 5 \/ 3$ 倍、区間内の電荷の個数は (b) が $3 \/ 5$ 倍（10個に対して6個）で、足した電場は同じになる。])
    #kotae[両側へ $s \/ (sqrt(3) gamma)$ ずつ。止まった列の $1 \/ gamma$ 倍。\ 1個あたりの強さは $gamma$ 倍、区間内の電荷の個数は $1 \/ gamma$ 倍で、打ち消し合う。]

    #strong[(3)]　近似の式の大きさは、$bold(V)$ と $hat(bold(R))$ のなす角の正弦が $s \/ R$ なので、$mu_0 q V s \/ (4 pi R^3)$ で、$R = sqrt(X^2 + s^2)$ です。これは、(1) の1個ずつの磁場
    $ (V E) / c^2 = (mu_0 gamma q V s) / (4 pi (gamma^2 X^2 + s^2)^(3\/2)) $
    で $gamma = 1$ としたものです。(1) の足し算の結果は $gamma$ によらなかったので、$gamma = 1$ としても、答えは同じ $mu_0 lambda V \/ (2 pi s)$ です。

    1個ずつを比べると、近似の式は正しくありません。真下の電荷では、本当の磁場は近似の $gamma$ 倍です。遠くの $abs(X) >> s$ の電荷では、本当の磁場は近似の $1 \/ gamma^2$ 倍です。近くで足りない分と、遠くで余る分が、列全体ではちょうど打ち消し合います。

    これは、偶然ではありません。まっすぐな一様な列では、粒子が動いても、$rho$ と $bold(J)$ は時間によりません。時間によらない電流の磁場は、アンペールの法則だけで決まり、粒子の速さは $lambda V$ を通してしか入りません。
    #kotae[(1) と同じ $mu_0 lambda V \/ (2 pi s)$。近くの電荷で足りない分と、遠くの電荷で余る分が打ち消し合う。]

    #strong[(4)]　長さの縮みは、「同じ列を、止まって見える系と、動いて見える系で測った長さの比」です。電子の列が止まって見えるのは、電子と一緒に動く系です。そこでの間隔を $d_0$ とすると、実験室では縮んで
    $ d = d_0 / gamma quad "より" quad d_0 = gamma d $
    です。電子と一緒に動く系では、電子の間隔は、実験室より広く見えます。

    誤りは、「電流を流しても、電子と一緒に動く系での間隔 $d_0$ が、流す前の $d$ のまま変わらない」と決めてしまったところです。電子は、棒のようにつながってはいません。電流が流れているとき、実験室での電子の間隔は、導線が中性であることで決まります。もし電子が余れば、その電荷の電場が、余りを追い出すからです。実験室で $d$ なので、変わるのは $d_0$ のほうです。

    導線の外の電場は、陽イオンの列と電子の列の和です。(1) から、列の電場は線密度だけで決まり、動く速さによりません。陽イオンの線密度は $e \/ d$、電子は $-e \/ d$ なので
    $ E = (e \/ d) / (2 pi epsilon_0 s) + (-e \/ d) / (2 pi epsilon_0 s) = 0 $
    です。磁場のほうは、動いている電子の列だけが作るので、残ります。
    #kotae[誤りは、電子の系での間隔が変わらないと決めたこと。\ 実験室での間隔 $d$ は中性の条件で決まり、電子の系での間隔が $gamma d$ に広がる。\ 電場は、線密度 $e \/ d$ と $-e \/ d$ の列の和なので0。]
  ]
  #verify(
    unit: [$lambda \/ (epsilon_0 s)$ は (C/m)÷(F/m)÷m で、C/F = V なので V/m です。$mu_0 lambda V \/ s$ は (T·m/A)×A÷m で T です。],
    limit: [$beta -> 0$ では $gamma -> 1$ で、(2) の長さは止まった列の $s \/ sqrt(3)$ に、磁場は0に近づきます。$beta -> 1$ では、電場の半分を作る区間の長さが0に近づき、P の電場は、ほとんど真下の電荷だけが作ります。それでも、和は $lambda \/ (2 pi epsilon_0 s)$ のままです（粒子の間隔が $s \/ gamma$ よりずっと短く、積分で足せるかぎり）。],
    number: [別の道で確かめます。電荷と一緒に動く系では、列は止まっていて、間隔が $gamma$ 倍に広いので、線密度は $lambda \/ gamma$、電場は $lambda \/ (2 pi epsilon_0 gamma s)$ です。実験室へ変換すると、運動に垂直な電場は $gamma$ 倍になり、$lambda \/ (2 pi epsilon_0 s)$ に戻ります。],
  )
  #pitfall[
    #slip([1個の電場が真横で $gamma$ 倍だから、列の電場も $gamma$ 倍だと考える], [$gamma$ 倍になるのは、真下の近くの電荷だけです。遠くの電荷の電場は、逆に弱くなります。], [ガウスの法則で気づけます。軸を囲む円筒から出る流束は、中の電荷 $lambda times$（長さ）だけで決まり、$gamma$ が入るところがありません。])
    #slip([置きかえで $dif X = s dif w \/ cos^2 w$ とし、$1 \/ gamma$ を落とす], [$gamma X = s tan w$ なので、左辺の微分は $gamma dif X$ です。], [電場が $gamma lambda \/ (2 pi epsilon_0 s)$ になり、上と同じく、ガウスの法則と合わなくなります。])
    #slip([(4) で、電子の系での電子の間隔を $d \/ gamma$ とする], [動いて見える系（実験室）のほうが、縮んだ間隔を測ります。], [実験室での間隔が、もう一度縮んで $d \/ gamma^2$ になります。線密度が陽イオンの $gamma^2$ 倍になり、導線が中性だという条件と合いません。])
  ]
  #further[
    電子と一緒に動く系では、電子の間隔は $gamma d$、陽イオンの間隔は $d \/ gamma$ です。線密度の和は $(e \/ d)(gamma - 1 \/ gamma) = gamma beta^2 e \/ d$ で、導線は正に帯電して見えます。中性かどうかは、慣性系によって変わります。
  ]
]
