#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：左：P からの光が出たときの箱（破線）と、Q からの光が出たときの箱（実線）。下は写真に写る幅。
// 右：止まった箱を α = 36.9°（sinα = 0.60）だけ回したもの。写る幅は a sinα と a cosα
#let fig-photo = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.9
  let strip(ox, y) = {
    rect((ox - 0.6 * a, y), (ox, y + 0.34), fill: c.orange-l, stroke: 0.9pt + c.orange)
    rect((ox, y), (ox + 0.8 * a, y + 0.34), fill: c.blue-l, stroke: 0.9pt + c.blue)
    content((ox - 0.3 * a, y - 0.08), anchor: "north", lab(size: 8pt, fill: c.orange)[$0.60 a$])
    content((ox + 0.4 * a, y - 0.08), anchor: "north", lab(size: 8pt, fill: c.blue)[$0.80 a$])
  }
  // 左
  rect((-0.6 * a, 0), (0.2 * a, a), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  rect((0, 0), (0.8 * a, a), fill: c.blue-l, stroke: 1.0pt + c.blue)
  line((0, 0), (0.2 * a, 0), (0.2 * a, a), stroke: (paint: c.sub, thickness: 0.8pt, dash: "dashed"))
  line((0, 0), (0.8 * a, 0), stroke: 1.6pt + c.blue)
  arr((-0.6 * a, a), (-0.6 * a, -0.85), color: c.orange, w: 1.0pt, s: 0.45)
  arr((0, 0), (0, -0.85), color: c.orange, w: 1.0pt, s: 0.45)
  arr((0.8 * a, 0), (0.8 * a, -0.85), color: c.orange, w: 1.0pt, s: 0.45)
  circle((-0.6 * a, a), radius: 0.07, fill: c.orange, stroke: none)
  circle((0, 0), radius: 0.07, fill: c.orange, stroke: none)
  content((-0.6 * a - 0.1, a + 0.02), anchor: "east", lab(size: 8pt, fill: c.orange)[P])
  content((0.12, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.orange)[Q])
  line((-0.6 * a, a + 0.16), (0, a + 0.16), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((-0.3 * a, a + 0.2), anchor: "south", lab(size: 8pt)[$beta a$])
  content((0.5 * a, a + 0.1), anchor: "south", lab(size: 8pt, fill: c.blue)[$a \/ c$ あと])
  strip(0, -1.35)
  content((0.1 * a, -2.15), anchor: "north", lab(size: 8pt)[走る箱と、その写真])
  // 右
  let ox = 6.3
  let r(x, y) = (ox + (0.8 * x - 0.6 * y) * a, (0.6 * x + 0.8 * y) * a)
  line(r(0, 0), r(1, 0), r(1, 1), r(0, 1), close: true, fill: c.gray-l, stroke: 1.0pt + c.sub)
  line(r(0, 0), r(1, 0), stroke: 1.6pt + c.blue)
  line(r(0, 0), r(0, 1), stroke: 1.6pt + c.orange)
  line((ox, 0), (ox + 1.45, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  arc((ox, 0), start: 0deg, stop: calc.asin(0.6), radius: 0.75, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((ox + 0.82, 0.24), anchor: "west", lab[$alpha$])
  arr(r(0, 1), (r(0, 1).at(0), -0.85), color: c.orange, w: 1.0pt, s: 0.45)
  arr((ox, 0), (ox, -0.85), color: c.orange, w: 1.0pt, s: 0.45)
  arr(r(1, 0), (r(1, 0).at(0), -0.85), color: c.orange, w: 1.0pt, s: 0.45)
  strip(ox, -1.35)
  content((ox + 0.1 * a, -2.15), anchor: "north", lab(size: 8pt)[止まった箱を回したもの])
})

#solution([5], level: "hyojun", title: [真横から撮った、走る箱の写真], aim: [同時に届いた光と、同時に出た光を区別すること。写真の形を計算し、箱の系で見た光の向きで言い直すこと。], fuda: "29-4, 29-7", back: [第4節の長さの縮み（同時に測る）、第7節の速度の合成])[
  #plan[
    写真は「同時に届いた光」の記録です。箱の点ごとにカメラまでの道のりが違えば、同時に届く光は、違う時刻に出たものです。そこで、点ごとに「いつ出た光か」を求め、その時刻に点がどこにあったかを調べます。

    (4) では立場をかえて、箱に止まった系で考えます。箱が止まっていれば、光がいつ出たかを気にする必要がなく、光の向きだけで写り方が決まります。
  ]
  #solve[
    #strong[(1)]　手前の面の上の点は、どれもカメラまでの道のりが同じです。だから、同時に届く光は、同時に出た光です。S で同時に手前の面の両端の位置を読むと、その差は、長さの縮みで
    $ a / gamma = a sqrt(1 - 0.60^2) = 0.80 a $
    です。写真には、この幅で写ります。
    #kotae[$0.80 a$。]

    #strong[(2)]　P は Q より奥行き $a$ だけカメラから遠いので（奥行きは運動に垂直なので縮みません）、P からの光は、Q からの光より道のりが $a$ だけ長くなります。同時に届くには、$a \/ c$ だけ早く出ていなければなりません。

    P から光が出たとき、箱はまだ、Q から光が出るときの位置より後ろにいました。その距離は、箱が $a \/ c$ のあいだに進む
    $ V times a / c = beta a = 0.60 a $
    です。箱の後ろの辺は $y$ の向きにそろっているので、写真では、P は Q より $0.60 a$ だけ後ろに写ります（図2の左）。P と Q のあいだの、後ろの面の点も同じように並び、後ろの面が幅 $0.60 a$ で写ります。

    P からの光が箱にさえぎられないことも確かめます。この光は、箱の奥行き $a$ を、時間 $a \/ c$ かけて $-y$ の向きに進みます。そのあいだに箱は $+x$ の向きにどいていくので、光はいつも箱の後ろの面より後ろにいて、当たりません。

    写真は、幅 $0.60 a$ の後ろの面と、幅 $0.80 a$ の手前の面が横に並んだ形で、合わせた幅は $1.40 a$ です。高さは運動に垂直なので、$a$ のままです。
    #zu([2], fig-photo, [左：P からの光が出たときの箱（灰色の破線）と、$a \/ c$ あとに Q からの光が出たときの箱（青）。右：止まった箱を、真上から見て $alpha$ だけ左まわりに回したもの。下の帯は、写真に写る後ろの面（橙）と手前の面（青）の幅で、左右で一致する。])
    #kotae[$a \/ c$ だけ早く出た光。後ろの面が幅 $0.60 a$ で写り、手前の面と合わせて幅 $1.40 a$、高さ $a$ の形になる（図2の左）。]

    #strong[(3)]　止まった箱を、前の端がカメラから遠ざかる向きに、真上から見て左まわりに $alpha$ だけ回します。手前の面は幅 $a cos alpha$ に、後ろの面は幅 $a sin alpha$ に写ります（図2の右）。(2) と同じになるには
    $ a cos alpha = 0.80 a, quad a sin alpha = 0.60 a $
    です。$0.80^2 + 0.60^2 = 1$ なので、2つを同時に満たす角があり、$alpha approx 36.9 degree$ です。右まわりに約 $53.1 degree$ 回しても輪郭は同じになりますが、左に手前の面、右に前の面が写るので、(2) とは違います。

    面の途中の点も調べます。手前の面でも後ろの面でも、走る箱の写真では、写る位置は、辺にそった位置に比例して並びます。回した箱でも同じです。だから、両端が一致すれば途中の点もすべて一致し、2枚の写真は、形では見分けがつきません。

    ただし、色は違います。走る箱の写真に写るのは、S で運動に垂直な向きに出た光なので、横ドップラー効果で、振動数が $1 \/ gamma = 0.80$ 倍に下がっています。
    #kotae[$sin alpha = beta = 0.60$、$alpha approx 36.9 degree$。前の端がカメラから遠ざかる向きに回す。]

    #strong[(4)]　箱に止まった系では、箱は動かないので、光がいつ出たかを気にする必要がありません。写真は「その光の向きから見た、止まった箱」です。(3) から、それは、箱を左まわりに $36.9 degree$ 回して正面から見たものと同じ形です。箱を回すかわりに、見る人のほうが動くなら、後ろ寄りに $36.9 degree$ ずれたところから見ることになります。だから、この光は、まっすぐ手前ではなく、手前から $36.9 degree$ だけ後ろ寄りへ進むはずです。

    速度の合成の式で確かめます。S での光の速度は $(u_x, u_y) = (0, -c)$ です。箱に止まった系は S に対して速さ $V$ で動くので、S から箱の系へ直す式で
    $ u'_x = (0 - V) / (1 - 0) = -0.60 c, quad u'_y = (-c) / (gamma (1 - 0)) = -0.80 c $
    です。速さは $sqrt(0.60^2 + 0.80^2) thin c = c$ で、手前からの角の $sin$ は0.60、つまり $36.9 degree$ です。向きも後ろ寄りで、予想のとおりです。

    S で長さを「測る」ときは、両端の位置を#strong[同時に]読むので、$a \/ gamma = 0.80 a$ です。写真に「写る」のは、#strong[同時に届いた]光で、奥の点からは早く出た光が届きます。違う時刻の箱の位置が1枚に混ざるので、写真の幅は、S で測った長さとは別の量です。手前の面だけなら、出た時刻がそろっているので、2つは一致します。
    #kotae[手前から $36.9 degree$ 後ろ寄りへ進む。速度は $(-0.60 c, -0.80 c)$。箱を斜め後ろから見た写真だから。\ 測る長さは同じ時刻の両端、写る幅は同時に届いた光で決まり、別の量。]
  ]
  #verify(
    unit: [$V a \/ c$ は (m/s)·m を m/s で割るので m です。$beta a$ も $a cos alpha$ も長さです。],
    limit: [$beta -> 0$ で、後ろの面の幅 $beta a$ は0に、手前の面の幅は $a$ に近づき、止まった箱を正面から撮った写真に戻ります。$beta -> 1$ では $alpha -> 90 degree$ で、真横から撮ったのに、後ろの面だけが写ります。],
    number: [一般の $beta$ でも、$(a \/ gamma)^2 + (beta a)^2 = a^2 (1 - beta^2) + beta^2 a^2 = a^2$ です。だから、どの速さでも $sin alpha = beta$ となる角があり、$cos alpha$ は自動的に $1 \/ gamma$ になります。],
  )
  #pitfall[
    #slip([写真の箱は、縮んだ幅 $0.80 a$ だけに写るとする], [$0.80 a$ は、S で同時に読んだ長さです。奥の辺からの光は、手前の辺と同時に出たものではありません。], [光が出てから届くまでに箱が動くことを、使っていないことに気づけます。写真の全体は $1.40 a$ で、止まった箱の $a$ より広くなります。])
    #slip([奥からの光は遅れて出るとして、箱の前の面が写るとする], [奥の点は遠いので、同時に届くには#strong[早く]出なければなりません。], [幅は同じ $1.40 a$ になるので、(2) の幅からは気づけません。(4) で、箱の系の光が後ろ寄りへ出ることと合わなくなります。])
    #slip([箱が進む距離 $beta a$ に、長さの縮みをかけて $beta a \/ gamma = 0.48 a$ とする], [奥行き $a$ は運動に垂直なので縮みません。$V$ も $a \/ c$ も S で測った量で、そのままかけてかまいません。], [(3) で $0.48^2 + 0.80^2 approx 0.87$ となって1にならず、合う角が見つかりません。])
  ]
  #further[
    遠くを走る球でも同じことが言えます。箱の系の光の向きに回して見るだけなので、球の写真は、どんな速さでも丸いままです。S で同時に測った形はつぶれているのに、写真では丸く写るのです。
  ]
]
