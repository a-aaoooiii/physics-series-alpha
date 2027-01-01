#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図12.1：空気の中を x の向きに進む音。上：はじめ等間隔だった空気の層（縦線）が、変位 u = U sin(kx − ωt) で
// 動き、密な部分と疎な部分ができる。下：圧力の変化 p' = −ρ c² ∂u/∂x は、密な部分で正、疎な部分で負。
#let fig121 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let L = 8.0
  let A = 0.22
  let k = 2 * calc.pi / 4.0
  // 上：空気の層
  for i in range(0, 41) {
    let x0 = i * L / 40
    let x = x0 + A * calc.sin(k * x0)
    line((x, 1.1), (x, 2.1), stroke: (paint: c.blue, thickness: 0.7pt))
  }
  // u = A sin(kx₀) なので、密になるのは cos(kx₀) < 0 の x ≈ 2、6、疎になるのは x ≈ 0、4、8
  for (x, t) in ((0.15, [疎]), (2.0, [密]), (4.0, [疎]), (6.0, [密]), (7.85, [疎])) {
    content((x, 2.2), anchor: "south", lab(size: 7.5pt, fill: c.sub)[#t])
  }
  // 下：圧力の変化
  line((0, 0), (L + 0.3, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((L + 0.35, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  line(..range(0, 81).map(i => { let x = L * i / 80; (x, -0.55 * calc.cos(k * x)) }), stroke: (paint: c.red, thickness: 1pt))
  content((0.05, 0.62), anchor: "west", lab(size: 8pt, fill: c.red)[$p'$])
  arr((L - 1.0, 2.9), (L, 2.9), color: c.ink, w: 0.8pt, s: 0.4)
  content((L - 1.05, 2.9), anchor: "east", lab(size: 7.5pt)[進む向き])
})

// 図12.2：固体を x の向きに進む平面波。(a) 縦波：変位が進む向き（押し縮める波）。(b) 横波：変位が進む向きに垂直（ずらす波）。
#let fig122 = {
  let panel(kind) = cetz.canvas(length: 1cm, {
    import cetz.draw: *
    let L = 4.6
    let k = 2 * calc.pi / 2.3
    let A = 0.16
    for i in range(0, 24) {
      let x0 = i * L / 23
      for j in range(0, 4) {
        let y0 = j * 0.38
        let (x, y) = if kind == "L" { (x0 + A * calc.sin(k * x0), y0) } else { (x0, y0 + A * calc.sin(k * x0)) }
        circle((x, y), radius: 0.035, fill: c.blue, stroke: none)
      }
    }
    arr((L - 0.9, 1.55), (L - 0.1, 1.55), color: c.ink, w: 0.8pt, s: 0.4)
  })
  grid(columns: (auto, auto), column-gutter: 1.0cm, row-gutter: 4pt, align: center,
    panel("L"), panel("T"),
    text(size: 9pt)[(a) 縦波（$c_"L" = sqrt((lambda + 2 mu) slash rho)$）], text(size: 9pt)[(b) 横波（$c_"T" = sqrt(mu slash rho)$）])
}

#opener(no: 12, title: [音波], subtitle: [押し縮めの小さなゆらぎが、波動方程式に従って伝わる])

#goals(time: [80〜100分],
  [流体の連続の式・オイラー方程式・圧力と密度の関係を、小さなゆらぎについて1#sym.wj;次まで書き、波動方程式と音速（#strong[音波]）を導ける],
  [空気の音速を、熱の出入りのない変化で求め、平面波の圧力・速度・強さの関係を使える],
  [フックの法則から固体の運動方程式を作り、縦波と横波の速さを導ける],
)

#prereq[#box[第1節]（流体の連続の式）、#box[第3節]（オイラー方程式）、#box[第11節]（フックの法則）、#box[第11巻第5・10節]（定在波、3~次元の波動方程式）、#box[第36巻第6節]（比熱比）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

声や楽器の音は、空気の圧力と密度の小さなゆらぎが伝わる波です。#box[第11巻]では、空気の中の音が3~次元の波動方程式に従うと述べましたが、その理由と、速さを決めるものは確かめていませんでした。

この節では、流体の基本の式から音の波動方程式を導き、空気の音速を求めます。最後に、同じ考えを固体に使い、地震の波のように、押し縮める波とずらす波の2~種類が伝わることを見ます。

#recall(src: [#box[第1・3・11節]、#box[第11巻第5・10節]、#box[第36巻第6節]])[
  - 流体の連続の式とオイラー方程式（#box[第1・3節]）：連続の式は$partial rho slash partial t + nabla dot (rho bold(v)) = 0$、運動方程式は$rho thin upright(D) bold(v) slash upright(D) t = -nabla p + rho bold(g)$です。気体では、熱の出入りのない変化で$p prop rho^gamma$のような、圧力と密度の関係を加えます（$gamma$は比熱比で、定圧と定積のモル熱容量の比です。#box[第36巻第6節]）。
  - フックの法則（#box[第11節]）：どの向きにも同じ固体では、$sigma_(i j) = lambda (nabla dot bold(u)) delta_(i j) + 2 mu epsilon_(i j)$です（#h(1.2pt)$sum_k epsilon_(k k) = nabla dot bold(u)$）。体積弾性率は$K = lambda + 2 mu slash 3$でした。
  - 3~次元の波動方程式（#box[第11巻第10節]）：$partial^2 u slash partial t^2 = c^2 nabla^2 u$の解は、速さ$c$で進む平面波$a cos(bold(k) dot bold(r) - omega t)$（$omega = c |bold(k)|$。#box[第11巻]の$v$）や球面波です。
  - 定在波（#box[第11巻第5節]）：両端の条件（固定端で$u = 0$、自由端で$partial u slash partial x = 0$）を満たす波は、とびとびの波長だけが許されます。
]

#part[流体の中の音]

#step(1, [小さなゆらぎについて1#sym.wj;次まで書く])[
  静止した一様な流体（密度$rho_0$、圧力$p_0$）に、小さなゆらぎが加わったとします。
  $ rho = rho_0 + rho', quad p = p_0 + p' $
  $rho'$、$p'$と速度$bold(v)$（はじめは0）は小さいので、それらの2~つの積を無視します（重力は、静水圧の分を除いて無視できるとします）。連続の式とオイラー方程式は
  $ (partial rho') / (partial t) + rho_0 nabla dot bold(v) = 0, quad rho_0 (partial bold(v)) / (partial t) = -nabla p' $
  になります（$(bold(v) dot nabla) bold(v)$は小さな量の積なので消えます）。圧力は密度で決まるので、$p' = (dif p slash upright(d) rho)_0 rho'$と書け、$c^2 = (dif p slash upright(d) rho)_0$とおきます。
]

#step(2, [波動方程式を導く])[
  連続の式を$t$で微分し、オイラー方程式の発散を入れます。
  $ (partial^2 rho') / (partial t^2) = -rho_0 nabla dot (partial bold(v)) / (partial t) = nabla dot nabla p' = nabla^2 p' $
  $rho' = p' slash c^2$を入れると
  $ (partial^2 p') / (partial t^2) = c^2 nabla^2 p' $
  で、圧力のゆらぎは、速さ$c$の3~次元の波動方程式に従います。密度のゆらぎも同じ式に従います。
]

#definition(title: [定義　音波])[
  流体や固体の中を、圧力（応力）と密度（ひずみ）の小さなゆらぎが伝わる波を、#strong[音波]（sound wave）と呼びます。流体の音速は
  $ c = sqrt(((dif p) / (dif rho))_0) $
  です。
]

#step(3, [空気の音速])[
  音の振動はとても速く、圧縮されて温まった部分から、まわりへ熱が伝わるひまがありません。そのため、空気の変化は熱の出入りのない変化で、$p prop rho^gamma$（空気では$gamma = 1.40$）です。

  $dif p slash upright(d) rho = gamma p slash rho$なので
  $ c = sqrt((gamma p_0) / rho_0) $
  です。20~°C、1気圧の空気（$p_0 = 1.013 times 10^5$~Pa、$rho_0 = 1.204 "kg/m³"$）では
  $ c = sqrt((1.40 times 1.013 times 10^5) / 1.204) "m/s" med approx 343 "m/s" $
  で、測られる音速と合います。理想気体では$p slash rho = k_"B" T slash m$（$m$は分子1~つの質量）なので、$c = sqrt(gamma k_"B" T slash m)$で、音速は温度の平方根に比例し、圧力にはよりません。

  液体では、$dif p slash upright(d) rho = K slash rho$（$K$は体積弾性率）なので$c = sqrt(K slash rho_0)$で、水（$K = 2.2 times 10^9$~Pa）では約1.5~#box[km/s]です。
]

#zu("12.1", fig121, [$x$の向きに進む音。上：はじめ等間隔だった空気の層（縦線）が前後に動き、密な部分と疎な部分ができる。下：圧力の変化$p'$は、密な部分で正、疎な部分で負になる。])

#step(4, [平面波の圧力と速度])[
  $x$の向きに進む平面波$p' = P cos(k x - omega t)$（$omega = c k$）を考えます。オイラー方程式の$x$#sym.wj;成分$rho_0 thin partial v_x slash partial t = -partial p' slash partial x = k P sin(k x - omega t)$を$t$で積分すると
  $ v_x = (k P) / (rho_0 omega) cos(k x - omega t) = p' / (rho_0 c) $
  です。圧力が高いところで、空気は進む向きに動いています。圧力と速度の比$p' slash v_x = rho_0 c$を、媒質の音響インピーダンスと呼びます。

  圧力の力がする仕事の流れ（単位面積・単位時間あたりのエネルギー）は$p' v_x = p'^2 slash (rho_0 c)$で、その時間平均が音の強さ
  $ I = P^2 / (2 rho_0 c) $
  です。
]

#readeq[
  - #strong[意味]：音の強さは、圧力の振れ幅の2#sym.wj;乗に比例し、音響インピーダンスに反比例します。
  - #strong[単位]：$"Pa"^2 slash ("kg/m³" med times "m/s") = "W/m²"$です。
  - #strong[小さなゆらぎ]：$rho' slash rho_0 = p' slash (rho_0 c^2) = p' slash (gamma p_0)$なので、圧力の振れ幅が気圧よりずっと小さければ、1#sym.wj;次まで書いた近似はよく成り立ちます（#study-ref("read-15")[解説例「大きな音のゆらぎの大きさ」]）。
  - #strong[管の中の音]：閉じた端では空気が動けず（$v_x = 0$、変位の節）、開いた端では圧力が外と同じ（$p' = 0$）なので、#box[第11巻]の弦と同じように、とびとびの振動数で定在波ができます。
]

#example("read-15",split:false,title: [大きな音のゆらぎの大きさ])[
  圧力の振れ幅$P = 1.0$~Pa、振動数1.0~kHzの音は、すぐそばで聞く大きな声ほどです。空気の速さの振れ幅は$P slash (rho_0 c) = 1.0 slash (1.204 times 343)$~#box[m/s] $approx 2.4 times 10^(-3)$~#box[m/s]、変位の振れ幅はそれを$omega = 2 pi times 1000 space "s"^(-1)$でわった$3.9 times 10^(-7)$~mです。

  密度の変化の割合は$P slash (gamma p_0) approx 7 times 10^(-6)$で、ゆらぎはとても小さく、1#sym.wj;次の近似がよく成り立ちます。音の強さは$I = 1.0^2 slash (2 times 1.204 times 343) "W/m²" med approx 1.2 times 10^(-3) "W/m²"$です。
]

#part[固体の中の音]

#step(5, [固体の運動方程式])[
  固体の変位の場を$bold(u)$とします。フックの法則の応力から、体積あたりの力は
  $ f_i = sum_j (partial sigma_(i j)) / (partial x_j) = lambda (partial (nabla dot bold(u))) / (partial x_i) + mu sum_j (partial) / (partial x_j) ((partial u_i) / (partial x_j) + (partial u_j) / (partial x_i)) = (lambda + mu) (partial (nabla dot bold(u))) / (partial x_i) + mu nabla^2 u_i $
  です（3~つめの等号で$sum_j partial^2 u_j slash partial x_i partial x_j = partial (nabla dot bold(u)) slash partial x_i$を使いました）。したがって、運動方程式は
  $ rho (partial^2 bold(u)) / (partial t^2) = (lambda + mu) nabla (nabla dot bold(u)) + mu nabla^2 bold(u) $
  です。
]

#step(6, [縦波と横波])[
  $x$の向きに進む平面波で、$bold(u)$が$x$と$t$だけで決まるとします。#h(1.2pt)$nabla dot bold(u) = partial u_x slash partial x$なので、成分ごとに
  $ rho (partial^2 u_x) / (partial t^2) = (lambda + 2 mu) (partial^2 u_x) / (partial x^2), quad rho (partial^2 u_y) / (partial t^2) = mu (partial^2 u_y) / (partial x^2) $
  です（$u_z$も$u_y$と同じ）。変位が進む向きの縦波（押し縮める波）と、進む向きに垂直な横波（ずらす波）は、それぞれ
  $ c_"L" = sqrt((lambda + 2 mu) / rho), quad c_"T" = sqrt(mu / rho) $
  の速さで伝わります（図12.2）。$(lambda + 2 mu) slash mu = K slash mu + 4 slash 3 > 1$なので、いつも$c_"L" > c_"T"$です。

  流体はずれに逆らわない（$mu = 0$）ので、横波は伝わりません。このとき$lambda = K$なので、縦波の速さは$sqrt(K slash rho)$で、ステップ3の液体の音速と一致します。
]

#zu("12.2", fig122, [固体を右へ進む平面波で、点は固体の小さな部分の位置。（a）縦波は、進む向きに前後して、密な部分と疎な部分を作る。（b）横波は、進む向きに垂直にずれて、体積を変えない。])

#example("read-16",split:false,title: [鋼の中の音])[
  鋼の中の縦波と横波の速さを求めます。ヤング率は$E = 2.0 times 10^(11)$~Pa、ポアソン比は$nu_"P" = 0.29$、密度は$rho = 7.85 times 10^3 "kg/m³"$です。

  #box[第11節]の$mu$と$K$の式を$lambda + 2 mu = K + 4 mu slash 3$に入れると
  $ mu = E / (2 (1 + nu_"P")) approx 7.75 times 10^(10) "Pa", quad lambda + 2 mu = (E (1 - nu_"P")) / ((1 + nu_"P") (1 - 2 nu_"P")) approx 2.6 times 10^(11) "Pa" $
  です。
  $ c_"L" = sqrt((2.6 times 10^(11)) / (7.85 times 10^3)) "m/s" med approx 5.8 "km/s", quad c_"T" = sqrt((7.75 times 10^(10)) / (7.85 times 10^3)) "m/s" med approx 3.1 "km/s" $
  で、空気の音速の約17~倍と約9~倍です。
]

#stuck[
  #qa(
    [音の振動は速いのに、なぜ熱が伝わらないと言えるのですか。],
    [熱が伝わる距離は、時間$t$のあいだに$sqrt(D t)$ほど（$D$は熱拡散率。#box[第15巻第9節]）でした。空気では$D approx 2 times 10^(-5) "m²/s"$です。1~kHzの音の半周期$5 times 10^(-4)$~sでは$sqrt(D t) approx 0.1$~mmで、密な部分と疎な部分の間隔（半波長、約17~cm）よりずっと短いので、熱はほとんど移りません。],
  )
  #qa(
    [音の速さ$c$と、空気の速さ$v_x$は、どうちがうのですか。],
    [$c$は、密な部分という「形」が進む速さで、約343~#box[m/s]です。空気そのものは、その場で前後に$v_x$で動くだけで、#study-ref("read-15")[解説例「大きな音のゆらぎの大きさ」]でも、空気の速さは#box[数~mm/s]です。#box[第11巻]の弦で、波の形が進んでも弦の各点は上下に動くだけだったのと同じです。],
  )
]

#misread[
  「音速は、気圧が高いほど大きい」は誤りです。理想気体では$p_0 slash rho_0 = k_"B" T slash m$で、気圧を上げると密度も同じ割合で増えるので、$c = sqrt(gamma p_0 slash rho_0)$は温度だけで決まります。

  音速を変えるのは温度と、気体の種類（分子の質量と$gamma$）です。
]

#summary[圧力のゆらぎは波動方程式に従います。断熱変化での音速は$c = sqrt(upright(d) p slash upright(d) rho)$で、空気中では約343~#box[m/s]です。\ 固体には速さ$sqrt((lambda + 2 mu) slash rho)$の縦波と速さ$sqrt(mu slash rho)$の横波が伝わります。]

#exercise("E12-0", [音の強さを保って振動数を変える],kind:[例題])[
空気中を1~方向に進む正弦波の音の強さを一定に保ち、振動数を3~倍にしました。圧力、空気の速度、変位の振れ幅はそれぞれ何倍ですか。空気の密度と音速は一定です。
]

#part[確認問題]

#exercise("s12.1", [12.1])[
  気体と管の中の音を調べます（気体定数$R = 8.31$~#box[J/(mol·K)]）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　理想気体の音速を、モル質量$M$を使って$c = sqrt(gamma R T slash M)$と書けることを示し、0~°Cと30~°Cの空気の音速の比を求めなさい。],
    [(2)　ヘリウム（$gamma = 5 slash 3$、$M = 4.0 times 10^(-3)$~#box[kg/mol]）の20~°Cでの音速を求めなさい。],
    [(3)　長さ0.30~mの、一方の端を閉じた管の中の空気が共鳴します。閉じた端と開いた端で$p'$が満たす条件をオイラー方程式から書き、共鳴する振動数を低いほうから3~つ求めなさい（音速343~#box[m/s]、開いた端の補正は無視します）。],
  )
]

#exercise("s12.2", [12.2])[
  空気（$rho_0 = 1.204 "kg/m³"$、$c = 343$~#box[m/s]）と水の中の平面波を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　$p' = P cos(k x - omega t)$のとき、変位$u_x$を求め、$p' = -rho_0 c^2 thin partial u_x slash partial x$が成り立つことを確かめなさい。],
    [(2)　$x$だけによる小さなゆらぎで、連続の式とオイラー方程式を1#sym.wj;次まで書き、空気の速度$v_x$も、圧力と同じ速さ$c$の波動方程式に従うことを示しなさい。],
    [(3)　強さが$1.2 times 10^(-3) "W/m²"$の音が水（$rho_0 = 1.0 times 10^3 "kg/m³"$、$c = 1.5$~#box[km/s]）を進むとき、圧力と水の速さの振れ幅を求め、同じ強さの音が空気を進む場合と比べなさい。],
  )
]

#exercise("s12.3", [12.3])[
  固体と地球の中の音を調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ5の運動方程式の$x$#sym.wj;成分を、フックの法則から直接書いて確かめなさい。],
    [(2)　$c_"L" slash c_"T"$をポアソン比$nu_"P"$で表し、$nu_"P" = 0.25$のときの値を求めなさい。],
    [(3)　地震の縦波（P波、6.0~#box[km/s]）が届いてから10~s後に、横波（S波、3.5~#box[km/s]）が届きました。震源までの距離を求めなさい。],
  )
]

#deepdive[
  ニュートンは1687~年に、温度が変わらないとして音速を$sqrt(p_0 slash rho_0)$（20~°Cの空気で約290~#box[m/s]）と見積もり、測定より15%ほど小さくなりました。

  1816~年にラプラスが、熱の出入りのない変化として$sqrt(gamma)$~倍に直しました。地震の横波は、地球の中心近くの液体の層（外核）を通れません。

  地震計の記録で横波が届かない地域があることから、外核が液体であることがわかりました。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([小さなゆらぎについて1#sym.wj;次まで書き、波動方程式と音速を導ける], [ステップ1・2、定義（音波）、図12.1、確認問題12.1（1）・12.2（2）]),
  ([空気の音速を求め、平面波の圧力・速度・強さの関係を使える], [ステップ3・4、式を読む、#study-ref("read-15")[解説例「大きな音のゆらぎの大きさ」]、手が止まりやすいところ、よくある誤解、確認問題12.1（2）（3）・12.2（1）（3）]),
  ([固体の運動方程式から、縦波と横波の速さを導ける], [ステップ5・6、図12.2、#study-ref("read-16")[解説例「鋼の中の音」]、確認問題12.3]),
)

#nextsec([第60巻　プラズマ物理])[
  次の巻では、電子とイオンに分かれた気体（プラズマ）を扱います。電場や磁場の力を受けて流れる、電気を帯びた流体として、この巻の流体の式を広げます。
]
]
