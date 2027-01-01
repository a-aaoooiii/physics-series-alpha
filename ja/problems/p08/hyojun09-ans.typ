#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：左＝1 と x の直角三角形（辺 1/√3、1/2、1/(2√3)、角 30°）。右＝x^9 と x^10（大きさ 1/√19、1/√21、角 2.87°）。縮尺は左右で違う
#let fig-tri = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  // 左
  let k = 6.6
  let A = (0.5 * k, 0)
  let X = (0.5 * k, k / (2 * calc.sqrt(3)))
  line((0, 0), (1.0 * 4.1, 0), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dotted"))
  arr((0, 0), X, color: c.ink, w: 1.3pt)
  arr((0, 0), A, color: c.blue, w: 1.5pt)
  arr(A, X, color: c.red, w: 1.3pt)
  line((A.at(0) - 0.17, 0), (A.at(0) - 0.17, 0.17), (A.at(0), 0.17), stroke: (paint: c.ink, thickness: 0.5pt))
  line(..range(13).map(i => (0.75 * calc.cos(30deg * i / 12), 0.75 * calc.sin(30deg * i / 12))), stroke: (paint: c.ink, thickness: 0.6pt))
  content((0.85, 0.22), anchor: "west", lab(size: 8pt)[$30 degree$])
  content((X.at(0) / 2 - 0.1, X.at(1) / 2 + 0.12), anchor: "south-east", lab(size: 8pt)[$x$ の大きさ $1 \/ sqrt(3)$])
  content((A.at(0) / 2, -0.1), anchor: "north", lab(size: 8pt, fill: c.blue)[$1$ の向きの部分：大きさ $1 \/ 2$])
  content((A.at(0) + 0.12, X.at(1) / 2), anchor: "west", lab(size: 8pt, fill: c.red)[残り：大きさ $1 \/ (2 sqrt(3))$])
  // 右：角は正確。長さは |x^9| を 5.2 cm にそろえた縮尺
  let ox = 7.2
  let q = 5.0 * calc.sqrt(19)
  let th = calc.asin(1 / 20)
  let (l9, l10) = (q / calc.sqrt(19), q / calc.sqrt(21))
  let P9 = (ox + l9, 0.35)
  let P10 = (ox + l10 * calc.cos(th), 0.35 + l10 * calc.sin(th))
  arr((ox, 0.35), P9, color: c.blue, w: 1.3pt)
  arr((ox, 0.35), P10, color: c.orange, w: 1.3pt)
  arr(P10, P9, color: c.red, w: 1.2pt)
  content((ox + 3.2, 0.25), anchor: "north", lab(size: 8pt, fill: c.blue)[$x^9$])
  content((ox + 3.2, 0.62), anchor: "south", lab(size: 8pt, fill: c.orange)[$x^10$])
  content((P9.at(0) - 0.2, 0.66), anchor: "south", lab(size: 8pt, fill: c.red)[$x^9 - x^10$])
  content((ox + 1.0, 0.25), anchor: "north", lab(size: 8pt)[$2.9 degree$])
})

#solution([9], level: "hyojun", title: [高い次数の $x^n$ どうしは、ほとんど平行], aim: [関数どうしのなす角を内積で決めること。1次独立でも、ほとんど平行な基底では、係数がずれに弱いのを、数で確かめること。], fuda: "8-4, 8-7, 8-10", back: [第4節の1次独立と基底、第7節の直交する残りへの分け方と三平方の定理、第10節の関数の内積])[
  #plan[
    「$g$ の向きの部分を引いた残り」の大きさは、負になりません。このことを内積で書くと、不等式になります。残りの大きさは、直角三角形の高さにあたるので、$abs(h) = abs(f) sin theta$ とも読めます。

    $x^n$ どうしの内積は、$integral_0^1 x^m x^n dif x = 1 \/ (m + n + 1)$ の1つの式で、すべて求まります。角が小さいときに、係数と関数のどちらが大きく動くかを見くらべます。
  ]
  #solve[
    #strong[(1)]　$g$ の向きの部分は $chevron.l g, f chevron.r \/ abs(g)^2$ を係数とする $g$ の数倍なので、残りは次のとおりです。
    $ h = f - (chevron.l g, f chevron.r) / abs(g)^2 g $
    $h$ は $g$ に直交します。$f$ は、直交する2つの部分の和なので、三平方の定理から
    $ abs(f)^2 = ((chevron.l f, g chevron.r) / abs(g)^2)^2 abs(g)^2 + abs(h)^2 quad "より" quad abs(h)^2 = abs(f)^2 - (chevron.l f, g chevron.r)^2 / abs(g)^2 $
    です。左辺は0以上なので、$(chevron.l f, g chevron.r)^2 <= abs(f)^2 abs(g)^2$ です。両辺の平方根をとると、示したい不等式になります。

    等号は $abs(h) = 0$ のとき、つまり $h$ が零ベクトルで、$f$ が $g$ の数倍（0倍も含みます）のときに成り立ちます。

    $f$ も $g$ も零ベクトルでなければ、不等式の両辺を $abs(f) abs(g)$ で割れます。すると、$chevron.l f, g chevron.r \/ (abs(f) abs(g))$ は $-1$ 以上1以下です。$0 degree <= theta <= 180 degree$ では、$cos theta$ は1から $-1$ まで減り続け、あいだのどの値もちょうど1回ずつとります。だから、角 $theta$ がただ1つ決まります。
    #kotae[$abs(h)^2 = abs(f)^2 - (chevron.l f, g chevron.r)^2 \/ abs(g)^2 >= 0$ から不等式が出る。等号は $f$ が $g$ の数倍のとき。\ 右辺が $-1$ から1までの値なので、$theta$ がただ1つ決まる。]

    #strong[(2)]　$chevron.l x^m, x^n chevron.r = integral_0^1 x^(m + n) dif x = 1 \/ (m + n + 1)$ です。これから
    $ chevron.l x^n, x^(n + 1) chevron.r = 1 / (2 n + 2), quad abs(x^n)^2 = 1 / (2 n + 1), quad abs(x^(n + 1))^2 = 1 / (2 n + 3) $
    です。$cos theta_n$ の2乗を作ると、分母どうしがかけ合わさって分子にまわります。
    $ cos^2 theta_n = ((2 n + 1)(2 n + 3)) / (2 n + 2)^2 $
    $N = 2 n + 2$ とおくと、分子は $(N - 1)(N + 1) = N^2 - 1$ です。したがって
    $ sin^2 theta_n = 1 - (N^2 - 1) / N^2 = 1 / N^2, quad sin theta_n = 1 / (2 n + 2) $
    です（$0 degree <= theta_n <= 180 degree$ では $sin theta_n >= 0$ なので、正の平方根をとりました）。

    $n = 0$ では $sin theta_0 = 1 \/ 2$ です。$1$ と $x$ の内積は正なので $cos theta_0 > 0$ で、$theta_0 = 30 degree$ です。

    $abs(1) = 1$、$chevron.l 1, x chevron.r = 1 \/ 2$ なので、$x$ の「$1$ の向きの部分」は、いつも値が $1 \/ 2$ の関数で、大きさは $1 \/ 2$ です。残りは $x - 1 \/ 2$ で、大きさの2乗は $1 \/ 3 - 1 \/ 4 = 1 \/ 12$、大きさは $1 \/ (2 sqrt(3))$ です。$abs(x) = 1 \/ sqrt(3)$ を斜辺とする直角三角形になります（図1の左）。
    #kotae[$sin theta_n = 1 \/ (2 n + 2)$、$theta_0 = 30 degree$。\ 三角形は、斜辺 $1 \/ sqrt(3)$、ほかの2辺が $1 \/ 2$ と $1 \/ (2 sqrt(3))$。]

    #strong[(3)]　$n = 9$ では $sin theta_9 = 1 \/ 20 = 0.050$ です。小さい角なので $theta_9 approx 0.050$~rad で、度に直すと $0.050 times 57.3 approx 2.9 degree$ です。

    差の大きさの2乗を、内積の決まりで展開します。
    $ abs(x^9 - x^10)^2 = abs(x^9)^2 - 2 chevron.l x^9, x^10 chevron.r + abs(x^10)^2 = 1 / 19 - 2 / 20 + 1 / 21 $
    通分すると、分母は $19 times 210 = 3990$、分子は $210 - 399 + 190 = 1$ です。$abs(x^9)^2 = 1 \/ 19$ で割って、比の2乗を出します。
    $ abs(x^9 - x^10)^2 / abs(x^9)^2 = 19 / 3990 = 1 / 210 $
    平方根をとると $1 \/ sqrt(210) approx 1 \/ 14.5 approx 0.069$ です。係数を1ずつ動かしても、関数は7%ほどしか動きません（図1の右）。
    #kotae[なす角は約 $2.9 degree$。$abs(x^9 - x^10)$ は $abs(x^9)$ の約7%（$1 \/ sqrt(210)$ 倍）。]

    #zu([1], fig-tri, [左：$x$ を、$1$ の向きの部分と残りに分けた直角三角形。右：$x^9$ と $x^10$ のなす角は約 $2.9 degree$ で、差はとても短い。角は正確で、長さの縮尺は左右で違う。])

    #strong[(4)]　(3) から、$alpha$ を1増やして $beta$ を1減らした関数は、もとの関数と $abs(x^9)$ の約7%しか違いません。これは、データの読みのずれ10%より小さい違いです。データからは、2つのどちらが正しいのかを見分けられません。$alpha$ と $beta$ には、逆向きにそろって1くらい動くあいまいさが残ります。値も1くらいなので、符号さえ信用できません。

    困るのは、$x^9$ と $x^10$ がほとんど平行だからです。1次独立なので、関数が正確にわかれば係数はただ1通りに決まります。けれども、ほとんど同じ向きの2つを逆向きに組み合わせると、大きく打ち消し合い、係数が大きく変わっても関数はわずかしか変わりません。

    正規直交基底では、係数が $Delta c_1$、$Delta c_2$ だけ変わると、関数の変化の大きさは三平方の定理から
    $ abs(Delta c_1 e_1 + Delta c_2 e_2) = sqrt((Delta c_1)^2 + (Delta c_2)^2) $
    です。打ち消し合いは起こりません。逆に言うと、関数のずれの大きさが $epsilon$ なら、係数のずれも、それぞれ $epsilon$ 以下です。データのずれが、係数でふくらむことがないのです。
    #kotae[$alpha$ と $beta$ は、逆向きに1くらいずれても見分けられず、符号さえ信用できない。\ 正規直交基底なら、係数のずれは関数のずれの大きさをこえない。]
  ]
  #verify(
    unit: [$cos theta$ の式は、$f$ や $g$ に単位があっても、分子と分母で打ち消し合って、単位のない数になります。同じ理由で、$f$ や $g$ を正の数倍しても、角は変わりません。],
    limit: [$n -> infinity$ で $sin theta_n -> 0$ となり、$x^n$ と $x^(n + 1)$ は平行に近づきます。どちらも、$x = 1$ のすぐ近くだけで大きい、似た形の関数になることと合います。],
    number: [(3) の差の大きさを、図1の右の三角形から確かめます。$x^9$ の向きの差は $abs(x^9) - abs(x^10) cos theta_9 approx 0.2294 - 0.2179 = 0.0115$、それに直交する向きの差は $abs(x^10) sin theta_9 approx 0.0109$ です。2乗の和の平方根は約 0.0158 で、$1 \/ sqrt(3990) approx 0.0158$ と一致します。],
  )
  #pitfall[
    #slip([$chevron.l x^9, x^10 chevron.r = 1 \/ 20$ は小さいので、$x^9$ と $x^10$ はほとんど直交していると考える], [内積の値は、関数の大きさにもよります。$x^9$ の大きさは約 0.23、$x^10$ は約 0.22 と小さいので、内積も小さくなっただけです。角を見るには、大きさで割ります。], [割ってみると $cos theta_9 = sqrt(399) \/ 20 approx 0.9987$ で、0ではなく1に近い値です。])
    #slip([大きさの平方根を忘れて、$abs(x^n) = 1 \/ (2 n + 1)$ とする], [$1 \/ (2 n + 1)$ は $chevron.l x^n, x^n chevron.r$、つまり大きさの2乗です。], [$n = 0$ で $cos theta_0 = (1 \/ 2) \/ (1 times 1 \/ 3) = 3 \/ 2$ となり、1をこえます。(1) の不等式に反するので、誤りだとわかります。])
  ]
  #further[
    (1) の不等式は、コーシー-シュワルツの不等式と呼ばれます。内積の決まりだけから出てきたので、どんな内積空間でも成り立ちます。データに式を当てはめる方法そのものは、第34巻第10節「最小二乗法」で扱います。
  ]
]
