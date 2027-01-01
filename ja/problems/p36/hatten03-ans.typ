#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：点 x（0.36L）を力 g で押したときの、ひものつり合いの形（三角形）と、張力の向き
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let w = 7.6
  let xs = 0.36 * w
  let hh = 1.15
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.4, 0), (w + 0.7, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (xs, hh), (w, 0), stroke: (paint: c.blue, thickness: 1.5pt))
  for x in (0, w) { circle((x, 0), radius: 0.08, fill: c.ink, stroke: none) }
  line((xs, 0), (xs, hh), stroke: dot)
  arr((xs, hh), (xs, hh + 0.95), color: c.red, w: 1.1pt, s: 0.45)
  content((xs + 0.1, hh + 0.8), anchor: "west", lab(size: 8pt, fill: c.red)[力 $g$])
  // 張力（ひもに沿った向き）
  let l1 = calc.sqrt(xs * xs + hh * hh)
  let l2 = calc.sqrt((w - xs) * (w - xs) + hh * hh)
  arr((xs, hh), (xs - 1.25 * xs / l1, hh - 1.25 * hh / l1), color: c.orange, w: 1.1pt, s: 0.45)
  arr((xs, hh), (xs + 1.25 * (w - xs) / l2, hh - 1.25 * hh / l2), color: c.orange, w: 1.1pt, s: 0.45)
  content((xs - 0.75, hh - 0.02), anchor: "south-east", lab(size: 8pt, fill: c.orange)[張力 $F$])
  content((xs + 0.95, hh - 0.08), anchor: "south-west", lab(size: 8pt, fill: c.orange)[張力 $F$])
  content((xs + 0.1, 0.42), anchor: "west", lab(size: 8pt)[高さ $y$])
  content((0, -0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  content((xs, -0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[$x$])
  content((w, -0.16), anchor: "north", lab(size: 8pt, fill: c.sub)[$L$])
})

#solution([3], level: "hatten", title: [張ったひもは、温度だけでゆれる], aim: [つながった物体のゆれを独立なモードに分けて等分配則を使うこと。1点のゆれが、その点を押したときの動きやすさで決まることを見つけ、等分配則を限りなく多くのモードに使うときの限界を知ること。], fuda: "36-2, 36-4, 36-5, 36-6", back: [第5節の等分配則、第4節のゆらぎと応答の関係（$beta$ で微分する計算の形）、第2節の互いに影響しない部分、第6節の等分配則の破れ、第11巻第6・7節の弦のモード展開とエネルギー])[
  #plan[
    ひものエネルギーに $u$ の展開を入れると、$sin$ と $cos$ の直交のおかげで、モードごとの2乗の項の和になります。あとは、項1つに $k_upright(B) T \/ 2$ ずつ配るだけです。

    (2) の1つめの方法は、ゆらぎと応答の関係です。点 $x$ を小さな力で押したときに、ひもがどれだけ動くかが分かれば、押さないときのゆれが決まります。押したときの形は、力のつり合いだけで求まります。2つめの方法は、(1) を使ったモードの和です。
  ]
  #solve[
    #strong[(1)]　#strong[エネルギーをモードに分ける]　$x$ で微分すると、$sin$ は $cos$ に変わり、$n pi \/ L$ が前に出ます。2乗して0から $L$ まで積分すると、$n$ の違う積は消え、同じものだけが $L \/ 2$ 倍で残ります。
    $ integral_0^L F / 2 ((partial u) / (partial x))^2 dif x = sum_(n = 1)^infinity F / 2 dot (n pi)^2 / L^2 a_n^2 dot L / 2 = sum_(n = 1)^infinity (F n^2 pi^2) / (4 L) a_n^2 $
    運動エネルギーも、同じように、モードごとの項 $(rho L \/ 4) (upright(d) a_n \/ upright(d) t)^2$ の和になります。ひものエネルギーは、モード1つにつき、速さの2乗の項と、$a_n$ の2乗の項が1つずつです。

    #strong[等分配則]　$a_n$ は $-infinity$ から $infinity$ までの値をとり、$H$ の中では2乗の項としてだけ現れます。その平均が $k_upright(B) T \/ 2$ なので、$chevron.l a_n^2 chevron.r$ が決まります。
    $ (F n^2 pi^2) / (4 L) chevron.l a_n^2 chevron.r = 1 / 2 k_upright(B) T, quad "つまり" quad chevron.l a_n^2 chevron.r = (2 L k_upright(B) T) / (F n^2 pi^2) $

    $H$ がモードごとの和なので、ボルツマン因子はモードごとの積に分かれ、$a_n$ と $a_m$ は独立です。どちらも正と負が同じ確率で現れ、平均は0です。独立な量の積の平均は、平均の積です。
    $ chevron.l a_n a_m chevron.r = chevron.l a_n chevron.r chevron.l a_m chevron.r = 0 quad (n != m) $

    #kotae[$chevron.l a_n^2 chevron.r = 2 L k_upright(B) T \/ (F n^2 pi^2)$、$n != m$ では $chevron.l a_n a_m chevron.r = 0$。]

    #strong[(2)]　#strong[方法1：点 $x$ を、力 $g$ で押してみる]　点 $x$ に、横の向きの小さな一定の力 $g$ を加えます。力のする仕事の分だけエネルギーが下がるので、ひものエネルギーは $H - g u(x)$ になります。このときの $u(x)$ の平均は、ひもの状態全体（$a_n$ とその運動量）についての積分を $dif Gamma$ と書くと
    $ chevron.l u(x) chevron.r_g = (integral u(x) ee^(-beta H + beta g u(x)) dif Gamma) / (integral ee^(-beta H + beta g u(x)) dif Gamma) $
    です。これを $g$ で微分します。分子からは $beta u(x)^2$ が、分母からは $-beta chevron.l u(x) chevron.r_g$ をかけたものが出るので
    $ (dif chevron.l u(x) chevron.r_g) / (dif g) = beta (chevron.l u(x)^2 chevron.r_g - chevron.l u(x) chevron.r_g^2) $
    です。$g = 0$ とすると、$chevron.l u(x) chevron.r = 0$ なので、右辺は $beta chevron.l u(x)^2 chevron.r$ です。押さないときのゆれは、押したときの動きやすさ（応答）で決まります。

    #strong[押したときの平均の形]　力 $g$ があるとき、$H - g u(x)$ は、どの $a_n$ についても、2乗の項に1次の項が足された形です。平方完成すると、谷の底がずれるだけで、谷の形は変わりません。ボルツマン因子は底について左右対称なので、$a_n$ の平均は谷の底の値、つまり、力のつり合いの形です。

    つり合っているひもは、力を受けない部分ではまっすぐなので、点 $x$ で折れた三角の形になります（図1）。点 $x$ の高さを $y$ とします。横ずれが小さいので、張力の横の向きの成分は、左の部分から $F y \/ x$、右の部分から $F y \/ (L - x)$ です。
    $ F y / x + F y / (L - x) = g, quad "つまり" quad y = (g x (L - x)) / (F L) $

    #zu([1], fig1, [点 $x$ を力 $g$ で押したときの、つり合いの形。左右の張力の横の向きの成分の和が、$g$ とつり合う（高さは大きく描いてある）。])

    $chevron.l u(x) chevron.r_g = y$ は $g$ に比例し、$g$ で微分すると $x (L - x) \/ (F L)$ です。これが $beta chevron.l u(x)^2 chevron.r$ に等しいので、両辺に $k_upright(B) T$ をかけると、ゆれの大きさが決まります。
    $ chevron.l u(x)^2 chevron.r = (k_upright(B) T) / F dot (x (L - x)) / L $

    #strong[方法2：モードの和で確かめる]　$u(x)$ の展開を2乗して平均します。(1) から、$n != m$ の積は消えて
    $ chevron.l u(x)^2 chevron.r = sum_(n = 1)^infinity chevron.l a_n^2 chevron.r sin^2 (n pi x) / L = (k_upright(B) T) / F sum_(n = 1)^infinity (2 L) / (n^2 pi^2) sin^2 (n pi x) / L $
    です。この和を求めるのに、図1の三角の形が使えます。場所を $s$（$0 <= s <= L$）で表し、点 $x$ で折れて、$s = x$ で高さ $x (L - x) \/ L$ になる三角の形を
    $ q(s) = (s (L - x)) / L quad (s <= x), quad q(s) = (x (L - s)) / L quad (s >= x) $
    とします。これを $sin$ だけのフーリエ級数 $q(s) = sum b_n sin(n pi s \/ L)$ で書きます。係数は $b_n = (2 \/ L) integral_0^L q(s) sin(n pi s \/ L) dif s$ です。

    $kappa = n pi \/ L$ とおいて部分積分します。$q$ は両端で0なので、端の項は消えます。$q$ の傾きは、$s < x$ で $(L - x) \/ L$、$s > x$ で $-x \/ L$ です。
    $ integral_0^L q sin kappa s dif s &= 1 / kappa integral_0^L (dif q) / (dif s) cos kappa s dif s \
      &= 1 / kappa [(L - x) / L dot (sin kappa x) / kappa - x / L dot (sin kappa L - sin kappa x) / kappa] $
    $sin kappa L = sin n pi = 0$ なので、角かっこの中は $sin kappa x \/ kappa$ にまとまり
    $ b_n = 2 / L dot (sin kappa x) / kappa^2 = (2 L) / (n^2 pi^2) sin (n pi x) / L $
    です。$q(s)$ は切れ目なくつながった形なので、$s = x$ でも級数は $q(x)$ に等しくなります。
    $ (x (L - x)) / L = q(x) = sum_(n = 1)^infinity (2 L) / (n^2 pi^2) sin^2 (n pi x) / L $
    右辺は、$chevron.l u(x)^2 chevron.r$ の式の和と同じです。方法1の答えと一致しました。

    #kotae[$chevron.l u(x)^2 chevron.r = k_upright(B) T thin x (L - x) \/ (F L)$。点 $x$ を押したときの応答と、モードの和の、どちらからも同じ答えになる。]

    #strong[(3)]　#strong[数値]　真ん中 $x = L \/ 2$ では $x (L - x) \/ L = L \/ 4$ なので、ゆれは $sqrt(k_upright(B) T L \/ (4 F))$ です。細い糸では
    $ sqrt((4.14 times 10^(-21) times 1.0 times 10^(-6)) / (4 times 1.0 times 10^(-12))) "m" approx 3.2 times 10^(-8) "m" = 32 "nm" $
    で、長さの約 3% もゆれます。強く張った弦のゆれは次の値で、原子の大きさの 100 分の1くらいしかありません。
    $ sqrt((4.14 times 10^(-21) times 0.65) / (4 times 100)) "m" approx 2.6 times 10^(-12) "m" $

    #strong[$n = 1$ の分]　真ん中では $sin^2 (n pi \/ 2)$ は $n$ が奇数のとき1、偶数のとき0です。$n = 1$ の分は $2 L k_upright(B) T \/ (F pi^2)$ で、全体の $L k_upright(B) T \/ (4 F)$ で割ると、割合は $8 \/ pi^2 approx 0.81$ です。

    エネルギーは違います。どのモードも、$n$ によらず、速さの項と $a_n$ の項で $k_upright(B) T$ ずつもちます。$n = 1$ の分は、モードの数で割った割合しかなく、モードが限りなくあれば0%です。細かく曲がるモードは、同じエネルギーでも、小さくしかゆれません。

    #strong[熱容量]　モード1つの熱容量は $k_upright(B)$ です。なめらかなひもではモードが限りなくあるので、熱容量は無限大になります。1 K 温めるのに限りない熱が要ることになり、実際のひもとは合いません。

    #strong[理由1：原子の数]　ひもは、なめらかな線ではなく、原子の列です。長さの向きに $N_"原"$ 個の原子が並んでいるなら、1つの面の中のひもの形は、$N_"原"$ 個のずれの値だけで決まります。独立なモードの数も $N_"原"$ 個までで、熱容量は $N_"原" k_upright(B)$ をこえません。原子の間隔より細かい曲がり方は、もともとないのです。

    #strong[理由2：等分配則の破れ]　$a_n$ の項と速さの項の係数の比から、モードの角振動数は $omega_n = (n pi \/ L) sqrt(F \/ rho)$ で、$n$ に比例して高くなります。振動のエネルギーがとびとびなら、間隔が $k_upright(B) T$ より大きいモードはエネルギーを受け取りません。

    古典的な扱いの目安は、調和振動子の分配関数 $2 pi k_upright(B) T \/ (h omega_n)$ が1より大きいことです。これを満たすのは $n < 2 pi k_upright(B) T \/ (h omega_1)$ のモードだけで、数は限られています。たとえひもが原子でできていなくても、熱容量は有限になります。

    (2) のゆれの答えは、そのまま使えます。変位の分散を表す和の各項の係数は $1 \/ n^2$ で小さくなるので、大きな $n$ のモードがなくても、ほとんど変わらないからです。真ん中では、$n = 100$ までのモードだけで、全体の 99.6% になります。

    #kotae[細い糸は 32 nm、弦は $2.6 times 10^(-12)$~m。$n = 1$ の分は、ゆれの 81%、エネルギーではほかのモードと同じ $k_upright(B) T$ だけ。\ 等分配則では熱容量が無限大になる。実際には、モードの数は原子の数までで、しかも角振動数の高いモードはエネルギーを受け取らない。]
  ]
  #verify(
    unit: [$k_upright(B) T \/ F$ は J/N $=$ m、$x (L - x) \/ L$ も m なので、$chevron.l u^2 chevron.r$ は m² です。],
    limit: [$x -> 0$ と $x -> L$ では0になり、とめた端はゆれません。左の端の近く（$x$ が $L$ よりずっと小さいところ）では $chevron.l u^2 chevron.r approx k_upright(B) T x \/ F$ となり、遠くの端までの長さ $L$ によりません。$F$ を限りなく大きくすると0になります。],
    number: [細い糸の真ん中を、ゆれと同じ $y = 32$~nm だけ動かす力は、図1のつり合いから $g = 4 F y \/ L approx 1.3 times 10^(-13)$~N です。それに要る仕事 $g y \/ 2 approx 2.1 times 10^(-21)$~J は、$k_upright(B) T \/ 2$ と一致します。],
  )
  #pitfall[
    #slip([$a_n$ の項の平均を $k_upright(B) T$ とする], [$k_upright(B) T$ は、速さの項と合わせたモード1つの分です。], [どの点のゆれも、$sqrt(2)$ 倍に大きく出ます。(2) を2つの方法で求めると、モードの和のほうだけが2倍になって食いちがい、気づけます。])
    #slip([モードの振れ幅 $sqrt(chevron.l a_n^2 chevron.r)$ を、そのまま足す], [独立なゆれで足し算になるのは、2乗の平均です。], [真ん中では $1 + 1 \/ 3 + 1 \/ 5 + dots.c$ に比例し、限りなく大きくなってしまいます。端をとめたひもが限りなくゆれることはないので、気づけます。])
    #slip([強く張ると、ひもの熱のエネルギーも小さくなるとする], [ゆれは小さくなりますが、1つの項の平均は $k_upright(B) T \/ 2$ のままです。], [(1) で、かけ算した $F chevron.l a_n^2 chevron.r$ が $F$ によらないことを見ると気づけます。])
  ]
  #further[
    箱の中の光にも、限りなく多くのモードがあり、しかも原子の間隔のような限りがありません。そこでは「理由2」だけが、エネルギーを有限にします（第45巻第8節「黒体放射」）。
  ]
]
