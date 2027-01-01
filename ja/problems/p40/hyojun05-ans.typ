#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：一様な力のポテンシャル V = −Fx（右下がりの直線）と、ε/F だけ左へずらした波（ε > 0）
#let fig-tilt = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let V(x) = 1.45 - 0.42 * x
  line((-3.3, 0), (3.5, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line((-3.2, V(-3.2)), (3.2, V(3.2)), stroke: 1.3pt + c.sub)
  content((-3.1, V(-3.2) + 0.08), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$V = -F x$])
  let g(x, a) = 0.75 * calc.exp(-calc.pow((x - a) / 0.42, 2))
  let (a, b) = (1.3, -1.1)
  // 波（それぞれの場所の V の高さに乗せて描く）
  line((a - 1.0, V(a)), (a + 1.0, V(a)), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dotted"))
  line((b - 1.0, V(b)), (b + 1.0, V(b)), stroke: (paint: c.blue, thickness: 0.6pt, dash: "dotted"))
  curve(x => (x, V(a) + g(x, a)), a - 1.0, a + 1.0, stroke: (paint: c.orange, thickness: 1.3pt, dash: "dashed"))
  curve(x => (x, V(b) + g(x, b)), b - 1.0, b + 1.0, stroke: 1.5pt + c.blue)
  content((a + 0.42, V(a) + 0.62), anchor: "west", lab(fill: c.orange)[$psi(x)$])
  content((b + 0.42, V(b) + 0.66), anchor: "west", lab(fill: c.blue)[$psi(x + epsilon \/ F)$])
  // ずれと高さの差
  line((b, 0.0), (b, V(b)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((a, 0.0), (a, V(a)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((a, 0.22), (b, 0.22), stroke: 0.6pt + c.ink, mark: (end: "stealth", fill: c.ink, scale: 0.4))
  content(((a + b) / 2, 0.28), anchor: "south", lab(size: 8pt)[$epsilon \/ F$])
  line((3.3, V(a)), (3.3, V(b)), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  line((a + 1.0, V(a)), (3.4, V(a)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  line((b + 1.0, V(b)), (3.4, V(b)), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((3.4, (V(a) + V(b)) / 2), anchor: "west", lab(size: 8pt)[$epsilon$])
  arr((-0.45, -0.45), (0.65, -0.45), color: c.red, w: 1.1pt)
  content((0.75, -0.45), anchor: "west", lab(fill: c.red)[力 $F$])
})

#solution([5], level: "hyojun", title: [時計になる観測量は、作れるか], aim: [交換関係1つから、はしごの論法で「ありえないこと」を導くこと。時間とエネルギーの不確定性関係が、何についての話なのかを言い分けること。], fuda: "40-7, 40-8, 40-9", back: [第8節のハイゼンベルクの運動方程式、第7節の交換子の計算（関数の入った交換子）、第9節のはしご])[
  #plan[
    $[hat(T), hat(H)] = ii ℏ$ は、$[hat(x), hat(p)] = ii ℏ$ と同じ形です。だから、$[f(hat(x)), hat(p)] = ii ℏ f'(hat(x))$ と同じ計算が、そのまま使えます。

    (2) では、$hat(W)$ が、調和振動子の $hat(a)^dagger$ のように、エネルギーの段を移す演算子になります。違うのは、段の幅 $epsilon$ を自由に選べることです。そこに矛盾が出ます。
  ]
  #solve[
    #strong[(1)]　ハイゼンベルクの運動方程式に入れます。$[hat(T), hat(H)] = ii ℏ$ の両辺を $hat(U)^dagger$ と $hat(U)$ ではさむと、$[hat(T)_"H", hat(H)] = ii ℏ$ です。したがって
    $ (dif hat(T)_"H") / (dif t) = 1 / (ii ℏ) [hat(T)_"H", hat(H)] = 1, quad hat(T)_"H" (t) = hat(T) + t $
    です。期待値は $chevron.l T chevron.r_t = chevron.l T chevron.r_0 + t$ で、どんな状態でも、1秒に1秒ずつ進みます。広がりも変わりません。だから、理想の時計と呼べます。
    #kotae[$hat(T)_"H" (t) = hat(T) + t$。期待値は、1秒に1秒ずつ増える。]

    #strong[(2)]　交換子の積の規則を使うと、$[hat(T)^2, hat(H)] = hat(T) [hat(T), hat(H)] + [hat(T), hat(H)] hat(T) = 2 ii ℏ hat(T)$ です。くり返すと $[hat(T)^n, hat(H)] = ii ℏ n hat(T)^(n - 1)$ で、これは $T^n$ を $T$ で微分したものの $ii ℏ$ 倍です。指数関数の級数の項ごとに使うと
    $ [hat(W), hat(H)] = ii ℏ dot (ii epsilon) / ℏ hat(W) = -epsilon hat(W), quad "つまり" quad hat(H) hat(W) = hat(W) hat(H) + epsilon hat(W) $
    です。これを $|E chevron.r$ にかけると
    $ hat(H) (hat(W) |E chevron.r) = hat(W) E |E chevron.r + epsilon hat(W) |E chevron.r = (E + epsilon) (hat(W) |E chevron.r) $
    となり、$hat(W) |E chevron.r$ は、固有値 $E + epsilon$ のケットです。

    $hat(W) |E chevron.r$ が0でないことも確かめます。$hat(T)$ は観測量でエルミートなので、$hat(W)^dagger = ee^(-ii epsilon hat(T) \/ ℏ)$ で、$hat(W)^dagger hat(W) = hat(1)$ です。$hat(W)$ はユニタリで大きさを変えないので、$hat(W) |E chevron.r$ の大きさは1です。つまり、エネルギー $E + epsilon$ の状態が、本当にあります。

    $epsilon$ は、どんな実数でもかまいません。調和振動子のはしごでは、段の幅が $ℏ omega$ に決まっていて、いちばん下で $hat(a) |0 chevron.r = 0$ と止まりました。$hat(W)$ のはしごは、どんな幅でも移れて、0になって止まることもありません。$epsilon$ を大きな負の数に選べば、エネルギーがいくらでも低い状態ができてしまいます。これは、いちばん下があることに反します。

    自由な粒子のように、固有状態が規格化できない場合でも、同じことが言えます。先ほどの $hat(H) hat(W)$ の式の左から、$hat(W)^dagger$ をかけます。
    $ hat(W)^dagger hat(H) hat(W) = hat(H) + epsilon $
    どんな状態でも、$hat(W)$ をかけると、エネルギーの期待値が $epsilon$ だけ変わります。
    #kotae[$[hat(W), hat(H)] = -epsilon hat(W)$。$hat(W) |E chevron.r$ は、エネルギー $E + epsilon$ の固有状態。\ $epsilon$ を負の大きな数にすると、いくらでも低いエネルギーが作れて、いちばん下があることに反する。]

    #strong[(3)]　$hat(p)$ は $hat(p)^2$ と交換するので、残るのは力の項だけです。
    $ [hat(p) / F, hat(H)] = 1 / F [hat(p), -F hat(x)] = -[hat(p), hat(x)] = [hat(x), hat(p)] = ii ℏ $
    次に、$hat(W) = ee^(ii epsilon hat(p) \/ (F ℏ))$ を位置表示で書きます。$hat(p) = -ii ℏ upright(d) \/ upright(d) x$ なので、指数は $(epsilon \/ F) upright(d) \/ upright(d) x$ です。$a = epsilon \/ F$ とおいて級数で書くと
    $ hat(W) psi(x) = sum_(k = 0)^infinity a^k / k! (dif^k psi) / (dif x^k) = psi(x + a) = psi(x + epsilon / F) $
    です。まんなかの和は、$psi(x + a)$ の $x$ のまわりのテイラー級数です。

    $psi(x + a)$ のグラフは、$psi(x)$ を左へ $a$ だけずらしたものです。$epsilon > 0$ なら、力と反対の向きに $epsilon \/ F$ だけ動かすことになります（図1）。ポテンシャルエネルギー $-F x$ は、どこでも $F times epsilon \/ F = epsilon$ だけ高くなります。波の形は変わらないので、運動エネルギーは同じです。だから、エネルギーは全体で $epsilon$ だけ上がります。

    $V = -F x$ は、右へ行くほど、どこまでも下がります。この粒子のエネルギーには、いちばん下がありません。(2) の結論は「いちばん下があれば作れない」なので、ぶつかりません。
    #zu([1], fig-tilt, [一様な力のポテンシャル（灰色）と、$hat(W)$ のはたらき（$epsilon > 0$）。橙の破線の波を、力と反対の向きに $epsilon \/ F$ だけずらすと、青の波になり、エネルギーが $epsilon$ だけ上がる。])
    #kotae[$[hat(p) \/ F, hat(H)] = ii ℏ$。$hat(W) psi(x) = psi(x + epsilon \/ F)$ で、力と反対の向きに $epsilon \/ F$ だけずらす。\ $V = -F x$ にはいちばん下がないので、(2) とぶつからない。]

    #strong[(4)]　(2) から、エネルギーにいちばん下がある粒子には、$[hat(T), hat(H)] = ii ℏ$ を満たす $hat(T)$ がありません。だから、「時刻を測った値の標準偏差」$sigma_T$ を、この関係から決めることはできません。量子力学の $t$ は、測って値がばらつく観測量ではなく、状態がいつのものかを示す数です。

    そこで、与えられた不等式を、$sigma_A$ を変わる速さで割った形にします。
    $ sigma_A / abs(upright(d) chevron.l A chevron.r \/ upright(d) t) >= ℏ / (2 sigma_E) $
    左辺は、期待値 $chevron.l A chevron.r$ が、いまの速さで、自分の広がり $sigma_A$ の分だけ動くのにかかる時間です。変化が、はっきりわかるほどになるまでの時間とも言えます。この時間は、どんな観測量を選んでも、$ℏ \/ (2 sigma_E)$ より短くなりません。速く変わる状態は、エネルギーが広がっています。エネルギーがぴったり決まった定常状態は、いつまでも変わりません。
    #kotae[時刻の測定のばらつきの話ではなく、変化にかかる時間の話。\ どの観測量の期待値も、自分の広がりの分だけ変わるのに、$ℏ \/ (2 sigma_E)$ 以上かかる。]
  ]
  #verify(
    unit: [$[hat(T), hat(H)]$ の単位は s × J で、$ℏ$ と同じです。$epsilon hat(T) \/ ℏ$ は J × s ÷ (J·s) で単位がなく、指数に入れられます。$epsilon \/ F$ は J ÷ N で m です。],
    limit: [$epsilon -> 0$ では $hat(W) -> hat(1)$ で、波動関数もエネルギーも変わりません。(4) で $sigma_E -> 0$ とすると、変化にかかる時間が限りなく長くなり、定常状態に合います。],
    number: [大きさ $1.0 times 10^3$~V/m の一様な電場の中に、電子を置きます。電荷の大きさは $1.60 times 10^(-19)$~C なので、力は $1.6 times 10^(-16)$~N です。$epsilon = 1 "eV"$ なら、ずらす距離 $epsilon \/ F$ は $1.0 times 10^(-3)$~m、つまり 1 mm です。1 mm はなれた2点の電位の差が 1 V であることと合います。],
  )
  #pitfall[
    #slip([$psi(x + epsilon \/ F)$ を、右へずらした波だと読む], [$psi(x)$ の山が $x = 0$ にあれば、$psi(x + a)$ の山は $x = -a$ にあります。], [右（力の向き）へずらすと、$-F x$ は $epsilon$ だけ下がります。エネルギーが $epsilon$ だけ上がるという (2) の結果と、符号が逆になります。])
    #slip([「時計は作れない」と言い切る], [作れないのは、どんな状態でも狂わない、理想の時計です。], [実際の時計は、針の位置など、かぎられた状態と時間の範囲で時刻とともに動く量を読みます。はじめの条件「どんな状態でも」を思い出すと、区別がつきます。])
    #slip([$[hat(W), hat(H)] = +epsilon hat(W)$ と符号をまちがえる], [$ii ℏ$ と $ii epsilon \/ ℏ$ をかけると、$ii dot ii = -1$ が出ます。], [$epsilon$ は正にも負にもとれるので、(2) の結論は変わらず、そこでは気づけません。(3) で、ずらす向きとポテンシャルの上がり下がりを比べると気づけます。])
  ]
  #further[
    自由な粒子でも、運動量がほぼ $p_0$ にそろった波束なら、$hat(T) = m hat(x) \/ p_0$ がおよその時計になります。交換子は $ii ℏ hat(p) \/ p_0$ で、この波束の上ではほぼ $ii ℏ$ だからです。通った距離から時刻を読む時計で、運動量のばらつきの分だけ、少しずつ狂っていきます。
  ]
]
