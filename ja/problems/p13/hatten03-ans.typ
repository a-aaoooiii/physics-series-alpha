#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

#let r3 = calc.sqrt(3)

// 図1：保存量0の運動。横軸 s = Ω(t − t1)、ω2 = −Ω tanh(s/√3)、ω1 = −Ω/cosh(s/√3)
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.42
  let sy = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-7.4 * sx, 0), (7.8 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.3 * sy), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.9 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Omega (t - t_1)$])
  line((-7.2 * sx, sy), (0, sy), stroke: dot)
  line((0, -sy), (7.4 * sx, -sy), stroke: dot)
  content((0.1, sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$Omega$])
  content((-0.1, -sy - 0.04), anchor: "north-east", lab(size: 8pt, fill: c.sub)[$-Omega$])
  for k in (-6, -3, 3, 6) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, if k < 0 { 0.13 } else { 0.13 }), anchor: "south", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  fplot(s => -calc.tanh(s / r3), -7.2, 7.2, sx: sx, sy: sy, n: 140, stroke: (paint: c.blue, thickness: 1.4pt))
  fplot(s => -1 / calc.cosh(s / r3), -7.2, 7.2, sx: sx, sy: sy, n: 140, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  content((-4.2 * sx, sy - 0.14), anchor: "north", lab(size: 8.5pt, fill: c.blue)[$omega_2$])
  content((-2.7 * sx, -0.62 * sy), anchor: "east", lab(size: 8.5pt, fill: c.orange)[$omega_1$])
})

// 図2：δ = 0.02 の ω2/Ω。点は、オイラーの運動方程式の数値の解（checks で確かめる）、線は (3) でつないだ tanh
#let num = (1.000, 1.000, 1.000, 1.000, 0.998, 0.992, 0.973, 0.917, 0.758, 0.391, -0.164, -0.631, -0.867, -0.956, -0.986, -0.996, -0.999, -1.000, -1.000, -1.000, -1.000, -0.998, -0.993, -0.978, -0.930, -0.792, -0.461, 0.079, 0.577, 0.844, 0.948, 0.984)
#let t1 = 9.717
#let t2 = 26.871
#let fig2 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.27
  let sy = 1.1
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  line((-0.2, 0), (33 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25 * sy), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((33.3 * sx, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$Omega t$])
  content((0, 1.4 * sy), anchor: "south", lab(size: 8pt, fill: c.sub)[$omega_2 \/ Omega$])
  for k in (-1, 1) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  fplot(s => -calc.tanh((s - t1) / r3), 0, 18.3, sx: sx, sy: sy, n: 120, stroke: (paint: c.blue, thickness: 1.1pt))
  fplot(s => calc.tanh((s - t2) / r3), 18.3, 31.5, sx: sx, sy: sy, n: 120, stroke: (paint: c.orange, thickness: 1.1pt, dash: "dashed"))
  for (i, w) in num.enumerate() {
    circle((i * sx, w * sy), radius: 0.05, fill: c.ink, stroke: none)
  }
  for (x, l) in ((t1, [$9.7$]), (t2, [$26.9$])) {
    line((x * sx, -0.07), (x * sx, 0.07), stroke: (paint: c.red, thickness: 1pt))
  }
  content((t1 * sx - 0.08, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.red)[$9.7$])
  content((t2 * sx + 0.1, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.red)[$26.9$])
  line((t1 * sx, -1.35 * sy), (t2 * sx, -1.35 * sy), stroke: (paint: c.red, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: c.red, scale: 0.35))
  line((t1 * sx, -0.15), (t1 * sx, -1.45 * sy), stroke: dot)
  line((t2 * sx, -0.15), (t2 * sx, -1.45 * sy), stroke: dot)
  content(((t1 + t2) / 2 * sx, -1.4 * sy), anchor: "north", lab(size: 8pt, fill: c.red)[$17$])
})

#solution([3], level: "hatten", title: [裏返る時刻を言い当てる], aim: [小さなずれの近似が使える段階と、式で解ける特別な運動とをつないで、近似だけでも特別な解だけでも出せない時刻を求めること。], fuda: "13-7, 13-8, 2-7", back: [第8節のオイラーの運動方程式と2つの保存量、小さなずれの調べ方、第7節の主慣性モーメントで書いた $bold(L)$ と $T$、第2巻第7節の双曲線関数])[
  #plan[
    運動は2つの段階に分かれます。ずれが小さいあいだは、オイラーの運動方程式が1次式になり、ずれは指数関数で大きくなります。ずれが大きくなると、この近似は使えません。

    そこで、保存量が0の特別な運動を先に解きます。保存量が0なら $omega_1$ と $omega_3$ が比例するので、$omega_2$ だけの方程式になります。実際の保存量は $delta^2$ くらいの小さな値なので、裏返るときの動きは、この特別な運動とほとんど同じです。どちらの式も使える時間帯で2つの $omega_1$ を等しいとおくと、時刻が決まります。
  ]
  #solve[
    トルクが0のとき、$I_1 : I_2 : I_3 = 1 : 2 : 3$ のオイラーの運動方程式は、$I_0$ で割って整理すると次の形です。
    $ dot(omega)_1 = -omega_2 omega_3, quad dot(omega)_2 = omega_3 omega_1, quad dot(omega)_3 = -1 / 3 omega_1 omega_2 $

    #strong[(1)]　#strong[保存量]。トルクがないので、$abs(bold(L))^2$ と運動エネルギー $T$ は、どちらも一定です。主慣性モーメントで書くと、次の式です。
    $ abs(bold(L))^2 = I_0^2 (omega_1^2 + 4 omega_2^2 + 9 omega_3^2), quad 2 T = I_0 (omega_1^2 + 2 omega_2^2 + 3 omega_3^2) $
    $omega_2^2$ の係数をそろえて消すために、2つめに $I_2 = 2 I_0$ をかけて、1つめから引きます。
    $ abs(bold(L))^2 - 2 I_2 T = I_0^2 (3 omega_3^2 - omega_1^2) $
    右辺のかっこの中を $W = 3 omega_3^2 - omega_1^2$ と書きます。$W$ は一定です。

    #strong[小さなずれ]。$omega_1$ と $omega_3$ が小さいあいだは、$dot(omega)_2 = omega_3 omega_1$ は小さな量どうしの積なので、$omega_2$ は $Omega$ のままとみなせます。残りの2つの式は、次の1次式です。
    $ dot(omega)_1 = -Omega omega_3, quad dot(omega)_3 = -1 / 3 Omega omega_1 $
    1つめをもう1回微分して2つめを入れると、$dot.double(omega)_1 = (Omega^2 \/ 3) omega_1$ です。解は $upright(e)^(lambda t)$ と $upright(e)^(-lambda t)$ で、$lambda = Omega \/ sqrt(3)$ です。

    1つめの式から、$omega_3 = -dot(omega)_1 \/ Omega$ です。$upright(e)^(lambda t)$ に比例する部分では、微分すると $lambda$ がかかるので $omega_3 = -omega_1 \/ sqrt(3)$、つまり $omega_1 = -sqrt(3) omega_3$ です。$upright(e)^(-lambda t)$ に比例する部分では、符号が逆になって $omega_1 = sqrt(3) omega_3$ です。そこで、定数 $P$、$N$ を使って次のように書けます。
    $ omega_1 = sqrt(3) (-P upright(e)^(lambda t) + N upright(e)^(-lambda t)), quad omega_3 = P upright(e)^(lambda t) + N upright(e)^(-lambda t) $

    時刻0で $omega_1 = omega_3 = delta Omega$ なので、$N - P = delta Omega \/ sqrt(3)$、$N + P = delta Omega$ です。2つの式を引いたり足したりして、$P$ と $N$ が決まります。
    $ P = (delta Omega) / 2 (1 - 1 / sqrt(3)) = ((sqrt(3) - 1) delta Omega) / (2 sqrt(3)), quad N = ((sqrt(3) + 1) delta Omega) / (2 sqrt(3)) $
    これを入れると、求める式は次のとおりです。
    $ omega_1 &= (delta Omega) / 2 [-(sqrt(3) - 1) upright(e)^(lambda t) + (sqrt(3) + 1) upright(e)^(-lambda t)] \
      omega_3 &= (delta Omega) / (2 sqrt(3)) [(sqrt(3) - 1) upright(e)^(lambda t) + (sqrt(3) + 1) upright(e)^(-lambda t)] $

    #kotae[保存量は $abs(bold(L))^2 - 2 I_2 T = I_0^2 (3 omega_3^2 - omega_1^2)$。\ $omega_1$、$omega_3$ は上の2つの式（$lambda = Omega \/ sqrt(3)$）で、大きくなる部分では $omega_1$ は $omega_3$ の $-sqrt(3)$ 倍。]

    #strong[(2)]　$W = 0$ なら、いつも $omega_1^2 = 3 omega_3^2$、つまり $omega_1 = plus.minus sqrt(3) omega_3$ です。これを $dot(omega)_2 = omega_3 omega_1$ に入れると、次の式になります（複号は同じ順です）。
    $ dot(omega)_2 = plus.minus 1 / sqrt(3) omega_1^2 $
    時刻をさかのぼると $omega_2$ は $Omega$ に近づくので、その変わる速さは0に近づきます。したがって、$omega_1$ も $omega_3$ も0に近づきます。

    $omega_1^2$ は、運動エネルギーの保存から $omega_2$ で書けます。$2 T \/ I_0$ の値は、さかのぼった極限の値 $2 Omega^2$ と同じです。$3 omega_3^2 = omega_1^2$ を使うと
    $ omega_1^2 + 2 omega_2^2 + 3 omega_3^2 = 2 omega_1^2 + 2 omega_2^2 = 2 Omega^2, quad "つまり" quad omega_1^2 = Omega^2 - omega_2^2 $
    となります。左辺は0以上なので、$omega_2$ は $Omega$ をこえません。ずっと $Omega$ のままの回転は除いているので、$omega_2$ は $Omega$ から減っていくしかなく、複号はマイナスです。$omega_1 = -sqrt(3) omega_3$ で、(1) の大きくなる部分と同じ組み合わせです。これで、$omega_2$ だけの方程式ができました。
    $ dot(omega)_2 = -1 / sqrt(3) (Omega^2 - omega_2^2) $

    変数を分けて積分します。左辺は、部分分数に分けると積分できます。
    $ 1 / (Omega^2 - omega_2^2) = 1 / (2 Omega) (1 / (Omega + omega_2) + 1 / (Omega - omega_2)) $
    $omega_2 = 0$ となる時刻を $t_1$ として、そこから $t$ まで積分します。
    $ 1 / (2 Omega) ln (Omega + omega_2) / (Omega - omega_2) = -(t - t_1) / sqrt(3), quad "つまり" quad (Omega + omega_2) / (Omega - omega_2) = upright(e)^(-2 lambda (t - t_1)) $
    ここで $Omega \/ sqrt(3) = lambda$ を使いました。

    右辺を $z$ とおいて $omega_2$ について解くと、$omega_2 = -Omega (1 - z) \/ (1 + z)$ です。分子と分母に $upright(e)^(lambda (t - t_1))$ をかけると、双曲線関数になります。
    $ omega_2 = -Omega tanh lambda (t - t_1), quad omega_1^2 = Omega^2 - omega_2^2 = Omega^2 / (cosh^2 lambda (t - t_1)) $
    $omega_1$ は途中で0にならないので、ずっと正か、ずっと負です。どちらの運動もあり、$omega_3$ は $omega_1 = -sqrt(3) omega_3$ から決まります。
    $ omega_1 = plus.minus Omega / (cosh lambda (t - t_1)), quad omega_3 = -omega_1 / sqrt(3) $

    $omega_1$ が負のほうのグラフを図1に描きました。$omega_2$ は $Omega$ から $-Omega$ へ1度だけ移り、そのあとは $-Omega$ に近づいていくだけなので、もとの向きにはもどりません。

    #zu([1], fig1, [保存量 $W$ が0の運動。$omega_2$（青）は $Omega$ から $-Omega$ へ1度だけ移る。$omega_1$（橙の破線）は、裏返るときだけ大きくふれる。])

    #kotae[$omega_2 = -Omega tanh lambda (t - t_1)$、$omega_1 = plus.minus Omega \/ cosh lambda (t - t_1)$（$lambda = Omega \/ sqrt(3)$、$t_1$ は定数。グラフは図1）。\ 裏返るのは1回だけ。]

    #strong[(3)]　#strong[最初に裏返る時刻]。(1) の式は、$omega_1$ が $Omega$ よりずっと小さいあいだ使えます。はじめから時間がたつと、$upright(e)^(-lambda t)$ の部分は消えて、大きくなる部分だけが残ります。
    $ omega_1 approx -(sqrt(3) - 1) / 2 delta Omega upright(e)^(lambda t) $

    いっぽう、$W = 3 delta^2 Omega^2 - delta^2 Omega^2 = 2 delta^2 Omega^2$ はとても小さいので、ずれが大きくなってからの運動は、(2) の $W = 0$ の運動とみなせます。その左のすそでは、$cosh lambda (t - t_1) approx upright(e)^(-lambda (t - t_1)) \/ 2$ なので、次の形です。
    $ omega_1 approx -2 Omega upright(e)^(lambda (t - t_1)) $

    $delta$ がとても小さいので、「$upright(e)^(-lambda t)$ の部分はもう消えていて、$omega_1$ はまだ $Omega$ よりずっと小さい」時間帯があります。そこでは2つの式がどちらも正しく、どちらも $upright(e)^(lambda t)$ に比例するので、係数を等しいとおきます。
    $ 2 upright(e)^(-lambda t_1) = (sqrt(3) - 1) / 2 delta, quad t_1 = 1 / lambda ln 4 / ((sqrt(3) - 1) delta) = sqrt(3) / Omega ln 4 / ((sqrt(3) - 1) delta) $

    #strong[次に裏返るまでの時間]。裏返ったあとは $omega_2 approx -Omega$ で、$omega_1$ と $omega_3$ はまた小さくなります。時刻を $s = t - t_1$ と測ります。(1) と同じ1次式で、$Omega$ を $-Omega$ に取りかえると、小さくなる部分では $omega_1 = -sqrt(3) omega_3$、大きくなる部分では $omega_1 = sqrt(3) omega_3$ です。定数 $a$、$b$ を使って書きます。
    $ omega_1 = sqrt(3) (-a upright(e)^(-lambda s) + b upright(e)^(lambda s)), quad omega_3 = a upright(e)^(-lambda s) + b upright(e)^(lambda s) $

    $a$ は、(2) の運動の右のすそ $omega_1 approx -2 Omega upright(e)^(-lambda s)$ と比べて、$a = 2 Omega \/ sqrt(3)$ です。$b$ は、(2) の運動では0ですが、ここでは $W$ が0でないので残ります。$W$ に入れると、$a^2$ と $b^2$ の項が消えて、積だけが残ります。
    $ W = 3 omega_3^2 - omega_1^2 = 3 (a upright(e)^(-lambda s) + b upright(e)^(lambda s))^2 - 3 (-a upright(e)^(-lambda s) + b upright(e)^(lambda s))^2 = 12 a b $
    $W = 2 delta^2 Omega^2$ なので、$b = delta^2 Omega^2 \/ (6 a) = sqrt(3) delta^2 Omega \/ 12$ と決まります。大きくなる部分は、次のとおりです。
    $ omega_1 approx sqrt(3) b upright(e)^(lambda s) = delta^2 / 4 Omega upright(e)^(lambda s) $

    次の裏返りは、$omega_2$ が $-Omega$ から $Omega$ へ移る、向きが逆の $W = 0$ の運動です。その左のすその大きさも $2 Omega upright(e)^(lambda (t - t_2))$ です（$t_2$ は次に裏返る時刻）。係数を等しいとおきます。
    $ delta^2 / 4 = 2 upright(e)^(-lambda (t_2 - t_1)), quad t_2 - t_1 = sqrt(3) / Omega ln 8 / delta^2 $

    #strong[数値]。$delta = 0.02$ のときの、$ln$ の中の値を計算します。
    $ 4 / ((sqrt(3) - 1) delta) = 4 / (0.732 times 0.02) approx 273, quad 8 / delta^2 = 8 / 0.0004 = 20000 $
    問題文の $ln$ の値を使うと、2つの時間は次のとおりです。
    $ t_1 approx (1.73 times 5.61) / Omega approx 9.7 / Omega, quad t_2 - t_1 approx (1.73 times 9.90) / Omega approx 17 / Omega $
    $delta$ を10分の1にすると、$t_1$ の式の $ln$ の中が10倍になります。遅くなる時間は、$sqrt(3) ln 10 \/ Omega approx 1.73 times 2.30 \/ Omega approx 4.0 \/ Omega$ です。

    1回転にかかる時間は $2 pi \/ Omega approx 6.3 \/ Omega$ なので、最初の裏返りはおよそ1回転半のあとです。ずれを10分の1に小さくして回し始めても、0.6回転ほど先へのびるだけです。

    #zu([2], fig2, [$delta = 0.02$ のときの $omega_2$。点は、オイラーの運動方程式を数値で解いた値。線は、つないで求めた2つの $tanh$（青の実線と橙の破線）。])

    #kotae[最初に裏返る時刻は $(sqrt(3) \/ Omega) ln [4 \/ ((sqrt(3) - 1) delta)]$、次に裏返るまでの時間は $(sqrt(3) \/ Omega) ln (8 \/ delta^2)$。\ $delta = 0.02$ では $9.7 \/ Omega$ と $17 \/ Omega$。$delta$ を10分の1にしても、$4.0 \/ Omega$ 遅くなるだけ。]
  ]
  #verify(
    unit: [$lambda = Omega \/ sqrt(3)$ は 1/s で、$lambda t$ は単位のない数です。$sqrt(3) \/ Omega$ は時間で、$ln$ の中の $delta$ は単位のない数なので、時刻の式は時間の単位になっています。],
    limit: [$delta -> 0$ では、最初に裏返る時刻も間隔も限りなく長くなります。ずれがまったくなければ、軸2のまわりの回転がいつまでも続くことと合います。ただし、長くなり方は $ln (1 \/ delta)$ なので、とてもゆっくりです。],
    number: [オイラーの運動方程式を数値で解くと、$delta = 0.02$ で $omega_2 = 0$ になるのは $9.71 \/ Omega$ と $26.86 \/ Omega$ です（図2の点）。つないで求めた式を丸めずに計算すると $9.72 \/ Omega$ と $26.87 \/ Omega$ で、違いは $0.01 \/ Omega$ ほどです。],
  )
  #pitfall[
    #slip([(3) で、はじめのずれがそのまま $upright(e)^(lambda t)$ で大きくなるとして、$delta = 2 upright(e)^(-lambda t_1)$ とおく], [はじめのずれには、小さくなっていく部分も混ざっています。大きくなる部分は、$omega_1$ のはじめの値の $(sqrt(3) - 1) \/ 2 approx 0.37$ 倍しかありません。], [$delta = 0.02$ で約 $8.0 \/ Omega$ となり、2割近く早くなります。はじめは $omega_1$ と $omega_3$ が同じ符号なのに、大きくなる部分では符号が逆でなければならないことを見ると気づけます。])
    #slip([裏返る間隔を、最初の時刻の2倍の約 $19 \/ Omega$ とする], [2つの裏返りのまん中の時刻に、ずれはいちばん小さくなります。はじめの状態は、いちばん小さくなる少し手前なので、最初の裏返りまでの時間は、間隔の半分より長くなります。], [間隔の式で計算した $17 \/ Omega$ と合いません。間隔の半分の約 $8.6 \/ Omega$ と、最初の時刻 $9.7 \/ Omega$ の差は、ずれがいったん小さくなるまでの時間です。])
    #slip([裏返ると、慣性系から見ても回る向きが逆になると考える], [符号が変わるのは、物体に固定した軸の成分 $omega_2$ です。慣性系では、角運動量 $bold(L)$ の向きも大きさも変わりません。], [$bold(omega) dot bold(L) = 2 T$ はいつも同じ正の値なので、$bold(omega)$ が $bold(L)$ と逆の側を向くことはありません。裏返っているのは、物体のほうです。])
  ]
  #further[
    主慣性モーメントが一般の値なら、$lambda = Omega sqrt((I_3 - I_2)(I_2 - I_1) \/ (I_1 I_3))$ です。3つの値が近い、球に近い物体では $lambda$ が小さく、裏返るまでに何回も回ります。(2) のような、2種類の運動の境目にある運動は、第14巻第3節「相空間」で図にして調べます。
  ]
]
