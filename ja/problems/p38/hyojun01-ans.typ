#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：両側の波面。真空の波長を1として、金属の中は 1/√1.5 = 0.816。境目の上の山の間隔は、どちらも 1/sin60° = 1.155
#let fig-fronts = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let u = 0.95
  let gap = 1 / calc.sin(60deg) * u
  rect((-3.7, -2.1), (3.7, 0), fill: c.gray-l, stroke: none)
  for n in range(-3, 4) {
    let x = n * gap
    // 上：波面の向きは (cos60, sin60)。下：(−cos45, −sin45)
    let s1 = calc.min(2.1 / calc.sin(60deg), (3.7 - x) / calc.cos(60deg))
    let s2 = calc.min(2.1 / calc.sin(45deg), (x + 3.7) / calc.cos(45deg))
    line((x, 0), (x + s1 * calc.cos(60deg), s1 * calc.sin(60deg)), stroke: 0.9pt + c.blue)
    line((x, 0), (x - s2 * calc.cos(45deg), -s2 * calc.sin(45deg)), stroke: 0.9pt + c.orange)
    circle((x, 0), radius: 0.055, fill: c.ink, stroke: none)
  }
  line((-3.7, 0), (3.7, 0), stroke: 1.1pt + c.ink)
  line((0, -2.1), (0, 2.1), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
  arr((-2.1 * calc.sin(60deg), 2.1 * calc.cos(60deg)), (0, 0), color: c.blue, w: 1.6pt)
  arr((0, 0), (2.4 * calc.sin(45deg), -2.4 * calc.cos(45deg)), color: c.orange, w: 1.6pt)
  arc((0, 0), start: 90deg, stop: 150deg, radius: 0.5, anchor: "origin", stroke: 0.6pt + c.ink)
  arc((0, 0), start: -90deg, stop: -45deg, radius: 0.6, anchor: "origin", stroke: 0.6pt + c.ink)
  let tag(p, body) = content(p, box(fill: white, inset: 1.5pt, radius: 2pt, body))
  tag((-0.62, 0.98), lab(size: 8pt)[$60 degree$])
  tag((0.42, -0.95), lab(size: 8pt)[$45 degree$])
  content((3.85, 1.1), anchor: "west", lab(size: 8pt, fill: c.blue)[真空：波長 $lambda_1$])
  content((3.85, -1.1), anchor: "west", lab(size: 8pt, fill: c.orange)[金属：波長 $0.82 lambda_1$])
})

// 図3：内側から表面に着く、運動エネルギー 20 eV の電子。0°と15°は出ていき（15°は外で 31°）、45°は出られず、外の波は減っていく
#let fig-escape = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((-4.6, -2.0), (5.0, 0), fill: c.gray-l, stroke: none)
  line((-4.6, 0), (5.0, 0), stroke: 1.1pt + c.ink)
  let L = 1.7
  for (x, a, b, col, tin, tout) in ((-3.5, 0deg, 0deg, c.blue, [$0 degree$], [$0 degree$]), (-0.6, 15deg, 31.17deg, c.blue, [$15 degree$], [$31 degree$])) {
    line((x, -1.9), (x, 1.6), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    arr((x - L * calc.sin(a), -L * calc.cos(a)), (x, 0), color: col, w: 1.2pt)
    arr((x, 0), (x + 1.45 * calc.sin(b), 1.45 * calc.cos(b)), color: col, w: 1.2pt)
    content((x - L * calc.sin(a) - 0.12, -1.45), anchor: "east", lab(size: 8pt, fill: col, tin))
    content((x + 1.45 * calc.sin(b) + 0.2, 1.15), anchor: "west", lab(size: 8pt, fill: col, tout))
  }
  let x = 2.9
  line((x, -1.9), (x, 1.6), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  arr((x - L * calc.sin(45deg), -L * calc.cos(45deg)), (x, 0), color: c.red, w: 1.2pt)
  line((x, 0), (x + L * calc.sin(45deg), -L * calc.cos(45deg)), stroke: (paint: c.red, thickness: 1.0pt, dash: "dashed"), mark: (end: "stealth", fill: c.red, scale: 0.55))
  content((x - 1.32, -1.15), anchor: "east", lab(size: 8pt, fill: c.red)[$45 degree$])
  // 外の確率密度（横へのびるほど大きい）
  line(..range(0, 41).map(i => { let y = 1.45 * i / 40; (x + 0.95 * calc.exp(-y / 0.4), y) }), stroke: 1.1pt + c.red)
  content((x + 0.55, 0.62), anchor: "west", lab(size: 8pt, fill: c.red)[$|psi|^2$ が減る])
  content((-4.5, 0.25), anchor: "west", lab(size: 8pt)[真空])
  content((-4.5, -0.28), anchor: "west", lab(size: 8pt)[金属])
})

#solution([1], level: "hyojun", title: [速くなるのに、法線に近づく：電子の屈折], aim: [境目にそった波数がつながることから、波の曲がる向きを決めること。曲がり方を決めるのが波長（位相速度）で、粒子の速さ（群速度）ではないことを説明すること。], fuda: "38-1, 38-3, 38-4, 24-1", back: [第1節の光電効果、第3節の位相速度と群速度、第4節の一定のポテンシャルの中の波、第24巻第1節のスネルの法則])[
  #plan[
    境目の両側で、角振動数 $omega$ は同じです（エネルギーが同じだからです）。変わるのは波数の大きさです。境目の上で2つの波の山がいつも重なっているためには、面にそった波数の成分が等しくなければなりません。これで向きが決まります。

    (2) は、同じ $omega$ で波数が何倍になるかから、$omega \/ k$ と $ℏ k \/ m$ を別々に計算します。(3) は、面にそった成分がつながることを、逆向きに使います。
  ]
  #solve[
    #strong[(1)]　波数の大きさは、$ℏ^2 k^2 \/ (2 m) = E - V$ から決まります。真空では $E - V = 30$~eV、金属の中では $30 + 15 = 45$~eV です。波数の比は、次のとおりです。
    $ k_2 / k_1 = sqrt((E + U) / E) = sqrt(45 / 30) = sqrt(1.5) approx 1.22 $

    境目にそった向きを $x$ とします。境目の上では、2つの波の位相は $k_(1 x) x - omega t$ と $k_(2 x) x - omega t$（それに定数）です。この差がどの $x$ でも同じであるためには、$k_(1 x) = k_(2 x)$ でなければなりません。法線からの角で書くと
    $ k_1 sin theta_1 = k_2 sin theta_2 quad "より" quad sin theta_1 = sqrt((E + U) / E) sin theta_2 $
    です。スネルの法則と同じ形で、$sqrt(1.5)$ が屈折率にあたります。
    $ sin theta_2 = (sin 60 degree) / sqrt(1.5) = sqrt((3 \/ 4) / (3 \/ 2)) = 1 / sqrt(2) quad "より" quad theta_2 = 45 degree $

    図2が、両側の波面です。境目の上の山の間隔（黒い点）は、どちらの側から見ても $lambda_1 \/ sin 60 degree$ です。金属の中では波長が $1 \/ 1.22 = 0.82$ 倍に縮むので、同じ間隔で並ぶには、波面が境目に対してねる、つまり進む向きが法線に近づくことになります。

    粒子とみると、面に垂直な力は、面にそった運動量を変えません。運動量の大きさは $p = sqrt(2 m (E - V))$ なので
    $ sqrt(2 m E) sin theta_1 = sqrt(2 m (E + U)) sin theta_2 $
    で、同じ式になります。$p = ℏ k$ なので、波数の成分がつながることと、運動量の成分が変わらないことは、同じことなのです。
    #zu([2], fig-fronts, [両側の波面（青と橙の線）と、進む向き（矢印）。境目の上では、2つの波の山（黒い点）がいつも重なっている。])
    #kotae[$theta_2 = 45 degree$（$sin theta_1 = sqrt((E + U) \/ E) sin theta_2$）。波面は図2。粒子とみても、面にそった運動量が変わらないことから同じ式。]

    #strong[(2)]　角振動数 $omega = E \/ ℏ$ は両側で同じで、波数が 1.22 倍です。位相速度は $omega \/ k$、群速度は粒子の速さ $ℏ k \/ m$ です。したがって、位相速度は $1 \/ 1.22 approx 0.82$ 倍に減り、群速度は 1.22 倍に増えます。

    波が曲がる向きを決めるのは、境目の上に並ぶ山の間隔、つまり波長です。振動数が同じなら、波長が短くなることは、位相速度が小さくなることと同じです。金属の中の電子の波も、ガラスの中の光も、位相速度が小さくなり、波長が縮みます。だから、どちらも法線に近づきます。

    「速くなった」のは群速度、つまり粒子の速さのほうです。電子では、波長が短いほど運動量が大きく、速さも大きくなります。光を粒の速さの感覚で「遅くなったから近づく」と覚えていると、電子で食いちがって見えます。正しくは「波長が縮んだから近づく」です。
    #kotae[位相速度は約 0.82 倍、群速度は約 1.22 倍。曲がり方を決めるのは波長（位相速度）で、粒子の速さではないので、食いちがいはない。]

    #strong[(3)]　金属の中の運動エネルギーが 20 eV なので、エネルギーは $E = 20 - 15 = 5$~eV です。外側での運動エネルギーは 5 eV になります。(1) と同じように、面にそった波数の成分は変わりません。内側の角を $theta$、外側の角を $theta'$ とすると
    $ sqrt(20) sin theta = sqrt(5) sin theta' quad "より" quad sin theta' = 2 sin theta $
    です。$sin theta' <= 1$ でなければならないので、$sin theta < 1 \/ 2$、つまり $theta < 30 degree$ の電子だけが外へ出られます。

    外へ向かう向きの全体は半球で、立体角は $2 pi$ です。$30 degree$ より内側の割合は
    $ (2 pi (1 - cos 30 degree)) / (2 pi) = 1 - sqrt(3) / 2 approx 0.13 $
    です。残りの約 87% は、外へ向かっていても出られません。

    $theta = 45 degree$ では、面にそった運動に使われるエネルギーが $20 sin^2 45 degree = 10$~eV で、これは外側でも変わりません。外側のエネルギーは 5 eV しかないので、法線の向きの成分 $k_z$ について
    $ (ℏ^2 k_z^2) / (2 m) = 5 - 10 = -5 "eV" $
    です。$k_z^2$ が負なので、$k_z = ii kappa$ とおくと、波は法線の向きに $ee^(-kappa z)$ と減ります（増えるほうの $ee^(kappa z)$ は、どこまでも続く真空では使えません）。
    $ kappa = sqrt(5 / 0.0381) space "nm"^(-1) approx 11.5 space "nm"^(-1), quad 1 / (2 kappa) approx 0.044 "nm" $
    外側の波は、面にそって進みながら、面から離れるとすぐに消えます（図3の右）。
    #zu([3], fig-escape, [内側から表面に着く、運動エネルギー 20 eV の電子。$0 degree$ と $15 degree$ の電子は外へ出るが、$45 degree$ の電子は出られず、外側の確率密度は面から離れると減っていく。])
    #kotae[$30 degree$ より小さい電子。割合は約 0.13。$45 degree$ では、外側の確率密度は指数関数 $ee^(-2 kappa z)$ で減り、約 0.044 nm で $1 \/ ee$。]

    #strong[(4)]　外へ出た電子の運動エネルギーは $20 - 15 = 5$~eV で、向きによりません。変わるのは、そのうちどれだけが法線の向きの運動に使われているかです。面にそった分 $20 sin^2 theta$ は境目で変わらないので、法線の向きの分は
    $ 5 - 20 sin^2 theta quad ("eV") $
    です。$theta = 0$ なら 5 eV のすべて、$theta = 15 degree$ なら $sin^2 15 degree = (1 - cos 30 degree) \/ 2 approx 0.067$ なので約 3.7 eV です。

    平行な板のあいだの電場は、面に垂直です。押し返す力も面に垂直で、減らせるのは法線の向きの分だけです。$theta = 15 degree$ の電子は、まだ横に動いていても、約 3.7 V で板に届かなくなります。最後まで届くのは、5 eV のすべてを法線の向きの運動に使っている、$theta = 0$ の電子です。

    光電効果の阻止電圧も、電流が0になるときの電圧なので、最後まで届く電子、つまりまっすぐ出てきた、いちばんエネルギーの大きい電子で決まります。だから $e V_0$ は、その電子の運動エネルギー $K_"max"$ に等しくなります。
    #kotae[どの向きでも 5 eV。最後まで届くのは、法線の向きにまっすぐ出た電子（5 V まで）。押し返す電圧は、法線の向きの運動の分しか減らせないから。]
  ]
  #verify(
    unit: [$sqrt((E + U) \/ E)$ は、エネルギーどうしの比の平方根なので単位がなく、屈折率と同じです。$kappa$ は $sqrt("eV" \/ ("eV·nm"^2))$ で $"nm"^(-1)$ です。],
    limit: [$U -> 0$ とすると $theta_2 = theta_1$ で、曲がりません。(3) で $U -> 0$ とすると、どの向きの電子も出られます。金属の中の運動エネルギーが $U$ と同じ 15 eV まで下がると、出られる範囲は $0 degree$ に縮みます。],
    number: [(3) の $30 degree$ を、法線の向きの運動だけで確かめます。その分のエネルギーは $20 cos^2 30 degree = 15$~eV で、ちょうど $U$ と同じです。法線の向きの運動だけで、$U$ の段を上れるかどうかの境目になっています。],
  )
  #pitfall[
    #slip([(1) で「速さが 1.22 倍なので、$sin theta$ も 1.22 倍」と考え、$sin theta_2 = 1.22 sin 60 degree$ とする], [光で「速さ」と呼んでいたのは位相速度です。電子では、粒子の速さは群速度で、位相速度とは逆に変わります。], [$1.22 times 0.866 approx 1.06$ で、1をこえてしまいます。角が決まらないことで気づけます。])
    #slip([(3) で「運動エネルギー 20 eV は $U = 15$~eV より大きいので、どの向きでも出られる」とする], [段を上るのに使えるのは、法線の向きの運動の分だけです。面にそった運動の分は、境目で変わりません。], [$theta = 45 degree$ で、外側の $sin theta'$ が $2 times 0.707 approx 1.41$ になり、1をこえます。])
    #slip([(3) の割合を、角の比 $30 degree \/ 90 degree approx 0.33$ とする], [法線に近い向きほど、同じ角の幅がしめる立体角は小さくなります。], [向きを球面の上の点と考えると、$30 degree$ の内側は小さな丸い帽子の形で、半球の3分の1もないことが見てとれます。])
  ]
  #further[
    エネルギーの基準をずらすと、$omega$ が変わり、位相速度の値そのものは変わります。けれども $omega$ は両側で同じだけ変わるので、比の 0.82 倍と、曲がる角は変わりません。測れるのは、波長と向きのほうです。また、$V$ が急に変わる境目では、エネルギーが足りていても、波の一部がはね返ります。その割合は、第39巻第1節「階段ポテンシャル」で計算します。
  ]
]
