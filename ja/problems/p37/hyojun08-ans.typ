#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：T = T_0 + 10 K（P = 0 の転移の温度）での f − f0（10^−24 J を単位）。a = 1.0e−22、b = 3.0e−21、b' = −2.0e−21、g = 1.0e−20
// 青：体積を固定（e = 0）。橙：圧力0で e を最小にしたもの。a m² + b m⁴ + g m⁶ を 1e−24 J で割ると 100 m² + 3000 m⁴ + 10000 m⁶、100 m² − 2000 m⁴ + 10000 m⁶
#let fig-f = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 7.6
  let sy = 0.62
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.48 * sx, 0), (0.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 4.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.5 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$m$])
  content((0, 4.6 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$f - f_0$（$10^(-24)$~J）])
  for (k, t) in ((-0.316, [$-0.32$]), (0.316, [$0.32$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  for k in (2, 4) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#k$])
  }
  let fc(m) = 100 * calc.pow(m, 2) + 3000 * calc.pow(m, 4) + 10000 * calc.pow(m, 6)
  let fp(m) = 100 * calc.pow(m, 2) - 2000 * calc.pow(m, 4) + 10000 * calc.pow(m, 6)
  curve(m => (m * sx, fc(m) * sy), -0.157, 0.157, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  curve(m => (m * sx, fp(m) * sy), -0.392, 0.392, n: 160, stroke: (paint: c.orange, thickness: 1.4pt))
  for m in (-0.3162, 0, 0.3162) { circle((m * sx, 0), radius: 0.065, fill: c.red, stroke: none) }
  content((-0.272 * sx, 3.4 * sy), anchor: "center", lab(size: 8pt, fill: c.blue)[体積を固定])
  content((0.272 * sx, 2.6 * sy), anchor: "center", lab(size: 8pt, fill: c.orange)[圧力を固定])
})

#solution([8], level: "hyojun", title: [伸び縮みできる磁石], aim: [2つの量について最小にする問題を、一方を先に消して、1つの量のランダウ理論に直すこと。転移の種類が、何を固定するかで変わるしくみを説明すること。], fuda: "37-7, 37-8, 33-7", back: [第7節のランダウ理論、第8節の4次の係数が負のときの1次転移、第33巻第7節のクラウジウス-クラペイロンの式])[
  #plan[
    $f$ は $e$ の2次式なので、$m$ を決めれば、$e$ について先に最小にできます。その $e$ を入れると、$m$ だけの式になります。$e$ が $m^2$ に比例してふくらむので、$-lambda e m^2$ の項が $m^4$ の項に化け、4次の係数を小さくします。これが負になるかどうかで、転移の種類が決まります。

    (4) は、同じ答えを、係数の変化と、とびの比の2通りで求めます。
  ]
  #solve[
    #strong[(1)]　$f$ のうち $e$ を含むのは、最後の3つの項です。$m$ を決めておいて $e$ で微分し、0とおきます。
    $ -lambda m^2 + kappa e + P v_0 = 0 quad "より" quad e = (lambda m^2 - P v_0) / kappa $
    $kappa > 0$ なので、ここが最小です。そろうほどふくらみ、圧力をかけるほど縮みます。

    最後の3つの項をまとめると $(1 \/ 2) kappa e^2 - (lambda m^2 - P v_0) e$ です。求めた $e$ を入れると、$-(lambda m^2 - P v_0)^2 \/ (2 kappa)$ になります。展開すると
    $ -(lambda m^2 - P v_0)^2 / (2 kappa) = -lambda^2 / (2 kappa) m^4 + (lambda P v_0) / kappa m^2 - (P v_0)^2 / (2 kappa) $
    です。1つ目が $m^4$ の係数に、2つ目が $m^2$ の係数に加わります。3つ目は $m$ によらないので、転移には関係しません。
    #kotae[$e = (lambda m^2 - P v_0) \/ kappa$。入れると、$m^2$ の係数に $lambda P v_0 \/ kappa$、$m^4$ の係数に $-lambda^2 \/ (2 kappa)$ が加わる。]

    #strong[(2)]　体積を固定すると $e = 0$ で、$f = f_0 + a_0 (T - T_0) m^2 + b m^4 + g m^6$ です。$b > 0$ なので、$m$ は $T_0$ で0から続けて立ち上がり、2次転移です。

    圧力を0に保つと、4次の係数は $b' = b - lambda^2 \/ (2 kappa)$ で、$lambda^2 > 2 kappa b$ なら負です。$m$ は0から $m_1$ へとび、1次転移です。

    違いは、そろうことと、ふくらむことが助け合えるかどうかです。体積が自由なら、少しそろうと磁石がふくらみ、ふくらむとさらにそろいやすくなります。この助け合いが、大きな $m$ ほど強くはたらくので、$m$ が小さい状態を通らずに、一気に大きな $m$ へ移ります。体積を固定すると、この助け合いが止まり、$m$ は少しずつ大きくなります。
    #kotae[体積を固定すると2次転移、圧力を固定すると1次転移。そろうとふくらみ、ふくらむとさらにそろいやすくなる助け合いが、体積が自由なときだけはたらくから。]

    #strong[(3)]　まず $b'$ を求めます。
    $ b' = 3.0 times 10^(-21) "J" - (2.0 times 10^(-19))^2 / (2 times 4.0 times 10^(-18)) "J" = (3.0 - 5.0) times 10^(-21) "J" = -2.0 times 10^(-21) "J" $
    負なので、1次転移です。$P = 0$ では、$a_0 (T_upright(t) - T_0) = b'^2 \/ (4 g)$ から
    $ T_upright(t) - T_0 = b'^2 / (4 a_0 g) = (2.0 times 10^(-21))^2 / (4 times 1.0 times 10^(-23) times 1.0 times 10^(-20)) "K" = 10 "K" $
    です。とぶ先は $m_1^2 = abs(b') \/ (2 g) = 0.10$ から $m_1 = sqrt(0.10) approx 0.32$ です（図1）。

    体積の割合は、$P = 0$ では $e = lambda m^2 \/ kappa$ なので、$m^2$ が0から 0.10 へとぶと
    $ Delta e = (lambda m_1^2) / kappa = (2.0 times 10^(-19) times 0.10) / (4.0 times 10^(-18)) = 5.0 times 10^(-3) $
    だけとびます。0.50% です。
    #kotae[10 K 高い。$m$ は0から約 0.32 へ、体積は 0.50% とぶ。]

    #strong[(4)]　(1) から、圧力があるときの転移の条件は $a_0 (T_upright(t) - T_0) + lambda P v_0 \/ kappa = b'^2 \/ (4 g)$ です。右辺は $P$ によらないので、両辺を $P$ で微分して、次の値になります。
    $ (dif T_upright(t)) / (dif P) = -(lambda v_0) / (kappa a_0) = -(2.0 times 10^(-19) times 2.0 times 10^(-29)) / (4.0 times 10^(-18) times 1.0 times 10^(-23)) = -1.0 times 10^(-7) "K/Pa" $

    次に、とびの比から求めます。そろった相からそろっていない相の値を引くことにすると、体積のとびは
    $ Delta v = v_0 Delta e = 2.0 times 10^(-29) times 5.0 times 10^(-3) space "m"^3 = 1.0 times 10^(-31) space "m"^3 $
    です。エントロピーは $-partial f \/ partial T$ です。谷の底では、$m$ や $e$ が少し変わっても $f$ は変わりません。そこで、$T$ を直接含む項だけを微分して、$s = s_0 - a_0 m^2$ です（$s_0 = -upright(d) f_0 \/ upright(d) T$）。エントロピーのとびは、$Delta s = -a_0 m_1^2 = -1.0 times 10^(-24)$~J/K です。
    $ (Delta v) / (Delta s) = (1.0 times 10^(-31)) / (-1.0 times 10^(-24)) "K/Pa" = -1.0 times 10^(-7) "K/Pa" $
    2つの方法の結果が一致しました。$1.0 times 10^8$~Pa（およそ1000気圧）では、$T_upright(t)$ は 10 K 下がります。圧力は、体積の大きい、そろった相を不利にするからです。
    #kotae[どちらの方法でも $-1.0 times 10^(-7)$~K/Pa。$1.0 times 10^8$~Pa で 10 K 下がる。]
  ]
  #zu([1], fig-f, [(3) の磁石の、$T_0$ より 10 K 高い温度での自由エネルギー。圧力を0に保つと（橙）、3つの谷（赤）が同じ高さに並ぶ。体積を固定すると（青の破線）、谷は $m = 0$ の1つだけ。])
  #verify(
    unit: [$lambda v_0 \/ (kappa a_0)$ は、J·m³ を J·（J/K）で割るので K·m³/J です。1 Pa = 1 J/m³ なので、K/Pa とそろっています。],
    limit: [$lambda = 0$（そろうこととふくらむことが結びつかない）なら、$b' = b > 0$ で、圧力を固定しても2次転移です。転移の温度も圧力で動きません。$kappa -> infinity$（まったく伸び縮みできない）でも同じで、体積を固定したときと一致します。],
    number: [(3) の $T_upright(t)$ で、$m = m_1$ の $f - f_0$ を直接計算します。$P = 0$、$e = 5.0 times 10^(-3)$ として、$m$ の3つの項の和は $(10 + 30 + 10) times 10^(-24)$~J、$-lambda e m^2$ は $-100 times 10^(-24)$~J、$kappa e^2 \/ 2$ は $50 times 10^(-24)$~J です。合わせて0で、$m = 0$ の谷と同じ高さです。],
  )
  #pitfall[
    #slip([(1) で、$-lambda e m^2$ に $e = lambda m^2 \/ kappa$ を入れるだけで、$kappa e^2 \/ 2$ を忘れる], [ふくらませるのに要るエネルギーが、得をした分の半分を打ち消します。], [$b' = b - lambda^2 \/ kappa$ となり、(3) で $-7.0 times 10^(-21)$~J です。$T_upright(t) - T_0$ が約 120 K、$m_1^2$ が 0.35 と大きく出ます。上の「確かめ」のように、$f$ を直接計算すると合いません。])
    #slip([(2) で、転移の種類は物質だけで決まると考える], [$b$ の値は同じでも、何を固定するかで、最小を探す範囲が変わります。], [$e = 0$ と決めた $f$ と、$e$ を自由にした $f$ を並べて書くと、4次の係数が違うことに気づけます。])
    #slip([(4) で、$Delta s$ の符号を落として $+1.0 times 10^(-7)$~K/Pa とする], [そろった相は、体積は大きく、エントロピーは小さい相です。], [(1) の $m^2$ の係数に $+lambda P v_0 \/ kappa$ が加わることと、向きが逆になります。圧力をかけると、ふくらんだ相は不利になるはずです。])
  ]
  #further[
    そろうと縮む磁石（$lambda < 0$）でも、$b'$ には $lambda^2$ で入るので、1次転移になりえます。このときは、圧力をかけると $T_upright(t)$ が上がります。ちょうど $lambda^2 = 2 kappa b$ では $b' = 0$ で、1次転移と2次転移の境目です。
  ]
]
