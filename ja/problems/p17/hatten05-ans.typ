#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：膜の小さな部分（面積 dS）を双極子とみる。R は部分から P へ向かうベクトル
#let fig1 = cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  // 曲がった2重の膜（断面）
  let f(a, r) = (r * calc.sin(a), r * calc.cos(a) - 2.6)
  curve(u => f(u * 1deg, 2.68), -38, 38, stroke: (paint: c.red, thickness: 1.3pt))
  curve(u => f(u * 1deg, 2.52), -38, 38, stroke: (paint: c.blue, thickness: 1.3pt))
  content((-1.78, -0.42), anchor: "east", lab(size: 8pt, fill: c.red)[$+sigma$])
  content((-1.62, -0.72), anchor: "east", lab(size: 8pt, fill: c.blue)[$-sigma$])
  // 小さな部分
  let (a1, a2) = (14deg, 24deg)
  line(f(a1, 2.52), f(a1, 2.68), f(19deg, 2.68), f(a2, 2.68), f(a2, 2.52), f(19deg, 2.52), close: true, fill: c.orange.lighten(55%), stroke: (paint: c.orange, thickness: 0.8pt))
  let m = f(19deg, 2.68)
  // 法線
  arr(m, (m.at(0) + 0.75 * calc.sin(19deg), m.at(1) + 0.75 * calc.cos(19deg)), color: c.green, w: 1.1pt)
  content((m.at(0) + 0.75 * calc.sin(19deg) + 0.02, m.at(1) + 0.75 * calc.cos(19deg) + 0.03), anchor: "south", lab(fill: c.green)[$hat(bold(n))$])
  content((f(17deg, 2.42).at(0) - 0.12, f(17deg, 2.42).at(1) - 0.14), anchor: "north", lab(size: 8pt, fill: c.orange)[面積 $upright(d) S$])
  // P
  let P = (3.3, 1.35)
  line(m, P, stroke: (paint: c.ink, thickness: 0.7pt), mark: (end: "stealth", fill: c.ink, scale: 0.45))
  line(f(a1, 2.68), P, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  line(f(a2, 2.68), P, stroke: (paint: c.sub, thickness: 0.4pt, dash: "dashed"))
  circle(P, radius: 0.045, fill: c.ink, stroke: none)
  content((P.at(0) + 0.08, P.at(1)), anchor: "west", lab[P])
  content((2.15, 0.52), anchor: "north-west", lab[$bold(R)$])
})

// 図2：閉じた袋の断面と、中の点 A・外の点 B から出る直線。＋ は外側（赤）、− は内側（青）
#let bag = ((0, 1.0), (1.2, 0.85), (1.75, 0.0), (1.1, -0.85), (-0.2, -0.95), (-1.5, -0.7), (-1.55, 0.5))
#let fig2 = cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  let sc(k) = bag.map(p => (p.at(0) * k, p.at(1) * k))
  hobby(..sc(1.0), close: true, stroke: (paint: c.red, thickness: 1.3pt))
  hobby(..sc(0.93), close: true, stroke: (paint: c.blue, thickness: 1.3pt))
  // 中の点 A から出る3本
  let A = (0.0, 0.3)
  for (d, l) in ((90deg, 0.6), (18deg, 1.38), (167deg, 1.52)) {
    line(A, (A.at(0) + l * calc.cos(d), A.at(1) + l * calc.sin(d)), stroke: (paint: c.blue, thickness: 0.8pt), mark: (end: "stealth", fill: c.blue, scale: 0.45))
  }
  circle(A, radius: 0.045, fill: c.ink, stroke: none)
  content((A.at(0) - 0.04, A.at(1) - 0.07), anchor: "north", lab(size: 8pt)[A])
  // 外の点 B から出て、袋を通り抜ける2本
  let B = (3.7, -0.15)
  for yy in (-0.2, -0.72) {
    line(B, (-2.5, yy), stroke: (paint: c.sub, thickness: 0.7pt, dash: "dashed"), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  }
  circle(B, radius: 0.045, fill: c.ink, stroke: none)
  content((B.at(0) + 0.08, B.at(1)), anchor: "west", lab(size: 8pt)[B])
  content((1.9, 0.0), anchor: "south-west", lab(size: 8pt, fill: c.red)[手前：$+$ の側])
  content((-1.86, -0.06), anchor: "south-east", lab(size: 8pt, fill: c.blue)[奥：$-$ の側])
})

// 図3：左 円板を横から見た図。両側の軸の上の電場（橙）と、線積分の道（緑の破線）。右 軸の上のポテンシャル φ/(τ/ε0)
#let fig3a = cetz.canvas(length: 1.15cm, {
  import cetz.draw: *
  line((0, -2.0), (0, 2.0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
  content((-0.08, 1.98), anchor: "east", lab(size: 8pt, fill: c.sub)[$z$])
  line((-1.1, 0.07), (1.1, 0.07), stroke: (paint: c.red, thickness: 1.5pt))
  line((-1.1, -0.07), (1.1, -0.07), stroke: (paint: c.blue, thickness: 1.5pt))
  content((-1.18, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.red)[$+sigma$])
  content((-1.18, -0.1), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$-sigma$])
  // 外の電場（上向き）
  for (z, l) in ((0.2, 0.55), (0.95, 0.35), (1.5, 0.2)) { arr((0, z), (0, z + l), color: c.orange, w: 1.1pt) }
  for (z, l) in ((-0.75, 0.55), (-1.3, 0.35), (-1.7, 0.2)) { arr((0, z), (0, z + l), color: c.orange, w: 1.1pt) }
  content((-0.12, 0.5), anchor: "east", lab(size: 8pt, fill: c.orange)[外の電場])
  // 道
  let gs = (paint: c.green, thickness: 1pt, dash: "dashed")
  line((0.18, 0.15), (0.18, 1.9), (2.1, 1.9), (2.1, -1.9), (0.18, -1.9), (0.18, -0.15), stroke: gs)
  line((0.18, -0.15), (0.18, 0.15), stroke: (paint: c.green, thickness: 1pt))
  line((2.1, 0.2), (2.1, -0.1), stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  line((0.18, 1.2), (0.18, 1.35), stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  line((0.18, -1.1), (0.18, -0.95), stroke: (paint: c.green, thickness: 1pt), mark: (end: "stealth", fill: c.green, scale: 0.5))
  content((2.18, 0.35), anchor: "west", lab(size: 8pt, fill: c.green)[道])
})
#let fig3b = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 0.75
  let sy = 2.6
  let st = (paint: c.sub, thickness: 0.5pt)
  line((-3.2 * sx, 0), (3.3 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.6 * sy), (0, 0.66 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.3 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, 0.66 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$phi$])
  for (k, tx) in ((-2, [$-2 a$]), (2, [$2 a$])) {
    line((k * sx, -0.06), (k * sx, 0.06), stroke: st)
    content((k * sx, if k > 0 { -0.12 } else { 0.12 }), anchor: if k > 0 { "north" } else { "south" }, lab(size: 8pt, fill: c.sub, tx))
  }
  let f(z) = if z > 0 { 0.5 * (1 - z / calc.sqrt(z * z + 1)) } else { -0.5 * (1 + z / calc.sqrt(z * z + 1)) }
  curve(z => (z * sx, f(z) * sy), 0.0001, 3, stroke: (paint: c.orange, thickness: 1.3pt))
  curve(z => (z * sx, f(z) * sy), -3, -0.0001, stroke: (paint: c.orange, thickness: 1.3pt))
  line((0, -0.5 * sy), (0, 0.5 * sy), stroke: (paint: c.blue, thickness: 1.6pt))
  content((-0.12, 0.5 * sy), anchor: "east", lab(size: 8pt)[$tau \/ (2 epsilon_0)$])
  content((0.12, -0.5 * sy), anchor: "west", lab(size: 8pt)[$-tau \/ (2 epsilon_0)$])
})

#solution([5], level: "hatten", title: [重なった2枚の膜は、形を隠す], aim: [膜を小さな双極子の集まりとみて、足し算を「見える広さ」の足し算に読みかえること。無限に広い板で0だった外の電場が、大きさのある板でどれだけ残るかを見積もること。], fuda: "17-7, 17-8, 17-10, 7-10", back: [第10節の双極子のポテンシャル、第8節のポテンシャルの重ね合わせ、第7節の電場とポテンシャルの関係、第7巻第10節の立体角])[
  #plan[
    膜を小さな部分に分けると、1つの部分には $+$ と $-$ の電荷が、わずかな間隔で向かい合っています。離れた点から見れば、これは双極子です。そこで、双極子のポテンシャルを、膜の全体で足します。

    足すときに出てくる $cos$ のかかった面積を距離の2乗で割った量は、P から見た立体角です。だから、積分をしなくても、膜がどれだけの広さに見えるかを数えれば、ポテンシャルが決まります。(2) は全体の立体角、(3) は円板の立体角を使います。
  ]
  #solve[
    #strong[(1)]　膜の、面積 $upright(d) S$ の小さな部分を考えます（図1）。ここには、$sigma dif S$ と $-sigma dif S$ の電荷が、間隔 $t$ で向かい合っています。$-$ の側から $+$ の側へ向かう単位法線ベクトルを $hat(bold(n))$ とします。双極子モーメントは、電荷 $sigma dif S$ と間隔 $t$ の積で、$sigma t hat(bold(n)) dif S = tau hat(bold(n)) dif S$ です。

    この部分から P へ向かうベクトルを $bold(R)$、その長さを $R$、向きの単位ベクトルを $hat(bold(R))$ とします。$R$ は $t$ よりずっと大きいので、双極子のポテンシャルの式が使えます。
    $ dif phi = (tau hat(bold(n)) dot hat(bold(R)) dif S) / (4 pi epsilon_0 R^2) $

    #zu([1], fig1, [2重の膜の断面。小さな部分（橙）は、$-$ の側から $+$ の側へ向かう双極子とみなせる。P からこの部分を見込む立体角が、$hat(bold(n)) dot hat(bold(R)) dif S \/ R^2$ になる。])

    $hat(bold(n)) dot hat(bold(R)) dif S$ は、この部分を、P からの視線に垂直な面にうつした影の面積です。それを $R^2$ で割った $hat(bold(n)) dot hat(bold(R)) dif S \/ R^2$ は、P からこの部分を見込む立体角 $upright(d) Omega$ です。$+$ の側が見えているときは、$hat(bold(n))$ と $hat(bold(R))$ のなす角が $90 degree$ より小さいので、符号は正です。したがって
    $ dif phi = tau / (4 pi epsilon_0) dif Omega, quad phi = (tau Omega) / (4 pi epsilon_0) $
    です。右の式は、ポテンシャルの重ね合わせで、膜の全体について足したものです。

    $-$ の側が見えているときは、$hat(bold(n)) dot hat(bold(R))$ が負になり、大きさは同じです。ポテンシャルは $-tau Omega \/ (4 pi epsilon_0)$ です。

    #kotae[$+$ の側が見えるとき $phi = tau Omega \/ (4 pi epsilon_0)$、$-$ の側が見えるとき $phi = -tau Omega \/ (4 pi epsilon_0)$。]

    #strong[(2)]　曲がった膜では、部分によって、見える側が違うことがあります。そのときは、部分ごとに (1) の符号をつけて足します。

    #strong[袋の中の点。] まず、へこみのない袋で考えます。中の点からは、どの向きを見ても、膜の内側、つまり $-$ の側が1回見えます（図2）。すべての向きを合わせた立体角は $4 pi$ なので、ポテンシャルは次の値です。
    $ phi = -tau / (4 pi epsilon_0) times 4 pi = -tau / epsilon_0 $

    袋にへこみがあると、中の点から出た直線が、膜を何度も横切ることがあります。中から外へ出るときは $-$ の側、外から中へ入るときは $+$ の側を見て、この2つは交互に起こります。最後は外へ出て終わるので、出る回数は、入る回数より1回だけ多くなります。どの向きでも、差し引きで $-$ の側が1回見えることになり、結果は変わりません。

    #zu([2], fig2, [閉じた2重の膜（外側が $+$）の断面。中の点 A からは、どの向きにも $-$ の側が見える。外の点 B から出て袋を通り抜ける直線は、手前で $+$ の側、奥で $-$ の側に当たり、2つの立体角が打ち消し合う。])

    #strong[袋の外の点。] 外の点から出た直線が袋に当たると、手前では $+$ の側を見て中へ入り、奥では $-$ の側を見て外へ出ます。入る回数と出る回数は同じなので、どの向きでも、立体角は打ち消し合います。袋に当たらない向きは、もともと何も加えません。したがって $phi = 0$ です。

    中では $phi$ がどこでも $-tau \/ epsilon_0$、外ではどこでも0です。どちらも一定なので、電場 $bold(E) = -nabla phi$ は、中でも外でも $bold(0)$ です。使ったのは「閉じている」ことだけで、袋の形は使っていません。

    電場が残るのは、2枚の膜のあいだだけです。そこでは、向かい合う2枚の平面のあいだと同じく、大きさ $sigma \/ epsilon_0$ の電場が、$+$ の側から $-$ の側へ、つまり袋の外から中へ向いています。この電場にそって間隔 $t$ だけ進むと、ポテンシャルは $sigma t \/ epsilon_0 = tau \/ epsilon_0$ 下がり、外の0と中の $-tau \/ epsilon_0$ が、きちんとつながります。

    #kotae[中は $phi = -tau \/ epsilon_0$、外は $phi = 0$ で、電場はどちらも $bold(0)$。全体の立体角だけで決まるので、形によらない。電場があるのは2枚の膜のあいだだけ。]

    #strong[(3)]　円板の中心を原点とし、軸を $z$ 軸、$+$ の側を $z > 0$ にとります。軸の上の、円板から距離 $abs(z)$ の点から円板を見込む立体角を求めます。この点を中心とし、円板の縁を通る球面を考えると、半径は $sqrt(z^2 + a^2)$ です。軸と縁のなす角を $theta_0$ とすると $cos theta_0 = abs(z) \/ sqrt(z^2 + a^2)$ で
    $ Omega = integral_0^(theta_0) 2 pi sin theta dif theta = 2 pi (1 - cos theta_0) = 2 pi (1 - abs(z) / sqrt(z^2 + a^2)) $
    です。(1) から、軸の上のポテンシャルは
    $ phi(z) = tau / (2 epsilon_0) (1 - z / sqrt(z^2 + a^2)) quad (z > 0), quad phi(z) = -tau / (2 epsilon_0) (1 + z / sqrt(z^2 + a^2)) quad (z < 0) $
    です（$z < 0$ では $abs(z) = -z$ です）。

    対称性から、軸の上の電場は $z$ 成分だけなので、$phi$ を $z$ で微分すれば求まります。使う微分は、次の1つです。
    $ dif / (dif z) z / sqrt(z^2 + a^2) = 1 / sqrt(z^2 + a^2) - z^2 / (z^2 + a^2)^(3\/2) = a^2 / (z^2 + a^2)^(3\/2) $
    $E_z = -upright(d) phi \/ upright(d) z$ は、$z > 0$ でも $z < 0$ でも、同じ式
    $ E_z = (tau a^2) / (2 epsilon_0 (z^2 + a^2)^(3\/2)) $
    になります。円板のすぐ外では、$abs(z)$ が $a$ よりずっと小さいので
    $ E_z = tau / (2 epsilon_0 a) $
    です。両側とも $z$ の正の向き、つまり $-$ の側から $+$ の側へ向かう向きです。$+$ の側では円板から離れる向き、$-$ の側では円板へ近づく向きになります。

    #zu([3], {
      set text(size: 9pt)
      grid(columns: 2, column-gutter: 10mm, row-gutter: 5pt, align: center + bottom,
        fig3a, fig3b,
        [外の電場と、線積分の道], [軸の上のポテンシャル],
      )
    }, [左：円板を横から見たところ。外の電場（橙）は、両側とも上向き。道（緑の破線。軸から少しずらして描いた）は、上へ出て、大きく回り、下からもどって円板を横切る。2枚のあいだの電場（下向き）は、すき間がせまいので描いていない。右：軸の上の $phi$。外ではどこでも右下がりで、円板を横切るところ（青）で $tau \/ epsilon_0$ だけ上がる。])

    次に、線積分を4つの部分に分けて計算します。$z > 0$ の軸にそって遠くへ行く部分では
    $ integral_0^infinity E_z dif z = tau / (2 epsilon_0) [z / sqrt(z^2 + a^2)]_0^infinity = tau / (2 epsilon_0) $
    です。遠くを大きく回る部分では、電場が距離の3乗に反比例して弱まるのに、道の長さは距離に比例して増えるだけなので、遠くをとるほど0に近づきます。$z < 0$ の軸にそってもどる部分も、同じ計算で $tau \/ (2 epsilon_0)$ です。

    最後に、円板を下から上へ横切ります。2枚のあいだの電場は、$+$ から $-$ へ、つまり下向きに大きさ $sigma \/ epsilon_0$ です（$tau \/ (2 epsilon_0 a)$ くらいのわずかなずれは、間隔 $t$ をかけるとさらに小さくなるので落とします）。進む向きと逆なので、線積分は $-sigma t \/ epsilon_0 = -tau \/ epsilon_0$ です。合計すると
    $ tau / (2 epsilon_0) + tau / (2 epsilon_0) - tau / epsilon_0 = 0 $
    です。もし外の電場がちょうど0なら、円板を横切る分だけが残り、0になりません。大きさのある板では、外に電場がなければならないのです。

    数値を求めます。2枚のあいだのポテンシャルの差は $tau \/ epsilon_0 = 100$~V です。あいだの電場と、すぐ外の電場は
    $ sigma / epsilon_0 = 100 / (1.0 times 10^(-3)) = 1.0 times 10^5 "V/m", quad tau / (2 epsilon_0 a) = 100 / (2 times 0.10) = 5.0 times 10^2 "V/m" $
    です。比は $t \/ (2 a) = 0.0050$ で、0.50% です。「平行な2枚の板の外の電場は0」は、間隔が板の半径よりずっと小さいときの、よい近似だとわかります。

    #kotae[すぐ外の電場は、両側とも大きさ $tau \/ (2 epsilon_0 a)$ で、$-$ の側から $+$ の側へ向かう向き。線積分は $tau \/ (2 epsilon_0) + tau \/ (2 epsilon_0) - tau \/ epsilon_0 = 0$（図3）。\
    数値では、外の電場は2枚のあいだの電場の 0.50%。]
  ]
  #verify(
    unit: [$tau = sigma t$ は $"C/m"$ です。$tau \/ epsilon_0$ は $("C/m") \/ ("C"^2"/(N" dot "m"^2")") = "N" dot "m/C" = "V"$、$tau \/ (epsilon_0 a)$ は V/m で、ポテンシャルと電場の単位になります（立体角の sr は、面積を長さの2乗で割ったもので、単位のない数として扱います）。],
    limit: [$a -> infinity$ では外の電場が0になり、無限に広い2枚の平面の結果に戻ります。$z$ が $a$ よりずっと大きいときは $phi approx tau a^2 \/ (4 epsilon_0 z^2)$ で、双極子モーメント $p = tau pi a^2$ の双極子の式 $p \/ (4 pi epsilon_0 z^2)$ と同じです。],
    number: [袋が半径 $R$ の球のとき、全電荷 $-Q$ の球殻と、その外の半径 $R + t$ の全電荷 $Q$ の球殻です。中のポテンシャルは $(Q \/ (4 pi epsilon_0)) (1 \/ (R + t) - 1 \/ R) approx -Q t \/ (4 pi epsilon_0 R^2)$ で、$sigma = Q \/ (4 pi R^2)$ から $-sigma t \/ epsilon_0$ です。(2) と一致します。],
  )
  #pitfall[
    #slip([(2) で、袋の中の電場が0だから、ポテンシャルも0とする], [電場が0の領域で言えるのは、ポテンシャルが一定ということだけです。], [外の0から膜を横切ると、あいだの電場 $sigma \/ epsilon_0$ にそって $tau \/ epsilon_0$ 下がるはずです。この変化が消えてしまうことで気づけます。])
    #slip([(3) で、$-$ の側の電場は、$+$ の側と逆向きだとする], [$phi$ の符号は両側で逆ですが、傾きの符号は同じです。1枚の帯電した板の、両側で逆向きの電場と混ぜています。], [逆向きにすると、行きの $tau \/ (2 epsilon_0)$ と帰りの $-tau \/ (2 epsilon_0)$ が打ち消し合い、線積分の合計が $-tau \/ epsilon_0$ になります。0でないことで気づけます。])
    #slip([(3) で、軸の上の点から円板を見込む立体角を、$pi a^2 \/ z^2$ とする], [これは、円板が小さく見える、遠くだけの近似です。], [$z -> 0$ で限りなく大きくなります。どんなに近づいても、平らな板が占めるのは向きの半分の $2 pi$ までなので、気づけます。])
  ]
  #further[
    円板を見込む立体角は、縁の円だけで決まります。だから、縁が同じなら、ふくらんだ2重の膜でも、膜から離れた点のポテンシャルは、$+$ と $-$ のどちらの側にあるかが変わらない限り、同じです。縁だけで場が決まるこの性質は、輪を流れる電流がつくる磁場にも現れます（第19巻第10節「磁気双極子」）。
  ]
]
