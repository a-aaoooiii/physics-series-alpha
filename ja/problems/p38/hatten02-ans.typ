#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：落ちる波束の中心 −g t²/2（cm）と、標準偏差の範囲（5倍に広げてかく）。中性子：σ_t = 31.49 t mm（t は s）、原子：0.366 t mm（線の太さより細い）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 34
  let sy = 0.17
  let st = (paint: c.sub, thickness: 0.5pt)
  let xc(t) = -490 * t * t
  let w(t) = 5 * calc.sqrt(calc.pow(3.1493 * t, 2) + 0.00000001)
  let n = 60
  let up = range(n + 1).map(i => { let t = 0.2 * i / n; (t * sx, (xc(t) + w(t)) * sy) })
  let lo = range(n + 1).map(i => { let t = 0.2 * (n - i) / n; (t * sx, (xc(t) - w(t)) * sy) })
  line(..up, ..lo, close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 0.7pt))
  curve(t => (t * sx, xc(t) * sy), 0, 0.2, n: 80, stroke: (paint: c.orange, thickness: 1.5pt))
  line((-0.1, 0), (0.222 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -24.5 * sy), (0, 3.5 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.222 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$（s）])
  content((0, 3.5 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$（cm）])
  for (v, tx) in ((0.05, [0.05]), (0.1, [0.10]), (0.15, [0.15]), (0.2, [0.20])) {
    line((v * sx, -0.05), (v * sx, 0.05), stroke: st)
    content((v * sx, 0.1), anchor: "south", lab(size: 8pt, fill: c.sub, tx))
  }
  for v in (-10, -20) {
    line((-0.05, v * sy), (0.05, v * sy), stroke: st)
    content((-0.12, v * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#v$])
  }
  content((0.085 * sx, -14.5 * sy), anchor: "east", lab(size: 8pt, fill: c.blue)[中性子の幅\ （5倍に広げてある）])
  line((0.087 * sx, -14.0 * sy), (0.158 * sx, -14.2 * sy), stroke: (paint: c.blue, thickness: 0.5pt))
  content((0.206 * sx, -19.6 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[中心（どちらも同じ）])
})

#solution([2], level: "hatten", title: [落ちる波束に、自由落下する人が乗る], aim: [座標を取りかえたときの微分の変わり方を連鎖律で追い、残る項がすべて消えるように位相を決めること。落ち方のうち、質量によるものとよらないものを、式から分けること。], fuda: "38-4, 38-5, 38-10, 7-6", back: [第4節のシュレディンガー方程式、第5節の確率流と位相の関係、第10節の運動量表示と波束の広がり、第7巻の慣性力])[
  #plan[
    $psi = chi(y, t) ee^(ii theta)$ をもとの方程式に入れます。$y$ が時刻でも変わるので、時刻の微分から、よけいに $partial chi \/ partial y$ の項が出ます。$theta$ を選ぶ自由を使って、この項と $m g x$ の項を消し、力を受けない粒子の方程式だけを残します。

    $chi$ はどんな解でもよいので、$partial chi \/ partial y$ にかかる係数と、$chi$ にかかる係数を、別々に0にします。前者から $theta$ の $x$ による変わり方が、後者から $t$ だけの部分が決まります。
  ]
  #solve[
    #strong[(1)]　#strong[微分を計算する]　$y = x + g t^2 \/ 2$ なので、$x$ を止めて $t$ を変えると $y$ は $g t$ の割合で変わり、$t$ を止めて $x$ を変えると $y$ は同じだけ変わります。連鎖律と積の微分から
    $ (partial psi) / (partial t) &= ((partial chi) / (partial t) + g t (partial chi) / (partial y) + ii (partial theta) / (partial t) chi) ee^(ii theta) \
      (partial psi) / (partial x) &= ((partial chi) / (partial y) + ii (partial theta) / (partial x) chi) ee^(ii theta) \
      (partial^2 psi) / (partial x^2) &= ((partial^2 chi) / (partial y^2) + 2 ii (partial theta) / (partial x) (partial chi) / (partial y) + ii (partial^2 theta) / (partial x^2) chi - ((partial theta) / (partial x))^2 chi) ee^(ii theta) $
    です。3行目は、2行目をもう1回 $x$ で微分しました。

    #strong[方程式に入れる]　両辺を $ee^(ii theta)$ で割ります。$chi$ は $ii ℏ partial chi \/ partial t = -(ℏ^2 \/ (2 m)) partial^2 chi \/ partial y^2$ を満たすので、この2つの項は両辺から消え、次の式が残ります。
    $ ii ℏ g t (partial chi) / (partial y) - ℏ (partial theta) / (partial t) chi = -(ii ℏ^2) / m (partial theta) / (partial x) (partial chi) / (partial y) - (ii ℏ^2) / (2 m) (partial^2 theta) / (partial x^2) chi + ℏ^2 / (2 m) ((partial theta) / (partial x))^2 chi + m g x chi $

    #strong[係数を合わせる]　$chi$ はどの解でもよいので、ある場所と時刻での $chi$ の値と $partial chi \/ partial y$ の値は、互いに関係なく選べます。両辺が等しくなるには、それぞれの係数が等しくなければなりません。$partial chi \/ partial y$ の係数から
    $ ii ℏ g t = -(ii ℏ^2) / m (partial theta) / (partial x) quad "つまり" quad (partial theta) / (partial x) = -(m g t) / ℏ $
    です。これは $x$ によらないので、$partial^2 theta \/ partial x^2 = 0$ です。$chi$ の係数からは、次の式が出ます。
    $ -ℏ (partial theta) / (partial t) = ℏ^2 / (2 m) ((m g t) / ℏ)^2 + m g x = (m g^2 t^2) / 2 + m g x $

    #strong[積分する]　1つめの式を $x$ で積分すると、$theta = -m g t x \/ ℏ + eta(t)$ です（$eta$ は $t$ だけの関数）。2つめの式に入れると、$m g x$ が両辺で打ち消し合い
    $ (dif eta) / (dif t) = -(m g^2 t^2) / (2 ℏ), quad eta = -(m g^2 t^3) / (6 ℏ) $
    です。$theta(x, 0) = 0$ なので、積分定数は0です。$x$ が残らずに消えたので、1つの $theta$ で2つの条件を満たせることが確かめられました。

    #kotae[$theta(x, t) = -(m g t x + m g^2 t^3 \/ 6) \/ ℏ$]

    #strong[(2)]　#strong[確率密度]　$abs(ee^(ii theta)) = 1$ なので
    $ abs(psi(x, t))^2 = abs(chi(y, t))^2, quad y = x + 1 / 2 g t^2 $
    です。地面から見た分布は、落ちる人が見る分布を、そのまま $g t^2 \/ 2$ だけ下へずらしたものです。

    #strong[確率流]　$psi^* partial psi \/ partial x = chi^* partial chi \/ partial y + ii (partial theta \/ partial x) abs(chi)^2$ なので、虚部をとって $ℏ \/ m$ をかけると
    $ j = j_chi + ℏ / m (partial theta) / (partial x) abs(chi)^2 = j_chi - g t abs(chi)^2 $
    です。落ちる人は、地面に対して速度 $-g t$ で動いています。その人が見る流れ $j_chi$ に、分布全体が速度 $-g t$ で運ばれる流れ $-g t abs(chi)^2$ が加わって、地面から見た流れになります。粒子の速度の足し算が、確率流の形で成り立っています。

    #strong[位相の意味]　ある時刻に $ee^(-ii m g t x \/ ℏ)$ をかけることは、波数をどれも $-m g t \/ ℏ$ だけずらすことです。運動量の分布は、形を変えずに、全体が $-m g t$ だけずれます。$-m g t$ は、一定の重力 $-m g$ が時間 $t$ のあいだに与えた運動量です。

    #kotae[$abs(psi)^2 = abs(chi)^2$、$j = j_chi - g t abs(chi)^2$。落ちる人が見る分布と流れに、人の速度 $-g t$ が加わる。\ $theta$ の $x$ による変わり方は、運動量の分布が全体に $-m g t$ だけずれることを表す。]

    #strong[(3)]　#strong[落ちる距離と幅]　$t = 0$ では $theta = 0$、$y = x$ なので、$chi$ の初めの形は $psi$ と同じ実数のガウス型です。落ちる人から見ると、力を受けない波束なので、中心は動かず、幅だけが $sigma_t$ で広がります。地面から見ると、中心は
    $ 1 / 2 g t^2 = 1 / 2 times 9.8 times 0.20^2 = 0.196 "m" $
    だけ落ちます。質量は入りません。幅は、落ちる人が見る幅と同じです。$ℏ t \/ (2 m sigma)$ は、中性子では
    $ (1.055 times 10^(-34) times 0.20) / (2 times 1.675 times 10^(-27) times 1.0 times 10^(-6)) approx 6.3 times 10^(-3) "m" $
    で、質量 $1.44 times 10^(-25)$~kg の原子では $7.3 times 10^(-5)$~m です。どちらも 1.0 μm よりずっと大きいので、$sigma_t approx ℏ t \/ (2 m sigma)$ とみてよく、幅は 6.3 mm と 73 μm です（図1）。

    #zu([1], fig1, [落ちる波束の中心（橙）と、中性子の標準偏差の範囲（青。見やすいように、幅を5倍に広げた）。原子の波束の幅は、同じ描き方でも線の太さより細い。])

    #strong[質量によるもの・よらないもの]　分布が全体として $g t^2 \/ 2$ だけ落ちることは、質量によりません。古典物理の「落ち方は質量によらない」は、波束でもそのまま残っています。

    一方、落ちる人が見る方程式には $ℏ \/ m$ が入っているので、広がり方は質量で変わります。中性子の波束は、86倍重い原子の波束より、約86倍広くなりました。$theta$ も質量に比例するので、位相の進み方も質量によります。残らないのは、波としての広がりと位相です。

    #strong[加速する箱]　重力のない場所の、止まっている座標を $y$ とします。箱の床は、時刻 $t$ に $y = g t^2 \/ 2$ にあるので、床からの高さは $x = y - g t^2 \/ 2$ です。これは、(1) の $y = x + g t^2 \/ 2$ と同じ関係です。

    粒子の波動関数 $chi(y, t)$ は、力を受けない粒子の方程式を満たします。そこで、(1) で決めた $theta$ を使って $psi(x, t) = chi(y, t) ee^(ii theta(x, t))$ を作ると、(1) の計算から、$psi$ は $V = m g x$ の方程式を満たします。$abs(psi)^2 = abs(chi)^2$ なので、箱の中の人は、$psi$ を使って、粒子の見つかる位置を正しく予想できます。

    床は通り抜けられないので、$chi$ は床の場所で0です。$ee^(ii theta)$ をかけても0のままなので、$psi(0, t) = 0$ です。方程式も、床での条件も、地上で床の上に置いた粒子と同じになります。古典物理で、加速する箱の中の人が、下向きの慣性力 $-m g$ を考えるのと同じことが、波動関数でも成り立っているのです。

    #kotae[どちらの中心も 19.6 cm 落ち、標準偏差は、中性子が 6.3 mm、原子が 73 μm。\ 分布が全体として落ちる距離は質量によらず、広がりと位相は質量による。\ 加速する箱でも $y = x + g t^2 \/ 2$ なので、同じ $theta$ で $V = m g x$ の方程式になる。]
  ]
  #verify(
    unit: [$m g t x$ は N·s·m $=$ J·s、$m g^2 t^3$ は kg·(m²/s⁴)·s³ $=$ J·s で、どちらも $ℏ$ で割ると単位がなくなります。],
    limit: [$g -> 0$ では $theta = 0$、$y = x$ となり、$psi = chi$ です。また、$chi$ を定数（落ちる人から見て止まっている、波長の限りなく長い波）とすると、$psi = ee^(ii theta)$ です。$ii ℏ partial psi \/ partial t$ は $((m g t)^2 \/ (2 m) + m g x) psi$ となり、運動量 $-m g t$ の粒子の力学的エネルギーになっています。],
    other-label: [別の確かめ],
    other: [(2) の $j$ を $x$ で積分して $m$ をかけると、$chevron.l p chevron.r = chevron.l p chevron.r_chi - m g t$ です（$chevron.l p chevron.r_chi$ は、$chi$ での期待値）。力を受けない粒子では $chevron.l p chevron.r_chi$ が一定なので、時刻で微分すると $-m g$ となり、エーレンフェストの定理と一致します。],
  )
  #pitfall[
    #slip([$partial psi \/ partial t$ で、$y$ が時刻で変わることを忘れる], [$x$ を止めても、$y = x + g t^2 \/ 2$ は $g t$ の割合で変わります。], [$g t partial chi \/ partial y$ の項が抜け、$partial theta \/ partial x = 0$ となります。すると $m g x$ を消すものがなくなり、$-ℏ partial theta \/ partial t = m g x$ と食いちがうので、気づけます。])
    #slip([$theta = -m g t x \/ ℏ$ だけで済ませる], [$chi$ の係数には、$(partial theta \/ partial x)^2$ から出る $m g^2 t^2 \/ 2$ があります。], [もとの方程式に入れると、$(m g^2 t^2 \/ 2) psi$ だけ左右が合いません。$t$ だけの位相は確率密度にも確率流にも影響しないので、(2) と (3) の答えは同じになり、答えからは気づけません。(1) で方程式に入れて確かめます。])
    #slip([(2) で、$abs(psi)^2 = abs(chi)^2$ だから $j = j_chi$ とする], [確率流は、位相が場所で変わるだけで生まれます。], [(3) の波束では、左右対称なので、中心 $y = 0$ で $j_chi = 0$ です。すると $j$ も0で、中心が下へ動くことと合いません。確率の連続の式に入れると、$g t partial abs(chi)^2 \/ partial y$ が残って、気づけます。])
  ]
  #further[
    重力が場所によらず一定なら、自由落下する人は、波動関数を見ても重力に気づけません。箱の中の人も、床が加速しているのか、重力がはたらいているのかを区別できません。第48巻第1節「等価原理」は、ここから重力の理論を組み立てます。
  ]
]
