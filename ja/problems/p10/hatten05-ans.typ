#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ω0 の近くの2つの山。左 T = 1/γ（|F̃|² が太い）、右 T = 40/γ（|F̃|² が細い）。どちらも高さを1にそろえる。横は (ω − ω0)/γ
#let lor(d) = 0.25 / (d * d + 0.25)
#let spc(d, T) = {
  let a = d * T / 2
  if calc.abs(a) < 1e-6 { 1 } else { calc.pow(calc.sin(a) / a, 2) }
}
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let sy = 1.9
  let panel(ox, T, sx, R, cap) = {
    line((ox - R * sx - 0.15, 0), (ox + R * sx + 0.25, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -0.06), (ox, sy + 0.18), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
    content((ox, -0.12), anchor: "north", lab(size: 8pt, fill: c.sub)[$omega_0$])
    content((ox + R * sx + 0.3, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$])
    curve(d => (ox + d * sx, spc(d, T) * sy), -R, R, n: 400, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
    curve(d => (ox + d * sx, lor(d) * sy), -R, R, n: 300, stroke: (paint: c.blue, thickness: 1.4pt))
    content((ox, -0.62), anchor: "north", lab(size: 8.5pt, cap))
  }
  panel(0, 1.0, 0.33, 7.5, [$T = 1 \/ gamma$：$rho$ のほうが細い])
  panel(6.6, 40.0, 1.65, 1.5, [$T = 40 \/ gamma$：$abs(tilde(F))^2$ のほうが細い])
  // ラベル
  line((-0.42 * 0.33 * 3, lor(0.42 * 3) * sy), (-1.15, 0.95), stroke: (paint: c.sub, thickness: 0.4pt))
  content((-1.18, 0.95), anchor: "east", lab(fill: c.blue)[$rho$])
  line((3.2 * 0.33, spc(3.2, 1) * sy), (1.55, 1.35), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.58, 1.35), anchor: "west", lab(fill: c.orange)[$abs(tilde(F))^2$])
  line((6.6 + 0.5 * 1.65, 0.5 * sy), (6.6 + 1.35, 1.35), stroke: (paint: c.sub, thickness: 0.4pt))
  content((6.6 + 1.38, 1.38), anchor: "west", lab(fill: c.blue)[$rho$])
  line((6.6 - 0.06 * 1.65, spc(0.06, 40) * sy), (6.6 - 1.2, 1.45), stroke: (paint: c.sub, thickness: 0.4pt))
  content((6.6 - 1.23, 1.45), anchor: "east", lab(fill: c.orange)[$abs(tilde(F))^2$])
})

// 図2：W と T。横は γT、縦は W ÷ (F0²/(mγ²))。2つの見積もり τ²/8、τ/2 と、運動を直接追った値 (τ − 2(1 − e^{−τ/2}))/2
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.62
  let sy = 0.55
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (10.7 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 5.7 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((10.7 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$T$])
  content((0, 5.7 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$W$])
  for (k, tx) in ((2, [$2 \/ gamma$]), (4, [$4 \/ gamma$]), (8, [$8 \/ gamma$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  line((4 * sx, 0), (4 * sx, 2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  line((-0.06, 2 * sy), (0.06, 2 * sy), stroke: st)
  line((0, 2 * sy), (4 * sx, 2 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  content((-0.12, 2 * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$2 F_0^2 \/ (m gamma^2)$])
  fplot(t => t * t / 8, 0, 6.5, sx: sx, sy: sy, n: 80, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  fplot(t => t / 2, 0, 10.2, sx: sx, sy: sy, n: 2, stroke: (paint: c.green, thickness: 1.1pt, dash: "dash-dotted"))
  fplot(t => (t - 2 * (1 - calc.exp(-t / 2))) / 2, 0, 10.2, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.5pt))
  circle((4 * sx, 2 * sy), radius: 0.06, fill: c.red, stroke: none)
  content((6.5 * sx + 0.08, 5.28 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$F_0^2 T^2 \/ (8 m)$])
  content((10.2 * sx + 0.08, 5.1 * sy), anchor: "west", lab(size: 8pt, fill: c.green)[$F_0^2 T \/ (2 m gamma)$])
  content((10.2 * sx + 0.08, 4.05 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[運動から求めた $W$])
})

#solution([5], level: "hatten", title: [力がした仕事を、角振動数ごとに分ける], aim: [スペクトルと応答関数を組み合わせて、仕事を角振動数ごとに分けること。かけ合わせた2つの山のうち、細いほうをデルタ関数とみなして、積分を見積もること。], fuda: "10-8, 10-10, 10-11, 3-10", back: [第10節のスペクトル、第11節の応答関数（速さの応答関数も）、第8節の「面積1の細い山の極限」、第3巻第10節の仕事率の平均と共鳴の幅])[
  #plan[
    (1) は、$v$ を逆変換の式で書いて、$t$ の積分を先にします。$t$ の積分は $tilde(F)$ の共役になるので、$tilde(F)$ とその共役の積、つまりスペクトルが現れます。虚部は、正と負の角振動数で打ち消し合います。

    (2) は、短い力のあいだはばねの力も抵抗も無視できることから、$W$ を運動エネルギーで求めます。同じ $W$ を (1) でも書けば、難しそうな積分の値がわかります。

    (3) では、$abs(tilde(F))^2$ と $rho$ が、どちらも $omega_0$ の近くに山をもちます。片方がずっと細ければ、細いほうの山の面積と、太いほうの $omega_0$ での値だけで、積分が決まります。幅は、$rho$ が $gamma$ くらい、$abs(tilde(F))^2$ が $1 \/ T$ くらいです。
  ]
  #solve[
    #strong[(1)]　まず、力と速度の成分の関係を求めます。運動方程式を時間のフーリエ変換すると、$x'$ と $x''$ の変換は $-ii omega tilde(x)$、$-omega^2 tilde(x)$ なので
    $ m (omega_0^2 - omega^2 - ii gamma omega) tilde(x) = tilde(F) $
    です。速度の変換は $tilde(v) = -ii omega tilde(x)$ なので、次のようになります。
    $ tilde(v)(omega) = chi_v (omega) tilde(F)(omega), quad chi_v (omega) = (-ii omega) / (m (omega_0^2 - omega^2 - ii gamma omega)) $

    $W$ の式に、$v(t)$ の逆変換の式を入れます。積分の順番を入れかえて、先に $t$ で積分します。
    $ W = integral_(-infinity)^infinity F(t) [integral_(-infinity)^infinity tilde(v)(omega) upright(e)^(-ii omega t) (dif omega) / (2 pi)] dif t = integral_(-infinity)^infinity tilde(v)(omega) [integral_(-infinity)^infinity F(t) upright(e)^(-ii omega t) dif t] (dif omega) / (2 pi) $
    $F$ は実数の値なので、かっこの中は $tilde(F)(omega)$ の共役です。$tilde(v) = chi_v tilde(F)$ を入れると、$tilde(F)$ とその共役の積、つまりスペクトルが現れます。
    $ W = integral_(-infinity)^infinity chi_v (omega) abs(tilde(F)(omega))^2 (dif omega) / (2 pi) $

    $chi_v$ を、実部と虚部に分けます。分子と分母に $omega_0^2 - omega^2 + ii gamma omega$ をかけると
    $ chi_v (omega) = (-ii omega (omega_0^2 - omega^2 + ii gamma omega)) / (m [(omega_0^2 - omega^2)^2 + gamma^2 omega^2]) = (gamma omega^2 - ii omega (omega_0^2 - omega^2)) / (m [(omega_0^2 - omega^2)^2 + gamma^2 omega^2]) $
    です。虚部は $omega$ の奇関数です。$F$ は実数の値なので、$abs(tilde(F)(-omega)) = abs(tilde(F)(omega))$ で、スペクトルは偶関数です。だから、虚部の積分は、正と負の角振動数で打ち消し合って0になります。残るのは実部だけです。
    $ rho(omega) = 1 / m dot (gamma omega^2) / ((omega^2 - omega_0^2)^2 + gamma^2 omega^2) $

    分子も分母も負にならないので、$rho(omega) >= 0$ です。どの角振動数の成分も、振動子に仕事をするか、まったくしないかのどちらかで、$W$ を減らしません。

    #kotae[$rho(omega) = "Re" thin chi_v (omega) = gamma omega^2 \/ (m [(omega^2 - omega_0^2)^2 + gamma^2 omega^2])$。いつも0以上なので、どの成分も $W$ を減らさない。]

    #strong[(2)]　力の続く時間を $epsilon$ とします。$epsilon$ がとても短いと、そのあいだに物体はほとんど動きません。ばねの力と抵抗力の力積は、$epsilon$ を短くすると0に近づきます。だから、力が終わったときの速度は、力積だけで決まり、$v = J \/ m$ です。

    仕事も同じです。運動方程式に $v$ をかけて、力のあいだで積分すると
    $ W = integral F v dif t = 1 / 2 m v^2 + 1 / 2 m omega_0^2 x^2 + m gamma integral v^2 dif t $
    です。右辺は、力が終わったときの運動エネルギー、ばねにたまったエネルギー、抵抗で失われた分です。ずれ $x$ は $epsilon$ くらい、$v^2$ の積分も $epsilon$ くらいの小ささなので、残るのは運動エネルギーだけです。
    $ W = 1 / 2 m (J / m)^2 = J^2 / (2 m) $
    ばねの力や抵抗が速度を大きく変える前に力が終わっています。だから、$W$ は $omega_0$ にも $gamma$ にもよりません。

    次に、(1) と比べます。力がとても短いと、$upright(e)^(ii omega t)$ は力のあいだほとんど変わらないので、どの $omega$ でも $tilde(F)(omega) -> integral F dif t = J$ です。

    遠くの $omega$ の分も調べておきます。力の向きが変わらないので、$abs(tilde(F)(omega))$ は、$abs(F)$ の積分 $abs(J)$ をこえません。$rho$ は $omega$ が大きいところで $1 \/ omega^2$ のように小さくなるので、遠くの分の積分は、力の細かい形によらず、いくらでも小さくできます。だから、$abs(tilde(F))^2$ をすべての $omega$ で $J^2$ に置きかえてよく
    $ J^2 / (2 m) = J^2 integral_(-infinity)^infinity rho(omega) (dif omega) / (2 pi), quad "つまり" quad integral_(-infinity)^infinity rho(omega) dif omega = pi / m $
    です。原始関数を探さずに、積分の値が決まりました。

    $omega_0 = 0$ の場合は、$omega^2$ で約分できます。$omega = gamma u$ と置換すると、次のように一致します。
    $ integral_(-infinity)^infinity rho dif omega = 1 / m integral_(-infinity)^infinity (gamma omega^2) / (omega^4 + gamma^2 omega^2) dif omega = 1 / m integral_(-infinity)^infinity gamma / (omega^2 + gamma^2) dif omega = 1 / m integral_(-infinity)^infinity (dif u) / (u^2 + 1) = pi / m $

    #kotae[$W = J^2 \/ (2 m)$。力が終わるまでに、ばねの力も抵抗も速度をほとんど変えないから。$integral_(-infinity)^infinity rho dif omega = pi \/ m$（$gamma$ にも $omega_0$ にもよらない）。]

    #strong[(3)]　まず、2つの山の形を調べます。$omega$ が $omega_0$ に近いところで、$u = omega - omega_0$ とおきます。$omega^2 - omega_0^2 approx 2 omega_0 u$、$gamma omega approx gamma omega_0$ なので
    $ rho approx 1 / m dot (gamma omega_0^2) / (4 omega_0^2 u^2 + gamma^2 omega_0^2) = 1 / m dot gamma / (4 u^2 + gamma^2) $
    です。高さは $rho(omega_0) = 1 \/ (m gamma)$ で、半分の高さになるのは $u = plus.minus gamma \/ 2$ です。つまり、幅 $gamma$ の山です。$rho$ は偶関数なので、$omega = -omega_0$ にも同じ山があります。2つの山の面積の合計は、(2) の $pi \/ m$ なので、1つの山の面積は $pi \/ (2 m)$ です。

    次に、力のほうです。$cos omega_0 t = (upright(e)^(ii omega_0 t) + upright(e)^(-ii omega_0 t)) \/ 2$ のうち、$omega_0$ の近くに山を作るのは $upright(e)^(-ii omega_0 t)$ です。長さ $T$ の振動の変換なので、大きさは
    $ abs(tilde(F)(omega)) approx F_0 / 2 abs(integral_0^T upright(e)^(ii u t) dif t) = F_0 / 2 abs((2 sin (u T \/ 2)) / u), quad abs(tilde(F))^2 approx F_0^2 (sin^2 (u T \/ 2)) / u^2 $
    です。もう1つの $upright(e)^(ii omega_0 t)$ の分は $omega = -omega_0$ に山を作ります。$omega_0$ の近くは、その山から $2 omega_0$ 離れているので、上の式の $u$ を $2 omega_0$ にして、大きさは $F_0 \/ (2 omega_0)$ くらいまでです。$T$ が1周期よりずっと長いので、これは無視できます。山の高さは $F_0^2 T^2 \/ 4$、幅は $1 \/ T$ くらい（まん中から、最初に0になるところまでが $2 pi \/ T$）です。

    #zu([1], fig1, [$omega_0$ の近くの2つの山（どちらも高さをそろえて描いた）。$rho$（青）の幅は $gamma$。$abs(tilde(F))^2$（橙の破線）の幅は $1 \/ T$ くらいで、$T$ が長いほど細くなる。])

    #strong[$T$ が $1 \/ gamma$ よりずっと短いとき]。$1 \/ T$ が $gamma$ よりずっと大きいので、細いのは $rho$ です（図1の左）。$rho$ の山の中では、$abs(tilde(F))^2$ はほとんど一定です。だから、$rho$ を、同じ面積をもつデルタ関数とみなせます。
    $ rho(omega) approx pi / (2 m) [delta(omega - omega_0) + delta(omega + omega_0)] $
    これを (1) の式に入れます。2つの山は同じ値を与えるので、1つの山の分を2倍します。
    $ W approx 1 / (2 pi) times pi / (2 m) times 2 abs(tilde(F)(omega_0))^2 = abs(tilde(F)(omega_0))^2 / (2 m) = 1 / (2 m) times (F_0^2 T^2) / 4 = (F_0^2 T^2) / (8 m) $

    #strong[$T$ が $1 \/ gamma$ よりずっと長いとき]。今度は、$abs(tilde(F))^2$ のほうが細くなります（図1の右）。1つの山の面積は、与えられた積分から $F_0^2 pi T \/ 2$ です。この面積をもつデルタ関数とみなすと、$rho$ の $omega_0$ での値が取り出されます。
    $ W approx 1 / (2 pi) times (pi F_0^2 T) / 2 times 2 rho(omega_0) = (F_0^2 T) / 2 times 1 / (m gamma) = (F_0^2 T) / (2 m gamma) $
    仕事が $T$ に比例するので、1秒あたりの仕事は $F_0^2 \/ (2 m gamma)$ で一定です。これは、共鳴しているときの仕事率の平均です。

    #strong[入れかわりの目安]。2つの見積もりが等しくなる $T$ を求めます。
    $ (F_0^2 T^2) / (8 m) = (F_0^2 T) / (2 m gamma) quad "より" quad T = 4 / gamma $
    $T$ がこれより短いあいだは、振れ幅が育っていく途中で、仕事は $T^2$ で増えます。これより長いと、振れ幅が決まった大きさに落ち着き、仕事は $T$ に比例して増えます（図2）。

    #zu([2], fig2, [仕事 $W$ と、力を加える時間 $T$。短いときの見積もり（橙の破線）と、長いときの見積もり（緑の一点鎖線）は、$T = 4 \/ gamma$（赤い点）で入れかわる。青は、振れ幅の育ち方から求めた $W$。])

    #kotae[$T$ が $1 \/ gamma$ よりずっと短いとき $W approx F_0^2 T^2 \/ (8 m)$、ずっと長いとき $W approx F_0^2 T \/ (2 m gamma)$。入れかわりの目安は $T approx 4 \/ gamma$。]
  ]
  #verify(
    unit: [$F_0^2 T^2 \/ m$ の単位は (N·s)²/kg です。N·s $=$ kg·m/s なので、kg·m²/s² $=$ J になります。$J^2 \/ (2 m)$ も同じです。$F_0^2 T \/ (m gamma)$ は、$1 \/ gamma$ の単位が s なので、同じ J です。],
    limit: [$gamma -> 0$ とすると、入れかわりの目安 $4 \/ gamma$ は限りなく長くなり、$W$ はいつまでも $T^2$ で増えます。抵抗のない共鳴の振幅は時間に比例して増えるので、エネルギーが $T^2$ に比例することと合います。],
    number: [(3) は、運動からも確かめられます。$gamma$ が小さいとき、押しはじめてからの速度は、次の形で育ちます。
      $ v approx F_0 / (m gamma) (1 - upright(e)^(-gamma t \/ 2)) cos omega_0 t $
      #par(justify: false)[$F v$ の1周期の平均を $0$ から $T$ まで積分すると、$W approx (F_0^2 \/ 2 m gamma)[T - (2 \/ gamma)(1 - upright(e)^(-gamma T \/ 2))]$ です。$T = 0.1 \/ gamma$ では $F_0^2 T^2 \/ (8 m)$ の 0.98 倍、$T = 100 \/ gamma$ では $F_0^2 T \/ (2 m gamma)$ の 0.98 倍で、どちらの見積もりとも合います。]],
  )
  #pitfall[
    - (2) で、$W$ の式に $F = J delta(t)$ をそのまま入れる誤り：$W = J v(0)$ となりますが、$v$ は時刻0で0から $J \/ m$ へ飛ぶので、$v(0)$ が決まりません。飛んだあとの値を使うと $W = J^2 \/ m$ で、正しい値の2倍になります。力が終わったときの運動エネルギー $J^2 \/ (2 m)$ と比べると、気づけます。
    - (3) で、$omega = -omega_0$ の山を忘れる誤り：どちらの $W$ も半分になります。長いときの $W \/ T$ が、共鳴しているときの仕事率の平均 $F_0^2 \/ (2 m gamma)$ の半分になることから気づけます。
    - $T$ がどんなに長くても、$W = F_0^2 T^2 \/ (8 m)$ のまま使う誤り：$T = 40 \/ gamma$ では、長いときの見積もりの10倍になります。このとき、$abs(tilde(F))^2$ の山は $rho$ の山よりずっと細く、「$rho$ の山の中で $abs(tilde(F))^2$ はほとんど一定」が成り立たないことを、2つの幅を比べて確かめると気づけます。
  ]
  #further[
    2つの山の細さを比べて、$T^2$ に比例する増え方が $T$ に比例する増え方に変わる、という考え方は、光を当てた原子の変化の速さを求める計算でも使います（第44巻第2節「フェルミの黄金律」）。(2) の積分を、複素数の積分で直接求める方法は、第25巻第11節「留数で解く実積分」で作ります。
  ]
]
