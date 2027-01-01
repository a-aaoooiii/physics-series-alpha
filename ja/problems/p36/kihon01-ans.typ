#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ln(n/g) と E。A（青の丸、実線）は1本の直線、B（橙の四角、破線）は折れる。横 1 eV = 24 cm、縦 1 = 0.58 cm
#let fig-k01 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 24.0
  let sy = 0.58
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-0.2, 0), (7.1, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 8 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((7.16, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$E$（eV）])
  content((0, 8 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$ln (n \/ g)$])
  for (k, t) in ((0.05, [0.05]), (0.10, [0.10]), (0.15, [0.15]), (0.20, [0.20]), (0.25, [0.25])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, -0.14), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((-0.12, -0.14), anchor: "north-east", lab(size: 8pt, fill: c.sub)[0])
  for k in (2, 4, 6) {
    line((-0.06, k * sy), (0.06, k * sy), stroke: st)
    content((-0.12, k * sy), anchor: "east", lab(size: 8pt, fill: c.sub)[#k])
  }
  let p0 = (0, calc.ln(1000) * sy)
  let p1 = (0.10 * sx, calc.ln(406 / 3) * sy)
  let pa = (0.25 * sx, calc.ln(34 / 5) * sy)
  let pb = (0.25 * sx, calc.ln(20) * sy)
  line(p0, (0.27 * sx, (calc.ln(1000) - 20 * 0.27) * sy), stroke: 1.2pt + c.blue)
  line(p1, pb, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  for p in (p0, p1) {
    rect((p.at(0) - 0.12, p.at(1) - 0.12), (p.at(0) + 0.12, p.at(1) + 0.12), fill: white, stroke: 1pt + c.orange)
  }
  for p in (p0, p1, pa) { circle(p, radius: 0.07, fill: c.blue, stroke: none) }
  rect((pb.at(0) - 0.09, pb.at(1) - 0.09), (pb.at(0) + 0.09, pb.at(1) + 0.09), fill: c.orange, stroke: none)
  content((0.045 * sx, 6.35 * sy), anchor: "west", lab(fill: c.ink)[A と B で同じ2点])
  content((0.155 * sx, 2.75 * sy), anchor: "east", lab(fill: c.blue)[A：傾き $-20$ /eV])
  content((0.175 * sx, 4.45 * sy), anchor: "west", lab(fill: c.orange)[B の後ろの2点：傾き $-12.7$ /eV])
})

#solution([1], level: "kihon", title: [いる数の比から、温度を読む], aim: [いる数を微視状態の数で割り、対数のグラフの傾きから温度を読むこと。直線に乗らないときに、温度が決まらないと判断すること。], fuda: "36-1", back: [第1節のボルツマン因子と、エネルギーの値の確率に状態数がかかること])[
  #plan[原子1つを系、まわりの原子や容器を熱浴とみます。準位にいる原子の数は「微視状態の数 $times$ ボルツマン因子」に比例するので、$g$ で割るとボルツマン因子だけが残ります。その対数は $E$ の1次式です。だから、点が直線に乗るかどうかで、1つの温度で表せるかを見分けられます。]
  #solve[
    #strong[(1)]　温度 $T$ の熱平衡では、原子が1つの微視状態にいる確率は $ee^(-E \/ (k_upright(B) T))$ に比例します。エネルギーが $E$ の準位には微視状態が $g$ 個あるので、その準位にいる原子の数は、$g$ 個分を足して
    $ n = K g thin ee^(-E \/ (k_upright(B) T)) $
    です。$K$ は、どの準位にも共通の数です。両辺を $g$ で割って、対数をとります。
    $ ln n / g = ln K - E / (k_upright(B) T) $
    右辺は $E$ の1次式です。だから、点は傾き $-1 \/ (k_upright(B) T)$ の直線に乗ります。

    気体 A の縦軸の値は、次のとおりです。
    $ ln 1000 / 1 approx 6.91, quad ln 406 / 3 approx 4.91, quad ln 34 / 5 approx 1.92 $
    となりどうしの点を結ぶ傾きは
    $ (4.91 - 6.91) / (0.10 "eV") approx -20 space "eV"^(-1), quad (1.92 - 4.91) / ((0.25 - 0.10) "eV") approx -20 space "eV"^(-1) $
    で、等しくなります。3つの点は1本の直線に乗っています（図1の青）。

    傾きから $k_upright(B) T = 1 \/ 20$~eV $= 0.050$~eV です。温度に直すには、J にしてから $k_upright(B)$ で割ります。
    $ T = (0.050 times 1.602 times 10^(-19) "J") / (1.381 times 10^(-23) "J/K") approx 5.8 times 10^2 "K" $
    #zu([1], fig-k01, [準位ごとの $ln (n \/ g)$。気体 A（青の丸）は1本の直線に乗る。気体 B（橙の四角）は、3つめの点が直線から外れる。])
    #kotae[傾きは $-20$ /eV で、$k_upright(B) T = 0.050$~eV、$T approx 5.8 times 10^2$~K。]

    #strong[(2)]　ボルツマン因子が決めるのは、「1つの微視状態にいる確率」です。ところが、準位ごとに数えた $n$ は、「エネルギーがその値である確率」に比例します。こちらには、微視状態の数 $g$ がかかっています。$g$ は準位によって違うので、割っておかないと、温度の影響と、微視状態の数の影響が混ざってしまいます。

    割らずに $ln n$ をとると、気体 A の値は $6.91$、$6.01$、$3.53$ です。傾きは、前の2点で $-9.0$ /eV、後ろの2点で $-16.5$ /eV になります。熱平衡にある気体なのに、点は折れ線に並びます。
    #kotae[$n$ には微視状態の数 $g$ がかかっているので、割ると1つの微視状態の確率になる。\ 割らないと、傾きが $-9.0$ /eV と $-16.5$ /eV になり、A も直線に乗らない。]

    #strong[(3)]　気体 B の前の2点は、A と同じです。3つめの点だけが $ln (100 \/ 5) approx 3.00$ で、A より上にあります。後ろの2点の傾きは
    $ (3.00 - 4.91) / (0.15 "eV") approx -12.7 space "eV"^(-1) $
    で、前の2点の $-20$ /eV と違います。1本の直線には乗りません（図1の橙）。

    気体 B が温度 $T$ の熱浴とつり合っていれば、(1) のとおり、3つの点は1本の直線に乗るはずです。乗らないので、気体 B は熱平衡になっていません。前の2点から温度を計算すると $5.8 times 10^2$~K、後ろの2点からは $9.1 times 10^2$~K です。どの2点を選ぶかで値が変わるので、気体 B 全体の温度と呼べる数はありません。

    $5.8 times 10^2$~K の熱平衡とくらべると、いちばん上の準位にいる原子が、3倍ほど多すぎます。放電などで、原子が上の準位へ上げられ続けている気体では、こういうことが起こります。
    #kotae[決められない。3点が1本の直線に乗らないので、熱平衡になっていない。\ 2点ずつで計算した温度は、選び方で $5.8 times 10^2$~K や $9.1 times 10^2$~K に変わる。]
  ]
  #verify(
    limit: [温度を限りなく高くすると、傾きは0に近づき、$n \/ g$ はどの準位でも等しくなります。いる数の比は $1 : 3 : 5$ で、微視状態の数の比です。どの微視状態も同じ確率になる、ということです。],
    number: [$k_upright(B) T = 0.050$~eV から数を計算し直すと、2つめは $1000 times 3 times ee^(-2) approx 406$、3つめは $1000 times 5 times ee^(-5) approx 34$ です。気体 A の表と合います。],
  )
  #pitfall[
    #slip([$ln n$ のまま描いて、「気体 B は直線に乗り、気体 A は乗らない」と答える], [$g$ で割らないと、気体 B の傾きは $-9.0$ /eV と $-9.3$ /eV で、ほとんど直線に見えます。結論が、ちょうど逆になります。], [温度がとても高い熱平衡を考えます。$n$ の比は $1 : 3 : 5$ で、$ln n$ の点は右上がりです。水平になるはずの線が右上がりになるので、割り忘れに気づけます。])
    #slip([(3) で「下の2つの準位は 580 K、上の2つの準位は 910 K で、温度が2つある」とする], [2点を結べば、いつでも傾きが1つ出ます。温度と呼べるのは、どの2点から計算しても同じ値になるときだけです。], [1つめと3つめの点からも計算すると、傾きは $-15.6$ /eV、温度は $7.4 times 10^2$~K です。3つめの値が出てきます。])
  ]
  #further[もし上の準位のほうで $n \/ g$ が大きければ、点は右上がりになり、式の上では第35巻第8節「2準位系と負の温度」の負の温度にあたります。このような分布を作って光を強くするのが、第55巻第8節「レーザー」です。]
]
