#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：γ = 120° のとき。kw を 3.0 cm とする縮尺。帆の力 kw/2 = 1.5 cm（w から 60°）、進む向きの成分 kw/4 = 0.75 cm
#let fig-force = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let pt(r, a) = (r * calc.cos(a), r * calc.sin(a))
  // 帆
  line(pt(0.95, 150deg), pt(-0.95, 150deg), stroke: (paint: c.green, thickness: 2.2pt))
  content((0.86, -0.56), anchor: "west", lab(fill: c.green)[帆])
  // e の向きの直線
  line((0, 0), pt(2.55, 120deg), stroke: (paint: c.orange, thickness: 0.6pt, dash: "dashed"))
  arr((0, 0), pt(2.55, 120deg), color: c.orange, w: 0.6pt)
  content(pt(2.62, 120deg), anchor: "south", lab(fill: c.orange)[$hat(bold(e))$])
  // 風
  arr((0, 0), (3.0, 0), color: c.blue, w: 1.2pt)
  content((3.08, 0), anchor: "west", lab(fill: c.blue)[$bold(w)$])
  // n の向き
  arr((0, 0), pt(2.45, 60deg), color: c.green, w: 0.6pt)
  content(pt(2.52, 60deg), anchor: "south", lab(fill: c.green)[$hat(bold(n))$])
  // 帆の力と、その進む向きの成分
  let F = pt(1.5, 60deg)
  arr((0, 0), F, color: c.red, w: 1.8pt)
  content((F.at(0) + 0.12, F.at(1) - 0.1), anchor: "west", lab(fill: c.red)[帆の力 $k w \/ 2$])
  let G = pt(0.75, 120deg)
  arr((0, 0), G, color: c.orange, w: 1.8pt)
  line(F, G, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((G.at(0) - 0.14, G.at(1) - 0.05), anchor: "east", lab(fill: c.orange)[進む力 $k w \/ 4$])
  // 角
  arc((0, 0), start: 0deg, stop: 60deg, radius: 0.5, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content(pt(0.82, 28deg), anchor: "center", lab(size: 8pt)[$60 degree$])
  circle((0, 0), radius: 0.05, fill: c.ink, stroke: none)
})

// 図3：左右 60° に交互に進む道
#let fig-zig = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  arr((-1.5, 2.95), (-1.5, 2.05), color: c.blue, w: 1.2pt)
  content((-1.62, 2.5), anchor: "east", lab(fill: c.blue)[風])
  let s = 0.75
  let dx = s * 1.732
  let P = ((0, 0), (dx, s), (0, 2 * s), (dx, 3 * s), (0, 4 * s))
  line((0, 0), (0, 4 * s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  for i in range(4) { arr(P.at(i), P.at(i + 1), color: c.orange, w: 1.3pt) }
  arc((0, 0), start: 30deg, stop: 90deg, radius: 0.42, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.34, 0.56), anchor: "center", lab(size: 8pt)[$60 degree$])
  circle((0, 0), radius: 0.06, fill: c.ink, stroke: none)
  circle((0, 4 * s), radius: 0.06, fill: c.ink, stroke: none)
  content((0, -0.12), anchor: "north", lab[出発点])
  content((0, 4 * s + 0.12), anchor: "south", lab[目的地])
  content((-0.12, 1.5), anchor: "east", lab(fill: c.sub)[900 m])
})

#solution([1], level: "hyojun", title: [風上へ進むヨット], aim: [単位ベクトルとの内積で「ある向きの成分」を2回続けてとり、その積をいちばん大きくする向きを決めること。], fuda: "4-1, 4-2", back: [第1節の単位ベクトル、第2節の「ある向きの成分」（内積）])[
  #plan[
    船を進めるのは、帆の力のうち $hat(bold(e))$ の向きの成分です。帆の力はもともと、風のうち $hat(bold(n))$ の向きの成分に比例するので、成分を2回とることになります。どちらも内積で書き、角で表すと、2つの $cos$ の積になります。積のままでは、どこで最大になるかが見えにくいので、三角関数の積を和に直します。(3) では、船の速さそのものではなく、その「風上へ向かう成分」を最大にします。
  ]
  #solve[
    #strong[(1)]　$bold(w)$ から $hat(bold(n))$ まで測った角を $alpha$ とします（$hat(bold(e))$ のある側を正とします）。$bold(w) dot hat(bold(n)) >= 0$ なので、$alpha$ は $-90 degree$ から $90 degree$ までの値です。$hat(bold(n))$ と $hat(bold(e))$ は単位ベクトルなので
    $ bold(w) dot hat(bold(n)) = w cos alpha, quad hat(bold(n)) dot hat(bold(e)) = cos (gamma - alpha) $
    です。船を進める力 $P$ は、帆の力の $hat(bold(e))$ の向きの成分なので、帆の力と $hat(bold(e))$ の内積をとって
    $ P = k (bold(w) dot hat(bold(n))) (hat(bold(n)) dot hat(bold(e))) = k w cos alpha cos (gamma - alpha) $
    です。ここで、加法定理から出る $2 cos A cos B = cos (A + B) + cos (A - B)$ を、$A = alpha$、$B = gamma - alpha$ として使います。$A + B = gamma$、$A - B = 2 alpha - gamma$ なので、次の形になります。
    $ P = (k w) / 2 {cos gamma + cos (2 alpha - gamma)} $

    1つ目の項は、帆の向き $alpha$ によりません。だから、2つ目の項がいちばん大きい1になる向き、$2 alpha - gamma = 0$、つまり $alpha = gamma \/ 2$ が答えです。$hat(bold(n))$ が、$bold(w)$ と $hat(bold(e))$ のちょうどまん中を向くときです。そのときの力は、半角の公式 $1 + cos gamma = 2 cos^2 (gamma \/ 2)$ を使うと、次のようになります。
    $ P = (k w) / 2 (1 + cos gamma) = k w cos^2 gamma / 2 $
    #kotae[帆に垂直な向き $hat(bold(n))$ が、$bold(w)$ と $hat(bold(e))$ のなす角を2等分する向き。力は $k w cos^2 (gamma \/ 2)$。]

    #strong[(2)]　$gamma = 120 degree$ では、$hat(bold(n))$ を $bold(w)$ から $60 degree$ の向きにとります（図2の左）。風の $hat(bold(n))$ の向きの成分は $w cos 60 degree = w \/ 2$ なので、帆は $hat(bold(n))$ の向きに、大きさ $k w \/ 2$ の力を受けます。

    この力は、風の向き $bold(w)$ ではなく、帆に垂直な $hat(bold(n))$ を向いています。$hat(bold(n))$ と $hat(bold(e))$ のなす角は $60 degree$ で、直角より小さいので、力の $hat(bold(e))$ の向きの成分は正です。その値は
    $ (k w) / 2 cos 60 degree = (k w) / 4 $
    で、(1) の式に $gamma = 120 degree$ を入れた値と一致します。帆の力の残りの部分は $hat(bold(e))$ に直交し、大きさは $(k w \/ 2) sin 60 degree approx 0.43 k w$ です。これは、船底の板が水から受ける力と打ち消し合います。前向きの $k w \/ 4$ が残って、船を風上のほうへ進めます。

    いちばんよい帆の向きでの力 $k w cos^2 (gamma \/ 2)$ は、$0 degree <= gamma < 180 degree$ では正で、$gamma = 180 degree$ でだけ0になります。
    #kotae[帆の力は $hat(bold(n))$ の向きで、$hat(bold(e))$ と $60 degree$ をなすので、前向きに $k w \/ 4$ が残る（図2）。\ 進めないのは $gamma = 180 degree$（真の風上）のときだけ。]

    #zu([2], grid(columns: (auto, auto), column-gutter: 26pt, align: horizon, fig-force, fig-zig), [左：$gamma = 120 degree$ のときの力（赤が帆の力、橙の太い矢印がその $hat(bold(e))$ の向きの成分）。右：真の風上へは、左右 $60 degree$ の向きに交互に進む。])

    #strong[(3)]　一定の速さで進むとき、$hat(bold(e))$ の向きの力はつり合っています。$P - b v = 0$ から
    $ v = P / b = (k w) / (2 b) (1 + cos gamma) $
    です。風が吹いてくる向きは $-bold(w)$ の向きなので、風上へ近づく速さ $u$ は、船の速度 $v hat(bold(e))$ の、$-bold(w)$ の向きの成分です。$hat(bold(e))$ と $bold(w)$ のなす角が $gamma$ なので
    $ u = -v cos gamma = -(k w) / (2 b) (cos gamma + cos^2 gamma) $
    です。$cos gamma$ の2次式なので、平方完成します。
    $ u = (k w) / (2 b) {1 / 4 - (cos gamma + 1 / 2)^2} $
    中かっこの中は、$cos gamma = -1 \/ 2$、つまり $gamma = 120 degree$ のときに、いちばん大きい $1 \/ 4$ になります。そのときの近づく速さは $u = k w \/ (8 b)$ です。
    #kotae[$gamma = 120 degree$（真の風上から $60 degree$ それた向き）のとき、$k w \/ (8 b)$。]

    #strong[(4)]　真の風上へは、まっすぐには進めません。そこで、風上に対して右へ $60 degree$、左へ $60 degree$ の向きに、合わせて同じ長さずつ進みます（図2の右）。横へのずれは左右で打ち消し合います。向きを変える時間は無視するので、風上へは、いつも (3) のいちばん大きい速さで近づけます。

    船の速さは $v = 2.0 times (1 \/ 4) = 0.50$~m/s、風上へ近づく速さは $u = 2.0 \/ 8 = 0.25$~m/s です。900 m 近づくには
    $ 900 / 0.25 = 3600 "s" $
    かかります（ちょうど1時間です）。このあいだに、船は海の上を $0.50 times 3600 = 1800$~m 進んでいます。

    真の風下（$gamma = 0 degree$）へは、速さ $k w \/ b = 2.0$~m/s でまっすぐ進めるので、$900 \/ 2.0 = 450$~s です。
    #kotae[左右 $60 degree$ の向きに、同じ長さずつ交互に進む。3600 s で、風下へ進むとき（450 s）の8倍。]
  ]
  #verify(
    unit: [$k (bold(w) dot hat(bold(n)))$ が力（N）なので、$k$ の単位は N を m/s で割ったものです。$b v$ も力なので、$b$ の単位も同じです。したがって $k w \/ b$ の単位は $w$ と同じ m/s で、速さになります。],
    limit: [$gamma = 0 degree$ では、$hat(bold(n))$ も $hat(bold(e))$ も風の向きにそろい、力は $k w$ です。風をまっすぐ後ろから受けるときの力そのものです。],
    number: [(4) の数値で、$gamma$ を変えて風上へ近づく速さを計算すると、$90 degree$ で0、$120 degree$ で 0.25 m/s、$135 degree$ で約 0.21 m/s、$150 degree$ で約 0.12 m/s です。たしかに $120 degree$ がいちばん大きくなっています。],
  )
  #pitfall[
    - 帆が押される向きを、風の向き $bold(w)$ だと思う誤りです。力を $k w$ で $bold(w)$ の向きとすると、進む力は $k w cos gamma$ になり、$gamma = 120 degree$ では $-k w \/ 2$ で、風上へは進めないという結論になります。模型の力は、帆に垂直な $hat(bold(n))$ の向きです。$gamma = 0 degree$ では正しい答えと同じ $k w$ になるので、気づけません。$gamma = 90 degree$ で0になってしまい、(1) の $k w \/ 2$ と合わないことで気づけます。
    - (3) で、真の風上に近い向きほど早く着くと考える誤りです。$gamma = 150 degree$ では船がとても遅くなり（約 0.13 m/s）、風上へ近づく速さは約 0.12 m/s しかありません。900 m に約 7800 s かかり、$120 degree$ の2倍をこえます。
    - (4) で、900 m を船の速さ 0.50 m/s で割って 1800 s とする誤りです。船は斜めに進むので、海の上の道のりは 1800 m あります。距離に「風上へ 900 m」を使うなら、速さも風上の向きの成分 0.25 m/s を使います。
  ]
  #further[
    船が速くなると、船に当たる風の速度は $bold(w) - v hat(bold(e))$ に変わります。$w = 10$~m/s、$k \/ b = 0.20$ としてこれを入れて計算し直すと、船の速さは、$gamma = 120 degree$ で 0.50 が 0.48 m/s に、風下では 2.0 が 1.7 m/s になります。この模型は、風上へ進むときのほうがよく合います。
  ]
]
