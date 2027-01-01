#import "/template/companion.typ": *
#import "/template/common/figs.typ": *
#import "@preview/cetz:0.5.3"

// 図2：±d の線電荷の等ポテンシャル線（k = 1.4, 2, 3.2 とその逆数、虚軸）。k = 2 の円が D = 2.5a の導線の表面。右は w 平面
#let fig2 = {
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let d = 0.9
    let st = (paint: c.blue, thickness: 0.9pt)
    line((-3.0, 0), (3.1, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
    line((0, -1.75), (0, 1.85), stroke: st)
    for k in (1.5, 2, 3.2) {
      let xc = d * (k * k + 1) / (k * k - 1)
      let r = 2 * d * k / (k * k - 1)
      for s in (1, -1) {
        if k == 2 {
          circle((s * xc, 0), radius: r, fill: luma(228), stroke: (paint: c.ink, thickness: 1.5pt))
        }
      }
    }
    for k in (1.5, 3.2) {
      let xc = d * (k * k + 1) / (k * k - 1)
      let r = 2 * d * k / (k * k - 1)
      for s in (1, -1) {
        if k == 1.5 {
          // 図の枠（|x| ≤ 3、|y| ≤ 1.75）の中だけを描く
          let pts = range(181).map(i => (s * (xc + r * calc.cos(180deg + (i - 90) * 1deg)), r * calc.sin(180deg + (i - 90) * 1deg)))
          line(..pts.filter(p => calc.abs(p.at(1)) <= 1.75), stroke: st)
        } else {
          circle((s * xc, 0), radius: r, stroke: (paint: c.blue, thickness: 0.9pt, dash: "dashed"))
        }
      }
    }
    for s in (1, -1) {
      circle((s * d, 0), radius: 0.055, fill: if s > 0 { c.red } else { c.blue }, stroke: none)
      line((s * 1.5 * 1, -0.06), (s * 1.5 * 1, 0.06), stroke: (paint: c.ink, thickness: 0.7pt))
    }
    content((0.95, -0.72), anchor: "north", lab(size: 8pt, fill: c.red)[$d$])
    line((0.93, -0.7), (d, -0.09), stroke: (paint: c.sub, thickness: 0.4pt))
    content((1.75, -0.72), anchor: "north", lab(size: 8pt)[$D \/ 2$])
    line((1.72, -0.7), (1.51, -0.09), stroke: (paint: c.sub, thickness: 0.4pt))
    content((2.5, 1.0), anchor: "south-west", lab(size: 8pt)[$k = 2$])
    content((0.08, 1.85), anchor: "west", lab(size: 8pt, fill: c.blue)[$k = 1$])
  })
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let R = 1.9
    circle((0, 0), radius: 2.12, fill: luma(228), stroke: none)
    circle((0, 0), radius: R, fill: white, stroke: (paint: c.ink, thickness: 1.5pt))
    circle((0, 0), radius: R / 4, fill: luma(228), stroke: (paint: c.ink, thickness: 1.5pt))
    circle((0, 0), radius: R / 2, stroke: (paint: c.blue, thickness: 0.9pt))
    circle((R / 2, 0), radius: 0.06, fill: c.orange, stroke: none)
    content((R / 2 + 0.07, 0.03), anchor: "south-west", lab(size: 8pt, fill: c.orange)[$w = 1$])
    content((0, -R + 0.06), anchor: "south", lab(size: 8pt)[$abs(w) = k$])
    content((-0.3, 1.1), anchor: "south", lab(size: 8pt)[$abs(w) = 1 \/ k$])
    line((-0.2, 1.1), (-0.12, 0.47), stroke: (paint: c.sub, thickness: 0.4pt))
  })
  set text(size: 9pt)
  grid(columns: 2, column-gutter: 9mm, row-gutter: 5pt, align: center + horizon,
    pa, pb,
    [(a) $z$ 平面], [(b) $w$ 平面])
}

#solution([3], level: "hatten", title: [平行な2本の導線の静電容量], aim: [等ポテンシャル線を導体の表面に取りかえて、太さのある導線の場を、線電荷の場から作ること。見積もりのずれの向きを、理由から言えること。], fuda: "25-2, 25-4, 25-13, 18-2", back: [第4節の線電荷の複素ポテンシャル、第13節の「写して解く手順」、第18巻第2節の静電容量と同軸の円筒])[
  #plan[
    導線の表面では静電ポテンシャルが一定です。だから、線電荷の場の等ポテンシャル線の1本が、導線の断面の円とぴったり重なれば、線電荷の場が、そのまま導線の外の場になります。

    (1) で円の中心と半径を出し、(2) で、中心を $D \/ 2$、半径を $a$ に合わせて、$d$ と $k$ を決めます。(3) では、比 $k$ が $w$ の絶対値そのものであることに注目します。
  ]
  #solve[
    #strong[(1)]　点 $z_0$ を通る線電荷 $lambda$ の複素ポテンシャルは $-(lambda \/ 2 pi epsilon_0) log(z - z_0)$ です。2本を足すと、次のようになります。
    $ Phi = -lambda / (2 pi epsilon_0) (log(z - d) - log(z + d)) $
    静電ポテンシャルは実部です。$op("Re") log w = ln abs(w)$ を使います。
    $ V = op("Re") Phi = lambda / (2 pi epsilon_0) ln abs(z + d) / abs(z - d) = lambda / (2 pi epsilon_0) ln k $
    だから、等ポテンシャル線は、2点 $-d$、$d$ からの距離の比 $k$ が一定の線です。$k = 1$ なら、2点から等しい距離にある点の集まりで、虚軸です。

    $k != 1$ のとき、$abs(z + d)^2 = k^2 abs(z - d)^2$ を $x$、$y$ で書きます。
    $ (x + d)^2 + y^2 = k^2 {(x - d)^2 + y^2} $
    右辺から左辺を引いて整理し、両辺を $k^2 - 1$ で割ります。
    $ x^2 + y^2 - 2 d (k^2 + 1) / (k^2 - 1) x + d^2 = 0 $
    $x$ について平方完成すると、円の式になります。
    $ (x - d (k^2 + 1) / (k^2 - 1))^2 + y^2 = d^2 ((k^2 + 1)^2 - (k^2 - 1)^2) / (k^2 - 1)^2 = ((2 d k) / (k^2 - 1))^2 $
    最後の等号では、$(k^2 + 1)^2 - (k^2 - 1)^2 = 4 k^2$ を使いました。$k > 1$ なら中心は右側にあり、$k < 1$ なら左側にあります。$k$ を $1 \/ k$ に取りかえると、中心の符号だけが変わるので、左右の円は虚軸について対称です。

    #kotae[$k = 1$ は虚軸。$k != 1$ は円で、中心は実軸の上の $d (k^2 + 1) \/ (k^2 - 1)$、半径は $2 d k \/ abs(k^2 - 1)$。]

    #strong[(2)]　#strong[導線に合わせる]　$k > 1$ の円を右の導線の表面に、$1 \/ k$ の円を左の導線の表面に重ねます。条件は、中心と半径についての2つの式です。
    $ d (k^2 + 1) / (k^2 - 1) = D / 2, quad (2 d k) / (k^2 - 1) = a $
    1つ目を2つ目で割ると $d$ が消えて、$(k^2 + 1) \/ (2 k) = D \/ (2 a)$ です。これは $k$ の2次方程式 $k^2 - (D \/ a) k + 1 = 0$ で、2つの解の積は1です。1より大きいほうを選びます。
    $ k = D / (2 a) + sqrt((D / (2 a))^2 - 1) $
    また、中心の位置の2乗から半径の2乗を引くと、$(k^2 + 1)^2 - 4 k^2 = (k^2 - 1)^2$ なので、ちょうど $d^2$ になります。だから $d = sqrt((D \/ 2)^2 - a^2)$ です。$d < D \/ 2$ なので、線電荷の位置は、導線の中心より内側へ寄っています（図2(a)）。

    #strong[この場が答えになる理由]　線電荷は2本とも導線の中にあるので、導線の外には電荷がなく、場は湧き出しも渦もありません。2本の表面では静電ポテンシャルが一定です。表面を囲む円を通る流束は、中の線電荷の分なので、それぞれの導線の電荷は $plus.minus lambda$ です。導体の全電荷を決めた問題の解は1つなので、これが導線の外の場です。

    #strong[静電容量]　静電ポテンシャルは、右の表面で $(lambda \/ 2 pi epsilon_0) ln k$、左の表面で $(lambda \/ 2 pi epsilon_0) ln(1 \/ k)$ です。差は $(lambda \/ pi epsilon_0) ln k$ です。$lambda$ をこの差で割ります。
    $ C = (pi epsilon_0) / (ln k) = (pi epsilon_0) / (ln(D \/ (2 a) + sqrt((D \/ (2 a))^2 - 1))) $

    #strong[一様に広がったままの見積もり]　表面に一様に広がった電荷が外に作る場は、中心に集めた線電荷の場と同じです。右の導線の表面で、自分の電荷による静電ポテンシャルは、どこでも $-(lambda \/ 2 pi epsilon_0) ln a$ です。

    左の導線の電荷 $-lambda$ による静電ポテンシャル $(lambda \/ 2 pi epsilon_0) ln abs(z + D \/ 2)$ は、右の表面の上では場所によって違います。けれども、右の導線の中には左の電荷がないので、この静電ポテンシャルは、右の円の内側で調和関数です。円周の上の平均は中心の値に等しく、$(lambda \/ 2 pi epsilon_0) ln D$ です。

    2つを足すと、右の表面の平均は $(lambda \/ 2 pi epsilon_0) ln(D \/ a)$ です。左は符号が逆なので、差は $(lambda \/ pi epsilon_0) ln(D \/ a)$ で、見積もりは次のようになります。
    $ C' = (pi epsilon_0) / (ln(D \/ a)) $

    #strong[比べる]　$D = 2.5 a$ では $D \/ (2 a) = 1.25$、$sqrt(1.25^2 - 1) = 0.75$ なので、$k = 2$、$d = 0.75 a$ です。$pi epsilon_0 approx 2.78 times 10^(-11)$~F/m を使います。
    $ C = (pi epsilon_0) / (ln 2) approx 4.0 times 10^(-11) "F/m", quad C' = (pi epsilon_0) / (ln 2.5) approx 3.0 times 10^(-11) "F/m" $
    比は $C' \/ C = 0.693 \/ 0.916 approx 0.76$ で、見積もりは正しい値より約 24% 小さくなります。

    #strong[ずれの向き]　逆符号の電荷は引き合うので、本当の電荷は、2本の導線が向かい合う側へ寄ります。線電荷の位置が中心より内側にあるのは、その表れです。逆符号の電荷が近づくと、同じ $lambda$ でも、2本の静電ポテンシャルの差は小さくなり、$C$ は大きくなります。

    エネルギーでも言えます。導体の中の電荷は、静電エネルギーがいちばん小さくなるように並びます。単位長さあたりの静電エネルギーは、本当の並び方では $lambda^2 \/ (2 C)$、一様な並び方では $lambda^2 \/ (2 C')$ です（電荷が一様なので、静電ポテンシャルの平均だけが式に残ります）。前のほうが小さいので、いつも $C > C'$ です。式でも、$k < D \/ a$ なので $ln k < ln(D \/ a)$ です。

    #zu([2], fig2, [$D = 2.5 a$ の場合。(a) 太い円（$k = 2$）が導線の表面。青は、同じ線電荷の場の、ほかの等ポテンシャル線（破線は導線の中にあり、導線の場としては使わない）。(b) $w = (z + d) \/ (z - d)$ で写した先。導線の外は、同じ中心をもつ2つの円のあいだに写る。$w = 1$ は $z$ 平面の遠くにあたる。])

    #kotae[$C = pi epsilon_0 \/ ln[D \/ (2 a) + sqrt((D \/ (2 a))^2 - 1)]$、見積もりは $C' = pi epsilon_0 \/ ln(D \/ a)$。$D = 2.5 a$ では $4.0 times 10^(-11)$~F/m と $3.0 times 10^(-11)$~F/m で、見積もりは約 24% 小さい。電荷が向かい合う側に寄るので、正しい値のほうが大きい。]

    #strong[(3)]　#strong[写した先]　$abs(w) = abs(z + d) \/ abs(z - d)$ は、(1) の $k$ そのものです。右の導線の表面は円 $abs(w) = k$ へ、左の表面は円 $abs(w) = 1 \/ k$ へ写ります（この $k$ は (2) で決めた値です）。2本の導線の外では、比はこの2つの値のあいだにあるので、行き先は輪 $1 \/ k < abs(w) < k$ です。

    $w = (z + d) \/ (z - d)$ を $z$ について解くと $z = d (w + 1) \/ (w - 1)$ です。$w$ を決めると $z$ が1つに決まるので、重ならずに写ります。$w = 1$ だけは対応する $z$ がなく、$z$ 平面の限りなく遠くにあたります。

    #strong[静電容量]　正則な写像で写すと、対応する点での $Phi$ の値は変わりません。だから、2つの導体の静電ポテンシャルの差も、導体から出る電気力線の束（$op("Im") Phi$ の変わり方）も、写す前と同じです。束は電荷を $epsilon_0$ で割ったものなので、$C$ も変わりません。

    写した先は、半径 $1 \/ k$ と $k$ の、同じ軸の円筒のあいだです。同軸の円筒の単位長さあたりの静電容量は、$2 pi epsilon_0$ を、半径の比の対数で割ったものです。
    $ C = (2 pi epsilon_0) / (ln(k \/ (1 \/ k))) = (2 pi epsilon_0) / (ln k^2) = (pi epsilon_0) / (ln k) $
    (2) と一致します。

    #strong[面の上の導線]　2本の導線の場では、虚軸の上で静電ポテンシャルが0です。そこで、虚軸の位置に平らな導体の面を置いても、右側の場は変わりません。右側だけを見れば、面から高さ $H = D \/ 2$ にある1本の導線の場です。

    #par(justify: false)[導線の電荷は同じ $lambda$ で、面との静電ポテンシャルの差は、2本のときの半分の $(lambda \/ 2 pi epsilon_0) ln k$ です。だから、静電容量は2倍になります。$D \/ (2 a) = H \/ a$ を入れます。]
    $ C_"面" = (2 pi epsilon_0) / (ln((H + sqrt(H^2 - a^2)) \/ a)) $

    #kotae[輪 $1 \/ k < abs(w) < k$ へ写り、同軸の円筒の静電容量 $2 pi epsilon_0 \/ ln k^2$ が (2) と一致する。面の上の導線では $2 pi epsilon_0 \/ ln[(H + sqrt(H^2 - a^2)) \/ a]$。]
  ]
  #verify(
    unit: [$epsilon_0$ の単位は F/m で、対数の中は長さの比なので単位がありません。$C$ の単位は F/m で、単位長さあたりの静電容量です。],
    limit: [$D -> 2 a$（2本がふれ合う）では $k -> 1$、$ln k -> 0$ で、$C$ は限りなく大きくなります。$D$ が $a$ よりずっと大きいと $k approx D \/ a$ で、見積もり $C'$ と同じになります。$D = 20 a$ で、もう差は 0.1% 以下です。],
    number: [$D = 2.5 a$ で、右の導線の表面の2点を調べます。左の導線にいちばん近い $x = 0.25 a$ では $k = (0.25 + 0.75) \/ (0.75 - 0.25) = 2$、いちばん遠い $x = 2.25 a$ では $k = 3.0 \/ 1.5 = 2$ です。同じ値なので、表面は等ポテンシャルです。],
  )
  #pitfall[
    #slip([線電荷を、導線の中心 $plus.minus D \/ 2$ に置く], [等ポテンシャルの円の中心は、線電荷の位置とはずれています。], [$D = 2.5 a$ では、2点 $-D \/ 2$、$D \/ 2$ からの距離の比が、表面のいちばん近い点で 1.5、いちばん遠い点で 3.5 になります。表面が等ポテンシャルになっていません。])
    #slip([右の導線の静電ポテンシャルだけで $lambda$ を割る], [静電容量を決めるのは、2本の導線のあいだの差です。], [$D = 2.5 a$ で $8.0 times 10^(-11)$~F/m と、2倍になります。これは、まん中に面を置いた (3) の答えと同じ式で、2本の導線の答えとは違うはずだと気づけます。])
    #slip([2次方程式の、1より小さい解を $k$ に選ぶ], [右の導線は $+lambda$ なので、静電ポテンシャルが正、つまり $k > 1$ の側です。], [$ln k < 0$ となり、$C$ が負（$D = 2.5 a$ で $-4.0 times 10^(-11)$~F/m）になります。])
  ]
  #further[
    太さの違う2本の導線や、中心のずれた2つの円筒のあいだでも、$plus.minus d$ をうまく選ぶと、同じ関数で、中心のそろった輪に写せます。表面にあたる2つの円の比を $k_1$、$k_2$（$k_1 > k_2$）とすると、静電容量は $2 pi epsilon_0 \/ ln(k_1 \/ k_2)$ です。
  ]
]
