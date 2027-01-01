#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左 bb″/b′² = (4u − 1)/(3u)（u = (z/a)²）と、安定な範囲（−1 と 1/2 のあいだ）。
//       右 軸の上の W/(ρ_m g a) = ζ + κ(1 + ζ²)^(−3)、ζ = z/a、κ = (1/3)(5/4)^4 = 0.8138。極大 ζ = 0.273、極小 ζ = 0.5
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  // 左
  let sx = 4.6
  let sy = 0.95
  let z1 = calc.sqrt(1 / 7)
  let z2 = calc.sqrt(2 / 5)
  rect((z1 * sx, -1 * sy), (z2 * sx, 0.5 * sy), fill: c.green.lighten(80%), stroke: none)
  line((-0.15, 0), (1.0 * sx + 0.2, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -2.1 * sy), (0, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.0 * sx + 0.26, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$z \/ a$])
  content((0, 1.35 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$b b'' \/ b'^2$])
  for (y, t) in ((-1, [$-1$]), (0.5, [$1 \/ 2$])) {
    line((0, y * sy), (0.98 * sx, y * sy), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    content((-0.1, y * sy), anchor: "east", lab(size: 8pt, fill: c.sub, t))
  }
  line((z1 * sx, 0.06), (z1 * sx, -1 * sy), stroke: dot)
  line((z2 * sx, -0.06), (z2 * sx, 0.5 * sy), stroke: dot)
  content((z1 * sx - 0.06, 0.1), anchor: "south-east", lab(size: 8pt, fill: c.sub)[$0.38$])
  content((z2 * sx + 0.06, -0.1), anchor: "north-west", lab(size: 8pt, fill: c.sub)[$0.63$])
  fplot(x => (4 * x * x - 1) / (3 * x * x), 0.302, 0.96, sx: sx, sy: sy, stroke: (paint: c.blue, thickness: 1.4pt))
  content((0.5 * sx, -1 * sy - 0.1), anchor: "north-west", lab(size: 8pt, fill: c.green)[安定に浮く範囲])
  // 右
  let ox = 7.4
  let wx = 4.4
  let y0 = 0.80
  let wy = 14.5
  let base = -1.9
  let W(x) = x + 1 / 3 * calc.pow(1.25, 4) * calc.pow(1 + x * x, -3)
  let P(x) = (ox + x * wx, base + (W(x) - y0) * wy)
  line((ox - 0.15, base), (ox + 0.88 * wx, base), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, base - 0.12), (ox, 1.35 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 0.88 * wx + 0.06, base), anchor: "west", lab(size: 8pt, fill: c.sub)[$z \/ a$])
  content((ox, 1.35 * sy + 0.06), anchor: "south", lab(size: 8pt, fill: c.sub)[$W$])
  curve(P, 0, 0.80, n: 120, stroke: (paint: c.blue, thickness: 1.4pt))
  for (x, t, col) in ((0.2731, [$0.27$], c.red), (0.5, [$0.50$], c.blue)) {
    line((ox + x * wx, base), P(x), stroke: dot)
    circle(P(x), radius: 0.065, fill: col, stroke: none)
    content((ox + x * wx, base - 0.1), anchor: "north", lab(size: 8pt, fill: c.sub, t))
  }
  content((P(0.2731).at(0), P(0.2731).at(1) + 0.12), anchor: "south", lab(size: 8pt, fill: c.red)[不安定])
  content((P(0.5).at(0) + 0.05, P(0.5).at(1) - 0.14), anchor: "north-west", lab(size: 8pt, fill: c.blue)[安定])
})

#solution([5], level: "hatten", title: [水滴は、コイルの上のどこに浮かぶか], aim: [磁化した物体が受ける力を、磁場の大きさだけで表すこと。軸の上の磁場から軸の近くの磁場を組み立て、エネルギーの極小として安定な場所を決めること。], fuda: "22-7, 19-6", back: [第7節の磁化率と磁性体の分類、第19巻第6節の軸の近くの磁場（閉じた面の流束が0）、第19巻第7・10節のアンペールの法則と磁気双極子が受ける力、第3巻第11節の平衡点の安定性])[
  #plan[
    粒の磁気モーメントは、磁場に比例して生まれます。力の式では $bold(m)$ を一定とみて微分し、そのあとで $bold(m)$ に値を入れます。順番を守ると、力は $B^2$ の勾配になり、$B^2$ を使ったポテンシャルエネルギーで書けます。

    安定かどうかは、このエネルギーが、上下にも横にも谷の底になっているかで決まります。横の向きを調べるには、軸から離れた点の磁場が要ります。電流のないところでは、磁場の発散も回転も0なので、軸の上の値 $b(z)$ だけから、軸の近くの磁場を組み立てられます。
  ]
  #solve[
    #strong[(1)]　粒の体積を $v$ とします。粒の中の $bold(H)$ は $bold(B) \/ mu_0$ とみなせるので、磁化は $bold(M) = chi_upright(m) bold(B) \/ mu_0$、磁気モーメントは $bold(m) = v bold(M) = v chi_upright(m) bold(B) \/ mu_0$ です。

    力の $x$ 成分を、$bold(m)$ を一定とみて計算し、そのあとで $bold(m)$ の値を入れます。
    $ (partial) / (partial x) (bold(m) dot bold(B)) &= m_x (partial B_x) / (partial x) + m_y (partial B_y) / (partial x) + m_z (partial B_z) / (partial x) \
      &= (v chi_upright(m)) / mu_0 (B_x (partial B_x) / (partial x) + B_y (partial B_y) / (partial x) + B_z (partial B_z) / (partial x)) = (v chi_upright(m)) / (2 mu_0) (partial (B^2)) / (partial x) $
    最後に $B^2 = B_x^2 + B_y^2 + B_z^2$ の微分を使いました。$y$、$z$ 成分も同じ形です。体積 $v$ で割ると、体積あたりの力 $bold(f)$ が求まります。
    $ bold(f) = chi_upright(m) / (2 mu_0) nabla (B^2) $
    常磁性（$chi_upright(m) > 0$）の粒は磁場の強いほうへ、反磁性（$chi_upright(m) < 0$）の粒は弱いほうへ力を受けます。

    $z$ 軸の上では、水の密度を $rho_upright(m)$ とすると、つり合いの式は
    $ chi_upright(m) / (2 mu_0) (dif (B^2)) / (dif z) - rho_upright(m) g = 0, quad "つまり" quad B (dif B) / (dif z) = (mu_0 rho_upright(m) g) / chi_upright(m) $
    です。数値を入れます。
    $ B (dif B) / (dif z) = (4 pi times 10^(-7) times 1.0 times 10^3 times 9.8) / (-9.0 times 10^(-6)) approx -1.4 times 10^3 space "T"^2"/m" $
    負なので、磁場の大きさが上へいくほど弱まるところで浮きます。

    #kotae[$bold(f) = (chi_upright(m) \/ (2 mu_0)) nabla (B^2)$。つり合いは $B dif B \/ upright(d) z = mu_0 rho_upright(m) g \/ chi_upright(m) approx -1.4 times 10^3 space "T"^2"/m"$。]

    #strong[(2)]　#strong[軸の近くの磁場]　軸のまわりに対称で、軸の近くに電流がないので、軸を囲む向きの成分は、アンペールの法則から0です。残るのは、軸から離れる向きの成分 $B_s$ と、$B_z$ です。

    $B_s$ は、閉じた面の流束が0であることから決まります。軸を中心とする、半径 $s$、高さ $dif z$ の小さな円筒では、上の面と下の面の流束の差が $pi s^2 b' dif z$、側面の流束が $B_s times 2 pi s dif z$ です。和が0なので
    $ B_s approx - s / 2 b' $
    です。$B_z$ は、磁場の回転が0であることから決まります。$z$ 軸を含む面の中の小さな長方形で循環をとると、$partial B_z \/ partial s = partial B_s \/ partial z$ です。右辺は $-(s \/ 2) b''$ なので、$s$ で0から積分して
    $ B_z approx b - s^2 / 4 b'' $
    です。2乗して足し、$s^2$ の項までを残します。
    $ B^2 = B_z^2 + B_s^2 approx b^2 - s^2 / 2 b b'' + s^2 / 4 b'^2 = b^2 + s^2 / 4 (b'^2 - 2 b b'') $

    #strong[安定の条件]　(1) の力と重力は、どちらも体積あたりのポテンシャルエネルギー
    $ W = rho_upright(m) g z - chi_upright(m) / (2 mu_0) B^2 approx rho_upright(m) g z - chi_upright(m) / (2 mu_0) b^2 - chi_upright(m) / (8 mu_0) (b'^2 - 2 b b'') s^2 $
    から $-nabla W$ で求まります。つり合いの位置で、上下と横のどちらにずらしても $W$ が増えれば安定です。

    - 上下：$s = 0$ での $z$ の2階微分が正であることが要ります。重力の項は1次なので消え、$(b^2)'' = 2 (b'^2 + b b'')$ から
      $ - chi_upright(m) / mu_0 (b'^2 + b b'') > 0 $
    - 横：$s^2$ の係数が正であることが要ります。
      $ - chi_upright(m) / (8 mu_0) (b'^2 - 2 b b'') > 0 $

    上下のずれと横のずれが同時にあるときの項は、$s^2$ と $z$ のずれの積の形から始まり、3次なので、小さなずれでは2次の項に負けます。だから、2つの条件だけで決まります。

    水では $chi_upright(m) < 0$ なので、2つのかっこの中がどちらも正であればよく
    $ - b'^2 < b b'' < 1 / 2 b'^2 $
    です。左の不等式が上下の安定、右の不等式が横の安定を表します。

    #strong[常磁性の粒]　$chi_upright(m) > 0$ では、2つのかっこの中がどちらも負でなければなりません。ところが、上下のかっこの2倍と横のかっこを足すと、$b b''$ が消えて
    $ 2 (b'^2 + b b'') + (b'^2 - 2 b b'') = 3 b'^2 >= 0 $
    となります。2つとも負なら、左辺は負になるはずなので、両立しません。常磁性の粒は、軸の上のどこでも、上下か横の少なくとも一方の向きで $W$ の谷の底になれず、安定に浮かべられません。

    #kotae[$B^2 approx b^2 + (s^2 \/ 4)(b'^2 - 2 b b'')$。安定の条件は $-b'^2 < b b'' < b'^2 \/ 2$。\ 常磁性では $b'^2 + b b'' < 0$ と $b'^2 - 2 b b'' < 0$ が同時に要るが、$2 (b'^2 + b b'') + (b'^2 - 2 b b'') = 3 b'^2 >= 0$ なので不可能。]

    #strong[(3)]　$q = z^2 \/ a^2$ とおきます。$b = B_0 (1 + q)^(-3 \/ 2)$ を、$dif q \/ upright(d) z = 2 z \/ a^2$ を使って微分します。
    $ b' = - (3 B_0 z) / a^2 (1 + q)^(-5 \/ 2) $
    もう1度、積の微分を使い、$(1 + q)^(-7 \/ 2)$ でくくります。
    $ b'' = - (3 B_0) / a^2 ((1 + q)^(-5 \/ 2) - 5 q (1 + q)^(-7 \/ 2)) = (3 B_0) / a^2 (4 q - 1)(1 + q)^(-7 \/ 2) $
    $b'^2 = (9 B_0^2 q \/ a^2)(1 + q)^(-5)$ と比べると、$B_0$ も $(1 + q)$ の因子も消えます。
    $ (b b'') / b'^2 = (4 q - 1) / (3 q) $

    安定の条件は $-1 < (4 q - 1) \/ (3 q) < 1 \/ 2$ です。$3 q > 0$ をかけて、2つに分けて解きます。
    $ -3 q < 4 q - 1 quad "より" quad q > 1 / 7, quad quad 4 q - 1 < (3 q) / 2 quad "より" quad q < 2 / 5 $
    また、つり合うには $b b' < 0$ が要るので、$z > 0$（コイルの上）です。したがって、範囲は次のとおりです（図1の左）。
    $ a / sqrt(7) < z < sqrt(2 / 5) a, quad "つまり" quad 0.38 a < z < 0.63 a $

    #strong[要る磁場]　$b b' = -(3 B_0^2 z \/ a^2)(1 + q)^(-4)$ です。$z = a \/ 2$ では $1 + q = 5 \/ 4$ なので、つり合いの式は
    $ (3 B_0^2) / (2 a) (5 / 4)^(-4) = (mu_0 rho_upright(m) g) / abs(chi_upright(m)) quad "より" quad B_0^2 = (mu_0 rho_upright(m) g) / abs(chi_upright(m)) dot (2 a) / 3 (5 / 4)^4 $
    です。(1) で求めた値の、丸める前の $1.37 times 10^3 space "T"^2"/m"$ を使います。
    $ B_0^2 = 1.37 times 10^3 times (2 times 0.050) / 3 times 2.44 approx 111 space "T"^2, quad B_0 approx 11 "T" $
    大きな研究用の磁石で出せる強さです。$z = a \/ 2$ は、安定な範囲の中にあります。

    #zu([1], fig1, [左：$b b'' \/ b'^2$ が $-1$ と $1 \/ 2$ のあいだにある高さ（緑）で、上下にも横にも安定。右：$B_0 approx 11$~T のときの、軸の上のエネルギー $W$（縦軸は、谷と山が見えるように途中から描いた）。谷の底 $z = 0.50 a$ は上下に安定、山の頂上 $z approx 0.27 a$ は不安定。])

    #strong[グラフ]　軸の上のエネルギーは
    $ W(z) = rho_upright(m) g z + (abs(chi_upright(m)) B_0^2) / (2 mu_0) (1 + z^2 / a^2)^(-3) $
    です。$z = 0$ では傾きは重力の分 $rho_upright(m) g$ だけで正、谷の底 $z = a \/ 2$ のすぐ手前では負なので、あいだに山の頂上があります。つり合いの式 $dif W \/ upright(d) z = 0$ は、$z (1 + q)^(-4)$ がある定数に等しいという形です。この量は $z = a \/ sqrt(7)$ まで増え、そのあと減るので、つり合いの位置はこの2つだけです（図1の右）。

    山の頂上は、$W$ の2階微分が負になる $z < 0.38 a$ のところにあり、上下に不安定です。$z (1 + q)^(-4)$ の値は、$z = 0.50 a$ で $0.205 a$、$0.27 a$ で $0.204 a$、$0.28 a$ で $0.207 a$ なので、頂上は $z approx 0.27 a$ です。粒は、ここより下に置くと落ちてしまいます。

    #kotae[$a \/ sqrt(7) < z < sqrt(2 \/ 5) a$（$0.38 a < z < 0.63 a$）。$B_0 approx 11$~T。\ つり合いの位置は、$z = a \/ 2$（谷の底、安定）と、およそ $0.27 a$（山の頂上、不安定）。]
  ]
  #verify(
    unit: [$mu_0 rho_upright(m) g$ の単位は $"(T·m/A)" times "N/m"^3 = "T·N/(A·m"^2")"$ です。$"T" = "N/(A·m)"$ なので、これは $"T"^2"/m"$ で、$B dif B \/ upright(d) z$ とそろいます。],
    limit: [コイルから遠いところ（$q -> infinity$）では $b b'' \/ b'^2 -> 4 \/ 3$ で、$1 \/ 2$ より大きいので、横に不安定です。遠くの磁場は磁気双極子の $b prop 1 \/ z^3$ で、$b b'' \/ b'^2 = 12 \/ 9 = 4 \/ 3$ となり、一致します。],
    number: [$z = a \/ 2$（$q = 1 \/ 4$）では $b b'' \/ b'^2 = 0$ で、$-1$ と $1 \/ 2$ のあいだにあります。粒のところの磁場は $B_0 (5 \/ 4)^(-3 \/ 2) approx 0.72 B_0 approx 7.6$~T です。],
  )
  #pitfall[
    - (1) で、$bold(m) = v chi_upright(m) bold(B) \/ mu_0$ を先に入れて $bold(m) dot bold(B) = v chi_upright(m) B^2 \/ mu_0$ を微分する誤り：力が2倍になり、つり合いの値は $-6.8 times 10^2 space "T"^2"/m"$、(3) の $B_0$ は約 7.5 T になります。力の式は「$bold(m)$ を一定とみて」微分するという条件を読み直すと気づけます。
    - (2) で、軸から離れた点の $B_z$ を $b(z)$ のままにする誤り：$B^2 approx b^2 + s^2 b'^2 \/ 4$ となり、水はどこでも横に安定で、範囲の上の端 $0.63 a$ が消えます。これでは $partial B_z \/ partial s = 0$ なのに $partial B_s \/ partial z = -s b'' \/ 2$ で、磁場の回転が0にならないことで気づけます。
    - (3) で、上下の安定だけを調べて $z > 0.38 a$ と答える誤り：たとえば $z = 0.70 a$ では $b b'' \/ b'^2 approx 0.65$ で $1 \/ 2$ をこえ、横へ滑り落ちます。谷の底かどうかを、動けるすべての向きで確かめたかを見直すと気づけます。
  ]
  #further[
    $B_0^2$ は $rho_upright(m) \/ abs(chi_upright(m))$ に比例します。ビスマス（$chi_upright(m) = -1.6 times 10^(-4)$、密度 $9.8 times 10^3 space "kg/m"^3$）は水より約10倍重くても、$abs(chi_upright(m))$ が約18倍なので、同じ高さに約 7.8 T で浮きます。体の大部分が水の小さなカエルを、強い磁石の中で浮かせた実験もあります。
  ]
]
