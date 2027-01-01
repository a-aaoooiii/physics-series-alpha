#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：一様な力を受けるガウス型の波束。ħ = m = F = 1、はじめの幅 σ = 1（σp = 0.5）、t = 0、2、4。
// 左：運動量の確率密度（中心 0、2、4、幅 0.5 のまま）。右：位置の確率密度（中心 t²/2 = 0、2、8、幅 √(1+(t/2)²) = 1、1.41、2.24）
#let fig-shift = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let cols = (c.sub, c.blue, c.orange)
  let dashes = ("dashed", "solid", "dash-dotted")
  let gs(u, m, s) = calc.exp(-calc.pow((u - m) / s, 2) / 2)
  // 左
  let sx = 0.72
  let ox = 1.2
  line((ox - 1.6 * sx, 0), (ox + 5.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 5.8 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$p$])
  for (i, m) in (0, 2, 4).enumerate() {
    curve(u => (ox + u * sx, 1.5 * gs(u, m, 0.5)), m - 1.6, m + 1.6, stroke: (paint: cols.at(i), thickness: 1.3pt, dash: dashes.at(i)))
    line((ox + m * sx, -0.05), (ox + m * sx, 0.05), stroke: st)
    content((ox + m * sx, -0.12), anchor: "north", lab(size: 8pt, fill: cols.at(i), ([$0$], [$F t_1$], [$2 F t_1$]).at(i)))
    content((ox + m * sx, 1.55), anchor: "south", lab(size: 8pt, fill: cols.at(i), ([$t = 0$], [$t_1$], [$2 t_1$]).at(i)))
  }
  content((ox + 2 * sx, -0.75), lab(size: 8pt)[(a) 運動量の確率密度])
  // 右
  let sy = 0.36
  let px = 7.1
  line((px - 3.2 * sy, 0), (px + 15.2 * sy, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((px + 15.2 * sy + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  for (i, d) in ((0, 1), (2, calc.sqrt(2)), (8, calc.sqrt(5))).enumerate() {
    let (m, s) = d
    curve(u => (px + u * sy, 1.5 / s * gs(u, m, s)), m - 3.1 * s, m + 3.1 * s, stroke: (paint: cols.at(i), thickness: 1.3pt, dash: dashes.at(i)))
  }
  content((px - 0.02, 1.55), anchor: "south", lab(size: 8pt, fill: cols.at(0))[$t = 0$])
  content((px + 2.9 * sy, 1.02), anchor: "west", lab(size: 8pt, fill: cols.at(1))[$t_1$])
  content((px + 8 * sy, 0.73), anchor: "south", lab(size: 8pt, fill: cols.at(2))[$2 t_1$])
  content((px + 5 * sy, -0.75), lab(size: 8pt)[(b) 位置の確率密度])
})

#solution([7], level: "hyojun", title: [一様な力を、運動量で見る], aim: [ポテンシャルに合わせて表示を選ぶと、方程式の階数が下がることを使うこと。動く変数に取りかえて、偏微分方程式を1変数の微分方程式にすること。], fuda: "40-6, 40-8, 4-7", back: [第6節の運動量表示、連続固有値の規格化とデルタ関数、第8節の時間発展、第4巻第7節の多変数の連鎖律])[
  #plan[
    位置表示では、$hat(p)^2$ が2階の微分になります。運動量表示では、$hat(p)^2$ はただのかけ算で、$hat(x)$ が1階の微分です。$V$ が $x$ の1次式のときは、1階の方程式だけで済みます。

    古典の粒子は、時刻 $t$ に運動量が $F t$ だけ増えています。そこで、$q = p - F t$（はじめの運動量）を変数にすると、$p$ での微分が消えて、時間だけの微分方程式になります。
  ]
  #solve[
    #strong[(1)]　$ii ℏ partial psi \/ partial t = hat(H) psi$ を運動量表示で書きます。$hat(p)^2 \/ (2 m)$ は $p^2 \/ (2 m)$ をかけること、$-F hat(x)$ は $-ii ℏ F partial \/ partial p$ をほどこすことなので、次のようになります。
    $ ii ℏ (partial phi) / (partial t) = p^2 / (2 m) phi - ii ℏ F (partial phi) / (partial p) $
    #kotae[$ii ℏ partial phi \/ partial t = (p^2 \/ (2 m)) phi - ii ℏ F partial phi \/ partial p$。]

    #strong[(2)]　$phi(p, t) = g(q, t)$、$q = p - F t$ とおきます。$p$ を止めて $t$ を変えると $q$ も変わるので、多変数の連鎖律から
    $ (partial phi) / (partial t) = (partial g) / (partial t) - F (partial g) / (partial q), quad (partial phi) / (partial p) = (partial g) / (partial q) $
    です。(1) に入れると、両辺の $-ii ℏ F partial g \/ partial q$ が打ち消し合います。$p = q + F t$ なので
    $ ii ℏ (partial g) / (partial t) = (q + F t)^2 / (2 m) g $
    が残ります。$q$ での微分がないので、$q$ を1つ決めるごとに、$t$ だけの1階の微分方程式です。解は
    $ g(q, t) = g(q, 0) exp [-ii / ℏ integral_0^t (q + F s)^2 / (2 m) dif s] $
    です。指数の中の積分は、$(q + F s)^3 \/ (3 F)$ が $(q + F s)^2$ の原始関数であることから
    $ integral_0^t (q + F s)^2 / (2 m) dif s = ((q + F t)^3 - q^3) / (6 m F) $
    です。$q = p - F t$ に戻します。$t = 0$ では $q = p$ なので、$g(q, 0) = phi(q, 0)$ です。
    $ phi(p, t) = phi(p - F t, 0) exp {-ii / (6 m ℏ F) [p^3 - (p - F t)^3]} $

    指数の中は純虚数なので、指数関数の大きさは1です。確率密度には、前の因子だけが残ります。
    $ |phi(p, t)|^2 = |phi(p - F t, 0)|^2 $
    運動量の分布は、形を変えずに、$F t$ だけ右へ動きます。

    $F -> 0$ を調べます。$p^3 - (p - F t)^3 = 3 p^2 F t - 3 p F^2 t^2 + F^3 t^3$ を $6 m ℏ F$ で割ると、第1項だけが残り、$p^2 t \/ (2 m ℏ)$ になります。位相の因子は $ee^(-ii p^2 t \/ (2 m ℏ))$ で、エネルギー $p^2 \/ (2 m)$ の自由な粒子の時間発展です。
    #kotae[$phi(p, t) = phi(p - F t, 0) exp {-ii [p^3 - (p - F t)^3] \/ (6 m ℏ F)}$。\ 運動量の分布は、形を変えずに $F t$ だけ動く。]

    #strong[(3)]　古典の粒子の集まりで考えます。一様な力は、どこにいる粒子にも、どんな運動量の粒子にも、同じ大きさです。だから、時間 $t$ のあいだに、どの粒子の運動量も同じ $F t$ だけ増えます。みんなが同じだけずれるので、運動量のばらつきは変わりません。

    位置のほうは違います。粒子ごとに速さ $p \/ m$ が違うので、速い粒子は先へ進み、遅い粒子は遅れます。運動量のばらつきが、時間とともに、位置のばらつきに変わっていきます（図1）。(2) の結果は、量子力学でも、運動量について同じことが成り立つと言っています。力が場所によって違えば（ばねなど）、運動量の分布の形も、ふつうは変わります。ばねの中で形を変えずに動くコヒーレント状態は、特別な例です。
    #zu([1], fig-shift, [一様な力を受けるガウス型の波束の、時刻0、$t_1$、$2 t_1$ での確率密度。(a) 運動量の分布は、形を変えずに等しい間隔で動く。(b) 位置の分布は、進みながら広がり、低くなる。])
    #kotae[力がどこでも同じなので、すべての運動量の成分が、同じ $F t$ だけずれるから。\ 位置は、成分ごとに速さが違うので広がる。]

    #strong[(4)]　固有値の方程式を運動量表示で書き、微分の項を左辺に残すと
    $ ii ℏ F (dif u_E) / (dif p) = (p^2 / (2 m) - E) u_E, quad "つまり" quad (dif u_E) / (dif p) = ii / (ℏ F) (E - p^2 / (2 m)) u_E $
    です（$1 \/ ii = -ii$ を使いました）。1階の微分方程式なので、右辺の係数を $p$ で積分して指数に入れます。
    $ u_E (p) = C exp [ii / (ℏ F) (E p - p^3 / (6 m))] $

    $C$ を決めます。違うエネルギーとの重なりでは、$p^3$ の項が打ち消し合います。残る積分には、デルタ関数の2つの式を使います。
    $ integral_(-infinity)^infinity ee^(ii k p) dif p = 2 pi delta(k), quad delta(c x) = delta(x) / abs(c) $
    $k = (E' - E) \/ (ℏ F)$ なので
    $ chevron.l E|E' chevron.r = C^2 integral_(-infinity)^infinity exp [(ii (E' - E) p) / (ℏ F)] dif p = C^2 dot 2 pi ℏ F delta(E - E') $
    です。$C = 1 \/ sqrt(2 pi ℏ F)$ と選べば、求める形になります。

    $E$ には、どんな実数を入れても解があります。$|u_E|^2 = 1 \/ (2 pi ℏ F)$ は、どの $p$ でも同じ値で、遠くで限りなく大きくなることもありません。だから $E$ に制限はなく、負の値も、いくらでも小さい値もとれます。ポテンシャル $-F x$ が、右へ行くほどどこまでも下がることと合っています。
    #kotae[$u_E (p) = (2 pi ℏ F)^(-1 \/ 2) exp [ii (E p - p^3 \/ (6 m)) \/ (ℏ F)]$。\ $E$ はどんな実数でもよい。]
  ]
  #verify(
    unit: [$p^3 \/ (m ℏ F)$ の $p^2 \/ m$ は J、$p \/ F$ は s なので、J·s を $ℏ$ で割って、単位のない数です。$|u_E|^2 = 1 \/ (2 pi ℏ F)$ に $dif p$ をかけて積分すると $1 \/ "J"$ で、$delta(E - E')$ の単位とそろいます。],
    limit: [$t -> 0$ では、(2) の指数が0になり、$phi(p, 0)$ に戻ります。$F -> 0$ では、自由な粒子に戻ります。],
    number: [位置の平均を、(2) から出します。$phi(p, 0)$ が実数の偶関数なら、$chevron.l x chevron.r$ は、（位相を $p$ で微分したもの）$times (-ℏ)$ の平均で、$[p^2 - (p - F t)^2] \/ (2 m F) = p t \/ m - F t^2 \/ (2 m)$ の平均です。$chevron.l p chevron.r = F t$ を入れると $F t^2 \/ (2 m)$ で、静かに放した古典の粒子の動きと一致します。],
  )
  #pitfall[
    #slip([$hat(x)$ を $-ii ℏ partial \/ partial p$ とする], [$-ii ℏ$ がつくのは、位置表示の $hat(p)$ です。運動量表示の $hat(x)$ は、符号が逆です。], [分布が $-F t$ だけ動き、右向きの力なのに、左向きの運動量が増えることになります。])
    #slip([(2) の位相を、自由な粒子と同じ $p^2 t \/ (2 m ℏ)$ とする], [運動量は途中で変わるので、エネルギー $p^2 \/ (2 m)$ も途中で変わります。時間で積分しなければなりません。], [はじめ $p = 0$ だった成分（$p = F t$）で比べます。本当の位相は $F^2 t^3 \/ (6 m ℏ)$ で、誤りでは、その3倍になります。])
    #slip([$phi(p, t)$ を微分するとき、$q$ が $t$ によることを忘れる], [$p$ を止めても、$t$ が進めば $q = p - F t$ は変わります。], [$-F partial g \/ partial q$ の項がないと、(1) の右辺の微分の項が消えずに残ります。新しい変数にした意味がなくなるので、気づけます。])
  ]
  #further[
    $|u_E|^2$ がどの $p$ でも同じことも、古典で読めます。一様な力では、運動量は一定の割合 $F$ で増えるので、どの運動量の範囲も、同じ時間をかけて通りすぎます。「長くいるところほど見つかりやすい」という読み方のとおり、確率密度は一様になります。
  ]
]
