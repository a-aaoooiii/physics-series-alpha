#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：回る球面の磁場の流線（軸を含む平面）。中は軸に平行な直線、外は r = C sin²θ、C = R³/s²（s は球面を貫くところの軸からの距離）。
// 磁束が等しい間隔になるように s² を等間隔（R² の k/5 倍、k = 1〜4）にとる。
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let R = 1.4
  line((0, -2.55), (0, 2.55), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  content((0.08, 2.5), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$z$])
  circle((0, 0), radius: R, fill: c.orange-l, stroke: (paint: c.orange, thickness: 1.2pt))
  let gst = (paint: c.green, thickness: 0.8pt)
  for k in (1, 2, 3, 4) {
    let s = R * calc.sqrt(k / 5)
    let zs = calc.sqrt(R * R - s * s)
    let C = R * R * R / (s * s)
    let t0 = calc.asin(s / R)
    for sg in (1, -1) {
      line((sg * s, -zs), (sg * s, zs), stroke: gst)
      arr((sg * s, -0.08), (sg * s, 0.1), color: c.green, w: 0.8pt, s: 0.5)
      if C < 4 {
        curve(t => (sg * C * calc.pow(calc.sin(t), 3), C * calc.pow(calc.sin(t), 2) * calc.cos(t)), t0, 180deg - t0, n: 100, stroke: gst)
        arr((sg * C, 0.1), (sg * C, -0.08), color: c.green, w: 0.8pt, s: 0.5)
      } else {
        // 外へ長くのびる線は、図の端（|z| = 2.5 または |x| = 3.4）で切る
        let inside(t) = calc.abs(C * calc.pow(calc.sin(t), 2) * calc.cos(t)) < 2.45 and C * calc.pow(calc.sin(t), 3) < 3.3
        let pts = ()
        for i in range(200) {
          let t = t0 + (90deg - t0) * i / 199
          if not inside(t) { break }
          pts.push((sg * C * calc.pow(calc.sin(t), 3), C * calc.pow(calc.sin(t), 2) * calc.cos(t)))
        }
        line(..pts, stroke: gst)
        line(..pts.map(p => (p.at(0), -p.at(1))), stroke: gst)
      }
    }
  }
  line((0, -2.45), (0, 2.4), stroke: gst)
  // 電流の断面：右で表から裏（⊗）、左で裏から表（⊙）。大きさ sinθ に比例
  for a in (90deg, 55deg, 125deg) {
    let r = 0.1 * calc.sin(a)
    let p = (R * calc.sin(a), R * calc.cos(a))
    let e = 0.68 * r
    circle(p, radius: r, fill: white, stroke: (paint: c.orange, thickness: 0.8pt))
    line((p.at(0) - e, p.at(1) - e), (p.at(0) + e, p.at(1) + e), stroke: (paint: c.orange, thickness: 0.8pt))
    line((p.at(0) - e, p.at(1) + e), (p.at(0) + e, p.at(1) - e), stroke: (paint: c.orange, thickness: 0.8pt))
    let q = (-p.at(0), p.at(1))
    circle(q, radius: r, fill: white, stroke: (paint: c.orange, thickness: 0.8pt))
    circle(q, radius: r * 0.3, fill: c.orange, stroke: none)
  }
})

#solution([4], level: "hatten", title: [回る球面の電流がつくる、一様な磁場], aim: [「ベクトルポテンシャルの各成分は、静電ポテンシャルと同じ方程式を満たす」ことを使い、すでに解いた静電場の問題の答えを、電流の問題に写すこと。写した答えを、別の方法で確かめること。], fuda: "19-5, 19-8, 19-9, 18-8", back: [第9節の電流がつくるベクトルポテンシャル、第5節の円電流の軸の上の磁場、第8節の面電流密度、第18巻第8節の一様電場の中の導体球])[
  #plan[
    ベクトルポテンシャルの $x$ 成分は、電流の $x$ 成分だけで決まり、その式は、電荷がつくる静電ポテンシャルの式と同じ形です。そこで、面電流密度の $x$ 成分が球面の上でどう分布するかを見て、同じ分布の面電荷がつくるポテンシャルを探します。

    導体球の結果には、一様な電場の分も含まれているので、それを引いて、表面の電荷だけのポテンシャルにしておきます。磁場は回転で求め、(3) では、球面を細い輪に分けて確かめます。
  ]
  #solve[
    #strong[(1)]　#strong[面電流密度]は、面電荷密度と速度の積です。$z$ 軸のまわりに角速度 $omega$ で回る点 $(x, y, z)$ の速度は $omega (-y, x, 0)$ なので
    $ bold(K) = sigma omega (-y, x, 0) = K_0 / R (-y, x, 0) $
    です。大きさは、$z$ 軸からの角を $theta$ とすると $K_0 sin theta$ です。

    #strong[電荷だけのポテンシャル]を用意します。導体球の結果の静電ポテンシャルは、「一様な電場の分 $-E_0 z$」と「表面の電荷の分」の和です。全体から $-E_0 z = -E_0 r cos theta$ を引くと、表面の電荷だけの分が残ります。
    $ "中" : quad 0 - (-E_0 z) = E_0 z, quad quad "外" : quad E_0 R^3 / r^2 cos theta = E_0 R^3 / r^3 z $
    表面の電荷は、$sigma_0 = 3 epsilon_0 E_0$ とおくと $sigma_0 cos theta = sigma_0 z \/ R$ です。$E_0 = sigma_0 \/ (3 epsilon_0)$ を入れて、次のように言えます。

    #strong[球面の上に面電荷密度 $sigma_0 z \/ R$ の電荷があるとき、静電ポテンシャルは、中で $sigma_0 z \/ (3 epsilon_0)$、外でその $R^3 \/ r^3$ 倍です。]

    #strong[これを電流に写します。]電荷と電流の式を並べると、同じ形をしています。
    $ phi(bold(r)) = 1 / (4 pi epsilon_0) integral ("面電荷密度") / abs(bold(r) - bold(r)') dif S', quad A_x (bold(r)) = mu_0 / (4 pi) integral (K_x (bold(r)')) / abs(bold(r) - bold(r)') dif S' $
    $1 \/ epsilon_0$ を $mu_0$ に、面電荷密度を $K_x$ に置きかえれば、静電ポテンシャルの答えが $A_x$ の答えになります。

    $K_x = -K_0 y \/ R$ は、上の $sigma_0 z \/ R$ の $sigma_0$ を $-K_0$ に、$z$ を $y$ に替えた形です。球は、どの向きを軸に選んでも同じ形なので、軸を $y$ 軸に替えてもよく、中では
    $ A_x = -(mu_0 K_0) / 3 y $
    です。$K_y = K_0 x \/ R$ からは、同じように $A_y = (mu_0 K_0 \/ 3) x$ が出ます。$K_z = 0$ なので $A_z = 0$ です。まとめると
    $ bold(A) = (mu_0 K_0) / 3 (-y, x, 0) quad ("中"), quad bold(A) = (mu_0 K_0) / 3 R^3 / r^3 (-y, x, 0) quad ("外") $
    です。$r = R$ で、中と外はつながっています。

    #kotae[$bold(K) = (K_0 \/ R)(-y, x, 0)$。\ $bold(A)$ は、中で $(mu_0 K_0 \/ 3)(-y, x, 0)$、外でその $R^3 \/ r^3$ 倍。]

    #strong[(2)]　#strong[中]の磁場は、$bold(A)$ の回転です。$A_x$ は $y$ だけ、$A_y$ は $x$ だけで決まるので、残るのは $z$ 成分です。
    $ B_z = (partial A_y) / (partial x) - (partial A_x) / (partial y) = (mu_0 K_0) / 3 (1 + 1) = 2 / 3 mu_0 K_0 $
    中の磁場は、どこでも同じ $(2 \/ 3) mu_0 K_0 bold(e)_z$ で、一様です。

    #strong[外]は、磁気双極子のベクトルポテンシャルと見比べます。原点にある磁気モーメント $m bold(e)_z$ の磁気双極子では
    $ bold(A) = mu_0 / (4 pi) (m bold(e)_z times hat(bold(r))) / r^2 = (mu_0 m) / (4 pi r^3) (-y, x, 0) $
    です（$hat(bold(r)) = bold(r) \/ r$、$bold(e)_z times bold(r) = (-y, x, 0)$）。(1) の外の式と、位置による変わり方がまったく同じです。係数を等しいとおくと、磁気モーメントが決まります。
    $ (mu_0 m) / (4 pi) = (mu_0 K_0 R^3) / 3, quad "つまり" quad m = (4 pi) / 3 R^3 K_0 $

    ふつうの円電流では、双極子の式は十分遠くだけの近似でした。ここでは、$bold(A)$ が $r > R$ のどこでも双極子の式と等しいので、その回転の磁場も、球面のすぐ外からちょうど双極子の磁場です。
    $ bold(B) = mu_0 / (4 pi) (3 (bold(m) dot hat(bold(r))) hat(bold(r)) - bold(m)) / r^3, quad bold(m) = (4 pi) / 3 R^3 K_0 bold(e)_z quad (r > R) $

    #strong[流線]は、中では $z$ 軸に平行な直線、外では磁気双極子の流線 $r = C sin^2 theta$ です。球面の上で軸から $s$ の点を通る線では $sin theta = s \/ R$、$r = R$ なので、$C = R^3 \/ s^2$ と決まります。磁場には湧き出しがないので、中の流線は、球面で途切れずに外の流線へつながります（図1）。球面には電流があるので、そこで流線の向きは折れます。

    #zu([1], fig1, [回る球面の磁場の流線（$z$ 軸を含む平面）。橙の円が球面で、右の電流は紙面の表から裏（$times.o$）、左は裏から表（$dot.o$）。中は平行な直線、外は磁気双極子の流線。両端が切れている線も、もっと外を回って閉じる。])

    #kotae[中は一様な $(2 \/ 3) mu_0 K_0 bold(e)_z$。外は、球面のすぐ外から（$r > R$ のどこでも）、磁気モーメント $(4 pi \/ 3) R^3 K_0 bold(e)_z$ の磁気双極子の磁場。流線は図1。]

    #strong[(3)]　球面を、$z$ 軸からの角が $theta$ から $theta + dif theta$ までの細い輪に分けます。輪の幅は $R dif theta$ なので、流れる電流は $K_0 sin theta times R dif theta$ です。輪の半径は $R sin theta$ で、輪の上のどの点も、中心から距離 $R$ にあります。

    円電流の軸の上の磁場は $mu_0 I ("半径")^2 \/ (2 ("輪の上の点までの距離")^3)$ なので、1つの輪が中心につくる磁場は
    $ dif B_z = (mu_0 (K_0 R sin theta dif theta) (R sin theta)^2) / (2 R^3) = (mu_0 K_0) / 2 sin^3 theta dif theta $
    です。どの輪の磁場も $+z$ の向きです。$u = cos theta$ とおくと
    $ integral_0^pi sin^3 theta dif theta = integral_(-1)^1 (1 - u^2) dif u = 2 - 2 / 3 = 4 / 3 $
    なので、合計は
    $ B_z = (mu_0 K_0) / 2 times 4 / 3 = 2 / 3 mu_0 K_0 $
    です。(2) と一致します。

    #strong[数値を入れます。]一様に帯電した球面のすぐ外の電場は $sigma \/ epsilon_0$ なので
    $ sigma = epsilon_0 E = 8.85 times 10^(-12) times 3.0 times 10^6 approx 2.66 times 10^(-5) space "C/m"^2 $
    です。角速度は $omega = 2 pi times 100 approx 628$~rad/s で、$K_0$ と磁場は次のとおりです。
    $ K_0 = sigma omega R = 2.66 times 10^(-5) times 628 times 0.10 approx 1.67 times 10^(-3) "A/m" $
    $ B = 2 / 3 times 4 pi times 10^(-7) times 1.67 times 10^(-3) approx 1.4 times 10^(-9) "T" $

    #strong[ふつうの導線と比べます。]電流のつくる磁場の強さは、動く電荷の量と速さの積で決まります（ビオ-サバールの法則の $I dif bold(l)$ は、その部分の動く電荷と速度の積です）。
    - 球面：電荷の量は $4 pi R^2 sigma approx 3.3 times 10^(-6)$~C。いちばん速い赤道の速さは $omega R approx 63$~m/s。
    - 導線：1周の長さは $2 pi R approx 0.63$~m、銅線の体積は $6.3 times 10^(-7) space "m"^3$。自由電子の電荷の大きさは、1 m³ あたり $8.5 times 10^28 times 1.6 times 10^(-19) approx 1.36 times 10^10$~C なので、全部で約 $8.5 times 10^3$~C。電子の速さは $7.4 times 10^(-5)$~m/s。

    球面の電荷は、導線の電子より約85万倍も速く動いています。けれども、電荷の量は約 $4 times 10^(-10)$ 倍しかありません。積では、球面が $2 times 10^(-4)$~C·m/s ほど、導線が 0.63 C·m/s で、3000倍ほどの差があります。磁場の差（$1.4 times 10^(-9)$~T と $6.3 times 10^(-6)$~T）が数千倍になるのは、このためです。

    銅線がこれほど多くの電荷を動かせるのは、電子の電荷を、動かないイオンの電荷が打ち消しているからです。球面の電荷は打ち消されていないので、空気が放電しない程度の、わずかな量しかためられません。

    #kotae[中心の磁場は $(2 \/ 3) mu_0 K_0$ で (2) と一致。数値では $1.4 times 10^(-9)$~T。\ 球面の電荷は速く動くが、量が銅線の自由電子の約 $4 times 10^(-10)$ 倍しかないので、磁場は弱い。]
  ]
  #verify(
    unit: [$sigma omega R$ の単位は $"C/m"^2 times "/s" times "m"$ で、電流 ÷ 長さの A/m です。$mu_0 K_0$ の単位は N/A² に A/m をかけた $"N/(A" dot "m)"$ で、T です。磁気モーメントは m³ に A/m をかけた A·m² で、どれも合っています。],
    limit: [全電荷 $Q = 4 pi R^2 sigma$ を使うと、$m = (4 pi \/ 3) R^3 times sigma omega R = Q omega R^2 \/ 3$ です。回る球面を輪に分けて磁気モーメントを足した値と同じです。$Q$ を決めたまま $R -> 0$ とすると $m$ は0に近づき、大きさのない電荷を回しても磁場ができないことと合います。],
    number: [球面での、中と外のつながりを確かめます。$mu_0 K_0$ を単位にすると、面に垂直な成分は、中も外も $(2 \/ 3) cos theta$ で、つながっています。面にそう成分（$theta$ が増える向き）は、外で $(1 \/ 3) sin theta$、中で $-(2 \/ 3) sin theta$ です。その差は $sin theta$、つまり $mu_0 K_0 sin theta$ で、面電流の両側の磁場の差 $mu_0 K$ と一致します。],
  )
  #pitfall[
    #slip([導体球のポテンシャルを、そのまま写す（中で $A_x = 0$ とする）], [「中で0」は、一様な電場の分と、表面の電荷の分が打ち消し合った結果です。ここには、一様な電場にあたるものがありません。], [中の磁場が0になり、(3) の輪の足し算で出る $(2 \/ 3) mu_0 K_0$ と合わないことで気づけます。])
    #slip([$bold(K)$ を1つの向きの成分 $K_0 sin theta$ とみて、静電ポテンシャルに写す], [対応が成り立つのは、直交座標の成分ごとです。回る向き $bold(e)_phi$ は場所で変わるので、大きさだけを写すことはできません。], [中心では、面電荷密度 $K_0 sin theta$ のポテンシャルは0になりませんが、$bold(A)$ は、対称性から中心で $bold(0)$ のはずです。])
    #slip([(3) の輪の磁場に、半径 $R$ の円電流の中心の式 $mu_0 I \/ (2 R)$ を使う], [輪の半径は $R sin theta$ で、球の中心は輪の軸の上の、輪からはずれた点です。], [積分が $integral_0^pi sin theta dif theta = 2$ になり、中心の磁場が $mu_0 K_0$ と、(2) の 1.5 倍になって食いちがいます。])
  ]
  #further[
    中を一様な磁場にする電流の分布は、長いソレノイドだけではありません。球面でも、電流の大きさを $sin theta$ に比例させればできます。一様に磁石になった球も、中に一様な磁場をつくり、外はちょうど双極子の磁場になります（第22巻第6節「磁化」）。静電場の側の一般の解き方は、第26巻第9節「軸対称な静電場」で扱います。
  ]
]
