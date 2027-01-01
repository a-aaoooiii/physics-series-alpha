#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 散乱の面（xz 平面）と、偏光が面の中にある場合の p・m・θ̂。右 向きの分布：金属の球 (5/8)(1+cos²θ) − cosθ（青）と、自由な電子 (1+cos²θ)/2（橙の破線）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左：横に z、縦に x
  let th = 40deg
  let n = (calc.cos(th), calc.sin(th))
  let t = (-calc.sin(th), calc.cos(th))
  line((-2.0, 0), (2.5, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.75), (0, 1.75), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.56, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  content((0, 1.8), anchor: "south", lab(size: 8pt, fill: c.sub)[$x$])
  arr((-1.95, 0), (-0.42, 0), color: c.ink, w: 1.1pt, s: 0.45)
  content((-1.95, 0.12), anchor: "south-west", lab(size: 8pt)[当てる電波])
  circle((0, 0), radius: 0.3, fill: c.gray-l, stroke: (paint: c.ink, thickness: 0.8pt))
  arr((0, 0), (0, 0.95), color: c.blue, w: 1.2pt, s: 0.45)
  content((-0.08, 0.86), anchor: "east", lab(size: 8pt, fill: c.blue)[$bold(p)$])
  // m：−y の向き。x が上、z が右の図では、y は手前（z × x = y）なので、−y は紙面の奥
  circle((0, -0.0), radius: 0.11, fill: white, stroke: (paint: c.green, thickness: 0.8pt))
  line((-0.075, -0.075), (0.075, 0.075), stroke: (paint: c.green, thickness: 0.8pt))
  line((-0.075, 0.075), (0.075, -0.075), stroke: (paint: c.green, thickness: 0.8pt))
  content((-0.16, -0.36), anchor: "north-east", lab(size: 8pt, fill: c.green)[$bold(m)$（紙面の奥へ）])
  arr((0.3 * n.at(0), 0.3 * n.at(1)), (2.3 * n.at(0), 2.3 * n.at(1)), color: c.orange, w: 0.9pt, s: 0.4)
  content((2.3 * n.at(0) + 0.06, 2.3 * n.at(1)), anchor: "west", lab(size: 8pt, fill: c.orange)[$hat(bold(n))$])
  arc((0, 0), start: 0deg, stop: th, radius: 0.72, anchor: "origin", stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.82, 0.29), anchor: "west", lab(size: 8pt)[$theta$])
  // θ̂ は θ が増える向き
  let q = (1.75 * n.at(0), 1.75 * n.at(1))
  arr(q, (q.at(0) + 0.75 * t.at(0), q.at(1) + 0.75 * t.at(1)), color: c.red, w: 1pt, s: 0.4)
  content((q.at(0) + 0.78 * t.at(0), q.at(1) + 0.78 * t.at(1) + 0.03), anchor: "south", lab(size: 8pt, fill: c.red)[$hat(bold(theta))$])
  // 右：向きの分布（横に z）
  let ox = 7.1
  let s = 1.0
  let f(p) = 0.625 * (1 + calc.cos(p) * calc.cos(p)) - calc.cos(p)
  let g(p) = 0.5 * (1 + calc.cos(p) * calc.cos(p))
  line((ox - 2.6, 0), (ox + 1.55, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 1.61, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z$])
  curve(p => (ox + s * g(p) * calc.cos(p), s * g(p) * calc.sin(p)), 0, 2 * calc.pi, n: 160, stroke: (paint: c.orange, thickness: 1.0pt, dash: "dashed"))
  curve(p => (ox + s * f(p) * calc.cos(p), s * f(p) * calc.sin(p)), 0, 2 * calc.pi, n: 200, stroke: (paint: c.blue, thickness: 1.4pt))
  circle((ox, 0), radius: 0.045, fill: c.ink, stroke: none)
  content((ox - 1.35, 1.32), anchor: "south", lab(size: 8pt, fill: c.blue)[金属の球])
  content((ox + 0.72, 0.68), anchor: "south-west", lab(size: 8pt, fill: c.orange)[自由な電子])
  content((ox - 2.33, -0.12), anchor: "north-east", lab(size: 8pt, fill: c.blue)[$9 \/ 4$])
  line((ox + 0.25, 0), (ox + 0.5, -0.85), stroke: (paint: c.blue, thickness: 0.4pt))
  content((ox + 0.52, -0.87), anchor: "north", lab(size: 8pt, fill: c.blue)[$1 \/ 4$])
})

#solution([3], level: "hatten", title: [金属の小さな球が散らす電波], aim: [静的な境界条件から、球に生じる電気と磁気の双極子を符号までふくめて決め、2つの放射場を振幅で重ねて、向きの分布と偏光を読みとること。], fuda: "28-3, 28-6, 28-7, 18-8", back: [第3節のベクトルの形の放射場、第6節の微分断面積と自然光、第7節の磁気双極子放射、第18巻第8節の一様電場中の導体球])[
  #plan[
    当たった電波は、球の表面に電荷と電流を生じさせます。それが振動して、電波を出し直します。球は波長よりずっと小さいので、球のまわりだけを見れば、各時刻の静的な問題として解けます。

    電気双極子は、問題文の式から決まります。磁気双極子は、「球の中の磁場が0」という条件を、表面での磁場の法線成分に使って決めます。あとは、2つの双極子の遠くの電場を足します。強さではなく電場を足すので、2つの向きの関係（符号）が結果を決めます。
  ]
  #solve[
    #strong[(1)]　#strong[静的な式を使える理由]　球のまわり（中心からの距離が $a$ の数倍まで）では、光が端から端まで進む時間は、周期よりずっと短くなります（$a << lambda$）。場の変化は遅れずに伝わるとみてよく、当てる電波の電場と磁場も、球のまわりでは一様とみなせます。つまり、近くの領域なので、各時刻の静的な式が使えます。

    #strong[電気双極子]　当てる電波の電場の向きを $x$ の向きにとり、球の中心で $bold(E) = E_0 cos omega t thin bold(e)_x$ とします。進む向きが $+z$ なので、磁場は $bold(B) = (E_0 \/ c) cos omega t thin bold(e)_y$ です（$bold(e)_x times bold(e)_y = bold(e)_z$）。問題文の式を各時刻で使うと、次のとおりです。
    $ bold(p) = p_0 cos omega t thin bold(e)_x, quad p_0 = 4 pi epsilon_0 a^3 E_0 $

    #strong[磁気双極子]　球の中の磁場は0です。磁場の、面に垂直な成分（法線成分）は、面の両側でつながるので（$op("div") bold(B) = 0$）、表面のすぐ外でも法線成分は0です。球の表面に流れる電流が、当てる電波の磁場の法線成分を、ちょうど打ち消しています。

    磁場の大きさを $B_0 = E_0 \/ c$、磁場の向き（$y$ 軸）からの角を $beta$ とします。一様な磁場の法線成分は $B_0 cos beta$ です。中心に置いた磁気モーメント $m bold(e)_y$ の磁場の、中心から離れる向きの成分は、電気双極子と同じ形の $(mu_0 \/ 4 pi)(2 m cos beta \/ r^3)$ です。$r = a$ で2つを足して0とおきます。
    $ B_0 cos beta + mu_0 / (4 pi) (2 m cos beta) / a^3 = 0 quad "より" quad m = -(2 pi a^3 B_0) / mu_0 $
    $beta$ が消えたので、1つの $m$ で、表面のどこでも条件が満たされます。負の符号は、当てる電波の磁場と逆向きに生じることを表します。
    $ bold(m) = -m_0 cos omega t thin bold(e)_y, quad m_0 = (2 pi a^3 E_0) / (mu_0 c) $

    2つの大きさを比べておきます。$1 \/ (mu_0 c^2) = epsilon_0$ なので
    $ m_0 / c = (2 pi a^3 E_0) / (mu_0 c^2) = 2 pi epsilon_0 a^3 E_0 = p_0 / 2 $
    で、磁気双極子の放射の振れ幅は、電気双極子のちょうど半分になります。

    #kotae[$bold(p)$ は当てる電波の電場と同じ向きで、振れ幅 $p_0 = 4 pi epsilon_0 a^3 E_0$。\ $bold(m)$ は磁場と逆向きで、振れ幅 $m_0 = 2 pi a^3 E_0 \/ (mu_0 c)$（$m_0 \/ c = p_0 \/ 2$）。]

    #strong[(2)]　#strong[2つの放射場を足す]　散乱された電波の進む向きの単位ベクトルを $hat(bold(n))$ とします。電気双極子の放射場は $(mu_0 \/ 4 pi r)[hat(bold(n))(hat(bold(n)) dot dot.double(bold(p))) - dot.double(bold(p))]$、磁気双極子の放射場は $(mu_0 \/ 4 pi r c) hat(bold(n)) times dot.double(bold(m))$ です。どちらも $cos omega t$ で振動するので、2階微分は $-omega^2$ 倍です。
    $ bold(E) = (mu_0 omega^2) / (4 pi r) [bold(p) - hat(bold(n))(hat(bold(n)) dot bold(p)) - 1 / c hat(bold(n)) times bold(m)] $
    右辺の $bold(p)$、$bold(m)$ は、遅れた時刻 $t - r \/ c$ の値です。

    散乱の面を $x z$ 平面にとり、$hat(bold(n)) = (sin theta, 0, cos theta)$ とします。$theta$ が増える向きの単位ベクトルは $hat(bold(theta)) = (cos theta, 0, -sin theta)$ です（図1の左）。

    #zu([1], fig1, [左：散乱の面。当てる電波の電場がこの面の中にある場合で、$bold(p)$ は $x$ の向き、$bold(m)$ は紙面の奥の向き（$-bold(e)_y$）。右：向きの分布を、原点からの距離で表したもの。青は金属の球（$k^4 a^6$ を単位とする）、橙の破線は自由な電子（$r_e^2$ を単位とする）。])

    #strong[電場が散乱の面の中にある場合]　(1) のとおり、$bold(p)$ は $bold(e)_x$、$bold(m) \/ c$ は $-(1 \/ 2) bold(e)_y$ に比例します（$p_0 cos omega t$ を1とみます）。電気の部分は、$bold(e)_x$ から $hat(bold(n))$ の向きの成分を除いたものです。
    $ bold(e)_x - sin theta thin hat(bold(n)) = (1 - sin^2 theta, 0, -sin theta cos theta) = cos theta thin hat(bold(theta)) $
    磁気の部分は、次のようになります。
    $ + 1 / 2 hat(bold(n)) times bold(e)_y = 1 / 2 (-cos theta, 0, sin theta) = -1 / 2 hat(bold(theta)) $
    2つを足すと $(cos theta - 1 \/ 2) hat(bold(theta))$ です。

    #strong[電場が散乱の面に垂直な場合]　$bold(p)$ は $bold(e)_y$ に比例します。磁場の向きは $bold(e)_z times bold(e)_y = -bold(e)_x$ なので、それと逆向きの $bold(m) \/ c$ は $+(1 \/ 2) bold(e)_x$ に比例します。$hat(bold(n)) dot bold(e)_y = 0$ なので、電気の部分は $bold(e)_y$ のままです。磁気の部分は
    $ -1 / 2 hat(bold(n)) times bold(e)_x = -1 / 2 (0, cos theta, 0) = -(cos theta) / 2 bold(e)_y $
    で、合わせると $(1 - cos theta \/ 2) bold(e)_y$ です。

    #strong[微分断面積]　上で求めた係数を $f$ と書くと、散乱された電場の振れ幅は $mu_0 omega^2 p_0 abs(f) \/ (4 pi r)$ です。強度は電場の振れ幅の2乗に比例するので、微分断面積は、散乱された強度に $r^2$ をかけ、当てる電波の強度で割ったものです。
    $ (dif sigma) / (dif Omega) = r^2 ((mu_0 omega^2 p_0 f) / (4 pi r E_0))^2 = (mu_0 epsilon_0 omega^2 a^3 f)^2 = k^4 a^6 f^2 $
    2つめの等号で $p_0 = 4 pi epsilon_0 a^3 E_0$ を、最後の等号で $mu_0 epsilon_0 omega^2 = omega^2 \/ c^2 = k^2$ を使いました。

    偏光の向きがでたらめな電波は、2つの偏光が半分ずつ混ざったものなので、2つの微分断面積の平均をとります。
    $ 1 / 2 [(cos theta - 1 / 2)^2 + (1 - (cos theta) / 2)^2] = 1 / 2 [5 / 4 + 5 / 4 cos^2 theta - 2 cos theta] = 5 / 8 (1 + cos^2 theta) - cos theta $

    #kotae[面の中の偏光：$k^4 a^6 (cos theta - 1 \/ 2)^2$、垂直な偏光：$k^4 a^6 (1 - cos theta \/ 2)^2$。\ でたらめな偏光：$k^4 a^6 [(5 \/ 8)(1 + cos^2 theta) - cos theta]$。]

    #strong[(3)]　#strong[前とうしろ]　$theta = 0$ では $5 \/ 4 - 1 = 1 \/ 4$、$theta = 180 degree$ では $5 \/ 4 + 1 = 9 \/ 4$ なので、まうしろは、まっすぐ前の9倍です（図1の右）。

    #strong[直線偏光になる角]　面の中の偏光からの散乱が $(cos theta - 1 \/ 2)^2$ で0になる $theta = 60 degree$ です。残るのは、面に垂直な向きの直線偏光です。垂直な偏光の $1 - cos theta \/ 2$ は、どの角でも0になりません。

    #strong[散乱断面積]　$u = cos theta$ とおくと、$dif Omega$ の積分は $2 pi integral_(-1)^1 dif u$ です。奇関数の $-u$ の積分は0です。
    $ sigma = 2 pi k^4 a^6 integral_(-1)^1 [5 / 8 (1 + u^2) - u] dif u = 2 pi k^4 a^6 times 5 / 8 times 8 / 3 = (10 pi) / 3 k^4 a^6 $

    #strong[前とうしろの差]　自由な電子に生じるのは電気双極子だけで、自然光の微分断面積は $r_e^2 (1 + cos^2 theta) \/ 2$ です。前とうしろで同じ値になり、直線偏光になるのは $90 degree$ です。

    金属の球では、表面を流れる電流が磁気双極子もつくります。電気双極子の電場は、$hat(bold(n))$ を $-hat(bold(n))$ に変えても変わりません（$hat(bold(n))$ が2回かかっているため）。磁気双極子の電場は $hat(bold(n))$ が1回だけかかるので、符号が変わります。そこで、まっすぐ前では2つの電場が逆向きで $1 - 1 \/ 2 = 1 \/ 2$ に弱め合い、まうしろでは同じ向きで $1 + 1 \/ 2 = 3 \/ 2$ に強め合います。差を生むのは、2つの電場が重なるときの干渉の項 $-cos theta$ です。

    #kotae[まうしろは、まっすぐ前の9倍。直線偏光になるのは $theta = 60 degree$。$sigma = (10 pi \/ 3) k^4 a^6$。\ 差は、電気双極子と磁気双極子の電場が、前では弱め合い、うしろでは強め合う干渉から生まれる。]
  ]
  #verify(
    unit: [$k^4 a^6$ の単位は $"m"^(-4) times "m"^6 = "m"^2$ で、面積です。$m_0 \/ c$ は (A·m²)/(m/s) $=$ C·m で、$p_0$ と同じ単位です。],
    limit: [磁気双極子の分を0にすると、面の中が $cos^2 theta$、垂直が1で、自由な電子と同じ形に戻ります。電気の分だけの断面積は $(8 pi \/ 3) k^4 a^6$、磁気の分だけなら、振れ幅が半分なので $(2 pi \/ 3) k^4 a^6$ で、足すと $(10 pi \/ 3) k^4 a^6$ です。干渉の項は、向きの分布を変えますが、合計は変えません。],
    number: [半径 1.0 cm の球と 1.0 GHz の電波では、$k a = 2 pi times 0.010 \/ 0.30 approx 0.21$ で、$sigma \/ (pi a^2) = (10 \/ 3)(k a)^4 approx 0.0064$ です。この電波では、見かけの面積の 1% も散らしません。$sigma$ は振動数の4乗に比例するので、振動数を2倍にすると16倍になり、見かけの面積の約 10% になります。],
  )
  #pitfall[
    #slip([磁気双極子の向きを、磁場と同じ向きにする], [球の中の磁場を0にするには、表面の電流が、当てる電波の磁場に逆らう磁場をつくる必要があります。], [前とうしろが入れかわり、「前がうしろの9倍」「$120 degree$ で直線偏光」と出ます。$sigma$ は同じ値なので、断面積では気づけません。表面の法線成分を計算すると、0ではなく $2 B_0 cos beta$ になります。])
    #slip([2つの双極子の散乱を、強さ（電場の2乗）で足す], [同じ電波から同じ振動数で生じた2つの電場なので、干渉します。], [微分断面積が $(5 \/ 8)(1 + cos^2 theta)$ となり、前とうしろが同じで、直線偏光になる角もなくなります。$sigma$ は正しい値のままなので、断面積では気づけません。])
    #slip([電流の輪の放射は弱いからと、磁気双極子を無視する], [同じ電流の輪と棒を比べると、輪が弱いのは確かです。けれども、ここでは $m_0 \/ c = p_0 \/ 2$ で、$a \/ lambda$ の小ささがかかりません。], [$sigma$ が正しい値の8割の $(8 pi \/ 3) k^4 a^6$ になり、前とうしろの差も消えます。捨てる前に、$m_0 \/ c$ と $p_0$ の比を計算します。])
  ]
  #further[
    半径が表皮の深さよりずっと小さい金属の粒では、磁場が中まで入り、磁気双極子はとても小さくなります。すると、前とうしろの差は消えて、自由な電子と同じ形の分布に近づきます。
  ]
]
