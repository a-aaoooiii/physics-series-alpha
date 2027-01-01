#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図1：ある時刻 t のポテンシャル。横軸は r/(ct)。左 φ（I/(4πε0 c) を1とする）：クーロンゲージ −1/x（破線）、ローレンツゲージ −(1/x − 1)（x<1）、0（x>1）（実線）
// 右 A_L（μ0 I/(8π) を1とする）：1（x<1）、1/x²（x>1）
#let fig1 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 1.75
  let st = (paint: c.sub, thickness: 0.5pt)
  let dot = (paint: c.sub, thickness: 0.5pt, dash: "dotted")
  // 左
  let sy = 0.52
  line((-0.2, 0), (2.35 * sx, 0), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -4.2 * sy), (0, 0.9 * sy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((2.35 * sx + 0.06, 0), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$r$])
  content((0, 0.9 * sy + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$phi$])
  line((sx, 0), (sx, -4.0 * sy), stroke: dot)
  content((sx, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$c t$])
  curve(x => (x * sx, -sy / x), 0.25, 2.25, n: 120, stroke: (paint: c.orange, thickness: 1.2pt, dash: "dashed"))
  curve(x => (x * sx, -sy * (1 / x - 1)), 0.2, 1, n: 100, stroke: (paint: c.blue, thickness: 1.6pt))
  line((sx, 0), (2.25 * sx, 0), stroke: (paint: c.blue, thickness: 1.6pt))
  content((1.42 * sx, -0.82 * sy), anchor: "north-west", lab(size: 8.5pt, fill: c.orange)[$phi_"C"$])
  content((0.46 * sx, -0.95 * sy), anchor: "south-east", lab(size: 8.5pt, fill: c.blue)[$phi_"L"$])
  content((1.62 * sx, 0.1), anchor: "south", lab(size: 8.5pt, fill: c.blue)[$phi_"L" = 0$])
  // 右
  let ox = 6.3
  let oy = -2.1
  let sz = 1.55
  line((ox - 0.2, oy), (ox + 2.35 * sx, oy), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((ox, oy - 0.15), (ox, oy + 1.55 * sz), stroke: st, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((ox + 2.35 * sx + 0.06, oy), anchor: "west", lab(size: 8.5pt, fill: c.sub)[$r$])
  content((ox, oy + 1.55 * sz + 0.06), anchor: "south", lab(size: 8.5pt, fill: c.sub)[$bold(A)_"L"$ の大きさ])
  line((ox + sx, oy), (ox + sx, oy + sz), stroke: dot)
  content((ox + sx, oy - 0.1), anchor: "north", lab(size: 8.5pt, fill: c.sub)[$c t$])
  content((ox - 0.1, oy + sz), anchor: "east", lab(size: 8.5pt, fill: c.sub)[$mu_0 I \/ (8 pi)$])
  line((ox, oy + sz), (ox + sx, oy + sz), stroke: (paint: c.blue, thickness: 1.6pt))
  curve(x => (ox + x * sx, oy + sz / (x * x)), 1, 2.25, n: 100, stroke: (paint: c.blue, thickness: 1.6pt))
  content((ox + 0.5 * sx, oy + sz + 0.08), anchor: "south", lab(size: 8.5pt, fill: c.blue)[一定])
  content((ox + 1.42 * sx, oy + 0.56 * sz), anchor: "south-west", lab(size: 8.5pt, fill: c.blue)[$1 \/ r^2$ に比例])
})

#solution([5], level: "hatten", title: [一瞬で変わるポテンシャルと、遅れて変わるポテンシャル], display: [一瞬で変わるポテンシャルと、\ 遅れて変わるポテンシャル], aim: [1つの場を2つのゲージで書き下し、ポテンシャルの変わり方と、測れる場の変わり方を、区別して話せるようになること。], fuda: "21-2, 21-6, 21-7, 11-10", back: [第2節の球対称に流れ出す電流の例題、第6節のポテンシャルで書いた電場と磁場、第7節の2つのゲージの条件と方程式、第11巻第10節の球面波])[
  #plan[
    (1) は、対称性とガウスの法則で電場を決め、変位電流が電流をちょうど打ち消すことを見ます。クーロンゲージの $phi_"C"$ は、同じ時刻の電荷だけで決まります。

    (2) は、$r -> 0$ の条件から関数 $g$ を決めると、$phi_"L"$ が出ます。$bold(A)_"L"$ は、波動方程式を解かなくても、$bold(E) = -nabla phi_"L" - partial bold(A)_"L" \/ partial t$ を時間で積分すれば求まります。$r > c t$ から始めて、$r = c t$ になる瞬間でつなぐのが要です。
  ]
  #solve[
    #strong[(1)]　電流は球対称で、$t > 0$ での電流密度は $bold(J) = I \/ (4 pi r^2) hat(bold(r))$ です。途中に電荷はたまらないので、電荷は原点の $-I t$ だけです。球対称なので、電場は $hat(bold(r))$ の向きで、大きさは $r$ と $t$ だけで決まります。ガウスの法則から
    $ bold(E) = -(I t) / (4 pi epsilon_0 r^2) hat(bold(r)) $
    です。変位電流の密度は
    $ epsilon_0 (partial bold(E)) / (partial t) = -I / (4 pi r^2) hat(bold(r)) = -bold(J) $
    で、電流をどこでも打ち消します。

    磁場も、球対称なので $hat(bold(r))$ の向きの成分しかもてません。その成分は $r$ と $t$ だけで決まり、球面を通る磁束は0なので、$bold(B) = bold(0)$ です。アンペール-マクスウェルの法則は $bold(0) = bold(0)$ で成り立ち、$hat(bold(r))$ の向きで $r$ だけによる電場の回転は0なので、ファラデーの法則も成り立ちます。

    クーロンゲージの $phi_"C"$ は、各時刻の電荷から、静電場と同じポアソン方程式で決まります。原点の電荷 $-I t$ から
    $ phi_"C" = -(I t) / (4 pi epsilon_0 r) $
    です。$-nabla phi_"C"$ だけで、もう上の $bold(E)$ に等しくなります。そこで $bold(A)_"C" = bold(0)$ とすると、電場も磁場も正しく表され、$op("div") bold(A)_"C" = 0$ も、遠くで0に近づくことも満たします。

    #kotae[$bold(E) = -I t \/ (4 pi epsilon_0 r^2) hat(bold(r))$、$bold(B) = bold(0)$。$phi_"C" = -I t \/ (4 pi epsilon_0 r)$、$bold(A)_"C" = bold(0)$。]

    #strong[(2)]　#strong[スカラーポテンシャル]　$phi_"L" = g(t - r \/ c) \/ r$ なので、$r phi_"L" = g(t - r \/ c)$ です。$r -> 0$ とすると $g(t)$ になり、条件から、$t > 0$ では $g(t) = -I t \/ (4 pi epsilon_0)$ です。$t <= 0$ では $phi_"L" = 0$ なので、$g(t) = 0$ です。$g$ の中の $t$ を $t - r \/ c$ に替えると、$t - r \/ c$ が正か負かで分かれて
    $ phi_"L" = -(I (t - r \/ c)) / (4 pi epsilon_0 r) quad (r < c t), quad phi_"L" = 0 quad (r > c t) $
    です。$r = c t$ では、左の式も0になるので、つながっています。

    #strong[ベクトルポテンシャル]　$bold(E) = -nabla phi_"L" - partial bold(A)_"L" \/ partial t$ から
    $ (partial bold(A)_"L") / (partial t) = -bold(E) - nabla phi_"L" $
    です。右辺は $hat(bold(r))$ の向きで、$t <= 0$ では $bold(A)_"L" = bold(0)$ なので、$bold(A)_"L" = A(r, t) hat(bold(r))$ とおけます。1つの点（$r$ を決めた点）で、時間とともにたどります。

    はじめの $0 < t < r \/ c$ のあいだは、この点は $r > c t$ の側にあり、$phi_"L" = 0$ です。だから
    $ (partial A) / (partial t) = (I t) / (4 pi epsilon_0 r^2) quad "より" quad A = (I t^2) / (8 pi epsilon_0 r^2) quad (r > c t) $
    です（$t = 0$ で $A = 0$）。

    $t > r \/ c$ になると、$phi_"L"$ が0でなくなります。
    $ phi_"L" = -(I t) / (4 pi epsilon_0 r) + I / (4 pi epsilon_0 c) $
    と書くと、2つめの項は場所によらない定数なので、$-nabla phi_"L"$ は $phi_"C"$ のときと同じで、$bold(E)$ に等しくなります。したがって $partial A \/ partial t = 0$ で、$A$ は、$t = r \/ c$ になった瞬間の値のまま、変わらなくなります。
    $ A = I / (8 pi epsilon_0 r^2) (r / c)^2 = I / (8 pi epsilon_0 c^2) = (mu_0 I) / (8 pi) quad (r < c t) $
    最後に $1 \/ (epsilon_0 c^2) = mu_0$ を使いました。$A$ は $t = r \/ c$、つまり $r = c t$ でつながっています（図1）。

    $bold(A)_"L"$ は $hat(bold(r))$ の向きで $r$ と $t$ だけによるので、$op("rot") bold(A)_"L" = bold(0)$ です。$bold(B) = bold(0)$ も正しく表しています。

    #zu([1], fig1, [ある時刻 $t$ のポテンシャルを、原点からの距離 $r$ について描いた図。左：$phi_"C"$（破線）は、どこまで遠くても、もう変わっている。$phi_"L"$（実線）は、$r > c t$ ではまだ0。右：$bold(A)_"L"$ の大きさは、$r < c t$ では一定、$r > c t$ では $1 \/ r^2$ に比例する。])

    #strong[条件の確かめ]　ローレンツゲージの条件と、球対称な場の発散の式は、次のとおりです。
    $ op("div") bold(A)_"L" + mu_0 epsilon_0 (partial phi_"L") / (partial t) = 0, quad op("div") (A hat(bold(r))) = 1 / r^2 (partial (r^2 A)) / (partial r) $
    $r > c t$ の側では、$r^2 A$ が $r$ によらないので、$bold(A)_"L"$ の発散は0です。$phi_"L"$ も0のままなので、条件は成り立ちます。$r < c t$ の側では
    $ op("div") bold(A)_"L" = (mu_0 I) / (8 pi) times 1 / r^2 dot 2 r = (mu_0 I) / (4 pi r), quad mu_0 epsilon_0 (partial phi_"L") / (partial t) = -mu_0 epsilon_0 I / (4 pi epsilon_0 r) = -(mu_0 I) / (4 pi r) $
    で、足すと0です。

    #kotae[
      - $r < c t$：$phi_"L" = -I (t - r \/ c) \/ (4 pi epsilon_0 r)$、$bold(A)_"L" = mu_0 I \/ (8 pi) hat(bold(r))$
      - $r > c t$：$phi_"L" = 0$、$bold(A)_"L" = I t^2 \/ (8 pi epsilon_0 r^2) hat(bold(r))$
      どちらも $r = c t$ でつながり、両側でローレンツゲージの条件を満たす。
    ]

    #strong[(3)]　矛盾しません。$t < r \/ c$ の点の電場を変えているのは、遠くの原点の電荷ではなく、その点を流れている電流だからです。

    この問題では、電流は、時刻0にすべての場所でいっせいに流れはじめます。磁場は0なので、アンペール-マクスウェルの法則は、どの点でも
    $ epsilon_0 (partial bold(E)) / (partial t) = -bold(J) $
    です。電場の変わる割合は、同じ点の、同じ時刻の電流密度で決まっていて、遠くから何かが届くのを待つ必要がありません。

    ローレンツゲージのポテンシャルは、このことをそのまま表しています。$phi_"L"$ が変わるのは、原点の電荷の変化が、光の速さで届いてからです。届く前の点では $phi_"L" = 0$ で、電場はすべて $-partial bold(A)_"L" \/ partial t$ から来ています。$bold(A)_"L"$ は電流密度を源とする波動方程式に従い、まわりを流れる電流に応じて、時刻0から変わりはじめます。原点からの変化が届くと、役が入れかわり、$bold(A)_"L"$ は一定になって、電場はすべて $-nabla phi_"L"$ になります。

    クーロンゲージでは、$phi_"C"$ が、どんなに遠くでも、時刻0から $-I t \/ (4 pi epsilon_0 r)$ と変わります。これは、原点の電荷の変化が一瞬で伝わったという意味ではありません。電荷は保存し、途中にもたまらないので、どの球面でも、時刻 $t$ までに通りぬけた電荷 $I t$ は、原点の電荷の減った分といつも同じです。だから、その場所の電流が変えた電場を、原点の電荷 $-I t$ だけで書いても、同じ式になります。

    測れるのは電場と磁場で、$phi_"C"$ は、その電場を短く書くための計算の道具です。同じ電場を、$phi_"L"$ と $bold(A)_"L"$ でも正しく書けることが、その証拠です。

    #kotae[矛盾しない。$t < r \/ c$ の点の電場を変えているのは、その点を流れる電流で、$-partial bold(A)_"L" \/ partial t$ がそれを表す。\ $phi_"C"$ が一瞬で変わっても、測れる場が一瞬で伝わったことにはならない。]
  ]
  #verify(
    unit: [$I t$ は C、$epsilon_0 r$ は $"C"^2"/(N·m)"$ なので、$I t \/ (epsilon_0 r)$ は $"N·m/C" = "V"$ です。$mu_0 I$ は T·m で、ベクトルポテンシャルの単位です。],
    limit: [$c -> infinity$ とすると、どの点もすぐに $r < c t$ の側に入り、$phi_"L" -> phi_"C"$、$bold(A)_"L" -> bold(0)$（$mu_0 = 1 \/ (epsilon_0 c^2) -> 0$）で、2つのゲージの違いがなくなります。違いは、変化が伝わるのにかかる時間から来ています。],
    number: [$I = 1.0$~A、$r = 3.0$~m（$r \/ c = 10$~ns）とします（$1 \/ (4 pi epsilon_0) = 9.0 times 10^9 space "N·m"^2"/C"^2$）。5.0 ns では、電場は中心へ向かう向きに 5.0 V/m、$phi_"C" = -15$~V、$phi_"L" = 0$ です。20 ns では、電場は 20 V/m、$phi_"C" = -60$~V、$phi_"L" = -30$~V です。],
    other: [2組のポテンシャルは、ゲージ変換 $bold(A)_"L" = bold(A)_"C" + nabla chi$、$phi_"L" = phi_"C" - partial chi \/ partial t$ で結ばれるはずです。$r > c t$ で $chi = -I t^2 \/ (8 pi epsilon_0 r)$、$r < c t$ で $chi = mu_0 I r \/ (8 pi) - I t \/ (4 pi epsilon_0 c)$ とすると、どちらの側でも2つの式が成り立ち、$chi$ は $r = c t$ でつながります。],
  )
  #pitfall[
    - $r < c t$ で、遅れを入れずに $phi_"L" = -I t \/ (4 pi epsilon_0 r)$ とする誤り：$r = c t$ で $-I \/ (4 pi epsilon_0 c)$（1.0 A なら $-30$~V）から0へとびます。$g$ の中身は $t$ ではなく $t - r \/ c$ です。つながりを調べると気づけます。
    - $r < c t$ で $partial bold(A)_"L" \/ partial t = bold(0)$ だから $bold(A)_"L" = bold(0)$ とする誤り：変わらないのは確かですが、値は、$t = r \/ c$ までにたまった $mu_0 I \/ (8 pi)$ です。$op("div") bold(A)_"L"$ が0になり、ローレンツゲージの条件に $-mu_0 I \/ (4 pi r)$ が残ることで気づけます。
    - $r > c t$ では「まだ何も届いていない」から電場も0とする誤り：電流はその点でもう流れています。$bold(E) = bold(0)$ のままだと、磁場0、電流 $bold(J)$ が、アンペール-マクスウェルの法則に合わないことで気づけます。
  ]
  #further[
    どんな電荷と電流でも、ローレンツゲージのポテンシャルは、各点の電荷と電流の影響が光の速さで届いたものの和で書けます。それが第28巻第1節「遅延ポテンシャル」です。この問題の $bold(A)_"L"$ も、まわりのすべての場所の電流から、距離の分だけ遅れて届いたものの和になっています。
  ]
]
