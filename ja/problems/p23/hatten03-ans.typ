#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：+z の側から見た偏光の向き。入口 0°、出口 41.4°、鏡で戻って入口 82.8°（B0 = 1.0 T、10 cm、ω dn/dω = 0.0247）
#let al = 41.4
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let r = 1.0
  let panel(ox, ang, prev, title, col) = {
    line((ox - 1.3, 0), (ox + 1.4, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((ox, -1.3), (ox, 1.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
    content((ox + 1.45, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
    content((ox, 1.45), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
    let p(a, s) = (ox + s * calc.cos(a * 1deg), s * calc.sin(a * 1deg))
    if prev != none {
      line(p(prev, -r), p(prev, r), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
      arc(p(prev, 0.62), start: prev * 1deg, stop: ang * 1deg, radius: 0.62, stroke: 0.8pt + col, mark: (end: "stealth", fill: col, scale: 0.4))
      content(p((prev + ang) / 2, 0.75), anchor: if prev < 10 { "west" } else { "south-west" }, lab(size: 8pt, fill: col)[$41 degree$])
    }
    line(p(ang, -r - 0.1), p(ang, r + 0.1), stroke: (paint: col, thickness: 1.4pt), mark: (start: "stealth", end: "stealth", fill: col, scale: 0.45))
    content((ox, -1.45), anchor: "north", lab(size: 8pt)[#title])
  }
  panel(0, 0, none, [入口（行き）], c.blue)
  panel(3.9, al, 0, [出口], c.blue)
  panel(7.8, 2 * al, al, [入口（帰り）], c.red)
})

#solution([3], level: "hatten", title: [磁場の中を通ると、偏光の向きが回る], aim: [磁場の中の電子の運動方程式から、逆向きに回る2つの円偏光の屈折率の差を求め、直線偏光の向きが回る角を分散と結びつけること。向きを決めているのが光の進む向きでなく磁場であることを読み取ること。], fuda: "19-2, 23-3, 23-5, 23-6", back: [第19巻第2節のローレンツ力とサイクロトロン運動、第23巻第3節の直線偏光と円偏光の重ね合わせ、第5節の屈折率、第6節のローレンツ模型])[
  #plan[
    磁場があると、電子の $x$ の向きの運動と $y$ の向きの運動が、速度を通して結びつきます。円偏光なら電子も円を描くと予想して、ずれの2つの成分の関係を決めると、2つの式が1つにまとまります。

    直線偏光は、逆向きに回る2つの円偏光の和です。2つの屈折率が少し違うので、進むうちに位相の差がたまり、和の直線偏光の向きが回ります。

    屈折率の差は、磁場のはたらきを「角振動数を少しずらしたのと同じ」と読みかえると、分散 $upright(d) n \/ upright(d) omega$ で書けます。(3) では、電子の運動方程式に光の進む向きが入っていないことに注目します。
  ]
  #solve[
    #strong[(1)]　電子のずれを $(x, y)$ とします。磁場からの力は $-e bold(v) times bold(B)_0$ で、$bold(v) times bold(B)_0 = (dot(y) B_0, thin -dot(x) B_0, thin 0)$ です。$m$ で割り、$omega_upright(c) = e B_0 \/ m$ を使うと、運動方程式は次のとおりです。
    $ dot.double(x) = -omega_0^2 x - e / m E_x - omega_upright(c) dot(y), quad dot.double(y) = -omega_0^2 y - e / m E_y + omega_upright(c) dot(x) $

    複素表示に直します。原子のある場所を $z = 0$ とすると、電場の複素振幅は $x$ 成分が $a$、$y$ 成分が $plus.minus ii a$ です。時刻での微分は $-ii omega$ をかけることなので、ずれの複素振幅 $tilde(x)$、$tilde(y)$ は、次の2つの式を満たします。
    $ (omega_0^2 - omega^2) tilde(x) &= -e / m a + ii omega omega_upright(c) tilde(y) \
      (omega_0^2 - omega^2) tilde(y) &= -e / m (plus.minus ii a) - ii omega omega_upright(c) tilde(x) $

    電子が電場とともに円を描いて回るなら、電場と同じ関係 $tilde(y) = plus.minus ii tilde(x)$ があるはずです。これを1つ目の式に入れると、$ii omega omega_upright(c) (plus.minus ii tilde(x)) = minus.plus omega omega_upright(c) tilde(x)$ なので
    $ (omega_0^2 - omega^2 plus.minus omega omega_upright(c)) tilde(x) = -e / m a $
    です。2つ目の式に入れて両辺を $plus.minus ii$ で割ると、$-ii omega omega_upright(c) tilde(x) \/ (plus.minus ii) = minus.plus omega omega_upright(c) tilde(x)$ から、同じ式になります。2つの式が矛盾なく成り立つので、この円運動は確かに解です。

    分極の複素振幅は $-e N (tilde(x), tilde(y), 0) = -e N tilde(x) (1, plus.minus ii, 0)$ で、電場 $a (1, plus.minus ii, 0)$ と同じ形です。2つの比から、電気感受率が決まります。
    $ chi_plus.minus = (-e N tilde(x)) / (epsilon_0 a) = (N e^2) / (epsilon_0 m) dot 1 / (omega_0^2 - omega^2 plus.minus omega omega_upright(c)) = omega_upright(p)^2 / (omega_0^2 - omega^2 plus.minus omega omega_upright(c)) $

    #kotae[$tilde(y) = plus.minus ii tilde(x)$（電場と同じ向きの円運動）が解になり、$chi_plus.minus = omega_upright(p)^2 \/ (omega_0^2 - omega^2 plus.minus omega omega_upright(c))$。]

    #strong[(2)]　屈折率は $n_plus.minus = sqrt(1 + chi_plus.minus)$ です。入口の直線偏光 $E_0 (1, 0, 0)$ を、2つの円偏光に分けます。
    $ E_0 (1, 0, 0) = E_0 / 2 (1, ii, 0) + E_0 / 2 (1, -ii, 0) $
    $k_0 = omega \/ c$ とすると、長さ $ell$ を通るあいだに、それぞれの位相は $n_+ k_0 ell$、$n_- k_0 ell$ だけ進みます。

    2つの位相の平均を $theta$、差の半分を $alpha$ とおきます。
    $ theta = (n_+ + n_-) / 2 k_0 ell, quad alpha = (n_- - n_+) / 2 k_0 ell $
    すると $n_+ k_0 ell = theta - alpha$、$n_- k_0 ell = theta + alpha$ なので、出口の複素振幅のベクトルは、次のようになります。
    $ E_0 / 2 ee^(ii theta) [ee^(-ii alpha) (1, ii, 0) + ee^(ii alpha) (1, -ii, 0)] $

    角かっこの中を成分ごとに足すと、オイラーの公式から、$x$ 成分と $y$ 成分は
    $ ee^(-ii alpha) + ee^(ii alpha) = 2 cos alpha, quad ii (ee^(-ii alpha) - ee^(ii alpha)) = ii (-2 ii sin alpha) = 2 sin alpha $
    です。出口の複素振幅のベクトルは $E_0 ee^(ii theta) (cos alpha, thin sin alpha, thin 0)$ になります。共通の位相 $ee^(ii theta)$ を除けば2つの成分は実数なので、直線偏光です。その向きは、$x$ 軸から $y$ 軸へ向かって角 $alpha$ だけ回っています。

    #strong[屈折率の差を、分散で書く]　$chi_plus.minus$ の分母を見ます。$(omega minus.plus omega_upright(c) \/ 2)^2 = omega^2 minus.plus omega omega_upright(c) + omega_upright(c)^2 \/ 4$ なので、$omega_upright(c)$ の1次までの近似では
    $ omega_0^2 - omega^2 plus.minus omega omega_upright(c) approx omega_0^2 - (omega minus.plus omega_upright(c) / 2)^2 $
    です。右辺は、磁場がないときの分母 $omega_0^2 - omega^2$ の $omega$ を、$omega minus.plus omega_upright(c) \/ 2$ に置きかえたものです。

    つまり磁場は、$x$ から $y$ へ回る円偏光に対しては角振動数を $omega_upright(c) \/ 2$ だけ下げたのと、逆に回る円偏光に対しては上げたのと、同じはたらきをします。$omega_upright(c)$ が小さいので、1次の近似で
    $ n_plus.minus approx n (omega minus.plus omega_upright(c) / 2) approx n(omega) minus.plus omega_upright(c) / 2 (upright(d) n) / (upright(d) omega), quad "つまり" quad n_- - n_+ approx omega_upright(c) (upright(d) n) / (upright(d) omega) $
    です。$alpha$ の式に入れ、$k_0 = omega \/ c$ を使うと、回る角は
    $ alpha = (omega omega_upright(c) ell) / (2 c) (upright(d) n) / (upright(d) omega) $
    です。正常分散（$upright(d) n \/ upright(d) omega > 0$）では $alpha > 0$ で、$x$ から $y$ へ回ります。

    #strong[数値]　$omega_upright(c) = (1.60 times 10^(-19) times 1.0) \/ (9.11 times 10^(-31)) approx 1.76 times 10^11 space "s"^(-1)$ なので
    $ alpha = (1.76 times 10^11 times 0.10) / (2 times 3.00 times 10^8) times 0.0247 approx 0.72 "rad" $
    で、度に直すと約 $41 degree$ です。

    #kotae[出口でも直線偏光。$alpha = (omega omega_upright(c) ell \/ (2 c)) upright(d) n \/ upright(d) omega$ で、数値は 0.72 rad（約 $41 degree$）。]

    #strong[(3)]　鏡ではね返ると、鏡の面で電場の接線成分の和が0になるように、電場の符号が逆になります。直線の向きは変わらないので、帰りの光は、$x$ 軸から $alpha$ の向きの直線偏光として出発します。

    帰りの光は $-z$ の向きに進みます。ここで、(1) の電子の運動方程式を見直します。入っているのは、電子のいる場所の電場と、磁場 $B_0$ だけで、光がどちらへ進むかは出てきません。$x$ から $y$ へ回る電場は、光が $+z$ へ進んでいても $-z$ へ進んでいても、同じ $chi_+$ を感じます。2つを区別しているのは、磁場の向きに対して、電場がどちらへ回るかだけです。

    帰りの直線偏光も、$x$ から $y$ へ回る成分と、逆に回る成分に分かれ、行きと同じように、$n_+$ と $n_-$ の差から位相の差がたまります。

    そのため、偏光の向きは、帰りにも $x$ から $y$ への向きに、さらに $alpha$ だけ回ります。入口に戻った光の向きは、もとの $x$ 軸には戻らず、2倍回っています（図1）。(2) の $alpha$ の、丸める前の値 0.723 rad を使うと、次のようになります。
    $ 2 alpha approx 2 times 0.723 "rad" approx 1.45 "rad" approx 83 degree $

    #zu([1], fig1, [いつも $+z$ の側から見た偏光の向き。行きに $x$ から $y$ へ $41 degree$ 回り、鏡ではね返って戻るあいだに、同じ向きにもう $41 degree$ 回る。破線は、その前の向き。])

    #strong[戻る光を止める]　回る角は長さに比例するので、$45 degree = pi \/ 4$~rad になる長さは
    $ ell = 0.10 times (pi \/ 4) / 0.723 approx 0.11 "m" $
    で、約 11 cm です。入口の偏光板の透過軸を $x$ の向き、出口の偏光板の透過軸を、$x$ から $y$ へ $45 degree$ の向きにします。行きの光は、$x$ の向きの直線偏光で入り、$45 degree$ 回って出口の透過軸とそろうので、すべて通ります。

    出口の先ではね返った光は、出口の偏光板を通ると $45 degree$ の向きの直線偏光です。物質を戻るあいだに、同じ向きにさらに $45 degree$ 回り、入口では $90 degree$、つまり $y$ の向きになります。入口の透過軸（$x$ の向き）にそった成分は0なので、通りません。

    #kotae[もとに戻らず、2倍の約 $83 degree$（電子が感じる違いは、磁場に対する回り方だけで決まり、光の進む向きによらない）。\
    長さは約 11 cm。透過軸は、入口を $x$ の向き、出口を $x$ から $y$ へ $45 degree$ の向きにする。]
  ]
  #verify(
    unit: [$omega_upright(c) ell \/ c$ は (1/s) × m ÷ (m/s) で単位がなく、$omega upright(d) n \/ upright(d) omega$ も単位がありません。$alpha$ は rad になります。],
    limit: [$B_0 -> 0$ では $chi_+ = chi_-$ で、向きは回りません。束縛されていない電子（$omega_0 = 0$）では、$chi_+$ の分母 $-omega (omega - omega_upright(c))$ が $omega = omega_upright(c)$ で0になります。磁場の中の自由な電子は、$x$ から $y$ への向きに角振動数 $omega_upright(c)$ で回るので、同じ向きに同じ速さで回る電場に、限りなく大きく応答するのです。符号が合っています。],
    number: [波長 589 nm の光では $omega approx 3.2 times 10^15$~rad/s で、$omega_upright(c) \/ omega$ は $5 times 10^(-5)$ ほどなので、1次の近似で足ります。$n_- - n_+$ は $1.4 times 10^(-6)$ しかありませんが、10 cm は $k_0 ell approx 1.1 times 10^6$~rad にあたるので、位相の差は 1.4 rad ほどになり、その半分が $alpha$ です。],
  )
  #pitfall[
    #slip([(1) で、電子の電荷を正として、磁場の力を $+e bold(v) times bold(B)_0$ とする], [電子の電荷は $-e$ です。$chi_+$ と $chi_-$ が入れかわり、偏光の向きが $x$ から $-y$ のほうへ回る答えになります。], [角の大きさは同じ $41 degree$ なので、数値からは気づけません。上の極限の確かめのように、自由な電子が磁場の中で回る向きと比べます。])
    #slip([(2) で、回る角を、2つの円偏光の位相の差そのものとする], [回る角は、位相の差の半分です。], [答えが2倍の約 $83 degree$ になります。位相の差が $pi$ のときで確かめると、和は $(1, ii, 0) - (1, -ii, 0) = (0, 2 ii, 0)$ です。これは $y$ の向きの直線偏光で、回る角は $pi$ ではなく $pi \/ 2$ です。])
    #slip([(3) で、帰りは逆に回って、もとの向きに戻るとする], [電子の応答を決めるのは、光の進む向きに対する回り方ではなく、磁場に対する回り方です。], [運動方程式に、光の進む向きが入っているかを見直すと気づけます。])
  ]
  #further[
    戻る光だけを止める装置は、はね返った光がレーザーに戻って、その動作を乱すのを防ぐために使われています。束縛されていない電子の集まりを光や電波が進むようすは、第60巻第3節「プラズマ中の電磁波」で扱います。
  ]
]
