#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：表のもとの谷 U = 0.98(1 − cos(q/0.20))（J、m = 0.50 kg）の、E = 0.8 J と 1.2 J の軌道にはさまれた輪。
// p² = 2m(E − U) = E − U（m = 0.50 のとき）。横 1 m を 10 cm、縦 1 kg·m/s を 1.7 cm で描く
#let fig-k08 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let (sx, sy) = (10.0, 1.7)
  let U(q) = 0.98 * (1 - calc.cos(q / 0.2))
  let P(E, q) = calc.sqrt(calc.max(0, E - U(q)))
  let qm(E) = 0.2 * calc.acos(1 - E / 0.98).rad()
  let loop(E) = {
    let a = qm(E)
    let up = range(101).map(i => { let q = a * calc.sin(-calc.pi / 2 + calc.pi * i / 100); (q * sx, P(E, q) * sy) })
    let dn = range(101).map(i => { let q = a * calc.sin(calc.pi / 2 - calc.pi * i / 100); (q * sx, -P(E, q) * sy) })
    up + dn
  }
  let st = (paint: c.sub, thickness: 0.5pt)
  line(..loop(1.2), close: true, fill: c.blue-l, stroke: (paint: c.blue, thickness: 1.1pt))
  line(..loop(0.8), close: true, fill: white, stroke: (paint: c.blue, thickness: 1.1pt))
  line((-0.42 * sx, 0), (0.44 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -1.25 * sy), (0, 1.4 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((0.44 * sx + 0.06, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$q$])
  content((0, 1.4 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$p$])
  // 細い帯
  let (a, b) = (0.12, 0.145)
  line((a * sx, P(0.8, a) * sy), (a * sx, P(1.2, a) * sy), (b * sx, P(1.2, b) * sy), (b * sx, P(0.8, b) * sy), close: true, fill: c.orange, stroke: (paint: c.orange, thickness: 0.6pt))
  line((0.133 * sx, (P(1.2, 0.133) - 0.06) * sy), (0.2 * sx, 1.18 * sy), stroke: (paint: c.orange, thickness: 0.6pt))
  content((0.2 * sx + 0.05, 1.2 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[高さ $Delta p approx Delta E \/ abs(dot(q))$、幅 $abs(dot(q)) dif t$])
  content((0.12 * sx, 0.32), anchor: "south", lab(size: 8pt, fill: c.blue)[内側：$E$])
  content((-0.24 * sx, 1.0 * sy), anchor: "south-east", lab(size: 8pt, fill: c.blue)[外側：$E + Delta E$])
})

#solution([8], level: "kihon", title: [軌道の面積の表から、周期を読む], aim: [周期が「エネルギーを少し増やしたときの、軌道の面積の増え方」であることを、輪の面積として説明し、数の表から周期と谷の形を見積もること。], fuda: "14-8", back: [第8節の作用変数の定義と、「周期は、$J$ の $E$ での微分」])[
  #plan[輪を、$q$ の向きの幅が $dif q$ の細い帯に分け、帯の高さ $Delta p$ を正準方程式 $dot(q) = partial H \/ partial p$ で書きます。帯の面積を足すと、1周の時間が出てきます。(2) は、表のとなり合う差の割り算です。区間の両端の差から出る値は、区間のまん中での値とみなします。(4) は、軌道を横に切った長さが、谷の幅になることを使います。]
  #solve[
    #strong[(1)]　同じ $q$ で、内側の軌道の運動量を $p$、外側を $p + Delta p$ とします。$H(q, p) = E$、$H(q, p + Delta p) = E + Delta E$ です。$Delta p$ が小さいとき、1次の近似で
    $ Delta E approx (partial H) / (partial p) Delta p = dot(q) Delta p $
    なので、輪の太さは $abs(Delta p) approx Delta E \/ abs(dot(q))$ です。物体が遅いところほど、輪は太くなります。

    物体が、短い時間 $dif t$ に進む幅は $abs(dot(q)) dif t$ です。この幅の帯の面積は、太さをかけて（図1）
    $ (Delta E) / abs(dot(q)) times abs(dot(q)) dif t = Delta E dif t $
    です。$abs(dot(q))$ が打ち消し合い、輪のどこでも、時間 $dif t$ あたりの面積は $Delta E dif t$ です。1周分を足すと、時間の合計は周期 $T$ なので、輪の面積はおよそ $T Delta E$ です。
    #zu([1], fig-k08, [2つの軌道にはさまれた輪（薄い青）と、時間 $dif t$ に通る帯（橙）。])

    左右の端の近くでは $dot(q)$ が0に近づき、太さの近似は使えません。けれども、端の部分の面積は、$Delta E$ を小さくすると $Delta E$ よりも速く小さくなるので、全体の見積もりでは無視できます。
    #kotae[$Delta E approx dot(q) Delta p$ から $Delta p approx Delta E \/ abs(dot(q))$。\ 時間 $dif t$ あたりの面積がどこでも $Delta E dif t$ なので、1周で $T Delta E$。]

    #strong[(2)]　(1) から $T approx Delta J \/ Delta E$ です。どの区間も $Delta E = 0.4$~J なので、$J$ の差を 0.4 で割ります。
    $ 0.369 / 0.4 approx 0.92, quad (0.762 - 0.369) / 0.4 = 0.393 / 0.4 approx 0.98 $
    $ (1.188 - 0.762) / 0.4 = 0.426 / 0.4 approx 1.07, quad (1.670 - 1.188) / 0.4 = 0.482 / 0.4 approx 1.21 $
    単位は s です。周期は $E$ とともに変わるので、この値は、区間の中での平均の周期です。区間のまん中のエネルギー、0.2、0.6、1.0、1.4 J での周期とみなすのがよいでしょう。
    #kotae[0.92、0.98、1.07、1.21 s。順に $E = 0.2$、$0.6$、$1.0$、$1.4$~J での周期とみなす。]

    #strong[(3)]　$E = 0.2$~J で 0.92 s、$0.6$~J で 0.98 s なので、0.4 J ごとに 0.06 s のびています。同じ割合で $E = 0$ まで戻すと、0.2 J の分の 0.03 s だけ短くなります。
    $ T_0 approx 0.92 - 0.03 = 0.89 "s" $
    角振動数は $2 pi \/ T_0 approx 6.28 \/ 0.89$ で、約 7 rad/s です。
    #kotae[$T_0 approx 0.89$~s、角振動数は約 7 rad/s。]

    #strong[(4)]　$abs(p)$ がいちばん大きいのは、谷の底（ポテンシャルエネルギーが0）を通るときで、$p^2 \/ (2 m) = E$ から $abs(p) = sqrt(2 m E)$ です。これは谷の形によらないので、2つの軌道の $p$ の向きの高さは同じです。

    ばねの谷では、周期が $E$ によらず $T_0$ のままなので、面積は $T_0 E approx 0.89 times 1.6 approx 1.42$~J·s です。もとの谷の面積は 1.670 J·s で、これより大きくなっています。高さが同じで面積が大きいので、もとの谷の軌道は、$q$ の向きに広がっています。

    軌道を、ある $p$ の横線で切った長さは、ポテンシャルエネルギーが $E - p^2 \/ (2 m)$ になる高さでの、谷の幅です。だから、軌道が $q$ の向きに広がっているのは、谷の幅が広いからです。底の近くは同じ形なので、広いのは上のほうです。上へ行くほど、ばねより力が弱く、端から戻るのに時間がかかる谷だとわかります。
    #kotae[どちらも高さは $sqrt(2 m E)$ で同じ。面積はもとの谷のほうが大きいので、もとの谷の上のほうは、ばねの谷より広い。]
  ]
  #verify(
    unit: [$Delta J \/ Delta E$ は、J·s を J で割るので s です。$Delta E \/ abs(dot(q))$ は、J を m/s で割って kg·m/s になり、運動量の単位と合います。],
    limit: [周期が $E$ によらないばねの谷では、$J$ が $E$ に比例し、どの区間でも同じ周期になります。表の $J$ は、$E$ が2倍、4倍になると、2.07倍、4.53倍と、比例より速く増えています。],
    number: [この表は、長さ 0.20 m の軽い棒の先に 0.50 kg のおもりをつけた振り子で、$q$ を最下点から測った弧の長さとして計算したものです（$g = 9.8$~m/s²）。小さな振動の角振動数は $sqrt(9.8 \/ 0.20) = 7.0$~rad/s、周期は 0.90 s で、(3) の見積もりは約1%のずれです。(2) の4つの値も、正しい周期 0.92、0.98、1.06、1.20 s と1%以内で合います。],
  )
  #pitfall[
    #slip([周期を、差ではなく $J \/ E$ で求める], [周期は、$J$ の値ではなく、$J$ の増え方です。$J \/ E$ は、$E = 0$ からそこまでの周期の平均になります。], [$E = 1.6$~J で $1.670 \/ 1.6 approx 1.04$~s となり、最後の区間の 1.21 s と合いません。最初の区間だけは同じ 0.92 s になるので、そこでは気づけません。])
    #slip([(2) の値を、区間の右の端のエネルギーでの周期とみて延ばす], [区間の両端の差から出る値は、右の端ではなく、区間のまん中あたりの値です。], [この見方だと $T_0 approx 0.86$~s になります。周期は $E$ とともにのびているので、0.4 J での周期は、0〜0.4 J の平均の 0.92 s より長いはずです。0.92 s を 0.4 J での値とするのは、これと合いません。])
  ]
  #further[表をもっと上まで続けると、周期はどうなるでしょうか。振り子では、おもりが真上に届く $E = 1.96$~J に近づくと、周期は限りなく長くなります。そこがセパラトリクスです。作用変数の表から周期を読む考え方は、量子力学で、エネルギーのとびとびの間隔を見積もるときにも使います（第43巻第10節「WKB近似の応用」）。]
]
