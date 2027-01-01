#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：v = 0.10c の波形。横軸は ωt′（度）、縦軸は E_y を μ₀qvω/(4πr) で割った値。青：sin x + 0.2 cos 2x、破線：sin x
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (2 * calc.pi * sx + 0.95, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.45 * sy), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2 * calc.pi * sx + 1.0, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega t'$])
  content((0, 1.35 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$E_y$])
  for (k, tx) in ((1, [$1$]), (-1, [$-1$])) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub, tx))
  }
  for (k, tx, an, dy) in ((0.5, [$90 degree$], "north", -0.12), (1, [$180 degree$], "north-east", -0.1), (1.5, [$270 degree$], "south", 0.12), (2, [$360 degree$], "north-west", -0.1)) {
    line((k * calc.pi * sx, -0.06), (k * calc.pi * sx, 0.06), stroke: st)
    content((k * calc.pi * sx, dy), anchor: an, lab(size: 8pt, fill: c.sub, tx))
  }
  fplot(x => calc.sin(x), 0, 2 * calc.pi, sx: sx, sy: sy, n: 160, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dashed"))
  fplot(x => calc.sin(x) + 0.2 * calc.cos(2 * x), 0, 2 * calc.pi, sx: sx, sy: sy, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  for (k, y) in ((0, 0.2), (0.5, 0.8), (1, 0.2), (1.5, -1.2)) {
    circle((k * calc.pi * sx, y * sy), radius: 0.055, fill: c.blue, stroke: none)
  }
  content((0.5 * calc.pi * sx, 0.8 * sy - 0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[$0.8$])
  content((1.5 * calc.pi * sx, -1.2 * sy - 0.08), anchor: "north", lab(size: 8pt, fill: c.blue)[$-1.2$])
  content((0.5 * calc.pi * sx, 1.0 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[双極子放射だけ])
  // 電荷の位置の小さな図（P は右の遠く）
  let dial(cx, cy, a, body, col) = {
    circle((cx, cy), radius: 0.34, stroke: (paint: c.sub, thickness: 0.6pt))
    let q = (cx + 0.34 * calc.cos(a), cy + 0.34 * calc.sin(a))
    arr(q, (q.at(0) - 0.55 * calc.sin(a), q.at(1) + 0.55 * calc.cos(a)), color: c.orange, w: 1pt, s: 0.4)
    circle(q, radius: 0.065, fill: c.blue, stroke: none)
    content((cx + 0.75, cy), anchor: "west", lab(size: 8pt, fill: col, body))
  }
  dial(10.5, 1.05, 90deg, [$90 degree$：P から\ 遠ざかる], c.ink)
  dial(10.5, -1.05, 270deg, [$270 degree$：P へ\ 近づく], c.ink)
})

#solution([5], level: "hatten", title: [回る電荷の電波は、正弦波からどうずれるか], aim: [リエナール-ヴィーヒェルトポテンシャルを遠くの点に使い、遅れた時刻のゆれを1次まで解きほぐして、波形のひずみとその原因を読みとること。], fuda: "28-3, 28-5, 28-9", back: [第9節のリエナール-ヴィーヒェルトポテンシャルと遅れた時刻、第3節・第5節の遠くでの場の求め方])[
  #plan[
    電荷が速く動くと、P までの距離が1周のあいだに変わるので、遅れも一定ではなくなります。そこで、「遅れた時刻の電荷の位置と速度」で正確に書けるリエナール-ヴィーヒェルトポテンシャルから始めます。

    $A_y$ には、$v \/ c$ が2か所に入ります。係数の分母と、遅れた時刻 $t_upright(r)$ の中です。どちらも1次まで展開し、$t'$ だけの式にしてから、時刻で微分して電場にします。
  ]
  #solve[
    #strong[(1)]　#strong[距離と遅れた時刻]　電荷の位置を $bold(w)(t)$ とします。P は $x$ 軸の上のとても遠い点なので、電荷から P へ向かう向き $hat(bold(R))$ は、いつも $bold(e)_x$ とみてかまいません。遅れた位置から P までの距離は、位置の $x$ 成分の分だけ $r$ より短くなります。
    $ R = r - b cos omega t_upright(r) $
    捨てた項は $b^2 \/ r$ くらいの長さで、$r$ が大きいほど0に近づきます。遅れた時刻の条件 $c(t - t_upright(r)) = R$ に入れ、$t' = t - r \/ c$ と $b = v \/ omega$ を使うと、次の関係になります。
    $ t' = t_upright(r) - v / (omega c) cos omega t_upright(r) $

    #strong[ポテンシャル]　リエナール-ヴィーヒェルトポテンシャルは、次の式でした。右辺の量は、どれも遅れた時刻の値です。
    $ bold(A) = mu_0 / (4 pi) (q bold(v)) / (R (1 - hat(bold(R)) dot bold(v) \/ c)) $
    電荷の速度は $bold(v) = v(-sin omega t, cos omega t, 0)$ なので、遅れた時刻では $hat(bold(R)) dot bold(v) = -v sin omega t_upright(r)$ です。分母の $R$ は $r$ とみてかまいません（違いは $1 \/ r^2$ の項です）。$y$ 成分は、次のようになります。
    $ A_y = (mu_0 q v) / (4 pi r) (cos omega t_upright(r)) / (1 + (v \/ c) sin omega t_upright(r)) $

    #kotae[$A_y = (mu_0 q v \/ (4 pi r)) cos omega t_upright(r) \/ [1 + (v \/ c) sin omega t_upright(r)]$、$t' = t_upright(r) - (v \/ (omega c)) cos omega t_upright(r)$。]

    #strong[(2)]　#strong[$t_upright(r)$ を $t'$ で書く]　(1) の関係から $omega t_upright(r) = omega t' + (v \/ c) cos omega t_upright(r)$ です。右辺の第2項には、もう $v \/ c$ がかかっています。1次までなら、その中の $t_upright(r)$ を $t'$ に置きかえても、違いは2次です。
    $ omega t_upright(r) approx omega t' + v / c cos omega t' $
    この小さなずれを $cos$ に入れます。$cos(x + h) approx cos x - h sin x$ を使うと、#strong[遅れた時刻のゆれ]からの分が、右辺の第2項に出ます。
    $ cos omega t_upright(r) approx cos omega t' - v / c sin omega t' cos omega t' $

    #strong[係数の展開]　$1 \/ (1 + h) approx 1 - h$ を使います。
    $ 1 / (1 + (v \/ c) sin omega t_upright(r)) approx 1 - v / c sin omega t' $
    これを $cos omega t'$ にかけると、#strong[係数]からの分も、同じ $-(v \/ c) sin omega t' cos omega t'$ になります。

    #strong[足して電場にする]　2つの分を足し、$2 sin omega t' cos omega t' = sin 2 omega t'$ を使います。
    $ A_y approx (mu_0 q v) / (4 pi r) (cos omega t' - v / c sin 2 omega t') $
    電場は $bold(E) = -nabla phi - partial bold(A) \/ partial t$ です。遠くでは、$phi$ は $t - r \/ c$ を通して変わるので、$1 \/ r$ の大きさの $nabla phi$ は $bold(e)_x$ の向きだけで、$E_y$ には現れません。$t$ での微分は $t'$ での微分と同じなので、次の式になります。
    $ E_y = -(partial A_y) / (partial t) = (mu_0 q v omega) / (4 pi r) (sin omega t' + 2 v / c cos 2 omega t') $

    #strong[双極子放射と比べる]　双極子モーメントの $y$ 成分は $p_y = q b sin omega t$ で、P での放射場は $-mu_0 dot.double(p)_y \/ (4 pi r)$ です。$b omega = v$ を使うと
    $ -mu_0 / (4 pi r) (-q b omega^2 sin omega t') = (mu_0 q v omega) / (4 pi r) sin omega t' $
    で、上の式の第1項と一致します。第2項が、双極子放射の式にはない、2倍の角振動数 $2 omega$ の波です。その振れ幅の $2 v \/ c$ のうち、遅れた時刻のゆれからの分と、係数からの分が、ちょうど $v \/ c$ ずつです。

    $v = 0.10 c$ では、振れ幅の比は $2 v \/ c = 0.20$ です。強度は振れ幅の2乗に比例するので、$0.20^2 = 0.040$ 倍、つまりもとの波の 4% です。

    #kotae[$E_y = (mu_0 q v omega \/ (4 pi r)) [sin omega t' + (2 v \/ c) cos 2 omega t']$。新しい波の振動数は回転の2倍。\ 遅れた時刻のゆれと、係数から半分ずつ。$v = 0.10 c$ で、振れ幅は0.20倍、強度は0.040倍。]

    #strong[(3)]　#strong[波形]　$mu_0 q v omega \/ (4 pi r)$ を単位にすると、$E_y = sin omega t' + 0.20 cos 2 omega t'$ です。$omega t' = 0 degree$、$90 degree$、$180 degree$、$270 degree$ で、$0.2$、$0.8$、$0.2$、$-1.2$ になります（図2）。正の山は低く幅が広く、負の谷は深く幅がせまい波形です。

    #zu([2], fig2, [$v = 0.10 c$ のときの $E_y$（青）。単位は $mu_0 q v omega \/ (4 pi r)$。灰色の破線は双極子放射だけの波形。右の円は、その電波が出たときの電荷の位置と動く向き（P は右の遠く）。])

    #strong[最も強いとき]　大きさが最も大きいのは $omega t' = 270 degree$ の $1.2$ です。このとき、遅れた時刻でも $cos omega t_upright(r) = 0$、$omega t_upright(r) = 270 degree$ で、電荷は点 $(0, -b)$ にあり、速度は $+x$ の向き、つまり P へまっすぐ近づいています。反対に、点 $(0, b)$ で P から遠ざかるときの電波は、$0.8$ に弱まっています。

    近づきながら出した電波は、あとから出た分ほど P までの道のりが短いので、つまって届きます。同じ変化が短い時間に起こるので、$A_y$ の時間変化が速くなり、電場が強くなります。遠ざかるときは、のびて届くので弱くなります。

    #strong[$z$ 軸の上の点]　$z$ 軸の上の点から見ると、電荷までの距離は $sqrt(r^2 + b^2)$ で、1周のあいだ変わりません。遅れは一定なので、遅れた時刻はゆれません。また、遠くの点へ向かう向きは $z$ 軸の向きとみてよく、速度は $x y$ 平面の中にあるので、$hat(bold(R)) dot bold(v) = 0$ で、係数も1のままです。1次のずれの原因が、2つともありません。

    #kotae[波形は図2。最も強いのは、電荷が点 $(0, -b)$ で P へ近づくときに出た電波。\ $z$ 軸の上では、距離が一定で、速度が視線に垂直なので、2つの原因がどちらもない。]
  ]
  #verify(
    unit: [$mu_0 q v omega \/ r$ の単位は、(H/m)·C·(m/s)·(1/s) を m で割った H·A/(s·m) で、V/m です（C/s $=$ A、H·A/s $=$ V）。$v \/ c$ には単位がなく、かっこの中は数だけです。],
    limit: [$v \/ c -> 0$ では第2項が消えて、双極子放射だけの正弦波に戻ります。$A_y$ は周期的に変わるので、その時間微分である $E_y$ の1周期の平均は0です。$sin omega t'$ も $cos 2 omega t'$ も平均が0で、合っています。],
    number: [最も強い瞬間（$omega t_upright(r) = 270 degree$）の値は、展開せずに (1) の式を微分しても求められます。係数から1回、$t_upright(r)$ の進み方から1回、合わせて2回 $1 \/ (1 - v \/ c)$ がかかるので、$1 \/ 0.90^2 approx 1.23$ です。$90 degree$ では $1 \/ 1.1^2 approx 0.83$ です。1次までの $1.2$、$0.8$ との差は 0.03 くらいで、$(v \/ c)^2 = 0.01$ の数倍に収まっています。],
  )
  #pitfall[
    #slip([係数 $1 \/ (1 - hat(bold(R)) dot bold(v) \/ c)$ だけを入れ、$t_upright(r)$ は $t'$ に等しいとする], [係数と遅れた時刻のゆれは、どちらも $v \/ c$ の1次で、同じ大きさです。], [2倍の振動数の波が半分になり、振れ幅の比が0.10、強度が 1% と出ます。ゆれだけを入れて係数を忘れても、同じ値になります。最も強いときの値が1.1になり、確かめの1.23と合わないことで気づけます。])
    #slip([$E_y$ を、$t$ ではなく $t_upright(r)$ での微分で計算する], [$t_upright(r)$ は $t$ と同じ速さでは進みません。$upright(d) t_upright(r) \/ upright(d) t = 1 \/ [1 + (v \/ c) sin omega t_upright(r)]$ がかかります。], [$t'$ で書き直すと、一定の値 $v \/ (2 c)$ が残り、2倍の波の振れ幅も $3 v \/ (2 c)$ になります。周期的なポテンシャルの微分なのに、平均が0になりません。])
  ]
  #further[
    $v$ が光の速さに近づくと、近づくときの $1 \/ (1 - v \/ c)^2$ が急に大きくなり、谷は細く鋭くなります。鋭い波形には、3倍、4倍と、高い倍数の振動数がたくさん混ざります。光に近い速さで回る電子が、回転の振動数よりずっと高い振動数の光を出すのは、このためです。
  ]
]
