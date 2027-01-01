#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1 (a)：m²/x1 = 1/(1 + e^(−q x/ℓ))、q = 0.566。10%〜90% は ±3.885ℓ。(b)：ΔF(R)/(k_B T_t)、ΔT = 0.161 K。4πρ²Γ − (4π/3)ρ³ ΔsΔT
#let fig1a = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.19
  let sy = 2.1
  let q = 0.4 * calc.sqrt(2)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-13 * sx, 0), (14 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.08), (0, 1.25 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((14.3 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$x \/ ell$])
  content((0, 1.28 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$m^2 \/ x_1$])
  for k in (-10, 10) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: 0.5pt + c.sub)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  line((-12.5 * sx, sy), (13 * sx, sy), stroke: dot)
  content((-0.1, sy + 0.04), anchor: "south-east", lab(size: 8pt, fill: c.sub)[1])
  let w = 3.884
  line((-w * sx, 0), (-w * sx, 0.9 * sy), stroke: dot)
  line((w * sx, 0), (w * sx, 0.9 * sy), stroke: dot)
  fplot(x => 1 / (1 + calc.exp(-q * x)), -12.5, 13, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.blue)
  circle((-w * sx, 0.1 * sy), radius: 0.055, fill: c.blue, stroke: none)
  circle((w * sx, 0.9 * sy), radius: 0.055, fill: c.blue, stroke: none)
  line((-w * sx, -0.55), (w * sx, -0.55), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.4))
  content((0, -0.62), anchor: "north", lab(size: 8.5pt)[$7.8 ell$])
  content((-0.0, -1.1), anchor: "north", lab(size: 8pt)[(a)　境の形])
})
#let fig1b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.027
  let sy = 0.024
  let gam = 1.4142e-23
  let ds = 2.0e-24 * 0.1613
  let kt = 1.38e-23 * 400
  let dF(r) = (4 * calc.pi * r * r * gam - 4 * calc.pi / 3 * calc.pow(r, 3) * ds) / kt
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.1, 0), (158 * sx, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -32 * sy), (0, 112 * sy), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((160 * sx, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$R \/ ell$])
  content((0, 113 * sy), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$Delta F \/ (k_upright(B) T)$])
  fplot(dF, 0, 140, sx: sx, sy: sy, n: 120, stroke: 1.3pt + c.orange)
  line((87.7 * sx, 0), (87.7 * sx, 82.4 * sy), stroke: dot)
  line((0, 82.4 * sy), (87.7 * sx, 82.4 * sy), stroke: dot)
  circle((87.7 * sx, 82.4 * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((-0.1, 82.4 * sy), anchor: "east", lab(size: 8.5pt)[82])
  content((87.7 * sx, -0.12), anchor: "north", lab(size: 8.5pt)[88])
  content((44 * sx, 20 * sy), anchor: "west", lab(size: 8pt)[消える])
  content((118 * sx, 80 * sy), anchor: "west", lab(size: 8pt)[大きくなる])
  arr((40 * sx, 34 * sy), (22 * sx, 13 * sy), color: c.sub, w: 0.7pt, s: 0.4)
  arr((108 * sx, 80 * sy), (126 * sx, 60 * sy), color: c.sub, w: 0.7pt, s: 0.4)
  content((75 * sx, -1.1), anchor: "north", lab(size: 8pt)[(b)　粒の自由エネルギー（$Delta T = 0.16$~K）])
})
#let fig1 = grid(columns: (auto, auto), column-gutter: 22pt, align: bottom, fig1a, fig1b)

#solution([5], level: "hatten", title: [冷やしすぎは、どこまで続くか], aim: [場所で変わる秩序変数の微分方程式を、エネルギーの保存と同じやり方で1回積分して解くこと。境の損と、中身の得の競争から、越えなければならない山を見積もること。], fuda: "37-6, 37-7, 37-8, 3-2", back: [第8節の1次転移・過冷却とエントロピーのとび、第7節の自由エネルギー、第6節の山を越える時間の見積もり、第3巻の変数分離])[
  #plan[
    (1) の式は、$x$ を時刻、$m$ を位置と読みかえると、運動方程式と同じ形です。両辺に $dif m \/ upright(d) x$ をかけると、両辺とも $x$ の微分の形になり、1回積分できます。残りは変数分離です。(2) は、(1) で積分した式を使うと、$x$ の積分を $m$ の積分に直せます。

    (3) は、粒の表面が (2) の $Gamma$ だけ損をし、粒の中が秩序のある谷に落ちて得をすることを式にします。表面は半径の2乗、中身は3乗で増えるので、途中に山ができます。その高さと、試す回数を比べます。
  ]
  #solve[
    #strong[(1)]　#strong[1回積分する]　$x$ での微分を、$m'$ のようにプライムで書き、両辺に $m'$ をかけます。左辺は $m' m'' = (m'^2 \/ 2)'$、右辺は合成関数の微分で $(partial f \/ partial m) m' = upright(d) f(m(x)) \/ upright(d) x$ なので
    $ (dif) / (dif x) (1 / 2 J ell^2 m'^2) = (dif) / (dif x) f(m(x)) $
    で、$(1 \/ 2) J ell^2 m'^2 - f$ は $x$ によらず一定です。

    $x -> -infinity$ では $m = 0$、$m' = 0$ で、値は $-f_0$ です。したがって、$f - f_0 = g m^2 (m^2 - x_1)^2$ を使って
    $ 1 / 2 J ell^2 m'^2 = f - f_0 = g m^2 (x_1 - m^2)^2 $
    です。$m$ は0から $sqrt(x_1)$ へ増えるので、平方根は正のほうをとります。
    $ m' = 1 / ell sqrt((2 g) / J) m (x_1 - m^2) $

    #strong[変数分離]　$y = m^2$ とおくと $y' = 2 m m'$ なので、$m$ をかけて2倍します。
    $ (dif y) / (dif x) = 2 / ell sqrt((2 g) / J) y (x_1 - y) $
    $y$ と $x$ を分け、部分分数 $1 \/ [y (x_1 - y)] = (1 \/ x_1) [1 \/ y + 1 \/ (x_1 - y)]$ を使って積分します。
    $ ln y / (x_1 - y) = q x / ell + C, quad q = 2 x_1 sqrt((2 g) / J) $
    境の位置はどこでもよいので、$y = x_1 \/ 2$ になるところを $x = 0$ にとると、$C = 0$ です。$y$ について解いて
    $ m(x) = sqrt(x_1 / (1 + ee^(-q x \/ ell))) $
    です（図1(a)）。

    #strong[幅]　$y \/ x_1$ が 0.1 のとき $y \/ (x_1 - y) = 1 \/ 9$、0.9 のとき $9$ です。2つの位置の差を $Delta x$ とすると
    $ q (Delta x) / ell = ln 9 - ln 1 / 9 = 4 ln 3 = 4.40 $
    です。$x_1 = 4.0 times 10^(-22) \/ (2.0 times 10^(-21)) = 0.20$、$g = J$ なので $q = 0.40 sqrt(2) = 0.566$ で、$Delta x = 4.40 ell \/ 0.566 approx 7.8 ell$ です。

    #zu([1], fig1, [(a) $T_upright(t)$ での境の形。$m^2$ が $x_1$ の10%から90%になる幅が $7.8 ell$。(b) (3) で求める、半径 $R$ の粒の自由エネルギー。山より小さい粒は消え、大きい粒は大きくなり続ける。])

    #kotae[$m(x) = sqrt(x_1 \/ (1 + ee^(-q x \/ ell)))$、$q = 2 x_1 sqrt(2 g \/ J) = 0.566$。幅は $ell$ の 7.8 倍。]

    #strong[(2)]　境がなければ、どちらの相でも1個あたり $f_0$ です。断面の格子点1個の分は、$x$ 方向に並んだ1列で、長さ $dif x$ の中に $dif x \/ ell$ 個あります。増える分を足し合わせて
    $ Gamma = integral_(-infinity)^infinity [f - f_0 + 1 / 2 J ell^2 m'^2] (dif x) / ell $
    です。(1) で見たように、かっこの中の2つの項は等しいので、かっこは $J ell^2 m'^2$ と書けます。

    $m' dif x = upright(d) m$ なので、$m$ の積分に直せます。$m'$ には (1) の式を入れます。
    $ Gamma = J ell integral_0^sqrt(x_1) m' dif m = sqrt(2 g J) integral_0^sqrt(x_1) m (x_1 - m^2) dif m = sqrt(2 g J) [(x_1 m^2) / 2 - m^4 / 4]_0^sqrt(x_1) = sqrt(2 g J) x_1^2 / 4 $
    数値を入れます。$g = J$ なので $sqrt(2 g J) = sqrt(2) J$ です。
    $ Gamma = sqrt(2) times 1.0 times 10^(-21) times 0.20^2 / 4 "J" approx 1.4 times 10^(-23) "J" $

    #kotae[$Gamma = (1 \/ 4) sqrt(2 g J) x_1^2 = 1.4 times 10^(-23)$~J]

    #strong[(3)]　#strong[中身の得]　$T_upright(t)$ では、2つの谷は同じ高さです。温度を $Delta T$ だけ下げると、$f$ の中で変わるのは $a_0 (T - T_0) m^2$ の項で、秩序のある谷は、秩序のない谷より $a_0 x_1 Delta T$ だけ低くなります。谷の底では $partial f \/ partial m = 0$ なので、谷の位置のずれは、$Delta T$ の1次では現れません。
    $ Delta s = a_0 x_1 = 1.0 times 10^(-23) times 0.20 "J/K" = 2.0 times 10^(-24) "J/K" $
    は、1個あたりのエントロピーのとびで、得は1個あたり $Delta s Delta T$ です。

    #strong[粒の自由エネルギー]　半径 $R$ の粒を考えます。格子点は、中に $(4 pi \/ 3)(R \/ ell)^3$ 個、表面には、断面にして $4 pi (R \/ ell)^2$ 個あります。$R$ が境の幅よりずっと大きければ、表面は平らな境とみなせます。$rho = R \/ ell$ とおくと
    $ Delta F = 4 pi rho^2 Gamma - (4 pi) / 3 rho^3 Delta s Delta T $
    です（図1(b)）。

    #strong[山の頂上]　$rho$ で微分して0とおきます。
    $ 8 pi rho Gamma - 4 pi rho^2 Delta s Delta T = 0 quad "より" quad rho^* = (2 Gamma) / (Delta s Delta T) $
    これより小さい粒は、縮んで消えます。大きい粒は、大きくなり続けます。頂上の高さは、$Delta s Delta T = 2 Gamma \/ rho^*$ を入れると
    $ Delta F^* = 4 pi rho^(* 2) Gamma - (8 pi) / 3 rho^(* 2) Gamma = (4 pi) / 3 rho^(* 2) Gamma = (16 pi Gamma^3) / (3 (Delta s Delta T)^2) $
    です。冷やし方が浅いほど、山は高くなります。

    #strong[要る高さ]　1 s に試す回数は、試料全体で $6.0 times 10^23 times 10^12 = 6.0 times 10^35$ 回です。1回ごとの確率をかけたものが1になるのは
    $ (Delta F^*) / (k_upright(B) T) = ln (6.0 times 10^35) = 1.79 + 35 times 2.30 approx 82 $
    のときです。$Delta T$ は小さいので、$T = 400$~K としてかまいません。$k_upright(B) T = 5.52 times 10^(-21)$~J なので、$Delta F^* = 82 times 5.52 times 10^(-21) = 4.53 times 10^(-19)$~J です。

    先に $rho^*$ を求めます。$Delta F^* = (4 pi \/ 3) rho^(* 2) Gamma$ から
    $ rho^(* 2) = (3 times 4.53 times 10^(-19)) / (4 pi times 1.41 times 10^(-23)) approx 7.7 times 10^3, quad rho^* approx 88 $
    です。頂上の式 $rho^* = 2 Gamma \/ (Delta s Delta T)$ を $Delta T$ について解くと、答えが出ます。
    $ Delta T = (2 Gamma) / (Delta s rho^*) = (2 times 1.41 times 10^(-23)) / (2.0 times 10^(-24) times 88) "K" approx 0.16 "K" $

    #strong[使った近似の点検]　粒の半径 $88 ell$ は、境の幅 $7.8 ell$ の10倍以上なので、表面を平らな境とみなせます。$Delta T$ も 4.0 K の4%で、1次の近似で十分です。

    秩序のない谷がなくなるのは $T_0$、つまり 4.0 K 下です。けれども、試す回数がとても多いので、そのずっと手前の 0.16 K 下で、試料のどこかに粒ができ、そこから全体へ広がります。

    #kotae[$Delta F^* = 16 pi Gamma^3 \/ [3 (Delta s Delta T)^2] approx 82 k_upright(B) T$ から $Delta T approx 0.16$~K。半径は $ell$ の約88倍。\ 谷がなくなる 4.0 K 下まで、秩序のないまま冷やすことはできない。]
  ]
  #verify(
    unit: [$q$ の中の $g \/ J$ は、エネルギーの比で単位がありません。$sqrt(2 g J)$ は J なので、$Gamma$ も J です。$rho^* = 2 Gamma \/ (Delta s Delta T)$ は J ÷ (J/K × K) で単位がなく、長さの比になっています。],
    limit: [$b -> 0$ では $x_1 -> 0$ で、2つの相の区別が消えます。境の幅は限りなく広がり、$Gamma$ は0になって、合っています。$Delta T -> 0$ では、粒ができても得をしないので、山の高さも半径も限りなく大きくなります。],
    number: [(1) の解を、もとの式で確かめます。$x = 0$ では $m^2 = x_1 \/ 2 = 0.10$ です。左辺は $J ell^2 m'' = 2 g m (x_1 - m^2)(x_1 - 3 m^2)$ で、$x_1 - 3 m^2 = -0.10$ から $-2 g m times 0.010$ です。右辺は $2 g x_1^2 m - 8 g x_1 m^3 + 6 g m^5 = 2 g m (0.04 - 0.08 + 0.03) = -2 g m times 0.010$ で、一致します。],
  )
  #pitfall[
    #slip([(2) で、$m$ が場所で変わる分 $(1 \/ 2) J ell^2 m'^2$ を足し忘れる], [境では、谷から山へ上がる分と、場所で変わる分の両方を損します。(1) の式から、2つは同じ大きさです。片方だけだと $Gamma$ が半分になり、山は8分の1、$Delta T$ は 0.057 K になります。], [「境を急にすれば、谷から離れたところが減って得をするはず」と考えてみます。変わる分の損を入れないと、幅が0の境がいちばん得になり、(1) の幅と合いません。])
    #slip([(3) で、山の高さが $k_upright(B) T$ と同じくらいになる温度を答える], [1回で越える確率が小さくても、試す回数は $6.0 times 10^35$ 回もあります。$Delta F^* = k_upright(B) T$ とすると、$Delta T$ は 1.5 K と、9倍ほど大きくなります。], [そのときの半径は約 $10 ell$ です。境の幅 $7.8 ell$ と変わらないので、「表面は平らな境」という前提がくずれていることで気づけます。])
    #slip([得を、1個あたり $a_0 Delta T$ とする（$x_1$ を忘れる）], [自由エネルギーの温度による項は $a_0 (T - T_0) m^2$ で、$m^2 = x_1$ がかかります。忘れると、$Delta T$ は5分の1の 0.032 K になります。], [$m$ には単位がないので、単位では気づけません。$x_1 -> 0$（とびが消える）でも、得が残ってしまうことで気づけます。])
  ]
  #further[
    待つ時間を1年（約 $3.2 times 10^7$~s）にのばしても、要る山の高さは $82 k_upright(B) T$ から $100 k_upright(B) T$ になるだけで、$Delta T$ は 0.15 K と、ほとんど変わりません。山の高さが、$Delta T$ とともに急に変わるからです。実際の物質では、不純物や表面で境の損が小さくなるので、もっと浅い冷やし方で転移します。場所で変わる秩序変数の自由エネルギーは、第54巻第6節「ギンツブルグ-ランダウ理論」で、超伝導に使います。
  ]
]
