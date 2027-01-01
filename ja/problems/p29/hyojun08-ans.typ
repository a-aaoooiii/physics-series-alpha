#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：S で見た筒。入口に入る瞬間（ct = 0）、途中（ct = 4.25 m）、出口に着く瞬間（ct = 8.5 m）。
// 筒は (2.4, 4.0) m、動く距離は 0.60 ct。光は (0,0) → (7.5, 4.0) m
#let fig-pass = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.95
  let st = (paint: c.sub, thickness: 0.6pt)
  line((-0.4, 0), (9.0 * s, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.3), (0, 4.6 * s), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((9.0 * s + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 4.6 * s + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let (nx, ny) = (-0.857 * 0.11, 0.5145 * 0.11)
  for (x0, col, da) in ((0, c.sub, "dashed"), (2.55, c.sub, "dotted"), (5.1, c.blue, "solid")) {
    line((x0 * s + nx, ny), ((x0 + 2.4) * s + nx, 4 * s + ny), stroke: (paint: col, thickness: 1.0pt, dash: da))
    line((x0 * s - nx, -ny), ((x0 + 2.4) * s - nx, 4 * s - ny), stroke: (paint: col, thickness: 1.0pt, dash: da))
  }
  arr((0, 0), (7.5 * s, 4 * s), color: c.orange, w: 1.4pt)
  circle((3.75 * s, 2 * s), radius: 0.075, fill: c.orange, stroke: none)
  content((2.4 * s - 0.1, 4 * s + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[入る瞬間])
  content((4.95 * s - 0.1, 4 * s + 0.12), anchor: "south", lab(size: 8pt, fill: c.sub)[途中])
  content((7.5 * s + 0.1, 4 * s + 0.12), anchor: "south", lab(size: 8pt, fill: c.blue)[出る瞬間])
  line((0, -0.45), (5.1 * s, -0.45), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((2.55 * s, -0.52), anchor: "north", lab(size: 8pt)[筒が動く距離 5.1 m])
  line((5.1 * s, -0.45), (7.5 * s, -0.45), stroke: (paint: c.ink, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.ink, scale: 0.35))
  content((6.3 * s, -0.52), anchor: "north", lab(size: 8pt)[2.4 m])
  line((7.5 * s, 0), (7.5 * s, 4 * s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  content((7.5 * s + 0.1, 2 * s), anchor: "west", lab(size: 8pt)[4.0 m])
  content((1.45 * s, 0.62 * s), anchor: "north-west", lab(size: 8pt, fill: c.orange)[光])
})

#solution([8], level: "hyojun", title: [動く斜めの筒の中を進む光], aim: [物の向きは「同時に読んだ位置」で、光の向きは「速度」で決まると区別すること。2つが違う向きに変わっても、できごとの結論は変わらないことを確かめること。], fuda: "29-4, 29-7", back: [第4節の長さの縮み、第7節の速度の合成])[
  #plan[
    筒の向きは、入口と出口の位置を同じ時刻に読んで決めます。だから、長さの縮みを使います。光の向きは、光の速度の成分の比で決めます。こちらは速度の合成です。計算のしかたが違うので、変わり方も違います。

    (3) では、筒が動いていることを思い出します。動く筒の中を進むには、光の道すじが筒の向きと同じである必要はありません。どの瞬間にも、光が筒の中にいればよいのです。
  ]
  #solve[
    #strong[(1)]　S′ で、入口から出口までの差は $x'$ の向きに $5.0 times 3 \/ 5 = 3.0$~m、$y'$ の向きに $5.0 times 4 \/ 5 = 4.0$~m です。S で同じ時刻に読むと、運動の向きの差だけが $1 \/ gamma$ 倍に縮み、垂直な向きの差は変わりません。$beta = 0.60$ では $gamma = 1.25$ なので、差は $x$ の向きに $3.0 \/ 1.25 = 2.4$~m、$y$ の向きに 4.0 m です。
    $ tan theta = 4.0 / 2.4 = 5 / 3, quad theta approx 59.0 degree $
    横だけが縮んだので、筒は起き上がります。
    #kotae[$tan theta = gamma tan theta_0 = 5 \/ 3$（約 $59.0 degree$）。筒は起き上がる。]

    #strong[(2)]　S′ での光の速度は $(u'_x, u'_y) = (0.60 c, 0.80 c)$ です。速度の合成の式に入れると、分母の共通の部分は $1 + 0.60 times 0.60 = 1.36$ なので
    $ u_x = (0.60 c + 0.60 c) / 1.36 = 15 / 17 c, quad u_y = (0.80 c) / (1.25 times 1.36) = 8 / 17 c $
    です。速さの2乗は $(225 + 64) \/ 289 thin c^2 = c^2$ なので、速さは $c$ です。向きは
    $ tan alpha = u_y / u_x = 8 / 15, quad alpha approx 28.1 degree $
    です。光は、S′ での $53.1 degree$ より、進む向きの前へ大きく倒れます。
    #kotae[$(15 c \/ 17, thin 8 c \/ 17)$、速さは $c$。$tan alpha = 8 \/ 15$（約 $28.1 degree$）で、光は前へ倒れる。]

    #strong[(3)]　S で、光が入口に入った時刻を0、そのときの入口を原点とします。時刻 $t$ に、光は $(15 c t \/ 17, thin 8 c t \/ 17)$ にいて、入口は $x = 0.60 c t$ まで進んでいます。同じ時刻の入口から見た光の位置の差は、$x$ の向きに
    $ 15 / 17 c t - 3 / 5 c t = (75 - 51) / 85 c t = 24 / 85 c t $
    で、$y$ の向きに $8 c t \/ 17 = 40 c t \/ 85$ です。比をとると $40 \/ 24 = 5 \/ 3$ で、(1) の筒の傾きと同じです。つまり、どの時刻でも、光はその瞬間の筒の中心線の上にいます。だから、壁には当たりません。

    出口に着くのは、光の高さが 4.0 m になるときです。$8 c t \/ 17 = 4.0$~m から $c t = 8.5$~m で、このとき光の $x$ は $15 \/ 17 times 8.5 = 7.5$~m です。出口の $x$ も、筒が動いた $0.60 times 8.5 = 5.1$~m に、筒の横の長さ 2.4 m を足した 7.5 m で、ぴったり合います（図2）。
    #zu([2], fig-pass, [S で測った筒と光の位置。光が入る瞬間（灰色の破線）、途中（点線）、出る瞬間（青）の筒。光の道すじ（橙）は筒より寝ているが、筒も前へ動くので、光はいつも筒の中にいる。])
    #kotae[同じ時刻の入口から見た光の向きは、いつも傾き $5 \/ 3$ で、筒の向きと同じ。\ $c t = 8.5$~m に、光も出口も $(7.5, 4.0)$~m にいる（図2）。]

    #strong[(4)]　筒の向きは $tan theta = gamma tan theta_0$ です。$gamma approx 1 + beta^2 \/ 2$ には $beta$ の1次の項がないので、1次まででは $theta = theta_0$ で、筒の向きは変わりません。

    光の向きは $cos alpha = u_x \/ c$ で決まります。1次の近似 $(1 + epsilon)^(-1) approx 1 - epsilon$ を使い、$beta^2$ の項を落とすと
    $ cos alpha = (cos theta_0 + beta) / (1 + beta cos theta_0) approx (cos theta_0 + beta)(1 - beta cos theta_0) approx cos theta_0 + beta sin^2 theta_0 $
    です。$alpha = theta_0 - delta$（$delta$ は小さい角）とおくと、$cos (theta_0 - delta) approx cos theta_0 + delta sin theta_0$ です。2つの式を比べると $delta = beta sin theta_0$ で、これが $theta - alpha$ です。差は、ほとんどすべて光の向きの変化から来ます。

    望遠鏡では、S を太陽に止まった系、S′ を地球の系とみます。光は上から筒に入り、下の端へ向かいます。光が筒の中を下りるあいだに、下の端は地球と一緒に前へ動きます。筒を星の向きにぴったり向けておくと、光は後ろの壁に近づき、下の端の真ん中には届きません。そこで、上の端を地球の進む向きへ少し倒しておきます。すると、(3) と同じように、光はどの瞬間も筒の中心線の上にいて、下の端まで届きます。
    #kotae[$delta = beta sin theta_0$。光の向きの変化から来る（筒の変化は $beta^2$ の大きさ）。\ 光が下りるあいだに下の端が前へ動くので、上の端を地球の進む向きへ倒す。]
  ]
  #verify(
    unit: [$beta sin theta_0$ には単位がなく、rad の角として読めます。$15 c t \/ 17$ などは長さです。],
    limit: [$beta -> 0$ では $theta$ も $alpha$ も $theta_0$ に近づきます。$theta_0 = 90 degree$ の立った筒なら、筒は S でも立ったままで、光だけが $cos alpha = beta$ の向きに倒れます。],
    number: [光が入口から出口まで進む時間を、S′ から求めます。S′ での2つのできごとの差は $c Delta t' = 5.0$~m、$Delta x' = 3.0$~m なので、$c Delta t = 1.25 times (5.0 + 0.60 times 3.0) = 8.5$~m で、(3) と一致します。],
  )
  #pitfall[
    #slip([(1) で、$tan theta = tan theta_0 \/ gamma$ とする], [縮むのは $x$ の向きで、$tan theta$ の分母のほうです。], [S での横の長さが $3.0 times 1.25 = 3.75$~m に伸びてしまいます。(3) で、出る瞬間の出口が $5.1 + 3.75 = 8.85$~m にあることになり、光のいる 7.5 m と合いません。])
    #slip([「光は筒にそって進むのだから、S でも筒と同じ $59.0 degree$ の向きに進む」とする], [筒は動いているので、光の道すじは、筒が動いた分だけ前へずれます。], [光の速度の $x$ 成分が $c cos 59.0 degree approx 0.51 c$ となり、筒の $0.60 c$ より遅くなります。光は筒に置いていかれ、後ろの壁に当たってしまいます。])
    #slip([(2) の $u_y$ で、分母の $gamma$ を忘れる], [垂直な距離は同じでも、S ではかかる時間が違います。], [$u_y = 0.80 c \/ 1.36 approx 0.59 c$ となり、速さが約 $1.06 c$ で、$c$ をこえてしまいます。])
  ]
  #further[
    同じ考えは、雨の中を走る人の傘にもあてはまります。まっすぐ落ちる雨でも、走る人は傘を前へ倒します。ただし、雨の速さは走る人の系では大きくなりますが、光の速さは $c$ のままです。この速さの違いは、$c$ に比べて $beta^2$ の大きさなので、$beta$ の1次までの向きの計算は、雨と同じになります。
  ]
]
