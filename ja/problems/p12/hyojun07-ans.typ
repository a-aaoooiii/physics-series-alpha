#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：(a) 最下点から x までの部分にはたらく3つの力と、力の三角形。(b) たるみが小さいと、張力の三角形が細長くなる
#let fig-ten = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let cc = 3.2
  let Y(x) = cc * (calc.cosh(x / cc) - 1)
  let xe = 3.0
  let P = (xe, Y(xe))
  // (a) 電線の一部
  curve(x => (x, Y(x)), 0, xe, stroke: (paint: c.blue, thickness: 2pt))
  line((0, 0), (1.9, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  circle((0, 0), radius: 0.06, fill: c.blue, stroke: none)
  circle(P, radius: 0.06, fill: c.blue, stroke: none)
  arr((0, 0), (-1.3, 0), color: c.red, w: 1.4pt)
  content((-0.75, 0.1), anchor: "south", lab(fill: c.red)[$N_0$])
  let sl = calc.sinh(xe / cc)
  arr(P, (P.at(0) + 1.3, P.at(1) + 1.3 * sl), color: c.red, w: 1.4pt)
  content((P.at(0) + 0.55, P.at(1) + 0.95), anchor: "south-east", lab(fill: c.red)[$N$])
  let gx = 1.65
  arr((gx, Y(gx)), (gx, Y(gx) - 1.3 * sl), color: c.green, w: 1.4pt)
  content((gx + 0.1, Y(gx) - 1.0), anchor: "west", lab(fill: c.green)[$rho g s$])
  content((1.6, -1.35), anchor: "north", lab(size: 8.5pt)[(a) 最下点から $x$ までの部分])
  // (b) 端の張力の三角形
  let x0 = 6.2
  let tri(y0, w, h, tx) = {
    line((x0, y0), (x0 + w, y0), stroke: (paint: c.red, thickness: 1pt))
    line((x0 + w, y0), (x0 + w, y0 + h), stroke: (paint: c.green, thickness: 1.4pt))
    arr((x0, y0), (x0 + w, y0 + h), color: c.red, w: 1.4pt)
    content((x0 + w / 2, y0 - 0.08), anchor: "north", lab(size: 8pt, fill: c.red)[$N_0$])
    content((x0 + w + 0.1, y0 + h / 2), anchor: "west", lab(size: 8pt, fill: c.green)[$rho g a$])
    content((x0 + w / 2 - 0.1, y0 + h / 2 + 0.14), anchor: "south-east", lab(size: 8pt, fill: c.ink)[#tx])
  }
  tri(1.45, 1.3, 0.75, [たるみ大])
  tri(-0.45, 3.4, 0.75, [たるみ小])
  content((x0 + 1.9, -1.35), anchor: "north", lab(size: 8.5pt)[(b) 端の張力の分解])
})

#solution([7], level: "hyojun", title: [電線は、なぜぴんと張れないのか], aim: [第一積分の定数 $c$ を、力の言葉で読むこと。小さい量で展開して、たるみ・余分な長さ・張力のどれがどれの2乗で決まるかをつかむこと。], fuda: "12-8, 2-4", back: [第8節の懸垂線、第2巻第4節のテイラー展開])[
  #plan[
    (1) は、電線の一部を切り出して、力のつり合いを水平と鉛直に分けます。張力は電線に沿った向きなので、傾き $y' = sinh (x \/ c)$ と結びつけられます。

    (2) では、$a \/ c$ を小さい量として展開します。たるみは $(a \/ c)^2$、余分な長さは $(a \/ c)^3$ で決まるので、$c$ を消すと、$e$ は $d$ の2乗に比例します。(4) の「わずかなのびが大きなたるみになる」理由は、ここにあります。
  ]
  #solve[
    #strong[(1)]　最下点から $x$ までの部分にはたらく力は3つです（図2 (a)）。最下点では、左側の電線が水平に $N_0$ で引きます。右の端では、右側の電線が、電線に沿った向きに $N$ で引きます。重さは $rho g s$ です。右の端で電線が水平となす角を $psi$ とすると、つり合いは
    $ N cos psi = N_0, quad N sin psi = rho g s $
    です。1本目は、張力の水平の成分が、どこでも最下点と同じ $N_0$ だということです。水平に引く力は、両どなりの電線の張力だけだからです。

    2本目を1本目で割ると、$tan psi = rho g s \/ N_0$ です。$tan psi$ は電線の傾き $y'$ で、懸垂線の式から $y' = sinh (x \/ c)$ です。$s = c sinh (x \/ c)$ も入れると
    $ sinh x / c = (rho g c) / N_0 sinh x / c $
    なので、$N_0 = rho g c$ です。張力の大きさ $N$ は、水平の成分 $N_0$ と鉛直の成分 $rho g s$ から、三平方の定理で求まります。途中で $1 + sinh^2 u = cosh^2 u$ を使います。
    $ N = sqrt(N_0^2 + (rho g s)^2) = rho g c sqrt(1 + sinh^2 x / c) = rho g c cosh x / c $

    $c = N_0 \/ (rho g)$ は、「水平の張力が、電線の何 m 分の重さにあたるか」を表しています。強く張るほど $c$ が大きく、形は平たくなります。
    #kotae[つり合いの水平成分から $N_0$ は一定、傾きの式から $N_0 = rho g c$、$N = rho g c cosh (x \/ c)$。\ $c$ は、水平の張力と重さが等しくなる電線の長さ。]

    #zu([2], fig-ten, [(a) 電線の一部にはたらく力。(b) 端での張力を、水平の成分 $N_0$ と鉛直の成分に分けた三角形。鉛直の成分はどちらも電線の重さの半分で、たるみが小さいほど三角形が細長くなり、$N_0$ が大きくなる。])

    #strong[(2)]　たるみは、両端 $x = a$ と最下点の高さの差です。$z = a \/ c$ として、$cosh z approx 1 + z^2 \/ 2$ を使うと
    $ d = c cosh a / c - c approx c dot 1 / 2 (a / c)^2 = a^2 / (2 c) $
    です。電線の全体の長さは、最下点から片側の端までの長さ $c sinh (a \/ c)$ の2倍です。$sinh z approx z + z^3 \/ 6$ を使うと、$z$ の項が $2 a$ とちょうど打ち消し合い、次の項が残ります。
    $ e = 2 c sinh a / c - 2 a approx 2 c dot 1 / 6 (a / c)^3 = a^3 / (3 c^2) $

    1つ目の式から $c approx a^2 \/ (2 d)$ です。これを $e$ の式に入れます。
    $ e approx a^3 / 3 dot (4 d^2) / a^4 = (4 d^2) / (3 a) $
    (1) の $N_0 = rho g c$ に入れると、張力の式になります。
    $ N_0 approx rho g dot a^2 / (2 d) = (rho g a^2) / (2 d) $
    #kotae[$cosh$ を2次、$sinh$ を3次まで展開し、$c approx a^2 \/ (2 d)$ を使って $c$ を消す。]

    #strong[(3)]　$a = 100$~m なので
    $ c approx 100^2 / (2 times 4.0) = 1250 "m" $
    です。$a \/ c = 0.080$ で、1よりずっと小さいので、近似を使えます。張力の水平の成分は
    $ N_0 = rho g c approx 1.5 times 9.8 times 1250 approx 1.8 times 10^4 "N" $
    です。電線の長さは、柱の間隔 200 m とほとんど同じです。その重さは、およそ $1.5 times 9.8 times 200 approx 2.9 times 10^3$~N です。2つの比は $c \/ (2 a) = 1250 \/ 200 = 6.25$ で、電線を引く力は、電線の重さの約6倍です。余分な長さは
    $ e approx (4 times 4.0^2) / (3 times 100) approx 0.21 "m" $
    です。200 m の電線が、たった 21 cm 長いだけで、まん中は 4.0 m も下がります。
    #kotae[$c approx 1250$~m、$N_0 approx 1.8 times 10^4$~N（電線の重さの約6倍）、$e approx 0.21$~m。]

    #strong[(4)]　温度によるのびは
    $ 1.2 times 10^(-5) times 30 times 200 = 0.072 "m" $
    なので、余分な長さは 0.213 m から 0.285 m になります。$e approx 4 d^2 \/ (3 a)$ を $d^2$ について解くと
    $ d^2 approx (3 a e) / 4 = (3 times 100 times 0.285) / 4 approx 21.4 $
    なので、$d approx 4.6$~m です。たるみは約 0.6 m 増えます。$N_0$ は $d$ に反比例するので、$4.0 \/ 4.63 approx 0.86$ 倍の約 $1.6 times 10^4$~N で、約14%減ります。

    余分な長さは、たるみの#strong[2乗]に比例します。電線がほとんどまっすぐのとき、まん中を下げても、長さは $d$ の2乗でしか増えません。逆に言うと、わずかに長くなっただけで、まん中は大きく下がります。

    最後に、まっすぐに張れない理由です。電線の重さを支えているのは、両端の張力の鉛直の成分です。左右で半分ずつなので、片方の端で約 $rho g a$ です。電線は端でも水平に近く、傾きは $a \/ c approx 2 d \/ a$ しかありません。図2 (b) のように、たるみを小さくすると、同じ鉛直の成分を出すために、水平の成分をどんどん大きくしなければなりません。

    $d -> 0$ では、張力は水平になって鉛直の成分がなくなり、どんなに強く引いても重さを支えられません。$N_0 approx rho g a^2 \/ (2 d)$ が限りなく大きくなるのは、このことを表しています。
    #kotae[たるみは約 4.6 m（0.6 m 増）、$N_0$ は約 $1.6 times 10^4$~N（約14%減）。\ 余分な長さがたるみの2乗に比例するので、わずかなのびが大きなたるみになる。\ まっすぐな電線の張力には鉛直の成分がなく、重さを支えられない。]
  ]
  #verify(
    unit: [$rho g c$ は（kg/m）×（m/s²）× m = N です。$4 d^2 \/ (3 a)$ は m² ÷ m = m で、長さです。],
    limit: [重さが0（$rho -> 0$）なら、$N_0 approx rho g a^2 \/ (2 d)$ は0に近づきます。重さがなければ、力をほとんどかけずに、小さなたるみで張れます。まっすぐ張れないのは、電線に重さがあるからです。],
    number: [近似を使わずに $c (cosh (100 \/ c) - 1) = 4.0$ を満たす $c$ を探すと約 1251 m、余分な長さは約 0.213 m で、(3) の値とほとんど同じです。端での張力も $rho g (c + d)$ で、$N_0$ より約0.3%大きいだけです。],
  )
  #pitfall[
    #slip([電線が 7.2 cm のびたら、たるみも 7.2 cm くらい増えると考える。], [余分な長さは、たるみに比例するのではなく、2乗に比例します。], [たるみを $4.0$~m から $4.072$~m に増やすのに要る長さは、$e approx 4 d^2 \/ (3 a)$ から約 0.8 cm だけです。のびの 7.2 cm には、とても足りません。])
    #slip([$a$ に柱の間隔 200 m を入れる。], [この問題の $a$ は、間隔の半分です。], [張力の水平の成分が $N_0 approx 7.4 times 10^4$~N と、4倍になります。同じ $a$ で出した端の傾き $2 d \/ a = 0.040$ をかけると、鉛直の成分は約 $2.9 times 10^3$~N です。片方の端だけで電線の重さの全部を支えることになり、半分の約 $1.5 times 10^3$~N と合いません。])
    #slip([$sinh z approx z$ で止めて、余分な長さを計算する。], [$z$ の項は $2 a$ と打ち消し合うので、次の $z^3 \/ 6$ の項まで残さないと、答えが消えます。], [$e = 0$ になります。まっすぐな線分より長くなければ、たるむことはできません。])
  ]
  #further[
    寒い日には、逆のことが起こります。電線が縮んでたるみが小さくなると、$N_0$ は $d$ に反比例して大きくなります。そこで、夏に張るときは、冬に縮む分を見込んで、たるみを多めに残します。張力で電線がのびることも入れると、のびと張力がたがいに決め合う問題になります。
  ]
]
