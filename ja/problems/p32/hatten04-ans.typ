#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(3) の棒。1秒あたりのエントロピーの出入り（W/K）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.7pt)
  rect((0, 0), (1.9, 1.5), fill: c.red-l, stroke: st)
  rect((1.9, 0.4), (7.9, 1.1), fill: c.gray-l, stroke: st)
  rect((7.9, 0), (9.8, 1.5), fill: c.blue-l, stroke: st)
  content((0.8, 0.75), anchor: "center", lab(size: 8.5pt)[400 K])
  content((9.0, 0.75), anchor: "center", lab(size: 8.5pt)[300 K])
  arr((1.45, 0.75), (2.75, 0.75), color: c.orange, w: 1.4pt)
  arr((7.2, 0.75), (8.5, 0.75), color: c.orange, w: 2.2pt)
  content((2.85, 0.75), anchor: "west", lab(size: 8.5pt, fill: c.orange)[$0.030$])
  content((7.1, 0.75), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$0.040$])
  content((4.95, 0.75), anchor: "center", lab(size: 8.5pt)[$+0.010$])
  content((4.95, 1.2), anchor: "south", lab(size: 8pt)[棒の中で生まれる])
  content((2.1, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[左の熱源から入る])
  content((7.7, -0.12), anchor: "north", lab(size: 8pt, fill: c.orange)[右の熱源へ出る])
})

#solution([4], level: "hatten", title: [熱の伝わる方程式と、時間の向き], aim: [場所ごとに温度の違う物のエントロピーを、切れはしの和で扱うこと。部分積分で、端での出入りと、中で生まれる分とを分けること。], fuda: "32-4, 32-8, 32-9, 15-9", back: [第4節の熱容量、第8節のエントロピー、第9節のエントロピー増大則、第15巻の拡散方程式])[
  #plan[
    棒は場所ごとに温度が違うので、棒全体の温度というものはありません。うすい切れはしごとに、（入る熱）÷（温度）を書いて、足し合わせます。

    拡散方程式を入れると、$(1 \/ T) partial^2 T \/ partial x^2$ の積分が出ます。このままでは符号がわかりませんが、部分積分をすると、端の項と、負にならない2乗の項に分かれます。(3) では、端の項が、熱源との出入りを表します。
  ]
  #solve[
    #strong[(1)]　厚さ $dif x$ の切れはしの体積は $A dif x$ なので、熱容量は $c A dif x$ です。温度が $dif T$ 上がるとき、エントロピーは、可逆に温める道で考えて、（入る熱）÷（温度）だけ増えます。1秒あたりでは、$c A dif x (1 \/ T) partial T \/ partial t$ です。棒全体で足し合わせます。
    $ (dif S) / (dif t) = A integral_0^L c / T (partial T) / (partial t) dif x = kappa A integral_0^L 1 / T (partial^2 T) / (partial x^2) dif x $
    2つ目の等号で、拡散方程式を使いました。

    #strong[部分積分]　$partial^2 T \/ partial x^2$ を積分し、$1 \/ T$ を微分します。$1 \/ T$ を $x$ で微分すると $-(1 \/ T^2) partial T \/ partial x$ なので、次のようになります。
    $ (dif S) / (dif t) = kappa A [1 / T (partial T) / (partial x)]_0^L + kappa A integral_0^L 1 / T^2 ((partial T) / (partial x))^2 dif x $

    両端は断熱されているので、端では熱が流れません。流れる熱は $-kappa partial T \/ partial x$ なので、端で $partial T \/ partial x = 0$ となり、1つ目の項は消えます。
    $ (dif S) / (dif t) = kappa A integral_0^L 1 / T^2 ((partial T) / (partial x))^2 dif x >= 0 $

    積分する関数は2乗の形で、$kappa$ も $A$ も正なので、この積分は負になりません。棒のエントロピーは、どの瞬間も減らないのです。0になるのは、どこでも $partial T \/ partial x = 0$ のとき、つまり、棒の温度が一様なときだけです。

    #kotae[$dif S \/ upright(d) t = kappa A integral_0^L (1 \/ T^2) (partial T \/ partial x)^2 dif x >= 0$。0になるのは、棒の温度が一様なとき。]

    #strong[(2)]　#strong[終わりの温度]　両端も側面も断熱されているので、棒の内部エネルギーの合計は変わりません。$c$ は一定なので、温度の平均も変わりません。$cos(pi x \/ L)$ の0から $L$ までの積分は0なので、平均は $T_0$ です。棒の温度は、一様な $T_0$ に近づきます。

    #strong[方法1：始めと終わりを比べる]　位置 $x$ の切れはしは、温度が $T_0 + a cos(pi x \/ L)$ から $T_0$ に変わります。$epsilon = a \/ T_0$ とおくと、エントロピーの増加は次のとおりです。
    $ Delta S = c A integral_0^L ln T_0 / (T_0 + a cos(pi x \/ L)) dif x = -c A integral_0^L ln(1 + epsilon cos (pi x) / L) dif x $
    $ln$ を2次まで展開します。1次の項は、積分すると0です。2次の項では、$cos^2$ の積分が $L \/ 2$ になります。
    $ Delta S approx -c A integral_0^L (epsilon cos (pi x) / L - epsilon^2 / 2 cos^2 (pi x) / L) dif x = c A dot epsilon^2 / 2 dot L / 2 = (c A L a^2) / (4 T_0^2) $

    #strong[方法2：時間で積分する]　途中の温度が要ります。$cos(pi x \/ L)$ を $x$ で2回微分すると、$-(pi \/ L)^2$ 倍になります。そこで、同じ形のまま小さくなっていく、次の式を試します。
    $ T(x, t) = T_0 + a ee^(-t \/ tau) cos (pi x) / L, quad 1 / tau = (kappa pi^2) / (c L^2) $
    拡散方程式に入れると、左辺は2つ目の項の $-c \/ tau$ 倍、右辺は同じ項の $-kappa pi^2 \/ L^2$ 倍です。$tau$ の決め方から、2つは等しくなります。両端で $partial T \/ partial x = 0$ となり、$t = 0$ のときの形も合っています。

    温度の傾きは $partial T \/ partial x = -(a pi \/ L) ee^(-t \/ tau) sin(pi x \/ L)$ で、もう $a$ の1次です。2乗すると $a$ の2次になるので、分母の $T^2$ は $T_0^2$ としてかまいません。$sin^2$ の積分も $L \/ 2$ です。
    $ (dif S) / (dif t) approx (kappa A) / T_0^2 dot (a^2 pi^2) / L^2 ee^(-2 t \/ tau) dot L / 2 = (kappa A pi^2 a^2) / (2 L T_0^2) ee^(-2 t \/ tau) $
    $ee^(-2 t \/ tau)$ を0から $infinity$ まで積分すると、$tau \/ 2 = c L^2 \/ (2 kappa pi^2)$ です。
    $ Delta S approx (kappa A pi^2 a^2) / (2 L T_0^2) dot (c L^2) / (2 kappa pi^2) = (c A L a^2) / (4 T_0^2) $
    方法1と一致しました。

    #strong[$kappa$ が残らない理由]　$S$ は状態量なので、増えた量は、始めと終わりの状態だけで決まります。$kappa$ が大きい棒では、エントロピーが速く増えますが、その分だけ早く終わります。方法2では、速さにかかる $kappa$ と、時間にかかる $1 \/ kappa$ が打ち消し合いました。

    #strong[数値]　棒全体の熱容量は $c A L = 3.5 times 10^6 times 1.0 times 10^(-4) times 1.0 = 350$~J/K です。温度の比 $a \/ T_0$ は 0.10 です。
    $ Delta S approx 350 / 4 times 0.10^2 "J/K" = 0.875 "J/K" approx 0.88 "J/K" $

    #kotae[どちらの方法でも $Delta S approx c A L a^2 \/ (4 T_0^2)$。$S$ は状態量で、始めと終わりだけで決まるので、$kappa$ は残らない。鉄の棒では 0.88 J/K。]

    #strong[(3)]　#strong[積分から]　温度が時刻によらないので、拡散方程式から $partial^2 T \/ partial x^2 = 0$ で、温度の傾きはどこでも同じです。1秒に流れる熱を $q = 12$~W と書くと、$q = -kappa A dif T \/ upright(d) x$ です。棒の中で生まれるのは、(1) の右辺の、2乗の項です。2つの傾きのうち1つを $q$ で書き、残りの1つで、変数を $x$ から $T$ に置きかえます。
    $ kappa A integral_0^L 1 / T^2 ((dif T) / (dif x))^2 dif x = -q integral_400^300 (dif T) / T^2 = -q [-1 / T]_400^300 = q (1 / 300 - 1 / 400) $
    $q = 12$~W を入れると、1秒に $12 \/ 300 - 12 \/ 400 = 0.040 - 0.030 = 0.010$~J/K です。

    #strong[熱源の収支から]　1秒ごとに、400 K の熱源は 12 J の熱を失い、300 K の熱源は 12 J の熱を受け取ります。棒の状態は変わらないので、全体のエントロピーの増加は、2つの熱源の分だけです。
    $ -12 / 400 + 12 / 300 = -0.030 + 0.040 = 0.010 "J/K" $
    積分から求めた値と同じです。

    #strong[行き先]　両端が断熱でないので、(1) の計算で消した端の項が、こんどは残ります。端の温度は 400 K と 300 K なので、この項は $q \/ 400 - q \/ 300 = -0.010$~W/K で、左から入る分と、右へ出ていく分の差です。中で生まれる 0.010 W/K と打ち消し合うので、棒のエントロピーは変わりません。左から 0.030 が入り、中で 0.010 が加わって、合わせて 0.040 が右の熱源へ出ていきます（図1）。

    #zu([1], fig1, [熱が流れ続ける棒の、1秒あたりのエントロピーの出入り（単位は J/K）。流れる熱は左でも右でも 12 J だが、右の端のほうが温度が低いので、出ていくエントロピーのほうが多い。])

    #strong[逆回しの映画]　逆回しの映画では、一様だった棒の、片方の端がひとりでに熱くなり、もう片方が冷えていきます。棒の内部エネルギーは変わらないので、第一法則には反しません。けれども、断熱した棒のエントロピーが、時間とともに減っていくことになります。(1) で示したとおり、拡散方程式に従う棒では、これは起こりません。

    式で見ると、逆回しでは $partial T \/ partial t$ の符号だけが変わり、$partial^2 T \/ partial x^2$ は変わりません。映画の中の温度は、$kappa$ を負にした方程式に従うことになり、熱が低温から高温へ流れる棒を見ていることになります。

    #kotae[棒の中で、1秒に 0.010 J/K 生まれ、300 K の熱源へ出ていく（400 K の熱源から入る 0.030 J/K と合わせて、0.040 J/K）。\ 逆回しの映画では、断熱した棒のエントロピーが減っていく。拡散方程式に従う棒のエントロピーは減らないので、起こらない。]
  ]
  #verify(
    unit: [$kappa A integral (1 \/ T^2)(partial T \/ partial x)^2 dif x$ は、W/(m·K)·m²·(1/m²)·m $=$ W/K です。1秒あたりの J/K と同じで、$dif S \/ upright(d) t$ の単位です。$c A L (a \/ T_0)^2$ は J/K です。],
    limit: [(2) で $a -> 0$ とすると、はじめから一様な棒で、$Delta S = 0$ です。(3) で2つの熱源の温度を近づけると、熱が流れても、生まれるエントロピーは0に近づき、可逆な熱の移動になります。],
    number: [(2) の棒を、左右の半分に分けて、粗く見積もります。それぞれの平均の温度は $T_0 plus.minus 2 a \/ pi approx 300 plus.minus 19.1$~K、熱容量は 175 J/K です。この2つが触れ合って 300 K になると、エントロピーは $-175 ln[1 - (19.1 \/ 300)^2] approx 0.71$~J/K 増えます。半分の中の温度の違いを無視した分だけ、0.88 J/K より小さめです。],
  )
  #pitfall[
    #slip([(2) の方法1で、$ln(1 + epsilon cos)$ を1次までしか展開しない], [1次の項は、温まる切れはしと冷める切れはしで打ち消し合います。], [$Delta S = 0$ となり、一様でない棒では増えるという (1) に合いません。])
    #slip([(2) の方法2で、2乗したのに $ee^(-t \/ tau)$ のまま積分する], [温度の傾きを2乗すると、時間の部分も2乗になり、$ee^(-2 t \/ tau)$ です。], [鉄の棒で 1.75 J/K となり、方法1の答えの2倍になります。])
    #slip([(3) で、棒のエントロピーが変わらないから、この過程は可逆だとする], [増えた分は、棒にたまらずに、熱源へ出ています。], [2つの熱源まで入れると、1秒に 0.010 J/K 増えています。400 K の熱源から 300 K の熱源へ、12 J をじかに移したのと同じです。])
  ]
  #further[
    摩擦のない振り子の映画は、逆回しにしても、運動方程式に合う動きです。1つ1つの粒子の運動には向きがないのに、棒の温度には向きがあります。この違いをエントロピーの正体から考える準備は、第35巻第4節「ボルツマンのエントロピー」で始まります。
  ]
]
