#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図6.1：デルタ関数の井戸V = −αδ(x)（下向きの矢印）の束縛状態 φ = √κ e^(−κ|x|)（青）。横は1/κ を単位に −3〜3。
// x = 0で尖り、傾きが −κ√κ と +κ√κ のあいだでとぶ。比べるために、同じ α の有限井戸（幅2a = 0.4/κ と1.0/κ、
// 深さV0 = α/(2a)）の束縛状態を、x = 0の値を1にそろえて灰色の破線で描く。R² = mαa/ℏ² = κa = 0.2と0.5で、
// 偶関数の条件から ξ = 0.41013、0.58825、η = 0.17832、0.39238（中でcos(ξx/a)、外でcos ξ · e^(−η(|x| − a)/a)）。
#let fig61 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.1
  let sy = 2.2
  line((-3.3 * sx, 0), (3.4 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((3.45 * sx, 0), anchor: "west", lab(size: 8pt)[$kappa x$])
  for v in (-2, -1, 1, 2) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  line((0, -0.1), (0, -1.0), stroke: 1.2pt + c.orange, mark: (end: ">", fill: c.orange, scale: 0.6))
  content((0.15, -0.8), anchor: "west", lab(size: 8pt, fill: c.orange)[$-alpha delta(x)$])
  for (aa, xi, eta) in ((0.2, 0.41013, 0.17832), (0.5, 0.58825, 0.39238)) {
    let f(u) = { let au = calc.abs(u); if au <= aa { calc.cos(xi * au / aa) } else { calc.cos(xi) * calc.exp(-eta * (au - aa) / aa) } }
    line(..range(0, 241).map(i => { let u = -3.0 + 6.0 * i / 240; (u * sx, f(u) * sy) }), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  }
  fplot(u => calc.exp(-calc.abs(u)), -3.0, 3.0, sx: sx, sy: sy, n: 241, stroke: 1.4pt + c.blue)
  content((0.55 * sx, 0.16 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$ee^(-kappa abs(x))$])
})

// 図6.2：デルタ関数の透過率T = E/(E + E_α)（青）と反射率R = E_α/(E + E_α)（橙）。E_α = mα²/(2ℏ²)。横はE/E_α（0〜6）。
#let fig62 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.0
  let sy = 3.0
  line((0, 0), (6.35 * sx, 0), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  content((6.4 * sx, 0), anchor: "west", lab(size: 8pt)[$E slash E_alpha$])
  line((0, 0), (0, 1.15 * sy), stroke: 0.6pt + c.sub, mark: (end: ">", fill: c.sub, scale: 0.5))
  for v in (1, 2, 3, 4, 5, 6) {
    line((v * sx, 0), (v * sx, -0.08), stroke: 0.5pt + c.sub)
    content((v * sx, -0.12), anchor: "north", lab(size: 8pt)[$#v$])
  }
  content((0, -0.12), anchor: "north", lab(size: 8pt)[$0$])
  for (v, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((0, v * sy), (-0.08, v * sy), stroke: 0.5pt + c.sub)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt)[#t])
  }
  fplot(e => e / (e + 1), 0, 6, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.blue)
  fplot(e => 1 / (e + 1), 0, 6, sx: sx, sy: sy, n: 200, stroke: 1.3pt + c.orange)
  line((1 * sx, 0), (1 * sx, 0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((4.2 * sx, 0.86 * sy), anchor: "south", lab(size: 8pt, fill: c.blue)[透過率$T$])
  content((4.2 * sx, 0.14 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[反射率$R$])
})

#opener(no: 6, title: [デルタ関数ポテンシャル], subtitle: [限りなく狭く深い井戸に、束縛状態はただ1~つ])

#goals(time: [70〜90分],
  [#strong[デルタ関数ポテンシャル]で、$phi$の傾きがとぶ条件を、方程式の積分から導ける],
  [引力のデルタ関数がただ1~つの束縛状態をもつことを示し、そのエネルギーと広がりを求められる],
  [デルタ関数による反射率と透過率を求め、引力でも粒子がはね返ることを説明できる],
)

#prereq[第10巻第8節（デルタ関数）、第3節（有限井戸と束縛状態）、第1節（階段ポテンシャル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

原子核の力や、結晶の中の不純物のまわりの力のように、ごく短い距離だけではたらく力があります。

粒子の波長にくらべて力の届く範囲がずっと狭いとき、ポテンシャルの幅と深さの積を保ったまま、その形を単純化できます。

そのような力を、幅0で面積が有限のデルタ関数で表すと、計算がいちばん簡単になります。

この節では、デルタ関数の形のポテンシャルで、束縛状態と、粒子の通り抜けとはね返りを、すべて手で求めます。

束縛状態はただ1~つで、引力のポテンシャルでも粒子ははね返ります。次の第7節では、このデルタ関数を周期的に並べて、結晶の中の電子のモデルを作ります。

#recall(src: [第10巻第8節、第3節、第1節])[
  - デルタ関数（第10巻第8節）：連続な関数$f$について$integral f(x) delta(x - a) dif x = f(a)$となるものです。面積1の細く高い山の、幅を0に近づけた極限と考えます。
  - 有限井戸と束縛状態（第3節）：遠くで$phi$が0に近づく定常状態が束縛状態です。左右対称な井戸には、偶関数の束縛状態がかならず1~つはあります。
  - 階段ポテンシャル（第1節）：ポテンシャルのとびが有限なら、境目で$phi$と$phi'$がつながります。そのつなぎ方は、方程式を境目の前後で積分して確かめました。
]

#part[傾きのとび]

#step(1, [方程式を積分する])[
  $V(x) = -alpha delta(x)$（$alpha > 0$なら引力）を考えます。方程式$-(ℏ^2 slash (2 m)) phi'' - alpha delta(x) phi = E phi$を、$-epsilon$から$epsilon$まで積分すると、デルタ関数の積分は$phi(0)$を拾うので
  $ -ℏ^2 / (2 m) (phi'(epsilon) - phi'(-epsilon)) - alpha phi(0) = E integral_(-epsilon)^epsilon phi dif x $
  です。$phi$は有限なので、右辺は$epsilon -> 0$で0です。したがって、$x = 0$をまたぐと、傾きが
  $ phi'(0^+) - phi'(0^-) = -(2 m alpha) / ℏ^2 phi(0) $
  だけとびます（$0^+$、$0^-$は右と左から近づいた値）。傾きは有限なので、$phi$そのものはつながります。第1節の段とは違い、デルタ関数では$phi'$がつながりません。
]

#part[束縛状態]

#step(2, [減っていく解])[
  $x != 0$では$V = 0$なので、$E < 0$の解は、$kappa = sqrt(-2 m E) slash ℏ$として$ee^(plus.minus kappa x)$です。遠くで0に近づくものを残し、$x = 0$でつながるようにすると
  $ phi(x) = A ee^(-kappa abs(x)) $
  です。$phi'(0^+) = -kappa A$、$phi'(0^-) = kappa A$なので、傾きのとびは$-2 kappa A$です。ステップ1の条件$-2 kappa A = -(2 m alpha slash ℏ^2) A$から
  $ kappa = (m alpha) / ℏ^2, quad E = -(ℏ^2 kappa^2) / (2 m) = -(m alpha^2) / (2 ℏ^2) $
  です。
]

#step(3, [束縛状態はただ1~つ])[
  奇関数の解は$x = 0$で0なので、デルタ関数の井戸を感じません。$x > 0$で$A ee^(-kappa x)$、$x < 0$で$-A ee^(kappa x)$とすると、$x = 0$の右の値は$A$、左の値は$-A$で、$A = 0$でないとつながりません。

  束縛状態は、ステップ2の偶関数の1~つだけです。規格化すると、$integral A^2 ee^(-2 kappa abs(x)) dif x = A^2 slash kappa = 1$から$A = sqrt(kappa)$です。
]

#definition(title: [定義　デルタ関数ポテンシャル])[
  幅が限りなく狭く、深さ（または高さ）が限りなく大きい井戸（または壁）を、$V(x) = -alpha delta(x)$のようにデルタ関数で表したポテンシャルを、#strong[デルタ関数ポテンシャル]（delta-function potential）と呼びます。

  $alpha$は強さ（面積）です。$x = 0$では$phi$がつながり、傾きが$-(2 m alpha slash ℏ^2) phi(0)$だけとびます。引力（$alpha > 0$）の束縛状態はただ1~つで
  $ phi = sqrt(kappa) ee^(-kappa abs(x)), quad kappa = (m alpha) / ℏ^2, quad E = -(m alpha^2) / (2 ℏ^2) $
  です。
]

#readeq[
  - #strong[尖り]：$phi$は$x = 0$で尖っています（図6.1）。デルタ関数は無限に深い点なので、$phi''$がそこでデルタ関数のように大きくなり、傾きがとびます。
  - #strong[大きさ]：エネルギーは強さの2乗$alpha^2$に比例し、広がり$1 slash kappa = ℏ^2 slash (m alpha)$は$alpha$に反比例します。強い井戸ほど、深く、狭く閉じこめます。
  - #strong[有限井戸の極限]：深さ$V_0$、幅$2 a$の有限井戸で、$2 a V_0 = alpha$を保って$a -> 0$とすると、束縛状態は1~つだけになり、その$kappa$は$m alpha slash ℏ^2$に近づきます（確認問題6.2、図6.1の灰色の破線）。
]

#zu("6.1", fig61, [デルタ関数の井戸（橙の矢印）の束縛状態$ee^(-kappa abs(x))$（青）。$x = 0$で尖る。灰色の破線は、同じ強さの、幅$0.4 slash kappa$と$1.0 slash kappa$の有限井戸の束縛状態で、幅を狭くするとデルタ関数の場合に近づく。])

#part[通り抜けとはね返り]

#step(4, [散乱の振幅])[
  $E > 0$で左から粒子が来るとき、$k = sqrt(2 m E) slash ℏ$として、$x < 0$で$ee^(ii k x) + r ee^(-ii k x)$、$x > 0$で$t ee^(ii k x)$とおきます。$phi$がつながるので$1 + r = t$です。傾きのとびは
  $ ii k t - ii k (1 - r) = -(2 m alpha) / ℏ^2 t $
  で、左辺は$1 + r = t$を使うと$2 ii k r$です。$beta = m alpha slash (ℏ^2 k)$とおくと$ii r = -beta t$、つまり$r = ii beta t$で、$t = 1 + r = 1 + ii beta t$から
  $ t = 1 / (1 - ii beta), quad r = (ii beta) / (1 - ii beta) $
  です。両側で波数が同じなので、透過率と反射率は
  $ T = |t|^2 = 1 / (1 + beta^2), quad R = |r|^2 = beta^2 / (1 + beta^2) $
  です。
]

#step(5, [引力でもはね返る])[
  束縛状態のエネルギーの大きさを$E_alpha$と書くと
  $ E_alpha = (m alpha^2) / (2 ℏ^2), quad beta^2 = (m^2 alpha^2) / (ℏ^4 k^2) = E_alpha / E $
  なので
  $ T = E / (E + E_alpha), quad R = E_alpha / (E + E_alpha) $
  です（図6.2）。$E = E_alpha$でちょうど半分がはね返り、エネルギーが小さいほど、よくはね返ります。$alpha$は$alpha^2$の形でしか入らないので、引力の井戸（$alpha > 0$）でも、同じ強さの斥力の壁（$alpha < 0$）でも、はね返る割合は同じです。

  古典的な粒子は、引力の井戸ではね返ることはありません。
]

#zu("6.2", fig62, [デルタ関数ポテンシャルの透過率（青）と反射率（橙）。$E_alpha$は束縛状態のエネルギーの大きさ。$E = E_alpha$で半分ずつになり、引力でも斥力でも同じ。])

#example("read-7",split:false,title: [電子と短い距離の力])[
  電子に対して、束縛状態のエネルギーが$-1.0$~eVになる強さの、引力のデルタ関数ポテンシャルを考えます。

  $E_alpha = m alpha^2 slash (2 ℏ^2) = 1.0$~eVから
  $ alpha = ℏ sqrt((2 E_alpha) / m) = 1.055 times 10^(-34) times sqrt((2 times 1.60 times 10^(-19)) / (9.11 times 10^(-31))) "J·m" approx 6.25 times 10^(-29) "J·m" $
  で、$kappa = m alpha slash ℏ^2 approx 5.12 times 10^9 space "m"^(-1)$、束縛状態の広がり$1 slash kappa$は約0.20~nmです。この井戸に1.0~eVの電子が来ると、$T = 1.0 slash (1.0 + 1.0) = 0.50$で、半分がはね返ります。

  10~eVの電子なら$T = 10 slash 11 approx 0.91$です。
]

#stuck[
  #qa(
    [$x = 0$でポテンシャルエネルギーは無限大なのに、$phi(0)$が有限でよいのですか。],
    [幅が0なので、方程式を$x = 0$の前後で積分した効果は、傾きの有限のとびだけになります（ステップ1）。傾きが有限なので、$phi$は有限のままつながります。有限井戸の幅を狭くしていくと、$phi$の形がデルタ関数の場合になめらかに近づくこと（図6.1）からも確かめられます。],
  )
]

#misread[
  「引力のポテンシャルなら、粒子は吸いこまれるように通り抜け、はね返らない」は誤りです。デルタ関数の井戸では、同じ強さの壁と同じ割合$E_alpha slash (E + E_alpha)$ではね返ります。

  波は、ポテンシャルが急に変わる場所では、それが井戸でも壁でもはね返ります。
]

#summary[デルタ関数ポテンシャルでは傾きがとび、引力なら束縛状態はただ1~つです。\ 反射率は$E_alpha slash (E + E_alpha)$で、引力の井戸でも壁と同じ割合ではね返ります。]

#exercise("E6-0", [井戸の強さを倍にする],kind:[例題])[
質量$m$の粒子が$V(x)=-alpha delta(x)$の束縛状態にあります。$alpha>0$です。強さが$2 alpha$の井戸の束縛状態と比べます。強さを倍にすると、束縛エネルギーの絶対値、原点での確率密度、原点から振幅が半分になるまでの距離はそれぞれ何倍になりますか。
]

#part[確認問題]

#exercise("s6.1", [6.1])[
  粒子の質量を$m$とします。(2)と(3)では$V=-alpha delta(x)$、$alpha>0$、$kappa=m alpha slash ℏ^2$とします。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　斥力の$V = lambda delta(x)$（$lambda > 0$）で、方程式を$x = 0$の前後で積分して傾きのとびを求め、$E < 0$の束縛状態がないことを示しなさい。],
    [(2)　引力のデルタ関数の束縛状態で、粒子が$|x| < 1 slash kappa$に見つかる確率を求めなさい。],
    [(3)　束縛状態で、$chevron.l x^2 chevron.r$を求めなさい。],
  )
]

#exercise("s6.2", [6.2])[
  第3節の有限井戸（深さ$V_0$、幅$2 a$）で、$2 a V_0 = alpha$を一定に保って$a -> 0$とします。$xi = k a$、$eta = kappa a$、$R = sqrt(2 m V_0) a slash ℏ$は第3節と同じです（$R$は反射率ではありません）。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$R^2 = m alpha a slash ℏ^2$を示し、$a$が十分小さいと束縛状態が1~つになることを説明しなさい。],
    [(2)　$R$が小さいとき、$xi approx R$、$eta = xi tan xi approx xi^2$を使って、$kappa = eta slash a$が$m alpha slash ℏ^2$に近づくことを示しなさい。],
    [(3)　束縛状態のエネルギーを、井戸の外のポテンシャル（$V_0$）から測ると$-ℏ^2 kappa^2 slash (2 m)$です。(2)から、これがデルタ関数の井戸の束縛エネルギー$-m alpha^2 slash (2 ℏ^2)$に近づくことを確かめなさい。],
  )
]

#exercise("s6.3", [6.3])[
  電子が左から引力の井戸$V(x)=-alpha delta(x)$に入射します。$alpha>0$、$E_alpha=m alpha^2 slash (2 ℏ^2)=1.0$~eVです。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　はね返る割合が10%以下になるのは、電子のエネルギーが何eV以上のときですか。],
    [(2)　$E = 4.0$~eVの電子で、$t$と$r$を求め、はね返る波の位相が来る波からどれだけずれるかを答えなさい。],
    [(3)　同じ強さの斥力の壁（$alpha < 0$）で、(2)の$r$はどうなりますか。],
  )
]

#deepdive[
  デルタ関数の符号を変えても反射率と透過率は同じです。ところが、束縛状態の条件には強さの符号が残ります。

  外側で減る解を左右からつなぐと、原点での傾きのとびを値で割った比は$-2 kappa$です。斥力ではこの比が正になるので、減衰する解をつなげません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([デルタ関数ポテンシャルで、傾きがとぶ条件を導ける], [ステップ1、定義（デルタ関数ポテンシャル）、手が止まりやすいところ、確認問題6.1]),
  ([束縛状態がただ1~つに限られることを示し、エネルギーと広がりを求められる], [ステップ2・3、式を読む、図6.1、#study-ref("read-7")[解説例「電子と短い距離の力」]、確認問題6.1・6.2]),
  ([反射率と透過率を求め、引力でもはね返ることを説明できる], [ステップ4・5、図6.2、#study-ref("read-7")[解説例「電子と短い距離の力」]、よくある誤解、確認問題6.3]),
)

#nextsec([第7節　周期ポテンシャル])[
  デルタ関数を等しい間隔で並べ、結晶の中の電子のエネルギーが帯に分かれることを見ます。
]
]
