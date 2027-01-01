#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：(3) の c < 0 の玉のポテンシャルエネルギー（z 軸の上）。
// u = z/|z0| とおくと、U/(m g |z0|) = u²/2 + u（4|c|κ²|z0| = m g/2 から）。場の分は u²/2、重力の分は u
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.35
  let sy = 0.95
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-2.75 * sx, 0), (1.5 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.35 * sy), (0, 2.1 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.5 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, 2.1 * sy + 0.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$x = y = 0$ での $U$])
  curve(u => (u * sx, u * u / 2 * sy), -1.95, 1.2, n: 60, stroke: (paint: c.green, thickness: 0.9pt, dash: "dashed"))
  curve(u => (u * sx, u * sy), -1.3, 1.2, n: 10, stroke: (paint: c.sub, thickness: 0.9pt, dash: "dotted"))
  curve(u => (u * sx, (u * u / 2 + u) * sy), -2.6, 0.95, n: 80, stroke: (paint: c.blue, thickness: 1.4pt))
  line((-sx, 0), (-sx, -0.5 * sy), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dotted"))
  circle((-sx, -0.5 * sy), radius: 0.06, fill: c.orange, stroke: none)
  content((-sx, 0.08), anchor: "south", lab(size: 8.5pt, fill: c.orange)[$z_0$])
  content((-1.95 * sx - 0.05, 1.85 * sy), anchor: "east", lab(size: 8.5pt, fill: c.green)[場の分])
  content((-1.3 * sx - 0.02, -1.3 * sy), anchor: "east", lab(size: 8.5pt, fill: c.sub)[重力の分])
  content((0.95 * sx + 0.05, 1.45 * sy), anchor: "west", lab(size: 8.5pt, fill: c.blue)[合計 $U$])
  content((0.08, -0.06), anchor: "north-west", lab(size: 8pt, fill: c.sub)[O])
})

#solution([4], level: "hatten", title: [場の強さの山は、何もない場所には作れない], aim: [公式を組み合わせて符号の決まった式を作り、ガウスの定理で「球面の上の平均」に直して、どんな場でも成り立つ結論を引き出すこと。], fuda: "16-4, 16-7, 15-4", back: [第7節の回転の回転の公式と積の微分の公式、第4節の渦なしの場と湧き出しなしの場、第15巻第4節のガウスの定理。(3) の振動は第3巻第11節の平衡点のまわりの小さな振動])[
  #plan[
    「どんな場でも」を示すので、場の式を決めて計算することはできません。使えるのは、発散と回転が0という2つの条件だけです。この2つを、回転の回転の公式で1つにまとめると、各成分のラプラシアンが0になります。

    (2) では、平均を $rho$ で微分します。すると球面の上の「勾配の外向きの成分」の積分が現れ、ガウスの定理で (1) のラプラシアンにつながります。

    (3) の前半は、(2) と同じ議論を、合わせたポテンシャルエネルギーに使います。重力の分は、ラプラシアンをとると消えます。
  ]
  #solve[
    #strong[(1)]　#strong[成分のラプラシアン]。どんなベクトル場でも、次の公式が成り立ちます。
    $ op("rot") (op("rot") bold(E)) = nabla (op("div") bold(E)) - nabla^2 bold(E) $
    いまは $op("rot") bold(E) = bold(0)$、$op("div") bold(E) = 0$ なので、残るのは $nabla^2 bold(E) = bold(0)$ です。$nabla^2 bold(E)$ は直交座標の成分ごとのラプラシアンなので、$nabla^2 E_x = nabla^2 E_y = nabla^2 E_z = 0$ です。

    #strong[2乗のラプラシアン]。$E_x^2$ の勾配は、積の微分から $nabla (E_x^2) = 2 E_x nabla E_x$ です。その発散に、公式 $op("div") (f bold(F)) = nabla f dot bold(F) + f op("div") bold(F)$ を、$f = E_x$、$bold(F) = nabla E_x$ として使います。
    $ nabla^2 (E_x^2) = 2 op("div") (E_x nabla E_x) = 2 abs(nabla E_x)^2 + 2 E_x nabla^2 E_x = 2 abs(nabla E_x)^2 $
    最後の等号で $nabla^2 E_x = 0$ を使いました。ほかの2つの成分も同じです。3つを足すと
    $ nabla^2 abs(bold(E))^2 = 2 (abs(nabla E_x)^2 + abs(nabla E_y)^2 + abs(nabla E_z)^2) >= 0 $
    となります。右辺は2乗の和なので、負になりません。

    #kotae[$nabla^2 abs(bold(E))^2 = 2 (abs(nabla E_x)^2 + abs(nabla E_y)^2 + abs(nabla E_z)^2) >= 0$。]

    #strong[(2)]　#strong[平均を書く]。$f = abs(bold(E))^2$ とおきます。P から見た向きを、P を原点とする球座標の角 $theta$、$phi$ で表し、その向きの単位ベクトルを $hat(bold(n))$ とします。半径 $rho$ の球面の面要素は $rho^2 sin theta dif theta dif phi$ なので、面積 $4 pi rho^2$ で割った平均 $M(rho)$ では、$rho^2$ が打ち消します。
    $ M(rho) = 1 / (4 pi) integral_0^(2 pi) integral_0^pi f(bold(r)_upright(P) + rho hat(bold(n))) sin theta dif theta dif phi $

    #strong[$rho$ で微分する]。積分の範囲は $rho$ によらないので、積分記号の中で微分できます。向き $hat(bold(n))$ を決めたまま $rho$ を増やすと、$f$ は $hat(bold(n)) dot nabla f$ の割合で変わります。面要素に戻すために $rho^2$ をかけて割り、ガウスの定理を使います。
    $ (dif M) / (dif rho) = 1 / (4 pi rho^2) integral.surf nabla f dot hat(bold(n)) dif S = 1 / (4 pi rho^2) integral_"球" nabla^2 f dif V >= 0 $
    2つ目の等号で、勾配の発散 $op("div") (nabla f)$ がラプラシアンであることを、最後の不等号で (1) を使いました。微分が負にならないので、$M(rho)$ は $rho$ を大きくしても減りません。

    #strong[山がないこと]。$rho -> 0$ とすると、球面は P に縮むので、平均 $M(rho)$ は P での値 $f(upright(P))$ に近づきます。そこから $rho$ を大きくしても平均は減らないので、どの $rho$ でも $M(rho) >= f(upright(P))$ です。

    もし、P での値が、まわりのどの点での値よりも大きいとすると、小さな球面の上では、どこでも $f < f(upright(P))$ です。そのような値の平均は $f(upright(P))$ より小さくなり、$M(rho) >= f(upright(P))$ と矛盾します。したがって、そのような点はありません。

    #kotae[$dif M \/ upright(d) rho$ は、球の中の $nabla^2 abs(bold(E))^2$ の体積積分を $4 pi rho^2$ で割ったもので、0以上。\ 平均は P での値を下回らないので、P だけがまわりのどの点より強いことはない。]

    #strong[(3)]　#strong[$c > 0$ の玉]。鉛直上向きの座標を $z$ とすると、合わせたポテンシャルエネルギーは
    $ U = -c abs(bold(E))^2 + m g z $
    です。$z$ は1次式なので $nabla^2 z = 0$ で、重力の分はラプラシアンをとると消えます。(1) と $c > 0$ から、$nabla^2 U = -c nabla^2 abs(bold(E))^2 <= 0$ です。

    (2) の計算で $f$ を $U$ に替えると、不等号の向きが変わり、$U$ の球面の上の平均は、$rho$ を大きくしても増えません。だから、平均は P での値 $U(upright(P))$ 以下です。

    玉が P に安定に浮かぶなら、P のまわりのどの点でも $U > U(upright(P))$ で、小さな球面の上の平均は $U(upright(P))$ より大きいはずです。これは矛盾なので、$c > 0$ の玉は、どんな $bold(E)$ でも安定に浮かべられません。

    #strong[$c < 0$ の玉]。まず、場の条件を確かめます。$bold(E) = kappa (x, y, -2 z)$ の発散は $kappa (1 + 1 - 2) = 0$ です。どの成分も自分の座標だけの関数なので、回転に出てくる偏微分は、$partial E_y \/ partial x$ のように、すべて0です。

    $abs(bold(E))^2 = kappa^2 (x^2 + y^2 + 4 z^2)$ と $-c = abs(c)$ から、$U$ は次のようになります。$z$ については平方を完成します。
    $ U &= abs(c) kappa^2 (x^2 + y^2) + 4 abs(c) kappa^2 z^2 + m g z \
      &= abs(c) kappa^2 (x^2 + y^2) + 4 abs(c) kappa^2 (z - z_0)^2 - 4 abs(c) kappa^2 z_0^2, quad z_0 = -(m g) / (8 abs(c) kappa^2) $
    最後の項は定数で、ほかの項は0以上です。だから、$U$ は点 $(0, 0, z_0)$ で、ほかのどの点よりも小さくなります。玉は、場がいちばん弱い原点より $abs(z_0)$ だけ下に、安定に浮かびます（図1）。

    #zu([1], fig1, [$z$ 軸の上の $U$（青）。場の分（緑の破線）は原点で最小で、玉を原点へ押しもどす。重力の分（点線）が加わると、最小の位置が $z_0$ まで下がる。])

    $U$ は、つり合いの点からのずれの2乗に比例していて、ばねと同じ形です。ばね定数 $k$ のばねの $(1 \/ 2) k x^2$ と比べます。水平方向は $abs(c) kappa^2 (x^2 + y^2)$ なので $k$ にあたるのは $2 abs(c) kappa^2$、鉛直方向は $4 abs(c) kappa^2 (z - z_0)^2$ なので $8 abs(c) kappa^2$ です。角振動数は $sqrt(k \/ m)$ です。
    $ omega_"水平" = kappa sqrt((2 abs(c)) / m), quad omega_"鉛直" = kappa sqrt((8 abs(c)) / m) = 2 omega_"水平" $

    $c < 0$ の玉は、場の弱いほうへ押されます。(2) が禁じるのは強さの山で、谷は禁じていないので、このように浮かべられるのです。

    #kotae[$c > 0$：$nabla^2 U <= 0$ なので $U$ の谷ができず、安定に浮かべられない。\ $c < 0$：位置は $(0, 0, -m g \/ (8 abs(c) kappa^2))$。角振動数は水平が $kappa sqrt(2 abs(c) \/ m)$、鉛直がその2倍の $2 kappa sqrt(2 abs(c) \/ m)$。]
  ]
  #verify(
    unit: [$abs(c) kappa^2$ に長さの2乗をかけるとエネルギーになるので、$abs(c) kappa^2$ の単位は J/m² $=$ N/m です。$m g \/ (abs(c) kappa^2)$ は N ÷ (N/m) $=$ m で長さ、$abs(c) kappa^2 \/ m$ は (N/m) ÷ kg $=$ 1/s² で角振動数の2乗になります。],
    limit: [$g -> 0$ では $z_0 -> 0$ で、玉は場がいちばん弱い原点に浮かびます。一様な場では、(1) の右辺は0です。$abs(bold(E))^2$ はどこでも同じ値なので、山も谷もなく、(2) の平均もちょうど等号で成り立ちます。],
    number: [2つの答えから $kappa^2 abs(c)$ を消すと、$omega_"鉛直" = sqrt(g \/ abs(z_0))$ です。おもりをつるしたばねが、重さで $abs(z_0)$ だけ伸びてつり合うときの角振動数と同じ関係です。$abs(z_0) = 1.0$~cm なら、$sqrt(9.8 \/ 0.010) approx 31$~rad/s で、水平はその半分の約 16 rad/s です。],
  )
  #pitfall[
    #slip([(1) で $nabla^2 abs(bold(E))^2 = 0$ とする], [成分のラプラシアンは0ですが、2乗のラプラシアンには $2 abs(nabla E_x)^2$ などが残ります。], [$bold(E) = kappa (x, y, -2 z)$ で計算すると、$nabla^2 abs(bold(E))^2 = kappa^2 (2 + 2 + 8) = 12 kappa^2$ で、0でないことで気づけます。])
    #slip([(2) から、「P よりも強い点が、すぐ近くに必ずある」と結論する], [示したのは、P だけがまわりのどの点よりも強いことはない、ということです。], [一様な場では、どこでも同じ強さで、P より強い点はありません。この例を試すと気づけます。])
    #slip([(3) で、玉は原点に浮かぶとする], [原点は場の力が0の点で、重力を忘れています。], [原点での合力を求めると、下向きに $m g$ が残ることで気づけます。角振動数は、この誤りをしても同じ値になります。])
  ]
  #further[
    同じ議論を $phi$ に使うと、$nabla^2 phi = 0$ から、$phi$ の球面の上の平均は $rho$ によらず一定です。すると、山だけでなく谷も作れません。止まった電荷がつくる電場の中で、別の電荷を電気の力だけで静かに浮かべておけないのは、このためです（第18巻第6節「ラプラス方程式の解の性質」）。
  ]
]
