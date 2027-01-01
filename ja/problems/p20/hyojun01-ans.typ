#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：棒の中の正の電荷にはたらく、磁場からの2つの力。速度は v（右）と u（下）
#let fig-two-forces = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  let panel(ox, body) = { group({ translate((ox, 0)); body }) }
  // 左：速度 v + u と、それに垂直な力の合計
  rect((-0.3, -1.25), (0.3, 1.25), fill: c.gray-l, stroke: (paint: c.sub, thickness: 0.6pt))
  arr((0, 0), (1.3, 0), color: c.red, w: 1pt)
  content((1.36, 0), anchor: "west", lab(fill: c.red)[$bold(v)$])
  arr((0, 0), (0, -0.85), color: c.red, w: 1pt)
  content((-0.38, -0.7), anchor: "east", lab(fill: c.red)[$bold(u)$])
  arr((0, 0), (0, 1.05), color: c.blue, w: 1.1pt)
  content((-0.38, 0.85), anchor: "east", lab(fill: c.blue)[$q bold(v) times bold(B)$])
  arr((0, 0.0), (0.85, 0), color: c.purple, w: 1.9pt)
  content((0.42, 0.1), anchor: "south-west", lab(fill: c.purple)[$q bold(u) times bold(B)$])
  circle((0, 0), radius: 0.09, fill: c.orange, stroke: none)
  content((0, -1.35), anchor: "north", lab(size: 8pt)[棒])
  // 右の説明
  content((2.6, 0.62), anchor: "west", lab(fill: c.blue)[$bold(u)$ と逆向き：電流を妨げる（負の仕事）])
  content((2.6, 0.12), anchor: "west", lab(fill: c.purple)[$bold(v)$ と同じ向き：棒を押す（正の仕事）])
  content((2.6, -0.42), anchor: "west", lab[2つの仕事の和は0])
})

#solution([1], level: "hyojun", title: [電池で走る棒：速さの上限と、エネルギーのゆくえ], aim: [動く棒の起電力が電池を打ち消していくことから、棒の速さの上限を求めること。電池の仕事が、運動エネルギー・荷を引く仕事・熱に分かれるようすを数えること。], fuda: "20-1, 20-4, 3-4", back: [第1節の運動起電力と磁場の中の導線にはたらく力、第4節の減速する棒の運動方程式、第3巻第4節の1階線形微分方程式])[
  #plan[
    電池が流す電流に磁場が力を及ぼし、棒が動き出します。動き出した棒には運動起電力 $B ell v$ が生まれます。その向きは電池と逆なので、速くなるほど電流は減り、力も減ります。このため速さには上限ができます。

    式は2本です。回路を1周する式から電流を、棒の運動方程式から速さを求めます。エネルギーは、「電池の仕事」「熱」「棒の運動エネルギー（または荷を引く仕事）」の3つに分けて数えます。
  ]
  #solve[
    #strong[(1)]　$x$ 軸を右向き、$y$ 軸を図の上向き、$z$ 軸を紙面の裏から表の向きにとると、$bold(B) = -B bold(e)_z$ です。電池の正の極は上のレールにつながっているので、電流 $I$ は棒の中を下向き（$-bold(e)_y$ の向き）に流れます。棒が磁場から受ける力は
    $ I ell (-bold(e)_y) times (-B bold(e)_z) = I ell B (bold(e)_y times bold(e)_z) = I ell B bold(e)_x $
    で、右向きです。はじめ止まっていた棒は、右へ動き出します。

    棒が速さ $v$ で右へ動くと、棒の中の電荷は、単位電荷あたり
    $ bold(v) times bold(B) = v bold(e)_x times (-B bold(e)_z) = v B bold(e)_y $
    の力を受けます（$bold(e)_x times bold(e)_z = -bold(e)_y$）。上向きなので、電流を妨げる向きです。電流の向きに回路を1周した起電力は、電池の $cal(E)_0$ から棒の $B ell v$ を引いたもので、これが抵抗の中の線積分 $R I$ に等しくなります。
    $ cal(E)_0 - B ell v = R I quad "より" quad I = (cal(E)_0 - B ell v) / R $

    棒の運動方程式 $m thin upright(d) v \/ upright(d) t = B ell I$ に、この電流を入れます。$v$ の項を左辺に移して $m$ で割ると
    $ (dif v) / (dif t) + (B^2 ell^2) / (m R) v = (B ell cal(E)_0) / (m R) $
    です。左辺の $v$ の係数の逆数を $tau$ とおきます。$upright(d) v \/ upright(d) t = 0$ となる定数の解は $cal(E)_0 \/ (B ell)$ で、右辺を0にした式の解は $C_1 ee^(-t \/ tau)$ です。2つを足し、$v(0) = 0$ から $C_1$ を決めると
    $ v = v_infinity (1 - ee^(-t \/ tau)), quad v_infinity = cal(E)_0 / (B ell), quad tau = (m R) / (B^2 ell^2) $
    です。数値を入れると、$B ell = 0.50 times 0.20 = 0.10$~T·m から、次のようになります。
    $ v_infinity = 1.5 / 0.10 = 15 "m/s", quad tau = (0.020 times 0.50) / 0.10^2 = 1.0 "s" $
    #kotae[$I = (cal(E)_0 - B ell v) \/ R$、$v = v_infinity (1 - ee^(-t \/ tau))$。\ $v_infinity = cal(E)_0 \/ (B ell) = 15$~m/s、$tau = m R \/ (B^2 ell^2) = 1.0$~s。]

    #strong[(2)]　電流を時刻の式にします。$cal(E)_0 = B ell v_infinity$ を使うと
    $ I = (B ell (v_infinity - v)) / R = (B ell v_infinity) / R ee^(-t \/ tau) $
    です。はじめ $cal(E)_0 \/ R = 3.0$~A で、棒が速くなるにつれて0に近づきます。

    電池がする仕事率は $cal(E)_0 I$ です。$integral_0^infinity ee^(-t \/ tau) dif t = tau$ なので、仕事の合計は
    $ integral_0^infinity cal(E)_0 I dif t = B ell v_infinity times (B ell v_infinity) / R times (m R) / (B^2 ell^2) = m v_infinity^2 $
    です。熱の仕事率は $R I^2$ で、$ee^(-2 t \/ tau)$ に比例します。$integral_0^infinity ee^(-2 t \/ tau) dif t = tau \/ 2$ なので、熱の合計は
    $ integral_0^infinity R I^2 dif t = R ((B ell v_infinity) / R)^2 times 1 / 2 times (m R) / (B^2 ell^2) = 1 / 2 m v_infinity^2 $
    です。残りの半分は、棒の運動エネルギー $(1 \/ 2) m v_infinity^2$ です。数値では、電池の仕事が $0.020 times 15^2 = 4.5$~J、熱が 2.25 J です。

    熱の合計の式に $R$ はありません。$v_infinity = cal(E)_0 \/ (B ell)$ も $R$ によらないので、$R$ を2倍にしても熱の合計は同じです。抵抗が大きいと、電流は半分になりますが、流れる時間 $tau$ が2倍になり、$R I^2 tau$ は変わらないのです。
    #kotae[電池の仕事は $m v_infinity^2$（4.5 J）、熱はその半分の $(1 \/ 2) m v_infinity^2$。\ 残りの半分は棒の運動エネルギー。$R$ を2倍にしても、熱の合計は変わらない。]

    #strong[(3)]　速さが一定なら、棒にはたらく力はつり合っています。磁場からの力 $B ell I$ が $f$ に等しいので、$I = f \/ (B ell)$ です。これを (1) の $cal(E)_0 - B ell v_f = R I$ に入れ、$B ell$ で割ります。
    $ v_f = cal(E)_0 / (B ell) - (R f) / (B^2 ell^2) = v_infinity - (R f) / (B^2 ell^2) $

    荷を引く仕事率は $f v_f = B ell I v_f$、電池の仕事率は $cal(E)_0 I = B ell v_infinity I$ です。割ると $B ell I$ が消えて
    $ (f v_f) / (cal(E)_0 I) = v_f / v_infinity $
    です。荷が軽くて速く走るほど、熱になる割合が小さくなります。

    荷を引く仕事率を $f$ の式で書き、平方完成します。
    $ f v_f = v_infinity f - R / (B^2 ell^2) f^2 = (B^2 ell^2 v_infinity^2) / (4 R) - R / (B^2 ell^2) (f - (B^2 ell^2 v_infinity) / (2 R))^2 $
    いちばん大きくなるのは、右のかっこの中が0になるときです。このとき
    $ f = (B^2 ell^2 v_infinity) / (2 R) = (0.10^2 times 15) / (2 times 0.50) = 0.15 "N", quad v_f = v_infinity / 2 = 7.5 "m/s" $
    で、電流は $0.15 \/ 0.10 = 1.5$~A です。仕事率は、$B ell v_infinity = cal(E)_0$ を使うと $cal(E)_0^2 \/ (4 R)$ と書けて、数値では $0.15 times 7.5 = 1.125$~W です。
    #kotae[$v_f = v_infinity - R f \/ (B^2 ell^2)$。仕事率は $v_f = v_infinity \/ 2$ のとき最大で、$cal(E)_0^2 \/ (4 R) approx 1.1$~W。\ このとき $f = 0.15$~N、$v_f = 7.5$~m/s、電流 1.5 A。]

    #strong[(4)]　正の電荷 $q$ の速度は $bold(v) + bold(u)$ で、$bold(v)$ は右向き、$bold(u)$ は電流の向き（下向き）です。磁場からの力 $q (bold(v) + bold(u)) times bold(B)$ は、速度 $bold(v) + bold(u)$ に垂直なので、仕事の合計は0です。この力を2つに分けて見ます（図2）。
    - $q bold(v) times bold(B)$ は上向きで、大きさ $q v B$ です。$bold(u)$ と逆向きなので、仕事率は $-q v B u$ で負です。
    - $q bold(u) times bold(B)$ は右向きで、大きさ $q u B$ です。$bold(v)$ と同じ向きなので、仕事率は $+q u B v$ で正です。
    2つの仕事率は、ちょうど打ち消し合っています。

    右向きの力 $q bold(u) times bold(B)$ は、電荷を閉じこめている棒に伝わり、棒と荷を引く力になります。その分の仕事は、電荷が $q bold(v) times bold(B)$ に逆らって棒の中を下へ進むときに要る仕事と同じ大きさです。この仕事をしているのは、電荷を回路にそって押し続ける電池です。磁場は自分では仕事をせず、電池が電荷を押す仕事を、棒を右へ引く仕事に、向きを変えて渡しています。
    #kotae[磁場の力の2つの部分のする仕事は打ち消し合い、合計は0。\ 荷を引く仕事のもとは、棒の起電力に逆らって電荷を押す、電池の仕事。]

    #zu([2], fig-two-forces, [棒の中の正の電荷（橙）の速度（赤）と、磁場からの力の2つの部分。$q bold(v) times bold(B)$（青）は電流を妨げ、$q bold(u) times bold(B)$（紫）は棒を右へ押す。])
  ]
  #verify(
    unit: [$cal(E)_0 \/ (B ell)$ は V を T·m で割ったものです。T·m² = V·s なので T·m = V·s/m で、V ÷（V·s/m）= m/s になります。$B^2 ell^2 \/ R$ は $("V" dot "s/m")^2 \/ ("V/A") = "V" dot "A" dot "s"^2\/"m"^2 = "kg/s"$ なので、$m$ をこれで割った $tau$ は s です。],
    limit: [$t$ が $tau$ よりずっと短いとき、$ee^(-t \/ tau) approx 1 - t \/ tau$ から $v approx v_infinity t \/ tau = (B ell cal(E)_0 \/ (m R)) t$ です。これは、はじめの力 $B ell cal(E)_0 \/ R$ を $m$ で割った加速度で動き出すことを表しています。また $f -> 0$ では $v_f -> v_infinity$ で、荷のない (1) に戻ります。],
    number: [仕事率が最大のとき、電池の仕事率は（起電力）×（電流）で 2.25 W、熱の仕事率は $0.50 times 1.5^2 = 1.125$~W です。残りの 1.125 W が、荷を引く仕事率と一致します。荷を引く分の割合は $1 \/ 2$ で、$v_f \/ v_infinity$ と合っています。],
  )
  #pitfall[
    - (1) で棒の起電力を忘れ、電流をいつも $cal(E)_0 \/ R = 3.0$~A とする誤りです。加速度が 15 m/s² のまま変わらず、2.0 s 後に 30 m/s になります。このとき棒を押す力の仕事率は $0.30 times 30 = 9.0$~W で、電池の仕事率 $1.5 times 3.0 = 4.5$~W をこえてしまうので、おかしいと気づけます。
    - (2) で、抵抗の熱を忘れて、電池の仕事 4.5 J がすべて運動エネルギーになると考える誤りです。すると棒の速さは約 21 m/s になり、(1) で求めた上限の 15 m/s をこえてしまいます。
    - (3) で、力が大きいほど仕事率も大きいと考える誤りです。棒が出せる最大の力は、止まっているときの $B ell cal(E)_0 \/ R = 0.30$~N ですが、そのとき $v_f = 0$ で、仕事率も0です。
  ]
  #further[
    電池の仕事の半分が、抵抗の値によらず熱になるのは、電荷のないコンデンサーを、抵抗を通して電池につなぐときと同じです。棒を流れた電荷の合計は $m v_infinity \/ (B ell)$ で、$v_infinity = cal(E)_0 \/ (B ell)$ から、電池の起電力に比例します。電池から見ると、棒は、静電容量が $m \/ (B^2 ell^2) = 2.0$~F のコンデンサーのようにふるまっています。
  ]
]
