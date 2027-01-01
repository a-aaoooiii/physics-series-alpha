#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：同じサイクルを P-V 図と T-S 図に描く（理想気体、nR = 1、C_V = 1.5。T = 1.0 と 1.3）
#let fig-cell = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.32
  let sy = 2.0
  let TL = 1.0
  let TH = 1.5
  let r = calc.pow(TH / TL, 1.5)
  let (Va, Vb) = (1.0, 1.9)
  let (Vd, Vc) = (Va * r, Vb * r)
  let Q(v, p) = ((v - 0.5) * sx, (p - 0.1) * sy)
  let st = (paint: c.sub, thickness: 0.5pt)
  line(Q(0.5, 0.1), Q(4.3, 0.1), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line(Q(0.5, 0.1), Q(0.5, 1.8), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content(Q(4.34, 0.1), anchor: "west", lab(size: 8.5pt)[$V$])
  content(Q(0.5, 1.83), anchor: "south", lab(size: 8.5pt)[$P$])
  let iso(T) = v => Q(v, T / v)
  let ad(V0, T0) = v => Q(v, T0 * calc.pow(V0 / v, 2 / 3) / v)
  // 四辺形の中
  let pts = ()
  for i in range(21) { pts.push(iso(TH)(Va + (Vb - Va) * i / 20)) }
  for i in range(21) { pts.push(ad(Vb, TH)(Vb + (Vc - Vb) * i / 20)) }
  for i in range(21) { pts.push(iso(TL)(Vc + (Vd - Vc) * i / 20)) }
  for i in range(21) { pts.push(ad(Va, TH)(Vd + (Va - Vd) * i / 20)) }
  line(..pts, close: true, fill: c.orange-l, stroke: none)
  // 線の全体（細い）
  curve(iso(TH), 0.88, 3.0, stroke: 0.6pt + c.red)
  curve(iso(TL), 0.95, 4.0, stroke: 0.6pt + c.blue)
  curve(ad(Va, TH), 0.92, 2.45, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  curve(ad(Vb, TH), 1.5, 4.0, stroke: (paint: c.ink, thickness: 0.6pt, dash: "dashed"))
  // 四辺形のふち（矢印つき）
  let seg(f, a, b, col) = {
    curve(f, a, b, stroke: 1.4pt + col)
    let m = (a + b) / 2
    line(f(m), f(m + (b - a) * 0.08), stroke: 1.4pt + col, mark: (end: "stealth", fill: col, scale: 0.6))
  }
  seg(iso(TH), Va, Vb, c.red)
  seg(ad(Vb, TH), Vb, Vc, c.ink)
  seg(iso(TL), Vc, Vd, c.blue)
  seg(ad(Va, TH), Vd, Va, c.ink)
  content((Q(3.0, TH / 3.0).at(0) + 0.08, Q(3.0, TH / 3.0).at(1) + 0.02), anchor: "west", lab(size: 8pt, fill: c.red)[$T + Delta T$])
  content((Q(0.95, 1.05).at(0) - 0.05, Q(0.95, 1.05).at(1)), anchor: "east", lab(size: 8pt, fill: c.blue)[$T$])
  content((Q(2.45, 0.336).at(0), Q(2.45, 0.336).at(1) - 0.05), anchor: "north", lab(size: 8pt)[$S$])
  content((Q(1.5, 1.17).at(0) + 0.08, Q(1.5, 1.17).at(1) + 0.02), anchor: "south-west", lab(size: 8pt)[$S + Delta S$])
  // T-S 図
  let o = 7.2
  line((o, 0), (o + 3.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((o, 0), (o, 3.2), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((o + 3.65, 0), anchor: "west", lab(size: 8.5pt)[$S$])
  content((o, 3.26), anchor: "south", lab(size: 8.5pt)[$T$])
  let (x1, x2, y1, y2) = (o + 0.9, o + 2.7, 1.0, 2.1)
  rect((x1, y1), (x2, y2), fill: c.orange-l, stroke: none)
  let s2(a, b, col) = {
    line(a, b, stroke: 1.4pt + col)
    let m = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
    line(m, (m.at(0) + (b.at(0) - a.at(0)) * 0.08, m.at(1) + (b.at(1) - a.at(1)) * 0.08), stroke: 1.4pt + col, mark: (end: "stealth", fill: col, scale: 0.6))
  }
  s2((x1, y2), (x2, y2), c.red)
  s2((x2, y2), (x2, y1), c.ink)
  s2((x2, y1), (x1, y1), c.blue)
  s2((x1, y1), (x1, y2), c.ink)
  for (x, t) in ((x1, [$S$]), (x2, [$S + Delta S$])) {
    line((x, y1), (x, 0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((x, -0.1), anchor: "north", lab(size: 8pt, t))
  }
  for (y, t) in ((y1, [$T$]), (y2, [$T + Delta T$])) {
    line((x1, y), (o, y), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    content((o - 0.1, y), anchor: "east", lab(size: 8pt, t))
  }
  content(((x1 + x2) / 2, (y1 + y2) / 2), lab(size: 8pt)[$Delta T Delta S$])
})

// 図2：液体と気体が共存するところの、横に長い四辺形（模式図。破線は、共存する範囲のふち）
#let fig-flat = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  line((0, 0), (8.6, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, 3.0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((8.65, 0), anchor: "west", lab(size: 8.5pt)[$V$])
  content((0, 3.05), anchor: "south", lab(size: 8.5pt)[$P$])
  let (yL, yH) = (1.15, 2.05)
  let (a, b, cc, d) = ((1.0, yH), (6.3, yH), (7.0, yL), (1.25, yL))
  line(a, b, cc, d, close: true, fill: c.orange-l, stroke: none)
  // 共存する範囲のふち
  bezier((0.84, 0.6), (1.17, 2.85), (0.91, 1.5), (0.99, 2.2), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  bezier((5.45, 2.85), (8.08, 0.75), (6.08, 2.28), (6.88, 1.38), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  let seg(p, q, col, f: 0.5) = {
    line(p, q, stroke: 1.4pt + col)
    let m = (p.at(0) + (q.at(0) - p.at(0)) * f, p.at(1) + (q.at(1) - p.at(1)) * f)
    let n = calc.sqrt(calc.pow(q.at(0) - p.at(0), 2) + calc.pow(q.at(1) - p.at(1), 2))
    line(m, (m.at(0) + (q.at(0) - p.at(0)) / n * 0.12, m.at(1) + (q.at(1) - p.at(1)) / n * 0.12), stroke: 1.4pt + col, mark: (end: "stealth", fill: col, scale: 0.6))
  }
  seg(a, b, c.red)
  seg(b, cc, c.ink)
  seg(cc, d, c.blue)
  seg(d, a, c.ink)
  content((3.1, yH + 0.1), anchor: "south", lab(size: 8pt, fill: c.red)[温度 $T + Delta T$：蒸発する])
  content((4.1, yL - 0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[温度 $T$：液体にもどる])
  content((0.92, yH - 0.08), anchor: "east", lab(size: 8pt)[液体])
  content((6.42, yH + 0.06), anchor: "south-west", lab(size: 8pt)[気体])
  // ΔP と Δv
  line((7.75, yL), (7.75, yH), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((7.85, (yL + yH) / 2 + 0.05), anchor: "west", lab(size: 8pt)[$Delta P^*$])
  line((1.0, 0.48), (6.3, 0.48), stroke: 0.6pt + c.ink, mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((3.6, 0.42), anchor: "north", lab(size: 8pt)[$Delta v$])
})

#solution([3], level: "hyojun", title: [1つの小さな四辺形から、5つの式], aim: [可逆なサイクルの仕事と熱を等しいとおくだけで、ヤコビアンが1になることを示すこと。そこから、4つの関係式と共存曲線の傾きを取り出すこと。], fuda: "33-3, 33-4, 33-7, 5-7", back: [第3節のマクスウェルの関係式、第4節のヤコビアンを使った変数変換、第7節のクラウジウス-クラペイロンの式、第5巻第7節のヤコビアンと面積の比])[
  #plan[
    1周すると内部エネルギーは元に戻るので、外にした仕事と、受け取った熱の正味が等しくなります。仕事は $P$-$V$ 図の面積、熱は $T$-$S$ 図の面積です。つまり、2つの図で面積が等しくなります。

    面積の比はヤコビアンなので、これは「ヤコビアンが1」ということです。あとは、止める変数と微分する変数の組で割るだけです。(3) では、同じ面積の関係を、等温線が水平になるところで使います。
  ]
  #solve[
    #strong[(1)]　図1のようになります。理想気体の等温線は $P = n R T \/ V$ で、断熱線は $P V^gamma$ が一定の線です。$gamma > 1$ なので、断熱線のほうが急に下がります。高い温度 $T + Delta T$ で熱を受け取ると、エントロピーが増え、気体はふくらみます。だから、どちらの図でも時計回りです。
    #zu([1], fig-cell, [同じサイクルの $P$-$V$ 図（左、理想気体）と $T$-$S$ 図（右）。赤と青が等温線、黒が断熱線（$Delta T$、$Delta S$ は大きく描いた）。])

    面積を求めます。断熱線の上では、熱は出入りしません。温度 $T + Delta T$ の線の上では、エントロピーが $Delta S$ 増えるので、熱 $(T + Delta T) Delta S$ が入ります。温度 $T$ の線の上では、エントロピーが $Delta S$ 減るので、熱 $T Delta S$ が出ます。正味で入る熱は
    $ (T + Delta T) Delta S - T Delta S = Delta T Delta S $
    です。1周すると $U$ は元に戻るので、これが、外にする仕事に等しくなります。仕事は、$P$-$V$ 図で囲んだ面積です。

    途中で、物質の性質は何も使っていません。使ったのは、可逆な変化で入る熱が $T dif S$ であることと、$U$ が状態量であることだけです。だから、どんな物質でも、図のどこでも成り立ちます。
    #kotae[2つの図は図1。1周の仕事（$P$-$V$ 図の面積）$=$ 正味の熱 $= Delta T Delta S$。物質の性質を使っていないので、どの物質でも、どこでも成り立つ。]

    #strong[(2)]　点 $(V, P)$ に、その状態の $(S, T)$ を対応させます。$P$-$V$ 図の四辺形は、$T$-$S$ 図では、横 $Delta S$、縦 $Delta T$ の長方形です。(1) から、2つの面積はどちらも $Delta T Delta S$ で、比は1です。四辺形をどれだけ小さくしても、どこにとっても同じなので、ヤコビアンの絶対値は、どの点でも1です。

    次に符号です。1周の正味の熱も、正味の仕事も正なので、サイクルは、どちらの図でも時計回りです。まわる向きが変わらないので、ヤコビアンは正です。
    $ (partial(S, T)) / (partial(V, P)) = 1 quad "より" quad (partial(T, S)) / (partial(P, V)) = 1 $
    上の組と下の組を、両方とも入れかえたので、符号は2回変わって元のままです。

    この式と連鎖の規則から、どんな変数の組 $(x, y)$ でも
    $ (partial(T, S)) / (partial(x, y)) = (partial(T, S)) / (partial(P, V)) (partial(P, V)) / (partial(x, y)) = (partial(P, V)) / (partial(x, y)) $
    です。$(x, y)$ に、左辺からも右辺からも変数を1つずつ選んで入れます。すると、両辺とも、共通の変数を止めた偏微分になります。

    - $(x, y) = (T, V)$：左辺は $(partial S \/ partial V)_T$、右辺は $(partial P \/ partial T)_V$ です。
      $ ((partial S) / (partial V))_T = ((partial P) / (partial T))_V $
    - $(x, y) = (T, P)$：左辺は $(partial S \/ partial P)_T$ です。右辺は、上の組を入れかえて $-partial(V, P) \/ partial(T, P)$ と書けます。
      $ ((partial S) / (partial P))_T = -((partial V) / (partial T))_P $
    - $(x, y) = (V, S)$：左辺は $(partial T \/ partial V)_S$ です。右辺は、下の組を入れかえて $-partial(P, V) \/ partial(S, V)$ と書けます。
      $ ((partial T) / (partial V))_S = -((partial P) / (partial S))_V $
    - $(x, y) = (P, S)$：左辺は $(partial T \/ partial P)_S$ です。右辺は、上下とも入れかえて $partial(V, P) \/ partial(S, P)$ と書けます。
      $ ((partial T) / (partial P))_S = ((partial V) / (partial S))_P $
    #kotae[面積の比が1で、まわる向きも同じなので、ヤコビアンは $+1$。\ $partial(T, S) = partial(P, V)$ を $(T, V)$、$(T, P)$、$(V, S)$、$(P, S)$ で割ると、4つの関係式が出る。]

    #strong[(3)]　図2のようになります。上の線で、1 mol が全部液体から全部気体に変わり、体積は $Delta v$ 増えます。上下の線の間隔は、圧力の差 $Delta P^*$ です。
    #zu([2], fig-flat, [液体と気体が共存するところの四辺形（模式図）。破線は、2つの相が共存する範囲のふち。])

    四辺形の両端は、断熱線で少しかたむいています。けれども、かたむきによる面積の違いは、$Delta P^*$ と、体積のわずかな変化の積なので、$Delta T$ を小さくすると、$Delta P^* Delta v$ よりずっと小さくなります。だから、面積は $Delta P^* Delta v$ とみなせます。

    エントロピーの差は、潜熱を温度で割った $Delta S = L \/ T$ です（温度 $T + Delta T$ で割っても、$Delta T$ が小さければ同じです）。(1) の面積の関係に入れると
    $ Delta P^* Delta v = Delta T dot L / T quad "より" quad (dif P^*) / (dif T) = L / (T Delta v) $
    です。クラウジウス-クラペイロンの式が出ました。

    効率は、正味の仕事を、高い温度で受け取る熱で割ったものです。
    $ (Delta T Delta S) / ((T + Delta T) Delta S) = (Delta T) / (T + Delta T) approx (Delta T) / T $
    2つの温度のあいだで回る可逆な熱機関なので、カルノーサイクルの効率と同じです。
    #kotae[$dif P^* \/ upright(d) T = L \/ (T Delta v)$。効率は $Delta T \/ (T + Delta T)$（約 $Delta T \/ T$）。]

    #strong[(4)]　どちらも、「$P$-$V$ 図の小さな四辺形の面積が $Delta T Delta S$ に等しい」という、1つのことから出ました。(3) の式は、(2) の1つ目の関係式そのものでもあります。共存しているところでは、圧力は温度だけで決まるので、$(partial P \/ partial T)_V$ は $dif P^* \/ upright(d) T$ です。温度を保って蒸発させると、エントロピーは $L \/ T$、体積は $Delta v$ だけ、比例して増えるので、$(partial S \/ partial V)_T = (L \/ T) \/ Delta v$ です。
    #kotae[どちらも「可逆な1周で、仕事の面積と熱の面積が等しい」ことの言いかえ。\ 等温線が曲がるところではマクスウェルの関係式、水平になるところではクラウジウス-クラペイロンの式になる。]
  ]
  #verify(
    unit: [$P V$ は Pa·m³ $=$ J、$T S$ も K·(J/K) $=$ J です。2つの図の面積は同じ単位なので、ヤコビアンには単位がありません。],
    limit: [温度を0に近づけると、第三法則から、2つの相のエントロピーの差 $L \/ T$ は0に近づきます。体積の差が残れば、四辺形の面積も、共存曲線の傾きも0に近づきます。],
    number: [理想気体で直接計算します。$T = P V \/ (n R)$ です。エントロピーは、定数をのぞいて $S = C_V ln P + C_P ln V$ なので
    $ (partial(T, S)) / (partial(P, V)) = V / (n R) dot C_P / V - P / (n R) dot C_V / P = (C_P - C_V) / (n R) = 1 $
    です。ヤコビアンが1であることは、マイヤーの関係式と同じ内容でした。],
  )
  #pitfall[
    #slip([変数の順序をそろえずに、$partial(T, S) = partial(V, P)$ とおく], [順序を1回入れかえるごとに、符号が変わります。横軸と縦軸の順（$S$、$T$ と $V$、$P$）を、そろえなければなりません。], [4つの式の符号が、すべて逆になります。たとえば $(partial S \/ partial V)_T = -(partial P \/ partial T)_V$ では、理想気体を温度一定でふくらませると、エントロピーが減ることになります。])
    #slip([(3) で、面積を、入る熱 $L$ と等しいとおく], [1周の仕事は、受け取った熱から、捨てた熱を引いたものです。], [$Delta P^* = L \/ Delta v$ となり、$Delta T$ を0に近づけても、$Delta P^*$ が0に近づきません。同じ温度の2本の線が重なることと合いません。])
  ]
  #further[
    面積が等しいことは、小さな四辺形をならべれば、大きな可逆サイクルでも成り立ちます。また、$partial(T, S) \/ partial(P, V) = 1$ は、解析力学の正準変換で、相空間の面積が変わらないことと同じ形です。どちらも、2つの積の差（熱力学では $T dif S - P dif V$）が、1つの関数の全微分になることから来ています。
  ]
]
