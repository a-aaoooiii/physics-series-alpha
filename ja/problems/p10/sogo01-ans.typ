#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：倍率 |R| = 1/√(1 + s⁴)、s = ω/ω0
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 2.0
  let sy = 2.3
  let R(s) = 1 / calc.sqrt(1 + calc.pow(s, 4))
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.2, 0), (4.15 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.2 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((4.15 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$omega$])
  content((0, 1.2 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$abs(R)$])
  line((0, sy), (4 * sx, sy), stroke: dot)
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$1$])
  line((0, sy / calc.sqrt(2)), (sx, sy / calc.sqrt(2)), (sx, 0), stroke: dot)
  content((-0.12, sy / calc.sqrt(2)), anchor: "east", lab(size: 8pt, fill: c.sub)[$1 \/ sqrt(2)$])
  for (k, tx) in ((1, [$omega_0$]), (2, [$2 omega_0$]), (3, [$3 omega_0$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, tx))
  }
  fplot(R, 0, 4, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.5pt))
  circle((sx, sy / calc.sqrt(2)), radius: 0.06, fill: c.red, stroke: none)
  content((1.75 * sx, 0.42 * sy), anchor: "west", lab(fill: c.blue)[$1 \/ sqrt(1 + (omega \/ omega_0)^4)$])
})

// 図3：段差の加速度（灰）と記録（青）。横は u = ω0 t/√2
#let fig3 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.95
  let sy = 2.4
  let y(u) = if u <= 0 { 0 } else { 1 - calc.exp(-u) * (calc.cos(u) + calc.sin(u)) }
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-1.6 * sx, 0), (7.6 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.15), (0, 1.3 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.6 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$t$])
  line((-1.5 * sx, 0), (0, 0), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  line((0, 0), (0, sy), stroke: (paint: c.orange, thickness: 0.7pt, dash: "dashed"))
  line((0, sy), (7.2 * sx, sy), stroke: (paint: c.orange, thickness: 1.4pt, dash: "dashed"))
  content((-0.12, sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$a_0$])
  curve(u => (u * sx, y(u) * sy), -1.5, 7.2, n: 260, stroke: (paint: c.blue, thickness: 1.5pt))
  let P = calc.pi
  line((P * sx, 0), (P * sx, y(P) * sy), stroke: dot)
  line((P * sx, -0.06), (P * sx, 0.06), stroke: st)
  content((P * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub)[$sqrt(2) pi \/ omega_0$（$u = pi$）])
  circle((P * sx, y(P) * sy), radius: 0.055, fill: c.red, stroke: none)
  content((P * sx, y(P) * sy + 0.12), anchor: "south", lab(size: 8pt, fill: c.red)[$1.043 a_0$])
  content((4.4 * sx, 0.86 * sy), anchor: "north-west", lab(fill: c.orange)[加速度 $a(t)$])
  line((1.05 * sx, y(1.05) * sy), (1.75 * sx, 0.4 * sy), stroke: (paint: c.sub, thickness: 0.4pt))
  content((1.8 * sx, 0.38 * sy), anchor: "west", lab(fill: c.blue)[記録 $y(t)$])
})

#solution([1], level: "sogo", title: [箱のゆれを、中のおもりで測る], aim: [1つの測定装置を、応答関数（角振動数ごとの倍率）とインパルス応答（時刻ごとの重み）の両方で調べること。どの成分がどこまで正しく読めるかを、数で言えるようにすること。], fuda: "10", back: [第11節の応答関数とインパルス応答、第6節の平行移動の性質、第4節の係数の小さくなり方とギブス現象、第8節のデルタ関数、第7節のガウス関数の変換、第3節の離散フーリエ変換、第3巻第8節の減衰振動])[
  #plan[
    箱の加速度は、おもりの運動方程式の中で、外から加える力と同じ役をします。だから、力を受ける振動子と同じ道具が使えます。

    見方は2つあります。角振動数で見れば、記録の成分は、加速度の成分の $R(omega)$ 倍です。(2)(3)(6)(7) では、$abs(R)$ が1に近い範囲と、小さくなる範囲を調べます。時刻で見れば、記録は、過去の加速度をインパルス応答の重みで足したものです。(4)(5) では、急な変化にどう応えるかを調べます。

    最後の (8) で、装置を選ぶときの得と損を、$omega_0$ という1つの数でまとめます。
  ]
  #solve[
    #strong[(1)]　床から見たおもりの位置は、箱の位置 $X$ に、ずれ $x$ と、ある定数（つり合いのときの箱の中での位置）を足したものです。定数は微分すると消えるので、床から見たおもりの加速度は $X'' + x'' = a + x''$ です。床から見た運動方程式は
    $ m (a + x'') = -m omega_0^2 x - m gamma x' $
    です。両辺を $m$ で割り、$x$ を含む項を左辺に、$a$ を右辺に移します。
    $ x'' + gamma x' + omega_0^2 x = -a(t) $

    加速度の変わる時間の目安を $tau$ とすると、ゆっくり変わるときは、ずれも同じ $tau$ くらいの時間で変わります。$x''$ は $x \/ tau^2$ くらい、$gamma x'$ は $omega_0 x \/ tau$ くらいの大きさです。$tau$ が $1 \/ omega_0$ よりずっと長ければ、どちらも $omega_0^2 x$ よりずっと小さく、無視できます。残るのは $omega_0^2 x approx -a$、つまり $y = -omega_0^2 x approx a$ です。

    #kotae[$x'' + gamma x' + omega_0^2 x = -a(t)$。ゆっくり変わるときは $x''$ と $gamma x'$ が無視でき、$y approx a$。]

    #strong[(2)]　(1) の式を時間のフーリエ変換します。$x'$ と $x''$ の変換は $-ii omega tilde(x)$、$-omega^2 tilde(x)$ なので
    $ (omega_0^2 - omega^2 - ii gamma omega) tilde(x) = -tilde(a) $
    です。$tilde(y) = -omega_0^2 tilde(x)$ なので、$R$ は次のようになります。$s = omega \/ omega_0$ とおき、$gamma = sqrt(2) omega_0$ を使いました。
    $ R(omega) = omega_0^2 / (omega_0^2 - omega^2 - ii gamma omega) = 1 / (1 - s^2 - ii sqrt(2) s) $

    分母の大きさの2乗は、実部と虚部の2乗の和です。
    $ (1 - s^2)^2 + 2 s^2 = 1 - 2 s^2 + s^4 + 2 s^2 = 1 + s^4 $
    $gamma = sqrt(2) omega_0$ に選んだおかげで、$s^2$ の項がちょうど消えました。$abs(R)^2$ はこの逆数なので、示す式になります（図2）。
    $ abs(R)^2 = 1 / (1 + s^4) = 1 / (1 + (omega \/ omega_0)^4) $

    #zu([2], fig2, [記録の倍率 $abs(R(omega))$。$omega$ が $omega_0$ よりずっと小さいあいだは、ほとんど1のまま変わらない。$omega = omega_0$ で $1 \/ sqrt(2)$ 倍、その先では $omega_0^2 \/ omega^2$ くらいで小さくなる。])

    次に、$s$ がとても小さいときを調べます。$R$ の分母を $1 - w$ と書くと、$w = s^2 + ii sqrt(2) s$ も小さな数です。$1 \/ (1 - w) approx 1 + w + w^2$ を使い、$s$ の2次の項まで残します。
    $ R approx 1 + ii sqrt(2) s + s^2 + (ii sqrt(2) s)^2 = 1 + ii sqrt(2) s - s^2 $
    これは、$upright(e)^(ii sqrt(2) s)$ を2次の項まで展開したものと同じです。だから
    $ tilde(y)(omega) approx upright(e)^(ii sqrt(2) omega \/ omega_0) tilde(a)(omega) $
    です。時間の変換では、$a(t - t_0)$ の変換が $upright(e)^(ii omega t_0) tilde(a)$ です。比べると $t_0 = sqrt(2) \/ omega_0$ で、これは $omega$ によりません。どの成分も、振れ幅は変わらず、同じ時間だけ遅れるので、形が崩れずに
    $ y(t) approx a(t - sqrt(2) / omega_0) $
    となります。遅れは $1.41 \/ (2.0 times 10^3) approx 7.1 times 10^(-4)$~s、つまり 0.71 ms です。

    #kotae[$abs(R)^2 = 1 \/ [1 + (omega \/ omega_0)^4]$。$omega_0$ よりずっと小さい成分では $R approx upright(e)^(ii sqrt(2) omega \/ omega_0)$ なので、記録は $sqrt(2) \/ omega_0 approx 0.71$~ms だけ遅れる。]

    #strong[(3)]　向きが変わる瞬間を時刻0にとると、大きさ $a_0$ の四角い波の成分は、奇数の $n$ だけで、振れ幅は $4 a_0 \/ (pi n)$ です。角振動数は $n omega_0 \/ 15$ なので、ちょうど $omega_0$ の成分は $n = 15$ です。$abs(R(omega_0)) = 1 \/ sqrt(2)$ なので、その振れ幅は、記録では約0.71倍になります。

    次に、$n$ が15よりずっと大きい成分を調べます。$abs(R)^2 = 1 \/ [1 + (omega \/ omega_0)^4]$ の分母では、1を無視できます。
    $ abs(R) approx omega_0^2 / omega^2 = 15^2 / n^2 $
    これを加速度の振れ幅にかけると、記録の振れ幅になります。
    $ (4 a_0) / (pi n) times 15^2 / n^2 = (900 a_0) / (pi n^3) $
    加速度では $1 \/ n$ に比例していた振れ幅が、記録では $1 \/ n^3$ に比例して小さくなります。

    記録の傾き $y'$ の成分は、$y$ の成分に角振動数 $n omega_0 \/ 15$ がかかるので、$1 \/ n^2$ に比例します。値が飛ぶ形では、成分は $1 \/ n$ でしか小さくなりません。だから、$y$ も $y'$ も飛ばず、記録は傾きまで連続です。(1) の式で見ても、$a$ が飛ぶ瞬間にいっしょに飛ぶのは $x''$ だけです。

    全体の約97%を占める成分が $omega_0$ 以下にあっても、残りの高い成分が弱まるので、加速度の段差は、記録ではなめらかな坂に変わります。

    #kotae[角振動数 $omega_0$ の成分（$n = 15$）は $1 \/ sqrt(2) approx 0.71$ 倍。$n$ が大きい成分の振れ幅は、$1 \/ n^3$ に比例して小さくなる。だから、記録の値も傾きも飛ばない。]

    #strong[(4)]　まず、右辺が $delta(t)$ のとき、つまり $G'' + gamma G' + omega_0^2 G = delta(t)$ の応答 $G(t)$ を求めます。時刻0の直後は、位置はまだ0で、速さだけが1になります。そのあとは減衰振動で、角振動数は
    $ omega_1 = sqrt(omega_0^2 - gamma^2 / 4) = sqrt(omega_0^2 - omega_0^2 / 2) = omega_0 / sqrt(2) $
    です。$gamma \/ 2$ も $omega_0 \/ sqrt(2)$ で、同じ値です。この値を $alpha$ とおくと、次のようになります。
    $ G(t) = theta(t) 1 / alpha upright(e)^(-alpha t) sin alpha t, quad alpha = omega_0 / sqrt(2) $

    右辺が $-a(t)$ のときのずれは、瞬間の応答を重ね合わせた畳み込みで、$x = -G * a$ です。これに $-omega_0^2$ をかけたものが記録です。つまり $y$ は、過去の加速度に、次の重み $h$ をかけて足したものになります。$omega_0^2 = 2 alpha^2$ を使いました。
    $ y(t) = integral_(-infinity)^infinity h(t - t') a(t') dif t', quad h(t) = omega_0^2 G(t) = 2 alpha theta(t) upright(e)^(-alpha t) sin alpha t $

    $a = a_0 theta(t)$ なら、$t > 0$ では $0 < t' < t$ の部分だけが残ります。$w = alpha (t - t')$ と置換すると、$t' = 0$ が $w = alpha t = u$、$t' = t$ が $w = 0$ に対応するので
    $ y(t) = a_0 integral_0^u 2 upright(e)^(-w) sin w dif w $
    です。$upright(e)^(-w) (cos w + sin w)$ を微分すると $-2 upright(e)^(-w) sin w$ になるので、原始関数がわかります。
    $ y(t) = a_0 [-upright(e)^(-w) (cos w + sin w)]_0^u = a_0 [1 - upright(e)^(-u) (cos u + sin u)] $

    グラフを描くために、増え減りを調べます。$dif y \/ upright(d) u = 2 a_0 upright(e)^(-u) sin u$ なので、$0 < u < pi$ で増え、$u = pi$ で最大になります。そのあとは、$a_0$ のまわりを小さく振れながら、$a_0$ に近づきます（図3）。$u = pi$ での値は
    $ y = a_0 [1 - upright(e)^(-pi) (-1 + 0)] = a_0 (1 + upright(e)^(-pi)) approx 1.043 a_0 $
    で、$a_0$ を約4.3%こえます。その時刻は $t = sqrt(2) pi \/ omega_0 approx 2.2$~ms です。

    #zu([3], fig3, [加速度が0から $a_0$ へ飛んだとき（橙の破線）の記録（青）。段差の前には何も起こらず、$u = pi$ で $a_0$ を約4.3%こえてから、$a_0$ に落ち着く。])

    ギブス現象ではない理由は、次の2つです。

    - 飛び出す時刻 $sqrt(2) pi \/ omega_0$ は、装置の $omega_0$ だけで決まっています。ギブス現象では、足す成分の数を増やすほど、飛び出す位置が段差に近づきます。ここでは、すべての角振動数の成分を足し終えた記録が、この形をしています。
    - 段差の前には、何も起こりません。応答は、力（ここでは加速度）が加わる前には始まらないからです。ギブス現象では、部分和は段差の両側で同じようにゆれ、段差の前にも飛び出しがあります。

    #kotae[$y = a_0 [1 - upright(e)^(-u)(cos u + sin u)]$、グラフは図3。最大で約4.3%こえる。飛び出す時刻が $omega_0$ だけで決まることと、段差の前に何も起こらないことが、ギブス現象とちがう。]

    #strong[(5)]　加速度の続く時間が $1 \/ omega_0$ よりずっと短いので、$a(t) = Delta V delta(t)$ とみなせます。$integral a dif t$ が、速度の変化 $Delta V$ になるからです。ぶつかる前は、おもりは $x = 0$ で箱に対して止まっているので、ずれは
    $ x(t) = -Delta V G(t) = -(Delta V) / alpha upright(e)^(-alpha t) sin alpha t quad (t > 0) $
    です。大きさ $abs(x)$ の最大を探します。$upright(e)^(-alpha t) sin alpha t$ を微分すると $alpha upright(e)^(-alpha t) (cos alpha t - sin alpha t)$ なので、はじめて0になるのは $alpha t = pi \/ 4$ のときです。あとの山は $upright(e)^(-alpha t)$ の分だけ低いので、ここが最大です。
    $ abs(x)_"max" = (Delta V) / alpha upright(e)^(-pi \/ 4) sin pi / 4 = (sqrt(2) Delta V) / omega_0 times upright(e)^(-pi \/ 4) times 1 / sqrt(2) = upright(e)^(-pi \/ 4) (Delta V) / omega_0 $
    $Delta V = 2.0$~m/s では、$0.456 times 2.0 \/ (2.0 times 10^3) approx 4.6 times 10^(-4)$~m で、約 0.46 mm です。

    記録の最大値は $omega_0^2 abs(x)_"max" = 0.456 omega_0 Delta V approx 1.8 times 10^3 space "m/s"^2$ です。この値には、ぶつかった時間の長さが入っていません。たとえば、0.02 ms でぶつかったのなら、本当の加速度は平均でも $2.0 \/ (2 times 10^(-5)) = 1.0 times 10^5 space "m/s"^2$ です。短い山は、装置の応答の時間まで引きのばされ、低くなって記録されます。

    面積は、角振動数0の成分です。$tilde(y)(0) = integral y dif t$、$tilde(a)(0) = integral a dif t = Delta V$ で、$R(0) = 1$ なので
    $ integral_(-infinity)^infinity y dif t = tilde(y)(0) = R(0) tilde(a)(0) = Delta V $
    です。角振動数0の成分は、変わらずに記録されるので、山が引きのばされても面積は正しく残ります。

    #kotae[$abs(x)$ の最大は $upright(e)^(-pi \/ 4) Delta V \/ omega_0 approx 0.46$~mm。$R(0) = 1$ なので、$integral y dif t = tilde(y)(0) = tilde(a)(0) = Delta V$。]

    #strong[(6)]　幅 $sigma$ のガウス関数の変換は $upright(e)^(-sigma^2 omega^2 \/ 2)$ に比例します。中央の $upright(e)^(-2)$ 倍になるのは、$sigma^2 omega^2 \/ 2 = 2$、つまり $omega = 2 \/ sigma$ のときです。$abs(R)$ は $omega$ とともに小さくなるので、この端で $abs(R) >= 0.99$ なら、範囲の全体で成り立ちます。

    $abs(R) >= 0.99$ を $s = omega \/ omega_0$ の条件に直します。両辺を2乗して、逆数をとります。
    $ 1 + s^4 <= 1 / 0.9801 approx 1.0203, quad s^4 <= 0.0203, quad s <= 0.377 $
    平方根を2回とりました（$sqrt(0.0203) approx 0.1425$、$sqrt(0.1425) approx 0.377$）。$s = 2 \/ (sigma omega_0)$ を入れて、$sigma$ について解きます。
    $ sigma >= 2 / (0.377 omega_0) = 2 / (0.377 times 2.0 times 10^3) approx 2.65 times 10^(-3) "s" $
    山の幅は、およそ 2.7 ms 以上なければなりません（下限なので、切り上げました）。

    #kotae[$2 \/ (sigma omega_0) <= 0.377$ から、$sigma$ はおよそ 2.7 ms 以上。]

    #strong[(7)]　$abs(R) = 1 \/ 100$ になるのは、$1 + s^4 = 10^4$ のときです。1は $10^4$ に比べてとても小さいので、$s approx 10$、つまり $omega approx 10 omega_0 = 2.0 times 10^4$~rad/s です。

    $N$ 個の値を間隔 $Delta t$ で読み取ると、記録の長さは $T = N Delta t$ です。離散フーリエ変換の $j$ 番目の形は、となりの値までに位相が $2 pi j \/ N$ 進むので、角振動数は次の値です。
    $ (2 pi j) / (N Delta t) = (2 pi j) / T $
    ただし、$j$ 番目と $j + N$ 番目の形は、読み取った時刻の上では区別できません。また、実数の値では、$j$ 番目と $N - j$ 番目は、正と負の角振動数の組です。だから、別々の成分として区別できるのは、$j$ が $N \/ 2$ まで、角振動数では $pi \/ Delta t$ までです。

    これが $10 omega_0$ 以上であればよいので
    $ pi / (Delta t) >= 10 omega_0, quad Delta t <= pi / (2.0 times 10^4) approx 1.57 times 10^(-4) "s" $
    です。間隔は、およそ 0.157 ms 以下です。$10 omega_0$ をこえる成分は、低い角振動数の成分とまぎれてしまいますが、記録の中ではもとの $1 \/ 100$ 以下に弱まっています。

    0.10 s の記録では、$0.10 \/ (1.57 times 10^(-4)) approx 637$ なので、値はおよそ640個です。となり合う成分の角振動数の差は $2 pi \/ T$ で、振動数では $1 \/ T = 1 \/ 0.10 = 10$~Hz です。

    #kotae[$Delta t$ はおよそ 0.157 ms 以下（$pi \/ (10 omega_0)$ 以下）。値はおよそ640個、成分の間隔は 10 Hz。]

    #strong[(8)]　加速度が $9.8 space "m/s"^2$ で続くとき、ずれの大きさは
    $ abs(x) = a / omega_0^2 = 9.8 / (2.0 times 10^3)^2 approx 2.5 times 10^(-6) "m" $
    で、2.5 μm しかありません。ずれは $omega_0^2$ に反比例するので、$omega_0$ を2倍にすると、$1 \/ 4$ の約 0.6 μm になります。小さなずれほど、測るのが難しくなり、測定の誤差の割合が大きくなります。これが、悪くなることです。

    よくなるのは、正しく読める範囲です。$abs(R) >= 0.99$ となる角振動数の上限は $0.377 omega_0$ で、$omega_0$ に比例します。$omega_0$ を2倍にすれば、2倍の角振動数まで読め、遅れ $sqrt(2) \/ omega_0$ は半分になります。つまり、速い変化を読める装置ほど、ずれは小さくなります。両方を同時によくすることは、$omega_0$ を選ぶだけではできません。

    計算で戻す方法は、成分ごとに見ると、記録を $R(omega)$ で割ることです。$10 omega_0$ の成分では $1 \/ abs(R) approx 100$ なので、記録に混ざった誤差も、いっしょに約100倍になります。たとえば、本当の加速度の成分の1%の大きさの誤差が記録にあると、戻したときには、本当の成分と同じ大きさの誤差になってしまいます。式の上ではもとに戻せても、弱まった成分は、誤差に埋もれて読めません。

    #kotae[よくなるのは、読める角振動数の範囲（$omega_0$ に比例）と遅れ。悪くなるのは、ずれの大きさ（$omega_0^2$ に反比例。$9.8 space "m/s"^2$ で約 2.5 μm）。$10 omega_0$ の成分を計算で戻すと、誤差も約100倍になる。]
  ]
  #verify(
    unit: [$omega_0^2 x$ の単位は $1 \/ "s"^2 times "m"$ で、加速度の m/s² です。$Delta V \/ omega_0$ は (m/s) × s $=$ m で、ずれの単位です。$R$ には単位がありません。],
    limit: [$omega -> 0$ では $R -> 1$ で、(1) のゆっくりした場合に戻ります。$omega -> infinity$ では $R approx -omega_0^2 \/ omega^2$ なので、$tilde(x) = -tilde(y) \/ omega_0^2 approx tilde(a) \/ omega^2$ です。$tilde(a) = -omega^2 tilde(X)$ から $tilde(x) approx -tilde(X)$ となり、床から見たおもりは、ほとんど動きません。速いゆれに、おもりがついていけないようすと合います。],
    number: [重み $h$ の面積は $integral_0^infinity 2 upright(e)^(-w) sin w dif w = 1$ で、$R(0) = 1$ と、(4) の記録が $a_0$ に落ち着くことの両方に合います。さらに、重み $h$ で平均した遅れの時間は
      $ integral_0^infinity t h(t) dif t = 1 / alpha integral_0^infinity 2 w upright(e)^(-w) sin w dif w = 1 / alpha = sqrt(2) / omega_0 $
      で、(2) の遅れと一致します（$w upright(e)^(-w) sin w$ の積分は $1 \/ 2$ です）。],
  )
  #pitfall[
    - (4)(5) で、減衰振動の角振動数を $omega_1 = omega_0 \/ sqrt(2)$ ではなく $omega_0$ とする誤り：(4) の記録は、時間がたっても $a_0$ にならず、約 $0.67 a_0$ に落ち着いてしまいます。(1) で見たように、変わらない加速度なら $y = a_0$ になるはずなので、気づけます。
    - (5) で、記録の最大値 $1.8 times 10^3 space "m/s"^2$ を、箱の加速度の最大値とする誤り：ぶつかった時間が 0.02 ms でも 0.002 ms でも、記録の最大値は変わりません。速度の変化が同じなら、本当の加速度は10倍ちがうはずだと考えると、気づけます。
    - (7) で、間隔を1周期分の $2 pi \/ (10 omega_0) approx 0.31$~ms とする誤り：値は約320個になり、区別できるのは $j$ が約160まで、角振動数で $5 omega_0$ までです。実数の値では、$j$ 番目と $N - j$ 番目が組になっていることを思い出すと、気づけます。
  ]
  #further[
    抵抗をもっと小さくすると、どうなるでしょうか。$gamma < sqrt(2) omega_0$ では、$abs(R)$ が1をこえる山ができ、その近くの成分だけが大きく記録されます。たとえば $gamma = omega_0$ では、$omega = omega_0 \/ sqrt(2)$ で約1.15倍です。$gamma = sqrt(2) omega_0$ は、$abs(R)$ に山ができない範囲で、いちばん小さい抵抗です。
  ]
]
