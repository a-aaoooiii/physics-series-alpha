#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：速度 V で右へ動く板。左の面には相対速度 v − V、右の面には v + V で当たる
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：板と分子
  rect((-0.09, -1.15), (0.09, 1.15), fill: c.gray-l, stroke: 0.8pt + c.ink)
  arr((0.09, 0.0), (0.85, 0.0), color: c.red, w: 1.2pt, s: 0.45)
  content((0.92, 0.0), anchor: "west", lab(size: 8pt, fill: c.red)[$V$])
  for (y, sgn) in ((0.62, -1), (0.62, 1)) {
    circle((sgn * 2.0, y), radius: 0.1, fill: c.blue, stroke: none)
    arr((sgn * 1.88, y), (sgn * 0.95, y), color: c.blue, w: 1pt, s: 0.45)
    content((sgn * 1.45, y + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[速さ $v$])
  }
  content((-1.45, -0.6), anchor: "center", lab(size: 8pt)[後ろの面：\ 近づく速さ $v - V$])
  content((1.55, -0.75), anchor: "center", lab(size: 8pt)[前の面：\ 近づく速さ $v + V$])
})

// 図2：⟨V²⟩ の近づき方（横軸は t/(M/b)）
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let ox = 0
  let oy = 0
  let sx = 1.25
  let sy = 1.55
  let st = (paint: c.sub, thickness: 0.5pt)
  line((ox - 0.15, oy), (ox + 3.0 * sx + 0.25, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 0.12), (ox, oy + 1.25 * sy + 0.15), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 3.0 * sx + 0.3, oy), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  content((ox, oy + 1.25 * sy + 0.2), anchor: "south", lab(size: 8pt, fill: c.sub)[$chevron.l V^2 chevron.r$])
  line((ox, oy + sy), (ox + 3.0 * sx, oy + sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  content((ox - 0.1, oy + sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$k_upright(B) T \/ M$])
  curve(t => (ox + t * sx, oy + (1 - calc.exp(-2 * t)) * sy), 0, 3.0, stroke: (paint: c.blue, thickness: 1.4pt))
  curve(t => (ox + t * sx, oy + (1 - calc.exp(-0.2 * t)) * sy), 0, 3.0, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  line((ox + sx, oy - 0.06), (ox + sx, oy + 0.06), stroke: st)
  content((ox + sx, oy - 0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$M \/ b$])
  content((ox + 1.15 * sx, oy + 0.8 * sy), anchor: "north-west", lab(size: 8pt, fill: c.blue)[1.0 Pa])
  content((ox + 1.75 * sx, oy + 0.22 * sy), anchor: "north-west", lab(size: 8pt, fill: c.orange)[0.10 Pa])
})

#solution([4], level: "hatten", title: [押しもどす衝突と、ゆらす衝突は同じもの], aim: [分子の衝突を数えて、抵抗の係数と運動量のゆらぎを別々に求め、2つの結びつきから等分配則が出てくることを確かめること。], fuda: "36-4, 36-5, 36-7, 36-8", back: [第7節の壁に当たる分子の数え方と流束、第8節の抵抗力 $-b v$ とアインシュタインの関係式、第4節のゆらぎと応答の関係、第5節の等分配則、第34巻第5節のポアソン分布])[
  #plan[
    どちらの小問も、「当たる数」×「1回に渡す運動量」を、速度について足し上げます。(1) では、板が動くと、前の面には速く、後ろの面には遅く当たることに注目します。当たる数と、渡す運動量の両方が変わります。

    (2) では、平均の押しは両側で打ち消し合いますが、当たる数のばらつきは打ち消し合いません。独立なものの和では分散が足し算になることと、ポアソン分布の分散が平均に等しいことを使います。(3) は、短い時間の速度の変化を2乗して平均し、2つの効果を1つの式に入れます。
  ]
  #solve[
    #strong[(1)]　#strong[1回の衝突]　板といっしょに動いて見ると、分子は、近づく速さのまま逆向きにはね返ります（板は分子よりずっと重いので、1回の衝突では、板の速度はほとんど変わりません）。渡す運動量の大きさは、$2 m times$（近づく速さ）です。面に沿った速度の成分は衝突で変わらないので、$x$ 成分だけを考えます。

    板が $+x$ の向きに $V$ で動いているとします。前の面（右）には、$-x$ の向きに速さ $v$ で進む分子が、近づく速さ $v + V$ で当たります。後ろの面（左）には、$+x$ の向きに速さ $v$ で進む分子が、近づく速さ $v - V$ で当たります（図1）。

    #zu([1], fig1, [右へ $V$ で動く板。前の面には速く、たくさん当たり、後ろの面には遅く、少なく当たる。])

    #strong[当たる数]　速さが $v$ から $v + dif v$ の分子が、時間 $Delta t$ のあいだに前の面に当たるのは、はじめに面から $(v + V) Delta t$ 以内にいるものです。その数は $n f(v) dif v times A (v + V) Delta t$ です。後ろの面では $v + V$ を $v - V$ に変えます。

    #strong[力の平均]　1秒あたりに受けとる運動量を、向きをつけて足します。
    $ "力" = integral_0^infinity n A f(v) [2 m (v - V)^2 - 2 m (v + V)^2] dif v $
    ここでは、積分の下の端を、どちらも0としました。正しくは、板に追いつける分子だけなので、端が $V$ だけずれます。けれども、ずれた幅 $V$ の中では、角かっこの1つの項も $V^2$ の程度なので、違いは $V^3$ の程度で、1次までの計算には現れません。

    角かっこを展開すると、$v^2$ と $V^2$ の項は打ち消し合い、$2 m times (-4 v V) = -8 m v V$ だけが残ります。
    $ "力" = -8 m n A V integral_0^infinity v f(v) dif v $
    残った積分は、壁に当たる流束と同じ形です。$integral_0^infinity v ee^(-m v^2 \/ (2 k_upright(B) T)) dif v = k_upright(B) T \/ m$ を使うと
    $ integral_0^infinity v f(v) dif v = sqrt(m / (2 pi k_upright(B) T)) dot (k_upright(B) T) / m = sqrt((k_upright(B) T) / (2 pi m)) = 1 / 4 chevron.l v chevron.r $
    です。したがって、力は $-2 m n A chevron.l v chevron.r V$ です。

    #kotae[$b = 2 m n A chevron.l v chevron.r$。]

    #strong[(2)]　#strong[平均]　板が止まっていれば、両側の面に同じように当たるので、平均の押しは打ち消し合い、$chevron.l xi chevron.r = 0$ です。

    #strong[2乗の平均]　速さが $v$ から $v + dif v$ の分子が、片側の面に $Delta t$ のあいだに当たる数を $k$ とします。平均は $chevron.l k chevron.r = n A f(v) v Delta t dif v$ です。数 $k$ はポアソン分布にしたがうので、分散も $chevron.l k chevron.r$ です。この組が渡す運動量は $2 m v k$ なので、その分散は $(2 m v)^2$ 倍です。
    $ (2 m v)^2 chevron.l k chevron.r = 4 m^2 v^2 dot n A f(v) v Delta t dif v $

    速さの違う組も、反対側の面も、互いに関係なく当たります。独立なものの和の分散は、分散の和です。運動量の向きは2乗で消えるので、両側の分は打ち消し合わずに足されます。$chevron.l xi chevron.r = 0$ なので、分散は $chevron.l xi^2 chevron.r$ そのものです。
    $ chevron.l xi^2 chevron.r = 2 times 4 m^2 n A Delta t integral_0^infinity v^3 f(v) dif v $

    #strong[$v^3$ の積分]　$w = v^2$ とおくと、$v dif v = upright(d) w \/ 2$ です。$c = m \/ (2 k_upright(B) T)$ として
    $ integral_0^infinity v^3 ee^(-c v^2) dif v = 1 / 2 integral_0^infinity w ee^(-c w) dif w = 1 / (2 c^2) = 2 ((k_upright(B) T) / m)^2 $
    です。(1) の $v$ の積分の値 $k_upright(B) T \/ m$ とくらべると、$2 k_upright(B) T \/ m$ 倍です。規格化の係数は同じなので
    $ integral_0^infinity v^3 f(v) dif v = (2 k_upright(B) T) / m dot 1 / 4 chevron.l v chevron.r = (k_upright(B) T) / (2 m) chevron.l v chevron.r $
    です。これを入れて、$chevron.l xi^2 chevron.r$ が求まります。
    $ chevron.l xi^2 chevron.r = 8 m^2 n A Delta t dot (k_upright(B) T) / (2 m) chevron.l v chevron.r = 4 m n A chevron.l v chevron.r thin k_upright(B) T thin Delta t $

    #strong[$b$ とくらべる]　(1) の $b = 2 m n A chevron.l v chevron.r$ を使うと
    $ chevron.l xi^2 chevron.r = 2 b k_upright(B) T thin Delta t $
    と書けます。動く板を押しもどす力の係数 $b$ と、止まった板をでたらめにゆらす運動量のばらつきは、同じ衝突の2つの面で、温度だけで結びついています。

    #kotae[$chevron.l xi chevron.r = 0$、$chevron.l xi^2 chevron.r = 4 m n A chevron.l v chevron.r thin k_upright(B) T thin Delta t = 2 b k_upright(B) T thin Delta t$。ゆらぎの大きさは、抵抗の係数 $b$ と温度の積で決まる。]

    #strong[(3)]　#strong[短い時間の変化]　ある時刻の板の速度を $V$ とします。短い時間 $Delta t$ のあいだに受けとる運動量は、平均の分 $-b V Delta t$ と、でたらめな分 $xi$ の和です。板は分子よりずっと遅いので、$xi$ のばらつきは、止まっているときと同じとみます。新しい速度は次の式です。
    $ V' = V (1 - (b Delta t) / M) + xi / M $

    両辺を2乗して平均します。$xi$ は、これから当たる分子で決まり、いまの $V$ とは無関係なので、混ざった項の平均は $chevron.l V xi chevron.r = chevron.l V chevron.r chevron.l xi chevron.r = 0$ です。
    $ chevron.l V'^2 chevron.r = chevron.l V^2 chevron.r (1 - (b Delta t) / M)^2 + (chevron.l xi^2 chevron.r) / M^2 $
    かっこの2乗を $Delta t$ の1次まで展開し、(2) の結果を入れます。$chevron.l V^2 chevron.r$ を左辺に移して $Delta t$ で割り、$Delta t -> 0$ とすると
    $ (dif chevron.l V^2 chevron.r) / (dif t) = -(2 b) / M chevron.l V^2 chevron.r + (2 b k_upright(B) T) / M^2 $
    です。第1項は押しもどす衝突が減らす分、第2項はゆらす衝突が増やす分です。

    #strong[解く]　右辺は、$chevron.l V^2 chevron.r$ が $k_upright(B) T \/ M$ のとき0になります。この値からのずれを $D$ とおくと、$upright(d) D \/ upright(d) t = -(2 b \/ M) D$ です。ずれは $ee^(-2 b t \/ M)$ に比例して減り、$t = 0$ では $chevron.l V^2 chevron.r = 0$ なので
    $ chevron.l V^2 chevron.r = (k_upright(B) T) / M (1 - ee^(-2 b t \/ M)) $
    です（図2）。十分に時間がたつと、板の運動エネルギーの平均は
    $ 1 / 2 M chevron.l V^2 chevron.r -> 1 / 2 k_upright(B) T $
    です。使ったのは、気体の分子の速度の分布だけです。板の速度の分布は何も仮定していないのに、衝突を数えるだけで、板の等分配則が出てきました。

    #zu([2], fig2, [$chevron.l V^2 chevron.r$ の変化。圧力を $1 \/ 10$ にする（橙の破線）と、近づくのは10倍遅いが、行き先は同じ。])

    #strong[数値]　窒素の分子の質量は $m = 4.65 times 10^(-26)$~kg、平均の速さは 476 m/s です。数密度は、状態方程式から
    $ n = P / (k_upright(B) T) = 1.0 / (4.14 times 10^(-21)) space "m"^(-3) approx 2.42 times 10^20 space "m"^(-3) $
    です。(1) の $b$ に入れます。
    $ b = 2 times 4.65 times 10^(-26) times 2.42 times 10^20 times 1.0 times 10^(-6) times 476 "kg/s" approx 1.1 times 10^(-8) "kg/s" $
    でたらめな分の平均は0なので、速度の平均は $M upright(d) chevron.l V chevron.r \/ upright(d) t = -b chevron.l V chevron.r$ にしたがい、$1 \/ ee$ になるまでの時間は $M \/ b$ です。
    $ M / b approx 0.19 "s", quad sqrt(chevron.l V^2 chevron.r) = sqrt((k_upright(B) T) / M) = sqrt((4.14 times 10^(-21)) / (2.0 times 10^(-9))) "m/s" approx 1.4 times 10^(-6) "m/s" $

    #strong[圧力を $1 \/ 10$ にする]　数密度 $n$ が $1 \/ 10$ になり、$b$ も $1 \/ 10$ です。$M \/ b$ は10倍の約 1.9 s になります。いっぽう、$sqrt(chevron.l V^2 chevron.r)$ は変わりません。分子が減ると、ゆらす衝突も減りますが、押しもどす衝突も同じ割合で減るので、つり合う大きさは同じです。気体の薄さが決めるのは、平衡に着くまでの時間だけです。

    #kotae[$chevron.l V^2 chevron.r = (k_upright(B) T \/ M)(1 - ee^(-2 b t \/ M))$ で、運動エネルギーの平均は $k_upright(B) T \/ 2$ に近づく。\ $M \/ b approx 0.19$~s、$sqrt(chevron.l V^2 chevron.r) approx 1.4 times 10^(-6)$~m/s。圧力を $1 \/ 10$ にすると、時間は10倍、ゆれの大きさは同じ。]
  ]
  #verify(
    unit: [$m n A chevron.l v chevron.r$ は $"kg" times "m"^(-3) times "m"^2 times "m/s" = "kg/s"$ で、$b V$ は kg·m/s² $=$ N です。$b k_upright(B) T Delta t$ は $"kg/s" times "J" times "s" = "kg" dot "J"$ で、運動量の2乗の単位 $("kg" dot "m/s")^2$ と同じです。],
    limit: [$n -> 0$ では $b -> 0$ で、力も運動量のばらつきも0になり、板は止まったままです（$M \/ b -> infinity$）。時間が短いとき（$t$ が $M \/ b$ よりずっと小さいとき）は $chevron.l V^2 chevron.r approx 2 b k_upright(B) T t \/ M^2$ で、時間に比例します。押しもどす力はまだ無視でき、速度がランダムウォークをしている段階です。],
    number: [片面には1秒あたり $n chevron.l v chevron.r A \/ 4 approx 2.9 times 10^16$ 個の分子が当たり、両面を合わせると、0.19 s のあいだに約 $1.1 times 10^16$ 回です。1回で変わる板の速度は、$2 m chevron.l v chevron.r \/ M approx 2.2 times 10^(-14)$~m/s ほどです。でたらめな向きに足すと、回数の平方根の $1.0 times 10^8$ 倍で、約 $2 times 10^(-6)$~m/s です。(3) の答えと同じ程度になります。],
  )
  #pitfall[
    #slip([(2) で「両側の押しは打ち消し合うから、$chevron.l xi^2 chevron.r$ も0」とする], [打ち消し合うのは平均だけです。片側に多めに当たる瞬間と、反対側に多めに当たる瞬間があり、2乗すると、どちらも正で残ります。], [(3) の式の第2項がなくなり、$chevron.l V^2 chevron.r$ が0のままになります。平衡で等分配則が成り立たなくなることで気づけます。])
    #slip([(1) で、渡す運動量の変化だけを考え、当たる数の変化を忘れる], [前の面では、強く当たるだけでなく、同じ時間に当たる分子の数も $v + V$ に比例して増えます。], [$b$ が半分の $m n A chevron.l v chevron.r$ になります。(3) の行き先は $2 k_upright(B) T \/ M$ となり、等分配則の2倍になることで気づけます。])
    #slip([「気体を薄くすると、たたかれる回数が減るので、板のゆれは小さくなる」とする], [押しもどす衝突も、同じ割合で減ります。], [(3) の行き先 $k_upright(B) T \/ M$ に、$n$ が入っていないことを見ると気づけます。])
  ]
  #further[
    ゆらす衝突をそのままにして、押しもどす力だけを強くできれば、$chevron.l V^2 chevron.r$ は気体の温度で決まる値より小さくなり、物体を冷やせます。原子に光を当てて、動く向きと逆に強く押すのが、その例です（第55巻第10節「レーザー冷却」）。
  ]
]
