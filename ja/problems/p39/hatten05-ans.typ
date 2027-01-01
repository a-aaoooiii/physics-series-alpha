#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：T と E/V0（e = 0〜0.5）。1/T = 1 + sin²(θ0√(1 + e))/(4e(1 + e))。青：θ0 = 2.5、橙の破線：θ0 = π、灰色の点線：古典（1）。
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 14.0
  let sy = 3.2
  let tt(th, e) = 1 / (1 + calc.pow(calc.sin(th * calc.sqrt(1 + e)), 2) / (4 * e * (1 + e)))
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (0.54 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 1.15 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.54 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$E \/ V_0$])
  content((0, 1.15 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$T$])
  content((0, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$0$])
  for (v, t) in ((0.1, [$0.1$]), (0.2, [$0.2$]), (0.3, [$0.3$]), (0.4, [$0.4$]), (0.5, [$0.5$])) {
    line((v * sx, -0.05), (v * sx, 0.05), stroke: st)
    content((v * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[#t])
  }
  for (v, t) in ((0.5, [$0.5$]), (1, [$1$])) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#t])
  }
  line((0, sy), (0.52 * sx, sy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dotted"))
  content((0.52 * sx, 1.02 * sy), anchor: "south-east", lab(size: 8pt, fill: c.sub)[古典的な粒子])
  curve(u => { let e = u * u; (e * sx, tt(2.5, e) * sy) }, 0.004, 0.7071, n: 300, stroke: 1.4pt + c.blue)
  curve(u => { let e = u * u; (e * sx, tt(calc.pi, e) * sy) }, 0.004, 0.7071, n: 300, stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  content((0.075 * sx, 0.42 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$theta_0 = 2.5$])
  content((0.4 * sx, 0.84 * sy), anchor: "north", lab(size: 8pt, fill: c.orange)[$theta_0 = pi$])
})

#solution([5], level: "hatten", title: [とても遅い粒子は、井戸の前で引き返す], aim: [$E -> 0$ のふるまいを、分母が消える特別な場合と分けて調べること。同じ条件が、束縛状態の生まれる深さにも現れるわけを、$phi$ の傾きから読むこと。], fuda: "39-1, 39-2, 39-3, 39-6", back: [第2節の3つの場所の波のつなぎ方、第3節の束縛状態、第1節の量子的な反射、第6節のデルタ関数の透過率])[
  #plan[
    井戸の右の端から左の端へさかのぼって $phi$ と $phi'$ をつなぐと、$T$ が出ます。$E -> 0$ では、$1 \/ T$ の中に $sin^2 theta_0 \/ E$ の形の項が残ります。$sin theta_0$ が0かどうかで、ふるまいがまったく変わります。

    (2) は、$E$ を負の側から0に近づけた束縛状態で、同じつなぎ方をします。とても遅い粒子の波も、できたばかりの束縛状態も、井戸の外では傾きがほぼ0です。この共通点に注目します。
  ]
  #solve[
    #strong[(1)]　#strong[透過率]を求めます。外の波数を $k = sqrt(2 m E) \/ ℏ$、井戸の中の波数を $k' = sqrt(2 m (E + V_0)) \/ ℏ$ とします。$x < 0$ で $phi = ee^(ii k x) + r ee^(-ii k x)$、$x > L$ で $phi = t ee^(ii k (x - L))$ です。

    右の端 $x = L$ では、値が $t$、傾きが $ii k t$ です。井戸の中で、これに合う解は
    $ phi = t cos k'(x - L) + (ii k t) / k' sin k'(x - L) $
    です。左の端 $x = 0$ での値と傾きは
    $ phi(0) = t (cos k' L - (ii k) / k' sin k' L), quad phi'(0) = t (k' sin k' L + ii k cos k' L) $
    です。$x < 0$ の波では $phi(0) = 1 + r$、$phi'(0) = ii k (1 - r)$ なので、$phi(0) + phi'(0) \/ (ii k) = 2$ で $r$ が消えます。上の2つを入れて
    $ 2 = t [2 cos k' L - ii (k / k' + k' / k) sin k' L] $
    です。$T = abs(t)^2$ なので、両辺の絶対値の2乗から
    $ 1 / T = cos^2 k' L + 1 / 4 (k / k' + k' / k)^2 sin^2 k' L = 1 + 1 / 4 (k' / k - k / k')^2 sin^2 k' L $
    です。2つめの等号では $cos^2 = 1 - sin^2$ と、$(u + 1 \/ u)^2 - 4 = (u - 1 \/ u)^2$ を使いました。$k'^2 - k^2 = 2 m V_0 \/ ℏ^2$ と $k^2 k'^2 = (2 m \/ ℏ^2)^2 E (E + V_0)$ を入れると
    $ 1 / T = 1 + (V_0^2 sin^2 k' L) / (4 E (E + V_0)), quad k' L = theta_0 sqrt(1 + E / V_0) $
    です。$V_0 = 0$ なら $T = 1$ で、井戸がなければすべて通り抜けます。

    #strong[$sin theta_0 != 0$ のとき]。$E$ が小さいと、$k' L$ は $theta_0$ に、$E + V_0$ は $V_0$ に近くなります。右辺の2つめはほぼ $V_0 sin^2 theta_0 \/ (4 E)$ で、$E -> 0$ で限りなく大きくなるので、1を無視して
    $ T approx (4 E) / (V_0 sin^2 theta_0) $
    です。$T$ は $E$ に比例して0に近づき、とても遅い粒子は、すべてはね返ります。

    #strong[$theta_0 = n pi$（$n = 1, 2, dots$）のとき]。$sin^2 k' L$ も0に近づくので、分子と分母のどちらが速く小さくなるかを調べます。$E \/ V_0$ が小さいとき $sqrt(1 + E \/ V_0) approx 1 + E \/ (2 V_0)$ なので
    $ k' L approx n pi + (n pi E) / (2 V_0), quad sin^2 k' L approx ((n pi E) / (2 V_0))^2 $
    です。$1 \/ T$ の2つめの項に入れると
    $ V_0^2 / (4 E V_0) dot (n^2 pi^2 E^2) / (4 V_0^2) = (n^2 pi^2 E) / (16 V_0) $
    で、こんどは $E -> 0$ で0になります。小さい $h$ で $1 \/ (1 + h) approx 1 - h$ なので
    $ T approx 1 - (n^2 pi^2 E) / (16 V_0) $
    です。とても遅い粒子は、すべて通り抜けます。

    #kotae[$1 \/ T = 1 + V_0^2 sin^2 k' L \/ (4 E (E + V_0))$、$k' L = theta_0 sqrt(1 + E \/ V_0)$。\ $theta_0 != n pi$ なら $T approx 4 E \/ (V_0 sin^2 theta_0) -> 0$。\ $theta_0 = n pi$（$n = 1, 2, dots$）なら $T approx 1 - n^2 pi^2 E \/ (16 V_0) -> 1$。]

    #strong[(2)]　#strong[束縛状態の数が変わるところ]を調べます。束縛状態は、$kappa = sqrt(-2 m E) \/ ℏ$ として、$x < 0$ で $ee^(kappa x)$、$x > L$ で $ee^(-kappa (x - L))$ に比例します。井戸の中の波数を $k'$ とし、$x = 0$ で値1、傾き $kappa$ から始めると
    $ phi = cos k' x + kappa / k' sin k' x $
    です。$x = L$ で $phi' = -kappa phi$ となる条件は
    $ -k' sin k' L + kappa cos k' L = -kappa cos k' L - kappa^2 / k' sin k' L $
    です。新しい束縛状態は、いちばん上、つまり $E = 0$ のすぐ下に現れます。$kappa$ が小さいので $kappa^2$ の項を無視すると、$2 kappa cos k' L approx k' sin k' L$、つまり
    $ kappa approx k' / 2 tan k' L $
    です。$kappa -> 0$ では $k' L -> theta_0$ なので、左辺が0になるのは $sin theta_0 = 0$、つまり $theta_0 = n pi$ のときです。

    $theta_0$ が $n pi$ よりわずかに大きければ $tan theta_0 > 0$ で、$kappa > 0$ の解があります。わずかに小さければ $kappa < 0$ となり、遠くで0に近づかないので束縛状態ではありません。$theta_0$ が $n pi$ をこえるたびに、束縛状態が1つずつふえます。$theta_0$ が小さい浅い井戸にも1つあるので、$n pi$ をこえたところで $n$ 個から $n + 1$ 個になります。

    これは、(1) で $E -> 0$ でも通り抜けられた $theta_0$ と、ちょうど同じです。

    #strong[通り抜けられる理由]。とても遅い粒子の波は、外での波長がとても長いので、外では傾きがほとんどありません。右の端の傾きは $abs(ii k t)$ で、$k -> 0$ では0とみなせます。(1) の $phi'(0)$ の式で $k -> 0$ とすると、左の端の傾きは $t k' sin theta_0$ です。

    いっぽう、左から来る波とはね返る波の和が左の端で作れる傾きは、$abs(ii k (1 - r)) <= 2 k$ までです（$abs(r) <= 1$ だから）。2つをくらべると
    $ abs(t) k' abs(sin theta_0) <= 2 k $
    です。$sin theta_0 != 0$ なら、$k -> 0$ で右辺が0になるので、$t$ も0になるしかありません。井戸の中の急な波を、外のゆるやかな波につなげないのです。2乗すると $T <= 4 k^2 \/ (k'^2 sin^2 theta_0)$ で、右辺は (1) で求めた $4 E \/ (V_0 sin^2 theta_0)$ とほぼ同じです。

    $theta_0 = n pi$ なら、井戸の中にちょうど半波長が $n$ 個入り、両端で同時に傾きが0になります。外のゆるやかな波と、振幅を小さくせずにつながるので、通り抜けられます。できたばかりの束縛状態も、外で傾きがほぼ0なので、同じ条件になったのです。

    #kotae[どちらも $theta_0 = n pi$（$n = 1, 2, dots$）。$n pi$ をこえるときに、束縛状態が $n$ 個から $n + 1$ 個になる。\ 遅い粒子の波は井戸の外でほぼ平らなので、井戸の両端で同時に傾きが0になるときだけ、振幅を保ってつながる。]

    #strong[(3)]　$L = 0.25$~nm では $theta_0 = 10 times 0.25 = 2.5$ です。$E \/ V_0 = 1.0 times 10^(-3)$ は小さいので、(1) の式から
    $ T approx (4 times 3.8 times 10^(-3)) / (3.81 times 0.358) approx 0.011 $
    です。99% がはね返ります。$theta_0 = pi$ の幅では $n = 1$ で
    $ T approx 1 - 9.87 / 16 times 1.0 times 10^(-3) approx 0.9994 $
    です。幅が 0.06 nm 違うだけで、ほとんどはね返る井戸が、ほとんど素通しになります（図1）。

    #zu([1], fig1, [井戸の透過率。$theta_0 = 2.5$（青の実線）では、$E -> 0$ で0に落ちる。$theta_0 = pi$（橙の破線）では1に近づく。古典的な粒子（灰色の点線）は、いつもすべて通り抜ける。])

    #strong[浅くて狭い井戸]では、$theta_0$ が小さいので $sin theta_0 approx theta_0$ です。$E$ も $V_0$ より小さいとすると、(1) の $1 \/ T$ の2つめの項は
    $ (V_0 theta_0^2) / (4 E) = V_0 / (4 E) dot (2 m V_0 L^2) / ℏ^2 = 1 / E dot (m (V_0 L)^2) / (2 ℏ^2) = E_alpha / E $
    です（$alpha = V_0 L$）。したがって $1 \/ T = 1 + E_alpha \/ E$、つまり $T = E \/ (E + E_alpha)$ で、デルタ関数の井戸と合います。

    #strong[古典との違い]を考えます。古典的な粒子は、井戸に入ると速くなり、出るともとの速さに戻って、どんなに遅くても必ず通り抜けます。量子力学の粒子がこれに近いふるまいをするのは、ポテンシャルが、波長にくらべてゆっくり変わるときです。

    遅い粒子ほど $k$ が小さく、外での波長 $2 pi \/ k$ は長くなります。$k$ は $sqrt(2 m V_0) \/ ℏ$ の $sqrt(E \/ V_0)$ 倍なので、この電子では $10 times sqrt(1.0 times 10^(-3)) approx 0.32 space "nm"^(-1)$ です。波長は約 20 nm で、0.25 nm の井戸の幅の80倍もあります。井戸の縁は、波にとって、とても急な変化です。波数も、縁で約30倍に急に変わります。

    いちばん遅い粒子は、波としての性質がいちばん強く出ます。だから、$L = 0.25$~nm の井戸では、古典との違いも、いちばん大きくなります。$theta_0 = n pi$ の井戸では遅い粒子も通り抜けますが、これも、両端で傾きがそろうという波の性質のためです。

    #kotae[$L = 0.25$~nm で $T approx 0.011$、$theta_0 = pi$ の幅で $T approx 0.9994$。\ $theta_0 << 1$ では $V_0 sin^2 theta_0 \/ 4 approx m (V_0 L)^2 \/ (2 ℏ^2) = E_alpha$ なので、$T = E \/ (E + E_alpha)$ と合う。\ 遅いほど波長が長く、井戸の縁が、波長にくらべて急な変化になるから。]
  ]
  #verify(
    unit: [$sqrt(2 m V_0)$ は運動量の単位 kg·m/s で、$L$ をかけて $ℏ$（J·s $=$ kg·m²/s）で割ると、$theta_0$ には単位がありません。$T$ の式は $E \/ V_0$ と $theta_0$ だけで書けます。],
    limit: [$E >> V_0$ では、$1 \/ T$ の2つめの項は $V_0^2 \/ (4 E^2)$ 以下なので、$T -> 1$ です。速い粒子は、古典と同じく通り抜けます。],
    number: [近似を使わずに計算すると、(3) の $T$ は 0.0111 と 0.99939 で、近似の値と合います。同じ $L = 0.25$~nm でも、$E = 0.38$~eV まで速くすると $T approx 0.64$ です。],
  )
  #pitfall[
    #slip([2つの段の透過率をかけて $T$ とする], [2つの縁ではね返る波が重なることを忘れています。], [(3) の電子では、1つの段の透過率が $4 k k' \/ (k + k')^2 approx 0.12$ で、2乗すると、井戸の幅によらず 0.014 になります。幅によって 0.011 にも 0.9994 にもなるはずなので、気づけます。])
    #slip([$theta_0 = n pi$ のとき、$sin^2 k' L$ を0とおいて、$E$ によらず $T = 1$ とする], [$k' L$ は $E$ とともに $n pi$ からずれます。ずれの2乗を $E$ で割ると、$E$ の1次の項が残ります。], [$n^2 pi^2 E \/ (16 V_0)$ の項が答えに出てこないことで気づけます。「1次まで」と言われたら、0になった項の次の大きさを調べます。])
    #slip([浅い井戸なら、いつも $T approx 1$ とする], [$E_alpha$ がどんなに小さくても、$E$ をそれより小さくすれば $T$ は0に近づきます。], [$T = E \/ (E + E_alpha)$ に $E = E_alpha \/ 10$ を入れると、$T = 1 \/ 11 approx 0.09$ しかないことで気づけます。])
  ]
  #further[
    3次元で、球の形の井戸に遅い粒子が当たるときにも、束縛状態がちょうど生まれる深さの近くで、はね返り方が大きく変わります。こんどは素通しではなく、とても強く散乱されます。第44巻第9節「部分波展開」で見ます。
  ]
]
