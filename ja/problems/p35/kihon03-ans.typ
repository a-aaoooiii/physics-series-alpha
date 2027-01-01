#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：エネルギーが E から E + δE のあいだの帯。(a) 縦軸 ẋ、(b) 縦軸 p_x。δE は大きく描いた（外側は内側の 1.25 倍）
#let band-panel(ox, h1, h2, yl, w1, w2, cap) = {
  import cetz.draw: *
  let l = 1.9
  let r = 1.25
  let st = (paint: c.sub, thickness: 0.5pt)
  for sg in (1, -1) {
    rect((ox, sg * h1), (ox + l, sg * h1 * r), fill: c.blue-l, stroke: 0.8pt + c.blue)
    rect((ox + l, sg * h2), (ox + 2 * l, sg * h2 * r), fill: c.orange-l, stroke: 0.8pt + c.orange)
  }
  line((ox - 0.2, 0), (ox + 2 * l + 0.45, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, -2.35), (ox, 2.4), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 2 * l + 0.5, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((ox, 2.45), anchor: "south", lab(size: 8pt, fill: c.sub, yl))
  content((ox + 0.5 * l, 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[ア])
  content((ox + 1.5 * l, 0.12), anchor: "south", lab(size: 8pt, fill: c.orange)[イ])
  content((ox + 0.5 * l, h1 * r + 0.08), anchor: "south", lab(size: 8pt, fill: c.blue, w1))
  content((ox + 1.5 * l, h2 * r + 0.08), anchor: "south", lab(size: 8pt, fill: c.orange, w2))
  content((ox + l, -2.5), anchor: "north", lab(size: 8.5pt, cap))
}
#let fig-k03a = cetz.canvas(length: 1cm, {
  band-panel(0, 1.5, 0.75, [$dot(x)$], [幅の比 2], [幅の比 1], [(a) 座標と速度])
  band-panel(6.6, 0.75, 1.5, [$p_x$], [幅の比 1], [幅の比 2], [(b) 座標と運動量])
})

#solution([3], level: "kihon", title: [曲がった針金：速度で数えると、まちがえる], aim: [相空間の同じ面積に同じ確率を割り当てるとき、縦軸が速度ではなく運動量でなければならない理由を、時間の割合とくらべて確かめること。], fuda: "35-2, 35-3, 14-2", back: [第2節の相空間の輪の数え方と時間の平均、第3節の区画、第14巻の運動量の決め方 $p = partial L \/ partial dot(q)$])[
  #plan[(1) は、同じ速さで動くので、道の長さの比がそのまま時間の比です。(2) と (3) では、$x$ を決めたとき、エネルギーの幅 $delta E$ が縦軸の幅にしていくらになるかを求めます。$x$ の幅はどちらも $ell$ なので、縦の幅の比が面積の比になります。]
  #solve[
    #strong[(1)]　部分アの長さは $ell$、部分イの長さは $ell \/ cos 60 degree = 2 ell$ です。速さがどこでも同じなので、いる時間は長さに比例し、割合は $1 : 2$ です。
    #kotae[部分アに $1 \/ 3$、部分イに $2 \/ 3$。]

    #strong[(2)]　針金の傾き $y'$ は、部分アで0、部分イで $tan 60 degree = sqrt(3)$ です。$b = 1 + y'^2$ とおくと、$b$ は部分アで1、部分イで4です。エネルギーは $E = m b dot(x)^2 \/ 2$ なので
    $ abs(dot(x)) = sqrt((2 E) / (m b)) $
    です。$x$ を決めたまま $dot(x)$ を $delta dot(x)$ だけ変えると、エネルギーは $delta E = m b dot(x) delta dot(x)$ だけ変わります。これを $delta dot(x)$ について解いて、上の $abs(dot(x))$ を入れると
    $ delta dot(x) = (delta E) / (m b abs(dot(x))) = (delta E) / sqrt(2 m b E) $
    です。帯の縦の幅は $1 \/ sqrt(b)$ に比例するので、部分アと部分イで $1 : 1 \/ 2$、つまり $2 : 1$ です（図2 (a)）。$dot(x) > 0$ と $dot(x) < 0$ の2本の帯で、比は同じです。$x$ の幅はどちらも $ell$ なので、面積の比も $2 : 1$ です。
    #kotae[部分アに $2 \/ 3$、部分イに $1 \/ 3$ となり、(1) と合わない（アとイが逆になる）。]

    #zu([2], fig-k03a, [エネルギーが $E$ から $E + delta E$ のあいだの帯（$delta E$ は大きく描いた）。(a) 縦軸が速度だと、部分イの帯が細い。(b) 縦軸が運動量だと、部分イの帯が太い。])

    #strong[(3)]　$p_x = m b dot(x)$ なので $dot(x) = p_x \/ (m b)$ です。これを入れると、エネルギーは $E = p_x^2 \/ (2 m b)$ です。$x$ を決めたまま $p_x$ を変えると、$delta E = p_x delta p_x \/ (m b)$ です。$abs(p_x) = sqrt(2 m b E)$ を使うと、縦の幅は
    $ delta p_x = (m b delta E) / abs(p_x) = sqrt((m b) / (2 E)) delta E $
    で、$sqrt(b)$ に比例します。部分アと部分イで $1 : 2$ です（図2 (b)）。
    #kotae[部分アに $1 \/ 3$、部分イに $2 \/ 3$ で、(1) と合う。]

    #strong[(4)]　部分アでは、道のりと $x$ の変化が同じで $dif s = upright(d) x$、運動量も $p_s = m dot(s) = m dot(x) = p_x$ なので、面積は等しくなります。

    部分イでは、$x$ が $dif x$ 進むあいだに、道のりは $dif s = 2 dif x$ 進みます。速度も $dot(s) = 2 dot(x)$ です。運動量は
    $ p_x = 4 m dot(x) = 2 m dot(s) = 2 p_s, quad "つまり" quad dif p_x = 2 dif p_s $
    です。横は半分、縦は2倍なので、$dif x dif p_x = (dif s \/ 2)(2 dif p_s) = upright(d) s dif p_s$ です。

    横の測り方を変えると、対応する運動量がちょうど逆の割合で変わり、面積は変わりません。だから、「同じ面積に同じ確率」という決め方は、座標を $x$ にとっても $s$ にとっても、同じ確率を与えます。速度では、横が半分のとき縦も半分になり、面積が場所によって違う割合で変わります。同じ針金の同じビーズなのに、座標の選び方で確率が変わってしまいます。
    #kotae[どちらの部分でも $dif x dif p_x = upright(d) s dif p_s$。運動量で数えれば、確率が座標の選び方によらないから。]
  ]
  #verify(
    unit: [$delta dot(x) = delta E \/ sqrt(2 m b E)$ の単位は、J を kg·m/s で割った m/s で、速度の単位です。$delta p_x$ は $delta E$ を速さで割った kg·m/s で、運動量の単位です。],
    limit: [部分イの角を $60 degree$ から0に近づけると、$b$ は1に近づきます。(2) も (3) も割合は半分ずつになり、違いがなくなります。まっすぐな針金なら $p = m dot(x)$ で、速度と運動量が比例するからです。],
  )
  #pitfall[
    #slip([$p_x$ を、部分イでも $m dot(x)$ とする], [$x$ に対応する運動量は $partial L \/ partial dot(x)$ です。部分イでは $x$ が1進むあいだに道のりは2進むので、係数は $4 m$ です。], [$m dot(x)$ は速度に定数をかけただけなので、(2) と同じ $2 \/ 3$ と $1 \/ 3$ になり、(1) と合いません。])
    #slip([$x$ の幅がどちらも $ell$ だから、確率は半分ずつとする], [$x$ の向きの速さが違います。部分イの $abs(dot(x))$ は、部分アの半分です。], [道の長さが2倍の部分を、同じ速さで通りぬけるのですから、時間も2倍かかります。])
  ]
  #further[平面の中を自由に動く粒子を、極座標 $(r, phi)$ で数えても同じです。方位角 $phi$ に対応する運動量は $p_phi = m r^2 dot(phi)$ で、$E$ 以下の $(p_r, p_phi)$ の領域は、面積 $2 pi m E r$ の楕円です。確率が $r dif r dif phi$（ふつうの面積）に比例し、粒子は平面のどこにも一様にいることになります。速度 $(dot(r), dot(phi))$ で数えると、面積が $1 \/ r$ に比例し、中心の近くに集まるという誤った答えになります。]
]
