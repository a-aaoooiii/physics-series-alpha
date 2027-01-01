#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図5.1：球面の θ・φ の格子（正射影、少し上から見下ろす）。同じ Δθ・Δφ（各 20°）の区画でも、
// 赤道の近く（青）は北極の近く（橙）より広い。面積は a² sin θ Δθ Δφ。
#let fig51 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let a = 1.7
  let tilt = 20deg
  // 球面上の点 (θ, φ) を、北極が手前に来るように x 軸のまわりに tilt だけ傾けて正射影する。
  // 返す値は（横, 縦, 奥行き）。奥行きが0以下の点が手前（見える側）。
  let proj(t, p) = {
    let X = a * calc.sin(t) * calc.cos(p)
    let Y = a * calc.sin(t) * calc.sin(p)
    let Z = a * calc.cos(t)
    (X, Y * calc.sin(tilt) + Z * calc.cos(tilt), Y * calc.cos(tilt) - Z * calc.sin(tilt))
  }
  let vis(t, p) = proj(t, p).at(2) <= 0.05
  circle((0, 0), radius: a, stroke: 0.8pt + c.ink)
  // 区画の塗り（手前側：y < 0 で見える側）
  let cell(t0, p0, col) = {
    let pts = ()
    for k in range(0, 11) { let p = proj(t0, p0 + k * 2deg); pts.push((p.at(0), p.at(1))) }
    for k in range(0, 11) { let p = proj(t0 + k * 2deg, p0 + 20deg); pts.push((p.at(0), p.at(1))) }
    for k in range(0, 11) { let p = proj(t0 + 20deg, p0 + 20deg - k * 2deg); pts.push((p.at(0), p.at(1))) }
    for k in range(0, 11) { let p = proj(t0 + 20deg - k * 2deg, p0); pts.push((p.at(0), p.at(1))) }
    line(..pts, close: true, fill: col, stroke: none)
  }
  cell(70deg, 240deg, c.blue.transparentize(50%))
  cell(10deg, 240deg, c.orange.transparentize(40%))
  // 緯線（θ = 10°, 30°, …, 170°）と経線（φ = 0°, 20°, …）：手前側だけ実線
  for tdeg in range(1, 18) {
    let t = tdeg * 10deg
    if calc.rem(tdeg, 2) == 1 {
      let pts = range(0, 73).map(k => proj(t, k * 5deg))
      for k in range(0, 72) {
        let p1 = pts.at(k)
        let p2 = pts.at(k + 1)
        if p1.at(2) <= 0 and p2.at(2) <= 0 {
          line((p1.at(0), p1.at(1)), (p2.at(0), p2.at(1)), stroke: 0.4pt + c.sub)
        }
      }
    }
  }
  for pdeg in range(0, 18) {
    let p = pdeg * 20deg
    let pts = range(0, 37).map(k => proj(k * 5deg, p))
    for k in range(0, 36) {
      let p1 = pts.at(k)
      let p2 = pts.at(k + 1)
      if p1.at(2) <= 0 and p2.at(2) <= 0 {
        line((p1.at(0), p1.at(1)), (p2.at(0), p2.at(1)), stroke: 0.4pt + c.sub)
      }
    }
  }
  let N = proj(0deg, 0deg)
  circle((N.at(0), N.at(1)), radius: 0.05, fill: c.ink, stroke: none)
  content((N.at(0) - 0.3, a + 0.08), anchor: "south-east", lab(size: 8pt)[北極])
  line((N.at(0) - 0.05, N.at(1) + 0.04), (N.at(0) - 0.32, a + 0.1), stroke: 0.4pt + c.ink)
  let pc1 = proj(80deg, 250deg)
  let pc2 = proj(20deg, 250deg)
  line((pc1.at(0) + 0.1, pc1.at(1)), (a + 0.25, -0.9), stroke: 0.4pt + c.blue)
  line((pc2.at(0) + 0.1, pc2.at(1)), (a + 0.25, 1.35), stroke: 0.4pt + c.orange)
  content((a + 0.3, -0.9), anchor: "west", lab(size: 7.5pt, fill: c.blue)[赤道の近くの区画])
  content((a + 0.3, 1.35), anchor: "west", lab(size: 7.5pt, fill: c.orange)[北極の近くの区画])
})

// 図5.2：座標の空間の小さな区画（Δx¹ × Δx²）。左右の辺を通って出入りする量は √g V¹ Δx²、上下の辺では √g V² Δx¹。
// 出ていく量の合計は ∂_i (√g V^i) Δx¹ Δx²。
#let fig52 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  rect((0, 0), (2.4, 1.6), stroke: 1pt + c.ink, fill: c.blue-l)
  content((1.2, 0.8), anchor: "center", lab(size: 8pt)[$Delta x^1 Delta x^2$])
  line((-0.9, 0.8), (-0.05, 0.8), stroke: 1.2pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.45))
  line((2.45, 0.8), (3.4, 0.8), stroke: 1.2pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.45))
  content((-0.95, 0.8), anchor: "east", lab(size: 7.5pt, fill: c.orange)[$(sqrt(g) V^1)_(x^1) Delta x^2$])
  content((3.45, 0.8), anchor: "west", lab(size: 7.5pt, fill: c.orange)[$(sqrt(g) V^1)_(x^1 + Delta x^1) Delta x^2$])
  line((1.2, -0.75), (1.2, -0.05), stroke: 1.2pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.45))
  line((1.2, 1.65), (1.2, 2.35), stroke: 1.2pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.45))
  content((1.3, -0.45), anchor: "west", lab(size: 7.5pt, fill: c.green)[$(sqrt(g) V^2)_(x^2) Delta x^1$])
  content((1.3, 2.05), anchor: "west", lab(size: 7.5pt, fill: c.green)[$(sqrt(g) V^2)_(x^2 + Delta x^2) Delta x^1$])
})

#opener(no: 5, title: [曲がった空間の体積と発散], subtitle: [計量の行列式で、どの座標でも同じ体積と発散を作る])

#goals(time: [70〜90~分],
  [$sqrt(abs(g)) dif^n x$が座標によらない#strong[不変体積要素]になることを示せる],
  [#strong[共変発散] $nabla_i V^i = (1 slash sqrt(g)) partial_i (sqrt(g) V^i)$を導き、ガウスの定理を一般の座標で書ける],
  [球座標と球面のラプラシアンを、計量から求められる],
)

#prereq[#box[第2節]（計量テンソル）、#box[第4節]（共変微分）、#box[第5巻]#sym.wj;#box[第7節]（ヤコビアン）、#box[第16巻]#sym.wj;#box[第5節]（曲線座標の発散）、#box[第15巻]#sym.wj;#box[第4節]（ガウスの定理）、#box[第8巻]#sym.wj;#box[第5節]・#box[第9巻]#sym.wj;#box[第2節]（行列式とトレース）、#box[第27巻]#sym.wj;#box[第1節]（球面調和関数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

物理の保存則は、「ある部分の中の量の変化は、境界を通る流れで決まる」という形をしています。式にすると、体積の積分と発散です。

ところが、座標の小さな区画$dif x^1 dots.c dif x^n$は、座標によって違う体積を表します。この節では、計量の行列式を使って、どの座標でも同じ体積を与える体積要素と、テンソルとして正しい発散を作ります。

一般相対論のエネルギーと運動量の保存も、この発散で書きます。

#recall(src: [#box[第2・4節]、#box[第5巻]#sym.wj;#box[第7節]、#box[第16巻]#sym.wj;#box[第5節]、#box[第15巻]#sym.wj;#box[第4節]])[
  - 計量と共変微分（#box[第2・4節]）：共変微分は$nabla_j V^k = partial_j V^k + Gamma^k_(j i) V^i$で、クリストッフェル記号は計量から次の式で決まります。
    $ Gamma^l_(i j) = 1 / 2 g^(l k) (partial_i g_(j k) + partial_j g_(i k) - partial_k g_(i j)) $
  - ヤコビアン（#box[第5巻]#sym.wj;#box[第7節]）：座標を取りかえると、体積要素は$dif^n x' = abs(J) dif^n x$と変わります（$J = det (partial x'^i slash partial x^j)$）。
  - 曲線座標の発散（#box[第16巻]#sym.wj;#box[第5節]）：直交曲線座標で、長さのある成分$E_i$について、次の式でした。
    $ op("div") bold(E) = 1 / (h_1 h_2 h_3) sum_i partial / (partial u_i) ((h_1 h_2 h_3) / h_i E_i) $
  - ガウスの定理（#box[第15巻]#sym.wj;#box[第4節]）：$integral_V op("div") bold(E) dif V = integral.cont_S bold(E) dot hat(bold(n)) dif S$です。
]

#part[不変体積要素]

#step(1, [計量の行列式の変わり方])[
  計量の行列式を$g = det(g_(i j))$と書きます。#box[第2節]の計量の変わり方は、#h(1.2pt)$partial x^i slash partial x'^k$を並べた行列を$M$として、成分の行列で$(g'_(k l)) = M^upright(T) (g_(i j)) M$と書けます。

  $M$は$partial x'^i slash partial x^j$の行列の逆行列（#box[第1節]）で$det M = 1 slash J$なので、行列式をとると
  $ g' = (det M)^2 g = g / J^2 $
  です。#h(1.2pt)$sqrt(abs(g'))$は$sqrt(abs(g))$の$1 slash abs(J)$~倍になり、$dif^n x'$は$abs(J)$~倍になるので、積は変わりません。
  $ sqrt(abs(g')) dif^n x' = sqrt(abs(g)) dif^n x $
]

#definition(title: [定義　不変体積要素])[
  計量の行列式$g$を使った$sqrt(abs(g)) dif^n x$を、#strong[不変体積要素]（invariant volume element）と呼びます。

  どの座標で計算しても、同じ領域には同じ体積を与えます。時空では$g < 0$なので、#h(1.2pt)$sqrt(-g)$を使います。
]

#readeq[
  - #strong[知っている体積要素に戻る]：平面の極座標では$sqrt(g) = r$で$r dif r dif phi$、球座標では$sqrt(g) = r^2 sin theta$、半径$a$の球面では$a^2 sin theta dif theta dif phi$です（#box[第3節]の面積要素と同じ）。慣性系の時空では$sqrt(-g) = 1$です。
  - #strong[同じ区画でも広さが違う]：球面の$Delta theta$、$Delta phi$が同じ区画は、$sin theta$に比例して、北極の近くほど狭くなります（図5.1）。
]

#zu("5.1", fig51, [球面の$theta$・$phi$の格子。$Delta theta$と$Delta phi$が同じ（各$20 degree$）区画でも、赤道の近く（青）は北極の近く（橙）より広い。面積は$a^2 sin theta Delta theta Delta phi$。])

#part[共変発散]

#step(2, [縮約したクリストッフェル記号])[
  共変微分の添字をそろえて足すと、#h(1.2pt)$nabla_i V^i = partial_i V^i + Gamma^i_(i k) V^k$です。思い出そうの式で$l = i$として足すと、$g^(i k)$が対称なので、#h(1.2pt)$partial_i g_(j k)$の項と$-partial_k g_(i j)$の項が打ち消し合い
  $ Gamma^i_(i k) = 1 / 2 g^(i l) partial_k g_(i l) $
  が残ります。一方、行列$A$の行列式は、小さな$delta A$について
  $ det(A + delta A) = det A det(I + A^(-1) delta A) approx det A (1 + op("tr")(A^(-1) delta A)) $
  と変わります。$det(I + epsilon B)$の$epsilon$の1~次の項は、対角成分の積から出る$epsilon op("tr") B$だけだからです。$A = g_(i j)$とすると、#h(1.2pt)$partial_k ln g = g^(i l) partial_k g_(i l)$です。したがって
  $ Gamma^i_(i k) = 1 / 2 partial_k ln abs(g) = partial_k ln sqrt(abs(g)) $
  です。積の微分$partial_i (sqrt(abs(g)) V^i) = sqrt(abs(g)) (partial_i V^i + V^k partial_k ln sqrt(abs(g)))$から、次の定理になります。
]

#theorem(title: [定理　共変発散])[
  反変ベクトルの場の発散は、次のように書けます。
  $ nabla_i V^i = 1 / sqrt(abs(g)) partial_i (sqrt(abs(g)) V^i) $
  これを、ベクトルの場の#strong[共変発散]（covariant divergence）と呼びます。共変微分を縮約したものなので、座標によらないスカラーです。
]

#step(3, [曲線座標の発散と同じ])[
  直交曲線座標では$sqrt(g) = h_1 h_2 h_3$で、反変成分と長さのある成分の関係は$V^i = E_i slash h_i$です（#box[第2節]）。定理に入れると
  $ nabla_i V^i = 1 / (h_1 h_2 h_3) sum_i partial / (partial u_i) ((h_1 h_2 h_3) / h_i E_i) $
  で、#box[第16巻]の式と一致します。#box[第16巻]の式は、計量の行列式から出ていたのです。
]

#step(4, [ガウスの定理])[
  共変発散を不変体積要素で積分すると、#h(1.2pt)$sqrt(abs(g))$が打ち消し合って
  $ integral nabla_i V^i sqrt(abs(g)) dif^n x = integral partial_i (sqrt(abs(g)) V^i) dif^n x $
  です。右辺は、座標の空間で、ふつうの発散の積分です。小さな区画では、$x^1$の向きの2~つの境界を通って出ていく量の差が$partial_1 (sqrt(abs(g)) V^1) Delta x^1 Delta x^2$になります（図5.2）。

  区画を足し合わせると、内側の境界の出入りは打ち消し合い、領域の外側の境界を通って出ていく量だけが残ります。

  $x^1$を一定にした境界の面からは、#h(1.2pt)$integral sqrt(abs(g)) V^1 dif x^2 dots.c dif x^n$が出ていきます。曲がった空間でも、「中の湧き出しの合計は、境界を通って出ていく量」が成り立ちます。
]

#zu("5.2", fig52, [座標の空間の小さな区画。左右の辺を通る量は$sqrt(g) V^1 Delta x^2$、上下の辺を通る量は$sqrt(g) V^2 Delta x^1$。出ていく量の合計は、#h(1.2pt)$partial_i (sqrt(g) V^i) Delta x^1 Delta x^2$になる。])

#part[ラプラシアン]

#step(5, [勾配の発散])[
  関数$f$の勾配の添字を上げた$g^(i j) partial_j f$の共変発散が、ラプラシアンです。
  $ nabla^2 f = nabla_i (g^(i j) partial_j f) = 1 / sqrt(abs(g)) partial_i (sqrt(abs(g)) g^(i j) partial_j f) $
  球座標では$sqrt(g) = r^2 sin theta$、$g^(i j) = op("diag")(1, 1 slash r^2, 1 slash (r^2 sin^2 theta))$なので
  $ nabla^2 f = 1 / r^2 partial_r (r^2 partial_r f) + 1 / (r^2 sin theta) partial_theta (sin theta partial_theta f) + 1 / (r^2 sin^2 theta) partial_phi^2 f $
  です。半径$a$の球面の上では、#h(1.2pt)$sqrt(g) = a^2 sin theta$、$g^(i j) = op("diag")(1 slash a^2, 1 slash (a^2 sin^2 theta))$なので、上の式の$r$を$a$にして、$r$の微分の項を除いたものになります。
]

#example("read-5",split:false,title: [球面の上のラプラシアン])[
  半径$a$の球面の上の関数$f = cos theta$のラプラシアンを求めます。#h(1.2pt)$partial_theta f = -sin theta$なので
  $ nabla^2 f = 1 / (a^2 sin theta) partial_theta (sin theta times (-sin theta)) = 1 / (a^2 sin theta) (-2 sin theta cos theta) = -2 / a^2 cos theta $
  です。$cos theta$は固有値$-2 slash a^2$の固有関数で、$l = 1$の球面調和関数と同じ形です。一般に、$l$の球面調和関数の固有値は$-l (l + 1) slash a^2$です（#box[第27巻]#sym.wj;#box[第1節]。$l = 2$は確認問題5.3）。
]

#stuck[
  #qa(
    [なぜ、$g$ではなく$abs(g)$を使うのですか。],
    [空間の計量の行列式は正ですが、時空の計量の行列式は負です（$eta$では$-1$）。根号の中を正にするためです。慣性系の時空では$sqrt(-g) = 1$で、$dif^4 x = c dif t dif x dif y dif z$がそのまま不変体積要素です。],
  )
]

#misread[
  「発散は、成分の偏微分を足した$partial_i V^i$でよい」は誤りです。それは$sqrt(abs(g))$が定数の座標（直交座標や斜めの座標）だけです。

  $x$の向きの一様なベクトルでは$partial_r V^r + partial_phi V^phi = -cos phi slash r$で、共変発散は$(1 slash r) partial_r (r cos phi) + partial_phi (-sin phi slash r) = 0$です。
]

#summary[不変体積要素$sqrt(abs(g)) dif^n x$と共変発散$(1 slash sqrt(abs(g))) partial_i (sqrt(abs(g)) V^i)$は、どの座標でも同じ値です。\ ラプラシアンも、計量から同じ形で書けます。]

#part[確認問題]

#exercise("s5.1", [5.1])[
  体積要素を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　平面の極座標で、ヤコビアン$J=det (partial x'^i slash partial x^j)$（$x'^1 = r$、$x'^2 = phi$、$x^1 = x$、$x^2 = y$）を求め、$g' = g slash J^2$から$g' = r^2$を確かめなさい（直交座標では$g = 1$）。],
    [(2)　球座標の不変体積要素を使って、半径$R$の球の体積を求めなさい。],
    [(3)　慣性系の円筒座標で角を$phi'=phi-Omega t$に取りかえます。一定の角速度$Omega$で回る座標$(t, r, phi', z)$の計量の行列式を求め、#h(1.2pt)$sqrt(-g)$が慣性系の円筒座標の$c r$と同じになることを確かめなさい。],
  )
]

#exercise("s5.2", [5.2])[
  共変発散を計算します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　極座標で$Gamma^i_(i r) = Gamma^r_(r r) + Gamma^phi_(phi r)$を求め、#h(1.2pt)$partial_r ln sqrt(g)$と一致することを確かめなさい。],
    [(2)　平面の極座標で、$V^r = 1 slash r$、$V^phi = 0$の場の共変発散を、$r > 0$で求めなさい。原点を中心とする円を通って出ていく量を、円の半径によらず求めなさい。],
    [(3)　平面の極座標で回る流れ（$V^r = 0$、$V^phi = 1$）の共変発散を求めなさい。],
  )
]

#exercise("s5.3", [5.3])[
  ラプラシアンを計算します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　勾配の共変発散から、平面の極座標のラプラシアンを求めなさい。],
    [(2)　半径$a$の球面の上で、$f = 3 cos^2 theta - 1$のラプラシアンを求め、固有値が$-l (l + 1) slash a^2$（$l = 2$）になることを確かめなさい。],
    [(3)　半径$a$の球面の上で、$f = sin theta cos phi$のラプラシアンを求めなさい。],
  )
]

#deepdive[
  ステップ4のガウスの定理とストークスの定理は、どちらも「微分形式」の言葉で、1~つの定理として書けます。

  一般相対論では、エネルギーと運動量の保存が、エネルギー運動量テンソルの共変発散が0になる形で書かれます（#box[第49巻]#sym.wj;#box[第1節]「物質のエネルギー運動量テンソル」）。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([不変体積要素が座標によらないことを示せる], [ステップ1、定義（不変体積要素）、式を読む、図5.1、手が止まりやすいところ、確認問題5.1]),
  ([共変発散を導き、ガウスの定理を一般の座標で書ける], [ステップ2〜4、定理（共変発散）、図5.2、よくある誤解、確認問題5.2]),
  ([球座標と球面のラプラシアンを計量から求められる], [ステップ5、#study-ref("read-5")[解説例「球面の上のラプラシアン」]、確認問題5.3]),
)

#nextsec([第6節　平行移動と測地線])[
  曲面の上で、ベクトルを「向きを変えないように」運ぶ方法（平行移動）を、共変微分で決めます。自分の向きを平行移動しながら進む曲線（測地線）の短い部分が、その両端を結ぶいちばん短い線になることを見ます。
]
]
