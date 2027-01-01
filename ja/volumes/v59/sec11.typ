#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図11.1：ひずみテンソルの成分の意味。(a) x の向きの伸び ε_xx = Δℓ/ℓ。(b) ずれ：x の向きの辺と y の向きの辺が
// それぞれ角 φ ずつ傾き、直角が 2φ = 2ε_xy だけ小さくなる（回転を含まない対称なずれ）。
#let fig111 = {
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let s = 1.5
    rect((0, 0), (s, s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    rect((0, 0), (s * 1.3, s), stroke: (paint: c.blue, thickness: 1pt))
    arr((s * 1.3 + 0.1, s / 2), (s * 1.3 + 0.6, s / 2), color: c.red, w: 0.9pt, s: 0.45)
    arr((-0.1, s / 2), (-0.6, s / 2), color: c.red, w: 0.9pt, s: 0.45)
    line((0, -0.25), (s, -0.25), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.3))
    content((s / 2, -0.32), anchor: "north", lab(size: 7.5pt, fill: c.sub)[$ell$])
    line((s, -0.25), (s * 1.3, -0.25), stroke: (paint: c.blue, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.blue, scale: 0.3))
    content((s * 1.15, -0.32), anchor: "north", lab(size: 7.5pt, fill: c.blue)[$Delta ell$])
  })
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let s = 1.5
    let t = 0.22
    rect((0, 0), (s, s), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    line((0, 0), (s, s * t), (s * (1 + t), s * (1 + t)), (s * t, s), close: true, stroke: (paint: c.blue, thickness: 1pt))
    arc((0, 0), start: 0deg, stop: calc.atan(t) * 1, radius: 0.75, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
    arc((0, 0), start: 90deg - calc.atan(t), stop: 90deg, radius: 0.75, anchor: "origin", stroke: (paint: c.orange, thickness: 0.7pt))
    content((0.70, -0.12), anchor: "north", lab(size: 7.5pt, fill: c.orange)[$phi$])
    content((-0.06, 0.74), anchor: "east", lab(size: 7.5pt, fill: c.orange)[$phi$])
  })
  grid(columns: (auto, auto), column-gutter: 1.4cm, row-gutter: 4pt, align: center + bottom,
    pa, pb,
    text(size: 9pt)[(a) 伸び（$epsilon_(x x) = Delta ell slash ell$）], text(size: 9pt)[(b) ずれ（直角が$2 phi = 2 epsilon_(x y)$だけ減る）])
}

// 図11.2：(a) 曲げた棒。中立面（破線）は長さが変わらず、外側の層は伸び、内側の層は縮む。
// (b) 断面の応力の分布 σ = E y / R（中立面からの距離 y に比例し、外側は引っぱり、内側は押し）。
#let fig112 = {
  let pa = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let R = 2.0
    let h = 0.56
    let th0 = 50deg
    let th1 = 130deg
    let P(r, th) = (r * calc.cos(th), r * calc.sin(th))
    let arcpts(r) = range(0, 41).map(i => P(r, th0 + (th1 - th0) * i / 40))
    line(..arcpts(R + h / 2), stroke: (paint: c.ink, thickness: 1pt))
    line(..arcpts(R - h / 2), stroke: (paint: c.ink, thickness: 1pt))
    line(P(R - h / 2, th0), P(R + h / 2, th0), stroke: (paint: c.ink, thickness: 1pt))
    line(P(R - h / 2, th1), P(R + h / 2, th1), stroke: (paint: c.ink, thickness: 1pt))
    line(..arcpts(R), stroke: (paint: c.sub, thickness: 0.6pt, dash: "dashed"))
    // 曲がりの中心と半径
    line((0, 0), P(R - h / 2, th0), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    line((0, 0), P(R - h / 2, th1), stroke: (paint: c.sub, thickness: 0.4pt, dash: "dotted"))
    circle((0, 0), radius: 0.035, fill: c.sub, stroke: none)
    content((0.45, 0.75), anchor: "east", lab(size: 7.5pt, fill: c.sub)[$R$])
    content(P(R + h / 2 + 0.12, 90deg), anchor: "south", lab(size: 7.5pt, fill: c.red)[外側は伸びる])
    content(P(R - h / 2 - 0.25, 90deg), anchor: "north", lab(size: 7.5pt, fill: c.blue)[内側は縮む])
    content(P(R + 0.08, th1 + 4deg), anchor: "east", lab(size: 7.5pt, fill: c.sub)[中立面])
  })
  let pb = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let h = 1.4
    line((0, -h / 2), (0, h / 2), stroke: (paint: c.ink, thickness: 1pt))
    line((-1.0, 0), (1.0, 0), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
    for k in range(-3, 4) {
      if k != 0 {
        let y = k * h / 7
        let col = if k > 0 { c.red } else { c.blue }
        arr((0, y), (1.1 * y / (h / 2) * 0.9, y), color: col, w: 0.8pt, s: 0.35)
      }
    }
    line((-0.9, -0.9 * (h / 2) / 0.99), (0.9, 0.9 * (h / 2) / 0.99), stroke: (paint: c.sub, thickness: 0.5pt))
    content((1.15, 0.5), anchor: "west", lab(size: 7.5pt, fill: c.red)[引っぱり])
    content((-1.15, -0.5), anchor: "east", lab(size: 7.5pt, fill: c.blue)[押し])
    content((0.08, h / 2 + 0.05), anchor: "south", lab(size: 7.5pt)[$sigma = E y slash R$])
    arr((-1.5, 0.0), (-1.5, 0.55), color: c.sub, w: 0.5pt, s: 0.3)
    content((-1.5, 0.6), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$y$])
  })
  grid(columns: (auto, auto), column-gutter: 1.4cm, row-gutter: 4pt, align: center + bottom,
    pa, pb,
    text(size: 9pt)[(a) 曲げた棒], text(size: 9pt)[(b) 断面の応力])
}

#opener(no: 11, title: [弾性体], subtitle: [ひずみと応力をフックの法則で結ぶ])

#goals(time: [90〜110分],
  [変位の場から#strong[ひずみテンソル]を作り、伸び・ずれ・体積の変化を読み取れる],
  [等方的な固体で#strong[連続体のフックの法則]を2つの#strong[弾性定数]で表し、ヤング率・ポアソン比・剛性率・体積弾性率の関係を導ける],
  [フックの法則を使い、つり合いだけでは決まらない力や棒の曲げにくさを求められる],
)

#prereq[#box[第2節]（応力テンソル）、#box[第7節]（ひずみ速度、粘性の応力）、#box[第13巻第7節]（2#sym.wj;階のテンソル）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

ここまでは流れる連続体を扱ってきました。固体も、力を加えると少し変形し、力を除くともとに戻ります（弾性）。

ばねのフックの法則は「伸びは力に比例する」でしたが、固体の中では、引っぱると横に縮み、ずらすと角がゆがみ、押しつぶすと体積が減ります。

この節では、変形をテンソルで表し、#box[第7節]で流体の粘性の応力を書いたのと同じ考え方で、応力と変形の比例の法則を作ります。

#recall(src: [#box[第2・7節]、#box[第13巻第7節]])[
  - 応力テンソル（#box[第2節]）：法線が$hat(bold(n))$の面に、単位面積あたり$t_i = sum_j sigma_(i j) n_j$の力がはたらき、$sigma_(i j)$は対称です。体積あたりの力は$f_i = sum_j partial sigma_(i j) slash partial x_j$で、静止した流体では$sigma_(i j) = -p delta_(i j)$です。
  - ひずみ速度と粘性の応力（#box[第7節]）：速度の勾配を、対称な部分$e_(i j)$（変形）と反対称な部分（回転）に分けました。どの向きにも同じ流体では、主軸の座標で係数を比べて、粘性の応力が$2 eta e_(i j)$（縮まないとき）になることを導きました。
  - 2#sym.wj;階のテンソル（#box[第13巻第7節]）：座標を回すと$T' = R T R^upright(T)$と変わる量です。対称なテンソルには、対角になる座標（主軸）があります。
]

#part[ひずみテンソル]

#step(1, [変位の場と、長さの変化])[
  固体の中で、はじめ$bold(r)$にあった点が$bold(r) + bold(u)(bold(r))$に動くとします。$bold(u)$を変位の場と呼びます。近くの2#sym.wj;点の差$dif bold(r)$は、変形のあと$dif bold(r) + dif bold(u)$になり、$dif u_i = sum_j (partial u_i slash partial x_j) dif x_j$です。

  #box[第7節]の速度の勾配と同じく、変位の勾配を対称な部分と反対称な部分に分けます。
  $ (partial u_i) / (partial x_j) = epsilon_(i j) + omega_(i j), quad epsilon_(i j) = 1/2 ((partial u_i) / (partial x_j) + (partial u_j) / (partial x_i)), quad omega_(i j) = 1/2 ((partial u_i) / (partial x_j) - (partial u_j) / (partial x_i)) $
  変形が小さく、勾配の2#sym.wj;乗を無視できるとき、2#sym.wj;点の距離の2#sym.wj;乗の変化は
  $ |dif bold(r) + dif bold(u)|^2 - |dif bold(r)|^2 approx 2 dif bold(r) dot dif bold(u) = 2 sum_(i, j) (partial u_i) / (partial x_j) dif x_i dif x_j = 2 sum_(i, j) epsilon_(i j) dif x_i dif x_j $
  です（反対称な$omega_(i j)$は、$i$と$j$を入れかえた項と打ち消し合います）。長さを変えるのは対称な部分だけで、反対称な部分は小さな回転です。
]

#definition(title: [定義　ひずみテンソル])[
  変位の場$bold(u)$から作った対称なテンソル
  $ epsilon_(i j) = 1/2 ((partial u_i) / (partial x_j) + (partial u_j) / (partial x_i)) $
  を、#strong[ひずみテンソル]（strain tensor）と呼びます。
]

#readeq[
  - #strong[伸び]：$epsilon_(x x)$は、$x$の向きの線分がもとの長さの何倍だけ伸びたかです。図11.1の（a）に示します。
  - #strong[ずれ]：$epsilon_(x y)$は、はじめ直角だった$x$と$y$の向きの線分のなす角が、小さくなる角の半分です。図11.1の（b）に示します。
  - #strong[体積]：対角成分の和$sum_k epsilon_(k k) = nabla dot bold(u)$は、体積が何倍だけ増えたかです。
  - #strong[大きさ]：次元のない数です。鋼がもとに戻る範囲では、$10^(-3)$ほどまでです。
]

#zu("11.1", fig111, [ひずみテンソルの成分の意味（破線が変形の前）。（a） $x$の向きに伸びると$epsilon_(x x) = Delta ell slash ell$。（b） 2~つの辺が角$phi$ずつ傾くずれでは、直角が$2 phi$だけ小さくなり、$epsilon_(x y) = phi$。])

#part[連続体のフックの法則]

#step(2, [どの向きにも同じ固体])[
  ガラスや、たくさんの小さな結晶が入りまじった金属のように、どの向きにも同じ性質をもつ固体で、応力がひずみに比例するとします。

  #box[第7節]と同じく、$epsilon$の主軸の座標をとり、成分を$epsilon_1$、$epsilon_2$、$epsilon_3$とします。固体がどの向きにも同じなら、応力も同じ主軸をもち、1~つめの主軸の向きの成分は
  $ sigma_1 = A epsilon_1 + B (epsilon_2 + epsilon_3) = (A - B) epsilon_1 + B (epsilon_1 + epsilon_2 + epsilon_3) $
  の形です。#box[第7節]の縮まない流体とちがい、固体の変形では体積が変わるので、$epsilon_1 + epsilon_2 + epsilon_3 = sum_k epsilon_(k k)$の項は残ります。

  $A - B = 2 mu$、$B = lambda$と書くと、$delta_(i j)$と$sum_k epsilon_(k k)$は座標を回しても変わらないので、どの座標でも次の形になります。
]

#definition(title: [定義　連続体のフックの法則])[
  どの向きにも同じ固体で、小さな変形の応力とひずみは
  $ sigma_(i j) = lambda (sum_k epsilon_(k k)) delta_(i j) + 2 mu epsilon_(i j) $
  で結ばれます。これを#strong[連続体のフックの法則]（Hooke's law）と呼びます。
]

#definition(title: [定義　弾性定数])[
  応力とひずみを結ぶ比例の係数を、#strong[弾性定数]（elastic constants）と呼びます。

  一般の結晶では$sigma_(i j) = sum_(k, l) C_(i j k l) epsilon_(k l)$で、向きによって性質がちがうため、独立な係数が最大で21~個あります（立方体の形の結晶では3~個。数え方はこの巻では扱いません）。

  どの向きにも同じ固体では、ラメの定数と呼ばれる$lambda$と$mu$の2~つだけです。
]

#step(3, [引っぱり、ずらし、押しつぶす])[
  #strong[引っぱり]：細長い棒を$x$の向きに引っぱり、$sigma_(x x) = sigma$、ほかの応力を0とします。対称性から$epsilon_(y y) = epsilon_(z z)$です。$sigma_(y y) = lambda (epsilon_(x x) + 2 epsilon_(y y)) + 2 mu epsilon_(y y) = 0$から
  $ epsilon_(y y) = -lambda / (2 (lambda + mu)) epsilon_(x x) $
  で、横に縮みます。これを$sigma_(x x)$の式に入れると$sigma = E epsilon_(x x)$の形になり（確認問題11.2）
  $ E = (mu (3 lambda + 2 mu)) / (lambda + mu), quad nu_"P" = -epsilon_(y y) / epsilon_(x x) = lambda / (2 (lambda + mu)) $
  です。$E$をヤング率、$nu_"P"$をポアソン比と呼びます（この節の$nu_"P"$は、#box[第7節]の動粘性率$nu$とは別の量です）。

  #strong[ずらし]：$epsilon_(x y)$だけがあると、$sigma_(x y) = 2 mu epsilon_(x y)$です。直角が小さくなる角は$2 epsilon_(x y)$なので、$mu$は「ずれの応力$div$ずれの角」で、剛性率と呼びます。

  #strong[押しつぶす]：どの向きからも圧力$p$をかけると、$sigma_(i j) = -p delta_(i j)$で、対称性から$epsilon_(i j) = (sum_k epsilon_(k k) slash 3) delta_(i j)$です。フックの法則から$-p = (lambda + 2 mu slash 3) sum_k epsilon_(k k)$なので、体積の変化の割合は$-p slash K$、$K = lambda + 2 mu slash 3$です。$K$を体積弾性率と呼びます。
]

#readeq[
  - #strong[意味]：2~つの弾性定数で、ヤング率・ポアソン比・剛性率・体積弾性率の4~つが決まります。逆に$E$と$nu_"P"$からは、$mu = E slash (2 (1 + nu_"P"))$、$K = E slash (3 (1 - 2 nu_"P"))$です。
  - #strong[単位]：$lambda$、$mu$、$E$、$K$は応力と同じPa、$nu_"P"$は次元のない数です。
  - #strong[大きさ]：鋼のヤング率は$E approx 2.0 times 10^(11)$~Pa、ポアソン比は$nu_"P" approx 0.29$で、剛性率は$mu approx 7.8 times 10^(10)$~Pa、体積弾性率は$K approx 1.6 times 10^(11)$~Paです。ゴムは$nu_"P"$がほぼ0.5で、引っぱっても体積がほとんど変わりません。
  - #strong[範囲]：$K > 0$、$mu > 0$から、#h(1.2pt)$-1 < nu_"P" < 1 slash 2$です。
]

#example("read-14",split:false,title: [鋼の針金を引っぱる])[
  長さ2.0~m、直径1.0~mmの鋼の針金に、10~kgのおもりをつるします。断面積は$pi (0.50 times 10^(-3))^2 = 7.9 times 10^(-7) space "m"^2$、応力は重さ98~Nを断面積でわった$1.2 times 10^8$~Paです。

  ひずみは$sigma slash E approx 6.2 times 10^(-4)$で、針金は$2.0 times 6.2 times 10^(-4)$~m $approx 1.2$~mm伸びます。直径は$nu_"P" times 6.2 times 10^(-4) times 1.0$~mm $approx 1.8 times 10^(-4)$~mmだけ細くなります。
]

#part[フックの法則を使う]

#step(4, [つり合いだけでは決まらない力])[
  長さ$L$、断面積$A$の棒の両端を、動かない2~つの壁に固定します。左の壁から$a$の点に、右向きの力$P$を加えます（右の部分の長さは$b = L - a$）。

  左の部分は引っぱられて張力$T_1$、右の部分は押されて$C_2$の力を受け、加えた点のつり合いは$T_1 + C_2 = P$です。

  式は1~つで未知数は2~つなので、つり合いだけでは決まりません。

  棒の全体の長さは変わらないので、左の部分の伸び$T_1 a slash (E A)$と、右の部分の縮み$C_2 b slash (E A)$は等しくなります。$T_1 a = C_2 b$とつり合いの式から
  $ T_1 = (P b) / L, quad C_2 = (P a) / L $
  です。力を加えた点に近い壁ほど、大きな力を受けます。変形のしかたの条件を加えると、つり合いだけでは決まらない力が決まります。
]

#step(5, [曲げた棒の硬さ])[
  まっすぐな棒を、半径$R$の円弧に曲げます（図11.2）。棒の中には、長さの変わらない面（中立面）があり、そこから外側へ$y$の層は、長さが$(R + y) slash R$~倍になるので、ひずみは$y slash R$、応力は$E y slash R$です。

  棒を曲げるだけで、引っぱりも押しもしないので、断面全体の力は$integral (E y slash R) dif A = 0$で、中立面は断面の重心を通ります。応力が中立面のまわりに作るモーメントは
  $ M = integral y (E y) / R dif A = (E I) / R, quad I = integral y^2 dif A $
  です。棒を曲げにくくする硬さは$E I$で、幅$w$、厚さ$h$の長方形の断面では$I = integral_(-h slash 2)^(h slash 2) y^2 w dif y = w h^3 slash 12$です。幅が同じなら、硬さは厚さ$h$の3#sym.wj;乗に比例します。
]

#zu("11.2", fig112, [（a）半径$R$に曲げた棒。中立面（破線）は長さが変わらず、外側の層は伸び、内側の層は縮む。（b）断面の応力は、中立面からの距離$y$に比例する。])

#stuck[
  #qa(
    [流体の粘性の応力（#box[第7節]）と、固体のフックの法則は、どこがちがうのですか。],
    [形は同じで、比例する相手がちがいます。粘性の応力は変形の速さ（ひずみ速度）に、弾性の応力は変形そのもの（ひずみ）に比例します。だから、流体は力を加え続けると流れ続け、固体は変形したところで止まります。もう1~つ、縮まない流体では体積の変化の項がありませんでしたが、固体では$lambda$の項として残ります。],
  )
  #qa(
    [ひずみテンソルの$epsilon_(x y)$は、なぜ直角の変化の「半分」なのですか。],
    [$epsilon_(x y)$を対称なテンソルの成分として決めたからです。$x$の向きの辺が$partial u_y slash partial x$、$y$の向きの辺が$partial u_x slash partial y$だけ傾き、直角は両方の和だけ小さくなります。$epsilon_(x y)$はその和の半分です。],
  )
]

#misread[
  「引っぱると伸びるだけで、太さは変わらない」は誤りです。ポアソン比の分だけ横に縮みます。鋼（$nu_"P" approx 0.29$）では、体積は$(1 - 2 nu_"P") epsilon_(x x) approx 0.42 epsilon_(x x)$の割合で増えます。

  体積が変わらないのは、$nu_"P" = 1 slash 2$のゴムのような物質だけです。
]

#summary[ひずみ$epsilon_(i j)$は変位の勾配の対称な部分で、伸び・ずれ・体積の変化を表します。\ どの向きにも同じ固体では、$sigma_(i j) = lambda (sum_k epsilon_(k k)) delta_(i j) + 2 mu epsilon_(i j)$です。]

#part[確認問題]

#exercise("s11.1", [11.1])[
  次の変位の場のひずみテンソルと、反対称な部分$omega_(i j)$を求めなさい（$alpha$、$gamma$、$theta$は小さな定数）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$bold(u) = (alpha x, 0, 0)$。体積は何倍だけ増えますか。],
    [(2)　$bold(u) = (gamma y, 0, 0)$。ずれの部分と、回転の部分に分けて説明しなさい。],
    [(3)　$bold(u) = (-theta y, theta x, 0)$。この変位は何を表しますか。],
  )
]

#exercise("s11.2", [11.2])[
  弾性定数の関係を導きます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ3の引っぱりで、$sigma_(x x) = E epsilon_(x x)$の$E$が$mu (3 lambda + 2 mu) slash (lambda + mu)$になることを示しなさい。],
    [(2)　$mu = E slash (2 (1 + nu_"P"))$と$K = E slash (3 (1 - 2 nu_"P"))$を確かめなさい。],
    [(3)　鋼（$E = 2.0 times 10^(11)$~Pa、$nu_"P" = 0.29$）の深さ10~kmの海の底（圧力$1.0 times 10^8$~Pa）での体積の変化の割合を求めなさい。],
  )
]

#exercise("s11.3", [11.3])[
  つり合いだけでは決まらない力と、曲げの硬さを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　重さの無視できるまっすぐで硬い板を、同じ3~本の柱（位置$0$、$L slash 2$、$L$）で支え、位置$L slash 4$に重さ$P$をのせます。柱の縮みは柱が受ける力に比例し、板はまっすぐなまま傾くとして、3~本の柱が受ける力を求めなさい。],
    [(2)　幅3.0~cm、厚さ1.0~mmの定規を、平らな向きで曲げるときと、立てた向きで曲げるときの、曲げの硬さ$E I$の比を求めなさい。],
    [(3)　ステップ4で$a = b = L slash 2$とし、左の部分の断面積を$A$、右の部分を$2 A$にします。2~つの壁が受ける力を求めなさい。],
  )
]

#deepdive[
  棒が曲がると、中立面の点は$y$の向きに$u_y (x)$だけずれます。曲がりが小さい棒では$1 slash R approx upright(d)^2 u_y slash upright(d) x^2$で、細い部分の力とモーメントのつり合いをたどると、曲げの硬さが生む単位長さあたりの力は$-E I thin partial^4 u_y slash partial x^4$になります。

  太い弦や金属の棒が振動するとき、この項のせいで倍音の振動数が整数倍からずれます。フックが「伸びは力に比例する」を発表したのは1678~年で、連続体の弾性の方程式は、1820~年代にナビエとコーシーがまとめました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ひずみテンソルを作り、伸び・ずれ・体積の変化を読み取れる], [ステップ1、定義（ひずみテンソル）、式を読む（1~つめ）、図11.1、手が止まりやすいところ（2~つめ）、確認問題11.1]),
  ([フックの法則を弾性定数で書き、4~つの弾性率の関係を導ける], [ステップ2・3、定義（フックの法則、弾性定数）、式を読む（2~つめ）、#study-ref("read-14")[解説例「鋼の針金を引っぱる」]、手が止まりやすいところ（1~つめ）、よくある誤解、確認問題11.2]),
  ([つり合いだけでは決まらない力と、曲げた棒の硬さを求められる], [ステップ4・5、図11.2、確認問題11.3]),
)

#nextsec([第12節　音波])[
  流体と固体を伝わる音を、運動方程式と、圧力やフックの法則から導きます。固体では、押し縮める波とずらす波が、ちがう速さで伝わります。
]
]
