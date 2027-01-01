#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図1.1：ロジスティック成長 dx/dt = r x (1 − x/K) の右辺のグラフ（r = 1、K = 1）と、x 軸の上の流れの向き。
// 白丸は不安定な固定点 x = 0、黒丸は安定な固定点 x = K。
#let fig11 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.2
  let sy = 5.0
  xy-axes(x0: -0.3, x1: 1.4, y0: -0.35, y1: 0.35, sx: sx, sy: sy, xt: (), yt: (), xl: [$x slash K$], yl: [$dif x slash upright(d) t$])
  fplot(x => x * (1 - x), -0.25, 1.35, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.2pt))
  // 流れの向き
  for (x0, x1) in ((0.3, 0.75), (1.38, 1.15), (-0.08, -0.27)) {
    line((x0 * sx, 0), (x1 * sx, 0), stroke: (paint: c.red, thickness: 1.4pt), mark: (end: "stealth", fill: c.red, scale: 0.55))
  }
  circle((0, 0), radius: 0.09, fill: white, stroke: (paint: c.ink, thickness: 0.9pt))
  circle((1 * sx, 0), radius: 0.09, fill: c.ink, stroke: none)
  content((0.12, -0.25), anchor: "north-west", lab(size: 8pt)[不安定])
  // 目盛りの「1」は黒丸の左下、札「安定」は右上（曲線と重ならないように）
  content((1 * sx - 0.07, -0.13), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$1$])
  content((1 * sx + 0.15, 0.16), anchor: "south-west", lab(size: 8pt)[安定])
})

// 図1.2：振り子の相空間（θ、ω）。エネルギー E = ω²/2 − cos θ が一定の曲線。E < 1 は閉じた軌道（往復）、
// E > 1 は回りつづける軌道、E = 1（赤）はセパラトリクス。黒丸は渦心点 (0, 0)、白丸は鞍点 (±π, 0)。
#let fig12 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 0.62
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.6 * sx, 0), (3.9 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.9 * sy), (0, 3.1 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.9 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$theta$])
  content((0, 3.1 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega$])
  for (k, t, an) in ((-1, [$-pi$], "north-east"), (1, [$pi$], "north-west")) {
    line((k * calc.pi * sx, -0.06), (k * calc.pi * sx, 0.06), stroke: st)
    content((k * calc.pi * sx + k * 0.08, -0.12), anchor: an, lab(size: 8pt, fill: c.sub, t))
  }
  // 閉じた軌道（E < 1）。calc.acos は角度を返すので .rad() で数にする（角度のままだと CeTZ が (角, 半径) の極座標と読む）。
  // θ = θmax sin u と刻んで、端（ω = 0）で縦に立つ形をなめらかに描く。
  for E in (-0.6, 0.0, 0.6) {
    let thmax = calc.acos(-E).rad()
    let pts = range(0, 61).map(j => { let th = thmax * calc.sin(-calc.pi / 2 + calc.pi * j / 60); (th * sx, calc.sqrt(calc.max(0, 2 * (E + calc.cos(th)))) * sy) })
    line(..pts, ..pts.rev().map(p => (p.at(0), -p.at(1))), close: true, stroke: (paint: c.blue, thickness: 0.8pt))
  }
  // 回りつづける軌道（E > 1）
  for E in (1.5, 2.5) {
    for sg in (1, -1) {
      line(..range(0, 81).map(j => { let th = -calc.pi + 2 * calc.pi * j / 80; (th * sx, sg * calc.sqrt(2 * (E + calc.cos(th))) * sy) }), stroke: (paint: c.green, thickness: 0.8pt))
    }
  }
  // セパラトリクス（E = 1）
  for sg in (1, -1) {
    line(..range(0, 81).map(j => { let th = -calc.pi + 2 * calc.pi * j / 80; (th * sx, sg * calc.sqrt(2 * (1 + calc.cos(th))) * sy) }), stroke: (paint: c.red, thickness: 1.1pt))
  }
  circle((0, 0), radius: 0.07, fill: c.ink, stroke: none)
  for k in (-1, 1) { circle((k * calc.pi * sx, 0), radius: 0.08, fill: white, stroke: (paint: c.ink, thickness: 0.8pt)) }
  content((3.25 * sx, 2.75 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[回転])
  content((3.25 * sx, 1.55 * sy), anchor: "west", lab(size: 8pt, fill: c.red)[セパラトリクス])
  content((3.25 * sx, 0.7 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[往復])
})

#opener(no: 1, title: [力学系], subtitle: [状態の変わり方を、状態の空間のベクトル場として見る])

#goals(time: [70〜90分],
  [高い階の微分方程式を1#sym.wj;階の連立方程式に書きかえ、状態の空間のベクトル場として表す#strong[力学系]の見方を説明できる],
  [1~次元の力学系の#strong[固定点]を求め、その近くで1#sym.wj;次まで書いて、安定か不安定かを判定できる],
  [解の一意性から軌道が交わらないことを説明し、振り子の相空間の軌道を、固定点とエネルギーから描ける],
)

#prereq[#box[第14巻第3節]（相空間）、#box[第9巻第6節]（連立線形微分方程式）、#box[第3巻第11節]（平衡点の安定性）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

これまでの巻では、運動方程式を解いて、時刻の関数として答えを求めることが多くありました。単振動や減衰振動のように、運動方程式が線形なら、解は指数関数や三角関数で書け、2~つの解を足したものもまた解になります（重ね合わせ）。

けれども、大きく振れる振り子、生き物の数のふえ方、化学反応、天気の変化は、方程式が非線形で、式で解けることはまれです。

この巻では、解を式で求める代わりに、状態がどちらへ動くかを空間の矢印として描き、その形から運動のようすを読みとる方法を学びます。

この節では、その出発点として、状態の空間と、状態が動かない点（固定点）を調べます。

#recall(src: [#box[第14巻第3節]、#box[第9巻第6節]、#box[第3巻第11節]])[
  - 相空間（#box[第14巻第3節]）：座標と運動量の組を座標とする空間を相空間と呼び、系の状態は相空間の1#sym.wj;点で表されます。$H = p^2 slash (2 m) + U(q)$の系では、$U'(q_0) = 0$の点$(q_0, 0)$がつり合いの点で、$U''(q_0) > 0$なら近くの軌道はほぼ楕円（安定）、$U''(q_0) < 0$ならほぼ双曲線（不安定）でした。振り子では、往復の軌道と回転の軌道を分ける境目の曲線を、#strong[セパラトリクス]と呼びました。
  - 連立線形微分方程式（#box[第9巻第6節]）：$dot(bold(x)) = A bold(x)$（$A$は一定の行列）の解は$bold(x)(t) = ee^(A t) bold(x)(0)$で、$A$の固有値の実部の符号が、解がふえるか減るかを決めます。
  - 平衡点の安定性（#box[第3巻第11節]）：平衡点から少しずらした物体が近くにとどまるとき安定、ずれが大きくなっていくとき不安定です。安定な平衡点のまわりでは、ポテンシャルを2#sym.wj;次まで展開して、角振動数$sqrt(U''(x_0) slash m)$の単振動とみなせました。
]

#part[状態の空間と、ベクトル場]

#step(1, [1#sym.wj;階の連立方程式に書きかえる])[
  長さ$ell$の振り子の運動方程式$dot.double(theta) = -(g slash ell) sin theta$は、2#sym.wj;階の微分方程式です。角速度$omega = dot(theta)$を新しい変数にすると
  $ dot(theta) = omega, quad dot(omega) = -g / ell sin theta $
  と、1#sym.wj;階の微分方程式が2~つ並んだ形に書けます。時刻$t$の状態は、2~つの数の組$(theta, omega)$で決まり、この組の時間の変化の割合が、組そのものの関数として与えられています。

  一般に、$n$~個の変数をまとめて$bold(x) = (x_1, dots, x_n)$と書き
  $ (dif bold(x)) / (dif t) = bold(f)(bold(x)) $
  の形にできます。右辺が時刻を直接ふくまないとき、自励系（autonomous system）と呼びます。この巻では、おもに自励系を扱います。
]

#step(2, [ベクトル場として見る])[
  $bold(x)$をならべた空間（状態の空間）の各点に、矢印$bold(f)(bold(x))$を描いたものが、ベクトル場です。状態は、いまいる点の矢印の向きに、矢印の大きさの速さで動きます。

  力学の系では、状態の空間は#box[第14巻]の相空間です。解を式で求めなくても、矢印をたどれば、状態がどこへ向かうかがわかります。

  $bold(f)$が$bold(x)$の1#sym.wj;次式なら、#box[第9巻]の連立線形微分方程式で、解は$ee^(A t)$で書けました。$bold(f)$が1#sym.wj;次式でない（非線形な）とき、2~つの解を足したものは一般に解にならず、式で解けることはまれです。
]

#definition(title: [定義　力学系])[
  状態を表す変数の組$bold(x)$の時間の変化が、$dif bold(x) slash upright(d) t = bold(f)(bold(x))$のように、状態そのものによって決まる系を、#strong[力学系]（dynamical system）と呼びます。

  $bold(x)$をならべた空間を状態の空間（相空間）、状態が描く曲線を軌道と呼びます。
]

#part[1~次元の力学系と固定点]

#step(3, [流れの向きと固定点])[
  変数が1~つの$dot(x) = f(x)$では、状態の空間は直線です。$f(x) > 0$のところでは$x$はふえ（右へ動き）、$f(x) < 0$のところでは減ります（左へ動く）。

  $f(x^*) = 0$の点$x^*$では、状態は動きません。

  たとえば、生き物の数$x$が、少ないうちは割合$r$でふえ、環境が養える数$K$に近づくとふえにくくなるようすは
  $ dot(x) = r x (1 - x / K) quad (r > 0, K > 0) $
  で表されます（ロジスティック成長）。右辺は$x = 0$と$x = K$で0です。$0 < x < K$では正なので右へ、$x > K$では負なので左へ動きます（図1.1）。

  $x$が少しでも正なら、状態は$K$に近づいていきます。
]

#zu("1.1", fig11, [ロジスティック成長の右辺$dif x slash upright(d) t$のグラフと、$x$#sym.wj;軸の上の流れの向き（赤）。白丸の$x = 0$からは離れ、黒丸の$x = K$には近づく。])

#definition(title: [定義　固定点])[
  力学系$dif bold(x) slash upright(d) t = bold(f)(bold(x))$で、$bold(f)(bold(x)^*) = bold(0)$となる点$bold(x)^*$を、#strong[固定点]（fixed point）と呼びます。

  固定点から出発した状態は、ずっとそこにとどまります。近くから出発した状態が近くにとどまるとき安定、離れていくとき不安定と言います。
]

#step(4, [1#sym.wj;次まで書いて安定性を決める])[
  固定点$x^*$から少しずれた$x = x^* + xi$を考えます。$f$をテイラー展開して1#sym.wj;次まで書く（$f(x^* + xi) approx f(x^*) + f'(x^*) xi$）と、$f(x^*) = 0$なので
  $ dot(xi) = f(x^* + xi) approx f'(x^*) xi $
  です。この式の解は
  $ xi(t) = xi(0) ee^(f'(x^*) t) $
  です。ずれは、$f'(x^*) < 0$なら指数関数で小さくなり（安定）、$f'(x^*) > 0$なら指数関数で大きくなります（不安定）。

  ロジスティック成長では$f'(x) = r (1 - 2 x slash K)$なので、$f'(0) = r > 0$（不安定）、$f'(K) = -r < 0$（安定）です。ずれの大きさは、時間$1 slash abs(f'(x^*))$ほどで$ee$~倍ずつ変わります。
]

#readeq[
  - #strong[意味]：$f'(x^*)$は、固定点のまわりで流れがどれだけ速く近づくか（離れるか）を表す割合です。
  - #strong[符号]：負なら近づく、正なら離れる。$f'(x^*) = 0$のときは1#sym.wj;次の近似では決まらず、2#sym.wj;次以上の項を調べます（確認問題1.1、#box[第4節]）。
  - #strong[単位]：$f'$は$dot(x)$を$x$でわった量で、時間の逆数の単位です。
  - #strong[確かめ]：グラフで見ると、$f$が右下がりに0を横切る点（左から右へ正から負）は、両側から流れが集まるので安定です（図1.1の$x = K$）。
]

#example("read-1",split:false,title: [ロジスティック成長の解])[
  ロジスティック成長の式は、変数を分けて積分でき、解は
  $ x(t) = K / (1 + (K slash x_0 - 1) ee^(-r t)) $
  です（$x_0 = x(0)$）。$t -> infinity$で$ee^(-r t) -> 0$なので、$x_0 > 0$ならどこから出発しても$x -> K$になり、固定点$K$が安定なことと合います。

  $x_0 = K slash 10$では、$K slash 2$に達するのは$9 ee^(-r t) = 1$、つまり$t = (ln 9) slash r approx 2.2 slash r$のときです。
]

#step(5, [解の一意性と、1~次元の運動])[
  $bold(f)$がなめらかなら、ある時刻にある点を通る解は1~つだけです（解の一意性。この巻では証明しません）。

  自励系では、ある点から出発する運動は、いつその点にいても同じ1~つなので、状態の空間で2~つの軌道が交わることはありません。

  1~次元では、このことから強い結論が出ます。$x$は固定点を飛びこえられないので、$x(t)$はいつも一方の向きに動き続け、固定点に近づくか、無限に遠くへ行くかのどちらかです。

  1~次元の自励系では、振動は起こりません。振動には、少なくとも2~次元の状態の空間が必要です。
]

#part[振り子の相空間]

#step(6, [振り子の固定点と軌道])[
  時間の単位を$sqrt(ell slash g)$にとると、振り子の式は$dot(theta) = omega$、$dot(omega) = -sin theta$です。固定点は$omega = 0$、$sin theta = 0$の点で、$(0, 0)$（真下に静止）と$(pi, 0)$（真上に静止）です。

  $theta$と$theta + 2 pi$は同じ状態なので、この2~つだけです。

  エネルギー$E = omega^2 slash 2 - cos theta$は
  $ (dif E) / (dif t) = omega dot(omega) + sin theta thin dot(theta) = -omega sin theta + omega sin theta = 0 $
  で保たれるので、軌道は$E$が一定の曲線です（図1.2）。$(0, 0)$のまわりでは$cos theta approx 1 - theta^2 slash 2$で、$E + 1 approx (omega^2 + theta^2) slash 2$なので、軌道は円に近い閉じた曲線（往復の運動）です。

  $(pi, 0)$のまわりでは、$theta = pi + phi$とおくと$E - 1 approx (omega^2 - phi^2) slash 2$で、軌道は双曲線に近くなり、固定点は不安定です。#box[第14巻]で見た、安定なつり合い（楕円）と不安定なつり合い（双曲線）の形です。
]

#zu("1.2", fig12, [振り子の相空間の軌道（$E = omega^2 slash 2 - cos theta$が一定の曲線）。$E < 1$は真下のまわりを往復する閉じた軌道、$E > 1$は同じ向きに回りつづける回転の軌道。赤の$E = 1$の曲線（セパラトリクス）が2~種類の運動を分ける。])

#step(7, [2~種類の運動を分ける曲線])[
  $E < 1$では、$omega^2 = 2 (E + cos theta) >= 0$となる$theta$の範囲がかぎられ、振り子は往復します。$E > 1$では、どの$theta$でも$omega != 0$で、振り子は同じ向きに回りつづけます（回転）。

  そのあいだの$E = 1$の曲線は、不安定な固定点$(plus.minus pi, 0)$どうしを結び、2~種類の運動を分けます。#box[第14巻第3節]で見たセパラトリクスです。

  この曲線の上の振り子は、真上に近づくほどゆっくりになり、真上に着くまでに無限の時間がかかります。

  そのため、往復の周期は、振幅が大きくなってセパラトリクスに近づくほど長くなり、振幅によらない単振動とはちがいます。これも非線形の効果です。
]

#misread[
  「固定点の安定性は、まわりのポテンシャルの形を見ればいつもわかる」というのは、ポテンシャルから力が決まる力学の系（摩擦が加わってもよい）にかぎった話です。

  一般の力学系$dot(bold(x)) = bold(f)(bold(x))$には、ポテンシャルがあるとはかぎりません。安定性は、固定点のまわりで$bold(f)$を1#sym.wj;次まで書いた式（ステップ4、#box[第2節]）で決めます。
]

#summary[状態の変わり方をベクトル場で表し、固定点のまわりを1#sym.wj;次まで書いて調べます。\ 軌道は交わらず、1~次元の自励系では振動が起こりません。]

#exercise("E1-0", [初めの量を少し変えると],kind:[例題])[
無次元の量$x$が$dot(x)=x(2-x)(x-1)$に従って変わります。初めの値が0.9、1、1.1のとき、時間が十分にたつとそれぞれどの値に近づきますか。固定点を通り過ぎない理由も説明してください。
]

#part[確認問題]

#exercise("s1.1", [1.1])[
  1~次元の力学系$dot(x) = x - x^3$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　固定点をすべて求め、それぞれの安定性を$f'(x^*)$の符号で判定しなさい。],
    [(2)　$x(0) = 0.1$と$x(0) = -2$から出発した状態は、それぞれどこへ向かいますか。流れの向きから答えなさい。],
    [(3)　$dot(x) = x^3$の固定点$x = 0$では$f'(0) = 0$です。流れの向きから、この固定点が安定か不安定かを判定しなさい。],
  )
]

#exercise("s1.2", [1.2])[
  摩擦のない運動$dot.double(x) = x - x^3$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$v = dot(x)$として1#sym.wj;階の連立方程式に書きかえ、固定点をすべて求めなさい。],
    [(2)　$E = v^2 slash 2 - x^2 slash 2 + x^4 slash 4$が保たれることを示しなさい。],
    [(3)　各固定点のまわりで$E$を2#sym.wj;次まで展開し、軌道が楕円に近いか双曲線に近いかを答えなさい。],
    [(4)　原点で交わる$E = 0$の曲線が、解の一意性と矛盾しない理由を説明しなさい。],
  )
]

#exercise("s1.3", [1.3])[
  ロジスティック成長$dot(x) = r x (1 - x slash K)$を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$r>0$、$K>0$、$x_0>0$とします。$x(t)=K slash (1+(K slash x_0-1) exp(-r t))$が、この式と$x(0) = x_0$を満たすことを確かめなさい。],
    [(2)　増加率$r$は年あたり0.50、$K$は1000匹です。初めに10匹いたとき、500匹になるのは何年後ですか。],
  )
]

#deepdive[
  解の一意性は、$bold(f)$がなめらか（正確には、リプシッツ条件と呼ばれる条件を満たす）なら成り立ちます。

  $dot(x) = sqrt(abs(x))$のように、$x = 0$で微分できない右辺では、$x = 0$から出発する解が1~つに決まりません。また、右辺が時刻をふくむ系（たとえば外から周期的に力を加えた振り子）は、時刻を1~つの変数に加えて、1~つ次元の高い自励系として扱えます。この見方は、#box[第5節]のポアンカレ断面で使います。
]

#block(width:100%,breakable:false)[
#part[要点・関連節]

#clear-check(
  ([高い階の微分方程式を1#sym.wj;階の連立方程式に書きかえ、力学系をベクトル場として説明できる], [ステップ1・2、定義（力学系）、確認問題1.2]),
  ([1~次元の力学系の固定点を求め、1#sym.wj;次まで書いて安定性を判定できる], [ステップ3・4、定義（固定点）、図1.1、式を読む、#study-ref("read-1")[解説例「ロジスティック成長の解」]、確認問題1.1・1.3]),
  ([軌道が交わらないことを説明し、振り子の相空間の軌道を固定点とエネルギーから描ける], [ステップ5〜7、図1.2、よくある誤解、確認問題1.2]),
)

#nextsec([第2節　固定点の分類])[
  振り子の2~つの固定点は、まわりの軌道の形がまったくちがいました。次の節では、2~次元の力学系の固定点のまわりを1#sym.wj;次まで書き、行列の固有値で、固定点のまわりの軌道の形を分類します。
]
]
