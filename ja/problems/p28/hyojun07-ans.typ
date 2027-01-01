#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：受ける側から見た電場の先端（θ̂ を右、φ̂ を上に置く）
#let fig-rot = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let r = 1.15
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-1.6, 0), (1.7, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.5), (0, 1.7), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.76, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$hat(bold(theta))$])
  content((0, 1.75), anchor: "south", lab(size: 8pt, fill: c.sub)[$hat(bold(phi))$])
  circle((0, 0), radius: r, stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  arr((0, 0), (0, r), color: c.red, w: 1.4pt)
  arr((0, 0), (-r, 0), color: c.red, w: 1.4pt)
  arr((0, 0), (0, -r), color: c.red, w: 0.8pt)
  content((0.1, r + 0.06), anchor: "south-west", lab(size: 8pt, fill: c.red)[$omega t_upright(r) = 0$])
  content((-r - 0.12, 0.08), anchor: "south-east", lab(size: 8pt, fill: c.red)[$pi \/ 2$])
  content((0.12, -r - 0.02), anchor: "north-west", lab(size: 8pt, fill: c.red)[$pi$])
  arc((0, 0), start: 105deg, stop: 162deg, radius: 0.72, anchor: "origin", stroke: (paint: c.blue, thickness: 1.1pt), mark: (end: "stealth", fill: c.blue, scale: 0.5))
  circle((3.6, 0.3), radius: 0.13, stroke: (paint: c.ink, thickness: 0.8pt))
  circle((3.6, 0.3), radius: 0.035, fill: c.ink, stroke: none)
  content((3.85, 0.3), anchor: "west", lab(size: 8pt)[$hat(bold(r))$：波は手前へ進む])
})

#solution([7], level: "hyojun", title: [どの向きにも円偏光を出す、小さな巻き線], aim: [電気双極子と磁気双極子の放射場を重ね、位相のずれと振れ幅の比から偏光を決めること。時間微分の回数の違いが、位相のずれを生むことを知ること。], fuda: "28-3, 28-7, 23-3", back: [第3節の双極子放射、第7節の磁気双極子放射、第23巻第3節の円偏光])[
  #plan[
    円偏光になるには、垂直な2つの成分の振れ幅が等しく、位相が $90 degree$ ずれていればよいのでした。$E_theta$ も $E_phi$ も、同じ電流 $I$ から出ます。電流を何回微分した量が入るかを数えると、位相のずれがわかります。あとは $d$ を選んで、振れ幅をそろえます。
  ]
  #solve[
    #strong[(1)]　$dot(p) = I d$ なので、$dot.double(p) = dot(I) d$ には電流の1階微分が入ります。$m = I pi b^2$ なので、$dot.double(m) = dot.double(I) pi b^2$ には2階微分が入ります。$I = I_0 cos omega t$ から
    $ dot.double(p) = -omega I_0 d sin omega t_upright(r), quad dot.double(m) = -omega^2 I_0 pi b^2 cos omega t_upright(r) $
    です。これを電場の式に入れます。$E_phi$ では、2つのマイナスが打ち消し合います。
    $ E_theta = -(mu_0 I_0 omega d sin theta) / (4 pi r) sin omega t_upright(r), quad E_phi = (mu_0 I_0 pi b^2 omega^2 sin theta) / (4 pi r c) cos omega t_upright(r) $
    一方が $sin$、もう一方が $cos$ なので、位相は $90 degree$ ずれます。電流を1回余分に微分することが、位相を $90 degree$ 進めるからです。$b$ と $d$ は振れ幅を変えるだけで、微分の回数は変えないので、位相のずれには関係しません。
    #kotae[上の式。位相のずれは $90 degree$。$dot.double(p)$ は電流の1階微分、$dot.double(m)$ は2階微分で、$b$ と $d$ は振れ幅だけを変える。]

    #strong[(2)]　2つの振れ幅が等しくなればよいので、共通の因子 $mu_0 I_0 omega sin theta \/ (4 pi r)$ を約すと
    $ d = (pi b^2 omega) / c = (2 pi^2 b^2) / lambda $
    です（$omega \/ c = 2 pi \/ lambda$）。$sin theta$ が両方にあって約されたので、$theta$ が何度でも、同じ $d$ で振れ幅がそろいます。ただし、$z$ 軸の上では $sin theta = 0$ で、電場そのものがありません。

    数を入れると $d = 2 times 9.87 times 0.10^2 \/ 6.0 approx 0.033$~m です。半径 10 cm の輪を、3.3 cm だけずらして巻けばよく、$b$ も $d$ も波長 6.0 m よりずっと短くなっています。
    #kotae[$d = 2 pi^2 b^2 \/ lambda$。この場合は 3.3 cm。]

    #strong[(3)]　振れ幅を $E_1$ と書くと、電場は
    $ bold(E) = E_1 (-sin omega t_upright(r) thin hat(bold(theta)) + cos omega t_upright(r) thin hat(bold(phi))) $
    です。$omega t_upright(r) = 0$ では $hat(bold(phi))$ の向き、$pi \/ 2$ では $-hat(bold(theta))$ の向き、$pi$ では $-hat(bold(phi))$ の向きです。

    受ける側から見ると、波は手前へ進んできます。$hat(bold(theta)) times hat(bold(phi)) = hat(bold(r))$ なので、$hat(bold(theta))$ を右に置くと、$hat(bold(phi))$ は上です（図2）。電場は、上、左、下の順に向きを変えるので、反時計回りです。逆のねじの向きに巻くと、上向きの電流が逆回りに輪を回るので、$m$ の符号だけが変わります。$E_phi$ の符号が逆になり、電場は時計回りになります。
    #zu([2], fig-rot, [受ける側から見た電場の先端の動き。波は紙面から手前へ進んでくる。])
    #kotae[反時計回り（図2）。逆のねじの向きに巻くと、時計回り。]

    #strong[(4)]　エネルギーの流れは $E_theta^2 + E_phi^2$ に比例します。2つの成分は垂直なので、かけ合わせた項は出ません。どの向きでも2つの振れ幅が等しいので、$E_phi$ の分は $E_theta$ の分と同じ電力を運びます。合計は2倍です。

    回る電気双極子では、遠くから見えるのは、双極子の動きの、視線に垂直な部分だけです。軸の向きからは円に見えますが、軸に垂直な向きからは、横に往復する直線に見えます。つまり、2つの成分の比が $theta$ で変わります。巻き線では、2つの双極子がどちらも $z$ の向きを向いているので、電気の分も磁気の分も、同じ $sin theta$ で弱まります。比が $theta$ によらないので、偏光も変わりません。
    #kotae[2倍。電気双極子と磁気双極子が同じ軸を向き、どちらの電場も同じ $sin theta$ に比例するので、2つの比が向きによらない。]
  ]
  #verify(
    unit: [$2 pi^2 b^2 \/ lambda$ は、m² を m で割って m です。],
    limit: [$b -> 0$ では $E_phi = 0$ となり、短いアンテナの直線偏光（$hat(bold(theta))$ の向き）に戻ります。$d -> 0$ では $E_theta = 0$ で、電流の輪の直線偏光（$hat(bold(phi))$ の向き）に戻ります。],
    number: [放射抵抗でも確かめます。長さ $d$ の短いアンテナと、半径 $b$ の輪の放射抵抗は、それぞれ
    $ 789 (d / lambda)^2 = 789 times (0.0329 / 6.0)^2 approx 0.024 space Omega, quad 3.07 times 10^5 (b / lambda)^4 = (3.07 times 10^5) / 60^4 approx 0.024 space Omega $
    です。2つが等しいので、同じ電流で出す電力も等しく、合計は2倍になります。],
  )
  #pitfall[
    #slip([$dot.double(p)$ にも電流の2階微分を入れる], [電流は、$p$ をすでに1回微分した量（$dot(p) = I d$）です。$dot.double(p)$ は $dot(I) d$ です。], [2つの成分が同じ位相になり、偏光は直線になります。$dot.double(p)$ の単位が C·m/s² になっているかを見ると気づけます。])
    #slip([$E_phi$ の式のマイナスを落とす], [磁気双極子の電場は、$dot.double(m) > 0$ のとき $-hat(bold(phi))$ の向きです。], [電場の回る向きが逆になり、(3) の答えが時計回りになります。(2) と (4) の答えは変わらないので、そこでは気づけません。])
    #slip([(4) で、振れ幅が2倍だから電力は4倍だと考える], [振れ幅が2倍になるのは、同じ向きの電場が同じ位相で重なるときです。ここでは2つの電場が垂直です。], [確かめの放射抵抗の和 $0.024 + 0.024$~Ω と合いません。])
  ]
  #further[
    右ねじに巻いた線が出す波の電場は、ある場所で見ていると、進む向きに右ねじが進む向きに回ります（時刻を止めて見た電場の先端は、逆に、左ねじの形に並びます）。線を巻く向きが、電場の回る向きを決めるのです。自然の中の分子にも、このようにねじれた形のものがあり、回る向きの違う2つの円偏光に、違う応じ方をします。
  ]
]
