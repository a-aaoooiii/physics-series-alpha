#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：境目の曲線 P/Pc = 27(x−2)/x³（x = v/b）と、T = Tc/2 の等温線 P/Pc = 4/(x−1) − 27/x²
#let fig-sp = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.74
  let sy = 0.46
  let st = (paint: c.sub, thickness: 0.5pt)
  let bd(x) = 27 * (x - 2) / (x * x * x)
  let iso(x) = 4 / (x - 1) - 27 / (x * x)
  line((0, 0), (13.4 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -7.2 * sy), (0, 2.6 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((13.4 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$v \/ b$])
  content((0, 2.6 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$P \/ P_upright(c)$])
  for x in (1, 2, 3, 6, 9, 12) {
    line((x * sx, -0.05), (x * sx, 0.05), stroke: st)
    if x != 2 { content((x * sx, -0.1), anchor: "north", lab(size: 8pt, fill: c.sub)[$#x$]) }
  }
  for y in (-6, -4, -2, 1) {
    line((-0.05, y * sy), (0.05, y * sy), stroke: st)
    content((-0.12, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[$#y$])
  }
  line((1 * sx, -7.2 * sy), (1 * sx, 2.4 * sy), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  curve(x => (x * sx, bd(x) * sy), 1.352, 13, n: 260, stroke: 1.4pt + c.red)
  curve(x => (x * sx, iso(x) * sy), 1.186, 1.5, stroke: 1.4pt + c.blue)
  curve(x => (x * sx, iso(x) * sy), 1.5, 11.196, n: 200, stroke: (paint: c.blue, thickness: 1.2pt, dash: "dashed"))
  curve(x => (x * sx, iso(x) * sy), 11.196, 13, stroke: 1.4pt + c.blue)
  circle((3 * sx, sy), radius: 0.07, fill: c.ink, stroke: none)
  content((3 * sx, sy + 0.1), anchor: "south", lab(size: 8pt)[臨界点])
  circle((1.5 * sx, -4 * sy), radius: 0.07, fill: c.blue, stroke: none)
  content((1.5 * sx + 0.16, -4 * sy - 0.06), anchor: "north-west", lab(size: 8pt, fill: c.blue)[$v = 1.5 b$、$P = -4 P_upright(c)$])
  circle((11.196 * sx, 0.177 * sy), radius: 0.07, fill: c.blue, stroke: none)
  content((11.2 * sx, 0.177 * sy + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[$v approx 11.2 b$、$P approx 0.18 P_upright(c)$])
  content((4.9 * sx, 0.72 * sy), anchor: "south-west", lab(size: 8pt, fill: c.red)[境目])
  content((3.3 * sx, -1.35 * sy), anchor: "west", lab(size: 8pt, fill: c.blue)[$T = T_upright(c) \/ 2$（破線は不安定）])
})

#solution([10], level: "hyojun", title: [液体を引っぱる：負の圧力は、どこまで], aim: [不安定になる境目を1本の曲線にまとめ、臨界点をその頂上として読むこと。圧力が負の液体の、安定なところと安定でないところを区別すること。], fuda: "33-5, 33-8", back: [第5節の安定性の条件と $G$ の最小、第8節のファン・デル・ワールスの状態方程式])[
  #plan[
    境目の条件 $(partial P \/ partial v)_T = 0$ から、温度を $v$ で表せます。それを状態方程式に入れると、温度が消えて、境目の圧力が $v$ だけの式になります。すべての温度の境目が、1本の曲線にまとまります。

    あとは、この曲線の読み取りです。0を横切るところが (2)、温度を決めて読むのが (3) です。(4) では、圧力を一定にしたので、$F$ ではなく $G$ を比べます。
  ]
  #solve[
    #strong[(1)]　温度を止めて微分すると
    $ ((partial P) / (partial v))_T = -(R T) / (v - b)^2 + (2 a) / v^3 = 0 quad "より" quad R T = (2 a (v - b)^2) / v^3 $
    です。これを状態方程式に入れます。
    $ P = (2 a (v - b)) / v^3 - a / v^2 = (2 a (v - b) - a v) / v^3 = (a (v - 2 b)) / v^3 $

    頂上を求めます。商の微分から
    $ (dif P) / (dif v) = a (v^3 - 3 v^2 (v - 2 b)) / v^6 = (2 a (3 b - v)) / v^4 $
    なので、$v < 3 b$ で増え、$v > 3 b$ で減ります。頂上は $v = 3 b$ で、そこでは $P = a \/ (27 b^2)$、$R T = 2 a (2 b)^2 \/ (27 b^3) = 8 a \/ (27 b)$ です。

    頂上が臨界点になるのは、次の理由からです。曲線にそって進むときの圧力の変化は
    $ dif P = ((partial P) / (partial v))_T dif v + ((partial P) / (partial T))_v dif T $
    です。境目では1つ目の項が0で、2つ目の係数 $R \/ (v - b)$ は正です。だから、境目の圧力と温度は、いっしょに増え、いっしょに減ります。圧力の頂上は、温度の頂上でもあります。

    頂上より高い温度では、境目がありません。等温線はどこでも右下がりで、不安定な範囲がないということです。低い温度では、頂上の左右に1つずつ境目があり、そのあいだが不安定です。頂上は、不安定な範囲が1点に縮んで消えるところ、つまり臨界点です。
    #zu([1], fig-sp, [赤が境目の曲線、青が $T = T_upright(c) \/ 2$ の等温線。縦の点線は $v = b$。])
    #kotae[$T = 2 a (v - b)^2 \/ (R v^3)$、$P = a (v - 2 b) \/ v^3$。頂上は $v = 3 b$。\ 境目の圧力と温度は同じところで最大になり、それより高い温度には不安定な範囲がない。だから臨界点。\ $T_upright(c) = 8 a \/ (27 R b)$、$P_upright(c) = a \/ (27 b^2)$。]

    #strong[(2)]　境目の圧力 $a (v - 2 b) \/ v^3$ が負になるのは、$v < 2 b$ のときです。液体の側（$v < 3 b$）では、$v$ が小さいほど、境目の温度も低くなります。だから、$v = 2 b$ での温度が分かれ目です。
    $ R T = (2 a b^2) / (8 b^3) = a / (4 b) quad "より" quad T / T_upright(c) = 1 / 4 div 8 / 27 = 27 / 32 $
    #kotae[$27 \/ 32$ 倍（約0.84倍）より低いとき。]

    #strong[(3)]　$x = v \/ b$ とおきます。(1) の温度の式を $R T = 4 a \/ (27 b)$ に等しいとおくと
    $ (2 (x - 1)^2) / x^3 = 4 / 27 quad "つまり" quad 2 x^3 - 27 (x - 1)^2 = 2 x^3 - 27 x^2 + 54 x - 27 = 0 $
    です。$x = 3 \/ 2$ を入れると $6.75 - 60.75 + 81 - 27 = 0$ なので、$2 x - 3$ で割り切れます。
    $ (2 x - 3)(x^2 - 12 x + 9) = 0 quad "より" quad x = 3 / 2, quad x = 6 plus.minus 3 sqrt(3) $
    $6 - 3 sqrt(3) approx 0.8$ は $v < b$ なので、除きます。残りの2つが境目で、$v = 1.5 b$ が液体の側、$v = (6 + 3 sqrt(3)) b approx 11.2 b$ が気体の側です。

    圧力は、(1) の式を $P_upright(c) = a \/ (27 b^2)$ で割った $P \/ P_upright(c) = 27 (x - 2) \/ x^3$ で求めます。$x = 1.5$ では $27 times (-0.5) \/ 3.375 = -4$、$x = 11.2$ では $27 times 9.2 \/ 1405 approx 0.18$ です。

    等温線は、同じように割ると $P \/ P_upright(c) = 4 \/ (x - 1) - 27 \/ x^2$ です。$v$ を $b$ の近くから大きくしていくと、圧力は急に下がって負になり、$-4 P_upright(c)$ で底を打ちます。そこから上がり、$0.18 P_upright(c)$ の山をこえて、また下がります。底と山は、どちらも赤い曲線の上にあります。
    #kotae[$v = 3 b \/ 2$ で $-4 P_upright(c)$、$v = (6 + 3 sqrt(3)) b approx 11.2 b$ で約 $+0.18 P_upright(c)$。等温線は図1の青い線。]

    #strong[(4)]　1 mol あたりの $G$ に当たる $g(v) = f(v) + P v$ を、決めた $P < 0$ と温度のもとで調べます。$(partial f \/ partial v)_T = -P$ に状態方程式を入れて、$v$ で積分すると
    $ f(v) = -R T ln (v - b) - a / v + "定数" $
    です（定数は温度だけで決まります）。

    $v$ を大きくしていくと、$-R T ln(v - b)$ は限りなく小さくなります。$P < 0$ なので、$P v$ も限りなく小さくなります。$-a \/ v$ は0に近づくだけです。だから、$g(v)$ はいくらでも低くなり、液体のときの値を、必ずどこかで下回ります。

    液体の状態は、$g$ の谷の底ですが、山をこえた先は、どこまでも下り坂です。小さなずれなら谷に戻りますが、中に大きな泡ができれば、泡はふくらみ続け、液体は切れてしまいます。
    #kotae[$P < 0$ では、$v$ を大きくすると $f + P v$ が限りなく低くなる。液体は谷の底にあるだけで、いちばん低い状態ではない。]

    #strong[(5)]　$T_upright(c) \/ 2 approx 324$~K で、境目の圧力は $-4 P_upright(c) = -8.8 times 10^7$~Pa です。これより強く引っぱると、小さなずれに対しても不安定になります。

    木の中の水は、100 m 上がるあいだに、水の重さの分だけ圧力が下がります。
    $ 1.0 times 10^5 - 1.0 times 10^3 times 9.8 times 100 = -8.8 times 10^5 "Pa" $
    負の圧力ですが、限界の100分の1です。

    大気が下から押し上げるだけなら、水は、上の圧力が0になる高さまでしか上がりません。その高さは、$1.0 times 10^5$~Pa を、1 m あたりの減り方 $9.8 times 10^3$~Pa で割った、約 10 m です。

    細い管の中で水が切れずにつながっていれば、水は、上から引っぱり上げられます。引っぱられた水は圧力が負ですが、限界にはほど遠いので、泡ができないかぎり、切れずにつながっています。
    #kotae[約 $-8.8 times 10^7$~Pa。木のいちばん上では $-8.8 times 10^5$~Pa。\ 大気に押されるだけでなく、つながった水が上から引っぱられ、負の圧力に耐えているから。]
  ]
  #verify(
    unit: [$a$ は Pa·m⁶/mol²、$b$ は m³/mol なので、$a (v - 2 b) \/ v^3$ は Pa·m⁶·m³÷m⁹ で、Pa です。],
    limit: [温度を0に近づけると、液体の側の境目は $v -> b$ で、圧力は $-a \/ b^2 = -27 P_upright(c)$ に近づきます。この式の液体が耐える、いちばん強い引っぱりです。],
    number: [(3) の圧力を、等温線の式 $4 \/ (x - 1) - 27 \/ x^2$ から直接求めます。$x = 1.5$ で $8 - 12 = -4$、$x = 11.2$ で $0.392 - 0.215 approx 0.18$ となり、境目の式の値と合います。],
  )
  #pitfall[
    #slip([「圧力が負の状態は、すべて不安定」とする], [安定かどうかは、圧力の符号でなく、傾き $(partial P \/ partial v)_T$ の符号で決まります。], [図1で、$v$ が約 $1.22 b$ から $1.5 b$ までの等温線は、圧力が負でも右下がりです。少し引きのばされると圧力がさらに下がり、もとに戻ろうとします。])
    #slip([(3) で、$x approx 0.8$ も境目に数える], [ファン・デル・ワールスの式が使えるのは、$v > b$ のときだけです。], [境目が3つになります。(1) の曲線は、頂上の左右に1つずつしか同じ温度をとらないので、多すぎると気づけます。])
  ]
  #further[
    実際の水は、このモデルの限界よりずっと弱い引っぱりで切れることが多くあります。小さな泡や、ぬれにくいごみや、管の壁のきずが、大きな泡のもとになるからです。木の中でも、水の柱はときどき切れています。
  ]
]
