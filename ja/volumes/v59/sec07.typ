#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図7.1：平行な2枚の板のあいだの流れ（クエット流）。下の板は止まっていて、上の板は速さ U で動く。
// 速さは高さに比例し u(y) = U y / h。
#let fig71 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let h = 2.0
  let L = 5.2
  // 下の板（止まっている）
  line((-0.2, 0), (L, 0), stroke: (paint: c.ink, thickness: 1.4pt))
  for k in range(0, 18) {
    let x = -0.1 + k * 0.3
    line((x, 0), (x - 0.2, -0.2), stroke: (paint: c.sub, thickness: 0.5pt))
  }
  // 上の板（右へ動く）
  rect((-0.2, h), (L, h + 0.16), fill: luma(225), stroke: (paint: c.ink, thickness: 0.8pt))
  arr((3.6, h + 0.42), (4.6, h + 0.42), color: c.ink, w: 1pt, s: 0.5)
  content((4.68, h + 0.42), anchor: "west", lab(size: 8pt)[$U$])
  // 速さの分布
  let x0 = 0.8
  let s = 2.4
  line((x0, 0), (x0, h), stroke: (paint: c.sub, thickness: 0.5pt, dash: "dashed"))
  for y in (0.4, 0.8, 1.2, 1.6) {
    arr((x0, y), (x0 + s * y / h, y), color: c.blue, w: 0.9pt, s: 0.45)
  }
  line((x0, 0), (x0 + s, h), stroke: (paint: c.blue, thickness: 0.6pt))
  content((2.55, 0.85), anchor: "west", lab(size: 8pt, fill: c.blue)[$u(y) = U y slash h$])
  // 高さ h
  line((L - 0.35, 0.05), (L - 0.35, h - 0.05), stroke: (paint: c.sub, thickness: 0.5pt), mark: (start: "stealth", end: "stealth", fill: c.sub, scale: 0.35))
  content((L - 0.25, h / 2), anchor: "west", lab(size: 8pt, fill: c.sub)[$h$])
  // 軸
  arr((-0.7, 0.2), (-0.7, 1.0), color: c.sub, w: 0.5pt, s: 0.35)
  arr((-0.7, 0.2), (0.1, 0.2), color: c.sub, w: 0.5pt, s: 0.35)
  content((-0.7, 1.05), anchor: "south", lab(size: 7.5pt, fill: c.sub)[$y$])
  content((0.15, 0.2), anchor: "west", lab(size: 7.5pt, fill: c.sub)[$x$])
  content((2.5, -0.3), anchor: "north", lab(size: 8pt, fill: c.sub)[止まっている板])
})

// 図7.2：急に速さ U で動きだした壁の上の流れの速さ u(y, t)。∂u/∂t = ν ∂²u/∂y² の解 u/U = erfc(y / (2√(νt)))。
// 縦軸は y / √(ν t₁)、時刻 t₁、4t₁、16t₁。erfc は Abramowitz-Stegun 7.1.26 の近似（誤差 1.5e-7）で計算する。
#let erfc(x) = {
  let t = 1 / (1 + 0.3275911 * x)
  let poly = t * (0.254829592 + t * (-0.284496736 + t * (1.421413741 + t * (-1.453152027 + t * 1.061405429))))
  poly * calc.exp(-x * x)
}
#let fig72 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let sx = 3.6
  let sy = 0.24
  let ymax = 13
  line((0, 0), (1.12 * sx, 0), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, 0), (0, (ymax + 1) * sy), stroke: (paint: c.sub, thickness: 0.5pt), mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((1.12 * sx + 0.08, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$u slash U$])
  content((0.1, (ymax + 1) * sy), anchor: "west", lab(size: 8pt, fill: c.sub)[$y slash sqrt(nu t_1)$])
  for (v, l) in ((0.5, [0.5]), (1, [1])) {
    line((v * sx, 0), (v * sx, -0.07), stroke: (paint: c.sub, thickness: 0.5pt))
    content((v * sx, -0.1), anchor: "north", lab(size: 7.5pt, fill: c.sub)[#l])
  }
  for yy in (4, 8, 12) {
    line((0, yy * sy), (-0.07, yy * sy), stroke: (paint: c.sub, thickness: 0.5pt))
    content((-0.1, yy * sy), anchor: "east", lab(size: 7.5pt, fill: c.sub)[#yy])
  }
  for (m, col, lb, ly) in ((1, c.blue, [$t_1$], 2.1), (4, c.green, [$4 t_1$], 4.2), (16, c.orange, [$16 t_1$], 8.3)) {
    let w = 2 * calc.sqrt(m)
    // u/U = erfc(1.99) ≈ 0.005（軸から 0.5 pt）より上は描かない（青と緑を y 軸の線に重ねない）
    let ytop = calc.min(ymax, 1.99 * w)
    line(..range(0, 71).map(i => { let y = ytop * i / 70; (sx * erfc(y / w), y * sy) }), stroke: (paint: col, thickness: 1.1pt))
    let ux = erfc(ly / w)
    content((sx * ux + 0.08, ly * sy + 0.04), anchor: "south-west", lab(size: 8pt, fill: col)[#lb])
  }
  content((1.0 * sx, -0.45), anchor: "north", lab(size: 7.5pt, fill: c.sub)[（壁の速さ）])
})

#opener(no: 7, title: [ナビエ-ストークス方程式], subtitle: [粘性による応力を、流体が変形する速さから求める])

#goals(time: [90〜110分],
  [速さのちがう層がこすれ合うときの応力を粘性率で表し、粒子の回転ではなく変形の速さが応力を生むことを説明できる],
  [縮まない流体の応力テンソルに#strong[粘性]の応力を入れて、#strong[ナビエ-ストークス方程式]を導ける],
  [壁で流体が滑らない条件と、粘性が速さや渦を拡散させることを使って、簡単な流れの速さや、粘性の影響が及ぶ層の厚さを見積もれる],
)

#prereq[#box[第2節]（応力テンソル）、#box[第3節]（オイラー方程式）、#box[第5節]（渦度）、#box[第15巻第8・9節]（ラプラシアン、拡散方程式）、#box[第36巻第8節]（輸送係数）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

完全流体では、円柱は抵抗を受けませんでした（#box[第6節]）。けれども、水の中で手を動かせば抵抗を感じ、はちみつはスプーンにまとわりつきます。

速さのちがう層どうしがこすれ合う摩擦、つまり粘性のはたらきです。#box[第36巻]では、気体の分子が運動量を運ぶので、ずれて流れる層のあいだに力がはたらくことを見ました。

この節では、その力を応力テンソルの言葉で一般の流れに広げ、粘りけのある流体の運動方程式を導きます。

#recall(src: [#box[第2・3・5節]、#box[第15巻第8・9節]、#box[第36巻第8節]])[
  - 応力テンソル（#box[第2節]）：法線が$hat(bold(n))$の面に、単位面積あたり$t_i = sum_j sigma_(i j) n_j$の力がはたらき、$sigma_(i j)$は対称です。体積あたりの力は$f_i = sum_j partial sigma_(i j) slash partial x_j$で、静止した流体では$sigma_(i j) = -p delta_(i j)$です。
  - オイラー方程式（#box[第3節]）：完全流体の運動方程式は$rho thin upright(D) bold(v) slash upright(D) t = -nabla p + rho bold(g)$です（加速度は物質微分）。
  - 渦度（#box[第5節]）：$bold(omega) = nabla times bold(v)$は、粒子がその場で回る角速度の2~倍です。
  - ラプラシアンと拡散方程式（#box[第15巻第8・9節]）：$nabla^2 f$は、まわりの平均とその点の値の差に比例し、拡散方程式$partial T slash partial t = D nabla^2 T$は凹凸をならします。
  - 輸送係数（#box[第36巻第8節]）：流れの速さ$u(z)$が$z$で変わると、層の境目に単位面積あたり$eta dif u slash upright(d) z$の力がはたらき、$eta$を粘性率と呼びました。
]

#part[粘性の応力]

#step(1, [ずれる流れの応力])[
  平行な2#sym.wj;枚の板のあいだを流体で満たし、上の板を$x$の向きに動かすと、流体は層になってずれて流れます（図7.1）。

  速さ$u(y)$が$y$で変わるとき、#box[第36巻]のとおり、層の境目では、速い上の層が遅い下の層を前へ引き、下の層は上の層を後ろへ引きます。

  法線が$y$の向きの面に、上側の流体からはたらく力の$x$#sym.wj;成分なので、応力テンソルの言葉では
  $ sigma_(x y) = eta (dif u) / (dif y) $
  です。$sigma$は対称なので、$sigma_(y x)$も同じ値です。
]

#zu("7.1", fig71, [平行な2#sym.wj;枚の板のあいだの流れ。下の板は止まっていて、上の板は速さ$U$で動く。流体は板に接するところで板と同じ速さになり、あいだでは速さが高さに比例する（ステップ5）。])

#step(2, [速度の勾配を、変形と回転に分ける])[
  一般の流れでは、速度の勾配は9~つの成分$partial v_i slash partial x_j$をもちます。これを、対称な部分と反対称な部分に分けます。
  $ (partial v_i) / (partial x_j) = e_(i j) + r_(i j), quad e_(i j) = 1/2 ((partial v_i) / (partial x_j) + (partial v_j) / (partial x_i)), quad r_(i j) = 1/2 ((partial v_i) / (partial x_j) - (partial v_j) / (partial x_i)) $
  反対称な部分は渦度でできていて、たとえば$r_(y x) = omega_z slash 2$は、粒子がその場で回る角速度です。剛体のように回るだけの流れでは、$v_x = -Omega y$、$v_y = Omega x$なので、$e_(x y) = (-Omega + Omega) slash 2 = 0$で、ほかの$e_(i j)$も0です。

  このとき粒子どうしの距離は変わらず、層はずれないので、摩擦は生じません。摩擦を生むのは、粒子の形を変える対称な部分$e_(i j)$で、これをひずみ速度（rate of strain）と呼びます。
]

#step(3, [どの向きにも同じ流体の応力])[
  水や空気のように、どの向きにも同じ性質をもつ流体を考えます。応力から圧力の分を除いたものを粘性の応力$sigma'_(i j)$とし（$sigma_(i j) = -p delta_(i j) + sigma'_(i j)$）、これが$e_(i j)$に比例するとします。

  $e_(i j)$は対称なので、#box[第2節]の応力と同じく主軸があります。主軸の座標では$e$は対角で、成分を$e_1$、$e_2$、$e_3$とします。

  流体がどの向きにも同じなら、$sigma'$も同じ主軸をもち、第1主軸に沿う成分は
  $ sigma'_1 = A e_1 + B (e_2 + e_3) = (A - B) e_1 + B (e_1 + e_2 + e_3) $
  の形です。残りの2~つの軸は区別できないので、係数が同じになります。対角成分の和$e_1 + e_2 + e_3 = sum_k e_(k k)$は$nabla dot bold(v)$に等しく、縮まない流体では0です。

  $A - B = 2 eta$と書くと、$sigma'_1 = 2 eta e_1$です。$sigma'$も$e$も2#sym.wj;階のテンソル（$e$は、ベクトル$bold(v)$を位置$bold(r)$で微分した量の対称な部分）なので、主軸の座標で等しければ、#box[どの座標でも]
  $ sigma_(i j) = -p delta_(i j) + 2 eta e_(i j) = -p delta_(i j) + eta ((partial v_i) / (partial x_j) + (partial v_j) / (partial x_i)) $
  です。ずれる流れ$bold(v) = (u(y), 0, 0)$では$sigma_(x y) = eta dif u slash upright(d) y$となり、ステップ1と一致します。
]

#definition(title: [定義　粘性])[
  流体の層どうしが、速さのちがいに逆らってこすれ合う性質を、#strong[粘性]（viscosity）と呼びます。

  縮まない流体の粘性の応力は$2 eta e_(i j) = eta (partial v_i slash partial x_j + partial v_j slash partial x_i)$で、比例の係数$eta$が粘性率です。応力がひずみ速度に比例する流体を、ニュートン流体（Newtonian fluid）と呼びます。
]

#part[ナビエ-ストークス方程式]

#step(4, [粘性の力を求める])[
  粘性率は一様とし、ステップ3の応力から、単位体積あたりの力を求めます。
  $ f_i = sum_j (partial sigma_(i j)) / (partial x_j) = -(partial p) / (partial x_i) + eta sum_j (partial^2 v_i) / (partial x_j^2) + eta (partial) / (partial x_i) (sum_j (partial v_j) / (partial x_j)) $
  2~つめの和は$nabla^2 v_i$、3~つめの和は$nabla dot bold(v) = 0$です。したがって$bold(f) = -nabla p + eta nabla^2 bold(v)$です。これをオイラー方程式の圧力の力と入れかえると、次の式になります。
]

#definition(title: [定義　ナビエ-ストークス方程式])[
  粘性率が一様で、縮まない粘性流体の運動方程式
  $ rho ((partial bold(v)) / (partial t) + (bold(v) dot nabla) bold(v)) = -nabla p + eta nabla^2 bold(v) + rho bold(g), quad nabla dot bold(v) = 0 $
  を、#strong[ナビエ-ストークス方程式]（Navier-Stokes equation）と呼びます。
]

#readeq[
  - #strong[意味]：$eta nabla^2 v_x$は、まわりより遅い粒子を前へ、速い粒子を後ろへ引く力で、速さのちがいをならします。
  - #strong[動粘性率]（kinematic viscosity）：$rho$でわると、粘性の項は$nu nabla^2 bold(v)$です（$nu = eta slash rho$は動粘性率で、単位は拡散係数と同じ$"m²/s"$）。20~°Cの空気で$1.5 times 10^(-5) "m²/s"$、水で$1.0 times 10^(-6) "m²/s"$です。
  - #strong[大きさ]：20~°Cの粘性率は、空気が$1.8 times 10^(-5)$~#box[Pa·s]、水が$1.0 times 10^(-3)$~#box[Pa·s]、はちみつは水の数千倍です。気体の粘性率は温度とともに大きくなり（#box[第36巻]）、液体では、分子がまわりから抜け出しやすくなるので小さくなります。
  - #strong[壁での条件]：粘りけのある流体は、壁に接するところで壁と同じ速度になります。これを滑らない条件（no-slip condition）と呼びます。壁のすぐそばの分子が、壁とぶつかったり引き合ったりして運動量をやりとりし、平均すると壁の速度にそろうためで、実験でもよく確かめられています。#box[第3節]の完全流体では、壁で速度の法線の成分だけを0にしていました。
]

#step(5, [平行な板のあいだの流れ])[
  図7.1の流れを求めます。下の板（$y = 0$）は止まり、上の板（$y = h$）は速さ$U$で動いています。速度が$x$#sym.wj;成分$u(y)$だけの定常な流れを探すと、#h(1.2pt)$nabla dot bold(v) = partial u slash partial x = 0$で、$(bold(v) dot nabla) bold(v) = u thin partial bold(v) slash partial x = bold(0)$です。

  $x$の向きの圧力の差はなく、重力は静水圧の勾配とつり合います。運動方程式の#box[$x$成分は]
  $ eta (dif^2 u) / (dif y^2) = 0 $
  です。$u$は$y$の1#sym.wj;次式で、滑らない条件$u(0) = 0$、$u(h) = U$から$u = U y slash h$です。応力$sigma_(x y) = eta U slash h$はどの高さでも同じで、上の板を動かし続けるには、単位面積あたり$eta U slash h$の力が要ります。
]

#example("read-7",split:false,title: [油の膜の摩擦])[
  厚さ$h = 0.10$~mmの油の膜（$eta = 0.10$~#box[Pa·s]）をはさんで、面積$0.010 space "m"^2$の板を速さ2.0~#box[m/s]ですべらせます。応力は
  $ sigma_(x y) = eta U / h = 0.10 times 2.0 / (1.0 times 10^(-4)) "Pa" med = 2.0 times 10^3 "Pa" $
  で、必要な力は$2.0 times 10^3 times 0.010$~N $= 20$~N、仕事率は$20 times 2.0$~W $= 40$~Wです。膜が薄いほど、速度の勾配が大きく、摩擦が大きくなります。
]

#part[粘性は渦を広げる]

#step(6, [急に動きだした壁])[
  止まった流体の下の広い壁を、時刻0に急に速さ$U$で動かします。速度が$x$#sym.wj;成分$u(y, t)$だけの流れでは、ステップ5と同じく$(bold(v) dot nabla) bold(v) = bold(0)$で圧力の差もないので、ナビエ-ストークス方程式の$x$#sym.wj;成分は
  $ (partial u) / (partial t) = nu (partial^2 u) / (partial y^2) $
  で、拡散方程式そのものです。壁の速さが、熱が伝わるように、流体の中へ広がっていきます（図7.2）。

  この式は、$y$を$a$~倍、$t$を$a^2$~倍しても形が変わりません。条件（はじめ$u = 0$、壁で$u = U$）も変わらないので、$u(a y, a^2 t)$も同じ問題の解で、解が1~つなら$u(y, t)$と同じです。

  したがって$u$は$y slash sqrt(nu t)$だけで決まり、速さが伝わる厚さは$sqrt(nu t)$に比例して増えます。水では1~秒で$sqrt(1.0 times 10^(-6) times 1)$~m $= 1.0$~mm、空気では約4~mmです。
]

#zu("7.2", fig72, [急に速さ$U$で動きだした壁の上の、流体の速さの分布。$t_1$はある時刻で、縦軸は高さ$y$を$sqrt(nu t_1)$でわったもの。時間が4~倍になると、速さの伝わる厚さは2~倍になる（厚さは$sqrt(nu t)$に比例）。])

#step(7, [渦度の式])[
  平面の流れ（$bold(v) = (v_x, v_y, 0)$）で、ナビエ-ストークス方程式の$y$#sym.wj;成分を$x$で偏微分したものから、$x$#sym.wj;成分を$y$で偏微分したものを引きます。

  圧力と重力の項は消え、$omega_z = partial v_y slash partial x - partial v_x slash partial y$について
  $ (partial omega_z) / (partial t) + (bold(v) dot nabla) omega_z = nu nabla^2 omega_z $
  が得られます（残る項は$(nabla dot bold(v)) omega_z = 0$です。確認問題7.3）。左辺は、粒子についていったときの渦度の変化$upright(D) omega_z slash upright(D) t$です。

  粘性がなければ、渦度は粒子とともに運ばれるだけで、#box[第5節]のケルビンの循環定理と同じ結論です。

  粘性があると、渦度は流れに運ばれながら、拡散方程式のように広がります。ステップ6の壁の上では、渦度$omega_z = -partial u slash partial y$は壁のところで生まれ、#h(1.2pt)$sqrt(nu t)$の厚さに広がっています。

  ポテンシャル流（$bold(v) = nabla phi$、#h(1.2pt)$nabla^2 phi = 0$）では$nabla^2 bold(v) = nabla (nabla^2 phi) = bold(0)$なので、粘性の力が0で、ナビエ-ストークス方程式の解でもあります。

  ただ、壁で滑らない条件は満たせません。実際の流れでは、壁のごく近くの薄い層で速さが0まで下がり、そこで渦度が生まれます。

  #box[第6節]の板の縁のように、粘りけがなければ速さが無限大になるところでは、速度の勾配がとても大きく、粘性の応力で生まれた渦が、縁からはがれて流れ去ります。
]

#stuck[
  #qa(
    [なぜ、速度の勾配のうち回転の部分は、応力を生まないのですか。],
    [摩擦は、となり合う粒子どうしがこすれ合って、ずれるときに生じるからです。剛体のように回るだけなら、粒子どうしの距離は変わらず、こすれ合いません。コップの水を、コップごとゆっくり回し続けると、水は全体がいっしょに回るようになり、そのあとは粘性の力ははたらかずに回り続けます。],
  )
  #qa(
    [粘性の応力が0でなくても、粘性の力が0になることがあるのですか。],
    [あります。体積あたりの力は、向かい合う面の応力の差から生じるからです（#box[第2節]）。応力が場所によって変わらなければ、差し引き0です。ポテンシャル流では、粘性の応力は0でなくても、粘性の力$eta nabla^2 bold(v)$は0です（確認問題7.2）。#box[第5節]の点渦のまわりのように、応力が場所によって変わるときも、3~つの向きの差が打ち消し合います。],
  )
]

#misread[
  「空気や水は粘りけが小さいので、粘性はいつも無視できる」は誤りです。壁の近くでは、速さが薄い層の中で0まで変わるので、速度の勾配がとても大きく、粘性の応力が大きくなります。

  物体の表面が受ける摩擦の力も、渦が生まれるのも、この層の中です。粘性を無視すると、#box[第6節]のように抵抗が0になってしまいます。
]

#summary[粘性の応力$2 eta e_(i j)$は、回転ではなく変形の速さに比例します。\ 運動方程式に$eta nabla^2 bold(v)$が加わり、速さと渦度は$sqrt(nu t)$の厚さに広がります。]

#part[確認問題]

#exercise("s7.1", [7.1])[
  速度の勾配を、ひずみ速度$e_(i j)$と回転の部分$r_(i j)$に分けます（$x y$平面の流れ）。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ずれる流れ$bold(v) = (gamma y, 0, 0)$の$e_(x y)$と$r_(y x)$を求め、$r_(y x) = omega_z slash 2$を確かめなさい。粘性の応力$sigma'_(x y)$はいくらですか。],
    [(2)　（1）の流れを、剛体回転$(-Omega y, Omega x, 0)$と、$r_(i j)$がすべて0の流れの和に分けなさい（$Omega$を$gamma$で表す）。粘性の応力$sigma'_(x y)$は、どちらの部分から生じますか。],
    [(3)　よどみ点のまわりの流れ$bold(v) = (k x, -k y, 0)$の$e_(i j)$と、粘性の応力$sigma'_(x x)$と$sigma'_(y y)$を求めなさい。この流れの渦度はいくらですか。],
  )
]

#exercise("s7.2", [7.2])[
  粘性の力を計算します。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ3の応力から$f_x = sum_j partial sigma_(x j) slash partial x_j$を成分で書き、次の式を確かめなさい。
      $ f_x = -(partial p) / (partial x) + eta nabla^2 v_x + eta (partial (nabla dot bold(v))) / (partial x) $],
    [(2)　確認問題7.1（3）の流れで、粘性の応力は0でないのに、粘性の力$eta nabla^2 bold(v)$は0であることを確かめなさい。],
    [(3)　厚さ0.50~mmのグリセリン（$eta = 1.4$~#box[Pa·s]）の膜をはさんだ、20~cm四方の2#sym.wj;枚の板を、上は$+x$、下は$-x$の向きに、どちらも速さ0.10~#box[m/s]で動かし続けます。膜の中の速さ$u(y)$と、それぞれの板に必要な力を求めなさい。],
  )
]

#exercise("s7.3", [7.3])[
  粘性による渦度と速さの広がりを調べます。
  #grid(columns: (1fr,), row-gutter: 15pt,
    [(1)　ステップ7の計算で、$(bold(v) dot nabla) omega_z$にまとまらずに残る項が$(partial v_x slash partial x + partial v_y slash partial y) omega_z$になることを、成分で確かめなさい。],
    [(2)　ステップ6の解の形$u = U F(y slash sqrt(nu t))$を拡散方程式に入れ、$F$が満たす式を、$s = y slash sqrt(nu t)$を変数として求めなさい。],
    [(3)　粘性だけで運動量が1.0~cm伝わるのにかかる時間の目安$L^2 slash nu$を、水と空気で求めなさい。],
  )
]

#deepdive[
  この方程式は、1822~年にナビエが分子の間の力の模型から、1845~年にストークスが連続体の考え方から導きました。

  2000~年には、3~次元のナビエ-ストークス方程式の解が、いつまでもなめらかなままかどうかが、懸賞金のついた7~つの数学の問題（ミレニアム懸賞問題）の1~つに選ばれました。

  また、ケチャップやかたくり粉を溶かした水のように、応力がひずみ速度に比例しない流体（非ニュートン流体）もあり、混ぜる速さによって、さらさらになったり固くなったりします。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([ずれる流れの応力を粘性率で表し、回転ではなく変形の速さが応力を生むことを説明できる], [ステップ1〜3、図7.1、手が止まりやすいところ（1~つめ）、確認問題7.1]),
  ([粘性の応力を入れて、ナビエ-ストークス方程式を導ける], [ステップ3・4、定義（粘性、ナビエ-ストークス方程式）、式を読む、手が止まりやすいところ（2~つめ）、確認問題7.2]),
  ([滑らない条件と粘性の拡散で、簡単な流れや、粘性の影響が及ぶ層の厚さを見積もれる], [ステップ5〜7、図7.2、#study-ref("read-7")[解説例「油の膜の摩擦」]、よくある誤解、確認問題7.3]),
)

#nextsec([第8節　レイノルズ数])[
  ナビエ-ストークス方程式で、流れに運ばれる項と粘性の項のどちらが大きいかは、流れの速さ・大きさ・動粘性率を組み合わせた、次元のない1~つの数で決まります。その数を使うと、大きさのちがう流れを比べられます。
]
]
