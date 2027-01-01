#import "/template/physics.typ": *
#import "/template/figs.typ": *
#import "@preview/cetz:0.5.3"

// ── 図 ─────────────────────────────────────────────
// 図4.1：極座標の基底 e_r（青、長さ 1）と e_φ（橙、長さ r）。r = 1.2 の円の上の φ = 20° と φ = 50° の2点。
// φ が増えると、e_r は e_φ の向きに、e_φ は −e_r の向きに回る。
#let fig41 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 1.6
  let r0 = 1.2
  arc((0, 0), start: 0deg, stop: 90deg, radius: r0 * s, anchor: "origin", stroke: 0.4pt + c.line)
  line((-0.2, 0), (3.2, 0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  line((0, -0.2), (0, 3.0), stroke: 0.5pt + c.sub, mark: (end: "stealth", fill: c.sub, scale: 0.4))
  content((3.25, 0), anchor: "west", lab(size: 8pt, fill: c.sub)[$x$])
  content((0, 3.05), anchor: "south", lab(size: 8pt, fill: c.sub)[$y$])
  let L = 0.75
  for (k, ph) in ((1, 20deg), (2, 50deg)) {
    let P = (r0 * s * calc.cos(ph), r0 * s * calc.sin(ph))
    line((0, 0), P, stroke: (paint: c.line, thickness: 0.4pt, dash: "dashed"))
    circle(P, radius: 0.05, fill: c.ink, stroke: none)
    line(P, (P.at(0) + L * calc.cos(ph), P.at(1) + L * calc.sin(ph)), stroke: 1.2pt + c.blue, mark: (end: "stealth", fill: c.blue, scale: 0.45))
    line(P, (P.at(0) - r0 * L * calc.sin(ph), P.at(1) + r0 * L * calc.cos(ph)), stroke: 1.2pt + c.orange, mark: (end: "stealth", fill: c.orange, scale: 0.45))
  }
  let P1 = (r0 * s * calc.cos(20deg), r0 * s * calc.sin(20deg))
  content((P1.at(0) + L * calc.cos(20deg) + 0.05, P1.at(1) + L * calc.sin(20deg)), anchor: "west", lab(size: 8pt, fill: c.blue)[$bold(e)_r$])
  content((P1.at(0) - r0 * L * calc.sin(20deg) / 2 + 0.12, P1.at(1) + r0 * L * calc.cos(20deg) / 2), anchor: "west", lab(size: 8pt, fill: c.orange)[$bold(e)_phi$])
  content((r0 * s + 0.08, 0.1), anchor: "south-west", lab(size: 8pt, fill: c.sub)[$r = 1.2$])
})

// 図4.2：x の向きの一様なベクトルの場（緑）を、極座標の格子の上にかく。成分 V^r = cos φ、V^φ = −sin φ / r は場所ごとに違うが、共変微分はどこでも0。
#let fig42 = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let s = 0.9
  for rr in (1, 2, 3) {
    circle((0, 0), radius: rr * s, stroke: 0.4pt + c.line)
  }
  for k in range(0, 8) {
    let ang = k * 45deg
    line((0, 0), (3.2 * s * calc.cos(ang), 3.2 * s * calc.sin(ang)), stroke: 0.4pt + c.line)
  }
  for rr in (1, 2, 3) {
    for k in range(0, 8) {
      let ang = k * 45deg + 22.5deg
      let P = (rr * s * calc.cos(ang), rr * s * calc.sin(ang))
      line((P.at(0) - 0.22, P.at(1)), (P.at(0) + 0.22, P.at(1)), stroke: 1.0pt + c.green, mark: (end: "stealth", fill: c.green, scale: 0.35))
    }
  }
  circle((0, 0), radius: 0.04, fill: c.ink, stroke: none)
})

#opener(no: 4, title: [共変微分], subtitle: [基底の変わり方を足して、どの座標でもテンソルになる微分を作る])

#goals(time: [80〜100~分],
  [成分の偏微分がテンソルにならない理由を、基底の変わり方から説明できる],
  [#strong[共変微分]を定義し、#strong[クリストッフェル記号]を計量から求められる],
  [極座標と球面でクリストッフェル記号を計算し、極座標の加速度の式を導ける],
)

#prereq[#box[第1節]（反変と共変、確認問題1.2(3)）、#box[第2節]（計量テンソル、添字の上げ下げ）、#box[第3節]（球面の計量）、#box[第6巻]#sym.wj;#box[第4節]（極座標の速度と加速度）（下の「思い出そう」で確認します）]

#part[なぜこれが必要？]

物理の法則は、場の微分を含みます。ところが#box[第1節]の確認問題1.2(3)で見たとおり、ベクトルの場の成分をただ偏微分した$partial_j V^i$は、テンソルになりません。

直交座標で0でも、極座標では0でないのです。この節では、基底の向きと長さが場所によって変わることを取り入れた微分（共変微分）を作ります。

その係数は、計量だけから決まり、曲面や曲がった時空の上でも使えます。

#recall(src: [#box[第1〜3節]、#box[第6巻]#sym.wj;#box[第4節]])[
  - 成分の偏微分はテンソルでない（#box[第1節]）：$x$の向きの一様なベクトルの極座標の成分は$V^r = cos phi$、$V^phi = -sin phi slash r$で、#h(1.2pt)$partial_phi V^r = -sin phi != 0$です。
  - 計量（#box[第2節]）：基底$bold(e)_i$を使うと$g_(i j) = bold(e)_i dot bold(e)_j$です。逆行列を$g^(i j)$と書きます。極座標では$g_(i j) = op("diag")(1, r^2)$です。
  - 球面の計量（#box[第3節]）：半径$a$の球面では$dif s^2 = a^2 dif theta^2 + a^2 sin^2 theta dif phi^2$です。
  - 極座標の加速度（#box[第6巻]#sym.wj;#box[第4節]）：$r$、$phi$の向きの単位ベクトルを使うと、加速度の成分は$dot.double(r) - r dot(phi)^2$と$(1 slash r) upright(d) (r^2 dot(phi)) slash upright(d) t$です（点は時間の微分）。
]

#part[基底の変わり方]

#step(1, [座標の基底])[
  平らな空間で、点の位置ベクトルを座標の関数$bold(r)(x^1, dots, x^n)$と書き、座標の基底を$bold(e)_i = partial bold(r) slash partial x^i$とします。極座標では
  $ bold(e)_r = (cos phi, sin phi), quad bold(e)_phi = (-r sin phi, r cos phi) $
  で、$bold(e)_phi$の長さは$r$です（#box[第2節]の$g_(phi phi) = r^2$）。反変ベクトルの成分$V^i$は、ベクトルを$bold(V) = V^i bold(e)_i$と表したときの係数です。

  成分が場所によって変わる理由は2~つあります。ベクトルそのものが変わることと、基底が変わることです。
]

#step(2, [ベクトルを微分すると、基底も微分される])[
  $bold(V) = V^i bold(e)_i$を$x^j$で微分すると、積の微分から
  $ partial_j bold(V) = (partial_j V^i) bold(e)_i + V^i partial_j bold(e)_i $
  です。#h(1.2pt)$partial_j bold(e)_i$もベクトルなので、基底で$partial_j bold(e)_i = Gamma^k_(j i) bold(e)_k$と展開できます。係数$Gamma^k_(j i)$を使い、和をとる文字を入れかえてまとめると
  $ partial_j bold(V) = (partial_j V^k + Gamma^k_(j i) V^i) bold(e)_k $
  です。かっこの中が、ベクトル$partial_j bold(V)$の本当の成分です。極座標では、#h(1.2pt)$partial_r bold(e)_r = 0$、#h(1.2pt)$partial_phi bold(e)_r = (-sin phi, cos phi) = bold(e)_phi slash r$、#h(1.2pt)$partial_r bold(e)_phi = bold(e)_phi slash r$、#h(1.2pt)$partial_phi bold(e)_phi = (-r cos phi, -r sin phi) = -r bold(e)_r$なので（図4.1）
  $ Gamma^phi_(phi r) = Gamma^phi_(r phi) = 1 / r, quad Gamma^r_(phi phi) = -r $
  で、ほかの$Gamma$は0です。
]

#zu("4.1", fig41, [極座標の基底$bold(e)_r$（青）と$bold(e)_phi$（橙、長さ$r$）。$phi$が増えると、$bold(e)_r$は$bold(e)_phi$の向きに、$bold(e)_phi$は$-bold(e)_r$の向きに回る。この変わり方を表すのがクリストッフェル記号。])

#step(3, [一様なベクトルの微分は0になる])[
  $x$の向きの一様なベクトル（$V^r = cos phi$、$V^phi = -sin phi slash r$）で確かめます。$phi$で微分した成分は
  $ partial_phi V^r + Gamma^r_(phi phi) V^phi = -sin phi + (-r)(-(sin phi) / r) = 0 $
  $ partial_phi V^phi + Gamma^phi_(phi r) V^r = -(cos phi) / r + 1 / r cos phi = 0 $
  で、$r$で微分した成分も$partial_r V^phi + Gamma^phi_(r phi) V^phi = sin phi slash r^2 - sin phi slash r^2 = 0$、#h(1.2pt)$partial_r V^r = 0$です。成分は場所によって変わりますが（図4.2）、ベクトルとしての変化は0で、直交座標の結果と一致します。
]

#zu("4.2", fig42, [$x$の向きの一様なベクトルの場（緑）。極座標の成分$V^r = cos phi$、$V^phi = -sin phi slash r$は場所ごとに違うが、基底の変わり方を足した微分（共変微分）はどこでも0。])

#definition(title: [定義　共変微分とクリストッフェル記号])[
  反変ベクトルの場$V^i$の#strong[共変微分]（covariant derivative）を
  $ nabla_j V^k = partial_j V^k + Gamma^k_(j i) V^i $
  と定義します。係数$Gamma^k_(j i)$を#strong[クリストッフェル記号]（Christoffel symbol）と呼びます。

  共変ベクトルの場には$nabla_j W_i = partial_j W_i - Gamma^k_(j i) W_k$とし、テンソルには、上の添字ごとに$+Gamma$の項、下の添字ごとに$-Gamma$の項を1~つずつ足します。

  スカラーでは$nabla_j f = partial_j f$です。
]

#readeq[
  - #strong[共変ベクトルの符号]：$W_i V^i$はスカラーなので、共変微分はふつうの微分です。積の微分の規則$nabla_j (W_i V^i) = (nabla_j W_i) V^i + W_i nabla_j V^i$が成り立つように決めると、共変ベクトルの項は符号が逆になります（確認問題4.3(1)）。
  - #strong[テンソルになる]：$nabla_j V^k$は、ベクトル$partial_j bold(V)$の成分を、$j$について並べたものです。$bold(V)$が座標によらないものなので、#h(1.2pt)$nabla_j V^k$は$(1, 1)$#sym.wj;型のテンソルとして変わります。
]

#part[計量からクリストッフェル記号を求める]

#step(4, [2~つの性質])[
  $partial_j bold(e)_i = partial_j partial_i bold(r)$は$i$と$j$について対称なので、$Gamma^k_(j i) = Gamma^k_(i j)$です。また、$g_(i j) = bold(e)_i dot bold(e)_j$を微分すると、$Gamma_(l k i) = g_(l m) Gamma^m_(k i)$（上の添字を下げて、最初に置いたもの）を使って
  $ partial_k g_(i j) = (partial_k bold(e)_i) dot bold(e)_j + bold(e)_i dot (partial_k bold(e)_j) = Gamma_(j k i) + Gamma_(i k j) $
  です。定義の規則では$nabla_k g_(i j) = partial_k g_(i j) - Gamma_(j k i) - Gamma_(i k j)$（下の添字2~つに$-Gamma$の項）なので、これは$nabla_k g_(i j) = 0$（計量の共変微分は0）と同じことです。
]

#step(5, [組み合わせて解く])[
  ステップ4の式で、添字を回して3~つ書きます。
  $ partial_i g_(j k) = Gamma_(k i j) + Gamma_(j i k), quad partial_j g_(i k) = Gamma_(k j i) + Gamma_(i j k), quad partial_k g_(i j) = Gamma_(j k i) + Gamma_(i k j) $
  1~つめと2~つめを足して3~つめを引くと、後ろの2~つの添字についての対称性から、$Gamma_(j i k)$と$Gamma_(j k i)$、$Gamma_(i j k)$と$Gamma_(i k j)$が打ち消し合い、$2 Gamma_(k i j)$が残ります。

  添字を$g^(l k)$で上げると、次の定理になります。
]

#theorem(title: [定理　クリストッフェル記号と計量])[
  $ Gamma^l_(i j) = 1 / 2 g^(l k) (partial_i g_(j k) + partial_j g_(i k) - partial_k g_(i j)) $
]

#readeq[
  - #strong[計量だけで決まる]：右辺は計量とその微分だけです。曲面の$partial_j bold(e)_i$は法線の向きにもはみ出すので、面に沿った部分を$Gamma^k_(j i) bold(e)_k$と書きます（ステップ4・5は内積だけを使うので、同じ式です）。外の空間のない時空でも、この式を使います。
]

#example("read-4",split:false,title: [極座標の加速度])[
  時間とともに動く点の速度を$V^i = dot(x)^i$とします。点の道すじに沿って共変微分した量
  $ a^i = dot(V)^i + Gamma^i_(j k) V^j V^k $
  が、加速度の反変成分です（ステップ2の$partial_j bold(V)$に$dot(x)^j$をかけた和）。極座標では
  $ a^r = dot.double(r) + Gamma^r_(phi phi) dot(phi)^2 = dot.double(r) - r dot(phi)^2, quad a^phi = dot.double(phi) + 2 Gamma^phi_(r phi) dot(r) dot(phi) = dot.double(phi) + 2 / r dot(r) dot(phi) $
  です（$a^phi$の式の2は、$Gamma^phi_(r phi)$と$Gamma^phi_(phi r)$の2~つの項から）。長さのある$phi$#sym.wj;成分は
  $ r a^phi = r dot.double(phi) + 2 dot(r) dot(phi) = 1 / r (upright(d) (r^2 dot(phi))) / (upright(d) t) $
  で、#box[第6巻]の式と一致します。中心向きの加速度$-r dot(phi)^2$と$2 dot(r) dot(phi)$の項は、どちらも基底の変わり方から出てきます。
]

#step(6, [球面のクリストッフェル記号])[
  半径$a$の球面の計量$g_(theta theta) = a^2$、$g_(phi phi) = a^2 sin^2 theta$（$g_(theta phi) = 0$）を定理の式に入れます。微分が0でないのは$partial_theta g_(phi phi) = 2 a^2 sin theta cos theta$だけなので
  $ Gamma^theta_(phi phi) = 1 / 2 g^(theta theta) (-partial_theta g_(phi phi)) = -sin theta cos theta, quad Gamma^phi_(theta phi) = Gamma^phi_(phi theta) = 1 / 2 g^(phi phi) partial_theta g_(phi phi) = (cos theta) / (sin theta) $
  で、ほかは0です。
]

#stuck[
  #qa(
    [$Gamma^k_(j i)$の下の2~つの添字の順番は、気にしなくてよいのですか。],
    [この巻の$Gamma$は、ステップ4のとおり対称なので、入れかえても同じ値です。],
  )
]

#misread[
  「クリストッフェル記号はテンソル」は誤りです。$Gamma$は座標の取りかえで、テンソルの変わり方に2~階微分の項が加わって変わり、直交座標で0でも極座標では0になりません。

  テンソルになるのは、$Gamma$を含めた共変微分$nabla_j V^k$のほうです。
]

#summary[共変微分$nabla_j V^k = partial_j V^k + Gamma^k_(j i) V^i$は、テンソルになる微分です。\ クリストッフェル記号は、計量とその微分だけで決まります。]

#exercise("E4-0", [長さが一定のベクトル場],kind:[例題])[
$r>0$で$dif s^2=upright(d) r^2+r^4 dif phi^2$とします。$V^r=0,V^phi=1 slash r^2$の長さを求め、#h(1.2pt)$nabla_r V^phi$と$nabla_phi V^r$を比べてください。長さが一定なら共変微分はすべて0でしょうか。
]

#part[確認問題]

#exercise("s4.1", [4.1])[
  極座標で、共変微分を計算します。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　計量$g_(i j) = op("diag")(1, r^2)$からクリストッフェル記号を求めなさい。],
    [(2)　原点のまわりを角速度1で回る流れの速度の場$V^r = 0$、$V^phi = 1$の共変微分$nabla_j V^k$をすべて求めなさい。成分の偏微分がすべて0なのに共変微分が0にならない理由を、基底の変わり方から説明しなさい。],
    [(3)　$nabla_r g_(phi phi) = partial_r g_(phi phi) - 2 Gamma^phi_(r phi) g_(phi phi)$が0になることを確かめなさい。],
  )
]

#exercise("s4.2", [4.2])[
  球面の上の曲線を調べます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　半径$a$の球面で、北極からの角を$theta$、経度を$phi$とします。計量から$Gamma^theta_(phi phi)$を求め、球面の上を動く点の加速度の$theta$#sym.wj;成分$a^theta = dot.double(theta) + Gamma^theta_(phi phi) dot(phi)^2$を書きなさい。],
    [(2)　赤道（$theta = pi slash 2$）の上を$phi = omega t$で動く点では、$a^theta = 0$になることを確かめなさい。],
    [(3)　緯線$theta = theta_0$（$0 < theta_0 < pi slash 2$）の上を$phi = omega t$で動く点の$a^theta$を求め、その符号の意味を説明しなさい。],
  )
]

#exercise("s4.3", [4.3])[
  共変微分の性質を確かめます。
  #grid(columns: (1fr,), row-gutter: 10pt,
    [(1)　$nabla_j (W_i V^i) = partial_j (W_i V^i)$と積の微分の規則から、#h(1.2pt)$nabla_j W_i = partial_j W_i - Gamma^k_(j i) W_k$を導きなさい。],
    [(2)　3~次元の球座標（$g_(i j) = op("diag")(1, r^2, r^2 sin^2 theta)$）で、$Gamma^r_(theta theta)$、$Gamma^r_(phi phi)$、$Gamma^theta_(r theta)$を求めなさい。],
    [(3)　極座標で、$f = r^2$の勾配の共変微分$nabla_j partial_i f$を求め、#h(1.2pt)$nabla_r partial_r f$と$nabla_phi partial_phi f$を答えなさい。],
  )
]

#deepdive[
  ここで作った共変微分は、計量の共変微分が0で、クリストッフェル記号が対称になるもの（レビ-チビタ接続）です。

  対称でない部分（ねじれ）をもつ、より一般の接続もありますが、#box[第48・49巻]の一般相対論では使いません。
]

#block(breakable:false)[
#part[要点・関連節]

#clear-check(
  ([成分の偏微分がテンソルにならない理由を、基底の変わり方から説明できる], [ステップ1〜3、図4.1・4.2、よくある誤解、確認問題4.1(2)]),
  ([共変微分を定義し、クリストッフェル記号を計量から求められる], [定義（共変微分とクリストッフェル記号）、式を読む、ステップ4・5、定理、確認問題4.1(1)(3)・4.3]),
  ([極座標と球面でクリストッフェル記号を計算し、加速度の式を導ける], [ステップ2・6、#study-ref("read-4")[解説例「極座標の加速度」]、手が止まりやすいところ、確認問題4.1(2)・4.2]),
)

#nextsec([第5節　曲がった空間の体積と発散])[
  計量の行列式から、どの座標でも同じ体積を与える体積要素を作ります。共変微分を使って発散とラプラシアンを一般の座標で書き、球面の上のラプラシアンを求めます。
]
]
